# 2-coverings and ranks inside four-product systems; the support-2 stratum of three-product systems

Written proof, not independently audited. Informal mathematics; no computation.

Setting and notation as in ProductSystemsExactRankReduction (PSER) and CongruentNumbersInsideThreeProductSystems
(CN3). H_n: a linear system over Z plus n constraints λ_i(x)μ_i(x) = ν_i(x) with integer affine forms; is there an
integer solution? Congruence conditions x ≡ ρ (mod M) are linear and free in H_n. A finite disjunction of instances is
a disjunctive truth-table reduction.

Labels: PROVED (in full here), QUOTED (standard, cited, used as stated), OPEN.

## 1. Rational points on 2-coverings are an H_4 question

Let E = E_{e_1,e_2,e_3} : y² = (x − e_1)(x − e_2)(x − e_3), e_i distinct integers, an elliptic curve over Q with full
rational 2-torsion. Every elliptic curve over Q with full rational 2-torsion has such a model.

**Facts (QUOTED: J. H. Silverman, *The Arithmetic of Elliptic Curves*, Prop. X.1.4).** Let S = {2} ∪ {p | Δ}.
- (a) The Kummer map κ : E(Q)/2E(Q) → Q(S, 2)², P ↦ (x − e_1, x − e_2) (with the standard values at E[2]), is an
  injective homomorphism.
- (b) For a pair ξ = (b_1, b_2) ∈ Q(S, 2)² that is not the image of a point of E[2]: ξ ∈ im κ iff the system
  b_1 z_1² − b_2 z_2² = e_2 − e_1,  b_1 z_1² − b_1b_2 z_3² = e_3 − e_1  has a solution in Q³.
- (c) The 2-Selmer group Sel^{(2)}(E/Q) ⊆ Q(S, 2)² is the set of ξ for which the system of (b) is solvable over R and
  over every Q_p, p ∈ S. It is finite and computable unconditionally: solvability over Q_p is decidable, and only
  p ∈ S matter.

**Lemma 1.1. PROVED.** Let ξ = (b_1, b_2) be nontrivial, and let C_ξ ⊂ P³ be the projective curve

  b_1 Z_1² − b_2 Z_2² = (e_2 − e_1) T²,  b_1 Z_1² − b_1b_2 Z_3² = (e_3 − e_1) T².

Then C_ξ has no rational point with T = 0, and C_ξ(Q) ≠ ∅ iff the affine system of Fact (b) has a rational solution.

*Proof.* If T = 0 and the point is nonzero, then b_1Z_1² = b_2Z_2² = b_1b_2Z_3². These cannot all vanish: if Z_1 = 0
then Z_2 = Z_3 = 0. So b_1 b_2 is a square from the first equality, and b_2 is a square from b_1Z_1² = b_1b_2Z_3².
Hence ξ = (1, 1) in Q(S, 2)², contrary to hypothesis. Points with T ≠ 0 correspond to affine solutions
z_i = Z_i/T. □

**Theorem 1.2. PROVED.** Given (e_1, e_2, e_3) and ξ = (b_1, b_2) with b_1, b_2 squarefree integers, ξ nontrivial, one
computes 15 H_4 instances I_ρ, ρ ∈ (Z/2)⁴ ∖ {0}:

  Z_1·Z_1 = P_1, Z_2·Z_2 = P_2, Z_3·Z_3 = P_3, T·T = P_4,
  b_1P_1 − b_2P_2 − (e_2 − e_1)P_4 = 0,  b_1P_1 − b_1b_2P_3 − (e_3 − e_1)P_4 = 0,
  (Z_1, Z_2, Z_3, T) ≡ ρ (mod 2),

such that C_ξ(Q) ≠ ∅ iff some I_ρ is solvable. Each I_ρ is a determined instance of exact rank 2 (four products, two
independent linear relations among them, argument lattice of rank 4).

*Proof.* (⇐) A solution has (Z_1, Z_2, Z_3, T) ≢ 0 mod 2, hence nonzero, on the cone of C_ξ. (⇒) A rational point has a
primitive integer representative, which is nonzero mod 2; put P_i equal to the squares. The argument map
(Z_1, Z_1, Z_2, Z_2, Z_3, Z_3, T, T) is injective in (Z_1, Z_2, Z_3, T). The P_i do not occur as arguments and span the
kernel, and the product vector (P_1, …, P_4) is constrained to a rank-2 sublattice. So e = 4 − 2 = 2 (PSER Lemma 1.1). □

**Corollary 1.3. PROVED.** If H_4 is decidable, then for every elliptic curve E/Q with full rational 2-torsion one can
compute unconditionally:
(i) E(Q)/2E(Q), as the subgroup κ(E[2]) + {ξ ∈ Sel^{(2)} : C_ξ(Q) ≠ ∅}, and hence the rank r = dim_{F_2} − 2;
(ii) the image of Sel^{(2)} in Ш(E/Q)[2], i.e. which everywhere locally solvable 2-coverings have no rational point.
In particular the congruent-number problem would be decided by this route too (E_n has full 2-torsion).

*Proof.* Sel^{(2)} is computable (Fact (c)). Facts (a) and (b) and Lemma 1.1 show that ξ ∈ Sel^{(2)} ∖ κ(E[2]) lies in
im κ iff C_ξ(Q) ≠ ∅, which Theorem 1.2 decides with an H_4 oracle. With full 2-torsion,
E(Q)/2E(Q) ≅ (Z/2)^{r+2}. □

**Status.** No algorithm is known that provably computes the rank of every elliptic curve over Q with full rational
2-torsion, or decides whether a given everywhere locally solvable 2-covering has a rational point. Higher descents
decide this when Ш(E/Q)[2^∞] is finite, which is conjectural. So **a decision procedure for H_4 would settle a
recognised open problem unconditionally**, for this whole family. Compared with CN3: three products suffice for
rank > 0 (CN3 Thm 5.1). Four products give the full 2-Selmer image, hence the exact rank and the 2-part of Ш visible
in the 2-Selmer group.

**Remark 1.4 (why not three products).** ThreeProductGenusOneCurves, Corollary 5, shows that a 2-covering whose class
is not a torsion class can be written with three products only if it already has a rational point. Its Theorem 3,
that a three-product curve has a rational point, is not specific to E_n. So no presentation of C_ξ itself as a
three-product curve exists when C_ξ(Q) = ∅. A direct check of the natural construction agrees. The natural three-product form writes two members of the pencil of C_ξ as L_1L_2 + cN² and M_1M_2 + c′N² with a
common linear form N, as in CN3, where N = t. For the diagonal pencil above with vertices at the Z_3- and Z_2-points,
N = αT + βZ_1, and the conditions that both members become split after subtracting a multiple of N² read
b_1β² − (e_2 − e_1)α² ∈ b_2·Q^{×2} and b_1β² − (e_3 − e_1)α² ∈ b_1b_2·Q^{×2}. Together they are a rational point
(β : · : · : α) of C_ξ. So the three-product presentation exists exactly when the Selmer element is already known
to be in the image. Encodings into H_3 that do not present C_ξ as a three-product curve (auxiliary unknowns, fibrations)
are not excluded and remain OPEN. This is CN3's open question 2.

**Remark 1.5 (rank ≥ k).** "rank ≥ k" is a finite disjunction, over k-tuples of Selmer elements independent modulo
κ(E[2]), of conjunctions of k instances of Theorem 1.2. On disjoint unknowns this is one H_{4k} instance. Under
decidability of H_4 every such question is decidable anyway (Corollary 1.3).

## 2. The support-2 stratum of R_3: what is decidable, and what is left

Recall (PSER §4) that a support-2 disjunct of R_3 is a determined instance on a coset Λ of rank s ≤ 6 with

  (i) a_3 b_3 = c_3(y),  (ii) v_2 a_1 b_1 − v_1 a_2 b_2 = c(y),  v_1v_2 ≠ 0,

with c_3, c affine on Λ (plus congruences, absorbed into Λ).

**Proposition 2.1. PROVED** (given the cited effective results). Support-2 disjuncts are decidable in each of these
cases:
(a) s ≤ 3;
(b) c_3 lies in the span of a_3, b_3 and 1, as affine functions on Λ.

*Proof.* (b) Write c_3 = αa_3 + βb_3 + γ with rational α, β, γ. Then (i) reads (a_3 − β)(b_3 − α) = γ + αβ =: m, and
a_3 − β, b_3 − α lie in (1/D)Z for a common denominator D. If m ≠ 0 there are finitely many factor pairs. Each fixes
a_3 and b_3, two linear conditions, and leaves (ii) as one quadratic equation on a lattice coset. If m = 0, then
a_3 = β or b_3 = α, again linear, and (ii) is one quadratic equation. One quadratic equation in any number of integer
unknowns is decidable (QUOTED: C. L. Siegel 1972; F. Grunewald and D. Segal 1981, as in PSER Thm 3.2).
(a) After parametrising Λ, (i) and (ii) are two polynomial equations of degree ≤ 2 in at most 3 integer unknowns. If
they share a factor, split into components. A common linear factor gives a linear piece, decidable, and a residual
pair of lower degree. Proportional equations give one quadratic equation, decidable as above. Coprime equations in
3 unknowns cut out a curve of degree ≤ 4 contained in a complete intersection of two quadrics. Each irreducible
component then has geometric genus ≤ 1: the full intersection has arithmetic genus 1, and components of degree ≤ 3
are lines, conics, twisted cubics or plane curves of degree ≤ 3. For s ≤ 2 the intersection is finite and computable
by resultants. Components not defined over Q carry finitely many rational points, computable from the intersection
with their conjugates. Integral points on affine curves of genus 1 are effectively computable (QUOTED: A. Baker and
J. Coates, 1970). For genus 0, solvability of integral points is decidable (QUOTED, used as cited: D. Poulakis and
E. Voskresenskaya, *On the irreducible plane curves of genus zero*, 2000, and Baker's method for three or more points
at infinity). □

**Proposition 2.2 (what remains). PROVED.** Suppose c_3 is not in the span of a_3, b_3, 1. Choose w in the lattice of Λ
with a_3(w) = b_3(w) = 0 (linear parts) and κ := c_3(w) − c_3(0) ≠ 0. It exists because the linear part of c_3 is not
in the span of those of a_3, b_3. Then (i) has, on each line y_0 + Zw, at most one solution, and it exists iff a
congruence on y_0 mod κ holds. So the disjunct is equivalent to finitely many instances of one polynomial equation of
degree ≤ 4 in s − 1 ≤ 5 integer unknowns:

  Q(y_0 + t(y_0) w) = 0,  t(y_0) = (a_3(y_0) b_3(y_0) − c_3(y_0))/κ,

where Q is the left side minus the right side of (ii).

*Proof.* Along y_0 + tw the arguments a_3, b_3 are constant and c_3 is affine in t with slope κ, so (i) fixes
t = t(y_0). The value t(y_0) is an integer iff the integer-valued quadratic a_3b_3 − c_3 at y_0 is ≡ 0 mod κ (after
scaling by the denominators), a condition on y_0 modulo a fixed integer. Split into residue classes. □

So the open part of the support-2 stratum is a family of special quartic equations in at most five unknowns. This
includes the product × Pell systems (a_1b_1 = r·r, a_2b_2 = t·t, (i) = pq = λ(r, t)).

**Remark 2.3 (cone disjuncts). PROVED.** Call a support-2 disjunct a *cone disjunct* if, in linear coordinates on the
lattice, both (i) and (ii) are homogeneous quadratic equations. This is the setting of CN3 Rem 6.3, where the product
a_3b_3 itself is a member of the pencil. Then c_3 = 0, so (i) is a_3b_3 = 0, and Proposition 2.1(b) (case m = 0)
decides the disjunct. So **every support-2 cone disjunct is decidable, in any number s ≤ 6 of unknowns**. This sharpens
CN3 Rem 6.3, which excluded only smooth genus-one cones in four unknowns. Rational points on curves can reach the
support-2 stratum only through non-cone encodings, for example x·x = p with p an unknown, which is how integral points
on Weierstrass cubics enter (PSER Prop 4.2(c)). CN3's congruent-number instance uses t·t = s with s free, a support-3
relation.

**OPEN.** Embed a recognised open problem in the non-cone support-2 stratum, or decide it. Candidates: the
product × Pell family (conditional on Artin-type hypotheses in earlier packages); divisor-in-residue-class conditions
on the values of an affine function on a quadric. The case s = 6 with c independent of a_3, b_3 is of that second kind:
(i) asks that c_3 − αa_3 − βb_3 (a function of the other four arguments) factor with both factors in prescribed residue
classes.

## 3. Sources

- Repository: ProductSystemsExactRankReduction (Lemma 1.1, §4, Thm 3.2); CongruentNumbersInsideThreeProductSystems
  (Thm 5.1, Rem 6.3, Open question 2); ThreeProductGenusOneCurves (Cor 5).
- J. H. Silverman, *The Arithmetic of Elliptic Curves*, Ch. X, Prop. X.1.4 (full-2-torsion descent). QUOTED.
- J. W. S. Cassels, *Lectures on Elliptic Curves* (2-coverings, Ш). QUOTED.
- C. L. Siegel (1972); F. Grunewald and D. Segal (1981): one quadratic equation. QUOTED.
- A. Baker and J. Coates (1970): integral points on genus-one curves. QUOTED.
- D. Poulakis and E. Voskresenskaya (2000): genus-zero curves. Used as cited.
- Prior art: that a single 2-covering is a pair of diagonal quadrics, hence four squares tied by two linear relations,
  is classical; the content here is the placement in H_4 with congruences replacing the nonvanishing condition, and
  the consequence for ranks. No priority is claimed for the descent ingredients.
