// Netice Akademi bölüm adları (tool/video/akademi_<dil>.json'dan üretildi:
// python3 tool/video/akademi_bolumler_dart.py). Bilgisayardaki video listesinde gösterilir.

/// Dil -> 13 bölüm adı (1'den başlayarak sırayla).
const akademiChapterNames = <String, List<String>>{
  'tr': ["Başlarken", "Sınıflar ve öğrenciler", "Sınav oluşturma", "Soru bankası ve kitapçık", "Formları yazdırma", "Kâğıtları okutma", "Sonuçlar ve sınav analizi", "Öğrenci ve veli raporları", "Sınıf ve okul analizi", "Dönem ve yıl sonu", "İlkokul için çocuk dostu", "Bilgisayar ve verileriniz", "Netice Pro", "Yarışma başlat"],
  'en': ["Getting started", "Classes and students", "Creating exams", "Question bank and booklets", "Printing forms", "Scanning sheets", "Results and exam analysis", "Student and parent reports", "Class and school analysis", "End of term and end of year", "Child-friendly for primary school", "Your computer and your data", "Netice Pro", "Start a quiz"],
  'de': ["Erste Schritte", "Klassen und Schüler", "Prüfung erstellen", "Fragenbank und Aufgabenhefte", "Bögen drucken", "Bögen auswerten", "Ergebnisse und Prüfungsanalyse", "Berichte für Schüler und Eltern", "Klassen- und Schulanalyse", "Halbjahres- und Schuljahresende", "Kinderfreundlich für die Grundschule", "Computer und Ihre Daten", "Netice Pro", "Quiz starten"],
  'fr': ["Premiers pas", "Classes et élèves", "Créer une évaluation", "Banque de questions et sujets", "Imprimer les grilles", "Corriger les copies", "Résultats et analyse de l'évaluation", "Rapports pour élèves et parents", "Analyse de la classe et de l'établissement", "Fin de période et fin d'année", "Adapté aux enfants du primaire", "L'ordinateur et vos données", "Netice Pro", "Lancer un quiz"],
  'es': ["Primeros pasos", "Clases y alumnos", "Crear un examen", "Banco de preguntas y cuadernillos", "Imprimir hojas", "Escanear las hojas", "Resultados y análisis del examen", "Informes para alumnos y familias", "Análisis de clase y de centro", "Fin de trimestre y de año", "Infantil para primaria", "Tu computadora y tus datos", "Netice Pro", "Iniciar concurso"],
  'it': ["Per iniziare", "Classi e studenti", "Creare una prova", "Banca domande e fascicoli", "Stampare i fogli", "Correggere i fogli", "Risultati e analisi della verifica", "Report per studenti e genitori", "Analisi della classe e della scuola", "Fine periodo e fine anno", "A misura di bambino per la primaria", "Il computer e i tuoi dati", "Netice Pro", "Avvia una sfida"],
  'pt': ["Primeiros passos", "Turmas e alunos", "Criar prova", "Banco de questões e cadernos", "Imprimir formulários", "Ler as folhas", "Resultados e análise da prova", "Relatórios para alunos e responsáveis", "Análise da turma e da escola", "Fim do período e do ano", "Para os anos iniciais, feito para crianças", "O computador e seus dados", "Netice Pro", "Iniciar disputa"],
  'ru': ["Начало работы", "Классы и ученики", "Создание теста", "Банк вопросов и буклеты", "Печать бланков", "Сканирование бланков", "Результаты и анализ теста", "Отчёты для учеников и родителей", "Анализ класса и школы", "Конец полугодия и учебного года", "Детский режим для начальной школы", "Компьютер и ваши данные", "Netice Pro", "Начать викторину"],
  'ar': ["البداية", "الصفوف والطلاب", "إنشاء اختبار", "بنك الأسئلة والنماذج", "طباعة الأوراق", "تصحيح الأوراق", "النتائج وتحليل الاختبار", "تقارير الطالب وولي الأمر", "تحليل الصف والمدرسة", "نهاية الفصل والسنة", "مناسب لأطفال المرحلة الابتدائية", "الحاسوب وبياناتك", "Netice Pro", "ابدأ مسابقة"],
  'az': ["Başlanğıc", "Siniflər və şagirdlər", "İmtahan yaratmaq", "Sual bankı və kitabça", "Vərəqləri çap etmək", "Vərəqləri oxutmaq", "Nəticələr və imtahan təhlili", "Şagird və valideyn hesabatları", "Sinif və məktəb təhlili", "Yarımil və il sonu", "İbtidai sinif üçün uşaqlara uyğun", "Kompüter və məlumatlarınız", "Netice Pro", "Yarış başlat"],
  'zh': ["入门", "班级和学生", "创建考试", "题库与组卷", "打印答题卡", "批改答题卡", "成绩和考试分析", "学生和家长报告", "班级和学校分析", "学期末和学年末", "适合小学生的设计", "电脑与你的数据", "Netice Pro", "开始竞赛"],
  'ja': ["はじめに", "クラスと生徒", "テストの作成", "問題バンクと冊子", "シートの印刷", "答案の読み取り", "結果とテスト分析", "生徒・保護者向けレポート", "クラスと学校の分析", "学期末と年度末", "小学校向けのやさしい機能", "パソコンとデータ", "Netice Pro", "クイズ大会を始める"],
  'ko': ["시작하기", "반과 학생", "시험 만들기", "문항 은행과 문제지", "답안지 인쇄", "답안지 스캔", "결과와 시험 분석", "학생 및 학부모 보고서", "반 및 학교 분석", "학기말과 학년말", "초등학생 친화 기능", "컴퓨터와 데이터", "Netice Pro", "퀴즈 대회 시작"],
  'hi': ["शुरुआत", "कक्षाएँ और छात्र", "परीक्षा बनाना", "प्रश्न बैंक और पुस्तिकाएँ", "फ़ॉर्म प्रिंट करना", "शीटें स्कैन करना", "परिणाम और परीक्षा विश्लेषण", "छात्र और अभिभावक रिपोर्ट", "कक्षा और स्कूल विश्लेषण", "सत्र और वर्ष का अंत", "प्राथमिक कक्षाओं के लिए बच्चों के अनुकूल", "कंप्यूटर और आपका डेटा", "Netice Pro", "प्रतियोगिता शुरू करें"],
  'id': ["Memulai", "Kelas dan siswa", "Membuat ujian", "Bank soal dan buklet", "Mencetak formulir", "Memindai lembar jawaban", "Hasil dan analisis ujian", "Laporan siswa dan orang tua", "Analisis kelas dan sekolah", "Akhir semester dan akhir tahun", "Ramah anak untuk SD", "Komputer dan data Anda", "Netice Pro", "Mulai kompetisi"],
};

/// Dil -> Akademi'nin adı ve alt başlığı.
const akademiTitles = <String, List<String>>{
  'tr': ["Netice Akademi", "Baştan sona kullanım eğitimi"],
  'en': ["Netice Akademi", "The complete training, start to finish"],
  'de': ["Netice Akademie", "Die komplette Schulung von A bis Z"],
  'fr': ["Netice Akademi", "Formation complète à l'utilisation"],
  'es': ["Netice Akademi", "Formación de uso de principio a fin"],
  'it': ["Netice Akademi", "Guida completa all'uso, passo dopo passo"],
  'pt': ["Netice Akademi", "Treinamento completo de uso"],
  'ru': ["Netice Akademi", "Полное обучение работе с приложением"],
  'ar': ["أكاديمية Netice", "دليل الاستخدام من البداية إلى النهاية"],
  'az': ["Netice Akademi", "Başdan sona istifadə təlimi"],
  'zh': ["Netice Akademi", "从头到尾的使用教程"],
  'ja': ["Netice Akademi", "はじめから最後まで使い方講座"],
  'ko': ["Netice Akademi", "처음부터 끝까지 사용법 교육"],
  'hi': ["Netice Akademi", "शुरू से अंत तक उपयोग प्रशिक्षण"],
  'id': ["Netice Akademi", "Pelatihan penggunaan dari awal sampai akhir"],
};
