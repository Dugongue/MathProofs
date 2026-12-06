# Crossovers from the arithmetic, geometry and topology entries

#2 is read from unpublished working notes (Hexagon 2612.00484v2 source). #12 is `NilDehnFilling/NilExtensionOneCircle.md`. #27 is `PortfolioTopTenAudit/ImmersionCutoff-repaired.md`. All three were read in the source for the steps cited.

Common devices used below.

**(P) A progression-robust c.e.-complete set.** Fix a Sigma^0_1-complete set K_0 (infinite and coinfinite) and put S' = {t in N : floor(log_2(t+1)) in K_0}. S' is c.e. For every q >= 1 and r, S' ∩ (r + qN) is Sigma^0_1-complete, and so is its intersection with [n_0, infinity) for every n_0. Proof: the block J_s = [2^s - 1, 2^{s+1} - 2] consists of 2^s consecutive integers, all with floor(log_2(t+1)) = s. If 2^s >= q and 2^s - 1 >= n_0, J_s contains a least t(s) ≡ r mod q, computable from s, and t(s) in S' iff s in K_0. For the finitely many remaining s, send s to a fixed yes-instance t(s_1) (s_1 in K_0 large) or no-instance t(s_2) (s_2 not in K_0 large); this finite table does not affect computability. So s -> t(s) is a many-one reduction of K_0 to each restriction. By DPRM, S' = {t : exists z in N^k, P(t,z) = 0} for a fixed integer polynomial P.

**(L) Standard facts for even c >= 2** (all classical; also used in #27 §1–2).
(L1) pi_{2c}(BSO) = Z (Bott; 2c ≡ 0 mod 4). Fix a generator alpha with D := <p_{c/2}(alpha), [S^{2c}]> > 0 (rational Pontryagin classes detect pi_{4k}BSO ⊗ Q).
(L2) pi_{2c-1}(BSO(c)) is finite, since H*(BSO(c);Q) = Q[p_1,...,p_{c/2-1}, e] is polynomial on even generators; let e_0 be its exponent.
(L3) ker(pi_c BSO(c) -> pi_c BSO) = Z·tau, tau the class of TS^c: exact sequence pi_c S^c -> pi_c BSO(c) -> pi_c BSO(c+1) -> pi_{c-1} S^c = 0 of S^c -> BSO(c) -> BSO(c+1), and pi_c BSO(c+1) -> pi_c BSO is an isomorphism. The Euler number is a homomorphism pi_c BSO(c) -> Z with e(tau) = chi(S^c) = 2.
(L4) p_{c/2}(F) = e(F)^2 integrally for oriented rank-c F.
(L5) Cup products from Whitehead products: if X = (∨_i S^c_i) ∪ e^{2c} attached along sum_{i<l} m_il [iota_i, iota_l] + sum_i m_ii [iota_i, iota_i], then for u in H^c(X) = Z^r, <u ∪ u, [e]> = eps(sum_{i<l} 2 m_il u_i u_l + sum_i 2 m_ii u_i^2), eps = ±1 universal after orienting the cell (S^c ∨ S^c ∪_{[iota_1,iota_2]} e^{2c} = S^c x S^c; the Hopf invariant of [iota_c, iota_c] is ±2 for c even; the cup coefficient is additive in the attaching class).
(L6) For a wedge of 2c-spheres, products of positive-degree classes vanish and H* is torsion free, so p_{c/2} is additive on [∨S^{2c}, BSO] and all other p_i vanish there.

---

## R1. Euler-class quadratic universality and the Betti profile of rank-c reduction (#27 x #2 Thm D)

**Entries used.**
- #27 §1 (construction of X, f_t; the cup-square computation; "every positive instance has a genuine rank-c lift") and §5 (the decision algorithm for finite simply connected complexes M with b_{2c}(M) <= 1: torsion bound N, the map g_N, the Periodicity Lemma, reduction to finitely many cosets in which "the lower-coordinate equations are linear" and the Euler coordinate "ranges over a coset of L H^c(M;Z)" subject to u^2 = p_{c/2}(eta) in H^{2c}(M;Q)). Read in source.
- #2 Theorem D (thm:D, lines 1858–1887): the profile rho(B) by number of unknown pairs, (2) QBLIN_2(I_1) decidable, (5) three-cubes barrier; and thm:oneparam (one fixed system, one parameter, RHS c^0 + t c^1, proof valid for any c.e. set {t : exists z P(t,z)=0}). Read in source.

**Problem.** RED_c: given a finite simply connected simplicial complex M and a simplicial classifying map of an oriented reduced stable bundle eta (input model of #27 §5), decide whether eta has an oriented rank-c representative. RED_c is c.e. (#27 §4: search for a rank-c bundle and a stable comparison with finite Grassmannian witnesses).

**Theorem R1.** Let c >= 2 be even.
(a) (Universality.) For integral quadratic forms Q_1,...,Q_s in r variables there is a computable simply connected 2c-dimensional CW complex X(Q) with H^c = Z^r, H^{2c} = Z^s and no other reduced cohomology, and a homomorphism b -> f_b from Z^s to [X(Q), BSO], such that f_b has an oriented rank-c representative iff the system Q_j(x) = b_j (1 <= j <= s) has a solution x in Z^r.
(b) (Fixed profile hardness.) There are r_0, s_0 and a single complex X_0 = X(Q^0) with (b_c, b_{2c}) = (r_0, s_0) and an affine family b(t) = b^0 + t b^1 such that {t : f_{b(t)} reduces} is Sigma^0_1-complete, on every residue class. For every d >= 2c the same holds on d-dimensional complexes (wedge on S^d with trivial bundle).
(c) (Three-cubes barrier.) On the single complex X_cubes = X(Q^cubes) with (b_c, b_{2c}) = (7, 5), f_{(1,0,0,0,kappa)} reduces iff kappa is a sum of three integer cubes. So an algorithm for RED_c restricted to complexes with b_c <= 7 and b_{2c} <= 5 would decide sums of three cubes, for which no algorithm is known.
(d) (Decidable side; CONDITIONAL on the #27 §5 Periodicity Lemma.) RED_c is decidable on all finite simply connected M (any dimension) with b_c(M) <= 2 or b_{2c}(M) <= 1.

**Status.** (a)–(c) PROVED (self-contained modulo (L1)–(L6) and DPRM). (d) CONDITIONAL on #27 §5's Periodicity Lemma, which #27 itself lists for specialist review; the b_{2c} <= 1 half of (d) is #27 §5 verbatim, the b_c <= 2 half is new.

**Proof of (a).** Choose K > 0 divisible by D and e_0. W = ∨_{i=1}^r S^c_i. Write Q_j(x) = (1/2) x^T M^j x with M^j symmetric integral with even diagonal. Attach cell e_j along phi_j = K(sum_{i<l} M^j_il [iota_i, iota_l] + sum_i (M^j_ii / 2)[iota_i, iota_i]), signs of the diagonal terms adjusted so the universal sign in (L5) is the same (+1) for both kinds. By (L5), <u ∪ u, e_j> = K u^T M^j u = 2K Q_j(u). Whitehead products have zero Hurewicz image, so the cellular boundary vanishes: H^c = Z^r (dual to the spheres), H^{2c} = Z^s (dual to the cells, sigma_j), X simply connected since c >= 2. Let q: X -> X/W = ∨_j S^{2c}_j; q^* is an isomorphism on H^{2c}. Put f_b = q^*(sum_j (8K b_j / D) alpha_j) (integral since D | K); b -> f_b is a homomorphism because [-, BSO] is a group and q^* a homomorphism. By (L6), p_{c/2}(f_b) = sum_j 8K b_j sigma_j and p_i(f_b) = 0 for 4i ≠ 2c.

(<=) Let x solve the system. Define E_W: W -> BSO(c) by x_i tau on S_i. Then E_W ∘ phi_j = K(sum M_il [x_i tau, x_l tau] + ...) lies in K·pi_{2c-1}(BSO(c)) = 0 by naturality and bilinearity of Whitehead products and (L2), so E_W extends to E: X -> BSO(c). Its stabilization sE is null on W (TS^c is stably trivial), so by exactness of [X/W, BSO] -> [X, BSO] -> [W, BSO] (BSO an infinite loop space) sE = q^* gamma for some gamma = sum_j g_j alpha_j. By (L3) e(E) = (2x_i)_i in H^c, so by (L4) and (a)'s cup formula <p_{c/2}(sE), e_j> = <e(E)^2, e_j> = 2K Q_j(2x) = 8K b_j. Hence q^* p_{c/2}(gamma) = q^* p_{c/2}(sum (8K b_j / D) alpha_j); q^* is injective on H^{2c} and p_{c/2} is injective on ⊕ Z alpha_j (D ≠ 0), so gamma = sum (8K b_j / D) alpha_j and sE = f_b.

(=>) Let E: X -> BSO(c) with sE = f_b. f_b|_W = 0, so E|_{S_i} lies in ker(pi_c BSO(c) -> pi_c BSO) = Z tau (L3): E|_{S_i} = x_i tau and e(E) = (2x_i). By (L4), e(E)^2 = p_{c/2}(E) = p_{c/2}(f_b); evaluating on e_j gives 8K Q_j(x) = 8K b_j. ∎(a)

Computability: X(Q) and f_b are finite simplicial data computed as in #27 §4 (degree maps, simplicial approximation, fixed Grassmannian representatives of alpha and tau).

**Proof of (b).** Apply (P) and the frame compilation of #27 §1 (equivalently of #2 thm:oneparam with B = I_1): the DPRM system P(t,z) = 0 for S', with natural witnesses written as sums of four squares, becomes one fixed off-diagonal quadratic system in left/right copies u_i, v_i with rows u_0 v_0 = 1, u_i v_0 - u_0 v_i = 0, gate rows, and one input row u_k v_0 = t; only right-hand sides vary and they are affine in t. Its integral solvability is equivalent to t in S' (#27 §1: decoded wire u_i v_0 = u_0 v_i, product of decoded wires = u_i v_l, a solution lifts with both frame variables 1). Feed this Q^0 into (a). c.e. membership is #27 §4. For d > 2c, X_0 ∨ S^d with f trivial on S^d has the same answer. Residue classes: (P). ∎(b)

**Proof of (c).** Variables (w, x, y, z, X, Y, Z), forms Q_1 = w^2, Q_2 = wX - x^2, Q_3 = wY - y^2, Q_4 = wZ - z^2, Q_5 = xX + yY + zZ, right sides (1, 0, 0, 0, kappa). All M^j are integral symmetric with even diagonal. Q_1 = 1 forces w = ±1. If w = 1 then X = x^2 etc. and Q_5 = x^3 + y^3 + z^3. If w = -1 then X = -x^2 etc. and Q_5 = (-x)^3 + (-y)^3 + (-z)^3. Conversely a^3 + b^3 + c^3 = kappa gives w = 1, x = a, X = a^2, .... Apply (a). ∎(c)
Comparison: #2 prop:barrier and QuantitativeBilinear.md put the cubes problem inside Q-DIFF with 5 or 6 unknown pairs (10–12 integer unknowns, bilinear). Symmetric Euler forms allow diagonal terms, which brings the count to 7.

**Proof of (d).** Run #27 §5 up to the point where, in each of finitely many accepted cosets, one must decide: does some u in u_0 + L·H^c(M;Z) satisfy u ∪ u = p_{c/2}(eta) in H^{2c}(M;Q) (the linear lower-coordinate conditions do not involve u and are decided separately)? Torsion in H^c contributes finitely many translates and does not affect the rational equation. If b_{2c} <= 1 this is #27's Grunewald–Segal step. If b_c <= 2, parametrize the free part of the coset by a in Z^{b_c}, b_c <= 2; choosing a basis of H^{2c}(M;Q) turns the condition into s = b_{2c} polynomials g_1,...,g_s in Q[a_1,a_2] of degree <= 2. If all g_k = 0, every a works. Otherwise let G = gcd(g_k), g_k = G h_k. Then V(g) = V(G) ∪ V(h_1,...,h_s), and V(h) is finite because the h_k have no common factor; it is computed by resultants and its integer points are checked. deg G <= 2: if deg G = 0, V(G) is empty; if deg G = 1, integer points on a line are a linear Diophantine problem; if deg G = 2, integer points on the conic (reducible: two lines; irreducible: one inhomogeneous binary quadratic) are decidable (Grunewald–Segal, or classical binary-quadratic theory). For b_c = 1 the same argument applies with one variable. ∎(d)

**Self-audit.** Smallest case c = 2, r = s = 1, Q = x^2: X = S^2 ∪_{K[iota,iota]} e^4, f_b reduces iff b is a square; for rank-2 bundles = complex line bundles L with c_1 = e: p_1 = c_1^2 = e^2 with e ∈ 2Z on the sphere (forced by stable triviality on S^2): 8K Q(x) = (2x)^2·2K: consistent. The potential false step is (L3) on the bottom spheres: it is what forces e(E) even and makes the factor 8 appear; it holds because f_b vanishes on W by construction. The second potential false step is sE = f_b in (<=): it needs [X/W, BSO] -> [X, BSO] to be a group homomorphism with the stated exactness, true for maps into an infinite loop space.

**Why new / searched.** H13 (the cutoff 2c alone) is KNOWN (Manin–Weinberger Thm 3.1; FibrewiseLifting.md Thm D). Grepped this repository and unpublished notes for b_c bounds, "three cubes" with immersion/bundle, "binary quadratic": ImmersionCutoffExtensions/Complexity.md treats m = 2c+1, b_1 = 1 with "quadratic part of rank <= 2" (NP), TwoQuadraticEquations.md treats b_1 = 2; neither states the (b_c, b_{2c}) profile, the b_c <= 2 decidability in every dimension, or the (7,5) cubes barrier.

**Weakest step.** (d) depends on #27 §5's Periodicity Lemma.

---

## R2. Immersions: b_c <= 2 is decidable in every dimension, and an immersion family encoding sums of three cubes (#27 x #2 Thm D)

**Theorem R2.** Let c >= 2 be even.
(a) For closed simply connected smooth m-manifolds M with b_c(M) <= 2 (any m), smooth immersibility in R^{m+c} is decidable.
(b) For every m >= 2c+2 there are a closed simply connected smooth m-manifold B_cubes and a computable family W_kappa (kappa in Z) of closed smooth manifolds, each homotopy equivalent to B_cubes, with W_kappa immersing in R^{m+c} iff kappa is a sum of three integer cubes.

**Status.** (a) CONDITIONAL on #27 §5 (Periodicity Lemma). (b) CONDITIONAL on #27 §§2–4 (the surgery steps under specialist review); given those, PROVED.

**Proof of (a).** The reduced stable normal bundle of M is computable from the smooth input (#27 §5, last paragraph; Manin–Weinberger §2.2). By Hirsch–Smale (codimension c >= 1) immersibility is equivalent to a rank-c representative of it. Apply R1(d). ∎
For m <= 2c+1 this is #27's own positive half; the new range is m >= 2c+2, where #27's hard instances therefore all have b_c >= 3.

**Proof of (b).** Compile the cubes system of R1(c) into an off-diagonal system by the frame device of #27 §1: left/right unknowns u_0, v_0, u_i, v_i for the wires 1, x, y, z, X, Y, Z; rows u_0 v_0 = 1; u_i v_0 - u_0 v_i = 0; u_X v_0 - u_x v_x = 0, same for Y, Z; u_x v_X + u_y v_Y + u_z v_Z = kappa. Over Z, u_0 v_0 = 1 forces u_0 = v_0 = ±1; the decoded wires s_i = u_i v_0 satisfy u_i v_l = s_i s_l, so the rows say s_X = s_x^2, etc., and s_x^3 + s_y^3 + s_z^3 = kappa; conversely a solution lifts with u_0 = v_0 = 1. This is one fixed off-diagonal integral quadratic system whose right sides are affine in kappa. #27 §§1–4 never use the specific meaning of the system: §1 builds X and f_kappa from any such system, §2 the test manifold N, §3 B = N#(-N) and the surgery realization V_kappa of the normal invariant, §4 the computable search. Their output is the family W_kappa := V_kappa with W_kappa immersing iff the system is solvable. ∎

**Self-audit.** Sign case w = -1 checked in R1(c); for the frame form, u_0 = v_0 = -1 gives s_i = -u_i and the same equations. Consistency with (a): W_kappa has b_c >= 14 > 2. Smallest kappa: kappa = 0, 1, 2 are sums of cubes (0, 1, 1+1+0), kappa = 4 is not (mod 9), so W_4 does not immerse — consistent with the mod-9 obstruction being visible on the bundle side as a congruence on the Euler class.

**Why new.** ImmersionCutoffExtensions encodes pairs of quadratics and log K3 surfaces at m = 2c+1; no immersion family for a named open Diophantine problem and no b_c bound in high dimension found.

**Weakest step.** Inheritance from #27 §§2–3 (surgery realization within a fixed homotopy type).

---

## R3. The #12 progression method for immersions: fixed homotopy type, periodic finite-coefficient data, completeness on every residue class (#27 x #12)

**Entries used.** #27 §§1–4 as above. #12 item 2 (exponent-D and RT probes constant on residue classes, c.e.-complete on every progression): we transfer the method, i.e. a parameter entering affinely so that bounded probes see only a residue, plus a progression-robust encoding.

**Theorem R3.** Let c >= 2 be even and m >= 2c+2. There are a closed simply connected m-manifold B and a computable family of closed smooth m-manifolds V_t with homotopy equivalences v_t: V_t -> B (t in N) such that:
(i) for every q >= 1 and every r, {t ≡ r (mod q) : V_t immerses in R^{m+c}} is Sigma^0_1-complete;
(ii) the marked normal class xi_t := (v_t^{-1})^* [nu_{V_t}] in KO~(B) is affine in t, xi_t = xi_0 + t zeta. Consequently, for every q, the marked integral normal Pontryagin classes reduced mod q, and the image of xi_t in KO~(B)/q, depend only on t mod q; all Stiefel–Whitney classes of V_t vanish; all Pontryagin numbers of V_t vanish.
Hence no procedure whose input is the homotopy type together with mod-Q characteristic data, for any fixed finite set of moduli Q, decides immersibility on this family. The same statements hold, unconditionally, for the complex-level family (X_0, f_{b(t)}) of R1(b).

**Status.** PROVED relative to #27 (inherits its review caveat); the complex-level version is unconditional (uses only R1(a)).

**Proof.** Take S' from (P) and the fixed off-diagonal system of R1(b) for S' (right sides b(t) = b^0 + t b^1, the only t-dependent row being the input row). Apply #27 §§1–4: f_t = q^*(sum_j (8K b_j(t)/D) alpha_j) = f^0 + t f^1 in [X, BSO]; #27 §3 gives [nu_{V_t}] = v_t^* H^* [f_t], so xi_t = H^* f^0 + t H^* f^1. (i): V_t immerses iff t in S' (#27), and (P). (ii): by (L6), p(f_t) = 1 + sum_j 8K b_j(t) sigma_j exactly, so (v_t^{-1})^* p(nu_{V_t}) = H^* p(f_t), whose reduction mod q depends on b(t) mod q, hence on t mod q; the KO-statement follows from affineness. Stiefel–Whitney: w(f_t) is pulled back from ∨S^{2c}, where w is additive on each sphere and the coefficient 8K b_j/D is divisible by 8 (D | K), so w(f_t) = 1; B is stably framed, so w(V_t) = 1. Pontryagin numbers: every normal Pontryagin class of V_t is pulled back along H∘v_t from X of dimension 2c < m, so every product of degree m vanishes; tangential classes are inverse to normal ones rationally, so tangential numbers vanish too. The last sentence: each fixed residue class mod lcm(Q) is Sigma^0_1-complete while the probe is constant on it. ∎

**Contrast (from ImmersionCutoffExtensions/Complexity.md, read).** Fixing the homotopy type and the rational Pontryagin classes leaves finitely many stable classes, so immersibility becomes decidable. R3 shows that replacing "rational" by "mod q for any bounded set of q" does not suffice, and one family serves every modulus simultaneously.

**Self-audit.** The point to check is that the parameter enters only through f_t and not through B or the surgery data: B, N, H are fixed (#27 §4 "fixed finite constants for each dimension pair"), and t enters only through the normal invariant. The surgery output V_t varies, but its marked stable normal class is exactly v_t^* H^* f_t (#27 §3). Pontryagin classes of a stable class are well defined, so no 2-torsion ambiguity enters (ii) for normal classes.

**Why new.** #12 proves this pattern for Nil extension; #27 and ImmersionCutoffExtensions do not contain a progression or mod-q statement (grep "progression" in those folders: none).

**Weakest step.** Inheritance from #27 §§2–3.

---

## R4. The #12 progression method for Theorem E: periodic finite probes on the fixed-pair hard family (#2 Thm E/D x #12)

**Entries used.** #2 Theorem E(2b) with Proposition top:prop:reduction (lines 2959–3096; the right sides enter as [h_q] = rho(sum_k c_kq [T_k] - sum a^q_ij [phi_ij]) in pi_d(X_0) with X_0 independent of c), Theorem D(1)/thm:oneparam (fixed a^q_ij, c_q = c^0_q + t c^1_q; proof valid for any c.e. set). #12 item 2/3 pattern.

**Theorem R4.** Let Y be a simply connected finite simplicial complex that is not a rational H-space, d = d_0(Y). There are a finite wedge of spheres A_Y, a simplicial map f_Y: A_Y -> Y and computable simply connected complexes X_t ⊇ A_Y (t in N) with dim X_t = cd(X_t, A_Y) = d+1 such that:
(i) for every q >= 1 and r, {t ≡ r (mod q) : f_Y extends over X_t} is Sigma^0_1-complete;
(ii) for every path-connected space Z and map psi: Y -> Z such that e·pi_d(Z) = 0 for some e >= 1 (for instance Z with finite pi_d), whether psi∘f_Y extends over X_t depends only on t mod e.

**Status.** PROVED (relative to #2 as written).

**Proof.** Apply thm:oneparam to B = B_Y with the c.e. set S' of (P): the proof there builds the gate system for "P(z_0, z) = 0, D(z_i, y_i) = 0, z_0 = t" for any c.e. set given by a DPRM polynomial, and yields fixed r, s, a^q_ij and c_q(t) = c^0_q + t c^1_q with I_t solvable iff t in S'. Let X_t = X(I_t) from Prop top:prop:reduction; (A_Y, f_Y) and X_0 (the complex before the (d+1)-cells) are the same for all t, because X_0 depends only on r, s and the a^q_ij. (i) follows from the proposition (f_Y extends over X_t iff I_t solvable), Lemma top:lem:ce (c.e.) and (P). (ii): up to homotopy rel X_0, X_t = X_0 ∪_q e_q with [h_{q,t}] = [h_{q,0}] + t·rho·sum_k c^1_kq [T_k]. psi∘f_Y extends over X_t iff some extension G: X_0 -> Z of psi∘f_Y satisfies G_*[h_{q,t}] = 0 for all q (X_0 is simply connected, so free versus based classes does not matter). As G|_{T_k} = psi∘f_Y|_{T_k} represents psi_* ĝ_k, G_*[h_{q,t}] = G_*[h_{q,0}] + t·rho·sum_k c^1_kq psi_* ĝ_k, which depends only on t mod e. The set of admissible G does not depend on t. ∎

**Self-audit.** Check that the realization of h_q as a pinch map with sum_k |rho c_kq| spheres (which grows with t) does not matter: extendability is a homotopy invariant of the attaching map, and the proposition itself replaces X by the CW complex X_0 ∪ e_q. Smallest example Y = S^2 (d = 3, threshold 4): Z = K(Z/e, 3)-type targets with psi the composite through a class in H^3(S^2;-) = 0 give trivial probes; Z = P_3(S^2) with pi_3 = Z is excluded (infinite exponent), as it must be, since that probe is the whole problem.

**Why new.** #2 states Theorem E, D(1) and the fixed pair, but no progression or finite-probe statement; #12 proves such statements only for its Nil family. Grep of this repository for "progression" with "Theorem E"/"fixed pair": none.

**Weakest step.** Relies on the exact form of [h_q] in Prop top:prop:reduction (read in source).

---

## R5. Number-field nilmanifold targets for one Dehn-filling family (#12 x #2 Thm C)

**Entries used.** #12: "for any affine finitely presented S -> A^1_Z there is a choice of E and the two fixed marked values such that for every n in Z the relative representation scheme of M_n is SL_2 x S_n x A^{2+3b}_Z ... natural on every commutative coefficient ring" (statement and proof sections "A closed source with two central observables", "Put the varying parameter in a surgery slope", read); items 1–2 (hyperbolicity, volumes, exponent-D and RT congruences). #2 Theorem C(3) and the proof of thm:oneparam: Z = {x in O_F : exists y D(x,y) = 0} with D an integer-coefficient system, by Koymans–Pagano [KP, Thm 1.2] (classical results for small degree, Theorem C(5)).

**Theorem R5.** Let K be a number field of degree d, H_K = H(O_K) (the Heisenberg group over O_K, multiplication as in #12), N_K = H(O_K) \ H(O_K ⊗ R), a closed aspherical nilmanifold of dimension 3d. There are a compact orientable three-manifold E with one torus boundary and complete finite-volume hyperbolic interior, a meridian–longitude basis (mu, lambda), a fixed embedded based bouquet of two circles in int E and a fixed map of it to N_K (first circle to the central circle s -> Z(s·1), s in [0,1]; second circle constant) such that, for M_n = E(mu lambda^n):
(i) extension of the fixed map over M_n is Sigma^0_1-complete on the sufficiently large members of every positive arithmetic progression;
(ii) #12 items 1–2 hold verbatim for this family (M_n closed hyperbolic for large n with eventually increasing volume; marked exponent-D quotients and RT invariants of modular categories with twist order dividing D constant on residue classes mod D).

**Status.** PROVED relative to #12 (written proof) and [KP] (the input #2 uses for Theorem C).

**Proof.** Let S' be as in (P), S' = {n : exists z in N^k, P(n,z) = 0}, and let Z = {x in O_K : exists y in O_K^N, D(x,y) = 0}. Define the affine finitely presented S -> A^1_Z = Spec Z[T] by the variables w_{ia} (1 <= i <= k, 1 <= a <= 4), y_{ia} in N copies, and the equations D(w_{ia}, y_{ia}) = 0 and P(T, (sum_a w_{ia}^2)_i) = 0. For n in Z, S_n(O_K) ≠ ∅ iff there are integers w_{ia} (forced by D) with P(n, sum_a w_{ia}^2) = 0 iff n in S' (Lagrange four squares). Apply #12's general statement to S: for every commutative ring R and n in Z, the set of rho: pi_1(M_n) -> H(R) with rho(lambda) = Z_R(1) and rho(d) = 1 is naturally SL_2(R) x S_n(R) x R^{2+3b}. For R = O_K it is nonempty iff n in S' (SL_2(O_K) is nonempty). H(O_K ⊗ R) ≅ R^{3d} is a simply connected nilpotent Lie group, hence contractible, and H(O_K) is a cocompact lattice (O_K is a lattice in O_K ⊗ R), so N_K is a K(H(O_K),1). The path s -> Z(s·1) from the identity to Z(1) projects to a loop representing the central element Z(1). As in #12 ("The marked homomorphisms classify relative homotopy classes of extensions"), maps M_n -> N_K extending the fixed bouquet map correspond to homomorphisms extending the marked values: lift to universal covers and extend equivariantly over relative cells using contractibility of the target cover. So the fixed map extends over M_n iff n in S'. (i) follows from (P) (finite modifications for small n). (ii) concerns only E and M_n, which are as in #12. ∎

**Self-audit.** Points checked in #12: the frame normalization (anchor matrix of determinant one, SL_2(R) factor), the slope twist g -> Z_R(n chi(g)) rho(g), and the unique central lifts all work over an arbitrary commutative ring; #12 says so explicitly. Item 3 of #12 (compatible extensions into every finite quotient) is not claimed here, since the KP-derived S need not have points modulo every N. For K = Q this is #12 itself.

**Why new.** #12 and this repository contain no nilmanifold target other than the integer Heisenberg one (grep "number field|O_K|ring of integers" in NilDehnFilling: none).

**Weakest step.** Use of [KP] (as in #2) for Diophantine definability of Z over O_K for arbitrary K.

---

## R6. One hyperbolic exterior whose Nil-extension problem is the sums-of-three-cubes problem (#12 x #2 Thm D)

**Entries used.** #12 general statement (as in R5) with R = Z and R = Z/9; #2 Theorem D(5) (three cubes as the barrier for small profiles).

**Theorem R6.** There are E, (mu, lambda) and a fixed marked bouquet map to the integral Heisenberg nilmanifold as in #12 such that for every n in Z, with M_n = E(mu lambda^n):
(i) the fixed map extends over M_n iff n is a sum of three integer cubes;
(ii) the marked map has a compatible extension into the finite quotient H(Z/9) iff n ≢ ±4 (mod 9);
(iii) the conjecture "every n ≢ ±4 (mod 9) is a sum of three integer cubes" is equivalent to: for this E, extension over M_n is decided, for every n, by the single finite probe H(Z/9).
In particular deciding extension on this one family is Turing-equivalent to deciding sums of three cubes.

**Status.** PROVED relative to #12.

**Proof.** Take S = Spec Z[T, x, y, z]/(x^3 + y^3 + z^3 - T). By #12, marked homomorphisms pi_1(M_n) -> H(R) form SL_2(R) x S_n(R) x R^{2+3b} for every ring R. R = Z gives (i) via the classification of extensions into the aspherical target (#12). R = Z/9: marked homomorphisms into H(Z/9) (reduction of the marked values) exist iff S_n(Z/9) ≠ ∅; cubes mod 9 are {0, 1, 8}, whose three-fold sums are all residues except ±4, giving (ii). (iii): if the conjecture holds, then n ≢ ±4 implies extension, and n ≡ ±4 excludes it by (ii); conversely if the H(Z/9)-probe decides extension, then n ≢ ±4 gives extension, hence n is a sum of three cubes by (i). ∎

**Self-audit.** Consistency with #12 item 2: the H(Z/9) answer depends only on n mod 9, as it must for an exponent-9 probe. #12 item 3 (all finite quotients compatible) fails for this S, as expected, because S has a local obstruction at 9. Small cases: n = 3 (1+1+1) extends; n = 4 does not, detected mod 9.

**Why new.** Barrier statements in #2 and QuantitativeBilinear.md are about bilinear images; no 3-manifold or Dehn-filling family is attached to the cubes problem in this repository (grep "three cubes" + "Dehn"/"Nil": none).

**Weakest step.** None beyond #12 itself; mathematically it is a specialization, recorded because it converts #2's barrier into a single fixed geometric family with an exact local probe.

---

## Near-misses and sketches (details in the candidate log)

- H3 (Halperin x fibrewise threshold): #8's degree bound gives TNCZ and hence hypothesis (F1) of FibrewiseLifting Theorem F, but base twisting by V-linear terms breaks (F2) (projective bundles of rank-3 bundles: Dy = x^3 + c_2 x + c_3). A correct statement would need the base to be (2 d_min - 1)-connected, where Halperin is no longer needed.
- H14b (b_c = 3): two quadrics in three integer variables cut out curves of genus <= 1; integral points are effective (Siegel; Baker–Coates), so RED_c with b_c = 3 is very likely decidable (conditional on #27 §5); component bookkeeping over number fields not written. SKETCH.
- H9 (#14 x #13): the rank of E/k is computable from a D_3 oracle, but the covering curves are already smooth projective, so #14 adds nothing; folklore.
