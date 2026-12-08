# Adams-equivariant objects on the q-line: every fixed point must be a leg

Status: written argument, not independently audited; the main conjectures (abc, ERH, ...) remain OPEN. This
package proves no main conjecture. It tests precise candidate definitions of an "absolute self-product of Spec O_F
with Frobenii F_m and a derivation N satisfying N F_m = m F_m N" (the structure proposed in the reconstruction
AlpogeCommonProofReconstruction / AbsoluteShtukaRequirementsAndCandidates of the announcement by L. Alpöge and
coauthor, announced December 2026, statements only, alpo.ge/statements_only.tar.gz) and proves which of four
interface axioms (Trace, Riemann–Roch, Cartier, Kodaira–Spencer) can and cannot hold.

Tags: PROVED (complete argument here), KNOWN (cited), KILLED (obstruction proved), OPEN.

Notation. F a number field, S = Spec O_F. Adams operations F_m (m >= 1): the ring endomorphisms q -> q^m of Z[q],
Z[q^{+-1}], Z[[q-1]], Z((q)), and of the Habiro ring

    H = lim_n Z[q] / ((q;q)_n),     (q;q)_n = (1-q)(1-q^2)...(1-q^n).

theta = q d/dq. Delta = {q = 1}, a copy of S. [m]_q = (q^m - 1)/(q - 1). Phi_n the n-th cyclotomic polynomial,
C_n = {Phi_n(q) = 0} = Spec O_F[zeta_n]-type curve. F_m^{-1}(Delta) = {q^m = 1} = union of C_d over d | m, and
C_1 = Delta.

---

## 0. The three objects

**O1 (Habiro line).** H tensor O_F (or Z[q] tensor O_F) with the F_m and theta.

Lemma 0.1 (PROVED). F_m and theta extend continuously to H, and theta F_m^* = m F_m^* theta.

Proof. F_m((q;q)_n) = prod_{i <= n} (1 - q^{mi}) is divisible by (q;q)_n because 1 - q^i divides 1 - q^{mi};
so F_m preserves each ideal I_n = ((q;q)_n). For theta: (q;q)_{2n} = [2n choose n]_q (q;q)_n^2 with the Gaussian
binomial in Z[q], so I_{2n} is contained in I_n^2, and by the Leibniz rule theta(I_n^2) is contained in I_n. Hence
theta(I_{2n}) is contained in I_n and theta is continuous. The relation theta(f(q^m)) = q m q^{m-1} f'(q^m) =
m (theta f)(q^m) is the chain rule on Z[q] and extends by continuity. QED

KNOWN (Habiro 2004, Cyclotomic completions of polynomial rings): H -> Z[[q-1]] is injective, and so is
H -> Z[zeta_n][[q - zeta_n]] for every n.

**O2 (Borger torus).** G_m x G_m = Spec Z[x^{+-1}, y^{+-1}], the F_1-product of two copies of the F_1-model of
G_m (this product, unlike Spec Z x_{F_1} Spec Z, does not collapse), with Delta = {y = x} and graphs
Gamma_m = {y = x^m}.

**O3 (Tate object).** Spec Z((q)) (or Spf Z[[q]]) with the F_m, theta, and the Tate curve E_q.

---

## 1. Theorem A: a regular fixed point forces commuting Frobenii, which H^1 does not have

**Setting.** Let Y be a scheme (or formal scheme, or locally ringed space) over Q with endomorphisms F_m for m in
a multiplicative monoid M, F_m F_n = F_mn, and a Q-point s of Y fixed by every F_m. Let E be a vector bundle on Y
with, for each m in M, a map phi_m : F_m^* E -> E defined on an open U_m containing s, satisfying the cocycle
relation phi_mn = phi_m o F_m^* phi_n wherever both sides are defined.

**Lemma A.1 (PROVED).** The fibre maps Phi_m := s^* phi_m in End(E_s) satisfy Phi_mn = Phi_m Phi_n = Phi_n Phi_m.

Proof. Since F_m(s) = s lies in U_n, F_m^* phi_n is defined at s and s^*(F_m^* phi_n) = (F_m o s)^* phi_n =
s^* phi_n = Phi_n; also (F_m^* E)_s = E_{F_m(s)} = E_s. So restricting phi_mn = phi_m o F_m^* phi_n to s gives
Phi_mn = Phi_m Phi_n, and since mn = nm the same with m and n exchanged. QED

**Theorem A (PROVED, modulo the KNOWN inputs cited).** Let A/Q be an elliptic curve, V = H^1_dR(A/Q), and let P
be a set of primes of good reduction. Suppose given pairwise commuting Q-linear maps Phi_p in End(V), p in P,
such that Phi_p has the characteristic polynomial T^2 - a_p T + p of the crystalline Frobenius of A at p (this
holds in particular if Phi_p tensor Q_p equals the crystalline Frobenius under the Berthelot–Ogus isomorphism
V tensor Q_p = H^1_cris(A_{F_p}/Z_p)[1/p]). Then:

(a) all the imaginary quadratic fields K_p = Q(sqrt(a_p^2 - 4p)), p in P, coincide;
(b) if A has CM, P contains at most one prime >= 5 that is inert in the CM field, so P has upper density <= 1/2;
(c) if A has no CM, P has density 0.

Inputs: crystalline char poly (Katz–Messing 1974; for elliptic curves classical via Dieudonné theory); Hasse bound;
Serre's open image theorem (1972) and the Chebotarev density theorem.

Proof. (a) By Hasse, D_p = a_p^2 - 4p < 0, so T^2 - a_p T + p is irreducible over Q and Phi_p is not scalar.
A 2 x 2 matrix with irreducible characteristic polynomial is cyclic, so its commutant in End(V) is the
2-dimensional algebra Q[Phi_p], a field isomorphic to K_p. If Phi_p' commutes with Phi_p, then Phi_p' lies in
Q[Phi_p] and is not scalar, so Q[Phi_p'] = Q[Phi_p] (both 2-dimensional), hence K_p' = K_p.

(b) Let A have CM by the imaginary quadratic field K. For a good prime p >= 5 inert in K, A has supersingular
reduction and a_p = 0 (a_p is divisible by p and |a_p| < 2 sqrt p < p), so K_p = Q(sqrt(-p)). For two distinct
such primes p, p', the quotient (-p)/(-p') is not a square in Q (it has odd valuation at p), so K_p and K_p' differ.
For a good prime p split in K, K_p = K (the Frobenius is a generator of an ideal of norm p in O_K); and
Q(sqrt(-p)) = K would force p to ramify in K, so an inert p >= 5 never has K_p = K. By (a), P therefore consists of
split primes, finitely many primes that are < 5 or ramified in K, and at most one inert prime >= 5; or of at most one inert prime >= 5 and finitely many such primes. Split primes
have density 1/2.

(c) Fix an imaginary quadratic field K with discriminant d_K. If K_p = K then D_p lies in d_K (Q_l^*)^2 for every
prime l. By Serre's theorem the image G of Gal(Qbar/Q) in GL_2(Zhat) is open; so G contains a subgroup of the form
U_T x prod_{l not in T} GL_2(Z_l) for a finite set T and open subgroups U_l (l in T). Let L be a finite set of odd
primes outside T. Every coset of this subgroup in G projects onto prod_{l in L} GL_2(Z_l), so the Haar measure of
{g in G : disc(g) in d_K (Q_l^*)^2 for all l in L} is at most prod_{l in L} c_l, where c_l is the largest Haar
measure of a set {g in GL_2(Z_l) : disc(g) lies in one fixed square class}. Reducing mod l, the elements of
GL_2(F_l) with non-zero discriminant split into those with square and non-square discriminant (split and non-split
semisimple), each of proportion 1/2 + O(1/l), and the discriminant's square class is constant on the residue
class of an element with unit discriminant; so c_l <= 1/2 + O(1/l). Since disc(Frob_p) = D_p, Chebotarev gives
that {p : K_p = K} has upper density <= prod_{l in L} c_l, which tends to 0 as L grows. By (a), P lies in one such
set. QED

Remark A.2 (the converse, abelian case). If A is defined over a number field F containing its CM field K, the
Frobenius elements are values of the Hecke character of A, lie in K = End(A) tensor Q acting F-linearly on
H^1_dR(A/F), and commute. So commuting fibre Frobenii exist exactly in the abelian (CM over F) case, and the
obstruction in Theorem A is the non-abelian Galois image. (The F-version of (a), (c) for primes of F of degree 1 goes
through the same way choosing l split completely in F; not written in detail here.)

**Corollary A.3 (KILLED: a global Habiro/q-de Rham Frobenius on H^1 regular at q = 1).** Let Y be any of the
q-line objects (Z[q], Z[q^{+-1}], H, Q[[q-1]], over Q), with the Adams operations F_p, and s the Q-point q = 1,
fixed by all F_m. Let E be a vector bundle on Y with fibre E_s = H^1_dR(A/Q) for an elliptic curve A/Q, and maps
phi_p : F_p^* E -> E (p in P) satisfying the cocycle relation, with s^* phi_p tensor Q_p equal to the crystalline
Frobenius. Then, by Lemma A.1 and Theorem A, the set of p in P for which phi_p is regular at s has density 0
(no CM) or upper density <= 1/2 (CM). In particular the q-de Rham pattern "phi_p regular outside C_p = {[p]_q = 0}"
cannot hold globally for a set of primes of positive density (no CM) or density > 1/2 (CM): C_p meets Delta only in
the closed point (p, q - 1), so such phi_p would be regular at the Q-point q = 1.

Consequences.
1. "Legs at q = 1" in the candidate definition is not a choice but forced: for almost every m, the locus where phi_m
   fails to be an isomorphism must contain Delta itself (over Q), not only F_m^{-1}(Delta) minus Delta.
2. This is consistent with what is known: p-adically, q-crystalline Frobenius is regular at q = 1 and restricts to
   crystalline Frobenius (one prime at a time, no rational structure); the Habiro ring of a number field
   (Garoufalidis–Scholze–Wheeler–Zagier, arXiv 2412.04241) glues expansions at roots of unity "after applying a
   Frobenius", i.e. Frobenius relates different completions rather than acting as an endomorphism with a regular
   fixed point; and the q-Hodge complexes of Wagner (arXiv 2510.04782) descend q-de Rham cohomology to H using a
   q-Hodge filtration, not a global Frobenius. Theorem A explains why no such global Frobenius on H^1 can exist.
3. The same applies at any other common fixed point: on P^1 the only points fixed by all F_m are q = 0, 1, infinity
   (q^2 = q). At q = 0 and q = infinity the natural H^1 is the degenerate (multiplicative) one, with commuting
   Frobenius eigenvalues 1 and m (see Section 5), which is the abelian case of Remark A.2.

---

## 2. Proposition B: the only Adams-compatible derivation is theta, and it is transversal to Delta

**Proposition B (PROVED).** Let R be Z[q] or Q[q], or Q[[q-1]] / Z[[q-1]] / H with D required to be continuous.
If D is a derivation of R with D o F_m^* = m F_m^* o D for one m >= 2, then D = c theta for a constant c.

Proof. D is determined by g = D(q) (on polynomials directly; on the completions by continuity and density of
Z[q]). Applying the relation to q: D(q^m) = m q^{m-1} g(q) and m F_m^*(D q) = m g(q^m), so

    g(q^m) = q^{m-1} g(q).

Polynomial case: comparing degrees, m deg g = m - 1 + deg g, so deg g = 1 (or g = 0); writing g = a + b q gives
a = a q^{m-1}, so a = 0 and g = b q. Completed case: q is a unit; put k = g/q, then k(q^m) = k(q). Write
k = sum_j a_j t^j with t = q - 1; F_m^*(t) = (1+t)^m - 1 = m t + O(t^2). If j >= 1 is the least index with
a_j != 0, comparing the coefficients of t^j gives a_j m^j = a_j, impossible for m >= 2. So k is a constant c and
g = c q. For H use the injection H -> Z[[q-1]]. QED

**Corollary B.1.** In the candidate definition, "N = the residue of the log-connection along Delta, with
N F_m = m F_m N" cannot be realised on the q-line: theta(q - 1) = q is a unit at Delta, so theta is transversal to
Delta and has no residue there, and no non-zero derivation tangent to Delta satisfies the Adams relation.

**Lemma B.2 (PROVED).** The logarithmic derivation along Delta, D_Delta = (q-1) d/dq, satisfies

    D_Delta o F_m^* = u_m F_m^* o D_Delta,     u_m = m q^{m-1} / [m]_q,

with u_m a unit near Delta and u_m(1) = 1, poles exactly on F_m^{-1}(Delta) minus Delta.

Proof. D_Delta(f(q^m)) = (q-1) m q^{m-1} f'(q^m) and F_m^*(D_Delta f) = (q^m - 1) f'(q^m); the ratio is
m q^{m-1}(q-1)/(q^m-1) = u_m, and [m]_q(1) = m. QED

So along Delta the Fontaine-type weight shift (the factor m) disappears; Fontaine's relation N phi = p phi N for
(phi, N)-modules is the residue relation of u d/du at the fixed point u = 0 of u -> u^p, which on the q-line is the
point q = 0 (the cusp of Section 5), not q = 1.

---

## 3. Proposition C: Adams-fixed first-order q-deformations have zero Kodaira–Spencer class

Let X -> S' be smooth and proper, S' = Spec O_F[1/N]. The first-order neighbourhood of Delta in the q-line is
S'[eps] = Spec O_F[1/N][q]/(q-1)^2, eps = q - 1. Deformations X_eps of X over S'[eps] are classified, with the
trivial deformation as base point, by kappa in H^1(X, T_{X/S'}) (a finitely generated O_F[1/N]-module).

**Proposition C (PROVED).** F_m acts on S'[eps] by eps -> (1+eps)^m - 1 = m eps, hence on deformation classes
by kappa -> m kappa. If F_m^* X_eps is isomorphic to X_eps by an isomorphism restricting to an automorphism sigma
of X, then sigma_* kappa = m kappa. If sigma = id, then (m-1) kappa = 0, so kappa is torsion, and kappa = 0 for
m = 2. If X is a curve of genus >= 2 (Aut(X) finite, sigma^r = id), then (m^r - 1) kappa = 0, so kappa is torsion.

Proof. Pulling back a first-order deformation along the base map eps -> lambda eps multiplies its class by lambda
(the class is the image of the generator of eps O/eps^2 under the Kodaira–Spencer map). QED

**Corollary C.1.** A Kodaira–Spencer class "read off in the q-direction at Delta" from an object on which some
Adams operation acts with Delta regular is torsion. Hence a non-zero absolute Kodaira–Spencer map (axiom A4) again
requires Delta to be a leg (phi_m singular along Delta). Theorems A and C point the same way from the two jobs
(Frobenius for Stepanov, Kodaira–Spencer for Szpiro).

---

## 4. The Trace and Cartier axioms on O1 and O2

**Proposition D (PROVED; an identity).** For n >= 2, Lambda(n) = sum_{1 <= a <= n, (a,n)=1} log|2 sin(pi a/n)|,
hence

    psi(x) = sum_{2 <= n <= x} sum_{(a,n)=1} log|2 sin(pi a/n)|.

On P^1_{O_F}, with the principal arithmetic divisor Delta-hat = (div(q - 1), -log|q - 1|^2), the arithmetic
intersection (Delta-hat . C_n) = 0 for all n >= 2: the finite part log #Z[q]/(q - 1, Phi_n) = log Phi_n(1) =
Lambda(n) cancels the archimedean part -sum log|zeta - 1| = -Lambda(n) (product formula for the element
zeta_n - 1 of Q(zeta_n)).

Proof. Phi_n(1) = prod (1 - zeta), |1 - e(t)| = 2|sin pi t|, and Phi_n(1) = p if n = p^k, 1 otherwise. QED

Verdict on A1 for O1: holds, but the finite part is the identity log n = sum_{d | n} Lambda(d) (Lefschetz series
-zeta'(s) for all of F_n^{-1}(Delta) minus Delta, -zeta'/zeta(s) for the primitive parts), and the full Arakelov
intersection is 0. The RH content of any estimate of psi obtained on O1 is an estimate of the Farey sum above with
error O(x^{1/2+eps}), which is RH itself (kin to Franel–Landau). No content is gained. (The same conclusion was
reached independently in a companion write-up on the Stepanov route; recorded here for the construction verdict.)

**O2 verdict.** Delta . Gamma_m = Spec Z[x]/(x^{m-1} - 1) = mu_{m-1}, finite flat of rank m - 1: Stepanov's count on
O2 is exact and equals #G_m(F_q) - type data N(m) = m - 1 (KNOWN: the F_1-zeta of G_m; Soulé, Kapranov–Smirnov,
Connes–Consani). A genuine self-product with graphs of Frobenius exists here, but it is the genus-0 torus: no prime
information. KILLED as the surface for Stepanov on Spec Z.

**Proposition E (PROVED).** On O1, for g_i, f_i in Z[q] and h = sum_i g_i F_m^* f_i,

    theta^k h = sum_i sum_j C(k, j) theta^{k-j}(g_i) m^j F_m^*(theta^j f_i),

so theta^k h = sum_i theta^k(g_i) F_m^* f_i mod m Z[q]; for m = p^r this is, modulo p, Bombieri's identity for the
curve G_m over F_p. Archimedeanly, on |q| = 1, ||F_m^* f|| = ||f|| and Bernstein's inequality gives
||theta^k F_m^* f|| <= (m deg f)^k ||f||: the factor m^k is exactly the degree growth, no saving.

Verdict on A3 for O1: the Cartier relation holds exactly; its vanishing content is p-adic at p | m (Bombieri over
F_p, one prime at a time) and is cancelled at infinity by the product formula (this matches the independent
"product-formula neutrality" obstruction recorded in a companion obstruction note). An integrality-plus-size use of it is a
Gelfond–Schnirelman–Nair argument; KNOWN barrier: such arguments give liminf psi(x)/x >= -log t_Z([0,1]) at best,
and 0.4213 < t_Z([0,1]) < 0.4232 with 0.4213 > 1/e (integer Chebyshev constant; Gorshkov, Montgomery's Ten Lectures,
Borwein–Erdélyi, Pritsker 2005), so they cannot reach the prime number theorem constant. That every O1-Stepanov
argument reduces to this framework is a heuristic, not proved.

A2 for O1: arithmetic Riemann–Roch / Hilbert–Samuel on P^1_Z is KNOWN (Gillet–Soulé), but O1 has no graph of
Frobenius to which the needed divisor O(a Delta + b Gamma_{F_x}) refers; on O2 the graphs exist but the count is
m - 1. Not realisable in the needed shape on either.

---

## 5. The Tate object O3: a genuine global (phi_m, N)-structure, with no global points

**Proposition F (KNOWN ingredients, assembled).** Over Z((q)), the Tate curve E_q has the canonical subgroup
mu_m and E_q / mu_m = E_{q^m} = F_m^* E_q (Katz 1973, Appendix 1; Katz–Mazur Ch. 8). Let psi_m : E_q -> F_m^* E_q
be the quotient map and phi_m = psi_m^* : F_m^* H -> H on H = H^1_dR(E_q / Z((q))). Then:

1. phi_mn = phi_m o F_m^* phi_n (the composite of the quotients by mu_m then mu_n is the quotient by mu_mn);
2. with N = Gauss–Manin derivative along theta, N phi_m = m phi_m F_m^* N (an isogeny is horizontal, and the
   pull-back connection satisfies N(F_m^* s) = m F_m^*(N s) because dF_m(theta) = m theta);
3. phi_m is an isomorphism after inverting m (dual isogeny): the legs are the primes dividing m, vertical, not a
   horizontal locus;
4. Kodaira–Spencer: KS(omega_can^2) = dq/q, an isomorphism omega^2 = Omega^1_{Z[[q]]}(log q = 0) (Katz, p-adic
   properties of modular schemes, A1.3.18);
5. at the fixed point q = 0 the residue of N is the nilpotent monodromy and phi_m acts on the limit with
   eigenvalues 1 and m: the degenerate, abelian case of Theorem A.

So all four requirements of shape (Frobenius family with cocycle, Cartier relation with the factor m, non-zero KS
with log pole) are met globally over Z by O3.

**Lemma F.1 (PROVED).** Every ring homomorphism Z[[q]] -> O_F sends q to 0.

Proof. For every k in Z, 1 + kq is a unit of Z[[q]], so 1 + kc is a unit of O_F, c the image of q. If c != 0,
N_{F/Q}(1 + kc) is a non-constant polynomial in k (its leading term is N(c) k^{[F:Q]}), so it equals +-1 for only
finitely many k. Hence c = 0. QED

So O3 has no non-degenerate global points: an elliptic curve E/O_F appears on O3 only locally, through its Tate
parameters q_v at places v where |q_v|_v < 1: every archimedean place (q = e^{2 pi i tau}) and the places of split
multiplicative reduction. KNOWN (Tate; Silverman, Advanced Topics, Ch. V): ord_v(q_v) = ord_v(Delta_min) at
multiplicative places. So for semistable E/F,

    log N(Delta_min) = sum_{v bad} ord_v(q_v) log N(v),

and Szpiro's conjecture reads: the adelic Tate parameter of E cannot be small at only few places (sum over bad v of
log|q_v|_v^{-1} <= (6 + eps) sum over bad v of log N(v) + C). This is a reformulation, not progress. Caution
(KNOWN): an inequality derived by comparing the Tate parameters q_v across different "copies" of such an object is
the architecture of Mochizuki's inter-universal Teichmüller theory, and the Scholze–Stix objection concerns exactly
how such identifications are made; any use of O3 for Szpiro must specify how the local points are glued.

---

## 6. Verdict table and the corrected definition

| axiom | O1 Habiro line | O2 Borger torus | O3 Tate object |
|---|---|---|---|
| Frobenius family with cocycle | yes (F_m on H, Lemma 0.1) | yes | yes, on H^1 of E_q (Prop. F) |
| A1 Trace | holds; tautological (Prop. D) | count m - 1, genus 0 | not applicable |
| A2 Riemann–Roch in the needed shape | no graph of Frobenius | exact, no content | not applicable |
| A3 Cartier N F_m = m F_m N | holds with N = theta only (Prop. B, E); p-adic content only | holds | holds (Prop. F.2) |
| A4 KS non-zero | residue along Delta undefined (Cor. B.1); Adams-fixed q-deformations have torsion KS (Prop. C) | none | KS iso (Katz), but no global points (Lemma F.1) |
| H^1 of an elliptic curve over Q, Frobenius regular at a fixed point | KILLED (Thm A, Cor. A.3) | n/a | only degenerate fibre |

Corrected candidate definition (OPEN whether non-trivial examples exist). An absolute shtuka of rank r over
O_F[1/N] is a finite projective module E over H tensor O_F[1/N] with a theta-connection nabla and isomorphisms
phi_m : F_m^* E [1/(q^m - 1)] -> E [1/(q^m - 1)] (legs on all of F_m^{-1}(Delta), Delta included, as forced by
Theorem A), with phi_mn = phi_m o F_m^* phi_n and nabla phi_m = m phi_m F_m^* nabla; the Hodge filtration on
E|_Delta is the relative position of E and phi_m(F_m^* E) along Delta (Breuil–Kisin pattern), and the Kodaira–Spencer
map is the theta-derivative of this lattice at Delta (Griffiths transversality of a q-Hodge filtration in Wagner's
sense). Precise open lemma: for H^1 of a stable curve X/O_F of genus >= 1, such (E, nabla, phi_m) exists and its
Kodaira–Spencer map at Delta is non-zero with degree log|D_F| + sum_{bad} log N(l) + O(1). Theorem A and
Proposition C show that this lemma cannot be satisfied by any version in which Delta is not a leg.

## 7. The three steps most likely to be wrong

1. Theorem A(c): the bound c_l <= 1/2 + O(1/l) and constancy of the square class on residue classes are standard but
   written briefly; the density-zero statement is also in the literature (Serre 1981, Frobenius fields), cited from
   memory.
2. Corollary A.3 assumes the p-adic compatibility is with crystalline Frobenius at q = 1; a construction normalising
   Frobenius differently at Delta (e.g. a twist by a non-commuting automorphism) is not covered by Lemma A.1 as
   stated (the cocycle relation itself forces commutation, so such a twist must break the cocycle).
3. Proposition F.2 identifies the pull-back connection factor m via dF_m(theta) = m theta; the sign/normalisation
   of the Gauss–Manin derivative on the Tate curve is standard but not rechecked against Katz's conventions.

## References

L. Alpöge and coauthor, announcement and statements, December 2026 (statements only), alpo.ge/statements_only.tar.gz.
K. Habiro, Cyclotomic completions of polynomial rings, Publ. RIMS 40 (2004).
S. Garoufalidis, P. Scholze, C. Wheeler, D. Zagier, The Habiro ring of a number field, arXiv 2412.04241.
F. Wagner, q-Hodge complexes over the Habiro ring, arXiv 2510.04782.
A. Connes, C. Consani, On the absolute geometry of Spec Z, arXiv 2606.06604.
N. Katz, p-adic properties of modular schemes and modular forms (1973); N. Katz, W. Messing, Some consequences of the
Riemann hypothesis for varieties over finite fields (1974); N. Katz, B. Mazur, Arithmetic moduli of elliptic curves.
J.-P. Serre, Propriétés galoisiennes des points d'ordre fini des courbes elliptiques (1972); Quelques applications du
théorème de densité de Chebotarev (1981).
P. Berthelot, A. Ogus, F-isocrystals and de Rham cohomology I (1983).
J.-M. Fontaine, Représentations p-adiques semi-stables (1994).
E. Bombieri, Counting points on curves over finite fields (1973).
I. Pritsker, Small polynomials with integer coefficients, J. Anal. Math. 96 (2005); P. Borwein, T. Erdélyi,
Polynomials and polynomial inequalities (1995); H. L. Montgomery, Ten lectures on the interface between analytic
number theory and harmonic analysis (1994).
H. Gillet, C. Soulé, An arithmetic Riemann–Roch theorem (1992).
J. Silverman, Advanced topics in the arithmetic of elliptic curves (1994).
S. Mochizuki, Inter-universal Teichmüller theory I–IV (2021); P. Scholze, J. Stix, Why abc is still a conjecture (2018).
