# problems as dials (2026-12-03)

Status tags: PROVED (here, elementary), KNOWN (cite), PLAUSIBLE, OPEN, KILLED.

## 0. The one structural fact that organises everything

Holant(F | G) is invariant under T in GL_2(C): Holant(F | G) = Holant(F T^{-1} | T G) (Valiant's Holant theorem; KNOWN). So the *full* signature space carries an exact GL_2 "gauge" symmetry. Fixing the recogniser side breaks it to the stabiliser of that side:
- #CSP = Holant(F | all =_k): stabiliser = {scalars} x <bit flip>. Finite.
- #CSP_d (only =_{dk} free): stabiliser contains diag(1, zeta), zeta in mu_d (KNOWN, Cai–Lu–Xia #CSP_d line).
- 3-regular 2-spin = Holant([a,b,c] | =_3): stabiliser = mu_3 x| Z_2, acting on y=1-normalised [a,1,b] by (a,b) -> (w^2 a, w b), (a,b) -> (b,a).
- Holant* (all unaries free): stabiliser of =_2 is O_2(C) (plus the isotropic Z-transform class); tractable classes are O_2-orbits of product type plus <Z>P (Cai–Lu–Xia Holant*, KNOWN).
**Choosing the "free" functions = choosing the ensemble = choosing which symmetry survives.** This is the literal analogue of a physical symmetry group, and it is what decides how much of the diagram is forced to be orbit-shaped.

Second symmetry, independent of holography — **Galois**. PROVED (elementary): for algebraic parameters theta, the exact problem "compute Z_G(theta) in Q(theta)" is presented by the minimal polynomial of theta, hence is literally the same problem at sigma(theta) for sigma in Gal(Qbar/Q). So every exact-counting phase diagram restricted to Qbar^k is Galois-stable, and its tractable locus is defined over Q. Check: #CSP affine points {[1,±1,-1],[1,±i,1]} Galois-stable; Kowalczyk–Cai tractable set "ab=-1, a^12=1" Galois-stable. Approximate counting is NOT Galois-invariant: hard-core Delta=3, lambda = 1+sqrt2 (< lambda_c = 4, FPTAS, Weitz) vs conjugate 1-sqrt2 ~ -0.414 (< -4/27 Shearer bound, #P-hard to approximate, Bezakova–Galanis–Goldberg–Stefankovic). Likely folklore; not located.

## 1. Explicit exact diagrams

### 1a. #CSP({[a,b,c]}) = complex 2x2 graph homomorphism, point in P^2
Dichotomy: tractable iff f in product type P or affine type A (Cai–Lu–Xia complex Boolean #CSP; Cai–Chen–Lu complex H-homs; KNOWN). Explicitly (PROVED from those defs):
- conic ac = b^2 (degenerate), dim 1;
- line b = 0 (generalised equality), dim 1;
- point [0:1:0] (disequality), dim 0, isolated;
- four affine points [1:1:-1], [1:-1:-1], [1:i:1], [1:-i:1] = {ac = -b^2, a^2 = c^2}, dim 0.
Conic and line meet at [1:0:0], [0:0:1]. Hard phase = complement: open, dense, connected over C. Over R it is cut into several components by the oval and the line: **the easy phases are the walls**. Exact counting inverts the physics picture: tractable = positive codimension ("exactly solvable" strata), hard = generic.
Hidden symmetry: the four affine points are one orbit of the "field" diag(1,t), t in mu_4 — not a symmetry of #CSP (stabiliser is Z_2) but of #CSP_4. So the diagram's symmetry group exceeds the problem's exact symmetry group; the excess is explained by passing to a sub-ensemble (PLAUSIBLE as a general mechanism).

### 1b. Cubic 2-spin Holant([a,1,b] | =_3), point (a,b) in C^2
Kowalczyk–Cai (arXiv 1001.0464, Thm 1.1; KNOWN): with X = ab, Y = a^3+b^3, Z = (Y/2)^2, tractable iff X=1; X=Z=0; X=-1,Z=0; X=-1,Z=-1. Planar adds X^3 = Z. Their Lemma 4.1 ("algebraic symmetrisation": Holant = P_G(ab, a^3+b^3)) is precisely passing to invariants of mu_3 x| Z_2 — the holographic stabiliser. KNOWN, now read as invariant theory.
Explicit strata (PROVED by solving):
- hyperbola ab = 1, dim 1 (degenerate);
- origin (0,0) = [0,1,0];
- 12 points ab = -1, a^12 = 1 (affine: orbit of [1,1,-1] and of [i,1,i]);
- planar only: X^3 = Z  <=>  (a^3-b^3)^2 = 0  <=>  b in {a, wa, w^2 a}: **three lines = the mu_3 orbit of the zero-field Ising line a=b**. So the planar-extra phase is literally the holographic orbit of the Onsager/Kasteleyn–Fisher free-fermion model.
Incidences: the three lines all pass through (0,0) (a triple point of the planar diagram); each meets ab=1 in 2 points; together they contain the 6 affine points with a^6 = -1 (e.g. [i,1,i] = Ising at e^beta = i).
Real slice: tractable = hyperbola, origin, (1,-1), (-1,1); planar adds a=b.
Diagram symmetry vs problem symmetry: Z depends on Y^2, so the tractable set is invariant under (a,b) -> (-a,-b), which with mu_3 gives a dihedral group of order 12. Holant at (-a,-b) equals Holant([a,1,b] | [1,0,0,-1]) (vertex field -1), not an instance-level equivalence (K4: a^6+b^6±4(a^3+b^3)+6ab). OPEN: is the extra Z_2 a uniform reduction or a coincidence of the classification?

## 2. Approximate counting: complexity boundary = physical transition (KNOWN, with credit)
Antiferro 2-spin (beta*gamma < 1, field lambda), max degree Delta: FPTAS iff parameters in uniqueness region of the infinite Delta-regular tree (Weitz 2006 hard-core; Sinclair–Srivastava–Thurley 2012 Ising; Li–Lu–Yin 2012/13 general); NP-hard beyond (Sly 2010; Sly–Sun 2012/14; Galanis–Stefankovic–Vigoda 2012/16). Hard-core: lambda_c(Delta) = (Delta-1)^{Delta-1}/(Delta-2)^Delta. Antiferro Ising, zero field, [beta,1,beta]: easy iff beta > (Delta-2)/Delta (1/3 at Delta=3).
Mechanism: uniqueness => correlation decay on the self-avoiding-walk tree => truncated recursion, FPTAS. Non-uniqueness => random bipartite Delta-regular graph has two coexisting phases; a gadget's phase is a spin; antiferro coupling makes neighbouring gadgets prefer opposite phases => effective MAX-CUT => NP-hard.
Complex parameters: hard iff zeros accumulate (Yang–Lee definition of a phase transition!) — Ising with complex field: Buys–Galanis–Patel–Regts; hard-core complex lambda: Peters–Regts zero-freeness + Barvinok/Patel–Regts interpolation on the easy side, Bezakova–Galanis–Goldberg–Stefankovic and de Boer–Buys–Guerini–Peters–Regts (chaotic ratios, dense hard set) on the hard side. KNOWN.

Principle, stated with its limits (PLAUSIBLE as a principle; each limit KNOWN):
"Approximation is hard exactly where the Bethe-lattice (worst-case bounded-degree) Gibbs measure has phase coexistence that can be frustrated, or where Lee–Yang zeros accumulate at a non-positive point."
- Fails 1 (unfrustratable coexistence): ferro Ising has a phase transition but an FPRAS at all temperatures and fields (Jerrum–Sinclair 1993). Coexistence gives only ferro effective couplings => at most #BIS (ferro Potts: Goldberg–Jerrum; Galanis–Stefankovic–Vigoda–Yang at the order/disorder point).
- Fails 2 (positivity beats zeros): at lambda=1, low-temperature ferro Ising, Lee–Yang zeros accumulate yet MCMC works. The zeros principle needs a "not on the positive cone" clause.
- Fails 3 (wrong lattice): the relevant measure is on the tree/random regular graph, not Z^d (lambda_c(Z^2) ~ 3.796 vs 27/16 for Delta=4).
- Fails 4 (low-temperature algorithms): cluster/polymer expansions give algorithms deep in the ordered phase on expanders/lattices (Jenssen–Keevash–Perkins; Helmuth–Perkins–Regts): the hard region is not "the ordered phase".
- Fails 5 (exact counting ignores physics): exact tractability is the algebraic strata of §1 and sees none of these thresholds.

## 3. Immanants and the q-permanent as dials
Immanants: b(lambda) = boxes right of the first column. n^{O(b)} algorithms (Hartmann; Barvinok; Burgisser); W[1]-hard in b for any reasonable family with unbounded b, #P/VNP-hard when b grows polynomially (Curticapean STOC'21, arXiv 2102.04340; earlier Burgisser hooks/rectangles; de Rugy-Altherr; Mertens–Moore conjecture). KNOWN. Complexity ~ n^{Theta(b)} up to the parameterised lower bound (no ETH-sharp exponent is usable here: project stance is ETH false).
Conjugation lambda -> lambda' (chi_{lambda'} = sgn chi_lambda) is a symmetry of the representation theory, NOT of complexity: a broken Z_2.

q-permanent Per_q = sum q^{inv sigma} m_sigma (arXiv 2302.08083; KNOWN hardness for roots of unity of odd prime-power order and phi(m) >= C(n,2)+1).
- PROVED: q -> 1/q is an exact symmetry: Per_{1/q}(X) = q^{-C(n,2)} Per_q(X w_0) (column reversal). Its fixed points are q = ±1: **det and perm are the two self-dual points of the dial** (Kramers–Wannier analogy: criticality sits at the fixed point of duality). Easy orbits known: {0, infinity}, {-1}; hard: {1}.
- PROVED: q -> -q is the sign twist (Per_{-q} = sum sgn(sigma) q^{inv} m_sigma); it swaps det and perm and is the broken symmetry. In characteristic 2 it is trivial and det = perm: symmetry restored, hardness disappears; in odd characteristic p the permanent is Mod_p-hard (Valiant). So characteristic is the dial that restores the broken symmetry.
- PROVED (elementary, plausibly folklore): Per_q mod (q+1)^K is computable in n^{O(K)}. Taylor at q=-1: coefficient T_k = ±sum sgn(sigma) C(inv sigma, k) m_sigma; C(inv,k) counts k-sets P of inverted position pairs; for fixed P (<= n^{2k}) fix the images of the <= 2k rows touched (n^{2k} choices, check inversion constraints) and Laplace-expand: complementary minor is a determinant. At K = C(n,2)+1 this gives the full polynomial, hence perm: #P-hard. Parallel of our char-2 result (memory qpermanent-char2-20260920).
- Diagram for fixed q: easy {0, -1, infinity}; hard 1, odd-prime-power roots of unity (Mod_p), large-order roots; OPEN everywhere else incl. q = i, q = 2. CONJECTURE (PLAUSIBLE): easy locus is exactly {0,-1,infinity} — Galois-stable and 1/q-stable as it must be.

**Defect-order law** (PLAUSIBLE as a law; three KNOWN/PROVED instances): perturb a determinantal point by delta "defects" — b(lambda) boxes off the sign column; K Taylor orders in (q+1); k 2-adic digits (perm mod 2^k: n^{k+O(1)} Bjorklund–Husfeldt–Lyckberg, parity-W[1]-hard in k Curticapean–Xia). Then complexity is n^{Theta(delta)}, not FPT in delta, and #P/VNP-hard once delta is polynomial. Each defect is a perturbation-theory insertion costing poly(n); the hard phase is where the perturbation series does not truncate. "What transforms det into perm" is quantified by delta, and the full transformation costs delta ~ n (b = n-1; K = C(n,2)+1; k ~ n log n bits).

## 4. Template "tractable locus = finite union of symmetry orbits on a variety"
- Exact Boolean Holant/#CSP, fixed domain: TRUE in the corrected form "finite union of Sym-translates of finitely many base varieties (P, A, matchgate M, Fibonacci/vanishing)" — KNOWN in substance (Cai–Chen dichotomy programme). Plus PROVED: Galois-stable, defined over Q.
- Literal "finite union of orbits": KILLED — P is 1-dimensional while #CSP's exact symmetry group is finite (Z_2), and the cubic line ab=1 is a 1-parameter family of mu_3 x| Z_2 orbits.
- Approximate counting: KILLED — tractable regions are Euclidean-open, boundaries are uniqueness curves (real) or zero-accumulation/Julia-type sets (complex, dense hard sets), not Galois-stable.
- Immanants: KILLED as stated (discrete dial; the dichotomy is a growth-rate condition, a "boundary at infinity"). Replaced by the defect-order law.

## Verdicts
- Exact diagrams of 1a, 1b with strata/dimensions/incidences: PROVED from KNOWN theorems.
- Planar cubic extra phase = mu_3-orbit of zero-field Ising line: PROVED (elementary from Kowalczyk–Cai).
- Exact diagrams are Galois-stable, approximate ones are not: PROVED (exact) + KNOWN counterexample (approx).
- Holographic stabiliser = symmetry group of diagram; diagram can have extra symmetry (cubic (a,b)->(-a,-b)): PLAUSIBLE / OPEN.
- Approx boundary = tree-uniqueness / Lee–Yang: KNOWN (credit above); as a general principle PLAUSIBLE with 5 listed failures.
- q -> 1/q symmetry, det/perm self-dual points, sign twist broken in char != 2: PROVED (elementary).
- Per_q mod (q+1)^K in n^{O(K)}: PROVED (elementary), probably folklore.
- Defect-order law: PLAUSIBLE (3 instances).
- Orbit template literal: KILLED; corrected form KNOWN.
- Easy locus of fixed-q q-permanent = {0,-1,infinity}: OPEN (conjecture).
