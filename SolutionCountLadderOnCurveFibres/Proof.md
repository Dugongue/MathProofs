# The solution-count ladder on curve fibres: proofs

## 0. Setting and what is being compared

A *family* is a finite system P = (P_1, ..., P_s) of polynomials in Z[a_1, ..., a_k, x_1, ..., x_n]; a ∈ Z^k are
parameters and x ∈ Z^n unknowns. For a ∈ C^k let V_a = {x ∈ C^n : P(a, x) = 0} and V_a(Z) = V_a ∩ Z^n. For r ≥ 0 let

    𝓕_r = {P : dim V_a ≤ r for every a ∈ C^k}.

Membership in 𝓕_r is decidable: {a ∈ C^k : dim V_a ≥ r + 1} is a constructible set computable by elimination, and
emptiness of a constructible set over C is decidable. (We use complex parameters on purpose: asking for integer
parameters with large fibres would itself be a Diophantine question.) For k = 0 a family is a single system and 𝓕_r is
the class of systems whose complex zero locus has dimension ≤ r.

The repository's levels for counting problems over Z (package SolutionCountLevelsUnderSingleFoldRepresentations,
conditional on finite-fold or single-fold representations over N): "infinitely many solutions" is Π₂-complete; "exactly
k solutions" is d.c.e.-complete (with a single-fold definition of N in Z); "P is finite-fold" (every fibre finite) is
Π₃-complete; any total bound on solution heights for equations with finitely many solutions computes 0″ together
with 0′. The announced statements of L. Alpöge and coauthor (December 2026, Lean statements without proofs) give
computable height bounds on curves of geometric genus ≥ 2 (`EffectiveMordell.Statement`, part `Plane`) and uniform
point counts (`UniformMordellCount.Statement`). This file locates exactly where the ladder lives and why the two do not
conflict.

## 1. Infinitude on curve fibres is decidable, unconditionally

**Theorem 1.1 (PROVED from classical results; unconditional).** There is an algorithm which, given P ∈ 𝓕_1 and
a ∈ Z^k, decides whether V_a(Z) is infinite. The same holds over the ring of integers O_K of a number field (and over
its S-integers).

*Proof.* Fix a; V_a is an affine scheme over Q of dimension ≤ 1. Compute its irreducible components over Q̄ (primary
decomposition and absolute factorisation are effective). Zero-dimensional components contribute finitely many points.
A one-dimensional component C not defined over Q meets its Galois conjugates in finitely many points, and every point
of C ∩ Z^n lies in all conjugates, so C contributes finitely many points. Let C be a one-dimensional component defined
over Q and geometrically irreducible, C̃ its normalisation and completion, and ∞_C the places of C̃ over the hyperplane
at infinity; geometric genus and ∞_C are computable.
(i) Siegel's theorem: if C(Z) is infinite then genus(C̃) = 0 and |∞_C| ≤ 2. So all other components contribute finitely
many points (this needs no effectivity).
(ii) Genus 0, one place at infinity. The place is Q-rational, so C̃ ≅ P¹ over Q with the place at t = ∞, and the
coordinate functions are polynomials x_i = f_i(t) ∈ Q[t] off finitely many points (singular points of C). If some f_i is
nonconstant, f_i(u/v) ∈ Z with gcd(u, v) = 1 forces v to divide a fixed integer (clear denominators and compare
leading terms), so t ranges over (1/D)Z, and the conditions f_i(t) ∈ Z are congruence conditions on Dt modulo a fixed
modulus. So C(Z) is infinite iff this periodic set is nonempty, which is a finite check.
(iii) Genus 0, two places at infinity. Either both places are rational, C̃ − ∞_C ≅ G_m over Q and the integral points
correspond to t in a finitely generated subgroup of Q^× times finitely many cosets, with x_i Laurent polynomials in t;
or the places are conjugate over a quadratic field F and C̃ − ∞_C is a norm-one torus of F/Q, infinite on integral
points only if F is real. In both cases the description of integral points on genus-0 curves with two places at
infinity by Poulakis and by Alvanos–Bilu–Poulakis (an explicit criterion for infinitely many integral points) applies.
They state it for plane curves F(x, y) = 0; for a space curve, the same argument applies to its affine coordinate ring,
or one projects generically to the plane and imposes integrality of the inverse rational functions g_j/h_j, which on
the parametrised integral points of the plane image is a periodic condition plus a condition on a proper rational part
that tends to 0 along the orbit, hence holds for only finitely many points unless that part vanishes identically.
We record this extension as a routine step, written once.
Over O_K the same proof works with Siegel's theorem over number fields and the corresponding criteria. ∎

**Corollary 1.2 (PROVED).** For families in 𝓕_1:
(a) "some fibre is infinite", ∃a (V_a(Z) infinite), is Σ₁; "P is finite-fold", ∀a (V_a(Z) finite), is Π₁.
(b) Both are complete: for every polynomial Q ∈ Z[a_1, ..., a_k] the family

    P_Q(a, x, y) := Q(a)²·(x² + y² + 1) + (x² − 2y² − 1)

lies in 𝓕_1, and P_Q is finite-fold iff Q has no integer zero. So finite-fold on 𝓕_1 is Π₁-complete, and the
repository's Π₃-completeness of finite-fold needs fibres of dimension ≥ 2.

*Proof.* (a) Theorem 1.1. (b) If Q(a) = 0 the fibre is the Pell conic x² − 2y² = 1, with infinitely many integer points.
If c := Q(a)² ≥ 1, the fibre is (c + 1)x² + (c − 2)y² + (c − 1) = 0: for c = 1 it is 2x² = y², whose only integer point
is (0, 0); for c = 2 it is 3x² + 1 = 0, empty; for c ≥ 3 all coefficients are positive, so the only possible points
satisfy x = y = 0 and c − 1 = 0, none. Every complex fibre is a conic or a degenerate conic, of dimension ≤ 1 (the
polynomial in (x, y) is never identically zero, since the coefficient of x² is c + 1 and the constant term is c − 1). ∎

## 2. Counts on curve fibres

**Theorem 2.1 (PROVED, unconditional, for genus ≤ 1).** If every one-dimensional component of every fibre of
P ∈ 𝓕_1 has geometric genus ≤ 1, then a ↦ |V_a(Z)| ∈ {0, 1, ..., ℵ₀} is computable.

*Proof.* Infinitude is decided by Theorem 1.1. If V_a(Z) is finite, the genus-1 components and the genus-0 components
with ≥ 3 places at infinity have effectively bounded integral points (Baker; Baker–Coates; Baker's theory of S-unit
equations), and the genus-0 components with ≤ 2 places at infinity have finitely many integral points described in the
proof of Theorem 1.1(ii)–(iii); components not over Q or of dimension 0 give finitely many explicit points. ∎

**Theorem 2.2 (CONDITIONAL on `EffectiveMordell.Statement`, part `Plane`).** For every P ∈ 𝓕_1, the map
a ↦ |V_a(Z)| is computable, uniformly in P. The same holds over O_K and its S-integers.

*Proof.* Only components of genus ≥ 2 remain. Project C birationally and finitely to a plane curve G(u, v) = 0 over Q
by an integral linear map; G is absolutely irreducible of geometric genus ≥ 2, so `Plane` bounds the height of every
Q-point of G = 0 explicitly in terms of the degree and coefficient height of G. A point of C(Z) maps to a Q-point of
G = 0 (in fact an integral one), and C is recovered from the plane curve by rational functions defined off finitely many
explicit points, so the heights of points of C(Z) are explicitly bounded. Enumerate. ∎

**Corollary 2.3 (CONDITIONAL on `Plane`).** On 𝓕_1 the whole counting ladder collapses: for every M ⊆ {0, 1, ..., ℵ₀}
with M ∩ N decidable, {(P, a) : |V_a(Z)| ∈ M} is decidable, and the family questions ∀a(|V_a(Z)| ∈ M) and ∃a(...)
are Π₁ and Σ₁. The bound function "maximal height of a solution" restricted to finite-solution systems in 𝓕_1 is
computable. Over the rationals (V_a(Q) in place of V_a(Z)), the same holds relative to an oracle for Mordell–Weil ranks
over Q, by the repository package TwoUnknownEquationsAndMordellWeilRanks (its Result 5) applied component by component.

**Remark 2.4 (UniformMordellCount).** `UniformMordellCount.Statement` bounds |C(F)| by G(genus + [F : Q]) for every
smooth projective curve C of genus ≥ 2 over every number field F, with G an explicit (Ackermann-type) computable
function. On families in 𝓕_1 whose fibres are curves of fixed geometric genus g ≥ 2, the fibre counts are therefore
uniformly bounded by G(g + 1) plus the contribution of finitely many singular points (bounded in terms of the degree).
Uniformity adds nothing to decidability once `Plane` is available, but it shows that "exactly k solutions" for such
families is a question about a bounded quantity.

## 3. The dimension threshold

Let r*(R) be the least r such that H10(R) restricted to systems in 𝓕_r (no parameters) is undecidable, and define
r*_Inf(R) likewise for "infinitely many solutions".

**Theorem 3.1.**
(a) 1 ≤ r*(Z) ≤ 10 (unconditional). The upper bound is Z.-W. Sun's universal equation in 11 unknowns over Z
(instances that vanish identically can be detected and are trivially solvable); the lower bound is trivial.
(b) r*(Z) ≥ 2, and likewise r*(O_K) ≥ 2 (CONDITIONAL on `Plane`, by Theorem 2.2; equivalently by the repository
package TwoUnknownEquationsAndMordellWeilRanks for two unknowns, and Theorem 2.2 for curves in any number of unknowns).
(c) 2 ≤ r*_Inf(Z) ≤ 11 (unconditional): the lower bound is Theorem 1.1; for the upper bound, Q(z) = 0 ∧ u² − 2v² = 1
has infinitely many solutions iff Q(z) = 0 has one, and adds one dimension.

So the undecidability of H10(Z), and every level of the repository's counting ladder above Σ₁/Π₁, is carried by
systems whose zero loci have dimension at least 2, and the exact threshold is open between 2 and 10. Dimension 2
contains sums of three cubes and Markoff-type surfaces (log Kodaira dimension 0 or 1), where no announced statement
applies (repository package BilinearThreeLeftUnknownsUnderAnnouncedHeights, Result 5).

## 4. Consistency with the repository's completeness theorems

1. *Height bounds.* The repository proves (under single-fold over N) that no computable function bounds the heights of
   the solutions of all equations with finitely many solutions. The announced computable bounds apply to curves of
   genus ≥ 2 (`Plane`) and, in the effective Bombieri–Lang and Vojta statements, to points outside explicit proper
   closed subsets of varieties of (log) general type. The equations realising the repository's lower bound are
   single-fold representations P(a, x) of the halting set; by Section 3 their fibres must have dimension ≥ 2, and by
   the repository package PointsOffSpecialSubvarietiesDecidable infinitely many fibres must contain log-special
   subvarieties of dimension ≥ 2. No announced bound applies there. No conflict.
2. *Finite-fold Π₃-completeness.* On 𝓕_1 finite-fold drops to Π₁ (Corollary 1.2), unconditionally; Π₃-hardness needs
   fibres in 𝓕_r with r ≥ 2. No conflict.
3. *Inf over Z Π₂-complete (under finite-fold).* On 𝓕_1, Inf is decidable (Theorem 1.1). Π₂-hardness needs dimension
   ≥ 2. Over Q and O_K the repository leaves the exact level of Inf open; the announcement does not change this, since
   it gives nothing on log-special surfaces.
4. *Inf over Q on curves.* For fibres of dimension ≤ 1 over Q, "infinitely many rational points" is Σ₁ unconditionally
   (genus ≥ 2: never, by Faltings; genus 0: decidable by Hasse–Minkowski; genus 1: "a rational point and a point of
   infinite order on the Jacobian"), many-one above rank positivity, and decidable if Tate–Shafarevich groups are
   finite. No announced statement changes this (the announced Mordell statements only add effectivity in genus ≥ 2,
   where infinitude never occurs).

## 5. Self-check

- Theorem 1.1 uses Siegel's theorem ineffectively and only in the direction "infinitely many ⇒ genus 0 and at most two
  places at infinity"; the decision for those genus-0 components is the only place where an algorithm is needed, and
  it is classical for plane curves. The extension to space curves is the weakest step (written as a sketch).
- Corollary 1.2(b) uses k-tuples of parameters; with a single parameter we have no Π₁-hardness example (Q in one
  variable is decidable). Recorded as open.
- Theorem 2.2: `Plane` bounds all K-points of the affine plane model, including singular ones, as the Lean statement
  literally says; we use it for Q-points of the plane image only.
- Complex versus integer parameters in 𝓕_r: the class is defined geometrically so that membership is decidable;
  restricting the dimension condition to integer parameters would make membership a Diophantine question.
