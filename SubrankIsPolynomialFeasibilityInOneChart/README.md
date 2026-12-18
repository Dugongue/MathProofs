# Subrank is polynomial feasibility in one chart, and an assessment of eight claimed tensor-complexity results

Status: informal, for review. Correction note: NP-hardness of subrank and of border-subrank-type thresholds, presented as new in the repository note SubrankIsNPHard, was already proved in WitnessComplexity, TensorThresholdsAndRecovery and DiagonalTensorComplexity (Subrank.md, Theorem 1); see the assessment below.

## Headline

**Best new theorem (Theorems N1–N3).** There is a short construction, uniform over all fields, that turns any system of integer polynomial equations into an integer tensor T with Q̲_F(T) = n over every field F, and with Q_F(T) = n when the system has a solution in F and Q_F(T) = n − 1 when it does not. Combined with the Bhargava–Burungale theorem that Z is Diophantine in Q, this gives a single fixed-format integer tensor family T(e) over Q with one integer parameter e. For this family, "Q_Q(T(e)) = n" is c.e.-complete, and so is "subrank equals border subrank". Subrank is decidable over a field exactly when Hilbert's tenth problem is decidable over it, and an explicit tensor built from Selmer's cubic breaks the Hasse principle for subrank.

**Most important assessment finding.** All eight items restate the David Ganz Hexagon papers (2612.02495, 02001, 02657, 02756, 03148, 00981, 03193, 03146 and 01549) or the repository notes behind them. Items 25 and 29 are valid as worded. Items 26, 27, 28, 31 and 32 need scope corrections. Item 30 is not a theorem: it misreads a heuristics table. The repository is also inconsistent with itself. SubrankIsNPHard (pushed 2026-12-18) claims novelty for NP-hardness of subrank and lists NP-hardness of border subrank as open. Both were proved earlier, in WitnessComplexity, TensorThresholdsAndRecovery and DiagonalTensorComplexity (Subrank.md, Theorem 1).

## Assessment

| Item | Verdict | Source | One-line reason |
|---|---|---|---|
| 25 | VALID | Ours: Hexagon 2612.02495; repository WitnessComplexity (Subrank.md), TensorThresholdsAndRecovery (Adjacent.md) | The binary, sparse, symmetric-slice construction is in the repository. A simpler integer-entry proof is Theorem N1 below. It supersedes SubrankIsNPHard, Theorem A |
| 26 | VALID-WITH-CORRECTION | Ours: Hexagon 2612.02001, 2612.02657, 2612.02495; repository DiagonalTensorComplexity (Subrank.md, Spanning.md), ComplexityBridges (subrank) | "Every characteristic" means over the algebraic closure of each prime field. The constant gaps hold for border rank and for border subrank in order ≥ 4 or in characteristic 2. Complex order-three border subrank gaps are open |
| 27 | VALID-WITH-CORRECTION | Ours: Hexagon 2612.02756; repository OneEntryUniversality (Pencil.md) | "Collapses to r^a" refers to the a-fold grouped product. Over Z its rank is r^a or r^a + 1 |
| 28 | VALID-WITH-CORRECTION | Ours: Hexagon 2612.03148; repository FourRealizations, SpectraAndRealizations, MatroidSpectra | The array is fixed except for one integer entry. The programmable rings are Z[S⁻¹] for S inside a finite prime set chosen after the array |
| 29 | VALID | Ours: Hexagon 2612.00981; repository CanonicalFormsAndPNP | The anchor proof checks and relativizes. It is about unrestricted relations; the balanced case differs (Fortnow–Grochow, Thm 5.5) |
| 30 | FALSE (as a theorem) | Ours: Hexagon 2612.03193 | §1.1 of the paper pairs failure modes with domain changes to try. "A determinant cancels" is a symptom with suggested remedies, not a proved obstruction |
| 31 | VALID-WITH-CORRECTION | Ours: Hexagon 2612.03146 | The result is for orthogonal and unitary actions over finite fields, not GL-tensor isomorphism. Proof not re-checked |
| 32 | VALID-WITH-CORRECTION | Ours: Hexagon 2612.01549, Theorem 9.1 | It is over explicitly given finite fields of characteristic 2. The root-extraction hardness is built from diagrams of linear maps, not from bare quadratic tuples |

### Corrections in full

**Item 25 (no correction; scope note).** Over each fixed field F, deciding Q_F(T) ≥ r for binary three-way tensors is polynomial-time equivalent to feasibility over F of finite systems of integer polynomial equations. The binary refinement has symmetric slices of matrix rank ≤ 2 with at most eight ones each. It comes from the repository construction (TensorThresholdsAndRecovery, Adjacent.md), which was read but not re-derived line by line. Theorem N1 re-proves the equivalence independently with integer (not binary) entries. The 2026-12-18 package SubrankIsNPHard (Theorem A: NP-hard over every field, NP-complete over finite fields) is the special case "3-colourability ≤ feasibility". Its "new as far as the sources show" claim should cite these earlier notes.

**Item 26.** Corrected wording:
(a) For concise binary three-way tensors, deciding Q̲_k(T) ≥ n is NP-hard when k is algebraically closed of any characteristic, with border subrank defined by Zariski closure. On positive instances there is an exact integral restriction to ⟨n⟩. Source: DiagonalTensorComplexity, Subrank.md, Theorem 1 with Lemma 2 and the colouring section. I checked the valuation-ring argument of Lemma 2: a full symmetric degeneration forces a nonzero rank-one matrix into the slice span. Spanning.md gives slice spaces with no rank-one point at all on negative instances.
(b) Deciding "complex border rank ≤ r" is NP-hard for zero-one tensors whose symmetric slices are linearly independent, with r equal to the number of slices (Hexagon 2612.02001). Counting the points of the rank-one section is #P-hard even when an optimal decomposition is supplied (same paper).
(c) Constant-factor gaps: for every rational 1 < γ < 250/249, it is NP-hard to tell ordinary rank ≤ r from border cactus rank > γr (Hexagon 2612.02657). For border subrank, constant relative gaps are claimed only in fixed order ≥ 4 over every field and in order 3 in characteristic 2 (2612.02495; ComplexityBridges). The complex order-three border-subrank gap problem is open.
(d) Repository inconsistency: SubrankIsNPHard, item 7, lists "Is Q̲(T) ≥ r NP-hard?" as open, but (a) answers it at the threshold r = n.

**Item 27.** Corrected wording: there is a fixed-format family T(e) of integer three-way tensors. All entries except one are 0 or 1, and the remaining entry is the integer e. Deciding rank_Z T(e) = r, where r is the number of third slices (equal to the flattening bound), is c.e.-complete. For the a-fold grouped product, rank_Z = r^a if every factor has one-copy rank r, and r^a + 1 otherwise. Over every nonzero commutative local ring, and over every Z[S⁻¹] with S a nonempty set of primes, the a-fold product always has rank r^a. These are exactly the subrings of Q that strictly contain Z. Source: Hexagon 2612.02756 and OneEntryUniversality. The local-ring mechanism (factors 2t − 1 and 5t − 1, one of 2 or 5 a unit in any local ring) was checked in SimultaneousUniversality, §1. The "every Z[S⁻¹]" step (distinct denominator primes on a triangular basis) was not re-checked.

**Item 28.** Corrected wording: one integer entry of an otherwise fixed binary array encodes two independent computations. One tests whether rank reaches the flattening bound; the other tests whether subrank reaches the dimension bound. For any finite prime set P chosen after the array, the two tests over the rings Z[S⁻¹] (S ⊆ P) can be any two monotone families of c.e. predicates (upward closed in S). Over every other unital subring of Q, and over every nonzero commutative local ring, both bounds are attained. Source: Hexagon 2612.03148. Not re-checked beyond the abstract and the repository summaries.

**Item 29 (scope note).** Theorem (CanonicalFormsAndPNP): for every oracle A, P^A = NP^A ⇔ every equivalence relation with a poly-time (relative to A) complete invariant has a poly-time canonical form ⇔ the same with shortlex-first representatives. The forward direction uses classes made of an anchor of length (n+2)^d and the short witness strings. A polynomial clock cannot output the anchor from a witness string, so the anchor's canonical form reveals a witness. I checked this. The statement is about unrestricted relations; for polynomially balanced classes the analogue can fail (Fortnow–Grochow, Theorem 5.5). "Complete invariants can be easy while canonical forms are hard" holds unless P = NP.

**Item 30.** Hexagon 2612.03193 ("Changing the Domain of a Mathematical Problem") is a methods monograph. Its table "Choose a route by its obstruction" (§1.1) lists what defeats a current approach, for example "A determinant cancels". Next to each it gives a first change to try, for example "Character twists, unsigned support or moments". Counting gadgets, geometric rank lower bounds, universal existence via matchings, and determinant cancellation are worked techniques for successful domain changes, not obstructions. No theorem in the paper says domain-changing reductions are obstructed by them. Correct reading: a heuristic correspondence between failure modes and transfer techniques.

**Item 31.** Corrected wording: there is a deterministic polynomial-time partial decision algorithm for equivalence of rectangular three-tensors over finite fields under three independent standard orthogonal or unitary groups. It recognizes an invariant set of sources with probability at least an absolute constant in every format. When all dimensions are ≥ 2 and the median dimension is b, the rejection probability is O((1 + log b)²/b). It decides equivalence of every recognized source to every target. In the matrix case a signed polynomial count controls the determinant constraint (Hexagon 2612.03146, §6). The result does not cover GL-tensor isomorphism. Proof not re-checked.

**Item 32.** Corrected wording (Hexagon 2612.01549, Theorem 9.1): the setting is ordered tuples of homogeneous quadratic forms over an explicitly given finite field of characteristic 2, with the field degree part of the input. Deciding simultaneous isometry, constructing one and counting all are deterministic polynomial time. With h determinant prescriptions on named spaces, joint feasibility and exact counting are polynomial for arbitrary h, and the attainable determinant tuples form a coset with a polynomial-size description. Construction is polynomial for fixed h. For varying h, construction is polynomial-time equivalent to root extraction (given binary d and a, find z with z^d = a). The reduction from root extraction uses diagrams of linear maps with vertex dimensions ≤ 3. Whether bare quadratic tuples already carry it is not stated.

## Summaries of valid items

**25. Subrank is as hard as polynomial feasibility over each field.** By Strassen's definition, Q_F(T) ≥ n for T ∈ F^n⊗F^n⊗F^c holds iff the slice span contains a frame: n rank-one matrices whose left and right vectors are bases. With symmetric slices, rank-one elements are scalar multiples of squares zz^T. Choose the slice span so that the squares in it are the homogenized solutions of the system, plus a fixed family spanning a hyperplane. Then full subrank becomes solvability. The converse is the existential definition of subrank. Source: Hexagon 2612.02495; WitnessComplexity; TensorThresholdsAndRecovery. Theorem N1 below is a one-chart version.

**26. Border hardness.** Over algebraically closed fields of every characteristic, full border subrank is NP-hard. A valuation-ring argument shows that a degeneration of symmetric slices to ⟨n⟩ forces a rank-one matrix into the slice span. A 3-colouring section has no such matrix on negative instances and a 0/1 square basis on positive ones. Complex border rank ≤ r is NP-hard for zero-one tensors with independent symmetric slices (Hexagon 2612.02001), NP-hard to approximate within any γ < 250/249 (2612.02657), and the associated point counts are #P-hard.

**27. Integral rank with one variable entry.** A fixed pencil T(e) encodes a c.e.-complete set through "rank_Z T(e) = r". After inverting any prime, or over any local ring, the rank is always the flattening bound. In tensor powers the defect is exactly one. Source: Hexagon 2612.02756; OneEntryUniversality.

**28. Two independent programmable tests.** One varying entry of a fixed binary array simultaneously programs whether rank attains the flattening bound and whether subrank attains the dimension bound, over the localizations Z[S⁻¹] for S inside a finite prime set. Each test can be any monotone family of c.e. predicates. Source: Hexagon 2612.03148.

**29. Invariants versus canonical forms.** For every oracle, P = NP iff every equivalence relation with a polynomial-time complete invariant has a polynomial-time canonical form. The proof uses classes made of one exponentially long anchor and short witness strings. Source: Hexagon 2612.00981; CanonicalFormsAndPNP.

**31. Average-case orthogonal and unitary tensor isomorphism.** Testing two algebras generated by ordered contractions recognizes a constant fraction of sources and decides equivalence on them. The rejection probability decays like (log b)²/b in the median dimension. Source: Hexagon 2612.03146.

**32. Char-2 quadratic tuples.** Simultaneous isometry of quadratic tuples over explicit char-2 finite fields is in deterministic P, including counting. Determinant prescriptions form a coset problem. Witness construction for unboundedly many prescriptions is equivalent to root extraction. Source: Hexagon 2612.01549, Theorem 9.1. This is a solved instance of the determinant-coset extraction problem in item 8: the coset Δ is computed exactly, and only extracting a coset element costs a root extraction.

## New results from crossing

| # | Statement | Status |
|---|---|---|
| N1 | One-chart theorem: from any integer polynomial system Σ one computes, uniformly over all fields, an integer tensor T_Σ ∈ Z^n⊗Z^n⊗Z^c with symmetric slices such that for every field F: Q̲_F(T_Σ) = n, and Q_F(T_Σ) = n if Σ is solvable in F, n − 1 otherwise. Hence subrank over F ≡_p feasibility over F, even under the promise Q̲ = n | PROVED |
| N2 | Field transfer: for every field F, subrank over F is decidable iff H10(F) is. Subrank is undecidable over Q, every number field, every global function field, R(t) and C(t₁,t₂), and decidable over algebraically closed, real closed, finite and p-adic fields. "Q_F(T) = Q̲_F(T)" is undecidable over the same fields | PROVED (from cited H10 theorems) |
| N3 | Fixed format over Q: there is an integer tensor family T(e) of fixed format with symmetric slices. All entries are fixed integers except two symmetric entries equal to the integer parameter e. The set {e : Q_Q(T(e)) = n} is c.e.-complete, while Q̲_Q(T(e)) = n for every e. The same over a number field K, conditional on Z being Diophantine in K | PROVED over Q (uses Bhargava–Burungale); CONDITIONAL over K |
| N4 | Hasse principle fails for subrank: the explicit integer tensor T_Sel built from Selmer's 3x³ + 4y³ + 5 = 0 has Q_{Q_v}(T_Sel) = n at every place v and Q_Q(T_Sel) = n − 1 | PROVED |

### Definitions

F is a field. For T ∈ F^{n₁}⊗F^{n₂}⊗F^{n₃}, the subrank Q_F(T) is the largest r with ⟨r⟩ = (A,B,C)·T for matrices A, B, C over F. The border subrank Q̲_F(T) is the largest r with ⟨r⟩ = lim_{t→0}(A_t,B_t,C_t)·T for A_t, B_t, C_t over F[t,t⁻¹] (Laurent degeneration over F). Over algebraically closed fields this is the Zariski-closure definition. H10(F), equivalently POLYFEAS_F, is the problem of deciding whether a finite system of polynomial equations with integer coefficients has a solution in F.

**Frame criterion** (SubrankIsNPHard, Proposition 1, with its symmetric remark). Let T ∈ F^n⊗F^n⊗F^c have slice span S(T). Then Q_F(T) ≥ n iff S(T) contains n rank-one matrices x_k y_kᵀ with (x_k) and (y_k) bases. If S(T) consists of symmetric matrices, every rank-one element is λzzᵀ, and Q_F(T) ≥ n iff S(T) contains z_k z_kᵀ for a basis (z_k). This holds in every characteristic: x_i y_j = x_j y_i for all i, j forces y ∥ x.

**Circuit form.** A circuit system has variables x_1, …, x_m. Each variable has at most one definition of one of the forms: *constant* x_v = 1, *sum* x_p = x_k + x_l with k, l < p (k = l allowed), or none (*free*). A finite list of *product constraints* x_p = x_k x_l has k ≠ l, and each unordered pair {k,l} occurs at most once.

**Lemma 0 (normalization).** Every finite integer polynomial system Σ can be converted in polynomial time into a circuit system Σ′ such that, for every field F, the solutions of Σ in F are exactly the projections of the solutions of Σ′ in F.

*Proof.* Use the following gadgets; each works over every field.
- *Equality* x_a = x_b: take a fresh constant u and impose the product x_a = x_b·x_u (b ≠ u).
- *Zero*: a free variable z, a sum s = z + u, and the product s = u′·u″ with fresh constants u, u′, u″. Then s = 1 and z = 0.
- *Negation* of x_a: a free w, the sum s = x_a + w, and the equality s = z with z a zero variable.
- *Integer constants*: binary doubling chains of sums from constants.
- *Squares* x_a²: a free copy a′ with the equality x_{a′} = x_a, then the product x_p = x_a x_{a′}.
- *Repeated pairs*: if the pair {k,l} is needed again, reuse the existing output p through an equality.
- *Polynomial equations*: introduce one variable per monomial and per partial sum, using these gadgets and sums, and finish with an equality to a zero variable.
- *Several definitions*: if a variable would need two, give it one and link a copy through an equality.
Every gadget is a polynomial identity over Z, so solvability transfers over every field. ∎

### Theorem N1 (one-chart theorem). PROVED.

*Construction.* Let Σ′ be in circuit form with m variables, and put n = m + 1 with coordinates 0, 1, …, m. Let W ⊆ Sym_n be the set of symmetric M satisfying:
(D1) M_{0v} = M_{00} for each constant v;
(D2) M_{0p} = M_{0k} + M_{0l} for each sum p = k + l;
(P) M_{kl} = M_{0p} for each product constraint x_p = x_k x_l.

*Free entries:* M_{00}, the entries M_{0i} for free variables i, all diagonal entries M_{kk} (k ≥ 1), and the off-diagonal M_{kl} (k, l ≥ 1) whose pair is not a product pair. Every other entry is *determined*.
- By induction on p, (D1) and (D2) express each M_{0p} for a defined p as an integer combination of M_{00} and the free M_{0i}.
- (P) then sets each product-pair entry M_{kl} equal to the already determined M_{0p}.

Product-pair entries never occur in (D1) or (D2), and distinct product constraints use distinct pairs, so the substitution has no cycles. Hence, over every field F, the solution space W_F of (D1), (D2), (P) is parametrized bijectively by the free entries.

For each free entry φ let B_φ ∈ Sym_n(Z) be the matrix with φ = 1, all other free entries 0, and determined entries computed by the formulas. Let T_Σ be the tensor whose third slices are the B_φ. Then S(T_Σ ⊗ F) = W_F for every F. The coefficients have polynomially many bits, so T_Σ is computable in polynomial time.

*Rank-one points.* Let z ∈ F^n with zzᵀ ∈ W_F, z ≠ 0. Conditions (D1), (D2) and (P) read z_0 z_v = z_0², z_0 z_p = z_0 z_k + z_0 z_l and z_k z_l = z_0 z_p.
- If z_0 ≠ 0, then x_i = z_i/z_0 satisfies x_v = 1, x_p = x_k + x_l and x_k x_l = x_p, so x solves Σ′ in F. Conversely, each solution x gives z = (1, x) with zzᵀ ∈ W_F.
- If z_0 = 0, the conditions reduce to z_k z_l = 0 on product pairs.
- E_kk = e_k e_kᵀ ∈ W_F for each k ≥ 1, because E_kk is the basis element of the free diagonal entry M_{kk}. So the rank-one points with z_0 = 0 span exactly the hyperplane H = {z_0 = 0}.

*Subrank.* Suppose Σ is solvable in F, with solution x. Then (1,x), e_1, …, e_m is a basis whose squares lie in W_F, so the frame criterion gives Q_F(T_Σ) = n.

Suppose Σ is not solvable. Every square in W_F has z ∈ H, so there is no frame and Q_F(T_Σ) ≤ n − 1. Equality holds: let A = B: F^n → F^m send e_0 ↦ 0 and e_k ↦ e_k, and let row k of C select B_{M_{kk}} = E_kk. Then (A,B,C)·T_Σ = ⟨m⟩.

*Border subrank.* Use A_t = B_t = diag(t⁻¹, 1, …, 1). Select the slices E_11, …, E_mm (unchanged by A_t) and t²B_{M_{00}}. The (0,0) entry of B_{M_{00}} is 1. Under t²A_t(·)A_tᵀ, the (0,0) entry stays 1, entries in row and column 0 gain a factor t, and all other entries gain t². So the limit is E_00, the tensor tends to ⟨n⟩, and Q̲_F(T_Σ) = n over every field.

*Equivalence.* "Q_F(T) ≥ r" is the solvability over F of the r³ cubic equations Σ T_{ijl}A_{ai}B_{bj}C_{cl} = δ_{abc}, which have integer coefficients when T has integer entries (if r exceeds a side length, output a fixed unsolvable system). Together with the construction this gives Karp reductions both ways between POLYFEAS_F and "Q_F(T) ≥ r". The same holds for the promise problem "given Q̲_F(T) = n, decide Q_F(T) = n". ∎

*Remark.* This construction is not binary. The binary sparse version of item 25 needs the two-branch selector of TensorThresholdsAndRecovery. N1 trades binarity for a one-line rank-one analysis.

### Theorem N2 (field transfer and classification). PROVED, given the cited H10 results.

For every field F, H10(F) ≤_p {(T, r) : Q_F(T) ≥ r} ≤_p H10(F) (Theorem N1). In particular subrank over F is decidable iff H10(F) is.

The promise problem "given Q̲_F(T) = n, decide Q_F(T) = Q̲_F(T)" is equivalent to H10(F) as well. So de-bordering subrank is undecidable whenever H10(F) is.

*Consequences:*
- Undecidable over Q and over every number field. This uses Bhargava–Burungale (arXiv 2611.16130: Z is Diophantine in Q), cited as an announced 2026 result treated as established.
- Undecidable over F_q(t) for odd q (Pheidas 1991), in characteristic 2 (Videla 1994), and over every global function field (Shlapentokh; Eisenträger).
- Undecidable over R(t) (Denef 1978) and over C(t₁, t₂) (Kim–Roush 1992).
- Decidable over algebraically closed fields (quantifier elimination), real closed fields (Tarski), explicitly given finite fields, and Q_p (Ax–Kochen–Ershov).
- Over C(t), decidability of subrank is equivalent to the open problem H10(C(t)).

*Proof.* Theorem N1, combined with the cited decidability statements. ∎

### Theorem N3 (fixed format over Q). PROVED over Q; CONDITIONAL over number fields.

There are fixed integers n, c and an integer-entry tensor family T(e) ∈ Z^n⊗Z^n⊗Z^c (e ∈ Z) with symmetric slices. All entries are independent of e except the two symmetric entries (0,v) and (v,0) of one slice, which equal e. The family satisfies:
- Q̲_Q(T(e)) = n for every e;
- Q_Q(T(e)) ∈ {n − 1, n};
- {e : Q_Q(T(e)) = n} is c.e.-complete.

The same holds over a number field K if a c.e.-complete set is Diophantine over K with an integer parameter, for example if Z is Diophantine in K.

*Proof.* Let K ⊆ N be c.e.-complete. By the Davis–Putnam–Robinson–Matiyasevich theorem (with a fixed number ν of unknowns, Jones), there is an integer polynomial f(e, w) with e ∈ K ⇔ ∃w ∈ Z^ν: f(e,w) = 0. By Bhargava–Burungale there is an integer polynomial g with Z = {u ∈ Q : ∃y ∈ Q^N g(u,y) = 0}. Hence

e ∈ K ⇔ ∃w ∈ Q^ν, y⁽¹⁾, …, y⁽ν⁾ ∈ Q^N: f(e,w) = 0 ∧ ⋀_i g(w_i, y⁽ⁱ⁾) = 0.

This is one fixed system with the integer e as a parameter. Replace e by a variable x_v with the new definition type "x_v = e·1", that is, condition M_{0v} = e·M_{00}. This is still a triangular definition, so the argument of N1 is unchanged. Use v only through a free copy v′ with the product constraint x_{v′} = x_v x_u (u a constant), and use v′ everywhere else. Then v is never a summand and never a product output. Its row-0 entry M_{0v} = eM_{00} is copied nowhere, because the product pair {v,u} gets the value M_{0v′}, a free entry.

Normalize the rest by Lemma 0. Theorem N1 then gives T(e) with the stated entry pattern and fixed format, Q̲ = n, and Q = n iff e ∈ K. Membership is c.e. because Q_Q ≥ n is an existential statement over Q. ∎

*Corollary.* {e : Q_Q(T(e)) = Q̲_Q(T(e))} is c.e.-complete for one fixed-format integer family. This is the subrank counterpart of FixedFormatRationalTensorRankIsUndecidable (rank).

### Theorem N4 (Hasse failure for subrank). PROVED.

Let Σ_Sel be the circuit form (Lemma 0) of 3x³ + 4y³ + 5 = 0, and let T_Sel = T_{Σ_Sel} be the tensor from N1. Then:
- Q_{Q_p}(T_Sel) = n for every prime p, and Q_R(T_Sel) = n;
- Q_Q(T_Sel) = n − 1;
- Q̲ = n over every field.

*Proof.* The projective curve C: 3X³ + 4Y³ + 5Z³ = 0 is smooth over Q, has points over R and over every Q_p, and has no rational point (Selmer 1951). Over a local field, a smooth curve with one point has infinitely many (implicit function theorem). The line Z = 0 meets C in at most three points, so C has affine points over every completion. Therefore Σ_Sel is solvable over R and every Q_p, but not over Q. Theorem N1, which holds over every field, gives the claim. ∎

*Remark.* Combined with N3, the Hasse defect of subrank ("locally full, globally not") contains a c.e.-complete set of parameters in fixed format, by the same argument as TensorHasseDefectAndAsymptoticInvariants (rank). Run N3 with a universal family whose local solvability holds at every place, using the auxiliary-factor trick (2t − 1)(5t − 1)·f of SimultaneousUniversality, §1, adapted to fields. That adaptation is not written out here, so this remark is not claimed.

## What is new relative to the sources

- N1: a one-chart, field-uniform proof of the item-25 equivalence, in which full border subrank holds on every instance. It is shorter than the two-branch construction but not binary.
- N2: the field-by-field decidability table for subrank and for de-bordering. Earlier notes state polynomial-time equivalence over each field, or undecidability over Q via H10(Q) for the Laurent border version (DiagonalTensorComplexity, Subrank.md, Theorem 3). They do not give the classification across global fields, function fields and local fields.
- N3: fixed-format, one-parameter c.e.-completeness of rational subrank and of "Q = Q̲". The rank analogue exists (FixedFormatRationalTensorRankIsUndecidable); the subrank one was not found.
- N4: the first explicit Hasse-principle failure for subrank. The rank analogue is in TensorHasseDefectAndAsymptoticInvariants.

## Enumeration-only data

One C++ program (g++ -O2 -std=c++17, under one second) tested 1600 random circuit systems over F₂, F₃, F₅ and F₇, with up to 7 variables (1290 solvable). For each system it checked two things:
- The kernel of (D1), (D2) and (P) over F_p has dimension equal to the number of free entries. This confirms that the integer basis spans W_F in every characteristic tested.
- The span of all z with zzᵀ ∈ W_{F_p} has dimension n if the system is solvable over F_p and n − 1 otherwise.

Both checks gave 0 mismatches. These are sanity checks, not proofs.

## Open questions

1. A binary fixed-format version of N3: one varying entry, all other entries in {0,1}.
2. Rational border subrank: is "Q̲_Q(T) ≥ r" decidable? The N1 instances have constant border subrank, so they carry no information about it.
3. A constant-factor gap for complex order-three border subrank (items 26(c), 2612.02495).
4. Subrank over C(t): it is equivalent to H10(C(t)) by N2, which is open.
5. Fixed-format Hasse-defect c.e.-completeness for subrank (remark after N4).
6. Item 32 and determinant cosets: can the root-extraction step be avoided for SL-isometry of quadratic tuples alone (a single prescription "det = 1" on every space, with the number of spaces varying)? This is the char-2 analogue of the KUM component of Grochow–Qiao's Open Question 1.9.
