# Lì xì ngày lễ (节日红包): Việt hoá cửa sổ và 3 nút hoạt động (2026-12-09)

Người dùng báo cửa sổ "节日红包" (RedPaperModule) gần như toàn chữ Trung. Trên thanh hoạt động,
ảnh của các nút "节日红包", "马年大吉" và "黑杰克" cũng còn chữ Trung.

## Chữ nằm ở đâu
| Chữ | Nơi chứa | Cách sửa |
|---|---|---|
| Nhãn, nút chữ, radio, thông báo (`redPaper.1..44`, `redchat.1..2`), tooltip nút Xì dách (`peakednessModule.70`) | gói ngôn ngữ `zh_CN$Globalization_properties` trong **Main.swf** (Flex ResourceBundle; gói này là bản Việt hoá dở, còn ~377 chuỗi Trung) | `patch_lang.py` → `ruffle/patches/zh_CN$Globalization_properties.as` → `sh ruffle/build_main.sh` |
| Tiêu đề, nhãn ô nhập, nút "塞钱进红包", kẹo "兑换", nhãn kênh, huy hiệu 普/拼 | ảnh bitmap trong `assets/moduleUi/swfs/redPaperModule.swf` (16 ảnh) | `redraw_images.py` → `ffdec -replace` theo characterId |
| Nút hoạt động `redPaperBtn` (260), `RandomBoxTopBtn` (271, 马年大吉), `pukeModuleBtn` (280, 黑杰克) | ảnh bitmap trong `assets/ui/UIAsset.swf` | như trên |
| Dòng "Thời gian HĐ" tràn khỏi cửa sổ (ngày dạng dài "10:00 ngày 07 tháng 02 năm 2016—…") | `redpaper.view.RedPaperSendWin` | `ruffle/module-patches/RedPaperModule/redpaper/view/RedPaperSendWin.as`: ngày ngắn `HH:mm dd/MM/yyyy` |

`redpaper.xml` trong `xmls.txt` (mô tả, gợi ý, lời chúc) đã là tiếng Việt nên không sửa xmls.txt.

## Thuật ngữ
红包 = lì xì (viết tắt LX trên nút hẹp), 拼手气红包 = lì xì may mắn, 普通红包 = lì xì thường, 金币 = vàng,
世界/公会频道 = kênh Thế giới / Công hội (nhãn ảnh: T.giới, C.hội), 自定义 = Tự chọn, 塞钱进红包 = Phát Lì Xì,
兑换 = Đổi, 马年大吉 = Năm mới đại cát (theo tooltip `rondombox.0`), 黑杰克 = Xì dách.

## Ảnh
`redraw_images.py` vẽ chữ bằng Pillow (Arial Bold / Arial Narrow Bold, siêu lấy mẫu ×4): chuyển màu dọc,
viền và quầng sáng lấy mẫu từ ảnh gốc. Kích thước từng ảnh giữ nguyên; cỡ chữ tự giảm cho vừa khung.
- Nhãn thuần chữ: vẽ lại từ đầu.
- Nút "Phát Lì Xì": xoá chữ cũ bằng màu trung vị nền theo từng dòng.
- Kẹo "Đổi" và 3 nút hoạt động: xoá chữ cũ (vùng trong suốt / `skimage inpaint_biharmonic`), vẽ chữ mới lên.
- Ảnh nhiều trạng thái (thường / di chuột / nhấn) **không** nằm đúng ở bội số chiều cao/3: trạng thái 3 của
  nút hoạt động lệch thêm 3–5 px, trạng thái 2 của kẹo lệch lên vì có quầng. Script dò vị trí từng trạng thái
  bằng tương quan với trạng thái 1, rồi dùng chung mặt nạ chữ của trạng thái 1.
- Arial Black thiếu glyph "ổ", nên dùng Arial Bold.

Kiểm tra sau `-replace`: xuất lại ảnh, 19 ảnh thay khớp ảnh mới (lệch ≤ 2 mức do premultiply),
857 ảnh còn lại giống hệt bản gốc.

## Build lại
```sh
PY=~/AppData/Local/Python/pythoncore-3.14-64/python.exe   # máy này không có python trong PATH
FF=Tool/ffdec/ffdec-cli.exe
# 1. gói ngôn ngữ
$FF -selectclass 'zh_CN$Globalization_properties' -export script /tmp/lang assets/T9NuoYa/Main.swf
$PY docs/red-paper/patch_lang.py '/tmp/lang/scripts/zh_CN$Globalization_properties.as' 'ruffle/patches/zh_CN$Globalization_properties.as'
sh ruffle/build_main.sh                                   # -> ruffle/patched/rf/Main.swf
# 2. module
PY=$PY sh ruffle/build_module_with_main.sh RedPaperModule # -> ruffle/patched/modules/RedPaperModule.swf
# 3. ảnh
$FF -export image /tmp/rp assets/T9NuoYa/assets/moduleUi/swfs/redPaperModule.swf
$FF -export image /tmp/ui assets/T9NuoYa/assets/ui/UIAsset.swf
$PY docs/red-paper/redraw_images.py /tmp/rp/images /tmp/ui /tmp/new
$FF -replace assets/T9NuoYa/assets/moduleUi/swfs/redPaperModule.swf ruffle/patched/moduleUi/swfs/redPaperModule.swf <id> <png> ...
$FF -replace assets/T9NuoYa/assets/ui/UIAsset.swf ruffle/patched/ui/UIAsset.swf 260 <png> 271 <png> 280 <png>
```
Build lại `rf/Main.swf` từ `ruffle/patches` khi chưa có bản vá ngôn ngữ cho ra đúng md5 đang chạy trước đó (4ed5b4f9…).
Sau khi vá, giải ngược lớp ngôn ngữ ra đúng bằng file vá (chỉ 47 dòng khác bản gốc).

`docker/Dockerfile` có thêm hai lệnh COPY cho `ruffle/patched/moduleUi/` và `ruffle/patched/ui/`, cùng mục
tương ứng trong `Dockerfile.dockerignore`. Nhờ vậy image build lại vẫn giữ ảnh đã vá; bản gốc trong `assets/` không bị đè.

## Cache trình duyệt
nginx chỉ gửi `Cache-Control: no-cache` cho `rf/Main.swf`, `assets/modules/*.swf` và `assets/xmls/`.
`assets/ui/UIAsset.swf` và `assets/moduleUi/**` không có header này. Last-Modified từ 2016–2020 nên trình duyệt
giữ bản cũ hàng tháng. Lần thử đầu vẫn thấy nút chữ Trung dù container đã có bản mới.
Đã sửa trong `ruffle/T9NuoYa_ruffle.html`: regex `REVALIDATE` của hook `window.fetch` thêm `assets/(moduleUi|ui)/`.

## Đã triển khai (vht-web và vht-logic, `/home/pirate/www/T9NuoYa/`)
| File | gốc | mới |
|---|---|---|
| `rf/Main.swf` | 4ed5b4f9… (vht-logic: f70b8285…) | 4b82f906995d8e120bc64b0a6613c9a8 |
| `assets/modules/RedPaperModule.swf` | 5e358abe… | 5ce752d6e37c9302c883fb83750130a6 |
| `assets/moduleUi/swfs/redPaperModule.swf` | b319cbd8… | 4e20e4137a9697d794ab25918ba98b78 |
| `assets/ui/UIAsset.swf` | 109f75d1… | b1412fe2a3cb879550c47c7e44b6aec2 |
| `T9NuoYa_ruffle.html` | cbb9a1c4… | 07ce5eb5… (sau đó phiên font IBM Plex sửa tiếp, giữ nguyên regex mới) |

Bản gốc: `_backups/redpaper-vi-20261209/`.

## Kiểm thử trong game (tportal1, localhost, 2026-12-09 ~14:45 UTC)
- Thanh hoạt động hiện "Lì xì ngày lễ" và "Năm mới đại cát". Trạng thái di chuột đúng. Tooltip: "Lì xì ngày lễ" / "Năm mới đại cát".
  Nút Xì dách không bật trên thanh nên chỉ kiểm tra qua ảnh xuất lại.
- Cửa sổ Lì xì ngày lễ (100%): toàn tiếng Việt, không tràn. Dòng thời gian "Thời gian HĐ: 10:00 07/02/2016 - 00:00 15/02/2099"
  nằm gọn trong khung. Bấm đổi loại thì hiện "LX thường" / "Mỗi bao" / "※Chọn số bao lì xì và số vàng mỗi bao".
- Cửa sổ "LX của tôi": tab "Đã nhận" / "Đã phát" và dòng "※Bấm Gửi lại…" là tiếng Việt. Tài khoản thử chưa có lì xì nên danh sách trống.
- Chữ dùng `format_0xf3fa37_12px` (nút LX may mắn, LX của tôi, Nạp thẻ, dòng ※) vẫn hiện bằng font hệ thống cũ, nhỏ và giãn chữ.
  Lỗi này có từ trước (nút "Nạp thẻ" cũng vậy) và thuộc phạm vi phiên font IBM Plex Sans.

## Còn chữ Trung (chưa sửa)
- Gói ngôn ngữ Main.swf còn ~330 chuỗi Trung. Nhiều nhất: `peakednessModule` (74, cửa sổ Xì dách gần như toàn tiếng Trung),
  `peakFightRank` (63), `pertnerOrdeal` (39), `peakKingFight` (39), `PeakFightActivity` (33), `mail` (16),
  `Strengthen` (13), `expeditionWorld` (11), `townTeamFight` (10), `treasureReborn` (8). Sửa tiếp bằng cách thêm khoá vào `patch_lang.py`.
- Ảnh tiêu đề popup "Lễ bao nạp thẻ" còn chữ "终极战船".
- Màn hình tải đầu (`loading.swf`) hiện "正在加载许多有意思的事情…".
