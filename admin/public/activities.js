/* Trang "Hoạt động": danh mục mọi hoạt động / event, bật tắt, lịch, chu kỳ, phần thưởng.
 * Dùng helper của app.js qua window.VHT; app.js gọi window.VHT_ACTIVITIES(tok, query) cho route #/activities.
 * Thiết kế: docs/superpowers/specs/2026-12-07-activity-manager-design.md */
(function () {
  'use strict';

  var GROUPS = [
    { id: 'all', label: 'Tất cả' },
    { id: '1', label: 'Nhóm 1' },
    { id: '2', label: 'Nhóm 2' },
    { id: '3', label: 'Nhóm 3 (thiếu module)' },
    { id: '0', label: 'Lịch cố định' }
  ];
  var STATE = {
    open: ['Đang mở', 'bg-green-lt'],
    scheduled: ['Sắp mở', 'bg-blue-lt'],
    off: ['Đang tắt', 'bg-secondary-lt'],
    ended: ['Hết hạn', 'bg-red-lt'],
    unmanaged: ['Chưa quản lý được', 'bg-yellow-lt'],
    fixed: ['Lịch cố định', 'bg-azure-lt']
  };
  var CYCLE = { none: 'Không lặp', weekly: 'Hằng tuần', monthly: 'Hằng tháng' };
  var filter = 'all';

  function V() { return window.VHT; }

  // 'YYYYMMDDhhmmss' <-> 'YYYY-MM-DDThh:mm' (ô datetime-local)
  function toLocal(s) {
    if (!s || s.length !== 14) { return ''; }
    return s.slice(0, 4) + '-' + s.slice(4, 6) + '-' + s.slice(6, 8) + 'T' + s.slice(8, 10) + ':' + s.slice(10, 12);
  }
  function fromLocal(v) {
    if (!v) { return ''; }
    var d = v.replace(/\D/g, '');
    return (d + '000000').slice(0, 14);
  }
  // Giờ hiển thị theo múi giờ máy chủ game (form nhập cũng theo giờ máy chủ), không theo trình duyệt.
  var tzOff = 0;
  function fmtTs(ts) {
    if (!ts) { return '—'; }
    var d = new Date((ts + tzOff) * 1000);
    function p(n) { return (n < 10 ? '0' : '') + n; }
    return p(d.getUTCDate()) + '/' + p(d.getUTCMonth() + 1) + '/' + d.getUTCFullYear() + ' ' + p(d.getUTCHours()) + ':' + p(d.getUTCMinutes());
  }
  function fmtYmd(s) {
    if (!s || s.length !== 14) { return '—'; }
    return s.slice(6, 8) + '/' + s.slice(4, 6) + '/' + s.slice(0, 4) + ' ' + s.slice(8, 10) + ':' + s.slice(10, 12);
  }

  // id => số  <->  "id|số, id|số"
  function itemsToText(m) {
    if (!m) { return ''; }
    return Object.keys(m).map(function (k) { return k + '|' + m[k]; }).join(', ');
  }
  function textToItems(t, label) {
    var out = {};
    var parts = t.split(/[,\n]/).map(function (s) { return s.trim(); }).filter(Boolean);
    if (!parts.length) { throw new Error(label + ': chưa nhập vật phẩm'); }
    parts.forEach(function (p) {
      var m = /^(\d+)\s*[|x*:]\s*(\d+)$/.exec(p);
      if (!m) { throw new Error(label + ': "' + p + '" phải có dạng id|số'); }
      out[m[1]] = Number(m[2]);
    });
    return out;
  }
  // bậc xếp hạng: mỗi dòng "top-bottom: id|số, id|số"
  function tiersToText(ts) {
    if (!ts) { return ''; }
    return ts.map(function (t) { return t.top + '-' + t.bottom + ': ' + itemsToText(t.items); }).join('\n');
  }
  function textToTiers(t, label) {
    return t.split('\n').map(function (s) { return s.trim(); }).filter(Boolean).map(function (line, i) {
      var m = /^(\d+)\s*-\s*(\d+)\s*:\s*(.+)$/.exec(line);
      if (!m) { throw new Error(label + ': dòng ' + (i + 1) + ' phải có dạng "hạng đầu-hạng cuối: id|số, ..."'); }
      return { top: Number(m[1]), bottom: Number(m[2]), items: textToItems(m[3], label + ' dòng ' + (i + 1)) };
    });
  }
  // ngày => gói: mỗi dòng "ngày: id"
  function libToText(m) {
    if (!m) { return ''; }
    return Object.keys(m).map(function (k) { return k + ': ' + m[k]; }).join('\n');
  }
  function textToLib(t, label) {
    var out = {};
    t.split('\n').map(function (s) { return s.trim(); }).filter(Boolean).forEach(function (line, i) {
      var m = /^(\d+)\s*:\s*(\d+)$/.exec(line);
      if (!m) { throw new Error(label + ': dòng ' + (i + 1) + ' phải có dạng "ngày: id gói"'); }
      out[m[1]] = Number(m[2]);
    });
    return out;
  }

  function badge(state) {
    var s = STATE[state] || [state, 'bg-secondary-lt'];
    return V().h('span', { class: 'badge ' + s[1], text: s[0] });
  }

  function periodText(r) {
    if (r.current) { return fmtTs(r.current.start) + ' → ' + fmtTs(r.current.end); }
    if (r.next) { return 'Kỳ tới: ' + fmtTs(r.next.start) + ' → ' + fmtTs(r.next.end); }
    if (r.cfg) { return fmtYmd(r.cfg.start) + ' → ' + fmtYmd(r.cfg.end); }
    return '—';
  }

  function render(tok) {
    var vht = V(), h = vht.h;
    vht.setTitle('Hoạt động & Event');
    var view = vht.$('view');
    vht.clear(view);
    var tabs = h('ul', { class: 'nav nav-tabs mb-3' });
    var editor = h('div', { class: 'mb-3' });
    var tbody = h('tbody');
    var info = h('div', { class: 'text-secondary small mb-2' });
    view.appendChild(info);
    view.appendChild(tabs);
    view.appendChild(editor);
    view.appendChild(h('div', { class: 'card' }, [h('div', { class: 'table-responsive' }, [
      h('table', { class: 'table table-vcenter card-table' }, [
        h('thead', {}, [h('tr', {}, [h('th', { text: 'Hoạt động' }), h('th', { text: 'Trạng thái' }),
          h('th', { text: 'Kỳ hiện tại / lịch' }), h('th', { text: 'Chu kỳ' }), h('th', { text: 'Ghi chú' }), h('th', {})])]),
        tbody
      ])
    ])]));
    var data = null;

    function drawTabs() {
      vht.clear(tabs);
      GROUPS.forEach(function (g) {
        tabs.appendChild(h('li', { class: 'nav-item' }, [h('a', {
          class: 'nav-link' + (filter === g.id ? ' active' : ''), href: '#', text: g.label,
          on: { click: function (e) { e.preventDefault(); filter = g.id; drawTabs(); drawRows(); } }
        })]));
      });
    }

    function drawRows() {
      vht.clear(tbody);
      data.rows.filter(function (r) { return filter === 'all' || String(r.group) === filter; }).forEach(function (r) {
        tbody.appendChild(h('tr', {}, [
          h('td', {}, [h('div', { text: r.name }), h('div', { class: 'text-secondary small', text: r.key })]),
          h('td', {}, [badge(r.state)]),
          h('td', { class: 'small', text: periodText(r) }),
          h('td', { class: 'small', text: r.cfg ? (CYCLE[r.cfg.cycle] || r.cfg.cycle) : '—' }),
          h('td', { class: 'small text-secondary' }, [
            r.status ? h('div', { class: 'text-warning', text: r.status }) : null,
            h('div', { text: r.where }),
            r.overridden ? h('div', { text: 'Sửa lần ' + r.version + ' bởi ' + (r.update_by || '?') + ', ' + fmtTs(r.update_time) }) : null
          ]),
          h('td', {}, r.hooked ? [h('button', { class: 'btn btn-sm btn-outline-primary', text: 'Sửa',
            on: { click: function () { edit(r); } } })] : [])
        ]));
      });
    }

    function load() {
      return vht.api('GET', '/api/activities.php').then(function (d) {
        if (tok !== vht.S.token) { return; }
        data = d;
        tzOff = Number(d.tz_offset) || 0;
        var tz = tzOff / 3600;
        info.textContent = 'Mọi thời gian theo giờ máy chủ (UTC' + (tz >= 0 ? '+' : '') + tz + '). Máy chủ mở từ ' + fmtTs(d.server_open) + '. Lịch mới có hiệu lực ngay ở máy chủ; '
          + 'người chơi đang online cần tải lại trang game để client thấy lịch mới.';
        drawTabs();
        drawRows();
      }, function (e) { vht.toast(e.message, 'danger'); });
    }

    function post(body, okMsg) {
      return vht.api('POST', '/api/activities.php', body).then(function (d) {
        vht.toast(d.message || okMsg, 'success');
        vht.clear(editor);
        return load();
      }, function (e) { vht.toast(e.message, 'danger'); throw e; });
    }

    function edit(r) {
      vht.clear(editor);
      var c = r.cfg || {};
      var en = h('input', { type: 'checkbox', class: 'form-check-input', checked: !!c.enabled });
      var st = h('input', { type: 'datetime-local', class: 'form-control', value: toLocal(c.start) });
      var et = h('input', { type: 'datetime-local', class: 'form-control', value: toLocal(c.end) });
      var cy = h('select', { class: 'form-select' }, Object.keys(CYCLE).map(function (k) {
        return h('option', { value: k, text: CYCLE[k], selected: c.cycle === k });
      }));
      var du = h('input', { type: 'number', min: '1', step: '1', class: 'form-control',
        value: c.duration ? String(Math.round(c.duration / 3600)) : '' });
      var un = h('input', { type: 'datetime-local', class: 'form-control', value: toLocal(c.until) });
      var cycBox = h('div', { class: 'row g-2 mt-1' }, [
        h('div', { class: 'col-md-4' }, [h('label', { class: 'form-label', text: 'Thời lượng mỗi kỳ (giờ)' }), du]),
        h('div', { class: 'col-md-4' }, [h('label', { class: 'form-label', text: 'Dừng lặp sau (tuỳ chọn)' }), un])
      ]);
      var endBox = h('div', { class: 'col-md-4' }, [h('label', { class: 'form-label', text: 'Kết thúc' }), et]);
      function sync() { var rep = cy.value !== 'none'; cycBox.hidden = !rep; endBox.hidden = rep; }
      cy.addEventListener('change', sync);
      var inputs = {};
      var fieldEls = (r.fields || []).map(function (f) {
        var v = c[f.key];
        var el;
        if (f.type === 'int') { el = h('input', { type: 'number', min: '0', class: 'form-control', value: v === null || v === undefined ? '' : String(v) }); }
        else if (f.type === 'items') { el = h('input', { type: 'text', class: 'form-control', value: itemsToText(v), placeholder: 'id|số, id|số' }); }
        else if (f.type === 'tiers') { el = h('textarea', { class: 'form-control font-monospace', rows: '6', value: tiersToText(v), placeholder: '1-1: 70712|1, 120047|1000' }); }
        else { el = h('textarea', { class: 'form-control font-monospace', rows: '4', value: libToText(v), placeholder: '1: 2136' }); }
        inputs[f.key] = { el: el, f: f };
        var hint = f.type === 'tiers' ? 'Mỗi dòng: hạng đầu-hạng cuối: id|số, id|số' : f.type === 'libmap' ? 'Mỗi dòng: ngày: id gói REWARD_ONLINE_LIB' : f.type === 'items' ? 'id vật phẩm|số lượng, cách nhau dấu phẩy' : '';
        return h('div', { class: 'col-12' }, [h('label', { class: 'form-label', text: f.label }), el,
          hint ? h('div', { class: 'form-hint', text: hint }) : null]);
      });
      function collect() {
        var cfg = { enabled: en.checked, start: fromLocal(st.value), end: fromLocal(et.value), cycle: cy.value,
          duration: Math.round(Number(du.value || 0) * 3600), until: fromLocal(un.value) };
        Object.keys(inputs).forEach(function (k) {
          var x = inputs[k], v = x.el.value.trim();
          if (v === '') { return; }
          if (x.f.type === 'int') { cfg[k] = Number(v); }
          else if (x.f.type === 'items') { cfg[k] = textToItems(v, x.f.label); }
          else if (x.f.type === 'tiers') { cfg[k] = textToTiers(v, x.f.label); }
          else { cfg[k] = textToLib(v, x.f.label); }
        });
        return cfg;
      }
      var saveBtn = h('button', { type: 'submit', class: 'btn btn-primary', text: 'Lưu' });
      var resetBtn = h('button', { type: 'button', class: 'btn btn-outline-secondary', text: 'Khôi phục mặc định',
        disabled: !r.overridden, on: { click: function () {
          if (!window.confirm('Bỏ mọi thay đổi của "' + r.name + '" và trở về lịch, thưởng mặc định?')) { return; }
          post({ action: 'reset', key: r.key }, 'Đã khôi phục');
        } } });
      var extra = [];
      if (r.key === 'bounty' && r.last_ended) {
        extra.push(h('button', { type: 'button', class: 'btn btn-outline-warning', text: 'Chốt kỳ ' + fmtTs(r.last_ended.start),
          disabled: r.last_ended.settled, on: { click: function () {
            if (!window.confirm('Gửi thư thưởng xếp hạng của kỳ ' + fmtTs(r.last_ended.start) + ' → ' + fmtTs(r.last_ended.end) + '?')) { return; }
            post({ action: 'settle', key: r.key }, 'Đã chốt');
          } } }));
      }
      var form = h('form', { on: { submit: function (e) {
        e.preventDefault();
        var cfg;
        try { cfg = collect(); } catch (err) { vht.toast(err.message, 'warning'); return; }
        saveBtn.disabled = true;
        post({ action: 'save', key: r.key, cfg: cfg }, 'Đã lưu').then(null, function () { saveBtn.disabled = false; });
      } } }, [
        h('div', { class: 'row g-2' }, [
          h('div', { class: 'col-12' }, [h('label', { class: 'form-check form-switch' }, [en, h('span', { class: 'form-check-label', text: 'Bật hoạt động' })])]),
          h('div', { class: 'col-md-4' }, [h('label', { class: 'form-label', text: 'Bắt đầu (kỳ đầu)' }), st]),
          endBox,
          h('div', { class: 'col-md-4' }, [h('label', { class: 'form-label', text: 'Chu kỳ' }), cy])
        ]),
        cycBox,
        h('div', { class: 'row g-2 mt-1' }, fieldEls),
        h('div', { class: 'text-secondary small mt-2', text: (r.per_period ? 'Mỗi kỳ mới, tiến độ của người chơi được làm mới. ' : 'Chu kỳ chỉ đổi thời gian mở, không reset tiến độ người chơi. ')
          + 'Mặc định: ' + fmtYmd(r.default.start) + ' → ' + fmtYmd(r.default.end) + '.' }),
        h('div', { class: 'mt-3 d-flex gap-2' }, [saveBtn, resetBtn].concat(extra).concat([
          h('button', { type: 'button', class: 'btn btn-link', text: 'Đóng', on: { click: function () { vht.clear(editor); } } })]))
      ]);
      sync();
      editor.appendChild(h('div', { class: 'card' }, [
        h('div', { class: 'card-header' }, [h('h3', { class: 'card-title', text: 'Sửa: ' + r.name })]),
        h('div', { class: 'card-body' }, [form])
      ]));
      editor.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }

    load();
  }

  window.VHT_ACTIVITIES = function (tok) { render(tok); };
})();
