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
// BACK = back / reload-then-exit on the list screen. build muse-b9.
const BASE = 'http://100.124.235.107:18766';
const TOKEN = 'gchat-4c1d9a72';
const ROWS = 12;
const EVENTS = 30;

export default {
  data: {
    build: 'muse-b9',
    head: 'Muse muse-b9',
    status: '起動中…',
    hint: '',
    svTop: 0,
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
    M0: '', M0c: 'meta gone', E0: '', E0c: 'ev gone',
    M1: '', M1c: 'meta gone', E1: '', E1c: 'ev gone',
    M2: '', M2c: 'meta gone', E2: '', E2c: 'ev gone',
    M3: '', M3c: 'meta gone', E3: '', E3c: 'ev gone',
    M4: '', M4c: 'meta gone', E4: '', E4c: 'ev gone',
    M5: '', M5c: 'meta gone', E5: '', E5c: 'ev gone',
    M6: '', M6c: 'meta gone', E6: '', E6c: 'ev gone',
    M7: '', M7c: 'meta gone', E7: '', E7c: 'ev gone',
    M8: '', M8c: 'meta gone', E8: '', E8c: 'ev gone',
    M9: '', M9c: 'meta gone', E9: '', E9c: 'ev gone',
    M10: '', M10c: 'meta gone', E10: '', E10c: 'ev gone',
    M11: '', M11c: 'meta gone', E11: '', E11c: 'ev gone',
    M12: '', M12c: 'meta gone', E12: '', E12c: 'ev gone',
    M13: '', M13c: 'meta gone', E13: '', E13c: 'ev gone',
    M14: '', M14c: 'meta gone', E14: '', E14c: 'ev gone',
    M15: '', M15c: 'meta gone', E15: '', E15c: 'ev gone',
    M16: '', M16c: 'meta gone', E16: '', E16c: 'ev gone',
    M17: '', M17c: 'meta gone', E17: '', E17c: 'ev gone',
    M18: '', M18c: 'meta gone', E18: '', E18c: 'ev gone',
    M19: '', M19c: 'meta gone', E19: '', E19c: 'ev gone',
    M20: '', M20c: 'meta gone', E20: '', E20c: 'ev gone',
    M21: '', M21c: 'meta gone', E21: '', E21c: 'ev gone',
    M22: '', M22c: 'meta gone', E22: '', E22c: 'ev gone',
    M23: '', M23c: 'meta gone', E23: '', E23c: 'ev gone',
    M24: '', M24c: 'meta gone', E24: '', E24c: 'ev gone',
    M25: '', M25c: 'meta gone', E25: '', E25c: 'ev gone',
    M26: '', M26c: 'meta gone', E26: '', E26c: 'ev gone',
    M27: '', M27c: 'meta gone', E27: '', E27c: 'ev gone',
    M28: '', M28c: 'meta gone', E28: '', E28c: 'ev gone',
    M29: '', M29c: 'meta gone', E29: '', E29c: 'ev gone',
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

  onLoad() {
    try {
      if (typeof wx !== 'undefined' && wx.getStorage) {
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
    const rows = this._chats.slice(0, ROWS - 1).map((c, i) => {
      const mark = i === this._sel ? '> ' : '  ';
      const unread = c.unread > 0 ? ' (' + c.unread + ')' : '';
      return { text: mark + c.title + unread, cls: i === this._sel ? 'row sel' : 'row' };
    });
    const ti = Math.min(this._chats.length, ROWS - 1);
    rows.push({
      text: (ti === this._sel ? '> ' : '  ') + '返信読み上げ: ' + (this._ttsOn ? 'ON' : 'OFF'),
      cls: ti === this._sel ? 'row sel' : 'row'
    });
    this.renderRows(rows);
    this.sd({
      status: this._chats.length + '件',
      hint: 'スワイプ選択 / タップで開く / BACK再読込'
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
    }
    this.sd(patch);
  },

  // ---------- history screen ----------
  openChat(chat) {
    this._chat = chat;
    this._screen = 'history';
    this.sd({ head: chat.title, status: '履歴を取得中…', hint: '' });
    this.loadHistory(true);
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
    const h = d.getHours();
    const m = ('0' + d.getMinutes()).slice(-2);
    return h + ':' + m;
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
        continue;
      }
      const who = ev.role === 'user' ? '自分' : (ev.role === 'assistant' ? 'Muse' : ev.role);
      let text = String(ev.text || '');
      if (text.length > 800) text = text.slice(0, 800) + '…';
      const mine = ev.role === 'user';
      patch['M' + i] = this.fmtTime(ev.at) + ' ' + who;
      patch['M' + i + 'c'] = mine ? 'meta mine' : 'meta';
      patch['E' + i] = text;
      patch['E' + i + 'c'] = mine ? 'ev mine' : 'ev';
      // Width-aware line estimate: full-width chars count 2 units,
      // half-width 1; ~52 units fit the 436px / 16px line. The old
      // chars/26 estimate overshot the real height by ~4 swipes, so
      // the internal scroll position sat far below the visible bottom.
      let units = 0;
      for (let k = 0; k < text.length; k++) units += text.charCodeAt(k) > 0x2e7f ? 2 : 1;
      estH += 16 + Math.max(1, Math.ceil(units / 52)) * 20 + 8;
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
          this.showOv('認識完了: ' + transcript, 'タップ送信 / 上スワイプ写真 / 下スワイプ聞き直し / BACK取消');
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
  async takePhoto() {
    if (this._screen !== 'compose' || this._shooting) return;
    this._shooting = true;
    this.showOv('撮影中…', '');
    try {
      const ctx = wx.media.createCameraContext();
      const photo = await ctx.takePhoto({
        quality: 'high', mode: 'default', enableSystemPreview: true
      });
      this._photo = {
        data_base64: wx.arrayBufferToBase64(photo.data),
        mime_type: photo.mimeType || 'image/webp',
        filename: 'glasses-photo.webp'
      };
      this.showOv('認識完了: ' + this._heard, '写真添付済 / タップ送信 / 下スワイプ聞き直し / BACK取消');
    } catch (e) {
      this.showOv('撮影NG: ' + String((e && e.message) || e).slice(0, 40),
        'タップ送信 / 上スワイプ写真 / 下スワイプ聞き直し / BACK取消');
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
      this.pollReply(beforeSeq, 0);
    }, (err) => {
      this._screen = 'compose';
      this.showOv('送信NG: ' + err, 'タップで再送 / BACKで取消');
    });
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
      // list: first BACK reloads, second within 3 s passes through (exit)
      if (Date.now() - this._lastBackAt < 3000) return;
      event.preventDefault();
      this._lastBackAt = Date.now();
      this.loadChats();
      return;
    }
    if (code === 'ArrowDown' || code === 'ArrowUp') {
      event.preventDefault();
      const dir = code === 'ArrowDown' ? 1 : -1;
      if (this._screen === 'list' && this._chats.length) {
        this._sel = Math.min(Math.min(this._chats.length, ROWS - 1), Math.max(0, this._sel + dir));
        this.renderList();
      } else if (this._screen === 'history') {
        this.scrollBy(dir * 280);
      } else if (this._screen === 'compose') {
        if (code === 'ArrowUp') this.takePhoto();
        else this.listen();
      }
      return;
    }
    if (code === 'Enter') {
      event.preventDefault();
      if (this._screen === 'list') {
        if (this._sel >= Math.min(this._chats.length, ROWS - 1)) {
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
        this.sendHeard();
      }
    }
  }
}
</script>

<page>
  <view class="container">
    <scroll-view class="sv" scroll-y="true" scroll-top="{{ svTop }}">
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
    <text class="{{ M0c }}">{{ M0 }}</text>
    <text class="{{ E0c }}">{{ E0 }}</text>
    <text class="{{ M1c }}">{{ M1 }}</text>
    <text class="{{ E1c }}">{{ E1 }}</text>
    <text class="{{ M2c }}">{{ M2 }}</text>
    <text class="{{ E2c }}">{{ E2 }}</text>
    <text class="{{ M3c }}">{{ M3 }}</text>
    <text class="{{ E3c }}">{{ E3 }}</text>
    <text class="{{ M4c }}">{{ M4 }}</text>
    <text class="{{ E4c }}">{{ E4 }}</text>
    <text class="{{ M5c }}">{{ M5 }}</text>
    <text class="{{ E5c }}">{{ E5 }}</text>
    <text class="{{ M6c }}">{{ M6 }}</text>
    <text class="{{ E6c }}">{{ E6 }}</text>
    <text class="{{ M7c }}">{{ M7 }}</text>
    <text class="{{ E7c }}">{{ E7 }}</text>
    <text class="{{ M8c }}">{{ M8 }}</text>
    <text class="{{ E8c }}">{{ E8 }}</text>
    <text class="{{ M9c }}">{{ M9 }}</text>
    <text class="{{ E9c }}">{{ E9 }}</text>
    <text class="{{ M10c }}">{{ M10 }}</text>
    <text class="{{ E10c }}">{{ E10 }}</text>
    <text class="{{ M11c }}">{{ M11 }}</text>
    <text class="{{ E11c }}">{{ E11 }}</text>
    <text class="{{ M12c }}">{{ M12 }}</text>
    <text class="{{ E12c }}">{{ E12 }}</text>
    <text class="{{ M13c }}">{{ M13 }}</text>
    <text class="{{ E13c }}">{{ E13 }}</text>
    <text class="{{ M14c }}">{{ M14 }}</text>
    <text class="{{ E14c }}">{{ E14 }}</text>
    <text class="{{ M15c }}">{{ M15 }}</text>
    <text class="{{ E15c }}">{{ E15 }}</text>
    <text class="{{ M16c }}">{{ M16 }}</text>
    <text class="{{ E16c }}">{{ E16 }}</text>
    <text class="{{ M17c }}">{{ M17 }}</text>
    <text class="{{ E17c }}">{{ E17 }}</text>
    <text class="{{ M18c }}">{{ M18 }}</text>
    <text class="{{ E18c }}">{{ E18 }}</text>
    <text class="{{ M19c }}">{{ M19 }}</text>
    <text class="{{ E19c }}">{{ E19 }}</text>
    <text class="{{ M20c }}">{{ M20 }}</text>
    <text class="{{ E20c }}">{{ E20 }}</text>
    <text class="{{ M21c }}">{{ M21 }}</text>
    <text class="{{ E21c }}">{{ E21 }}</text>
    <text class="{{ M22c }}">{{ M22 }}</text>
    <text class="{{ E22c }}">{{ E22 }}</text>
    <text class="{{ M23c }}">{{ M23 }}</text>
    <text class="{{ E23c }}">{{ E23 }}</text>
    <text class="{{ M24c }}">{{ M24 }}</text>
    <text class="{{ E24c }}">{{ E24 }}</text>
    <text class="{{ M25c }}">{{ M25 }}</text>
    <text class="{{ E25c }}">{{ E25 }}</text>
    <text class="{{ M26c }}">{{ M26 }}</text>
    <text class="{{ E26c }}">{{ E26 }}</text>
    <text class="{{ M27c }}">{{ M27 }}</text>
    <text class="{{ E27c }}">{{ E27 }}</text>
    <text class="{{ M28c }}">{{ M28 }}</text>
    <text class="{{ E28c }}">{{ E28 }}</text>
    <text class="{{ M29c }}">{{ M29 }}</text>
    <text class="{{ E29c }}">{{ E29 }}</text>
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
