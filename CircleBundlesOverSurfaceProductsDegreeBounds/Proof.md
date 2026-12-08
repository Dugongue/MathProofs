# Circle bundles over products of hyperbolic surfaces: degree bounds by a transfer argument

Written proof, not independently audited. Informal mathematics; no computation is used.

Labels: PROVED (written here), QUOTED (cited, used as stated), OPEN.

Manifolds are closed, oriented, connected. D(M, N) is the set of degrees of maps M → N. For a circle bundle
p : N → B we write e ∈ H²(B; Z) for its Euler class. ||·|| is simplicial volume.

## 0. Question and what is known

Earlier packages (CircleBundlesOverSurfaceTimesTorusDegreeClassification, MixedEulerClassCircleBundlesDegreeDichotomy)
classified degree finiteness for circle bundles over Σ × T^{2k} and left open the bases Σ₁ × Σ₂ × T^{2k}, including
k = 0 (base Σ₁ × Σ₂, Euler class with a mixed part in H¹(Σ₁) ⊗ H¹(Σ₂)). There the slicing lemma behind the
Seifert-volume argument fails because the base 2-form no longer squares to zero.

Known (QUOTED, C. Neofytidis, H. Sun, Y. Tian, S. Wang, Z. Wang, *Maps between circle bundles: fiber-preserving,
finiteness and realization of mapping degree sets*, arXiv:2505.16285):
- (Thm 1.1) a nonzero-degree map between circle bundles over closed oriented aspherical n-manifolds is homotopic to a
  fibre-preserving map, when the target base has SCF fundamental group ("each finite-index subgroup has trivial
  centre"); direct products of non-elementary hyperbolic groups are SCF, so Σ₁ × Σ₂ qualifies;
- (Thm 1.6 with Rem. 1.7) if the base B is aspherical, π₁B is SCF, D(B, B) is finite and e is not torsion, then
  D(N, N) ⊆ {0, ±1};
- (Thm 1.4, Prop. 4.2) finiteness of D(N′, N) for circle-bundle sources over aspherical bases when the target base is
  hyperbolic (via finiteness of the set of pulled-back Euler classes).

For B = Σ₁ × Σ₂ (any Euler class, mixed part allowed): D(B, B) ⊆ {0, ±1} because ||B|| > 0 (Gromov), so the quoted
Thm 1.6 already gives **D(N, N) ⊆ {0, ±1} whenever e is not torsion**. We record this as known. The new points below
are a transfer argument that gives finiteness of D(N′, N) for all circle-bundle sources without any finiteness of
pulled-back classes (so it covers Σ₁ × Σ₂, whose mapping class group acts with infinite orbits on H²), and a lemma
reducing the arbitrary-source problem to a function of the base map.

## 1. Finiteness for circle-bundle sources

**Theorem 1. PROVED** (using QUOTED Thm 1.1 of arXiv:2505.16285 and Gromov's degree inequality). Let B be a closed
oriented aspherical n-manifold with SCF fundamental group and ||B|| > 0, and N → B a circle bundle with Euler class e
not torsion. Let div(e) ≥ 1 be the divisibility of the image of e in H²(B; Z)/torsion. Then for every circle bundle
N′ over a closed oriented aspherical n-manifold B′ (any Euler class e′),

  D(N′, N) ⊆ [−div(e)·R², div(e)·R²],  R := ||B′|| / ||B||.

In particular D(N′, N) is finite, and D(N, N) ⊆ {0, ±1} is recovered with R = 1 only up to the factor div(e) (the
quoted eigenvalue argument is sharper for self-maps).

*Proof.* Let f : N′ → N have degree d ≠ 0. By the quoted Theorem 1.1, f is homotopic to a fibre-preserving map,
covering a map h : B′ → B and of degree κ on fibres. Then

 (i) d = κ · deg h (the fundamental class of a circle bundle is the fibre class times the base class; standard), so
 κ ≠ 0 and deg h ≠ 0;
 (ii) h*e = κ e′ (a bundle map of fibre degree κ ≠ 0 identifies h*N with the quotient N′/μ_κ, whose Euler class is
 κe′; standard);
 (iii) |deg h| ≤ ||B′|| / ||B|| = R (Gromov: ||B′|| ≥ |deg h| · ||B||).

Let h_! : H²(B′; Z) → H²(B; Z) be the transfer PD_B ∘ h_* ∘ PD_{B′}. The projection formula h_!(h*x ∪ y) = x ∪ h_!(y)
with y = 1 gives h_!(h*x) = (deg h) x. Apply it to x = e and use (ii):

  (deg h) · e = h_!(h*e) = κ · h_!(e′).

Pass to the free module H²(B; Z)/torsion and write e = div(e)·e₀ with e₀ primitive. Extend e₀ to a basis; the
e₀-coordinate of the identity reads (deg h)·div(e) = κ · c with c ∈ Z. So κ divides (deg h)·div(e) and
|κ| ≤ |deg h|·div(e). Hence |d| = |κ|·|deg h| ≤ div(e)·(deg h)² ≤ div(e)·R². □

**Corollary 2. PROVED.** For a circle bundle N over Σ₁ × Σ₂ (hyperbolic surfaces) with non-torsion Euler class,
with or without mixed part, D(N′, N) is finite for every circle bundle N′ over a closed oriented aspherical 4-manifold.
The same holds over any product of closed hyperbolic manifolds, and over any closed aspherical base with SCF
fundamental group and positive simplicial volume.

*Proof.* π₁(Σ₁ × Σ₂) is SCF (quoted Remark 1.2(2) of arXiv:2505.16285); ||Σ₁ × Σ₂|| ≥ ||Σ₁||·||Σ₂|| > 0 (Gromov). □

Remark. The hyperbolicity assumption of the quoted finiteness theorem enters only through the finiteness of the set
of classes h*e over nonzero-degree h. The transfer identity bounds the fibre degree directly, so that input is not
needed.

## 2. Arbitrary sources: the degree is a function of the base map

**Lemma 3. PROVED.** Let N → B be a circle bundle over a closed oriented n-manifold with e not torsion, M a closed
oriented (n+1)-manifold, g : M → B a map. Then g lifts to N iff g*e = 0 in H²(M; Z), and all lifts of g have the
same degree d(g). Consequently D(M, N) = {d(g) : g : M → B with g*e = 0}.

*Proof.* Lifts of g are sections of g*N, which has a section iff its Euler class g*e vanishes. Fix a trivialisation
g*N ≅ M × S¹ and the bundle map F : M × S¹ → N over g. Sections are s_σ = (id, σ), σ : M → S¹, and every lift is
F ∘ s_σ. Write F*[N]* = α × 1 + β × [S¹]* in H^{n+1}(M × S¹) (Künneth), with β = π_!(F*[N]*) = ±g*(p_![N]*) =
±g*[B]*, by naturality of integration over the fibre. Then

  deg(F ∘ s_σ) = ⟨α, [M]⟩ ± ⟨g*[B]* ∪ σ*[S¹]*, [M]⟩.

Since e is not torsion, Poincaré duality on B gives w ∈ H^{n−2}(B; Q) with e ∪ w = [B]* (rationally). If g*e = 0
then g*[B]* = g*e ∪ g*w = 0 in H^n(M; Q), so the second term vanishes and the degree does not depend on σ. □

So finiteness of D(M, N) for all M is equivalent to boundedness of the base-map function g ↦ d(g) on liftable maps,
for each M. For n = 2 (base a hyperbolic surface) this function is the one bounded by the Seifert volume
(Brooks–Goldman); for B = Σ₁ × Σ₂ we have no bound.

## 3. Consequences for the degree set Z_{≤1}

By Lemma 4 of CircleBundlesOverSurfaceTimesTorusDegreeClassification, D(M, N) = Z_{≤1} forces D(N, N) ⊆ {0, 1}.
Over Σ × T^{2k} no circle bundle survives that test (all have large self-maps or finite degree sets). Over Σ₁ × Σ₂
every bundle with non-torsion e has D(N, N) ⊆ {0, ±1} (quoted), so **the chiral ones pass the self-map test**, and by
Theorem 1 a source M with D(M, N) = Z_{≤1} cannot be a circle bundle over an aspherical 4-manifold. **OPEN**: whether
D(M, N) is finite for every M (Lemma 3 reduces this to the base-map function d), and whether chiral examples exist
with mixed Euler class (with e = aσ₁ + bσ₂, ab ≠ 0, the map r₁ × r₂ of two orientation-reversing surface
involutions gives a self-map of degree −1, so such bundles are not chiral).

*Proof of the last claim.* h = r₁ × r₂ has degree +1 and h*e = −e (each σ_i changes sign). So h*N is N with the
fibre orientation reversed, and the bundle map N → N over h reversing fibres has degree (−1)(+1) = −1. □

## 4. Not covered

- Bases Σ₁ × Σ₂ × T^{2k}, k ≥ 1: π₁ has centre Z^{2k}, not SCF; fibre preservation fails in general and the
  shear-and-scale self-maps of the earlier package appear. Finiteness outside its Theorem 1 stays **OPEN**.
- Arbitrary (non-bundle) sources over Σ₁ × Σ₂: **OPEN** (Lemma 3 is the reduction).

## 5. Sources

- C. Neofytidis, H. Sun, Y. Tian, S. Wang, Z. Wang, arXiv:2505.16285 (Theorems 1.1, 1.4, 1.6, Remarks 1.2, 1.7,
  Proposition 4.2), read in its html version. QUOTED.
- C. Neofytidis, On a problem of Hopf for circle bundles over aspherical manifolds with hyperbolic fundamental groups,
  Algebr. Geom. Topol. 23 (2023), arXiv:1712.03582. Background.
- M. Gromov, Volume and bounded cohomology, Publ. Math. IHÉS 56 (1982): degree inequality; positivity of simplicial
  volume of hyperbolic manifolds and of products. QUOTED.
- R. Brooks, W. Goldman, Volumes in Seifert space, Duke Math. J. 51 (1984). Background.
- Transfer (umkehr) map and projection formula; integration over the fibre; Künneth: standard.
- Prior-art status: the self-degree bound over Σ₁ × Σ₂ is a special case of the quoted Theorem 1.6. We did not find
  the transfer bound of Theorem 1 in the sources read; it is elementary and may be known. No priority claimed.
