:::bilgi Bu mövzuda nə öyrənəcəksiniz
- Magistratura və dövlət qulluğu imtahanlarında məntiq tapşırıqlarının növləri
- Ədədi ardıcıllıqlarda qanunauyğunluq axtarmağın sistemli alqoritmi
- Hərfi ardıcıllıqlar və kodlaşdırma (Azərbaycan əlifbası əsasında)
- Söz və ədəd analogiyaları, "artıq olanı tapın" tapşırıqları
- Məntiqi nəticə: sillogizm, "əgər ..., onda ..." müddəaları, inkar
- Sıralama, doğru–yalan tapmacaları, saat və təqvim məsələləri
- Sözlü məsələlər: yaş, faiz, hərəkət, çoxluqlar
:::

## 1. Məntiq bölməsi: nə və niyə yoxlanılır

DİM-in magistraturaya qəbul imtahanında və dövlət qulluğuna qəbul üzrə test imtahanında məntiq ayrıca bölmə kimi verilir. Bu tapşırıqlar konkret fənn biliyini deyil, **analitik düşünmə** bacarığını yoxlayır: qanunauyğunluğu görmək, məlumatı təhlil etmək, verilənlərdən düzgün nəticə çıxarmaq, sadə riyazi modellər qurmaq. Tapşırıqların sayı, vaxt və bal hesablanma qaydası hər il DİM-in rəsmi sənədlərində (imtahan proqramı və elanlar) dərc olunur, ona görə imtahan ilinin sənədlərini mütləq yoxlayın.

Məntiq tapşırıqlarını şərti olaraq beş qrupa bölmək olar:

| Qrup | Nümunə |
|---|---|
| Ədədi ardıcıllıqlar | 2, 6, 7, 21, 22, ? |
| Hərfi ardıcıllıqlar, kodlaşdırma | A, C, D, Ə, ? |
| Analogiya və təsnifat | həkim : xəstəxana = müəllim : ? |
| Məntiqi nəticə | "Əgər ..., onda ..." |
| Sözlü məsələlər və tapmacalar | yaş, faiz, sıralama, doğru–yalan |

Bu bölmədə yaxşı nəticə əldə etmək üçün dahi olmaq lazım deyil – tapşırıq tipləri məhduddur və hər biri üçün sınaqdan keçmiş həll alqoritmi var. Məşq etdikcə tanıma sürəti artır.

İmtahan məsləhəti: məntiq bölməsində vaxt ən qiymətli resursdur; bir tapşırığa 2 dəqiqədən çox vaxt sərf etməyin, onu işarələyib sonra qayıdın.

## 2. Ədədi ardıcıllıqlar

### Qanunauyğunluq axtarışının alqoritmi

Ardıcıllıq qarşısında aşağıdakı addımları ardıcıl yoxlayın:

1. **Fərqlər**: qonşu hədlərin fərqi sabitdirsə – arifmetik qayda (2, 5, 8, 11 → +3).
2. **Nisbətlər**: nisbət sabitdirsə – həndəsi qayda (3, 6, 12, 24 → ×2).
3. **Fərqlərin fərqi**: fərqlər özləri ardıcıllıq təşkil edir (fərqlər 1, 2, 3, 4 və ya 4, 8, 16).
4. **Tanınmış ardıcıllıqlar**: kvadratlar (1, 4, 9, 16), kublar (1, 8, 27), sadə ədədlər (2, 3, 5, 7, 11), Fibonaççi (1, 1, 2, 3, 5, 8).
5. **Növbələşən ardıcıllıqlar**: tək və cüt yerlərdəki hədlər ayrı-ayrı qaydaya tabedir.
6. **Mürəkkəb qaydalar**: ×a + b (5, 11, 23, 47 → ×2 + 1), növbələşən əməllər (×3, +1, ×3, +1).

Çox vaxt ardıcıllığın böyüməsinin xarakteri ipucu verir: hədlər yavaş və bərabər artırsa – toplama; sürətlə artırsa – vurma və ya qüvvət; bir artıb bir azalırsa – növbələşmə.

:::ornek Nümunə 1 — fərqlərin ardıcıllığı
Ardıcıllığı davam etdirin: 3, 4, 7, 12, 19, ?
A) 26
B) 28
C) 30
D) 24
E) 31
---
Fərqlər: 1, 3, 5, 7 – ardıcıl tək ədədlər. Növbəti fərq 9-dur: 19 + 9 = 28. Cavab **B**. 26 fərqi 7 təkrar götürəndə alınır. Yoxlama üçün başqa yanaşma: hədlər n^2 + 3 qaydasına uyğundur (0 + 3, 1 + 3, 4 + 3, 9 + 3, 16 + 3, 25 + 3 = 28).
:::

:::ornek Nümunə 2 — növbələşən əməllər
Ardıcıllığı davam etdirin: 4, 8, 6, 12, 10, 20, ?
A) 40
B) 22
C) 18
D) 16
E) 24
---
Əməllər növbələşir: ×2, −2, ×2, −2, ×2. Yoxlama: 4·2 = 8, 8 − 2 = 6, 6·2 = 12, 12 − 2 = 10, 10·2 = 20. Növbəti əməl −2-dir: 20 − 2 = 18. Cavab **C**. 40 növbəni pozaraq yenidən 2-yə vurmaqdır.
:::

:::ornek Nümunə 3 — iki ardıcıllığın növbələşməsi
Ardıcıllığı davam etdirin: 2, 20, 4, 17, 8, 14, ?
A) 11
B) 12
C) 10
D) 16
E) 32
---
Tək yerlərdə: 2, 4, 8 – hər dəfə ikiqat artır; cüt yerlərdə: 20, 17, 14 – hər dəfə 3 azalır. Növbəti (7-ci) hədd tək yerdədir: 8·2 = 16. Cavab **D**. 11 cüt yerdəki ardıcıllığın növbəti həddidir, lakin o, 8-ci yerdə gələcək; 10 isə tək yerlərdə +2 qaydasını güman etməkdir.
:::

:::dikkat Diqqət: qaydanı bütün hədlərdə yoxlayın
İlk iki-üç hədd üçün işləyən qayda bütün ardıcıllıq üçün doğru olmaya bilər. Məsələn, 2, 4, 8, 14 ardıcıllığında "×2" qaydası ilk üç hədd üçün işləyir, amma 8·2 = 16 ≠ 14. Əslində fərqlər 2, 4, 6-dır və növbəti hədd 22-dir. Cavabı seçməzdən əvvəl qaydanı ardıcıllığın hər həddində sınayın.
:::

İmtahan məsləhəti: ardıcıllığın altına fərqləri, lazım gəlsə, fərqlərin fərqlərini yazın – bu, ən çox rast gəlinən qaydaların yarısını dərhal üzə çıxarır.

## 3. Hərfi ardıcıllıqlar və kodlaşdırma

Hərfi tapşırıqlarda hərfləri əlifbadakı sıra nömrələri ilə əvəz edib ədədi ardıcıllıq kimi işləmək ən etibarlı üsuldur. Azərbaycan əlifbası 32 hərfdən ibarətdir:

| Sıra | Hərflər |
|---|---|
| 1–8 | A, B, C, Ç, D, E, Ə, F |
| 9–16 | G, Ğ, H, X, I, İ, J, K |
| 17–24 | Q, L, M, N, O, Ö, P, R |
| 25–32 | S, Ş, T, U, Ü, V, Y, Z |

Bu sırada latın əlifbasından fərqli yerlər xüsusilə vacibdir: Ç C-dən sonra, Ə E-dən sonra, Ğ G-dən sonra, X H-dan sonra, I İ-dən əvvəl, Q K-dan sonra, Ö O-dan sonra, Ş S-dən sonra, Ü U-dan sonra gəlir.

:::ornek Nümunə 4 — hərfi ardıcıllıq
Azərbaycan əlifbası əsasında ardıcıllığı davam etdirin: B, Ç, E, F, ?
A) Ğ
B) G
C) H
D) Ə
E) X
---
Sıra nömrələri: B – 2, Ç – 4, E – 6, F – 8. Hər dəfə bir hərf buraxılır, növbəti nömrə 10-dur: Ğ. Cavab **A**. G (9) buraxılan hərfdir, H (11) isə iki addım atmaqdır. Latın əlifbası ilə düşünən namizəd "Ç" və "Ğ" hərflərini nəzərə almaya bilər.
:::

:::ornek Nümunə 5 — kodlaşdırma
Hər hərf əlifbada özündən əvvəl gələn hərflə əvəz olunursa, "DƏNİZ" sözü necə kodlaşdırılar?
A) ÇENIY
B) CƏNIY
C) ÇEMIY
D) ÇEMİY
E) ÇƏMIY
---
D-dən əvvəl Ç, Ə-dən əvvəl E, N-dən əvvəl M, İ-dən əvvəl I, Z-dən əvvəl Y gəlir: DƏNİZ → ÇEMIY. Cavab **C**. "N"-i dəyişməmək (A), İ-ni olduğu kimi saxlamaq (D) və Ə-ni dəyişməmək (E) tipik səhvlərdir.
:::

İmtahan məsləhəti: kodlaşdırma tapşırığında əvvəlcə bir hərfi kodlaşdırıb variantlarla müqayisə edin – çox vaxt iki hərf bütün səhv variantları atmağa kifayət edir.

## 4. Analogiya və təsnifat

**Analogiya** tapşırığında "A : B = C : ?" formasında birinci cütlüyün əlaqəsi ikinci cütlüyə köçürülür. Ən çox rast gəlinən əlaqə növləri:

| Əlaqə | Nümunə |
|---|---|
| Peşə – iş yeri | aşpaz : mətbəx |
| Peşə – alət | rəssam : fırça |
| Cihaz – ölçdüyü kəmiyyət | tərəzi : kütlə |
| Hissə – bütöv | səhifə : kitab |
| Səbəb – nəticə | yağış : sel |
| Canlı – yaşayış yeri | arı : pətək |
| Sinonim/antonim | cəsur : qorxaq |
| Ədəd – qüvvət | 4 : 16 |

Əlaqəni **bir cümlə** ilə ifadə edin: "aşpaz mətbəxdə işləyir". Sonra variantları həmin cümləyə yerləşdirin. Bir neçə variant uyğun gəlirsə, cümləni dəqiqləşdirin.

**Təsnifat** ("artıq olanı tapın") tapşırığında dörd elementi birləşdirən ümumi əlaməti tapmaq lazımdır. Əlamət birmənalı olmalıdır.

:::ornek Nümunə 6 — analogiya
Rəssam : fırça = Cərrah : ?
A) xəstəxana
B) xəstə
C) neştər
D) əməliyyat
E) həkim
---
Əlaqə "peşə sahibi – əsas iş aləti"dir: rəssam fırça ilə, cərrah neştərlə işləyir. Cavab **C**. "Xəstəxana" iş yeri, "xəstə" işin obyekti, "əməliyyat" fəaliyyətin özü, "həkim" isə ümumi peşə adıdır.
:::

:::ornek Nümunə 7 — təsnifat
Hansı söz digərləri ilə eyni qrupa aid deyil?
A) Kür
B) Araz
C) Tərtər
D) Göygöl
E) Samur
---
Kür, Araz, Tərtər və Samur çaylardır, Göygöl isə göldür. Cavab **D**. Bu tapşırıq ümumi biliyə də əsaslanır; təsnifat tapşırıqlarında əlamət çox vaxt "eyni növə aid olmaq" olur.
:::

İmtahan məsləhəti: analogiyada çeldiricilər adətən birinci cütlüklə "bir növ əlaqəsi olan", amma əlaqə növü fərqli sözlərdir – əlaqənin istiqamətinə və növünə diqqət edin.

## 5. Məntiqi nəticə

### Sillogizm

Sillogizm iki müddəadan nəticə çıxarmaqdır. Əsas sxem: "Bütün A-lar B-dir. X A-dır. Deməli, X B-dir." Çoxluqlar dilində: A çoxluğu B-nin içindədir, X A-ya daxildirsə, B-yə də daxildir. Lakin "Bütün A-lar B-dir" müddəasının tərsi – "Bütün B-lər A-dır" – doğru olmaya bilər. "Bəzi" ifadəsi "ən azı bir" deməkdir.

### "Əgər P, onda Q" müddəası

| Verilən | Nəticə |
|---|---|
| P doğrudur | Q doğrudur |
| Q yalandır | P yalandır |
| Q doğrudur | P haqqında nəticə yoxdur |
| P yalandır | Q haqqında nəticə yoxdur |

Son iki sətir məntiq bölməsində ən çox istifadə olunan tələdir.

### İnkar

| İfadə | İnkarı |
|---|---|
| Bütün A-lar B-dir | Ən azı bir A B deyil |
| Heç bir A B deyil | Ən azı bir A B-dir |
| P və Q | P deyil və ya Q deyil |
| P və ya Q | P deyil və Q deyil |

:::ornek Nümunə 8 — şərti müddəa
"Əgər Səbinə imtahana yaxşı hazırlaşıbsa, o, yüksək bal toplayacaq." Səbinə yüksək bal toplamadı. Hansı nəticə mütləq doğrudur?
A) Səbinə imtahana yaxşı hazırlaşıb.
B) İmtahan çətin olub.
C) Səbinə imtahana yaxşı hazırlaşmayıb.
D) Səbinə imtahana gəlməyib.
E) Nəticə çıxarmaq olmaz.
---
P – "yaxşı hazırlaşıb", Q – "yüksək bal toplayacaq". Q yalandır, deməli, P də yalandır: Səbinə yaxşı hazırlaşmayıb. Cavab **C**. "İmtahan çətin olub" və "gəlməyib" verilənlərdə əsaslandırılmayan əlavə fərziyyələrdir.
:::

:::ornek Nümunə 9 — inkar
"Bu qrupda bütün tələbələr ingilis dilini bilir" ifadəsi yalandırsa, hansı fikir mütləq doğrudur?
A) Qrupda heç kim ingilis dilini bilmir.
B) Qrupda ingilis dilini bilməyən ən azı bir tələbə var.
C) Qrupda tələbələrin yarısı ingilis dilini bilir.
D) Qrupda heç kim alman dilini bilmir.
E) Qrupdakı bütün tələbələr alman dilini bilir.
---
"Bütün ... bilir" ifadəsinin yalan olması üçün bir istisna kifayətdir: ən azı bir tələbə ingilis dilini bilmir. Cavab **B**. "Heç kim bilmir" daha güclü iddiadır və mütləq doğru deyil – bəlkə yalnız bir tələbə bilmir. Alman dili haqqında variantlar verilənlərlə bağlı deyil.
:::

:::dikkat Diqqət: "nəticədən səbəbə" səhvi
"Əgər P, onda Q" və "Q doğrudur" faktından "P doğrudur" nəticəsini çıxarmaq məntiqi səhvdir. "Əgər elektrik kəsilsə, işıq sönür. İşıq söndü" – lampa yanmış da ola bilər. Belə tapşırıqlarda düzgün cavab adətən "müəyyən etmək olmaz" variantıdır.
:::

İmtahan məsləhəti: məntiqi nəticə tapşırığında yalnız verilənlərdən istifadə edin; həyatda doğru olan, lakin mətndə olmayan fikir "mütləq doğru" deyil.

## 6. Sıralama, tapmacalar, saat və təqvim

### Sıralama məsələləri

Şərtləri xətt üzərində və ya cədvəldə qeyd edin. Ən sərt şərtdən başlayın ("sonuncudur", "bilavasitə yanındadır"), sonra nisbi şərtlərə ("qabaqdadır", "hündürdür") keçin. Bəzən şərtlər sıranı tam müəyyən etmir – onda "müəyyən etmək olmaz" cavabı doğru ola bilər.

### Doğru–yalan tapmacaları

Hər ehtimalı ayrıca fərz edin və hər şəxsin ifadəsinin doğru və ya yalan olduğunu yoxlayın. Şərtə ("yalnız biri doğru deyir") uyğun gələn yeganə ehtimal cavabdır.

:::ornek Nümunə 10 — doğru–yalan
Üç qardaşdan biri vazanı sındırıb. Elvin: "Vazanı Fərid sındırıb." Fərid: "Elvin yalan deyir." Kənan: "Mən sındırmamışam." Yalnız biri yalan deyirsə, vazanı kim sındırıb?
A) Elvin
B) Fərid
C) Kənan
D) Elvin və Kənan
E) Müəyyən etmək olmaz
---
Elvin və Fəridin ifadələri bir-birinə ziddir, ona görə onlardan biri mütləq yalan deyir. Yalnız bir yalançı olduğuna görə Kənan doğru deyir – o sındırmayıb. Əgər Elvin yalan deyirsə, Fərid sındırmayıb, Kənan da sındırmayıb, onda sındıran Elvindir – şərtə uyğundur. Əgər Fərid yalan deyirsə, Elvin doğru deyir və sındıran Fəriddir – bu da şərtə uyğundur. İki ehtimal qalır, ona görə cavab **E**. Bu nümunə göstərir ki, bütün ehtimallar yoxlanılmadan cavab seçmək olmaz.
:::

### Saat və təqvim

Saat əqrəbi saatda 30°, dəqiqədə 0,5°; dəqiqə əqrəbi dəqiqədə 6° hərəkət edir. Əqrəblər arasındakı bucaq: |30·H − 5,5·M|, burada H – saat, M – dəqiqədir (alınan bucaq 180°-dən böyükdürsə, 360°-dən çıxılır). Təqvim məsələlərində günlərin sayı 7-yə bölünür və qalıq qədər gün irəli sayılır.

:::ornek Nümunə 11 — saat bucağı
Saat 9:00-da əqrəblər arasındakı kiçik bucaq neçə dərəcədir?
A) 60°
B) 120°
C) 270°
D) 90°
E) 45°
---
|30·9 − 5,5·0| = 270°. Bu, 180°-dən böyükdür, kiçik bucaq 360° − 270° = 90°-dir. Cavab **D**. 270° böyük bucaqdır – sual "kiçik bucağı" soruşur.
:::

İmtahan məsləhəti: tapmaca tipli tapşırıqlarda kiçik cədvəl çəkin – sətirlərdə ehtimallar, sütunlarda şəxslər; doğru/yalanı "D" və "Y" hərfləri ilə qeyd edin.

## 7. Sözlü məsələlər

Sözlü məsələlərdə əsas iş riyazi model qurmaqdır: məchulu seçmək, şərtləri tənliyə çevirmək və tapılan cavabı şərtdə yoxlamaq.

| Məsələ tipi | Əsas düstur və ya üsul |
|---|---|
| Yaş | hər iki şəxsə eyni illər əlavə olunur |
| Faiz, endirim | ilkin qiymət = son qiymət / (1 − p/100) |
| Hərəkət (qarşı-qarşıya) | t = S / (v1 + v2) |
| Hərəkət (eyni istiqamətdə) | t = S / (v1 − v2) |
| İş | birgə məhsuldarlıq = 1/t1 + 1/t2 |
| Çoxluqlar | n(A ∪ B) = n(A) + n(B) − n(A ∩ B) |

:::ornek Nümunə 12 — çoxluqlar
Konfransın 50 iştirakçısından 32-si çay, 26-sı qəhvə içdi; hər ikisini 14 nəfər içdi. Heç birini içməyən neçə nəfər var?
A) 6
B) 8
C) 4
D) 10
E) 18
---
Ən azı birini içənlər: 32 + 26 − 14 = 44. Heç birini içməyənlər: 50 − 44 = 6. Cavab **A**. Hər ikisini içənləri çıxmamaq 58 > 50 kimi mümkün olmayan nəticə verir – bu, düsturun vacibliyini göstərir.
:::

:::ornek Nümunə 13 — yaş məsələsi
Ana 36, qızı 8 yaşındadır. Neçə ildən sonra ananın yaşı qızının yaşından 3 dəfə çox olacaq?
A) 4
B) 8
C) 6
D) 12
E) 2
---
x ildən sonra: 36 + x = 3(8 + x) ⇒ 36 + x = 24 + 3x ⇒ 2x = 12 ⇒ x = 6. Yoxlama: 42 və 14, 42 = 3·14. Cavab **C**. Yaş fərqi (28) həmişə sabit qalır: ana qızından 3 dəfə böyük olanda fərq qızın yaşının 2 mislinə bərabər olmalıdır, yəni qız 14 yaşında olacaq.
:::

İmtahan məsləhəti: sözlü məsələdə cavab variantlarını şərtdə yoxlamaq (əks yoxlama) çox vaxt tənlik qurmaqdan daha sürətlidir.

## 8. Ümumi cədvəl

| Tapşırıq tipi | Birinci addım |
|---|---|
| Ədədi ardıcıllıq | fərqləri yazın |
| Hərfi ardıcıllıq | hərfləri sıra nömrələrinə çevirin |
| Kodlaşdırma | bir-iki hərfi yoxlayıb variantları atın |
| Analogiya | əlaqəni bir cümlə ilə ifadə edin |
| Təsnifat | dörd elementi birləşdirən əlaməti tapın |
| Məntiqi nəticə | yalnız verilənlərdən istifadə edin |
| Sıralama | ən sərt şərtdən başlayın |
| Doğru–yalan | hər ehtimalı ayrıca fərz edin |
| Sözlü məsələ | model qurun və ya variantları yoxlayın |

:::akilda Yadda saxlayın
- Fərqlər → nisbətlər → fərqlərin fərqi → növbələşmə → ×a + b.
- Qaydanı bütün hədlərdə yoxlayın.
- Azərbaycan əlifbasında K-dan sonra Q, İ-dən sonra J gəlir.
- "Əgər P, onda Q" + "Q deyil" ⇒ "P deyil"; "Q" ⇒ heç nə.
- "Bütün" ifadəsinin inkarı "ən azı biri ... deyil".
- n(A ∪ B) = n(A) + n(B) − n(A ∩ B).
- Kiçik bucaq soruşulanda 180°-dən böyük bucağı 360°-dən çıxın.
:::

## 9. Tapşırıq növləri və həll strategiyaları

**Sürət və dəqiqlik balansı.** Məntiq tapşırıqları adətən qısadır, amma tələsik oxunan şərt səhvə aparır. Şərtdəki "mütləq", "ola bilər", "yalnız", "ən azı" kimi sözlərin altından xətt çəkin.

**Əks yoxlama.** Ardıcıllıq və sözlü məsələlərdə hər variantı şərtə qoymaq bəzən qanunauyğunluğu axtarmaqdan daha sürətlidir. Xüsusilə variantlar arasında böyük fərq varsa, təxmini hesablama ilə səhv variantları atın.

**"Müəyyən etmək olmaz" variantı.** Bu variant həm tələ, həm də düzgün cavab ola bilər. Onu yalnız bütün ehtimalları yoxladıqdan və birdən çox ehtimalın şərtə uyğun gəldiyini gördükdən sonra seçin.

**Şəxsi bilikdən uzaq durun.** Məntiqi nəticə tapşırıqlarında müddəalar real həyatla uyğun gəlməsə belə (məsələn, "Bütün quşlar üzə bilir"), nəticə yalnız verilənlərə əsasən çıxarılır.

**Vaxt planı.** Əvvəlcə tanış tipli tapşırıqları həll edin, sonra qalanlara qayıdın. Son dəqiqələrdə cavabsız tapşırıq qoymayın – qaydalar barədə imtahan ilinin rəsmi təlimatını oxuyun.

:::dayanak Mənbələr
- Dövlət İmtahan Mərkəzi: magistraturaya qəbul imtahanının proqramı və test tapşırıqlarının nümunələri (dim.gov.az)
- Dövlət İmtahan Mərkəzi: dövlət qulluğuna qəbul üzrə test imtahanının proqramı
- Məntiq və riyazi məntiq üzrə ali məktəb dərslikləri (sillogizm, mühakimələr, inkar)
- Bütün tapşırıqlar və nümunələr bu dərs üçün özgün tərtib olunub; imtahanın cari quruluşunu DİM-in rəsmi sənədlərindən yoxlayın.
:::
