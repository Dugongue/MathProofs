# Congruent numbers inside three-product systems: proofs

Written proof, not independently audited. Informal mathematics; no computation is used in any proof.

Labels: PROVED (written here in full), QUOTED (standard, cited, used as stated), OPEN.

## 0. Setting

H_3: a linear system over Z plus three constraints λ_i(x)·μ_i(x) = ν_i(x) (integer affine forms); is there an
integer solution? The package ProductSystemsExactRankReduction (Lemma 1.1, Theorem 4.1, Proposition 4.2) shows:
every H_3 instance is a finite disjunction of *determined* instances (argument map injective on a lattice coset)
of exact rank e ∈ {0, 1, 2, 3}; all disjuncts are decidable except those with e = 2 whose free direction
v ∈ Z³ (the line along which the product vector may move) has support 2 or 3. These form the residual class R_3,
and **H_3 is decidable iff R_3 is decidable**. The product × Pell systems pq = λ(r, t), r² − dt² = λ'(p, q) are the
best-studied support-2 members of R_3 (packages ProductPellLucasBranches, ProductPellNonLucasBranches,
ProductPellBrauerManinAndDivisorClasses), and their full decision is still conditional on an Artin-type hypothesis.

The package ThreeProductGenusOneCurves asked whether the congruent-number problem lies in H_3. It noted the
three-product system (Z − X)(Z + X) = nY², (X − W)(X + W) = nY², whose solutions with Y ≠ 0 encode congruence of n,
showed that its four solutions with Y = 0 are forced by the three-product shape (its Corollary 4), and killed the
route through nontrivial 2-coverings (its Corollary 5). Its Corollary 7 adds that, for homogeneous instances, every
nonvanishing condition that matters "is an inequation, not a congruence".

Here we show that congruence conditions do suffice: the nontrivial solutions are cut out, up to a finite
disjunction, by congruences at the bad primes, read through 2-descent. So the congruent-number problem (and rank
positivity for every elliptic curve over Q with full rational 2-torsion) reduces to R_3.

## 1. The instances and their stratum

Fix nonzero integers A ≠ B. Let I(A, B; M, r) be the H_3 instance in unknowns (u, v, w, t, s) ∈ Z⁵:

  (u − v)(u + v) = A s,  (u − w)(u + w) = B s,  t · t = s,  (u, v, w, t) ≡ r (mod M),

where M ≥ 1 and r ∈ (Z/M)⁴. The congruence is a linear condition (u = r_1 + M u', etc.).

**Lemma 1.1. PROVED.** I(A, B; M, r) is a single determined disjunct of exact rank 2 with free direction (A, B, 1),
which has full support. So I(A, B; M, r) ∈ R_3 (support 3).

*Proof.* The six arguments u − v, u + v, u − w, u + w, t, t span the dual of Q⁴ (coordinates u, v, w, t), so the
argument map is injective on the (u, v, w, t)-part; s does not occur in any argument, so it spans the kernel
direction. The right-hand sides are ψ(s) = (A s, B s, s); the lattice Ψ = Z·(A, B, 1) is saturated (last coordinate 1),
so no residue splitting is needed, ρ = 1 and e = 3 − 1 = 2, with free direction (A, B, 1). A, B ≠ 0 gives support 3. □

Eliminating s, the instance asks for (u, v, w, t) ∈ Z⁴, ≡ r (mod M), on the cone over

  D = D_{A,B} :  u² − v² = A t²,  u² − w² = B t²   (in P³ with coordinates (u : v : w : t)).

## 2. The curve D and its Jacobian

**Facts (QUOTED).** (a) D is a smooth complete intersection of two quadrics, hence a curve of genus 1. (Its pencil
λ(u² − v² − At²) + μ(u² − w² − Bt²) is diagonal with coefficients λ + μ, −λ, −μ, −(λA + μB); the determinant has
the four distinct roots (1 : 0), (0 : 1), (1 : −1), (B : −A) since A, B ≠ 0 and A ≠ B; distinct roots ⇔ smooth.)
(b) D is the 2-covering of E = E_{A,B} : y² = x(x − A)(x − B) attached to the trivial class: the map
(u : v : w : t) ↦ x = u²/t² (so x − A = v²/t², x − B = w²/t²) is a 2-covering, and the Jacobian of D is E
(J. W. S. Cassels, *Lectures on Elliptic Curves*, §15; J. H. Silverman, *The Arithmetic of Elliptic Curves*,
Ch. X.1 and Exercise X.10.).
(c) Consequently, choosing the rational point O_D := (1 : 1 : 1 : 0) as origin, there is an isomorphism of elliptic
curves (D, O_D) ≅ (E, O) defined over Q; it is computable (Riemann–Roch on the divisor 2O_D, standard).
In particular D(Q) ≅ E(Q) and D(Q_p) ≅ E(Q_p) as groups, compatibly.

The four points with t = 0 are (1 : ±1 : ±1 : 0); they form D[2] with origin O_D (they are the fibre of the
2-covering over the point at infinity). Call
- S := {2} ∪ {primes dividing A·B·(A − B)} (contains every prime of bad reduction of E);
- T := D(Q)_tors, a finite group containing D[2], computable (transport E(Q)_tors, found by Nagell–Lutz, through (c)).

## 3. Global to local injectivity

**Lemma 3.1. PROVED** (from QUOTED properties of the Kummer map). The restriction map

  E(Q)/2E(Q) → ∏_{p ∈ S} E(Q_p)/2E(Q_p)

is injective.

*Proof.* For K = Q or Q_p, the Kummer map for full rational 2-torsion,
κ_K(P) = (x − 0, x − A) ∈ (K^*/K^{*2})² for P = (x, y) with x ∉ {0, A}, with the standard values at the 2-torsion
points, is an injective homomorphism E(K)/2E(K) → (K^*/K^{*2})², and for K = Q its image lies in Q(S, 2)², where
Q(S, 2) is the group of classes d with v_ℓ(d) even for every prime ℓ ∉ S (QUOTED: Silverman, Prop. X.1.4). The maps
commute with restriction Q → Q_p. Let P ∈ E(Q) map to 0 in E(Q_p)/2E(Q_p) for every p ∈ S. Then each component
d of κ_Q(P) is a square in Q_p for every p ∈ S. Write d = ± ∏_{q ∈ S} q^{e_q} with e_q ∈ {0, 1}, a representative of
its class in Q(S, 2). Being a square in Q_q forces e_q = 0 for every q ∈ S, so d = ±1; and −1 is not a square in
Q_2, with 2 ∈ S, so d = 1. Hence κ_Q(P) = 0 and P ∈ 2E(Q) by injectivity of κ_Q. □

**Lemma 3.2. PROVED.** rank E(Q) > 0 iff there is P ∈ D(Q) whose tuple of local classes
c(P) := (P mod 2D(Q_p))_{p ∈ S} is different from c(τ) for every τ ∈ T.

*Proof.* Transport everything to E by 2(c); write E(Q) ≅ Z^ρ ⊕ T. If c(P) ≠ c(τ) for all τ ∈ T, then P ∉ T, so P has
infinite order and ρ > 0. Conversely let ρ > 0 and G a member of a Z-basis of the free part. In
E(Q)/2E(Q) ≅ (Z/2)^ρ ⊕ T/2T the class of G is nonzero in the first factor, so G ∉ T + 2E(Q), i.e. the class of G
differs from the class of every τ ∈ T. By Lemma 3.1 these classes are separated by the local tuples:
c(G) ≠ c(τ). □

## 4. The local data are congruence conditions, computably

For a prime p, call v ∈ Z⁴ **p-primitive** if p does not divide all its coordinates. Each point of P³(Q_p) has a
p-primitive representative in Z_p⁴, unique up to Z_p^*. For k ≥ 1 and a p-primitive residue ρ ∈ (Z/p^k)⁴ let
Δ(ρ) := {[v] : v ∈ Z_p⁴, v ≡ ρ (mod p^k), v on the cone of D} ⊆ D(Q_p) (a residue disc, possibly empty).

**Lemma 4.1. PROVED** (using QUOTED decidability of the theory of Q_p). For each p ∈ S one can compute k_p ≥ 1
such that every nonempty disc Δ(ρ), ρ p-primitive mod p^{k_p}, lies in a single coset of 2D(Q_p), and for each such
disc and each τ ∈ T one can decide whether Δ(ρ) ⊆ τ + 2D(Q_p).

*Proof.* 2D(Q_p) is an open subgroup of finite index in the compact group D(Q_p) ([2] is étale in characteristic 0,
and D(Q_p)/2D(Q_p) is finite: Silverman Ch. VIII/X), so the class map is locally constant and, by compactness
(Lebesgue number), constant on all discs of a sufficiently small radius. Discs Δ(ρ) mod p^k have projective radius
≤ p^{−k}, so some k works. The statements "Δ(ρ) ≠ ∅", "for all P, P' ∈ Δ(ρ): P − P' ∈ 2D(Q_p)" and
"Δ(ρ) ⊆ τ + 2D(Q_p)" are first-order sentences over the field Q_p with rational parameters (the group law on D with
origin O_D is given piecewise by rational maps with rational coefficients, transported from E by 2(c)). The theory of
Q_p is decidable (QUOTED: J. Ax and S. Kochen, Diophantine problems over local fields III, Ann. of Math. 83 (1966);
Yu. Ershov 1965). So test k = 1, 2, … until every disc passes; this terminates by the compactness argument. □

Let M := ∏_{p ∈ S} p^{k_p}. A tuple ρ = (ρ_p)_{p ∈ S} of p-primitive residues mod p^{k_p} with all Δ(ρ_p) ≠ ∅ is
**nontorsion** if there is no τ ∈ T with Δ(ρ_p) ⊆ τ + 2D(Q_p) for all p ∈ S. By CRT ρ is a single residue class mod M.

## 5. Main theorem

**Theorem 5.1. PROVED.** Given nonzero integers A ≠ B one can compute a finite list of instances I(A, B; M, ρ), all
in R_3 (support 3), such that

  rank E_{A,B}(Q) > 0  ⇔  at least one instance in the list has an integer solution.

The list consists of the nontorsion tuples ρ of §4.

*Proof.* Computability: S, T, the k_p, and the nontorsion test are computable by §2(c) and Lemma 4.1.

(⇒) By Lemma 3.2 pick P ∈ D(Q) with c(P) ≠ c(τ) for all τ ∈ T. Let x = (u, v, w, t) ∈ Z⁴ be its primitive integer
representative; it is p-primitive for every p. Let ρ_p := x mod p^{k_p}. Then P ∈ Δ(ρ_p), which lies in the coset of
P; if some τ ∈ T had Δ(ρ_p) ⊆ τ + 2D(Q_p) for all p ∈ S, then c(P) = c(τ). So ρ is nontorsion, and
(u, v, w, t, s = t²) solves I(A, B; M, ρ).

(⇐) Let (u, v, w, t, s) solve I(A, B; M, ρ) with ρ nontorsion. The vector x = (u, v, w, t) is ≡ ρ_p (mod p^{k_p}),
hence p-primitive for p ∈ S, in particular x ≠ 0; s = t² and the two equations put x on the cone, so
P := [x] ∈ D(Q) and P ∈ Δ(ρ_p) for every p ∈ S. (A non-primitive x = λx_0 still works: p ∤ λ for p ∈ S since x is
p-primitive, and the disc is defined by p-primitive representatives up to units, so the point [x] = [x_0] lies in
Δ(ρ_p).) By the choice of k_p, the class of P at p is the class of the disc Δ(ρ_p). If P were in T, then
P ∈ P + 2D(Q_p) would give Δ(ρ_p) ⊆ P + 2D(Q_p) for every p, contradicting nontorsion. So P has infinite order in
D(Q) ≅ E(Q), and the rank is positive. □

**Corollary 5.2 (congruent numbers). PROVED.** A positive integer n is congruent iff at least one instance of an
explicitly computable finite list of R_3 instances

  (u − v)(u + v) = n s,  (u − w)(u + w) = −n s,  t · t = s,  (u, v, w, t) ≡ ρ (mod M_n)

is solvable. Here T = D[2] = {(1 : ±1 : ±1 : 0)} (QUOTED: E_n(Q)_tors = E_n[2]), and S = {2} ∪ {p | n}.

*Proof.* A = n, B = −n gives E_{n,−n} : y² = x(x − n)(x + n) = x³ − n²x = E_n, and n is congruent iff
rank E_n(Q) > 0 (QUOTED, classical; Koblitz, *Introduction to Elliptic Curves and Modular Forms*, Ch. I). Apply
Theorem 5.1. (Here D says: v² = u² − n t², w² = u² + n t², the classical "x² ± n both squares".) □

**Corollary 5.3. PROVED.** If H_3 is decidable, then (i) the congruent-number problem is decidable, and (ii) rank
positivity is decidable for every elliptic curve over Q with full rational 2-torsion (each such curve is
y² = x(x − A)(x − B) with A, B nonzero distinct integers after a rational change of variables).

*Proof.* Proposition 4.2 of ProductSystemsExactRankReduction (H_3 decidable iff R_3 decidable) and Theorem 5.1. The
reduction is a disjunctive truth-table reduction (finite list, "some instance solvable"). □

**Status of the consequence.** No unconditional algorithm is known that decides whether a given n is congruent.
Tunnell's criterion decides it assuming the (weak) Birch–Swinnerton-Dyer conjecture for E_n (J. B. Tunnell, Invent.
Math. 72 (1983)); unconditionally, rank 0 can be certified when L(E_n, 1) ≠ 0 (Coates–Wiles) or when a 2^k-descent
bound is sharp, and rank > 0 by exhibiting a point, but nothing certifies rank 0 when L(E_n, 1) = 0 and the descent
bounds do not close (that would follow from finiteness of the 2-primary Tate–Shafarevich group). So **a proof that
H_3 is decidable would give an unconditional algorithm for the congruent-number problem**; conversely, an
undecidability proof for H_3 must avoid this stratum or be compatible with BSD-conditional decidability of it.

## 6. Remarks

**6.1 Why the earlier kill does not apply.** Corollary 5 of ThreeProductGenusOneCurves killed the route through
nontrivial 2-coverings presented as three-product curves. Here only the trivial covering D (which always has the
rational points of D[2]) is used; nontrivial points are separated from torsion not by the curve but by 2-descent
classes at the finitely many primes of S, and these are congruence conditions on p-primitive representatives.

**6.2 Correction to a remark.** Corollary 7 of ThreeProductGenusOneCurves is correct as stated for primitivity and
"some coordinate not divisible by N" (always satisfied by the primitive points of Λ = {ā_1 = ā_2 = ā_3 = 0}; here
Λ = {u = v = w, t = 0} is the point O_D). Its closing sentence, that every relevant nonvanishing condition must be an
inequation and not a congruence, is too strong: Theorem 5.1 excludes the whole torsion set (Λ included) by
congruences at the primes of S, at the price of a finite disjunction.

**6.3 The support-2 stratum carries no smooth genus-one cone.** In a support-2 disjunct one product is individually
affine; for a homogeneous (cone) instance in four unknowns its pencil then contains a rational product, a form of
rank ≤ 2. The pencil of a smooth intersection of two quadrics in P³ has only members of rank ≥ 3 (a rank-≤ 2 member
would put the curve in a pair of planes). So the embedding of Theorem 5.1 genuinely needs support 3, and the
product × Pell stratum (support 2) is not reached by it. **OPEN:** does a recognised open problem embed into the
support-2 stratum?

**6.4 What is not claimed.** Nothing here decides any R_3 instance or the product × Pell systems; the statement is a
reduction. It also gives no lower bound beyond "at least as hard as rank positivity for full-2-torsion curves"; in
particular no undecidability.

## 7. Sources

- Packages in this repository: ProductSystemsExactRankReduction (Lemma 1.1, Proposition 4.2),
  ThreeProductGenusOneCurves (Corollaries 4, 5, 7), ProductPellNonLucasBranches, ProductPellBrauerManinAndDivisorClasses.
- J. H. Silverman, *The Arithmetic of Elliptic Curves*, Ch. VII, VIII, X (Prop. X.1.4: Kummer map for full
  2-torsion; finiteness of E(Q_p)/2E(Q_p)). QUOTED.
- J. W. S. Cassels, *Lectures on Elliptic Curves*, LMS Student Texts 24 (1991), §15 (2-coverings as intersections of
  two quadrics). QUOTED.
- J. Ax, S. Kochen, Diophantine problems over local fields III, Ann. of Math. 83 (1966); Yu. L. Ershov (1965):
  decidability of the elementary theory of Q_p. QUOTED.
- N. Koblitz, *Introduction to Elliptic Curves and Modular Forms*, Ch. I (congruent ⇔ positive rank; torsion of E_n).
  QUOTED.
- J. B. Tunnell, A classical Diophantine problem and modular forms of weight 3/2, Invent. Math. 72 (1983). QUOTED.
- J. Coates, A. Wiles, On the conjecture of Birch and Swinnerton-Dyer, Invent. Math. 39 (1977). QUOTED.
- Prior-art check: web searches on decidability of systems of two quadratic equations and congruent numbers found
  J. L. Britton, Integer solutions of systems of quadratic equations, Math. Proc. Cambridge Philos. Soc. 86 (1979)
  (the question whether systems of quadratic equations are decidable; content not opened) and the later negative
  answers for unrestricted systems; no statement placing the congruent-number problem inside a three-product shape
  was found. That decidability of two quadratic equations would bear on genus-one curves is folklore; the new points
  are the fit into the three-product class R_3 and the congruence-only removal of torsion. No priority is claimed for
  the descent ingredients.
