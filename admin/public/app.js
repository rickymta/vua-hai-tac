/* VHT Quản trị - ứng dụng một trang, JavaScript thuần (không framework, không CDN).
 * Mọi dữ liệu từ máy chủ/người dùng được đưa vào trang bằng textContent (qua hàm h), không chèn HTML thô. */
(function () {
  'use strict';

  var HAKI_NOTE = 'Giá trị hiển thị là chỉ số thấp nhất trong 5 chỉ số haki; cộng/trừ áp dụng cho cả 5 chỉ số.';
  var GROUPS = [
    ['resource', 'Tài nguyên'],
    ['secondary', 'Tài nguyên phụ'],
    ['mail', 'Vật phẩm & thư'],
    ['grant', 'Cấp thẳng'],
    ['hero', 'Tướng'],
    ['reset', 'Đặt lại'],
    ['level', 'Nâng cấp']
  ];
  var MIN_PASSWORD = 8;

  var S = {
    csrf: null,
    user: null,
    actions: null,
    returnHash: null,   // hash cần quay lại sau khi đăng nhập
    viewReady: false,   // màn hình có ô nhập dở đã dựng xong (được giữ lại khi đăng nhập lại)
    resume: false,      // true: sau đăng nhập giữ nguyên màn hình đang dựng dở
    rendered: null,     // hash của màn hình đang nằm trong #view
    token: 0,           // tăng mỗi lần dựng màn hình, để bỏ kết quả của lần dựng cũ
    playerSearch: { q: '', page: 1, sort: 'uid' },
    logFilter: null,
    cards: { batch: '', status: '', page: 1 },
    categories: null    // danh mục nhóm vật phẩm (tải một lần)
  };

  /* ---------- tiện ích DOM ---------- */

  // h('div', {class:'x', text:'...', on:{click:fn}, value:'..'}, [con...])
  function h(tag, props, kids) {
    var el = document.createElement(tag);
    var k;
    props = props || {};
    for (k in props) {
      if (!Object.prototype.hasOwnProperty.call(props, k)) { continue; }
      var v = props[k];
      if (v === null || v === undefined || v === false) { continue; }
      if (k === 'class') { el.className = v; }
      else if (k === 'text') { el.textContent = v; }
      else if (k === 'on') {
        for (var ev in v) { if (Object.prototype.hasOwnProperty.call(v, ev)) { el.addEventListener(ev, v[ev]); } }
      }
      else if (k === 'value' || k === 'checked' || k === 'disabled' || k === 'hidden' || k === 'selected') { el[k] = v; }
      else { el.setAttribute(k, v === true ? '' : String(v)); }
    }
    add(el, kids);
    return el;
  }

  function add(el, kids) {
    if (kids === null || kids === undefined || kids === false) { return; }
    if (Array.isArray(kids)) {
      for (var i = 0; i < kids.length; i++) { add(el, kids[i]); }
    } else if (typeof kids === 'string' || typeof kids === 'number') {
      el.appendChild(document.createTextNode(String(kids)));
    } else {
      el.appendChild(kids);
    }
  }

  function clear(el) {
    while (el.firstChild) { el.removeChild(el.firstChild); }
  }

  function $(id) { return document.getElementById(id); }

  function fmt(n) {
    if (n === null || n === undefined || n === '') { return '—'; }
    if (typeof n !== 'number') { n = Number(n); }
    if (isNaN(n)) { return '—'; }
    return n.toLocaleString('vi-VN');
  }

  function fmtTime(ts) {
    ts = Number(ts);
    if (!ts) { return '—'; }
    return new Date(ts * 1000).toLocaleString('vi-VN');
  }

  var VAL_NAMES = { red: 'đỏ', purple: 'tím', level: 'cấp', exp: 'kinh nghiệm', all_exp: 'tổng kinh nghiệm', all_levlup_exp: 'tổng kinh nghiệm' };

  // Giá trị before/after bất kỳ -> chuỗi hiển thị. Đối tượng phẳng toàn số: "đỏ 1.000, tím 2.000".
  function fmtVal(v) {
    if (v === null || v === undefined) { return '—'; }
    if (typeof v === 'number') { return fmt(v); }
    if (typeof v === 'string') { return v; }
    if (typeof v === 'object' && !Array.isArray(v)) {
      var keys = Object.keys(v);
      var flat = keys.length > 0 && keys.every(function (k) { return typeof v[k] === 'number'; });
      if (flat) { return keys.map(function (k) { return (VAL_NAMES[k] || k) + ' ' + fmt(v[k]); }).join(', '); }
    }
    try { return JSON.stringify(v); } catch (e) { return String(v); }
  }

  function debounce(fn, ms) {
    var t = null;
    return function () {
      var args = arguments, self = this;
      if (t) { clearTimeout(t); }
      t = setTimeout(function () { t = null; fn.apply(self, args); }, ms);
    };
  }

  function toast(msg, type, long) {
    var el = h('div', { class: 'alert alert-' + (type || 'info') + ' alert-dismissible', role: 'alert' }, [
      msg,
      h('a', { class: 'btn-close', 'aria-label': 'Đóng', href: '#', on: { click: function (e) { e.preventDefault(); remove(); } } })
    ]);
    function remove() { if (el.parentNode) { el.parentNode.removeChild(el); } }
    $('toasts').appendChild(el);
    setTimeout(remove, type === 'danger' || long ? 12000 : 6000);
  }

  /* ---------- API ---------- */

  function ApiError(status, message, data) {
    this.status = status;
    this.message = message;
    this.data = data;
  }

  function api(method, path, body) {
    var opts = { method: method, credentials: 'same-origin', headers: {} };
    if (S.csrf) { opts.headers['X-CSRF-Token'] = S.csrf; }
    if (body !== undefined && body !== null) {
      opts.headers['Content-Type'] = 'application/json';
      opts.body = JSON.stringify(body);
    }
    return fetch(path, opts).then(function (r) {
      return r.text().then(function (text) {
        var data = null;
        try { data = text ? JSON.parse(text) : null; } catch (e) { data = null; }
        if (r.ok) { return data; }
        var msg = data && data.error && data.error.message ? data.error.message : 'Lỗi máy chủ (' + r.status + ')';
        var err = new ApiError(r.status, msg, data);
        if (r.status === 401 && path.indexOf('/api/login.php') !== 0) {
          goLogin(true);
        }
        throw err;
      });
    }, function () {
      throw new ApiError(0, 'Không kết nối được máy chủ', null);
    });
  }

  function goLogin(resume) {
    var cur = location.hash || '#/';
    if (cur.indexOf('#/login') !== 0) { S.returnHash = cur; }
    S.csrf = null;
    S.resume = !!resume && S.viewReady;
    S.token++;
    if (location.hash !== '#/login') { location.hash = '#/login'; } else { route(); }
  }

  // Lỗi từ API khi người dùng bấm thao tác: 401 đã chuyển sang đăng nhập; còn lại báo lỗi.
  function reportError(e, box) {
    if (e && e.status === 401) {
      toast('Phiên đăng nhập đã hết hạn. Hãy đăng nhập lại, dữ liệu đang nhập vẫn được giữ; sau đó bấm lại thao tác.', 'warning');
      return;
    }
    var msg = e && e.message ? e.message : 'Có lỗi xảy ra';
    if (box) {
      clear(box);
      box.hidden = false;
      box.className = 'result alert alert-danger';
      box.textContent = msg;
    } else {
      toast(msg, 'danger');
    }
  }

  /* ---------- hộp xác nhận ---------- */

  // lines: mảng chuỗi. Trả Promise<boolean>.
  function confirmDialog(title, lines, okText, danger) {
    return new Promise(function (resolve) {
      var root = $('modal-root');
      function close(v) {
        document.removeEventListener('keydown', onKey);
        clear(root);
        resolve(v);
      }
      function onKey(e) { if (e.key === 'Escape') { close(false); } }
      var okBtn = h('button', { type: 'button', class: 'btn ' + (danger ? 'btn-danger' : 'btn-primary'), text: okText || 'Xác nhận', on: { click: function () { close(true); } } });
      var body = h('div', { class: 'modal-body' }, lines.map(function (l) { return h('div', { class: 'confirm-line', text: l }); }));
      clear(root);
      root.appendChild(h('div', { class: 'modal modal-blur show', tabindex: '-1', role: 'dialog', 'aria-modal': 'true' }, [
        h('div', { class: 'modal-dialog modal-dialog-centered', role: 'document' }, [
          h('div', { class: 'modal-content' }, [
            h('div', { class: 'modal-header' }, [
              h('h5', { class: 'modal-title', text: title }),
              h('button', { type: 'button', class: 'btn-close', 'aria-label': 'Đóng', on: { click: function () { close(false); } } })
            ]),
            body,
            h('div', { class: 'modal-footer' }, [
              h('button', { type: 'button', class: 'btn btn-link link-secondary', text: 'Hủy', on: { click: function () { close(false); } } }),
              okBtn
            ])
          ])
        ])
      ]));
      root.appendChild(h('div', { class: 'modal-backdrop fade show' }));
      document.addEventListener('keydown', onKey);
      okBtn.focus();
    });
  }

  /* ---------- thành phần dùng chung ---------- */

  function pager(page, total, perPage, go) {
    var pages = Math.max(1, Math.ceil(total / perPage));
    var ul = h('ul', { class: 'pagination m-0 ms-auto' });
    function item(label, p, disabled, active) {
      ul.appendChild(h('li', { class: 'page-item' + (disabled ? ' disabled' : '') + (active ? ' active' : '') }, [
        h('a', { class: 'page-link', href: '#', text: label, on: { click: function (e) { e.preventDefault(); if (!disabled && !active) { go(p); } } } })
      ]));
    }
    item('‹', page - 1, page <= 1, false);
    var from = Math.max(1, page - 2), to = Math.min(pages, page + 2);
    if (from > 1) { item('1', 1, false, page === 1); if (from > 2) { item('…', page, true, false); } }
    for (var p = from; p <= to; p++) { item(String(p), p, false, p === page); }
    if (to < pages) { if (to < pages - 1) { item('…', page, true, false); } item(String(pages), pages, false, page === pages); }
    item('›', page + 1, page >= pages, false);
    return h('div', { class: 'd-flex align-items-center' }, [
      h('p', { class: 'm-0 text-secondary', text: 'Tổng ' + fmt(total) + ' · trang ' + fmt(page) + '/' + fmt(pages) }),
      ul
    ]);
  }

  function field(label, input, hint) {
    return h('div', { class: 'mb-3' }, [
      h('label', { class: 'form-label', text: label }),
      input,
      hint ? h('div', { class: 'form-hint', text: hint }) : null
    ]);
  }

  function card(title, body, footer) {
    return h('div', { class: 'card' }, [
      title ? h('div', { class: 'card-header' }, [h('h3', { class: 'card-title', text: title })]) : null,
      h('div', { class: 'card-body' }, body),
      footer ? h('div', { class: 'card-footer' }, footer) : null
    ]);
  }

  // Nhóm vật phẩm: tải một lần rồi giữ lại.
  function loadCategories() {
    if (S.categories) { return Promise.resolve(S.categories); }
    return api('GET', '/api/catalog.php?kind=categories').then(function (d) {
      S.categories = (d.rows || []).filter(function (c) { return c.count > 0; });
      return S.categories;
    });
  }

  // Mục máy chủ có mà dữ liệu client (xmls.txt) không có: API gắn note "không có ở client".
  function noteBadge(r) {
    return r.note ? h('span', { class: 'badge bg-warning-lt ms-1', text: r.note }) : null;
  }

  // Ô tìm danh mục (items/heroes), chờ 250 ms sau phím cuối. onPick(row) khi chọn.
  // kind 'items': thêm hàng nút nhóm phía trên; chọn nhóm thì lọc theo nhóm (ô tìm rỗng hiện 30 mục đầu của nhóm).
  function catalogPicker(kind, placeholder, onPick) {
    var seq = 0;
    var cat = '';
    var list = h('div', { class: 'list-group search-results mt-1', hidden: true });
    var input = h('input', { type: 'search', class: 'form-control', placeholder: placeholder, autocomplete: 'off' });
    var catRow = kind === 'items' ? h('div', { class: 'cat-row mb-2' }) : null;
    var catNote = kind === 'items' ? h('div', { class: 'form-hint text-warning mb-2', hidden: true }) : null;
    function show(rows) {
      clear(list);
      if (!rows.length) {
        list.appendChild(h('div', { class: 'list-group-item text-secondary', text: 'Không có kết quả' }));
      }
      rows.forEach(function (r) {
        var id = kind === 'items' ? r.id : r.htid;
        list.appendChild(h('a', { class: 'list-group-item list-group-item-action', href: '#', on: {
          click: function (e) {
            e.preventDefault();
            list.hidden = true;
            onPick({ id: id, name: r.name });
          }
        } }, [r.name + ' ', h('span', { class: 'text-secondary', text: '(' + id + ')' }), noteBadge(r)]));
      });
      list.hidden = false;
    }
    var run = debounce(function () {
      var q = input.value.trim();
      var mine = ++seq;
      if (q === '' && !cat) { list.hidden = true; return; }
      var url = '/api/catalog.php?kind=' + kind + '&q=' + encodeURIComponent(q) + (cat ? '&cat=' + encodeURIComponent(cat) : '');
      api('GET', url).then(function (d) {
        if (mine === seq) { show(d.rows || []); }
      }, function (e) { if (mine === seq) { list.hidden = true; reportError(e); } });
    }, 250);
    input.addEventListener('input', run);
    if (catRow) {
      loadCategories().then(function (cats) {
        var btns = {};
        function pick(key, note) {
          cat = key;
          Object.keys(btns).forEach(function (k) { btns[k].className = 'btn btn-sm me-1 mb-1 ' + (k === key ? 'btn-primary' : 'btn-outline-secondary'); });
          catNote.textContent = note || '';
          catNote.hidden = !note;
          run();
        }
        function add1(key, label, note) {
          btns[key] = h('button', { type: 'button', class: 'btn btn-sm btn-outline-secondary me-1 mb-1', text: label, on: { click: function () { pick(key, note); } } });
          catRow.appendChild(btns[key]);
        }
        add1('', 'Tất cả', null);
        cats.forEach(function (c) { add1(c.key, c.label + ' (' + fmt(c.count) + ')', c.note); });
        pick('', null);
        list.hidden = true;
      }, function (e) { reportError(e); });
    }
    return { el: h('div', {}, [catRow, catNote, input, list]), input: input, hide: function () { list.hidden = true; } };
  }

  /* ---------- menu ---------- */

  function renderMenu(active) {
    var menu = $('menu');
    clear(menu);
    function item(href, label, key) {
      menu.appendChild(h('li', { class: 'nav-item' + (active === key ? ' active' : '') }, [
        h('a', { class: 'nav-link', href: href }, [h('span', { class: 'nav-link-title', text: label })])
      ]));
    }
    item('#/', 'Tổng quan', 'home');
    item('#/players', 'Người chơi', 'players');
    item('#/log', 'Nhật ký', 'log');
    item('#/cards', 'Thẻ nạp', 'cards');
    menu.appendChild(h('li', { class: 'nav-item-heading', text: 'Vận hành' }));
    item('#/activities', 'Hoạt động', 'activities');
    item('#/account', 'Tài khoản', 'account');
    menu.appendChild(h('li', { class: 'nav-item mt-3' }, [
      h('div', { class: 'px-3 small text-secondary', text: S.user ? 'Đăng nhập: ' + S.user : '' }),
      h('a', { class: 'nav-link', href: '#', on: { click: function (e) { e.preventDefault(); doLogout(); } } }, [h('span', { class: 'nav-link-title', text: 'Đăng xuất' })])
    ]));
  }

  function doLogout() {
    api('POST', '/api/logout.php', {}).then(function () {}, function () {}).then(function () {
      S.csrf = null; S.user = null; S.returnHash = '#/'; S.resume = false; S.rendered = null;
      clear($('view'));
      goLogin(false);
    });
  }

  function setTitle(t, actions) {
    $('page-title').textContent = t;
    var a = $('page-actions');
    clear(a);
    add(a, actions);
  }

  /* ---------- đăng nhập ---------- */

  function renderLogin() {
    $('shell').hidden = true;
    var box = $('login');
    box.hidden = false;
    // giữ ô đã gõ nếu form đã dựng
    if (box.firstChild) { return; }
    var err = h('div', { class: 'alert alert-danger', hidden: true, role: 'alert' });
    var user = h('input', { type: 'text', class: 'form-control', autocomplete: 'username', required: true });
    var pass = h('input', { type: 'password', class: 'form-control', autocomplete: 'current-password', required: true });
    var btn = h('button', { type: 'submit', class: 'btn btn-primary w-100', text: 'Đăng nhập' });
    var form = h('form', { class: 'card card-md', autocomplete: 'on', novalidate: true, on: {
      submit: function (e) {
        e.preventDefault();
        err.hidden = true;
        btn.disabled = true;
        api('POST', '/api/login.php', { username: user.value, password: pass.value }).then(function (d) {
          S.user = d.user; S.csrf = d.csrf;
          pass.value = '';
          var back = S.returnHash && S.returnHash.indexOf('#/login') !== 0 ? S.returnHash : '#/';
          S.returnHash = null;
          if (location.hash === back) { route(); } else { location.hash = back; }
        }, function (ex) {
          err.textContent = ex.message;
          err.hidden = false;
        }).then(function () { btn.disabled = false; });
      }
    } }, [
      h('div', { class: 'card-body' }, [
        h('h2', { class: 'card-title text-center mb-4', text: 'VHT Quản trị' }),
        err,
        field('Tên đăng nhập', user),
        field('Mật khẩu', pass),
        h('div', { class: 'form-footer' }, [btn])
      ])
    ]);
    box.appendChild(h('div', { class: 'container container-tight py-4' }, [form]));
    user.focus();
  }

  /* ---------- tổng quan ---------- */

  function viewHome(tok) {
    setTitle('Tổng quan');
    var view = $('view');
    clear(view);
    view.appendChild(h('div', { class: 'text-secondary', text: 'Đang tải…' }));
    api('GET', '/api/overview.php').then(function (d) {
      if (tok !== S.token) { return; }
      clear(view);
      var online = d.online === null || d.online === undefined
        ? h('div', {}, [h('div', { class: 'h1 mb-0', text: 'Không rõ' }), h('div', { class: 'text-danger small', text: d.online_error || 'Không lấy được số người online' })])
        : h('div', { class: 'h1 mb-0', text: fmt(d.online) });
      view.appendChild(h('div', { class: 'row row-cards mb-3' }, [
        h('div', { class: 'col-sm-6 col-lg-3' }, [h('div', { class: 'card card-sm' }, [h('div', { class: 'card-body' }, [h('div', { class: 'subheader', text: 'Đang online' }), online])])]),
        h('div', { class: 'col-sm-6 col-lg-3' }, [h('div', { class: 'card card-sm' }, [h('div', { class: 'card-body' }, [h('div', { class: 'subheader', text: 'Tổng số nhân vật' }), h('div', { class: 'h1 mb-0', text: fmt(d.characters) })])])])
      ]));
      view.appendChild(h('div', { class: 'card' }, [
        h('div', { class: 'card-header' }, [h('h3', { class: 'card-title', text: '10 thao tác gần nhất' }), h('div', { class: 'card-actions' }, [h('a', { href: '#/log', text: 'Xem nhật ký' })])]),
        logTable(d.recent || [])
      ]));
    }, function (e) { if (tok === S.token) { clear(view); reportError(e); view.appendChild(h('div', { class: 'alert alert-danger', text: e.message })); } });
  }

  /* ---------- người chơi ---------- */

  function viewPlayers(tok) {
    setTitle('Người chơi');
    var st = S.playerSearch;
    var view = $('view');
    clear(view);
    var q = h('input', { type: 'search', class: 'form-control', placeholder: 'Tìm theo tên nhân vật, uid, tên tài khoản', value: st.q });
    var sort = h('select', { class: 'form-select' }, [
      ['uid', 'Mã (uid) tăng dần'], ['-uid', 'Mã (uid) giảm dần'], ['uname', 'Tên nhân vật'],
      ['-level', 'Cấp cao nhất'], ['-vip', 'VIP cao nhất'], ['-belly_num', 'Nhiều bạc nhất'],
      ['-gold_num', 'Nhiều vàng nhất'], ['-last_login_time', 'Đăng nhập gần nhất']
    ].map(function (o) { return h('option', { value: o[0], text: o[1], selected: st.sort === o[0] }); }));
    var out = h('div', {});
    var form = h('form', { class: 'row g-2 mb-3', on: { submit: function (e) { e.preventDefault(); st.q = q.value.trim(); st.page = 1; load(); } } }, [
      h('div', { class: 'col-md' }, [q]),
      h('div', { class: 'col-md-3' }, [sort]),
      h('div', { class: 'col-auto' }, [h('button', { type: 'submit', class: 'btn btn-primary', text: 'Tìm' })])
    ]);
    sort.addEventListener('change', function () { st.sort = sort.value; st.page = 1; load(); });
    q.addEventListener('input', debounce(function () { if (st.q !== q.value.trim()) { st.q = q.value.trim(); st.page = 1; load(); } }, 250));
    view.appendChild(form);
    view.appendChild(out);
    var seq = 0;
    function load() {
      var mine = ++seq;
      var url = '/api/players.php?q=' + encodeURIComponent(st.q) + '&page=' + st.page + '&per_page=20&sort=' + encodeURIComponent(st.sort);
      api('GET', url).then(function (d) {
        if (tok !== S.token || mine !== seq) { return; }
        clear(out);
        var rows = d.rows || [];
        var tb = h('tbody');
        rows.forEach(function (r) {
          tb.appendChild(h('tr', {}, [
            h('td', {}, [h('a', { href: '#/player/' + r.uid, text: String(r.uid) })]),
            h('td', {}, [h('a', { href: '#/player/' + r.uid, text: r.uname })]),
            h('td', { text: r.account || '—' }),
            h('td', { class: 'num', text: fmt(r.level) }),
            h('td', { class: 'num', text: fmt(r.vip) }),
            h('td', { class: 'num', text: fmt(r.belly_num) }),
            h('td', { class: 'num', text: fmt(r.gold_num) }),
            h('td', { text: r.last_login_time ? fmtTime(r.last_login_time) : 'Chưa từng' }),
            h('td', { class: 'text-center' }, [onlineDot(r.online)])
          ]));
        });
        if (!rows.length) { tb.appendChild(h('tr', {}, [h('td', { colspan: '9', class: 'text-center text-secondary', text: 'Không có người chơi nào khớp' })])); }
        out.appendChild(h('div', { class: 'card' }, [
          h('div', { class: 'table-responsive' }, [h('table', { class: 'table table-vcenter card-table table-hover' }, [
            h('thead', {}, [h('tr', {}, ['uid', 'Nhân vật', 'Tài khoản', 'Cấp', 'VIP', 'Bạc', 'Vàng', 'Đăng nhập cuối', 'Online'].map(function (t, i) {
              return h('th', { text: t, class: i >= 3 && i <= 6 ? 'num' : '' });
            }))]),
            tb
          ])]),
          h('div', { class: 'card-footer' }, [pager(d.page, d.total, d.per_page, function (p) { st.page = p; load(); })])
        ]));
      }, function (e) { if (tok === S.token && mine === seq) { clear(out); reportError(e); out.appendChild(h('div', { class: 'alert alert-danger', text: e.message })); } });
    }
    load();
  }

  function onlineDot(on) {
    return h('span', { class: on ? 'dot-online' : 'dot-offline', title: on ? 'Đang online' : 'Không online', text: on ? '●' : '○' });
  }

  /* ---------- chi tiết người chơi ---------- */

  function groupList(actions) {
    var known = {}, list = [], extra = [];
    GROUPS.forEach(function (g) { known[g[0]] = true; list.push({ key: g[0], label: g[1] }); });
    actions.forEach(function (a) {
      if (!known[a.group]) { known[a.group] = true; extra.push({ key: a.group, label: a.group }); }
    });
    list = list.concat(extra);
    list.push({ key: '__detail', label: 'Chi tiết tài khoản' });
    return list;
  }

  // Giá trị hiện tại của một thao tác: {closed: true} khi người chơi chưa mở tính năng (máy chủ trả null);
  // value null khi không biết.
  function curInfo(ctx, def) {
    var p = ctx.player;
    function known(v) { return { closed: false, value: v === undefined ? null : v }; }
    function inObj(obj, k) {
      if (!obj || obj[k] === undefined) { return { closed: false, value: null }; }
      return obj[k] === null ? { closed: true, value: null } : { closed: false, value: obj[k] };
    }
    if (def.key === 'belly') { return known(p.belly_num); }
    if (def.key === 'gold') { return known(p.gold_num); }
    if (def.key === 'experience') { return known(p.experience_num); }
    if (def.key === 'prestige') { return known(p.prestige_num); }
    if (def.key === 'execution') { return known(p.cur_execution); }
    if (def.key === 'vip') { return known(p.vip); }
    if (def.key === 'xu') {
      // portal null: người chơi không có tài khoản portal -> khoá nút (closed) và báo riêng (noPortal).
      return p.portal ? known(p.portal.xu) : { closed: true, noPortal: true, value: null };
    }
    if (def.secondary) { return inObj(p.secondary, def.secondary); }
    if (def.stars) { return inObj(p.stars, def.stars); }
    if (def.level) { return inObj(p.levels, def.level); }
    return { closed: false, value: null };
  }

  function lvRange(a, b) { return a === b ? fmt(a) : fmt(a) + '–' + fmt(b); }

  // Chữ hiển thị sau "Hiện tại:".
  function curText(def, info) {
    if (info.noPortal) { return 'Không có tài khoản portal'; }
    if (info.closed) { return 'Chưa mở'; }
    var v = info.value;
    if (v === null) { return '—'; }
    if (typeof v === 'number') { return fmt(v); }
    if (def.level === 'partner_hero') {
      return fmt(v.count) + ' đồng đội, cấp ' + lvRange(v.min_level, v.max_level) + ', chuyển sinh ' + lvRange(v.min_rebirth, v.max_rebirth);
    }
    if (def.level === 'ship_tech') {
      return fmt(v.cabins) + ' phòng thuyền (cấp ' + lvRange(v.cabin_min, v.cabin_max) + '), ' + fmt(v.sci) + ' nghiên cứu' +
        (v.sci ? ' (cấp ' + lvRange(v.sci_min, v.sci_max) + ')' : '');
    }
    return fmtVal(v);
  }

  // Giống Actions::clampDelta ở máy chủ.
  function clampDelta(before, delta, max) {
    if (delta > 0) { return Math.min(before + delta, Math.max(before, max)); }
    if (delta < 0) { return Math.max(before + delta, 0); }
    return before;
  }

  function parseIntStrict(s) {
    s = String(s).trim();
    if (!/^-?[0-9]{1,16}$/.test(s)) { return null; }
    var n = parseInt(s, 10);
    return Math.abs(n) <= 9007199254740991 ? n : null;
  }

  function rangeText(def) {
    if (def.min === null || def.min === undefined || def.max === null || def.max === undefined) { return ''; }
    return 'Giới hạn: ' + fmt(def.min) + ' đến ' + fmt(def.max);
  }

  function viewPlayer(tok, uid) {
    var view = $('view');
    clear(view);
    setTitle('Người chơi ' + uid);
    view.appendChild(h('div', { class: 'text-secondary', text: 'Đang tải…' }));
    var ap = S.actions ? Promise.resolve(S.actions) : api('GET', '/api/actions.php').then(function (d) { S.actions = d.actions || []; return S.actions; });
    Promise.all([api('GET', '/api/player.php?uid=' + encodeURIComponent(uid)), ap]).then(function (r) {
      if (tok !== S.token) { return; }
      buildPlayer(view, uid, r[0].player, r[1]);
    }, function (e) {
      if (tok !== S.token) { return; }
      clear(view);
      view.appendChild(h('div', { class: 'alert alert-danger', text: e.message }));
      view.appendChild(h('a', { href: '#/players', text: '← Về danh sách người chơi' }));
    });
  }

  function buildPlayer(view, uid, player, actions) {
    var ctx = { uid: uid, player: player, updaters: [] };
    var header = h('div', {});
    function renderHeader() {
      clear(header);
      var p = ctx.player;
      setTitle(p.uname + ' (uid ' + p.uid + ')', [
        h('span', { class: 'me-2' }, [onlineDot(p.online), ' ', p.online ? 'đang online' : 'không online']),
        h('a', { class: 'btn btn-outline-secondary btn-sm', href: '#/log?uid=' + p.uid, text: 'Nhật ký người này' })
      ]);
      header.appendChild(h('div', { class: 'text-secondary mb-3', text:
        'Tài khoản: ' + (p.account || '—') + ' · Cấp ' + fmt(p.level) + ' · VIP ' + fmt(p.vip) +
        ' · Bạc ' + fmt(p.belly_num) + ' · Vàng ' + fmt(p.gold_num) }));
    }
    ctx.refresh = function () {
      return api('GET', '/api/player.php?uid=' + encodeURIComponent(uid)).then(function (d) {
        ctx.player = d.player;
        renderHeader();
        ctx.updaters.forEach(function (f) { f(); });
      }, function (e) { reportError(e); });
    };
    renderHeader();

    var groups = groupList(actions);
    var tabs = h('ul', { class: 'nav nav-tabs mb-3', role: 'tablist' });
    var panels = h('div', {});
    var tabEls = {}, panelEls = {};
    function select(key) {
      Object.keys(panelEls).forEach(function (k) {
        panelEls[k].hidden = k !== key;
        tabEls[k].className = 'nav-link' + (k === key ? ' active' : '');
      });
    }
    groups.forEach(function (g) {
      var defs = actions.filter(function (a) { return a.group === g.key; });
      if (g.key !== '__detail' && !defs.length) { return; }
      var a = h('a', { class: 'nav-link', href: '#', role: 'tab', text: g.label, on: { click: function (e) { e.preventDefault(); select(g.key); } } });
      tabEls[g.key] = a;
      tabs.appendChild(h('li', { class: 'nav-item', role: 'presentation' }, [a]));
      var panel = h('div', { class: 'row row-cards', hidden: true });
      if (g.key === '__detail') { panel.appendChild(detailPanel(ctx, actions)); }
      else { defs.forEach(function (d) { panel.appendChild(h('div', { class: d.kind === 'mail' ? 'col-lg-12' : 'col-lg-6' }, [actionCard(ctx, d)])); }); }
      panelEls[g.key] = panel;
      panels.appendChild(panel);
    });
    clear(view);
    view.appendChild(h('a', { href: '#/players', class: 'd-block mb-2', text: '← Danh sách người chơi' }));
    view.appendChild(header);
    view.appendChild(tabs);
    view.appendChild(panels);
    var first = null;
    for (var i = 0; i < groups.length; i++) { if (tabEls[groups[i].key]) { first = groups[i].key; break; } }
    if (first) { select(first); }
    S.viewReady = true;
  }

  function starText(v) {
    if (v === undefined) { return '—'; }
    return v === null ? 'Chưa mở' : 'đỏ ' + fmt(v.red) + ', tím ' + fmt(v.purple);
  }

  function detailPanel(ctx, actions) {
    var wrap = h('div', { class: 'col-12' });
    function render() {
      clear(wrap);
      var p = ctx.player;
      function kv(rows) {
        return h('table', { class: 'table table-sm card-table' }, [h('tbody', {}, rows.map(function (r) {
          return h('tr', {}, [h('td', { class: 'text-secondary', text: r[0] }), h('td', { class: r[2] ? 'num' : '', text: r[1] })]);
        }))]);
      }
      wrap.appendChild(h('div', { class: 'row row-cards' }, [
        h('div', { class: 'col-lg-4' }, [h('div', { class: 'card' }, [h('div', { class: 'card-header' }, [h('h3', { class: 'card-title', text: 'Thông tin' })]), kv([
          ['uid', String(p.uid)], ['Nhân vật', p.uname], ['Tài khoản', p.account || '—'], ['Cấp tướng chính', fmt(p.level), 1],
          ['VIP', fmt(p.vip), 1], ['Bạc', fmt(p.belly_num), 1], ['Vàng', fmt(p.gold_num), 1],
          ['Kinh nghiệm', fmt(p.experience_num), 1], ['Danh vọng', fmt(p.prestige_num), 1], ['Lực hoạt động', fmt(p.cur_execution), 1],
          ['Cấp tinh bàn', p.levels && p.levels.astrolabe === null ? 'Chưa mở' : fmt(p.levels ? p.levels.astrolabe : null), 1],
          ['Sao tầm bảo', starText(p.stars ? p.stars.treasure : undefined)], ['Sao chế đồ', starText(p.stars ? p.stars.smelting : undefined)],
          ['Đăng nhập cuối', p.last_login_time ? fmtTime(p.last_login_time) : 'Chưa từng'], ['Online', p.online ? 'Có' : 'Không']
        ])])]),
        h('div', { class: 'col-lg-4' }, [h('div', { class: 'card' }, [h('div', { class: 'card-header' }, [h('h3', { class: 'card-title', text: 'Chỉ số phụ' })]),
          kv(actions.filter(function (a) { return a.secondary; }).map(function (a) {
            var v = p.secondary ? p.secondary[a.secondary] : null;
            return [a.label + (a.secondary === 'haki' ? ' (thấp nhất trong 5 chỉ số)' : ''), v === null || v === undefined ? 'Chưa mở' : fmt(v), 1];
          })),
          h('div', { class: 'card-footer text-secondary small', text: HAKI_NOTE })
        ])]),
        h('div', { class: 'col-lg-4' }, [h('div', { class: 'card' }, [h('div', { class: 'card-header' }, [h('h3', { class: 'card-title', text: 'Tướng (' + (p.heroes || []).length + ')' })]),
          h('div', { class: 'table-responsive', style: 'max-height: 28rem; overflow-y: auto' }, [h('table', { class: 'table table-sm card-table' }, [
            h('thead', {}, [h('tr', {}, [h('th', { text: 'Tướng' }), h('th', { class: 'num', text: 'Mã' }), h('th', { class: 'num', text: 'Cấp' })])]),
            h('tbody', {}, (p.heroes || []).map(function (x) {
              return h('tr', {}, [h('td', { text: x.name || ('#' + x.htid) }), h('td', { class: 'num', text: String(x.htid) }), h('td', { class: 'num', text: fmt(x.level) })]);
            }))
          ])])
        ])])
      ]));
      wrap.appendChild(h('div', { class: 'card mt-3' }, [
        h('div', { class: 'card-header' }, [h('h3', { class: 'card-title', text: 'Xu (portal)' })]),
        p.portal
          ? [h('div', { class: 'card-body pb-2' }, [
              'Tài khoản portal: ', h('b', { text: p.portal.account_name }), ' (id ' + p.portal.account_id + ') · Số dư: ',
              h('b', { class: 'num', text: fmt(p.portal.xu) + ' xu' })
            ]), ledgerTable(p.portal)]
          : h('div', { class: 'card-body text-secondary', text: 'Không có tài khoản portal' })
      ]));
    }
    render();
    ctx.updaters.push(render);
    return wrap;
  }

  // Khung chung của một thao tác. Trả {card, box, body, footer}.
  function cardShell(def, extraNote) {
    var box = h('div', { class: 'result', hidden: true });
    var notes = [];
    if (def.note) { notes.push(h('div', { class: 'note text-secondary small mt-1', text: def.note })); }
    if (extraNote) { notes.push(h('div', { class: 'alert alert-warning mt-2 mb-0 py-2', text: extraNote })); }
    var body = h('div', { class: 'card-body' });
    var el = h('div', { class: 'card action-card', 'data-action': def.key }, [
      h('div', { class: 'card-header' }, [h('h3', { class: 'card-title', text: def.label })]),
      body
    ]);
    return { el: el, body: body, box: box, notes: notes };
  }

  // Kết quả một thao tác. res.unconfirmed: lệnh đã gửi nhưng chưa xác nhận được -> cảnh báo (vàng), không phải lỗi,
  // để người dùng không bấm lại (lệnh có thể đã được áp dụng).
  function showResult(box, res) {
    clear(box);
    box.hidden = false;
    var ok = res && res.ok;
    var unc = !ok && res && res.unconfirmed;
    box.className = 'result alert alert-' + (ok ? 'success' : (unc ? 'warning' : 'danger'));
    var lines = [res && res.message ? res.message : (ok ? 'Xong' : 'Thất bại')];
    if (res && ((res.before !== null && res.before !== undefined) || (res.after !== null && res.after !== undefined))) {
      var sep = (typeof res.before === 'object' && res.before !== null) || (typeof res.after === 'object' && res.after !== null) ? '\n' : ' → ';
      lines.push('Trước: ' + fmtVal(res.before) + sep + (unc ? 'Hiện tại (đọc lại): ' : 'Sau: ') + fmtVal(res.after));
    }
    lines.forEach(function (l, i) { box.appendChild(h('div', { class: i === 0 ? 'fw-bold' : '', text: l })); });
  }

  // Thông báo có nhãn thao tác ở đầu, không lặp nhãn nếu máy chủ đã ghi ("Bạc: 1.000 → 2.000").
  function withLabel(def, msg) {
    return msg.indexOf(def.label) === 0 ? msg : def.label + ': ' + msg;
  }

  // Bật/tắt nút: b.vhtClosed = người chơi chưa mở tính năng (curLine đặt), b.vhtBusy = đang chạy.
  function syncButton(b) { b.disabled = !!b.vhtClosed || !!b.vhtBusy; }

  // Chạy một thao tác sau khi người dùng xác nhận.
  function runAction(ctx, def, params, box, buttons, afterOk) {
    buttons.forEach(function (b) { b.vhtBusy = true; syncButton(b); });
    var body = { uid: ctx.uid, action: def.key };
    Object.keys(params).forEach(function (k) { body[k] = params[k]; });
    return api('POST', '/api/action.php', body).then(function (res) {
      showResult(box, res);
      var msg = withLabel(def, res.message || (res.ok ? 'xong' : 'thất bại'));
      if (res.ok) {
        toast(msg, 'success');
        if (afterOk) { afterOk(res); }
      } else if (res.unconfirmed) {
        toast(msg, 'warning', true);
      } else {
        toast(msg, 'danger');
      }
      return ctx.refresh();
    }, function (e) { reportError(e, box); })
      .then(function () { buttons.forEach(function (b) { b.vhtBusy = false; syncButton(b); }); });
  }

  function actionCard(ctx, def) {
    if (def.key === 'xu') { return xuCard(ctx, def); }
    switch (def.kind) {
      case 'delta': return deltaCard(ctx, def);
      case 'set': return setCard(ctx, def);
      case 'level': return levelCard(ctx, def);
      case 'reset': return resetCard(ctx, def);
      case 'hero': return heroCard(ctx, def);
      case 'mail': return mailCard(ctx, def);
      case 'pack': return packCard(ctx, def);
      case 'grant': return grantCard(ctx, def);
      default: return unknownCard(def);
    }
  }

  function unknownCard(def) {
    var s = cardShell(def);
    s.body.appendChild(h('div', { class: 'text-secondary', text: 'Loại thao tác "' + def.kind + '" chưa được giao diện hỗ trợ.' }));
    add(s.body, s.notes);
    return s.el;
  }

  // Dòng "Hiện tại: …" (cập nhật sau mỗi lần tải lại). Chưa mở tính năng: hiện "Chưa mở" và khoá các nút.
  function curLine(ctx, def, buttons) {
    var span = h('span', { class: 'cur' });
    function upd() {
      var info = curInfo(ctx, def);
      span.textContent = curText(def, info);
      (buttons || []).forEach(function (b) { b.vhtClosed = info.closed; syncButton(b); });
    }
    upd();
    ctx.updaters.push(upd);
    return h('div', { class: 'mb-2' }, ['Hiện tại: ', span]);
  }

  function deltaCard(ctx, def) {
    var haki = def.secondary === 'haki';
    var s = cardShell(def, haki ? HAKI_NOTE : null);
    var input = h('input', { type: 'text', inputmode: 'numeric', class: 'form-control', placeholder: 'Số lượng', autocomplete: 'off', 'aria-label': def.label });
    var plus = h('button', { type: 'button', class: 'btn btn-success', text: '+ Cộng' });
    var minus = h('button', { type: 'button', class: 'btn btn-warning', text: '− Trừ' });
    function go(sign) {
      var n = parseIntStrict(input.value);
      if (n === null || n < 0) { toast('Hãy nhập số nguyên không âm vào ô "' + def.label + '".', 'warning'); return; }
      var delta = sign * n;
      var info = curInfo(ctx, def);
      if (info.closed) { toast(def.label + ': người chơi chưa mở tính năng này.', 'warning'); return; }
      var before = info.value;
      var lines = [];
      if (typeof before === 'number') {
        var after = clampDelta(before, delta, def.max);
        lines.push(def.label + ': ' + fmt(before) + ' → ' + fmt(after));
        if (after !== before + delta) { lines.push('Giá trị bị cắt về giới hạn ' + fmt(def.max) + ' (hoặc 0).'); }
      } else if (def.stars && before) {
        var ar = clampDelta(before.red, delta, def.max), ap = clampDelta(before.purple, delta, def.max);
        lines.push(def.label + ': đỏ ' + fmt(before.red) + ' → ' + fmt(ar) + ', tím ' + fmt(before.purple) + ' → ' + fmt(ap));
        if (ar !== before.red + delta || ap !== before.purple + delta) { lines.push('Giá trị bị cắt về giới hạn ' + fmt(def.max) + ' (hoặc 0).'); }
      } else {
        lines.push(def.label + ': ' + (delta >= 0 ? 'cộng ' : 'trừ ') + fmt(Math.abs(delta)) + ' (giá trị hiện tại chưa biết, máy chủ sẽ cắt về giới hạn ' + fmt(def.min) + ' đến ' + fmt(def.max) + ').');
      }
      if (haki) { lines.push(HAKI_NOTE); }
      lines.push('Người chơi: ' + ctx.player.uname + ' (uid ' + ctx.uid + ')');
      confirmDialog('Xác nhận ' + def.label, lines).then(function (ok) {
        if (ok) { runAction(ctx, def, { value: delta }, s.box, [plus, minus]); }
      });
    }
    plus.addEventListener('click', function () { go(1); });
    minus.addEventListener('click', function () { go(-1); });
    // Enter không tự chọn cộng hay trừ: phải bấm nút để rõ hướng.
    input.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); toast('Bấm "+ Cộng" hoặc "− Trừ" để chọn hướng.', 'info'); } });
    s.body.appendChild(curLine(ctx, def, [plus, minus]));
    s.body.appendChild(h('div', { class: 'input-group' }, [input, plus, minus]));
    s.body.appendChild(h('div', { class: 'form-hint mt-1', text: rangeText(def) }));
    add(s.body, s.notes);
    s.body.appendChild(s.box);
    return s.el;
  }

  function setCard(ctx, def) {
    var s = cardShell(def);
    var input = h('input', { type: 'text', inputmode: 'numeric', class: 'form-control', placeholder: 'Đặt thành', autocomplete: 'off', 'aria-label': def.label });
    var save = h('button', { type: 'button', class: 'btn btn-primary', text: 'Lưu' });
    function go() {
      var n = parseIntStrict(input.value);
      if (n === null || n < def.min || n > def.max) { toast(def.label + ' phải là số nguyên từ ' + fmt(def.min) + ' đến ' + fmt(def.max) + '.', 'warning'); return; }
      var before = curInfo(ctx, def).value;
      confirmDialog('Xác nhận ' + def.label, [
        def.label + ': ' + fmt(before) + ' → ' + fmt(n),
        'Người chơi: ' + ctx.player.uname + ' (uid ' + ctx.uid + ')'
      ]).then(function (ok) { if (ok) { runAction(ctx, def, { value: n }, s.box, [save]); } });
    }
    save.addEventListener('click', go);
    input.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); go(); } });
    s.body.appendChild(curLine(ctx, def, [save]));
    s.body.appendChild(h('div', { class: 'input-group' }, [input, save]));
    s.body.appendChild(h('div', { class: 'form-hint mt-1', text: rangeText(def) }));
    add(s.body, s.notes);
    s.body.appendChild(s.box);
    return s.el;
  }

  function levelCard(ctx, def) {
    var partner = def.level === 'partner_hero';
    var s = cardShell(def);
    if (def.disabled) {
      // Thao tác tạm khoá: hiện xám kèm lý do, không có ô nhập hay nút.
      s.el.className += ' action-disabled';
      s.body.appendChild(curLine(ctx, def));
      s.body.appendChild(h('div', { class: 'alert alert-secondary py-2 mb-2', text: def.disabled_reason || 'Tạm khoá' }));
      add(s.body, s.notes);
      return s.el;
    }
    var level = h('input', { type: 'text', inputmode: 'numeric', class: 'form-control', placeholder: 'Cấp', autocomplete: 'off', 'aria-label': def.label + ' - cấp' });
    var hasRebirth = def.rebirth_max !== undefined && def.rebirth_max !== null;
    var rebirth = hasRebirth ? h('input', { type: 'text', inputmode: 'numeric', class: 'form-control', placeholder: 'Chuyển sinh (bỏ trống = tự tính)', autocomplete: 'off', 'aria-label': def.label + ' - chuyển sinh' }) : null;
    var save = h('button', { type: 'button', class: 'btn btn-primary', text: 'Đặt cấp' });
    // Mặc định chỉ nâng; hạ cấp chỉ khi đánh dấu ô này (đồng đội luôn chỉ nâng nên không có ô).
    var lower = partner ? null : h('input', { type: 'checkbox', class: 'form-check-input' });
    var lowerWarn = partner ? null : h('div', { class: 'text-danger small mt-1', hidden: true,
      text: 'Cảnh báo: cho phép HẠ cấp. Cấp người chơi đang có cao hơn mức đã nhập sẽ bị ghi đè xuống và không tự trả lại được.' });
    if (lower) { lower.addEventListener('change', function () { lowerWarn.hidden = !lower.checked; }); }
    function go() {
      var info = curInfo(ctx, def);
      if (info.closed) { toast(def.label + ': người chơi chưa mở tính năng này.', 'warning'); return; }
      var lv = parseIntStrict(level.value);
      if (lv === null || lv < def.min || lv > def.max) { toast('Cấp phải là số nguyên từ ' + fmt(def.min) + ' đến ' + fmt(def.max) + '.', 'warning'); return; }
      var params = { level: lv };
      var rb = null;
      if (hasRebirth && rebirth.value.trim() !== '') {
        rb = parseIntStrict(rebirth.value);
        if (rb === null || rb < def.rebirth_min || rb > def.rebirth_max) { toast('Chuyển sinh phải là số nguyên từ ' + fmt(def.rebirth_min) + ' đến ' + fmt(def.rebirth_max) + '.', 'warning'); return; }
        params.rebirth = rb;
      }
      var allowLower = !!(lower && lower.checked);
      if (allowLower) { params.allow_lower = true; }
      var before = info.value;
      var lines = [];
      var danger = false;
      if (partner) {
        lines.push(def.label + ': nâng mọi đồng đội lên ít nhất cấp ' + fmt(lv) + (rb !== null ? ', chuyển sinh ít nhất ' + fmt(rb) : ' (chuyển sinh tự tính nếu bỏ trống)') + '. Không bao giờ hạ cấp.');
        if (before) { lines.push('Hiện tại: ' + curText(def, info)); }
      } else if (typeof before === 'number') {
        if (lv > before) { lines.push(def.label + ': ' + fmt(before) + ' → ' + fmt(lv)); }
        else if (lv === before) { lines.push(def.label + ': đang ở cấp ' + fmt(before) + ', không có gì thay đổi.'); }
        else if (allowLower) { danger = true; lines.push('HẠ cấp ' + def.label.toLowerCase() + ' từ ' + fmt(before) + ' xuống ' + fmt(lv) + '.'); }
        else { lines.push(def.label + ': cấp hiện tại ' + fmt(before) + ' cao hơn ' + fmt(lv) + ' nên sẽ KHÔNG đổi gì (chưa chọn "Cho phép hạ cấp").'); }
      } else if (def.level === 'ship_tech' && before) {
        var top = Math.max(before.cabin_max || 0, before.sci_max || 0);
        lines.push('Hiện tại: ' + curText(def, info));
        if (allowLower && top > lv) { danger = true; lines.push('HẠ cấp: mọi phòng thuyền và nghiên cứu đang cao hơn ' + fmt(lv) + ' sẽ bị hạ xuống ' + fmt(lv) + ' (cấp cao nhất hiện tại ' + fmt(top) + ').'); }
        else { lines.push(def.label + ': nâng mọi phòng thuyền và nghiên cứu lên ít nhất cấp ' + fmt(lv) + ' (hoặc cấp tối đa riêng); mục đang cao hơn giữ nguyên.'); }
      } else {
        lines.push(def.label + ': đặt cấp ' + fmt(lv) + (allowLower ? ' — CÓ THỂ HẠ cấp (giá trị hiện tại chưa biết).' : ' (chỉ nâng, không hạ).'));
        danger = allowLower;
      }
      if (def.note) { lines.push(def.note); }
      lines.push('Người chơi: ' + ctx.player.uname + ' (uid ' + ctx.uid + ')');
      confirmDialog('Xác nhận ' + def.label, lines, danger ? 'Hạ cấp' : null, danger).then(function (ok) { if (ok) { runAction(ctx, def, params, s.box, [save]); } });
    }
    save.addEventListener('click', go);
    level.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); go(); } });
    s.body.appendChild(curLine(ctx, def, [save]));
    if (partner) { s.body.appendChild(h('div', { class: 'alert alert-warning py-2', text: def.note })); }
    s.body.appendChild(h('div', { class: 'input-group' }, hasRebirth ? [level, rebirth, save] : [level, save]));
    s.body.appendChild(h('div', { class: 'form-hint mt-1', text: rangeText(def) + (hasRebirth ? ' · chuyển sinh ' + fmt(def.rebirth_min) + ' đến ' + fmt(def.rebirth_max) : '') }));
    if (lower) {
      s.body.appendChild(h('label', { class: 'form-check mt-2 mb-0' }, [lower, h('span', { class: 'form-check-label', text: 'Cho phép hạ cấp' })]));
      s.body.appendChild(lowerWarn);
    }
    if (!partner) { add(s.body, s.notes); }
    s.body.appendChild(s.box);
    return s.el;
  }

  function resetCard(ctx, def) {
    var s = cardShell(def);
    var btn = h('button', { type: 'button', class: 'btn btn-danger', text: 'Đặt lại' });
    btn.addEventListener('click', function () {
      confirmDialog('Xác nhận ' + def.label, [
        def.label + ': ' + (def.note || ''),
        'Người chơi: ' + ctx.player.uname + ' (uid ' + ctx.uid + ')'
      ], 'Đặt lại', true).then(function (ok) { if (ok) { runAction(ctx, def, {}, s.box, [btn]); } });
    });
    add(s.body, s.notes);
    s.body.appendChild(h('div', { class: 'mt-2' }, [btn]));
    s.body.appendChild(s.box);
    return s.el;
  }

  function heroCard(ctx, def) {
    var s = cardShell(def);
    var picked = null;
    var label = h('div', { class: 'mb-2 text-secondary', text: 'Chưa chọn tướng.' });
    var btn = h('button', { type: 'button', class: 'btn btn-primary', text: 'Thêm tướng', disabled: true });
    var picker = catalogPicker('heroes', 'Gõ tên hoặc mã tướng…', function (r) {
      picked = r;
      var owned = (ctx.player.heroes || []).some(function (x) { return x.htid === r.id; });
      label.textContent = 'Đã chọn: ' + r.name + ' (' + r.id + ')' + (owned ? ' - người chơi ĐÃ có tướng này' : '');
      picker.input.value = '';
      btn.disabled = false;
    });
    btn.addEventListener('click', function () {
      if (!picked) { return; }
      var p = picked;
      confirmDialog('Xác nhận ' + def.label, [
        'Thêm tướng ' + p.name + ' (' + p.id + ') vào tài khoản ' + ctx.player.uname + ' (uid ' + ctx.uid + ').',
        'Không gỡ lại được. Nếu người chơi đã có tướng này, máy chủ sẽ từ chối.'
      ]).then(function (ok) {
        if (ok) { runAction(ctx, def, { htid: p.id }, s.box, [btn], function () { picked = null; label.textContent = 'Chưa chọn tướng.'; btn.disabled = true; }); }
      });
    });
    s.body.appendChild(picker.el);
    s.body.appendChild(h('div', { class: 'mt-2' }, [label, btn]));
    add(s.body, s.notes);
    s.body.appendChild(s.box);
    return s.el;
  }

  // Cấp thẳng một mục (thú cưỡi, trang trí, pet, danh hiệu) cho người chơi.
  var GRANT_TYPES = { grant_ride: 'ride', grant_decoration: 'decoration', grant_pet: 'pet', grant_copet: 'copet', grant_title: 'title' };

  function grantCard(ctx, def) {
    var type = GRANT_TYPES[def.key];
    if (!type) { return unknownCard(def); }
    var isPet = type === 'pet' || type === 'copet';
    var s = cardShell(def);
    var picked = null;
    var seq = 0;
    var info = h('div', { class: 'mb-1' });
    var blockedBox = h('div', { class: 'alert alert-secondary py-2 mb-2', hidden: true });
    var label = h('div', { class: 'mb-2 text-secondary', text: 'Chưa chọn.' });
    var btn = h('button', { type: 'button', class: 'btn btn-primary', text: 'Cấp', disabled: true });
    var input = h('input', { type: 'search', class: 'form-control', placeholder: 'Gõ tên hoặc mã…', autocomplete: 'off', 'aria-label': def.label });
    var list = h('div', { class: 'list-group search-results mt-1', hidden: true });
    function g() { return (ctx.player.grants || {})[type]; }
    function ownedIds() { var v = g(); return Array.isArray(v) ? v : (v && v.tids ? v.tids : []); }
    function isOwned(id) { return ownedIds().indexOf(id) >= 0; }
    function blockReason() {
      if (!isPet) { return null; }
      var v = g();
      if (!v) { return null; }
      var nm = type === 'pet' ? 'pet chính' : 'pet phụ';
      if (!v.room) { return 'Người chơi chưa xây phòng pet'; }
      if (!v.open) { return 'Người chơi chưa mở tính năng ' + nm; }
      if (v.used >= v.slots) { return 'Hết chỗ chứa ' + nm; }
      return null;
    }
    function upd() {
      var v = g();
      var n = ownedIds().length;
      var txt = 'Đang có: ' + fmt(n);
      if (isPet && v) { txt += ' · Phòng pet cấp ' + fmt(v.room) + ', ' + fmt(v.used) + '/' + fmt(v.slots) + ' chỗ'; }
      info.textContent = txt;
      var why = blockReason();
      blockedBox.hidden = !why;
      blockedBox.textContent = why || '';
      btn.vhtClosed = !!why;
      btn.disabled = !!why || !picked || !!btn.vhtBusy;
    }
    function setPicked(p) {
      picked = p;
      label.textContent = p ? 'Đã chọn: ' + p.name + ' (' + p.id + ')' : 'Chưa chọn.';
      upd();
    }
    function show(rows) {
      clear(list);
      if (!rows.length) { list.appendChild(h('div', { class: 'list-group-item text-secondary', text: 'Không có kết quả' })); }
      rows.forEach(function (r) {
        var owned = isOwned(r.id);
        var lock = owned && !isPet;
        var kids = [r.name + ' ', h('span', { class: 'text-secondary', text: '(' + r.id + ')' })];
        if (owned) { kids.push(' ', h('span', { class: 'badge bg-secondary-lt', text: 'đã có' })); }
        if (r.note) { kids.push(noteBadge(r)); }
        list.appendChild(h('a', { class: 'list-group-item list-group-item-action' + (lock ? ' disabled' : ''), href: '#', 'aria-disabled': lock ? 'true' : 'false', on: {
          click: function (e) {
            e.preventDefault();
            if (lock) { return; }
            list.hidden = true;
            input.value = '';
            setPicked({ id: r.id, name: r.name });
          }
        } }, kids));
      });
      list.hidden = false;
    }
    var run = debounce(function () {
      var mine = ++seq;
      api('GET', '/api/catalog.php?kind=grant&type=' + type + '&q=' + encodeURIComponent(input.value.trim())).then(function (d) {
        if (mine === seq) { show(d.rows || []); }
      }, function (e) { if (mine === seq) { list.hidden = true; reportError(e); } });
    }, 250);
    input.addEventListener('input', run);
    input.addEventListener('focus', function () { if (list.hidden && !input.value.trim()) { run(); } });
    btn.addEventListener('click', function () {
      if (!picked || btn.vhtClosed) { return; }
      var p = picked;
      confirmDialog('Xác nhận ' + def.label, [
        'Cấp ' + def.label + ' ' + p.name + ' (' + p.id + ') cho ' + ctx.player.uname + '? Không thu hồi được.',
        'Người chơi: ' + ctx.player.uname + ' (uid ' + ctx.uid + ')'
      ]).then(function (ok) {
        if (ok) { runAction(ctx, def, { id: p.id }, s.box, [btn], function () { setPicked(null); }); }
      });
    });
    ctx.updaters.push(upd);
    s.body.appendChild(info);
    s.body.appendChild(blockedBox);
    s.body.appendChild(h('div', {}, [input, list]));
    s.body.appendChild(h('div', { class: 'mt-2' }, [label, btn]));
    add(s.body, s.notes);
    s.body.appendChild(s.box);
    upd();
    return s.el;
  }

  function mailCard(ctx, def) {
    var s = cardShell(def);
    var items = []; // {id, name, qty}
    var chosen = null;
    var chosenLabel = h('span', { class: 'text-secondary', text: 'Chưa chọn vật phẩm' });
    var qty = h('input', { type: 'text', inputmode: 'numeric', class: 'form-control', placeholder: 'Số lượng', value: '1', 'aria-label': 'Số lượng' });
    var addBtn = h('button', { type: 'button', class: 'btn btn-outline-primary', text: 'Thêm' });
    var listEl = h('ul', { class: 'list-group list-group-flush mb-3' });
    var subject = h('input', { type: 'text', class: 'form-control', maxlength: '32', placeholder: 'Quà từ quản trị viên' });
    var content = h('textarea', { class: 'form-control', rows: '3', maxlength: '512', placeholder: 'Nội dung thư (tùy chọn)' });
    var send = h('button', { type: 'button', class: 'btn btn-primary', text: 'Gửi thư' });
    var picker = catalogPicker('items', 'Gõ tên hoặc mã vật phẩm…', function (r) {
      chosen = r;
      chosenLabel.textContent = 'Đã chọn: ' + r.name + ' (' + r.id + ')';
      picker.input.value = '';
    });
    function renderList() {
      clear(listEl);
      if (!items.length) { listEl.appendChild(h('li', { class: 'list-group-item text-secondary', text: 'Chưa có vật phẩm nào trong thư.' })); }
      items.forEach(function (it, i) {
        listEl.appendChild(h('li', { class: 'list-group-item d-flex align-items-center' }, [
          h('span', { class: 'flex-fill', text: it.name + ' (' + it.id + ') × ' + fmt(it.qty) }),
          h('button', { type: 'button', class: 'btn btn-sm btn-ghost-danger', text: 'Bỏ', on: { click: function () { items.splice(i, 1); renderList(); } } })
        ]));
      });
      send.disabled = items.length === 0;
    }
    addBtn.addEventListener('click', function () {
      if (!chosen) { toast('Hãy tìm và chọn một vật phẩm trước.', 'warning'); return; }
      var n = parseIntStrict(qty.value);
      if (n === null || n < 1) { toast('Số lượng phải là số nguyên từ 1.', 'warning'); return; }
      var found = null;
      items.forEach(function (it) { if (it.id === chosen.id) { found = it; } });
      if (found) { found.qty += n; } else { items.push({ id: chosen.id, name: chosen.name, qty: n }); }
      chosen = null;
      chosenLabel.textContent = 'Chưa chọn vật phẩm';
      renderList();
    });
    send.addEventListener('click', function () {
      if (!items.length) { return; }
      var lines = ['Gửi thư cho ' + ctx.player.uname + ' (uid ' + ctx.uid + ') với tiêu đề "' + (subject.value.trim() || 'Quà từ quản trị viên') + '":'];
      items.forEach(function (it) { lines.push('• ' + it.name + ' (' + it.id + ') × ' + fmt(it.qty)); });
      lines.push('Mỗi thư tối đa 5 vật phẩm; một lần gửi tối đa 50 vật phẩm (mỗi chồng tính một).');
      confirmDialog('Xác nhận ' + def.label, lines).then(function (ok) {
        if (!ok) { return; }
        runAction(ctx, def, {
          items: items.map(function (it) { return { id: it.id, qty: it.qty }; }),
          subject: subject.value.trim(), content: content.value
        }, s.box, [send], function () { items = []; renderList(); });
      });
    });
    renderList();
    s.body.appendChild(h('div', { class: 'row g-2 mb-2' }, [
      h('div', { class: 'col-md-6' }, [picker.el]),
      h('div', { class: 'col-md-3' }, [qty]),
      h('div', { class: 'col-md-3' }, [addBtn])
    ]));
    s.body.appendChild(h('div', { class: 'mb-3' }, [chosenLabel]));
    s.body.appendChild(listEl);
    s.body.appendChild(field('Tiêu đề (tối đa 32 ký tự)', subject));
    s.body.appendChild(field('Nội dung (tối đa 512 ký tự)', content));
    s.body.appendChild(send);
    add(s.body, s.notes);
    s.body.appendChild(s.box);
    return s.el;
  }

  function packCard(ctx, def) {
    var s = cardShell(def);
    var stacks = h('input', { type: 'text', inputmode: 'numeric', class: 'form-control', value: String(def.default || 1), 'aria-label': 'Số chồng' });
    var btn = h('button', { type: 'button', class: 'btn btn-primary', text: 'Gửi gói' });
    btn.addEventListener('click', function () {
      var n = parseIntStrict(stacks.value);
      if (n === null || n < def.min || n > def.max) { toast('Số chồng phải là số nguyên từ ' + fmt(def.min) + ' đến ' + fmt(def.max) + '.', 'warning'); return; }
      confirmDialog('Xác nhận ' + def.label, [
        def.label + ' × ' + fmt(n) + ' chồng: ' + (def.note || ''),
        'Gửi bằng thư cho ' + ctx.player.uname + ' (uid ' + ctx.uid + ').'
      ]).then(function (ok) { if (ok) { runAction(ctx, def, { stacks: n }, s.box, [btn]); } });
    });
    s.body.appendChild(h('div', { class: 'input-group' }, [h('span', { class: 'input-group-text', text: 'Số chồng' }), stacks, btn]));
    s.body.appendChild(h('div', { class: 'form-hint mt-1', text: 'Từ ' + fmt(def.min) + ' đến ' + fmt(def.max) }));
    add(s.body, s.notes);
    s.body.appendChild(s.box);
    return s.el;
  }

  /* ---------- xu portal ---------- */

  var LEDGER_KINDS = { admin: 'Quản trị viên', card: 'Thẻ nạp', transfer: 'Chuyển vào game', refund: 'Hoàn lại', bonus: 'Thưởng' };

  // Sổ xu (tối đa 20 dòng mới nhất). Ghi chú (có thể là mã thẻ đã nạp) hiện bằng textContent.
  function ledgerTable(portal) {
    var rows = portal && portal.ledger ? portal.ledger : [];
    var tb = h('tbody');
    rows.forEach(function (r) {
      var amt = Number(r.amount);
      tb.appendChild(h('tr', {}, [
        h('td', { class: 'text-nowrap', text: fmtTime(r.created_at) }),
        h('td', { text: LEDGER_KINDS[r.kind] || r.kind || '—' }),
        h('td', { class: 'num ' + (amt > 0 ? 'text-success' : (amt < 0 ? 'text-danger' : '')), text: (amt > 0 ? '+' : '') + fmt(amt) }),
        h('td', { class: 'num', text: fmt(r.balance_after) }),
        h('td', { class: 'cell-wrap', text: r.note || '' })
      ]));
    });
    if (!rows.length) { tb.appendChild(h('tr', {}, [h('td', { colspan: '5', class: 'text-center text-secondary', text: 'Chưa có dòng sổ nào' })])); }
    return h('div', { class: 'table-responsive' }, [h('table', { class: 'table table-vcenter card-table table-sm' }, [
      h('thead', {}, [h('tr', {}, [h('th', { text: 'Thời gian' }), h('th', { text: 'Loại' }), h('th', { class: 'num', text: 'Số tiền' }), h('th', { class: 'num', text: 'Số dư sau' }), h('th', { text: 'Ghi chú' })])]),
      tb
    ])]);
  }

  // Xu: min/max của máy chủ là lượng MỖI LẦN (không phải trần tổng), nên không áp clampDelta.
  function xuCard(ctx, def) {
    var s = cardShell(def);
    var input = h('input', { type: 'text', inputmode: 'numeric', class: 'form-control', placeholder: 'Số lượng', autocomplete: 'off', 'aria-label': def.label });
    var note = h('input', { type: 'text', class: 'form-control mt-2', placeholder: 'Ghi chú (tuỳ chọn)', maxlength: '200', autocomplete: 'off', 'aria-label': 'Ghi chú xu' });
    var plus = h('button', { type: 'button', class: 'btn btn-success', text: '+ Cộng' });
    var minus = h('button', { type: 'button', class: 'btn btn-warning', text: '− Trừ' });
    var ledger = h('div', { class: 'mt-3' });
    function drawLedger() {
      clear(ledger);
      var p = ctx.player.portal;
      if (!p) { return; }
      ledger.appendChild(h('div', { class: 'subheader mb-1', text: 'Sổ xu (20 dòng gần nhất)' }));
      ledger.appendChild(ledgerTable(p));
    }
    function go(sign) {
      var info = curInfo(ctx, def);
      if (info.noPortal) { toast('Người chơi không có tài khoản portal.', 'warning'); return; }
      var n = parseIntStrict(input.value);
      if (n === null || n <= 0) { toast('Hãy nhập số nguyên dương vào ô "' + def.label + '".', 'warning'); return; }
      if (n > def.max) { toast('Mỗi lần tối đa ' + fmt(def.max) + ' xu.', 'warning'); return; }
      var delta = sign * n;
      var before = info.value;
      var lines = [def.label + ': ' + fmt(before) + ' → ' + fmt(before + delta)];
      if (before + delta < 0) { lines.push('Số dư không đủ: máy chủ sẽ từ chối thao tác này.'); }
      var nt = note.value.trim();
      if (nt) { lines.push('Ghi chú: ' + nt); }
      lines.push('Tài khoản portal: ' + ctx.player.portal.account_name);
      lines.push('Người chơi: ' + ctx.player.uname + ' (uid ' + ctx.uid + ')');
      confirmDialog('Xác nhận ' + def.label, lines).then(function (ok) {
        if (ok) { runAction(ctx, def, nt ? { value: delta, note: nt } : { value: delta }, s.box, [plus, minus]); }
      });
    }
    plus.addEventListener('click', function () { go(1); });
    minus.addEventListener('click', function () { go(-1); });
    input.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); toast('Bấm "+ Cộng" hoặc "− Trừ" để chọn hướng.', 'info'); } });
    s.body.appendChild(curLine(ctx, def, [plus, minus]));
    s.body.appendChild(h('div', { class: 'input-group' }, [input, plus, minus]));
    s.body.appendChild(note);
    s.body.appendChild(h('div', { class: 'form-hint mt-1', text: 'Mỗi lần tối đa ' + fmt(def.max) + ' xu' }));
    add(s.body, s.notes);
    s.body.appendChild(s.box);
    s.body.appendChild(ledger);
    drawLedger();
    ctx.updaters.push(drawLedger);
    return s.el;
  }

  /* ---------- thẻ nạp ---------- */

  function copyText(text) {
    if (navigator.clipboard && navigator.clipboard.writeText) {
      return navigator.clipboard.writeText(text).catch(function () { return legacyCopy(text); });
    }
    return legacyCopy(text);
  }

  function legacyCopy(text) {
    return new Promise(function (resolve, reject) {
      var ta = h('textarea', { style: 'position:fixed;left:-9999px;top:0', 'aria-hidden': 'true' });
      ta.value = text;
      document.body.appendChild(ta);
      ta.select();
      var ok = false;
      try { ok = document.execCommand('copy'); } catch (e) { ok = false; }
      document.body.removeChild(ta);
      if (ok) { resolve(); } else { reject(new Error('copy')); }
    });
  }

  var CARD_STATUS = {
    unused: ['Chưa dùng', 'bg-green-lt'],
    used: ['Đã dùng', 'bg-blue-lt'],
    disabled: ['Đã khoá', 'bg-secondary-lt']
  };

  function exportHref(batch) { return '/api/card_export.php?batch=' + encodeURIComponent(batch); }

  function viewCards(tok) {
    setTitle('Thẻ nạp');
    var view = $('view');
    clear(view);
    var st = S.cards;
    var batches = [];

    /* --- tạo lô --- */
    var valueIn = h('input', { type: 'text', inputmode: 'numeric', class: 'form-control', placeholder: 'Ví dụ 100', autocomplete: 'off' });
    var qtyIn = h('input', { type: 'text', inputmode: 'numeric', class: 'form-control', placeholder: '1 đến 500', autocomplete: 'off', value: '10' });
    var noteIn = h('input', { type: 'text', class: 'form-control', placeholder: 'Ghi chú (tuỳ chọn)', maxlength: '255', autocomplete: 'off' });
    var createBtn = h('button', { type: 'submit', class: 'btn btn-primary', text: 'Tạo lô thẻ' });
    var created = h('div', { class: 'mt-3', hidden: true });
    var createErr = h('div', { class: 'alert alert-danger mt-3 mb-0', hidden: true });
    var createForm = h('form', { class: 'row g-2 align-items-end', on: { submit: function (e) {
      e.preventDefault();
      createErr.hidden = true;
      var value = parseIntStrict(valueIn.value), qty = parseIntStrict(qtyIn.value);
      if (value === null || value < 1 || value > 2000000000) { toast('Mệnh giá phải là số nguyên từ 1 đến 2.000.000.000 xu.', 'warning'); return; }
      if (qty === null || qty < 1 || qty > 500) { toast('Số lượng phải là số nguyên từ 1 đến 500.', 'warning'); return; }
      var note = noteIn.value.trim();
      confirmDialog('Xác nhận tạo thẻ', [
        'Tạo ' + fmt(qty) + ' thẻ × ' + fmt(value) + ' xu = ' + fmt(qty * value) + ' xu',
        note ? 'Ghi chú: ' + note : 'Không có ghi chú'
      ], 'Tạo thẻ').then(function (ok) {
        if (!ok) { return; }
        createBtn.disabled = true;
        api('POST', '/api/card_batch.php', { value: value, qty: qty, note: note }).then(function (d) {
          showCreated(d, value);
          toast('Đã tạo ' + fmt(d.count) + ' thẻ (lô ' + d.batch + ')', 'success');
          st.batch = d.batch; st.status = ''; statusSel.value = ''; st.page = 1;
          loadList();
        }, function (ex) {
          if (ex && ex.status === 401) { reportError(ex); return; }
          createErr.hidden = false;
          createErr.textContent = ex.message;
        }).then(function () { createBtn.disabled = false; });
      });
    } } }, [
      h('div', { class: 'col-md-3' }, [field('Mệnh giá (xu)', valueIn)]),
      h('div', { class: 'col-md-2' }, [field('Số lượng', qtyIn)]),
      h('div', { class: 'col-md-5' }, [field('Ghi chú', noteIn)]),
      h('div', { class: 'col-md-2' }, [h('div', { class: 'mb-3' }, [createBtn])])
    ]);

    // Mã chỉ hiện ngay sau khi tạo (từ phản hồi tạo lô); rời trang là mất, chỉ còn trong danh sách/CSV.
    function showCreated(d, value) {
      clear(created);
      created.hidden = false;
      var codes = d.codes || [];
      var area = h('textarea', { class: 'form-control font-monospace', rows: String(Math.min(12, Math.max(3, codes.length))), readonly: true, 'aria-label': 'Mã thẻ vừa tạo' });
      area.value = codes.join('\n');
      var copyMsg = h('span', { class: 'ms-2 text-secondary' });
      var copyBtn = h('button', { type: 'button', class: 'btn btn-outline-primary', text: 'Sao chép tất cả', on: { click: function () {
        copyText(codes.join('\n')).then(function () { copyMsg.textContent = 'Đã sao chép ' + fmt(codes.length) + ' mã'; },
          function () { area.focus(); area.select(); copyMsg.textContent = 'Không sao chép tự động được, hãy bấm Ctrl+C'; });
      } } });
      created.appendChild(h('div', { class: 'alert alert-success mb-2', text: 'Đã tạo ' + fmt(d.count) + ' thẻ × ' + fmt(value) + ' xu, lô ' + d.batch + '. Mã chỉ hiện đầy đủ ở đây và trong danh sách/CSV.' }));
      created.appendChild(area);
      created.appendChild(h('div', { class: 'mt-2' }, [
        copyBtn, ' ',
        h('a', { class: 'btn btn-outline-secondary', href: exportHref(d.batch), text: 'Tải CSV' }),
        copyMsg
      ]));
    }

    /* --- bộ lọc + bảng --- */
    var batchSel = h('select', { class: 'form-select', 'aria-label': 'Lô' });
    var statusSel = h('select', { class: 'form-select', 'aria-label': 'Trạng thái' }, [
      ['', 'Mọi trạng thái'], ['unused', 'Chưa dùng'], ['used', 'Đã dùng'], ['disabled', 'Đã khoá']
    ].map(function (o) { return h('option', { value: o[0], text: o[1], selected: st.status === o[0] }); }));
    var csvLink = h('a', { class: 'btn btn-outline-secondary', href: '#', text: 'Tải CSV của lô' });
    function fillBatches() {
      clear(batchSel);
      batchSel.appendChild(h('option', { value: '', text: 'Mọi lô' }));
      var seen = st.batch === '';
      batches.forEach(function (b) {
        if (b.batch === st.batch) { seen = true; }
        batchSel.appendChild(h('option', { value: b.batch, selected: b.batch === st.batch,
          text: b.batch + ' · ' + fmt(b.value) + ' xu · ' + fmt(b.used) + '/' + fmt(b.total) + ' đã dùng' }));
      });
      if (!seen) { batchSel.appendChild(h('option', { value: st.batch, selected: true, text: st.batch })); }
      syncCsv();
    }
    function syncCsv() {
      csvLink.hidden = st.batch === '';
      if (st.batch !== '') { csvLink.setAttribute('href', exportHref(st.batch)); }
    }
    batchSel.addEventListener('change', function () { st.batch = batchSel.value; st.page = 1; syncCsv(); loadList(); });
    statusSel.addEventListener('change', function () { st.status = statusSel.value; st.page = 1; loadList(); });
    var out = h('div', {});
    var seq = 0;

    function disableCard(r, btn) {
      confirmDialog('Khoá thẻ', ['Khoá thẻ ' + r.code + '? Thẻ đã khoá không nạp được.', 'Lô ' + r.batch + ' · ' + fmt(r.value) + ' xu'], 'Khoá thẻ', true).then(function (ok) {
        if (!ok) { return; }
        btn.disabled = true;
        api('POST', '/api/card_disable.php', { id: r.id }).then(function () {
          toast('Đã khoá thẻ ' + r.code, 'success');
        }, function (e) { reportError(e); }).then(function () { loadList(); });
      });
    }

    function loadList() {
      var mine = ++seq;
      var qs = ['page=' + st.page, 'per_page=50'];
      if (st.batch !== '') { qs.push('batch=' + encodeURIComponent(st.batch)); }
      if (st.status !== '') { qs.push('status=' + encodeURIComponent(st.status)); }
      api('GET', '/api/cards.php?' + qs.join('&')).then(function (d) {
        if (tok !== S.token || mine !== seq) { return; }
        batches = d.batches || [];
        fillBatches();
        clear(out);
        var tb = h('tbody');
        (d.rows || []).forEach(function (r) {
          var sv = CARD_STATUS[r.status] || [r.status, 'bg-secondary-lt'];
          var btn = null;
          if (r.status === 'unused') {
            btn = h('button', { type: 'button', class: 'btn btn-sm btn-outline-danger', text: 'Khoá' });
            btn.addEventListener('click', function () { disableCard(r, btn); });
          }
          tb.appendChild(h('tr', {}, [
            h('td', { class: 'font-monospace text-nowrap', text: r.code }),
            h('td', { class: 'num', text: fmt(r.value) }),
            h('td', { class: 'text-nowrap', text: r.batch }),
            h('td', { class: 'cell-wrap', text: r.note || '' }),
            h('td', {}, [h('span', { class: 'badge ' + sv[1], text: sv[0] })]),
            h('td', { class: 'cell-wrap', text: r.used_at ? (r.used_name || ('uid ' + r.used_by)) + ' · ' + fmtTime(r.used_at) : '—' }),
            h('td', { class: 'text-end' }, [btn])
          ]));
        });
        if (!(d.rows || []).length) { tb.appendChild(h('tr', {}, [h('td', { colspan: '7', class: 'text-center text-secondary', text: 'Không có thẻ nào khớp' })])); }
        out.appendChild(h('div', { class: 'card' }, [
          h('div', { class: 'table-responsive' }, [h('table', { class: 'table table-vcenter card-table table-sm' }, [
            h('thead', {}, [h('tr', {}, ['Mã', 'Mệnh giá', 'Lô', 'Ghi chú', 'Trạng thái', 'Người dùng · thời gian', ''].map(function (t, i) { return h('th', { text: t, class: i === 1 ? 'num' : '' }); }))]),
            tb
          ])]),
          h('div', { class: 'card-footer' }, [pager(d.page, d.total, d.per_page, function (p) { st.page = p; loadList(); })])
        ]));
      }, function (e) {
        if (tok !== S.token || mine !== seq) { return; }
        clear(out);
        reportError(e);
        out.appendChild(h('div', { class: 'alert alert-danger', text: e.message }));
      });
    }

    view.appendChild(h('div', { class: 'card mb-3' }, [
      h('div', { class: 'card-header' }, [h('h3', { class: 'card-title', text: 'Tạo lô thẻ nạp' })]),
      h('div', { class: 'card-body' }, [createForm, createErr, created])
    ]));
    view.appendChild(h('div', { class: 'row g-2 mb-3' }, [
      h('div', { class: 'col-md-5' }, [batchSel]),
      h('div', { class: 'col-md-3' }, [statusSel]),
      h('div', { class: 'col-auto' }, [csvLink])
    ]));
    view.appendChild(out);
    syncCsv();
    S.viewReady = true;
    loadList();
  }

  /* ---------- nhật ký ---------- */

  function logTable(rows) {
    var tb = h('tbody');
    rows.forEach(function (r) {
      var params = r.params === null || r.params === undefined ? '' : String(r.params);
      var change = (r.before_value !== null && r.before_value !== undefined) || (r.after_value !== null && r.after_value !== undefined)
        ? fmtLogVal(r.before_value) + ' → ' + fmtLogVal(r.after_value) : '';
      tb.appendChild(h('tr', {}, [
        h('td', { class: 'text-nowrap', text: fmtTime(r.created_at) }),
        h('td', { text: r.admin_username }),
        h('td', {}, r.target_uid ? [h('a', { href: '#/player/' + r.target_uid, text: String(r.target_uid) }), r.target_name ? ' ' + r.target_name : ''] : '—'),
        h('td', { text: r.action }),
        h('td', { class: 'clip', title: params, text: params }),
        h('td', { class: 'clip', title: change, text: change }),
        h('td', {}, [resultBadge(r.result)]),
        h('td', { class: 'cell-wrap', text: r.message || '' })
      ]));
    });
    if (!rows.length) { tb.appendChild(h('tr', {}, [h('td', { colspan: '8', class: 'text-center text-secondary', text: 'Chưa có dòng nhật ký nào' })])); }
    return h('div', { class: 'table-responsive' }, [h('table', { class: 'table table-vcenter card-table table-sm' }, [
      h('thead', {}, [h('tr', {}, ['Thời gian', 'Quản trị viên', 'Người chơi', 'Thao tác', 'Tham số', 'Trước → sau', 'Kết quả', 'Thông báo'].map(function (t) { return h('th', { text: t }); }))]),
      tb
    ])]);
  }

  // 'unconfirmed': lệnh đã gửi nhưng chưa xác nhận được (có thể đã được áp dụng).
  function resultBadge(result) {
    if (result === 'ok') { return h('span', { class: 'badge bg-green-lt', text: 'Thành công' }); }
    if (result === 'unconfirmed') { return h('span', { class: 'badge bg-yellow-lt', title: 'Đã gửi lệnh nhưng chưa xác nhận được; có thể đã được áp dụng', text: 'Chưa xác nhận' }); }
    return h('span', { class: 'badge bg-red-lt', text: 'Lỗi' });
  }

  function fmtLogVal(v) {
    if (v === null || v === undefined) { return '—'; }
    var s = String(v);
    if (/^-?[0-9]+$/.test(s)) { return fmt(parseInt(s, 10)); }
    return s;
  }

  function viewLog(tok, query) {
    setTitle('Nhật ký');
    var view = $('view');
    clear(view);
    var f = S.logFilter;
    if (!f || query.uid !== undefined) {
      f = S.logFilter = { uid: query.uid || '', action: '', admin: '', from: '', to: '', page: 1 };
    }
    var ap = S.actions ? Promise.resolve(S.actions) : api('GET', '/api/actions.php').then(function (d) { S.actions = d.actions || []; return S.actions; });
    var uid = h('input', { type: 'text', inputmode: 'numeric', class: 'form-control', placeholder: 'uid', value: f.uid });
    var action = h('select', { class: 'form-select' }, [h('option', { value: '', text: 'Mọi thao tác' })]);
    var admin = h('input', { type: 'text', class: 'form-control', placeholder: 'Quản trị viên', value: f.admin });
    var from = h('input', { type: 'date', class: 'form-control', value: f.from, 'aria-label': 'Từ ngày' });
    var to = h('input', { type: 'date', class: 'form-control', value: f.to, 'aria-label': 'Đến ngày' });
    var out = h('div', {});
    function fillActions(list) {
      var seen = {};
      list.concat([{ key: 'password', label: 'Đổi mật khẩu' }, { key: 'card_create', label: 'Tạo thẻ nạp' }, { key: 'card_disable', label: 'Khoá thẻ nạp' }, { key: 'card_export', label: 'Xuất CSV thẻ nạp' }]).forEach(function (a) {
        if (seen[a.key]) { return; }
        seen[a.key] = true;
        action.appendChild(h('option', { value: a.key, text: a.label + ' (' + a.key + ')', selected: f.action === a.key }));
      });
    }
    ap.then(fillActions, function () { fillActions([]); });
    var form = h('form', { class: 'row g-2 mb-3', on: { submit: function (e) {
      e.preventDefault();
      f.uid = uid.value.trim(); f.action = action.value; f.admin = admin.value.trim(); f.from = from.value; f.to = to.value; f.page = 1;
      load();
    } } }, [
      h('div', { class: 'col-6 col-md-2' }, [uid]),
      h('div', { class: 'col-6 col-md-3' }, [action]),
      h('div', { class: 'col-6 col-md-2' }, [admin]),
      h('div', { class: 'col-6 col-md-2' }, [from]),
      h('div', { class: 'col-6 col-md-2' }, [to]),
      h('div', { class: 'col-auto' }, [h('button', { type: 'submit', class: 'btn btn-primary', text: 'Lọc' })])
    ]);
    view.appendChild(form);
    view.appendChild(out);
    var seq = 0;
    function load() {
      var mine = ++seq;
      var qs = ['page=' + f.page, 'per_page=50'];
      ['uid', 'action', 'admin', 'from', 'to'].forEach(function (k) { if (f[k] !== '') { qs.push(k + '=' + encodeURIComponent(f[k])); } });
      api('GET', '/api/log.php?' + qs.join('&')).then(function (d) {
        if (tok !== S.token || mine !== seq) { return; }
        clear(out);
        out.appendChild(h('div', { class: 'card' }, [logTable(d.rows || []), h('div', { class: 'card-footer' }, [pager(d.page, d.total, d.per_page, function (p) { f.page = p; load(); })])]));
      }, function (e) {
        if (tok !== S.token || mine !== seq) { return; }
        clear(out);
        reportError(e);
        out.appendChild(h('div', { class: 'alert alert-danger', text: e.message }));
      });
    }
    load();
  }

  /* ---------- tài khoản ---------- */

  function viewAccount() {
    setTitle('Tài khoản');
    var view = $('view');
    clear(view);
    var oldP = h('input', { type: 'password', class: 'form-control', autocomplete: 'current-password' });
    var newP = h('input', { type: 'password', class: 'form-control', autocomplete: 'new-password' });
    var newP2 = h('input', { type: 'password', class: 'form-control', autocomplete: 'new-password' });
    var msg = h('div', { class: 'alert', hidden: true });
    var btn = h('button', { type: 'submit', class: 'btn btn-primary', text: 'Đổi mật khẩu' });
    function say(text, type) { msg.hidden = false; msg.className = 'alert alert-' + type; msg.textContent = text; }
    var form = h('form', { on: { submit: function (e) {
      e.preventDefault();
      msg.hidden = true;
      if (newP.value.length < MIN_PASSWORD) { say('Mật khẩu mới phải có tối thiểu ' + MIN_PASSWORD + ' ký tự', 'danger'); return; }
      if (newP.value !== newP2.value) { say('Hai ô mật khẩu mới không khớp', 'danger'); return; }
      btn.disabled = true;
      api('POST', '/api/password.php', { old: oldP.value, 'new': newP.value }).then(function () {
        say('Đã đổi mật khẩu.', 'success');
        oldP.value = ''; newP.value = ''; newP2.value = '';
      }, function (ex) { if (ex.status !== 401) { say(ex.message, 'danger'); } }).then(function () { btn.disabled = false; });
    } } }, [
      field('Mật khẩu hiện tại', oldP),
      field('Mật khẩu mới (tối thiểu ' + MIN_PASSWORD + ' ký tự)', newP),
      field('Nhập lại mật khẩu mới', newP2),
      msg,
      btn
    ]);
    view.appendChild(h('div', { class: 'row' }, [h('div', { class: 'col-md-6 col-lg-4' }, [card('Đổi mật khẩu của ' + (S.user || ''), form)])]));
  }

  /* ---------- định tuyến ---------- */

  function parseHash() {
    var raw = (location.hash || '#/').replace(/^#/, '');
    var q = {};
    var i = raw.indexOf('?');
    if (i >= 0) {
      raw.slice(i + 1).split('&').forEach(function (kv) {
        var p = kv.split('=');
        if (p[0]) { q[decodeURIComponent(p[0])] = decodeURIComponent((p[1] || '').replace(/\+/g, ' ')); }
      });
      raw = raw.slice(0, i);
    }
    return { path: raw || '/', query: q };
  }

  function route() {
    var r = parseHash();
    if (r.path === '/login') {
      if (S.csrf) { location.hash = S.returnHash || '#/'; return; }
      renderLogin();
      return;
    }
    if (!S.csrf) {
      // chưa biết phiên: hỏi me.php
      S.returnHash = location.hash || '#/';
      api('GET', '/api/me.php').then(function (d) {
        S.user = d.user; S.csrf = d.csrf;
        S.returnHash = null;
        route();
      }, function (e) {
        if (e.status !== 401) { toast(e.message, 'danger'); }
      });
      return;
    }
    $('login').hidden = true;
    $('shell').hidden = false;
    var cur = location.hash || '#/';
    // Vừa đăng nhập lại sau khi hết phiên: giữ nguyên màn hình đang dựng (ô đang nhập không mất).
    if (S.resume && S.rendered === cur) {
      S.resume = false;
      return;
    }
    S.resume = false;
    S.rendered = cur;
    var tok = ++S.token;
    S.viewReady = false;
    var m;
    if (r.path === '/') { renderMenu('home'); viewHome(tok); }
    else if (r.path === '/players') { renderMenu('players'); viewPlayers(tok); }
    else if ((m = /^\/player\/(\d+)$/.exec(r.path))) { renderMenu('players'); viewPlayer(tok, m[1]); }
    else if (r.path === '/log') { renderMenu('log'); viewLog(tok, r.query); }
    else if (r.path === '/cards') { renderMenu('cards'); viewCards(tok); }
    else if (r.path === '/account') { renderMenu('account'); viewAccount(); }
    else if (r.path === '/activities' && window.VHT_ACTIVITIES) { renderMenu('activities'); window.VHT_ACTIVITIES(tok, r.query); }
    else { renderMenu(''); setTitle('Không tìm thấy trang'); var v = $('view'); clear(v); v.appendChild(h('a', { href: '#/', text: 'Về trang tổng quan' })); }
  }

  /* helper dùng chung cho trang tách file (activities.js) */
  window.VHT = { h: h, api: api, toast: toast, $: $, clear: clear, setTitle: setTitle, fmtTime: fmtTime, S: S };
  window.addEventListener('hashchange', route);
  route();
})();
