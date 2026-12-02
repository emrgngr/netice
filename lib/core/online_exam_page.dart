// Ekrandan sınavın öğrenci sayfası: öğretmenin cihazındaki yerel sunucu bu
// tek dosyayı verir (dış bağlantı, çerez, izleme yok). 15 dil; dil
// tarayıcıdan seçilir, öğrenci sağ üstten değiştirebilir.

const onlineExamPage = r'''<!doctype html>
<html lang="tr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="robots" content="noindex">
<title>Netice</title>
<style>
:root{--navy:#0F1B3D;--em:#10B981;--em2:#059669;--bg:#F4F7FB;--card:#fff;--ink:#0F1B3D;--mute:#5B6785;--line:#DCE3EE;--warn:#F59E0B;--bad:#DC2626;--sel:#E7F8F1}
@media (prefers-color-scheme:dark){:root{--bg:#0B1220;--card:#131C2E;--ink:#E8EEF8;--mute:#9AA7C0;--line:#26324A;--sel:#0E3B2E}}
*{box-sizing:border-box}
html,body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.5 system-ui,-apple-system,"Segoe UI",Roboto,"Noto Sans","Noto Sans Arabic","Noto Sans Devanagari","Noto Sans CJK SC",sans-serif;-webkit-text-size-adjust:100%}
body.exam{-webkit-user-select:none;user-select:none;-webkit-touch-callout:none}
header{background:var(--navy);color:#fff;padding:10px 16px;display:flex;align-items:center;gap:12px;position:sticky;top:0;z-index:5}
header .logo{font-weight:800;letter-spacing:.5px}
header .logo b{color:var(--em)}
header .grow{flex:1;min-width:0}
header .t1{font-weight:700;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
header .t2{font-size:13px;opacity:.8;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
#timer{font-variant-numeric:tabular-nums;font-weight:800;font-size:18px;background:rgba(255,255,255,.12);padding:4px 10px;border-radius:10px}
#timer.low{background:var(--bad)}
select.lang{background:rgba(255,255,255,.12);color:#fff;border:0;border-radius:8px;padding:6px;font:inherit;font-size:14px}
select.lang option{color:#000}
main{max-width:760px;margin:0 auto;padding:16px 16px 120px}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:20px;margin:0 0 16px;box-shadow:0 2px 10px rgba(15,27,61,.06)}
h1{font-size:22px;margin:0 0 4px}
h2{font-size:18px;margin:0 0 8px}
.mute{color:var(--mute)}
label{display:block;font-weight:600;margin:14px 0 6px}
input{width:100%;font:inherit;font-size:22px;padding:12px 14px;border:2px solid var(--line);border-radius:12px;background:var(--card);color:var(--ink);letter-spacing:2px}
input:focus{outline:none;border-color:var(--em)}
button{font:inherit;cursor:pointer;border:0;border-radius:12px;padding:12px 18px;font-weight:700}
.go{background:var(--em);color:#fff;width:100%;font-size:18px;padding:14px;margin-top:18px}
.go:disabled{opacity:.5}
.ghost{background:transparent;color:var(--ink);border:2px solid var(--line)}
.err{color:var(--bad);font-weight:600;margin-top:10px;min-height:1.5em}
ul.rules{padding-inline-start:20px}ul.rules li{margin:6px 0}
.q-top{display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;gap:8px}
.q-no{background:var(--navy);color:#fff;border-radius:10px;padding:2px 12px;font-weight:800}
.sec{font-size:13px;font-weight:700;color:var(--em2);text-transform:uppercase;letter-spacing:.5px}
.passage{background:var(--bg);border-radius:12px;padding:12px 14px;margin-bottom:12px;white-space:pre-wrap}
.qtext{white-space:pre-wrap;font-size:17px}
.qimg{max-width:100%;border-radius:10px;margin:10px 0;display:block;background:#fff}
ol.items{margin:8px 0;padding-inline-start:22px}
.choices{display:grid;gap:10px;margin-top:14px}
.ch{display:flex;align-items:center;gap:12px;text-align:start;background:var(--card);color:var(--ink);border:2px solid var(--line);padding:12px 14px;font-weight:500;min-height:54px}
.ch .l{flex:0 0 36px;height:36px;border-radius:50%;border:2px solid var(--line);display:flex;align-items:center;justify-content:center;font-weight:800}
.ch.on{border-color:var(--em);background:var(--sel)}
.ch.on .l{background:var(--em);border-color:var(--em);color:#fff}
.ch img{max-width:100%;max-height:160px;border-radius:8px}
.row{display:flex;gap:10px;margin-top:16px}
.row>*{flex:1}
.page{width:100%;border-radius:10px;border:1px solid var(--line);background:#fff}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(44px,1fr));gap:8px}
.cell{padding:8px 0;border:2px solid var(--line);background:var(--card);color:var(--ink);border-radius:10px;font-weight:700}
.cell.a{background:var(--em);border-color:var(--em);color:#fff}
.cell.cur{outline:3px solid var(--navy);outline-offset:1px}
@media (prefers-color-scheme:dark){.cell.cur{outline-color:#fff}}
.bar{position:fixed;left:0;right:0;bottom:0;background:var(--card);border-top:1px solid var(--line);padding:10px 16px calc(10px + env(safe-area-inset-bottom));display:flex;gap:10px;align-items:center;z-index:4}
.bar .prog{flex:1;font-weight:700}
.bar .prog small{display:block;font-weight:500;color:var(--mute)}
.submit{background:var(--navy);color:#fff}
@media (prefers-color-scheme:dark){.submit{background:var(--em);color:#fff}}
.dot{display:inline-block;width:10px;height:10px;border-radius:50%;background:var(--em);margin-inline-end:6px}
.dot.off{background:var(--bad)}
.overlay{position:fixed;inset:0;background:rgba(15,27,61,.85);display:none;align-items:center;justify-content:center;z-index:10;padding:16px}
.overlay.show{display:flex}
.overlay .card{max-width:480px;width:100%}
.toast{position:fixed;top:70px;left:50%;transform:translateX(-50%);background:var(--warn);color:#1a1200;font-weight:700;padding:10px 16px;border-radius:12px;z-index:11;display:none;max-width:92vw;text-align:center}
.stats{display:grid;grid-template-columns:repeat(2,1fr);gap:10px;margin:14px 0}
.stat{background:var(--bg);border-radius:12px;padding:12px;text-align:center}
.stat b{display:block;font-size:26px}
.big{font-size:40px;font-weight:800;color:var(--em2);text-align:center}
.keyrow{display:flex;gap:8px;align-items:center;padding:6px 0;border-bottom:1px solid var(--line)}
.ok{color:var(--em2);font-weight:800}.no{color:var(--bad);font-weight:800}
.hint{font-size:13px;color:var(--mute);margin-top:6px}
.leaf{display:flex;gap:10px;align-items:center;background:var(--sel);border-radius:12px;padding:10px 12px;margin-top:12px;font-size:14px}
#pages{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:8px;max-height:55vh;overflow:auto;margin-bottom:16px}
#pages img{width:100%;display:block;margin:0 0 8px;border-radius:8px;background:#fff}
@media (min-width:980px){main.split{max-width:1280px;display:grid;grid-template-columns:1.35fr 1fr;gap:16px;align-items:start}main.split #pages{position:sticky;top:76px;max-height:calc(100vh - 170px);margin:0}}
[hidden]{display:none!important}
</style>
</head>
<body>
<header>
  <div class="logo">NETİCE</div>
  <div class="grow"><div class="t1" id="hExam"></div><div class="t2" id="hSub"></div></div>
  <div id="timer" hidden></div>
  <select class="lang" id="lang" aria-label="Language"></select>
</header>
<main id="main"><div id="pages" hidden></div><div id="app"></div></main>
<div class="bar" id="bar" hidden>
  <div class="prog"><span id="prog"></span><small><span class="dot" id="dot"></span><span id="net"></span></small></div>
  <button class="ghost" id="gridBtn"></button>
  <button class="submit" id="subBtn"></button>
</div>
<div class="overlay" id="ov"><div class="card" id="ovc"></div></div>
<div class="toast" id="toast"></div>
<script>
(function(){
'use strict';
var L={
tr:{code:'Oda kodu',number:'Okul numaran',name:'Adının ilk 3 harfi',enter:'Sınava gir',codeHint:'Öğretmeninin ekranındaki 6 haneli kod',
e_code:'Oda kodu yanlış.',e_number:'Bu numara sınıf listesinde yok.',e_name:'Ad eşleşmedi.',e_taken:'Bu numarayla başka bir cihazdan girilmiş. Öğretmenine söyle.',e_late:'Sınava giriş süresi doldu.',e_closed:'Sınav bitti.',e_paused:'Sınav şu an durduruldu, birazdan dene.',e_wait:'Çok fazla deneme. 2 dakika bekle.',e_net:'Öğretmenin cihazına ulaşılamadı. Aynı Wi-Fi ağında mısın?',
pending:'Öğretmeninin onayı bekleniyor…',waitStart:'Sınav henüz başlamadı. Öğretmenin başlatınca kendiliğinden açılacak.',hello:'Merhaba',
rulesT:'Başlamadan önce',r1:'Sınav boyunca bu sayfadan ayrılma; başka uygulamaya ya da sekmeye geçmek öğretmenine uyarı olarak gider.',r2:'{0}. uyarıda sınavın kilitlenir.',r3:'Cevapların anında kaydedilir; bağlantı koparsa kaldığın yerden devam edersin.',r4:'Süre bitince sınav kendiliğinden teslim edilir.',r5:'Kopyalama, yapıştırma ve ekran görüntüsü kapalıdır.',
startFs:'Tam ekranda başla',start:'Başla',prev:'Önceki',next:'Sonraki',qs:'Sorular',submit:'Teslim et',of:'{0} / {1} cevaplandı',
online:'Bağlı',offline:'Bağlantı yok, cevapların saklanıyor',multi:'Birden çok şık seçebilirsin.',tfT:'Doğru',tfF:'Yanlış',clear:'Cevabı sil',
confirmT:'Teslim edilsin mi?',confirmB:'{0} soru boş.',confirmAll:'Bütün soruları cevapladın.',confirmNo:'Teslimden sonra cevap değiştirilemez.',yes:'Evet, teslim et',no:'Vazgeç',
done:'Sınavın teslim edildi',doneSub:'Bu sayfayı kapatabilirsin.',correct:'Doğru',wrong:'Yanlış',blank:'Boş',net:'Net',score:'Puan',key:'Cevap anahtarı',your:'Senin',right:'Doğru',
locked:'Sınavın kilitlendi',lockedB:'Ekrandan çok kez ayrıldın. Öğretmenini çağır; o açınca devam edebilirsin.',left:'Ekrandan ayrıldın ({0}/{1}). Öğretmenine bildirildi.',leftNoLimit:'Ekrandan ayrıldın. Öğretmenine bildirildi.',
timeUp:'Süre doldu, sınavın teslim edildi.',paused:'Sınav kısa bir süre durduruldu.',paper:'Bu sınavla kâğıt kullanılmadı.',page:'Sayfa {0}',min:'{0} dakika',noTime:'Süresiz'},
en:{code:'Room code',number:'Your student number',name:'First 3 letters of your name',enter:'Join the exam',codeHint:'The 6-digit code on your teacher\'s screen',
e_code:'Wrong room code.',e_number:'This number is not on the class list.',e_name:'Name does not match.',e_taken:'Someone already joined with this number on another device. Tell your teacher.',e_late:'Joining time is over.',e_closed:'The exam has ended.',e_paused:'The exam is paused, try again shortly.',e_wait:'Too many attempts. Wait 2 minutes.',e_net:'Cannot reach your teacher\'s device. Are you on the same Wi-Fi?',
pending:'Waiting for your teacher\'s approval…',waitStart:'The exam has not started yet. It will open by itself when your teacher starts it.',hello:'Hello',
rulesT:'Before you start',r1:'Stay on this page during the exam; switching to another app or tab is reported to your teacher.',r2:'Your exam locks at warning {0}.',r3:'Your answers are saved instantly; if the connection drops you continue where you left off.',r4:'When time runs out the exam is submitted automatically.',r5:'Copy, paste and screenshots are disabled.',
startFs:'Start in full screen',start:'Start',prev:'Previous',next:'Next',qs:'Questions',submit:'Submit',of:'{0} / {1} answered',
online:'Connected',offline:'No connection, your answers are kept',multi:'You can choose more than one option.',tfT:'True',tfF:'False',clear:'Clear answer',
confirmT:'Submit the exam?',confirmB:'{0} questions are blank.',confirmAll:'You answered every question.',confirmNo:'Answers cannot be changed after submitting.',yes:'Yes, submit',no:'Cancel',
done:'Your exam has been submitted',doneSub:'You can close this page.',correct:'Correct',wrong:'Wrong',blank:'Blank',net:'Net',score:'Score',key:'Answer key',your:'Yours',right:'Correct',
locked:'Your exam is locked',lockedB:'You left the screen too many times. Call your teacher; you can continue once they unlock it.',left:'You left the screen ({0}/{1}). Your teacher has been notified.',leftNoLimit:'You left the screen. Your teacher has been notified.',
timeUp:'Time is up, your exam has been submitted.',paused:'The exam is briefly paused.',paper:'No paper was used for this exam.',page:'Page {0}',min:'{0} minutes',noTime:'No time limit'},
az:{code:'Otaq kodu',number:'Şagird nömrən',name:'Adının ilk 3 hərfi',enter:'İmtahana daxil ol',codeHint:'Müəlliminin ekranındakı 6 rəqəmli kod',e_code:'Otaq kodu səhvdir.',e_number:'Bu nömrə sinif siyahısında yoxdur.',e_name:'Ad uyğun gəlmir.',e_taken:'Bu nömrə ilə başqa cihazdan daxil olunub. Müəlliminə de.',e_late:'Daxil olma vaxtı bitib.',e_closed:'İmtahan bitib.',e_paused:'İmtahan dayandırılıb, bir azdan yoxla.',e_wait:'Çox cəhd. 2 dəqiqə gözlə.',e_net:'Müəllimin cihazına qoşulmaq olmur. Eyni Wi-Fi şəbəkəsindəsən?',pending:'Müəlliminin təsdiqi gözlənilir…',waitStart:'İmtahan hələ başlamayıb. Müəllimin başladanda özü açılacaq.',hello:'Salam',rulesT:'Başlamazdan əvvəl',r1:'İmtahan boyu bu səhifədən çıxma; başqa tətbiqə keçmək müəlliminə xəbərdarlıq kimi gedir.',r2:'{0}. xəbərdarlıqda imtahanın kilidlənir.',r3:'Cavabların dərhal saxlanılır; əlaqə kəsilsə qaldığın yerdən davam edərsən.',r4:'Vaxt bitəndə imtahan avtomatik təhvil verilir.',r5:'Kopyalama, yapışdırma və ekran şəkli bağlıdır.',startFs:'Tam ekranda başla',start:'Başla',prev:'Əvvəlki',next:'Növbəti',qs:'Suallar',submit:'Təhvil ver',of:'{0} / {1} cavablandı',online:'Qoşulub',offline:'Əlaqə yoxdur, cavabların saxlanılır',multi:'Birdən çox variant seçə bilərsən.',tfT:'Doğru',tfF:'Yanlış',clear:'Cavabı sil',confirmT:'Təhvil verilsin?',confirmB:'{0} sual boşdur.',confirmAll:'Bütün suallara cavab verdin.',confirmNo:'Təhvildən sonra cavab dəyişmək olmaz.',yes:'Bəli, təhvil ver',no:'İmtina',done:'İmtahanın təhvil verildi',doneSub:'Bu səhifəni bağlaya bilərsən.',correct:'Doğru',wrong:'Səhv',blank:'Boş',net:'Net',score:'Bal',key:'Cavab açarı',your:'Sənin',right:'Doğru',locked:'İmtahanın kilidləndi',lockedB:'Ekrandan çox çıxdın. Müəllimini çağır.',left:'Ekrandan çıxdın ({0}/{1}). Müəllimə bildirildi.',leftNoLimit:'Ekrandan çıxdın. Müəllimə bildirildi.',timeUp:'Vaxt bitdi, imtahanın təhvil verildi.',paused:'İmtahan qısa müddətə dayandırıldı.',paper:'Bu imtahanda kağız istifadə olunmadı.',page:'Səhifə {0}',min:'{0} dəqiqə',noTime:'Vaxt limiti yoxdur'},
de:{code:'Raumcode',number:'Deine Schülernummer',name:'Erste 3 Buchstaben deines Namens',enter:'Zur Prüfung',codeHint:'Der 6-stellige Code auf dem Bildschirm deiner Lehrkraft',e_code:'Falscher Raumcode.',e_number:'Diese Nummer steht nicht auf der Klassenliste.',e_name:'Name stimmt nicht.',e_taken:'Mit dieser Nummer ist schon ein anderes Gerät angemeldet. Sag es deiner Lehrkraft.',e_late:'Die Anmeldezeit ist vorbei.',e_closed:'Die Prüfung ist beendet.',e_paused:'Die Prüfung ist pausiert, versuche es gleich wieder.',e_wait:'Zu viele Versuche. Warte 2 Minuten.',e_net:'Das Gerät der Lehrkraft ist nicht erreichbar. Bist du im selben WLAN?',pending:'Warte auf die Freigabe durch die Lehrkraft…',waitStart:'Die Prüfung hat noch nicht begonnen. Sie öffnet sich von selbst, wenn die Lehrkraft startet.',hello:'Hallo',rulesT:'Bevor du beginnst',r1:'Bleib während der Prüfung auf dieser Seite; ein Wechsel zu einer anderen App wird der Lehrkraft gemeldet.',r2:'Bei Warnung {0} wird deine Prüfung gesperrt.',r3:'Antworten werden sofort gespeichert; bei Verbindungsabbruch machst du dort weiter.',r4:'Wenn die Zeit abläuft, wird die Prüfung automatisch abgegeben.',r5:'Kopieren, Einfügen und Bildschirmfotos sind gesperrt.',startFs:'Im Vollbild starten',start:'Starten',prev:'Zurück',next:'Weiter',qs:'Fragen',submit:'Abgeben',of:'{0} / {1} beantwortet',online:'Verbunden',offline:'Keine Verbindung, Antworten werden gespeichert',multi:'Mehrere Antworten möglich.',tfT:'Richtig',tfF:'Falsch',clear:'Antwort löschen',confirmT:'Prüfung abgeben?',confirmB:'{0} Fragen sind leer.',confirmAll:'Du hast alle Fragen beantwortet.',confirmNo:'Nach der Abgabe sind keine Änderungen möglich.',yes:'Ja, abgeben',no:'Abbrechen',done:'Deine Prüfung wurde abgegeben',doneSub:'Du kannst diese Seite schließen.',correct:'Richtig',wrong:'Falsch',blank:'Leer',net:'Netto',score:'Punkte',key:'Lösungsschlüssel',your:'Deine',right:'Richtig',locked:'Deine Prüfung ist gesperrt',lockedB:'Du hast den Bildschirm zu oft verlassen. Ruf deine Lehrkraft.',left:'Du hast den Bildschirm verlassen ({0}/{1}). Die Lehrkraft wurde informiert.',leftNoLimit:'Du hast den Bildschirm verlassen. Die Lehrkraft wurde informiert.',timeUp:'Die Zeit ist um, deine Prüfung wurde abgegeben.',paused:'Die Prüfung ist kurz pausiert.',paper:'Für diese Prüfung wurde kein Papier verwendet.',page:'Seite {0}',min:'{0} Minuten',noTime:'Ohne Zeitlimit'},
ar:{code:'رمز الغرفة',number:'رقمك المدرسي',name:'أول 3 أحرف من اسمك',enter:'ادخل الاختبار',codeHint:'الرمز المكوّن من 6 أرقام على شاشة معلمك',e_code:'رمز الغرفة خاطئ.',e_number:'هذا الرقم غير موجود في قائمة الصف.',e_name:'الاسم غير مطابق.',e_taken:'تم الدخول بهذا الرقم من جهاز آخر. أخبر معلمك.',e_late:'انتهى وقت الدخول.',e_closed:'انتهى الاختبار.',e_paused:'الاختبار متوقف مؤقتًا، حاول بعد قليل.',e_wait:'محاولات كثيرة. انتظر دقيقتين.',e_net:'تعذّر الوصول إلى جهاز المعلم. هل أنت على نفس شبكة Wi-Fi؟',pending:'بانتظار موافقة المعلم…',waitStart:'لم يبدأ الاختبار بعد. سيفتح تلقائيًا عندما يبدأه المعلم.',hello:'مرحبًا',rulesT:'قبل أن تبدأ',r1:'ابقَ في هذه الصفحة طوال الاختبار؛ الانتقال إلى تطبيق آخر يُبلَّغ للمعلم.',r2:'يُقفل اختبارك عند التحذير رقم {0}.',r3:'تُحفظ إجاباتك فورًا؛ إذا انقطع الاتصال تتابع من حيث توقفت.',r4:'عند انتهاء الوقت يُسلَّم الاختبار تلقائيًا.',r5:'النسخ واللصق ولقطات الشاشة معطلة.',startFs:'ابدأ بملء الشاشة',start:'ابدأ',prev:'السابق',next:'التالي',qs:'الأسئلة',submit:'تسليم',of:'تمت الإجابة على {0} / {1}',online:'متصل',offline:'لا يوجد اتصال، إجاباتك محفوظة',multi:'يمكنك اختيار أكثر من خيار.',tfT:'صح',tfF:'خطأ',clear:'امسح الإجابة',confirmT:'هل تسلّم الاختبار؟',confirmB:'{0} أسئلة بلا إجابة.',confirmAll:'أجبت عن كل الأسئلة.',confirmNo:'لا يمكن تغيير الإجابات بعد التسليم.',yes:'نعم، سلّم',no:'إلغاء',done:'تم تسليم اختبارك',doneSub:'يمكنك إغلاق هذه الصفحة.',correct:'صحيح',wrong:'خطأ',blank:'فارغ',net:'الصافي',score:'الدرجة',key:'مفتاح الإجابة',your:'إجابتك',right:'الصحيح',locked:'تم قفل اختبارك',lockedB:'غادرت الشاشة مرات كثيرة. نادِ معلمك.',left:'غادرت الشاشة ({0}/{1}). تم إبلاغ المعلم.',leftNoLimit:'غادرت الشاشة. تم إبلاغ المعلم.',timeUp:'انتهى الوقت وتم تسليم اختبارك.',paused:'الاختبار متوقف لفترة قصيرة.',paper:'لم يُستخدم أي ورق في هذا الاختبار.',page:'صفحة {0}',min:'{0} دقيقة',noTime:'بلا حد زمني'},
es:{code:'Código de sala',number:'Tu número de estudiante',name:'Primeras 3 letras de tu nombre',enter:'Entrar al examen',codeHint:'El código de 6 dígitos en la pantalla de tu profesor',e_code:'Código de sala incorrecto.',e_number:'Este número no está en la lista de la clase.',e_name:'El nombre no coincide.',e_taken:'Ya se entró con este número desde otro dispositivo. Avisa a tu profesor.',e_late:'Terminó el tiempo para entrar.',e_closed:'El examen ha terminado.',e_paused:'El examen está en pausa, inténtalo en un momento.',e_wait:'Demasiados intentos. Espera 2 minutos.',e_net:'No se puede conectar con el dispositivo del profesor. ¿Estás en la misma Wi-Fi?',pending:'Esperando la aprobación de tu profesor…',waitStart:'El examen aún no ha empezado. Se abrirá solo cuando tu profesor lo inicie.',hello:'Hola',rulesT:'Antes de empezar',r1:'No salgas de esta página durante el examen; cambiar de app se avisa a tu profesor.',r2:'Tu examen se bloquea en el aviso {0}.',r3:'Tus respuestas se guardan al instante; si se corta la conexión sigues donde lo dejaste.',r4:'Cuando se acaba el tiempo el examen se entrega solo.',r5:'Copiar, pegar y capturas de pantalla están desactivados.',startFs:'Empezar en pantalla completa',start:'Empezar',prev:'Anterior',next:'Siguiente',qs:'Preguntas',submit:'Entregar',of:'{0} / {1} respondidas',online:'Conectado',offline:'Sin conexión, tus respuestas se guardan',multi:'Puedes elegir más de una opción.',tfT:'Verdadero',tfF:'Falso',clear:'Borrar respuesta',confirmT:'¿Entregar el examen?',confirmB:'{0} preguntas en blanco.',confirmAll:'Respondiste todas las preguntas.',confirmNo:'No podrás cambiar respuestas después de entregar.',yes:'Sí, entregar',no:'Cancelar',done:'Tu examen se ha entregado',doneSub:'Puedes cerrar esta página.',correct:'Correctas',wrong:'Incorrectas',blank:'En blanco',net:'Neto',score:'Puntuación',key:'Clave de respuestas',your:'Tuya',right:'Correcta',locked:'Tu examen está bloqueado',lockedB:'Saliste de la pantalla demasiadas veces. Llama a tu profesor.',left:'Saliste de la pantalla ({0}/{1}). Se avisó al profesor.',leftNoLimit:'Saliste de la pantalla. Se avisó al profesor.',timeUp:'Se acabó el tiempo, tu examen se entregó.',paused:'El examen está en pausa brevemente.',paper:'Este examen no usó papel.',page:'Página {0}',min:'{0} minutos',noTime:'Sin límite de tiempo'},
ru:{code:'Код комнаты',number:'Твой номер ученика',name:'Первые 3 буквы имени',enter:'Войти в тест',codeHint:'6-значный код на экране учителя',e_code:'Неверный код комнаты.',e_number:'Этого номера нет в списке класса.',e_name:'Имя не совпадает.',e_taken:'С этим номером уже вошли с другого устройства. Скажи учителю.',e_late:'Время входа истекло.',e_closed:'Тест завершён.',e_paused:'Тест приостановлен, попробуй чуть позже.',e_wait:'Слишком много попыток. Подожди 2 минуты.',e_net:'Нет связи с устройством учителя. Ты в той же сети Wi-Fi?',pending:'Ждём подтверждения учителя…',waitStart:'Тест ещё не начался. Он откроется сам, когда учитель его запустит.',hello:'Привет',rulesT:'Перед началом',r1:'Не уходи с этой страницы во время теста; переход в другое приложение отправляется учителю как предупреждение.',r2:'На {0}-м предупреждении тест блокируется.',r3:'Ответы сохраняются сразу; при обрыве связи продолжишь с того же места.',r4:'Когда время закончится, тест сдаётся автоматически.',r5:'Копирование, вставка и снимки экрана отключены.',startFs:'Начать во весь экран',start:'Начать',prev:'Назад',next:'Далее',qs:'Вопросы',submit:'Сдать',of:'Отвечено {0} / {1}',online:'Подключено',offline:'Нет связи, ответы сохраняются',multi:'Можно выбрать несколько вариантов.',tfT:'Верно',tfF:'Неверно',clear:'Стереть ответ',confirmT:'Сдать тест?',confirmB:'Без ответа: {0}.',confirmAll:'Ты ответил на все вопросы.',confirmNo:'После сдачи ответы изменить нельзя.',yes:'Да, сдать',no:'Отмена',done:'Твой тест сдан',doneSub:'Можно закрыть страницу.',correct:'Верно',wrong:'Неверно',blank:'Пусто',net:'Нетто',score:'Баллы',key:'Ключ ответов',your:'Твой',right:'Верный',locked:'Тест заблокирован',lockedB:'Ты слишком часто уходил с экрана. Позови учителя.',left:'Ты ушёл с экрана ({0}/{1}). Учитель уведомлён.',leftNoLimit:'Ты ушёл с экрана. Учитель уведомлён.',timeUp:'Время вышло, тест сдан.',paused:'Тест ненадолго приостановлен.',paper:'В этом тесте не использовалась бумага.',page:'Страница {0}',min:'{0} мин',noTime:'Без ограничения времени'},
it:{code:'Codice aula',number:'Il tuo numero di studente',name:'Prime 3 lettere del tuo nome',enter:'Entra nella prova',codeHint:'Il codice di 6 cifre sullo schermo del docente',e_code:'Codice aula errato.',e_number:'Questo numero non è nell\'elenco della classe.',e_name:'Il nome non corrisponde.',e_taken:'Con questo numero si è già entrati da un altro dispositivo. Avvisa il docente.',e_late:'Il tempo per entrare è scaduto.',e_closed:'La prova è terminata.',e_paused:'La prova è in pausa, riprova tra poco.',e_wait:'Troppi tentativi. Attendi 2 minuti.',e_net:'Impossibile raggiungere il dispositivo del docente. Sei sulla stessa Wi-Fi?',pending:'In attesa dell\'approvazione del docente…',waitStart:'La prova non è ancora iniziata. Si aprirà da sola quando il docente la avvia.',hello:'Ciao',rulesT:'Prima di iniziare',r1:'Resta su questa pagina durante la prova; passare a un\'altra app viene segnalato al docente.',r2:'La prova si blocca all\'avviso {0}.',r3:'Le risposte si salvano subito; se cade la connessione riprendi da dove eri.',r4:'Allo scadere del tempo la prova viene consegnata da sola.',r5:'Copia, incolla e screenshot sono disattivati.',startFs:'Inizia a schermo intero',start:'Inizia',prev:'Indietro',next:'Avanti',qs:'Domande',submit:'Consegna',of:'{0} / {1} risposte',online:'Connesso',offline:'Nessuna connessione, le risposte sono salvate',multi:'Puoi scegliere più opzioni.',tfT:'Vero',tfF:'Falso',clear:'Cancella risposta',confirmT:'Consegnare la prova?',confirmB:'{0} domande senza risposta.',confirmAll:'Hai risposto a tutte le domande.',confirmNo:'Dopo la consegna non puoi cambiare le risposte.',yes:'Sì, consegna',no:'Annulla',done:'La tua prova è stata consegnata',doneSub:'Puoi chiudere questa pagina.',correct:'Corrette',wrong:'Errate',blank:'Vuote',net:'Netto',score:'Punteggio',key:'Chiave delle risposte',your:'Tua',right:'Corretta',locked:'La prova è bloccata',lockedB:'Hai lasciato lo schermo troppe volte. Chiama il docente.',left:'Hai lasciato lo schermo ({0}/{1}). Il docente è stato avvisato.',leftNoLimit:'Hai lasciato lo schermo. Il docente è stato avvisato.',timeUp:'Tempo scaduto, la prova è stata consegnata.',paused:'La prova è brevemente in pausa.',paper:'Per questa prova non è stata usata carta.',page:'Pagina {0}',min:'{0} minuti',noTime:'Senza limite di tempo'},
fr:{code:'Code de salle',number:'Ton numéro d\'élève',name:'3 premières lettres de ton prénom',enter:'Entrer dans l\'examen',codeHint:'Le code à 6 chiffres sur l\'écran de ton enseignant',e_code:'Code de salle incorrect.',e_number:'Ce numéro n\'est pas sur la liste de la classe.',e_name:'Le nom ne correspond pas.',e_taken:'Quelqu\'un est déjà entré avec ce numéro sur un autre appareil. Préviens ton enseignant.',e_late:'Le délai pour entrer est dépassé.',e_closed:'L\'examen est terminé.',e_paused:'L\'examen est en pause, réessaie bientôt.',e_wait:'Trop d\'essais. Attends 2 minutes.',e_net:'Impossible de joindre l\'appareil de l\'enseignant. Es-tu sur le même Wi-Fi ?',pending:'En attente de l\'accord de l\'enseignant…',waitStart:'L\'examen n\'a pas encore commencé. Il s\'ouvrira tout seul quand l\'enseignant le lancera.',hello:'Bonjour',rulesT:'Avant de commencer',r1:'Reste sur cette page pendant l\'examen ; passer à une autre appli est signalé à l\'enseignant.',r2:'Ton examen se verrouille au {0}e avertissement.',r3:'Tes réponses sont enregistrées aussitôt ; si la connexion coupe, tu reprends au même endroit.',r4:'À la fin du temps, l\'examen est rendu automatiquement.',r5:'Copier, coller et captures d\'écran sont désactivés.',startFs:'Commencer en plein écran',start:'Commencer',prev:'Précédent',next:'Suivant',qs:'Questions',submit:'Rendre',of:'{0} / {1} répondues',online:'Connecté',offline:'Pas de connexion, tes réponses sont gardées',multi:'Tu peux choisir plusieurs réponses.',tfT:'Vrai',tfF:'Faux',clear:'Effacer la réponse',confirmT:'Rendre l\'examen ?',confirmB:'{0} questions sans réponse.',confirmAll:'Tu as répondu à toutes les questions.',confirmNo:'Après avoir rendu, tu ne pourras plus changer tes réponses.',yes:'Oui, rendre',no:'Annuler',done:'Ton examen a été rendu',doneSub:'Tu peux fermer cette page.',correct:'Justes',wrong:'Fausses',blank:'Vides',net:'Net',score:'Note',key:'Corrigé',your:'Ta réponse',right:'Bonne',locked:'Ton examen est verrouillé',lockedB:'Tu as quitté l\'écran trop souvent. Appelle ton enseignant.',left:'Tu as quitté l\'écran ({0}/{1}). L\'enseignant est prévenu.',leftNoLimit:'Tu as quitté l\'écran. L\'enseignant est prévenu.',timeUp:'Temps écoulé, ton examen a été rendu.',paused:'L\'examen est brièvement en pause.',paper:'Aucun papier n\'a été utilisé pour cet examen.',page:'Page {0}',min:'{0} minutes',noTime:'Sans limite de temps'},
zh:{code:'房间码',number:'你的学号',name:'名字的前3个字',enter:'进入考试',codeHint:'老师屏幕上的6位数字码',e_code:'房间码错误。',e_number:'班级名单中没有此学号。',e_name:'姓名不匹配。',e_taken:'此学号已在其他设备上登录。请告诉老师。',e_late:'进入时间已过。',e_closed:'考试已结束。',e_paused:'考试已暂停，请稍后再试。',e_wait:'尝试次数过多。请等待2分钟。',e_net:'无法连接老师的设备。你在同一个Wi-Fi上吗？',pending:'正在等待老师批准…',waitStart:'考试尚未开始。老师开始后会自动打开。',hello:'你好',rulesT:'开始之前',r1:'考试期间请留在此页面；切换到其他应用会通知老师。',r2:'第{0}次警告时考试将被锁定。',r3:'答案即时保存；断线后可从原处继续。',r4:'时间到后自动交卷。',r5:'复制、粘贴和截图已禁用。',startFs:'全屏开始',start:'开始',prev:'上一题',next:'下一题',qs:'题目',submit:'交卷',of:'已答 {0} / {1}',online:'已连接',offline:'无连接，答案已保存',multi:'可以选择多个选项。',tfT:'对',tfF:'错',clear:'清除答案',confirmT:'确定交卷？',confirmB:'有{0}道题未作答。',confirmAll:'你已回答全部题目。',confirmNo:'交卷后无法修改答案。',yes:'是，交卷',no:'取消',done:'你的考试已提交',doneSub:'可以关闭此页面。',correct:'正确',wrong:'错误',blank:'未答',net:'净分',score:'得分',key:'答案',your:'你的',right:'正确',locked:'考试已锁定',lockedB:'你离开屏幕次数过多。请叫老师。',left:'你离开了屏幕（{0}/{1}）。已通知老师。',leftNoLimit:'你离开了屏幕。已通知老师。',timeUp:'时间到，考试已提交。',paused:'考试短暂暂停。',paper:'本次考试未使用纸张。',page:'第{0}页',min:'{0}分钟',noTime:'不限时'},
ja:{code:'ルームコード',number:'出席番号',name:'名前の最初の3文字',enter:'試験に参加',codeHint:'先生の画面の6桁のコード',e_code:'ルームコードが違います。',e_number:'この番号はクラス名簿にありません。',e_name:'名前が一致しません。',e_taken:'この番号は別の端末で参加済みです。先生に伝えてください。',e_late:'参加できる時間を過ぎました。',e_closed:'試験は終了しました。',e_paused:'試験は一時停止中です。少し後で試してください。',e_wait:'試行回数が多すぎます。2分待ってください。',e_net:'先生の端末に接続できません。同じWi-Fiですか？',pending:'先生の承認を待っています…',waitStart:'試験はまだ始まっていません。先生が開始すると自動で開きます。',hello:'こんにちは',rulesT:'始める前に',r1:'試験中はこのページから離れないでください。他のアプリへの切り替えは先生に通知されます。',r2:'{0}回目の警告で試験はロックされます。',r3:'解答はすぐ保存されます。接続が切れても続きから再開できます。',r4:'時間になると自動で提出されます。',r5:'コピー、貼り付け、スクリーンショットは無効です。',startFs:'全画面で開始',start:'開始',prev:'前へ',next:'次へ',qs:'問題',submit:'提出',of:'{0} / {1} 解答済み',online:'接続中',offline:'接続なし、解答は保存されています',multi:'複数選択できます。',tfT:'正しい',tfF:'誤り',clear:'解答を消す',confirmT:'提出しますか？',confirmB:'{0}問が未解答です。',confirmAll:'すべての問題に解答しました。',confirmNo:'提出後は解答を変更できません。',yes:'はい、提出',no:'キャンセル',done:'試験を提出しました',doneSub:'このページを閉じてかまいません。',correct:'正解',wrong:'不正解',blank:'未解答',net:'ネット',score:'得点',key:'正答',your:'あなた',right:'正答',locked:'試験がロックされました',lockedB:'画面から何度も離れました。先生を呼んでください。',left:'画面から離れました（{0}/{1}）。先生に通知しました。',leftNoLimit:'画面から離れました。先生に通知しました。',timeUp:'時間切れです。試験を提出しました。',paused:'試験は一時停止中です。',paper:'この試験では紙を使いませんでした。',page:'{0}ページ',min:'{0}分',noTime:'時間制限なし'},
pt:{code:'Código da sala',number:'Seu número de aluno',name:'3 primeiras letras do seu nome',enter:'Entrar na prova',codeHint:'O código de 6 dígitos na tela do professor',e_code:'Código da sala errado.',e_number:'Este número não está na lista da turma.',e_name:'O nome não confere.',e_taken:'Já entraram com este número em outro aparelho. Avise o professor.',e_late:'O tempo para entrar acabou.',e_closed:'A prova terminou.',e_paused:'A prova está pausada, tente daqui a pouco.',e_wait:'Muitas tentativas. Aguarde 2 minutos.',e_net:'Não foi possível conectar ao aparelho do professor. Você está no mesmo Wi-Fi?',pending:'Aguardando a aprovação do professor…',waitStart:'A prova ainda não começou. Ela abrirá sozinha quando o professor iniciar.',hello:'Olá',rulesT:'Antes de começar',r1:'Fique nesta página durante a prova; trocar de app é avisado ao professor.',r2:'Sua prova é bloqueada no aviso {0}.',r3:'Suas respostas são salvas na hora; se a conexão cair, você continua de onde parou.',r4:'Quando o tempo acabar, a prova é entregue automaticamente.',r5:'Copiar, colar e capturas de tela estão desativados.',startFs:'Começar em tela cheia',start:'Começar',prev:'Anterior',next:'Próxima',qs:'Questões',submit:'Entregar',of:'{0} / {1} respondidas',online:'Conectado',offline:'Sem conexão, suas respostas estão guardadas',multi:'Você pode escolher mais de uma opção.',tfT:'Verdadeiro',tfF:'Falso',clear:'Apagar resposta',confirmT:'Entregar a prova?',confirmB:'{0} questões em branco.',confirmAll:'Você respondeu todas as questões.',confirmNo:'Depois de entregar não dá para mudar as respostas.',yes:'Sim, entregar',no:'Cancelar',done:'Sua prova foi entregue',doneSub:'Você pode fechar esta página.',correct:'Certas',wrong:'Erradas',blank:'Em branco',net:'Líquido',score:'Nota',key:'Gabarito',your:'Sua',right:'Certa',locked:'Sua prova está bloqueada',lockedB:'Você saiu da tela muitas vezes. Chame o professor.',left:'Você saiu da tela ({0}/{1}). O professor foi avisado.',leftNoLimit:'Você saiu da tela. O professor foi avisado.',timeUp:'O tempo acabou, sua prova foi entregue.',paused:'A prova está brevemente pausada.',paper:'Esta prova não usou papel.',page:'Página {0}',min:'{0} minutos',noTime:'Sem limite de tempo'},
hi:{code:'कक्ष कोड',number:'तुम्हारा छात्र क्रमांक',name:'नाम के पहले 3 अक्षर',enter:'परीक्षा में प्रवेश करें',codeHint:'शिक्षक की स्क्रीन पर 6 अंकों का कोड',e_code:'कक्ष कोड गलत है।',e_number:'यह क्रमांक कक्षा सूची में नहीं है।',e_name:'नाम मेल नहीं खाता।',e_taken:'इस क्रमांक से किसी अन्य डिवाइस पर प्रवेश हो चुका है। शिक्षक को बताओ।',e_late:'प्रवेश का समय समाप्त हो गया।',e_closed:'परीक्षा समाप्त हो गई।',e_paused:'परीक्षा रुकी हुई है, थोड़ी देर में फिर कोशिश करो।',e_wait:'बहुत अधिक प्रयास। 2 मिनट रुको।',e_net:'शिक्षक के डिवाइस से जुड़ नहीं पा रहे। क्या तुम उसी Wi-Fi पर हो?',pending:'शिक्षक की अनुमति की प्रतीक्षा…',waitStart:'परीक्षा अभी शुरू नहीं हुई। शिक्षक के शुरू करते ही अपने आप खुलेगी।',hello:'नमस्ते',rulesT:'शुरू करने से पहले',r1:'परीक्षा के दौरान इस पेज पर रहो; दूसरे ऐप पर जाने की सूचना शिक्षक को जाती है।',r2:'{0}वीं चेतावनी पर परीक्षा लॉक हो जाएगी।',r3:'उत्तर तुरंत सहेजे जाते हैं; कनेक्शन टूटने पर वहीं से जारी रखोगे।',r4:'समय समाप्त होने पर परीक्षा अपने आप जमा हो जाएगी।',r5:'कॉपी, पेस्ट और स्क्रीनशॉट बंद हैं।',startFs:'पूर्ण स्क्रीन में शुरू करें',start:'शुरू करें',prev:'पिछला',next:'अगला',qs:'प्रश्न',submit:'जमा करें',of:'{0} / {1} उत्तर दिए',online:'जुड़ा हुआ',offline:'कनेक्शन नहीं, उत्तर सहेजे जा रहे हैं',multi:'एक से अधिक विकल्प चुन सकते हो।',tfT:'सही',tfF:'गलत',clear:'उत्तर मिटाएँ',confirmT:'परीक्षा जमा करें?',confirmB:'{0} प्रश्न खाली हैं।',confirmAll:'तुमने सभी प्रश्नों के उत्तर दिए।',confirmNo:'जमा करने के बाद उत्तर बदले नहीं जा सकते।',yes:'हाँ, जमा करें',no:'रद्द करें',done:'तुम्हारी परीक्षा जमा हो गई',doneSub:'तुम यह पेज बंद कर सकते हो।',correct:'सही',wrong:'गलत',blank:'खाली',net:'नेट',score:'अंक',key:'उत्तर कुंजी',your:'तुम्हारा',right:'सही',locked:'परीक्षा लॉक हो गई',lockedB:'तुम कई बार स्क्रीन से हटे। शिक्षक को बुलाओ।',left:'तुम स्क्रीन से हटे ({0}/{1})। शिक्षक को सूचित किया गया।',leftNoLimit:'तुम स्क्रीन से हटे। शिक्षक को सूचित किया गया।',timeUp:'समय समाप्त, परीक्षा जमा हो गई।',paused:'परीक्षा थोड़ी देर के लिए रुकी है।',paper:'इस परीक्षा में कागज़ का उपयोग नहीं हुआ।',page:'पृष्ठ {0}',min:'{0} मिनट',noTime:'समय सीमा नहीं'},
id:{code:'Kode ruang',number:'Nomor siswamu',name:'3 huruf pertama namamu',enter:'Masuk ujian',codeHint:'Kode 6 digit di layar gurumu',e_code:'Kode ruang salah.',e_number:'Nomor ini tidak ada di daftar kelas.',e_name:'Nama tidak cocok.',e_taken:'Nomor ini sudah masuk dari perangkat lain. Beri tahu gurumu.',e_late:'Waktu masuk sudah habis.',e_closed:'Ujian sudah selesai.',e_paused:'Ujian sedang dijeda, coba lagi sebentar.',e_wait:'Terlalu banyak percobaan. Tunggu 2 menit.',e_net:'Tidak dapat terhubung ke perangkat guru. Apakah kamu di Wi-Fi yang sama?',pending:'Menunggu persetujuan guru…',waitStart:'Ujian belum dimulai. Akan terbuka sendiri saat guru memulainya.',hello:'Halo',rulesT:'Sebelum mulai',r1:'Tetap di halaman ini selama ujian; pindah ke aplikasi lain dilaporkan ke guru.',r2:'Ujianmu terkunci pada peringatan ke-{0}.',r3:'Jawabanmu langsung tersimpan; jika koneksi putus kamu lanjut dari posisi terakhir.',r4:'Saat waktu habis ujian dikumpulkan otomatis.',r5:'Salin, tempel, dan tangkapan layar dinonaktifkan.',startFs:'Mulai layar penuh',start:'Mulai',prev:'Sebelumnya',next:'Berikutnya',qs:'Soal',submit:'Kumpulkan',of:'{0} / {1} dijawab',online:'Terhubung',offline:'Tidak ada koneksi, jawabanmu disimpan',multi:'Kamu boleh memilih lebih dari satu.',tfT:'Benar',tfF:'Salah',clear:'Hapus jawaban',confirmT:'Kumpulkan ujian?',confirmB:'{0} soal kosong.',confirmAll:'Kamu sudah menjawab semua soal.',confirmNo:'Setelah dikumpulkan jawaban tidak bisa diubah.',yes:'Ya, kumpulkan',no:'Batal',done:'Ujianmu sudah dikumpulkan',doneSub:'Kamu boleh menutup halaman ini.',correct:'Benar',wrong:'Salah',blank:'Kosong',net:'Net',score:'Nilai',key:'Kunci jawaban',your:'Jawabanmu',right:'Benar',locked:'Ujianmu terkunci',lockedB:'Kamu terlalu sering meninggalkan layar. Panggil gurumu.',left:'Kamu meninggalkan layar ({0}/{1}). Guru sudah diberi tahu.',leftNoLimit:'Kamu meninggalkan layar. Guru sudah diberi tahu.',timeUp:'Waktu habis, ujianmu sudah dikumpulkan.',paused:'Ujian dijeda sebentar.',paper:'Ujian ini tidak memakai kertas.',page:'Halaman {0}',min:'{0} menit',noTime:'Tanpa batas waktu'},
ko:{code:'방 코드',number:'학생 번호',name:'이름 앞 3글자',enter:'시험 입장',codeHint:'선생님 화면의 6자리 코드',e_code:'방 코드가 틀렸습니다.',e_number:'이 번호는 학급 명단에 없습니다.',e_name:'이름이 일치하지 않습니다.',e_taken:'이 번호로 다른 기기에서 이미 입장했습니다. 선생님께 알리세요.',e_late:'입장 시간이 지났습니다.',e_closed:'시험이 끝났습니다.',e_paused:'시험이 일시 중지되었습니다. 잠시 후 다시 시도하세요.',e_wait:'시도 횟수가 너무 많습니다. 2분 기다리세요.',e_net:'선생님 기기에 연결할 수 없습니다. 같은 Wi-Fi에 있나요?',pending:'선생님의 승인을 기다리는 중…',waitStart:'시험이 아직 시작되지 않았습니다. 선생님이 시작하면 자동으로 열립니다.',hello:'안녕하세요',rulesT:'시작하기 전에',r1:'시험 중에는 이 페이지를 떠나지 마세요. 다른 앱으로 이동하면 선생님께 알림이 갑니다.',r2:'{0}번째 경고에서 시험이 잠깁니다.',r3:'답은 즉시 저장됩니다. 연결이 끊겨도 이어서 할 수 있습니다.',r4:'시간이 끝나면 자동으로 제출됩니다.',r5:'복사, 붙여넣기, 화면 캡처가 차단됩니다.',startFs:'전체 화면으로 시작',start:'시작',prev:'이전',next:'다음',qs:'문제',submit:'제출',of:'{0} / {1} 답함',online:'연결됨',offline:'연결 없음, 답이 저장되고 있습니다',multi:'여러 개를 고를 수 있습니다.',tfT:'참',tfF:'거짓',clear:'답 지우기',confirmT:'제출할까요?',confirmB:'{0}문제가 비어 있습니다.',confirmAll:'모든 문제에 답했습니다.',confirmNo:'제출 후에는 답을 바꿀 수 없습니다.',yes:'예, 제출',no:'취소',done:'시험이 제출되었습니다',doneSub:'이 페이지를 닫아도 됩니다.',correct:'정답',wrong:'오답',blank:'무응답',net:'순점수',score:'점수',key:'정답표',your:'내 답',right:'정답',locked:'시험이 잠겼습니다',lockedB:'화면을 너무 자주 벗어났습니다. 선생님을 부르세요.',left:'화면을 벗어났습니다 ({0}/{1}). 선생님께 알렸습니다.',leftNoLimit:'화면을 벗어났습니다. 선생님께 알렸습니다.',timeUp:'시간이 끝나 시험이 제출되었습니다.',paused:'시험이 잠시 중지되었습니다.',paper:'이 시험은 종이를 사용하지 않았습니다.',page:'{0}쪽',min:'{0}분',noTime:'시간 제한 없음'}
};
var NAMES={tr:'Türkçe',en:'English',az:'Azərbaycan',de:'Deutsch',ar:'العربية',es:'Español',ru:'Русский',it:'Italiano',fr:'Français',zh:'中文',ja:'日本語',pt:'Português',hi:'हिन्दी',id:'Indonesia',ko:'한국어'};
var LETTERS='ABCDEFGH';
function store(k,v){try{if(v===undefined)return localStorage.getItem(k);if(v===null)localStorage.removeItem(k);else localStorage.setItem(k,v);}catch(e){return null;}}
var lang=store('netice.lang')||((navigator.language||'tr').slice(0,2));if(!L[lang])lang='en';
function T(k,a){var s=(L[lang]&&L[lang][k])||L.en[k]||k;if(a)for(var i=0;i<a.length;i++)s=s.split('{'+i+'}').join(a[i]);return s;}
function esc(s){return String(s==null?'':s).replace(/[&<>"']/g,function(c){return{'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c];});}
var $=function(id){return document.getElementById(id);};
var app=$('app');
var qs=new URLSearchParams(location.search);
var code=qs.get('k')||'';
var device=store('netice.device');if(!device){device=Math.random().toString(36).slice(2)+Date.now().toString(36);store('netice.device',device);}
var token=null,info=null,paper=null,cur=0,qStart=Date.now(),remaining=null,remainAt=0,state='join',queue=[],online=true,fsWanted=false,lastWarn=0,showGrid=false;
try{queue=JSON.parse(store('netice.queue')||'[]');}catch(e){queue=[];}

var sel=$('lang');
Object.keys(NAMES).forEach(function(c){var o=document.createElement('option');o.value=c;o.textContent=NAMES[c];if(c===lang)o.selected=true;sel.appendChild(o);});
sel.onchange=function(){lang=sel.value;store('netice.lang',lang);applyLang();render();};
function applyLang(){document.documentElement.lang=lang;document.documentElement.dir=lang==='ar'?'rtl':'ltr';}
applyLang();

function api(name,body){
  return fetch('/api/'+name,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(body||{}),cache:'no-store'})
    .then(function(r){return r.json();})
    .then(function(j){setOnline(true);return j;},function(e){setOnline(false);throw e;});
}
function setOnline(v){online=v;var d=$('dot');if(d){d.className='dot'+(v?'':' off');$('net').textContent=T(v?'online':'offline');}}
function toast(msg){var t=$('toast');t.textContent=msg;t.style.display='block';clearTimeout(toast.h);toast.h=setTimeout(function(){t.style.display='none';},4000);}

function header(){
  $('hExam').textContent=info?info.exam:'Netice';
  var sub=[];if(paper&&paper.student)sub.push(paper.student);if(info){if(info.className)sub.push(info.className);if(info.teacher)sub.push(info.teacher);}
  $('hSub').textContent=sub.join(' · ');
}

function hello(){
  fetch('/api/hello',{cache:'no-store'}).then(function(r){return r.json();}).then(function(j){info=j;header();
    var t=store('netice.token.'+code);
    if(t&&code){token=t;loadPaper();}else render();
  },function(){render(T('e_net'));});
}

function render(err){
  header();
  $('bar').hidden=!(state==='exam');
  $('timer').hidden=!(state==='exam'&&remaining!=null);
  document.body.className=state==='exam'?'exam':'';
  if(state==='join'){
    var nameField=info&&info.idCheck==='nameStart';
    app.innerHTML='<div class="card"><h1>'+esc(info?info.exam:'')+'</h1><div class="mute">'+esc(info?[info.className,info.minutes>0?T('min',[info.minutes]):T('noTime')].filter(Boolean).join(' · '):'')+'</div>'+
      '<form id="f"><div'+(code?' hidden':'')+'><label for="c">'+T('code')+'</label><input id="c" inputmode="numeric" autocomplete="off" maxlength="6" value="'+esc(code)+'"><div class="hint">'+T('codeHint')+'</div></div>'+
      '<label for="n">'+T('number')+'</label><input id="n" inputmode="numeric" autocomplete="off" maxlength="16" value="'+esc(store('netice.number')||'')+'">'+
      (nameField?'<label for="nm">'+T('name')+'</label><input id="nm" autocomplete="off" maxlength="12">':'')+
      '<div class="err" id="err">'+esc(err||'')+'</div><button class="go" type="submit">'+T('enter')+'</button></form>'+
      '<div class="leaf">🌱 <span>'+T('paper')+'</span></div></div>';
    $('f').onsubmit=function(e){e.preventDefault();join();};
    setTimeout(function(){var n=$('n');if(n&&!n.value)n.focus();},50);
  }else if(state==='pending'||state==='wait'){
    app.innerHTML='<div class="card"><h2>'+T('hello')+(paper&&paper.student?', '+esc(paper.student):'')+'</h2><p>'+T(state==='pending'?'pending':'waitStart')+'</p></div>';
  }else if(state==='rules'){
    var lim=paper.warningLimit;
    app.innerHTML='<div class="card"><h2>'+T('hello')+', '+esc(paper.student)+'</h2><h2>'+T('rulesT')+'</h2><ul class="rules"><li>'+T('r1')+'</li>'+(lim>0?'<li>'+T('r2',[lim])+'</li>':'')+'<li>'+T('r3')+'</li>'+(paper.remaining!=null?'<li>'+T('r4')+'</li>':'')+'<li>'+T('r5')+'</li></ul>'+
      '<button class="go" id="go">'+T(paper.fullscreen?'startFs':'start')+'</button></div>';
    $('go').onclick=function(){fsWanted=paper.fullscreen;if(fsWanted)enterFs();store('netice.started.'+token,'1');state='exam';qStart=Date.now();render();};
  }else if(state==='exam'){
    showPages();
    renderQuestion();
  }else if(state==='done'){
    var r=paper&&paper.result;
    var h='<div class="card" style="text-align:center"><div style="font-size:48px">✅</div><h1>'+T('done')+'</h1><p class="mute">'+T('doneSub')+'</p></div>';
    if(r){
      h+='<div class="card"><div class="big">'+esc(r.score)+' / '+esc(r.max)+'</div><div class="stats"><div class="stat"><b class="ok">'+r.correct+'</b>'+T('correct')+'</div><div class="stat"><b class="no">'+r.wrong+'</b>'+T('wrong')+'</div><div class="stat"><b>'+r.blank+'</b>'+T('blank')+'</div><div class="stat"><b>'+esc(r.net)+'</b>'+T('net')+'</div></div></div>';
      if(r.key){h+='<div class="card"><h2>'+T('key')+'</h2>';r.key.forEach(function(k){var q=paper.questions[k.n-1];var mine=(q?q.marked:[]).map(function(c){return letter(q,c);}).join(',')||'—';h+='<div class="keyrow"><span class="q-no">'+k.n+'</span><span>'+T('your')+': <b class="'+(k.outcome==='correct'?'ok':k.outcome==='blank'?'':'no')+'">'+mine+'</b></span><span>'+T('right')+': <b>'+k.correct.map(function(c){return letter(q,c);}).join(',')+'</b></span></div>';});h+='</div>';}
    }
    h+='<div class="leaf">🌱 <span>'+T('paper')+'</span></div>';
    app.innerHTML=h;$('pages').hidden=true;$('main').className='';
    if(document.fullscreenElement&&document.exitFullscreen)document.exitFullscreen().catch(function(){});
  }
}

function showPages(){
  var p=$('pages');if(!paper||!paper.pages||state!=='exam'){p.hidden=true;$('main').className='';return;}
  if(!p.getAttribute('data-done')){var h='';for(var i=0;i<paper.pages;i++)h+='<img alt="'+esc(T('page',[i+1]))+'" src="/page/'+i+'?t='+encodeURIComponent(token)+'">';p.innerHTML=h;p.setAttribute('data-done','1');}
  p.hidden=false;$('main').className='split';
}
function letter(q,c){if(q&&q.tf)return c===0?T('tfT'):T('tfF');return LETTERS.charAt(c);}

function join(){
  var c=($('c')?$('c').value:code).trim(),n=$('n').value.trim(),nm=$('nm')?$('nm').value.trim():'';
  if(!c||!n)return;
  api('join',{code:c,number:n,name:nm,device:device}).then(function(j){
    if(!j.ok)return render(T('e_'+j.error));
    code=c;token=j.token;store('netice.token.'+code,token);store('netice.number',n);
    loadPaper();
  },function(){render(T('e_net'));});
}

function loadPaper(){
  api('paper',{token:token}).then(function(j){
    if(!j.ok){store('netice.token.'+code,null);token=null;state='join';return render();}
    if(j.pending){state='pending';return render();}
    paper=j;setRemaining(j.remaining);
    if(j.submitted){state='done';return render();}
    if(!j.started){state='wait';return render();}
    if(j.locked){showLocked(true);}
    if(state!=='exam')state=store('netice.started.'+token)?'exam':'rules';
    if(state==='exam'&&fsWanted===false&&paper.fullscreen)fsWanted=true;
    render();
  },function(){render(T('e_net'));});
}

function setRemaining(r){remaining=r;remainAt=Date.now();}
function left(){if(remaining==null)return null;return Math.max(0,remaining-Math.floor((Date.now()-remainAt)/1000));}
function fmt(s){var h=Math.floor(s/3600),m=Math.floor(s%3600/60),x=s%60;return(h?h+':'+String(m).padStart(2,'0'):m)+':'+String(x).padStart(2,'0');}

function answeredCount(){return paper.questions.filter(function(q){return q.marked.length>0;}).length;}

function renderQuestion(){
  var q=paper.questions[cur];if(!q)return;
  var h='<div class="card"><div class="q-top"><span class="q-no">'+q.n+' / '+paper.questions.length+'</span>'+(q.section?'<span class="sec">'+esc(q.section)+'</span>':'')+'</div>';
  if(q.passage)h+='<div class="passage">'+esc(q.passage)+(q.passageImage?'<img class="qimg" alt="" src="/img/'+encodeURIComponent(q.passageImage)+'?t='+encodeURIComponent(token)+'">':'')+'</div>';
  if(q.text)h+='<div class="qtext">'+esc(q.text)+'</div>';
  if(q.items&&q.items.length){h+='<ol class="items" type="I">';q.items.forEach(function(it){h+='<li>'+esc(it)+'</li>';});h+='</ol>';}
  if(q.image)h+='<img class="qimg" alt="" src="/img/'+encodeURIComponent(q.image)+'?t='+encodeURIComponent(token)+'">';
  if(q.multi)h+='<div class="hint">'+T('multi')+'</div>';
  h+='<div class="choices">';
  for(var c=0;c<q.count;c++){
    var on=q.marked.indexOf(c)>=0;
    var label=q.tf?(c===0?T('tfT'):T('tfF')):'';
    var txt=q.choices&&q.choices[c]?esc(q.choices[c]):'';
    var img=q.choiceImages&&q.choiceImages[c]?'<img alt="" src="/img/'+encodeURIComponent(q.choiceImages[c])+'?t='+encodeURIComponent(token)+'">':'';
    h+='<button class="ch'+(on?' on':'')+'" data-c="'+c+'"><span class="l">'+(q.tf?(c===0?'✓':'✗'):LETTERS.charAt(c))+'</span><span>'+(label||txt)+img+'</span></button>';
  }
  h+='</div>';
  if(q.marked.length)h+='<div class="row"><button class="ghost" id="clr">'+T('clear')+'</button></div>';
  h+='<div class="row">'+(paper.allowBack?'<button class="ghost" id="prev"'+(cur===0?' disabled':'')+'>'+T('prev')+'</button>':'')+'<button class="go" style="margin:0" id="next"'+(cur>=paper.questions.length-1?' disabled':'')+'>'+T('next')+'</button></div></div>';
  if(showGrid&&paper.allowBack){h+='<div class="card"><h2>'+T('qs')+'</h2><div class="grid">';paper.questions.forEach(function(x,i){h+='<button class="cell'+(x.marked.length?' a':'')+(i===cur?' cur':'')+'" data-g="'+i+'">'+x.n+'</button>';});h+='</div></div>';}
  app.innerHTML=h;
  Array.prototype.forEach.call(app.querySelectorAll('.ch'),function(b){b.onclick=function(){choose(+b.getAttribute('data-c'));};});
  Array.prototype.forEach.call(app.querySelectorAll('[data-g]'),function(b){b.onclick=function(){go(+b.getAttribute('data-g'));};});
  if($('prev'))$('prev').onclick=function(){go(cur-1);};
  $('next').onclick=function(){go(cur+1);};
  if($('clr'))$('clr').onclick=function(){q.marked=[];send(cur,[]);renderQuestion();};
  $('prog').textContent=T('of',[answeredCount(),paper.questions.length]);
  $('gridBtn').textContent=T('qs');$('gridBtn').hidden=!paper.allowBack;
  $('subBtn').textContent=T('submit');
  setOnline(online);
  tickTimer();
}

function choose(c){
  var q=paper.questions[cur];
  if(q.multi){var i=q.marked.indexOf(c);if(i>=0)q.marked.splice(i,1);else q.marked.push(c);}
  else q.marked=q.marked[0]===c?[]:[c];
  send(cur,q.marked.slice());renderQuestion();
}

function spent(){var ms=Date.now()-qStart;qStart=Date.now();return ms;}
function go(i){if(i<0||i>=paper.questions.length)return;if(!paper.allowBack&&i<cur)return;var ms=spent();if(ms>0)push({t:'event',b:{token:token,type:'time',q:cur,ms:ms}});cur=i;showGrid=false;renderQuestion();window.scrollTo(0,0);}

function send(i,marked){push({t:'answer',b:{token:token,q:i,marked:marked,ms:spent()}});}
function push(item){
  // Aynı sorunun eski cevabı kuyruktan çıkar; yalnız sonuncusu gider.
  if(item.t==='answer')queue=queue.filter(function(x){return !(x.t==='answer'&&x.b.q===item.b.q);});
  queue.push(item);store('netice.queue',JSON.stringify(queue));flush();
}
var flushing=false;
function flush(){
  if(flushing||!queue.length)return;flushing=true;
  var item=queue[0];
  api(item.t,item.b).then(function(j){
    queue.shift();store('netice.queue',JSON.stringify(queue));flushing=false;
    if(j&&!j.ok&&j.error==='locked')showLocked(true);
    if(j&&!j.ok&&j.error==='submitted'){loadPaper();return;}
    flush();
  },function(){flushing=false;setTimeout(flush,3000);});
}

function warn(type){
  if(state!=='exam')return;
  var now=Date.now();if(now-lastWarn<1500)return;lastWarn=now;
  push({t:'event',b:{token:token,type:type,q:cur}});
  var lim=paper.warningLimit;var n=(paper.warnings||0)+1;paper.warnings=n;
  toast(lim>0?T('left',[n,lim]):T('leftNoLimit'));
}
document.addEventListener('visibilitychange',function(){if(document.hidden)warn('hidden');});
window.addEventListener('blur',function(){setTimeout(function(){if(!document.hidden&&!document.hasFocus())warn('blur');},300);});
document.addEventListener('fullscreenchange',function(){if(!document.fullscreenElement&&fsWanted&&state==='exam')warn('fullscreen');});
['copy','cut','paste'].forEach(function(ev){document.addEventListener(ev,function(e){if(state==='exam'){e.preventDefault();warn(ev==='paste'?'paste':'copy');}});});
document.addEventListener('contextmenu',function(e){if(state==='exam'){e.preventDefault();}});
document.addEventListener('keydown',function(e){if(state!=='exam')return;var k=(e.key||'').toLowerCase();if(k==='printscreen'||((e.ctrlKey||e.metaKey)&&(k==='p'||k==='s'||k==='c'||k==='u'))){e.preventDefault();warn('print');}});
function enterFs(){var d=document.documentElement;var f=d.requestFullscreen||d.webkitRequestFullscreen;if(f)try{var p=f.call(d);if(p&&p.catch)p.catch(function(){});}catch(e){}}

function showLocked(v){
  var ov=$('ov');
  if(v){$('ovc').innerHTML='<div style="font-size:42px;text-align:center">🔒</div><h2 style="text-align:center">'+T('locked')+'</h2><p>'+T('lockedB')+'</p>';ov.className='overlay show';}
  else ov.className='overlay';
}

$('gridBtn').onclick=function(){showGrid=!showGrid;renderQuestion();};
$('subBtn').onclick=function(){
  var blank=paper.questions.length-answeredCount();
  $('ovc').innerHTML='<h2>'+T('confirmT')+'</h2><p>'+(blank?T('confirmB',[blank]):T('confirmAll'))+'</p><p class="mute">'+T('confirmNo')+'</p><div class="row"><button class="ghost" id="cNo">'+T('no')+'</button><button class="go" style="margin:0" id="cYes">'+T('yes')+'</button></div>';
  $('ov').className='overlay show';
  $('cNo').onclick=function(){$('ov').className='overlay';};
  $('cYes').onclick=function(){$('cYes').disabled=true;submitNow();};
};
function submitNow(){
  var ms=spent();if(ms>0)push({t:'event',b:{token:token,type:'time',q:cur,ms:ms}});
  var wait=function(){if(queue.length){flush();return setTimeout(wait,500);}
    api('submit',{token:token}).then(function(j){$('ov').className='overlay';paper.result=j.result;state='done';fsWanted=false;render();},function(){setTimeout(wait,2000);});};
  wait();
}

function tickTimer(){
  var t=$('timer');var s=left();
  if(s==null||state!=='exam'){t.hidden=true;return;}
  t.hidden=false;t.textContent=fmt(s);t.className=s<=60?'low':'';
}
setInterval(tickTimer,1000);

setInterval(function(){
  if(!token||state==='join'||state==='done')return;
  api('event',{token:token,type:'ping'}).then(function(j){
    if(!j.ok){if(j.error==='token'){store('netice.token.'+code,null);token=null;state='join';render();}return;}
    if(j.remaining!=null)setRemaining(j.remaining);
    if(state==='pending'&&!j.pending){loadPaper();return;}
    if(state==='wait'&&j.started){loadPaper();return;}
    if(j.submitted&&state==='exam'){toast(T('timeUp'));loadPaper();return;}
    if(state==='exam'){paper.warnings=j.warnings;showLocked(j.locked);if(j.paused)toast(T('paused'));}
    flush();
  },function(){});
},5000);

render();hello();
})();
</script>
</body>
</html>
''';
