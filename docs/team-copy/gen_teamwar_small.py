"""Sinh các file <model>_small.swf còn thiếu cho màn trận tổ đội (TeamWarModule).

Vì sao: trận phụ bản tổ đội (copy.groupAttack, cả 1 lẫn 2-3 người) được phát bằng TeamWarModule. PreLoaderOfTW luôn tải
battle/A001_small.swf, battle/A007_small.swf, battle/heffect_3_small.swf, rồi TeamWarBattleLoadSourceAnalyzer tải thêm
battle/<model>_small.swf cho từng nhân vật/quái. Bản offline chỉ có 14 file _small gốc, lại nằm ở teamWar/ chứ không ở
battle/. Thiếu một file là DataLoader báo lỗi, client hiện "T.nguyên chiến đấu load thất bại".

Nội dung một file _small gốc: 3 lớp MovieClip X_stand_small, X_attacks_small, X_beAttack_small, hình bằng khoảng 0,5
bản đầy đủ (RoleUI cũng chia heartPoint của bản đầy đủ cho 2). Script này làm như sau:
- Model có bản gốc teamWar/X_small.swf: chép nguyên file đó sang battle/.
- Model còn lại có X_stand, X_attacks, X_beAttack trong battle/X.swf: tạo bản sao của 3 sprite đó (id mới), mọi
  PlaceObject trong bản sao nhân 0,5. SymbolClass trỏ 3 tên X_*_small vào bản sao. Trong bảng chuỗi ABC đổi
  "X_stand" thành "X_stand_small" (tương tự với attacks và beAttack), phần còn lại của file giữ nguyên.
- heffect_3_small.swf: bản sao heffect_3.swf, sprite "heffect_3" thu 0,5, giữ nguyên tên lớp
  (WarActionFactory gọi getAnimationByName("heffect_3")).
Không ghi đè file đã có trong battle/.

Dùng: python gen_teamwar_small.py <thư mục assets/T9NuoYa/assets> <thư mục ra>
"""
import os
import shutil
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import swflib  # noqa: E402

SCALE = 0.5
ACTIONS = ("stand", "attacks", "beAttack")


def scale_place(code, body):
    if code == 4:  # PlaceObject v1: cid, depth, MATRIX, [cxform]
        m, e = swflib.read_matrix(body, 4)
        return body[:4] + swflib.write_matrix(tuple(v * SCALE for v in m)) + body[e:]
    pl = swflib.parse_place(code, body)
    s0, s1 = pl["span"]
    if pl["matrix"] is not None:
        m = tuple(v * SCALE for v in pl["matrix"])
        return body[:s0] + swflib.write_matrix(m) + body[s1:]
    if pl["cid"] is not None and not (pl["f1"] & 0x01):
        # Đặt mới không kèm matrix (đơn vị) -> thêm matrix thu nhỏ.
        return bytes([pl["f1"] | 0x04]) + body[1:s0] + swflib.write_matrix((SCALE, 0, 0, SCALE, 0, 0)) + body[s0:]
    return body


def scaled_sprite_copy(body, new_id):
    frames = body[2:4]
    sub = swflib.parse_tags(body, 4, len(body))
    out = struct.pack("<H", new_id) + frames
    for code, b in sub:
        if code in (4, 26, 70):
            b = scale_place(code, b)
        out += swflib.tag_bytes(code, b)
    return out


def max_char_id(tags):
    mx = 0
    for code, body in tags:
        cid = swflib.char_id(code, body)
        if cid is not None:
            mx = max(mx, cid)
    return mx


def make_small(src, dst, renames):
    """renames: {tên lớp gốc: tên lớp mới}; tên mới có thể trùng tên gốc (heffect_3)."""
    swf = swflib.read_swf(src)
    tags = swf["tags"]
    sc = swflib.symbol_classes(tags)
    chars = {}
    for code, body in tags:
        cid = swflib.char_id(code, body)
        if cid is not None:
            chars[cid] = (code, body)
    next_id = max_char_id(tags) + 1
    new_defs = []
    new_ids = {}
    for old, new in renames.items():
        cid = sc[old]
        code, body = chars[cid]
        assert code == swflib.SPRITE_TAG, (src, old, code)
        new_defs.append([swflib.SPRITE_TAG, scaled_sprite_copy(body, next_id)])
        new_ids[old] = next_id
        next_id += 1
    assert next_id < 65536
    out = []
    inserted = False
    for code, body in tags:
        if code == 76:
            if not inserted:
                out.extend(new_defs)
                inserted = True
            n = struct.unpack_from("<H", body, 0)[0]
            p = 2
            pairs = []
            for _ in range(n):
                cid = struct.unpack_from("<H", body, p)[0]
                name, p = swflib.read_cstr(body, p + 2)
                name = name.decode("utf-8")
                if name in renames:
                    pairs.append((new_ids[name], renames[name]))
                else:
                    pairs.append((cid, name))
            body = swflib.build_symbol_class(pairs)
        elif code in (72, 82):
            body = rename_abc(code, body, {k: v for k, v in renames.items() if k != v})
        out.append([code, body])
    assert inserted, src
    swf["tags"] = prune(out, set(new_ids.values()))
    swf["version"] = max(swf["version"], 10)
    swflib.write_swf(swf, dst)


REF_TAGS = {78, 13, 62, 73, 88, 74}  # thẻ phụ gắn vào một character (u16 id đầu thẻ)


def prune(tags, roots):
    """Chỉ giữ character mà roots dùng tới (sprite -> shape -> bitmap). Bỏ PlaceObject ở timeline chính và
    SymbolClass của lớp không còn sprite. Gặp loại character khác (chữ, font, nút...) thì giữ mọi character
    không phải sprite/shape cho chắc."""
    chars = {}
    for code, body in tags:
        cid = swflib.char_id(code, body)
        if cid is not None:
            chars[cid] = (code, body)
    keep, stack, keep_misc = set(), list(roots), False
    while stack:
        cid = stack.pop()
        if cid in keep or cid not in chars:
            continue
        keep.add(cid)
        code, body = chars[cid]
        if code == swflib.SPRITE_TAG:
            stack.extend(swflib.sprite_deps(body))
        elif code in swflib.SHAPE_TAGS:
            stack.extend(swflib.shape_deps(code, body))
        elif code not in swflib.BITMAP_TAGS:
            keep_misc = True
    out = []
    for code, body in tags:
        cid = swflib.char_id(code, body)
        if cid is not None:
            misc = code not in swflib.SHAPE_TAGS and code != swflib.SPRITE_TAG
            if cid in keep or (keep_misc and misc):
                out.append([code, body])
            continue
        if code in (4, 26, 70, 5, 28, 56):
            continue
        if code in REF_TAGS and struct.unpack_from("<H", body, 0)[0] not in keep and not keep_misc:
            continue
        if code == 76:
            n = struct.unpack_from("<H", body, 0)[0]
            p, pairs = 2, []
            for _ in range(n):
                c = struct.unpack_from("<H", body, p)[0]
                name, p = swflib.read_cstr(body, p + 2)
                if c == 0 or c in keep:
                    pairs.append((c, name.decode("utf-8")))
            body = swflib.build_symbol_class(pairs)
        out.append([code, body])
    return out


def rename_abc(code, body, renames):
    if not renames:
        return body
    if code == 82:
        flags = body[:4]
        name, p = swflib.read_cstr(body, 4)
        head, abc = flags + name + b"\0", body[p:]
    else:
        head, abc = b"", body
    prefix, strings, rest = swflib.abc_split(abc)
    enc = {k.encode(): v.encode() for k, v in renames.items()}
    hit = set()
    for i, s in enumerate(strings):
        if s in enc:
            hit.add(s)
            strings[i] = enc[s]
    if not hit:
        return body
    return head + swflib.abc_join(prefix, strings, rest)


def check_small(path, names):
    swf = swflib.read_swf(path)
    sc = swflib.symbol_classes(swf["tags"])
    for n in names:
        assert n in sc, (path, n)
    abc_strings = set()
    for code, body in swf["tags"]:
        if code in (72, 82):
            abc = body[swflib.read_cstr(body, 4)[1]:] if code == 82 else body
            abc_strings.update(swflib.abc_split(abc)[1])
    for n in names:
        assert n.encode() in abc_strings, (path, n)


def main():
    assets, outdir = sys.argv[1], sys.argv[2]
    battle = os.path.join(assets, "battle")
    teamwar = os.path.join(assets, "teamWar")
    os.makedirs(outdir, exist_ok=True)
    existing = set(os.listdir(battle))
    n_copy = n_gen = n_skip = 0
    errors = []
    for fn in sorted(existing):
        if not fn.endswith(".swf") or fn.endswith("_small.swf"):
            continue
        model = fn[:-4]
        small = model + "_small.swf"
        if small in existing:
            continue
        orig = os.path.join(teamwar, small)
        dst = os.path.join(outdir, small)
        try:
            if os.path.exists(orig):
                shutil.copyfile(orig, dst)
                n_copy += 1
                continue
            if model == "heffect_3":
                make_small(os.path.join(battle, fn), dst, {"heffect_3": "heffect_3"})
                check_small(dst, ["heffect_3"])
                n_gen += 1
                continue
            sc = swflib.symbol_classes(swflib.read_swf(os.path.join(battle, fn))["tags"])
            if not all("%s_%s" % (model, a) in sc for a in ACTIONS):
                n_skip += 1
                continue
            ren = {"%s_%s" % (model, a): "%s_%s_small" % (model, a) for a in ACTIONS}
            make_small(os.path.join(battle, fn), dst, ren)
            check_small(dst, list(ren.values()))
            n_gen += 1
        except Exception as e:  # ghi lại, không dừng cả loạt
            errors.append((fn, repr(e)))
            if os.path.exists(dst):
                os.remove(dst)
    print("chép bản gốc teamWar:", n_copy, "| sinh mới:", n_gen, "| bỏ qua (không phải model):", n_skip,
          "| lỗi:", len(errors))
    for fn, e in errors:
        print("  LỖI", fn, e)


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    main()
