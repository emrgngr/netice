:::bilgi What you will learn
- The structure of the GATE Computer Science and Information Technology (CS) paper and its core areas
- Data structures and algorithms: stacks, queues, trees, heaps, hashing, recurrences, greedy and dynamic programming
- Operating systems: CPU scheduling, synchronisation, deadlock, paging and page replacement
- Databases: functional dependencies, keys, normal forms, SQL, transactions and B+ trees
- Computer networks: subnetting, error detection, flow control and TCP congestion control
- Theory of computation: regular and context-free languages, Turing machines and decidability
- Digital logic: Boolean minimisation, counters and number representation
:::

## 1. The CS Paper

Computer Science and Information Technology (CS) is the GATE paper with the largest number of candidates. Like every paper it has 65 questions for 100 marks in three hours: 15 marks of General Aptitude and 85 marks of subject questions. The official CS syllabus lists ten sections: engineering mathematics (including discrete mathematics), digital logic, computer organisation and architecture, programming and data structures, algorithms, theory of computation, compiler design, operating systems, databases and computer networks. This lesson concentrates on six of them that together make up most of the paper's marks year after year.

CS questions are dominated by tracing: you are given a small input (a graph, a reference string, a schedule, a bit pattern) and asked to follow an algorithm exactly. Many are NAT questions, where no options exist to guide you, so accuracy in each step matters more than speed.

| Area | Typical question |
|---|---|
| Data structures and algorithms | trace a structure; solve a recurrence; count operations |
| Operating systems | waiting time; page faults; semaphore values; deadlock bounds |
| Databases | candidate keys; normal forms; SQL output; serializability |
| Computer networks | subnet ranges; efficiency; window sizes; CRC |
| Theory of computation | regular or not; minimal DFA states; decidability |
| Digital logic | K-map minimisation; two's complement; IEEE 754 |

Exam tip: Keep a neat trace table on the rough sheet for every algorithm question. Most lost marks in CS come from a single skipped step, not from not knowing the concept.

## 2. Data Structures

### Linear structures

- **Stack** (LIFO): push and pop at the top; used for recursion, expression evaluation (postfix) and DFS.
- **Queue** (FIFO): insert at the rear, delete at the front; used in BFS and scheduling. A circular queue of size n stores at most n − 1 items in the common one-empty-slot implementation.
- **Linked lists**: insertion and deletion O(1) at a known node, but access is O(n).

### Trees and heaps

A binary tree of height h (root at height 0) has at most 2^(h+1) − 1 nodes; a tree with n nodes has n − 1 edges. In a binary search tree, inorder traversal gives sorted order; search, insert and delete take O(h), which is O(log n) when balanced and O(n) in the worst case.

A binary heap is a complete binary tree stored in an array. With root at index 1, children of i are 2i and 2i + 1. Building a heap from n elements takes O(n); insert and delete-max take O(log n). Heap sort is O(n log n) and in-place.

:::ornek Example 1 — Postfix evaluation with a stack
What is the value of the postfix expression 6 2 3 + * 4 −?
A) 26
B) 14
C) 20
D) 30
E) 10
---
Scan left to right, pushing numbers and applying operators to the top two items. Push 6, 2, 3. '+': 2 + 3 = 5 → stack 6, 5. '*': 6 × 5 = 30 → stack 30. Push 4. '−': 30 − 4 = 26. Note the order: the item popped second is the left operand. **Answer: A.**
:::

:::ornek Example 2 — Reconstructing a tree
A binary tree has preorder A B D E C F and inorder D B E A F C. What is its postorder?
A) D E B F C A
B) D B E F C A
C) E D B F C A
D) D E F B C A
E) A B C D E F
---
Preorder starts with the root A. In the inorder sequence, D B E lies left of A and F C lies right. The left subtree's preorder is B D E, so B is its root with children D (left) and E (right). The right subtree's preorder is C F, so C is its root and F (left of C in inorder) is its left child. Postorder: D E B, then F C, then A. **Answer: A.**
:::

### Hashing

A hash function maps keys to slots. Collisions are handled by chaining (lists in each slot) or open addressing: linear probing (h + i), quadratic probing (h + i²) and double hashing (h1 + i·h2). Linear probing suffers from primary clustering: long runs of occupied slots that grow further. With load factor α, successful search with chaining takes about 1 + α/2 probes on average.

Exam tip: In hashing questions, write the table slots as a row of boxes and fill them one key at a time; it takes less time than reasoning in your head.

## 3. Algorithms

### Asymptotic analysis and recurrences

The Master theorem solves T(n) = aT(n/b) + f(n) by comparing f(n) with n^(log_b a):

| Case | Condition | Result |
|---|---|---|
| 1 | f(n) polynomially smaller | Θ(n^(log_b a)) |
| 2 | f(n) = Θ(n^(log_b a)) | Θ(n^(log_b a) log n) |
| 3 | f(n) polynomially larger (with regularity) | Θ(f(n)) |

Other recurrences, such as T(n) = T(n − 1) + n = Θ(n²) or T(n) = T(√n) + 1 = Θ(log log n), are solved by substitution or by drawing the recursion tree.

### Sorting and searching

| Algorithm | Best | Average | Worst | Stable |
|---|---|---|---|---|
| Insertion sort | n | n² | n² | yes |
| Merge sort | n log n | n log n | n log n | yes |
| Quick sort | n log n | n log n | n² | no |
| Heap sort | n log n | n log n | n log n | no |

Comparison-based sorting needs Ω(n log n) comparisons in the worst case. Counting and radix sort beat this only because they do not compare.

### Design techniques

- **Greedy**: Kruskal's and Prim's minimum spanning tree algorithms, Dijkstra's shortest paths (non-negative weights only), Huffman coding, activity selection.
- **Dynamic programming**: overlapping subproblems with optimal substructure, e.g. longest common subsequence (O(mn)), 0/1 knapsack, matrix-chain multiplication, Floyd–Warshall all-pairs shortest paths (O(V³)) and Bellman–Ford (handles negative edges, O(VE)).
- **Graph traversal**: BFS gives shortest paths in unweighted graphs; DFS classifies edges and gives topological order for DAGs. Both run in O(V + E) with adjacency lists.

:::ornek Example 3 — Recurrence by the recursion tree
What is the solution of T(n) = T(n − 1) + n with T(1) = 1?
A) Θ(n)
B) Θ(n log n)
C) Θ(n²)
D) Θ(2^n)
E) Θ(log n)
---
Unfold: T(n) = n + (n − 1) + … + 2 + 1 = n(n + 1)/2, which is Θ(n²). The Master theorem does not apply because the subproblem size decreases by subtraction, not division. This is the worst case of quick sort when the pivot is always the smallest element. **Answer: C.**
:::

:::ornek Example 4 — Dijkstra's algorithm
A directed graph has edges S→A (4), S→B (1), B→A (2), A→C (1), B→C (5). Running Dijkstra from S, what is the shortest distance to C?
A) 6
B) 5
C) 4
D) 3
E) 7
---
Start: d(S) = 0. Relax S's edges: d(A) = 4, d(B) = 1. Take B (1): d(A) = min(4, 1 + 2) = 3, d(C) = 1 + 5 = 6. Take A (3): d(C) = min(6, 3 + 1) = 4. The shortest path is S → B → A → C with length 4. Answer 6 stops after the first route found to C. **Answer: C.**
:::

:::dikkat Common trap
Dijkstra's algorithm fails with negative edge weights, even without negative cycles, because it finalises a vertex as soon as it is removed from the priority queue. Use Bellman–Ford when negative edges are present. Kruskal's and Prim's algorithms, in contrast, work with negative edge weights.
:::

## 4. Operating Systems

### CPU scheduling

Turnaround time = completion − arrival; waiting time = turnaround − burst; response time = first run − arrival. SJF (non-preemptive) and SRTF (preemptive) minimise average waiting time but can starve long jobs. Round robin with quantum q gives good response time; a very large q makes it FCFS.

### Synchronisation and deadlock

A solution to the critical-section problem must provide mutual exclusion, progress and bounded waiting. Semaphores: wait (P) decrements and blocks if the value becomes negative; signal (V) increments and wakes a waiting process. Deadlock requires four conditions together: mutual exclusion, hold and wait, no preemption and circular wait. The Banker's algorithm avoids deadlock by granting a request only if the resulting state is safe.

### Memory management

Paging splits logical memory into pages and physical memory into frames of the same size. The logical address is (page number, offset); with page size 2^d, the offset has d bits. A TLB caches page-table entries. Page-replacement policies: FIFO (can suffer Belady's anomaly, where more frames cause more faults), LRU and Optimal (replace the page used farthest in the future; not implementable but a benchmark). LRU and Optimal are stack algorithms and never show Belady's anomaly.

:::ornek Example 5 — Round robin scheduling
Processes P1, P2, P3 arrive at time 0 (in that order) with bursts of 5, 3 and 1 ms. Round robin with quantum 2 ms is used. What is the completion time of P1?
A) 7 ms
B) 8 ms
C) 9 ms
D) 6 ms
E) 5 ms
---
Timeline: P1 0–2 (3 left), P2 2–4 (1 left), P3 4–5 (done), P1 5–7 (1 left), P2 7–8 (done), P1 8–9 (done). P1 completes at 9 ms, which is also when all work ends (total burst 5 + 3 + 1 = 9). **Answer: C.**
:::

:::ornek Example 6 — Page table size
A system has 32-bit virtual addresses, 4 KB pages and 4-byte page-table entries. What is the size of a single-level page table?
A) 1 MB
B) 4 KB
C) 2 MB
D) 4 MB
E) 16 MB
---
The offset needs 12 bits (4 KB = 2^12), leaving 32 − 12 = 20 bits for the page number, so there are 2^20 entries. At 4 bytes each, the table is 2^22 bytes = 4 MB. This large size is the motivation for multi-level page tables. **Answer: D.**
:::

Exam tip: For page-replacement traces, write the frame contents under each reference and mark faults with a star; count the stars at the end.

## 5. Databases

### Keys and functional dependencies

The closure X+ is the set of attributes determined by X under the given FDs (repeatedly apply any FD whose left side is inside the current set). X is a superkey if X+ contains all attributes; a candidate key is a minimal superkey. An attribute that never appears on the right-hand side of any FD must be in every key.

### Normal forms

| Form | Requirement |
|---|---|
| 1NF | atomic attribute values |
| 2NF | no non-prime attribute depends on part of a candidate key |
| 3NF | for every non-trivial X → A, X is a superkey or A is prime |
| BCNF | for every non-trivial X → A, X is a superkey |

Every relation can be decomposed into 3NF with lossless join and dependency preservation; BCNF guarantees a lossless join but may lose dependencies. A decomposition of R into R1 and R2 is lossless if R1 ∩ R2 is a key of R1 or of R2.

### SQL, transactions and indexing

WHERE filters rows before grouping; HAVING filters groups after aggregation. NULL compares as unknown, so "WHERE x = NULL" selects nothing; use IS NULL. Transactions satisfy ACID. A schedule is conflict serializable if its precedence graph (an edge Ti → Tj for each conflicting pair where Ti acts first) is acyclic. Two-phase locking guarantees conflict serializability; strict 2PL also avoids cascading aborts. B+ trees keep all records in leaves that are linked for range queries; internal nodes hold only keys and pointers.

:::ornek Example 7 — Normal form
R(A, B, C, D) has FDs AB → C, C → D, and the only candidate key is AB. Which is the highest normal form of R?
A) BCNF
B) 3NF
C) 2NF
D) 1NF
E) 4NF
---
No non-prime attribute depends on a proper part of AB (C depends on all of AB; D depends on C), so R is in 2NF. But C → D is a transitive dependency: C is not a superkey and D is not prime, so 3NF fails. **Answer: C.**
:::

:::ornek Example 8 — Lossless decomposition
R(A, B, C) with FD B → C is decomposed into R1(A, B) and R2(B, C). Which statement is correct?
A) The decomposition is lossy because A is lost.
B) It is lossless because B is a key of R2.
C) It is lossless only if A → B.
D) It is lossy because B → C is not preserved.
E) It is lossless because R1 and R2 have the same number of attributes.
---
R1 ∩ R2 = {B}, and B → C makes B a key of R2(B, C). By the lossless-join test the decomposition is lossless. The FD B → C is preserved in R2, so D is false; no condition on A is needed. **Answer: B.**
:::

:::dikkat Common trap
A relation in 3NF need not be in BCNF. If a non-superkey determines a prime attribute (for example, R(A, B, C) with FDs AB → C and C → B, whose candidate keys are AB and AC), 3NF holds because B is prime, but BCNF fails. Always check whether the right-hand side is prime before declaring a 3NF violation.
:::

## 6. Computer Networks

### Addressing and subnetting

An IPv4 address with prefix /n has 32 − n host bits, 2^(32 − n) addresses and 2^(32 − n) − 2 usable hosts. The block size in the last octet for prefixes /25 to /30 is 2^(32 − n): 128, 64, 32, 16, 8, 4. The network address is the largest multiple of the block size not above the host's value; the broadcast is one less than the next block.

### Data link layer

Transmission time Tt = frame size / bandwidth; propagation time Tp = distance / signal speed. Stop-and-wait utilisation = Tt/(Tt + 2Tp) = 1/(1 + 2a) with a = Tp/Tt. Sliding window with window W gives utilisation min(1, W/(1 + 2a)). Go-Back-N with k-bit sequence numbers allows a window up to 2^k − 1; Selective Repeat up to 2^(k − 1). CRC appends the remainder of polynomial division (degree r generator → r check bits) and detects all burst errors of length up to r.

### Transport and application layers

TCP provides reliable, ordered, connection-oriented delivery with a three-way handshake. Congestion control: slow start doubles the window each RTT up to the threshold; congestion avoidance then adds 1 MSS per RTT; on a timeout the threshold is set to half the current window and the window restarts at 1 MSS. UDP is connectionless and is used where low overhead matters (DNS queries, streaming). DNS translates names to addresses; HTTP is a request–response protocol running over TCP.

:::ornek Example 9 — Subnet range
What are the network and broadcast addresses for the host 10.1.1.150/28?
A) 10.1.1.144 and 10.1.1.159
B) 10.1.1.128 and 10.1.1.143
C) 10.1.1.150 and 10.1.1.165
D) 10.1.1.144 and 10.1.1.160
E) 10.1.1.0 and 10.1.1.255
---
/28 gives blocks of 16 in the last octet: …, 128–143, 144–159, 160–175. 150 lies in 144–159, so the network address is 10.1.1.144 and the broadcast is 10.1.1.159. D wrongly uses the next network address as the broadcast. **Answer: A.**
:::

:::ornek Example 10 — Congestion window after a timeout
A TCP connection has a congestion window of 20 MSS when a timeout occurs. Using the classic rule, what are the new threshold and the window two RTTs later (no further loss)?
A) threshold 20, window 4
B) threshold 10, window 4
C) threshold 10, window 3
D) threshold 10, window 10
E) threshold 5, window 2
---
On a timeout the threshold becomes half of the current window, 20/2 = 10, and the window restarts at 1 MSS. Slow start then doubles it each RTT: 1 → 2 → 4. Two RTTs later it is 4 MSS, still below the threshold. C applies linear growth too early. **Answer: B.**
:::

## 7. Theory of Computation

### The Chomsky hierarchy in brief

| Class | Machine | Closed under intersection? | Key undecidable question |
|---|---|---|---|
| Regular | DFA / NFA | yes | none of the standard ones |
| Context-free | PDA | no | equivalence, ambiguity |
| Recursive (decidable) | halting TM | yes | — |
| Recursively enumerable | TM | yes | membership is only semi-decidable |

Every NFA can be converted to an equivalent DFA (subset construction, up to 2^n states). The pumping lemma proves a language is not regular; it cannot prove that a language is regular. Deterministic CFLs are closed under complement, but general CFLs are not. Rice's theorem: every non-trivial property of the language of a Turing machine is undecidable.

:::ornek Example 11 — Minimal DFA size
What is the minimum number of states of a DFA over {a, b} that accepts exactly the strings in which the number of a's is divisible by 2 and the number of b's is divisible by 3?
A) 5
B) 6
C) 3
D) 2
E) 9
---
The DFA must remember the number of a's mod 2 (2 values) and the number of b's mod 3 (3 values) at the same time. The product construction gives 2 × 3 = 6 states, and all six pairs are distinguishable, so none can be merged. 5 adds the counts instead of multiplying them. **Answer: B.**
:::

:::dikkat Common trap
"Contains an equal number of a's and b's" is not regular, but "contains an equal number of occurrences of ab and ba" is regular, because the two counts can differ by at most 1 and depend only on the first and last letters. Do not judge regularity by how a description sounds; ask whether finite memory is enough.
:::

## 8. Digital Logic

### Boolean algebra and minimisation

Key laws: absorption A + AB = A and A(A + B) = A; consensus AB + A'C + BC = AB + A'C; De Morgan (A + B)' = A'B' and (AB)' = A' + B'. K-maps group adjacent 1s in blocks of 1, 2, 4, 8, … (wrapping around edges); each block of 2^k cells eliminates k variables. Don't-care conditions can be included in groups when they help.

### Circuits

A 2^n-to-1 multiplexer can implement any n-variable function directly (and any (n + 1)-variable function using the last variable as data input). A full adder has sum A ⊕ B ⊕ Cin and carry AB + Cin(A ⊕ B). A mod-N counter needs ⌈log2 N⌉ flip-flops. NAND and NOR are universal: XOR needs four NAND gates.

### Number representation

n-bit two's complement covers −2^(n−1) to 2^(n−1) − 1. Overflow in addition occurs when two operands of the same sign give a result of the opposite sign. IEEE 754 single precision has 1 sign bit, 8 exponent bits (bias 127) and 23 fraction bits; a normalised value is (−1)^s × 1.f × 2^(e − 127).

:::ornek Example 12 — K-map with don't-cares
F(A, B, C, D) = Σm(1, 3, 5, 7, 9) with don't-cares d(11, 13, 15). What is the minimal SOP?
A) A'D
B) D
C) B'D
D) A'D + AB'C'D
E) C'D
---
All listed minterms and don't-cares have D = 1: 1, 3, 5, 7, 9, 11, 13, 15 are exactly the eight odd numbers. Using the don't-cares, all eight form one group of eight, which eliminates A, B and C and leaves D. Without the don't-cares the best cover would be the longer A'D + B'C'D, so ignoring them costs literals. **Answer: B.**
:::

:::ornek Example 13 — Overflow
Two 8-bit two's complement numbers 01100100 (+100) and 00110010 (+50) are added. Which statement is correct?
A) The result 10010110 is +150.
B) The result is correct, −106.
C) Overflow occurs; the 8-bit result reads as −106.
D) There is a carry out but no overflow.
E) The result is 00010110 (+22).
---
The sum bits are 10010110. Both operands are positive, but the result has sign bit 1, so overflow has occurred: +150 exceeds the 8-bit maximum of +127. Read as two's complement, 10010110 = 150 − 256 = −106. There is no carry out of the top bit, which shows that carry and overflow are different signals. **Answer: C.**
:::

## 9. Summary Table

| Area | Must-know rule | Typical trap |
|---|---|---|
| Recurrences | compare f(n) with n^(log_b a) | applying the Master theorem to T(n − 1) |
| Graphs | Dijkstra needs non-negative weights | using it with negative edges |
| Scheduling | waiting = turnaround − burst | forgetting arrival times |
| Paging | offset bits = log2(page size) | mixing bits and bytes |
| Deadlock | n(k − 1) + 1 units suffice | answering n·k |
| Normal forms | check prime attributes | calling every 3NF relation BCNF |
| Subnetting | block size 2^(32 − n) | counting network and broadcast as hosts |
| Languages | finite memory → regular | judging by the wording |
| Number systems | overflow ≠ carry | ignoring the sign bit |

:::akilda Key takeaways
- CS marks are won by careful tracing: write every step of an algorithm on paper.
- Know the Master theorem cases and the complexities of standard sorts and graph algorithms.
- In OS questions, draw a Gantt chart or a frame table before computing anything.
- Find candidate keys from attribute closures; attributes never on the right side are in every key.
- In networking, convert everything to the same units (bits, seconds) before dividing.
- Regular languages need finite memory; CFLs are not closed under intersection or complement.
- Two's complement range for n bits is −2^(n−1) to 2^(n−1) − 1, and overflow is a sign error, not a carry.
:::

## 10. Question Types and Strategies

**1. Trace questions (NAT).** Heaps, hashing, scheduling, page replacement, Dijkstra. Strategy: a tidy table, one row per step; double-check the last two steps.

**2. Complexity questions.** Strategy: identify the recurrence or loop structure, then apply the Master theorem or count iterations; watch for nested loops whose inner bound depends on the outer variable.

**3. Concept MSQs.** "Which statements about TCP/normal forms/decidability are true?" Strategy: judge each statement separately; MSQs carry no negative marks but give credit only when every correct option is chosen and no wrong one.

**4. Calculations with units.** Network efficiency, page tables, cache sizes. Strategy: convert to powers of two (1 KB = 2^10 bytes) and keep bits and bytes apart.

**5. Language classification.** Strategy: ask what a machine must remember; build a quick DFA or grammar, or apply the pumping lemma mentally.

**6. Logic design.** Strategy: K-maps with don't-cares; verify the minimal expression on one or two input combinations.

Exam tip: CS papers reward breadth. Do not leave any of the ten syllabus sections completely unprepared; easy one-mark questions are spread across all of them.

:::dayanak Sources and references
- GATE 2027 syllabus for Computer Science and Information Technology (CS), official syllabus document, organising institute IIT Madras
- GATE 2027 Information Brochure: paper pattern, question types and marking scheme
- Standard textbooks: Cormen, Leiserson, Rivest and Stein, Introduction to Algorithms; Silberschatz, Galvin and Gagne, Operating System Concepts; Silberschatz, Korth and Sudarshan, Database System Concepts; Kurose and Ross, Computer Networking; Hopcroft, Motwani and Ullman, Introduction to Automata Theory, Languages, and Computation; M. Morris Mano, Digital Design
- All examples and questions in this lesson are original and were solved independently; no past GATE question has been reproduced.
:::
