# Selmer's cubic over cyclic cubic fields: proofs

Status: written proof, not independently audited.

Throughout C ⊂ P² is Selmer's curve 3x³ + 4y³ + 5z³ = 0, ω a primitive cube root of unity, F = Q(√−3) = Q(ω), N the
norm F → Q. For a binary or ternary form, "cyclic" for a cubic algebra means a cyclic cubic field.

Inputs used as cited:
- (S1) C is everywhere locally soluble and C(Q) = ∅ (Selmer 1951).
- (S2) The Jacobian of ax³ + by³ + cz³ = 0 is E_{abc}: X³ + Y³ + abc·Z³ = 0 (classical; Cassels' survey). For C this is
  E = E_60, and E(Q) = {O} (rank 0, Selmer's tables; torsion of X³ + Y³ = d Z³ is trivial for cube-free d > 2).

## 1. Every cubic point of C is cut by a rational line

**Proposition 1.** Let L be a cubic field and P ∈ C(L) \ C(Q). Then P and its two conjugates over Q are collinear: they are
the intersection of C with a line ℓ defined over Q. Conversely, for every line ℓ over Q the scheme ℓ ∩ C is Spec of a cubic
field (never a split or partially split algebra).

*Proof.* C(Q) = ∅ by (S1), so P has degree exactly 3 and D = P + P′ + P″ is a Q-rational effective divisor of degree 3.
Let H be the hyperplane (line) class, also Q-rational. Then D − H is a Q-rational divisor class of degree 0, i.e. a point of
Pic⁰_C(Q) = E(Q) = {O} by (S2). Hence D ~ H. A plane cubic is projectively normal, so the complete linear system |H| on C is
cut by the lines of P²; the unique line through the support of D is fixed by Galois, hence defined over Q. Conversely ℓ ∩ C
is a Q-rational degree-3 subscheme; a rational point in it would contradict C(Q) = ∅, so it is a single closed point of
degree 3. ∎

So C has a point over a cyclic cubic field iff some rational line ℓ meets C in a point whose residue field is cyclic, iff
the binary cubic obtained by restricting 3x³ + 4y³ + 5z³ to ℓ has square discriminant (it is irreducible by
Proposition 1). Cyclic cubic fields are totally real, so nothing more is needed at the real place.

## 2. The discriminant of a line cut of a diagonal cubic

**Lemma 2.** Let f = αx³ + βy³ + γz³ with αβγ ≠ 0 and let ℓ: ux + vy + wz = 0 with w ≠ 0. Put
A = u³/α, B = v³/β, Γ = w³/γ, and D(A, B, Γ) = A² + B² + Γ² − 2AB − 2BΓ − 2ΓA. The binary cubic
g(x, y) = f(x, y, −(ux + vy)/w) has discriminant

  Δ(g) = −27 α² β² · D(A, B, Γ) / Γ².

*Proof.* Put k = γ/w³, P = ku³, Q = kv³. Then g = (α − P)x³ − 3ku²v·x²y − 3kuv²·xy² + (β − Q)y³. With X = α − P,
Y = β − Q, the discriminant b²c² − 4ac³ − 4b³d − 27a²d² + 18abcd equals
27(3P²Q² + 4PQ²X + 4P²QY + 6PQXY − X²Y²). Now P = αA/Γ, Q = βB/Γ, X = α(Γ − A)/Γ, Y = β(Γ − B)/Γ. Multiplying the bracket
by Γ⁴/(α²β²) gives
3A²B² + 4AB²(Γ − A) + 4A²B(Γ − B) + 6AB(Γ − A)(Γ − B) − (Γ − A)²(Γ − B)²,
which expands to 4ABΓ² − Γ⁴ − (A + B)²Γ² + 2(A + B)Γ³ = −Γ²((A + B − Γ)² − 4AB) = −Γ² D(A, B, Γ). ∎

Check: α = β = γ = 1, ℓ: x + y + z = 0 gives g = −3xy(x + y), Δ = 81, and the formula gives −27·(−3) = 81.

Note D(A, B, Γ) = −(√A + √B + √Γ)(−√A + √B + √Γ)(√A − √B + √Γ)(√A + √B − √Γ) is the classical equation of the dual curve
of a diagonal cubic (tangent lines have coordinates (αx², βy², γz²)); the formula shows the square class of the
discriminant is the class of −3·D(A, B, Γ).

## 3. The K3 surface and its quadric base

**Theorem 3.** C has a point over some cyclic cubic field iff the surface

  X: s² = −3·D(u³/3, v³/4, w³/5)

(a double cover of the plane of lines (u : v : w), branched along the dual sextic of C) has a rational point with s ≠ 0.
X is the pull-back under the cubing map (u : v : w) ↦ (u³/3 : v³/4 : w³/5) of the quadric surface

  Q: s² = 12AB − 3(A + B − Γ)²,

which is rational over Q (it contains (A, B, Γ, s) = (1, 1, 1, 3)).

*Proof.* By Proposition 1 and Lemma 2 (applied in a chart where the relevant coordinate is nonzero; D is symmetric, so all
charts give the same square class), a line gives a cyclic cut iff −3D is a nonzero square. Lines with uvw = 0 never do:
if u = 0, D = (B − Γ)² and −3D ≤ 0. The identity −3D = 12AB − 3(A + B − Γ)² is direct. ∎

## 4. Reduction to a pair of cube conditions in Q(√−3)

**Theorem 4.** C has a point over a cyclic cubic field iff there is η ∈ F \ Q with

  (a) 10·N(η) ∈ Q*³,  and  (b) 36·(N(η) − 1)·N(η − 1) ∈ Q*³.

Given such η, write 10N(η) = m³ and 36(N(η) − 1)N(η − 1) = n³. Then the line

  ℓ_η: (n² / (12·N(η − 1)))·x + y + (m/2)·z = 0

cuts C in a point whose residue field is a cyclic cubic field.

*Proof.* Points of Q with ABΓ ≠ 0 and s ≠ 0. Put T = A + B − Γ and ξ₁ = s + T√−3, ξ₂ = s + (2A − T)√−3 ∈ F. The equation of
Q says N(ξ₁) = 12AB, and Γ = A + B − T gives N(ξ₂) = s² + 3(2A − T)² = 12AΓ. So ξ₁ξ₂ ≠ 0 and we may set η = ξ₂/ξ₁.

(i) η ∉ Q: ξ₂ ξ̄₁ has √−3-coefficient 2s(A − T) = 2s(Γ − B). It vanishes iff s = 0 (excluded) or B = Γ. On X the point
B = Γ means v³/4 = w³/5 up to a common factor, i.e. (w/v)³ = 5/4, impossible over Q. Also η ≠ 1 for the same reason.

(ii) Inversion. ξ₁ and ξ₂ have the same rational part, so Re(ξ₁(η − 1)) = 0 and ξ₁ = λ√−3/(η − 1) with λ ∈ Q*. Writing
δ = η − 1 one computes ξ₂ − ξ̄₁ = √−3·λ(δ + δ̄ + N(δ))/N(δ), and ξ₂ − ξ̄₁ = 2A√−3, so with N := N(η) = 1 + Tr δ + N(δ):

  A = λ(N − 1)/(2N(δ)),  N(ξ₁) = 3λ²/N(δ),  B = N(ξ₁)/(12A) = λ/(2(N − 1)),  Γ = N·B = λN/(2(N − 1)).

Hence (A : B : Γ) = ((N − 1)²/N(η − 1) : 1 : N), and every η ∈ F \ Q with N(η) ≠ 1 arises from a point of Q.

(iii) Lifting to X. A point of Q lifts to X iff (3A : 4B : 5Γ) is proportional to a triple of cubes, i.e. iff
5Γ/(4B) and 3A/(4B) are cubes. 5Γ/(4B) = 5N/4 is a cube iff 10N is. 3A/(4B) = 3(N − 1)²/(4N(δ)); since
3(N − 1)²/(4N(δ)) = 3·(36(N − 1)N(δ))² / (4·1296·N(δ)³) = (36(N − 1)N(δ))² / (1728·N(δ)³), it is a cube iff 36(N − 1)N(δ) is
(a square of a non-cube is a non-cube). With 10N = m³, 36(N − 1)N(δ) = n³ one reads off u : v : w = n²/(12N(δ)) : 1 : m/2.

(iv) N = 1 gives A = 0 and is excluded on both sides ((b) fails). Combining with Theorem 3 proves the equivalence. ∎

**Corollary 5.** The question is equivalent to the existence of a rational point, off an explicit closed set, on the
surface Y ⊂ A⁴ given by 10(a² + 3b²) = m³, 36(a² + 3b² − 1)((a − 1)² + 3b²) = n³, b ≠ 0 (η = a + b√−3). Y is a
(Z/3)²-cover of the (a, b)-plane, branched along the curves N(η) = 0, N(η) = 1, N(η − 1) = 0; it is birational to X.

## 5. A necessary condition on the cut field

**Proposition 6.** If C(K) ≠ ∅ for a cyclic cubic field K, then rank E(K) ≥ 2 (equivalently the L-function of E twisted
by a cubic character of K vanishes at the centre, assuming BSD for that twist; the rank statement itself is unconditional).

*Proof.* Let G = Gal(K/Q) = ⟨σ⟩. By inflation–restriction the kernel of H¹(Q, E) → H¹(K, E) is
H¹(G, E(K)) ≅ E(K)^{N=0}/(1 − σ)E(K), and it contains Selmer's class, so it is nonzero. If E(K) were finite: its 3-part is a
finite 3-group with a G-action, so if nonzero it has nonzero G-fixed points, i.e. E(Q)[3] ≠ 0, contradicting (S2); so E(K) has
order prime to 3 and H¹(G, E(K)) = 0, a contradiction. Hence E(K) is infinite. As E(Q) is finite, E(K) ⊗ Q is a
Q[G]-module with no trivial part, i.e. a vector space over Q[G]/(1 + σ + σ²) ≅ Q(ζ₃), so its Q-dimension is even. ∎

## 6. No local obstruction on X

**Proposition 7.** X(Q_v) contains points with s ≠ 0 for every place v.

*Proof.* C(Q_v) ≠ ∅ (S1) and C(Q_v) is infinite (a smooth genus-one curve with one point over a local field has infinitely
many). A line through two distinct Q_v-points meets C in a third Q_v-point; for a general such pair the three points are
distinct and none lies on a coordinate line, so the cut is split, its discriminant is a nonzero square, and Lemma 2 gives a
Q_v-point of X with s ≠ 0 and uvw ≠ 0. ∎

So the question is genuinely global: a point on X exists iff no Brauer–Manin (or finer) obstruction intervenes on this
K3 surface; we did not compute Br(X).

## 7. Search

We searched by hand several one-parameter subfamilies of Theorem 4:
- N(η) = 25/16 (so N − 1 = 9/16): condition (b) becomes 81(1 + 243t²)(1 + 3t²)² ∈ Q*³ along the conic parametrisation;
  this is a genus-2 curve (triple cover of P¹ totally branched at 4 points).
- η = 10γ³ (so (a) holds automatically): condition 6·(100N(γ)³ − 1)·N(10γ³ − 1) ∈ Q*³.
- The ansatz N(η − 1) = 6(N(η) − 1)²k³ that makes (b) automatic leaves a square condition of degree 6 in k (genus 2 fibres).
No point of small height was found. These are fibrations of X by curves of genus ≥ 2, so they are not expected to carry
points; elliptic fibrations of X with a section, if any, are the natural next step.

## 8. Status

- Propositions 1, 6, 7, Lemma 2, Theorems 3, 4, Corollary 5: proved (Proposition 1 uses (S2) as cited).
- Existence of a point of Selmer's curve over a cyclic cubic field: OPEN.
