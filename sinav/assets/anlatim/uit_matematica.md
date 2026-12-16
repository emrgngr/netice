:::bilgi Che cosa imparerai
- Che cosa chiedono la seconda prova di matematica del liceo scientifico e la sezione di matematica dei TOLC
- Come si studia una funzione: dominio, composizione, inversa, limiti, asintoti
- Le regole di derivazione e il loro uso per tangenti, massimi, minimi e monotonia
- Integrali indefiniti e definiti, calcolo di aree, integrazione per parti
- Probabilità classica, evento contrario, probabilità condizionata e calcolo combinatorio
- Geometria analitica: rette, distanze, circonferenza e parabola; esponenziali, logaritmi e disequazioni
:::

## 1. Le prove: Maturità e TOLC

Al **liceo scientifico** la matematica è la disciplina della **seconda prova scritta**: tradizionalmente il candidato sceglie uno fra due problemi e alcuni quesiti fra quelli proposti, con argomenti che vanno dallo studio di funzione al calcolo integrale, dalla geometria analitica alla probabilità. Le scelte di dettaglio (numero di quesiti, durata, strumenti di calcolo ammessi) sono fissate dai quadri di riferimento e dall'ordinanza annuale: verificali per la tua sessione. Dal 2026 il colloquio verte su quattro discipline fissate ogni anno dal Ministero; allo scientifico tra queste figura spesso la matematica.

Nei **TOLC** del CISIA la matematica è una sezione a tempo con domande a **cinque opzioni**, una sola corretta. Nel TOLC-I (Ingegneria), per esempio, ci sono 20 quesiti di matematica in 50 minuti, insieme a logica, scienze e comprensione verbale; la risposta corretta vale +1, quella non data 0 e quella errata −0,25. La **calcolatrice non è ammessa**: i numeri sono scelti per essere gestibili a mano. Ogni TOLC (E, S, B, F…) ha una propria struttura: consulta il syllabus ufficiale del test che devi sostenere.

Consiglio per l'esame: nei TOLC conviene saltare un quesito lungo e tornare se resta tempo nella sezione; dentro una sezione puoi muoverti liberamente, ma alla scadenza del tempo la sezione si chiude.

## 2. Funzioni: dominio, composizione, inversa

Il **dominio** è l'insieme dei valori di x per cui l'espressione ha senso nei reali. Tre regole bastano nella maggior parte dei casi:
- radice di indice pari: radicando ≥ 0;
- logaritmo: argomento > 0 (e base positiva e diversa da 1);
- frazione: denominatore ≠ 0.

La **composizione** (g∘f)(x) = g(f(x)) applica prima f e poi g; in generale g∘f ≠ f∘g. La **funzione inversa** esiste se f è biiettiva: si scrive y = f(x), si ricava x e si scambiano le lettere. Il grafico dell'inversa è il simmetrico rispetto alla bisettrice y = x. Una funzione è **pari** se f(−x) = f(x) (grafico simmetrico rispetto all'asse y, come x^2 e cos x) e **dispari** se f(−x) = −f(x) (simmetria rispetto all'origine, come x^3 e sin x).

:::ornek Esempio 1 — dominio con frazione e radice
Qual è il dominio di f(x) = √(x + 1) / (x − 2)?
A) x ≥ −1 e x ≠ 2
B) x > −1
C) x ≥ −1
D) x ≠ 2
E) −1 ≤ x < 2
---
Il radicando deve essere non negativo: x + 1 ≥ 0, cioè x ≥ −1; il denominatore non deve annullarsi: x ≠ 2. Mettendo a sistema: **x ≥ −1 e x ≠ 2**, risposta **A**. B esclude erroneamente −1; C dimentica il denominatore; D dimentica la radice; E esclude senza motivo tutti i valori maggiori di 2.
:::

:::ornek Esempio 2 — composizione in ordine inverso
Date f(x) = x + 3 e g(x) = 2x^2, quanto vale f(g(2))?
A) 25
B) 50
C) 8
D) 11
E) 13
---
Si calcola prima g(2) = 2·4 = 8, poi f(8) = 8 + 3 = **11**, risposta **D**. L'ordine inverso, g(f(2)) = g(5) = 50, dà la trappola B; 8 è solo g(2); 25 e 13 nascono da errori nel quadrato.
:::

## 3. Limiti e asintoti

Il **limite** descrive il comportamento di f vicino a un punto o all'infinito. Le tecniche più frequenti:
- **rapporto di polinomi all'infinito**: si confrontano i gradi. Grado del numeratore minore: limite 0; uguale: rapporto dei coefficienti direttivi; maggiore: ±∞;
- **forma 0/0 con polinomi**: si scompone e si semplifica il fattore comune;
- **limiti notevoli**: sin x / x → 1 per x → 0; (1 + 1/x)^x → e per x → +∞; (e^x − 1)/x → 1 per x → 0.

Gli **asintoti** sono rette a cui il grafico si avvicina: **verticale** x = a se il limite per x → a è infinito (tipicamente dove si annulla il denominatore); **orizzontale** y = l se il limite all'infinito è finito; **obliquo** y = mx + q se m = lim f(x)/x è finito e non nullo e q = lim (f(x) − mx) è finito.

:::ornek Esempio 3 — limite all'infinito
Quanto vale il limite per x → +∞ di (2x^3 − x)/(5x^3 + 4x^2)?
A) +∞
B) 0
C) 2/5
D) −1/4
E) 1/2
---
Numeratore e denominatore hanno lo stesso grado 3: il limite è il rapporto dei coefficienti direttivi, **2/5**, risposta **C**. Il valore 0 vale quando il numeratore ha grado minore, +∞ quando ha grado maggiore; −1/4 deriva dal rapporto dei termini di grado inferiore, che all'infinito sono trascurabili.
:::

:::ornek Esempio 4 — asintoti
La funzione f(x) = (2x + 1)/(x − 3) ha:
A) asintoto verticale x = 3 e asintoto orizzontale y = 2
B) asintoto verticale x = −1/2 e asintoto orizzontale y = 3
C) solo l'asintoto verticale x = 3
D) asintoto obliquo y = 2x + 1
E) nessun asintoto
---
Il denominatore si annulla in x = 3, dove il numeratore vale 7 ≠ 0: il limite è infinito e **x = 3** è asintoto verticale. All'infinito il rapporto dei coefficienti direttivi è 2/1: **y = 2** è asintoto orizzontale. Risposta **A**. Una funzione razionale con numeratore e denominatore dello stesso grado non ha asintoto obliquo (D errata).
:::

:::dikkat Attenzione
1^∞, 0/0, ∞/∞, ∞ − ∞, 0·∞ sono **forme indeterminate**: non hanno un valore automatico. L'errore tipico è dire che (1 + 1/x)^x tende a 1 perché la base tende a 1: in realtà il limite è e ≈ 2,718. Davanti a una forma indeterminata cerca sempre una scomposizione o un limite notevole.
:::

## 4. Derivate

La **derivata** f'(x0) è il limite del rapporto incrementale e rappresenta la **pendenza della retta tangente** al grafico in x0.

| Funzione | Derivata |
|---|---|
| x^n | n·x^(n−1) |
| e^x | e^x |
| ln x | 1/x |
| sin x | cos x |
| cos x | −sin x |
| f·g | f'·g + f·g' |
| f/g | (f'·g − f·g')/g^2 |
| f(g(x)) | f'(g(x))·g'(x) |

**Retta tangente** nel punto di ascissa x0: y = f(x0) + f'(x0)(x − x0). **Monotonia**: se f' > 0 in un intervallo f è crescente, se f' < 0 è decrescente. **Punti stazionari**: f'(x0) = 0; con f''(x0) < 0 c'è un massimo relativo, con f''(x0) > 0 un minimo relativo. Il segno di f'' indica la **concavità** (verso l'alto se f'' > 0); dove f'' cambia segno c'è un **flesso**.

:::ornek Esempio 5 — derivata del quoziente
Qual è la derivata di f(x) = x/(x + 1)?
A) 1/(x + 1)^2
B) 1/(x + 1)
C) −1/(x + 1)^2
D) (2x + 1)/(x + 1)^2
E) x/(x + 1)^2
---
Con la regola del quoziente: [1·(x + 1) − x·1]/(x + 1)^2 = **1/(x + 1)^2**, risposta **A**. C inverte i termini del numeratore (f·g' − f'·g); D somma invece di sottrarre; B ed E dimenticano parti della formula.
:::

:::ornek Esempio 6 — tangente
Qual è la retta tangente al grafico di f(x) = e^x nel punto di ascissa 0?
A) y = 1
B) y = x
C) y = e·x
D) y = x + 1
E) y = x − 1
---
f(0) = e^0 = 1 e f'(x) = e^x, quindi f'(0) = 1. Tangente: y = 1 + 1·(x − 0) = **x + 1**, risposta **D**. y = x ha la pendenza giusta ma non passa per (0, 1); y = 1 è orizzontale; y = e·x usa e come pendenza, ma e è il valore della funzione in x = 1.
:::

:::ornek Esempio 7 — problema di ottimizzazione
Fra tutti i rettangoli di perimetro 20 cm, quale ha area massima?
A) Il rettangolo 8 × 2, area 16 cm^2
B) Il rettangolo 6 × 4, area 24 cm^2
C) Il quadrato di lato 5 cm, area 25 cm^2
D) Il rettangolo 9 × 1, area 9 cm^2
E) Tutti hanno la stessa area
---
Se un lato misura x, l'altro misura 10 − x e l'area è A(x) = x(10 − x) = 10x − x^2. A'(x) = 10 − 2x = 0 per x = 5; A''(x) = −2 < 0, quindi massimo. Il rettangolo è il **quadrato di lato 5**, area **25 cm^2**, risposta **C**. Le altre opzioni sono rettangoli ammissibili ma con area minore; E è falsa perché l'area dipende da x.
:::

Consiglio per l'esame: in un problema di massimo o minimo scrivi sempre la funzione da ottimizzare con una sola variabile e il suo dominio, poi annulla la derivata e controlla che sia davvero un massimo.

## 5. Integrali

L'**integrale indefinito** ∫ f(x) dx è l'insieme delle primitive di f, cioè delle funzioni F con F' = f; si scrive con una costante arbitraria + c. Integrali immediati: ∫ x^n dx = x^(n+1)/(n+1) + c (n ≠ −1); ∫ 1/x dx = ln|x| + c; ∫ e^x dx = e^x + c; ∫ cos x dx = sin x + c; ∫ sin x dx = −cos x + c.

Il **teorema fondamentale del calcolo integrale** collega derivate e integrali: l'integrale definito di f da a a b è F(b) − F(a). L'integrale definito misura l'**area con segno**: le parti sotto l'asse x contano negativamente. L'**area fra due curve** in [a, b] è l'integrale di (f sopra − g sotto). L'**integrazione per parti** usa ∫ f·g' dx = f·g − ∫ f'·g dx ed è utile per prodotti come x·e^x o x·cos x.

:::ornek Esempio 8 — integrale definito
Quanto vale l'integrale di (2x + 3) tra 1 e 2?
A) 4
B) 6
C) 7
D) 5
E) 10
---
Una primitiva è F(x) = x^2 + 3x. F(2) = 4 + 6 = 10, F(1) = 1 + 3 = 4. Integrale = 10 − 4 = **6**, risposta **B**. 10 è solo F(2); 4 è F(1); 7 è il valore dell'integranda in x = 2; 5 il valore in x = 1.
:::

:::ornek Esempio 9 — area con segno
Quanto vale l'integrale di sin x tra 0 e 2π, e quanto vale l'area effettiva della regione fra il grafico e l'asse x?
A) Integrale 2π, area 4
B) Integrale 4, area 4
C) Integrale 0, area 0
D) Integrale 2, area 2
E) Integrale 0, area 4
---
∫ sin x dx = −cos x. Fra 0 e π: −cos π + cos 0 = 2; fra π e 2π: −cos 2π + cos π = −2. L'integrale totale è 2 + (−2) = **0**, ma l'area geometrica somma i valori assoluti: 2 + 2 = **4**. Risposta **E**. È l'errore classico: l'integrale definito non coincide con l'area quando la funzione cambia segno.
:::

## 6. Probabilità e calcolo combinatorio

Nella **definizione classica** P(E) = casi favorevoli / casi possibili, purché i casi siano **equiprobabili**. Proprietà fondamentali: 0 ≤ P(E) ≤ 1; **evento contrario** P(non E) = 1 − P(E); **unione** P(A ∪ B) = P(A) + P(B) − P(A ∩ B); **eventi indipendenti** P(A ∩ B) = P(A)·P(B); **probabilità condizionata** P(A|B) = P(A ∩ B)/P(B).

Il **calcolo combinatorio** conta i casi: **permutazioni** di n oggetti n!; **disposizioni** di n oggetti a k a k (l'ordine conta) n!/(n−k)!; **combinazioni** (l'ordine non conta) C(n,k) = n!/(k!(n−k)!).

| Situazione | Strumento |
|---|---|
| «almeno uno» | 1 − P(nessuno) |
| estrazioni senza reimmissione | probabilità che cambiano a ogni estrazione |
| l'ordine conta | disposizioni |
| l'ordine non conta | combinazioni |

:::ornek Esempio 10 — almeno un successo
Un tiratore colpisce il bersaglio con probabilità 0,8 a ogni tiro, indipendentemente dagli altri. Qual è la probabilità che in due tiri lo colpisca almeno una volta?
A) 1,6
B) 0,64
C) 0,96
D) 0,8
E) 0,04
---
Evento contrario: mancare entrambi i tiri, con probabilità 0,2·0,2 = 0,04. Quindi P(almeno un centro) = 1 − 0,04 = **0,96**, risposta **C**. 0,64 è la probabilità di due centri; 1,6 = 0,8 + 0,8 non può essere una probabilità perché supera 1; 0,04 è l'evento contrario.
:::

:::dikkat Attenzione
Sommare le probabilità è corretto solo per eventi **incompatibili**. Per «almeno uno» non si sommano le probabilità dei singoli tentativi (si otterrebbero valori maggiori di 1): si passa all'evento contrario. E nelle somme di due dadi gli 11 risultati possibili non sono equiprobabili: bisogna contare le 36 coppie ordinate.
:::

## 7. Geometria analitica

**Retta.** Forma esplicita y = mx + q; pendenza tra due punti m = (y2 − y1)/(x2 − x1). Rette **parallele**: stessa pendenza; **perpendicolari**: m1·m2 = −1. Distanza tra due punti √((x2 − x1)^2 + (y2 − y1)^2); punto medio ((x1 + x2)/2, (y1 + y2)/2); distanza di (x0, y0) dalla retta ax + by + c = 0: |ax0 + by0 + c|/√(a^2 + b^2).

**Circonferenza.** (x − α)^2 + (y − β)^2 = r^2, oppure x^2 + y^2 + ax + by + c = 0 con centro (−a/2, −b/2) e raggio √(a^2/4 + b^2/4 − c), che esiste se il radicando è positivo.

**Parabola** con asse verticale y = ax^2 + bx + c: vertice di ascissa −b/(2a); concavità verso l'alto se a > 0; intersezioni con l'asse x dalle radici di ax^2 + bx + c = 0.

:::ornek Esempio 11 — retta e circonferenza
Qual è la posizione della retta y = 5 rispetto alla circonferenza x^2 + y^2 = 16?
A) Passa per il centro
B) Tangente
C) Secante
D) Esterna
E) Coincide con un diametro
---
La circonferenza ha centro (0, 0) e raggio 4. La distanza del centro dalla retta y = 5 è 5, maggiore del raggio: la retta è **esterna**, risposta **D**. Con distanza uguale a 4 sarebbe tangente, minore di 4 secante; una retta per il centro contiene un diametro.
:::

## 8. Esponenziali, logaritmi, disequazioni

log_a b = c significa a^c = b (a > 0, a ≠ 1, b > 0). Proprietà: log(xy) = log x + log y; log(x/y) = log x − log y; log(x^k) = k·log x. Le **equazioni esponenziali** si risolvono riducendo i membri alla stessa base: 3^(2x) = 81 = 3^4 dà x = 2. Le **disequazioni di secondo grado** si risolvono con le radici e il segno del coefficiente di x^2: con a > 0 il trinomio è negativo fra le radici e positivo all'esterno; se il discriminante è negativo il trinomio ha sempre il segno di a.

:::ornek Esempio 12 — logaritmi
Quanto vale log10 (0,001) + log2 8?
A) 6
B) 0
C) −6
D) 3
E) −3
---
0,001 = 10^(−3), quindi log10 (0,001) = −3; 8 = 2^3, quindi log2 8 = 3. Somma: **0**, risposta **B**. Le altre opzioni nascono da errori di segno (−3 per il primo termine diventa +3) o dal considerare un solo addendo.
:::

## 9. Tabella di sintesi

| Argomento | Formula o regola chiave |
|---|---|
| Dominio | radici pari ≥ 0, log > 0, denominatore ≠ 0 |
| Limiti notevoli | sin x / x → 1; (1 + 1/x)^x → e |
| Tangente | y = f(x0) + f'(x0)(x − x0) |
| Massimo/minimo | f' = 0; f'' < 0 massimo, f'' > 0 minimo |
| Integrale definito | F(b) − F(a) |
| Probabilità | favorevoli/possibili; 1 − P(contrario) |
| Combinazioni | n!/(k!(n − k)!) |
| Perpendicolari | m1·m2 = −1 |
| Circonferenza | centro (−a/2, −b/2) |
| Vertice parabola | x = −b/(2a) |

:::akilda Da ricordare
- Prima il dominio: ogni calcolo successivo vale solo dentro il dominio.
- Le forme indeterminate non hanno un valore automatico: scomponi o usa i limiti notevoli.
- Derivata = pendenza della tangente; segno di f' = monotonia; segno di f'' = concavità.
- Integrale definito ≠ area se la funzione cambia segno.
- «Almeno uno» → evento contrario; senza reimmissione le probabilità cambiano.
- Nei TOLC niente calcolatrice: semplifica prima di calcolare.
:::

## 10. Tipi di domande e strategie

**Calcolo diretto** (derivate, integrali, limiti): esegui il calcolo e poi controlla la risposta per un valore semplice di x; per esempio, deriva la primitiva trovata e verifica di riottenere l'integranda.

**Domande con parametri o grafici descritti**: traduci il testo in una condizione (f'(x0) = 0, discriminante uguale a zero, distanza uguale al raggio) e risolvi.

**Eliminazione delle opzioni**: nei TOLC molte opzioni si escludono con controlli rapidi, come il segno, l'ordine di grandezza, una probabilità maggiore di 1 o un dominio che non contiene il punto richiesto.

**Gestione del rischio**: con penalità per le risposte errate, rispondi quando hai eliminato almeno due o tre opzioni; lascia in bianco i quesiti in cui tiri a indovinare fra cinque.

**Seconda prova**: nel problema motiva ogni passaggio (perché la funzione è continua, perché quel punto è un massimo); i quesiti premiano la correttezza del ragionamento più della sola risposta numerica.

:::dayanak Fonti e riferimenti
- Quadri di riferimento per la redazione e lo svolgimento della seconda prova (liceo scientifico, matematica) e ordinanza ministeriale annuale sull'esame di maturità, Ministero dell'Istruzione e del Merito
- Decreto-legge 9 settembre 2025, n. 127 (riforma dell'esame di Stato)
- CISIA: Regolamento TOLC e pagine «struttura della prova e syllabus» dei singoli TOLC
- Indicazioni nazionali per i licei (matematica)
- Esempi e domande originali, risolti e verificati.
:::
