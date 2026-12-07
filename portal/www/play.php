<?php
/** Trang chơi: game trong cùng tab, thanh công cụ mảnh ở trên (nạp xu, toàn màn hình, thoát). */
require_once dirname(__FILE__) . '/portal/lib/wallet.php';
PortalSession::start();
$acc = PortalSession::account();
if (!$acc) {
    header('Location: /?play=1');
    exit;
}
$gameUrl = '/T9NuoYa/T9NuoYa_ruffle.html?sid=' . (int)$acc['id'];
$v = '20261206a';
?><!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="utf-8">
<title>Vua Hải Tặc</title>
<link rel="icon" href="/portal/img/favicon.ico">
<link rel="stylesheet" href="/portal/portal.css?v=<?php echo $v ?>">
</head>
<body class="play">
<div class="playbar" id="playbar">
    <a class="brand" href="/" data-act="home"><img src="/portal/img/swords.png" alt="">VUA HẢI TẶC</a>
    <span class="spacer"></span>
    <span class="who"><b data-bind="name"><?php echo portal_h($acc['name']) ?></b> · <span class="xu" data-bind="xu"><?php echo number_format((int)$acc['dj'], 0, ',', '.') ?></span></span>
    <button class="btn small" data-act="wallet">Nạp xu</button>
    <button class="btn ghost small" data-act="fullscreen" title="Toàn màn hình (F11)">Toàn màn hình</button>
    <button class="btn ghost small" data-act="hidebar" title="Ẩn thanh này">Ẩn</button>
    <button class="btn ghost small" data-act="home">Trang chủ</button>
    <button class="btn red small" data-act="logout">Thoát</button>
</div>
<button class="bar-toggle" id="barToggle" data-act="hidebar" title="Hiện/ẩn thanh công cụ" hidden>▼</button>
<iframe class="game-frame" id="game" src="<?php echo portal_h($gameUrl) ?>" allow="fullscreen; autoplay; clipboard-read; clipboard-write" allowfullscreen></iframe>

<script src="/portal/portal.js?v=<?php echo $v ?>"></script>
<script>
(function () {
    var P = window.Portal;
    var frame = document.getElementById("game");

    P.onAccount(function (acc) {
        if (!acc) { location.href = "/"; return; }
        document.querySelectorAll('[data-bind="name"]').forEach(function (e) { e.textContent = acc.name; });
        document.querySelectorAll('[data-bind="xu"]').forEach(function (e) { e.textContent = P.fmt(acc.xu); });
    });

    function setBar(hidden) {
        document.body.classList.toggle("bar-hidden", hidden);
        document.getElementById("playbar").hidden = hidden;
        document.getElementById("barToggle").hidden = !hidden;
        try { localStorage.setItem("vhtBarHidden", hidden ? "1" : ""); } catch (e) {}
        // Trang game tự canh cỡ theo cửa sổ của nó; báo cho nó biết khung vừa đổi cỡ.
        try { frame.contentWindow.dispatchEvent(new Event("resize")); } catch (e) {}
    }
    try { if (localStorage.getItem("vhtBarHidden")) { setBar(true); } } catch (e) {}

    function leave(url, ask) {
        if (!confirm(ask)) { return; }
        location.href = url;
    }

    document.addEventListener("click", function (e) {
        var b = e.target.closest("[data-act]");
        if (!b) { return; }
        e.preventDefault();
        var act = b.dataset.act;
        if (act === "wallet") {
            P.openWallet();
        } else if (act === "fullscreen") {
            if (document.fullscreenElement) { document.exitFullscreen(); }
            else { document.documentElement.requestFullscreen().catch(function () {}); }
        } else if (act === "hidebar") {
            setBar(!document.body.classList.contains("bar-hidden"));
        } else if (act === "home") {
            leave("/", "Rời game và về trang chủ?");
        } else if (act === "logout") {
            if (confirm("Thoát game và đăng xuất?")) { P.logout().then(function () { location.href = "/"; }); }
        }
    });

    // Bảng nạp đóng lại thì trả bàn phím cho game.
    var close = P.closeModal;
    P.closeModal = function () { close(); frame.focus(); };

    // Cập nhật số dư mỗi khi quay lại tab.
    document.addEventListener("visibilitychange", function () { if (!document.hidden) { P.load(); } });
    P.load();
    frame.focus();
})();
</script>
</body>
</html>
