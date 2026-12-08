# Proofs

Notation. F = F_q, G = GL_n(F)^3, S = SL_n(F)^3, and T is a strongly rigid tensor: Aut(T) = Z_T = {(aI, bI, cI) : abc = 1}. det : G → (F^*)^3 is the coordinatewise determinant. The charge of (T, gT) is c(g) = det(g) mod det(Z_T) ∈ Q. It is well defined because transporters are unique up to Z_T. Q ≅ F^* × (Z/γ)^2 via (d_1,d_2,d_3) ↦ (d_1d_2d_3, d_1 mod F^{*n}, d_2 mod F^{*n}), and |Q| = (q−1)γ^2. TI_SL(T, T′) is yes iff T′ ∈ G·T and c = 1, since S·Z_T = ker(G → Q). Every rigid orbit has size |G|/(q−1)^2, so a uniform rigid tensor induces the uniform distribution on rigid orbits. "Almost every orbit" means all but a negligible fraction of rigid orbits.

## Lemma 1 (orbit self-reduction)

Given (T, T′ = gT), sample g_1 ∈ G and h ∈ S uniformly, and fix k ∈ G with c(k) = y (for example diag(λ,1,…,1) in the first mode). Output (T_0, T_0′) = (g_1T, g_1hkT′). The transporter is t = g_1hkg g_1^{-1}, with det t = det k · det g, so its charge is xy. T_0 is uniform in O. Conditioned on T_0, g_1 is uniform in a coset g_1Z_T. Since S is normal, g_1hg_1^{-1} is uniform in S, so t is uniform in the coset S·(g_1kg g_1^{-1}). That is the set of all transporters of charge xy, modulo Z_T. Hence (T_0, T_0′) is a uniform pair in O×O with charge xy. From T alone the same works with T′ := T and x = 1. ∎

For a TI-oracle machine A and a rigid orbit O, let f_O(x) = Pr[A(T_0, T_0′) = 1] over uniform pairs of charge x in O (and A's coins). By Lemma 1, f_O(xy) can be estimated to additive accuracy ε with O(ε^{-2} log(1/δ)) runs from any instance of charge x, and f_O(y) from T alone.

## Theorem 2

CP: for every PPT^TI machine A and every polynomial p, there is a non-negligible fraction of rigid orbits O with some x_O ≠ 1 and |f_O(x_O) − f_O(1)| < 1/p(n).

(⇐, ¬CP ⟹ reduction.) ¬CP gives A and p such that, for almost every O, |f_O(x) − f_O(1)| ≥ 1/p for every x ≠ 1. Reduction on input (T, T′): first ask TI; if no, reject. Otherwise estimate f_O(1) from T and f_O(x) from the instance, both to accuracy 1/(3p), and accept iff they differ by less than 1/(3p). On good orbits this is correct with probability 1 − δ for every pair.

(⇒) If M decides TI_SL on almost every orbit with error ≤ 1/3 for all pairs, take A = M. Then f_O(1) ≥ 2/3 and f_O(x) ≤ 1/3 for x ≠ 1, so CP fails with p = 3. ∎

No enumeration of Q occurs, so q may be exponential.

## Theorem 3 (q ≤ poly(n))

For a character χ ∈ Q^, say χ is computable if some PPT^TI machine outputs χ(c(T,T′)) on almost every orbit for all pairs. Products of computable characters are computable, so they form a subgroup C. If C = Q^, then the charge is determined by its character values (|Q| ≤ poly), so TI_SL is decided. Conversely, a TI_SL decider computes the charge by testing c·y^{-1} = 1 for each of the |Q| values y (Lemma 1 shifts), hence every character.

UCP ⟺ C trivial. If χ ≠ 1 is computable, then accepting iff χ = 1 has advantage ≥ 1 − 1/ord χ − negl between charge 1 and uniform charge. Conversely, suppose A has UCP-advantage ε, so E_O[f_O(1) − E_x f_O(x)] ≥ ε. On a ≥ ε/2 fraction of orbits f_O is nonconstant by ε/2. From T, estimate f_O on all of Q (|Q| ≤ poly). From the instance, estimate the shifted function f_O(x·). The set of y whose shift matches within a threshold τ contains x. Choose τ uniformly from a polynomial grid, so that with good probability no value |f_O(y·) − f_O(·)|_∞ falls within 1/poly of τ. Then the matching set is the coset x·P of P = {y : ‖f_O(y·) − f_O‖_∞ < τ}. P is closed under products up to 2τ, and with the random threshold this is a genuine subgroup on most runs (sketch: the values ‖f_O(y·) − f_O‖_∞ take at most |Q| levels, and a random τ avoids the 2τ-band around each). Since f_O is nonconstant, P ≠ Q, so the charge mod P, a nontrivial character, is computable on a non-negligible fraction of orbits. That is the meaning of "C nontrivial" in the non-negligible-fraction sense. Read UCP accordingly: the a.e. and non-negligible quantifiers swap between the two sides. ∎

Structure: Q^ ≅ F^* × (Z/γ)^2. Geometric characters χ(d_1d_2d_3) and Kummer characters are the generators, recovering Proposition 1 of RigidChargeSplittingAndKummerConservation at the level of individual characters of prime-power order.

## Proposition 4

PRA(k) compares (s, gs) with (s, t), t uniform in V^k. One TI query separates them, because |G·s|/|V^k| ≤ q^{3n^2−n^3} → 0. Now consider a within-orbit statement (T, hT) with h uniform in H, against h uniform in G. If H ⊇ S, then H = det^{-1}(det H) and the statement is a charge statement about the subgroup det(H)/det(Z_T) ≤ Q. If H ⊉ S and H is normal, then H projects in each factor into a normal subgroup of GL_n not containing SL_n, which is central (n ≥ 3, or q ≥ 4). Then H·Z_T/Z_T has size ≤ (q−1)^3/(q−1)^2, and hiding fails trivially: the distribution is concentrated on ≤ q−1 tensors. If H is the stabiliser of explicit data X (vectors, subspaces, flags in the three modes), then one TI query on the marked pair ((T,X),(T′,X)) (marks compiled by Futorny–Grochow–Sergeichuk) always answers yes under H. Under G it answers yes with probability |H Z_T|/|G| ≤ (q−1)/[G:H]. Every proper subgroup of SL_n(q) not containing it has index ≥ (q^n−1)/(q−1) (Patton, Cooperstein; small exceptions), so this probability is tiny. ∎

## Proposition 5

UCP ⟹ CP: ¬CP gives a TI_SL decider (Theorem 2), which has UCP-advantage ≈ 1. CP ⟹ OW^TI: if TI search is solvable with a TI oracle on almost every rigid orbit (average-case search inside an orbit becomes worst case by Lemma 1, with h ∈ G instead of S), compute det of the transporter, contradicting CP. OW^TI ⟹ OW is trivial. CP ⟹ NP ⊄ BPP^TI: the charge is in FP^NP (find the transporter by prefix search with an NP oracle). Since TI_SL ∈ NP, P = NP would give TI_SL ∈ P ⊆ P^TI, so any unconditional separation proves P ≠ NP. ∎

## Theorem 6 (meta-reduction)

Let R be a PPT machine that, for every adversary A (possibly inefficient) breaking CP with advantage ε, given oracle access to A and answering A's TI queries itself, breaks PRA(1) with advantage ε′ = 1/poly. Define A*: on input (T,T′), first ask m = poly TI queries (X_j, Y_j). Each is drawn independently, with probability 1/2 as an in-orbit pair (X, gX) and otherwise as (X, U) with U uniform. A* knows every answer, since it generated the pairs (up to the negligible chance that U lands in the orbit). If any answer is wrong, A* outputs a uniform bit. Otherwise it outputs the correct TI_SL answer by brute force. A* breaks CP when the oracle is honest.

Build R′ without A*: run R, simulating A*'s query phase, which is efficient. Insert the PRA(1) challenge (s, t) at a random position j* among the m queries, and output R's answer to it. Let α be the probability that R answers every query of some A*-call correctly. If α < ε′/2, then A*'s outputs are independent uniform bits except on an α-fraction of runs, so R^{A*} has advantage ≤ α + adv(R alone) < ε′, and R alone (which is efficient) then breaks PRA(1) with advantage ≥ ε′/2. If α ≥ ε′/2, the challenge is identically distributed to the other queries, so R answers it correctly with probability ≥ α − negl. That is a TI decider on PRA(1)'s distribution with advantage ≥ ε′/2 − negl. In both cases PRA(1) is broken by an efficient machine. ∎

Second part. A reduction from OW^TI to CP must invert search using a TI_SL oracle (A* can be taken to be an honest TI_SL oracle). By Corollary C of TensorStructureQueriesSeeOnlyDeterminants, in model S search needs ≥ q^{n−1}/(5γ) queries even with a TI_SL oracle.

## Proposition 7 (f_{p,1})

For x ∈ F_p^n and integers a_i ≥ 0, Σ_x Π x_i^{a_i} = (−1)^n if every a_i is a positive multiple of p−1, and 0 otherwise. det(T(x))^{p−1} has degree n(p−1), so the only contributing monomial is Π x_i^{p−1}. Hence Σ_x det(T(x))^{p−1} = (−1)^n f_{p,1}(T), and for T over F_p, #zeros = p^n − Σ_x det^{p−1} ≡ (−1)^{n+1} f_{p,1}(T). Counting zeros is #P, so f_{p,1} ∈ FP^{Mod_pP} (the mod-p count, lifted to F_q-valued coefficients over F_{p^s} by the same power-sum identity). Random self-reducibility follows by Lipton's argument on lines over F_{p^k}, because the degree is n(p−1). Relative evaluation is π(g)^{p−1} f(T), computable from the transporter, which is in FP^NP.

Padding no-go. Valiant's universality writes a formula as det of an N×N affine matrix in m < N variables. After homogenisation the zero count of a product P·S over disjoint variable sets is ≡ −Z_P Z_S (mod p). Any padding block S with deg S < #vars(S) has Z_S ≡ 0 by Chevalley–Warning, and a block with deg S ≥ #vars(S) does not reduce the deficit N − m. A shared homogenising variable fails for the same degree reason: the target monomial has degree (#vars)(p−1). So block or shared-constant padding cannot produce the square format n×n×n, and a hardness proof needs a genuinely square gadget. ∎

## Remark 8

If f_1, f_2 are invariants of degrees d_1n, d_2n, then f_1f_2 ≠ 0 has degree (d_1+d_2)n, so D_n is a numerical semigroup. If gcd D_n = 1, it contains all sufficiently large integers, in particular primes ℓ ∤ q−1. Positivity of g((d^n)^3) for two coprime d is the open combinatorial input (exact data for n ≤ 9 in GeometricChargeInvariantsOfThreeTensors). Even with such d, an efficient semi-invariant is still needed. Under PRA none exists (Theorem 7 there), so gcd D_n = 1 removes only the algebraic, not the complexity, obstruction.

## Weakest step

Theorem 3's subgroup-from-approximate-period argument (random threshold) is sketched. Theorem 2 is limited to the almost-every-orbit version. Theorem 6 quantifies over inefficient adversaries.
