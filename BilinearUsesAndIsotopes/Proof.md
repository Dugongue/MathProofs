# Bounded uses of a bilinear map, and the homogeneous problem for anisotropic maps

Informal written proofs, not independently audited. No novelty claim beyond what each statement's label says.

2026-12-06. Informal mathematics only. No Lean, no computation used in any proof.

Sources in this repository: `ManinThresholdCompanions/HomogeneousBilinear.md` and `BilinearArithmeticAndTopology/SparseQuadraticSystems.md`. A search of names for *Homogeneous*, *OneTerm*, *Isotop*, *Division*, *OneUse*, *Subrank* found only HomogeneousBilinear.md on topic; nothing on the one-use problem, on subrank sandwiches, or on isotopes in the homogeneous problem. Poonen, arXiv 0712.1782, is cited as prior art only. Grunewald–Segal (Math. Proc. Camb. Phil. Soc. 89 (1981)) was not obtained: it is QUOTED, not re-read.

Status labels: PROVED-informal / CONDITIONAL on X / OPEN / KILLED / PRIOR ART (source) / QUOTED (classical theorem used without re-reading).

Formulation note. The problem "OT(B)" (one B-term per row, many rows, constant right sides) is a different problem. Here B is used k times in total, with arbitrary affine arguments; this is written ONE_k(B) below. The two must not be conflated.

Note on weight. ONE_k(B) allows linear links between left and right arguments, so it is the class of Diophantine systems with k multiplications, and any nonzero B carries one integer product per use. Theorem 1.9 is therefore not a strengthening of the fixed-B undecidability theorem of `BilinearDiophantineUndecidability`, whose row format forbids those links. The substantive part of this note is Part 2.

---

## Part 1. The one-use problem ONE_k(B)

### 1.0 Definitions

B : Z^a x Z^b -> Z^c is a fixed nonzero integral bilinear map.

**ONE_k(B).** Input: integer unknowns z in Z^N, a linear system Mz = m, and k constraints B(P_i z + p_i, Q_i z + q_i) = R_i z + r_i (i = 1..k), all matrices integral. Question: is there an integer solution?

**H_n := ONE_n(I_1)**, I_1 = multiplication Z x Z -> Z: linear systems plus n constraints l_{2j-1}(z) l_{2j}(z) = l'_j(z), l's integer affine. (Diophantine systems of multiplicative complexity at most n.)

**Restriction.** B' <= B (over Q) if B' = g3 o B o (g1 x g2) for rational matrices g1 : Q^{a'} -> Q^a, g2 : Q^{b'} -> Q^b, g3 : Q^c -> Q^{c'} (no injectivity asked). <m> denotes the unit tensor (x,y) -> (x_1y_1, ..., x_my_m).
- **Subrank** S(B) = max{m : <m> <= B}. **Rank** R(B) = rank of B over Q (least R with B <= <R>).
- S(B) >= 1 for B != 0: pick u0, v0, l with B_l(u0,v0) = lambda != 0; then e_l^T B(x u0, y v0) = lambda xy.

### 1.1 Structural lemmas (all PROVED-informal, elementary)

**Lemma 1.1 (sum).** ONE_k(B) = ONE_1(B^{(+)k}) (block direct sum): the k constraints are the k blocks of one constraint. Trivial.

**Lemma 1.2 (monotonicity).** If B' <= B then ONE_k(B') <=_m ONE_k(B).
*Proof.* Choose integers N1, N2, d with N1g1, N2g2, dg3 integral. Replace each constraint B'(u,v) = w (u,v,w affine in z) by a fresh unknown vector W in Z^c and
 B(N1g1u, N2g2v) = W (one use of B, arguments integer affine in z), and (dg3)W = dN1N2 w (integer linear).
If z solves the old instance, W := B(N1g1u, N2g2v) is integral and dg3W = dN1N2 B'(u,v) = dN1N2 w. Conversely dN1N2 w = dg3 W = dN1N2 B'(u,v) gives w = B'(u,v). The output size is linear in the input size. QED.

**Corollary 1.3 (Q-invariance).** ONE_k(B) depends, up to many-one equivalence, only on B tensor Q (indeed only on its restriction-equivalence class). (The analogous statement for the different problem OT(B) is OPEN.)

**Lemma 1.4 (unit tensors).** ONE_k(<m>) == H_{km}: one use of <m> is m independent product constraints with affine arguments; conversely group km products into k uses (pad with 0*0 = 0).

**Theorem 1.5 (sandwich).** For every nonzero B and k >= 1:
  H_{k S(B)} <=_m ONE_k(B) <=_m H_{k R(B)}.
*Proof.* <S(B)> <= B <= <R(B)>; Lemmas 1.2, 1.4, 1.1. QED. **PROVED-informal.** Weakest step: none (bookkeeping).

**Lemma 1.6 (reduction to bounded dimension).** Every instance of ONE_k(B) is computably equivalent to a finite disjunction of instances of the form
 (*) exists y in Z^s with Phi(B(u(y), v(y))) = psi(y),
where s <= k(a+b), y -> (u(y),v(y)) in Z^{ka} x Z^{kb} is affine and injective, Phi : Q^{kc} -> Q^e is a rational surjection, and psi is rational affine.
*Proof.* Parametrise the integer solutions of Mz = m as z = z0 + Gt (Hermite form). Choose unimodular coordinates t = (y, t') so that the arguments u, v depend only on y and injectively (saturate the row lattice of the argument maps). The constraint reads F(y) := B(u(y),v(y)) - w0 - W_y y = W' t'. By Smith form of W', solvability in t' is: e = kc - rank W' exact linear conditions Phi F(y) = 0, plus divisibility conditions on integral polynomials in y, which depend only on y modulo a fixed D. Split y over residue classes mod D, keep the classes that pass, and substitute y = y_c + D y'. QED.

Call e the **exact rank** of the instance.

### 1.2 The scalar hierarchy H_n

**Theorem 1.7.**
(a) H_1 is decidable (elementary). **PROVED-informal.**
(b) There is an absolute n_0 such that H_n is undecidable (Sigma^0_1-complete) for n >= n_0; n_0 <= 68*116 = 7888. **PROVED-informal given the quoted universal system** (unconditional: DPRM + Jones + Mishchenko–Treier, as assembled in public SparseQuadraticSystems.md Thm 2; not re-read).
(c) H_5 contains the sums-of-three-cubes problem {k : x^3+y^3+z^3 = k solvable}; H_7 contains existence of integer points on arbitrary plane quartics f(x,y) = 0. **PROVED-informal** (reductions). Neither problem has a known algorithm (the first is conjecturally decidable via Heath-Brown's conjecture; the second needs an effective Siegel theorem in genus 3).
(d) H_2: **OPEN.** Reduced below to a divisor-in-residue-class problem.

*Proof of (a).* Lemma 1.6 with k = 1, B = I_1: s <= 2, e <= 1. e = 0: congruences only, decided on a residue class. e = 1, l1, l2 independent, write p = l1(y), q = l2(y) (free integer coordinates after Lemma 1.6): A pq + Bp + Cq + D = 0 with integers. If A != 0: (Ap + C)(Aq + B) = BC - AD; if BC - AD != 0 finitely many factorizations, check each; if 0, one factor vanishes, linear. If A = 0: linear. If l1, l2 are dependent: a one-variable quadratic, finitely many roots. QED.

*Proof of (b).* SparseQuadraticSystems Thm 2: a fixed system of 68 quadratic equations in 116 integer unknowns, only one right side carrying the input, is c.e.-complete. Diagonalise each quadratic part over Q: Q_j = sum_{i <= 116} alpha_{ji} l_{ji}^2. Each square is one product constraint m_{ji} = (N l_{ji})(N l_{ji}) with N clearing denominators; then each equation is linear in the m's and the unknowns. At most 68*116 products. QED. (The constant is crude; it is not optimised.)

*Proof of (c).* Three cubes: s = x + y (linear), p1 = s*s, p2 = x*y, p3 = s*(p1 - 3p2) = x^3 + y^3, p4 = z*z, p5 = z*p4; linear row p3 + p5 = k. Five products. Quartic f(x,y) = f4 + f3 + f2 + f1 + f0: products q1 = x*x, q2 = x*y, q3 = y*y; f3 = x*(alpha q1 + beta q2 + gamma q3) + y*(delta q3) (two products, second factors linear in computed values); f4 = q1*(a q1 + b q2 + c q3) + q3*(d q2 + e q3) (two products). Seven products, the rest linear. QED.

*Reduction for (d).* By Lemma 1.6 with two products: e <= 1 is a single quadratic equation (decidable, Theorem 1.8(a) below); e = 2 with <= 3 independent arguments is an intersection of two quadrics of dimension <= 1 (integral points on curves of genus <= 1: decidable by Baker–Coates and the genus-0 algorithms, QUOTED). Remaining case: four independent arguments p, q, r, t with pq = A(p,q,r,t), rt = A'(p,q,r,t). When A involves r (or t) one eliminates it and reaches, for each value of a new integer tau, the hyperbolic conic (tau p + C)(tau q + B) = E(tau) with C, B affine and E cubic in tau, i.e.
 "for some tau, the cubic value E(tau) has a factorisation PQ with P == c0, Q == b0 (mod tau)".
No decision procedure for this divisor-in-residue-classes-modulo-the-argument problem was found, and no reduction of a known undecidable or famous open problem to it. When A and A' involve neither other pair, the system splits into two H_1 instances. OPEN.

### 1.3 The k = 1 classification

**Theorem 1.8 (decidable side of ONE_1).**
(a) If c = 1 (every scalar form, any rank and invariant factors), ONE_1(B) is decidable. **PROVED-informal given Siegel 1972 / Grunewald–Segal 1981 (QUOTED):** one use of a form is one quadratic polynomial equation in z, and a single quadratic equation in any number of integer unknowns is decidable.
(b) If c = 2 and B is real-anisotropic (B(u,v) = 0 over R forces u = 0 or v = 0), ONE_1(B) is decidable. **PROVED-informal given (a).** Covers every order in an imaginary quadratic field and its isotopes, and the map (u,(v1,v2)) -> (uv1, uv2). (Real anisotropy with c = 2 forces a, b <= 2.)

*Proof of (b).* Lemma 1.6: exact rank e in {0,1,2}. e = 0: congruences. e = 1: one quadratic equation, (a). e = 2: Phi is invertible, so B(u(y),v(y)) = psi'(y) exactly. Compactness of the product of unit spheres gives kappa > 0 with |B(u,v)| >= kappa |u||v| (kappa is a constant of B; for a uniform algorithm it is computed by Tarski–Seidenberg). Since y -> (u,v) is affine injective, |psi'(y)| <= C(|u| + |v| + 1). Hence min(|u|,|v|) <= T, explicit. For each of the finitely many lattice values u* with |u*| <= T, the set {y : u(y) = u*} is an affine lattice and the equation B(u*, v(y)) = psi'(y) is linear in y; likewise for v. QED.

**Theorem 1.9 (hard side, all k).** For every nonzero B:
(a) ONE_k(B) >= H_k. In particular ONE_k(B) is undecidable for every B once k >= n_0, an absolute constant: **the number of uses of B needed for undecidability is bounded independently of B**, unconditionally. **PROVED-informal** (Theorems 1.5, 1.7(b); note S(B) >= 1).
(b) ONE_1(B) >= H_{S(B)}: undecidable when S(B) >= n_0; at least as hard as integer points on plane quartics when S(B) >= 7; at least as hard as H_2 (OPEN) when S(B) >= 2.
(c) For every k >= 2 and every B, deciding ONE_k(B) requires deciding H_2. So, unless H_2 is decided, the only decidable rungs known are k = 1 (Theorem 1.8).

Why this is unconditional while the master theorem needs Koymans–Pagano: affine arguments supply a free Z-linear layer, so frames and the adjoint centre are never needed; a single restriction <1> <= B already carries integer multiplication.

**Subrank computations used in the tests (PROVED-informal unless marked).**
- Division algebra of dimension 2 over Q (quadratic fields): S = 1. With E : Q^2 -> Q^m surjective and m = 2, E is injective, so A(e1)D(e2) = 0 in a field, contradiction.
- Number field of degree >= 3: S >= 2. A(e1) = D(e1) = 1, D(e2) = A(e2) = kappa, ker E = Q kappa, E reads coordinates of 1 and kappa^2; needs 1, kappa, kappa^2 independent, true for any kappa of degree >= 3.
- Quaternion division algebra: S = 2. Lower: a = (1, i), d = (1, j); products 1, j, i, k; ker E = <i, j>. Upper: m = 3 forces ker E of dim 1 = Q kappa, then a1d2, a1d3 in Q kappa give d2, d3 proportional, a2, a3 proportional, so a2d2 and a3d3 are proportional, contradiction.
- Cross product on Q^3: S >= 2 (u = x1e1 + x2e2, v = y1e2 + y2e3; read e1, e3 coordinates: x2y2, x1y1). R <= 6 (six monomials); R = 5 QUOTED.
- Exterior product Q^n x Q^n -> Lambda^2: S >= floor(n/2) (pairs e_{2i-1}, e_{2i}).
- M_n: S >= n (diagonals); S = ceil(3n^2/4) and R(M_2) = 7 QUOTED (Strassen; Winograd/Hopcroft–Kerr).

### 1.4 Kill-first tests (Part 1)

| B | S, R | ONE_1 verdict | ONE_k |
|---|---|---|---|
| Z (I_1) | 1, 1 | decidable (1.7a) | = H_k |
| Z[i] | 1, 3 | decidable (1.8b) | between H_k and H_3k |
| M_2(Z) | 3, 7 (quoted) | between H_3 and H_7: OPEN | undecidable for 3k >= n_0 |
| quaternion division order | 2, <= 16 | >= H_2: OPEN | undecidable for 2k >= n_0 |
| cross product | 2, 5 | >= H_2: OPEN | as above |
| det pairing Z^2 x Z^2 -> Z (c = 1) | 1, 2 | decidable (1.8a, quoted G–S) | >= H_k |
| exterior product on Z^n | >= floor(n/2) | undecidable for floor(n/2) >= n_0 | |
| M_n(Z), n >= n_0 | >= n | undecidable with ONE use | |

Killed routes (Part 1):
- K-1 "ONE_1(B) decidable iff S(B) = 1": no counterexample, but no proof either; real-isotropic c = 2 pencils with S = 1 (real quadratic orders Z[sqrt 2], dual numbers) are not covered by 1.8 and the units are infinite. Left OPEN, not killed.
- K-2 "real-anisotropy of B gives ONE_1 decidable for every c": KILLED for c >= 3. The compactness argument needs real-anisotropy of every quotient Phi o B with e >= 2, and for c >= 3 the image of B meets every rational line (for division algebras B is onto), so Phi o B is isotropic. Concretely, a definite quaternion order is real-anisotropic yet ONE_1 >= H_2 through S = 2.
- K-3 "subrank S(B) = 1 for every division algebra": KILLED (cubic fields, quaternions have S = 2). Holds only in dimension 2.

---

## Part 2. Homogeneous classification HB(B)

Notation as in HomogeneousBilinear.md: HB(B) = homogeneous rows sum c_k B(x_{alpha_k}, y_{beta_k}) = 0 with designated unknowns required nonzero; PB(B) = biprojective version. B is Q-isotropic if B(u,v) = 0 for some nonzero rational u, v.

### 2.1 Statements

**Theorem 2.1 (isotropic side).** Q-isotropic B: every instance of HB(B) and PB(B) is solvable. **PRIOR ART (in-house):** HomogeneousBilinear.md Prop. 1 (constant assignment).

**Theorem 2.2 (the invariant is HTP(Q)-hard to compute).** The set ISO = {B : B Q-isotropic} satisfies ISO ==_m PB(I_1) ==_m HTP(Q). In particular, under (H_Q) the triviality of HB(B) is not decidable from B.
*Proof.* A PB(I_1) instance with left scalars x_1..x_a, right scalars y_1..y_b and rows sum_{ij} M^l_{ij} x_i y_j = 0 (l = 1..c) is solvable iff the bilinear map B = (M^1, ..., M^c) is isotropic: literally the same condition. Degenerate inputs (no rows, empty unknown lists) map to fixed yes/no instances. PB(I_1) ==_m HTP(Q) is HomogeneousBilinear.md Thm 3(2), itself an elementary variant of prior art (Poonen, JEMS 11 (2009), arXiv 0712.1782; HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md §1). QED. **PROVED-informal (one line on top of prior art).** Not claimed as new beyond the observation.

**Theorem 2.3 (no local criterion).** Q-isotropy is not determined by the completions: B_K for K = Q(sqrt13, sqrt17) is isotropic over R and over every Q_p, and anisotropic over Q. Local anisotropy at one place is a decidable sufficient condition for Q-anisotropy.
*Proof.* K is a field, so B_K is Q-anisotropic. B_K is isotropic over Q_v iff K tensor Q_v is not a field iff v has more than one place above it. K is totally real: K tensor R = R^4. Gal(K/Q) = V4 is not cyclic, so every unramified p has cyclic, hence proper, decomposition group. Only 13 and 17 ramify. At 13: 17 == 4 = 2^2 mod 13, so 13 splits in Q(sqrt17). At 17: 13 == 8^2 mod 17, so 17 splits in Q(sqrt13). QED. **PROVED-informal.** (Hasse failures of this kind are classical for norm forms; stated here for the record.)

**Theorem 2.4 (square anisotropic B).** Let a = b = c = d and B Q-anisotropic. For a "frame" (x0, y0) of nonzero integral vectors put rho = B(., y0), lambda = B(x0, .) (bijections Q^d -> Q^d) and
 s * t := B(rho^{-1} s, lambda^{-1} t),
a unital (generally non-associative) division algebra A = A_{x0,y0} over Q with unit B(x0,y0), the principal isotope. Then for every frame:
 (i) HB(B) ==_m HTP_Z(A) (gate systems with Z-coefficients over A);
 (ii) the centre Z(A) (elements commuting and associating with everything) is a number field, and HTP_Z(Z(A)) <=_m HB(B) <=_m HTP(Q);
 (iii) HB is invariant under Q-isotopy of B, and all principal isotopes give equivalent HTP_Z(A).
**PROVED-informal.** For associative A (orders in division algebras) it specialises to HomogeneousBilinear.md Thm 2 (PRIOR ART in-house).

*Proof.* Unit: s * B(x0,y0) = B(rho^{-1}s, y0) = s, and B(x0,y0) * t = B(x0, lambda^{-1}t) = t. Division: for s != 0, t -> s * t is injective by anisotropy, hence bijective. Simplicity: a nonzero ideal I contains s != 0, and s * A = A, so I = A.

HB(B) <= HTP_Z(A). By bihomogeneity read the instance over Q. Substitute X = rho(x), Y = lambda(y); then B(x,y) = X * Y and rows become sum c_k X * Y = 0 with X, Y free in A. Designation "X != 0" is "exists T: X * T = 1" (division algebra). This is a Z-coefficient gate system over A.

HTP_Z(A) <= HB(B). Given a gate system (sum, product, one, equality) over A in variables s_r, build the HB instance with designated left x0', right y0', left unknowns L_r and right R_r, and rows
 copy B(L_r, y0') = B(x0', R_r); sum B(L_c,y0') = B(L_a,y0') + B(L_b,y0'); product B(L_a, R_b) = B(L_c, y0'); one B(L_a, y0') = B(x0', y0'); equality B(L_a,y0') = B(L_b,y0'),
together with pinning: further variables E_1..E_d (as gate variables) with gates E_i E_j = sum_l c_{ijl} E_l (structure constants of A, denominators cleared by N-fold sums) and E_1 = 1.
Soundness: let (x0', y0') be the solution frame and A' its principal isotope, with rho', lambda'. Put sigma_r = B(L_r, y0') = rho'(L_r). Copy gives R_r = lambda'^{-1}(sigma_r); product gives sigma_a o sigma_b = sigma_c in A'; sum, one, equality likewise. Pinning gives a unital homomorphism A -> A', injective by simplicity, onto by dimension. Pull back through it: a solution in A.
Completeness: take the frame defining A itself and L_r = rho^{-1}(s_r), R_r = lambda^{-1}(s_r), E_i = basis; every row is bihomogeneous of bidegree (1,1), so scale left unknowns and right unknowns by integers to clear denominators.

HTP_Z(A) <= HTP(Q): coordinates (rational structure constants), then one sum of squares.

Centre: Z(A) is a commutative associative subalgebra; for z != 0 central, z * A is a two-sided ideal, so z is invertible in Z(A); Z(A) is a field, finite over Q. HTP_Z(Z(A)) <= HTP_Z(A): with the pinned basis E_i (image of an automorphism), require z * E_i = E_i * z and all three associators (z,E_i,E_j), (E_i,z,E_j), (E_i,E_j,z) to vanish; by trilinearity this is z in Z(A).

Isotopy: if B' = g3 o B o (g1 x g2) with invertible g's, rows for B' vanish iff the rows for B vanish at (g1x, g2y), and nonzeroness is preserved. QED.

Weakest step: the pinning argument needs A simple; that is where anisotropy (no zero divisors) is used, and nowhere else besides the designation trick.

**Corollary 2.5 (prime dimension dichotomy).** Square anisotropic B of prime dimension d. Then exactly one holds, decidably from B:
 (F) B is Q-isotopic to multiplication of a degree-d number field K (unique up to isomorphism), every principal isotope is isomorphic to K, and HB(B) ==_m HTP_Z(K);
 (Q) Z(A) = Q for every principal isotope, and HB(B) ==_m HTP(Q).
*Proof.* A is a Z(A)-vector space, so [Z(A):Q] divides d. If Z(A) = A, A is a commutative associative division algebra, a field K, and B(u,v) = rho(u) * lambda(v) is isotopic to K. If B = h(f(u)g(v)) is isotopic to a field K, the principal isotope for any frame is s o t = h(h^{-1}(s)h^{-1}(t)/(f(x0)g(y0))), and s -> h^{-1}(s)/(f(x0)g(y0)) is an isomorphism onto K. Otherwise Z(A) = Q for every frame and Theorem 2.4(ii) gives HTP(Q) <= HB(B) <= HTP(Q). Decidability: compute the centre of one principal isotope by linear algebra. QED. **PROVED-informal.**

More generally, for any d: **Z(A) = Q implies HB(B) ==_m HTP(Q)** (PROVED-informal). Examples beyond the package: rational Cayley-octonion division algebras (centre Q, non-associative), and the twisted field below.

**Proposition 2.6 (both sides occur at d = 3).** Let K = Q(zeta_7)^+ (totally real cyclic cubic, Galois group <s>), O = O_K, and B(x,y) = xy - 2 x^s y^{s^2} on O. Then B is Q-anisotropic, not isotopic to any field, and HB(B) ==_m HTP(Q). Whereas B_O itself (side (F)) gives HTP_Z(K). **PROVED-informal.**
*Proof.* Anisotropy: xy = 2 x^s y^{s^2} with x, y != 0 gives N(x)N(y) = 8 N(x)N(y). Non-isotopy criterion: if B = h(f(x)g(y)) with K' a field, then R_y := B(., y) = h m_{g(y)} f, so the operators R_y R_{y'}^{-1} = h m_{g(y)/g(y')} h^{-1} commute pairwise. For our B, in End_Q(K) = K + Ks + Ks^2 (s m_a = m_{a^s} s, s^3 = 1, decomposition unique by Dedekind independence): R_y = m_y - 2 m_{y^{s^2}} s, R_1 = 1 - 2s, R_1^{-1} = -(1 + 2s + 4s^2)/7. Commutation of R_yR_1^{-1} and R_{y'}R_1^{-1} is equivalent to R_y(1+2s+4s^2)R_{y'} being symmetric in (y, y'). Its s^1-coefficient is
 2(y - y^{s^2}) y'^s - 2(y - 8y^{s^2}) y'^{s^2},
and half the antisymmetrisation is y y'^s - y^{s^2} y'^s - y y'^{s^2} - y' y^s + y'^{s^2} y^s + y' y^{s^2}. At y' = y^s, with conjugates y0, y1, y2, this equals -(1/2)[(y0-y1)^2 + (y1-y2)^2 + (y2-y0)^2], nonzero for y not in Q since the conjugates are distinct reals. So B is not field-isotopic; d = 3 is prime; Corollary 2.5 (Q). QED.
Weakest step: one hand computation in the cyclic algebra (done twice independently, with the same result).

**Theorem 2.7 (thin non-square case).** If B is Q-anisotropic and min(a,b) = 1, then HB(B) ==_m HB(I_1) ==_m HTP(Q). **PROVED-informal.**
*Proof.* Say a = 1: B(u,v) = u M(v) with M injective (anisotropy). A row sum c_k x_{alpha_k} M(y_{beta_k}) = 0 iff sum c_k x_{alpha_k} y_{beta_k} = 0 in Q^b, i.e. b coordinatewise copies of an I_1 system sharing the x's. Identity map on instances in both directions: a scalar solution embeds as y -> y e_1; a vector solution projects by an integral functional phi that is nonzero on the finitely many designated y's. HB(I_1) ==_m HTP(Q) is HomogeneousBilinear.md Thm 2. QED.

**Theorem 2.8 (conditional dichotomy).** Assume (H_K): HTP_Z(K) is undecidable for every number field K. Then for every B that is square or has min(a,b) = 1:
 HB(B) decidable <=> B Q-isotropic,
and on the anisotropic side HB(B) is ==_m HTP(Q) whenever some principal isotope has centre Q (or min(a,b) = 1), and lies between HTP_Z(Z(A)) and HTP(Q) otherwise. **CONDITIONAL on (H_K)** (each anisotropic case needs only (H_{Z(A)}), resp. (H_Q)).

### 2.2 What remains equivalent to HTP(Q), and what is "something else"

- ==_m HTP(Q) (PROVED-informal): I_1 (package); every min(a,b) = 1 anisotropic map (2.7); quaternion division orders (package Thm 2); every square anisotropic B whose principal isotope has centre Q (2.4), e.g. rational octonion division algebras and the twisted cubic field (2.6).
- ==_m HTP_Z(K), K != Q (PROVED-informal): B_K and everything Q-isotopic to it (package Thm 2 plus 2.5). Whether HTP_Z(K) ==_m HTP(Q) is not known in general: HTP_Z(K) <= HTP(Q) by restriction of scalars; the converse would need an existential definition of Q-arithmetic inside K. This is the "(c) something else" class, conjecturally all undecidable, mutual reducibility OPEN.
- Between HTP_Z(F) and HTP(Q) with F = Z(A) a proper subfield of a non-commutative or non-associative A of composite dimension: exact degree OPEN.
- Non-square anisotropic B with min(a,b) >= 2: OPEN. Two further claims (restricted field multiplication on rank-2 sublattices gives HTP(Q); the invariant must be a partial algebra, not a field) are unproved and not used here. Obstacle: HB is not monotone under restriction (a row identity for B' only gives g3 of a row for B), so frames cannot be cut down to subspaces.
- Biprojective PB(B) for anisotropic square B other than B_K: OPEN.

### 2.3 Kill-first tests (Part 2)

| B | Q-isotropic? | HB(B) |
|---|---|---|
| Z | no | HTP(Q) (package) |
| Z[i] | no | HTP_Z(Q(i)) (side F, d = 2) |
| M_2(Z) | yes (e11 e22 = 0) | trivial |
| quaternion division order | no | HTP(Q) (centre Q) |
| cross product | yes (u x u = 0) | trivial |
| det pairing, any form of rank >= 2 | yes | trivial |
| twisted cubic field 2.6 | no | HTP(Q) (side Q) |
| O_K, K = Q(sqrt13, sqrt17) | no, but yes at every completion | HTP_Z(K) |

Killed routes (Part 2):
- K-4 "Q-isotropy is decided by the completions (Hasse principle for bilinear maps)": KILLED by 2.3.
- K-5 "the anisotropic invariant is the field Z(A) alone": KILLED for HTP-degree purposes when Z(A) = Q but A is non-associative; the right object is the principal isotope A (2.4); for non-square B even A is not available (unproved).
- K-6 "HB(B') <= HB(B) for restrictions B' <= B" (the Part 1 monotonicity carried over): KILLED as a general principle; the nonzero conditions and the loss of injectivity of g3 break it. It survives only for invertible g's (isotopy, 2.4(iii)).
- K-7 "PROJ(K) ==_m HTP(K) as a result of this note": not claimed; PRIOR ART (Poonen 2009; in-house ArithmeticProjectiveHypersurfaceFamily.md).

---

## Part 3. A finitely generated infinite ring with decidable BL(mult_R)?

**Status: OPEN.** No construction and no general obstruction. What is proved:

**Lemma 3.1 (centraliser obstruction).** Let R be finitely generated and directly finite (so BL(mult_R) ==_m D(R), `ManinThresholdCompanions/NoncommutativeRings.md`). If some finite S in R has centraliser C = C_R(S) commutative, finitely generated as a ring, and infinite, then BL(mult_R) is undecidable. **CONDITIONAL on Koymans–Pagano** (through the project's finite-type commutative theorem).
*Proof.* C is defined by the equations xs = sx (s in S), so D(C) <=_m D(R). C is an infinite finitely generated commutative ring, so bilinear systems over mult_C (image = C infinite) are undecidable by the master theorem for finite-type commutative rings, and BL(mult_C) <= D(C). QED.

Consequences for a decidable example R: the centre is finite or not finitely generated; no element has a finitely generated infinite commutative centraliser; module-finite over an infinite central subring is excluded (NoncommutativeRings.md); F_p[G] for G with an infinite virtually abelian retract or polycyclic infinite G is excluded (same file); free associative algebras and group algebras of many torsion-free groups are excluded (Kharlampovich–Myasnikov, "Equations in algebras", QUOTED from memory).

Candidates that pass every known obstruction (none decided):
- R = F_p + A with A a finitely generated infinite-dimensional nil algebra (Golod–Shafarevich). Every element is algebraic over F_p ((lambda + a)^{p^m} = lambda^{p^m} once a^{p^m} = 0), so every finitely generated commutative subring is finite and Lemma 3.1 cannot apply through singly generated subrings.
- F_2[G], G the Grigorchuk group (amenable, hence sofic, so F_2[G] is directly finite by Elek–Szabó, QUOTED). Quadratic equations in G itself are decidable (Lysenok–Myasnikov–Ushakov, QUOTED); nothing is known for the group algebra.
Weakest point: nothing positive is known; deciding even the word-plus-one-equation fragment of D(R) for either candidate is beyond what was attempted.

---

## Summary of statuses

| # | Claim | Status |
|---|---|---|
| 1.2-1.5 | Monotonicity, Q-invariance, sandwich H_{kS} <= ONE_k <= H_{kR} | PROVED-informal |
| 1.7a | H_1 decidable | PROVED-informal (elementary) |
| 1.7b | H_n undecidable for n >= n_0 <= 7888 | PROVED-informal given quoted universal system |
| 1.7c | H_5 >= three cubes, H_7 >= integer points on plane quartics | PROVED-informal |
| 1.7d | H_2 | OPEN (reduced) |
| 1.8a | ONE_1 decidable for c = 1 | CONDITIONAL only on quoted Siegel / Grunewald–Segal |
| 1.8b | ONE_1 decidable for c = 2 real-anisotropic | PROVED-informal given 1.8a |
| 1.9 | ONE_k(B) undecidable for all B once k >= n_0; ONE_1 >= H_{S(B)} | PROVED-informal |
| 2.1 | isotropic => trivial | PRIOR ART (in-house package) |
| 2.2 | ISO ==_m HTP(Q) | PROVED-informal on top of prior art |
| 2.3 | Hasse failure Q(sqrt13, sqrt17) | PROVED-informal |
| 2.4 | square anisotropic: HB == HTP_Z(principal isotope), centre bound | PROVED-informal |
| 2.5 | prime-dimension dichotomy | PROVED-informal |
| 2.6 | twisted cubic field: side (Q) | PROVED-informal |
| 2.7 | min(a,b) = 1 anisotropic: == HTP(Q) | PROVED-informal |
| 2.8 | decidable iff isotropic (square or min = 1) | CONDITIONAL on (H_K) |
| 3.1 | centraliser obstruction | CONDITIONAL on Koymans–Pagano |
| 3 | decidable f.g. infinite ring | OPEN |

Weakest steps overall: (1) n_0 rests on the universal quadratic system as assembled in the public repo (Jones; Mishchenko–Treier), not re-read; (2) Theorem 1.8(a) quotes Grunewald–Segal without the paper in hand; (3) Proposition 2.6 rests on one hand computation; (4) the classification of ONE_1 for real-isotropic c = 2 pencils with S = 1 and the whole of H_2 are open, so there is no exact threshold in k below n_0.
