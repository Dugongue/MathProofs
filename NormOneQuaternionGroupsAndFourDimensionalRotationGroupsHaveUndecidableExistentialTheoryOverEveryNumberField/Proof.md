# Norm-one quaternion groups and four-dimensional rotation groups have undecidable existential theory over every number field: proofs

Status: written proof, not independently audited.

## 0. Setting and inputs

K is a number field. D is a quaternion division algebra over K with reduced trace Trd (written tr), reduced norm Nrd, pure part V_0 = {x : tr x = 0}, and anisotropic ternary form q := Nrd|_{V_0} with polar form B. For pure x, y: xy + yx = −B(x, y), so tr(xy) = −B(x, y), and x² = −q(x).

G := SL_1(D)(K) = {g ∈ D : Nrd g = 1}. Its centre is G ∩ K = {±1}. For a nonzero pure v, K(v) is a quadratic field (D is a division algebra), and T_v := K(v) ∩ G is its norm-one torus, an infinite abelian group.

The *existential theory with constants* of a group is the set of true sentences ∃x̄ Φ, with Φ a conjunction of equations and inequations between words in the variables and constants from the group. DP is the fragment without inequations.

Inputs.
- **(★)** ℤ is Diophantine in every number field K, so H10(K) is Σ⁰₁-complete (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971; over ℚ, arXiv 2611.16130).
- **(Seg)** AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, §2. In the projective plane Π = ℙ(V_0) ≅ ℙ²(K), represent every line by its pole for the polarity of q, and read "the point [x] lies on the line with pole [p]" as B(x, p) = 0. Hilbert's segment arithmetic on the affine part of the x-axis then gives addition and multiplication of K. It uses explicit constant points, joins and meets, and one non-incidence condition per field variable, namely that the point is not the point at infinity X∞ of the x-axis. Lemma 2.1 there shows that no join or meet degenerates on affine inputs.
- **(Lem)** RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField, Lemma 1.1. For A abelian with A[2] finite and S = SO(q_W)(K), q_W anisotropic ternary, H10(K) ≤_m ∃Th(A × S).
- **(DL)** UnitDilationLawOverEveryNumberField: DP(SL_2(K)) is Σ⁰₁-complete for every number field K.
- **(Ch)** Colliot-Thélène, Sansuc, Swinnerton-Dyer, *Intersections of two quadrics and Châtelet surfaces II*, J. reine angew. Math. 374 (1987), Prop. 9.8(iii). A Châtelet surface X² − aY² = f(u) over a number field (a not a square, f separable of degree 3 or 4) that has a K-point on its smooth proper model is K-unirational, so its K-points are Zariski dense.

## 1. Points of the plane inside G

**Lemma 1.1.** (a) Every g ∈ G ∖ {±1} is g = s + w with w ∈ V_0 ∖ {0}. Its centraliser in D is K(w), so C_G(g) = T_w.
(b) For g, g′ ∈ G ∖ {±1}: gg′ = g′g iff [w] = [w′] in Π.
(c) Every point [v] ∈ Π is represented by the noncentral element γ_v := (1 + v)²/(1 + q(v)) ∈ T_v.

*Proof.* (a) If w = 0 then g = s ∈ K with s² = 1. A noncentral element generates a maximal subfield, which is its own centraliser. (b) gg′ = g′g iff g′ ∈ K(w) iff w′ ∈ Kw. (c) 1 + q(v) = Nrd(1 + v) ≠ 0 because 1 + v ≠ 0 in a division algebra. Nrd γ_v = 1, and its pure part 2v/(1 + q(v)) is nonzero. ∎

So the points of Π are the classes of G ∖ {±1} under commuting. "Is a point" is the inequation pair x ≠ 1, x ≠ −1, and equality of points is the equation xy = yx.

## 2. The orthogonality test

For x, y ∈ G define the existential formula

Perp(x, y) :⟺ ∃ g, h, z ∈ G: gx = xg ∧ hy = yh ∧ g ∉ {±1} ∧ h ∉ {±1} ∧ z(gh)z^{-1} = g h^{-1}.

**Theorem 2.1.** Let x ∈ T_v and y ∈ T_p be noncentral. Then Perp(x, y) holds iff B(v, p) = 0.

*Soundness.* Let g, h, z witness Perp. By Lemma 1.1, g = a + bv and h = c + dp with b, d ≠ 0. Then

gh = ac + ad·p + bc·v + bd·vp, so tr(gh) = 2ac − bd·B(v, p),
g h^{-1} = (a + bv)(c − dp), so tr(g h^{-1}) = 2ac + bd·B(v, p).

Conjugate elements have equal trace, so 2bd·B(v, p) = 0, hence B(v, p) = 0. ∎

*Completeness.* Suppose B(v, p) = 0. Put Q = q(v) and Q′ = q(p). Then v and p anticommute (§0), so conjugation by v fixes T_v and inverts every element of T_p: v(c + dp)v^{-1} = c − dp. Note that −Q and −Q′ are not squares, since K(v) and K(p) are fields.

We look for noncentral g ∈ T_v, h ∈ T_p and a conjugator z ∈ G. The elements of D^× carrying gh to gh^{-1} are exactly v·K(gh)^×. If gh is noncentral, Nrd(v·ζ) = Q·N(ζ) for ζ ∈ K(gh)^×. So a conjugator of norm one exists iff Q ∈ N_{K(gh)/K}(K(gh)^×). (If Q = N(ζ_0), take z = v ζ_0^{-1}.)

*Case Q ∈ K^{×2}.* Q is a norm from every quadratic extension, so any noncentral g ∈ T_v and h ∈ T_p work. gh is noncentral: otherwise h = ±g^{-1} ∈ T_v ∩ T_p = {±1}, since [v] ≠ [p] (B(v, v) = 2Q ≠ 0).

*Case Q ∉ K^{×2}.* Fix t ∈ K^×. Put a = (1 − Qt²)/(1 + Qt²) and b = 2t/(1 + Qt²). Then a² + Qb² = 1, b ≠ 0, and a ∉ {0, ±1} (a = 0 would force Q = t^{-2}). Let g = a + bv ∈ T_v. For u ∈ K put

c(u) = (1 − Q′u²)/(1 + Q′u²), d(u) = 2u/(1 + Q′u²), h_u = c(u) + d(u)p ∈ T_p.

The denominator is nonzero since −Q′ is not a square. For u ≠ 0, h_u is noncentral, and so is x_u := g h_u (as in the first case). Now Nrd x_u = 1 and tr x_u = 2a·c(u). So K(x_u) = K(√(a²c(u)² − 1)), and

a²c(u)² − 1 = f(u)/(1 + Q′u²)², where f(u) = ((a − 1) − (a + 1)Q′u²)·((a + 1) + (1 − a)Q′u²).

Q is a norm from K(√δ) iff δ is a norm from K(√Q): both say that the conic X² − QY² = δZ² has a K-point. So it suffices to find u ∈ K^× with f(u) ∈ N(K(√Q)^×), i.e. a K-point of

S_a : X² − Q Y² = f(u)

with u ∉ {0, ∞}. (Then f(u) ≠ 0 automatically: f(u) = 0 would give tr x_u = ±2, and a norm-one element of a division algebra with trace ±2 is ±1.)

S_a is a Châtelet surface:
- Q is not a square.
- f has degree 4, with leading coefficient (a² − 1)Q′² ≠ 0.
- f is separable. Its roots satisfy u² = (a − 1)/((a + 1)Q′) or u² = (a + 1)/((a − 1)Q′). These are nonzero, and distinct because (a − 1)² ≠ (a + 1)² when a ≠ 0.

S_a has a K-point on the smooth fibre over u = 0. There f(0) = a² − 1 = −Qb² ≠ 0, and (X, Y) = (0, b) is a solution. By (Ch), the K-points of the smooth proper model are Zariski dense. The fibres over u = 0 and u = ∞ and the degenerate fibres form a proper closed subset, so there is a K-point with u ∈ K^× and X² − QY² = f(u) ≠ 0. For that u, Q ∈ N(K(x_u)^×). By the first paragraph a norm-one conjugator z = vζ_0^{-1} exists, and it satisfies z x_u z^{-1} = v g h_u v^{-1} = g h_u^{-1}. ∎

*Remark.* The test is invariant under replacing x, y by any noncentral elements of T_v, T_p, because only their tori enter. It uses the inequations g, h ∉ {±1}. The earlier test, "some norm-one element inverts T_p and centralises T_v", needs Q′ ∈ K^{×2}. The new test replaces it by D^×-conjugacy of gh and gh^{-1}, which trace detects. The spinor-norm obstruction to G-conjugacy is then removed by choosing h on a Châtelet surface.

## 3. The reduction

**Theorem 3.1.** For every number field K and every quaternion division algebra D over K, H10(K) many-one reduces to the existential theory with constants of SL_1(D)(K), uniformly in (K, D) given by structure constants. Hence that theory is Σ⁰₁-complete.

*Proof.* Transcribe (Seg) as follows:
- points and poles are elements of G ∖ {±1};
- equality of points is commuting (Lemma 1.1(b));
- incidence of a point with a line is Perp (Theorem 2.1);
- each constant point or pole [v] of (Seg) is the constant γ_v (Lemma 1.1(c)), computed from the explicit coordinates in (Seg) §2.

A field variable ranges over points x with Perp(x, γ_{λx}), the x-axis condition, and x·γ_{X∞} ≠ γ_{X∞}·x. On the x-axis, "x is not on ℓ∞" is equivalent to "x ≠ X∞", which is this inequation.

Join and meet are the formulas "∃ℓ: Perp(x, ℓ) ∧ Perp(y, ℓ)" and their duals. By (Seg) Lemma 2.1, for affine inputs every join is of two distinct points and every meet is of two distinct lines, so each auxiliary point is determined up to commuting. The formulas Add and Mul of (Seg) therefore define the graphs of + and · on the affine x-axis, which is identified with K by s ↦ (s : 0 : 1). A ring constant s becomes γ of the pure quaternion s f_1 + f_3. The resulting map from polynomial systems to existential sentences is computable, and a system has a solution in K iff its sentence holds in G. The theory is Σ⁰₁ because G is a computable group. ∎

**Corollary 3.2 (PSL_1(D), spinor kernels).** The existential theory with constants of PSL_1(D)(K) := G/{±1} is Σ⁰₁-complete. This group is the image of SL_1(D)(K) in PD^× ≅ SO(q)(K), i.e. the kernel Ω(q) of the spinor norm on SO(q)(K), for every anisotropic ternary q over K.

*Proof.* Write [g] for the class of g. Two lifts may anticommute (gg′ = −g′g), which happens only when both have trace 0. Represent points by classes [x] with [x]² ≠ 1, i.e. x² ≠ ±1, i.e. tr x ≠ 0 and x ≠ ±1. For such classes, [x][y] = [y][x] iff xy = yx: anticommuting would force tr x = 0.

In Perp, require in addition [g]² ≠ 1 and [h]² ≠ 1, so tr g ≠ 0 and tr h ≠ 0, i.e. a, c ≠ 0. An equation in the quotient means z(gh)z^{-1} = ±gh^{-1}. The minus sign would give tr(gh) = −tr(gh^{-1}), i.e. 4ac = 0, which is excluded. So soundness holds as before. Constant points are represented by γ_v, or by (1 + 2v)²/(1 + 4q(v)) when q(v) = 1, so that the trace is nonzero. In the completeness proof a ≠ 0 already, and only finitely many u give c(u) = 0. Spinor-norm kernel: Nrd(D^×)/K^{×2} is the spinor norm of PD^× ≅ SO(q)(K), and its kernel is the image of the norm-one group. ∎

## 4. Four-dimensional forms

**Theorem 4.1.** Let q be a nondegenerate quadratic form of dimension 4 over a number field K.
(a) If disc q is a square, the existential theory with constants of SO(q)(K) is Σ⁰₁-complete, whether q is isotropic or anisotropic.
(b) If q is anisotropic, of any discriminant, the existential theory with constants of O(q)(K) is Σ⁰₁-complete.

*Proof.* (a) With square discriminant, q is similar to the reduced norm of a quaternion algebra B over K, which is a division algebra iff q is anisotropic. Then

SO(q)(K) = {(a, b) ∈ B^× × B^× : Nrd a = Nrd b}/K^×, acting by x ↦ a x b^{-1}

(standard; e.g. Knus–Merkurjev–Rost–Tignol, *The Book of Involutions*, §15, or Voight, *Quaternion Algebras*, Ch. 4). Put L = {(a, 1) : Nrd a = 1} and R = {(1, b) : Nrd b = 1}. Both are isomorphic to SL_1(B)(K), since (1, b) ~ (1, b′) forces b = b′.

Let (a′, b′) commute with every (1, c), c ∈ SL_1(B). Then (a′, b′c) = μ(a′, c b′) with μ ∈ K^×, so μ = 1 and b′ commutes with SL_1(B). SL_1(B)(K) is Zariski dense in SL_1(B) (connected reductive over an infinite perfect field; Borel, *Linear Algebraic Groups*, 18.3), so it spans B, and b′ ∈ K^×. Hence (a′, b′) ~ (a′/b′, 1) ∈ L. So C(R) = L, and symmetrically C(L) = R.

Choose finitely many c_1, …, c_k ∈ SL_1(B)(K) spanning B, and constants r_i = (1, c_i). Then L = {x : x r_i = r_i x for all i} is defined by equations. Relativising every variable to L gives ∃Th(SL_1(B)(K)) ≤_m ∃Th(SO(q)(K)). If B is a division algebra, use Theorem 3.1. If B ≅ M_2(K), use (DL) for SL_2(K).

(b) Take an anisotropic vector u and W = u^⊥ (anisotropic ternary). The element σ = −r_u (identity on Ku, −1 on W) lies in O(q)(K). Its centraliser preserves both eigenspaces:

C_{O(q)}(σ) = O(Ku) × O(W) = {±1} × {±1_W} × SO(q|_W)(K).

This is A × SO(q|_W)(K) with A = {±1}², so (Lem) gives H10(K) ≤_m ∃Th(O(q)(K)) after relativising to C(σ). ∎

**Corollary 4.2.** For every number field K:
- the existential theory with constants of O(q)(K) is Σ⁰₁-complete for every anisotropic q of dimension ≥ 3 (dimension 3 and ≥ 5 from (Lem) and its package, dimension 4 from Theorem 4.1(b));
- the existential theory with constants of SO(q)(K) is Σ⁰₁-complete for every q of dimension 3 or ≥ 5 (earlier package), and for every q of dimension 4 with square discriminant.

Examples: SO(4)(ℚ) = SO(x_1² + x_2² + x_3² + x_4²)(ℚ) (Hamilton's quaternions, discriminant 1), and SL_1 of every quaternion division algebra over ℚ, including the definite ones whose norm-one group has only finitely many elements of finite order.

## 5. What is still open

1. SO(q)(K) for q anisotropic of dimension 4 with non-square discriminant δ. Here Spin(q) = R_{L/K} SL_1(B′) for a quaternion algebra B′ over L = K(√δ), and no factor is defined over K. Theorem 3.1 applies to SL_1(B′)(L) and, by (★) for L, gives Σ⁰₁-hardness of that group. Whether its image (the spinor kernel) is existentially definable in SO(q)(K) is open.
2. DP without inequations for SL_1(D), D^× and anisotropic SO(q). Theorem 3.1 uses inequations in three places: "x is noncentral", "g, h noncentral" in Perp, and "x ≠ X∞".
3. SL_1(D) for division algebras of degree ≥ 3, and anisotropic unitary groups. The plane geometry is specific to quaternions.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, J. reine angew. Math. 373 (1987), 374 (1987). A. Borel, Linear Algebraic Groups. M.-A. Knus, A. Merkurjev, M. Rost, J.-P. Tignol, The Book of Involutions. J. Voight, Quaternion Algebras (2021). E. Artin, Geometric Algebra. D. Hilbert, Grundlagen der Geometrie. Companion packages: AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField, UnitDilationLawOverEveryNumberField.
