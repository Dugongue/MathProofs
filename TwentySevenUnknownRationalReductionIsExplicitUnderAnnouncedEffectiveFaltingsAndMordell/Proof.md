# The 27-unknown reduction for Hilbert's tenth problem over ℚ is explicit under the announced effective Faltings and effective Mordell theorems

Status: written proof, not independently audited. Theorems A–D use two of Alpöge et al.'s announced statements (named inputs, statements published without proof, December 2026). Theorem E and Lemma 2.1 are unconditional.

## 0. Sources, conventions, and the two announced inputs

**[S]** Z.-W. Sun, *27 unknowns for Hilbert's tenth problem over the rationals*, arXiv:2610.20691v5 (7 December 2026). Section, lemma and equation numbers refer to v5.

**[MO]** Repository package HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns. Its statements (S1)–(S7) record what is used from [S]: the source polynomial Q ∈ ℤ[a, Z₁, …, Z₅] of [S, Lemma 2.1] (from Sun–Xie), the fixed data (S2), the computable queries q(a, T) ∈ ℤ[x₁, …, x₂₇] (S3), completeness for every cutoff T (S4), and the soundness chain of [S, Proposition 17.1] (S5)–(S6):

  B₀² ≪ 1 + h(R_I) ≪ 1 + h(A) ≪ 1 + |δ|^{24/k} ≪_a 1 + B₀,

where δ = Q(a, n) ≠ 0 is the discrepancy of a false certificate with index tuple n, B₀ = max(1, |n₁|, …, |n₅|), d = max(1, deg_Z Q) and k = 24d. [MO] turns Sun's Turing reduction into a many-one reduction, but with a constant whose value is not known. [MO] lists the explicit reduction as open: it "needs effective versions of Sun's Lemma 3.1 and the height theorem behind it".

**[EX]** Repository package ExplicitFourUnknownEquationsIndependentOfPAZFAndNF. Theorem 5.1 there gives an explicit sequence of 27-unknown equations that is only *eventually* independent; the least explicit independent equation over ℚ recorded there has 87 unknowns.

**[SX]** Z.-W. Sun and J. Xie, Hexagon 2612.00568. Every recursively enumerable set has a Diophantine representation with 4 unknowns over ℕ and 5 over ℤ. The construction is effective ([SX, Prop. 9.3]; "all cutoffs are effective").

**[TG]** E. Glazer, repository `ternary-goldbach` (github.com/elliotglazer/ternary-goldbach), README of 26 November 2026. It gives a Lean proof of ternary Goldbach whose exported axioms are `propext`, `Classical.choice`, `Quot.sound`. The proof imports L. Alpöge's compiled proofs of RH and of GRH for primitive Dirichlet characters, and builds on C. Reams's formalization of Helfgott's argument.

**Explicit.** As in [EX]: an object is *explicit* if a known algorithm with no input prints it and the correctness proof is about that output. A many-one reduction is *explicit* if a known algorithm computes it. [MO] gives a reduction that exists, but not an explicit one.

**Heights.** h is the absolute logarithmic Weil height on ℚ̄ and on projective space. For a polynomial p, h_c(p) = Σ over coefficients c of h(c). (This is `coeffHeight` in the announced files.) For an elliptic curve, ĥ is the canonical height normalised by ĥ(P) = lim 4^{−n} h(x([2ⁿ]P)). With this normalisation |h(x(P)) − ĥ(P)| is bounded by an explicit constant of the curve (Silverman's explicit bounds on the difference between the Weil and canonical heights).

**Ack** is the Ackermann function as in the announced files.

The two announced inputs, as we read the Lean files `EffectiveFaltings.lean` and `EffectiveMordell.lean` from the statements-only archive (our reading of the first agrees with the repository package EffectiveMordellLangForFinitelyGeneratedGroups):

**(EF) Effective Faltings, off cosets.** There is a computable α : ℕ → ℕ with α(b) ≤ Ack(17, b + 5) such that the following holds. Let F be a number field of degree d. Let A/F be an abelian variety given with projective coordinates (charts) in P^N. Let X ⊆ A be a closed subset whose coordinate vectors are exactly the common zeros of homogeneous forms σ₁, …, σ_m over F. Let `law` be a finite family of polynomials of total degree at most g giving coordinates of P − Q for P, Q ∈ X. Assume m + n + N ≤ g, where n is the size of the law family, and every σ_i has total degree at most g. Then every P ∈ X(F) with coordinate vector z ∈ F^{N+1} satisfies one of the following:
- there is an infinite subgroup H ⊆ A(ℚ̄) with P + H ⊆ X; or
- h(z) ≤ α(g)·(Σ_i h_c(σ_i) + Σ h_c(law)) + α(g + d)·(1 + log|D_F|).

**(EM) Effective Mordell for plane curves** (`CurveHeights.Plane`). Let K be a number field of degree d, and let G ∈ K[x, y] have total degree at most δ, be irreducible over ℚ̄, have function field of genus at least 2, and have coefficients of height at most H. Then every P ∈ K² with G(P) = 0 satisfies, for j = 1, 2,

  h(P_j) ≤ (15δd)^{2·10⁹ d}·(1 + H + log|D_K|) + (15δd)^{4·10¹⁶ d}.

**Lemma 0.1.** (EF) holds with the explicit function α(b) := Ack(17, b + 5).

*Proof.* Each h_c(·) ≥ 0, and 1 + log|D_F| ≥ 1. So the right side of the height alternative is nondecreasing in α pointwise. Replacing the unnamed computable α by the larger Ack(17, · + 5) keeps the statement true. ∎

So both announced inputs come with named constants, and every constant derived from them below is explicit.

## 1. Where the input to Sun's bound is not explicit

Prop. 17.1 of [S], as unpacked in [MO, (S5)–(S6)], uses the following constants:

- κ₁: the constants M_r, M_{r,0} of [S, Lemma 3.1] for r ≤ 5, maximised over the finitely many supports I, giving [S, (3.6)]. Sun writes: "an effective value of M_{r,0} is not asserted". Its source is Von Buhren's semi-effective family height theorem, whose additive constant "may depend on the fixed finite-rank group".
- κ₂: the constant C_{D,S} of [S, Lemma 4.1], h(t) ≤ C_{D,S}·M_{D,S}(t)^{24}, for the two five-contact sets T′_L, T′_N and the fixed set S_ht. Here M_{D,S}(t) is the product of the primes p ∉ S at which the normalised depth of t at some contact is positive and odd.
- κ₃: the O(1) in [S, (5.7)], the fixed scalar ξ, and the coefficients of Q(a, ·).

κ₃ is explicit. (5.7) compares heights through fixed rational-function identities. For a fixed f ∈ ℚ(x) of degree e, |h(f(x)) − e·h(x)| is bounded by a constant computable from the coefficients of f (the standard height inequalities for morphisms of P¹, with resultant constants). Q is explicit by [SX], and ξ is a fixed integer.

**Proposition 1.1.** If κ₁ and κ₂ are explicit, there is an explicit computable β : ℕ → ℕ such that, for every a ∉ A, every certificate for input a has B₀ ≤ β(a).

*Proof.* Follow the chain of (S5)–(S6) with explicit constants. Fix a support I and let M′, M′₀ be the explicit constants of κ₁. Then (3.6) reads B₀² ≤ M′(1 + h(R_I)) + M′₀. By (5.7), 4h(R_I) ≤ h(A) + c₃ with c₃ explicit. Next, h(A) ≤ h(t₀) + h(t₁).

Each slope t_j either lies in the five-point contact set, so that h(t_j) is at most the maximum height of those five points, or (16.1) gives M(t_j)^k | δ, so M(t_j) ≤ |δ|^{1/k}. Then Lemma 4.1 with the explicit κ₂ gives h(t_j) ≤ κ₂|δ|^{24/k}. Finally, |δ| = |Q(a, n)| ≤ ‖Q(a, ·)‖₁(1 + B₀)^d, where ‖Q(a, ·)‖₁ is the sum of the absolute values of the coefficients and is computable from a. Since k = 24d, this gives |δ|^{24/k} ≤ ‖Q(a, ·)‖₁^{1/d}(1 + B₀).

Chaining, B₀² ≤ u(a)(1 + B₀) with u(a) explicit. So B₀ ≤ β(a) := ⌈2u(a)⌉ + 1. ∎

With Theorem B below, the third step even gives h(t_j) ≤ C(1 + log|δ|), which is stronger. This is not needed.

## 2. The search lemma

**Lemma 2.1 (search).** Let R(x) be a decidable property of finite objects, and suppose some x with R(x) exists. Then an algorithm finds one: enumerate candidates and test R. The algorithm halts because a witness exists. This is so however the existence was proved, effectively or not.

Consequently, if an existence theorem is used only (i) inside the proof that some instance has a solution, or (ii) to show that a fixed datum with a decidable defining condition exists, then its effectivity has no bearing on whether the resulting polynomials and reductions are explicit. Explicitness can fail only through a constant that the construction must *dominate*, such as a cutoff, when that constant is not computable. Whether a candidate cutoff dominates a soundness threshold is not decidable by search.

## 3. Theorem A: Sun's Lemma 3.1 with explicit constants, using (EF)

**Theorem A.** Assume (EF). In [S, Lemma 3.1], for each r ≥ 1 and the fixed non-torsion Q ∈ E(F), the constants M_r and M_{r,0} can be taken explicit:

  Σ_{i=1}^r n_i² ĥ_E(Q) ≤ M_r h(Tr) + M_{r,0}   for all nonzero integers n₁, …, n_r,

where Tr = ½ Tr_{F/ℚ} Σ_i x([n_i]Q).

*Setting, from the proof of [S, Lemma 3.1].* E₀ : Y² = X³ − X, with End(E₀) = ℤ[i]. There are pointed isomorphisms from E and its conjugate E^σ to E₀ (quadratic twists), defined over a fixed number field L₀. Let Q₁, Q₂ ∈ E₀(L₀) be the images of Q and Q^σ. Sun proves that Q₁ and Q₂ are independent over ℤ[i] modulo torsion. Put A = E₀^{2r}. Sun's function is

  Φ((U_i), (V_i)) = c Σ_i X(U_i) + c′ Σ_i X(V_i),

with fixed nonzero c, c′ ∈ L₀. It satisfies Φ(q) = Tr at q = (([n_i]Q₁)_i, ([n_i]Q₂)_i) ∈ A(L₀).

*Proof.* **Coordinates.** Embed E₀ ⊂ P² by (X : Y : Z), and A ⊂ (P²)^{2r} ⊂ P^N by the Segre map, N = 3^{2r} − 1. A Segre coordinate is s_μ = ∏_k μ_k, where μ_k ∈ {X_k, Y_k, Z_k} for each factor k. A is cut out in P^N by fixed forms: the quadratic Segre relations, and for each k the cubic of E₀ in the k-th factor multiplied by all degree-three monomials in the other factors, rewritten as cubic forms in the s_μ. These forms do not depend on n or t.

**The fibre as a linear section.** Put Den = s_{(Z,…,Z)} = ∏_k Z_k and

  Num = c Σ_{i≤r} s_{(Z,…,X_i,…,Z)} + c′ Σ_{i≤r} s_{(Z,…,X_{r+i},…,Z)}.

Both are linear forms, and Φ = Num/Den. For t ∈ ℚ put σ_t = Num − t·Den and X_t = A ∩ V(σ_t). Then h_c(σ_t) = r h(c) + r h(c′) + h(t).

**Group law.** Lange and Ruppert give a complete system of addition laws for E₀ ⊂ P², of bidegree (2, 2). Composing with Y ↦ −Y gives laws for P − Q. Take products of one such law per factor. These are polynomials of multidegree (2, …, 2) in the factor coordinates of each argument, hence quadratic forms in the Segre coordinates of each argument. For P, Q ∈ A, choose in each factor a law that does not vanish; their product gives the Segre coordinates of P − Q. If some factor's law vanishes identically at (P, Q), the product vector is 0 and that member of the family imposes no condition. This family is fixed, independent of t.

So X_t, σ = (fixed forms of A) ∪ {σ_t}, and the fixed law family meet the hypotheses of (EF), with a degree-and-size bound g = g_r independent of t and n.

**The point.** All n_i ≠ 0 and Q₁, Q₂ are non-torsion, so every coordinate point of q is not the origin. Hence Z_k(q) ≠ 0 for all k, so Den(q) ≠ 0 and q ∈ X_t(L₀) with t = Φ(q) = Tr.

**Excluding the coset alternative.** Suppose H ⊆ A(ℚ̄) is an infinite subgroup with q + H ⊆ X_t. Let G′ be the Zariski closure of H. It is an algebraic subgroup of positive dimension. Let B = (G′)° be its identity component, a positive-dimensional abelian subvariety. Since X_t is closed, q + G′ ⊆ X_t, so q + B ⊆ X_t.

The open set {Den ≠ 0} meets the irreducible q + B, because it contains q, so the intersection is dense in q + B. On it, Num = t·Den, that is Φ = t. Hence Φ is constant on q + B.

By Poincaré reducibility, every simple factor of A is isogenous to E₀, so B is isogenous to some E₀^j with j ≥ 1. Hence there is a nonzero homomorphism φ : E₀ → B ⊆ A, φ = (α₁, …, α_r, β₁, …, β_r) with α_i, β_i ∈ ℤ[i] not all zero. The function

  f(u) = Φ(q + φ(u)) = c Σ_i X([n_i]Q₁ + α_i u) + c′ Σ_i X([n_i]Q₂ + β_i u)

is therefore constant. We now show it has a pole. This is Sun's argument, written out.

By symmetry assume some α_{i₀} ≠ 0. A nonzero element of ℤ[i] is an isogeny, so it is surjective with finite kernel. Choose u₀ with α_{i₀}u₀ = −[n_{i₀}]Q₁, and let J = {i : α_i ≠ 0, [n_i]Q₁ + α_i u₀ = O}. Then i₀ ∈ J.

(i) For i, j ∈ J, apply α_j to α_i u₀ = −n_i Q₁ and α_i to α_j u₀ = −n_j Q₁. Since ℤ[i] is commutative, this gives (n_i α_j − n_j α_i)Q₁ = O. Q₁ is non-torsion and nonzero elements of ℤ[i] have finite kernel, so n_i α_j = n_j α_i.

(ii) No summand of the second block has a pole at u₀. Terms with β_j = 0 are constant. If β_j ≠ 0 and [n_j]Q₂ + β_j u₀ = O, apply α_{i₀} to this and β_j to the relation for i₀. This gives n_{i₀}β_j Q₁ − n_j α_{i₀} Q₂ = O with both coefficients nonzero, contradicting the independence of Q₁, Q₂ over ℤ[i] modulo torsion. Summands of the first block with i ∉ J are regular at u₀.

(iii) Let τ = −X/Y be a local parameter at O, so X = τ^{−2}(1 + O(τ)). For α ∈ ℤ[i], τ(α(v)) = [α]τ(v) + O(τ(v)²), where [α] ∈ ℚ̄^× is the action of α on the invariant differential. For i ∈ J, [n_i]Q₁ + α_i(u₀ + v) = α_i(v). So the i-th summand is [α_i]^{−2}τ(v)^{−2} + O(τ(v)^{−1}). By (i), [α_j] = (n_j/n_{i₀})[α_{i₀}]. So the coefficient of τ^{−2} in f at u₀ is

  c[α_{i₀}]^{−2} Σ_{j∈J} (n_{i₀}/n_j)² ≠ 0.

Thus f has a pole at u₀ and is not constant. This contradiction excludes the first alternative of (EF).

**The bound.** By (EF) with F = L₀ and Lemma 0.1,

  h(z) ≤ α(g_r)·(c₀ + h(Tr)) + α(g_r + [L₀:ℚ])·(1 + log|D_{L₀}|),

where c₀ is the fixed sum of the coefficient heights of the forms of A, of the law family, and r h(c) + r h(c′).

The Segre height is the sum of the factor heights. Each factor height is at least h(X(·)) of that factor's point, and h(X(P)) ≥ ĥ(P) − c_{E₀} with c_{E₀} explicit. Canonical heights are invariant under the twisting isomorphisms (which multiply x by a constant) and under Galois conjugation, and ĥ([n]P) = n²ĥ(P). Hence

  h(z) ≥ Σ_i n_i²(ĥ(Q₁) + ĥ(Q₂)) − 2r c_{E₀} = 2 Σ_i n_i² ĥ_E(Q) − 2r c_{E₀}.

(If (EF) is read with the affine height of z, that height is at least the projective height, so the inequality still holds.)

So M_r = α(g_r)/2 and M_{r,0} = ½(α(g_r)c₀ + α(g_r + [L₀:ℚ])(1 + log|D_{L₀}|) + 2r c_{E₀}). Both are explicit. ∎

## 4. Theorem B: an explicit five-contact bound with a logarithm, using (EM)

**Theorem B.** Assume (EM). Let D = {d₁, …, d₅} ⊂ P¹(ℚ) be five distinct points and S a finite set of primes. Then there is an explicit C = C(D, S) such that for every a ∈ P¹(ℚ) \ D,

  h(a) ≤ C·(1 + log M_{D,S}(a)).

In particular [S, Lemma 4.1] holds with an explicit constant. Indeed 1 + log M ≤ M ≤ M^{24} for M ≥ 1, and Sun's contact sets T′_L, T′_N are five-point sets of this kind.

*Proof.* Enlarging S only decreases M_{D,S}, so we may assume S ⊇ S_D. Here S_D consists of 2 and the primes dividing the resultant of some pair ℓ_i, ℓ_j, where ℓ_j(u, v) is a primitive integral linear form vanishing at d_j.

If a = ∞ ∉ D, then h(a) = 0. Otherwise write a = u/v with (u, v) coprime integers, v ≠ 0, and x = a. Put

  r_j(x) = ℓ_j(x, 1)·ℓ₅(x, 1) ∈ ℤ[x]   (j = 1, …, 4).

These have degree at most 2. Then ℓ_j(u, v)ℓ₅(u, v) = v²r_j(a), and r_j(a) ≠ 0 because a ∉ D. Let L_a = ℚ(√r₁(a), …, √r₄(a)), of degree 2^e ≤ 16.

*(B1) Ramification.* Let p ∉ S be odd. At most one ℓ_i(u, v) is divisible by p: if p divided two of them it would divide their resultant, since gcd(u, v) = 1. In a multiquadratic field p ramifies if and only if some r_j(a) has odd p-adic valuation. That valuation is v_p(ℓ_j(u, v)) + v_p(ℓ₅(u, v)), so it is odd only if the unique ℓ_i(u, v) divisible by p has odd valuation. Since (u, v) is primitive, v_p(ℓ_i(u, v)) is exactly Sun's normalised depth of a at d_i. Hence p | M_{D,S}(a).

*(B2) Discriminant.* L_a is abelian. By the conductor–discriminant formula, |D_{L_a}| is the product of the conductors of the 2^e − 1 nontrivial quadratic characters of L_a. Each such character belongs to a field ℚ(√m) with m in the group generated by the r_j(a). Its conductor divides 4 times the product of the odd primes p with v_p(m) odd, and these are ramified in L_a. By (B1),

  log|D_{L_a}| ≤ 15·(log 4 + Σ_{p∈S} log p + log M_{D,S}(a)).

*(B3) The curve.* Let Ω = ℚ̄(x)(√r₁, …, √r₄). The classes of r₁, …, r₄ are independent in ℚ̄(x)^×/ℚ̄(x)^{×2}. Indeed, for nonempty J ⊆ {1, …, 4}, ∏_{j∈J} r_j = ∏_{j∈J} ℓ_j(x, 1) · ℓ₅(x, 1)^{|J|}. If d₅ ≠ ∞, the nonconstant ℓ_j(x, 1), j ∈ J, are distinct linear factors, and at most one ℓ_j is constant (at most one d_j = ∞). So the product is a square only if J = {j*} with d_{j*} = ∞, and then ℓ₅^1 is not a square. If d₅ = ∞, the product is a product of distinct linear factors. Either way it is not a square. By Kummer theory [Ω : ℚ̄(x)] = 16 and the 16 products ∏_{j∈J} √r_j are linearly independent.

Ramification of Ω/ℚ̄(x):
- At a finite point outside D, all r_j are units, so it is unramified.
- At a finite d_j (j ≤ 4), r_j has a simple zero and the other r_k are units, so e = 2.
- At a finite d₅, every r_j has a simple zero and the ratios r_j/r_k are units with square roots in the completion, so the local extension is generated by one square root and e = 2.
- At ∞ ∉ D, each r_j has even degree 2 and a square root in ℚ̄((1/x)), so it is unramified.
- At ∞ = d_k with k ≤ 4, only r_k has odd degree, so e = 2. At ∞ = d₅, all r_j have degree 1 and generate the same local quadratic extension, so e = 2.

So exactly the five points of D ramify, each with e = 2 and 8 points above it. Riemann–Hurwitz gives 2g − 2 = 16·(−2) + 5·8 = 8, so g(Ω) = 5.

Put w = √r₁ + √r₂ + √r₃ + √r₄. Its 16 conjugates Σ ε_j√r_j (ε ∈ {±1}⁴) are pairwise distinct, because the √r_j are linearly independent over ℚ̄(x). So w generates Ω. Let

  G(x, W) = ∏_{ε∈{±1}⁴} (W − Σ_j ε_j √r_j(x)).

Each coefficient is invariant under every sign change ε_j ↦ −ε_j, hence a polynomial in the r_j. So G ∈ ℤ[x, W]. It is monic of degree 16 in W, and the coefficient of W^{16−k} has x-degree at most k, so the total degree is at most 16.

G is the minimal polynomial of w over ℚ̄(x), and it is monic, so it is irreducible in ℚ̄[x, W]. Its function field is Ω, of genus 5. Let H_D be the maximum height of its coefficients, an explicit number.

*(B4) Apply (EM).* The point P = (a, Σ_j √r_j(a)) lies in L_a² and satisfies G(P) = 0. Apply (EM) with K = L_a (degree d ≤ 16) and δ = 16. The bound is increasing in d, so

  h(a) ≤ (15·16·16)^{2·10⁹·16}·(1 + H_D + log|D_{L_a}|) + (15·16·16)^{4·10¹⁶·16}.

Inserting (B2) gives the theorem with an explicit C. ∎

*Remark.* Unconditionally, [S] obtains exponent 24 on M through a Shimura curve of discriminant 210 and a Faltings-height bound of von Känel–Kret. Under (EM) the multiquadratic genus-5 cover above gives a logarithmic bound with no moduli spaces involved. We have not checked whether Sun's unconditional constant is effective. That would also require explicit models of his level cover.

## 5. Theorem C and Corollary D: the explicit reduction and an explicit independent equation

**Theorem C.** Assume (EF) and (EM), which are among Alpöge et al.'s announced theorems. For every recursively enumerable A ⊆ ℕ, given a Sun–Xie polynomial for A, there is an explicit many-one reduction A ≤_m HTP₂₇(ℚ), namely a ↦ q(a, β(a)) with β from Proposition 1.1. In particular there is an explicit computable family G_a ∈ ℤ[x₁, …, x₂₇] such that a ∈ K ⇔ G_a has a rational zero, where K is the halting set.

*Proof.* By Theorems A and B, κ₁ and κ₂ are explicit, and κ₃ is explicit by §1, so Proposition 1.1 gives an explicit β. If a ∈ A, q(a, T) is solvable for every T by (S4). If a ∉ A, every certificate has B₀ ≤ β(a), so its root tuple lies in [−β(a), β(a)]⁵ and is excluded by the cutoff T = β(a) ([S, (17.2)]). Hence q(a, β(a)) has no rational zero. That q(a, T) is computable from (a, T) is (S3).

Its explicitness rests on the fixed data of (S2) being explicit. [S, §3.1] makes the cyclic group mE(F) = ℤP explicit through a rank-one descent. The remaining fixed data are integers and finite prime sets defined by finitely many decidable local conditions, so Lemma 2.1 computes them. ∎

**Corollary D.** Assume (EF) and (EM). For every consistent recursively enumerable theory T interpreting Robinson's Q there is an explicit G_T ∈ ℤ[x₁, …, x₂₇] such that:
1. G_T has a rational zero if and only if T is inconsistent; since T is consistent, G_T has none;
2. T does not prove that G_T has no rational zero;
3. if T is Σ⁰₁-sound, T also does not prove that G_T has a rational zero.

*Proof.* Let U = {⟨e, m⟩ : m ∈ W_e}, and let r(a) = q(a, β(a)) be the explicit reduction of Theorem C for U, built from an explicit Sun–Xie polynomial for U ([SX, Prop. 9.3]). Let B_T = {m : T ⊢ "r(⟨m, m⟩) has no rational zero"}. It is r.e., and an index b with W_b = B_T is computable from an axiomatisation of T. Put G_T = r(⟨b, b⟩). Then

  G_T solvable ⇔ ⟨b, b⟩ ∈ U ⇔ b ∈ B_T ⇔ T ⊢ "G_T has no rational zero".

If T is consistent and proved "G_T has no rational zero", then G_T would be solvable. T proves every true Σ⁰₁ sentence, so T would also prove that G_T is solvable, and T would be inconsistent. So T does not prove it, and G_T is unsolvable. This gives (1) for consistent T and (2). If T is inconsistent it proves everything, so G_T is solvable, completing (1). For (3), Σ⁰₁-soundness forbids proving the false Σ⁰₁ sentence "G_T is solvable". ∎

This is the Davis diagonal used in [EX], now with an explicit cutoff. It replaces the eventually-explicit sequence of [EX, Theorem 5.1] by a single explicit equation.

## 6. Theorem E: prime-number inputs do not affect explicitness (ternary Goldbach)

**Theorem E (unconditional).** In [S], the prime-pattern inputs are:
- [S, Theorem 7.1], which supplies 21 simultaneous primes u + c_j w² with Gaussian-generator congruences. Its proof uses Tao–Ziegler's polynomial patterns, Browning–Loughran, Frei–Tinková's Artin-symbol theorem and Browning–Heath-Brown's geometric sieve, together with [S, Proposition 8.1 and Appendix A].
- Its realisations in [S, §§11–13] and Proposition 10.2.

Together with the use of Faltings' theorem in [S, Lemma 5.2], these enter only the completeness proof [S, Proposition 18.1]. The soundness proof, [S, Propositions 17.1 and 18.2], uses only Lemma 2.1, Lemma 3.1, Lemma 4.1, Lemma 6.1, Proposition 14.1, (5.7) and (16.1). None of these involves the distribution of primes.

Consequently, no strengthening of the prime-number inputs changes whether the 27-unknown reduction, or the equation of Corollary D, is explicit. This covers a fully explicit Vinogradov–Helfgott theorem, the Lean theorem of [TG] (proved from RH and GRH for primitive Dirichlet characters), effective prime counts under GRH, and an effective Tao–Ziegler theorem. The source polynomials of [SX] are effective and use no prime-distribution input either.

*Proof.* The first part is by inspection of [S]:
- Right after (5.7), [S] states: "The independence condition of Lemma 5.2 is needed only for completeness."
- §13 opens "We prove the prime-pattern realization for fixed data", and its output is used in the proof of Proposition 18.1 ("Choose the private primes, denominator primes, physical graph and coefficient clearing integer as in Section 13").
- The soundness chain is (S5)–(S6), whose ingredients are those listed.

By Lemma 2.1, inputs used only in completeness cannot affect explicitness. The only constants the construction must dominate are κ₁, κ₂ and κ₃ of §1, and they are height-theoretic. [SX] states that all its cutoffs are effective, and its text invokes no Dirichlet, Siegel or Chebotarev input. ∎

*Remark (shape of the prime input).* Even where explicit prime patterns were needed, an explicit ternary Goldbach theorem would not supply Sun's pattern. [S, Theorem 7.1] asks for k = 21 primes of the form u + c_j w² at a common (u, w). That is a polynomial configuration handled by higher-order Fourier analysis. The circle method of Vinogradov–Helfgott counts one linear equation in three primes, a configuration of complexity one.

What [TG] does give us is a true Π⁰₁ sentence. By [SX], it is equivalent to the unsolvability over ℕ of an explicit 4-unknown polynomial, so that polynomial has no zero in ℕ. This is a statement about a single equation, not an unknown count.

*Unconditional status.* Without (EF), the obstruction to an explicit 27-unknown reduction is κ₁: Von Buhren's additive constant, a Mordell–Lang-type height constant. It may also include κ₂, if the Faltings-height route of [S, Lemma 4.1] turns out not to be effective. Neither involves L-functions. Even the unconditional GRH for Dirichlet L-functions behind [TG] has no bearing on either.

## 7. Comparison

| Regime | Previous best | Here | Status |
|:--|:--|:--|:--|
| Explicit many-one reduction to HTP_n(ℚ), unrestricted degree, unconditional | none at n ≤ 27; reduction exists but not explicit at 27 ([MO]) | unchanged | open |
| Same, using Alpöge et al.'s announced theorems | inherited: n = 27 non-explicit | **n = 27, explicit** (Theorem C) | written proof |
| Explicit ℚ-equation equivalent to ¬Con(T), unconditional | 87 unknowns; 27 only eventually explicit ([EX]) | unchanged | — |
| Same, using Alpöge et al.'s announced theorems | 87 | **27** (Corollary D) | written proof |
| Sun's five-contact bound h(a) ≪ M(a)^{24} | constant of unknown effectivity | explicit constant, and h(a) ≪ 1 + log M(a), under (EM) (Theorem B) | written proof |
| Effect of explicit ternary Goldbach / GRH on these counts | asked | none (Theorem E) | unconditional |

The uniform-degree undecidability rows of the ℤℚ Diophantine Project (47–50; 27–30 in our convention with their retained premises) are a different regime. Theorem C does not bound the degree uniformly in a, because the cutoff exclusions grow with β(a).

## References

- L. Alpöge et al., announced statements, December 2026 (statements-only archive; files EffectiveFaltings.lean, EffectiveMordell.lean). Named inputs; no proofs public.
- J. Von Buhren, *Borne de hauteur semi-effective pour le problème de Mordell–Lang* (as cited in [S]).
- R. von Känel and A. Kret, integral points on coarse Hilbert moduli schemes (as cited in [S]).
- H. Lange and W. Ruppert, *Complete systems of addition laws on abelian varieties*, Invent. Math. 79 (1985).
- J. H. Silverman, *The difference between the Weil height and the canonical height on elliptic curves*, Math. Comp. 55 (1990).
- T. Tao and T. Ziegler, *Polynomial patterns in the primes*, Forum Math. Pi 6 (2018).
- H. A. Helfgott, *The ternary Goldbach problem*, arXiv:1501.05438.
- M. Davis, *Hilbert's tenth problem is unsolvable*, Amer. Math. Monthly 80 (1973).
