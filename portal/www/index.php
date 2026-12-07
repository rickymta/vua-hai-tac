<?php
require_once dirname(__FILE__) . '/portal/lib/wallet.php';
PortalSession::start();
$acc = null;
try {
    $acc = PortalSession::account();
} catch (Exception $e) {
    error_log('portal index: ' . $e->getMessage());
}
$v = '20261206a'; // đổi khi sửa portal.css/portal.js để trình duyệt tải bản mới
?><!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Vua Hải Tặc – Phiên bản Offline</title>
<link rel="icon" href="/portal/img/favicon.ico">
<link rel="stylesheet" href="/portal/portal.css?v=<?php echo $v ?>">
</head>
<body>
<header class="topnav">
    <a class="brand" href="/"><img src="/portal/img/swords.png" alt="">VUA HẢI TẶC</a>
    <span class="spacer"></span>
    <div id="navGuest" <?php echo $acc ? 'hidden' : '' ?>>
        <button class="btn ghost" data-act="login">Đăng nhập</button>
        <button class="btn" data-act="register">Đăng ký</button>
    </div>
    <div id="navUser" class="userchip" <?php echo $acc ? '' : 'hidden' ?>>
        <span class="name" data-bind="name"><?php echo $acc ? portal_h($acc['name']) : '' ?></span>
        <span class="xu" data-bind="xu"><?php echo $acc ? number_format((int)$acc['dj'], 0, ',', '.') : '0' ?></span>
        <button class="btn small" data-act="wallet">Nạp xu</button>
        <button class="btn ghost small" data-act="logout">Thoát</button>
    </div>
</header>

<section class="hero">
    <img class="char left" src="/portal/img/hero-left.png" alt="">
    <img class="char right" src="/portal/img/hero-right.png" alt="">
    <div class="hero-center">
        <h1 class="title">VUA HẢI TẶC</h1>
        <p class="tagline">Giương buồm ra khơi, chiêu mộ đồng đội, tranh đoạt kho báu của biển cả.</p>
        <button class="btn-play" data-act="play"><img src="/portal/img/swords.png" alt="">CHƠI NGAY</button>

        <div id="accountCard" class="account-card" <?php echo $acc ? '' : 'hidden' ?>>
            <div class="row">
                <div class="hello">Xin chào, <b data-bind="name"><?php echo $acc ? portal_h($acc['name']) : '' ?></b></div>
                <div class="xu" data-bind="xu"><?php echo $acc ? number_format((int)$acc['dj'], 0, ',', '.') : '0' ?></div>
            </div>
            <div class="charline" data-bind="char">&nbsp;</div>
            <div class="actions">
                <button class="btn" data-act="wallet" data-tab="card">Nạp thẻ</button>
                <button class="btn" data-act="wallet" data-tab="transfer">Chuyển vàng</button>
                <button class="btn ghost" data-act="wallet" data-tab="history">Lịch sử</button>
                <button class="btn ghost" data-act="password">Mật khẩu</button>
            </div>
        </div>
        <div id="guestLinks" class="hero-links" <?php echo $acc ? 'hidden' : '' ?>>
            <button class="btn ghost" data-act="register">Tạo tài khoản mới</button>
            <button class="btn ghost" data-act="login">Đã có tài khoản</button>
        </div>
    </div>
</section>

<main class="section">
    <div class="features">
        <div class="feature"><b>Vào game một chạm</b><span>Đăng nhập xong là vào thẳng game ngay trong tab này.</span></div>
        <div class="feature"><b>Nạp thẻ tức thì</b><span>Nhập mã thẻ để nhận xu, rồi đổi xu thành vàng trong game (1 xu = <?php echo number_format(PortalConfig::GOLD_PER_XU, 0, ',', '.') ?> vàng).</span></div>
        <div class="feature"><b>Nạp ngay trong game</b><span>Nút "Nạp xu" ở thanh trên cùng khi đang chơi, không phải thoát game.</span></div>
    </div>
    <article class="paper">
        <h2>Tin cập nhật</h2>
        <h3>Nội dung mới</h3>
        <ul>
            <li>Tướng mới: Big Mom, Kaido hình người, Monkey D. Dragon, Tezoro, CP0 Lucci, CP0 Kaku, Hoàng hậu kimono, Luật quốc gia Wano, Chopper/Zoro/Kira quốc gia Wano, Kakutari, Quinn, Hanayo Nami, Germa Sanji, Gear 4 Snake Luffy, Gear 4 Ape Luffy, Jack, Kozuki Oden, Kim Sư Tử Shiki; hình ảnh mới cho Marco, Enel, Nami, Mắt Diều Hâu và nhiều đồng đội khác.</li>
            <li>Thú cưỡi mới: Shimanu, Komachiyo, Zeus và Prometheus.</li>
            <li>Boss thế giới đã được sửa; giờ sự kiện mở vào mỗi buổi chiều và tối.</li>
            <li>Bản đồ đêm Giáng Sinh đã được sửa, ngày nào cũng đủ lương thực và pháo.</li>
        </ul>
        <h3>Lỗi đã biết</h3>
        <ul>
            <li>Đừng đổi đội hình ngay trước khi rời đấu trường, nếu không đấu trường có thể không hiện.</li>
            <li>Sau khi mở Trái Ác Quỷ, cần thoát game rồi vào lại.</li>
            <li>Không để số Berry vượt quá 2,1 tỷ.</li>
            <li>Màn Huấn luyện có thể không hiện đồng đội đang huấn luyện.</li>
            <li>Một số sự kiện chưa hoạt động.</li>
        </ul>
    </article>
</main>
<footer class="footer">Vua Hải Tặc · Phiên bản Offline</footer>

<script src="/portal/portal.js?v=<?php echo $v ?>"></script>
<script>
(function () {
    var P = window.Portal;
    function goPlay() { location.href = "/play.php"; }

    function render(acc) {
        document.getElementById("navGuest").hidden = !!acc;
        document.getElementById("navUser").hidden = !acc;
        document.getElementById("accountCard").hidden = !acc;
        document.getElementById("guestLinks").hidden = !!acc;
        if (!acc) { return; }
        document.querySelectorAll('[data-bind="name"]').forEach(function (e) { e.textContent = acc.name; });
        document.querySelectorAll('[data-bind="xu"]').forEach(function (e) { e.textContent = P.fmt(acc.xu); });
        var c = acc.character;
        document.querySelector('[data-bind="char"]').textContent = c
            ? "Nhân vật: " + c.name + " · Cấp " + c.level + " · " + P.fmt(c.gold) + " vàng"
            : "Chưa có nhân vật – bấm CHƠI NGAY để tạo nhân vật.";
    }
    P.onAccount(render);

    document.addEventListener("click", function (e) {
        var b = e.target.closest("[data-act]");
        if (!b) { return; }
        var act = b.dataset.act;
        if (act === "play") {
            if (P.state.account) { goPlay(); } else { P.openAuth("login", goPlay); }
        } else if (act === "login" || act === "register") {
            // Tài khoản mới thì việc tiếp theo là tạo nhân vật: đăng ký xong vào thẳng game.
            P.openAuth(act, act === "register" ? goPlay : null);
        } else if (act === "wallet") {
            P.openWallet(b.dataset.tab);
        } else if (act === "password") {
            P.openPassword();
        } else if (act === "logout") {
            P.logout();
        }
    });

    P.load().then(function () {
        // /?play=1 (từ trang chơi khi chưa đăng nhập): mở hộp đăng nhập rồi vào game.
        if (/[?&]play=1/.test(location.search) && !P.state.account) { P.openAuth("login", goPlay); }
    });
})();
</script>
</body>
</html>
