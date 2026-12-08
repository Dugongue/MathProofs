# Proofs

Announced statements: "announced by L. Alpöge and coauthor, December 2026 (alpo.ge/statements_only.tar.gz); full proof not yet public".

Notation as in the README. F ∈ Z[x, w_1..w_k], S_F = {F = 0} ⊂ A^{1+k}, S_F(Z) = {(x, w) ∈ N × Z^k : F(x, w) = 0}, Σ_F = Zariski closure of S_F(Z), L_{F,p} the D-language with witness bound 2^{p(ℓ(x))}.

## 1. The total space is no obstruction (Result 1)

NP = D in the form proved by Yu (and in ShortProofNPEqualsD, Theorem 2 with guard (ii) of §2): for L ∈ NP there is F with x ∈ L ⟺ ∃ w ∈ Z^k F(x, w) = 0 ⟺ ∃ such w of polynomial length. Writing each w_i = a_i − b_i with a_i, b_i ∈ N, we may take the witnesses in N^{2k}; rename this F(x, w) with w ∈ N^k.

Put P(y_0, w) = (y_0 + 1)(1 − F(y_0, w)²) − 1, with y_0, w ranging over N. If F(y_0, w) = 0, then P = y_0 ≥ 0. Otherwise F² ≥ 1 and y_0 + 1 ≥ 1, so P ≤ −1. Hence P(N^{1+k}) ∩ N = {y_0 : ∃ w F(y_0, w) = 0} = L, and x ∈ L has the preimage (x, w) with w short. The family x − P(y) has total space the graph of P, isomorphic to A^{1+k}. Over Z, replace each variable by a sum of four squares (Lagrange); the total space is then the graph of a polynomial on A^{4(1+k)}. ∎

So the total space can always be smooth, rational, simply connected, with κ̄ = −∞. No property of S_F as a whole separates hard families from easy ones. Any criterion must be about the integral points, i.e. about Σ_F.

## 2. The announced Lang–Vojta statement

BombieriLangConjecture.lean, `Arithmetic.Hyperbolic.Log.LangVojtaGenerated`, asserts the following. Take a field k of characteristic 0, finitely generated over Q, and an integral projective variety Y over k (a `Model`, with generic point Y.x). Take homogeneous g_1..g_s of degree d, not all vanishing on Y, and suppose that Y minus {g = 0} is of log general type of dimension n > 0 (`IsLogGeneralType`: n + 1 log pluriforms with independent ratios, regular with logarithmic poles along {g = 0} at every valuation ring). Then there is a homogeneous G not vanishing on Y with the following property: for every finitely generated F ⊇ k and every finite T ⊂ F, the set of points y ∈ Y(F) with G(y) ≠ 0 that are `OffBoundary` at every valuation ring O ⊇ T is finite.

We apply it with k = F = Q, T = ∅, Y the projective closure of an affine variety Z ⊂ A^{1+k}, g = X_0 (the hyperplane at infinity, d = 1).

*Integer points are off the boundary.* The valuation subrings of Q are Q and Z_(q). Write the point as y = (1 : z_1 : … : z_N) with z_j ∈ Z. At O = Z_(q): if b is an index with y_b ≠ 0 and all y_j/y_b ∈ O, then y_b has minimal q-valuation among the coordinates. All coordinates are integers and y_0 = 1, so this minimum is 0 and y_b is a q-adic unit. Hence X_0(y)/y_b = 1/y_b has valuation exactly 1, and in particular ≥ 1, as required. At O = Q the condition is trivial. So every point of Z(Z) is counted.

## 3. Localisation (Result 2)

Let Z be an irreducible component of Σ_F with dim Z ≥ 1. Then S_F(Z) ∩ Z is Zariski dense in Z: otherwise Σ_F would be the closure of a set contained in (the other components) ∪ (a proper closed subset of Z), and Z would not be a component.

*Geometrically irreducible.* If Z_{Q̄} had several components, Galois would permute them transitively and Z(Q) would lie in their common intersection, a proper closed subset.

*Not of log general type.* Otherwise §2 gives G ≠ 0 on Z with only finitely many integer points of Z off {G = 0}. Then S_F(Z) ∩ Z ⊂ {G = 0} ∪ (finite set), a proper closed subset, contradicting density. ∎

## 4. Curves give P (Result 3)

Assume dim Σ_F ≤ 1. Its components are finitely many points and finitely many geometrically irreducible curves Z, each with infinitely many integer points.

*Finite table.* Let E_F ⊂ N be the finite set of x-values of: the isolated points of Σ_F; the singular (non-normal) points of the curve components; the intersection points of two components; and the curve components on which x is constant ("vertical"; each contributes one x-value). For x ∈ E_F, membership in L_{F,p} is a fixed bit, stored in a table. For x ∉ E_F, every witness w of x lies at a normal point of a non-vertical curve component Z. Moreover x has at most deg_x-many preimages on Z (x is a non-constant function on Z). We enumerate them.

*Siegel.* Let Z̄ be the smooth projective model of Z and n the number of geometric places at infinity. By Siegel's theorem, infinitely many integer points force genus(Z̄) = 0 and n ≤ 2. Since Z has rational points, Z̄ ≅ P¹_Q. Let Z̃ → Z be the normalisation (finite, birational).

*n = 1.* The single place is Galois-stable, hence rational, so Z̃ ≅ A¹ = Spec Q[a]. The coordinates x, w_i are polynomials X(a), W_i(a) ∈ Q[a]. Since Z̃ → Z is finite, a is integral over Q[x, w]. Fix M ∈ N such that Ma satisfies a monic equation over Z[x, w]. At an integer point of Z (normal, so with a unique rational preimage), Ma is a rational root of a monic integer polynomial, hence an integer. *Algorithm:* compute the rational roots a of X(a) − x. This is a polynomial of fixed degree whose coefficients have O(ℓ(x)) bits, so it takes polynomial time (rational root finding, or factoring over Q). Keep those with Ma ∈ Z, compute w = W(a), and test integrality, F(x, w) = 0 and the box |w_i| < 2^{p(ℓ(x))}.

*n = 2.* The two places form a Galois-stable pair. Choosing a coordinate t on Z̄ ≅ P¹ with the places at the roots of q(t) = t² − D (D ∈ Q^×; a square if the places are rational), Z̃ ≅ P¹ \ {q = 0}. This is isomorphic to the affine conic T_D: a² − Db² = 1, by the parametrisation of T_D from (1, 0), which sends the points at infinity a = ±√D·b of T_D to the roots of q. Let E = Q[√D] (Q × Q if D is a square) and u = a + b√D, so N(u) = uū = 1. As before, fix M with Ma, Mb ∈ Z at every integer point of Z. Then Mu and Mū lie in O_E.

For a prime 𝔓 of O_E above q: if 𝔓 = 𝔓̄ (q inert or ramified), then 2v_𝔓(u) = v_𝔓(N u) = 0. If q splits, v_𝔓(u) + v_{𝔓̄}(u) = 0 and both are ≥ −v_q(M), so |v_𝔓(u)| ≤ v_q(M), and v_𝔓(u) = 0 for q ∤ M. So the valuation vector of u takes finitely many values. Fix representatives η ∈ H (a finite set) for the values attained. Then u ∈ ⋃_{η∈H} η·U¹, where U¹ is the group of norm-one units of O_E.
- If D is a square or E is imaginary, U¹ is finite and Z would have finitely many integer points, which is excluded.
- So E is real quadratic, and U¹ = ±ε^Z for a fixed unit ε.

Now a = (u + u⁻¹)/2 and b = (u − u⁻¹)/(2√D), so x = X(u) and w_i = W_i(u) with X, W_i ∈ E[u, u⁻¹], X non-constant.

*Algorithm.* Find the roots in E of u^e(X(u) − x) (degree ≤ 2e, coefficients of O(ℓ(x)) bits) by factoring over the fixed field E, in polynomial time (A. K. Lenstra). Each root has logarithmic height O(ℓ(x)). For each root u and each η ∈ H, the test whether ±u/η ∈ ε^Z goes as follows. Compute log|u/η| / log ε to accuracy 1/4 by interval arithmetic with O(ℓ(x)) bits, let m be the nearest integer (|m| = O(ℓ(x))), and test ±u/η = ε^m exactly. Here ε^m has O(|m|·h(ε)) bits. For the surviving u, compute w = W(u) and test integrality, F(x, w) = 0 and the box.

All candidate witnesses of x ∉ E_F are found, so the algorithm decides L_{F,p} in polynomial time. ∎

*Corollary.* If every irreducible closed subvariety of S_F of dimension ≥ 2 is of log general type, then every component of Σ_F of dimension ≥ 2 would contradict Result 2. So dim Σ_F ≤ 1 and L_{F,p} ∈ P.

## 5. Where hardness lives (Result 4)

L_{F,p} = ⋃_Z L_{Z,p} ∪ (table), where Z runs over the components of Σ_F and L_{Z,p} is the set of x having a witness on Z. If every component of dimension ≥ 2 had L_{Z,p} ∈ P, then, together with §4 for the curve and point components, L_{F,p} would be a finite union of P-languages. So some Z of dimension ≥ 2 has L_{Z,p} ∉ P. That Z is non-vertical, since vertical components give one x-value. By Result 2 it is geometrically irreducible, has dense integral points and is not of log general type. ∎

## 6. Surfaces (Result 5)

Let Z be as in Result 4 with dim Z = 2 and smooth affine part. Not of log general type means κ̄(Z) ≤ 1.
- κ̄(Z) = 1: by Kawamata's structure theorem for open surfaces, Z carries a fibration over a curve whose general fibre has κ̄ = 0, i.e. is G_m or an elliptic curve. An affine variety contains no complete curve, so the fibres are G_m.
- κ̄(Z) = −∞: by Miyanishi–Sugie and Fujita, a smooth affine surface with κ̄ = −∞ contains a cylinder U × A¹.
- κ̄(Z) = 0: Fujita's classification of open surfaces with κ̄ = 0. Examples with dense integral points: G_m² (over rings with units of rank ≥ 1; over Z it has finitely many points), the Markoff-type surfaces x² + y² + z² − xyz = c, and x³ + y³ + z³ = c when the latter has dense integer points. For the cubic: its closure is a cubic surface with boundary a plane cubic E, K + E ∼ −H + H = 0.

Only the fibre types are claimed, not a classification of which of these carry hardness. ∎

## 7. The NP-hardness mechanisms (Result 6)

*Manders–Adleman.* {(α, β, γ, y₁, y₂) : αy₁² + βy₂ = γ}: over the parameter point (α, β, γ) with β ≠ 0, the fibre is {y₂ = (γ − αy₁²)/β} ≅ A¹, a parabola. The integral points on it are the y₁ in prescribed residue classes modulo β. These are the A¹-fibred loci (κ̄ = −∞).

*NP = D, powers.* X = {(C, s, t) : s² − Cst + t² = 1}. Over the C-line the fibre is a conic whose points at infinity have s/t equal to the roots of λ² − Cλ + 1, i.e. conjugate over Q(√(C² − 4)). For C ≠ ±2 the fibre is P¹ minus two points ≅ G_m over Q̄. Easy addition (Iitaka) gives κ̄(X) ≤ κ̄(G_m) + 1 = 1.

*Density.* For each integer C ≥ 3 the fibre contains the infinitely many integer points (u_j, u_{j+1}) of the Pell recursion. A finite union of curves meets all but finitely many fibres in finitely many points, so the integral points are dense. So the power gadget lives on a G_m-fibred surface of κ̄ ≤ 1 with dense integral points, exactly the type allowed by Result 5. ∎

## 8. Uniformity (Result 7)

The algorithm of §4 uses the finite data (E_F with its table, the curves Z, M, H, ε). These exist, but Result 3 does not compute them from F: `LangVojtaGenerated` is qualitative. Computing them needs effective heights, as in BombieriLangHeights.lean, used in PointsOffSpecialSubvarietiesDecidable. Membership in P is a statement about existence of an algorithm for one fixed language, so the qualitative statement suffices.

## Self-check (adversarial)

- *x ≥ 0 vs x ∈ Z.* S_F(Z) uses x ∈ N, which only shrinks the point set, so Result 2 still applies to its closure.
- *Witnesses in a box.* The box condition is checked on each candidate, and candidates are all integer points above x, so the bound p plays no role in the argument.
- *Non-normal points.* Handled by the table: finitely many points, hence finitely many x-values.
- *Weakest step.* Result 1's reliance on soundness over Z, flagged in the README. In Result 3 the only external inputs are `LangVojtaGenerated` (qualitative), Siegel, and factoring over a fixed number field.
