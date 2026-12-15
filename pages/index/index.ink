<script def>
{
  "navigationBarTitleText": "Muse"
}
</script>

<script setup>
// aiui-muse: Muse chat viewer + voice sender for Rokid Glasses.
// Talks to the muse-web service on the user's laptop (Tailscale), which
// holds the Muse web session and speaks the private web protocol.
// Screens: list -> history -> compose (voice) -> waiting.
// Gestures: swipe up/down = move/scroll, tap (Enter) = open/voice/send,
// BACK = back / reload-then-exit on the list screen. build muse-b31.
const BASE = 'http://100.124.235.107:18766';
const TOKEN = 'gchat-4c1d9a72';
const ROWS = 12;
const THUMB_BOXES = [[0.2,72,360],[0.224,81,360],[0.251,90,359],[0.281,101,359],[0.315,113,359],[0.352,127,360],[0.395,142,360],[0.442,159,360],[0.495,178,359],[0.555,200,360],[0.621,224,360],[0.696,250,359],[0.779,281,360],[0.873,314,360],[0.977,320,327],[1.095,320,292],[1.226,320,261],[1.373,320,233],[1.538,320,208],[1.723,320,186],[1.929,320,166],[2.161,320,148],[2.42,320,132],[2.71,320,118],[3.036,320,105],[3.4,320,94],[3.808,320,84],[4.265,320,75],[4.777,320,67]];
const EVENTS = 30;

export default {
  data: {
    build: 'muse-b31',
    head: 'Muse muse-b31',
    status: '起動中…',
    hint: '',
    svTop: 0,
    svAnchor: '',
    ovCls: 'ov gone3',
    ovT1: '',
    ovT2: '',
    R0: '', R0c: 'row gone',
    R1: '', R1c: 'row gone',
    R2: '', R2c: 'row gone',
    R3: '', R3c: 'row gone',
    R4: '', R4c: 'row gone',
    R5: '', R5c: 'row gone',
    R6: '', R6c: 'row gone',
    R7: '', R7c: 'row gone',
    R8: '', R8c: 'row gone',
    R9: '', R9c: 'row gone',
    R10: '', R10c: 'row gone',
    R11: '', R11c: 'row gone',
    M0: '', M0c: 'meta gone', E0: '', E0c: 'ev gone', I0: '', I0c: 'thumb gone2',
    M1: '', M1c: 'meta gone', E1: '', E1c: 'ev gone', I1: '', I1c: 'thumb gone2',
    M2: '', M2c: 'meta gone', E2: '', E2c: 'ev gone', I2: '', I2c: 'thumb gone2',
    M3: '', M3c: 'meta gone', E3: '', E3c: 'ev gone', I3: '', I3c: 'thumb gone2',
    M4: '', M4c: 'meta gone', E4: '', E4c: 'ev gone', I4: '', I4c: 'thumb gone2',
    M5: '', M5c: 'meta gone', E5: '', E5c: 'ev gone', I5: '', I5c: 'thumb gone2',
    M6: '', M6c: 'meta gone', E6: '', E6c: 'ev gone', I6: '', I6c: 'thumb gone2',
    M7: '', M7c: 'meta gone', E7: '', E7c: 'ev gone', I7: '', I7c: 'thumb gone2',
    M8: '', M8c: 'meta gone', E8: '', E8c: 'ev gone', I8: '', I8c: 'thumb gone2',
    M9: '', M9c: 'meta gone', E9: '', E9c: 'ev gone', I9: '', I9c: 'thumb gone2',
    M10: '', M10c: 'meta gone', E10: '', E10c: 'ev gone', I10: '', I10c: 'thumb gone2',
    M11: '', M11c: 'meta gone', E11: '', E11c: 'ev gone', I11: '', I11c: 'thumb gone2',
    M12: '', M12c: 'meta gone', E12: '', E12c: 'ev gone', I12: '', I12c: 'thumb gone2',
    M13: '', M13c: 'meta gone', E13: '', E13c: 'ev gone', I13: '', I13c: 'thumb gone2',
    M14: '', M14c: 'meta gone', E14: '', E14c: 'ev gone', I14: '', I14c: 'thumb gone2',
    M15: '', M15c: 'meta gone', E15: '', E15c: 'ev gone', I15: '', I15c: 'thumb gone2',
    M16: '', M16c: 'meta gone', E16: '', E16c: 'ev gone', I16: '', I16c: 'thumb gone2',
    M17: '', M17c: 'meta gone', E17: '', E17c: 'ev gone', I17: '', I17c: 'thumb gone2',
    M18: '', M18c: 'meta gone', E18: '', E18c: 'ev gone', I18: '', I18c: 'thumb gone2',
    M19: '', M19c: 'meta gone', E19: '', E19c: 'ev gone', I19: '', I19c: 'thumb gone2',
    M20: '', M20c: 'meta gone', E20: '', E20c: 'ev gone', I20: '', I20c: 'thumb gone2',
    M21: '', M21c: 'meta gone', E21: '', E21c: 'ev gone', I21: '', I21c: 'thumb gone2',
    M22: '', M22c: 'meta gone', E22: '', E22c: 'ev gone', I22: '', I22c: 'thumb gone2',
    M23: '', M23c: 'meta gone', E23: '', E23c: 'ev gone', I23: '', I23c: 'thumb gone2',
    M24: '', M24c: 'meta gone', E24: '', E24c: 'ev gone', I24: '', I24c: 'thumb gone2',
    M25: '', M25c: 'meta gone', E25: '', E25c: 'ev gone', I25: '', I25c: 'thumb gone2',
    M26: '', M26c: 'meta gone', E26: '', E26c: 'ev gone', I26: '', I26c: 'thumb gone2',
    M27: '', M27c: 'meta gone', E27: '', E27c: 'ev gone', I27: '', I27c: 'thumb gone2',
    M28: '', M28c: 'meta gone', E28: '', E28c: 'ev gone', I28: '', I28c: 'thumb gone2',
    M29: '', M29c: 'meta gone', E29: '', E29c: 'ev gone', I29: '', I29c: 'thumb gone2',
  },
  _screen: 'list',
  _chats: [],
  _sel: 0,
  _chat: null,
  _events: [],
  _lastSeq: 0,
  _busy: false,
  _lastBackAt: 0,
  _rec: null,
  _heard: '',
  _savedTop: 0,
  _svTop: 0,
  _svMax: 0,
  _pollTimer: null,
  _ttsOn: true,
  _quality: 'normal',

  onLoad() {
    try {
      if (typeof wx !== 'undefined' && wx.getStorage) {
        wx.getStorage({
          key: 'muse_quality',
          success: (res) => {
            if (res && (res.data === 'low' || res.data === 'normal' || res.data === 'high')) {
              this._quality = res.data;
            }
            if (this._screen === 'list') this.renderList();
          }
        });
        wx.getStorage({
          key: 'muse_tts',
          success: (res) => {
            this._ttsOn = !(res && res.data === 'off');
            if (this._screen === 'list') this.renderList();
          }
        });
      }
    } catch (e) { /* ignore */ }
    this.loadChats();
  },

  req(path, method, body, ok, ng) {
    wx.request({
      url: BASE + path,
      method: method,
      header: { 'X-Talk-Token': TOKEN, 'Content-Type': 'application/json' },
      data: body ? JSON.stringify(body) : undefined,
      success: (res) => {
        let d = null;
        try { d = typeof res.data === 'string' ? JSON.parse(res.data) : res.data; } catch (e) { /* null */ }
        if (res.statusCode === 200 && d && d.ok) ok(d);
        else ng((d && d.error) || ('HTTP ' + res.statusCode));
      },
      fail: (e) => ng(String((e && e.errMsg) || e).slice(0, 40))
    });
  },

  // ---------- list screen ----------
  loadChats() {
    this._screen = 'list';
    this.sd({ head: 'Muse ' + this.data.build, status: 'チャット一覧を取得中…', hint: '', svTop: 0 });
    this.req('/chats', 'GET', null, (d) => {
      this._chats = d.chats || [];
      if (this._sel >= this._chats.length) this._sel = Math.max(0, this._chats.length - 1);
      this.renderList();
    }, (err) => {
      this.sd({ status: '接続NG: ' + err, hint: 'BACKで再試行（Wi-Fi OFF / Tailscale確認）' });
      this.renderRows([]);
    });
  },
  renderList() {
    const rows = this._chats.slice(0, ROWS - 2).map((c, i) => {
      const mark = i === this._sel ? '> ' : '  ';
      const unread = c.unread > 0 ? ' (' + c.unread + ')' : '';
      return { text: mark + c.title + unread, cls: i === this._sel ? 'row sel' : 'row' };
    });
    const ri = Math.min(this._chats.length, ROWS - 2);
    rows.push({
      text: (ri === this._sel ? '> ' : '  ') + 'リロード',
      cls: ri === this._sel ? 'row sel' : 'row'
    });
    const ti = ri + 1;
    rows.push({
      text: (ti === this._sel ? '> ' : '  ') + '返信読み上げ: ' + (this._ttsOn ? 'ON' : 'OFF'),
      cls: ti === this._sel ? 'row sel' : 'row'
    });
    this.renderRows(rows);
    this.sd({
      status: this._chats.length + '件',
      hint: 'スワイプ選択 / タップで開く / BACK終了'
    });
  },
  renderRows(rows) {
    const patch = {};
    for (let i = 0; i < ROWS; i++) {
      patch['R' + i] = rows[i] ? rows[i].text : '';
      patch['R' + i + 'c'] = rows[i] ? rows[i].cls : 'row gone';
    }
    for (let i = 0; i < EVENTS; i++) {
      patch['M' + i] = '';
      patch['M' + i + 'c'] = 'meta gone';
      patch['E' + i] = '';
      patch['E' + i + 'c'] = 'ev gone';
      patch['I' + i] = '';
      patch['I' + i + 'c'] = 'thumb gone2';
    }
    this.sd(patch);
  },

  // ---------- history screen ----------
  openChat(chat) {
    this._chat = chat;
    this._screen = 'history';
    this.sd({ head: chat.title, status: '履歴を取得中…', hint: '' });
    this.loadHistory(true);
    this.startAutoRefresh();
  },
  // While viewing history, check every 15 s for new messages
  // (Muse sometimes speaks again after a gap). Scrolls to the
  // bottom only if already near it, so reading back is undisturbed.
  startAutoRefresh() {
    if (this._autoTimer) clearInterval(this._autoTimer);
    this._autoTimer = setInterval(() => {
      if (this._screen !== 'history' || !this._chat) return;
      const chat = this._chat;
      const beforeSeq = this._lastSeq;
      this.req('/history?fresh=1&chat=' + encodeURIComponent(chat.id) + '&limit=' + EVENTS, 'GET', null, (d) => {
        if (this._chat !== chat || this._screen !== 'history') return;
        const events = d.events || [];
        const lastSeq = events.length ? events[events.length - 1].seq : 0;
        if (lastSeq === beforeSeq) return;
        const nearBottom = (this._svTop || 0) >= (this._svMax || 0) - 60;
        this._events = events;
        this._lastSeq = lastSeq;
        this.renderHistory(nearBottom);
      }, () => {});
    }, 15000);
  },
  loadHistory(scrollBottom, done) {
    const chat = this._chat;
    this.req('/history?chat=' + encodeURIComponent(chat.id) + '&limit=' + EVENTS, 'GET', null, (d) => {
      if (this._chat !== chat) return;
      this._events = d.events || [];
      this._lastSeq = this._events.length ? this._events[this._events.length - 1].seq : 0;
      this.renderHistory(scrollBottom);
      if (done) done(true);
    }, (err) => {
      this.sd({ status: '履歴NG: ' + err, hint: 'BACKで一覧へ' });
      if (done) done(false);
    });
  },
  fmtTime(ms) {
    if (!ms) return '--:--';
    const d = new Date(ms);
    const now = new Date();
    const h = d.getHours();
    const m = ('0' + d.getMinutes()).slice(-2);
    const sameDay = d.getFullYear() === now.getFullYear()
      && d.getMonth() === now.getMonth() && d.getDate() === now.getDate();
    if (sameDay) return h + ':' + m;
    const mo = ('0' + (d.getMonth() + 1)).slice(-2);
    const da = ('0' + d.getDate()).slice(-2);
    const hh = ('0' + h).slice(-2);
    return d.getFullYear() + '/' + mo + '/' + da + ' ' + hh + ':' + m;
  },
  renderHistory(scrollBottom) {
    const patch = {};
    let estH = 60;
    for (let i = 0; i < ROWS; i++) {
      patch['R' + i] = '';
      patch['R' + i + 'c'] = 'row gone';
    }
    for (let i = 0; i < EVENTS; i++) {
      const ev = this._events[i];
      if (!ev) {
        patch['M' + i] = '';
        patch['M' + i + 'c'] = 'meta gone';
        patch['E' + i] = '';
        patch['E' + i + 'c'] = 'ev gone';
        patch['I' + i] = '';
        patch['I' + i + 'c'] = 'thumb gone2';
        continue;
      }
      const who = ev.role === 'user' ? '自分' : (ev.role === 'assistant' ? 'Muse' : ev.role);
      let text = String(ev.text || '');
      const mine = ev.role === 'user';
      patch['M' + i] = this.fmtTime(ev.at) + ' ' + who;
      patch['M' + i + 'c'] = mine ? 'meta mine' : 'meta';
      patch['E' + i] = text;
      patch['E' + i + 'c'] = mine ? 'ev mine' : 'ev';
      if (ev.img && ev.img.path) {
        patch['I' + i] = BASE + '/thumb?token=' + TOKEN
          + '&mime=' + encodeURIComponent(ev.img.mime || 'image/webp')
          + '&path=' + encodeURIComponent(ev.img.path);
        let bi = 13;
        if (ev.img.w && ev.img.h) {
          const ar = ev.img.w / ev.img.h;
          let best = 1e9;
          for (let b = 0; b < THUMB_BOXES.length; b++) {
            const d = Math.abs(Math.log(ar / THUMB_BOXES[b][0]));
            if (d < best) { best = d; bi = b; }
          }
        }
        patch['I' + i + 'c'] = 'th' + bi;
        ev._th = THUMB_BOXES[bi][2] + 8;
      } else {
        patch['I' + i] = '';
        patch['I' + i + 'c'] = 'thumb gone2';
      }
      // Width-aware line estimate: full-width chars count 2 units,
      // half-width 1; ~52 units fit the 436px / 16px line. The old
      // chars/26 estimate overshot the real height by ~4 swipes, so
      // the internal scroll position sat far below the visible bottom.
      ev._top = estH;
      let lines = 0;
      for (const part of text.split('\n')) {
        let units = 0;
        for (let k = 0; k < part.length; k++) units += part.charCodeAt(k) > 0x2e7f ? 2 : 1;
        lines += Math.max(1, Math.ceil(units / 54));
      }
      estH += 16 + lines * 20 + 8 + (ev.img ? (ev._th || 288) : 0);
    }
    this._svMax = Math.max(0, estH - 300);
    if (scrollBottom) patch.svTop = this._svMax;
    this.sd(patch);
    if (this._screen === 'history') {
      this.sd({ status: this._events.length + '件表示', hint: 'スワイプでスクロール / タップで音声入力 / BACK一覧' });
    }
  },
  sd(patch) {
    if (patch && typeof patch.svTop === 'number') this._svTop = patch.svTop;
    this.setData(patch);
  },
  // Double swipe: ArrowUp -> top of current message,
  // ArrowDown -> top of next message.
  jumpMessage(dir, baseTop) {
    const base = typeof baseTop === 'number' ? baseTop : this._svTop;
    const tops = this._events.map(ev => ev._top || 0);
    let target = null;
    let idx = 0;
    if (dir < 0) {
      tops.forEach((t, i) => { if (t <= base + 30) { target = t; idx = i; } });
      if (target === null) { target = 0; idx = 0; }
      // Already at this message's top: go to the previous one.
      if (idx > 0 && base - tops[idx] < 40) { idx--; target = tops[idx]; }
    } else {
      for (let i = 0; i < tops.length; i++) if (tops[i] > base + 10) { target = tops[i]; idx = i; break; }
      if (target === null) { target = this._svMax || 0; idx = tops.length - 1; }
    }
    this.sd({ svTop: Math.min(this._svMax || 0, Math.max(0, target)), svAnchor: 'M' + idx });
  },
  scrollBy(dy) {
    const max = this._svMax || 0;
    const next = Math.min(max, Math.max(0, this._svTop + dy));
    this.sd({ svTop: next });
  },

  // ---------- voice compose ----------
  showOv(t1, t2) { this.sd({ ovCls: 'ov', ovT1: t1, ovT2: t2 }); },
  hideOv() { this.sd({ ovCls: 'ov gone3', ovT1: '', ovT2: '' }); },
  listen() {
    if (typeof SpeechRecognition === 'undefined') {
      this.sd({ status: 'SpeechRecognition がありません' });
      return;
    }
    let rec = null;
    try { rec = new SpeechRecognition(); } catch (e) {
      this.sd({ status: 'ASR生成NG: ' + String(e).slice(0, 30) });
      return;
    }
    this._rec = rec;
    this._heard = '';
    this._photo = null;
    this._photoSel = null;
    this._savedTop = this._svTop || 0;
    this._screen = 'listening';
    try { rec.lang = 'ja-JP'; } catch (e) { /* ignore */ }
    try { rec.interimResults = true; } catch (e) { /* ignore */ }
    try { rec.continuous = false; } catch (e) { /* ignore */ }
    rec.onresult = (ev) => {
      try {
        let transcript = '';
        let isFinal = false;
        if (ev && typeof ev.transcript === 'string') {
          transcript = ev.transcript;
          isFinal = true;
        } else if (ev && ev.results && ev.results.length) {
          const last = ev.results[ev.results.length - 1];
          const alt = last && last[0];
          transcript = (alt && alt.transcript) || '';
          isFinal = !!(last && last.isFinal);
        }
        if (isFinal && transcript) {
          this._heard = transcript;
          this._screen = 'compose';
          this.showOv('認識完了: ' + transcript, 'タップ送信 / 上スワイプ撮影選択 / 下スワイプ聞き直し / BACK取消');
        } else if (transcript) {
          this.showOv('認識中: ' + transcript.slice(-60), 'BACKで取消');
        }
      } catch (e) { /* ignore */ }
    };
    rec.onerror = (ev) => {
      if (this._screen !== 'listening') return;
      this._screen = 'history';
      const msg = (ev && (ev.error || ev.errMsg)) || 'unknown';
      this.hideOv();
      this.sd({ status: 'ASRエラー: ' + String(msg).slice(0, 30), hint: 'タップで音声入力 / BACK一覧' });
    };
    rec.onend = () => {
      if (this._screen === 'listening') {
        this._screen = 'history';
        this.hideOv();
        this.sd({ status: '聞き取れませんでした', hint: 'タップで音声入力 / BACK一覧' });
      }
    };
    this.showOv('認識中… 話してください', 'BACKで取消');
    try { rec.start(); } catch (e) {
      this._screen = 'history';
      this.hideOv();
      this.sd({ status: 'ASR開始NG: ' + String(e).slice(0, 30) });
    }
  },
  cancelListen() {
    try { if (this._rec) this._rec.stop(); } catch (e) { /* ignore */ }
    this._screen = 'history';
    this.hideOv();
    this.sd({ status: '取消しました', hint: 'タップで音声入力 / BACK一覧' });
  },
  cyclePhotoSel() {
    const order = [null, 'low', 'high'];
    const i = order.indexOf(this._photoSel || null);
    this._photoSel = order[(i + 1) % 3];
    if (this._photoSel) {
      this.showOv('認識完了: ' + this._heard,
        '撮影: ' + this._photoSel + '（タップで撮影）/ 上スワイプで画質変更 / BACK取消');
    } else {
      this.showOv('認識完了: ' + this._heard,
        'タップ送信 / 上スワイプ撮影選択 / 下スワイプ聞き直し / BACK取消');
    }
  },
  async takePhoto() {
    if (this._screen !== 'compose' || this._shooting) return;
    this._shooting = true;
    this.showOv('撮影中…', '');
    try {
      const ctx = wx.media.createCameraContext();
      const photo = await ctx.takePhoto({
        quality: this._photoSel || this._quality, mode: 'default', enableSystemPreview: true
      });
      this._photo = {
        data_base64: wx.arrayBufferToBase64(photo.data),
        mime_type: photo.mimeType || 'image/webp',
        filename: 'glasses-photo.webp'
      };
      this._photoSel = null;
      this.showOv('認識完了: ' + this._heard, '写真添付済 / タップ送信 / 上スワイプ撮り直し / 下スワイプ聞き直し / BACK取消');
    } catch (e) {
      this.showOv('撮影NG: ' + String((e && e.message) || e).slice(0, 40),
        'タップ送信 / 上スワイプ撮影選択 / 下スワイプ聞き直し / BACK取消');
    }
    this._shooting = false;
  },
  sendHeard() {
    const text = this._heard;
    if (!text && !this._photo) return;
    this._screen = 'waiting';
    this.hideOv();
    this.sd({ status: '送信中…', hint: '' });
    const beforeSeq = this._lastSeq;
    this.req('/send', 'POST', { chat: this._chat.id, text: text, image: this._photo || undefined }, () => {
      this._photo = null;
      this.sd({ status: '送信済み — 返信待ち…' });
      this.waitReply(beforeSeq, 0);
    }, (err) => {
      this._screen = 'compose';
      this.showOv('送信NG: ' + err, 'タップで再送 / BACKで取消');
    });
  },
  // Long-poll: server holds /wait until the subscribe stream
  // reports a new message, so the reply shows immediately.
  waitReply(beforeSeq, n, act) {
    if (this._screen !== 'waiting') return;
    if (n > 40) {
      this._screen = 'history';
      this.loadHistory(true);
      this.sd({ status: '返信待ちタイムアウト（3分）' });
      return;
    }
    this.req('/wait?chat=' + encodeURIComponent(this._chat.id) + '&after=' + beforeSeq + '&act=' + encodeURIComponent(act || ''), 'GET', null, (d) => {
      if (this._screen !== 'waiting') return;
      const events = d.events || [];
      const fresh = events.filter(ev => ev.seq > beforeSeq && ev.role === 'assistant');
      if (fresh.length) {
        this._events = events;
        this._lastSeq = events.length ? events[events.length - 1].seq : beforeSeq;
        this._screen = 'history';
        this.renderHistory(true);
        this.speak(String(fresh[fresh.length - 1].text || ''));
      } else {
        const a = d.activity || act || '';
        if (events.length) {
          this._events = events;
          this._lastSeq = events[events.length - 1].seq;
          this.renderHistory(true);
        }
        this.sd({ status: a ? ('返信待ち… ' + a) : '返信待ち…' });
        this.waitReply(beforeSeq, n + 1, a);
      }
    }, () => { this.pollReply(beforeSeq, 0); });
  },
  pollReply(beforeSeq, n) {
    if (this._screen !== 'waiting') return;
    if (n > 36) {
      this._screen = 'history';
      this.loadHistory(true);
      this.sd({ status: '返信待ちタイムアウト（3分）' });
      return;
    }
    this._pollTimer = setTimeout(() => {
      this.loadHistory(false, (ok) => {
        if (this._screen !== 'waiting') return;
        const fresh = this._events.filter(ev => ev.seq > beforeSeq && ev.role === 'assistant');
        if (ok && fresh.length) {
          this._screen = 'history';
          this.renderHistory(true);
          const last = fresh[fresh.length - 1];
          this.speak(String(last.text || ''));
        } else {
          this.sd({ status: '返信待ち… (' + ((n + 1) * 5) + '秒)' });
          this.pollReply(beforeSeq, n + 1);
        }
      });
    }, 5000);
  },
  speak(text) {
    if (!this._ttsOn) return;
    try {
      if (typeof wx !== 'undefined' && wx.speech && typeof wx.speech.playTTS === 'function'
          && text.length > 0 && text.length <= 120) {
        wx.speech.playTTS(text);
      }
    } catch (e) { /* ignore */ }
  },

  // ---------- keys ----------
  onKeyUp(event) {
    const code = event.code || '';
    const isBack = code === 'Backspace' || code === 'Escape' || code === 'BrowserBack'
      || code === 'Back' || code === 'GoBack';
    if (isBack) {
      if (this._screen === 'listening') { event.preventDefault(); this.cancelListen(); return; }
      if (this._screen === 'compose') {
        event.preventDefault();
        this._screen = 'history';
        this.hideOv();
        this.sd({ status: '取消しました', hint: 'タップで音声入力 / BACK一覧' });
        return;
      }
      if (this._screen === 'waiting') {
        event.preventDefault();
        this._screen = 'history';
        if (this._pollTimer) clearTimeout(this._pollTimer);
        this.loadHistory(true);
        return;
      }
      if (this._screen === 'history') {
        event.preventDefault();
        this.loadChats();
        return;
      }
      // list: BACK passes through (exit); reload is a menu row
      return;
    }
    if (code === 'ArrowDown' || code === 'ArrowUp') {
      event.preventDefault();
      const dir = code === 'ArrowDown' ? 1 : -1;
      if (this._screen === 'list' && this._chats.length) {
        this._sel = Math.min(Math.min(this._chats.length, ROWS - 2) + 1, Math.max(0, this._sel + dir));
        this.renderList();
      } else if (this._screen === 'history') {
        const now = Date.now();
        const dbl = this._lastSwipeDir === dir && now - (this._lastSwipeAt || 0) < 600;
        if (dbl) {
          this.jumpMessage(dir, this._swipeBaseTop);
          this._lastSwipeDir = 0;
        } else {
          this._swipeBaseTop = this._svTop;
          this._lastSwipeDir = dir;
          this._lastSwipeAt = now;
          this.scrollBy(dir * 280);
        }
      } else if (this._screen === 'compose') {
        if (code === 'ArrowUp') this.cyclePhotoSel();
        else this.listen();
      }
      return;
    }
    if (code === 'Enter') {
      event.preventDefault();
      if (this._screen === 'list') {
        if (this._sel === Math.min(this._chats.length, ROWS - 2)) {
          this.loadChats();
          return;
        }
        if (this._sel > Math.min(this._chats.length, ROWS - 2)) {
          this._ttsOn = !this._ttsOn;
          try {
            if (typeof wx !== 'undefined' && wx.setStorage) {
              wx.setStorage({ key: 'muse_tts', data: this._ttsOn ? 'on' : 'off' });
            }
          } catch (e) { /* ignore */ }
          this.renderList();
          return;
        }
        const chat = this._chats[this._sel];
        if (chat) this.openChat(chat);
      } else if (this._screen === 'history') {
        this.listen();
      } else if (this._screen === 'compose') {
        if (this._photoSel) this.takePhoto();
        else this.sendHeard();
      }
    }
  }
}
</script>

<page>
  <view class="container">
    <scroll-view class="sv" scroll-y="true" scroll-top="{{ svTop }}" scroll-into-view="{{ svAnchor }}">
    <text class="head">{{ head }}</text>
    <text class="status">{{ status }}</text>
    <text class="{{ R0c }}">{{ R0 }}</text>
    <text class="{{ R1c }}">{{ R1 }}</text>
    <text class="{{ R2c }}">{{ R2 }}</text>
    <text class="{{ R3c }}">{{ R3 }}</text>
    <text class="{{ R4c }}">{{ R4 }}</text>
    <text class="{{ R5c }}">{{ R5 }}</text>
    <text class="{{ R6c }}">{{ R6 }}</text>
    <text class="{{ R7c }}">{{ R7 }}</text>
    <text class="{{ R8c }}">{{ R8 }}</text>
    <text class="{{ R9c }}">{{ R9 }}</text>
    <text class="{{ R10c }}">{{ R10 }}</text>
    <text class="{{ R11c }}">{{ R11 }}</text>
    <text id="M0" class="{{ M0c }}">{{ M0 }}</text>
    <text class="{{ E0c }}">{{ E0 }}</text>
    <image class="{{ I0c }}" src="{{ I0 }}" />
    <text id="M1" class="{{ M1c }}">{{ M1 }}</text>
    <text class="{{ E1c }}">{{ E1 }}</text>
    <image class="{{ I1c }}" src="{{ I1 }}" />
    <text id="M2" class="{{ M2c }}">{{ M2 }}</text>
    <text class="{{ E2c }}">{{ E2 }}</text>
    <image class="{{ I2c }}" src="{{ I2 }}" />
    <text id="M3" class="{{ M3c }}">{{ M3 }}</text>
    <text class="{{ E3c }}">{{ E3 }}</text>
    <image class="{{ I3c }}" src="{{ I3 }}" />
    <text id="M4" class="{{ M4c }}">{{ M4 }}</text>
    <text class="{{ E4c }}">{{ E4 }}</text>
    <image class="{{ I4c }}" src="{{ I4 }}" />
    <text id="M5" class="{{ M5c }}">{{ M5 }}</text>
    <text class="{{ E5c }}">{{ E5 }}</text>
    <image class="{{ I5c }}" src="{{ I5 }}" />
    <text id="M6" class="{{ M6c }}">{{ M6 }}</text>
    <text class="{{ E6c }}">{{ E6 }}</text>
    <image class="{{ I6c }}" src="{{ I6 }}" />
    <text id="M7" class="{{ M7c }}">{{ M7 }}</text>
    <text class="{{ E7c }}">{{ E7 }}</text>
    <image class="{{ I7c }}" src="{{ I7 }}" />
    <text id="M8" class="{{ M8c }}">{{ M8 }}</text>
    <text class="{{ E8c }}">{{ E8 }}</text>
    <image class="{{ I8c }}" src="{{ I8 }}" />
    <text id="M9" class="{{ M9c }}">{{ M9 }}</text>
    <text class="{{ E9c }}">{{ E9 }}</text>
    <image class="{{ I9c }}" src="{{ I9 }}" />
    <text id="M10" class="{{ M10c }}">{{ M10 }}</text>
    <text class="{{ E10c }}">{{ E10 }}</text>
    <image class="{{ I10c }}" src="{{ I10 }}" />
    <text id="M11" class="{{ M11c }}">{{ M11 }}</text>
    <text class="{{ E11c }}">{{ E11 }}</text>
    <image class="{{ I11c }}" src="{{ I11 }}" />
    <text id="M12" class="{{ M12c }}">{{ M12 }}</text>
    <text class="{{ E12c }}">{{ E12 }}</text>
    <image class="{{ I12c }}" src="{{ I12 }}" />
    <text id="M13" class="{{ M13c }}">{{ M13 }}</text>
    <text class="{{ E13c }}">{{ E13 }}</text>
    <image class="{{ I13c }}" src="{{ I13 }}" />
    <text id="M14" class="{{ M14c }}">{{ M14 }}</text>
    <text class="{{ E14c }}">{{ E14 }}</text>
    <image class="{{ I14c }}" src="{{ I14 }}" />
    <text id="M15" class="{{ M15c }}">{{ M15 }}</text>
    <text class="{{ E15c }}">{{ E15 }}</text>
    <image class="{{ I15c }}" src="{{ I15 }}" />
    <text id="M16" class="{{ M16c }}">{{ M16 }}</text>
    <text class="{{ E16c }}">{{ E16 }}</text>
    <image class="{{ I16c }}" src="{{ I16 }}" />
    <text id="M17" class="{{ M17c }}">{{ M17 }}</text>
    <text class="{{ E17c }}">{{ E17 }}</text>
    <image class="{{ I17c }}" src="{{ I17 }}" />
    <text id="M18" class="{{ M18c }}">{{ M18 }}</text>
    <text class="{{ E18c }}">{{ E18 }}</text>
    <image class="{{ I18c }}" src="{{ I18 }}" />
    <text id="M19" class="{{ M19c }}">{{ M19 }}</text>
    <text class="{{ E19c }}">{{ E19 }}</text>
    <image class="{{ I19c }}" src="{{ I19 }}" />
    <text id="M20" class="{{ M20c }}">{{ M20 }}</text>
    <text class="{{ E20c }}">{{ E20 }}</text>
    <image class="{{ I20c }}" src="{{ I20 }}" />
    <text id="M21" class="{{ M21c }}">{{ M21 }}</text>
    <text class="{{ E21c }}">{{ E21 }}</text>
    <image class="{{ I21c }}" src="{{ I21 }}" />
    <text id="M22" class="{{ M22c }}">{{ M22 }}</text>
    <text class="{{ E22c }}">{{ E22 }}</text>
    <image class="{{ I22c }}" src="{{ I22 }}" />
    <text id="M23" class="{{ M23c }}">{{ M23 }}</text>
    <text class="{{ E23c }}">{{ E23 }}</text>
    <image class="{{ I23c }}" src="{{ I23 }}" />
    <text id="M24" class="{{ M24c }}">{{ M24 }}</text>
    <text class="{{ E24c }}">{{ E24 }}</text>
    <image class="{{ I24c }}" src="{{ I24 }}" />
    <text id="M25" class="{{ M25c }}">{{ M25 }}</text>
    <text class="{{ E25c }}">{{ E25 }}</text>
    <image class="{{ I25c }}" src="{{ I25 }}" />
    <text id="M26" class="{{ M26c }}">{{ M26 }}</text>
    <text class="{{ E26c }}">{{ E26 }}</text>
    <image class="{{ I26c }}" src="{{ I26 }}" />
    <text id="M27" class="{{ M27c }}">{{ M27 }}</text>
    <text class="{{ E27c }}">{{ E27 }}</text>
    <image class="{{ I27c }}" src="{{ I27 }}" />
    <text id="M28" class="{{ M28c }}">{{ M28 }}</text>
    <text class="{{ E28c }}">{{ E28 }}</text>
    <image class="{{ I28c }}" src="{{ I28 }}" />
    <text id="M29" class="{{ M29c }}">{{ M29 }}</text>
    <text class="{{ E29c }}">{{ E29 }}</text>
    <image class="{{ I29c }}" src="{{ I29 }}" />
    <text class="hint">{{ hint }}</text>
    </scroll-view>
    <view class="{{ ovCls }}">
      <text class="ovT">{{ ovT1 }}</text>
      <text class="ovH">{{ ovT2 }}</text>
    </view>
  </view>
</page>

<style>
.container {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 6px;
}
.sv {
  width: 448px;
  height: 338px;
}
.head {
  color: #40FF5E;
  font-size: 20px;
  line-height: 24px;
  width: 436px;
}
.status {
  color: #40FF5E99;
  font-size: 16px;
  line-height: 20px;
  width: 436px;
  margin-bottom: 6px;
}
.row {
  color: #40FF5E;
  font-size: 20px;
  line-height: 26px;
  width: 436px;
}
.sel {
  background-color: #40FF5E;
  color: #000000;
}
.meta {
  color: #2E9E4F;
  font-size: 13px;
  line-height: 16px;
  width: 436px;
}
.ev {
  color: #40FF5E;
  font-size: 16px;
  line-height: 20px;
  width: 436px;
  margin-bottom: 8px;
}
.mine {
  color: #B8FFC4;
  background-color: #0D2E16;
}
.hint {
  color: #40FF5E80;
  font-size: 15px;
  line-height: 19px;
  width: 436px;
  margin-top: 6px;
}
.ov {
  position: fixed;
  left: 24px;
  top: 80px;
  width: 400px;
  background-color: #000000;
  border: 2px solid #40FF5E;
  padding: 12px;
}
.ovT {
  color: #40FF5E;
  font-size: 18px;
  line-height: 24px;
  width: 376px;
}
.ovH {
  color: #40FF5E80;
  font-size: 15px;
  line-height: 19px;
  width: 376px;
  margin-top: 6px;
}
.th0 {
  width: 72px;
  height: 360px;
  margin-bottom: 8px;
}
.th1 {
  width: 81px;
  height: 360px;
  margin-bottom: 8px;
}
.th2 {
  width: 90px;
  height: 359px;
  margin-bottom: 8px;
}
.th3 {
  width: 101px;
  height: 359px;
  margin-bottom: 8px;
}
.th4 {
  width: 113px;
  height: 359px;
  margin-bottom: 8px;
}
.th5 {
  width: 127px;
  height: 360px;
  margin-bottom: 8px;
}
.th6 {
  width: 142px;
  height: 360px;
  margin-bottom: 8px;
}
.th7 {
  width: 159px;
  height: 360px;
  margin-bottom: 8px;
}
.th8 {
  width: 178px;
  height: 359px;
  margin-bottom: 8px;
}
.th9 {
  width: 200px;
  height: 360px;
  margin-bottom: 8px;
}
.th10 {
  width: 224px;
  height: 360px;
  margin-bottom: 8px;
}
.th11 {
  width: 250px;
  height: 359px;
  margin-bottom: 8px;
}
.th12 {
  width: 281px;
  height: 360px;
  margin-bottom: 8px;
}
.th13 {
  width: 314px;
  height: 360px;
  margin-bottom: 8px;
}
.th14 {
  width: 320px;
  height: 327px;
  margin-bottom: 8px;
}
.th15 {
  width: 320px;
  height: 292px;
  margin-bottom: 8px;
}
.th16 {
  width: 320px;
  height: 261px;
  margin-bottom: 8px;
}
.th17 {
  width: 320px;
  height: 233px;
  margin-bottom: 8px;
}
.th18 {
  width: 320px;
  height: 208px;
  margin-bottom: 8px;
}
.th19 {
  width: 320px;
  height: 186px;
  margin-bottom: 8px;
}
.th20 {
  width: 320px;
  height: 166px;
  margin-bottom: 8px;
}
.th21 {
  width: 320px;
  height: 148px;
  margin-bottom: 8px;
}
.th22 {
  width: 320px;
  height: 132px;
  margin-bottom: 8px;
}
.th23 {
  width: 320px;
  height: 118px;
  margin-bottom: 8px;
}
.th24 {
  width: 320px;
  height: 105px;
  margin-bottom: 8px;
}
.th25 {
  width: 320px;
  height: 94px;
  margin-bottom: 8px;
}
.th26 {
  width: 320px;
  height: 84px;
  margin-bottom: 8px;
}
.th27 {
  width: 320px;
  height: 75px;
  margin-bottom: 8px;
}
.th28 {
  width: 320px;
  height: 67px;
  margin-bottom: 8px;
}
.gone2 {
  width: 0px;
  height: 0px;
  margin: 0px;
}
.gone3 {
  display: none;
}
.gone {
  height: 0px;
  font-size: 0px;
  line-height: 0px;
  margin: 0px;
  padding: 0px;
}
</style>
