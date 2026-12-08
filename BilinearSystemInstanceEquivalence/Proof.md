# Equivalence of bilinear-system instances is tensor isomorphism

Written proof, not independently audited.

## 0. Setting

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p. A *B-system* (the input language of Manin's Conjecture 7.2) has left unknowns u_1, …, u_r ∈ Z^m, right unknowns v_1, …, v_{r'} ∈ Z^n and rows

  Σ_{i,j} (A_q)_{ij} B(u_i, v_j) = c_q   (q = 1, …, s),

so its data are a matrix tuple **A** = (A_1, …, A_s), A_q ∈ Z^{r×r'}, and a right-hand-side matrix C ∈ Z^{s×p} with rows c_q. Over a ring K (a field, or Z) the same data define a system over K with B extended by scalars.

**Equivalence.** Let (P, Q, R) ∈ GL_r(K) × GL_{r'}(K) × GL_s(K) act by

  A'_q = Σ_{q'} R_{qq'} P A_{q'} Qᵀ,   C' = R C.

Substituting u_i = Σ_k P_{ki} ũ_k and v_j = Σ_l Q_{lj} ṽ_l turns Σ (A)_{ij} B(u_i, v_j) into Σ (P A Qᵀ)_{kl} B(ũ_k, ṽ_l), and R is an invertible row operation; so equivalent systems have solution sets in bijection by an invertible linear substitution over K. EQ_K(B) is the problem: given two B-systems with the same r, r', s, are they equivalent over K? The action does not involve B, so EQ_K(B) is the same problem for every B with the same p.

Throughout, 3-TI over K is isomorphism of matrix tuples under GL × GL × GL as above with C absent (Grochow–Qiao's matrix-space model). For tuples with linearly independent slices, 3-TI is equivalence of the spanned matrix spaces under (P, Q): P span(**A**) Qᵀ = span(**A**').

## 1. Main theorem

**Theorem 1.1 (PROVED).** For every field K and every fixed p, EQ_K(B) and 3-TI over K are equivalent under polynomial-time many-one reductions. For K = F_q the reductions are uniform in q (q may be part of the input).

The direction 3-TI ≤ EQ_K(B) is immediate: homogeneous systems (C = 0) are exactly matrix tuples with the 3-TI action. The rest of this section proves EQ_K(B) ≤ 3-TI.

### 1.1 Normalisation

**Step 0 (pins).** RC = C' has a solution R ∈ GL_s(K) iff C and C' have the same column relations, i.e. ker C = ker C' in K^p (both are s × p; equal kernels give an isomorphism between their column spaces taking column k to column k, which extends to GL_s). If the kernels differ, output a fixed no-instance. Otherwise transform both instances by invertible row operations so that C = C' and the columns of C span ⟨e_1, …, e_d⟩, d = rank C ≤ p. Now R C = C iff R fixes e_1, …, e_d, i.e.

  R = [[I_d, X], [0, R_1]],  R_1 ∈ GL_f, f = s − d.

Writing M_l = A_l (l ≤ d, *pinned slices*) and F_k = A_{d+k} (k ≤ f, *free slices*), the action reads

  F'_k = Σ_{k'} (R_1)_{kk'} P F_{k'} Qᵀ,  M'_l = P M_l Qᵀ + Σ_k X_{lk} P F_k Qᵀ.

With 𝓕 = span(F_k) and 𝓕' = span(F'_k): the instances are equivalent iff there are P, Q invertible with (i) (F_k) ↦ (F'_k) is a 3-TI equivalence via (P, Q, R_1), and (ii) P M_l Qᵀ ≡ M'_l mod 𝓕' for all l.

**Step 1 (free slices independent).** Using R_1, bring both free tuples to the form (basis, zeros) by Gaussian elimination; if the numbers of zero slices differ, reject. Drop the zero slices. Now (i) is P 𝓕 Qᵀ = 𝓕'.

**Step 2 (pins independent modulo 𝓕).** Let Rel = {α ∈ K^d : Σ α_l M_l ∈ 𝓕} and Rel' likewise. Under (i), Σ α_l P M_l Qᵀ ∈ 𝓕' iff α ∈ Rel, and by (ii) this is the same as α ∈ Rel'; so Rel = Rel' is necessary (reject otherwise). Choose I ⊆ {1, …, d} such that (M_l)_{l∈I} is a basis of span(M_l) modulo 𝓕; since Rel = Rel', (M'_l)_{l∈I} is a basis modulo 𝓕'. Then (ii) for l ∈ I implies (ii) for all l: if M_l = Σ_{i∈I} β_i M_i + F with F ∈ 𝓕, then M'_l = Σ β_i M'_i + F' by Rel = Rel', and P M_l Qᵀ ≡ Σ β_i M'_i ≡ M'_l. Keep only the pins in I; d' = |I| ≤ p.

**Step 3 (strip radicals).** Let U_0 = Σ_k CS(F_k) + Σ_l CS(M_l) ⊆ K^r (column spaces, over all slices before Step 2) and V_0 the analogous sum of row spaces in K^{r'}. Under any equivalence, P U_0 = U'_0 and Q V_0 = V'_0 (the column spaces of the transformed slices are P times the old ones, and the transformed slices and the target slices span the same space). So the instances are equivalent iff dim U_0 = dim U'_0, dim V_0 = dim V'_0 and the restrictions to U_0 × V_0 and U'_0 × V'_0 (in chosen bases) are equivalent. After this step K^r = Σ_k CS(F_k) + Σ_{l∈I} CS(M_l) (the dropped pins have column spaces inside this sum), and similarly for rows.

If d' = 0, output the free tuples as a 3-TI instance and stop. Let n = max(r, r') after Step 3.

### 1.2 The gadget

Let J = 2d' + 1 and index gadget slots by j ∈ {(l, a), (l, b) : l ∈ I} ∪ {∗}, ordered arbitrarily as 1, …, J. Put m_j = (n + 1)·2^{j−1}, spaces X = ⊕_j X_j, Y = ⊕_j Y_j with dim X_j = dim Y_j = m_j, and G_j ∈ Hom(Y, X) the identity on X_j × Y_j and zero elsewhere. All output matrices act on (K^r ⊕ X) × (K^{r'} ⊕ Y). The output tuple 𝒯 consists of

- F̂_k = F_k ⊕ 0 (k = 1, …, f);
- N_{(l,a)} = M_l ⊕ G_{(l,a)} and N_{(l,b)} = M_l ⊕ G_{(l,b)} (l ∈ I);
- N_∗ = (Σ_{l∈I} M_l) ⊕ G_∗.

The same construction applied to the second instance gives 𝒯'. Both tuples have independent slices (the F_k are independent and the gadget parts are independent of everything else). Since d' ≤ p, J ≤ 2p + 1 and Σ m_j < (n + 1)·2^{2p+1}, which is polynomial for fixed p.

**Lemma 1.2 (rank determines the gadget support).** For Z = F̂ + Σ_j b_j N_j with F̂ ∈ span(F̂_k), let supp Z = {j : b_j ≠ 0}. Then rank Z ∈ [σ, σ + n] with σ = Σ_{j∈supp Z} m_j, and distinct supports give disjoint intervals.

*Proof.* Z is block diagonal: its (K^r, K^{r'}) block has rank ≤ n and its (X, Y) block is ⊕ b_j I_{m_j}. The numbers σ are (n + 1) times distinct nonnegative integers, so they differ by at least n + 1. ∎

**Proposition 1.3.** The two normalised instances are equivalent iff 𝒯 and 𝒯' are 3-TI-equivalent.

*Proof.* (⟹) Let P, Q satisfy P𝓕Qᵀ = 𝓕' and P M_l Qᵀ = M'_l + Φ_l with Φ_l ∈ 𝓕'. Take P̂ = P ⊕ I_X, Q̂ = Q ⊕ I_Y. Then P̂ F̂_k Q̂ᵀ ∈ span(F̂'), P̂ N_{(l,·)} Q̂ᵀ = N'_{(l,·)} + (Φ_l ⊕ 0) and P̂ N_∗ Q̂ᵀ = N'_∗ + (Σ Φ_l ⊕ 0). So P̂ span(𝒯) Q̂ᵀ = span(𝒯'), which for independent tuples of equal length is 3-TI equivalence.

(⟸) Let P̂, Q̂ be invertible with φ(Z) = P̂ Z Q̂ᵀ mapping span(𝒯) onto span(𝒯'). φ preserves rank, and both spaces are built with the same m_j, so by Lemma 1.2 supp φ(Z) = supp Z for every Z. Hence

  (a) φ(span F̂) = span F̂', and φ(N_j) = λ_j N'_j + (Φ_j ⊕ 0) with λ_j ≠ 0, Φ_j ∈ 𝓕'.

(b) Column spaces. CS(N_{(l,a)}) = CS(M_l) ⊕ X_{(l,a)} and CS(φ(N_{(l,a)})) = P̂ CS(N_{(l,a)}) lies in K^r ⊕ X_{(l,a)} by (a). The same with b. Intersecting, P̂ CS(M_l) ⊆ (K^r ⊕ X_{(l,a)}) ∩ (K^r ⊕ X_{(l,b)}) = K^r. Also P̂ CS(F_k) ⊆ K^r by (a), and P̂ X_j ⊆ K^r ⊕ X_j. By Step 3, P̂(K^r) ⊆ K^r. The same argument with row spaces gives Q̂(K^{r'}) ⊆ K^{r'} and Q̂ Y_j ⊆ K^{r'} ⊕ Y_j. So

  P̂ = [[P_UU, P_UX], [0, P_XX]],  Q̂ = [[Q_VV, Q_VY], [0, Q_YY]],

with invertible diagonal blocks and P_XX, Q_YY block diagonal along the X_j, Y_j.

(c) For N = M ⊕ G_j the four blocks of P̂ N Q̂ᵀ are: (U, V): P_UU M Q_VVᵀ + P_UX G_j Q_VYᵀ; (U, Y): P_UX G_j Q_YYᵀ; (X, V): P_XX G_j Q_VYᵀ; (X, Y): P_XX G_j Q_YYᵀ. In φ(N_j) = λ_j N'_j + (Φ_j ⊕ 0) the (U, Y) and (X, V) blocks vanish. As Q_YY and P_XX are invertible, P_UX G_j = 0 and G_j Q_VYᵀ = 0, i.e. P_UX vanishes on X_j and Q_VY on Y_j. Over all j, P_UX = 0 and Q_VY = 0. Hence

  P_UU M_l Q_VVᵀ ≡ λ_j M'_l (mod 𝓕') for j = (l, a), and P_UU 𝓕 Q_VVᵀ = 𝓕'.

(d) From N_∗: P_UU (Σ_l M_l) Q_VVᵀ ≡ λ_∗ Σ_l M'_l. Subtracting the sum of the relations in (c) gives Σ_l (λ_{(l,a)} − λ_∗) M'_l ∈ 𝓕', so all λ_{(l,a)} = λ_∗ =: λ by Step 2.

(e) P = P_UU and Q = λ^{-1} Q_VV satisfy P𝓕Qᵀ = 𝓕' and P M_l Qᵀ ≡ M'_l (mod 𝓕') for l ∈ I, hence for all l by Step 2; R_1 and X are then read off by linear algebra. ∎

Theorem 1.1 follows: Steps 0–3 and the gadget are polynomial-time, uniform in K.

*Remark 1.4.* The two copies (l, a), (l, b) are needed only in (b), to stop the column space of a pin from leaking into its gadget block; the sum slot ∗ is needed only in (d), to equalise the scalars, and the common scalar is then absorbed by the kernel of the action (P, Q) ↦ (P, λ^{-1}Q). The exponential growth of m_j in J is why p is fixed; for input p one needs a different separating family (OPEN as stated, though p is fixed in Manin's setting).

## 2. Easy cases and the integral case

**Proposition 2.1 (KNOWN ingredients).** Over F_q and over Q, if the right-hand sides have full rank (d = s), EQ_K(B) is in polynomial time: after Step 0, R is the identity and equivalence is simultaneous equivalence of matrix tuples, i.e. isomorphism of modules over the path algebra of a generalised Kronecker quiver, decidable in polynomial time (Chistov–Ivanyos–Karpinski; Brooksbank–Luks). Over a fixed F_q the same holds whenever f = s − d = O(√log n): enumerate R_1 and X (q^{f² + df} choices, d ≤ p) and test module isomorphism for each.

Since d ≤ p is fixed, for a fixed q the problem is in P when the number of rows is O(√log n) and TI-complete in general.

**Proposition 2.2 (KNOWN, application).** Over Z, EQ_Z(B) is decidable: the instances are integral points of a rational representation of the reductive group GL_r × GL_{r'} × GL_s, and equivalence is equality of G(Z)-orbits, decidable by Grunewald–Segal. No complexity bound is claimed. (Over Z, Step 0 fails as written, since RC = C' over Z needs more than equal kernels; the gadget of §1.2 by itself does work over Z, because the (X, Y) blocks force λ^{m_j} = ±1, i.e. λ = ±1.)

Over Q, Theorem 1.1 gives EQ_Q(B) ≡ 3-TI over Q, so its decidability is exactly that of 3-TI over Q.

## 3. Semantic equivalence

Let N_B be the box constant of feasible Manin 7.2 (for every N ≥ N_B, box-solvability of B-systems in [−N, N] is NP-complete, and unrestricted solvability is Σ⁰₁-complete).

**Proposition 3.1 (PROVED).** For every nonzero B:
(a) for every fixed N ≥ N_B, deciding Sol_N(S) = Sol_N(S') (solution sets in the box [−N, N], same unknowns) is coNP-complete, and so is Sol_N(S) ⊆ Sol_N(S');
(b) over Z without a box, deciding Sol(S) = Sol(S') is Π⁰₁-complete.

*Proof.* Upper bounds: the condition is ∀x (x ∈ Sol(S) ⟺ x ∈ Sol(S')) with a polynomial-time matrix; in the box the quantifier ranges over polynomially long strings. Hardness: map S to (S, S⁺), where S⁺ is S with one extra row whose coefficients are all 0 and whose right side is nonzero. Sol(S⁺) = ∅, so Sol(S) = Sol(S⁺) iff S has no solution (in the box, resp. in Z), which is coNP-complete, resp. Π⁰₁-complete. ∎

So syntactic equivalence (Theorem 1.1) is TI-complete, while semantic equality of solution sets is coNP-complete in the box and Π⁰₁-complete without it; equivalence implies semantic isomorphism but not conversely.

**Corollary 3.2.** The lex-leader canonical form of homogeneous B-system instances is NP-complete to decide over every F_q (companion package on lexicographic canonical forms for tensors), while EQ_{F_q}(B) is in NP ∩ coAM.

## 4. Self-check

- Step 0: equal kernels give a well-defined isomorphism col(C) → col(C') sending column k to column k; any extension to GL_s works.
- Step 3: the row-operation part X does not change U_0, since the new slices are combinations of the P(·)Qᵀ images.
- Lemma 1.2 needs n ≥ the rank of every (K^r, K^{r'}) block, true after Step 3 with n = max(r, r').
- (b) uses X_{(l,a)} ∩ X_{(l,b)} = 0 inside X, and that P̂ CS(Z) = CS(P̂ Z Q̂ᵀ).
- (d) uses the independence of (M'_l)_{l∈I} modulo 𝓕' from Step 2.
- Weakest step: the bookkeeping of Steps 0–3 (each is elementary, but they must be done in this order: Step 3 uses the slices before Step 2 drops pins). Proposition 2.2 relies on the exact hypotheses of Grunewald–Segal, which we have not re-read.

## References

F. Manin, Rational homotopy type and computability, arXiv:2007.10632 (Conjecture 7.2). J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions, arXiv:1907.00309. A. Chistov, G. Ivanyos, M. Karpinski, Polynomial time algorithms for modules over finite dimensional algebras, ISSAC 1997. P. A. Brooksbank, E. M. Luks, Testing isomorphism of modules, J. Algebra 320 (2008). F. Grunewald, D. Segal, Some general algorithms I: Arithmetic groups, Ann. of Math. 112 (1980). Feasible Manin bilinear systems: repository package FeasibleManinBilinearSystems.
