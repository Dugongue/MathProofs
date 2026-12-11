# Proofs: the scalar-absorption law for special-linear orbit problems

Status: informal, not independently audited.

## 0. Setting and notation

F is a field; from Section 2 on, F = F_q and m = q − 1, so F* ≅ Z/m (cyclic). G = ∏_{i=1}^k GL_{n_i}(F) acts linearly on a finite-dimensional space V. We assume the action is **multigraded**: V = ⊕_{w ∈ Ω} V_w, where Ω ⊂ Z^k is a finite set of weights and the scalar element λ = (λ_1 I, …, λ_k I) acts on V_w by λ^w = ∏ λ_i^{w_i}. Every polynomial or rational representation built from the standard modules by tensor products, duals, direct sums, Sym and Λ is multigraded. Examples:

- d-tensors: V = F^{n_1} ⊗ … ⊗ F^{n_d}, Ω = {(1, …, 1)}.
- Quiver representations: vertices i with F^{n_i}, arrows a: i → j acting on Hom(F^{n_i}, F^{n_j}) with weight e_j − e_i.
- Homogeneous forms of degree e in n variables under GL_n: Ω = {−e}, or {e} with the contragredient convention.
- Bilinear forms under congruence g B gᵀ: Ω = {2}.

For S ⊆ [k] put G_S = {g ∈ G : det g_i = 1 for i ∈ S} and det_S(g) = (det g_i)_{i ∈ S} ∈ (F*)^S. The **G-orbit problem** asks whether v′ ∈ G·v, and the **G_S-orbit problem** whether v′ ∈ G_S·v. For S = [k] we write G_SL.

The **scalar kernel** is K = {λ ∈ (F*)^k : λ^w = 1 for all w ∈ Ω}. It acts trivially on V, so K ⊆ Stab_G(v) for every v.

## 1. Law 1: the charge

**Lemma 1.1.** Let v′ = g₀v. Then v′ ∈ G_S·v iff det_S(g₀) ∈ det_S(Stab_G(v)).

*Proof.* The transporters from v to v′ are exactly g₀·Stab_G(v). Some transporter lies in G_S iff det_S(g₀a) = 1 for some a ∈ Stab_G(v), i.e. iff det_S(g₀) ∈ det_S(Stab_G v)^{−1} = det_S(Stab_G v). ∎

The class c_S(v, v′) of det_S(g₀) in C_S(v) := (F*)^S / det_S(Stab_G v) does not depend on the choice of g₀. We call it the **charge**, and C_S(v) the **charge group** of v. Since K ⊆ Stab_G(v), every charge group is a quotient of the **format charge group**

  Q_S := (F*)^S / det_S(K).

Two immediate consequences:

- If Q_S = 1, then the G_S- and G-orbit problems coincide on all of V: same yes-instances, identity reduction.
- If some v has Stab_G(v) = K (for tensors: strongly rigid v), then C_S(v) = Q_S. On such v, the G_S-problem given a G-oracle is exactly the problem of computing the class of det_S(g₀) in Q_S.

## 2. Law 2: Smith normal form

Let F = F_q. Fix a generator ζ of F*, so that λ ↔ x ∈ (Z/m)^k with λ_i = ζ^{x_i}.

- K corresponds to the subgroup {x : ⟨w, x⟩ ≡ 0 (mod m) for all w ∈ Ω} of (Z/m)^k.
- det_S corresponds to the homomorphism x ↦ (n_i x_i)_{i ∈ S}.

So Q_S is the cokernel of an explicit homomorphism of finite abelian groups, computable from Ω, (n_i) and m by Smith normal form in time polynomial in k, |Ω| and log m.

**Proposition 2.1 (d-tensors, S = [d]).** Let V = F^{n_1} ⊗ … ⊗ F^{n_d}. Then

  Q_{[d]} ≅ Z/m ⊕ ⊕_{j=1}^{d−1} Z/gcd(e_j, m),

where e_1 | e_2 | … | e_{d−1} are the elementary divisors of the d × (d−1) integer matrix N with columns n_j e_j − n_d e_d (j < d). Equivalently, e_1 ⋯ e_t is the gcd of the t × t minors of N.

For d = 3: e_1 = gcd(n_1, n_2, n_3) and e_1 e_2 = gcd(n_1n_2, n_1n_3, n_2n_3).

The free summand is detected by the **format character**

  π_fmt(g) = ∏_i (det g_i)^{L/n_i},  L = lcm(n_1, …, n_d).

*Proof.* Here K = {λ : ∏λ_i = 1}, parametrised freely by λ_1, …, λ_{d−1} with λ_d = (λ_1⋯λ_{d−1})^{−1}. Then det(λ) = (λ_1^{n_1}, …, λ_{d−1}^{n_{d−1}}, λ_d^{n_d}). In additive coordinates this is the map (Z/m)^{d−1} → (Z/m)^d given by the matrix N. Its cokernel is coker_Z(N) ⊗ Z/m, by right exactness of ⊗ Z/m.

N has rank d − 1: the first d − 1 rows form the diagonal matrix diag(n_1, …, n_{d−1}). So coker_Z(N) ≅ Z ⊕ ⊕_j Z/e_j by the Smith form, and tensoring with Z/m gives the formula.

For the minors with d = 3: N has rows (n_1, 0), (0, n_2), (−n_3, −n_3). Its 2 × 2 minors are n_1n_2, −n_1n_3 and n_2n_3.

π_fmt kills det K, since ∏_i λ_i^{n_i·L/n_i} = (∏λ_i)^L = 1. It is onto F*, because gcd_i(L/n_i) = 1: a prime p dividing every L/n_i would divide L/n_i for the index i with v_p(n_i) = v_p(L), and L/n_i is not divisible by p for that i. ∎

Cube format n^d: N = n·[I_{d−1}; −𝟙ᵀ], every e_j = n, and Q = Z/m ⊕ (Z/γ)^{d−1} with γ = gcd(n, m). For d = 3 this recovers the rigid charge group F* × (Z/γ)² of RigidTensorSpecialLinearCharge.

**Corollary 2.2 (Kummer-free formats).** The torsion part ("Kummer part") of Q_{[d]} vanishes iff gcd(e_j, q − 1) = 1 for all j.

For d = 3 with pairwise coprime n_1, n_2, n_3 we have e_1 = e_2 = 1. Then Q_{[3]} ≅ F* via π_fmt, for every q.

**Proposition 2.3 (partial special-linear, d-tensors).** If S ⊊ [d], then

  Q_S ≅ ⊕_{i ∈ S} Z/gcd(n_i, m),

which is pure Kummer: the class of det g_i in F*/F*^{n_i}, for i ∈ S.

*Proof.* Pick j ∉ S. The elements λ with λ_i free for i ∈ S, λ_j = ∏_{i∈S} λ_i^{−1} and all other coordinates 1 lie in K. Their det_S-images are all of ∏_{i∈S} F*^{n_i}. Conversely det_S(K) ⊆ ∏ F*^{n_i} trivially. Finally F*/F*^{n} ≅ Z/gcd(n, m). ∎

## 3. Law 3: collapse theorems for tensors (all inputs, no rigidity)

Write TI^S for the G_S-orbit problem on d-tensors, so that TI^∅ = TI and TI^{[d]} = TI_SL.

**Theorem 3.1.**
(a) If S ⊊ [d] and gcd(n_i, q − 1) = 1 for all i ∈ S, then TI^S = TI as sets of instances.
(b) If the format is Kummer-free (Corollary 2.2), then for every pair T, T′:
  TI_SL(T, T′) ⟺ some transporter g has π_fmt(g) = 1.

*Proof.* (a) Q_S = 1 by Proposition 2.3; apply Law 1.

(b) Let g be a transporter with π_fmt(g) = 1. In a Kummer-free format π_fmt induces an isomorphism Q_{[d]} → F*. It is onto (Proposition 2.1), and |Q_{[d]}| = m. So ker π_fmt = det K, and det g ∈ det K. Hence there is λ ∈ K with det(gλ^{−1}) = 1. Since λ ∈ Stab(T), gλ^{−1} is a special-linear transporter. The converse is trivial. ∎

**Theorem 3.2 (non-concise modes are free).** Let U_i ⊆ F^{n_i} be the mode-i support of T, i.e. the image of the i-th flattening, and r_i = dim U_i. In adapted bases, T is a concise tensor T_c ∈ F^{r_1} ⊗ … ⊗ F^{r_d}. Then:

- TI^S(T, T′) ⟺ r(T) = r(T′) ∧ TI^{S′}(T_c, T′_c), with S′ = {i ∈ S : r_i = n_i}.
- The bases are chosen as the standard basis whenever r_i = n_i.
- The reduction is deterministic polynomial time.

*Proof.* A transporter g maps U_i onto U′_i, so r(T) = r(T′), and h_i := g_i|_{U_i}: U_i → U′_i is a transporter of the cores.

Conversely, let h be a core transporter. Choose complements W_i, W′_i and any isomorphisms k_i: W_i → W′_i, and set g_i = h_i ⊕ k_i. Then g maps T to T′, because T has no component outside ⊗U_i.

Now compare determinants, measured against the fixed adapted bases (a fixed constant factor that we absorb):
- If r_i < n_i, then det g_i = det h_i · det k_i takes every value in F* as k_i varies, so mode i imposes no condition.
- If r_i = n_i, then g_i = h_i in the standard basis.

So a special-linear transporter of T on S exists iff a core transporter with det h_i = 1 for i ∈ S′ exists. ∎

**Corollary 3.3 (the special-linear ladder).** For d = 3: TI ≤ TI^{{1}} ≤ TI^{{1,2}} ≤ TI_SL, each step by one zero slice in a fresh mode. For example, TI^{{1,2}}(T, T′) = TI_SL(pad_3 T, pad_3 T′) by Theorem 3.2. So TI_SL ≤ TI holds iff all three steps collapse.

## 4. Law 4: when stabilisers are unit groups of algebras

**Theorem 4.1.** Let F = F_q and let 𝒞 be a class of instances of a G-orbit problem. Assume that for v ∈ 𝒞, in randomised polynomial time:
(i) a transporter g₀ with g₀v = v′ can be found, or v′ ∉ G·v is certified;
(ii) Stab_G(v) = E^× for an explicitly computed F-subalgebra E ⊆ ∏_i End(F^{n_i}), with E^× its group of units.

Then the G_S-orbit problem on 𝒞 is in randomised polynomial time, for every S.

*Proof.*
1. Compute the radical J of E (Rónyai: deterministic polynomial time over finite fields). Decompose E/J into simple components (randomised polynomial time via polynomial factorisation). Over a finite field each component is M_{k_t}(F_{q^{s_t}}) (Wedderburn's little theorem).
2. E^× → (E/J)^× is onto with kernel 1 + J. Elements of 1 + J are unipotent, so they have determinant 1 in every mode. Hence det_S(E^×) = det_S((E/J)^×), computed on lifts.
3. Let μ_{it} be the multiplicity of the simple module of component t in F^{n_i}, regarded as an E-module through the i-th projection. A unit u of component t acts on F^{n_i} with F_q-determinant N_{F_{q^{s_t}}/F_q}(det u)^{μ_{it}}. Both the matrix determinant and the norm are onto for finite fields.
4. So det_S(E^×) = {(∏_t x_t^{μ_{it}})_{i ∈ S} : x_t ∈ F*}, the image of (Z/m)^{#t} under the integer matrix M = (μ_{it}).
5. Bring M to Smith form PMQ = diag(s_1, …, s_ρ, 0, …). Then y = det_S(g₀) lies in the image iff:
   - each coordinate of P·y, computed multiplicatively as products of integer powers of the det g_i (no discrete logarithms needed), is an s_t-th power for t ≤ ρ (test: z^{m/gcd(s_t,m)} = 1);
   - it equals 1 for t > ρ.

   Apply Lemma 1.1. ∎

**Corollary 4.2 (quiver representations).** For every quiver, dimension vector α and S ⊆ vertices, isomorphism of F_q-representations under ∏_{v∈S} SL_{α_v} × ∏_{v∉S} GL_{α_v} is decidable in randomised polynomial time.

This holds modulo the polynomial-time module-isomorphism search for finite-dimensional modules over finitely presented algebras over finite fields (Chistov–Ivanyos–Karpinski 1997; Brooksbank–Luks 2008; cited, not re-opened). Stab = End(M)^× is the unit group of the endomorphism algebra, computable by linear algebra.

Instances include:
- SL_n-conjugacy of matrix tuples;
- SL_a × SL_b-equivalence of matrix tuples (Kronecker quiver), i.e. 3-tensors with the third mode acted on trivially;
- simultaneous SL-equivalence of matrix pencils with the pencil parameter fixed.

The format charge group of a connected quiver is

  Q_S ≅ (Z/m)^{|S|−1} ⊕ Z/gcd(gcd_{v∈S} α_v, m).

Here K is the diagonal scalars λ (constant on the connected component), and det_S = (λ^{α_v})_{v∈S}, i.e. the cokernel of the column α_S: Z → Z^S.

## 5. Corollaries for other orbit problems (format charge groups)

1. **Homogeneous forms of degree e under SL_n vs GL_n:** K = μ_e(F). det K = {λ^n : λ^e = 1} = μ_{gcd(e,m)}^n. Q = F*/(μ_{gcd(e,m)})^n, a cyclic group of order m / |{λ^n : λ ∈ μ_{gcd(e,m)}}|. So the charge of forms is a full F*-sized quotient. Already for cubic forms the charge of a rigid form (Aut = μ_3) is F* modulo at most a cube-root-of-unity class.
2. **Bilinear forms under congruence g B gᵀ:** K = {±1}, det K = {(±1)^n}. Charge group F*/{(±1)^n} · det O(B). For nondegenerate symmetric B in odd characteristic, det O(B) = {±1} and the charge is det g mod ±1. The resulting SL-congruence test is classical (discriminant).
3. **d-tensors:** Proposition 2.1; cube format: F* × (Z/gcd(n, q − 1))^{d−1}.

## 6. What the law does not do

- It describes the charge group but not how to compute the charge. For 3-tensors, Stab_G(T) is a general algebraic group, not the unit group of an algebra, so Law 4 does not apply. That is where Open Question 1.9 lives.
- Kummer conservation (RigidChargeSplittingAndKummerConservation, Theorem 2) shows that no algebraic equivariant construction maps a Kummer summand of Q into the geometric summand of another format. So Kummer-free formats (Corollary 2.2) do not absorb the Kummer part of cube formats.
