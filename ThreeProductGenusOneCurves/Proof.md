# Three-product pencils: collapse of the degenerate strata of H_3, and forced rational points on genus-one curves

Informal written proofs, self-checked, not independently audited. No computation is used.

Status labels: PROVED-informal / CONDITIONAL on X / OPEN / KILLED / QUOTED (source; whether re-read).

## 0. Setting

H_n asks whether a linear system over Z together with n constraints l_i·l'_i = l''_i (integer affine forms) has an
integer solution. By the normal form of folder BilinearUsesAndIsotopes (Lemma 1.6; QUOTED, as used in folder
ThreeProductSystemsStrata) every H_3 instance is computably equivalent to a finite disjunction of instances

 (N) y ∈ Z^s, F_j(y) := φ_j · p(y) − ψ_j(y) = 0 (j = 1, …, e), p(y) = (a_1b_1, a_2b_2, a_3b_3)(y),

with a_i, b_i affine in y, φ_j ∈ Q³ independent and ψ_j rational affine. The integer e is the exact rank. The cases
e ≠ 2 are decidable (folder ThreeProductSystemsStrata, §3). For e = 2 the **pencil** of the instance is the
2-dimensional space π of quadratic forms F̄ = λF̄_1 + μF̄_2, where F̄ denotes the quadratic part. Every member of π
lies in the span of the three **products** P_i := ā_i b̄_i (ā the linear part of a).

A **rational product** is a quadratic form ℓℓ' with ℓ, ℓ' rational linear forms (ℓ = ℓ' allowed). The zero form
counts as a degenerate case of a rational product.

## 1. Collapse to two products

**Theorem 1.** Let an e = 2 instance of (N) have a pencil π containing two independent members whose quadratic parts
are rational products. Then the instance is equivalent to an H_2 instance, hence decidable.
**PROVED-informal**, given decidability of H_2 (folder TwoProductSystemsDecidable, Theorem 2).

*Proof.* The system F_1 = F_2 = 0 is equivalent to G_1 = G_2 = 0 for any basis G_1, G_2 of span(F_1, F_2). Choose
the basis whose quadratic parts are rational products, Ḡ_k = ℓ_kℓ'_k. Then G_k = ℓ_kℓ'_k + λ_k with λ_k rational
affine in y. Choose an integer D with Dℓ_k, Dℓ'_k and D²λ_k integral. The equation G_k = 0 is the product constraint

 (Dℓ_k(y)) · (Dℓ'_k(y)) = −D²λ_k(y),

with integer affine forms. If Ḡ_k = 0 the equation is linear. So the instance is a linear system plus at most two
product constraints in the integer unknowns y: an H_2 instance. □

**Corollary 2 (degenerate strata of H_3).** In the e = 2 stratum write, as in ThreeProductSystemsStrata §3, the kernel
of φ as κ ∈ Q³ and S := supp κ.

(a) |S| = 2, κ = (0, κ_2, κ_3): the instance is a_1b_1 = ψ_1, q := κ_3a_2b_2 − κ_2a_3b_3 = ψ_2. If the quadratic
part Q̄ of q is a rational product — Q̄ = 0, Q̄ of rank 1 (Q̄ = cℓ² = (cℓ)·ℓ), or Q̄ of rank 2 and split over Q — the
instance is H_2, **whatever the rank ρ of the four arguments a_2, b_2, a_3, b_3**. **PROVED-informal.**

(b) |S| = 3: if some member of π has zero quadratic part, the instance is H_2. More generally, if two independent
members of π are rational products, the instance is H_2. **PROVED-informal.**

*Proof.* (a) The members F̄_1 = ā_1b̄_1 and Q̄ are independent rational products; apply Theorem 1.
(b) First claim: let F̄ = 0 for a member F, so F = 0 is a linear equation. The members of π supported on two of the
three products are the three lines π ∩ {x_i = 0} (coordinates with respect to P_1, P_2, P_3); since κ has full
support these are three distinct lines (spanned by (0, κ_3, −κ_2), (κ_3, 0, −κ_1), (κ_2, −κ_1, 0) in φ-coordinates).
At most one of them is ⟨F⟩, so pick another, G; then {F = 0, G = 0} is a linear equation plus a combination of two
products, and replacing that combination c P_i + c' P_j by the two products with new unknowns for their values gives
an H_2 instance (two products, one linear relation among their values and the affine forms). Second claim: Theorem 1. □

So, of the residual e = 2 strata listed as open in ThreeProductSystemsStrata, the following are now closed:
**ρ = 2 with Q̄ of rank 1, every rank-1 degenerate case, and the split case for every ρ** (the earlier size proof of
the split case used ρ = 2). Within stratum |S| = 2 the remaining cases are: Q̄ anisotropic indefinite binary
(product × Pell) and Q̄ of rank 3 or 4. The latter are automatically indefinite: κ_3P_2 − κ_2P_3 is a combination of
two forms of signature (1, 1), so a definite Q̄ has rank ≤ 2.

## 2. Forced rational points on three-product genus-one curves

Now let π be any 2-dimensional space of quadratic forms in four variables over Q, and C = {Q = 0 for all Q ∈ π} ⊂ P³.
Say C is a **three-product curve** if, after some rational linear change of coordinates, π lies in the span of three
rational products P_i = ℓ_iℓ'_i (equivalently: π ⊆ span(P_1, P_2, P_3) in the given coordinates, since rational
changes of coordinates preserve rational products).

**Theorem 3.** Let C be a smooth curve (hence a smooth complete intersection of two quadrics, of genus 1) and a
three-product curve with π ⊆ span(ℓ_1ℓ'_1, ℓ_2ℓ'_2, ℓ_3ℓ'_3). Then for every one of the six forms m ∈ {ℓ_i, ℓ'_i},
every point of C ∩ {m = 0} (over Q̄) is a rational point, of the form {m = m_j = m_k = 0} with m_j, m_k factors of the
other two products. In particular C(Q) ≠ ∅. **PROVED-informal.**

*Proof.* Facts used about C (standard, QUOTED): a smooth complete intersection of two quadrics in P³ is an irreducible
curve of degree 4 and genus 1; it contains no line and lies in no plane; it meets every plane.

Write a basis Q_1, Q_2 of π as Q_a = Σ_i c_{ai} P_i, with c a 2 × 3 rational matrix of rank 2.

Step 1: every 2 × 2 minor of c is nonzero. If the minor on columns 2, 3 vanished, a nonzero combination of Q_1, Q_2
would equal λP_1 = λℓ_1ℓ'_1. If λ = 0, Q_1 and Q_2 are dependent and C is a surface, not a curve. If λ ≠ 0 then
C ⊆ {ℓ_1 = 0} ∪ {ℓ'_1 = 0}, and by irreducibility C lies in a plane: impossible. Same for the other minors. In
particular each P_i ≠ 0.

Step 2: take m = ℓ_1 (the other cases are the same up to renaming). On the plane {ℓ_1 = 0} we have P_1 = 0, so
Q_a = c_{a2}P_2 + c_{a3}P_3 there. The minor on columns 2, 3 is invertible, so on that plane Q_1 = Q_2 = 0 iff
P_2 = P_3 = 0. Hence

 C ∩ {ℓ_1 = 0} = ⋃ {ℓ_1 = 0, m_2 = 0, m_3 = 0}, m_2 ∈ {ℓ_2, ℓ'_2}, m_3 ∈ {ℓ_3, ℓ'_3}.

Each set on the right is a projective linear subspace defined over Q and is contained in C. If the three forms are
linearly dependent it is a line or a plane inside C: impossible. So each set is empty or a single point given by
three independent rational linear equations, i.e. a rational point. Since C meets the plane ℓ_1 = 0, the union is
nonempty. □

**Remark.** The argument uses only: C is a reduced irreducible curve not contained in a plane and containing no line.

**Corollary 4 (where the trivial solutions of the congruent-number system come from).** The system of
ThreeProductSystemsStrata Proposition 8, (Z − X)(Z + X) = nY², (X − W)(X + W) = nY², has pencil in the span of the
products (Z − X)(Z + X), (X − W)(X + W), Y·Y, and its curve C is smooth of genus 1 (for n ≠ 0). Theorem 3 forces the
points {Y = 0, Z = ±X, X = ±W} = (1 : 0 : ±1 : ±1) in coordinates (X : Y : Z : W): exactly the four solutions with
Y = 0. So the trivial solutions that make "Y ≠ 0" necessary are forced by the three-product shape of any such
presentation, not by the particular choice of coordinates. **PROVED-informal**, using the QUOTED criterion that a
pencil of quaternary quadratic forms has smooth base curve iff its determinant (a binary quartic in (λ : μ)) has four
distinct roots.

*Smoothness check.* The member λ(Z² − X² − nY²) + μ(X² − W² − nY²) is diagonal with coefficients μ − λ, −n(λ + μ),
λ, −μ on X², Y², Z², W². Its determinant is n·λμ(μ − λ)(λ + μ), with the four distinct roots
(λ : μ) = (1 : 0), (0 : 1), (1 : 1), (1 : −1).

**Corollary 5 (2-coverings of congruent-number curves).** Let n ≥ 1 be squarefree, E_n : y² = x³ − n²x, and C a
2-covering of E_n given as a smooth intersection of two quadrics in P³ whose class in H¹(Q, E_n[2]) is not the image of
a rational 2-torsion point under the Kummer map. If C is a three-product curve, then n is a congruent number.
**PROVED-informal**, given the QUOTED classical facts: E_n(Q)_tors = E_n[2]; n is congruent iff rank E_n(Q) > 0;
a 2-covering has a rational point iff its class is in the image of E_n(Q)/2E_n(Q) under the (injective) Kummer map.

*Proof.* By Theorem 3, C(Q) ≠ ∅, so its class is δ(R) for some R ∈ E_n(Q). By hypothesis δ(R) ∉ δ(E_n[2]); as δ is
injective on E_n(Q)/2E_n(Q), R ∉ E_n[2] + 2E_n(Q). If the rank were 0 then E_n(Q) = E_n[2] and R ∈ E_n[2], a
contradiction. So the rank is positive. □

*Meaning.* The natural way to remove the "Y ≠ 0" condition is to use nontrivial 2-coverings, which contain no torsion
points, and to express "rational point" as "integer point with some odd coordinate" (a primitive representative
exists, and parity is a congruence condition, free in H_n). That would put congruent numbers in H_3 if the coverings
were three-product curves. Corollary 5 shows this route cannot be uniform: such a presentation exists only when the
covering already has a rational point, and then that point is visible by linear algebra from the presentation.
**KILLED (method)**: the 2-covering route to "congruent numbers ∈ H_3". The question itself stays **OPEN**.

**Corollary 6 (an explicit non-three-product curve).** The curve

 C_LR : u_0u_2 = u_1², 2u_3² = u_2² − 17u_0²

is not a three-product curve, in any rational coordinates. **PROVED-informal**, given the QUOTED classical fact
(Lind, Reichardt) that 2y² = x⁴ − 17 has no rational solution.

*Proof.* Smoothness: on u_0 ≠ 0, set u_0 = 1: u_2 = u_1², 2u_3² = u_1⁴ − 17, smooth because x⁴ − 17 has distinct
roots. On u_0 = 0: u_1 = 0, u_2² = 2u_3², the two points (0 : 0 : ±√2 : 1); there the gradients
(u_2, −2u_1, u_0, 0) = (±√2, 0, 0, 0) and (34u_0, 0, −2u_2, 4u_3) = (0, 0, ∓2√2, 4) are independent. Rational
points: none with u_0 = 0 (√2 irrational); with u_0 = 1, x = u_1, y = u_3 would solve 2y² = x⁴ − 17. So C_LR(Q) = ∅
and Theorem 3 applies in contrapositive. □

**Corollary 7 (cone instances).** Call an H_3 instance a cone instance if all a_i, b_i are linear forms and all ψ_j = 0
(homogeneous quadratic equations in the span of the products). If s ≥ 4, a cone instance always has a primitive integer
solution, namely any primitive integer vector of the nonzero rational subspace Λ = {ā_1 = ā_2 = ā_3 = 0}. So for cone
instances "primitive solution" and "solution with a coordinate not divisible by N" are trivially decidable (always
yes for primitive), and every nonvanishing condition that matters must exclude Λ. **PROVED-informal** (Λ has
dimension ≥ s − 3 ≥ 1 and every product vanishes on it).

*Correction (later update).* An earlier version of this corollary ended "which is an inequation, not a congruence".
That claim is too strong and is withdrawn. Excluding Λ need not be done by an inequation: for genus-one cone instances
whose Jacobian has full rational 2-torsion, the 2-descent classes at the finitely many bad primes separate every point
of infinite order from the torsion points (Λ included), and these classes are congruence conditions on primitive
representatives, at the cost of a finite disjunction. See Theorem 5.1 and Remark 6.2 of
[CongruentNumbersInsideThreeProductSystems](../CongruentNumbersInsideThreeProductSystems/). The rest of the corollary
(primitive solutions always exist on Λ) is unchanged.

## 3. The product × Pell stratum: a reformulation (no theorem)

For the sub-case of the product × Pell shape in which the conic does not involve p, q,

 pq = L(r, t) + c, r² − dt² = w (d > 0 not a square),

the solutions (r, t) of the conic in the residue class required by (N) form finitely many explicit orbits
(r_k + t_k√d) = (r_0 + t_0√d)ε^k under a unit ε. Writing N_k := L(r_k, t_k) + c, the instance asks whether some N_k
(k in an explicit arithmetic progression) has a factorisation N_k = P·Q' with (P mod m, Q' mod m) in an explicit set
of residue pairs. Example: m = 5 with both classes 2 asks whether some N_k ≡ 4 (mod 5) has a divisor ≡ ±2 (mod 5),
i.e. a prime factor ≡ ±2 (mod 5). Yes-instances are recursively enumerable; certifying a no-instance needs control of
the prime divisors of a shifted binary recurrence in residue classes. We record this as the shape of the difficulty;
it is **OPEN**.

## 4. What remains open in H_3

- |S| = 2: Q̄ anisotropic indefinite binary (product × Pell), Q̄ of rank 3, Q̄ of rank 4 (e.g. pq = ψ_1, rt − uv = ψ_2).
- |S| = 3: pencils with no definite member and fewer than two independent rational-product members.
- Congruent numbers and sums of three cubes in H_3. m*(H) ∈ [3, 107] (upper bound conditional as before).

## 5. Sources

- Repository folders BilinearUsesAndIsotopes (Lemma 1.6), TwoProductSystemsDecidable (Theorem 2),
  ThreeProductSystemsStrata (§3, Proposition 8, Lemma 9) — re-read.
- Smooth intersections of two quadrics in P³: genus 1, degree 4, irreducible; smoothness criterion via the four
  distinct singular members. Standard, QUOTED.
- Congruent numbers: Tunnell-independent classical facts (torsion E_n[2]; congruent iff positive rank; 2-descent and
  the Kummer map). Standard, QUOTED.
- C.-E. Lind (1940), H. Reichardt (1942): 2y² = x⁴ − 17 has no rational points. QUOTED.
- Prior-art check: searched for pencils of quadrics spanned by reducible quadrics and rational points on the base
  curve; found the general literature (O. Wittenberg, *Intersections de deux quadriques et pinceaux de courbes de
  genre 1*, LNM 1901; T. Browning, L. Matthiesen, A. Skorobogatov, Ann. of Math. 2014, on pencils with rational
  degenerate fibres) but no statement of Theorem 3. The argument is elementary and may be folklore; no priority is
  claimed beyond the statements as given.
