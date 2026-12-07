/* Portal Vua Hải Tặc: gọi API, hộp đăng nhập/đăng ký, bảng nạp xu. Dùng chung cho / và /play.php. */
(function () {
    "use strict";

    var state = { csrf: "", account: null, goldPerXu: 10000, maxTransferXu: 200000 };
    var listeners = [];

    function fmt(n) {
        return Math.round(Number(n) || 0).toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
    }

    function esc(s) {
        return String(s == null ? "" : s).replace(/[&<>"']/g, function (c) {
            return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c];
        });
    }

    function api(action, body) {
        var opts = { credentials: "same-origin", headers: {} };
        if (body !== undefined) {
            opts.method = "POST";
            opts.headers["Content-Type"] = "application/json";
            opts.headers["X-CSRF"] = state.csrf;
            opts.body = JSON.stringify(body);
        }
        return fetch("/portal/api.php?a=" + action, opts).then(function (r) {
            return r.json().catch(function () { return { ok: false, error: "Máy chủ đang bận, thử lại sau." }; });
        }, function () {
            return { ok: false, error: "Không kết nối được máy chủ." };
        }).then(function (d) {
            if (d && d.csrf) { state.csrf = d.csrf; }
            if (d && d.ok && "account" in d) { setAccount(d.account, d); }
            return d;
        });
    }

    function setAccount(acc, d) {
        state.account = acc;
        if (d) {
            if (d.goldPerXu) { state.goldPerXu = d.goldPerXu; }
            if (d.maxTransferXu) { state.maxTransferXu = d.maxTransferXu; }
        }
        listeners.forEach(function (fn) { fn(state.account); });
    }

    function toast(text) {
        var t = document.createElement("div");
        t.className = "toast";
        t.textContent = text;
        document.body.appendChild(t);
        setTimeout(function () { t.remove(); }, 2600);
    }

    // ---------- Hộp thoại ----------
    var openModal = null;

    function modal(title, tabs, active, render) {
        closeModal();
        var bg = document.createElement("div");
        bg.className = "modal-bg";
        bg.innerHTML =
            '<div class="modal" role="dialog" aria-modal="true">' +
            '<div class="modal-head"><h3></h3><button class="modal-close" title="Đóng" aria-label="Đóng">×</button></div>' +
            (tabs ? '<div class="tabs"></div>' : "") +
            '<div class="modal-body"></div></div>';
        bg.querySelector("h3").textContent = title;
        var body = bg.querySelector(".modal-body");
        var tabBar = bg.querySelector(".tabs");

        function show(key) {
            if (tabBar) {
                Array.prototype.forEach.call(tabBar.children, function (b) {
                    b.classList.toggle("active", b.dataset.key === key);
                });
            }
            body.innerHTML = "";
            render(key, body, show);
            var first = body.querySelector("input");
            if (first) { first.focus(); }
        }
        if (tabs) {
            tabs.forEach(function (t) {
                var b = document.createElement("button");
                b.className = "tab";
                b.dataset.key = t[0];
                b.textContent = t[1];
                b.onclick = function () { show(t[0]); };
                tabBar.appendChild(b);
            });
        }
        bg.addEventListener("mousedown", function (e) { if (e.target === bg) { closeModal(); } });
        bg.querySelector(".modal-close").onclick = closeModal;
        document.body.appendChild(bg);
        openModal = bg;
        show(active);
    }

    function closeModal() {
        if (openModal) { openModal.remove(); openModal = null; }
    }

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") { closeModal(); }
    });

    /** A form: fields [{name,label,type,hint,cls,value}], a submit label, and onSubmit(values) -> Promise. */
    function form(body, fields, submitText, onSubmit, after) {
        var f = document.createElement("form");
        f.autocomplete = "on";
        var msg = document.createElement("div");
        msg.className = "msg";
        msg.hidden = true;
        f.appendChild(msg);
        fields.forEach(function (fd) {
            var w = document.createElement("div");
            w.className = "field";
            w.innerHTML = '<label></label><input>' + (fd.hint ? '<div class="hint"></div>' : "");
            w.querySelector("label").textContent = fd.label;
            var inp = w.querySelector("input");
            inp.name = fd.name;
            inp.type = fd.type || "text";
            if (fd.autocomplete) { inp.autocomplete = fd.autocomplete; }
            if (fd.cls) { inp.className = fd.cls; }
            if (fd.value != null) { inp.value = fd.value; }
            if (fd.placeholder) { inp.placeholder = fd.placeholder; }
            if (fd.inputmode) { inp.inputMode = fd.inputmode; }
            if (fd.hint) { w.querySelector(".hint").textContent = fd.hint; }
            if (fd.onInput) { inp.addEventListener("input", function () { fd.onInput(inp); }); }
            f.appendChild(w);
        });
        if (after) { after(f); }
        var btn = document.createElement("button");
        btn.className = "btn block";
        btn.type = "submit";
        btn.textContent = submitText;
        f.appendChild(btn);
        f.onsubmit = function (e) {
            e.preventDefault();
            var values = {};
            fields.forEach(function (fd) { values[fd.name] = f.elements[fd.name].value; });
            btn.disabled = true;
            msg.hidden = true;
            Promise.resolve(onSubmit(values)).then(function (res) {
                btn.disabled = false;
                if (res && res.ok === false) {
                    msg.className = "msg err";
                    msg.textContent = res.error || "Có lỗi xảy ra.";
                    msg.hidden = false;
                } else if (res && res.message) {
                    msg.className = "msg ok";
                    msg.textContent = res.message;
                    msg.hidden = false;
                }
            });
        };
        body.appendChild(f);
        return f;
    }

    // ---------- Đăng nhập / đăng ký ----------
    function openAuth(tab, afterLogin) {
        modal("Tài khoản", [["login", "Đăng nhập"], ["register", "Đăng ký"], ["recover", "Quên mật khẩu"]], tab || "login",
            function (key, body, show) {
                if (key === "login") {
                    form(body, [
                        { name: "name", label: "Tên tài khoản", autocomplete: "username" },
                        { name: "password", label: "Mật khẩu", type: "password", autocomplete: "current-password" }
                    ], "Đăng nhập", function (v) {
                        return api("login", v).then(function (d) {
                            if (d.ok) { done(); }
                            return d;
                        });
                    }, null);
                    var p = document.createElement("p");
                    p.className = "center";
                    p.innerHTML = 'Chưa có tài khoản? <button class="small-link" type="button">Đăng ký ngay</button>';
                    p.querySelector("button").onclick = function () { show("register"); };
                    body.appendChild(p);
                } else if (key === "register") {
                    form(body, [
                        { name: "name", label: "Tên tài khoản", autocomplete: "username", hint: "4–20 ký tự: chữ không dấu, số, dấu gạch dưới." },
                        { name: "password", label: "Mật khẩu", type: "password", autocomplete: "new-password", hint: "Ít nhất 6 ký tự." },
                        { name: "password2", label: "Nhập lại mật khẩu", type: "password", autocomplete: "new-password" },
                        { name: "scode", label: "Mã bảo mật", type: "password", autocomplete: "off", hint: "Ít nhất 6 ký tự. Dùng để lấy lại mật khẩu khi quên, hãy ghi nhớ." }
                    ], "Tạo tài khoản và vào game", function (v) {
                        if (v.password !== v.password2) { return { ok: false, error: "Hai lần nhập mật khẩu không khớp." }; }
                        return api("register", { name: v.name, password: v.password, scode: v.scode }).then(function (d) {
                            if (d.ok) { done(); }
                            return d;
                        });
                    }, null);
                } else {
                    form(body, [
                        { name: "name", label: "Tên tài khoản", autocomplete: "username" },
                        { name: "scode", label: "Mã bảo mật", type: "password", autocomplete: "off" },
                        { name: "password", label: "Mật khẩu mới", type: "password", autocomplete: "new-password", hint: "Ít nhất 6 ký tự." }
                    ], "Đặt lại mật khẩu", function (v) {
                        return api("recover", v).then(function (d) {
                            if (d.ok) {
                                toast(d.message);
                                show("login");
                                var n = openModal && openModal.querySelector('input[name="name"]');
                                if (n) { n.value = v.name; }
                            }
                            return d;
                        });
                    }, null);
                }
            });

        function done() {
            closeModal();
            if (afterLogin) { afterLogin(); }
        }
    }

    // ---------- Nạp xu ----------
    function openWallet(tab) {
        if (!state.account) { openAuth("login", function () { openWallet(tab); }); return; }
        modal("Nạp xu", [["card", "Nạp thẻ"], ["transfer", "Chuyển vào game"], ["history", "Lịch sử"]], tab || "card",
            function (key, body, show) {
                var bal = document.createElement("div");
                bal.className = "balance-box";
                bal.innerHTML = '<span>Số dư</span><span class="xu"></span>';
                bal.querySelector(".xu").textContent = fmt(state.account.xu);
                body.appendChild(bal);
                var refreshBal = function () { bal.querySelector(".xu").textContent = fmt(state.account ? state.account.xu : 0); };

                if (key === "card") {
                    form(body, [{
                        name: "code", label: "Mã thẻ nạp", cls: "code-input", autocomplete: "off",
                        placeholder: "XXXX-XXXX-XXXX-XXXX",
                        hint: "Nhận mã thẻ từ quản trị viên. Nạp xong có thể chuyển ngay xu thành vàng trong game.",
                        onInput: function (inp) {
                            var raw = inp.value.toUpperCase().replace(/[^A-Z0-9]/g, "").slice(0, 16);
                            inp.value = raw.replace(/(.{4})(?=.)/g, "$1-");
                        }
                    }], "Nạp thẻ", function (v) {
                        return api("redeem", { code: v.code }).then(function (d) {
                            if (d.ok) {
                                refreshBal();
                                var f = body.querySelector("form");
                                f.elements.code.value = "";
                                var go = document.createElement("p");
                                go.className = "center";
                                go.innerHTML = '<button class="btn small" type="button">Chuyển xu vào game ngay</button>';
                                go.querySelector("button").onclick = function () { show("transfer"); };
                                body.appendChild(go);
                            }
                            return d;
                        });
                    }, null);
                } else if (key === "transfer") {
                    var ch = state.account.character;
                    if (!ch) {
                        body.insertAdjacentHTML("beforeend",
                            '<div class="msg err">Tài khoản chưa có nhân vật. Hãy vào game tạo nhân vật trước, sau đó quay lại chuyển vàng.</div>');
                        return;
                    }
                    var info = document.createElement("p");
                    info.innerHTML = "Nhân vật: <b></b> · Cấp <b></b>";
                    info.querySelectorAll("b")[0].textContent = ch.name;
                    info.querySelectorAll("b")[1].textContent = ch.level;
                    body.appendChild(info);
                    var eq;
                    var f = form(body, [{
                        name: "xu", label: "Số xu muốn chuyển", inputmode: "numeric", autocomplete: "off",
                        onInput: function (inp) { inp.value = inp.value.replace(/\D/g, ""); update(inp.value); }
                    }], "Chuyển vào game", function (v) {
                        return api("transfer", { xu: parseInt(v.xu, 10) || 0 }).then(function (d) {
                            if (d.ok) { refreshBal(); f.elements.xu.value = ""; update(""); }
                            return d;
                        });
                    }, function (formEl) {
                        eq = document.createElement("div");
                        eq.className = "equals";
                        var q = document.createElement("div");
                        q.className = "quick";
                        [10, 100, 1000, "all"].forEach(function (n) {
                            var b = document.createElement("button");
                            b.type = "button";
                            b.className = "btn ghost small";
                            b.textContent = n === "all" ? "Tất cả" : fmt(n);
                            b.onclick = function () {
                                var val = n === "all" ? Math.min(state.account.xu, state.maxTransferXu) : n;
                                formEl.elements.xu.value = val;
                                update(val);
                            };
                            q.appendChild(b);
                        });
                        formEl.querySelector(".field").appendChild(q);
                        formEl.appendChild(eq);
                    });
                    function update(v) {
                        var n = parseInt(v, 10) || 0;
                        eq.innerHTML = "Nhận được <b>" + fmt(n * state.goldPerXu) + "</b> vàng (1 xu = " + fmt(state.goldPerXu) + " vàng)";
                    }
                    update("");
                } else {
                    var box = document.createElement("div");
                    box.className = "empty";
                    box.textContent = "Đang tải…";
                    body.appendChild(box);
                    api("history").then(function (d) {
                        if (!d.ok) { box.textContent = d.error; return; }
                        if (!d.items.length) { box.textContent = "Chưa có giao dịch nào."; return; }
                        var names = { card: "Nạp thẻ", transfer: "Chuyển vào game", refund: "Hoàn xu", bonus: "Quà", admin: "Quản trị viên" };
                        var rows = d.items.map(function (it) {
                            var t = new Date(it.created_at * 1000);
                            var when = ("0" + t.getDate()).slice(-2) + "/" + ("0" + (t.getMonth() + 1)).slice(-2) + " " +
                                ("0" + t.getHours()).slice(-2) + ":" + ("0" + t.getMinutes()).slice(-2);
                            return "<tr><td class='when'>" + when + "</td><td><b>" + esc(names[it.kind] || it.kind) + "</b><br>" +
                                esc(it.note || "") + "</td><td class='amt " + (it.amount >= 0 ? "plus'>+" : "minus'>") +
                                fmt(it.amount) + "</td></tr>";
                        });
                        box.outerHTML = "<table class='history'>" + rows.join("") + "</table>";
                    });
                }
            });
    }

    function openPassword() {
        modal("Đổi mật khẩu", null, "pw", function (key, body) {
            form(body, [
                { name: "old", label: "Mật khẩu hiện tại", type: "password", autocomplete: "current-password" },
                { name: "password", label: "Mật khẩu mới", type: "password", autocomplete: "new-password", hint: "Ít nhất 6 ký tự." },
                { name: "password2", label: "Nhập lại mật khẩu mới", type: "password", autocomplete: "new-password" }
            ], "Đổi mật khẩu", function (v) {
                if (v.password !== v.password2) { return { ok: false, error: "Hai lần nhập mật khẩu mới không khớp." }; }
                return api("password", { old: v.old, password: v.password }).then(function (d) {
                    if (d.ok) { closeModal(); toast(d.message); }
                    return d;
                });
            }, null);
        });
    }

    function logout() {
        return api("logout", {}).then(function () { setAccount(null); });
    }

    window.Portal = {
        state: state,
        fmt: fmt,
        api: api,
        toast: toast,
        onAccount: function (fn) { listeners.push(fn); },
        load: function () { return api("me"); },
        openAuth: openAuth,
        openWallet: openWallet,
        openPassword: openPassword,
        closeModal: closeModal,
        logout: logout
    };
})();
