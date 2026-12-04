# Matrix groups and derandomisation under P = BQP

Menegazzo's survey asks for an algorithm that turns a generating set into one of minimum size, for permutation groups and for linear groups (Problem 1, as quoted in Das–Thakkar, arXiv:2305.08405, §1.3). Theorem M answers the linear case for groups over $\mathbb F_q$ ($q$ odd, or $q$ even with no exceptional Lie-type composition factor in characteristic 2): there is a Monte Carlo polynomial-time algorithm with oracles for integer factoring and discrete logarithms. Since those oracles are in BQP, the minimum number of generators $d(G)$ is in FP under (L), and a minimum generating set is in FP under (Pr).

The result is an assembly of Das–Kumar–Samant–Thakkar (arXiv:2609.40260), Holt–Tracey (arXiv:2404.03952) and Babai–Beals–Seress (STOC 2009). **It depends on the Babai–Beals–Seress 2009 extended abstract**, whose full version is, to our knowledge, unpublished. It is not deep, but no prior statement was found.

The second part (§5) records what P = BQP does and does not give for deterministic construction problems, ending with the Polymath4 question on deterministic prime generation and the exact one-step gap that remains under (L).

## Hypotheses and conventions

- **(L)**: $\mathsf P=\mathsf{BQP}$ for languages.
- **(Pr)**: $\mathsf{PromiseP}=\mathsf{PromiseBQP}$.
- **(S)**: every quantum polynomial-time sampler can be classically sampled.

**Black-box rule.** P = BQP is an unrelativised statement. The quantum group algorithms of Watrous, Ivanyos–Magniez–Santha, Bacon–Childs–van Dam and Kuperberg are oracle algorithms, and black-box separations persist relative to oracles. So they transfer only to **explicit** groups and rings: matrix groups over $\mathbb F_q$, rings in basis form, groups with circuit-computable unique encodings. Permutation groups and Cayley tables are already classical P. The only quantum lever on explicit finite groups is order finding and discrete logarithm (Shor), plus abelian decomposition (Cheung–Mosca). Every result in this manuscript therefore has the form: "$X$ is polynomial time with factoring and DLOG oracles, hence $X\in\mathsf{FP}$ under (L) (unique output) or (Pr) (search)".

Status: every result here is a **written proof, not independently audited**. "(recall)" marks a citation not re-read.

## 0. Results

| # | Result | Hypothesis | Status |
| --- | --- | --- | --- |
| M | $d(G)$ and a minimum generating set of $G=\langle X\rangle\le GL(n,q)$, under hypothesis H($q$), in Monte Carlo polynomial time with factoring and DLOG oracles. Answers Menegazzo's Problem 1 for linear groups relative to those oracles | none (with oracles); (L) for $d(G)\in\mathsf{FP}$; (Pr) for the set | Written proof, not independently audited; depends on the Babai–Beals–Seress 2009 extended abstract (GAP-cite) |
| U+ | A function computed correctly with probability $\ge2/3$ on every input by a quantum algorithm is in FP under (L) | (L) | Known in substance (Gat–Goldwasser) |
| R | Relative to $\mathsf{PSPACE}\oplus$ a Cohen-generic set, $\mathsf P=\mathsf{BQP}$ but a dense BPP-search problem is not in FP | relativised | Written proof, not independently audited; near-known |
| Primes | Under (L): FP prime generation for all $n$ iff a bounded-error quantum pseudodeterministic prime construction exists; the CLORS route stops at one tally promise problem | (L) | Written status map, not independently audited; headline OPEN |

## 1. Setting of Theorem M

$G=\langle X\rangle\le GL(n,q)$ with $q=p^e$. Input length $\ell=|X|\,n^2\log q$; $\log|G|\le n^2\log q$.

**Hypothesis H($q$).** Either $q$ is odd, or $q$ is even and no composition factor of $G$ is an exceptional group of Lie type in characteristic 2.

**Theorem M.** Assume H($q$). There is a Monte Carlo algorithm running in time $\mathrm{poly}(\ell)$, with oracles for integer factoring and for discrete logarithms in the fields $\mathbb F_{q^i}^*$, that outputs $d(G)$ and a generating tuple of $G$ of length $d(G)$. Consequently:
- (i) $d(G)$ is computable in BQP with bounded error on every input;
- (ii) under **(L)**, $d(G)\in\mathsf{FP}$ (Lemma U+, §5.1);
- (iii) under **(Pr)**, a minimum generating set is computable in FP. Candidates are verified by $|\langle S\rangle|=|G|$, with orders in FP under (L). *Gap (minor):* this uses the quantum version of Goldreich's search lemma.

## 2. Ingredients (all known)

- **(I1) Babai–Beals (1997), Thm 1.2.** For black-box groups of characteristic $p$, in Monte Carlo polynomial time with no oracles: $\mathrm{Pker}(G)$, the decomposition of $\mathrm{Soc}(G)/\mathrm{Sol}(G)$ into $T_1\times\cdots\times T_k$, and $\pi:G\to S_k$.
- **Babai–Beals–Seress (STOC 2009), as stated in Seress's 2010 survey slides.** $|G/\mathrm{Rad}\,G|$ in Monte Carlo polynomial time for every $p$. Constructing $\mathrm{Rad}(G)$ and constructive membership in $G$ need DLOG oracles, with $q$ odd, or $q$ even and no exceptional $T_i$. The embedding $\mathrm{Pker}/\mathrm{Soc}\hookrightarrow\prod\mathrm{Out}(T_i)$ is constructed.
- **Luks (1992).** Solvable matrix groups: order, constructive membership and composition series in deterministic polynomial time with DLOG and factoring oracles.
- **(I2) Babai (1991).** $\varepsilon$-uniform random elements in $\mathrm{poly}(\log|G|,\log1/\varepsilon)$ group operations.
- **(I3) Lucchini–Menegazzo lifting dichotomy** (Holt–Tracey Lemma 5). If $g_1,\dots,g_d$ generate $G$ modulo $N_k$, then either some $g_in_i$ generate modulo $N_{k-1}$ (Case 1), or some $g_in_i$ together with one extra $n_{d+1}$ do (Case 2). With Gaschütz's lemma: when $d=d(G/N_k)$, Case 1 holds iff $d(G/N_{k-1})=d$.
- **(I4) Holt–Tracey Lemma 7, with its proof.** For a non-abelian chief factor $N$ in Case 1 (respectively 2), uniform random $n_i$ succeed with probability at least $53/(90\lambda)$, where $\lambda$ is the number of chief factors that are $G/N_{k-1}$-equivalent to $N$; $\lambda\le\log_2|G|$. Holt–Tracey then weaken this to $n/5$ for permutation groups; that step is not used. Das–Kumar–Samant–Thakkar restate the bound as $53/(90\log|G|)$.
- **Holt–Tracey Lemma 4.** If $N=S^b$ and $d\ge2$ with $d\ge1+\log_{|N|}(f(N)\lambda)$, where $f(N)=90\,b\,|\mathrm{Out}\,S|/53$, then Case 1 holds.
- **(I5)** $|\mathrm{Out}(S)|\le\log_2|S|$ for every non-abelian simple $S$ (as cited by Holt–Tracey). Hence $f(N)\le(90/53)\log_2|N|$.

## 3. Lemma C (chief series)

**Lemma C.** Under H($q$), with the oracles, a chief series $1=N_0<\cdots<N_u=G$ (with generators for each $N_k$) and the orders $|N_k|$ can be computed in Monte Carlo polynomial time.

*Proof sketch.*
- **(a) Below the radical.** Construct $\mathrm{Rad}=\mathrm{Sol}(G)$ (I1). Luks gives a composition series and constructive membership in $\mathrm{Rad}$, with exponent vectors. Take the characteristic series of $\mathrm{Rad}$ given by the derived series, refined in each abelian layer $A$ by $A[r^j]$ and $r^jA$; normal closures are computed with Luks membership. Each layer is an $\mathbb F_rG$-module of dimension at most $\log|G|$, with action matrices from constructive membership. A Las Vegas module composition series (Rónyai; the Ivanyos–Lux MeatAxe; polynomial in $\log r$ via Las Vegas polynomial factoring over $\mathbb F_r$) refines each layer into $G$-chief factors.
- **(b) From the radical to the socle.** The minimal normal subgroups of $G/\mathrm{Rad}$ are the products $\prod_{i\in O}T_i$ over $\pi(G)$-orbits $O$. Chain them orbit by orbit, with generators taken as normal closures of the Babai–Beals–Seress subgroups $H_i$, together with $\mathrm{Rad}$.
- **(c) From the socle to $G$.** Since $C_{G/\mathrm{Rad}}(\mathrm{Soc}/\mathrm{Rad})=1$, $G/\mathrm{Soc}$ embeds in $\prod_T\mathrm{Out}(T)\wr S_{k_T}$, which acts faithfully on a set of size $\sum k_T|\mathrm{Out}\,T|\le\log|G|$. So $G/\mathrm{Soc}$ is a permutation group of polynomial degree, given the Babai–Beals–Seress construction of the $\mathrm{Out}$-components. Compute its chief series with permutation-group algorithms and pull back preimages via straight-line programs evaluated in $G$.
- Orders: $|N_k|=|\text{radical part}|\cdot\prod|T_i|\cdot(\text{permutation-group orders})$. ∎

**GAP-cite.** Babai–Beals–Seress 2009 is an extended abstract, and its full version is, to our knowledge, unpublished (recall). Step (c) relies on its item constructing $\mathrm{Pker}/\mathrm{Soc}\le\mathrm{Out}(T_1)\times\cdots$ as an explicit homomorphism. A practical (not complexity-theoretic) algorithm is Cannon–Holt, LMS JCM 2003.

## 4. Algorithm and proof of Theorem M

1. Compute the chief series (Lemma C). The generation test $\langle S\cup X_{k-1}\rangle=G$ compares orders computed by Babai–Beals–Seress and Luks (Monte Carlo); amplify every test to error at most $2^{-\ell^2}$.
2. **Top factor $G/N_{u-1}$.** If it is abelian, take any element outside $N_{u-1}$. Otherwise test random pairs; each succeeds with probability at least $53/90$ (Kantor–Lubotzky; Holt–Tracey).
3. **Lifting step $k\to k-1$**, with a minimum tuple $g_1,\dots,g_d$ for $G/N_k$ in hand.
   - If $N=N_k/N_{k-1}$ is abelian, run the deterministic test of Holt–Tracey/Lucchini (Prop. 9): $d\cdot l$ tests of $g_ie_j$ with $l\le\log|G|$; otherwise Case 2 with any $x\in N_k\setminus N_{k-1}$.
   - If $N$ is non-abelian, run $T=\lceil(90/53)\lambda'\cdot2\ell\rceil$ independent tries $g_in_i$ with $\varepsilon$-uniform $n_i\in N_k$, where $\lambda'\ge\lambda$ is the number of chief factors of $G/N_{k-1}$ of order $|N|$. On success, Case 1. Otherwise declare Case 2 and run $T$ tries of $(d+1)$-tuples; by (I4) each succeeds with probability at least $53/(90\lambda)-d\varepsilon$.
4. **Correctness.** By (I3) and Gaschütz, $d(G/N_{k-1})=d$ or $d+1$ according to the case, so the final length is $d(G)$. A wrong Case-2 verdict has probability at most $(1-53/(90\lambda)+d\varepsilon)^T\le e^{-\ell}$ per step for $\varepsilon=1/(200\,\ell\log|G|)$. Union bound over $u\le\log|G|$ steps and polynomially many tests. Running time: polynomially many generation tests and random elements. ∎

**Las Vegas upgrade (small new observation).** In the non-abelian step with $d\ge2$:
- if $d\ge1+\log_{|N|}\bigl((90/53)\log_2|N|\cdot\lambda'\bigr)$, then by (I5) and Holt–Tracey Lemma 4 we are certainly in Case 1;
- otherwise $|N|^{d-1}<(90/53)\log_2^2|G|$, so $|N|$ and $|N|^d$ are $O(\log^4|G|)=\mathrm{poly}(\ell)$, and an exhaustive search over $N^d$ (enumerating $N$ modulo $N_{k-1}$ by closure with membership tests) decides the case exactly;
- if $d=1$, Case 2 is forced.

So the case split never errs, and the algorithm is Las Vegas whenever Lemma C and the order computations are (for example, for $q$ odd with no Suzuki or Ree factors, via a 2020 Las Vegas algorithm using DLOG and polynomial factoring oracles; recall).

**Why linear groups needed a change.** Holt–Tracey's bound uses the minimal permutation degree $P(S)\le n$, which fails for linear groups: $P(\mathrm{PSL}_2(q))=q+1$ is exponential in the input. Replacing it with $|\mathrm{Out}\,S|\le\log|S|$ and $\lambda\le\log|G|$ makes the bound polynomial in $\log q$.

**Related, known-immediate items** (no headline):
- Matrix-group order and composition factors over $\mathbb F_q$, $q$ odd: FP under (L), since the Babai–Beals–Seress algorithms use only factoring and DLOG oracles with unique outputs. Constructive membership (a straight-line program) is not unique and needs (Pr).
- $d(G)$ and minimum generating sets for solvable or $\Gamma_d$ explicit groups: immediate from Das–Kumar–Samant–Thakkar (BQP for solvable and $\Gamma_d$ black-box groups).
- Finding a nontrivial ring automorphism is randomly equivalent to integer factoring (Kayal–Saxena), so it is in FP under (Pr); ring isomorphism stays GI-hard.
- Invariant factors of explicit abelian groups (Cheung–Mosca): FP under (L).

## 5. Derandomisation and the Polymath4 question (status map)

### 5.1 Two working lemmas

**Lemma U+ ((L); known in substance: Gat–Goldwasser 2011, Goldreich–Goldwasser–Ron 2013).** Let $A$ be a randomised or quantum polynomial-time algorithm and $f$ a function with $\Pr[A(x)=f(x)]\ge2/3$ for **every** input $x$. Under (L), $f\in\mathsf{FP}$.
*Proof.* $L_f=\{(x,i,b):f(x)_i=b\}$ is decided with bounded error on every input by running $A$, so $L_f\in\mathsf{BQP}=\mathsf P$. Recover $f(x)$ bit by bit. ∎ Oracle calls to FBQP functions with unique outputs (complete integer factorisation, DLOG normalised to $[0,\mathrm{ord})$, factorisation over $\mathbb F_q$ into sorted monic irreducibles) keep $A$ inside the lemma.

**Lemma G ((Pr); Goldreich, "In a world of P = BPP", ECCC TR10-135).** Under $\mathsf{prBPP}=\mathsf{prP}$, every BPP-search problem (a $1/\mathrm{poly}$ fraction of random candidates succeed, and success is prBPP-checkable) is in FP. (L) alone is not known to suffice, and relativised it does not: Miloschewsky–Podder–Rudolph (arXiv:2609.07945) build an oracle with $\mathsf P^O=\mathsf{BQP}^O=\mathsf{AWPP}^O$ but $\mathsf{PromiseBQP}^O\not\subseteq\mathsf{PromiseP/poly}^O$; the language collapse is from Fenner–Fortnow–Kurtz–Li (2003).

**Corollary R (relativised).** Let $O=\mathsf{PSPACE}\oplus G$ with $G$ Cohen-generic. Then $\mathsf P^O=\mathsf{BQP}^O$, and the dense search problem "given $1^n$ with $|G\cap\{0,1\}^n|\ge2^{n-1}$, output some $x\in G$ of length $n$" is solved in randomised polynomial time but by no deterministic polynomial-time $O$-machine that is correct on every promise length.
*Proof.* Fix a machine $M$ and a finite condition $\sigma$. Choose $n$ beyond $\mathrm{dom}\,\sigma$ and beyond every length $M$ queried on smaller inputs. Run $M$ on $1^n$, answering every unassigned query with 0. Then set $M$'s output to 0 and every other unassigned string of length $n$ to 1. That length satisfies the promise and $M$ fails on it. Such extensions are dense, so $G$ meets them. ∎ This is likely the content of a lost Polymath wiki page on oracle counterexamples to finding pseudoprimes. **Consequence:** any positive answer to the Polymath4 question, even with P = BQP in place of P = BPP, must use the structure of primality (as CLORS do through GKR arithmetisation), not only the language collapse.

### 5.2 Ledger of construction problems

| Target | (L) | (Pr) | Status |
| --- | --- | --- | --- |
| Polynomial factoring over $\mathbb F_q$ | FP | FP | Known: unique sorted factorisation + Lemma U+ |
| Irreducible polynomial of degree $n$ over $\mathbb F_p$ | FP | FP | Known-immediate: Shoup's deterministic reduction to factoring over $\mathbb F_p$ (recall) |
| Quadratic non-residue, primitive root mod $p$ | FP under GRH (Bach; Shoup, recall) with Shor for $p-1$; without GRH, OPEN | FP | Known |
| Primitive element of $\mathbb F_{p^n}$ | FP if a GRH-based small candidate set exists (Shoup 1992, recall; exact statement a GAP) | FP | (Pr) case known-immediate |
| **Prime in $[N,2N]$** | **OPEN** | FP (Lemma G) | Polymath4 (arXiv:1009.3956) and Oliveira–Santhanam (arXiv:1612.01817, §3.2) |
| Exact perfect matching, Edmonds' commutative rank, linear matroid parity | P / FP | same | Known (self-reduction through PIT) |
| Ramsey graphs, rigid matrices, GV codes, hard truth tables | not given | not given | Known obstacle: verification is coNP-type, so these are not BPP-search |
| Black-box PIT hitting sets | not given | not given | Known gap: (L) gives white-box PIT only |
| Sampling (uniform matchings, etc.) | — | — | needs (S) |

### 5.3 The prime-generation question under (L): the exact one-step gap

Polymath4 observes that using P = BPP would presumably need a BPP algorithm for the associated decision problem, and that it is not clear how to get one.

- **Equivalence.** Under (L), deterministic polynomial-time prime generation for all $n$ holds **iff** there is a quantum pseudodeterministic polynomial-time prime construction with bounded error on every $n$ (Lemma U+; the converse is trivial). This is the Gat–Goldwasser question with BQP in place of BPP. OPEN.
- **The one-step gap in the CLORS route.** Chen–Lu–Oliveira–Ren–Santhanam (arXiv:2305.15140, Thm 1.1) give an algorithm $B$ that outputs $x_n$ or ⊥ on every $n$, and outputs $x_n$ with probability $1-2^{-n}$ only on infinitely many $n$. The randomness sits in the Chen–Tell reconstruction, whose completeness holds only under the promise that the next hitting-set candidate avoids the relevant set. The derived bit-language accepts with probability about $s_n\cdot[x_{n,j}=1]$, where $s_n$ is uncontrolled on bad lengths, so it is a **tally prRP-type promise problem, not a language**, and (L) does not apply to it. **Exact gap: infinitely-often polynomial-time deterministic prime generation under P = BPP or P = BQP is exactly the derandomisation of this one tally promise problem.** The one bit of advice in their Cor. 3.2 does not help, because a machine that is bounded only under correct advice is still a promise object.
- **The Kt route.** CLORS Cor. 1.3 gives $r\mathrm{Kt}(p_n)\le\log n+O(1)$ infinitely often. If (L) implied $\mathrm{Kt}=O(r\mathrm{Kt})+O(\log n)$, enumerating the $n^{O(1)}$ deterministic programs and testing with AKS would give infinitely-often FP primes. Known Kt ≈ rKt equivalences need hardness or promise derandomisation (recall), so this is OPEN.
- **The factoring route is dead.** A canonical prime $>N$ under (L) would follow from an explicit $\mathrm{poly}(\log N)$-bit integer whose largest prime factor provably exceeds $N$ (Shor outputs the factorisation canonically). Every known explicit family ($\Phi_m(2)$, $2^k-1$, binomials, products of consecutive integers) has only $P(M)\ge(\text{bit length})^{1+o(1)}$ proved (Stewart). This matches Polymath's remark that the question is open even with a factoring oracle and GRH.
- Under (L), the Oliveira–Santhanam win-win reads: either $\mathsf P=\mathsf{PSPACE}$ (lexicographically first prime in FP) or infinitely-often deterministic $2^{n^\varepsilon}$ prime generation. Known (their Thm 9 already has a weaker hypothesis).

## 6. Open questions

1. **$q$ even with an exceptional Lie-type factor in characteristic 2** (the Babai–Beals–Seress gap). Known black-box algorithms for exceptional groups do not run in time polylogarithmic in $q$ (OPEN).
2. **A minimum generating set under (L) alone.** There is no canonical minimum generating set, so Lemma U+ does not apply (OPEN).
3. **Hardness converse.** Is $d(G)$ for diagonal or abelian matrix groups factoring- or DLOG-hard without oracles? For $G=\langle\mathrm{diag}(a,1),\mathrm{diag}(1,b)\rangle$, $d=2$ iff $\gcd(\mathrm{ord}\,a,\mathrm{ord}\,b)>1$; computing orders needs the factorisation of $q-1$, but no encoding of factoring was found (OPEN).
4. **Full version of Babai–Beals–Seress 2009**, or an independent proof of step (c) of Lemma C (GAP-cite).
5. **Prime generation under (L)**: derandomise the tally promise problem of §5.3 (OPEN).
6. **Permutation-group case** of Menegazzo's Problem 1: Holt–Tracey give randomised polynomial expected time; a deterministic algorithm is not addressed here.

## References

- B. Das, S. Thakkar, [arXiv:2305.08405](https://arxiv.org/abs/2305.08405), §1.3 (quoting Menegazzo's Problem 1).
- Das, Kumar, Samant, Thakkar, [arXiv:2609.40260](https://arxiv.org/abs/2609.40260).
- D. Holt, G. Tracey, [arXiv:2404.03952](https://arxiv.org/abs/2404.03952): Lemmas 4, 5, 7; Prop. 9.
- L. Babai, R. Beals, Á. Seress, *Polynomial-time theory of matrix groups*, STOC 2009 (extended abstract); Á. Seress, survey slides (2010).
- L. Babai, R. Beals, Bath 1997; L. Babai, random elements (1991); E. M. Luks, solvable matrix groups (1992) (recall).
- A. Lucchini, F. Menegazzo, lifting of generating sets; W. Gaschütz's lemma; W. Kantor, A. Lubotzky (recall).
- J. Cannon, D. Holt, LMS JCM 2003; L. Rónyai; G. Ivanyos, K. Lux (MeatAxe) (recall).
- N. Kayal, N. Saxena, ring automorphisms and factoring (2006); K. Cheung, M. Mosca, abelian group decomposition (recall).
- D.H.J. Polymath, [arXiv:1009.3956](https://arxiv.org/abs/1009.3956); I. Oliveira, R. Santhanam, [arXiv:1612.01817](https://arxiv.org/abs/1612.01817).
- L. Chen, Z. Lu, I. Oliveira, H. Ren, R. Santhanam, [arXiv:2305.15140](https://arxiv.org/abs/2305.15140).
- E. Gat, S. Goldwasser (2011); O. Goldreich, ECCC TR10-135.
- Miloschewsky, Podder, Rudolph, [arXiv:2609.07945](https://arxiv.org/abs/2609.07945); S. Fenner, L. Fortnow, S. Kurtz, L. Li (2003).
- C. L. Stewart, on the greatest prime factor of terms of sequences (recall).
