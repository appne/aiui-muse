#!/usr/bin/env python3
"""Generate pages/index/index.ink for aiui-muse (literal row/event slots)."""
import os

ROWS = 12
EVENTS = 30
LINES = 600

setup = r'''
// aiui-muse: Muse chat viewer + voice sender for Rokid Glasses.
// Talks to the muse-web service on the user's laptop (Tailscale), which
// holds the Muse web session and speaks the private web protocol.
// Screens: list -> history -> compose (voice) -> waiting.
// Gestures: swipe up/down = move/scroll, tap (Enter) = open/voice/send,
// BACK = back / reload-then-exit on the list screen. build muse-b43.
const BASE = 'http://100.124.235.107:18766';
const TOKEN = 'gchat-4c1d9a72';
const ROWS = 12;
const THUMB_BOXES = [[0.2,72,360],[0.224,81,360],[0.251,90,359],[0.281,101,359],[0.315,113,359],[0.352,127,360],[0.395,142,360],[0.442,159,360],[0.495,178,359],[0.555,200,360],[0.621,224,360],[0.696,250,359],[0.779,281,360],[0.873,314,360],[0.977,320,327],[1.095,320,292],[1.226,320,261],[1.373,320,233],[1.538,320,208],[1.723,320,186],[1.929,320,166],[2.161,320,148],[2.42,320,132],[2.71,320,118],[3.036,320,105],[3.4,320,94],[3.808,320,84],[4.265,320,75],[4.777,320,67]];
const EVENTS = 30;
const LINES = 600;

export default {
  data: {
    build: 'muse-b43',
    head: 'Muse muse-b43',
    status: '起動中…',
    hint: '',
    svTop: 0,
    svAnchor: '',
    ovCls: 'ov gone3',
    pinText: '',
    ovT1: '',
    ovT2: '',
__DATA_SLOTS__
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
      this._chats = [{ id: '__summary__', title: 'まとめ（12時間）' }].concat(d.chats || []);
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
    for (let i = 0; i < LINES; i++) {
      patch['L' + i] = '';
      patch['L' + i + 'c'] = 'ev gone';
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
    if (chat.id === '__summary__') { this.loadSummary(); return; }
    this.loadHistory(true);
    this.startAutoRefresh();
  },
  loadSummary() {
    this.req('/summary?hours=12', 'GET', null, (d) => {
      if (!this._chat || this._chat.id !== '__summary__') return;
      this._summaryGroups = d.groups || [];
      const events = [];
      for (const g of this._summaryGroups) {
        events.push({ role: 'sep', text: '━━ ' + g.title + ' ━━', at: 0, seq: 0 });
        for (const ev of g.events) events.push(ev);
      }
      this._events = events;
      this._lastSeq = 0;
      this.renderHistory(false);
      this.sd({ svTop: 0, status: this._summaryGroups.length + 'チャンネル', hint: 'スワイプでスクロール / タップで送信先選択 / BACK一覧' });
    }, (err) => {
      this.sd({ status: 'まとめNG: ' + err, hint: 'BACKで一覧へ' });
    });
  },
  showChannelSelect() {
    this._screen = 'chselect';
    this._chSel = 0;
    this.renderChannelSelect();
  },
  renderChannelSelect() {
    const names = (this._summaryGroups || []).map((g, i) =>
      (i === this._chSel ? '> ' : '  ') + g.title).join('\n');
    this.showOv('送信先チャンネル\n' + names, 'スワイプ選択 / タップで音声入力 / BACK取消');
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
    for (let i = 0; i < ROWS; i++) {
      patch['R' + i] = '';
      patch['R' + i + 'c'] = 'row gone';
    }
    // Flatten events into display lines with markdown-ish classes:
    // headings larger/bold, bold lines bold, lists indented.
    const lines = [];
    let estH = 60;
    for (const ev of this._events) {
      const who = ev.role === 'user' ? '自分' : (ev.role === 'assistant' ? 'Muse' : ev.role);
      const mine = ev.role === 'user';
      ev._top = estH;
      ev._anchor = 'L' + lines.length;
      if (ev.role === 'sep') {
        lines.push({ text: ev.text, cls: 'sep' });
        estH += 36;
        continue;
      }
      lines.push({ text: this.fmtTime(ev.at) + ' ' + who, cls: mine ? 'meta mine' : 'meta' });
      estH += 16;
      const body = String(ev.text || '');
      for (const raw of body.split('\n')) {
        let t = raw;
        let cls = mine ? 'ev mine' : 'ev';
        let lh = 20;
        const hm = t.match(/^(#{1,3})\s+(.*)$/);
        if (hm) {
          t = hm[2];
          cls = hm[1].length === 1 ? 'h1' : 'h2';
          lh = hm[1].length === 1 ? 28 : 24;
        } else if (/^\s*[-*]\s+/.test(t)) {
          t = '・' + t.replace(/^\s*[-*]\s+/, '');
          cls = mine ? 'li mine' : 'li';
        } else if (/^\*\*[^*]+\*\*:?$/.test(t.trim())) {
          cls = mine ? 'bold mine' : 'bold';
        }
        t = t.replace(/\*\*([^*]+)\*\*/g, '$1').replace(/`([^`]+)`/g, '$1');
        const prev = lines[lines.length - 1];
        if (prev && prev.cls === cls && (cls === 'ev' || cls === 'ev mine')) {
          prev.text += '\n' + t;
        } else {
          lines.push({ text: t, cls: cls });
        }
        let units = 0;
        for (let k = 0; k < t.length; k++) units += t.charCodeAt(k) > 0x2e7f ? 2 : 1;
        estH += Math.max(1, Math.ceil(units / 54)) * lh;
      }
      if (ev.img && ev.img.path) {
        let bi = 13;
        if (ev.img.w && ev.img.h) {
          const ar = ev.img.w / ev.img.h;
          let best = 1e9;
          for (let b = 0; b < THUMB_BOXES.length; b++) {
            const d = Math.abs(Math.log(ar / THUMB_BOXES[b][0]));
            if (d < best) { best = d; bi = b; }
          }
        }
        lines.push({ img: BASE + '/thumb?token=' + TOKEN
          + '&mime=' + encodeURIComponent(ev.img.mime || 'image/webp')
          + '&path=' + encodeURIComponent(ev.img.path), cls: 'th' + bi });
        estH += THUMB_BOXES[bi][2] + 8;
      }
      estH += 8;
    }
    for (let i = 0; i < LINES; i++) {
      const ln = lines[i];
      if (!ln) {
        patch['L' + i] = '';
        patch['L' + i + 'c'] = 'ev gone';
        patch['I' + i] = '';
        patch['I' + i + 'c'] = 'thumb gone2';
      } else if (ln.img) {
        patch['L' + i] = '';
        patch['L' + i + 'c'] = 'ev gone';
        patch['I' + i] = ln.img;
        patch['I' + i + 'c'] = ln.cls;
      } else {
        patch['L' + i] = ln.text;
        patch['L' + i + 'c'] = ln.text ? ln.cls : 'ev blank';
        patch['I' + i] = '';
        patch['I' + i + 'c'] = 'thumb gone2';
      }
    }
    this._svMax = Math.max(0, estH - 60);
    if (scrollBottom) patch.svTop = Math.max(0, estH - 300);
    this.sd(patch);
    if (this._screen === 'history') {
      this.sd({ status: this._events.length + '件表示', hint: 'スワイプでスクロール / タップで音声入力 / BACK一覧' });
    }
  },
  sd(patch) {
    if (patch && typeof patch.status === 'string') {
      patch.pinText = this._screen === 'waiting' ? patch.status : '';
    }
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
    this.sd({ svTop: Math.min(this._svMax || 0, Math.max(0, target)), svAnchor: (this._events[idx] && this._events[idx]._anchor) || '' });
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
      if (this._rec !== rec) return;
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
      if (this._rec !== rec || this._screen !== 'listening') return;
      this._screen = 'history';
      const msg = (ev && (ev.error || ev.errMsg)) || 'unknown';
      this.hideOv();
      this.sd({ status: 'ASRエラー: ' + String(msg).slice(0, 30), hint: 'タップで音声入力 / BACK一覧' });
    };
    rec.onend = () => {
      if (this._rec === rec && this._screen === 'listening') {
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
      if (this._screen === 'chselect') {
        event.preventDefault();
        this._screen = 'history';
        this.hideOv();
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
      if (this._screen === 'chselect') {
        const n = (this._summaryGroups || []).length;
        this._chSel = Math.min(Math.max(0, n - 1), Math.max(0, this._chSel + dir));
        this.renderChannelSelect();
      } else if (this._screen === 'list' && this._chats.length) {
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
      } else if (this._screen === 'chselect') {
        const g = (this._summaryGroups || [])[this._chSel];
        if (g) {
          this._chat = { id: g.id, title: g.title };
          this._screen = 'history';
          this.sd({ head: g.title });
          this.listen();
        }
      } else if (this._screen === 'history') {
        if (this._chat && this._chat.id === '__summary__') this.showChannelSelect();
        else this.listen();
      } else if (this._screen === 'compose') {
        if (this._photoSel) this.takePhoto();
        else this.sendHeard();
      }
    }
  }
}
'''

data_slots = []
for i in range(ROWS):
    data_slots.append(f"    R{i}: '', R{i}c: 'row gone',")
for i in range(LINES):
    data_slots.append(f"    L{i}: '', L{i}c: 'ev gone', I{i}: '', I{i}c: 'thumb gone2',")
setup = setup.replace('__DATA_SLOTS__', '\n'.join(data_slots))

template_rows = '\n'.join(
    f'    <text class="{{{{ R{i}c }}}}">{{{{ R{i} }}}}</text>' for i in range(ROWS))
template_events = '\n'.join(
    f'    <text id="L{i}" class="{{{{ L{i}c }}}}">{{{{ L{i} }}}}</text>\n'
    f'    <image class="{{{{ I{i}c }}}}" src="{{{{ I{i} }}}}" />' for i in range(LINES))

ink = f'''<script def>
{{
  "navigationBarTitleText": "Muse"
}}
</script>

<script setup>{setup}</script>

<page>
  <view class="container">
    <scroll-view class="sv" scroll-y="true" scroll-top="{{{{ svTop }}}}" scroll-into-view="{{{{ svAnchor }}}}">
    <text class="head">{{{{ head }}}}</text>
    <text class="status">{{{{ status }}}}</text>
{template_rows}
{template_events}
    <text class="hint">{{{{ hint }}}}</text>
    </scroll-view>
    <text class="pin">{{{{ pinText }}}}</text>
    <view class="{{{{ ovCls }}}}">
      <text class="ovT">{{{{ ovT1 }}}}</text>
      <text class="ovH">{{{{ ovT2 }}}}</text>
    </view>
  </view>
</page>

<style>
.container {{
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 6px;
}}
.sv {{
  width: 448px;
  height: 338px;
}}
.head {{
  color: #40FF5E;
  font-size: 20px;
  line-height: 24px;
  width: 436px;
}}
.status {{
  color: #40FF5E99;
  font-size: 16px;
  line-height: 20px;
  width: 436px;
  margin-bottom: 6px;
}}
.row {{
  color: #40FF5E;
  font-size: 20px;
  line-height: 26px;
  width: 436px;
}}
.sel {{
  background-color: #40FF5E;
  color: #000000;
}}
.meta {{
  color: #2E9E4F;
  font-size: 13px;
  line-height: 16px;
  width: 436px;
}}
.ev {{
  white-space: pre-wrap;
  color: #40FF5E;
  font-size: 16px;
  line-height: 20px;
  width: 436px;
  margin-bottom: 8px;
}}
.sep {{
  color: #000000;
  background-color: #40FF5E;
  font-size: 19px;
  line-height: 26px;
  font-weight: bold;
  width: 436px;
  margin-top: 10px;
}}
.h1 {{
  color: #B8FFC4;
  font-size: 22px;
  line-height: 28px;
  font-weight: bold;
  width: 436px;
}}
.h2 {{
  color: #B8FFC4;
  font-size: 19px;
  line-height: 24px;
  font-weight: bold;
  width: 436px;
}}
.bold {{
  color: #B8FFC4;
  font-size: 16px;
  line-height: 20px;
  font-weight: bold;
  width: 436px;
}}
.li {{
  color: #40FF5E;
  font-size: 16px;
  line-height: 20px;
  width: 420px;
  margin-left: 16px;
}}
.blank {{
  font-size: 8px;
  line-height: 10px;
  width: 436px;
}}
.mine {{
  color: #B8FFC4;
  background-color: #0D2E16;
}}
.hint {{
  color: #40FF5E80;
  font-size: 15px;
  line-height: 19px;
  width: 436px;
  margin-top: 6px;
}}
.pin {{
  position: fixed;
  top: 4px;
  right: 6px;
  color: #B8FFC4;
  font-size: 14px;
  line-height: 18px;
  text-shadow: -1px 0 0 #000000, 1px 0 0 #000000, 0 -1px 0 #000000, 0 1px 0 #000000;
}}
.ov {{
  position: fixed;
  left: 24px;
  top: 80px;
  width: 400px;
  background-color: #000000;
  border: 2px solid #40FF5E;
  padding: 12px;
}}
.ovT {{
  white-space: pre-wrap;
  color: #40FF5E;
  font-size: 18px;
  line-height: 24px;
  width: 376px;
}}
.ovH {{
  color: #40FF5E80;
  font-size: 15px;
  line-height: 19px;
  width: 376px;
  margin-top: 6px;
}}
.th0 {{
  width: 72px;
  height: 360px;
  margin-bottom: 8px;
}}
.th1 {{
  width: 81px;
  height: 360px;
  margin-bottom: 8px;
}}
.th2 {{
  width: 90px;
  height: 359px;
  margin-bottom: 8px;
}}
.th3 {{
  width: 101px;
  height: 359px;
  margin-bottom: 8px;
}}
.th4 {{
  width: 113px;
  height: 359px;
  margin-bottom: 8px;
}}
.th5 {{
  width: 127px;
  height: 360px;
  margin-bottom: 8px;
}}
.th6 {{
  width: 142px;
  height: 360px;
  margin-bottom: 8px;
}}
.th7 {{
  width: 159px;
  height: 360px;
  margin-bottom: 8px;
}}
.th8 {{
  width: 178px;
  height: 359px;
  margin-bottom: 8px;
}}
.th9 {{
  width: 200px;
  height: 360px;
  margin-bottom: 8px;
}}
.th10 {{
  width: 224px;
  height: 360px;
  margin-bottom: 8px;
}}
.th11 {{
  width: 250px;
  height: 359px;
  margin-bottom: 8px;
}}
.th12 {{
  width: 281px;
  height: 360px;
  margin-bottom: 8px;
}}
.th13 {{
  width: 314px;
  height: 360px;
  margin-bottom: 8px;
}}
.th14 {{
  width: 320px;
  height: 327px;
  margin-bottom: 8px;
}}
.th15 {{
  width: 320px;
  height: 292px;
  margin-bottom: 8px;
}}
.th16 {{
  width: 320px;
  height: 261px;
  margin-bottom: 8px;
}}
.th17 {{
  width: 320px;
  height: 233px;
  margin-bottom: 8px;
}}
.th18 {{
  width: 320px;
  height: 208px;
  margin-bottom: 8px;
}}
.th19 {{
  width: 320px;
  height: 186px;
  margin-bottom: 8px;
}}
.th20 {{
  width: 320px;
  height: 166px;
  margin-bottom: 8px;
}}
.th21 {{
  width: 320px;
  height: 148px;
  margin-bottom: 8px;
}}
.th22 {{
  width: 320px;
  height: 132px;
  margin-bottom: 8px;
}}
.th23 {{
  width: 320px;
  height: 118px;
  margin-bottom: 8px;
}}
.th24 {{
  width: 320px;
  height: 105px;
  margin-bottom: 8px;
}}
.th25 {{
  width: 320px;
  height: 94px;
  margin-bottom: 8px;
}}
.th26 {{
  width: 320px;
  height: 84px;
  margin-bottom: 8px;
}}
.th27 {{
  width: 320px;
  height: 75px;
  margin-bottom: 8px;
}}
.th28 {{
  width: 320px;
  height: 67px;
  margin-bottom: 8px;
}}
.gone2 {{
  width: 0px;
  height: 0px;
  margin: 0px;
}}
.gone3 {{
  display: none;
}}
.gone {{
  height: 0px;
  font-size: 0px;
  line-height: 0px;
  margin: 0px;
  padding: 0px;
}}
</style>
'''

out = os.path.join(os.path.dirname(__file__), '..', 'pages', 'index', 'index.ink')
with open(out, 'w') as f:
    f.write(ink)
print('wrote', out, len(ink), 'bytes')
