# Nullstellensatz refutations of tensor isomorphism: separating polynomials and approximation exponents

Written proof, not independently audited.

## 0. Setting and question

K is an algebraically closed field. T and T′ are tensors in K^{n}⊗K^{n}⊗K^{n}, and G = GL_n³.

**The system S(T, T′).** It is the system of Galesi–Grochow–Pitassi–She (GGPS, §2.2):
- variables X, Y, Z and X̃, Ỹ, Z̃ (n × n);
- the cubic equations (X⊗Y⊗Z)T − T′ = 0;
- XX̃ = X̃X = I, and likewise for Y and Z.

NS(T, T′) denotes the minimal Nullstellensatz degree of refuting S(T, T′). The system is refutable iff T ≇ T′ over K.

**The question.** GGPS Theorem 4.1 gives NS(T, T′) ≤ 2^{O(r²)} when both tensors have rank ≤ r. Their Open Question 7.1 asks for the right dependence on r. The conjecture "poly(r) for connected stabilisers" (the closed-field case) asks whether this can be poly(r).

This package does not decide the conjecture. It gives two-sided structural bounds that locate it:
- an upper bound by the degree of one separating polynomial;
- a lower bound by an approximation exponent along arcs;
- polynomial bounds on natural classes;
- transfer to F_q for connected stabilisers.

## 1. Upper bound by separating polynomials

For tensors S, S′ define

  D(S → S′) := min{deg P : P vanishes on the orbit closure cl(G·S), and P(S′) ≠ 0}

(∞ if no such P exists), and D(T, T′) := min(D(T → T′), D(T′ → T)).

**Lemma 1.1.** cl(G·S) = cl{(A⊗B⊗C)S : A, B, C ∈ M_n(K)}. Hence a polynomial P vanishing on cl(G·S) satisfies P((A⊗B⊗C)S) = 0 identically, as a polynomial in the entries of A, B, C.

*Proof.* GL_n is dense in M_n, and (A, B, C) ↦ (A⊗B⊗C)S is continuous. ∎

**Lemma 1.2 (finiteness).** If T ≇ T′, then D(T, T′) < ∞.

*Proof.*
- An orbit is open in its closure.
- Suppose T′ ∈ cl(G·T) and T ∈ cl(G·T′). Then cl(G·T) = cl(G·T′) =: Z, and Z is irreducible, because G is connected. Both orbits are then open dense subsets of Z, so they meet, and T ≅ T′.
- So one of the two memberships fails, say T′ ∉ cl(G·T). Since cl(G·T) is Zariski-closed, some polynomial vanishes on it but not at T′. ∎

**Theorem 1.3 (PROVED).** NS(T, T′) ≤ 3·D(T, T′) + 3.

*Proof.*
- **Case D = D(T → T′).** Take P of degree D vanishing on cl(G·T) with P(T′) = c ≠ 0, and let 𝒳 := (X⊗Y⊗Z)T. By Lemma 1.1, P(𝒳) is the zero polynomial. Expanding P(T′) − P(𝒳) in the differences T′ − 𝒳 writes it as Σ q_i·(T′ − 𝒳)_i, with each q_i of degree ≤ D − 1 in the entries of 𝒳 and T′, hence of degree ≤ 3(D − 1) in X, Y, Z. So c = Σ q_i·(T′ − 𝒳)_i, a certificate of degree ≤ 3D.
- **Case D = D(T′ → T).** Take P vanishing on cl(G·T′) with P(T) ≠ 0.
  - Let 𝒳′ := (X̃⊗Ỹ⊗Z̃)T′. Then T − 𝒳′ = (X̃⊗Ỹ⊗Z̃)(𝒳 − T′) − [((X̃X)⊗(ỸY)⊗(Z̃Z)) − I]T.
  - The bracket is a combination of entries of X̃X − I, ỸY − I and Z̃Z − I with coefficients of degree ≤ 4. So each entry of T − 𝒳′ has a certificate of degree ≤ 6.
  - P(𝒳′) ≡ 0 by Lemma 1.1, so P(T) = P(T) − P(𝒳′) = Σ q_i(T − 𝒳′)_i with deg q_i ≤ 3(D − 1). Total degree ≤ 3D + 3. ∎

**Proposition 1.4 (format reduction; PROVED).** Let T, T′ have rank ≤ r. Let U_1, U_2, U_3 be the spans of the mode-wise factors of fixed rank decompositions of both, so dim U_i ≤ 2r. Then D(T → T′) ≤ D_small(T → T′), where the right side is computed in U_1⊗U_2⊗U_3 for the group Π GL(U_i).

*Proof.*
- Let π_i be a projection onto U_i along a complement, and π = π_1⊗π_2⊗π_3.
- If P_0 vanishes on cl_small(T) := cl(Π GL(U_i)·T) and P_0(T′) ≠ 0, put P := P_0 ∘ π.
- For any A, B, C, π((A⊗B⊗C)T) = (π_1A|_{U_1} ⊗ π_2B|_{U_2} ⊗ π_3C|_{U_3})T lies in cl_small(T) by Lemma 1.1 in the small format. So P vanishes on cl(G·T).
- P(T′) = P_0(T′) ≠ 0. ∎

**Corollary 1.5 (a second proof of GGPS Theorem 4.1, independent of n; PROVED).** If T ≇ T′ both have rank ≤ r, then NS(T, T′) ≤ 3^{6r²+1} + 3.

*Proof.*
- Say T′ ∉ cl(G·T); the other case is symmetric. Then T′ ∉ cl_small(T), by Proposition 1.4 read backwards: if T′ were a limit of small-format images it would be a limit of large-format images.
- Write T = Σ_{l ≤ r} u_l⊗v_l⊗w_l. Then cl_small(T) is the closure of the image of the trilinear map from Π Hom(K^r, U_i) given by (A, B, C) ↦ Σ Au_l⊗Bv_l⊗Cw_l, where u_l, v_l, w_l are viewed in K^r. This map has at most 3·r·2r = 6r² parameters and degree 3.
- The closure of the image of affine m-space under a map of degree δ has degree ≤ δ^m: a generic linear section of the graph is cut out in affine m-space by m equations of degree ≤ δ, and linear projection does not raise the degree. So deg cl_small(T) ≤ 3^{6r²}.
- An affine variety of degree δ is an intersection of hypersurfaces of degree ≤ δ (Heintz, Prop. 3). So D_small ≤ 3^{6r²}.
- Apply Proposition 1.4 and Theorem 1.3. ∎

The point of this second proof is the reason it gives. The 2^{O(r²)} comes from the degree of an orbit closure. Any improvement has to come from orbit closures being cut out, near the relevant point, by equations of much lower degree than their own degree, as happens for determinantal varieties.

## 2. Classes with polynomial (linear) degree

A flattening-type map is a linear map ψ from the tensor space to matrices such that rank ψ((A⊗B⊗C)S) ≤ rank ψ(S) for all A, B, C. Examples:
- the three flattenings;
- Koszul–Young flattenings with fixed parameters, which are equivariant: ψ((A⊗B⊗C)S) = α ψ(S) β with α, β polynomial in A, B, C.

**Corollary 2.1 (PROVED).** Suppose some flattening-type map ψ has rank ψ(T) < rank ψ(T′), or the reverse. Then NS(T, T′) ≤ 3(min rank + 1) + 3.
- In particular, if the multilinear ranks of T and T′ differ, then NS(T, T′) ≤ 3r + 6 for tensors of rank ≤ r.
- If T and T′ are separated by a Koszul–Young flattening with fixed parameters, the degree is O(r), because rank ψ of a rank-r tensor is at most r times the rank on a rank-one tensor.

*Proof.* Say ρ := rank ψ(T) < rank ψ(T′). The (ρ+1)-minors of ψ vanish on cl(G·T) by monotonicity and Lemma 1.1, and some (ρ+1)-minor is nonzero at T′. So D ≤ ρ + 1. Apply Theorem 1.3. ∎

**Corollary 2.2 (unit tensor; PROVED).** Let ⟨r⟩ = Σ_{l ≤ r} e_l⊗e_l⊗e_l. For every T′ of rank ≤ r with T′ ≇ ⟨r⟩, NS(⟨r⟩, T′) ≤ 3r + 6.

*Proof.* Suppose T′ = Σ_{l ≤ r} u_l⊗v_l⊗w_l had multilinear rank (r, r, r). Then each family (u_l), (v_l), (w_l) would be linearly independent, and a change of basis in each mode would give T′ ≅ ⟨r⟩. So some flattening of T′ has rank < r, while every flattening of ⟨r⟩ has rank r. Apply Corollary 2.1. ∎

**Corollary 2.3 (semi-invariant separation; PROVED).** Let P_1, P_2 be SL_n³-semi-invariants of the same degree D and the same character, with P_1(T)P_2(T′) ≠ P_2(T)P_1(T′). Then NS(T, T′) ≤ 3D + 3.

*Proof.* Q(S) := P_2(T)P_1(S) − P_1(T)P_2(S) vanishes on G·T, because Q(gS) = χ(g)Q(S). Hence it vanishes on cl(G·T), and Q(T′) ≠ 0 by hypothesis. ∎

For 2-tensors, GGPS Proposition 3.1 gives a constant bound (degree 4 NS) whenever the characteristic does not divide the rank difference, which is better than Corollary 2.1.

## 3. Lower bound by approximation exponents

**Definition.** An arc of pole order k and approximation order e for (T, T′) is a point (X(t), …, Z̃(t)) with entries in K((t)) such that:
- X̃ = X⁻¹, Ỹ = Y⁻¹, Z̃ = Z⁻¹ exactly;
- every entry has t-order ≥ −k;
- every entry of (X⊗Y⊗Z)T − T′ has t-order ≥ e.

Let α(T, T′) := sup e/k over all arcs with k ≥ 1.

**Theorem 3.1 (PROVED).** NS(T, T′) ≥ 3 + α(T, T′). In particular α(T, T′) < ∞ whenever T ≇ T′.

*Proof.*
- Let 1 = Σ g_if_i + Σ h_jℓ_j be a refutation of degree d, where f_i are the cubic equations, ℓ_j the inverse equations, and deg g_i ≤ d − 3.
- Evaluate at an arc. The ℓ_j vanish. Each g_i has order ≥ −k(d − 3), and each f_i has order ≥ e.
- So the right side has order ≥ e − k(d − 3), while the left side has order 0. Hence e ≤ k(d − 3). ∎

**Remarks.**
- If T′ ∈ cl(G·T) \ G·T, then arcs with e ≥ 1 exist (curve selection), so α > 0. One-parameter subgroups alone give e/k ≤ 3. This is because the weights of e_a⊗e_b⊗e_c are sums of three exponents, each bounded by the pole order of the one-parameter subgroup or of its inverse.
- So a superpolynomial lower bound on NS for rank-r tensors would follow from pairs in which T′ can be approximated to order e ≫ poly(r)·k along arcs that are not one-parameter subgroups.
- Theorems 1.3 and 3.1 together give

    3 + α(T, T′) ≤ NS(T, T′) ≤ 3D(T, T′) + 3,

  and the conjecture sits between these two invariants. We could not decide whether α or D is polynomially bounded for rank-r tensors.

## 4. Finite fields

**Corollary 4.1 (PROVED).** Let T, T′ be tensors over F_q that are not isomorphic over F̄_q. This is automatic for every non-isomorphic pair when Stab_G(T) is connected, by Lang–Steinberg and H¹(F_q, Stab_G(T)) = 1 (the descent criterion in the earlier Galois-forms analysis).
- Then S(T, T′) over F_q, without the field axioms x^q − x, has an NS refutation of degree exactly NS_{F̄_q}(T, T′).
- So all the bounds of §§1–3 hold over F_q.

*Proof.* A refutation over F̄_q exists by the Nullstellensatz. The existence of a degree-d refutation is a linear system with F_q-coefficients, so it has a solution over F_q. Conversely, a refutation over F_q is one over F̄_q. ∎

Without connectedness, Galois-twisted pairs need the field axioms and degree ≥ q (known from our Galois-forms note). So the finite-field question reduces exactly to the closed-field one.

## 5. Status of the conjecture and of a barrier

The poly(r) conjecture is OPEN.

**A barrier for the separating-polynomial route** (cited, not a proof of anything about NS). Derksen and Makam show that, for SL(V)×SL(W)×SL(Z) acting on tuples of tensors, invariants of exponential degree are needed even to define the null cone. This suggests that low-degree separating polynomials may fail to exist for some pairs. The result concerns tuples under SL, not single tensors under GL, so it does not transfer directly. Note also that NS refutations need not pass through separating polynomials: Theorem 1.3 is only an upper bound.

## 6. Self-check

1. **Theorem 1.3, second case.** It uses X̃X = I, which is one of the GGPS equations. GGPS include both products precisely because deriving one from the other costs linear degree in PC.
2. **Lemma 1.2.** It uses irreducibility of orbit closures, which holds because G is connected, and the fact that orbits are open in their closures. Both are standard over algebraically closed fields.
3. **Corollary 1.5.** The degree bound for images of affine space, and the Heintz bound for set-theoretic equations, are quoted.
4. **Theorem 3.1.** It is elementary. It needs the inverse equations to hold exactly on the arc, which is why the inverses must also have bounded poles.
5. **Weakest step.** The quoted degree facts in Corollary 1.5. The other statements are self-contained.

## References

- N. Galesi, J. A. Grochow, T. Pitassi, A. She, On the algebraic proof complexity of Tensor Isomorphism, CCC 2023, arXiv:2305.19320.
- J. Heintz, Definability and fast quantifier elimination in algebraically closed fields, Theoret. Comput. Sci. 24 (1983).
- H. Derksen, V. Makam, An exponential lower bound for the degrees of invariants of cubic forms and tensor actions, Adv. Math. 368 (2020), arXiv:1902.10773.
- J. M. Landsberg, Tensors: Geometry and Applications, AMS 2012 (flattenings, Koszul–Young flattenings, inheritance).
- M. Sombra, A sparse effective Nullstellensatz, Adv. Appl. Math. 22 (1999).
