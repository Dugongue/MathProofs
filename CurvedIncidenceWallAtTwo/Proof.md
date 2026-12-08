# Curved incidence: the wall moves to two, and it sees square classes — proofs

Informal mathematics, self-checked once, not independently audited. No computation is used
as proof. Undecidability over Q is unconditional: it uses that Z is Diophantine in Q
(Bhargava–Burungale, arXiv:2611.16130); the F_p(t) cases are classical (Pheidas, Videla).

Fix a field k of characteristic 0 or ≥ 5, prime field F.

## 0. Model

We extend the ruler programs of the companion package ModularCutConcurrenceWallInEveryRank
(5e724bc, §0) by two conic steps:

- (conic) the conic through five earlier points;
- (line·conic) a point declared on an earlier line L and an earlier conic C, possibly
  declared distinct from some listed earlier points.

A line·conic step is **residually linear** if it is declared distinct from a point P that
the program already places on both L and C: the remaining intersection is then unique, and
it is a rational function of the data on the open set where L ⊄ C and L is not tangent to
C at P. Otherwise the step has **residual degree 2**. In the counting of the companion
package, a line·conic step puts a point on two objects, so it is a two-generator step.

The frame, the axes ℓ (y = 0) and m (x = 0), the points ∞_h, ∞_v, the line ℓ_∞, and the
degeneracy-free addition and multiplication are those of the companion package (§3 there):
every join and meet in them is defined for all inputs, and constructed values are the
points (a, 0) of ℓ.

## 1. The island for curved programs

**Theorem 1.** A program with joins, meets, free points on lines, conics through five
points and **only residually linear** line·conic steps, and with no assertion, has a
realisation set equal to PGL_3(k) × U(k). Here U is an open subset, possibly empty, of the
affine space of free parameters, and it is defined over F. So realisability over an infinite
k is decidable and depends only on the characteristic.

*Proof.* Normalise the frame. By induction, every object is a rational function of the
free parameters t ∈ A^n on an open set. Joins and meets are cross products. The conic
through five points is given by the 5×5 minors of the Veronese matrix. A residual
intersection: write L as P + sR; then C(P + sR) = s(αs + β), and the residual parameter
is s = −β/α. Every declared distinctness, every "no four collinear" needed for a unique
conic, and every nonvanishing of α and β is an open condition on t, and so is the
nonvanishing of each denominator. Hence the realisation set is PGL_3(k) × U(k), with U ⊆ A^n
the intersection of finitely many explicit nonvanishing loci. Over an infinite field U(k)
is nonempty iff U is nonempty iff none of the defining polynomials is identically zero
over F. That is a polynomial identity test over F. ∎

So curved objects do not by themselves create hardness. What matters is whether a
two-object step is **residually linear**.

## 2. The wall at two

**Theorem 2.** Suppose some b ∈ F is not a square in k. For every f ∈ Z[t_1, …, t_n]
there is a computable program P_f with **no assertion** and exactly **one** line·conic step
of residual degree 2 such that

  realisations of P_f over k  ≅  PGL_3(k) × { t ∈ k^n : f(t) = 0 }.

*Proof.* Write b = r/s with integers r, s; then rs is a non-square integer, so we may take
b ∈ Z. Compute the point (b·f(t)², 0) on ℓ with the degeneracy-free addition and
multiplication. Move it to the y-axis: L = (b f², 0) ∨ D, with D = [−1:1:0], and
Y = L ∧ m = (0, b f²). As in the companion package, this join and this meet are defined
for every value. Put H = Y ∨ ∞_h, the horizontal line y = b f(t)².

Let Π be the conic through the five points (0,0), (1,1), (−1,1), (2,4), (−2,4). These
points are constructible from the frame by joins and meets with integer coordinates. They
are distinct because char k ∉ {2, 3}, and no three of them are collinear. So Π is the
parabola yz = x². The single curved step is: a point T declared on H and on Π.

H meets Π only in affine points, because the point at infinity of H is ∞_h = [1:0:0] and
it is not on yz = x². So T = (x, b f(t)²) with x² = b f(t)². Since b is not a square in k,
this has a solution x ∈ k iff f(t) = 0, and then x = 0. Every other object is determined
uniquely by the parameters. So the realisations are PGL_3(k) × {f = 0}. ∎

**Corollary 3.** For such k, realisability of assertion-free programs with one
line·conic step of residual degree 2 is ≡_m H10(k) for single equations. For k not
algebraically closed, a norm form merges a system into one equation, so this is all of
H10(k). In particular it is undecidable for k = F_p(t) with p ≥ 5 (Pheidas; take b a
non-square of F_p), and for k = Q, unconditionally (take b = −1; Z is Diophantine in Q by
Bhargava–Burungale, arXiv:2611.16130). For other fields we
claim only the equivalence with H10(k).

Compare the linear case (companion package, Theorem 4): there the one non-constructive
incidence is a **third** object through a point. Here a **second** object suffices, as
soon as the pair (line, conic) meets in a residually quadratic way. The two-object count is
the same as for a join or a meet; the extra power comes from Bezout: lines meet lines in
one point, but lines meet conics in two.

## 3. Quadratically closed fields: the wall returns to three

**Theorem 4.** Let k be quadratically closed of characteristic ≠ 2 (every element a
square). Then any program with conic steps of any residual degree but **no assertion** is
realisable over k iff it is realisable over the algebraic closure k̄. This is decidable.
Assertions still give exactly H10(k) (companion Theorem 4).

*Proof.* The realisation space is built as a tower. The base is an open subset of the
parameter space, which is F-rational, so its k-points are dense because k is infinite. Each
residual-degree-2 step adds a double cover z² = Δ, and each residually linear step adds a
rational map. Every irreducible component of a double cover z² = Δ over an irreducible
base dominates the base. A finite dominant map sends a nonempty open set onto a set that
contains a nonempty open set. So if the realisation space over k̄ is nonempty, it has a
component T_0 meeting the open realisation locus V. The image of T_0 ∩ V contains a
nonempty open subset of the base, and this open set has a k-point. Over that k-point every
fibre equation z² = Δ has a solution in k, because k is quadratically closed. Lifting step
by step gives a k-point of T_0 ∩ V. The converse is trivial. Realisability over k̄ is
decidable (Chevalley, quantifier elimination). ∎

So over quadratically closed fields, curved two-object steps add nothing, and the wall is
again the linear one (one assertion).

## 4. The threshold formula

Combining Theorems 1, 2 and 4 with the companion package:

> For incidence programs in a family 𝒪 of objects (lines, conics), over a field k of
> characteristic 0 or ≥ 5:
> - if every two-object step is residually linear, there is no wall below an assertion
>   (three objects through a point): τ = 3;
> - if some two-object step has residual degree 2 and some element of the prime field is a
>   non-square in k, the wall is at two objects: τ = 2;
> - if k is quadratically closed, residual degree 2 is invisible and τ = 3.

The location of the wall is therefore a function of the Bezout residual degree of
two-object intersections **and** of the square classes of k. It is not a function of the
ambient dimension or of the degrees of the objects.

**Quadrics in P^N.** Let Q be the quadric x_0 x_2 = x_1² in P^N (N ≥ 2), a cone over the
parabola. Q is determined by sufficiently many prime-field points constructed in the plane
x_3 = … = x_N = 0 and off it. Inside that plane the construction of Theorem 2 runs
unchanged: a line of the plane meets Q exactly where it meets the parabola. So the wall
for "points, lines and quadrics of P^N" is also at two, under the same hypothesis on k.

## 5. Scope

- Theorems 1, 2, 4 and the formula of §4: proved here.
- Not covered: fields where every element of the prime field is a square but k is not
  quadratically closed (for example Q^ab, the compositum of all quadratic fields, and
  F_p(t) with its constant field enlarged to F_{p²}). An existential incidence program
  cannot force a non-square, so Theorem 2 does not apply. Whether residual-degree-2 steps
  can still carry H10 there is open.
- Irreducible curves of degree e ≥ 3 that are not unions with a conic: this would need a
  residual-quadratic gadget built from irreducible curves only. Open.
- Characteristic 2 and 3 are excluded only because our five parabola points degenerate.
