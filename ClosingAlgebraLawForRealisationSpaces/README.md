# Closing-algebra law for realisation spaces

**Status: informal, not independently audited.** Theorem A (universality from forceable atoms), Theorems T0–T3 (tame classes) and the two predicted cases P1, P2 are proved here in full informal detail. The general dichotomy (Conjecture D) is a conjecture; every instance in the table is a previously published package and is cited by name and commit.

## 0. The law in one paragraph

Every geometric decision problem of the programme ("is this configuration / matroid / scheme of lines / Hodge class / tensor / incidence program realisable over k?") has a computable *realisation space* X_π over Z, and its decision problem over a field k is "X_π(k) ≠ ∅". The realisation spaces of a calculus are built from free steps (rational, always populated over infinite fields) and *closing conditions*. Call a polynomial system *forceable* if some program has realisation space (rational cell) × V(system). The law: **the decision status of a calculus is the status of the existential theory of k restricted to the closure, under gluing, of its forceable atoms.** If both atoms x + y = z and xy = z (and 1) are forceable, the calculus is universal and its realisation problem is ≡_m Th_∃⁰(k), the existential theory of k with constants from the prime ring, for every infinite field k at once. If only the additive atom is forceable, realisation spaces are linear (Smith normal form). If only the multiplicative atom is, they are toric or polyhedral (NP). If nothing is forceable, they are rational cells (field-free, AC⁰). If gluing depth is bounded, a parameter-free calculus becomes decidable slice by slice, while a parametric one leaves bounded-dimension arithmetic cores. Undecidability therefore has two independent ingredients: a **geometric** one (both ring atoms forceable with unbounded gluing) and an **arithmetic** one (Th_∃⁰(k) undecidable). Neither alone suffices.

## 1. Setting

Fix Λ = Z. A *realisation calculus* 𝒞 is a computable map π ↦ X_π from finite programs to finite-type Λ-schemes, together with *coordinate maps* c: X_π → A¹ attached to designated objects of π.

- A *rational cell* is a Λ-scheme U admitting a tower U = T_n → T_{n−1} → … → T_0 = Spec Λ in which each step is an open subscheme of an affine bundle, and with U(k) ≠ ∅ for every infinite field k (fibrewise density: the open conditions are nonzero modulo every prime).
- 𝒞 is *gluing-closed* if for programs π, π′ with coordinate objects c, c′ there is a program π ∗ π′ with X_{π∗π′} ≅ X_π ×_{A¹} X_{π′} (fibre product over the two coordinates). In incidence geometry this is building two gadgets on one coordinate line with a shared projective frame and identifying the points that carry the value.
- A finite system G ⊆ Z[t_1, …, t_r] is *forceable* in 𝒞 if there is a computable program π_G with coordinates c_1..c_r such that X_{π_G} ≅ U × V(G) over Λ, with U a rational cell and (c_1..c_r) the projection to V(G). The set of forceable systems is the *closing algebra* 𝔄(𝒞).
- Atoms: Σ = {t_1 + t_2 − t_3}, Π = {t_1 t_2 − t_3}, 𝟙 = {t_1 − 1}.
- Real_𝒞(k) = {π : X_π(k) ≠ ∅}. Th_∃⁰(k) = the set of existential sentences over (k; +, ·, 0, 1) true in k (for k ⊇ Q this is H10 of k with integer coefficients).

Since X_π is computable and of finite type, "X_π(k) ≠ ∅" is an existential sentence (cover by affine charts, take a disjunction). So **Real_𝒞(k) ≤_m Th_∃⁰(k) always.** The law is about when the converse holds and what happens when it does not.

## 2. Theorem A (universality from the two ring atoms)

**Theorem A.** Let 𝒞 be gluing-closed with Σ, Π, 𝟙 ∈ 𝔄(𝒞). Then every finite system F over Z is forceable, computably in F. Consequently Real_𝒞(k) ≡_m Th_∃⁰(k) for every infinite field k, by one reduction that does not depend on k.

*Proof.* Rewrite F as an atomic system A_F: introduce one variable for each subterm, so that A_F consists of equations x_i + x_j = x_l, x_i x_j = x_l, x_i = 1, and V(A_F) ≅ V(F) because every auxiliary variable is a polynomial in the original ones. Constants are produced from 1 (n = 1 + … + 1; 0 from x + x = x; −n from x + n = 0). Take one gadget π_a per atom a, with X_{π_a} ≅ U_a × V(a), and glue along shared variables. The fibre product of the U_a × V(a) over the shared coordinate lines is (∏_a U_a) × V(A_F), because the U_a factors do not touch the coordinates. ∏ U_a is a rational cell, so it has k-points for every infinite k, and X_{π_F}(k) ≠ ∅ ⟺ V(F)(k) ≠ ∅. Together with Real ≤_m Th_∃⁰ from §1 this gives the equivalence. ∎

The hard work in every geometric instance is establishing the hypothesis: building gadgets whose realisation spaces are *exactly* U × V(atom), with every degenerate realisation excluded. That is what the von Staudt constructions of the concurrence packages do. Theorem A records that, once this is done for three atoms, nothing else is needed.

**Corollary A′ (two axes).** For a universal calculus, Real_𝒞(k) is decidable ⟺ Th_∃⁰(k) is decidable. So the *same* calculus has no wall over algebraically closed fields, real closed fields, Q_p, F_q((t)), Q^tr, and is undecidable over Z-type situations (Q under the Z-Diophantine-in-Q input, number fields, Q^ab), exactly as recorded field by field in RelativeConcurrenceWallEveryField (`133cec5`).

## 3. Tame classes (what happens when an atom is missing)

**T0 (nothing forceable: rational type).** If every X_π is a rational cell or empty, and emptiness is decided by the open conditions alone, then Real_𝒞(k) is decidable uniformly over all infinite fields, by testing whether a fixed integer polynomial vanishes identically. The answer depends at most on the characteristic. *Proof:* a nonempty open subset of affine space over an infinite field has points; emptiness is identical vanishing of the product of the open conditions on the closed tower, decided by polynomial identity testing. ∎

**T1 (only the additive atom: linear type).** If 𝔄(𝒞) lies in the gluing closure of Σ, 𝟙 and integer scalar relations, then every X_π is an open subscheme of an affine-linear subscheme defined over Z, and Real_𝒞(k) is decidable (Gaussian elimination over the prime field, then identity testing of the open condition on the solution space). Over Z the same data give lattice-coset membership, decidable in P by Smith normal form. ∎

**T2 (only the multiplicative atom: toric type).** If 𝔄(𝒞) lies in the gluing closure of Π, 𝟙 and binomials, then every X_π is a union of torsor-translates of subtori (binomial schemes). Over a field k, Real_𝒞(k) reduces to power-residue queries, i.e. to Root(k). Over Z it is in NP (via the support semilattice; NP-complete for binomial H10, MonoidSchemeShadowOfManinsTheorem `9038dd0`). The idempotent analogue (min in place of +) cannot force Σ, because min(x, y) = z does not determine x from (y, z); every realisation space is polyhedral and the problem is in NP (TropicalConcurrenceWall `85a7245`). ∎

**T3 (bounded gluing depth).** Suppose every program uses at most d atomic gadgets.
- (i) *Parameter-free calculi* (incidence configurations: no numerical input). Up to isomorphism, the d-bounded atomic cores form a finite list of existential sentences without parameters, so each depth slice is a finite table of bits: decidable for each d, and uniformly computable in d ⟺ Th_∃⁰(k) is decidable. This is exactly TriplePointSlicewiseRealisability (`15fb9dd`), with d = τ, the number of triple points.
- (ii) *Parametric calculi* (instances carry integer coefficients). Bounded depth bounds the *dimension* of the closing locus, not the number of instances. The problem becomes rational or integral points on a bounded-dimension family, which can be decidable, conditional or open. Quadratic systems in four unknowns are the model case: von Staudt chain length is at most 1 (ConcurrenceDegreePlacementOfQuadraticSystemsInFourUnknowns `1d0b112`), so QS(4) is not universal, and what remains is three bounded-dimension arithmetic cores Γ, Σ, Δ (genus-one quartics, curves of genus 2–5, log quartic del Pezzo surfaces). Which of those are decidable is governed by the companion special-core law, not by this one.

## 4. Conjecture D (atom dichotomy)

**Conjecture D.** Let 𝒞 be a gluing-closed calculus over Z with polynomial closing conditions and k = Q. Either the pp-closure of 𝔄(𝒞) (gluing plus projection away from auxiliary objects) contains Σ and Π, and Real_𝒞(Q) ≡ H10(Q), or Real_𝒞(Q) is decidable.

*Evidence:* every row of the table in §5. *Relation to prior art:* this is the realisation-geometry face of the pp-definability (clone) approach to infinite-domain constraint satisfaction (Bodirsky and coauthors; Jonsson–Thapper for semilinear relations over Q and R). Nothing from that literature is reclaimed. *Frontier instance:* the calculus generated by the single Pythagorean relation x² + y² = z² (glued systems of Pythagorean triples: Euler bricks, the perfect cuboid; see RationalDistanceProblemsAndCuboidsModuloRanks `441f39b`). Whether this relation pp-defines Σ and Π over Q is open. It is the cleanest test of Conjecture D. *Known boundary case:* the square relation y = x² together with Σ forces Π in characteristic ≠ 2 (xy = ((x + y)² − x² − y²)/2). This is why conics move the wall to two (row 8).

## 5. Instance table

| # | Prior result (package, commit) | Calculus | Forceable atoms → class | How it is the special case |
|---|---|---|---|---|
| 1 | LineSchemeRecognitionDichotomy `3efa3e5` | point/line incidences, point-degree ≤ 2 | none → T0 | Each new point lies on at most two lines and is a free choice on a line or an intersection of two lines. The tower has no closing condition, so the configuration is realisable over every infinite field. |
| 2 | AlgebraicMatroidLineSchemeBoundary `63180ad` | algebraic matroids at point-degree ≤ 2 | none → T0 over Z | The cell is fibrewise dense, so the configuration is realisable in all characteristics at once. Characteristic sensitivity needs a closing condition, so it needs degree ≥ 3. |
| 3 | ConcurrenceTwoStratumFieldFreeAndFeasible `db9d776` | τ = 0 stratum | none → T0, AC⁰ | This package's correction ("degree ≤ 2 equations ⇒ decidable" is false, by Skolem) is the law's point: the class of the realisation space decides, not the degree of the equations. |
| 4 | ModularCutConcurrenceWallInEveryRank `5e724bc` | matroids via modular cuts, every rank | 2-generated cuts: none (T0); 3rd generator: closing condition; von Staudt program: Σ, Π, 𝟙 → A | Two-generated extension steps are open subsets of linear spaces (Grassmann). The third generator is the first closing condition (Dedekind non-distributivity). The degeneracy-free program gives PGL_3 × {f = 0}, which is Theorem A's output. |
| 5 | BoundedDegreeConcurrenceUniversality `60aced4` | incidences with point-degree ≤ 4, line size ≤ 5 | Σ, Π, 𝟙 → A | Real_{≤4}(K) ≡_m Th_∃⁰(K) for every infinite K is Theorem A, with the gadgets built at degree 4. Degree 3 is open, which is the question whether atom gadgets exist at degree 3. |
| 6 | RelativeConcurrenceWallEveryField `133cec5` | same, all fields and domains | A + arithmetic axis | Corollary A′: no wall over ACF, RCF, Q_p, F_q((t)), Q^tr; ≡ H10 over number fields and Q^ab; domains via fraction fields. |
| 7 | MurphysLawAtTheConcurrenceWall `d896afd` | m-assertion programs | A, explicit | The realisation functor PGL_3 × Spec Z[t]/(f_1..f_m) is exactly U × V(F) with U = PGL_3. All realisation spaces below the wall are smooth: T0. |
| 8 | CurvedIncidenceWallAtTwo `893b336` | lines and conics | residual-degree-2 step forces "b·square", with Σ → A at two objects | A Bezout residual of degree 2 supplies a square-type closing function. With the additive gadget this gives Π (char ≠ 2), so the wall is at two. Over quadratically closed k the square condition is vacuous and the wall returns to three. |
| 9 | TriplePointSlicewiseRealisability `15fb9dd` | incidences with τ triple points | bounded depth, parameter-free → T3(i) | Each slice is a finite table; the tables are uniformly computable iff H10(Q) is decidable. |
| 10 | ConcurrenceDegreePlacementOfQuadraticSystemsInFourUnknowns `1d0b112` (+ FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores `589f862`) | quadratic systems, 4 unknowns | chain length 1, parametric → T3(ii) | Not HTP-complete. The residue is three bounded-dimension cores. The threshold v* ≥ 5 is the first v at which unbounded gluing (an unbounded von Staudt chain) fits. |
| 11 | TropicalConcurrenceWall `85a7245` | tropical incidences | Σ not forceable (idempotent) → T2 polyhedral, NP | No wall and no Mnëv phenomenon tropically. Constant-coefficient lifting moves the question to the residue field, where the classical law applies again. |
| 12 | MonoidSchemeShadowOfManinsTheorem `9038dd0` | binomial / monoid-scheme systems | Π only → T2 (NP-c over Z); three monomials → Σ in monomial coordinates → A | The "two monomials vs three monomials" threshold is the "Π only vs Σ + Π" threshold of the law. |
| 13 | FermatFourfoldHodgeAlgebraicityDecidable `85b8ffa` | "is this integral Hodge class algebraic?" | linear (lattice) → T1 | Membership in Alg ⊆ Hdg is lattice membership, so Smith normal form decides it. The geometric input (finite Hdg/Alg) is conditional on an unaudited source, as that package states. |
| 14 | SchemeOfLinesSharpBounds `1e039be` (+ the scheme-of-lines universality source, Hexagon 2612.00619, unaudited) | Fano schemes F_1 of hypersurfaces | universal for d ≥ N ≥ 4, tame below | Universality of schemes of lines is the scheme-level form of "every V(F) is forceable". The sharp region d ≥ N ≥ 4 is where the first closing condition becomes available. Below it F_1 is smooth of expected dimension (T0-like). |
| 15 | Real B-systems package of the tensor-isomorphism round `fe1ecf7f` and its real-centroid refinement `89c0675`; complex-algebra equivalence `b8b0dd9` | B-systems (bilinear tensors) over R, C | Σ, Π forceable → A | ∃R-complete over R when the centre has a real place, and ≡ Hilbert's Nullstellensatz over C. Both are Th_∃⁰ of the field, as Corollary A′ predicts. |
| 16 | Tensor isomorphism over Q with a side of length 2 `5bcc9f2` | 2×n×n pencils | linear (Kronecker form) → T1 | In P. The 4×4×4 case is conic-hard: a quadratic closing function appears, the first step toward row 8's mechanism. |
| 17 | InfiniteConcurrenceAnalyticalHierarchy `fd386c0` | periodic infinite configurations | A with infinitely many gluings → Σ¹₁; point-degree ≤ 2 → combinatorial Π⁰₁ | Unbounded gluing in an infinite program raises Σ⁰₁ to Σ¹₁. The T0 class stays combinatorial (compactness). |
| 18 | GenericityAndScopeBelowTheConcurrenceWall `c311205`, K3MonodromyGenericityCertificate `e132ca3`, ProductAutomorphismRigidityEncodings `7b509dc` | monodromy / product encodings | finite (0-dimensional) closing loci | Finite Galois data give finite closing loci, which are decidable (Root-type). The census "no other source of undecidability" is the statement that no other row ever forces Σ and Π together. |

That is 18 rows against the brief's minimum of 4. The rows come from at least eight separate runs (concurrence extension, hexagon crossovers, semilattice, QS(4), lines, TI round, complexity crossover, synthesis).

## 6. Predicted new cases

**P1 (proved): bipartite orthogonality patterns.** Fix a field k and the standard dot product on k³. A *bipartite orthogonality pattern* is a bipartite graph (P, L, E). A faithful realisation assigns pairwise distinct points u_p ∈ P²(k) to P and pairwise distinct points v_ℓ ∈ P²(k) to L, with u_p · v_ℓ = 0 ⟺ (p, ℓ) ∈ E. (Coincidences across the two sides are allowed.)

*Claim.* For every infinite field k, of any characteristic, faithful realisability of bipartite orthogonality patterns of degree ≤ 5 is ≡_m Th_∃⁰(k). In particular it is ∃R-complete over R, decidable over C, ≡ H10(Q) over Q, and ≡ Th_∃⁰(F_p(t)) over F_p(t).

*Proof.* The dot product is nondegenerate in every characteristic, so polarity ℓ ↦ ℓ^⊥ is a bijection between lines of P²(k) and points of P²(k), and p ∈ ℓ ⟺ p · n_ℓ = 0, where n_ℓ is the pole of ℓ. Sending each line to its pole identifies the set of faithful incidence realisations of (P, L, E), read as a point–line configuration, with the set of faithful orthogonality realisations of the pattern. Distinct lines correspond to distinct poles, and incidences and non-incidences are preserved. The realisation spaces are therefore isomorphic, and the claim is BoundedDegreeConcurrenceUniversality (`60aced4`) transported. Conversely the point-degree ≤ 2 island of row 1 transports to an orthogonality island that is realisable over every infinite field. ∎

Over R, ∃R-hardness of orthogonal representations is in the literature in other forms (Kochen–Specker-type orthogonality, see HexagonManinCrossovers `b332418`). The claim made here is the uniform-in-k equivalence and the law's reading of it: same realisation space, so same decision status.

**P2 (proved): point–circle incidences in the inversive plane.** Let k be an infinite field of characteristic ≠ 2, and let Q: x² + y² + z² = w² in P³ (it has the k-point N = (0:0:1:1)). An inversive plane over k has points Q(k) and circles the *smooth* plane sections of Q. *Claim:* faithful realisability of point–circle configurations is ≡_m Th_∃⁰(k).

*Proof.* (≤) as always. (≥) Projection from N identifies Q ∖ (T_N Q ∩ Q) with A²_k, and smooth plane sections through N with affine lines. A smooth conic through N meets the tangent plane T_N Q only at N, so every point other than N on a circle through N lies in the affine chart. Given a point–line configuration C in which every point lies on a line, let C⁺ be C with one new point N added to every line. Over an infinite field a projective realisation of C can be moved so that a chosen line at infinity avoids all its points (the bad lines form a proper closed subset of the dual plane), so affine and projective realisability of C agree. Faithful affine realisations of C then correspond bijectively to faithful inversive realisations of C⁺ with the distinguished point at N. Every inversive realisation of C⁺ can be moved by PO(q)(k), which is transitive on the isotropic points Q(k) by Witt's theorem, so that its distinguished point is N. Hence Real_inv(C⁺) ⟺ Real_aff(C) ⟺ Real_proj(C), and `60aced4` finishes. ∎

Both predictions are instances of the law's invariance principle: **decision status is an invariant of the realisation space, so any identification of realisation spaces (polarity, stereographic projection) transfers it.**

**P3 (conjecture): the Pythagorean calculus.** See §4. Prediction: either x² + y² = z² pp-generates Σ and Π over Q (then glued Pythagorean systems are ≡ H10(Q)), or glued Pythagorean systems are decidable. The second alternative would decide the perfect-cuboid problem, so the first is expected.

## 7. Negative results: candidate laws that are false

| Candidate law | Refuted by |
|---|---|
| "The polynomial degree of the defining equations controls decidability" | Quadratic systems are universal (Skolem). Corrections recorded in `60aced4` and `db9d776`. Degree 2 is enough to force Σ and Π. |
| "The maximal local concurrence (point-degree) controls decidability" | `15fb9dd`: every bounded number of triple points is decidable slice by slice, so hardness needs unbounded gluing, not high local degree. |
| "Bounded dimension of the realisation space ⇒ decidable" | False over Z: there are universal Diophantine equations in 11 unknowns (Z.-W. Sun), so bounded dimension and Σ⁰₁-completeness coexist. Bounded *gluing depth* in a parameter-free calculus is the correct tame hypothesis (T3(i)). |
| "Idempotence (no additive inverse) is a wall" | False: BooleanGroupSemiringsAndTheIdempotenceWall `c817a36` (𝔹[G], rank ≥ 2, is Σ⁰₁-complete). In the law's terms, Minkowski sums over a rank-2 group force Σ even though + is idempotent. Tropical (row 11) is decidable because there Σ is *not* forceable, not because of idempotence. |
| "Rational realisation spaces are decidable for the reason that the equations are simple" | `db9d776`: the true reason is fibrewise density of the rational cell (T0), independent of equation shape. |

## 8. Open questions

1. Conjecture D in general, and its first test case, the Pythagorean calculus.
2. Atom gadgets at point-degree exactly 3 (the open case of `60aced4`). Equivalently: is the projective incidence calculus restricted to point-degree 3 universal?
3. Finite fields: rational cells may have no F_q-points, so T0 needs |k| large. The correct finite-field law (counting thresholds) is not formulated.
4. Fields where the square-class mechanism of row 8 degenerates while Th_∃⁰ is still undecidable (Q^ab: every prime-field element is a square there; recorded as open in `893b336`).
5. A T3(ii) law: which bounded-dimension parametric cores are decidable. This is the subject of the companion special-core law.

## 9. Credits and prior art

von Staudt (algebra of throws); Grassmann (dimension formula); Dedekind (non-distributivity of the free modular lattice on three generators); Skolem (reduction to quadratic systems); Mnëv (universality theorem, 1988); Sturmfels (decidability of realisability problems, 1987); Shor; Vakil (Murphy's law for moduli spaces, Invent. Math. 2006) and Lee–Vakil (Mnëv–Sturmfels universality for schemes); Lindström (algebraic vs linear representability); Boege–Yashfe, arXiv:2607.14907 (algebraic-matroid recognition); Anscombe–Fehm (existential theories of henselian fields); Koenigsmann, Poonen, Shlapentokh, Denef, Pheidas–Zahidi (H10 over fields and rings); Matiyasevich and Davis–Putnam–Robinson; Z.-W. Sun (11 unknowns); Bodirsky, Jonsson–Thapper (infinite-domain CSP and pp-definability); Witt (transitivity on isotropic vectors); Harris–Tschinkel and C. Yu, arXiv:2610.38812 (schemes of lines, cited in `1e039be`). The scheme-of-lines universality source (Hexagon 2612.00619) is unaudited, and row 14 is conditional on it. All row packages are earlier informal, unaudited packages of this repository.
