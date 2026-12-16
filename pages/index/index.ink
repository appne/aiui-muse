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
    L0: '', L0c: 'ev gone', I0: '', I0c: 'thumb gone2',
    L1: '', L1c: 'ev gone', I1: '', I1c: 'thumb gone2',
    L2: '', L2c: 'ev gone', I2: '', I2c: 'thumb gone2',
    L3: '', L3c: 'ev gone', I3: '', I3c: 'thumb gone2',
    L4: '', L4c: 'ev gone', I4: '', I4c: 'thumb gone2',
    L5: '', L5c: 'ev gone', I5: '', I5c: 'thumb gone2',
    L6: '', L6c: 'ev gone', I6: '', I6c: 'thumb gone2',
    L7: '', L7c: 'ev gone', I7: '', I7c: 'thumb gone2',
    L8: '', L8c: 'ev gone', I8: '', I8c: 'thumb gone2',
    L9: '', L9c: 'ev gone', I9: '', I9c: 'thumb gone2',
    L10: '', L10c: 'ev gone', I10: '', I10c: 'thumb gone2',
    L11: '', L11c: 'ev gone', I11: '', I11c: 'thumb gone2',
    L12: '', L12c: 'ev gone', I12: '', I12c: 'thumb gone2',
    L13: '', L13c: 'ev gone', I13: '', I13c: 'thumb gone2',
    L14: '', L14c: 'ev gone', I14: '', I14c: 'thumb gone2',
    L15: '', L15c: 'ev gone', I15: '', I15c: 'thumb gone2',
    L16: '', L16c: 'ev gone', I16: '', I16c: 'thumb gone2',
    L17: '', L17c: 'ev gone', I17: '', I17c: 'thumb gone2',
    L18: '', L18c: 'ev gone', I18: '', I18c: 'thumb gone2',
    L19: '', L19c: 'ev gone', I19: '', I19c: 'thumb gone2',
    L20: '', L20c: 'ev gone', I20: '', I20c: 'thumb gone2',
    L21: '', L21c: 'ev gone', I21: '', I21c: 'thumb gone2',
    L22: '', L22c: 'ev gone', I22: '', I22c: 'thumb gone2',
    L23: '', L23c: 'ev gone', I23: '', I23c: 'thumb gone2',
    L24: '', L24c: 'ev gone', I24: '', I24c: 'thumb gone2',
    L25: '', L25c: 'ev gone', I25: '', I25c: 'thumb gone2',
    L26: '', L26c: 'ev gone', I26: '', I26c: 'thumb gone2',
    L27: '', L27c: 'ev gone', I27: '', I27c: 'thumb gone2',
    L28: '', L28c: 'ev gone', I28: '', I28c: 'thumb gone2',
    L29: '', L29c: 'ev gone', I29: '', I29c: 'thumb gone2',
    L30: '', L30c: 'ev gone', I30: '', I30c: 'thumb gone2',
    L31: '', L31c: 'ev gone', I31: '', I31c: 'thumb gone2',
    L32: '', L32c: 'ev gone', I32: '', I32c: 'thumb gone2',
    L33: '', L33c: 'ev gone', I33: '', I33c: 'thumb gone2',
    L34: '', L34c: 'ev gone', I34: '', I34c: 'thumb gone2',
    L35: '', L35c: 'ev gone', I35: '', I35c: 'thumb gone2',
    L36: '', L36c: 'ev gone', I36: '', I36c: 'thumb gone2',
    L37: '', L37c: 'ev gone', I37: '', I37c: 'thumb gone2',
    L38: '', L38c: 'ev gone', I38: '', I38c: 'thumb gone2',
    L39: '', L39c: 'ev gone', I39: '', I39c: 'thumb gone2',
    L40: '', L40c: 'ev gone', I40: '', I40c: 'thumb gone2',
    L41: '', L41c: 'ev gone', I41: '', I41c: 'thumb gone2',
    L42: '', L42c: 'ev gone', I42: '', I42c: 'thumb gone2',
    L43: '', L43c: 'ev gone', I43: '', I43c: 'thumb gone2',
    L44: '', L44c: 'ev gone', I44: '', I44c: 'thumb gone2',
    L45: '', L45c: 'ev gone', I45: '', I45c: 'thumb gone2',
    L46: '', L46c: 'ev gone', I46: '', I46c: 'thumb gone2',
    L47: '', L47c: 'ev gone', I47: '', I47c: 'thumb gone2',
    L48: '', L48c: 'ev gone', I48: '', I48c: 'thumb gone2',
    L49: '', L49c: 'ev gone', I49: '', I49c: 'thumb gone2',
    L50: '', L50c: 'ev gone', I50: '', I50c: 'thumb gone2',
    L51: '', L51c: 'ev gone', I51: '', I51c: 'thumb gone2',
    L52: '', L52c: 'ev gone', I52: '', I52c: 'thumb gone2',
    L53: '', L53c: 'ev gone', I53: '', I53c: 'thumb gone2',
    L54: '', L54c: 'ev gone', I54: '', I54c: 'thumb gone2',
    L55: '', L55c: 'ev gone', I55: '', I55c: 'thumb gone2',
    L56: '', L56c: 'ev gone', I56: '', I56c: 'thumb gone2',
    L57: '', L57c: 'ev gone', I57: '', I57c: 'thumb gone2',
    L58: '', L58c: 'ev gone', I58: '', I58c: 'thumb gone2',
    L59: '', L59c: 'ev gone', I59: '', I59c: 'thumb gone2',
    L60: '', L60c: 'ev gone', I60: '', I60c: 'thumb gone2',
    L61: '', L61c: 'ev gone', I61: '', I61c: 'thumb gone2',
    L62: '', L62c: 'ev gone', I62: '', I62c: 'thumb gone2',
    L63: '', L63c: 'ev gone', I63: '', I63c: 'thumb gone2',
    L64: '', L64c: 'ev gone', I64: '', I64c: 'thumb gone2',
    L65: '', L65c: 'ev gone', I65: '', I65c: 'thumb gone2',
    L66: '', L66c: 'ev gone', I66: '', I66c: 'thumb gone2',
    L67: '', L67c: 'ev gone', I67: '', I67c: 'thumb gone2',
    L68: '', L68c: 'ev gone', I68: '', I68c: 'thumb gone2',
    L69: '', L69c: 'ev gone', I69: '', I69c: 'thumb gone2',
    L70: '', L70c: 'ev gone', I70: '', I70c: 'thumb gone2',
    L71: '', L71c: 'ev gone', I71: '', I71c: 'thumb gone2',
    L72: '', L72c: 'ev gone', I72: '', I72c: 'thumb gone2',
    L73: '', L73c: 'ev gone', I73: '', I73c: 'thumb gone2',
    L74: '', L74c: 'ev gone', I74: '', I74c: 'thumb gone2',
    L75: '', L75c: 'ev gone', I75: '', I75c: 'thumb gone2',
    L76: '', L76c: 'ev gone', I76: '', I76c: 'thumb gone2',
    L77: '', L77c: 'ev gone', I77: '', I77c: 'thumb gone2',
    L78: '', L78c: 'ev gone', I78: '', I78c: 'thumb gone2',
    L79: '', L79c: 'ev gone', I79: '', I79c: 'thumb gone2',
    L80: '', L80c: 'ev gone', I80: '', I80c: 'thumb gone2',
    L81: '', L81c: 'ev gone', I81: '', I81c: 'thumb gone2',
    L82: '', L82c: 'ev gone', I82: '', I82c: 'thumb gone2',
    L83: '', L83c: 'ev gone', I83: '', I83c: 'thumb gone2',
    L84: '', L84c: 'ev gone', I84: '', I84c: 'thumb gone2',
    L85: '', L85c: 'ev gone', I85: '', I85c: 'thumb gone2',
    L86: '', L86c: 'ev gone', I86: '', I86c: 'thumb gone2',
    L87: '', L87c: 'ev gone', I87: '', I87c: 'thumb gone2',
    L88: '', L88c: 'ev gone', I88: '', I88c: 'thumb gone2',
    L89: '', L89c: 'ev gone', I89: '', I89c: 'thumb gone2',
    L90: '', L90c: 'ev gone', I90: '', I90c: 'thumb gone2',
    L91: '', L91c: 'ev gone', I91: '', I91c: 'thumb gone2',
    L92: '', L92c: 'ev gone', I92: '', I92c: 'thumb gone2',
    L93: '', L93c: 'ev gone', I93: '', I93c: 'thumb gone2',
    L94: '', L94c: 'ev gone', I94: '', I94c: 'thumb gone2',
    L95: '', L95c: 'ev gone', I95: '', I95c: 'thumb gone2',
    L96: '', L96c: 'ev gone', I96: '', I96c: 'thumb gone2',
    L97: '', L97c: 'ev gone', I97: '', I97c: 'thumb gone2',
    L98: '', L98c: 'ev gone', I98: '', I98c: 'thumb gone2',
    L99: '', L99c: 'ev gone', I99: '', I99c: 'thumb gone2',
    L100: '', L100c: 'ev gone', I100: '', I100c: 'thumb gone2',
    L101: '', L101c: 'ev gone', I101: '', I101c: 'thumb gone2',
    L102: '', L102c: 'ev gone', I102: '', I102c: 'thumb gone2',
    L103: '', L103c: 'ev gone', I103: '', I103c: 'thumb gone2',
    L104: '', L104c: 'ev gone', I104: '', I104c: 'thumb gone2',
    L105: '', L105c: 'ev gone', I105: '', I105c: 'thumb gone2',
    L106: '', L106c: 'ev gone', I106: '', I106c: 'thumb gone2',
    L107: '', L107c: 'ev gone', I107: '', I107c: 'thumb gone2',
    L108: '', L108c: 'ev gone', I108: '', I108c: 'thumb gone2',
    L109: '', L109c: 'ev gone', I109: '', I109c: 'thumb gone2',
    L110: '', L110c: 'ev gone', I110: '', I110c: 'thumb gone2',
    L111: '', L111c: 'ev gone', I111: '', I111c: 'thumb gone2',
    L112: '', L112c: 'ev gone', I112: '', I112c: 'thumb gone2',
    L113: '', L113c: 'ev gone', I113: '', I113c: 'thumb gone2',
    L114: '', L114c: 'ev gone', I114: '', I114c: 'thumb gone2',
    L115: '', L115c: 'ev gone', I115: '', I115c: 'thumb gone2',
    L116: '', L116c: 'ev gone', I116: '', I116c: 'thumb gone2',
    L117: '', L117c: 'ev gone', I117: '', I117c: 'thumb gone2',
    L118: '', L118c: 'ev gone', I118: '', I118c: 'thumb gone2',
    L119: '', L119c: 'ev gone', I119: '', I119c: 'thumb gone2',
    L120: '', L120c: 'ev gone', I120: '', I120c: 'thumb gone2',
    L121: '', L121c: 'ev gone', I121: '', I121c: 'thumb gone2',
    L122: '', L122c: 'ev gone', I122: '', I122c: 'thumb gone2',
    L123: '', L123c: 'ev gone', I123: '', I123c: 'thumb gone2',
    L124: '', L124c: 'ev gone', I124: '', I124c: 'thumb gone2',
    L125: '', L125c: 'ev gone', I125: '', I125c: 'thumb gone2',
    L126: '', L126c: 'ev gone', I126: '', I126c: 'thumb gone2',
    L127: '', L127c: 'ev gone', I127: '', I127c: 'thumb gone2',
    L128: '', L128c: 'ev gone', I128: '', I128c: 'thumb gone2',
    L129: '', L129c: 'ev gone', I129: '', I129c: 'thumb gone2',
    L130: '', L130c: 'ev gone', I130: '', I130c: 'thumb gone2',
    L131: '', L131c: 'ev gone', I131: '', I131c: 'thumb gone2',
    L132: '', L132c: 'ev gone', I132: '', I132c: 'thumb gone2',
    L133: '', L133c: 'ev gone', I133: '', I133c: 'thumb gone2',
    L134: '', L134c: 'ev gone', I134: '', I134c: 'thumb gone2',
    L135: '', L135c: 'ev gone', I135: '', I135c: 'thumb gone2',
    L136: '', L136c: 'ev gone', I136: '', I136c: 'thumb gone2',
    L137: '', L137c: 'ev gone', I137: '', I137c: 'thumb gone2',
    L138: '', L138c: 'ev gone', I138: '', I138c: 'thumb gone2',
    L139: '', L139c: 'ev gone', I139: '', I139c: 'thumb gone2',
    L140: '', L140c: 'ev gone', I140: '', I140c: 'thumb gone2',
    L141: '', L141c: 'ev gone', I141: '', I141c: 'thumb gone2',
    L142: '', L142c: 'ev gone', I142: '', I142c: 'thumb gone2',
    L143: '', L143c: 'ev gone', I143: '', I143c: 'thumb gone2',
    L144: '', L144c: 'ev gone', I144: '', I144c: 'thumb gone2',
    L145: '', L145c: 'ev gone', I145: '', I145c: 'thumb gone2',
    L146: '', L146c: 'ev gone', I146: '', I146c: 'thumb gone2',
    L147: '', L147c: 'ev gone', I147: '', I147c: 'thumb gone2',
    L148: '', L148c: 'ev gone', I148: '', I148c: 'thumb gone2',
    L149: '', L149c: 'ev gone', I149: '', I149c: 'thumb gone2',
    L150: '', L150c: 'ev gone', I150: '', I150c: 'thumb gone2',
    L151: '', L151c: 'ev gone', I151: '', I151c: 'thumb gone2',
    L152: '', L152c: 'ev gone', I152: '', I152c: 'thumb gone2',
    L153: '', L153c: 'ev gone', I153: '', I153c: 'thumb gone2',
    L154: '', L154c: 'ev gone', I154: '', I154c: 'thumb gone2',
    L155: '', L155c: 'ev gone', I155: '', I155c: 'thumb gone2',
    L156: '', L156c: 'ev gone', I156: '', I156c: 'thumb gone2',
    L157: '', L157c: 'ev gone', I157: '', I157c: 'thumb gone2',
    L158: '', L158c: 'ev gone', I158: '', I158c: 'thumb gone2',
    L159: '', L159c: 'ev gone', I159: '', I159c: 'thumb gone2',
    L160: '', L160c: 'ev gone', I160: '', I160c: 'thumb gone2',
    L161: '', L161c: 'ev gone', I161: '', I161c: 'thumb gone2',
    L162: '', L162c: 'ev gone', I162: '', I162c: 'thumb gone2',
    L163: '', L163c: 'ev gone', I163: '', I163c: 'thumb gone2',
    L164: '', L164c: 'ev gone', I164: '', I164c: 'thumb gone2',
    L165: '', L165c: 'ev gone', I165: '', I165c: 'thumb gone2',
    L166: '', L166c: 'ev gone', I166: '', I166c: 'thumb gone2',
    L167: '', L167c: 'ev gone', I167: '', I167c: 'thumb gone2',
    L168: '', L168c: 'ev gone', I168: '', I168c: 'thumb gone2',
    L169: '', L169c: 'ev gone', I169: '', I169c: 'thumb gone2',
    L170: '', L170c: 'ev gone', I170: '', I170c: 'thumb gone2',
    L171: '', L171c: 'ev gone', I171: '', I171c: 'thumb gone2',
    L172: '', L172c: 'ev gone', I172: '', I172c: 'thumb gone2',
    L173: '', L173c: 'ev gone', I173: '', I173c: 'thumb gone2',
    L174: '', L174c: 'ev gone', I174: '', I174c: 'thumb gone2',
    L175: '', L175c: 'ev gone', I175: '', I175c: 'thumb gone2',
    L176: '', L176c: 'ev gone', I176: '', I176c: 'thumb gone2',
    L177: '', L177c: 'ev gone', I177: '', I177c: 'thumb gone2',
    L178: '', L178c: 'ev gone', I178: '', I178c: 'thumb gone2',
    L179: '', L179c: 'ev gone', I179: '', I179c: 'thumb gone2',
    L180: '', L180c: 'ev gone', I180: '', I180c: 'thumb gone2',
    L181: '', L181c: 'ev gone', I181: '', I181c: 'thumb gone2',
    L182: '', L182c: 'ev gone', I182: '', I182c: 'thumb gone2',
    L183: '', L183c: 'ev gone', I183: '', I183c: 'thumb gone2',
    L184: '', L184c: 'ev gone', I184: '', I184c: 'thumb gone2',
    L185: '', L185c: 'ev gone', I185: '', I185c: 'thumb gone2',
    L186: '', L186c: 'ev gone', I186: '', I186c: 'thumb gone2',
    L187: '', L187c: 'ev gone', I187: '', I187c: 'thumb gone2',
    L188: '', L188c: 'ev gone', I188: '', I188c: 'thumb gone2',
    L189: '', L189c: 'ev gone', I189: '', I189c: 'thumb gone2',
    L190: '', L190c: 'ev gone', I190: '', I190c: 'thumb gone2',
    L191: '', L191c: 'ev gone', I191: '', I191c: 'thumb gone2',
    L192: '', L192c: 'ev gone', I192: '', I192c: 'thumb gone2',
    L193: '', L193c: 'ev gone', I193: '', I193c: 'thumb gone2',
    L194: '', L194c: 'ev gone', I194: '', I194c: 'thumb gone2',
    L195: '', L195c: 'ev gone', I195: '', I195c: 'thumb gone2',
    L196: '', L196c: 'ev gone', I196: '', I196c: 'thumb gone2',
    L197: '', L197c: 'ev gone', I197: '', I197c: 'thumb gone2',
    L198: '', L198c: 'ev gone', I198: '', I198c: 'thumb gone2',
    L199: '', L199c: 'ev gone', I199: '', I199c: 'thumb gone2',
    L200: '', L200c: 'ev gone', I200: '', I200c: 'thumb gone2',
    L201: '', L201c: 'ev gone', I201: '', I201c: 'thumb gone2',
    L202: '', L202c: 'ev gone', I202: '', I202c: 'thumb gone2',
    L203: '', L203c: 'ev gone', I203: '', I203c: 'thumb gone2',
    L204: '', L204c: 'ev gone', I204: '', I204c: 'thumb gone2',
    L205: '', L205c: 'ev gone', I205: '', I205c: 'thumb gone2',
    L206: '', L206c: 'ev gone', I206: '', I206c: 'thumb gone2',
    L207: '', L207c: 'ev gone', I207: '', I207c: 'thumb gone2',
    L208: '', L208c: 'ev gone', I208: '', I208c: 'thumb gone2',
    L209: '', L209c: 'ev gone', I209: '', I209c: 'thumb gone2',
    L210: '', L210c: 'ev gone', I210: '', I210c: 'thumb gone2',
    L211: '', L211c: 'ev gone', I211: '', I211c: 'thumb gone2',
    L212: '', L212c: 'ev gone', I212: '', I212c: 'thumb gone2',
    L213: '', L213c: 'ev gone', I213: '', I213c: 'thumb gone2',
    L214: '', L214c: 'ev gone', I214: '', I214c: 'thumb gone2',
    L215: '', L215c: 'ev gone', I215: '', I215c: 'thumb gone2',
    L216: '', L216c: 'ev gone', I216: '', I216c: 'thumb gone2',
    L217: '', L217c: 'ev gone', I217: '', I217c: 'thumb gone2',
    L218: '', L218c: 'ev gone', I218: '', I218c: 'thumb gone2',
    L219: '', L219c: 'ev gone', I219: '', I219c: 'thumb gone2',
    L220: '', L220c: 'ev gone', I220: '', I220c: 'thumb gone2',
    L221: '', L221c: 'ev gone', I221: '', I221c: 'thumb gone2',
    L222: '', L222c: 'ev gone', I222: '', I222c: 'thumb gone2',
    L223: '', L223c: 'ev gone', I223: '', I223c: 'thumb gone2',
    L224: '', L224c: 'ev gone', I224: '', I224c: 'thumb gone2',
    L225: '', L225c: 'ev gone', I225: '', I225c: 'thumb gone2',
    L226: '', L226c: 'ev gone', I226: '', I226c: 'thumb gone2',
    L227: '', L227c: 'ev gone', I227: '', I227c: 'thumb gone2',
    L228: '', L228c: 'ev gone', I228: '', I228c: 'thumb gone2',
    L229: '', L229c: 'ev gone', I229: '', I229c: 'thumb gone2',
    L230: '', L230c: 'ev gone', I230: '', I230c: 'thumb gone2',
    L231: '', L231c: 'ev gone', I231: '', I231c: 'thumb gone2',
    L232: '', L232c: 'ev gone', I232: '', I232c: 'thumb gone2',
    L233: '', L233c: 'ev gone', I233: '', I233c: 'thumb gone2',
    L234: '', L234c: 'ev gone', I234: '', I234c: 'thumb gone2',
    L235: '', L235c: 'ev gone', I235: '', I235c: 'thumb gone2',
    L236: '', L236c: 'ev gone', I236: '', I236c: 'thumb gone2',
    L237: '', L237c: 'ev gone', I237: '', I237c: 'thumb gone2',
    L238: '', L238c: 'ev gone', I238: '', I238c: 'thumb gone2',
    L239: '', L239c: 'ev gone', I239: '', I239c: 'thumb gone2',
    L240: '', L240c: 'ev gone', I240: '', I240c: 'thumb gone2',
    L241: '', L241c: 'ev gone', I241: '', I241c: 'thumb gone2',
    L242: '', L242c: 'ev gone', I242: '', I242c: 'thumb gone2',
    L243: '', L243c: 'ev gone', I243: '', I243c: 'thumb gone2',
    L244: '', L244c: 'ev gone', I244: '', I244c: 'thumb gone2',
    L245: '', L245c: 'ev gone', I245: '', I245c: 'thumb gone2',
    L246: '', L246c: 'ev gone', I246: '', I246c: 'thumb gone2',
    L247: '', L247c: 'ev gone', I247: '', I247c: 'thumb gone2',
    L248: '', L248c: 'ev gone', I248: '', I248c: 'thumb gone2',
    L249: '', L249c: 'ev gone', I249: '', I249c: 'thumb gone2',
    L250: '', L250c: 'ev gone', I250: '', I250c: 'thumb gone2',
    L251: '', L251c: 'ev gone', I251: '', I251c: 'thumb gone2',
    L252: '', L252c: 'ev gone', I252: '', I252c: 'thumb gone2',
    L253: '', L253c: 'ev gone', I253: '', I253c: 'thumb gone2',
    L254: '', L254c: 'ev gone', I254: '', I254c: 'thumb gone2',
    L255: '', L255c: 'ev gone', I255: '', I255c: 'thumb gone2',
    L256: '', L256c: 'ev gone', I256: '', I256c: 'thumb gone2',
    L257: '', L257c: 'ev gone', I257: '', I257c: 'thumb gone2',
    L258: '', L258c: 'ev gone', I258: '', I258c: 'thumb gone2',
    L259: '', L259c: 'ev gone', I259: '', I259c: 'thumb gone2',
    L260: '', L260c: 'ev gone', I260: '', I260c: 'thumb gone2',
    L261: '', L261c: 'ev gone', I261: '', I261c: 'thumb gone2',
    L262: '', L262c: 'ev gone', I262: '', I262c: 'thumb gone2',
    L263: '', L263c: 'ev gone', I263: '', I263c: 'thumb gone2',
    L264: '', L264c: 'ev gone', I264: '', I264c: 'thumb gone2',
    L265: '', L265c: 'ev gone', I265: '', I265c: 'thumb gone2',
    L266: '', L266c: 'ev gone', I266: '', I266c: 'thumb gone2',
    L267: '', L267c: 'ev gone', I267: '', I267c: 'thumb gone2',
    L268: '', L268c: 'ev gone', I268: '', I268c: 'thumb gone2',
    L269: '', L269c: 'ev gone', I269: '', I269c: 'thumb gone2',
    L270: '', L270c: 'ev gone', I270: '', I270c: 'thumb gone2',
    L271: '', L271c: 'ev gone', I271: '', I271c: 'thumb gone2',
    L272: '', L272c: 'ev gone', I272: '', I272c: 'thumb gone2',
    L273: '', L273c: 'ev gone', I273: '', I273c: 'thumb gone2',
    L274: '', L274c: 'ev gone', I274: '', I274c: 'thumb gone2',
    L275: '', L275c: 'ev gone', I275: '', I275c: 'thumb gone2',
    L276: '', L276c: 'ev gone', I276: '', I276c: 'thumb gone2',
    L277: '', L277c: 'ev gone', I277: '', I277c: 'thumb gone2',
    L278: '', L278c: 'ev gone', I278: '', I278c: 'thumb gone2',
    L279: '', L279c: 'ev gone', I279: '', I279c: 'thumb gone2',
    L280: '', L280c: 'ev gone', I280: '', I280c: 'thumb gone2',
    L281: '', L281c: 'ev gone', I281: '', I281c: 'thumb gone2',
    L282: '', L282c: 'ev gone', I282: '', I282c: 'thumb gone2',
    L283: '', L283c: 'ev gone', I283: '', I283c: 'thumb gone2',
    L284: '', L284c: 'ev gone', I284: '', I284c: 'thumb gone2',
    L285: '', L285c: 'ev gone', I285: '', I285c: 'thumb gone2',
    L286: '', L286c: 'ev gone', I286: '', I286c: 'thumb gone2',
    L287: '', L287c: 'ev gone', I287: '', I287c: 'thumb gone2',
    L288: '', L288c: 'ev gone', I288: '', I288c: 'thumb gone2',
    L289: '', L289c: 'ev gone', I289: '', I289c: 'thumb gone2',
    L290: '', L290c: 'ev gone', I290: '', I290c: 'thumb gone2',
    L291: '', L291c: 'ev gone', I291: '', I291c: 'thumb gone2',
    L292: '', L292c: 'ev gone', I292: '', I292c: 'thumb gone2',
    L293: '', L293c: 'ev gone', I293: '', I293c: 'thumb gone2',
    L294: '', L294c: 'ev gone', I294: '', I294c: 'thumb gone2',
    L295: '', L295c: 'ev gone', I295: '', I295c: 'thumb gone2',
    L296: '', L296c: 'ev gone', I296: '', I296c: 'thumb gone2',
    L297: '', L297c: 'ev gone', I297: '', I297c: 'thumb gone2',
    L298: '', L298c: 'ev gone', I298: '', I298c: 'thumb gone2',
    L299: '', L299c: 'ev gone', I299: '', I299c: 'thumb gone2',
    L300: '', L300c: 'ev gone', I300: '', I300c: 'thumb gone2',
    L301: '', L301c: 'ev gone', I301: '', I301c: 'thumb gone2',
    L302: '', L302c: 'ev gone', I302: '', I302c: 'thumb gone2',
    L303: '', L303c: 'ev gone', I303: '', I303c: 'thumb gone2',
    L304: '', L304c: 'ev gone', I304: '', I304c: 'thumb gone2',
    L305: '', L305c: 'ev gone', I305: '', I305c: 'thumb gone2',
    L306: '', L306c: 'ev gone', I306: '', I306c: 'thumb gone2',
    L307: '', L307c: 'ev gone', I307: '', I307c: 'thumb gone2',
    L308: '', L308c: 'ev gone', I308: '', I308c: 'thumb gone2',
    L309: '', L309c: 'ev gone', I309: '', I309c: 'thumb gone2',
    L310: '', L310c: 'ev gone', I310: '', I310c: 'thumb gone2',
    L311: '', L311c: 'ev gone', I311: '', I311c: 'thumb gone2',
    L312: '', L312c: 'ev gone', I312: '', I312c: 'thumb gone2',
    L313: '', L313c: 'ev gone', I313: '', I313c: 'thumb gone2',
    L314: '', L314c: 'ev gone', I314: '', I314c: 'thumb gone2',
    L315: '', L315c: 'ev gone', I315: '', I315c: 'thumb gone2',
    L316: '', L316c: 'ev gone', I316: '', I316c: 'thumb gone2',
    L317: '', L317c: 'ev gone', I317: '', I317c: 'thumb gone2',
    L318: '', L318c: 'ev gone', I318: '', I318c: 'thumb gone2',
    L319: '', L319c: 'ev gone', I319: '', I319c: 'thumb gone2',
    L320: '', L320c: 'ev gone', I320: '', I320c: 'thumb gone2',
    L321: '', L321c: 'ev gone', I321: '', I321c: 'thumb gone2',
    L322: '', L322c: 'ev gone', I322: '', I322c: 'thumb gone2',
    L323: '', L323c: 'ev gone', I323: '', I323c: 'thumb gone2',
    L324: '', L324c: 'ev gone', I324: '', I324c: 'thumb gone2',
    L325: '', L325c: 'ev gone', I325: '', I325c: 'thumb gone2',
    L326: '', L326c: 'ev gone', I326: '', I326c: 'thumb gone2',
    L327: '', L327c: 'ev gone', I327: '', I327c: 'thumb gone2',
    L328: '', L328c: 'ev gone', I328: '', I328c: 'thumb gone2',
    L329: '', L329c: 'ev gone', I329: '', I329c: 'thumb gone2',
    L330: '', L330c: 'ev gone', I330: '', I330c: 'thumb gone2',
    L331: '', L331c: 'ev gone', I331: '', I331c: 'thumb gone2',
    L332: '', L332c: 'ev gone', I332: '', I332c: 'thumb gone2',
    L333: '', L333c: 'ev gone', I333: '', I333c: 'thumb gone2',
    L334: '', L334c: 'ev gone', I334: '', I334c: 'thumb gone2',
    L335: '', L335c: 'ev gone', I335: '', I335c: 'thumb gone2',
    L336: '', L336c: 'ev gone', I336: '', I336c: 'thumb gone2',
    L337: '', L337c: 'ev gone', I337: '', I337c: 'thumb gone2',
    L338: '', L338c: 'ev gone', I338: '', I338c: 'thumb gone2',
    L339: '', L339c: 'ev gone', I339: '', I339c: 'thumb gone2',
    L340: '', L340c: 'ev gone', I340: '', I340c: 'thumb gone2',
    L341: '', L341c: 'ev gone', I341: '', I341c: 'thumb gone2',
    L342: '', L342c: 'ev gone', I342: '', I342c: 'thumb gone2',
    L343: '', L343c: 'ev gone', I343: '', I343c: 'thumb gone2',
    L344: '', L344c: 'ev gone', I344: '', I344c: 'thumb gone2',
    L345: '', L345c: 'ev gone', I345: '', I345c: 'thumb gone2',
    L346: '', L346c: 'ev gone', I346: '', I346c: 'thumb gone2',
    L347: '', L347c: 'ev gone', I347: '', I347c: 'thumb gone2',
    L348: '', L348c: 'ev gone', I348: '', I348c: 'thumb gone2',
    L349: '', L349c: 'ev gone', I349: '', I349c: 'thumb gone2',
    L350: '', L350c: 'ev gone', I350: '', I350c: 'thumb gone2',
    L351: '', L351c: 'ev gone', I351: '', I351c: 'thumb gone2',
    L352: '', L352c: 'ev gone', I352: '', I352c: 'thumb gone2',
    L353: '', L353c: 'ev gone', I353: '', I353c: 'thumb gone2',
    L354: '', L354c: 'ev gone', I354: '', I354c: 'thumb gone2',
    L355: '', L355c: 'ev gone', I355: '', I355c: 'thumb gone2',
    L356: '', L356c: 'ev gone', I356: '', I356c: 'thumb gone2',
    L357: '', L357c: 'ev gone', I357: '', I357c: 'thumb gone2',
    L358: '', L358c: 'ev gone', I358: '', I358c: 'thumb gone2',
    L359: '', L359c: 'ev gone', I359: '', I359c: 'thumb gone2',
    L360: '', L360c: 'ev gone', I360: '', I360c: 'thumb gone2',
    L361: '', L361c: 'ev gone', I361: '', I361c: 'thumb gone2',
    L362: '', L362c: 'ev gone', I362: '', I362c: 'thumb gone2',
    L363: '', L363c: 'ev gone', I363: '', I363c: 'thumb gone2',
    L364: '', L364c: 'ev gone', I364: '', I364c: 'thumb gone2',
    L365: '', L365c: 'ev gone', I365: '', I365c: 'thumb gone2',
    L366: '', L366c: 'ev gone', I366: '', I366c: 'thumb gone2',
    L367: '', L367c: 'ev gone', I367: '', I367c: 'thumb gone2',
    L368: '', L368c: 'ev gone', I368: '', I368c: 'thumb gone2',
    L369: '', L369c: 'ev gone', I369: '', I369c: 'thumb gone2',
    L370: '', L370c: 'ev gone', I370: '', I370c: 'thumb gone2',
    L371: '', L371c: 'ev gone', I371: '', I371c: 'thumb gone2',
    L372: '', L372c: 'ev gone', I372: '', I372c: 'thumb gone2',
    L373: '', L373c: 'ev gone', I373: '', I373c: 'thumb gone2',
    L374: '', L374c: 'ev gone', I374: '', I374c: 'thumb gone2',
    L375: '', L375c: 'ev gone', I375: '', I375c: 'thumb gone2',
    L376: '', L376c: 'ev gone', I376: '', I376c: 'thumb gone2',
    L377: '', L377c: 'ev gone', I377: '', I377c: 'thumb gone2',
    L378: '', L378c: 'ev gone', I378: '', I378c: 'thumb gone2',
    L379: '', L379c: 'ev gone', I379: '', I379c: 'thumb gone2',
    L380: '', L380c: 'ev gone', I380: '', I380c: 'thumb gone2',
    L381: '', L381c: 'ev gone', I381: '', I381c: 'thumb gone2',
    L382: '', L382c: 'ev gone', I382: '', I382c: 'thumb gone2',
    L383: '', L383c: 'ev gone', I383: '', I383c: 'thumb gone2',
    L384: '', L384c: 'ev gone', I384: '', I384c: 'thumb gone2',
    L385: '', L385c: 'ev gone', I385: '', I385c: 'thumb gone2',
    L386: '', L386c: 'ev gone', I386: '', I386c: 'thumb gone2',
    L387: '', L387c: 'ev gone', I387: '', I387c: 'thumb gone2',
    L388: '', L388c: 'ev gone', I388: '', I388c: 'thumb gone2',
    L389: '', L389c: 'ev gone', I389: '', I389c: 'thumb gone2',
    L390: '', L390c: 'ev gone', I390: '', I390c: 'thumb gone2',
    L391: '', L391c: 'ev gone', I391: '', I391c: 'thumb gone2',
    L392: '', L392c: 'ev gone', I392: '', I392c: 'thumb gone2',
    L393: '', L393c: 'ev gone', I393: '', I393c: 'thumb gone2',
    L394: '', L394c: 'ev gone', I394: '', I394c: 'thumb gone2',
    L395: '', L395c: 'ev gone', I395: '', I395c: 'thumb gone2',
    L396: '', L396c: 'ev gone', I396: '', I396c: 'thumb gone2',
    L397: '', L397c: 'ev gone', I397: '', I397c: 'thumb gone2',
    L398: '', L398c: 'ev gone', I398: '', I398c: 'thumb gone2',
    L399: '', L399c: 'ev gone', I399: '', I399c: 'thumb gone2',
    L400: '', L400c: 'ev gone', I400: '', I400c: 'thumb gone2',
    L401: '', L401c: 'ev gone', I401: '', I401c: 'thumb gone2',
    L402: '', L402c: 'ev gone', I402: '', I402c: 'thumb gone2',
    L403: '', L403c: 'ev gone', I403: '', I403c: 'thumb gone2',
    L404: '', L404c: 'ev gone', I404: '', I404c: 'thumb gone2',
    L405: '', L405c: 'ev gone', I405: '', I405c: 'thumb gone2',
    L406: '', L406c: 'ev gone', I406: '', I406c: 'thumb gone2',
    L407: '', L407c: 'ev gone', I407: '', I407c: 'thumb gone2',
    L408: '', L408c: 'ev gone', I408: '', I408c: 'thumb gone2',
    L409: '', L409c: 'ev gone', I409: '', I409c: 'thumb gone2',
    L410: '', L410c: 'ev gone', I410: '', I410c: 'thumb gone2',
    L411: '', L411c: 'ev gone', I411: '', I411c: 'thumb gone2',
    L412: '', L412c: 'ev gone', I412: '', I412c: 'thumb gone2',
    L413: '', L413c: 'ev gone', I413: '', I413c: 'thumb gone2',
    L414: '', L414c: 'ev gone', I414: '', I414c: 'thumb gone2',
    L415: '', L415c: 'ev gone', I415: '', I415c: 'thumb gone2',
    L416: '', L416c: 'ev gone', I416: '', I416c: 'thumb gone2',
    L417: '', L417c: 'ev gone', I417: '', I417c: 'thumb gone2',
    L418: '', L418c: 'ev gone', I418: '', I418c: 'thumb gone2',
    L419: '', L419c: 'ev gone', I419: '', I419c: 'thumb gone2',
    L420: '', L420c: 'ev gone', I420: '', I420c: 'thumb gone2',
    L421: '', L421c: 'ev gone', I421: '', I421c: 'thumb gone2',
    L422: '', L422c: 'ev gone', I422: '', I422c: 'thumb gone2',
    L423: '', L423c: 'ev gone', I423: '', I423c: 'thumb gone2',
    L424: '', L424c: 'ev gone', I424: '', I424c: 'thumb gone2',
    L425: '', L425c: 'ev gone', I425: '', I425c: 'thumb gone2',
    L426: '', L426c: 'ev gone', I426: '', I426c: 'thumb gone2',
    L427: '', L427c: 'ev gone', I427: '', I427c: 'thumb gone2',
    L428: '', L428c: 'ev gone', I428: '', I428c: 'thumb gone2',
    L429: '', L429c: 'ev gone', I429: '', I429c: 'thumb gone2',
    L430: '', L430c: 'ev gone', I430: '', I430c: 'thumb gone2',
    L431: '', L431c: 'ev gone', I431: '', I431c: 'thumb gone2',
    L432: '', L432c: 'ev gone', I432: '', I432c: 'thumb gone2',
    L433: '', L433c: 'ev gone', I433: '', I433c: 'thumb gone2',
    L434: '', L434c: 'ev gone', I434: '', I434c: 'thumb gone2',
    L435: '', L435c: 'ev gone', I435: '', I435c: 'thumb gone2',
    L436: '', L436c: 'ev gone', I436: '', I436c: 'thumb gone2',
    L437: '', L437c: 'ev gone', I437: '', I437c: 'thumb gone2',
    L438: '', L438c: 'ev gone', I438: '', I438c: 'thumb gone2',
    L439: '', L439c: 'ev gone', I439: '', I439c: 'thumb gone2',
    L440: '', L440c: 'ev gone', I440: '', I440c: 'thumb gone2',
    L441: '', L441c: 'ev gone', I441: '', I441c: 'thumb gone2',
    L442: '', L442c: 'ev gone', I442: '', I442c: 'thumb gone2',
    L443: '', L443c: 'ev gone', I443: '', I443c: 'thumb gone2',
    L444: '', L444c: 'ev gone', I444: '', I444c: 'thumb gone2',
    L445: '', L445c: 'ev gone', I445: '', I445c: 'thumb gone2',
    L446: '', L446c: 'ev gone', I446: '', I446c: 'thumb gone2',
    L447: '', L447c: 'ev gone', I447: '', I447c: 'thumb gone2',
    L448: '', L448c: 'ev gone', I448: '', I448c: 'thumb gone2',
    L449: '', L449c: 'ev gone', I449: '', I449c: 'thumb gone2',
    L450: '', L450c: 'ev gone', I450: '', I450c: 'thumb gone2',
    L451: '', L451c: 'ev gone', I451: '', I451c: 'thumb gone2',
    L452: '', L452c: 'ev gone', I452: '', I452c: 'thumb gone2',
    L453: '', L453c: 'ev gone', I453: '', I453c: 'thumb gone2',
    L454: '', L454c: 'ev gone', I454: '', I454c: 'thumb gone2',
    L455: '', L455c: 'ev gone', I455: '', I455c: 'thumb gone2',
    L456: '', L456c: 'ev gone', I456: '', I456c: 'thumb gone2',
    L457: '', L457c: 'ev gone', I457: '', I457c: 'thumb gone2',
    L458: '', L458c: 'ev gone', I458: '', I458c: 'thumb gone2',
    L459: '', L459c: 'ev gone', I459: '', I459c: 'thumb gone2',
    L460: '', L460c: 'ev gone', I460: '', I460c: 'thumb gone2',
    L461: '', L461c: 'ev gone', I461: '', I461c: 'thumb gone2',
    L462: '', L462c: 'ev gone', I462: '', I462c: 'thumb gone2',
    L463: '', L463c: 'ev gone', I463: '', I463c: 'thumb gone2',
    L464: '', L464c: 'ev gone', I464: '', I464c: 'thumb gone2',
    L465: '', L465c: 'ev gone', I465: '', I465c: 'thumb gone2',
    L466: '', L466c: 'ev gone', I466: '', I466c: 'thumb gone2',
    L467: '', L467c: 'ev gone', I467: '', I467c: 'thumb gone2',
    L468: '', L468c: 'ev gone', I468: '', I468c: 'thumb gone2',
    L469: '', L469c: 'ev gone', I469: '', I469c: 'thumb gone2',
    L470: '', L470c: 'ev gone', I470: '', I470c: 'thumb gone2',
    L471: '', L471c: 'ev gone', I471: '', I471c: 'thumb gone2',
    L472: '', L472c: 'ev gone', I472: '', I472c: 'thumb gone2',
    L473: '', L473c: 'ev gone', I473: '', I473c: 'thumb gone2',
    L474: '', L474c: 'ev gone', I474: '', I474c: 'thumb gone2',
    L475: '', L475c: 'ev gone', I475: '', I475c: 'thumb gone2',
    L476: '', L476c: 'ev gone', I476: '', I476c: 'thumb gone2',
    L477: '', L477c: 'ev gone', I477: '', I477c: 'thumb gone2',
    L478: '', L478c: 'ev gone', I478: '', I478c: 'thumb gone2',
    L479: '', L479c: 'ev gone', I479: '', I479c: 'thumb gone2',
    L480: '', L480c: 'ev gone', I480: '', I480c: 'thumb gone2',
    L481: '', L481c: 'ev gone', I481: '', I481c: 'thumb gone2',
    L482: '', L482c: 'ev gone', I482: '', I482c: 'thumb gone2',
    L483: '', L483c: 'ev gone', I483: '', I483c: 'thumb gone2',
    L484: '', L484c: 'ev gone', I484: '', I484c: 'thumb gone2',
    L485: '', L485c: 'ev gone', I485: '', I485c: 'thumb gone2',
    L486: '', L486c: 'ev gone', I486: '', I486c: 'thumb gone2',
    L487: '', L487c: 'ev gone', I487: '', I487c: 'thumb gone2',
    L488: '', L488c: 'ev gone', I488: '', I488c: 'thumb gone2',
    L489: '', L489c: 'ev gone', I489: '', I489c: 'thumb gone2',
    L490: '', L490c: 'ev gone', I490: '', I490c: 'thumb gone2',
    L491: '', L491c: 'ev gone', I491: '', I491c: 'thumb gone2',
    L492: '', L492c: 'ev gone', I492: '', I492c: 'thumb gone2',
    L493: '', L493c: 'ev gone', I493: '', I493c: 'thumb gone2',
    L494: '', L494c: 'ev gone', I494: '', I494c: 'thumb gone2',
    L495: '', L495c: 'ev gone', I495: '', I495c: 'thumb gone2',
    L496: '', L496c: 'ev gone', I496: '', I496c: 'thumb gone2',
    L497: '', L497c: 'ev gone', I497: '', I497c: 'thumb gone2',
    L498: '', L498c: 'ev gone', I498: '', I498c: 'thumb gone2',
    L499: '', L499c: 'ev gone', I499: '', I499c: 'thumb gone2',
    L500: '', L500c: 'ev gone', I500: '', I500c: 'thumb gone2',
    L501: '', L501c: 'ev gone', I501: '', I501c: 'thumb gone2',
    L502: '', L502c: 'ev gone', I502: '', I502c: 'thumb gone2',
    L503: '', L503c: 'ev gone', I503: '', I503c: 'thumb gone2',
    L504: '', L504c: 'ev gone', I504: '', I504c: 'thumb gone2',
    L505: '', L505c: 'ev gone', I505: '', I505c: 'thumb gone2',
    L506: '', L506c: 'ev gone', I506: '', I506c: 'thumb gone2',
    L507: '', L507c: 'ev gone', I507: '', I507c: 'thumb gone2',
    L508: '', L508c: 'ev gone', I508: '', I508c: 'thumb gone2',
    L509: '', L509c: 'ev gone', I509: '', I509c: 'thumb gone2',
    L510: '', L510c: 'ev gone', I510: '', I510c: 'thumb gone2',
    L511: '', L511c: 'ev gone', I511: '', I511c: 'thumb gone2',
    L512: '', L512c: 'ev gone', I512: '', I512c: 'thumb gone2',
    L513: '', L513c: 'ev gone', I513: '', I513c: 'thumb gone2',
    L514: '', L514c: 'ev gone', I514: '', I514c: 'thumb gone2',
    L515: '', L515c: 'ev gone', I515: '', I515c: 'thumb gone2',
    L516: '', L516c: 'ev gone', I516: '', I516c: 'thumb gone2',
    L517: '', L517c: 'ev gone', I517: '', I517c: 'thumb gone2',
    L518: '', L518c: 'ev gone', I518: '', I518c: 'thumb gone2',
    L519: '', L519c: 'ev gone', I519: '', I519c: 'thumb gone2',
    L520: '', L520c: 'ev gone', I520: '', I520c: 'thumb gone2',
    L521: '', L521c: 'ev gone', I521: '', I521c: 'thumb gone2',
    L522: '', L522c: 'ev gone', I522: '', I522c: 'thumb gone2',
    L523: '', L523c: 'ev gone', I523: '', I523c: 'thumb gone2',
    L524: '', L524c: 'ev gone', I524: '', I524c: 'thumb gone2',
    L525: '', L525c: 'ev gone', I525: '', I525c: 'thumb gone2',
    L526: '', L526c: 'ev gone', I526: '', I526c: 'thumb gone2',
    L527: '', L527c: 'ev gone', I527: '', I527c: 'thumb gone2',
    L528: '', L528c: 'ev gone', I528: '', I528c: 'thumb gone2',
    L529: '', L529c: 'ev gone', I529: '', I529c: 'thumb gone2',
    L530: '', L530c: 'ev gone', I530: '', I530c: 'thumb gone2',
    L531: '', L531c: 'ev gone', I531: '', I531c: 'thumb gone2',
    L532: '', L532c: 'ev gone', I532: '', I532c: 'thumb gone2',
    L533: '', L533c: 'ev gone', I533: '', I533c: 'thumb gone2',
    L534: '', L534c: 'ev gone', I534: '', I534c: 'thumb gone2',
    L535: '', L535c: 'ev gone', I535: '', I535c: 'thumb gone2',
    L536: '', L536c: 'ev gone', I536: '', I536c: 'thumb gone2',
    L537: '', L537c: 'ev gone', I537: '', I537c: 'thumb gone2',
    L538: '', L538c: 'ev gone', I538: '', I538c: 'thumb gone2',
    L539: '', L539c: 'ev gone', I539: '', I539c: 'thumb gone2',
    L540: '', L540c: 'ev gone', I540: '', I540c: 'thumb gone2',
    L541: '', L541c: 'ev gone', I541: '', I541c: 'thumb gone2',
    L542: '', L542c: 'ev gone', I542: '', I542c: 'thumb gone2',
    L543: '', L543c: 'ev gone', I543: '', I543c: 'thumb gone2',
    L544: '', L544c: 'ev gone', I544: '', I544c: 'thumb gone2',
    L545: '', L545c: 'ev gone', I545: '', I545c: 'thumb gone2',
    L546: '', L546c: 'ev gone', I546: '', I546c: 'thumb gone2',
    L547: '', L547c: 'ev gone', I547: '', I547c: 'thumb gone2',
    L548: '', L548c: 'ev gone', I548: '', I548c: 'thumb gone2',
    L549: '', L549c: 'ev gone', I549: '', I549c: 'thumb gone2',
    L550: '', L550c: 'ev gone', I550: '', I550c: 'thumb gone2',
    L551: '', L551c: 'ev gone', I551: '', I551c: 'thumb gone2',
    L552: '', L552c: 'ev gone', I552: '', I552c: 'thumb gone2',
    L553: '', L553c: 'ev gone', I553: '', I553c: 'thumb gone2',
    L554: '', L554c: 'ev gone', I554: '', I554c: 'thumb gone2',
    L555: '', L555c: 'ev gone', I555: '', I555c: 'thumb gone2',
    L556: '', L556c: 'ev gone', I556: '', I556c: 'thumb gone2',
    L557: '', L557c: 'ev gone', I557: '', I557c: 'thumb gone2',
    L558: '', L558c: 'ev gone', I558: '', I558c: 'thumb gone2',
    L559: '', L559c: 'ev gone', I559: '', I559c: 'thumb gone2',
    L560: '', L560c: 'ev gone', I560: '', I560c: 'thumb gone2',
    L561: '', L561c: 'ev gone', I561: '', I561c: 'thumb gone2',
    L562: '', L562c: 'ev gone', I562: '', I562c: 'thumb gone2',
    L563: '', L563c: 'ev gone', I563: '', I563c: 'thumb gone2',
    L564: '', L564c: 'ev gone', I564: '', I564c: 'thumb gone2',
    L565: '', L565c: 'ev gone', I565: '', I565c: 'thumb gone2',
    L566: '', L566c: 'ev gone', I566: '', I566c: 'thumb gone2',
    L567: '', L567c: 'ev gone', I567: '', I567c: 'thumb gone2',
    L568: '', L568c: 'ev gone', I568: '', I568c: 'thumb gone2',
    L569: '', L569c: 'ev gone', I569: '', I569c: 'thumb gone2',
    L570: '', L570c: 'ev gone', I570: '', I570c: 'thumb gone2',
    L571: '', L571c: 'ev gone', I571: '', I571c: 'thumb gone2',
    L572: '', L572c: 'ev gone', I572: '', I572c: 'thumb gone2',
    L573: '', L573c: 'ev gone', I573: '', I573c: 'thumb gone2',
    L574: '', L574c: 'ev gone', I574: '', I574c: 'thumb gone2',
    L575: '', L575c: 'ev gone', I575: '', I575c: 'thumb gone2',
    L576: '', L576c: 'ev gone', I576: '', I576c: 'thumb gone2',
    L577: '', L577c: 'ev gone', I577: '', I577c: 'thumb gone2',
    L578: '', L578c: 'ev gone', I578: '', I578c: 'thumb gone2',
    L579: '', L579c: 'ev gone', I579: '', I579c: 'thumb gone2',
    L580: '', L580c: 'ev gone', I580: '', I580c: 'thumb gone2',
    L581: '', L581c: 'ev gone', I581: '', I581c: 'thumb gone2',
    L582: '', L582c: 'ev gone', I582: '', I582c: 'thumb gone2',
    L583: '', L583c: 'ev gone', I583: '', I583c: 'thumb gone2',
    L584: '', L584c: 'ev gone', I584: '', I584c: 'thumb gone2',
    L585: '', L585c: 'ev gone', I585: '', I585c: 'thumb gone2',
    L586: '', L586c: 'ev gone', I586: '', I586c: 'thumb gone2',
    L587: '', L587c: 'ev gone', I587: '', I587c: 'thumb gone2',
    L588: '', L588c: 'ev gone', I588: '', I588c: 'thumb gone2',
    L589: '', L589c: 'ev gone', I589: '', I589c: 'thumb gone2',
    L590: '', L590c: 'ev gone', I590: '', I590c: 'thumb gone2',
    L591: '', L591c: 'ev gone', I591: '', I591c: 'thumb gone2',
    L592: '', L592c: 'ev gone', I592: '', I592c: 'thumb gone2',
    L593: '', L593c: 'ev gone', I593: '', I593c: 'thumb gone2',
    L594: '', L594c: 'ev gone', I594: '', I594c: 'thumb gone2',
    L595: '', L595c: 'ev gone', I595: '', I595c: 'thumb gone2',
    L596: '', L596c: 'ev gone', I596: '', I596c: 'thumb gone2',
    L597: '', L597c: 'ev gone', I597: '', I597c: 'thumb gone2',
    L598: '', L598c: 'ev gone', I598: '', I598c: 'thumb gone2',
    L599: '', L599c: 'ev gone', I599: '', I599c: 'thumb gone2',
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
    <text id="L0" class="{{ L0c }}">{{ L0 }}</text>
    <image class="{{ I0c }}" src="{{ I0 }}" />
    <text id="L1" class="{{ L1c }}">{{ L1 }}</text>
    <image class="{{ I1c }}" src="{{ I1 }}" />
    <text id="L2" class="{{ L2c }}">{{ L2 }}</text>
    <image class="{{ I2c }}" src="{{ I2 }}" />
    <text id="L3" class="{{ L3c }}">{{ L3 }}</text>
    <image class="{{ I3c }}" src="{{ I3 }}" />
    <text id="L4" class="{{ L4c }}">{{ L4 }}</text>
    <image class="{{ I4c }}" src="{{ I4 }}" />
    <text id="L5" class="{{ L5c }}">{{ L5 }}</text>
    <image class="{{ I5c }}" src="{{ I5 }}" />
    <text id="L6" class="{{ L6c }}">{{ L6 }}</text>
    <image class="{{ I6c }}" src="{{ I6 }}" />
    <text id="L7" class="{{ L7c }}">{{ L7 }}</text>
    <image class="{{ I7c }}" src="{{ I7 }}" />
    <text id="L8" class="{{ L8c }}">{{ L8 }}</text>
    <image class="{{ I8c }}" src="{{ I8 }}" />
    <text id="L9" class="{{ L9c }}">{{ L9 }}</text>
    <image class="{{ I9c }}" src="{{ I9 }}" />
    <text id="L10" class="{{ L10c }}">{{ L10 }}</text>
    <image class="{{ I10c }}" src="{{ I10 }}" />
    <text id="L11" class="{{ L11c }}">{{ L11 }}</text>
    <image class="{{ I11c }}" src="{{ I11 }}" />
    <text id="L12" class="{{ L12c }}">{{ L12 }}</text>
    <image class="{{ I12c }}" src="{{ I12 }}" />
    <text id="L13" class="{{ L13c }}">{{ L13 }}</text>
    <image class="{{ I13c }}" src="{{ I13 }}" />
    <text id="L14" class="{{ L14c }}">{{ L14 }}</text>
    <image class="{{ I14c }}" src="{{ I14 }}" />
    <text id="L15" class="{{ L15c }}">{{ L15 }}</text>
    <image class="{{ I15c }}" src="{{ I15 }}" />
    <text id="L16" class="{{ L16c }}">{{ L16 }}</text>
    <image class="{{ I16c }}" src="{{ I16 }}" />
    <text id="L17" class="{{ L17c }}">{{ L17 }}</text>
    <image class="{{ I17c }}" src="{{ I17 }}" />
    <text id="L18" class="{{ L18c }}">{{ L18 }}</text>
    <image class="{{ I18c }}" src="{{ I18 }}" />
    <text id="L19" class="{{ L19c }}">{{ L19 }}</text>
    <image class="{{ I19c }}" src="{{ I19 }}" />
    <text id="L20" class="{{ L20c }}">{{ L20 }}</text>
    <image class="{{ I20c }}" src="{{ I20 }}" />
    <text id="L21" class="{{ L21c }}">{{ L21 }}</text>
    <image class="{{ I21c }}" src="{{ I21 }}" />
    <text id="L22" class="{{ L22c }}">{{ L22 }}</text>
    <image class="{{ I22c }}" src="{{ I22 }}" />
    <text id="L23" class="{{ L23c }}">{{ L23 }}</text>
    <image class="{{ I23c }}" src="{{ I23 }}" />
    <text id="L24" class="{{ L24c }}">{{ L24 }}</text>
    <image class="{{ I24c }}" src="{{ I24 }}" />
    <text id="L25" class="{{ L25c }}">{{ L25 }}</text>
    <image class="{{ I25c }}" src="{{ I25 }}" />
    <text id="L26" class="{{ L26c }}">{{ L26 }}</text>
    <image class="{{ I26c }}" src="{{ I26 }}" />
    <text id="L27" class="{{ L27c }}">{{ L27 }}</text>
    <image class="{{ I27c }}" src="{{ I27 }}" />
    <text id="L28" class="{{ L28c }}">{{ L28 }}</text>
    <image class="{{ I28c }}" src="{{ I28 }}" />
    <text id="L29" class="{{ L29c }}">{{ L29 }}</text>
    <image class="{{ I29c }}" src="{{ I29 }}" />
    <text id="L30" class="{{ L30c }}">{{ L30 }}</text>
    <image class="{{ I30c }}" src="{{ I30 }}" />
    <text id="L31" class="{{ L31c }}">{{ L31 }}</text>
    <image class="{{ I31c }}" src="{{ I31 }}" />
    <text id="L32" class="{{ L32c }}">{{ L32 }}</text>
    <image class="{{ I32c }}" src="{{ I32 }}" />
    <text id="L33" class="{{ L33c }}">{{ L33 }}</text>
    <image class="{{ I33c }}" src="{{ I33 }}" />
    <text id="L34" class="{{ L34c }}">{{ L34 }}</text>
    <image class="{{ I34c }}" src="{{ I34 }}" />
    <text id="L35" class="{{ L35c }}">{{ L35 }}</text>
    <image class="{{ I35c }}" src="{{ I35 }}" />
    <text id="L36" class="{{ L36c }}">{{ L36 }}</text>
    <image class="{{ I36c }}" src="{{ I36 }}" />
    <text id="L37" class="{{ L37c }}">{{ L37 }}</text>
    <image class="{{ I37c }}" src="{{ I37 }}" />
    <text id="L38" class="{{ L38c }}">{{ L38 }}</text>
    <image class="{{ I38c }}" src="{{ I38 }}" />
    <text id="L39" class="{{ L39c }}">{{ L39 }}</text>
    <image class="{{ I39c }}" src="{{ I39 }}" />
    <text id="L40" class="{{ L40c }}">{{ L40 }}</text>
    <image class="{{ I40c }}" src="{{ I40 }}" />
    <text id="L41" class="{{ L41c }}">{{ L41 }}</text>
    <image class="{{ I41c }}" src="{{ I41 }}" />
    <text id="L42" class="{{ L42c }}">{{ L42 }}</text>
    <image class="{{ I42c }}" src="{{ I42 }}" />
    <text id="L43" class="{{ L43c }}">{{ L43 }}</text>
    <image class="{{ I43c }}" src="{{ I43 }}" />
    <text id="L44" class="{{ L44c }}">{{ L44 }}</text>
    <image class="{{ I44c }}" src="{{ I44 }}" />
    <text id="L45" class="{{ L45c }}">{{ L45 }}</text>
    <image class="{{ I45c }}" src="{{ I45 }}" />
    <text id="L46" class="{{ L46c }}">{{ L46 }}</text>
    <image class="{{ I46c }}" src="{{ I46 }}" />
    <text id="L47" class="{{ L47c }}">{{ L47 }}</text>
    <image class="{{ I47c }}" src="{{ I47 }}" />
    <text id="L48" class="{{ L48c }}">{{ L48 }}</text>
    <image class="{{ I48c }}" src="{{ I48 }}" />
    <text id="L49" class="{{ L49c }}">{{ L49 }}</text>
    <image class="{{ I49c }}" src="{{ I49 }}" />
    <text id="L50" class="{{ L50c }}">{{ L50 }}</text>
    <image class="{{ I50c }}" src="{{ I50 }}" />
    <text id="L51" class="{{ L51c }}">{{ L51 }}</text>
    <image class="{{ I51c }}" src="{{ I51 }}" />
    <text id="L52" class="{{ L52c }}">{{ L52 }}</text>
    <image class="{{ I52c }}" src="{{ I52 }}" />
    <text id="L53" class="{{ L53c }}">{{ L53 }}</text>
    <image class="{{ I53c }}" src="{{ I53 }}" />
    <text id="L54" class="{{ L54c }}">{{ L54 }}</text>
    <image class="{{ I54c }}" src="{{ I54 }}" />
    <text id="L55" class="{{ L55c }}">{{ L55 }}</text>
    <image class="{{ I55c }}" src="{{ I55 }}" />
    <text id="L56" class="{{ L56c }}">{{ L56 }}</text>
    <image class="{{ I56c }}" src="{{ I56 }}" />
    <text id="L57" class="{{ L57c }}">{{ L57 }}</text>
    <image class="{{ I57c }}" src="{{ I57 }}" />
    <text id="L58" class="{{ L58c }}">{{ L58 }}</text>
    <image class="{{ I58c }}" src="{{ I58 }}" />
    <text id="L59" class="{{ L59c }}">{{ L59 }}</text>
    <image class="{{ I59c }}" src="{{ I59 }}" />
    <text id="L60" class="{{ L60c }}">{{ L60 }}</text>
    <image class="{{ I60c }}" src="{{ I60 }}" />
    <text id="L61" class="{{ L61c }}">{{ L61 }}</text>
    <image class="{{ I61c }}" src="{{ I61 }}" />
    <text id="L62" class="{{ L62c }}">{{ L62 }}</text>
    <image class="{{ I62c }}" src="{{ I62 }}" />
    <text id="L63" class="{{ L63c }}">{{ L63 }}</text>
    <image class="{{ I63c }}" src="{{ I63 }}" />
    <text id="L64" class="{{ L64c }}">{{ L64 }}</text>
    <image class="{{ I64c }}" src="{{ I64 }}" />
    <text id="L65" class="{{ L65c }}">{{ L65 }}</text>
    <image class="{{ I65c }}" src="{{ I65 }}" />
    <text id="L66" class="{{ L66c }}">{{ L66 }}</text>
    <image class="{{ I66c }}" src="{{ I66 }}" />
    <text id="L67" class="{{ L67c }}">{{ L67 }}</text>
    <image class="{{ I67c }}" src="{{ I67 }}" />
    <text id="L68" class="{{ L68c }}">{{ L68 }}</text>
    <image class="{{ I68c }}" src="{{ I68 }}" />
    <text id="L69" class="{{ L69c }}">{{ L69 }}</text>
    <image class="{{ I69c }}" src="{{ I69 }}" />
    <text id="L70" class="{{ L70c }}">{{ L70 }}</text>
    <image class="{{ I70c }}" src="{{ I70 }}" />
    <text id="L71" class="{{ L71c }}">{{ L71 }}</text>
    <image class="{{ I71c }}" src="{{ I71 }}" />
    <text id="L72" class="{{ L72c }}">{{ L72 }}</text>
    <image class="{{ I72c }}" src="{{ I72 }}" />
    <text id="L73" class="{{ L73c }}">{{ L73 }}</text>
    <image class="{{ I73c }}" src="{{ I73 }}" />
    <text id="L74" class="{{ L74c }}">{{ L74 }}</text>
    <image class="{{ I74c }}" src="{{ I74 }}" />
    <text id="L75" class="{{ L75c }}">{{ L75 }}</text>
    <image class="{{ I75c }}" src="{{ I75 }}" />
    <text id="L76" class="{{ L76c }}">{{ L76 }}</text>
    <image class="{{ I76c }}" src="{{ I76 }}" />
    <text id="L77" class="{{ L77c }}">{{ L77 }}</text>
    <image class="{{ I77c }}" src="{{ I77 }}" />
    <text id="L78" class="{{ L78c }}">{{ L78 }}</text>
    <image class="{{ I78c }}" src="{{ I78 }}" />
    <text id="L79" class="{{ L79c }}">{{ L79 }}</text>
    <image class="{{ I79c }}" src="{{ I79 }}" />
    <text id="L80" class="{{ L80c }}">{{ L80 }}</text>
    <image class="{{ I80c }}" src="{{ I80 }}" />
    <text id="L81" class="{{ L81c }}">{{ L81 }}</text>
    <image class="{{ I81c }}" src="{{ I81 }}" />
    <text id="L82" class="{{ L82c }}">{{ L82 }}</text>
    <image class="{{ I82c }}" src="{{ I82 }}" />
    <text id="L83" class="{{ L83c }}">{{ L83 }}</text>
    <image class="{{ I83c }}" src="{{ I83 }}" />
    <text id="L84" class="{{ L84c }}">{{ L84 }}</text>
    <image class="{{ I84c }}" src="{{ I84 }}" />
    <text id="L85" class="{{ L85c }}">{{ L85 }}</text>
    <image class="{{ I85c }}" src="{{ I85 }}" />
    <text id="L86" class="{{ L86c }}">{{ L86 }}</text>
    <image class="{{ I86c }}" src="{{ I86 }}" />
    <text id="L87" class="{{ L87c }}">{{ L87 }}</text>
    <image class="{{ I87c }}" src="{{ I87 }}" />
    <text id="L88" class="{{ L88c }}">{{ L88 }}</text>
    <image class="{{ I88c }}" src="{{ I88 }}" />
    <text id="L89" class="{{ L89c }}">{{ L89 }}</text>
    <image class="{{ I89c }}" src="{{ I89 }}" />
    <text id="L90" class="{{ L90c }}">{{ L90 }}</text>
    <image class="{{ I90c }}" src="{{ I90 }}" />
    <text id="L91" class="{{ L91c }}">{{ L91 }}</text>
    <image class="{{ I91c }}" src="{{ I91 }}" />
    <text id="L92" class="{{ L92c }}">{{ L92 }}</text>
    <image class="{{ I92c }}" src="{{ I92 }}" />
    <text id="L93" class="{{ L93c }}">{{ L93 }}</text>
    <image class="{{ I93c }}" src="{{ I93 }}" />
    <text id="L94" class="{{ L94c }}">{{ L94 }}</text>
    <image class="{{ I94c }}" src="{{ I94 }}" />
    <text id="L95" class="{{ L95c }}">{{ L95 }}</text>
    <image class="{{ I95c }}" src="{{ I95 }}" />
    <text id="L96" class="{{ L96c }}">{{ L96 }}</text>
    <image class="{{ I96c }}" src="{{ I96 }}" />
    <text id="L97" class="{{ L97c }}">{{ L97 }}</text>
    <image class="{{ I97c }}" src="{{ I97 }}" />
    <text id="L98" class="{{ L98c }}">{{ L98 }}</text>
    <image class="{{ I98c }}" src="{{ I98 }}" />
    <text id="L99" class="{{ L99c }}">{{ L99 }}</text>
    <image class="{{ I99c }}" src="{{ I99 }}" />
    <text id="L100" class="{{ L100c }}">{{ L100 }}</text>
    <image class="{{ I100c }}" src="{{ I100 }}" />
    <text id="L101" class="{{ L101c }}">{{ L101 }}</text>
    <image class="{{ I101c }}" src="{{ I101 }}" />
    <text id="L102" class="{{ L102c }}">{{ L102 }}</text>
    <image class="{{ I102c }}" src="{{ I102 }}" />
    <text id="L103" class="{{ L103c }}">{{ L103 }}</text>
    <image class="{{ I103c }}" src="{{ I103 }}" />
    <text id="L104" class="{{ L104c }}">{{ L104 }}</text>
    <image class="{{ I104c }}" src="{{ I104 }}" />
    <text id="L105" class="{{ L105c }}">{{ L105 }}</text>
    <image class="{{ I105c }}" src="{{ I105 }}" />
    <text id="L106" class="{{ L106c }}">{{ L106 }}</text>
    <image class="{{ I106c }}" src="{{ I106 }}" />
    <text id="L107" class="{{ L107c }}">{{ L107 }}</text>
    <image class="{{ I107c }}" src="{{ I107 }}" />
    <text id="L108" class="{{ L108c }}">{{ L108 }}</text>
    <image class="{{ I108c }}" src="{{ I108 }}" />
    <text id="L109" class="{{ L109c }}">{{ L109 }}</text>
    <image class="{{ I109c }}" src="{{ I109 }}" />
    <text id="L110" class="{{ L110c }}">{{ L110 }}</text>
    <image class="{{ I110c }}" src="{{ I110 }}" />
    <text id="L111" class="{{ L111c }}">{{ L111 }}</text>
    <image class="{{ I111c }}" src="{{ I111 }}" />
    <text id="L112" class="{{ L112c }}">{{ L112 }}</text>
    <image class="{{ I112c }}" src="{{ I112 }}" />
    <text id="L113" class="{{ L113c }}">{{ L113 }}</text>
    <image class="{{ I113c }}" src="{{ I113 }}" />
    <text id="L114" class="{{ L114c }}">{{ L114 }}</text>
    <image class="{{ I114c }}" src="{{ I114 }}" />
    <text id="L115" class="{{ L115c }}">{{ L115 }}</text>
    <image class="{{ I115c }}" src="{{ I115 }}" />
    <text id="L116" class="{{ L116c }}">{{ L116 }}</text>
    <image class="{{ I116c }}" src="{{ I116 }}" />
    <text id="L117" class="{{ L117c }}">{{ L117 }}</text>
    <image class="{{ I117c }}" src="{{ I117 }}" />
    <text id="L118" class="{{ L118c }}">{{ L118 }}</text>
    <image class="{{ I118c }}" src="{{ I118 }}" />
    <text id="L119" class="{{ L119c }}">{{ L119 }}</text>
    <image class="{{ I119c }}" src="{{ I119 }}" />
    <text id="L120" class="{{ L120c }}">{{ L120 }}</text>
    <image class="{{ I120c }}" src="{{ I120 }}" />
    <text id="L121" class="{{ L121c }}">{{ L121 }}</text>
    <image class="{{ I121c }}" src="{{ I121 }}" />
    <text id="L122" class="{{ L122c }}">{{ L122 }}</text>
    <image class="{{ I122c }}" src="{{ I122 }}" />
    <text id="L123" class="{{ L123c }}">{{ L123 }}</text>
    <image class="{{ I123c }}" src="{{ I123 }}" />
    <text id="L124" class="{{ L124c }}">{{ L124 }}</text>
    <image class="{{ I124c }}" src="{{ I124 }}" />
    <text id="L125" class="{{ L125c }}">{{ L125 }}</text>
    <image class="{{ I125c }}" src="{{ I125 }}" />
    <text id="L126" class="{{ L126c }}">{{ L126 }}</text>
    <image class="{{ I126c }}" src="{{ I126 }}" />
    <text id="L127" class="{{ L127c }}">{{ L127 }}</text>
    <image class="{{ I127c }}" src="{{ I127 }}" />
    <text id="L128" class="{{ L128c }}">{{ L128 }}</text>
    <image class="{{ I128c }}" src="{{ I128 }}" />
    <text id="L129" class="{{ L129c }}">{{ L129 }}</text>
    <image class="{{ I129c }}" src="{{ I129 }}" />
    <text id="L130" class="{{ L130c }}">{{ L130 }}</text>
    <image class="{{ I130c }}" src="{{ I130 }}" />
    <text id="L131" class="{{ L131c }}">{{ L131 }}</text>
    <image class="{{ I131c }}" src="{{ I131 }}" />
    <text id="L132" class="{{ L132c }}">{{ L132 }}</text>
    <image class="{{ I132c }}" src="{{ I132 }}" />
    <text id="L133" class="{{ L133c }}">{{ L133 }}</text>
    <image class="{{ I133c }}" src="{{ I133 }}" />
    <text id="L134" class="{{ L134c }}">{{ L134 }}</text>
    <image class="{{ I134c }}" src="{{ I134 }}" />
    <text id="L135" class="{{ L135c }}">{{ L135 }}</text>
    <image class="{{ I135c }}" src="{{ I135 }}" />
    <text id="L136" class="{{ L136c }}">{{ L136 }}</text>
    <image class="{{ I136c }}" src="{{ I136 }}" />
    <text id="L137" class="{{ L137c }}">{{ L137 }}</text>
    <image class="{{ I137c }}" src="{{ I137 }}" />
    <text id="L138" class="{{ L138c }}">{{ L138 }}</text>
    <image class="{{ I138c }}" src="{{ I138 }}" />
    <text id="L139" class="{{ L139c }}">{{ L139 }}</text>
    <image class="{{ I139c }}" src="{{ I139 }}" />
    <text id="L140" class="{{ L140c }}">{{ L140 }}</text>
    <image class="{{ I140c }}" src="{{ I140 }}" />
    <text id="L141" class="{{ L141c }}">{{ L141 }}</text>
    <image class="{{ I141c }}" src="{{ I141 }}" />
    <text id="L142" class="{{ L142c }}">{{ L142 }}</text>
    <image class="{{ I142c }}" src="{{ I142 }}" />
    <text id="L143" class="{{ L143c }}">{{ L143 }}</text>
    <image class="{{ I143c }}" src="{{ I143 }}" />
    <text id="L144" class="{{ L144c }}">{{ L144 }}</text>
    <image class="{{ I144c }}" src="{{ I144 }}" />
    <text id="L145" class="{{ L145c }}">{{ L145 }}</text>
    <image class="{{ I145c }}" src="{{ I145 }}" />
    <text id="L146" class="{{ L146c }}">{{ L146 }}</text>
    <image class="{{ I146c }}" src="{{ I146 }}" />
    <text id="L147" class="{{ L147c }}">{{ L147 }}</text>
    <image class="{{ I147c }}" src="{{ I147 }}" />
    <text id="L148" class="{{ L148c }}">{{ L148 }}</text>
    <image class="{{ I148c }}" src="{{ I148 }}" />
    <text id="L149" class="{{ L149c }}">{{ L149 }}</text>
    <image class="{{ I149c }}" src="{{ I149 }}" />
    <text id="L150" class="{{ L150c }}">{{ L150 }}</text>
    <image class="{{ I150c }}" src="{{ I150 }}" />
    <text id="L151" class="{{ L151c }}">{{ L151 }}</text>
    <image class="{{ I151c }}" src="{{ I151 }}" />
    <text id="L152" class="{{ L152c }}">{{ L152 }}</text>
    <image class="{{ I152c }}" src="{{ I152 }}" />
    <text id="L153" class="{{ L153c }}">{{ L153 }}</text>
    <image class="{{ I153c }}" src="{{ I153 }}" />
    <text id="L154" class="{{ L154c }}">{{ L154 }}</text>
    <image class="{{ I154c }}" src="{{ I154 }}" />
    <text id="L155" class="{{ L155c }}">{{ L155 }}</text>
    <image class="{{ I155c }}" src="{{ I155 }}" />
    <text id="L156" class="{{ L156c }}">{{ L156 }}</text>
    <image class="{{ I156c }}" src="{{ I156 }}" />
    <text id="L157" class="{{ L157c }}">{{ L157 }}</text>
    <image class="{{ I157c }}" src="{{ I157 }}" />
    <text id="L158" class="{{ L158c }}">{{ L158 }}</text>
    <image class="{{ I158c }}" src="{{ I158 }}" />
    <text id="L159" class="{{ L159c }}">{{ L159 }}</text>
    <image class="{{ I159c }}" src="{{ I159 }}" />
    <text id="L160" class="{{ L160c }}">{{ L160 }}</text>
    <image class="{{ I160c }}" src="{{ I160 }}" />
    <text id="L161" class="{{ L161c }}">{{ L161 }}</text>
    <image class="{{ I161c }}" src="{{ I161 }}" />
    <text id="L162" class="{{ L162c }}">{{ L162 }}</text>
    <image class="{{ I162c }}" src="{{ I162 }}" />
    <text id="L163" class="{{ L163c }}">{{ L163 }}</text>
    <image class="{{ I163c }}" src="{{ I163 }}" />
    <text id="L164" class="{{ L164c }}">{{ L164 }}</text>
    <image class="{{ I164c }}" src="{{ I164 }}" />
    <text id="L165" class="{{ L165c }}">{{ L165 }}</text>
    <image class="{{ I165c }}" src="{{ I165 }}" />
    <text id="L166" class="{{ L166c }}">{{ L166 }}</text>
    <image class="{{ I166c }}" src="{{ I166 }}" />
    <text id="L167" class="{{ L167c }}">{{ L167 }}</text>
    <image class="{{ I167c }}" src="{{ I167 }}" />
    <text id="L168" class="{{ L168c }}">{{ L168 }}</text>
    <image class="{{ I168c }}" src="{{ I168 }}" />
    <text id="L169" class="{{ L169c }}">{{ L169 }}</text>
    <image class="{{ I169c }}" src="{{ I169 }}" />
    <text id="L170" class="{{ L170c }}">{{ L170 }}</text>
    <image class="{{ I170c }}" src="{{ I170 }}" />
    <text id="L171" class="{{ L171c }}">{{ L171 }}</text>
    <image class="{{ I171c }}" src="{{ I171 }}" />
    <text id="L172" class="{{ L172c }}">{{ L172 }}</text>
    <image class="{{ I172c }}" src="{{ I172 }}" />
    <text id="L173" class="{{ L173c }}">{{ L173 }}</text>
    <image class="{{ I173c }}" src="{{ I173 }}" />
    <text id="L174" class="{{ L174c }}">{{ L174 }}</text>
    <image class="{{ I174c }}" src="{{ I174 }}" />
    <text id="L175" class="{{ L175c }}">{{ L175 }}</text>
    <image class="{{ I175c }}" src="{{ I175 }}" />
    <text id="L176" class="{{ L176c }}">{{ L176 }}</text>
    <image class="{{ I176c }}" src="{{ I176 }}" />
    <text id="L177" class="{{ L177c }}">{{ L177 }}</text>
    <image class="{{ I177c }}" src="{{ I177 }}" />
    <text id="L178" class="{{ L178c }}">{{ L178 }}</text>
    <image class="{{ I178c }}" src="{{ I178 }}" />
    <text id="L179" class="{{ L179c }}">{{ L179 }}</text>
    <image class="{{ I179c }}" src="{{ I179 }}" />
    <text id="L180" class="{{ L180c }}">{{ L180 }}</text>
    <image class="{{ I180c }}" src="{{ I180 }}" />
    <text id="L181" class="{{ L181c }}">{{ L181 }}</text>
    <image class="{{ I181c }}" src="{{ I181 }}" />
    <text id="L182" class="{{ L182c }}">{{ L182 }}</text>
    <image class="{{ I182c }}" src="{{ I182 }}" />
    <text id="L183" class="{{ L183c }}">{{ L183 }}</text>
    <image class="{{ I183c }}" src="{{ I183 }}" />
    <text id="L184" class="{{ L184c }}">{{ L184 }}</text>
    <image class="{{ I184c }}" src="{{ I184 }}" />
    <text id="L185" class="{{ L185c }}">{{ L185 }}</text>
    <image class="{{ I185c }}" src="{{ I185 }}" />
    <text id="L186" class="{{ L186c }}">{{ L186 }}</text>
    <image class="{{ I186c }}" src="{{ I186 }}" />
    <text id="L187" class="{{ L187c }}">{{ L187 }}</text>
    <image class="{{ I187c }}" src="{{ I187 }}" />
    <text id="L188" class="{{ L188c }}">{{ L188 }}</text>
    <image class="{{ I188c }}" src="{{ I188 }}" />
    <text id="L189" class="{{ L189c }}">{{ L189 }}</text>
    <image class="{{ I189c }}" src="{{ I189 }}" />
    <text id="L190" class="{{ L190c }}">{{ L190 }}</text>
    <image class="{{ I190c }}" src="{{ I190 }}" />
    <text id="L191" class="{{ L191c }}">{{ L191 }}</text>
    <image class="{{ I191c }}" src="{{ I191 }}" />
    <text id="L192" class="{{ L192c }}">{{ L192 }}</text>
    <image class="{{ I192c }}" src="{{ I192 }}" />
    <text id="L193" class="{{ L193c }}">{{ L193 }}</text>
    <image class="{{ I193c }}" src="{{ I193 }}" />
    <text id="L194" class="{{ L194c }}">{{ L194 }}</text>
    <image class="{{ I194c }}" src="{{ I194 }}" />
    <text id="L195" class="{{ L195c }}">{{ L195 }}</text>
    <image class="{{ I195c }}" src="{{ I195 }}" />
    <text id="L196" class="{{ L196c }}">{{ L196 }}</text>
    <image class="{{ I196c }}" src="{{ I196 }}" />
    <text id="L197" class="{{ L197c }}">{{ L197 }}</text>
    <image class="{{ I197c }}" src="{{ I197 }}" />
    <text id="L198" class="{{ L198c }}">{{ L198 }}</text>
    <image class="{{ I198c }}" src="{{ I198 }}" />
    <text id="L199" class="{{ L199c }}">{{ L199 }}</text>
    <image class="{{ I199c }}" src="{{ I199 }}" />
    <text id="L200" class="{{ L200c }}">{{ L200 }}</text>
    <image class="{{ I200c }}" src="{{ I200 }}" />
    <text id="L201" class="{{ L201c }}">{{ L201 }}</text>
    <image class="{{ I201c }}" src="{{ I201 }}" />
    <text id="L202" class="{{ L202c }}">{{ L202 }}</text>
    <image class="{{ I202c }}" src="{{ I202 }}" />
    <text id="L203" class="{{ L203c }}">{{ L203 }}</text>
    <image class="{{ I203c }}" src="{{ I203 }}" />
    <text id="L204" class="{{ L204c }}">{{ L204 }}</text>
    <image class="{{ I204c }}" src="{{ I204 }}" />
    <text id="L205" class="{{ L205c }}">{{ L205 }}</text>
    <image class="{{ I205c }}" src="{{ I205 }}" />
    <text id="L206" class="{{ L206c }}">{{ L206 }}</text>
    <image class="{{ I206c }}" src="{{ I206 }}" />
    <text id="L207" class="{{ L207c }}">{{ L207 }}</text>
    <image class="{{ I207c }}" src="{{ I207 }}" />
    <text id="L208" class="{{ L208c }}">{{ L208 }}</text>
    <image class="{{ I208c }}" src="{{ I208 }}" />
    <text id="L209" class="{{ L209c }}">{{ L209 }}</text>
    <image class="{{ I209c }}" src="{{ I209 }}" />
    <text id="L210" class="{{ L210c }}">{{ L210 }}</text>
    <image class="{{ I210c }}" src="{{ I210 }}" />
    <text id="L211" class="{{ L211c }}">{{ L211 }}</text>
    <image class="{{ I211c }}" src="{{ I211 }}" />
    <text id="L212" class="{{ L212c }}">{{ L212 }}</text>
    <image class="{{ I212c }}" src="{{ I212 }}" />
    <text id="L213" class="{{ L213c }}">{{ L213 }}</text>
    <image class="{{ I213c }}" src="{{ I213 }}" />
    <text id="L214" class="{{ L214c }}">{{ L214 }}</text>
    <image class="{{ I214c }}" src="{{ I214 }}" />
    <text id="L215" class="{{ L215c }}">{{ L215 }}</text>
    <image class="{{ I215c }}" src="{{ I215 }}" />
    <text id="L216" class="{{ L216c }}">{{ L216 }}</text>
    <image class="{{ I216c }}" src="{{ I216 }}" />
    <text id="L217" class="{{ L217c }}">{{ L217 }}</text>
    <image class="{{ I217c }}" src="{{ I217 }}" />
    <text id="L218" class="{{ L218c }}">{{ L218 }}</text>
    <image class="{{ I218c }}" src="{{ I218 }}" />
    <text id="L219" class="{{ L219c }}">{{ L219 }}</text>
    <image class="{{ I219c }}" src="{{ I219 }}" />
    <text id="L220" class="{{ L220c }}">{{ L220 }}</text>
    <image class="{{ I220c }}" src="{{ I220 }}" />
    <text id="L221" class="{{ L221c }}">{{ L221 }}</text>
    <image class="{{ I221c }}" src="{{ I221 }}" />
    <text id="L222" class="{{ L222c }}">{{ L222 }}</text>
    <image class="{{ I222c }}" src="{{ I222 }}" />
    <text id="L223" class="{{ L223c }}">{{ L223 }}</text>
    <image class="{{ I223c }}" src="{{ I223 }}" />
    <text id="L224" class="{{ L224c }}">{{ L224 }}</text>
    <image class="{{ I224c }}" src="{{ I224 }}" />
    <text id="L225" class="{{ L225c }}">{{ L225 }}</text>
    <image class="{{ I225c }}" src="{{ I225 }}" />
    <text id="L226" class="{{ L226c }}">{{ L226 }}</text>
    <image class="{{ I226c }}" src="{{ I226 }}" />
    <text id="L227" class="{{ L227c }}">{{ L227 }}</text>
    <image class="{{ I227c }}" src="{{ I227 }}" />
    <text id="L228" class="{{ L228c }}">{{ L228 }}</text>
    <image class="{{ I228c }}" src="{{ I228 }}" />
    <text id="L229" class="{{ L229c }}">{{ L229 }}</text>
    <image class="{{ I229c }}" src="{{ I229 }}" />
    <text id="L230" class="{{ L230c }}">{{ L230 }}</text>
    <image class="{{ I230c }}" src="{{ I230 }}" />
    <text id="L231" class="{{ L231c }}">{{ L231 }}</text>
    <image class="{{ I231c }}" src="{{ I231 }}" />
    <text id="L232" class="{{ L232c }}">{{ L232 }}</text>
    <image class="{{ I232c }}" src="{{ I232 }}" />
    <text id="L233" class="{{ L233c }}">{{ L233 }}</text>
    <image class="{{ I233c }}" src="{{ I233 }}" />
    <text id="L234" class="{{ L234c }}">{{ L234 }}</text>
    <image class="{{ I234c }}" src="{{ I234 }}" />
    <text id="L235" class="{{ L235c }}">{{ L235 }}</text>
    <image class="{{ I235c }}" src="{{ I235 }}" />
    <text id="L236" class="{{ L236c }}">{{ L236 }}</text>
    <image class="{{ I236c }}" src="{{ I236 }}" />
    <text id="L237" class="{{ L237c }}">{{ L237 }}</text>
    <image class="{{ I237c }}" src="{{ I237 }}" />
    <text id="L238" class="{{ L238c }}">{{ L238 }}</text>
    <image class="{{ I238c }}" src="{{ I238 }}" />
    <text id="L239" class="{{ L239c }}">{{ L239 }}</text>
    <image class="{{ I239c }}" src="{{ I239 }}" />
    <text id="L240" class="{{ L240c }}">{{ L240 }}</text>
    <image class="{{ I240c }}" src="{{ I240 }}" />
    <text id="L241" class="{{ L241c }}">{{ L241 }}</text>
    <image class="{{ I241c }}" src="{{ I241 }}" />
    <text id="L242" class="{{ L242c }}">{{ L242 }}</text>
    <image class="{{ I242c }}" src="{{ I242 }}" />
    <text id="L243" class="{{ L243c }}">{{ L243 }}</text>
    <image class="{{ I243c }}" src="{{ I243 }}" />
    <text id="L244" class="{{ L244c }}">{{ L244 }}</text>
    <image class="{{ I244c }}" src="{{ I244 }}" />
    <text id="L245" class="{{ L245c }}">{{ L245 }}</text>
    <image class="{{ I245c }}" src="{{ I245 }}" />
    <text id="L246" class="{{ L246c }}">{{ L246 }}</text>
    <image class="{{ I246c }}" src="{{ I246 }}" />
    <text id="L247" class="{{ L247c }}">{{ L247 }}</text>
    <image class="{{ I247c }}" src="{{ I247 }}" />
    <text id="L248" class="{{ L248c }}">{{ L248 }}</text>
    <image class="{{ I248c }}" src="{{ I248 }}" />
    <text id="L249" class="{{ L249c }}">{{ L249 }}</text>
    <image class="{{ I249c }}" src="{{ I249 }}" />
    <text id="L250" class="{{ L250c }}">{{ L250 }}</text>
    <image class="{{ I250c }}" src="{{ I250 }}" />
    <text id="L251" class="{{ L251c }}">{{ L251 }}</text>
    <image class="{{ I251c }}" src="{{ I251 }}" />
    <text id="L252" class="{{ L252c }}">{{ L252 }}</text>
    <image class="{{ I252c }}" src="{{ I252 }}" />
    <text id="L253" class="{{ L253c }}">{{ L253 }}</text>
    <image class="{{ I253c }}" src="{{ I253 }}" />
    <text id="L254" class="{{ L254c }}">{{ L254 }}</text>
    <image class="{{ I254c }}" src="{{ I254 }}" />
    <text id="L255" class="{{ L255c }}">{{ L255 }}</text>
    <image class="{{ I255c }}" src="{{ I255 }}" />
    <text id="L256" class="{{ L256c }}">{{ L256 }}</text>
    <image class="{{ I256c }}" src="{{ I256 }}" />
    <text id="L257" class="{{ L257c }}">{{ L257 }}</text>
    <image class="{{ I257c }}" src="{{ I257 }}" />
    <text id="L258" class="{{ L258c }}">{{ L258 }}</text>
    <image class="{{ I258c }}" src="{{ I258 }}" />
    <text id="L259" class="{{ L259c }}">{{ L259 }}</text>
    <image class="{{ I259c }}" src="{{ I259 }}" />
    <text id="L260" class="{{ L260c }}">{{ L260 }}</text>
    <image class="{{ I260c }}" src="{{ I260 }}" />
    <text id="L261" class="{{ L261c }}">{{ L261 }}</text>
    <image class="{{ I261c }}" src="{{ I261 }}" />
    <text id="L262" class="{{ L262c }}">{{ L262 }}</text>
    <image class="{{ I262c }}" src="{{ I262 }}" />
    <text id="L263" class="{{ L263c }}">{{ L263 }}</text>
    <image class="{{ I263c }}" src="{{ I263 }}" />
    <text id="L264" class="{{ L264c }}">{{ L264 }}</text>
    <image class="{{ I264c }}" src="{{ I264 }}" />
    <text id="L265" class="{{ L265c }}">{{ L265 }}</text>
    <image class="{{ I265c }}" src="{{ I265 }}" />
    <text id="L266" class="{{ L266c }}">{{ L266 }}</text>
    <image class="{{ I266c }}" src="{{ I266 }}" />
    <text id="L267" class="{{ L267c }}">{{ L267 }}</text>
    <image class="{{ I267c }}" src="{{ I267 }}" />
    <text id="L268" class="{{ L268c }}">{{ L268 }}</text>
    <image class="{{ I268c }}" src="{{ I268 }}" />
    <text id="L269" class="{{ L269c }}">{{ L269 }}</text>
    <image class="{{ I269c }}" src="{{ I269 }}" />
    <text id="L270" class="{{ L270c }}">{{ L270 }}</text>
    <image class="{{ I270c }}" src="{{ I270 }}" />
    <text id="L271" class="{{ L271c }}">{{ L271 }}</text>
    <image class="{{ I271c }}" src="{{ I271 }}" />
    <text id="L272" class="{{ L272c }}">{{ L272 }}</text>
    <image class="{{ I272c }}" src="{{ I272 }}" />
    <text id="L273" class="{{ L273c }}">{{ L273 }}</text>
    <image class="{{ I273c }}" src="{{ I273 }}" />
    <text id="L274" class="{{ L274c }}">{{ L274 }}</text>
    <image class="{{ I274c }}" src="{{ I274 }}" />
    <text id="L275" class="{{ L275c }}">{{ L275 }}</text>
    <image class="{{ I275c }}" src="{{ I275 }}" />
    <text id="L276" class="{{ L276c }}">{{ L276 }}</text>
    <image class="{{ I276c }}" src="{{ I276 }}" />
    <text id="L277" class="{{ L277c }}">{{ L277 }}</text>
    <image class="{{ I277c }}" src="{{ I277 }}" />
    <text id="L278" class="{{ L278c }}">{{ L278 }}</text>
    <image class="{{ I278c }}" src="{{ I278 }}" />
    <text id="L279" class="{{ L279c }}">{{ L279 }}</text>
    <image class="{{ I279c }}" src="{{ I279 }}" />
    <text id="L280" class="{{ L280c }}">{{ L280 }}</text>
    <image class="{{ I280c }}" src="{{ I280 }}" />
    <text id="L281" class="{{ L281c }}">{{ L281 }}</text>
    <image class="{{ I281c }}" src="{{ I281 }}" />
    <text id="L282" class="{{ L282c }}">{{ L282 }}</text>
    <image class="{{ I282c }}" src="{{ I282 }}" />
    <text id="L283" class="{{ L283c }}">{{ L283 }}</text>
    <image class="{{ I283c }}" src="{{ I283 }}" />
    <text id="L284" class="{{ L284c }}">{{ L284 }}</text>
    <image class="{{ I284c }}" src="{{ I284 }}" />
    <text id="L285" class="{{ L285c }}">{{ L285 }}</text>
    <image class="{{ I285c }}" src="{{ I285 }}" />
    <text id="L286" class="{{ L286c }}">{{ L286 }}</text>
    <image class="{{ I286c }}" src="{{ I286 }}" />
    <text id="L287" class="{{ L287c }}">{{ L287 }}</text>
    <image class="{{ I287c }}" src="{{ I287 }}" />
    <text id="L288" class="{{ L288c }}">{{ L288 }}</text>
    <image class="{{ I288c }}" src="{{ I288 }}" />
    <text id="L289" class="{{ L289c }}">{{ L289 }}</text>
    <image class="{{ I289c }}" src="{{ I289 }}" />
    <text id="L290" class="{{ L290c }}">{{ L290 }}</text>
    <image class="{{ I290c }}" src="{{ I290 }}" />
    <text id="L291" class="{{ L291c }}">{{ L291 }}</text>
    <image class="{{ I291c }}" src="{{ I291 }}" />
    <text id="L292" class="{{ L292c }}">{{ L292 }}</text>
    <image class="{{ I292c }}" src="{{ I292 }}" />
    <text id="L293" class="{{ L293c }}">{{ L293 }}</text>
    <image class="{{ I293c }}" src="{{ I293 }}" />
    <text id="L294" class="{{ L294c }}">{{ L294 }}</text>
    <image class="{{ I294c }}" src="{{ I294 }}" />
    <text id="L295" class="{{ L295c }}">{{ L295 }}</text>
    <image class="{{ I295c }}" src="{{ I295 }}" />
    <text id="L296" class="{{ L296c }}">{{ L296 }}</text>
    <image class="{{ I296c }}" src="{{ I296 }}" />
    <text id="L297" class="{{ L297c }}">{{ L297 }}</text>
    <image class="{{ I297c }}" src="{{ I297 }}" />
    <text id="L298" class="{{ L298c }}">{{ L298 }}</text>
    <image class="{{ I298c }}" src="{{ I298 }}" />
    <text id="L299" class="{{ L299c }}">{{ L299 }}</text>
    <image class="{{ I299c }}" src="{{ I299 }}" />
    <text id="L300" class="{{ L300c }}">{{ L300 }}</text>
    <image class="{{ I300c }}" src="{{ I300 }}" />
    <text id="L301" class="{{ L301c }}">{{ L301 }}</text>
    <image class="{{ I301c }}" src="{{ I301 }}" />
    <text id="L302" class="{{ L302c }}">{{ L302 }}</text>
    <image class="{{ I302c }}" src="{{ I302 }}" />
    <text id="L303" class="{{ L303c }}">{{ L303 }}</text>
    <image class="{{ I303c }}" src="{{ I303 }}" />
    <text id="L304" class="{{ L304c }}">{{ L304 }}</text>
    <image class="{{ I304c }}" src="{{ I304 }}" />
    <text id="L305" class="{{ L305c }}">{{ L305 }}</text>
    <image class="{{ I305c }}" src="{{ I305 }}" />
    <text id="L306" class="{{ L306c }}">{{ L306 }}</text>
    <image class="{{ I306c }}" src="{{ I306 }}" />
    <text id="L307" class="{{ L307c }}">{{ L307 }}</text>
    <image class="{{ I307c }}" src="{{ I307 }}" />
    <text id="L308" class="{{ L308c }}">{{ L308 }}</text>
    <image class="{{ I308c }}" src="{{ I308 }}" />
    <text id="L309" class="{{ L309c }}">{{ L309 }}</text>
    <image class="{{ I309c }}" src="{{ I309 }}" />
    <text id="L310" class="{{ L310c }}">{{ L310 }}</text>
    <image class="{{ I310c }}" src="{{ I310 }}" />
    <text id="L311" class="{{ L311c }}">{{ L311 }}</text>
    <image class="{{ I311c }}" src="{{ I311 }}" />
    <text id="L312" class="{{ L312c }}">{{ L312 }}</text>
    <image class="{{ I312c }}" src="{{ I312 }}" />
    <text id="L313" class="{{ L313c }}">{{ L313 }}</text>
    <image class="{{ I313c }}" src="{{ I313 }}" />
    <text id="L314" class="{{ L314c }}">{{ L314 }}</text>
    <image class="{{ I314c }}" src="{{ I314 }}" />
    <text id="L315" class="{{ L315c }}">{{ L315 }}</text>
    <image class="{{ I315c }}" src="{{ I315 }}" />
    <text id="L316" class="{{ L316c }}">{{ L316 }}</text>
    <image class="{{ I316c }}" src="{{ I316 }}" />
    <text id="L317" class="{{ L317c }}">{{ L317 }}</text>
    <image class="{{ I317c }}" src="{{ I317 }}" />
    <text id="L318" class="{{ L318c }}">{{ L318 }}</text>
    <image class="{{ I318c }}" src="{{ I318 }}" />
    <text id="L319" class="{{ L319c }}">{{ L319 }}</text>
    <image class="{{ I319c }}" src="{{ I319 }}" />
    <text id="L320" class="{{ L320c }}">{{ L320 }}</text>
    <image class="{{ I320c }}" src="{{ I320 }}" />
    <text id="L321" class="{{ L321c }}">{{ L321 }}</text>
    <image class="{{ I321c }}" src="{{ I321 }}" />
    <text id="L322" class="{{ L322c }}">{{ L322 }}</text>
    <image class="{{ I322c }}" src="{{ I322 }}" />
    <text id="L323" class="{{ L323c }}">{{ L323 }}</text>
    <image class="{{ I323c }}" src="{{ I323 }}" />
    <text id="L324" class="{{ L324c }}">{{ L324 }}</text>
    <image class="{{ I324c }}" src="{{ I324 }}" />
    <text id="L325" class="{{ L325c }}">{{ L325 }}</text>
    <image class="{{ I325c }}" src="{{ I325 }}" />
    <text id="L326" class="{{ L326c }}">{{ L326 }}</text>
    <image class="{{ I326c }}" src="{{ I326 }}" />
    <text id="L327" class="{{ L327c }}">{{ L327 }}</text>
    <image class="{{ I327c }}" src="{{ I327 }}" />
    <text id="L328" class="{{ L328c }}">{{ L328 }}</text>
    <image class="{{ I328c }}" src="{{ I328 }}" />
    <text id="L329" class="{{ L329c }}">{{ L329 }}</text>
    <image class="{{ I329c }}" src="{{ I329 }}" />
    <text id="L330" class="{{ L330c }}">{{ L330 }}</text>
    <image class="{{ I330c }}" src="{{ I330 }}" />
    <text id="L331" class="{{ L331c }}">{{ L331 }}</text>
    <image class="{{ I331c }}" src="{{ I331 }}" />
    <text id="L332" class="{{ L332c }}">{{ L332 }}</text>
    <image class="{{ I332c }}" src="{{ I332 }}" />
    <text id="L333" class="{{ L333c }}">{{ L333 }}</text>
    <image class="{{ I333c }}" src="{{ I333 }}" />
    <text id="L334" class="{{ L334c }}">{{ L334 }}</text>
    <image class="{{ I334c }}" src="{{ I334 }}" />
    <text id="L335" class="{{ L335c }}">{{ L335 }}</text>
    <image class="{{ I335c }}" src="{{ I335 }}" />
    <text id="L336" class="{{ L336c }}">{{ L336 }}</text>
    <image class="{{ I336c }}" src="{{ I336 }}" />
    <text id="L337" class="{{ L337c }}">{{ L337 }}</text>
    <image class="{{ I337c }}" src="{{ I337 }}" />
    <text id="L338" class="{{ L338c }}">{{ L338 }}</text>
    <image class="{{ I338c }}" src="{{ I338 }}" />
    <text id="L339" class="{{ L339c }}">{{ L339 }}</text>
    <image class="{{ I339c }}" src="{{ I339 }}" />
    <text id="L340" class="{{ L340c }}">{{ L340 }}</text>
    <image class="{{ I340c }}" src="{{ I340 }}" />
    <text id="L341" class="{{ L341c }}">{{ L341 }}</text>
    <image class="{{ I341c }}" src="{{ I341 }}" />
    <text id="L342" class="{{ L342c }}">{{ L342 }}</text>
    <image class="{{ I342c }}" src="{{ I342 }}" />
    <text id="L343" class="{{ L343c }}">{{ L343 }}</text>
    <image class="{{ I343c }}" src="{{ I343 }}" />
    <text id="L344" class="{{ L344c }}">{{ L344 }}</text>
    <image class="{{ I344c }}" src="{{ I344 }}" />
    <text id="L345" class="{{ L345c }}">{{ L345 }}</text>
    <image class="{{ I345c }}" src="{{ I345 }}" />
    <text id="L346" class="{{ L346c }}">{{ L346 }}</text>
    <image class="{{ I346c }}" src="{{ I346 }}" />
    <text id="L347" class="{{ L347c }}">{{ L347 }}</text>
    <image class="{{ I347c }}" src="{{ I347 }}" />
    <text id="L348" class="{{ L348c }}">{{ L348 }}</text>
    <image class="{{ I348c }}" src="{{ I348 }}" />
    <text id="L349" class="{{ L349c }}">{{ L349 }}</text>
    <image class="{{ I349c }}" src="{{ I349 }}" />
    <text id="L350" class="{{ L350c }}">{{ L350 }}</text>
    <image class="{{ I350c }}" src="{{ I350 }}" />
    <text id="L351" class="{{ L351c }}">{{ L351 }}</text>
    <image class="{{ I351c }}" src="{{ I351 }}" />
    <text id="L352" class="{{ L352c }}">{{ L352 }}</text>
    <image class="{{ I352c }}" src="{{ I352 }}" />
    <text id="L353" class="{{ L353c }}">{{ L353 }}</text>
    <image class="{{ I353c }}" src="{{ I353 }}" />
    <text id="L354" class="{{ L354c }}">{{ L354 }}</text>
    <image class="{{ I354c }}" src="{{ I354 }}" />
    <text id="L355" class="{{ L355c }}">{{ L355 }}</text>
    <image class="{{ I355c }}" src="{{ I355 }}" />
    <text id="L356" class="{{ L356c }}">{{ L356 }}</text>
    <image class="{{ I356c }}" src="{{ I356 }}" />
    <text id="L357" class="{{ L357c }}">{{ L357 }}</text>
    <image class="{{ I357c }}" src="{{ I357 }}" />
    <text id="L358" class="{{ L358c }}">{{ L358 }}</text>
    <image class="{{ I358c }}" src="{{ I358 }}" />
    <text id="L359" class="{{ L359c }}">{{ L359 }}</text>
    <image class="{{ I359c }}" src="{{ I359 }}" />
    <text id="L360" class="{{ L360c }}">{{ L360 }}</text>
    <image class="{{ I360c }}" src="{{ I360 }}" />
    <text id="L361" class="{{ L361c }}">{{ L361 }}</text>
    <image class="{{ I361c }}" src="{{ I361 }}" />
    <text id="L362" class="{{ L362c }}">{{ L362 }}</text>
    <image class="{{ I362c }}" src="{{ I362 }}" />
    <text id="L363" class="{{ L363c }}">{{ L363 }}</text>
    <image class="{{ I363c }}" src="{{ I363 }}" />
    <text id="L364" class="{{ L364c }}">{{ L364 }}</text>
    <image class="{{ I364c }}" src="{{ I364 }}" />
    <text id="L365" class="{{ L365c }}">{{ L365 }}</text>
    <image class="{{ I365c }}" src="{{ I365 }}" />
    <text id="L366" class="{{ L366c }}">{{ L366 }}</text>
    <image class="{{ I366c }}" src="{{ I366 }}" />
    <text id="L367" class="{{ L367c }}">{{ L367 }}</text>
    <image class="{{ I367c }}" src="{{ I367 }}" />
    <text id="L368" class="{{ L368c }}">{{ L368 }}</text>
    <image class="{{ I368c }}" src="{{ I368 }}" />
    <text id="L369" class="{{ L369c }}">{{ L369 }}</text>
    <image class="{{ I369c }}" src="{{ I369 }}" />
    <text id="L370" class="{{ L370c }}">{{ L370 }}</text>
    <image class="{{ I370c }}" src="{{ I370 }}" />
    <text id="L371" class="{{ L371c }}">{{ L371 }}</text>
    <image class="{{ I371c }}" src="{{ I371 }}" />
    <text id="L372" class="{{ L372c }}">{{ L372 }}</text>
    <image class="{{ I372c }}" src="{{ I372 }}" />
    <text id="L373" class="{{ L373c }}">{{ L373 }}</text>
    <image class="{{ I373c }}" src="{{ I373 }}" />
    <text id="L374" class="{{ L374c }}">{{ L374 }}</text>
    <image class="{{ I374c }}" src="{{ I374 }}" />
    <text id="L375" class="{{ L375c }}">{{ L375 }}</text>
    <image class="{{ I375c }}" src="{{ I375 }}" />
    <text id="L376" class="{{ L376c }}">{{ L376 }}</text>
    <image class="{{ I376c }}" src="{{ I376 }}" />
    <text id="L377" class="{{ L377c }}">{{ L377 }}</text>
    <image class="{{ I377c }}" src="{{ I377 }}" />
    <text id="L378" class="{{ L378c }}">{{ L378 }}</text>
    <image class="{{ I378c }}" src="{{ I378 }}" />
    <text id="L379" class="{{ L379c }}">{{ L379 }}</text>
    <image class="{{ I379c }}" src="{{ I379 }}" />
    <text id="L380" class="{{ L380c }}">{{ L380 }}</text>
    <image class="{{ I380c }}" src="{{ I380 }}" />
    <text id="L381" class="{{ L381c }}">{{ L381 }}</text>
    <image class="{{ I381c }}" src="{{ I381 }}" />
    <text id="L382" class="{{ L382c }}">{{ L382 }}</text>
    <image class="{{ I382c }}" src="{{ I382 }}" />
    <text id="L383" class="{{ L383c }}">{{ L383 }}</text>
    <image class="{{ I383c }}" src="{{ I383 }}" />
    <text id="L384" class="{{ L384c }}">{{ L384 }}</text>
    <image class="{{ I384c }}" src="{{ I384 }}" />
    <text id="L385" class="{{ L385c }}">{{ L385 }}</text>
    <image class="{{ I385c }}" src="{{ I385 }}" />
    <text id="L386" class="{{ L386c }}">{{ L386 }}</text>
    <image class="{{ I386c }}" src="{{ I386 }}" />
    <text id="L387" class="{{ L387c }}">{{ L387 }}</text>
    <image class="{{ I387c }}" src="{{ I387 }}" />
    <text id="L388" class="{{ L388c }}">{{ L388 }}</text>
    <image class="{{ I388c }}" src="{{ I388 }}" />
    <text id="L389" class="{{ L389c }}">{{ L389 }}</text>
    <image class="{{ I389c }}" src="{{ I389 }}" />
    <text id="L390" class="{{ L390c }}">{{ L390 }}</text>
    <image class="{{ I390c }}" src="{{ I390 }}" />
    <text id="L391" class="{{ L391c }}">{{ L391 }}</text>
    <image class="{{ I391c }}" src="{{ I391 }}" />
    <text id="L392" class="{{ L392c }}">{{ L392 }}</text>
    <image class="{{ I392c }}" src="{{ I392 }}" />
    <text id="L393" class="{{ L393c }}">{{ L393 }}</text>
    <image class="{{ I393c }}" src="{{ I393 }}" />
    <text id="L394" class="{{ L394c }}">{{ L394 }}</text>
    <image class="{{ I394c }}" src="{{ I394 }}" />
    <text id="L395" class="{{ L395c }}">{{ L395 }}</text>
    <image class="{{ I395c }}" src="{{ I395 }}" />
    <text id="L396" class="{{ L396c }}">{{ L396 }}</text>
    <image class="{{ I396c }}" src="{{ I396 }}" />
    <text id="L397" class="{{ L397c }}">{{ L397 }}</text>
    <image class="{{ I397c }}" src="{{ I397 }}" />
    <text id="L398" class="{{ L398c }}">{{ L398 }}</text>
    <image class="{{ I398c }}" src="{{ I398 }}" />
    <text id="L399" class="{{ L399c }}">{{ L399 }}</text>
    <image class="{{ I399c }}" src="{{ I399 }}" />
    <text id="L400" class="{{ L400c }}">{{ L400 }}</text>
    <image class="{{ I400c }}" src="{{ I400 }}" />
    <text id="L401" class="{{ L401c }}">{{ L401 }}</text>
    <image class="{{ I401c }}" src="{{ I401 }}" />
    <text id="L402" class="{{ L402c }}">{{ L402 }}</text>
    <image class="{{ I402c }}" src="{{ I402 }}" />
    <text id="L403" class="{{ L403c }}">{{ L403 }}</text>
    <image class="{{ I403c }}" src="{{ I403 }}" />
    <text id="L404" class="{{ L404c }}">{{ L404 }}</text>
    <image class="{{ I404c }}" src="{{ I404 }}" />
    <text id="L405" class="{{ L405c }}">{{ L405 }}</text>
    <image class="{{ I405c }}" src="{{ I405 }}" />
    <text id="L406" class="{{ L406c }}">{{ L406 }}</text>
    <image class="{{ I406c }}" src="{{ I406 }}" />
    <text id="L407" class="{{ L407c }}">{{ L407 }}</text>
    <image class="{{ I407c }}" src="{{ I407 }}" />
    <text id="L408" class="{{ L408c }}">{{ L408 }}</text>
    <image class="{{ I408c }}" src="{{ I408 }}" />
    <text id="L409" class="{{ L409c }}">{{ L409 }}</text>
    <image class="{{ I409c }}" src="{{ I409 }}" />
    <text id="L410" class="{{ L410c }}">{{ L410 }}</text>
    <image class="{{ I410c }}" src="{{ I410 }}" />
    <text id="L411" class="{{ L411c }}">{{ L411 }}</text>
    <image class="{{ I411c }}" src="{{ I411 }}" />
    <text id="L412" class="{{ L412c }}">{{ L412 }}</text>
    <image class="{{ I412c }}" src="{{ I412 }}" />
    <text id="L413" class="{{ L413c }}">{{ L413 }}</text>
    <image class="{{ I413c }}" src="{{ I413 }}" />
    <text id="L414" class="{{ L414c }}">{{ L414 }}</text>
    <image class="{{ I414c }}" src="{{ I414 }}" />
    <text id="L415" class="{{ L415c }}">{{ L415 }}</text>
    <image class="{{ I415c }}" src="{{ I415 }}" />
    <text id="L416" class="{{ L416c }}">{{ L416 }}</text>
    <image class="{{ I416c }}" src="{{ I416 }}" />
    <text id="L417" class="{{ L417c }}">{{ L417 }}</text>
    <image class="{{ I417c }}" src="{{ I417 }}" />
    <text id="L418" class="{{ L418c }}">{{ L418 }}</text>
    <image class="{{ I418c }}" src="{{ I418 }}" />
    <text id="L419" class="{{ L419c }}">{{ L419 }}</text>
    <image class="{{ I419c }}" src="{{ I419 }}" />
    <text id="L420" class="{{ L420c }}">{{ L420 }}</text>
    <image class="{{ I420c }}" src="{{ I420 }}" />
    <text id="L421" class="{{ L421c }}">{{ L421 }}</text>
    <image class="{{ I421c }}" src="{{ I421 }}" />
    <text id="L422" class="{{ L422c }}">{{ L422 }}</text>
    <image class="{{ I422c }}" src="{{ I422 }}" />
    <text id="L423" class="{{ L423c }}">{{ L423 }}</text>
    <image class="{{ I423c }}" src="{{ I423 }}" />
    <text id="L424" class="{{ L424c }}">{{ L424 }}</text>
    <image class="{{ I424c }}" src="{{ I424 }}" />
    <text id="L425" class="{{ L425c }}">{{ L425 }}</text>
    <image class="{{ I425c }}" src="{{ I425 }}" />
    <text id="L426" class="{{ L426c }}">{{ L426 }}</text>
    <image class="{{ I426c }}" src="{{ I426 }}" />
    <text id="L427" class="{{ L427c }}">{{ L427 }}</text>
    <image class="{{ I427c }}" src="{{ I427 }}" />
    <text id="L428" class="{{ L428c }}">{{ L428 }}</text>
    <image class="{{ I428c }}" src="{{ I428 }}" />
    <text id="L429" class="{{ L429c }}">{{ L429 }}</text>
    <image class="{{ I429c }}" src="{{ I429 }}" />
    <text id="L430" class="{{ L430c }}">{{ L430 }}</text>
    <image class="{{ I430c }}" src="{{ I430 }}" />
    <text id="L431" class="{{ L431c }}">{{ L431 }}</text>
    <image class="{{ I431c }}" src="{{ I431 }}" />
    <text id="L432" class="{{ L432c }}">{{ L432 }}</text>
    <image class="{{ I432c }}" src="{{ I432 }}" />
    <text id="L433" class="{{ L433c }}">{{ L433 }}</text>
    <image class="{{ I433c }}" src="{{ I433 }}" />
    <text id="L434" class="{{ L434c }}">{{ L434 }}</text>
    <image class="{{ I434c }}" src="{{ I434 }}" />
    <text id="L435" class="{{ L435c }}">{{ L435 }}</text>
    <image class="{{ I435c }}" src="{{ I435 }}" />
    <text id="L436" class="{{ L436c }}">{{ L436 }}</text>
    <image class="{{ I436c }}" src="{{ I436 }}" />
    <text id="L437" class="{{ L437c }}">{{ L437 }}</text>
    <image class="{{ I437c }}" src="{{ I437 }}" />
    <text id="L438" class="{{ L438c }}">{{ L438 }}</text>
    <image class="{{ I438c }}" src="{{ I438 }}" />
    <text id="L439" class="{{ L439c }}">{{ L439 }}</text>
    <image class="{{ I439c }}" src="{{ I439 }}" />
    <text id="L440" class="{{ L440c }}">{{ L440 }}</text>
    <image class="{{ I440c }}" src="{{ I440 }}" />
    <text id="L441" class="{{ L441c }}">{{ L441 }}</text>
    <image class="{{ I441c }}" src="{{ I441 }}" />
    <text id="L442" class="{{ L442c }}">{{ L442 }}</text>
    <image class="{{ I442c }}" src="{{ I442 }}" />
    <text id="L443" class="{{ L443c }}">{{ L443 }}</text>
    <image class="{{ I443c }}" src="{{ I443 }}" />
    <text id="L444" class="{{ L444c }}">{{ L444 }}</text>
    <image class="{{ I444c }}" src="{{ I444 }}" />
    <text id="L445" class="{{ L445c }}">{{ L445 }}</text>
    <image class="{{ I445c }}" src="{{ I445 }}" />
    <text id="L446" class="{{ L446c }}">{{ L446 }}</text>
    <image class="{{ I446c }}" src="{{ I446 }}" />
    <text id="L447" class="{{ L447c }}">{{ L447 }}</text>
    <image class="{{ I447c }}" src="{{ I447 }}" />
    <text id="L448" class="{{ L448c }}">{{ L448 }}</text>
    <image class="{{ I448c }}" src="{{ I448 }}" />
    <text id="L449" class="{{ L449c }}">{{ L449 }}</text>
    <image class="{{ I449c }}" src="{{ I449 }}" />
    <text id="L450" class="{{ L450c }}">{{ L450 }}</text>
    <image class="{{ I450c }}" src="{{ I450 }}" />
    <text id="L451" class="{{ L451c }}">{{ L451 }}</text>
    <image class="{{ I451c }}" src="{{ I451 }}" />
    <text id="L452" class="{{ L452c }}">{{ L452 }}</text>
    <image class="{{ I452c }}" src="{{ I452 }}" />
    <text id="L453" class="{{ L453c }}">{{ L453 }}</text>
    <image class="{{ I453c }}" src="{{ I453 }}" />
    <text id="L454" class="{{ L454c }}">{{ L454 }}</text>
    <image class="{{ I454c }}" src="{{ I454 }}" />
    <text id="L455" class="{{ L455c }}">{{ L455 }}</text>
    <image class="{{ I455c }}" src="{{ I455 }}" />
    <text id="L456" class="{{ L456c }}">{{ L456 }}</text>
    <image class="{{ I456c }}" src="{{ I456 }}" />
    <text id="L457" class="{{ L457c }}">{{ L457 }}</text>
    <image class="{{ I457c }}" src="{{ I457 }}" />
    <text id="L458" class="{{ L458c }}">{{ L458 }}</text>
    <image class="{{ I458c }}" src="{{ I458 }}" />
    <text id="L459" class="{{ L459c }}">{{ L459 }}</text>
    <image class="{{ I459c }}" src="{{ I459 }}" />
    <text id="L460" class="{{ L460c }}">{{ L460 }}</text>
    <image class="{{ I460c }}" src="{{ I460 }}" />
    <text id="L461" class="{{ L461c }}">{{ L461 }}</text>
    <image class="{{ I461c }}" src="{{ I461 }}" />
    <text id="L462" class="{{ L462c }}">{{ L462 }}</text>
    <image class="{{ I462c }}" src="{{ I462 }}" />
    <text id="L463" class="{{ L463c }}">{{ L463 }}</text>
    <image class="{{ I463c }}" src="{{ I463 }}" />
    <text id="L464" class="{{ L464c }}">{{ L464 }}</text>
    <image class="{{ I464c }}" src="{{ I464 }}" />
    <text id="L465" class="{{ L465c }}">{{ L465 }}</text>
    <image class="{{ I465c }}" src="{{ I465 }}" />
    <text id="L466" class="{{ L466c }}">{{ L466 }}</text>
    <image class="{{ I466c }}" src="{{ I466 }}" />
    <text id="L467" class="{{ L467c }}">{{ L467 }}</text>
    <image class="{{ I467c }}" src="{{ I467 }}" />
    <text id="L468" class="{{ L468c }}">{{ L468 }}</text>
    <image class="{{ I468c }}" src="{{ I468 }}" />
    <text id="L469" class="{{ L469c }}">{{ L469 }}</text>
    <image class="{{ I469c }}" src="{{ I469 }}" />
    <text id="L470" class="{{ L470c }}">{{ L470 }}</text>
    <image class="{{ I470c }}" src="{{ I470 }}" />
    <text id="L471" class="{{ L471c }}">{{ L471 }}</text>
    <image class="{{ I471c }}" src="{{ I471 }}" />
    <text id="L472" class="{{ L472c }}">{{ L472 }}</text>
    <image class="{{ I472c }}" src="{{ I472 }}" />
    <text id="L473" class="{{ L473c }}">{{ L473 }}</text>
    <image class="{{ I473c }}" src="{{ I473 }}" />
    <text id="L474" class="{{ L474c }}">{{ L474 }}</text>
    <image class="{{ I474c }}" src="{{ I474 }}" />
    <text id="L475" class="{{ L475c }}">{{ L475 }}</text>
    <image class="{{ I475c }}" src="{{ I475 }}" />
    <text id="L476" class="{{ L476c }}">{{ L476 }}</text>
    <image class="{{ I476c }}" src="{{ I476 }}" />
    <text id="L477" class="{{ L477c }}">{{ L477 }}</text>
    <image class="{{ I477c }}" src="{{ I477 }}" />
    <text id="L478" class="{{ L478c }}">{{ L478 }}</text>
    <image class="{{ I478c }}" src="{{ I478 }}" />
    <text id="L479" class="{{ L479c }}">{{ L479 }}</text>
    <image class="{{ I479c }}" src="{{ I479 }}" />
    <text id="L480" class="{{ L480c }}">{{ L480 }}</text>
    <image class="{{ I480c }}" src="{{ I480 }}" />
    <text id="L481" class="{{ L481c }}">{{ L481 }}</text>
    <image class="{{ I481c }}" src="{{ I481 }}" />
    <text id="L482" class="{{ L482c }}">{{ L482 }}</text>
    <image class="{{ I482c }}" src="{{ I482 }}" />
    <text id="L483" class="{{ L483c }}">{{ L483 }}</text>
    <image class="{{ I483c }}" src="{{ I483 }}" />
    <text id="L484" class="{{ L484c }}">{{ L484 }}</text>
    <image class="{{ I484c }}" src="{{ I484 }}" />
    <text id="L485" class="{{ L485c }}">{{ L485 }}</text>
    <image class="{{ I485c }}" src="{{ I485 }}" />
    <text id="L486" class="{{ L486c }}">{{ L486 }}</text>
    <image class="{{ I486c }}" src="{{ I486 }}" />
    <text id="L487" class="{{ L487c }}">{{ L487 }}</text>
    <image class="{{ I487c }}" src="{{ I487 }}" />
    <text id="L488" class="{{ L488c }}">{{ L488 }}</text>
    <image class="{{ I488c }}" src="{{ I488 }}" />
    <text id="L489" class="{{ L489c }}">{{ L489 }}</text>
    <image class="{{ I489c }}" src="{{ I489 }}" />
    <text id="L490" class="{{ L490c }}">{{ L490 }}</text>
    <image class="{{ I490c }}" src="{{ I490 }}" />
    <text id="L491" class="{{ L491c }}">{{ L491 }}</text>
    <image class="{{ I491c }}" src="{{ I491 }}" />
    <text id="L492" class="{{ L492c }}">{{ L492 }}</text>
    <image class="{{ I492c }}" src="{{ I492 }}" />
    <text id="L493" class="{{ L493c }}">{{ L493 }}</text>
    <image class="{{ I493c }}" src="{{ I493 }}" />
    <text id="L494" class="{{ L494c }}">{{ L494 }}</text>
    <image class="{{ I494c }}" src="{{ I494 }}" />
    <text id="L495" class="{{ L495c }}">{{ L495 }}</text>
    <image class="{{ I495c }}" src="{{ I495 }}" />
    <text id="L496" class="{{ L496c }}">{{ L496 }}</text>
    <image class="{{ I496c }}" src="{{ I496 }}" />
    <text id="L497" class="{{ L497c }}">{{ L497 }}</text>
    <image class="{{ I497c }}" src="{{ I497 }}" />
    <text id="L498" class="{{ L498c }}">{{ L498 }}</text>
    <image class="{{ I498c }}" src="{{ I498 }}" />
    <text id="L499" class="{{ L499c }}">{{ L499 }}</text>
    <image class="{{ I499c }}" src="{{ I499 }}" />
    <text id="L500" class="{{ L500c }}">{{ L500 }}</text>
    <image class="{{ I500c }}" src="{{ I500 }}" />
    <text id="L501" class="{{ L501c }}">{{ L501 }}</text>
    <image class="{{ I501c }}" src="{{ I501 }}" />
    <text id="L502" class="{{ L502c }}">{{ L502 }}</text>
    <image class="{{ I502c }}" src="{{ I502 }}" />
    <text id="L503" class="{{ L503c }}">{{ L503 }}</text>
    <image class="{{ I503c }}" src="{{ I503 }}" />
    <text id="L504" class="{{ L504c }}">{{ L504 }}</text>
    <image class="{{ I504c }}" src="{{ I504 }}" />
    <text id="L505" class="{{ L505c }}">{{ L505 }}</text>
    <image class="{{ I505c }}" src="{{ I505 }}" />
    <text id="L506" class="{{ L506c }}">{{ L506 }}</text>
    <image class="{{ I506c }}" src="{{ I506 }}" />
    <text id="L507" class="{{ L507c }}">{{ L507 }}</text>
    <image class="{{ I507c }}" src="{{ I507 }}" />
    <text id="L508" class="{{ L508c }}">{{ L508 }}</text>
    <image class="{{ I508c }}" src="{{ I508 }}" />
    <text id="L509" class="{{ L509c }}">{{ L509 }}</text>
    <image class="{{ I509c }}" src="{{ I509 }}" />
    <text id="L510" class="{{ L510c }}">{{ L510 }}</text>
    <image class="{{ I510c }}" src="{{ I510 }}" />
    <text id="L511" class="{{ L511c }}">{{ L511 }}</text>
    <image class="{{ I511c }}" src="{{ I511 }}" />
    <text id="L512" class="{{ L512c }}">{{ L512 }}</text>
    <image class="{{ I512c }}" src="{{ I512 }}" />
    <text id="L513" class="{{ L513c }}">{{ L513 }}</text>
    <image class="{{ I513c }}" src="{{ I513 }}" />
    <text id="L514" class="{{ L514c }}">{{ L514 }}</text>
    <image class="{{ I514c }}" src="{{ I514 }}" />
    <text id="L515" class="{{ L515c }}">{{ L515 }}</text>
    <image class="{{ I515c }}" src="{{ I515 }}" />
    <text id="L516" class="{{ L516c }}">{{ L516 }}</text>
    <image class="{{ I516c }}" src="{{ I516 }}" />
    <text id="L517" class="{{ L517c }}">{{ L517 }}</text>
    <image class="{{ I517c }}" src="{{ I517 }}" />
    <text id="L518" class="{{ L518c }}">{{ L518 }}</text>
    <image class="{{ I518c }}" src="{{ I518 }}" />
    <text id="L519" class="{{ L519c }}">{{ L519 }}</text>
    <image class="{{ I519c }}" src="{{ I519 }}" />
    <text id="L520" class="{{ L520c }}">{{ L520 }}</text>
    <image class="{{ I520c }}" src="{{ I520 }}" />
    <text id="L521" class="{{ L521c }}">{{ L521 }}</text>
    <image class="{{ I521c }}" src="{{ I521 }}" />
    <text id="L522" class="{{ L522c }}">{{ L522 }}</text>
    <image class="{{ I522c }}" src="{{ I522 }}" />
    <text id="L523" class="{{ L523c }}">{{ L523 }}</text>
    <image class="{{ I523c }}" src="{{ I523 }}" />
    <text id="L524" class="{{ L524c }}">{{ L524 }}</text>
    <image class="{{ I524c }}" src="{{ I524 }}" />
    <text id="L525" class="{{ L525c }}">{{ L525 }}</text>
    <image class="{{ I525c }}" src="{{ I525 }}" />
    <text id="L526" class="{{ L526c }}">{{ L526 }}</text>
    <image class="{{ I526c }}" src="{{ I526 }}" />
    <text id="L527" class="{{ L527c }}">{{ L527 }}</text>
    <image class="{{ I527c }}" src="{{ I527 }}" />
    <text id="L528" class="{{ L528c }}">{{ L528 }}</text>
    <image class="{{ I528c }}" src="{{ I528 }}" />
    <text id="L529" class="{{ L529c }}">{{ L529 }}</text>
    <image class="{{ I529c }}" src="{{ I529 }}" />
    <text id="L530" class="{{ L530c }}">{{ L530 }}</text>
    <image class="{{ I530c }}" src="{{ I530 }}" />
    <text id="L531" class="{{ L531c }}">{{ L531 }}</text>
    <image class="{{ I531c }}" src="{{ I531 }}" />
    <text id="L532" class="{{ L532c }}">{{ L532 }}</text>
    <image class="{{ I532c }}" src="{{ I532 }}" />
    <text id="L533" class="{{ L533c }}">{{ L533 }}</text>
    <image class="{{ I533c }}" src="{{ I533 }}" />
    <text id="L534" class="{{ L534c }}">{{ L534 }}</text>
    <image class="{{ I534c }}" src="{{ I534 }}" />
    <text id="L535" class="{{ L535c }}">{{ L535 }}</text>
    <image class="{{ I535c }}" src="{{ I535 }}" />
    <text id="L536" class="{{ L536c }}">{{ L536 }}</text>
    <image class="{{ I536c }}" src="{{ I536 }}" />
    <text id="L537" class="{{ L537c }}">{{ L537 }}</text>
    <image class="{{ I537c }}" src="{{ I537 }}" />
    <text id="L538" class="{{ L538c }}">{{ L538 }}</text>
    <image class="{{ I538c }}" src="{{ I538 }}" />
    <text id="L539" class="{{ L539c }}">{{ L539 }}</text>
    <image class="{{ I539c }}" src="{{ I539 }}" />
    <text id="L540" class="{{ L540c }}">{{ L540 }}</text>
    <image class="{{ I540c }}" src="{{ I540 }}" />
    <text id="L541" class="{{ L541c }}">{{ L541 }}</text>
    <image class="{{ I541c }}" src="{{ I541 }}" />
    <text id="L542" class="{{ L542c }}">{{ L542 }}</text>
    <image class="{{ I542c }}" src="{{ I542 }}" />
    <text id="L543" class="{{ L543c }}">{{ L543 }}</text>
    <image class="{{ I543c }}" src="{{ I543 }}" />
    <text id="L544" class="{{ L544c }}">{{ L544 }}</text>
    <image class="{{ I544c }}" src="{{ I544 }}" />
    <text id="L545" class="{{ L545c }}">{{ L545 }}</text>
    <image class="{{ I545c }}" src="{{ I545 }}" />
    <text id="L546" class="{{ L546c }}">{{ L546 }}</text>
    <image class="{{ I546c }}" src="{{ I546 }}" />
    <text id="L547" class="{{ L547c }}">{{ L547 }}</text>
    <image class="{{ I547c }}" src="{{ I547 }}" />
    <text id="L548" class="{{ L548c }}">{{ L548 }}</text>
    <image class="{{ I548c }}" src="{{ I548 }}" />
    <text id="L549" class="{{ L549c }}">{{ L549 }}</text>
    <image class="{{ I549c }}" src="{{ I549 }}" />
    <text id="L550" class="{{ L550c }}">{{ L550 }}</text>
    <image class="{{ I550c }}" src="{{ I550 }}" />
    <text id="L551" class="{{ L551c }}">{{ L551 }}</text>
    <image class="{{ I551c }}" src="{{ I551 }}" />
    <text id="L552" class="{{ L552c }}">{{ L552 }}</text>
    <image class="{{ I552c }}" src="{{ I552 }}" />
    <text id="L553" class="{{ L553c }}">{{ L553 }}</text>
    <image class="{{ I553c }}" src="{{ I553 }}" />
    <text id="L554" class="{{ L554c }}">{{ L554 }}</text>
    <image class="{{ I554c }}" src="{{ I554 }}" />
    <text id="L555" class="{{ L555c }}">{{ L555 }}</text>
    <image class="{{ I555c }}" src="{{ I555 }}" />
    <text id="L556" class="{{ L556c }}">{{ L556 }}</text>
    <image class="{{ I556c }}" src="{{ I556 }}" />
    <text id="L557" class="{{ L557c }}">{{ L557 }}</text>
    <image class="{{ I557c }}" src="{{ I557 }}" />
    <text id="L558" class="{{ L558c }}">{{ L558 }}</text>
    <image class="{{ I558c }}" src="{{ I558 }}" />
    <text id="L559" class="{{ L559c }}">{{ L559 }}</text>
    <image class="{{ I559c }}" src="{{ I559 }}" />
    <text id="L560" class="{{ L560c }}">{{ L560 }}</text>
    <image class="{{ I560c }}" src="{{ I560 }}" />
    <text id="L561" class="{{ L561c }}">{{ L561 }}</text>
    <image class="{{ I561c }}" src="{{ I561 }}" />
    <text id="L562" class="{{ L562c }}">{{ L562 }}</text>
    <image class="{{ I562c }}" src="{{ I562 }}" />
    <text id="L563" class="{{ L563c }}">{{ L563 }}</text>
    <image class="{{ I563c }}" src="{{ I563 }}" />
    <text id="L564" class="{{ L564c }}">{{ L564 }}</text>
    <image class="{{ I564c }}" src="{{ I564 }}" />
    <text id="L565" class="{{ L565c }}">{{ L565 }}</text>
    <image class="{{ I565c }}" src="{{ I565 }}" />
    <text id="L566" class="{{ L566c }}">{{ L566 }}</text>
    <image class="{{ I566c }}" src="{{ I566 }}" />
    <text id="L567" class="{{ L567c }}">{{ L567 }}</text>
    <image class="{{ I567c }}" src="{{ I567 }}" />
    <text id="L568" class="{{ L568c }}">{{ L568 }}</text>
    <image class="{{ I568c }}" src="{{ I568 }}" />
    <text id="L569" class="{{ L569c }}">{{ L569 }}</text>
    <image class="{{ I569c }}" src="{{ I569 }}" />
    <text id="L570" class="{{ L570c }}">{{ L570 }}</text>
    <image class="{{ I570c }}" src="{{ I570 }}" />
    <text id="L571" class="{{ L571c }}">{{ L571 }}</text>
    <image class="{{ I571c }}" src="{{ I571 }}" />
    <text id="L572" class="{{ L572c }}">{{ L572 }}</text>
    <image class="{{ I572c }}" src="{{ I572 }}" />
    <text id="L573" class="{{ L573c }}">{{ L573 }}</text>
    <image class="{{ I573c }}" src="{{ I573 }}" />
    <text id="L574" class="{{ L574c }}">{{ L574 }}</text>
    <image class="{{ I574c }}" src="{{ I574 }}" />
    <text id="L575" class="{{ L575c }}">{{ L575 }}</text>
    <image class="{{ I575c }}" src="{{ I575 }}" />
    <text id="L576" class="{{ L576c }}">{{ L576 }}</text>
    <image class="{{ I576c }}" src="{{ I576 }}" />
    <text id="L577" class="{{ L577c }}">{{ L577 }}</text>
    <image class="{{ I577c }}" src="{{ I577 }}" />
    <text id="L578" class="{{ L578c }}">{{ L578 }}</text>
    <image class="{{ I578c }}" src="{{ I578 }}" />
    <text id="L579" class="{{ L579c }}">{{ L579 }}</text>
    <image class="{{ I579c }}" src="{{ I579 }}" />
    <text id="L580" class="{{ L580c }}">{{ L580 }}</text>
    <image class="{{ I580c }}" src="{{ I580 }}" />
    <text id="L581" class="{{ L581c }}">{{ L581 }}</text>
    <image class="{{ I581c }}" src="{{ I581 }}" />
    <text id="L582" class="{{ L582c }}">{{ L582 }}</text>
    <image class="{{ I582c }}" src="{{ I582 }}" />
    <text id="L583" class="{{ L583c }}">{{ L583 }}</text>
    <image class="{{ I583c }}" src="{{ I583 }}" />
    <text id="L584" class="{{ L584c }}">{{ L584 }}</text>
    <image class="{{ I584c }}" src="{{ I584 }}" />
    <text id="L585" class="{{ L585c }}">{{ L585 }}</text>
    <image class="{{ I585c }}" src="{{ I585 }}" />
    <text id="L586" class="{{ L586c }}">{{ L586 }}</text>
    <image class="{{ I586c }}" src="{{ I586 }}" />
    <text id="L587" class="{{ L587c }}">{{ L587 }}</text>
    <image class="{{ I587c }}" src="{{ I587 }}" />
    <text id="L588" class="{{ L588c }}">{{ L588 }}</text>
    <image class="{{ I588c }}" src="{{ I588 }}" />
    <text id="L589" class="{{ L589c }}">{{ L589 }}</text>
    <image class="{{ I589c }}" src="{{ I589 }}" />
    <text id="L590" class="{{ L590c }}">{{ L590 }}</text>
    <image class="{{ I590c }}" src="{{ I590 }}" />
    <text id="L591" class="{{ L591c }}">{{ L591 }}</text>
    <image class="{{ I591c }}" src="{{ I591 }}" />
    <text id="L592" class="{{ L592c }}">{{ L592 }}</text>
    <image class="{{ I592c }}" src="{{ I592 }}" />
    <text id="L593" class="{{ L593c }}">{{ L593 }}</text>
    <image class="{{ I593c }}" src="{{ I593 }}" />
    <text id="L594" class="{{ L594c }}">{{ L594 }}</text>
    <image class="{{ I594c }}" src="{{ I594 }}" />
    <text id="L595" class="{{ L595c }}">{{ L595 }}</text>
    <image class="{{ I595c }}" src="{{ I595 }}" />
    <text id="L596" class="{{ L596c }}">{{ L596 }}</text>
    <image class="{{ I596c }}" src="{{ I596 }}" />
    <text id="L597" class="{{ L597c }}">{{ L597 }}</text>
    <image class="{{ I597c }}" src="{{ I597 }}" />
    <text id="L598" class="{{ L598c }}">{{ L598 }}</text>
    <image class="{{ I598c }}" src="{{ I598 }}" />
    <text id="L599" class="{{ L599c }}">{{ L599 }}</text>
    <image class="{{ I599c }}" src="{{ I599 }}" />
    <text class="hint">{{ hint }}</text>
    </scroll-view>
    <text class="pin">{{ pinText }}</text>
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
  white-space: pre-wrap;
  color: #40FF5E;
  font-size: 16px;
  line-height: 20px;
  width: 436px;
  margin-bottom: 8px;
}
.sep {
  color: #000000;
  background-color: #40FF5E;
  font-size: 19px;
  line-height: 26px;
  font-weight: bold;
  width: 436px;
  margin-top: 10px;
}
.h1 {
  color: #B8FFC4;
  font-size: 22px;
  line-height: 28px;
  font-weight: bold;
  width: 436px;
}
.h2 {
  color: #B8FFC4;
  font-size: 19px;
  line-height: 24px;
  font-weight: bold;
  width: 436px;
}
.bold {
  color: #B8FFC4;
  font-size: 16px;
  line-height: 20px;
  font-weight: bold;
  width: 436px;
}
.li {
  color: #40FF5E;
  font-size: 16px;
  line-height: 20px;
  width: 420px;
  margin-left: 16px;
}
.blank {
  font-size: 8px;
  line-height: 10px;
  width: 436px;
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
.pin {
  position: fixed;
  top: 4px;
  right: 6px;
  color: #B8FFC4;
  font-size: 14px;
  line-height: 18px;
  text-shadow: -1px 0 0 #000000, 1px 0 0 #000000, 0 -1px 0 #000000, 0 1px 0 #000000;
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
  white-space: pre-wrap;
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
