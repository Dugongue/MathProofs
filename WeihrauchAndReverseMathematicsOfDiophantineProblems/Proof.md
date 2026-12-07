# Weihrauch degrees and reverse mathematics of Diophantine problems: proofs

Status: written proof, not independently audited.

This completes the table of the earlier package WeihrauchDegreesOfDiophantineDecisionAndSearch (cited below as [W]). There: Dec_Z <_W LPO, Dec^ω_Z ≡_W LPO, Inf^ω_Z ≡_W LPO′, Find_Z computable. For the ring R = O(C²) with L = {z₁, z₂, e^{2πiz₁}, e^{2πiz₂}}: parametrised decision ≡_W χ_{Π¹₁}, parametrised search ≡_W C_{N^N}, and the ω-model closure theorem. Facts about the Weihrauch lattice are from Brattka–Gherardi–Pauly (Weihrauch complexity in computable analysis, 2021); facts about subsystems are from Simpson (Subsystems of Second Order Arithmetic, 2nd ed., 2009).

## 1. Single-system decision problems: the discrete degrees

For A ⊆ N let χ_A : N → {0,1} be its characteristic function, N represented discretely.

**Lemma 1.1.** For A, B ⊆ N:
(a) χ_A ≤_W χ_B ⟺ A ≤_{1-tt} B (one query, computable truth table depending on the input);
(b) χ_A ≤_sW χ_B ⟺ A ≤_m B, or A ≤_m N∖B, or A ∈ {∅, N}.

*Proof.* On discrete inputs a computable K is a computable k : N → N, and H(n, b) is a computable function of n and the answer bit. So χ_A ≤_W χ_B iff there are computable k, H with χ_A(n) = H(n, χ_B(k(n))), which is a one-query truth-table reduction. In the strong version H sees only b, so H is one of the four maps {0,1} → {0,1}: identity, negation, or a constant. ∎

**Corollary 1.2.** Let R be a ring whose H10 is c.e. and 1-tt-complete. Then Dec_R ≡_W χ_K (K the halting set). If H10(R) is m-complete, Dec_R ≡_sW χ_K. This holds for all Σ₁-complete problems of the stock: H10 over Z, every ring of integers, Q assuming Bhargava–Burungale (arXiv 2611.16130), polynomial rings in characteristic 0, the product and fixed-shape fragments. Decision problems with incomplete c.e. H10 (computable fields of incomplete c.e. degree) realise the discrete degree of any c.e. 1-tt degree.

**Proposition 1.3 (position of χ_K).**
(a) χ_K <_W LPO and χ_K <_W C_N (≡_W lim on N).
(b) χ_K and C_2 (choice on {0,1}) are Weihrauch-incomparable.
(c) χ_K is not ≤_W any problem all of whose instances have computable solutions computable uniformly from the instance (no reduction to a computable problem), and every problem with only discrete inputs and N-valued outputs that is ≤_W χ_K is ≤_W χ_K by a reduction of the form of Lemma 1.1.

*Proof.* (a) χ_K ≤_W LPO: n ↦ the sequence that is 0 until φ_n(n) halts. χ_K ≤_W lim_N: n ↦ (χ_{K_s}(n))_s. Strictness: LPO ≤_W C_N, and LPO ≰_W χ_K by the continuity argument of [W], Theorem 2.1(b): the discrete instance K(p) is fixed by a finite prefix of p.
(b) C_2 ≰_W χ_K by the same continuity argument. Take the name of S = {0,1} with nothing removed. K and H are fixed on a prefix, giving an answer c. Extend the name by removing c. Conversely suppose χ_K ≤_W C_2 via k, H, where k(n) names a nonempty co-c.e. S_n ⊆ {0,1} and H(n, b) = χ_K(n) for every b ∈ S_n. "c ∉ S_n" is Σ₁ (c is removed at some stage). Claim: for i ∈ {0,1},

  χ_K(n) = i ⟺ ∃b ∈ {0,1} [ H(n,b)↓ = i ∧ ( 1−b ∉ S_n ∨ H(n,1−b)↓ = i ) ].

⇒: pick b ∈ S_n, so H(n,b) = i. If 1−b ∈ S_n, then H(n,1−b) = i as well; otherwise 1−b ∉ S_n. ⇐: if 1−b ∉ S_n, then b ∈ S_n (S_n is nonempty) and χ_K(n) = H(n,b) = i. If H(n,0) = H(n,1) = i, the element of S_n gives χ_K(n) = i. Both right-hand sides are Σ₁, so K and its complement are c.e., a contradiction.
(c) is Lemma 1.1. ∎

So the decision problem for one Diophantine system is a *discrete* degree. It sits strictly below LPO and C_N, it is incomparable with C_2, and it is determined by the 1-tt degree of the solvable set. The non-discrete degrees LPO, lim and LPO′ appear only for list inputs ([W]) or for real parameters (§2).

**Conditional row (counting and infinitude).** Under Matiyasevich's announced single-fold representation over N, Inf_N (infinitely many solutions) is Π₂-complete via m-reductions, so χ_{Inf_N} ≡_sW χ_{Tot} (Tot the index set of total functions). Over Z only Σ₁-hardness and the Π₂ upper bound are known unconditionally (earlier packages), so the discrete degree of χ_{Inf_Z} is undetermined. We did not determine the degree of counting.

## 2. Real coefficients

For a fixed shape (m unknowns, degree δ, a chosen set of monomials whose coefficients are real inputs, the rest fixed integers), RDec_Z: given names of the real coefficients c, decide ∃y ∈ Z^m P_c(y) = 0. RDec_Q is the same with rational unknowns.

**Theorem 2.1.**
(a) For every shape, RDec_Z ≤_W LPO′ and RDec_Q ≤_W LPO′.
(b) Shape "y − a = 0", one integer unknown, one real coefficient a: RDec_Z ≡_W LPO.
(c) Shape "y − a = 0" with one rational unknown: RDec_Q ≡_W LPO′.
(d) Shape {a·y₁ − y₂ = 0, y₁ − (2u − 1)(3v − 1) = 0}, four integer unknowns, one real coefficient: RDec_Z ≡_W LPO′.

*Proof.* (a) For fixed y, "P_c(y) = 0" is Π⁰₁ in the name of c (equality of reals is co-c.e.), so "∃y" is Σ⁰₂ in the name. Deciding a Σ⁰₂ property of the input uniformly is ≤_W LPO′ (cited fact, as used in [W]).
(b) The answer is "a ∈ Z". Z is closed in R, so "a ∉ Z" is Σ⁰₁ in the name and χ_Z ≤_W LPO. Conversely p ↦ a_p := Σ_k [p(k) ≠ 0 and p(i) = 0 for i < k] 2^{−k−1} gives a_p = 0 if p = 0^ω and a_p ∈ (0, 1) otherwise.
(c) The answer is "a ∈ Q". Upper bound by (a). Lower bound: an input of LPO′ is a convergent sequence (p_s) with limit q, and q = 0^ω is a Π⁰₂ property ∀i∃j R(i,j) of the input. As in [W], Theorem 2.1(c), compute a bit sequence r with infinitely many 1s iff the property holds (r_k = 1 iff at stage k the least unconfirmed i receives its first confirmation). Let a_r be the real whose binary expansion is the concatenation over k of "1 0^k" if r_k = 1 and "0" if r_k = 0. If r has finitely many 1s, a_r has finitely many 1s and is rational. If r has infinitely many 1s, the gaps between consecutive 1s of a_r tend to infinity, so the expansion is not eventually periodic and a_r is irrational. So q = 0^ω iff a_r ∉ Q, and LPO′ ≤_W χ_Q.
(d) Denef: y ≠ 0 ⟺ ∃u, v ∈ Z, y = (2u − 1)(3v − 1). (Write y = ±2^e·o with o odd; one of ±2^e is ≡ 2 mod 3; take it as 3v − 1 and the rest as 2u − 1.) So the system is solvable iff a·y₁ ∈ Z for some y₁ ≠ 0, iff a ∈ Q. Apply (c). ∎

So with real parameters the integer and rational versions separate at one unknown (LPO versus LPO′). Over Z, four unknowns already reach the top level LPO′ that bounds every shape.

## 3. Reverse mathematics

**Theorem 3.1 (integers).** RCA₀ proves: the set of solvable integer systems exists iff ∅′ exists. The same holds for "for every sequence of integer systems, the set of solvable members exists". This principle is strictly between RCA₀ and ACA₀.

*Proof.* MRDP is provable in EA (Gaifman–Dimitracopoulos), hence in RCA₀, which gives a Δ⁰₁ one-one reduction of ∅′ to H10 and back. A sequence of finite systems is a set S; its solvable members are Δ⁰₁ in S ⊕ H10. The Turing ideal of ∅′-computable sets satisfies the principle and not ACA₀. ∎

Since instances are finite, no set parameter enters, and the integer decision principle is the existence of one fixed set, not arithmetical comprehension.

**The two-variable entire ring.** Code an entire function on C² by Taylor coefficients with growth bounds, as in [W]. Let Red be the statement: for every tree T ⊆ N^{<N}, T has a path iff the system Ψ(g_T) of [W], Lemma 3.1, has a solution, and a path is Δ⁰₁ in any solution.

**Lemma 3.2.** ACA₀ ⊢ Red (ARGUED).

*Argument.* Forward: from a path, the solution is built by the interpolation (R2) and divisions (R3), (R3′) of [W]. Each is an explicit series or a Cauchy-integral quotient whose coefficients are computable from the data with computable bounds, so it exists by Δ⁰₁ comprehension, and the verification consists of estimates on power series. Backward: the path is read off from values of the solution at integer points (Δ⁰₁). Its correctness uses that horizontal restrictions satisfying the constant-defining formula are integer constants (little Picard and the divisibility (z − c) | e^{2πiz} − 1). These are statements of classical complex analysis about countably coded functions, whose standard proofs use sequential compactness, available in ACA₀. We did not write the ACA₀ proofs out, and RCA₀ or WKL₀ may suffice.

**Theorem 3.3 (over ACA₀, given Lemma 3.2).** The following equivalences hold over ACA₀:
(a) "every sequence of solvable parametrised systems (Ψ_n, g_n) over R has a sequence of solutions" ⟺ Σ¹₁-AC₀;
(b) "for every sequence of parametrised systems, the set of n with Ψ_n(g_n) solvable exists" ⟺ Π¹₁-CA₀;
(c) "for every two sequences (Ψ_n, g_n), (Ψ′_n, g′_n) with no n for which both are solvable, there is a set containing every n with Ψ_n(g_n) solvable and no n with Ψ′_n(g′_n) solvable" ⟺ ATR₀;
(d) "the set of solvable parameter-free systems over Z[L] exists" ⟺ the hyperjump of ∅ exists.

*Proof.* Solvability is Σ¹₁ in the codes: a solution is a set satisfying an arithmetical (indeed Π⁰₁) condition. Conversely, over ACA₀ every Σ¹₁ formula ∃X θ(n, X) is equivalent to "the tree T_n has a path" for a tree T_n arithmetical in the parameters, with X Δ⁰₁ in a path (Kleene normal form; Simpson, Lemma V.1.4). By Red the statement is equivalent to solvability of Ψ(g_{T_n}), and g_{T_n} is Δ⁰₁ in T_n. So each principle is equivalent to its version for Σ¹₁ formulas: (a) Σ¹₁-AC₀ (choice for Σ¹₁ formulas, where solutions give the X's through paths); (b) Σ¹₁-comprehension, i.e. Π¹₁-CA₀ (Simpson VI.1.1 for the tree form); (c) Σ¹₁-separation, equivalent to ATR₀ (Simpson V.5.1); (d) the lightface tree form, using the parameter-free systems Φ_T for computable T of the companion analytic-completeness package, computable uniformly in an index of T. ∎

Hence the strength of the solution-existence principle over the two-variable entire ring is Σ¹₁-AC₀. It holds in HYP, it is Π¹₂-conservative over ACA₀ (Simpson IX.4.4), and it is strictly weaker than ATR₀ (HYP is an ω-model of Σ¹₁-AC₀ but not of ATR₀). ATR₀ is the strength of the *separation* principle, and Π¹₁-CA₀ the strength of the *decision* principle. This matches the Weihrauch picture: search ≡_W C_{N^N} (whose parallel version corresponds to Σ¹₁-AC₀ on ω-models) and decision ≡_W χ_{Π¹₁}.

**Theorem 3.4 (the collapse theorems).**
(a) RCA₀ proves Myhill's isomorphism theorem: for A, B ⊆ N and one-one functions f, g with n ∈ A ⟺ f(n) ∈ B and n ∈ B ⟺ g(n) ∈ A, there is a bijection h, Δ⁰₁ in f ⊕ g, with n ∈ A ⟺ h(n) ∈ B.
(b) IΣ₁ proves, for indices e: if W_e is m-complete via a total computable reduction, then W_e is 1-complete and computably isomorphic to K (ARGUED).

*Proof.* (a) The back-and-forth construction defines h by primitive recursion relative to f ⊕ g. At each step the chase x ↦ f(x) ↦ (inverse of the current finite map) ↦ … stays inside a finite set and cannot cycle, by injectivity of f, g and of the finite map. So it ends within a bound that is Δ⁰₀ in the finite data, which is finite pigeonhole, available in RCA₀. Totality, injectivity and surjectivity are proved by Σ⁰₁ induction. (b) The proof m-complete ⇒ creative ⇒ 1-complete uses the recursion theorem with parameters and the s-m-n theorem, both formalised in EA, and a search whose termination follows from the hypotheses by Σ₁ induction. We did not write it out in IΣ₁. ∎

So the collapse theorems have no reverse-mathematical strength beyond RCA₀. The strength lies entirely in the *existence* principles of Theorems 3.1 and 3.3.

## 4. Weakest steps

- Lemma 3.2 (Red in ACA₀) is argued, not written out. Theorem 3.3 depends on it.
- Theorem 2.1(c),(d) and Proposition 1.3 are complete and elementary. Lemma 1.1 is folklore-level.
- Theorem 3.4(b) is argued.
