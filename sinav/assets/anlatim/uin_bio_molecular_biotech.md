:::bilgi What you will learn
- Structure of DNA and RNA, DNA packaging and the experiments that identified DNA as the genetic material
- Semiconservative replication, transcription in prokaryotes and eukaryotes, RNA processing
- The genetic code, mutations, tRNA, translation and regulation through the lac operon
- The Human Genome Project and DNA fingerprinting
- Principles of biotechnology: restriction enzymes, vectors, competent hosts, PCR, bioreactors
- Applications in agriculture and medicine, transgenic animals and ethical issues
:::

This unit gives NEET predictable questions: experiment-based reasoning, short numericals, strand polarity and exact NCERT facts about tools and applications.

## 1. Structure of DNA and RNA

A **nucleotide** has three parts: a nitrogenous base, a pentose sugar (ribose in RNA, deoxyribose in DNA) and a phosphate group. Bases are purines (adenine, guanine) and pyrimidines (cytosine, thymine in DNA, uracil in RNA). The base joins the 1' carbon of the sugar by an **N-glycosidic linkage**, forming a nucleoside; phosphate joins the 5'-OH by a **phosphoester linkage**, forming a nucleotide. Two nucleotides join through a **3'-5' phosphodiester linkage**. A polynucleotide therefore has a free phosphate at the 5' end and a free 3'-OH at the 3' end.

DNA was first identified as an acidic substance in the nucleus by Friedrich Meischer (1869), who called it "nuclein". Using X-ray diffraction data from Maurice Wilkins and Rosalind Franklin, **James Watson and Francis Crick (1953)** proposed the double helix model. Its salient features are:

- Two polynucleotide chains with a sugar-phosphate backbone and bases projecting inside.
- **Antiparallel** chains: one runs 5' to 3', the other 3' to 5'.
- Complementary base pairing: A with T through **two** hydrogen bonds, G with C through **three**. A purine always faces a pyrimidine, giving a uniform distance between strands.
- The chains coil in a **right-handed** fashion; the pitch is **3.4 nm**, with roughly **10 bp per turn**, so the distance between adjacent bp is **0.34 nm**.
- Base pairs stack over one another, which together with hydrogen bonds stabilises the helix.

Erwin Chargaff observed that in double-stranded DNA the ratios A/T and G/C are constant and equal to one. Lengths: phage lambda 48502 bp, E. coli 4.6 x 10^6 bp, haploid human DNA about 3.3 x 10^9 bp.

:::ornek Example 1 — Base composition
A double-stranded DNA sample contains 18 per cent guanine. What is the percentage of adenine?
A) 18 per cent
B) 32 per cent
C) 36 per cent
D) 64 per cent
E) 82 per cent
---
G = C = 18 per cent, so G + C = 36 per cent and A + T = 64 per cent. Since A = T, adenine = 32 per cent (answer 32). Answer: B.
:::

:::ornek Example 2 — DNA length
The DNA of bacteriophage lambda has 48502 bp. Taking 0.34 nm per bp, its length is approximately:
A) 1.65 micrometres
B) 16.5 micrometres
C) 165 micrometres
D) 4.85 micrometres
E) 0.165 micrometres
---
Length = 48502 x 0.34 nm = 16490.68 nm, about 16.5 micrometres (answer 16.5 micrometres). Answer: B.
:::

**Exam tip:** In base-composition questions, find the pair given (G = C or A = T), subtract from 100 and halve; in length questions, multiply bp by 0.34 nm and convert units carefully.

## 2. Packaging of DNA

If human DNA (6.6 x 10^9 bp in a diploid cell) were stretched out, its length would be about 2.2 m, far longer than a nucleus of about 10^-6 m. In prokaryotes, negatively charged DNA is held by positively charged proteins in loops in the **nucleoid**.

In eukaryotes, **histones**, a set of positively charged basic proteins rich in lysine and arginine, organise DNA. Eight histone molecules (two each of H2A, H2B, H3 and H4) form a **histone octamer**; negatively charged DNA wraps around it to form a **nucleosome**, which contains about **200 bp** of DNA helix. Repeating nucleosomes give the "beads-on-string" appearance of chromatin under the electron microscope. Chromatin is then packaged into chromatin fibres that coil and condense into chromosomes at metaphase; higher-level packaging needs **non-histone chromosomal (NHC) proteins**.

Loosely packed regions that stain light are **euchromatin** (transcriptionally active); densely packed, dark-staining regions are **heterochromatin** (largely inactive).

:::dikkat Charge and activity
"Dark staining" means dense packaging and inactivity (heterochromatin); "light staining" means euchromatin and activity. NEET often reverses one of these.
:::

**Exam tip:** Nucleosome numbers are simple division: total bp divided by 200. Keep 200 bp, the octamer composition and the lysine-arginine detail ready.

## 3. The Search for the Genetic Material

**Griffith (1928)** worked with *Streptococcus pneumoniae*. The S strain (smooth, with a polysaccharide coat) is virulent; the R strain (rough) is not. Live S killed mice; live R did not; heat-killed S did not; but heat-killed S mixed with live R killed mice, and live S bacteria were recovered. R bacteria had been **transformed** by a "transforming principle" from dead S cells.

**Avery, MacLeod and McCarty (1933-44)** purified proteins, RNA and DNA from heat-killed S cells. Proteases and RNases did not stop transformation, but **DNase** did, so DNA was the transforming substance.

**Hershey and Chase (1952)** grew bacteriophages on medium containing radioactive phosphorus (32P), labelling DNA, or radioactive sulphur (35S), labelling protein. After infection, blending and centrifugation, bacteria infected by 32P phages were radioactive, while 35S stayed in the supernatant with the viral coats. DNA therefore entered the bacteria and is the genetic material.

DNA is the predominant genetic material; RNA is the genetic material in some viruses, such as tobacco mosaic virus and bacteriophage QB. **RNA was the first genetic material** (RNA world): it can act as both genetic material and catalyst. However, the **2'-OH** of ribose makes RNA labile, and uracil is less stable than thymine, so DNA evolved as the more stable store. DNA is better for storage, RNA for transmission and expression.

**Central dogma** (Francis Crick): DNA to RNA to protein. In some viruses information flows from RNA to DNA (reverse transcription).

:::ornek Example 3 — Experimental reasoning
In a repeat of the Hershey-Chase experiment, phages labelled with 35S infect bacteria. After blending and centrifugation, where will most radioactivity be found?
A) In the bacterial pellet, because protein enters the cell
B) In the supernatant, with the viral coats
C) Equally in the pellet and the supernatant
D) Nowhere, because sulphur is not incorporated into phages
E) In the bacterial DNA
---
35S labels protein, and the protein coat stays outside the bacterium; blending detaches the coats, which remain in the lighter supernatant. Answer: B.
:::

**Exam tip:** Remember the isotope logic: phosphorus is in DNA, sulphur in protein (methionine and cysteine). Whatever enters the bacterium is the genetic material.

## 4. DNA Replication

Watson and Crick proposed **semiconservative replication**: each parental strand acts as a template, and each daughter molecule has one old and one new strand. **Meselson and Stahl (1958)** grew E. coli in 15NH4Cl for many generations, so DNA became heavy, then transferred the cells to 14NH4Cl. DNA was separated by **caesium chloride density gradient centrifugation**. After one generation (about 20 minutes) all DNA was hybrid; after two generations, half hybrid and half light. **Taylor and colleagues (1958)** obtained similar results on *Vicia faba* chromosomes using radioactive thymidine.

General formula: after n generations, 2 of the 2^n molecules are hybrid and the rest light.

The main enzyme is **DNA-dependent DNA polymerase**, which uses deoxyribonucleoside triphosphates both as substrates and as an energy source (the two terminal phosphates are released). Replication starts at the **origin of replication**; the two strands are separated at a small opening, the **replication fork**. DNA polymerase works **only 5' to 3'**, so on the template running 3' to 5' synthesis is **continuous** (leading strand), while on the template running 5' to 3' it is **discontinuous** (lagging strand); the fragments are joined by **DNA ligase**. In eukaryotes replication occurs in the S phase; if cell division does not follow, polyploidy results.

:::ornek Example 4 — Generations calculation
E. coli with fully heavy (15N) DNA is grown in 14N medium for four generations. What percentage of DNA molecules will be hybrid?
A) 50 per cent
B) 25 per cent
C) 12.5 per cent
D) 6.25 per cent
E) 0 per cent
---
After four generations, 2^4 = 16 molecules exist and only 2 contain an original heavy strand: 2/16 = 12.5 per cent (answer 12.5). Answer: C.
:::

:::ornek Example 5 — Statement-based
I. DNA polymerase cannot initiate replication at any random site.
II. The leading strand is synthesised discontinuously.
III. DNA ligase joins the discontinuously synthesised fragments.
IV. Deoxyribonucleoside triphosphates provide energy for polymerisation.
Which are correct?
A) I, II and III only
B) I, III and IV only
C) II and IV only
D) I and II only
E) I, II, III and IV
---
Replication begins only at the origin, ligase joins lagging-strand fragments, and dNTPs supply energy. Statement II is wrong: the leading strand is continuous. Answer: B.
:::

**Exam tip:** Draw two antiparallel arrows and an open fork before answering polarity questions; the strand whose template runs 3' to 5' is the continuous leading strand.

## 5. Transcription

Transcription copies genetic information from one DNA strand into RNA. Only a segment of DNA, and only one strand, is copied. The strand with 3' to 5' polarity is the **template strand**; the other, with the same sequence as RNA (except T for U), is the **coding strand**. A **transcription unit** has a **promoter** (upstream, towards the 5' end of the coding strand; binding site for RNA polymerase), a **structural gene** and a **terminator** (downstream, towards the 3' end).

Eukaryotic structural genes are **split genes**: coding sequences, **exons**, are interrupted by **introns**, which do not appear in mature RNA. Bacterial genes are often **polycistronic**, eukaryotic ones **monocistronic**.

In bacteria a single DNA-dependent RNA polymerase transcribes all types of RNA (mRNA, tRNA, rRNA). It associates transiently with the **sigma factor** for initiation and the **rho factor** for termination. Since bacterial mRNA needs no processing and there is no nuclear membrane, transcription and translation can be coupled.

In eukaryotes there are three RNA polymerases in the nucleus: **RNA polymerase I** makes rRNAs (28S, 18S, 5.8S), **II** makes the precursor of mRNA, heterogeneous nuclear RNA (**hnRNA**), and **III** makes tRNA, 5S rRNA and snRNAs. hnRNA is processed by **splicing** (introns removed, exons joined), **capping** (methyl guanosine triphosphate added to the 5' end) and **tailing** (200 to 300 adenylate residues added at the 3' end in a template-independent manner).

:::ornek Example 6 — Strand polarity
The template strand of a gene segment reads 3'-TACCGGATT-5'. What is the sequence of the mRNA?
A) 5'-AUGGCCUAA-3'
B) 3'-AUGGCCUAA-5'
C) 5'-UACCGGAUU-3'
D) 5'-ATGGCCTAA-3'
E) 5'-AAUCCGGCA-3'
---
mRNA is complementary to the template and antiparallel: opposite 3'-TACCGGATT-5' is 5'-AUGGCCUAA-3'. It matches the coding strand with U instead of T. The polarity-reversed copy, the template sequence copied, and a sequence containing T are wrong. Answer: A.
:::

:::dikkat RNA polymerase traps
Sigma starts, rho stops; release factors belong to translation. In eukaryotes, tRNA and 5S rRNA come from polymerase III, not I, while the other three rRNAs come from polymerase I.
:::

**Exam tip:** Whenever a sequence is given, first label 5' and 3' ends; most wrong options are correct bases written with the wrong polarity.

## 6. The Genetic Code, Mutations and tRNA

The physicist **George Gamow** argued that with 4 bases and 20 amino acids, a code of three bases is needed: 4^3 = 64 combinations, while a doublet code would give only 16. **Har Gobind Khorana** developed a chemical method for synthesising RNA with defined base combinations; **Marshall Nirenberg**'s cell-free system helped decipher codons; **Severo Ochoa**'s enzyme polynucleotide phosphorylase polymerised RNA without a template.

Features of the code:

- The codon is a **triplet**; 61 codons code for amino acids and 3 (UAA, UAG, UGA) are **stop codons**.
- One codon codes for only one amino acid (**unambiguous and specific**).
- Some amino acids have more than one codon (**degenerate**).
- The code is read contiguously, without punctuation (**comma-less**).
- It is **nearly universal**: UUU codes for phenylalanine from bacteria to humans, with some exceptions in mitochondria and some protozoans.
- **AUG** has a dual function: it codes for methionine and acts as the initiator codon.

**Mutations** and the code: a point mutation in the beta-globin gene changes GAG to GUG, replacing glutamic acid by valine and causing sickle-cell anaemia. Insertion or deletion of one or two bases shifts the reading frame (**frameshift**), while insertion or deletion of three bases adds or removes one amino acid and leaves the rest of the frame unaltered.

**tRNA** (formerly sRNA) is the adapter molecule: its **anticodon loop** reads the codon, and its **amino acid acceptor end** carries the amino acid. Each amino acid has specific tRNAs; there is a special initiator tRNA, and there are no tRNAs for stop codons. Its secondary structure resembles a clover leaf, and in three dimensions it is a compact inverted L.

:::ornek Example 7 — Code logic
If the genetic code were a doublet (two bases per codon), how many different codons could exist, and would that suffice for 20 amino acids?
A) 8; not sufficient
B) 16; not sufficient
C) 16; sufficient
D) 64; sufficient
E) 20; exactly sufficient
---
Two positions with four bases each give 4^2 = 16 codons (answer 16), fewer than the 20 amino acids. Hence a triplet code (64 codons) is needed. Answer: B.
:::

**Exam tip:** Questions on the code usually test one property; match the example to it: UUU in all organisms means universal, many codons for leucine means degenerate, AUG means dual function.

## 7. Translation and Regulation of Gene Expression

Translation polymerises amino acids into a polypeptide according to the mRNA codons. First, amino acids are activated in the presence of **ATP** and linked to their cognate tRNA (**charging** or aminoacylation). The ribosome, made of structural RNAs and about 80 proteins, exists as large and small subunits that join when the small subunit meets mRNA. The ribosome has two sites for successive charged tRNAs; peptide bonds form between their amino acids. In bacteria the **23S rRNA** acts as the catalyst (a ribozyme). mRNA has **untranslated regions (UTRs)** before the start codon (5' UTR) and after the stop codon (3' UTR), required for efficient translation. At a stop codon a **release factor** binds and the complete polypeptide is released.

**Regulation** in prokaryotes acts mainly on transcription initiation. The **lac operon** (Francois Jacob and Jacques Monod) has a regulatory **i gene** that produces a **repressor** constitutively, and three structural genes: **z** (beta-galactosidase, hydrolysing lactose into galactose and glucose), **y** (permease) and **a** (transacetylase). Without lactose, the repressor binds the **operator** and prevents RNA polymerase from transcribing. **Lactose**, the **inducer**, enters the cell through permease (a little permease is always present), binds the repressor and inactivates it, so RNA polymerase transcribes the operon. Because the repressor switches the operon off, this is **negative regulation**.

:::ornek Example 8 — Translation outcome
An mRNA reads 5'-AUG UUU GGC UAA-3'. How many amino acids will the polypeptide contain, and what are they?
A) Four: Met, Phe, Gly and a stop amino acid
B) Three: Met, Phe, Gly
C) Two: Phe, Gly
D) Three: Phe, Gly, Leu
E) Four: Met, Phe, Gly, Met
---
AUG codes for methionine, UUU for phenylalanine and GGC for glycine; UAA is a stop codon that codes for no amino acid. So the polypeptide has 3 amino acids (answer 3): Met-Phe-Gly. Answer: B.
:::

:::ornek Example 9 — Operon scenario
In a mutant, the operator sequence is altered so that the normal repressor can no longer bind it. In the absence of lactose, the lac structural genes will be:
A) completely repressed
B) expressed continuously
C) expressed only in the presence of glucose
D) expressed only if the i gene is deleted too
E) deleted from the chromosome
---
The repressor acts only by binding the operator. If it cannot bind, RNA polymerase always has access, so the genes are expressed constitutively even without lactose. Answer: B.
:::

**Exam tip:** For operon questions ask two things: can the repressor be made, and can it bind the operator? If either answer is "no", the operon is always on.

## 8. Human Genome Project and DNA Fingerprinting

The **Human Genome Project (HGP)** (1990 to 2003) aimed to identify all human genes, sequence the 3 billion base pairs, store the data and address ethical, legal and social issues. It was coordinated by the US Department of Energy and the National Institutes of Health and drove the growth of **bioinformatics**.

Methods: **Expressed Sequence Tags (ESTs)** identify all genes expressed as RNA; **sequence annotation** sequences the whole genome and later assigns functions. DNA was broken into fragments, cloned in hosts using **BAC** (bacterial artificial chromosomes) and **YAC** (yeast artificial chromosomes), and sequenced by automated sequencers based on the method developed by **Frederick Sanger**. The sequence of chromosome 1 was completed only in May 2006.

Salient features: the genome has about 3164.7 million bases; an average gene has 3000 bases, the largest known gene, **dystrophin**, about 2.4 million; the total number of genes is estimated at about 30,000; **99.9 per cent** of nucleotide bases are identical in all people; functions of over 50 per cent of genes are unknown; less than 2 per cent of the genome codes for proteins; repeated sequences make up a large portion; chromosome 1 has the most genes (2968) and Y the fewest (231); about **1.4 million SNPs** were identified.

**DNA fingerprinting** (Alec Jeffreys) compares repetitive DNA. In density gradient centrifugation, bulk DNA forms a major peak and small peaks called **satellite DNA**. They do not code for proteins but show high **polymorphism** (variation at the genetic level arising from mutations; an allele with frequency greater than 0.01 in a population). Jeffreys used a **VNTR** (variable number tandem repeat) as a probe. VNTR size varies from 0.1 to 20 kb.

Steps: isolation of DNA, digestion by restriction endonucleases, separation by electrophoresis, transfer (blotting) to nitrocellulose or nylon membranes (Southern blotting), hybridisation with a labelled VNTR probe, and detection by autoradiography. Uses: forensics, paternity disputes and population studies.

:::ornek Example 10 — Match the column
P. ESTs — (i) Variable number tandem repeat used as probe
Q. Sequence annotation — (ii) Identifying all genes expressed as RNA
R. VNTR — (iii) Sequencing the whole genome and later assigning functions
S. YAC — (iv) Host vector for cloning large DNA fragments
A) P-(ii), Q-(iii), R-(i), S-(iv)
B) P-(iii), Q-(ii), R-(i), S-(iv)
C) P-(ii), Q-(iii), R-(iv), S-(i)
D) P-(i), Q-(iii), R-(ii), S-(iv)
E) P-(ii), Q-(i), R-(iii), S-(iv)
---
ESTs identify expressed genes; annotation sequences everything; VNTRs are the fingerprinting probe; YACs (with BACs) were cloning hosts in the HGP. Answer: A.
:::

**Exam tip:** HGP numbers (3164.7 million bases, under 2 per cent coding, 99.9 per cent identity, dystrophin, chromosome 1 and Y, 1.4 million SNPs) are favourite statement-based items; learn them as a list.

## 9. Biotechnology: Principles and Tools

Biotechnology's two core techniques are **genetic engineering** and **bioprocess engineering** (maintaining sterile conditions to grow only the desired microbe or cell in large quantities). The first recombinant DNA was made in 1972 by **Stanley Cohen and Herbert Boyer**, who linked an antibiotic-resistance gene with a native plasmid of *Salmonella typhimurium* and transferred it into E. coli. Three basic steps are: identifying DNA with desirable genes, introducing it into the host, and maintaining it in the host and transferring it to progeny.

**Restriction enzymes.** In 1963 two enzymes responsible for restricting phage growth in E. coli were isolated: one added methyl groups to DNA, the other cut DNA (restriction endonuclease). The first restriction endonuclease was **Hind II**, which always cuts at a specific six-bp sequence. More than 900 restriction enzymes have been isolated from over 230 strains of bacteria. Naming: in **EcoRI**, E is the genus *Escherichia*, co the species *coli*, R the strain (RY13) and the Roman numeral the order of isolation. Exonucleases remove nucleotides from ends; endonucleases cut within DNA. Each restriction endonuclease recognises a **palindromic** sequence, one that reads the same on both strands in the same 5' to 3' orientation, for example 5'-GAATTC-3' / 3'-CTTAAG-5'. Cutting slightly away from the centre leaves single-stranded **sticky ends**, which pair with complementary ends and are joined by **DNA ligase**.

**Gel electrophoresis.** DNA is negatively charged and moves towards the **anode** through an **agarose** gel (extracted from seaweeds); smaller fragments move farther. Bands are stained with **ethidium bromide** and seen as bright orange under UV, then cut out and extracted (elution).

**Cloning vectors** need: an **origin of replication (ori)**, which controls copy number; a **selectable marker** such as resistance to ampicillin, chloramphenicol, tetracycline or kanamycin; **cloning sites** (preferably single recognition sites); and small size. In **pBR322**, BamHI and SalI sites lie in the tetracycline resistance gene and PstI and PvuI in the ampicillin resistance gene; insertion inactivates that gene (**insertional inactivation**). An alternative uses the lacZ gene: non-recombinants with intact beta-galactosidase give **blue** colonies with a chromogenic substrate, recombinants give **white** colonies. *Agrobacterium tumefaciens* delivers DNA via its **Ti plasmid**, now modified into a non-pathogenic vector; disarmed **retroviruses** are used in animal cells.

**Competent hosts.** Bacterial cells are treated with a divalent cation such as **calcium**, incubated on ice, given a heat shock at 42 degrees C and returned to ice. Other methods: **micro-injection** into the nucleus of an animal cell, **biolistics** (gene gun) with gold or tungsten particles coated with DNA for plants, and **disarmed pathogen** vectors.

:::ornek Example 11 — Gel interpretation
A DNA sample is digested and run on an agarose gel. Fragments of 500 bp, 2000 bp and 5000 bp are present. Which statement is correct?
A) The 5000 bp band lies closest to the anode.
B) The 500 bp band lies farthest from the wells.
C) All bands move towards the cathode.
D) The bands can be seen without staining under visible light.
E) The 2000 bp band moves farthest because it is intermediate in size.
---
DNA moves to the anode and the gel acts as a sieve, so the smallest fragment (500 bp) travels farthest from the wells. Staining with ethidium bromide and UV light is needed to see the bands. Answer: B.
:::

**Exam tip:** In pBR322 problems, find which resistance gene contains the site used; the recombinant loses exactly that resistance and keeps the other.

## 10. Processes of Recombinant DNA Technology

1. **Isolation of DNA**: cells are broken with **lysozyme** (bacteria), **cellulase** (plants) or **chitinase** (fungi); RNA is removed with ribonuclease and proteins with protease; purified DNA precipitates with **chilled ethanol** as fine threads.
2. **Cutting** with restriction enzymes, checked by agarose gel electrophoresis; the vector is cut with the same enzyme.
3. **Amplification** by **PCR**: double-stranded DNA is **denatured** by heat, two **primers** (small, chemically synthesised oligonucleotides) **anneal**, and a thermostable DNA polymerase from *Thermus aquaticus* (**Taq polymerase**) **extends** them. Repeated cycles amplify DNA about a billion times; copies = initial number x 2^n.
4. **Ligation** of gene and vector by DNA ligase.
5. **Insertion** into competent host cells and selection on antibiotic plates.
6. **Obtaining the foreign gene product**: the recombinant protein is produced in large volumes in **bioreactors** (100 to 1000 litres). A **stirred-tank bioreactor** has an agitator system, an oxygen delivery system, foam control, temperature and pH control and sampling ports; in a **sparged** stirred-tank bioreactor sterile air bubbles are sparged.
7. **Downstream processing**: separation and purification of the product, formulation with suitable preservatives, clinical trials for drugs and strict quality control.

:::ornek Example 12 — PCR numerical
Starting from one DNA molecule, approximately how many copies are made after 30 ideal PCR cycles?
A) 30
B) 900
C) about one million
D) about one billion
E) about one trillion
---
Copies = 2^30 = 1073741824, which is about one billion (answer about one billion), matching NCERT's statement that PCR amplifies DNA roughly a billion times. Answer: D.
:::

**Exam tip:** Learn the order of processes; NEET asks which step uses chilled ethanol, which uses Taq polymerase, and which part of the bioreactor controls foam.

## 11. Applications of Biotechnology

**Agriculture.** GM crops tolerate abiotic stress better, need fewer chemical pesticides, reduce post-harvest losses and can be more nutritious. **Bt toxin** is made by *Bacillus thuringiensis* as an inactive **protoxin**; in the **alkaline pH** of the insect gut it is solubilised and activated, binds midgut epithelial cells, creates pores, and causes swelling, lysis and death. The proteins of **cryIAc** and **cryIIAb** control cotton bollworms; **cryIAb** controls the corn borer. **RNA interference (RNAi)** protects tobacco against the nematode *Meloidogyne incognita*: nematode-specific genes introduced through Agrobacterium vectors produce sense and anti-sense RNA, forming dsRNA that silences a specific nematode mRNA.

**Medicine.** Human **insulin** is made as pro-insulin with an extra **C peptide**, removed during maturation, leaving A and B chains joined by disulphide bridges. In 1983 Eli Lilly prepared the A and B chain DNA sequences, introduced them into plasmids of E. coli and combined the chains by creating disulphide bonds. **Gene therapy**: the first clinical use (1990) treated a four-year-old girl with **adenosine deaminase (ADA) deficiency**; lymphocytes were cultured, a functional ADA cDNA was introduced through a retroviral vector, and the cells were returned, but periodic infusion is needed. A permanent cure may result if the gene from marrow cells is introduced at early embryonic stages. **Molecular diagnosis** uses PCR (detects very low pathogen numbers), ELISA (antigen-antibody interaction) and radioactive probes that hybridise only with complementary DNA; a mutated gene will not appear on the film.

**Transgenic animals** (over 95 per cent are mice) serve to study physiology (insulin-like growth factor) and disease, to make products such as alpha-1-antitrypsin for emphysema, and to test vaccine (polio) and chemical safety. The first transgenic cow, **Rosie (1997)**, produced milk with human alpha-lactalbumin (2.4 grams per litre).

**Ethical issues.** In India the **Genetic Engineering Approval Committee (GEAC)** decides on the validity of GM research and the safety of introducing GM organisms for public services. **Biopiracy** is the use of bio-resources by multinational companies without proper authorisation or compensation; for instance, an American company obtained patent rights on Basmati rice in 1997 through the US Patent and Trademark Office, although India has 27 documented varieties of Basmati.

:::ornek Example 13 — Assertion and Reason
Assertion (A): Bt cotton plants are not harmed by the Bt toxin they produce.
Reason (R): The toxin is activated only in the alkaline pH of the insect gut.
A) Both A and R are true and R is the correct explanation of A.
B) Both A and R are true but R is NOT the correct explanation of A.
C) A is true but R is false.
D) A is false but R is true.
E) Both A and R are false.
---
The protoxin is inactive in plant cells and becomes toxic only after solubilisation in the alkaline insect gut, which is precisely why the producing plant (or bacterium) is unharmed. Answer: A.
:::

:::dikkat cry gene names
cryIAc and cryIIAb are for cotton bollworms; cryIAb (no "c") is for corn borer. Bt toxin is a protein, while RNAi is based on dsRNA; do not mix the two strategies.
:::

**Exam tip:** Applications are asked as "match the product with its use" or "which statement is correct"; tie each example to its organism, gene or year (Eli Lilly 1983, ADA 1990, Rosie 1997).

## 12. Summary Table

| Topic | Key facts |
|---|---|
| DNA structure | Antiparallel, right-handed; A=T (2 H bonds), G-C (3); 0.34 nm per bp; 3.4 nm pitch |
| Packaging | Histone octamer; about 200 bp per nucleosome; euchromatin active |
| Genetic material | Griffith, Avery-MacLeod-McCarty (DNase), Hershey-Chase (32P in, 35S out) |
| Replication | Semiconservative; 5' to 3' only; leading continuous, lagging joined by ligase |
| Transcription | Sigma and rho; Pol I, II, III; splicing, capping, template-independent tailing |
| Code and translation | Triplet, 61 sense and 3 stop codons; AUG initiator; 23S rRNA ribozyme; UTRs |
| Lac operon | i repressor; z, y, a; lactose inducer; negative regulation |
| HGP and fingerprinting | ESTs, annotation, BAC/YAC; VNTR, Southern blot, autoradiography |
| Tools | Palindromes, sticky ends, agarose gel, ori, markers, competent cells |
| Applications | Bt (cry genes), RNAi, insulin, ADA, Rosie, GEAC, biopiracy |

:::akilda Key takeaways
- Polarity decides strand questions: mRNA equals the coding strand with U for T.
- After n generations in Meselson-Stahl, 2 molecules of 2^n are hybrid; PCR copies are initial x 2^n.
- Stop codons code for nothing; subtract one when converting codons to amino acids.
- The lac operon is always on if the repressor is absent or cannot bind the operator.
- Insertional inactivation removes the resistance coded by the gene that receives the insert.
:::

**Exam tip:** Revise this table with a pencil: cover the right column and recall each fact before checking it.

## 13. Question Types and Strategies

1. **Numericals** (base composition, H bonds, DNA length, nucleosomes, generations, PCR, codons): write the formula, compute carefully and check units and the stop codon.
2. **Polarity questions**: label 5' and 3' first; eliminate any RNA option containing T.
3. **Experiment-based questions**: state what was labelled or destroyed and what result followed (DNase, 32P, 15N).
4. **Assertion-Reason**: check truth separately; then test causation, as in protoxin activation and Bt safety.
5. **Match the column**: scientists with discoveries, genes with products, tools with uses.
6. **Statement counting**: one altered word (template-dependent tailing, cathode, insulin as the largest gene) makes a statement false.

**Exam tip:** In this unit most wrong answers come from careless polarity or arithmetic; spend the extra ten seconds to recheck both.

:::dayanak Sources and references
- NCERT Biology Class XII (rationalised): Molecular Basis of Inheritance; Biotechnology: Principles and Processes; Biotechnology and its Applications.
- National Medical Commission, NEET-UG syllabus (units "Genetics and Evolution" and "Biotechnology and its Applications").
- All examples are original practice items, not reproduced from NEET papers.
:::
