#!/usr/bin/env python3
"""Ghép / tách khối DoABC giữa các file SWF (phục vụ build_module_with_main.sh).

FFDec biên dịch lại một lớp AS3 của module mà lớp cha nằm ở Main.swf (PopUpWindow, Proxy,
PirateMediator...) thì không tìm thấy lớp cha, và sinh script initializer sai số pushscope/popscope:
Ruffle báo "VerifyError: Error #1024: Stack underflow" khi nạp lớp. Cách tránh: đặt tạm khối ABC
của Main.swf trước khối ABC của module (merge), cho FFDec biên dịch trên file ghép, rồi chỉ lấy lại
khối ABC của module ghép vào file module gốc (graft).

    python swf_abc.py merge  <module.swf> <main.swf> <combined.swf>
    python swf_abc.py graft  <module.swf> <combined_patched.swf> <out.swf>
"""
import struct
import sys
import zlib

DO_ABC = (72, 82)


def read_swf(path):
    data = open(path, 'rb').read()
    sig, ver = data[:3], data[3]
    if sig == b'CWS':
        body = zlib.decompress(data[8:])
    elif sig == b'FWS':
        body = data[8:]
    else:
        raise SystemExit('%s: unsupported SWF signature %r' % (path, sig))
    nbits = body[0] >> 3
    head_len = (5 + 4 * nbits + 7) // 8 + 4  # RECT + frame rate + frame count
    head = body[:head_len]
    tags = []
    pos = head_len
    while pos < len(body):
        code_len = struct.unpack('<H', body[pos:pos + 2])[0]
        code, length = code_len >> 6, code_len & 0x3f
        p = pos + 2
        if length == 0x3f:
            length = struct.unpack('<I', body[p:p + 4])[0]
            p += 4
        tags.append((code, body[p:p + length]))
        pos = p + length
    return ver, head, tags


def write_swf(path, ver, head, tags):
    out = bytearray(head)
    for code, payload in tags:
        out += struct.pack('<H', (code << 6) | 0x3f)
        out += struct.pack('<I', len(payload))
        out += payload
    body = bytes(out)
    total = 8 + len(body)
    with open(path, 'wb') as f:
        f.write(b'CWS' + bytes([ver]) + struct.pack('<I', total) + zlib.compress(body, 9))


def abc_indexes(tags):
    return [i for i, (code, _) in enumerate(tags) if code in DO_ABC]


def merge(module, main, combined):
    ver, head, tags = read_swf(module)
    _, _, main_tags = read_swf(main)
    mod_abc = abc_indexes(tags)
    main_abc = [main_tags[i] for i in abc_indexes(main_tags)]
    if len(mod_abc) != 1 or not main_abc:
        raise SystemExit('expected exactly one DoABC in module and at least one in main')
    i = mod_abc[0]
    write_swf(combined, ver, head, tags[:i] + main_abc + tags[i:])
    print('merged %d main ABC tag(s) before module ABC (tag #%d)' % (len(main_abc), i))


def graft(module, combined, out):
    ver, head, tags = read_swf(module)
    _, _, ctags = read_swf(combined)
    mod_abc = abc_indexes(tags)
    c_abc = abc_indexes(ctags)
    if len(mod_abc) != 1 or len(c_abc) < 2:
        raise SystemExit('unexpected ABC layout: module %d, combined %d' % (len(mod_abc), len(c_abc)))
    # The module's ABC is the last DoABC of the combined file (main's were inserted before it).
    tags[mod_abc[0]] = ctags[c_abc[-1]]
    write_swf(out, ver, head, tags)
    print('grafted patched module ABC (%d bytes) into %s' % (len(ctags[c_abc[-1]][1]), out))


if __name__ == '__main__':
    if len(sys.argv) != 5 or sys.argv[1] not in ('merge', 'graft'):
        raise SystemExit(__doc__)
    {'merge': merge, 'graft': graft}[sys.argv[1]](*sys.argv[2:])
