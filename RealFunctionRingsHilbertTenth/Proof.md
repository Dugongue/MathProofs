# Hilbert's tenth problem for rings of real functions in two variables

Informal written proof, checked once by hand, not independently audited. Priority not established: only light literature searches were made (see §7).

**Update.** The case n = 1 (row "OPEN" below, and §5) is now settled: decidable for all five rings, see the folder `RealFunctionRingsOneVariable`. The complex comparison (n ≥ 4) is superseded by `HilbertTenthEntireTwoVariables` (n ≥ 2, by a different mechanism); §6 below remains correct as a statement about the word-problem route.

## Status of the claims

| Claim | Status |
|---|---|
| **Thm 1.** For R any of C(Rⁿ), C^k(Rⁿ) (1 ≤ k < ∞), C^∞(Rⁿ), C^ω(Rⁿ) (real-analytic), N(Rⁿ) (Nash), and every n ≥ 2: solvability in R of finite polynomial systems with coefficients in Z[x₁,…,xₙ] is undecidable. | PROVED-informal. For C^ω uses Whitney's analytic approximation theorem; for N uses Efroymson's Nash approximation theorem (both cited). Hardness input: a finitely presented group with unsolvable word problem (Novikov, Boone). |
| **Thm 2 (uniform family).** One family of systems Σ_w, 11 unknowns and 6 equations, indexed by group words w, is solvable in R iff w = 1, simultaneously for every R in Thm 1. | PROVED-informal (same proof) |
| n = 1 | OPEN. The method gives only trivially decidable instances (§5). |
| Polynomial ring R[x₁,…,xₙ] | Not given by the method; already undecidable by Denef (1978). |
| Complex analogue in two variables (entire functions on C²) by the same route | Does not transfer; with algebraic homogeneous targets it is impossible (§6). OPEN in general. |

The complex counterpart is the folder `EntireFunctionsHilbertTenth` of this repository: there, n ≥ 4 for entire functions, by an Oka-principle argument with target the affine quadric ≃ S² and 4-dimensional sources. In the real case the target only has to be an **open semialgebraic set**. That makes the fundamental group available as a source of hardness, and two dimensions suffice.

---

## 1. Setting and the two pointwise tricks

The language is {0, 1, +, −, ·, x₁, …, xₙ}: the unknowns range over R, and the coefficients are integer polynomials in the coordinate functions. There are no other predicates.

**(T1) Open targets.** Let g ∈ Z[y₁,…,y_m]. For functions F = (F₁,…,F_m) and H in R:

  g(F)·H² = 1 holds  ⟺  g(F(x)) > 0 for every x.

For "⇒", evaluate pointwise. For "⇐", put H := g(F)^{−1/2}, which lies in R for every ring in Thm 1, because t ↦ t^{−1/2} is real-analytic and Nash on (0, ∞). So solutions are exactly maps into the open set {g > 0}.

**(T2) Boundary data on a curve by divisibility.** Let C = {x₁² + x₂² = 1}. If F − P = (x₁² + x₂² − 1)·Q with Q in R, then F = P on C. The converse is never used in general. In the existence direction the solution is *built* in the form P + (x₁²+x₂²−1)·d, so the divisibility is witnessed by construction. No ideal theory is needed (no closedness of ideals, no real Nullstellensatz, no coherence).

---

## 2. Fixed data

**2.1 The group.** Fix a finitely presented group G₀ = ⟨a₁,…,a_k | r₁,…,r_l⟩ with unsolvable word problem (Novikov 1955, Boone 1958). Let P be its presentation complex: one vertex y₀, one loop per generator, and one 2-cell per relator. Triangulate P and embed it linearly in R⁵ with rational vertices (general position for 2-complexes). Then π₁(P, y₀) = G₀.

**2.2 The target polynomial (sandwich lemma).** There are compact polyhedral neighbourhoods N₁ ⊂ int N₂ of P with P ⊂ int N₁, both deformation retracting onto P, and a closed ball B ⊃ N₂ (regular neighbourhoods at two scales). Let ρ: R⁵ → R be continuous, with ρ = 1 on N₁ and ρ = −1 on B ∖ int N₂ (Urysohn). By Weierstrass there is a polynomial g with rational coefficients and |g − ρ| < 1/2 on B; scale it to integer coefficients. Let Y₀ be the connected component of {g > 0} containing N₁ (N₁ is connected and g > 1/2 on it).

*Claim.* N₁ ⊂ Y₀ ⊂ int N₂.
- On B ∖ int N₂ we have g < −1/2.
- So the connected set Y₀ cannot leave int N₂ without crossing that shell. Note that B ∖ int N₂ separates int N₂ from R⁵ ∖ B.

*Consequence.* For a loop ℓ in N₁, ℓ is null-homotopic in Y₀ iff [ℓ] = 1 in G₀.
- If [ℓ] = 1, then ℓ is null already in N₁ ⊂ Y₀.
- If ℓ is null in Y₀, it is null in N₂. Since N₁ ↪ N₂ is a π₁-isomorphism (both retract onto P), [ℓ] = 1.

Fix a rational η₀ > 0 such that the closed η₀-neighbourhood of P lies in N₁. The data g, η₀ are constants of the reduction: their existence is all that is needed.

**2.3 Polynomial loops, computably.** For a word w in a₁^{±1},…,a_k^{±1}, let ℓ_w: S¹ → P be the constant-speed edge-path loop at y₀.
- Compute a trigonometric polynomial T_w with rational coefficients and sup|T_w − ℓ_w| < η₀. For example, take a Fejér mean of order N, with N computed from the Lipschitz constant of ℓ_w, which is linear in the length of w, and round the coefficients to rationals with error below η₀/(4N+2).
- The straight-line homotopy from ℓ_w to T_w stays within η₀ of P, hence in N₁. So **T_w is null in Y₀ iff w = 1 in G₀.**
- Writing cos jθ and sin jθ as integer polynomials in (cos θ, sin θ) (Chebyshev), we get a polynomial map P_w ∈ Q[x₁,x₂]⁵ whose restriction to the unit circle C is T_w. Let D_w ∈ Z_{>0} clear its denominators and put P̃_w := D_w P_w ∈ Z[x₁,x₂]⁵.

---

## 3. The system

For a word w, Σ_w is the system in the unknowns F₁,…,F₅, H, Q₁,…,Q₅:

  g(F₁,…,F₅) · H² = 1,
  D_w·F_i − P̃_{w,i}(x₁,x₂) = (x₁² + x₂² − 1)·Q_i  (i = 1,…,5).

It has coefficients in Z[x₁,x₂], and w ↦ Σ_w is computable.

**Theorem 2.** For every R in Thm 1 with n = 2: Σ_w is solvable in R ⟺ w = 1 in G₀.

**Theorem 1** follows: decidability of solvability in R would decide the word problem of G₀. For n > 2, read Σ_w over Z[x₁,…,xₙ]. A solution on R² composed with the projection Rⁿ → R² is a solution on Rⁿ. A solution on Rⁿ restricted to the plane x₃ = ⋯ = xₙ = 0 is a solution on R². Both operations preserve each of the classes C, C^k, C^∞, C^ω and N.

---

## 4. Proof of Theorem 2

**(⇒)** Let (F, H, Q) solve Σ_w in R; any continuous solution will do.
1. By (T1), F(R²) ⊂ {g > 0}.
2. By (T2), F|_C = P_w|_C = T_w, whose image lies in N₁ ⊂ Y₀.
3. F(R²) is connected and meets Y₀, so F(R²) ⊂ Y₀.
4. F restricted to the closed unit disk is a null-homotopy of T_w in Y₀. By 2.3, w = 1.

**(⇐)** Assume w = 1. We build a *real-analytic* (indeed Nash) solution. It lies in every ring of Thm 1.

1. *A continuous map with the right boundary behaviour.* P_w maps C into Y₀, which is open. By compactness there is r₀ ∈ (0, 1/2) such that P_w maps the closed annulus Ann = {1−r₀ ≤ |x| ≤ 1+r₀} into Y₀. Define G: R² → Y₀ by:
   - G = P_w on Ann;
   - for |x| ≥ 1+r₀, G(x) = P_w((1+r₀)x/|x|);
   - on |x| ≤ 1−r₀, G is a null-homotopy of the loop P_w|_{|x|=1−r₀}. That loop is homotopic in Y₀ (through Ann) to T_w, which is null since w = 1.
   G is continuous, and it can be taken semialgebraic. Elementary reason: Y₀ is open and the disk is compact, so a continuous null-homotopy can be replaced by a piecewise linear map uniformly close to it, and joined to the polynomial boundary loop by a straight-line homotopy on a thin collar; both stay in Y₀. (Alternatively, semialgebraic and continuous homotopy classes of maps between semialgebraic sets agree.)
2. *Factor out the circle.* Put d := (G − P_w)/(x₁²+x₂²−1) off Ann and d := 0 on Ann. Since G = P_w on the open neighbourhood int Ann of C, d is continuous (and semialgebraic).
3. *Approximate.* Let ε(x) := dist(G(x), R⁵ ∖ Y₀) / (2(1 + |x₁²+x₂²−1|)). This is continuous and positive.
   - (C^ω) By Whitney's approximation theorem (H. Whitney, *Analytic extensions of differentiable functions defined in closed sets*, Trans. AMS 36 (1934), Lemma 6), there is a real-analytic d′: R² → R⁵ with |d′ − d| < ε pointwise.
   - (Nash) By Efroymson's approximation theorem (Bochnak–Coste–Roy, *Real Algebraic Geometry*, §8.8), there is a Nash d′ with |d′ − d| < ε. Here ε is semialgebraic, because Y₀ is (a connected component of a semialgebraic set is semialgebraic).
4. *Define F, Q, H.*
   - F := P_w + (x₁²+x₂²−1)·d′. Then |F − G| = |x₁²+x₂²−1|·|d′ − d| < dist(G(x), R⁵ ∖ Y₀), so F(x) ∈ Y₀ ⊂ {g > 0} for every x.
   - Q := D_w·d′. Then D_w F − P̃_w = (x₁²+x₂²−1)·Q.
   - H := g(F)^{−1/2}, which is analytic (respectively Nash) because g(F) > 0.
5. So Σ_w has a solution in C^ω(R²) (respectively N(R²)). Since N ⊂ C^ω ⊂ C^∞ ⊂ C^k ⊂ C, it has one in every ring of Thm 1. (The Nash solution alone already serves all five rings; the Whitney route is kept because it avoids semialgebraic bookkeeping when only C^ω is wanted.) ∎

*Remark.* The existence direction never divides a given function by a polynomial. The only analytic input is the approximation of a continuous function by an analytic one in the fine C⁰ topology. In particular no closedness of ideals (Malgrange), no coherence of real-analytic sets and no relative approximation into a closed target with renormalisation are needed. They are bypassed by taking the target open.

---

## 5. One variable (n = 1): what the method gives

The method turns solvability into an extension problem for maps Rⁿ → Y with data on an algebraic subset. For n = 1 the proper algebraic subsets are finite, and R is contractible. Such an extension problem is solvable iff all the prescribed values lie in one path component of Y, and every constraint of the form (T1)/(T2) reduces to this. So every instance this method can produce for n = 1 is decided by a path-component test. Status of H10 for C(R), C^∞(R), C^ω(R) with the constant x: OPEN.

The regular-closed-region variant (§8, route R3) does not help either: closed regions of R are unions of intervals, which are contractible.

---

## 6. Why this does not transfer to entire functions of two variables

The same scheme over C would need:
- a target Y defined by polynomial equations, so that maps are tuples of functions;
- an Oka-type principle, to pass from continuous to holomorphic maps;
- π₁(Y) with an unsolvable word problem.

For complex homogeneous affine targets Y = G/H (G connected linear algebraic, H algebraic), the fibration H → G → G/H gives an exact sequence π₁(G) → π₁(G/H) → π₀(H) → 1. Here π₁(G) is abelian, so its image is an abelian normal subgroup, and π₀(H) is finite. So π₁(G/H) is virtually abelian and has solvable word problem. With such targets the word-problem route is closed; the complex result uses 4-dimensional sources and the cup-square encoding instead. Whether some other affine Oka manifold has π₁ with unsolvable word problem is not settled here.

---

## 7. Prior art (light check)

- **Searched:** two web queries on H10 or existential theory for rings of continuous, smooth and real-analytic functions. Read: Pheidas–Vidaux, arXiv 1711.09412, and the survey section of arXiv 2004.00612 (Diophantine problem for exponential polynomials). Neither mentions rings of continuous, smooth or real-analytic functions on Rⁿ.
- **Known, different questions:**
  - The *full* first-order theory of rings C(X) (Cherlin; later Tressl and others, who interpret arithmetic in such rings) concerns full first-order logic, usually without coordinate constants. It is not the existential theory with coordinate constants.
  - Denef–Lipshitz, *Decision problems for differential equations* (JSL 1989): undecidability for analytic solutions of *differential* polynomial equations. That language contains derivatives.
  - Richardson (1968) and Adler (1969): undecidability for classes of explicit real-analytic and elementary functions (zero and sign problems), not for polynomial systems over a function ring.
  - Robinson (1951) and Pheidas–Vidaux: holomorphic functions, the latter with extra predicates.
  - Denef (1978): polynomial rings.
  - None of the papers listed above as not read was downloaded. They are cited from secondary descriptions.
- **Novelty status:** no earlier statement of Thm 1 was found. Priority unverified.

---

## 8. Routes examined and set aside

- **R1. Target S², 4-dimensional sources (the complex mechanism).** It works in principle. One uses closed regions or algebraic sets containing a round 2-sphere with boundary data F = x, and the cup-square encoding. But it needs n ≥ 8 or 9 (thickenings of 4-complexes) and, for C^ω, relative approximation into a closed target. Superseded by Thm 1.
- **R2. Prescribing data on full-dimensional regions by polynomials.** KILLED. If a polynomial map is constrained into a compact algebraic set on an open set, the identity holds globally, so the map is bounded and therefore constant. For C^ω, an equation holding on an open set holds everywhere. Boundary data must live on lower-dimensional sets, as in (T2).
- **R3. Regular closed regions via ℓ⁺.** In C(Rⁿ), the system ℓ = s² − t², s·t = 0 forces s² = max(ℓ, 0), so equations can be localised to closures of semialgebraic open sets. This is correct for C⁰, but fails in C^k for k ≥ 1, since √(ℓ⁺) is not C¹. In C^∞ a substitute exists: "fat indicators" u, forced positive on {q ≥ 0} and zero off {q > −δ} by u = s², u = (q+δ)v², e = n², e = −q·m², u·h + e·k = 1. It is impossible in C^ω, where a nonnegative analytic u vanishing on an open set is identically 0. Both are unnecessary for Thm 1.
- **R4. Closed algebraic targets with polynomial generator loops** (for the word problem). Polynomial loops lying exactly on a compact algebraic Y are hard to produce. Replaced by open targets, where approximation by polynomial loops is automatic.
- **R5. n = 1.** No-go for the method (§5).
- **R6. Polynomial rings.** For polynomials, (T1) forces g(F) to be a positive constant, so the method encodes nothing. Denef's theorem settles R[x₁,…,xₙ] anyway.

---

## 9. Weakest steps

1. **Citations of the approximation theorems:** Whitney's for C^ω, and Efroymson's for Nash functions (the Nash case also uses semialgebraic homotopy theory). Both are classical; the exact theorem numbers in BCR were not rechecked.
2. **Computability of P_w** (2.3). It is routine but written without explicit constants.
3. **Novelty.** The literature search was light.
