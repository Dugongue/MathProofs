# What stays hard if P = BQP: binary quadratics and the Brauer–Manin obstruction

Suppose $\mathsf P=\mathsf{BQP}$. Factoring, discrete logarithms, class groups, unit groups and local arithmetic data then become polynomial-time. This package asks what is left of classical number-theoretic decision problems once that arithmetic layer is gone. In every case treated here, the answer is an NP-complete **combinatorial layer**:
- a choice of sign at each prime: the ideal $\mathfrak p$ or its conjugate $\bar{\mathfrak p}$;
- class-group elements of order greater than 2, which make those signs matter;
- a choice of local point at each place, against a Brauer group of unbounded rank.

Most of the hardness results are **unconditional**: they hold relative to every factoring, discrete-logarithm or class-group oracle, so P = BQP cannot remove them unless $\mathsf{NP}\subseteq\mathsf{ZPP}$. P = BQP enters only as a hypothesis on the algorithmic side, in two forms kept apart:
- **(L)** $\mathsf P=\mathsf{BQP}$ for languages;
- **(Pr)** $\mathsf{PromiseP}=\mathsf{PromiseBQP}$. It implies $\mathsf{PromiseBPP}=\mathsf{PromiseP}$, which is what derandomises the reductions.

Other hypotheses are stated where used: GRH for Hecke $L$-functions of a stated field, GRH for Dirichlet $L$-functions (DGRH), and Schinzel's Hypothesis H.

## Manuscripts

| Manuscript | Contents |
| --- | --- |
| [BinaryQuadratics.md](BinaryQuadratics.md) | $n=x^2+9^ky^2$ is NP-complete, unconditionally; a deterministic version under (Pr); #P-hardness of counting; the squarefree-conductor version; easy cases; Pell-type equations $x^2-dy^2=m$ with $d$ not a square. |
| [BrauerManinConicBundles.md](BrauerManinConicBundles.md) | Brauer–Manin nonemptiness for $y^2-az^2=f(t)$ over $\mathbb Q$ is NP-complete; bounded degree is in P under (L); FPT in the Brauer rank; local solvability in P under (L); rational points NP-complete under Schinzel's Hypothesis; transfer to hyperelliptic curves. |

## Results

| Result | Hypothesis | Status | Link |
| --- | --- | --- | --- |
| **Theorem R★.** Deciding $n=x^2+9^ky^2$ is NP-complete under Las Vegas reductions, even given the factorisation of $n$. Answers Adleman–McCurley 1994 O33b and Adleman–Manders 1978 item (j) | none | Independently audited twice, no error found. The proof method is that of the split case in Adleman–Manders 1978 | [§2](BinaryQuadratics.md#2-theorem-r) |
| **Corollary D.** The reduction becomes deterministic, which answers O33a under the hypothesis | $\mathsf{PromiseBPP}=\mathsf{PromiseP}$, implied by (Pr) | Audited, sound; (L) alone is open | [§3](BinaryQuadratics.md#3-corollary-d-a-deterministic-reduction-under-prbpp--prp) |
| Counting representations by $x^2+9^ky^2$ is #P-hard; definite forms of every dimension $\ge2$ are NP-hard | none | Audited, sound | [§4](BinaryQuadratics.md#4-corollary-c-counting-and-higher-dimension) |
| Squarefree conductor: $n=x^2+f^2y^2$ is NP-complete | GRH for Hecke characters of $\mathbb Q(i)$, for the running time; unconditional route sketched | Independently audited once, sound | [§5.1](BinaryQuadratics.md#51-theorem-r-squarefree-conductor) |
| Fixed $N$ or polynomial class number: in P given the factorisation. Prime classes generating a subgroup of exponent dividing 4: in P | (L) for the second, plus GRH for class groups | Audited; sufficient conditions, **not** a dichotomy | [§5.2](BinaryQuadratics.md#52-easy-cases) |
| **Theorem K.** $m=x^2-dy^2$ with $d$ not a square is NP-complete under Las Vegas reductions, even given factorisations | GRH for Hecke characters of $\mathbb Q(\sqrt2)$, for the running time | Written proof, independently audited once | [§6](BinaryQuadratics.md#6-theorem-k-pell-type-representation-with-non-square-d) |
| **Theorem K′.** The 1978 template reaches non-square $d$ in a varying real quadratic field | density step open | Algebra checked by brute force | [§6.5](BinaryQuadratics.md#65-theorem-k-the-adlemanmanders-template-with-a-varying-field) |
| **Theorem A.** Brauer–Manin nonemptiness for $y^2-az^2=f(t)$ over $\mathbb Q$ is NP-complete under Las Vegas reductions, even given the factorisations of $a$ and $\mathrm{lc}(f)$ | none (analytic input cited from memory) | Independently audited once (no error); a second audit was stopped part-way after finding and correcting one definition; its unsatisfiable checks are incomplete | [§2](BrauerManinConicBundles.md#2-theorem-a) |
| **Theorem B.** Bounded $\deg f$ is in P; in general $2^{O(r)}\cdot\mathrm{poly}$ in the Brauer rank $r$ | (L) | Audited, sound | [§4](BrauerManinConicBundles.md#4-theorem-b-fixed-parameter-tractability-in-the-brauer-rank) |
| Local solvability $X(\mathbb A_\mathbb Q)\ne\emptyset$ is in P | (L) | Audited, sound; likely folklore | [§5](BrauerManinConicBundles.md#5-local-solvability-bounded-degree-and-where-the-difficulty-lies) |
| **Corollary A′.** Rational-point existence on these surfaces is NP-complete | Schinzel's Hypothesis H | Audited, sound (Harpaz–Wittenberg Cor. 9.27) | [§6](BrauerManinConicBundles.md#6-corollary-a-rational-points-under-schinzels-hypothesis) |
| **Theorem H.** Brauer–Manin emptiness for hyperelliptic curves with respect to an explicit $B\subseteq\mathrm{Br}(C)[2]$ is NP-complete; the intersection step of Creutz–Srivastava's Algorithm 5.1 is NP-complete and FPT in $\mathrm{rank}\,B$ | DGRH, for the running time | Written proof, not independently audited | [§8](BrauerManinConicBundles.md#8-theorem-h-transfer-to-hyperelliptic-curves) |

**Status.** Theorem R★ has been independently audited twice, and no error was found. Its proof method is that of the split case $x^2-9^ky^2=c$ in Adleman–Manders 1978 (UCB/ERL M78/30, Thm 2.3.1). What is new is the transposition to $\mathbb Q(i)$, which settles the definite case they listed as open. Theorem A has been independently audited once, with no error found. A second audit was stopped part-way; before stopping it found one wrong definition (a private-block constant), corrected here, and its unsatisfiable-instance checks were not completed. Its prime sampling is GRH-free in substance, but Landau–Page and Gallagher's prime number theorem are cited from memory without theorem numbers. Theorem K is a written proof, independently audited once. Theorem H is a written proof, not independently audited. Novelty searches covered the citers of the 1978 and 1994 papers, arXiv and OpenAlex. No anticipation was found, but the Adleman–Manders FOCS 1979 paper was not read in full.

**Item (k).** Adleman–Manders 1978 item (k), $x^2-dy^2=m$, called "the major open problem concerning binary quadratics", is **not** answered by Theorem K. Its hardness side at square $d=9^k$ is already in the same 1978 report, and its open part was membership in NP, which Lagarias settled in 1979. Theorem K proves hardness for the natural restriction to non-square $d$, which is not a listed open question.

**Checks.** C++ computations were used only as checks, never as proof steps. For R★: class numbers $h(-4\cdot9^k)$ for $k\le7$; the full reduction on 400 instances (decision) and on 744 and 874 instances (decision and exact count), all in agreement, including unsatisfiable instances up to the Fano plane at $k=17$; a negative control that does detect wrap-around; and true brute force over $(x,y)$. For the squarefree version: 1095/1095 and 643/643, plus a brute-force search over $2.3\cdot10^{10}$ values of $y$ that confirms an unsatisfiable output has no solution. For Theorem K: 293/293 and 304/304, and independently 200/200 and 116/116, with a negative control (55/200 failures without the cube condition). For Theorem K′: 100/100 by true brute force. For Theorem A: gadget images at several hundred places per instance across ten instances in three independent implementations, all in agreement. For the bad-prime algorithm: 400/400. For Theorem H: 48/48.

## Open questions and gaps

1. **O33a unconditionally.** Is C33 NP-hard under deterministic reductions? Under (L) alone this is also open: deterministic prime finding in sparse ray classes is the obstacle (OPEN).
2. **Theorem K without GRH.** A random pool of conductor primes plus Landau–Page should work, but needs a verbatim Hecke density theorem over $\mathbb Q(\sqrt2)$ (GAP).
3. **Theorem K′ density.** Linnik-type density uniform in the varying field $\mathbb Q(\sqrt{9^kt^2+2})$ (OPEN).
4. **Squarefree conductor without GRH.** Modulus inflation plus a random pool; constants checked only qualitatively (GAP).
5. **Exponent boundary for binary forms.** Prime classes of order 8, or of mixed orders; an exact dichotomy (OPEN).
6. **Fine-grained equivalence with Subset Sum** as a function of the number of prime factors and the class number (unproved).
7. **Analytic citations for Theorem A.** Pin Landau–Page and Gallagher's prime number theorem to theorem numbers (GAP, citation only).
8. **Unsatisfiable instance of the literal Theorem A design** in the second audit's computation: not yet completed.
9. **Bounded degree versus factoring.** Does factoring reduce to Brauer–Manin nonemptiness at bounded degree? The QR-hardness lower bound rests on an unaudited lemma (OPEN).
10. **Parameters.** Number of bad places; fixed $a$ (sketch under a factoring oracle); fixed number field $K\ne\mathbb Q$ (OPEN).
11. **Curves.** NP-hardness of the canonical $\mathrm{Br}(C)[2]$ version (fake 2-Selmer set nonemptiness), and a GRH-free Theorem H (OPEN).

## Credits and prior work

- L. Adleman, K. Manders, *Intractability proofs and the computational complexity of binary quadratics*, UC Berkeley technical report UCB/ERL M78/30 (1978). Theorem 2.3.1 and Corollary 2.3.3 prove the split case $x^2-9^ky^2=c$ **by the same method** as Theorem R★, which transposes it to $\mathbb Q(i)$. The report's problem list contains items (j) and (k).
- L. Adleman, K. McCurley, *Open problems in number theoretic complexity, II*, ANTS-I, LNCS 877 (1994): problem C33, questions O33a and O33b.
- K. Manders, L. Adleman, *NP-complete decision problems for binary quadratics*, JCSS 16 (1978).
- J. C. Lagarias, *Succinct certificates for the solvability of binary quadratic Diophantine equations*, FOCS 1979; [arXiv:math/0611209](https://arxiv.org/abs/math/0611209).
- J. Thorner, A. Zaman, *A unified and improved Chebotarev density theorem*, [arXiv:1803.02823](https://arxiv.org/abs/1803.02823), Theorems 1.4 and 3.1: the GRH-free prime sampling for R★.
- O. Goldreich, *In a World of P=BPP* (2011), Definition 3.1 and Theorem 3.5.
- Mamah, [arXiv:2502.11402](https://arxiv.org/abs/2502.11402): the signed class-group subset-sum algorithm that Theorem R★ matches from below.
- D. Cox, *Primes of the form $x^2+ny^2$*, §7.
- M. Kosters, S. L. Yeo, [arXiv:1503.08001](https://arxiv.org/abs/1503.08001), Proposition 3.1: subset sum over $(\mathbb Z/m)^n$.
- J. Berg, C. Pagano, B. Poonen, M. Stoll, N. Triantafillou, B. Viray, I. Vogt, [arXiv:2309.05931](https://arxiv.org/abs/2309.05931): the Brauer group of conic bundles and the combinatorial description of the Brauer–Manin set.
- B. Viray, [arXiv:2303.17796](https://arxiv.org/abs/2303.17796): the survey that calls the conic-bundle computation "more or less standard".
- Y. Harpaz, O. Wittenberg, [arXiv:1409.0993](https://arxiv.org/abs/1409.0993), Corollary 9.27; J.-L. Colliot-Thélène, J.-J. Sansuc (1982); J.-P. Serre (1992); J.-L. Colliot-Thélène, P. Swinnerton-Dyer (1994).
- M. Avendaño, [arXiv:1001.4252](https://arxiv.org/abs/1001.4252): NP-hardness of $p$-adic root detection, the nearest complexity-theoretic cousin of Theorem A.
- J. Creutz, D. Srivastava, [arXiv:2112.00230](https://arxiv.org/abs/2112.00230), Algorithm 5.1; N. Bruin, M. Stoll, two-cover descent and the Mordell–Weil sieve; B. Poonen, *Heuristics for the Brauer–Manin obstruction for curves* (2006).

Further references, and the inputs cited from memory, are listed in each manuscript.
