# Uniform counts on curve strata of product systems: proofs

## 0. Setting and inputs

H_n (repository packages ThreeProductSystemsStrata, TwoProductSystemsDecidable): an instance is a linear system over Z
in unknowns v ∈ Z^m together with n constraints l_i(v)·l_i'(v) = l_i''(v), i = 1..n, where l_i, l_i', l_i'' are integer
affine forms. H_1, H_2 are decidable, H_3 is open, H_n is undecidable for n ≥ 107 (conditional on a preprint system).
We count solutions over R = Z, Q or a number field K. S denotes the complex solution variety of the instance.

Announced inputs (Alpöge and collaborator, announced December 2026, x.com/__alpoge__/status/2130080183470411888; full
proof not yet public), read from the Lean statement files:
- `UniformMordellCount.Statement` (or `UniformMordellCountSharp.Count`): #C(F) ≤ G(g + [F:Q]) for smooth proper
  geometrically integral curves of genus g ≥ 2 over a number field F; G*(n) = max_{b ≤ n} G(b).
- `UniformBombieriLang.Statement`, parts `Count` and `Lang`, with B(σ) = ack(23, σ + 1). Exact reading: k algebraically
  closed of characteristic 0, t ⊂ k algebraically independent, K ⊂ k of degree ≤ σ over Q(t), X ⊂ k^N with N ≤ σ cut out
  by polynomials of total degree ≤ σ.
  - `Count`: if for every point ξ of X over every extension field the field k(ξ) is of general type (in the Lean
    definition; a point, k(ξ) = k, counts as general type), then #(X ∩ K^N) ≤ B(σ). We call such X *Mordellic*: every
    closed irreducible subvariety of X is of general type.
  - `Lang`: X ∩ K^N is covered by ≤ B(σ) irreducible closed Z ⊂ X, each cut out in weight B(σ), none of which dominates
    (by a map given by polynomials of degree ≤ e, for any e) a positive-dimensional variety of general type.

## 1. Reduction of curve instances to ≤ 3n coordinates

**Lemma 1.1 (PROVED).** Let L ⊂ C^m be the affine solution space of the linear part and φ: L → C^{3n},
v ↦ (l_i(v), l_i'(v), l_i''(v))_i. Let Y = φ(L) ∩ {y_{3i−2} y_{3i−1} = y_{3i} for all i}. Then S = φ^{-1}(Y) ∩ L, and:
(a) if ker(dφ) ≠ 0, every nonempty fibre of S → Y is a positive-dimensional affine space defined over Q, so each
solution in Z^m (or Q^m) lies on a line of solutions with infinitely many integer (rational) points; S contains lines
and is not Mordellic unless empty;
(b) if ker(dφ) = 0, φ: L → φ(L) is an isomorphism of affine spaces defined over Q, S ≅ Y, and integer solutions map
injectively into Y(Q). Y ⊂ A^{3n} is cut out by linear equations and n quadrics; by the refined Bézout inequality the
degrees of the components of Y sum to ≤ 2^n.

*Proof.* The constraints depend on v only through φ(v). (a) If w ∈ ker(dφ) ∩ Q^m (the kernel is defined over Q, so it
has a rational basis), v + Zw consists of solutions. (b) is linear algebra. ∎

So an instance with dim S ≤ 1 and finitely many integer solutions (and at least one) satisfies (b): it is a curve
of degree ≤ 2^n in A^{3n}, whatever m and the size of the coefficients.

## 2. Uniform counts on genus ≥ 2 strata

Put Δ_n = 2^n, γ_n = (Δ_n − 1)(Δ_n − 2)/2.

**Theorem 2.1 (PROVED using the announced UniformMordellCount.Statement).** Let an H_n instance have dim S ≤ 1.
(a) Its solutions in Q^m lying on one-dimensional components of S of geometric genus ≥ 2 number at most
Δ_n·(G*(γ_n + 1) + Δ_n²). The same bound holds for solutions in Z^m.
(b) If it has finitely many rational solutions, it has at most N_n := Δ_n + Δ_n·(Δ_n² + max(16, G*(γ_n + 1)))
rational solutions.
(c) Over a number field K of degree σ: the same with G*(γ_n + σ) and Merel's torsion bound in place of 16.
The bounds depend on n only (and σ), not on the number of unknowns or on the coefficients.

*Proof.* If ker(dφ) ≠ 0 and S has a rational point, S has infinitely many rational points, and (a) concerns the
one-dimensional components, which are then lines (genus 0): nothing to count. Otherwise apply Lemma 1.1(b) and Lemma
2.1 of the repository package BoundedFoldVersusFiniteFoldOnCurveFamilies to Y with Δ = Δ_n (the degree accounting
there uses only the total degree of the components, ≤ 2^n, not the number of variables). ∎

**Corollary 2.2.** As a family of instances (all coefficients as parameters, n fixed, any m), the genus ≥ 2 part of
H_n curve instances is bounded-fold with fold ≤ Δ_n(G*(γ_n + 1) + Δ_n²) over Z and over Q; and over Q all finite curve
instances are N_n-fold.

## 3. Unboundedness below genus 2, over Z (unconditional)

**Proposition 3.1 (PROVED, unconditional).**
(a) Genus 0, H_1: the instances xy = μ have 2·#{divisor pairs} solutions, finite for μ ≠ 0 and unbounded in μ.
(b) Genus 1, H_3: the instances x·x = p, p·x = q, y·y = r, r = q − 2c⁶ (c ≠ 0 fixed in the constants) define
E_c: y² = x³ − 2c⁶, which has finitely many integer points (Siegel) and at least M of them when c = δ_1⋯δ_M is the
product of the denominators of the first M multiples of (3, 5) on Y² = X³ − 2 (rank 1); see
BoundedFoldVersusFiniteFoldOnCurveFamilies, Example 3.3.
(c) Over Q, genus 0 and genus 1 curve instances with finitely many rational solutions are bounded by Δ_n² and 16 + Δ_n²
per component (no announcement needed).
So the bounded counts of Theorem 2.1(a) over Z are exactly the genus ≥ 2 strata.

**Proposition 3.2 (where genus ≥ 2 appears).**
(a) H_4 has explicit genus-2 instances: x·x = p, p·p = q, q·x = r, y·y = s, s = r + k (k ≠ 0) gives y² = x⁵ + k. PROVED.
(b) H_3 already contains curves of genus 5: for general choices the three quadrics l_i l_i' − l_i'' in four effective
unknowns cut out a smooth complete intersection of three quadrics in P⁴ (degree 8, genus 5), whose eight points at
infinity are rational (each point at infinity chooses one vanishing factor in each l_i l_i' = 0). Sketch: smoothness at
infinity is checked from the differentials l_i' dl_i − l_i'' dh at a point with l_i = 0, h = 0, which are independent for
general data; affine smoothness by Bertini on the l_i''. These instances are decided unconditionally by the Runge-type
bound of ThreeProductSystemsStrata (all points at infinity rational and more than one), but that bound grows with the
coefficients; Theorem 2.1 gives ≤ 8·(G*(22) + 64) solutions, independent of the coefficients.

## 4. Mordellic instances and the fibre-dimension-2 frontier over Q

**Theorem 4.1 (PROVED using the announced UniformBombieriLang.Count).** If S is Mordellic (every closed subvariety of
every dimension is of general type) then S has at most ack(23, 3n + 1) rational solutions, and at most
ack(23, max(3n, σ) + 1) solutions with coordinates in any field K of degree ≤ σ over Q or over a purely transcendental
extension Q(t) (e.g. rational-function solutions over Q(t_1, …, t_r)). The bound is independent of m, of dim S and
of the coefficients.

*Proof.* A Mordellic S contains no line, so Lemma 1.1(b) applies (or S is finite): S ≅ Y ⊂ A^{3n}, cut out in degree 2
by ≤ 3n + n polynomials in N = 3n variables. So X = Y satisfies CutOutInWeight σ with σ = max(3n, 2, [K : Q(t)]), and
`Count` applies; the isomorphism φ is defined over Q, so K-solutions correspond to K-points of Y. ∎

**Theorem 4.2 (PROVED using the announced UniformBombieriLang.Lang, Mazur/Merel).** Let P be a family (integer
parameters, m unknowns, degree ≤ d) whose complex fibres have dimension ≤ 2 and whose 2-dimensional fibre components are
all of general type. Over Q: P is finite-fold iff it is bounded-fold iff fold_Q(P) ≤ N₂(d, m), an explicit computable
bound; this property is Π₁-complete.

*Proof.* Embed V_a in A^m; σ = max(m, d) bounds the weight. By `Lang`, V_a(Q) is covered by ≤ B = B(σ) irreducible
Z ⊂ V_a of weight ≤ B, none dominating a positive-dimensional general type variety. A 2-dimensional Z would be a
component of V_a, of general type by hypothesis, and dominates itself (the identity, given by the coordinates), so all
Z have dimension ≤ 1. Zero-dimensional Z are single points. A one-dimensional Z is a curve which does not dominate a
curve of genus ≥ 2, so its normalisation has genus ≤ 1; it has degree ≤ B^m (Bézout). If V_a(Q) is finite then Z(Q) is
finite and Lemma 2.1 of BoundedFoldVersusFiniteFoldOnCurveFamilies (genus 0, 1 rows: no announcement) bounds it by
B^{2m} + 16. So N₂ = B·(B^{2m} + 16) + B works. Π₁: as in that package (Theorem 2.2), "fold = ∞" ⟺ some fibre has
> N₂ points; the curve gadget there gives hardness. ∎

**Frontier (OPEN).** The method stops exactly at fibres with a 2-dimensional component not of general type and with
finitely many rational points: abelian surfaces of rank 0 (bounded by uniform torsion; the repository package
AnnouncedHeightLowerBoundsTorsionAndRanks derives uniform torsion for all abelian varieties from the announced
HeightGap, so these are bounded too), K3 and Enriques surfaces, del Pezzo surfaces of degree 1 and 2 (Zariski density of
rational points unknown in general), elliptic surfaces. For these no uniform bound on finite point sets is known or
announced.

## 5. Consistency with the repository's thresholds

All undecidability results for H_n (n ≥ 99 / 107 / 214) use universal systems whose fibres over the parameters have
large dimension and contain lines and log-special subvarieties (Lemma 1.1(a) applies whenever unknowns enter only
linearly). Theorems 2.1 and 4.1 concern dim S ≤ 1 or Mordellic S, which contain no lines; the counts there cannot
interact with the universal constructions. No conflict.

## 6. Self-check

- Uniformity: Lemma 1.1 is what makes the bounds independent of m; it needs the constraints to see v only through φ.
- Integral vs rational: Theorem 2.1(a) bounds integral solutions by rational ones on the same components.
- `Count` in UniformBombieriLang requires general type for every point of X over every extension; this is the
  Mordellic condition (all closed subvarieties of general type), not merely "X of general type".
- Weakest step: Proposition 3.2(b) (genericity of smoothness for the genus-5 complete intersections) is a sketch; the
  explicit genus-2 instances of 3.2(a) do not depend on it. In Theorem 4.2, the reading of "does not dominate a
  general-type variety" for curves as "genus ≤ 1".
