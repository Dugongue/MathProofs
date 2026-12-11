# Proofs: the normal-subgroup orbit law

Status: informal, not independently audited.

Throughout, G is a group acting on a set X, N ⊴ G, A = G/N is abelian and π : G → A is the quotient map. G-ORB is the problem "given x, y ∈ X, is there g ∈ G with gx = y?"; N-ORB is the same with g ∈ N. All groups below are finite unless said otherwise; the infinite-field rows of the table use only Lemma 1 and the cited packages.

## 1. The charge

**Lemma 1.** Let y = g₀x and S = Stab_G(x). Then {g : gx = y} = g₀S, and

N-ORB(x, y) holds ⟺ g₀S ∩ N ≠ ∅ ⟺ π(g₀) ∈ π(S).

The class c(x, y) := π(g₀)π(S) ∈ A/π(S) does not depend on the choice of g₀, and π(Stab y) = π(S).

*Proof.* The first identity is the orbit–stabiliser coset. g₀s ∈ N iff π(g₀) = π(s)^{-1}. A different choice g₀s changes π(g₀) by π(s) ∈ π(S). Stab y = g₀Sg₀^{-1} and π(g₀sg₀^{-1}) = π(s) because A is abelian. ∎

So N-ORB, restricted to pairs already known to be G-equivalent, is exactly the test c(x, y) = 1 in the **charge group** A/π(S), which depends only on the G-orbit. Every result below is a statement about how c can be computed.

## 2. The mark branch

**Hypotheses (M).**
- (M1) G acts faithfully on a finite set Ω, and π(g) is computable in polynomial time from the permutation that g induces on Ω.
- (M2) Exact pins are free: there is a polynomial-time map (x; ω_1, …, ω_k) ↦ x[ω_1, …, ω_k] (k ≤ |Ω|) into instances of G-ORB (or of a problem many-one reducible to it) such that x[ω⃗] ≅ y[ω⃗′] iff some g ∈ G has gx = y and gω_i = ω′_i for all i.
- (M3) Given a_0, a_1, …, a_r ∈ A, the test a_0 ∈ ⟨a_1, …, a_r⟩ is in polynomial time.

**Theorem 2.** Under (M), N-ORB ≤_T G-ORB by a deterministic reduction with O(|Ω|⁴) queries. The same queries solve G-search and compute generators of Stab_G(x).

*Proof.* Fix an ordering ω_1, …, ω_m of Ω.

*Search.* Suppose x ≅ y. Inductively assume ω′_1, …, ω′_i are found with x[ω_1..ω_i] ≅ y[ω′_1..ω′_i] (true for i = 0). Some g realising this maps ω_{i+1} somewhere, so for at least one ω ∈ Ω the query x[ω_1..ω_{i+1}] ≅ y[ω′_1..ω′_i, ω] is true; take ω′_{i+1} = ω. After m steps, any g realising the last true query satisfies gω_j = ω′_j for all j; by faithfulness this g is the unique group element inducing ω_j ↦ ω′_j, and it satisfies gx = y. At most m² queries. The same procedure works for pinned inputs (pins are prepended).

*Stabiliser generators.* Let S_i = {s ∈ S : sω_j = ω_j for j ≤ i}, so S_0 = S and S_m = 1. For each i and each ω ∈ Ω, test x[ω_1..ω_{i−1}, ω_i] ≅ x[ω_1..ω_{i−1}, ω]. When true, run the search on this pinned pair to get h_{i,ω} ∈ S_{i−1} with h_{i,ω}ω_i = ω. The elements h_{i,ω} (ω in the S_{i−1}-orbit of ω_i) are coset representatives of S_i in S_{i−1}, so S_{i−1} = ⟨S_i, h_{i,ω} : ω⟩, and by downward induction S = ⟨all h_{i,ω}⟩. At most m² searches, O(m⁴) queries.

*Decision.* Find g₀ with g₀x = y (or answer "no" if x ≇ y), compute π(g₀) and the π(h_{i,ω}) by (M1), and answer whether π(g₀) ∈ ⟨π(h_{i,ω})⟩ by (M3). Correct by Lemma 1. ∎

This is the classical individualisation-and-refinement argument; the stabiliser-chain part is Mathon's reduction of automorphism-group generators to isomorphism (Inf. Proc. Lett. 1979) in group-theoretic form. Nothing in it is new except the packaging (M1)–(M3) and its use as one branch of a dichotomy.

### 2.1 Corollaries of the mark branch

**Corollary 2.1 (even isomorphism of graphs and relational structures).** Let G = S_n act on graphs (or on finite relational structures of bounded arity) on [n], N = A_n, A = Z/2. Then even-isomorphism ≤ GI (resp. ≤ isomorphism of the structures).

*Proof.* Ω = [n]. (M1): the sign of a permutation. (M2): individualise ω_1, …, ω_k by attaching to ω_j a pendant star with n + j leaves (for relational structures: add unary predicates, or the same star gadget on the Gaifman graph). A degree count shows isomorphisms preserve the attached stars and map ω_j to ω′_j. (M3): A = Z/2. ∎

**Corollary 2.2 (even permutation code equivalence).** Over any F_q, let G = S_n act on linear codes C ≤ F_q^n by permuting coordinates and N = A_n. Then even-PCE ≤ PCE.

*Proof.* Present C by a k × n generator matrix with columns g_1, …, g_n. Permutation equivalence means G′ = MGP_σ for some M ∈ GL_k, so M maps the multiset of columns of C onto that of C′ along σ.

If two columns of C coincide, the transposition of those coordinates is an odd automorphism of C, so π(S) = A, every equivalence can be made even, and even-PCE(C, C′) = PCE(C, C′). This is detected by looking at C. So assume all columns of C are distinct (then the same holds for every C′ ≅ C).

(M2): to pin coordinates i_1, …, i_k, append j extra copies of column g_{i_j} for j = 1, …, k. Unpinned columns then have multiplicity 1 and the column g_{i_j} has multiplicity 1 + j. M maps columns to columns preserving multiplicities, so any equivalence of pinned codes maps i_j to i′_j and restricts to an equivalence of the original codes; conversely an equivalence with σ(i_j) = i′_j extends. Size n + k(k+1)/2. (M1), (M3) as in Corollary 2.1. ∎

**Lemma 2.3 (diagonal automorphisms of a code).** For a code C ≤ F^n with no zero coordinate, {E diagonal : CE ⊆ C} is the algebra of vectors that are constant on each connected component of the column matroid of C. Hence the diagonal automorphisms of C are the invertible such vectors, and for codes C, C″ the set {E : CE = C″} is empty or of the form D₀·(component-constant invertible vectors), and can be computed by linear algebra.

*Proof.* B := {E : CE ⊆ C} is a unital subalgebra of the diagonal algebra F^n. A finite-dimensional commutative subalgebra of F^n is reduced, so B ≅ ∏K_i with fields K_i ⊇ F; each coordinate projection is an F-algebra map B → F, and these jointly separate points, so every K_i admits an F-algebra map to F, hence K_i = F. So B ≅ F^r and its primitive idempotents are 0/1 vectors 1_{P_1}, …, 1_{P_r} for a partition of [n]. C·1_P ⊆ C for a block P means C = C1_P ⊕ C1_{P^c} as a direct sum on coordinates, so each P_i is a union of connected components; conversely each component indicator lies in B. So B is the algebra of component-constant vectors.

For C, C″: let L = {E diagonal : CE ⊆ C″}. E ∈ L iff every row of GE lies in C″, a linear condition on the diagonal entries of E, so L is computed by linear algebra. If C″ = CD₀ for some invertible D₀ then L = D₀B (as CE ⊆ C″ ⟺ C(ED₀^{-1}) ⊆ C). Writing L = ⊕_c L_c over the components c of C (each L_c = F·D₀1_c is computed as the elements of L supported on c), the sum of nonzero elements of the L_c is an invertible element of L. If no L_c is a line, C″ is not a diagonal image of C. ∎

**Corollary 2.4 (special monomial code equivalence).** Over F_q, let G = Mon_n(F_q) act on codes, π(D, σ) = det(DP_σ) = sgn(σ)∏d_i ∈ F_q^×, and N = ker π. Then special-LCE ≤ LCE (linear = monomial code equivalence), with no factoring of q − 1.

*Proof.* If C has a zero coordinate, scaling it by λ is an automorphism with π = λ, so π(S) = F_q^× = A and special-LCE = LCE on that orbit; this is visible from C. So assume no zero coordinate. Group the columns into lines (classes of proportional columns). Swapping two proportional columns with compensating scalars is an automorphism, so an equivalence is determined, up to automorphisms, by where the lines go and by a diagonal part.

Pin lines, one representative coordinate per line, by appending j(n+1) copies of the representative column for the j-th pin: a line of the original code has multiplicity r ≤ n, so a pinned line has multiplicity r + j(n+1), which identifies j and r. Monomial equivalences preserve line multiplicities, so the search of Theorem 2 runs with Ω = set of lines. When all lines are matched, choose any bijection within matched lines and find the diagonal part by Lemma 2.3. This gives search.

For the stabiliser: the chain over line pins gives coset representatives as in Theorem 2, and the bottom of the chain consists of monomial maps fixing every line, i.e. (after composing with in-line swaps, which are explicit) the diagonal automorphisms, which by Lemma 2.3 are component-constant. π of the diagonal automorphisms is {∏_c λ_c^{s_c}} = (F_q^×)^e with e = gcd(s_c, q − 1) (s_c = component sizes). So π(S) ⊇ (F_q^×)^e, and the charge lives in a quotient of F_q^×/(F_q^×)^e ≅ μ_e, e ≤ n. The map x ↦ x^{(q−1)/e} identifies this quotient with μ_e; the subgroup generated by the images of the explicit coset representatives is computed by closure (≤ n elements), and membership is tested there. ∎

Prior art: search-to-decision for code equivalence and code-automorphism results are in the recent literature (our cross-check list contains arXiv 2609.31517, 2608.10967 and Biasse–Hostetler–Jaindungarwal 2609.25483; we did not open them). We found no statement of Corollary 2.4; it is routine once the pins are in place.

**Corollary 2.5 (TI_SL with q^{O(n)} queries).** Over F_q, let G = GL_n(F_q)³ act on n×n×n tensors and N = SL_n(F_q)³. Then TI_SL ≤_T TI with q^{O(n)} queries, deterministically.

*Proof.* Ω = nonzero vectors of V_1 ⊔ V_2 ⊔ V_3, |Ω| = 3(q^n − 1), on which G acts faithfully; π(g) = (det g_1, det g_2, det g_3) from the images of bases. (M2) is the statement that exact vector pins in all three modes compile into one TI instance (the fixed-signature compiler of Futorny–Grochow–Sergeichuk / Chen–Grochow–Qiao–Tang–Zhang as checked over every field in NormChainReductionForSpecialLinearTI; for one mode, PinnedSystemEquivalenceIsTensorIsomorphism). (M3) in (F_q^×)³: within the q^{O(n)} budget, factor q − 1 by trial division and compute discrete logarithms by Pohlig–Hellman. ∎

This is not an algorithmic advance (Qiao–Zhang's claimed q^{O(n)} transporter algorithm, Thm 8.1 of their manuscript, already decides TI_SL in that time without an oracle). Its role is the upper half of Theorem 5.

## 3. The controller branch

Say that G-ORB **admits gadgets** from a G-set Y if there is a polynomial-time map (x, Z) ↦ x ⊕ Z into G-ORB instances with x ⊕ Z ≅ y ⊕ Z′ iff some g ∈ G has gx = y and gZ = Z′. A **controller** is an explicit Z ∈ Y with N ⊆ Stab_G(Z) ≠ G, i.e. Stab_G(Z) = π^{-1}(B) for a proper B < A.

**Theorem 3.** If Z has Stab_G(Z) = π^{-1}(B) and h ∈ G, then for y = g₀x

[x ⊕ Z ≅ y ⊕ hZ] = [π(g₀) ∈ π(h)·B·π(S)].

In particular a gadget with Stab_G(Z) = N decides N-ORB with one query, [x ⊕ Z ≅ y ⊕ Z], without any knowledge of Stab(x); and controllers with B_1 ∩ … ∩ B_k = 1 combine (attach all of them) into one with stabiliser N.

*Proof.* The query holds iff g₀S ∩ Transp(Z, hZ) ≠ ∅, and Transp(Z, hZ) = hπ^{-1}(B). An element g₀s lies in hπ^{-1}(B) iff π(g₀)π(s) ∈ π(h)B. The intersection of stabilisers of attached gadgets is π^{-1}(∩B_j). ∎

So a controller is exactly an explicit N-structure: a piece of data whose symmetry group is N. For S_n ⊵ A_n it is an orientation (a class of orderings modulo even permutations); for GL_n ⊵ SL_n it is a volume form.

**Proposition 3.1 (controllers live in the top exterior power).**
(a) Let n ≥ 3. Every A_n-invariant relation of arity ≤ n − 2 on [n] is S_n-invariant. Hence no relational structure of arity ≤ n − 2 on [n] is an A_n-controller.
(b) Let F be infinite and V = F^n. Every SL(V)-invariant vector in V^{*⊗k} ⊗ V^{⊗l} with k + l < n is GL(V)-invariant. Hence no multilinear datum of total arity < n is an SL-controller.

*Proof.* (a) A_n is (n − 2)-transitive, so A_n and S_n have the same orbits on tuples with at most n − 2 distinct entries; a relation of arity ≤ n − 2 is a union of such orbits.
(b) W = (V^{*⊗k} ⊗ V^{⊗l})^{SL} is GL-stable and GL acts on it through det, i.e. through the torus F^×; as an algebraic representation of the torus, W is a sum of weight spaces with characters det^m. The scalar λI acts on V^{*⊗k} ⊗ V^{⊗l} by λ^{l−k} and has det λI = λ^n, so on the det^m weight space λ^{nm} = λ^{l−k} for all λ ∈ F^×, hence nm = l − k. Since |l − k| ≤ k + l < n, m = 0. ∎

Over a finite field (b) is replaced by Corollary G2 of TensorStructureQueriesSeeOnlyDeterminants: for gadget systems of subexponential size, automorphism groups projecting onto a group containing SL_n(q)^k project onto GL_n(q)^k. That is the statement "no controller of subexponential size" for TI over F_q, used in Theorem 5.

## 4. The barrier

**Model S₁.** A probabilistic algorithm gets (x, y) and may ask, adaptively, queries of three kinds: (i) [x ⊕ Z ≅ y ⊕ Z′]; (ii) [x ⊕ Z ≅ x ⊕ Z′]; (iii) [y ⊕ Z ≅ y ⊕ Z′], with Z, Z′ explicit gadgets from an admissible class 𝒵 (closed under the moves the algorithm makes; in applications "size ≤ s"). Arbitrary computation between queries is allowed, but the algorithm never reads y otherwise.

For Z ∈ 𝒵 put H_Z = Stab_G(Z). The **mark index** of 𝒵 is M = min{[N : H_Z ∩ N] : Z ∈ 𝒵, H_Z ⊉ N}. 𝒵 has **no controller** if H_Z ⊇ N implies H_Z = G for every Z ∈ 𝒵.

**Theorem 4.** Let x have stabiliser S ⊆ Z(G) (central; e.g. a rigid tensor). Assume 𝒵 has no controller and mark index M. For a ∈ A let D_a be the distribution of y = g₀x with g₀ uniform on π^{-1}(a). Then for every algorithm in model S₁ with Q queries and all a, a′ ∈ A,

TV(output on D_a, output on D_{a′}) ≤ 2Q|S|/M.

*Proof.* Fix the algorithm's coins. Answers to kind (ii) do not depend on y. For kind (iii), Stab(y) = g₀Sg₀^{-1} = S, and the answer is [Z′ ∈ S·Z], independent of g₀ (because y ⊕ Z ≅ y ⊕ Z′ iff some s ∈ Stab(y) maps Z to Z′). For kind (i) the answer is [g₀ ∈ Transp(Z, Z′)·S]; if Z′ ∉ GZ it is "no"; otherwise Transp(Z, Z′) = uH_Z. If H_Z ⊇ N then H_Z = G (no controller) and the answer is "yes", independent of g₀. If H_Z ⊉ N, then

|uH_ZS ∩ π^{-1}(a)| ≤ Σ_{s ∈ S} |{h ∈ H_Z : π(h) = π(u)^{-1}aπ(s)^{-1}}| ≤ |S|·|H_Z ∩ N|,

since each nonempty fibre of π|_{H_Z} is a coset of H_Z ∩ N. So Pr_{D_a}[yes] ≤ |S||H_Z ∩ N|/|N| = |S|/[N : H_Z ∩ N] ≤ |S|/M.

Define the simulator that answers every kind-(i) query with H_Z ⊉ N "no" and all other queries by their g₀-independent values. Its transcript is a fixed function of the coins, independent of a. The real run coincides with the simulated run unless one of the (at most Q, fixed) simulated kind-(i) queries has g₀ in its yes-set; by the union bound this has probability ≤ Q|S|/M under D_a. Hence TV(real on D_a, simulator) ≤ Q|S|/M, and the triangle inequality gives the claim. ∎

D_a is the uniform distribution on the set of y with charge aπ(S): if y = g₀x with π(g₀) = a, its preimages in π^{-1}(a) are g₀(S ∩ N), a number independent of y. So Theorem 4 is an average-case statement on a single orbit, which implies the worst-case one.

**Lemma 4.1 (mark index of SL_n(q)³).** Let n ≥ 5 and S = SL_n(F_q). Every proper subgroup K < S³ has index ≥ [n]_q := (q^n − 1)/(q − 1).

*Proof.* If some projection p_i(K) is proper in S, then [S³ : K] ≥ [S : p_i(K)]. A proper subgroup K′ < S has K′Z(S) ≠ S (if K′Z = S then S = [S, S] = [K′Z, K′Z] ⊆ K′ since S is perfect), so [S : K′] ≥ [PSL_n(q) : K′Z/Z] ≥ [n]_q by the classical minimal-index theorem for PSL_n(q) (Patton; Cooperstein — as cited in TensorStructureQueriesSeeOnlyDeterminants; the exceptions have n ≤ 4). If all projections are onto, K_1 = {s : (s, 1, 1) ∈ K} is normal in p_1(K) = S, so K_1 = S or K_1 ⊆ Z(S) (S is quasisimple for n ≥ 5). If K_1 = K_2 = K_3 = S then K = S³. Otherwise, say K_1 ⊆ Z(S); the projection K → S² has kernel K_1, so |K| ≤ |Z(S)||S|² and [S³ : K] ≥ |PSL_n(q)| ≥ [n]_q. ∎

## 5. The sharp law for TI_SL in the structure-query model

**Theorem 5.** Let q ≥ 3, n ≥ 5 (and n ≥ 8, or n ≥ 6 with R3-3's count, so that strongly rigid tensors exist), and let T be strongly rigid (Stab = {(a, b, c) scalars : abc = 1}, |S| = (q − 1)²). In model S₁ with gadgets of size ≤ 2^{n/2}/q, deciding TI_SL on the GL³-orbit of T with advantage ≥ 1/4 needs

Q ≥ (q^n − 1)/(8(q − 1)³)

queries, and q^{O(n)} queries suffice (deterministic, all inputs). So the structure-query complexity of OQ 1.9 on the rigid core is q^{Θ(n)}.

*Proof.* Lower bound: no controller among gadgets of that size (Corollary G2 of TensorStructureQueriesSeeOnlyDeterminants), mark index ≥ [n]_q (Lemma 4.1, applied to H_Z ∩ N), |S| = (q−1)², and the charge group of a strongly rigid T has order (q − 1)·gcd(n, q − 1)² > 1, so there are a, a′ with different answers; Theorem 4 gives 1/4 ≤ 2Q(q − 1)²(q − 1)/(q^n − 1). Upper bound: Corollary 2.5 (pins are model-S₁ gadgets). ∎

Comparison. Corollary G1 of the cited package gives the sharper constant q^{n−1}/(12·gcd(n, q−1)) and also covers two-sided and nonlinear queries; Theorem 4 is weaker in constants and model, but holds for every (G, N, X) and has a one-paragraph proof. The new content of Theorem 5 is the matching upper bound and the reading: **in the structure-query model the cost of the special-linear refinement is the q-analogue [n]_q of the individualisation cost n.**

## 6. The coordinate branch, and the exceptions to "reducible iff search"

**Proposition 6.1 (algebra-unit transporters: special-linear matrix-tuple equivalence is in P).** Over F_q, the problem "given tuples (A_1, …, A_m), (B_1, …, B_m) of a×b matrices, is there (P, Q) ∈ SL_a × SL_b with PA_iQ^{-1} = B_i for all i?" is in randomised polynomial time (Las Vegas), and in deterministic polynomial time when the characteristic is polynomially bounded.

*Proof.* Equivalence and a transporter (P₀, Q₀) are computable in deterministic polynomial time (module isomorphism over finite fields: Chistov–Ivanyos–Karpinski 1997, Brooksbank–Luks 2008; not reopened here). The transporter set is (P₀, Q₀)·R^× where R = {(X, Y) : XA_i = A_iY ∀i} is the adjoint algebra. With J = rad R and R/J ≅ ∏_i M_{k_i}(F_{q^{e_i}}) (Wedderburn decomposition; randomised polynomial time, deterministic for small characteristic), the F^a- and F^b-modules have composition factors the simple modules S_i with multiplicities m_i, m′_i (computable). For (X, Y) ∈ R^×, unipotent elements of 1 + J have determinant 1 and det of an element acting on S_i is N_{F_{q^{e_i}}/F_q}(det x_i), which runs over all of F_q^×. So

π(R^×) = {(∏_i y_i^{m_i}, ∏_i y_i^{m′_i}) : y_i ∈ F_q^×}.

Let M be the 2×r integer matrix of exponents, with Smith form M = U·diag(d_1, d_2)·V. Then π(R^×) = U·((F_q^×)^{d_1} × (F_q^×)^{d_2}) (U acting multiplicatively), and (α, β) := (det P₀, det Q₀) lies in it iff U^{-1}(α, β) ∈ (F_q^×)^{d_1} × (F_q^×)^{d_2}; the test x ∈ (F_q^×)^d is x^{(q−1)/gcd(d, q−1)} = 1 (and x = 1 if d = 0). No factoring of q − 1 is needed. By Lemma 1 the answer is yes iff (1, 1) ∈ (α, β)^{-1}π(R^×). ∎

The same argument applies to any orbit problem whose transporter set is computable as g₀·R^× for an explicit algebra R with π given by determinants on R-modules ("algebra-unit transporters"). This general form, with quiver representations and arbitrary sets of SL vertices, is Law 4 of the companion package ScalarAbsorptionLawForSpecialLinearOrbitProblems, written in the same round; Proposition 6.1 is its two-mode instance and is kept here only as a row of the classification. It is the reason the two-mode and commutative-mode classes of earlier packages (TwoCommutativeModeTensorDeterminants) are reducible.

**Proposition 6.2 (reducible without search).** The implication "N-ORB ≤ G-ORB ⟹ G-search ≤ G-ORB" is false in natural cases:
(a) GL_n(F) acting on n×n matrices by left multiplication, N = SL_n: N-ORB is det-comparison, G-search is Gaussian elimination — both trivial; the charge is read by a semi-invariant with no search at all.
(b) Over a number field K, on tensors isotopic to the multiplication tensor of a Galois extension L/K, TI_SL ≤ TI with one query (NormChainReductionForSpecialLinearTI, Thm 2), while in the one-sided structure-query model over Q there is no polynomial TI search-to-decision (HeightBarrierForTensorSearchOverQ). The query is a controller conditioned on the (explicitly computable) field isomorphism: the charge group is K^×/N_{L/K}(L^×) up to the explicit part, and the norm-chain gadget answers the membership question c ∈ N_{L/K}(L^×).

**Proposition 6.3 (membership can be the whole difficulty).** In Proposition 6.2(b), search and stabiliser generators are available (field isomorphisms and the torus R_{L/K}G_m ⋊ Gal are explicit), and what remains is (M3) for the non-finitely-generated group K^×/N_{L/K}(L^×): a norm-group membership question. The G-ORB oracle supplies exactly this. So (M3) is a genuine hypothesis of Theorem 2, not a technicality, over infinite fields. Over F_q all charge groups in this package need only d-th power tests or (within q^{O(n)}) discrete logarithms.

## 7. The law

Combining Lemma 1 and Theorems 2–4: for an abelian-quotient refinement N ⊴ G of an orbit problem,

1. information about the charge reaches a structure-query algorithm through exactly two channels: **controllers** (gadgets with N ⊆ Stab ≠ G; one query each, Theorem 3) and **marks** (gadgets with Stab ⊉ N; each leaks at most |S|/[N : Stab ∩ N], Theorem 4);
2. if marks of polynomial index exist and suffice to individualise (hypotheses (M)), N-ORB ≤ G-ORB on all inputs (Theorem 2);
3. controllers live in the top exterior power (orientation, volume form: Proposition 3.1, Corollary G2), so for both S_n and GL_n(q) the controller channel is closed at polynomial size and the question is decided by the mark index: n for S_n (even-GI ≤ GI), [n]_q for GL_n(q) (q^{Θ(n)} queries, Theorem 5);
4. outside the structure-query model there is a third channel, **coordinate reading** (semi-invariants, algebra-unit transporters, norm chains), which can make the refinement reducible without search (Propositions 6.1–6.3).

The candidate law "reducible iff search-to-decision plus stabiliser generators" is therefore correct as a sufficient condition (with (M3)), false as a necessary one (6.2), and in the structure-query model it is replaced by the exact two-channel statement above.
