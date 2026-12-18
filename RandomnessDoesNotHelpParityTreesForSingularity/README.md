# Randomness does not help parity decision trees for matrix singularity over F_2

## Headline

No result here belongs in the top 20, and the targeted Yao–Karp improvement was not achieved. The best item is Theorem 1: every zero-error randomized parity decision tree for singularity of an n x n matrix over F_2 makes at least n(n+1)/2 parity queries on every nonsingular input, with probability 1. So the zero-error randomized, nondeterministic (certificate) and deterministic parity complexities all equal n(n+1)/2: randomness does not help at all. It follows in a few lines from the exact deterministic depth in the repository note ExactQueryComplexityIII together with the Quinlan / de Seguins Pazzis bound on affine spaces of invertible matrices, which holds over every field, including F_2. Honest rank: around 40–50, a clean exact statement with a short proof. Bounded-error complexity is Theta(n^2) by Sun–Wang (Theorem 2). For digraph F-freeness the randomized question has a folklore answer (Theorem 3): Theta(n^2) for all three models, so the hard core of Yao–Karp is not there.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Over F_2, every zero-error randomized (and every nondeterministic) parity decision tree for SING_n uses >= n(n+1)/2 queries on every nonsingular input; R_0^xor(SING_n) = C^xor(SING_n) = D^xor(SING_n) = n(n+1)/2 | PROVED (uses Quinlan / de Seguins Pazzis, all fields) |
| 2 | Bounded-error randomized parity decision tree complexity of SING_n over F_2 is Theta(n^2); the same holds for the XOR function (A,B) -> [A+B singular] in randomized communication | PROVED (corollary of Sun–Wang, STACS 2012) |
| 3 | For every finite family F of digraphs (k = least vertex count of a member with an arc): R_{1/3}(F-free) >= n(n-1)/(3k(k-1)); every run of a zero-error tree on a maximal F-free digraph D_0 queries all non-arcs of D_0. With eventual evasiveness, D = n(n-1), so D, R_0 and R are all Theta(n^2) | PROVED (folklore method) |
| 4 | Correction to the repository note: its remark that the certificate bound "reaches D_xor only for symmetric [rank <= 1]" is contradicted by its own table (M_2x2 and M_3x3, nonsingularity) | PROVED (flag) |
| 5 | An OSSS-type inequality for parity decision trees, with singularity as the tight case | OPEN (no proof; see the open questions) |

### Setting

A parity decision tree on F_2^N queries a linear form <beta, x> at each internal node. D^xor(f) is the least depth of a tree computing f. The inputs that reach a given leaf form an affine subspace whose codimension is at most the depth of the leaf (Lemma 0.1(iv) of the repository note ExactQueryComplexityIII, file RankFunctionSpectraAndParityTrees). C^xor(f) = max_x min{codim L : x in L affine, f constant on L} is the parity certificate complexity. A zero-error randomized parity tree is a probability distribution over parity trees, each of which computes f exactly. R_0^xor(f) is the least possible value of max_x E[number of queries on x]. A bounded-error tree (error epsilon) is a distribution over trees that is correct on each x with probability at least 1 - epsilon, and R_epsilon^xor(f) is its least depth. SING_n : M_n(F_2) -> {0,1} is [det A = 0], with N = n^2.

### Theorem 1 (PROVED)

**Statement.** Let L be the set of inputs that reach some leaf of a parity decision tree computing SING_n exactly. If L contains a nonsingular matrix, the leaf has depth at least n(n+1)/2. Consequently:
(a) every run of every zero-error randomized parity tree on every nonsingular input makes at least n(n+1)/2 queries, with probability 1;
(b) C^xor(SING_n) = R_0^xor(SING_n) = D^xor(SING_n) = n(n+1)/2;
(c) the same lower bound holds on average for any distribution of inputs supported on GL_n(F_2). A Las Vegas tree that may output "don't know" with probability at most 1/2 needs at least n(n+1)/4 expected queries on each nonsingular input.

**Input.** (Quinlan, "Spaces of matrices without non-zero eigenvalues in their field of definition, and a question of Szechtman", Linear Algebra Appl. 434 (2011); de Seguins Pazzis, "On the matrices of given rank in a large subspace", Linear Algebra Appl. 435 (2011).) Over every field F, an affine subspace of M_n(F) contained in GL_n(F) has dimension at most C(n,2). That this covers F = F_2 is stated as Theorem 1.4 of de Seguins Pazzis, arXiv 2405.02689. The classification of the extremal spaces, arXiv 1102.2493, needs at least three elements; the bound does not.

**Proof.** The leaf gives a constant value of SING_n on L. That value is 0 because L contains a nonsingular matrix, so L is contained in GL_n(F_2). By the input, dim L <= C(n,2), so codim L >= n^2 - C(n,2) = n(n+1)/2. Each query cuts the dimension by at most one, so the leaf has depth at least codim L. For (a): every tree in the support of the distribution computes SING_n exactly, so on a nonsingular input every run ends at such a leaf. For (b): (a) and the definition of the certificate give C^xor >= n(n+1)/2 and R_0^xor >= n(n+1)/2. The upper bound is D^xor(SING_n) = n(n+1)/2 (Theorem 6 of RankFunctionSpectraAndParityTrees, column elimination), and R_0^xor, C^xor <= D^xor. (c) is immediate from (a). ∎

**Remark.** The deterministic lower bound in the repository note comes from Fourier granularity, which does not survive taking mixtures of trees. Theorem 1 replaces it with the affine-certificate bound, which does. On rectangular m x n matrices (m < n) the same argument gives only R_0^xor[rank = m] >= max(C(m+1,2), n), against D^xor = mn - C(m,2). The tightness is special to square singularity. For thresholds [rank <= r] with r < n-1, the certificate bound mn - (mn - C(r+2,2)) = C(r+2,2) (de Seguins Pazzis 2011, rank >= r+1) lies far below D^xor = mn - C(r+1,2).

### Theorem 2 (PROVED, corollary)

**Statement.** R_{1/3}^xor(SING_n) = Theta(n^2) over F_2, with upper bound n(n+1)/2. For the XOR lift F(A,B) = [A + B singular] (Alice holds A, Bob holds B), the public-coin randomized communication complexity is Theta(n^2).

**Proof.** Upper bound: D^xor (Theorem 6 of the repository note). Lower bound: split the matrix into a half held by Alice and a half held by Bob, as in Chu–Schnitger and Sun–Wang. A parity query <Q, A> equals <Q_Alice, A_Alice> + <Q_Bob, A_Bob>. Alice sends her bit and Bob returns the sum, so a public-coin randomized parity tree of depth q yields a public-coin protocol of cost 2q with the same error. Sun and Wang ("Randomized communication complexity for linear algebra problems over finite fields", STACS 2012, LIPIcs 14, 477–488) prove that singularity over F_p has randomized communication complexity Omega(n^2 log p) in this split model. Their method is a dual-norm (generalized discrepancy) witness built from Fourier coefficients, so it bounds public-coin protocols. Hence q = Omega(n^2). The XOR lift: a parity tree for f gives a protocol for f∘XOR with two bits per query, so R^cc(F) <= 2 R^xor and R^cc(F) <= n(n+1) + 1 (Theorem 12 of the note gives D^cc = N+1-type bounds). For the lower bound, restrict to inputs where B is zero on Alice's half and A is zero on Bob's half; this embeds the split problem. ∎

The constant is not determined. With Theorem 1, Theorem 2 places SING_n where zero-error randomness gives no saving at all, while it remains open whether bounded error gives a constant-factor saving.

### Theorem 3 (PROVED, folklore method; recorded for the digraph setting)

**Setting.** Inputs are the n(n-1) arc indicators of a loopless digraph on [n] (digons allowed). F is a finite family of digraphs. Let k be the least vertex count of a member F_0 of F with at least one arc, and f = [D is F-free].

**Statement.** (a) Every F-free digraph on n >= k vertices has at least M_0 = n(n-1)/(k(k-1)) non-arcs. (b) Let D_0 be any maximal F-free digraph with M non-arcs. Every zero-error randomized tree, in every run on D_0, queries all M non-arcs, and R_{1/3}(f) >= M/3. In particular R_{1/3}(f) >= n(n-1)/(3k(k-1)). (c) Combined with eventual evasiveness of digraph F-freeness (repository note ExactQueryComplexityIII, EvasivenessBeyondGraphs, item 7), D(f) = n(n-1) for large n, and D(f), R_0(f) and R_{1/3}(f) are all Theta(n^2).

**Proof.** (a) The complete digraph on any k vertices contains F_0. A missing arc lies in C(n-2,k-2) of the k-subsets. If M·C(n-2,k-2) < C(n,k), some k-subset spans a complete digraph, which contains F_0. So M >= C(n,k)/C(n-2,k-2) = n(n-1)/(k(k-1)). (b) Maximality means D_0 + a contains a member of F for each non-arc a. A leaf reached by D_0 that does not fix every non-arc to 0 also contains some D_0 + a, and f takes both values there. So an exact tree must query every non-arc on D_0. For bounded error, take the input distribution that is D_0 with probability 1/2 and D_0 + a, a a uniform non-arc, with probability 1/2. A deterministic tree of depth q follows a single path on D_0 that queries at most q non-arcs, and it answers D_0 + a exactly as it answers D_0 whenever a is unqueried. Its error is therefore at least (1/2)(1 - q/M). By Yao's principle, error at most 1/3 forces q >= M/3. (c) Upper bound n(n-1) is trivial; the lower bounds are (a) and (b). ∎

**Why this is not an advance on Yao–Karp.** The argument is the sensitivity bound R = Omega(s(f)) at a maximal non-property input. It settles every monotone property that has a maximal non-property (or a minimal property) input with Theta(n^2) sensitive pairs. All subgraph-containment properties are of this kind; the same argument for graphs, using Kászonyi–Tuza saturation, is classical. The open cases of the Yao–Karp conjecture are properties whose extremal inputs all have o(n^2) sensitivity, where the best bound remains n^{4/3} log^{1/3} n (Chakrabarti–Khot 2001) or n^{4/3}/p^{1/3} (Friedgut–Kahn–Wigderson 2002; O'Donnell–Saks–Schramm–Servedio 2005). Our evasiveness structure (fixed-point and orbit arguments) says nothing about such properties.

### Item 4 (flag on the repository note)

RankFunctionSpectraAndParityTrees, end of "Largest affine subspaces", says the certificate bound N - (max dimension) reaches D_xor only for symmetric [rank <= 1]. In its own table, M_2x2 with r = 1 has complement dimension 1, giving 4 - 1 = 3 = D_xor. M_3x3 with r = 2 has complement dimension 3, giving 9 - 3 = 6 = D_xor. Both are nonsingularity certificates, which is Theorem 1 for n = 2, 3. The sentence should read "among thresholds below full rank". No proof in the note depends on it.

### Item 5 (OPEN)

The OSSS inequality Var f <= Σ_i delta_i(T) Inf_i(f) needs a fixed coordinate system, while an adaptive parity tree changes basis along each path. The natural analogue replaces Inf_i by Pr[f(x) != f(x + w)], with w uniform in the kernel of the earlier queries and pairing to 1 with the current query. That quantity depends on the path, so no inequality in terms of f alone came out of it. No statement is claimed.

## What is new relative to the sources

1. Theorem 1: closest known results are the Quinlan / de Seguins Pazzis affine bound (pure linear algebra) and Theorem 6 of the repository note (deterministic depth). The new content is the combination: the zero-error, nondeterministic and deterministic parity complexities of SING_n coincide exactly.
2. Theorem 2: a direct corollary of Sun–Wang's split-model lower bound; only the transfer to parity trees is added.
3. Theorem 3: known method (sensitivity at a saturated input; Kászonyi–Tuza for graphs); only the digraph count and the pairing with eventual evasiveness are new, and they are routine.
4. Item 4: a correction, not a theorem.

## Enumeration-only data

Program: prog/affine_nonsing.cpp, compiled with g++ -O2 -std=c++17. It searches exhaustively for the largest linear W in M_n(F_2) with I + W contained in GL_n.
- n = 2: maximum 1 = C(2,2) (complete search).
- n = 3: maximum 3 = C(3,2) (complete search, 1790 nodes).
- n = 4: a subspace of dimension 6 = C(4,2) was found. The search for dimension 7 did not finish in 110 s. No conclusion is drawn; the bound is a cited theorem.
Block upper-triangular constructions with diagonal blocks taken from a hyperplane of F_{2^k} avoiding 1 reach C(n,2) exactly when every block has size 1 or 2, and fall short otherwise. The deficit per block is (k-1)(k-2)/2.

## Open questions

1. Is R_{1/3}^xor(SING_n) = (c + o(1)) n^2 with c < 1/2? Equivalently: does bounded error give a constant-factor saving over D^xor = n(n+1)/2?
2. What are R_0^xor and C^xor for nonsingularity of alternating (n even) and symmetric matrices over F_2? Theorem 1 would extend if the largest affine space of nonsingular alternating matrices had dimension C(n,2) - n^2/4. The repository data, Alt_4 with value 2, agree.
3. For digraph F-freeness, is R_0(f) = n(n-1) - Theta(sat(n,F))? In particular, is it n(n-1) - O(n) for every F?
4. Prove an OSSS-type inequality for parity decision trees that is tight for SING_n.
5. Yao–Karp for any named class not covered by the sensitivity argument of Theorem 3 (this was target (A); not achieved).

## Credits

R. Quinlan; C. de Seguins Pazzis (affine spaces of nonsingular and rank-bounded-below matrices, all fields; classification for at least three elements, arXiv 1102.2493; survey statement arXiv 2405.02689); X. Sun and C. Wang (STACS 2012); M. Chu and G. Schnitger (deterministic split-model singularity); A. C.-C. Yao (minimax principle; Yao–Karp conjecture); A. Chakrabarti and S. Khot; E. Friedgut, J. Kahn and A. Wigderson; R. O'Donnell, M. Saks, O. Schramm and R. Servedio; L. Kászonyi and Zs. Tuza; R. Shi (eventual evasiveness, extended to digraphs in the repository note ExactQueryComplexityIII).
