// Canlı yarışma oyuncu sayfası (tarayıcıda açılır, 15 dil gömülü).
// Kaynak: tool/yarisma/page.html + i18n.json → python3 tool/yarisma/build_page.py

const liveRacePage = r'''<!DOCTYPE html>
<html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=1">
<title>Netice Sınav · Yarışma</title>
<style>
*{box-sizing:border-box;-webkit-tap-highlight-color:transparent}
body{margin:0;font-family:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;background:#07131F;color:#EAF2F8;min-height:100vh}
.top{display:flex;align-items:center;gap:10px;padding:12px 16px;background:#0B1C2C;border-bottom:1px solid #16314A}
.logo{width:30px;height:30px;border-radius:9px;background:linear-gradient(135deg,#10B981,#047857);display:flex;align-items:center;justify-content:center;font-weight:900;color:#fff}
.top b{font-size:15px}.top .me{margin-inline-start:auto;font-weight:800;font-size:14px;color:#A7F3D0}
main{max-width:560px;margin:0 auto;padding:18px 16px 40px}
.card{background:#0F2236;border:1px solid #1C3A57;border-radius:22px;padding:18px;margin-bottom:14px}
h1{font-size:24px;margin:4px 0 14px}h2{font-size:19px;margin:0 0 10px}
label{display:block;font-weight:700;font-size:13px;color:#9FB7CC;margin:12px 0 6px}
input{width:100%;font-size:20px;padding:14px;border-radius:14px;border:2px solid #23476A;background:#07131F;color:#fff;outline:none}
input:focus{border-color:#10B981}
.btn{width:100%;border:0;border-radius:16px;padding:16px;font-size:18px;font-weight:800;background:#059669;color:#fff;margin-top:16px;cursor:pointer}
.btn:disabled{opacity:.5}
.err{color:#FCA5A5;font-weight:700;margin-top:10px;min-height:20px}
.avs{display:grid;grid-template-columns:repeat(8,1fr);gap:6px}
.av{font-size:24px;padding:6px 0;border-radius:12px;border:2px solid transparent;background:#132B43;text-align:center;cursor:pointer}
.av.on{border-color:#10B981;background:#0B3B2E}
.center{text-align:center}.big{font-size:56px;margin:6px 0}
.muted{color:#9FB7CC}.chips{display:flex;flex-wrap:wrap;gap:6px;justify-content:center;margin-top:12px}
.chip{background:#132B43;border-radius:99px;padding:6px 12px;font-weight:700;font-size:14px}
.bar{height:10px;border-radius:99px;background:#132B43;overflow:hidden;margin:10px 0 14px}.bar i{display:block;height:100%;background:#10B981;transition:width .25s linear}
.qtext{font-size:19px;font-weight:700;line-height:1.45;white-space:pre-wrap}
.opts{display:grid;gap:10px;margin-top:14px}
.opt{display:flex;align-items:center;gap:12px;border:0;border-radius:16px;padding:16px;font-size:17px;font-weight:700;color:#fff;text-align:start;cursor:pointer;min-height:62px}
.opt .k{width:34px;height:34px;flex:none;border-radius:10px;background:rgba(255,255,255,.22);display:flex;align-items:center;justify-content:center;font-weight:900}
.o0{background:#2563EB}.o1{background:#D97706}.o2{background:#7C3AED}.o3{background:#DB2777}.o4{background:#0E7490}
.opt.dim{opacity:.35}.opt.ok{background:#059669;outline:4px solid #A7F3D0}.opt.bad{outline:4px solid #FCA5A5}
.res{border-radius:22px;padding:26px 18px;text-align:center;font-weight:900;color:#fff}
.res.g{background:linear-gradient(135deg,#059669,#047857)}.res.r{background:linear-gradient(135deg,#B91C1C,#7F1D1D)}.res.n{background:#1C3A57}
.res .t{font-size:30px}.res .p{font-size:20px;margin-top:6px;opacity:.95}
.row{display:flex;align-items:center;gap:10px;padding:10px 4px;border-bottom:1px solid #1C3A57;font-weight:700}
.row:last-child{border:0}.row .n{width:26px;color:#9FB7CC}.row .s{margin-inline-start:auto;color:#A7F3D0}
.rv{border-top:1px solid #1C3A57;padding-top:12px;margin-top:12px}
.rv .o{padding:8px 10px;border-radius:10px;margin-top:6px;background:#132B43}
.rv .o.ok{background:#065F46;color:#fff}.rv .o.me{outline:2px solid #FCA5A5}
.exp{margin-top:8px;color:#C9D8E5;font-size:14px;line-height:1.5}
a.app{display:block;text-align:center;color:#6EE7B7;font-weight:800;margin-top:18px}
</style></head><body>
<div class="top"><div class="logo">N</div><b>Netice Sınav</b><span class="me" id="me"></span></div>
<main id="app"></main>
<script>
var I18N={"tr":{"join":"Yarışmaya katıl","pin":"Oyun PIN'i","nick":"Takma adın","go":"Katıl","avatar":"Simgeni seç","wait":"Hazırsın! Yarışmanın başlaması bekleniyor…","joined":"{n} kişi katıldı","q":"Soru {i}/{n}","sent":"Cevabın alındı. Diğerleri bekleniyor…","correct":"Doğru!","wrong":"Yanlış","timeup":"Süre doldu","pts":"puan","rank":"{r}. sıradasın","board":"Sıralama","final":"Yarışma bitti","review":"Yanlışlarını gözden geçir","yours":"Senin cevabın","right":"Doğru cevap","allright":"Hepsi doğru, harika!","e_pin":"PIN yanlış","e_name":"Takma adını yaz","e_taken":"Bu ad alınmış, başka bir ad dene","e_full":"Yarışma dolu","e_started":"Yarışma başladı, bir sonrakine katılabilirsin","e_wait":"Çok deneme yapıldı, biraz bekle","e_net":"Bağlantı koptu, yeniden deneniyor…","app":"Netice Sınav ile çalışmaya devam et","streak":"{s} doğru üst üste","blank":"Boş"},"en":{"join":"Join the quiz","pin":"Game PIN","nick":"Your nickname","go":"Join","avatar":"Pick your icon","wait":"You're in! Waiting for the quiz to start…","joined":"{n} players joined","q":"Question {i}/{n}","sent":"Answer received. Waiting for the others…","correct":"Correct!","wrong":"Wrong","timeup":"Time's up","pts":"points","rank":"You're #{r}","board":"Leaderboard","final":"Quiz over","review":"Review your mistakes","yours":"Your answer","right":"Correct answer","allright":"All correct, great job!","e_pin":"Wrong PIN","e_name":"Type a nickname","e_taken":"That name is taken, try another","e_full":"The quiz is full","e_started":"The quiz has started, join the next one","e_wait":"Too many tries, please wait","e_net":"Connection lost, retrying…","app":"Keep studying with Netice Sınav","streak":"{s} in a row","blank":"Blank"},"de":{"join":"Am Quiz teilnehmen","pin":"Spiel-PIN","nick":"Dein Spitzname","go":"Beitreten","avatar":"Wähle dein Symbol","wait":"Du bist dabei! Warte auf den Start…","joined":"{n} Spieler dabei","q":"Frage {i}/{n}","sent":"Antwort erhalten. Warte auf die anderen…","correct":"Richtig!","wrong":"Falsch","timeup":"Zeit abgelaufen","pts":"Punkte","rank":"Du bist auf Platz {r}","board":"Rangliste","final":"Quiz beendet","review":"Fehler ansehen","yours":"Deine Antwort","right":"Richtige Antwort","allright":"Alles richtig, super!","e_pin":"Falsche PIN","e_name":"Gib einen Spitznamen ein","e_taken":"Name vergeben, versuch einen anderen","e_full":"Das Quiz ist voll","e_started":"Das Quiz läuft schon, mach beim nächsten mit","e_wait":"Zu viele Versuche, bitte warten","e_net":"Verbindung unterbrochen, neuer Versuch…","app":"Weiterlernen mit Netice Sınav","streak":"{s} in Folge","blank":"Leer"},"fr":{"join":"Rejoindre le quiz","pin":"PIN du jeu","nick":"Ton pseudo","go":"Rejoindre","avatar":"Choisis ton icône","wait":"C'est bon ! En attente du départ…","joined":"{n} joueurs","q":"Question {i}/{n}","sent":"Réponse reçue. On attend les autres…","correct":"Correct !","wrong":"Faux","timeup":"Temps écoulé","pts":"points","rank":"Tu es {r}e","board":"Classement","final":"Quiz terminé","review":"Revoir tes erreurs","yours":"Ta réponse","right":"Bonne réponse","allright":"Tout juste, bravo !","e_pin":"PIN incorrect","e_name":"Écris un pseudo","e_taken":"Pseudo déjà pris, essaie un autre","e_full":"Le quiz est complet","e_started":"Le quiz a commencé, rejoins le prochain","e_wait":"Trop d'essais, patiente un peu","e_net":"Connexion perdue, nouvel essai…","app":"Continue à réviser avec Netice Sınav","streak":"{s} d'affilée","blank":"Vide"},"es":{"join":"Únete al concurso","pin":"PIN del juego","nick":"Tu apodo","go":"Unirse","avatar":"Elige tu icono","wait":"¡Listo! Esperando a que empiece…","joined":"{n} jugadores","q":"Pregunta {i}/{n}","sent":"Respuesta recibida. Esperando a los demás…","correct":"¡Correcto!","wrong":"Incorrecto","timeup":"Se acabó el tiempo","pts":"puntos","rank":"Vas {r}.º","board":"Clasificación","final":"Concurso terminado","review":"Repasa tus errores","yours":"Tu respuesta","right":"Respuesta correcta","allright":"¡Todo correcto, genial!","e_pin":"PIN incorrecto","e_name":"Escribe un apodo","e_taken":"Ese apodo ya existe, prueba otro","e_full":"El concurso está lleno","e_started":"Ya empezó, únete al siguiente","e_wait":"Demasiados intentos, espera un poco","e_net":"Conexión perdida, reintentando…","app":"Sigue estudiando con Netice Sınav","streak":"{s} seguidas","blank":"En blanco"},"it":{"join":"Partecipa al quiz","pin":"PIN del gioco","nick":"Il tuo nickname","go":"Entra","avatar":"Scegli la tua icona","wait":"Ci sei! In attesa dell'inizio…","joined":"{n} giocatori","q":"Domanda {i}/{n}","sent":"Risposta ricevuta. In attesa degli altri…","correct":"Giusto!","wrong":"Sbagliato","timeup":"Tempo scaduto","pts":"punti","rank":"Sei {r}°","board":"Classifica","final":"Quiz finito","review":"Rivedi gli errori","yours":"La tua risposta","right":"Risposta giusta","allright":"Tutto giusto, ottimo!","e_pin":"PIN errato","e_name":"Scrivi un nickname","e_taken":"Nome già usato, provane un altro","e_full":"Il quiz è pieno","e_started":"Il quiz è iniziato, partecipa al prossimo","e_wait":"Troppi tentativi, attendi","e_net":"Connessione persa, nuovo tentativo…","app":"Continua a studiare con Netice Sınav","streak":"{s} di fila","blank":"Vuota"},"ru":{"join":"Присоединиться к викторине","pin":"PIN игры","nick":"Твой ник","go":"Войти","avatar":"Выбери значок","wait":"Ты в игре! Ждём начала…","joined":"Участников: {n}","q":"Вопрос {i}/{n}","sent":"Ответ принят. Ждём остальных…","correct":"Верно!","wrong":"Неверно","timeup":"Время вышло","pts":"очков","rank":"Ты на {r}-м месте","board":"Таблица","final":"Викторина окончена","review":"Разбор ошибок","yours":"Твой ответ","right":"Правильный ответ","allright":"Всё верно, отлично!","e_pin":"Неверный PIN","e_name":"Введи ник","e_taken":"Ник занят, попробуй другой","e_full":"Мест нет","e_started":"Игра уже идёт, присоединяйся к следующей","e_wait":"Слишком много попыток, подожди","e_net":"Связь потеряна, повтор…","app":"Продолжай учиться с Netice Sınav","streak":"{s} подряд","blank":"Пусто"},"ar":{"join":"انضم إلى المسابقة","pin":"رمز اللعبة","nick":"اسمك المستعار","go":"انضم","avatar":"اختر رمزك","wait":"أنت جاهز! بانتظار بدء المسابقة…","joined":"انضم {n} لاعبين","q":"السؤال {i}/{n}","sent":"تم استلام إجابتك. بانتظار الآخرين…","correct":"صحيح!","wrong":"خطأ","timeup":"انتهى الوقت","pts":"نقطة","rank":"ترتيبك {r}","board":"الترتيب","final":"انتهت المسابقة","review":"راجع أخطاءك","yours":"إجابتك","right":"الإجابة الصحيحة","allright":"كلها صحيحة، رائع!","e_pin":"رمز خاطئ","e_name":"اكتب اسمًا مستعارًا","e_taken":"الاسم مستخدم، جرّب غيره","e_full":"المسابقة ممتلئة","e_started":"بدأت المسابقة، انضم إلى التالية","e_wait":"محاولات كثيرة، انتظر قليلًا","e_net":"انقطع الاتصال، إعادة المحاولة…","app":"تابع الدراسة مع Netice Sınav","streak":"{s} متتالية","blank":"فارغ"},"az":{"join":"Yarışmaya qoşul","pin":"Oyun PIN-i","nick":"Ləqəbin","go":"Qoşul","avatar":"Simvolunu seç","wait":"Hazırsan! Yarışmanın başlaması gözlənilir…","joined":"{n} nəfər qoşuldu","q":"Sual {i}/{n}","sent":"Cavabın alındı. Digərləri gözlənilir…","correct":"Doğru!","wrong":"Səhv","timeup":"Vaxt bitdi","pts":"xal","rank":"{r}. yerdəsən","board":"Sıralama","final":"Yarışma bitdi","review":"Səhvlərinə bax","yours":"Sənin cavabın","right":"Doğru cavab","allright":"Hamısı doğru, əla!","e_pin":"PIN səhvdir","e_name":"Ləqəb yaz","e_taken":"Bu ad tutulub, başqasını yoxla","e_full":"Yarışma doludur","e_started":"Yarışma başlayıb, növbətisinə qoşul","e_wait":"Çox cəhd edildi, bir az gözlə","e_net":"Bağlantı kəsildi, yenidən cəhd…","app":"Netice Sınav ilə oxumağa davam et","streak":"{s} ardıcıl doğru","blank":"Boş"},"zh":{"join":"加入竞赛","pin":"游戏 PIN","nick":"你的昵称","go":"加入","avatar":"选择你的图标","wait":"已加入！等待竞赛开始…","joined":"已有 {n} 人加入","q":"第 {i}/{n} 题","sent":"已收到答案，等待其他人…","correct":"答对了！","wrong":"答错了","timeup":"时间到","pts":"分","rank":"你排第 {r} 名","board":"排行榜","final":"竞赛结束","review":"查看错题","yours":"你的答案","right":"正确答案","allright":"全部答对，太棒了！","e_pin":"PIN 错误","e_name":"请输入昵称","e_taken":"昵称已被使用，换一个吧","e_full":"竞赛人数已满","e_started":"竞赛已开始，请参加下一场","e_wait":"尝试次数过多，请稍候","e_net":"连接中断，正在重试…","app":"继续用 Netice Sınav 学习","streak":"连对 {s} 题","blank":"未答"},"ja":{"join":"クイズに参加","pin":"ゲーム PIN","nick":"ニックネーム","go":"参加する","avatar":"アイコンを選ぶ","wait":"参加しました！開始を待っています…","joined":"{n} 人が参加","q":"問題 {i}/{n}","sent":"回答を受け付けました。他の人を待っています…","correct":"正解！","wrong":"不正解","timeup":"時間切れ","pts":"点","rank":"現在 {r} 位","board":"ランキング","final":"クイズ終了","review":"間違えた問題を見直す","yours":"あなたの回答","right":"正解","allright":"全問正解、すばらしい！","e_pin":"PIN が違います","e_name":"ニックネームを入力","e_taken":"その名前は使われています","e_full":"満員です","e_started":"始まっています。次の回に参加してください","e_wait":"試行回数が多すぎます。少し待ってください","e_net":"接続が切れました。再試行中…","app":"Netice Sınav で勉強を続けよう","streak":"{s} 問連続正解","blank":"無回答"},"pt":{"join":"Entrar no quiz","pin":"PIN do jogo","nick":"Seu apelido","go":"Entrar","avatar":"Escolha seu ícone","wait":"Pronto! Aguardando o início…","joined":"{n} jogadores","q":"Pergunta {i}/{n}","sent":"Resposta recebida. Aguardando os outros…","correct":"Certo!","wrong":"Errado","timeup":"Tempo esgotado","pts":"pontos","rank":"Você está em {r}º","board":"Classificação","final":"Quiz encerrado","review":"Reveja seus erros","yours":"Sua resposta","right":"Resposta certa","allright":"Tudo certo, parabéns!","e_pin":"PIN incorreto","e_name":"Digite um apelido","e_taken":"Apelido em uso, tente outro","e_full":"O quiz está cheio","e_started":"O quiz já começou, entre no próximo","e_wait":"Muitas tentativas, aguarde","e_net":"Conexão perdida, tentando de novo…","app":"Continue estudando com o Netice Sınav","streak":"{s} seguidas","blank":"Em branco"},"hi":{"join":"क्विज़ में शामिल हों","pin":"गेम PIN","nick":"आपका उपनाम","go":"शामिल हों","avatar":"अपना आइकन चुनें","wait":"आप जुड़ गए! शुरू होने की प्रतीक्षा…","joined":"{n} खिलाड़ी जुड़े","q":"प्रश्न {i}/{n}","sent":"उत्तर मिल गया। बाकी की प्रतीक्षा…","correct":"सही!","wrong":"गलत","timeup":"समय समाप्त","pts":"अंक","rank":"आप {r} स्थान पर हैं","board":"लीडरबोर्ड","final":"क्विज़ समाप्त","review":"अपनी गलतियाँ देखें","yours":"आपका उत्तर","right":"सही उत्तर","allright":"सब सही, शानदार!","e_pin":"गलत PIN","e_name":"उपनाम लिखें","e_taken":"यह नाम लिया जा चुका है","e_full":"क्विज़ भर गया","e_started":"क्विज़ शुरू हो गया, अगले में जुड़ें","e_wait":"बहुत प्रयास, थोड़ा रुकें","e_net":"कनेक्शन टूटा, फिर से कोशिश…","app":"Netice Sınav के साथ पढ़ाई जारी रखें","streak":"लगातार {s} सही","blank":"खाली"},"id":{"join":"Ikut kuis","pin":"PIN permainan","nick":"Nama panggilanmu","go":"Gabung","avatar":"Pilih ikonmu","wait":"Kamu sudah masuk! Menunggu kuis dimulai…","joined":"{n} pemain bergabung","q":"Soal {i}/{n}","sent":"Jawaban diterima. Menunggu yang lain…","correct":"Benar!","wrong":"Salah","timeup":"Waktu habis","pts":"poin","rank":"Kamu peringkat {r}","board":"Peringkat","final":"Kuis selesai","review":"Tinjau kesalahanmu","yours":"Jawabanmu","right":"Jawaban benar","allright":"Semua benar, hebat!","e_pin":"PIN salah","e_name":"Tulis nama panggilan","e_taken":"Nama sudah dipakai, coba yang lain","e_full":"Kuis penuh","e_started":"Kuis sudah mulai, ikut berikutnya","e_wait":"Terlalu banyak percobaan, tunggu sebentar","e_net":"Koneksi terputus, mencoba lagi…","app":"Terus belajar dengan Netice Sınav","streak":"{s} berturut-turut","blank":"Kosong"},"ko":{"join":"퀴즈 참가","pin":"게임 PIN","nick":"닉네임","go":"참가","avatar":"아이콘 선택","wait":"참가 완료! 시작을 기다리는 중…","joined":"{n}명 참가","q":"문제 {i}/{n}","sent":"답을 받았어요. 다른 사람을 기다리는 중…","correct":"정답!","wrong":"오답","timeup":"시간 종료","pts":"점","rank":"현재 {r}위","board":"순위","final":"퀴즈 종료","review":"틀린 문제 다시 보기","yours":"내 답","right":"정답","allright":"모두 정답, 훌륭해요!","e_pin":"PIN이 틀렸어요","e_name":"닉네임을 입력하세요","e_taken":"이미 있는 이름이에요","e_full":"정원이 찼어요","e_started":"이미 시작했어요. 다음 판에 참가하세요","e_wait":"시도가 너무 많아요. 잠시 기다려 주세요","e_net":"연결이 끊겼어요. 다시 시도 중…","app":"Netice Sınav로 계속 공부하세요","streak":"{s}연속 정답","blank":"무응답"}};
var L=(navigator.language||'tr').slice(0,2);if(!I18N[L])L='en';if((navigator.language||'').slice(0,2)==='tr')L='tr';
if(L==='ar')document.documentElement.dir='rtl';document.documentElement.lang=L;
function t(k,a){var s=(I18N[L]&&I18N[L][k])||I18N.en[k]||k;if(a)for(var x in a)s=s.split('{'+x+'}').join(a[x]);return s}
function esc(s){return String(s==null?'':s).replace(/[&<>"']/g,function(c){return{'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]})}
var AV=['🦊','🐼','🐯','🦁','🐸','🐵','🐧','🦉','🐙','🦄','🐝','🐢','🐬','🦋','🐨','🐰','🐻','🐲','🚀','⚡','🌟','🍀','🎯','🔥'];
var q=new URLSearchParams(location.search);var PIN=(q.get('p')||'').replace(/\D/g,'');
var TOK=localStorage.getItem('nsy_'+PIN)||'';var av=AV[Math.floor(Math.random()*AV.length)];
var S=null,lastKey='',timer=null,leftAt=0,fails=0,sending=false;
var app=document.getElementById('app');
function api(path,body){return fetch(path,body?{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(body)}:{}).then(function(r){return r.json()})}
function joinView(err){
 var h='<div class="card"><h1>'+t('join')+'</h1>';
 h+='<label>'+t('pin')+'</label><input id="pin" inputmode="numeric" maxlength="6" value="'+esc(PIN)+'">';
 h+='<label>'+t('nick')+'</label><input id="nick" maxlength="18" autocomplete="nickname" value="'+esc(localStorage.getItem('nsy_nick')||'')+'">';
 h+='<label>'+t('avatar')+'</label><div class="avs">';
 AV.forEach(function(a){h+='<div class="av'+(a===av?' on':'')+'" data-a="'+a+'">'+a+'</div>'});
 h+='</div><button class="btn" id="go">'+t('go')+'</button><div class="err" id="err">'+(err?esc(t('e_'+err)):'')+'</div></div>';
 app.innerHTML=h;
 Array.prototype.forEach.call(document.querySelectorAll('.av'),function(e){e.onclick=function(){av=e.dataset.a;Array.prototype.forEach.call(document.querySelectorAll('.av'),function(x){x.classList.toggle('on',x===e)})}});
 document.getElementById('go').onclick=function(){
  var pin=document.getElementById('pin').value.replace(/\D/g,''),nick=document.getElementById('nick').value.trim();
  if(!nick){document.getElementById('err').textContent=t('e_name');return}
  this.disabled=true;
  api('/api/join',{pin:pin,nick:nick,av:av}).then(function(r){
   if(!r.ok){joinView(r.error);return}
   PIN=pin;TOK=r.t;localStorage.setItem('nsy_'+PIN,TOK);localStorage.setItem('nsy_nick',nick);poll();
  }).catch(function(){joinView('net')});
 };
}
function key(s){return s.phase+':'+s.i+':'+(s.mine?1:0)}
function render(s){
 document.getElementById('me').textContent=s.me.av+' '+s.me.nick+' · '+s.me.score;
 var k=key(s);if(k===lastKey&&s.phase!=='lobby')return;lastKey=k;var h='';
 if(s.phase==='lobby'){
  h='<div class="card center"><div class="big">'+esc(s.me.av)+'</div><h2>'+esc(s.me.nick)+'</h2><p class="muted">'+t('wait')+'</p><p><b>'+esc(s.title)+'</b></p><p class="muted">'+t('joined',{n:s.players})+'</p><div class="chips">';
  (s.lobby||[]).forEach(function(p){h+='<span class="chip">'+esc(p.av)+' '+esc(p.nick)+'</span>'});
  h+='</div></div>';
 }else if(s.phase==='question'&&!s.mine){
  h='<div class="card"><div class="muted"><b>'+t('q',{i:s.i+1,n:s.n})+'</b></div><div class="bar"><i id="tb" style="width:100%"></i></div><div class="qtext" dir="auto">'+esc(s.q.text)+'</div><div class="opts">';
  s.q.opts.forEach(function(o,j){h+='<button class="opt o'+j+'" data-c="'+j+'"><span class="k">'+'ABCDE'[j]+'</span><span dir="auto">'+esc(o)+'</span></button>'});
  h+='</div></div>';
 }else if(s.phase==='question'){
  h='<div class="card center"><div class="big">⏳</div><h2>'+t('sent')+'</h2><div class="bar"><i id="tb" style="width:100%"></i></div></div>';
 }else if(s.phase==='reveal'||s.phase==='board'){
  var ok=s.mine&&s.mine.pts>0;var cls=!s.mine?'n':ok?'g':'r';
  h='<div class="res '+cls+'"><div class="t">'+(!s.mine?t('timeup'):ok?t('correct'):t('wrong'))+'</div><div class="p">+'+(s.mine?s.mine.pts:0)+' '+t('pts')+'</div>';
  if(ok&&s.me.streak>1)h+='<div class="p">🔥 '+t('streak',{s:s.me.streak})+'</div>';
  h+='<div class="p">'+t('rank',{r:s.me.rank})+'</div></div>';
  if(s.q){h+='<div class="card"><div class="qtext" dir="auto">'+esc(s.q.text)+'</div><div class="opts">';
   s.q.opts.forEach(function(o,j){var c='opt o'+j+(j===s.answer?' ok':' dim')+(s.mine&&s.mine.c===j&&j!==s.answer?' bad':'');h+='<div class="'+c+'"><span class="k">'+'ABCDE'[j]+'</span><span dir="auto">'+esc(o)+'</span></div>'});
   h+='</div></div>'}
  if(s.top){h+='<div class="card"><h2>'+t('board')+'</h2>';s.top.forEach(function(p,j){h+='<div class="row"><span class="n">'+(j+1)+'</span>'+esc(p.av)+' '+esc(p.nick)+'<span class="s">'+p.score+'</span></div>'});h+='</div>'}
 }else if(s.phase==='podium'){
  h='<div class="res g"><div class="t">'+t('final')+'</div><div class="big">'+(s.me.rank===1?'🏆':s.me.rank===2?'🥈':s.me.rank===3?'🥉':'🎉')+'</div><div class="p">'+t('rank',{r:s.me.rank})+' · '+s.me.score+' '+t('pts')+'</div><div class="p">✔ '+s.correct+'/'+s.n+'</div></div>';
  h+='<div class="card"><h2>'+t('board')+'</h2>';(s.top||[]).forEach(function(p,j){h+='<div class="row"><span class="n">'+(j+1)+'</span>'+esc(p.av)+' '+esc(p.nick)+'<span class="s">'+p.score+'</span></div>'});h+='</div>';
  h+='<div class="card"><h2>'+t('review')+'</h2>';
  if(!s.review||!s.review.length)h+='<p>'+t('allright')+'</p>';
  (s.review||[]).forEach(function(r){h+='<div class="rv"><b>'+r.i+'.</b> <span class="qtext" dir="auto" style="font-size:16px">'+esc(r.text)+'</span>';
   r.opts.forEach(function(o,j){h+='<div dir="auto" class="o'+(j===r.answer?' ok':'')+(j===r.mine&&j!==r.answer?' me':'')+'">'+'ABCDE'[j]+') '+esc(o)+(j===r.answer?' ✓':'')+(j===r.mine&&j!==r.answer?' · '+t('yours'):'')+'</div>'});
   if(r.mine==null)h+='<div class="exp">'+t('yours')+': '+t('blank')+'</div>';
   if(r.exp)h+='<div class="exp" dir="auto">'+esc(r.exp)+'</div>';h+='</div>'});
  h+='</div><a class="app" href="https://www.neticeoptik.com/sinav" target="_blank" rel="noopener">'+t('app')+' →</a>';
 }
 app.innerHTML=h;
 Array.prototype.forEach.call(document.querySelectorAll('button.opt'),function(b){b.onclick=function(){
  if(sending)return;sending=true;var c=+b.dataset.c;
  Array.prototype.forEach.call(document.querySelectorAll('button.opt'),function(x){if(x!==b)x.classList.add('dim')});
  api('/api/answer',{t:TOK,c:c}).then(function(){sending=false;poll()}).catch(function(){sending=false});
 }});
}
function tickBar(){var e=document.getElementById('tb');if(!e||!S)return;var left=Math.max(0,leftAt-Date.now());e.style.width=(100*left/(S.sec*1000))+'%'}
setInterval(tickBar,200);
function poll(){
 clearTimeout(timer);
 api('/api/state?t='+encodeURIComponent(TOK)).then(function(s){
  fails=0;if(!s.ok){TOK='';localStorage.removeItem('nsy_'+PIN);joinView();return}
  S=s;leftAt=Date.now()+s.left;render(s);timer=setTimeout(poll,s.phase==='podium'?4000:700);
 }).catch(function(){fails++;if(fails===3)app.insertAdjacentHTML('afterbegin','<div class="err">'+t('e_net')+'</div>');timer=setTimeout(poll,1500)});
}
if(TOK)poll();else joinView();
</script></body></html>
''';
