# Chuyển sinh đồng đội "không hoạt động" (2026-12-09)

## Hiện tượng
Cửa sổ Huấn luyện partner: "Cấp C.sinh 0"; bấm C.sinh thì có vẻ không có gì xảy ra, bấm tiếp thì không được.

## Nguyên nhân
- Server chạy đúng: `hero.rebirth` trả `ok`, ba đồng đội của uid 25600 đã chuyển sinh 2 lần mỗi người (`t_hero.rebirthNum = 2`). Các lần sau bị từ chối (`fail to rebirth … level is not enough`) vì lần 3 cần cấp 60 mà sau chuyển sinh cấp đồng đội tụt xuống.
- Ô "Cấp C.sinh" là **cấp cần cho lần chuyển sinh kế tiếp**, client lấy từ `zhuanshengbiao.xml` (trong `xmls.txt`, dữ liệu đúng: lần 1 cấp 50, lần 2 cấp 55…) qua `HeroDataUtil.getHeroReBirthRequireLevel`, viết bằng bộ lọc E4X `children().(@num == num)`. Dưới Ruffle bộ lọc này không khớp gì nên trả 0. Vì yêu cầu là 0, client tưởng đồng đội luôn đủ cấp, gửi yêu cầu liên tục, tự tính lại cấp sai và không bao giờ hiện số lần đã chuyển sinh.

## Sửa
`ruffle/patches/game/data/group/HeroDataUtil.as`: `getHeroReBirthRequireLevel`, `getHeroLevelMaxReBirth`, `getHeroRebirthRequireItems` viết lại bằng vòng lặp thường thay cho bộ lọc E4X. Main.swf build lại (d8ef922a, gồm cả bản vá cống hiến công hội).

## Chưa kiểm
Không vào game thử được (khung trình duyệt tích hợp bị ẩn, game mất kết nối). Người dùng F5 rồi mở Huấn luyện partner: Kaido/Rayleigh (đã chuyển sinh 2 lần) phải hiện "Cấp C.sinh 60".
