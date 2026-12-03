import Mathlib.Algebra.Group.Basic
import Mathlib.Logic.Equiv.Defs

/-!
# Four constructions for the geometry of lifting problems

## Elimination of an auxiliary Postnikov class

Let D → K → K' be a homotopy fibre sequence of pointed spaces, with D the fibre at the
basepoint, and let f : P → K. A lift consists of x in P, z in D, and a path from f(x)
to the image of z. Its space is P ×ʰ_K D, naturally equivalent over P to the homotopy
fibre of the composite P → K'. This follows by pasting the defining homotopy pullbacks.
Applying a derived mapping functor preserves the equivalence, also for prescribed
boundary values transported through it.

Write β for the Bockstein of 0 → F₂ → Z/4 → F₂ → 0. The homotopy fibre of
β : K(F₂,4) → K(F₂,5) is K(Z/4,4), by the coefficient fibre sequence. Take independent
classes x,y of degree two and a free auxiliary class z of degree four. The change of
lower coordinates (x,y,z) ↦ (x,y,z+xy) is a homotopy equivalence fixing x and y.
Thus the homotopy fibre of β(z+xy) is equivalent over the x,y coordinates to
K(F₂,2)² × K(Z/4,4). The cup term has observable content before the coordinate
change. On RP² × S¹ × S² take x = at and y = u for the three fundamental mod-two
generators a,t,u. The Cartan formula gives β(xy) = a²tu ≠ 0. For a finite pointed
CW complex T the exact based count for the full target is
|H̃²(T;F₂)|² |H̃⁴(T;Z/4)|. Thus fixed-degree finite-coefficient linear algebra
computes this count in polynomial time for explicit simplicial T. This example
transports the prescribed marking and requires z to remain free in the interior.
Classifying the residual operation after such eliminations in arbitrary relative
Postnikov towers is open in this programme.

## Recovering a target by iterating a loop

Let Y be a π-finite space, let LY be its free loop space, and let ψₘ repeat a loop
m times. Choose m ≥ 2 divisible by the orders of all its positive homotopy groups
at all components. The mapping telescope of the single self-map ψₘ of LY is
naturally equivalent, by evaluation, to Y. Evaluation commutes with every iteration.
Over y its telescope has fibre the telescope of power maps on ΩᵧY, because filtered
homotopy colimits of spaces commute with finite homotopy limits. Every component
enters the identity component in one step. On its positive homotopy groups the
power map is multiplication by m, since loop multiplication supplies the addition
on those groups. Every homotopy group of the connected fibre telescope vanishes.
This also proves the relative statement for finite-type fibres of uniformly bounded
orders and truncation with constant-loop marking. Without an a priori order bound,
the sequence of maps of successive degrees 2,3,4,... works for π-finite fibres.
A homotopy conjugacy of the specified power operators therefore suffices for
cancellation. Extracting this operator from ordinary scalar mapping counts remains
a separate reconstruction question. For Y = B(C_ℓ) and m coprime to ℓ the operator
permutes the ℓ loop components, so that choice cannot recover Y by this telescope.

## Numerical equivalence of fillings

Fix a boundary L and a target of finite homotopy type in the sense of π-finiteness.
Allow a collection of fillings containing the unit L and closed under homotopy
pushout over L. Use one representative b for each component of Map(L,Y) and suppose
these components and their fundamental groups G_b are finite, as are the sets F_P(b)
of components of relative extensions over a filling P. Index coordinates by (b,g)
with g in G_b. The signature v_P(b,g) counts fixed elements of F_P(b) under g.
It multiplies pointwise on gluing. The count of components on P glued to Q is
the sum of v_P(b,g)v_Q(b,g)/|G_b| by orbit counting.

Consequently the rank of the rational matrix of these counts equals the number of
distinct boundary signatures, meaning equivalence classes of coordinates on which
all fillings agree. Over F_p with p prime to all |G_b|, first identify coordinates
on which every filling agrees modulo p. The rank equals the number of those classes
whose aggregate weight, the sum of 1/|G_b| over the class, survives modulo p.
Indeed the span of filling vectors is a unital algebra of functions on a finite
set. For a class i and every other class j choose a filling function differing
between i and j. Subtract its value at j and divide by its value difference at i.
The product of the resulting functions is the indicator of i. In that basis the
gluing form is diagonal with aggregate weights. This proves the rank formulas and
identifies the quotient by the radical, equivalently the tests invisible to every
gluing. One can bound source dimension throughout for CW subcomplex gluings.
The proof is existential about separating fillings. Effective bounds in terms of
a Postnikov presentation would strengthen it. Finite graph connection matrices
are treated by L. Lovász, The rank of connection matrices and the dimension of
graph algebras, https://arxiv.org/abs/math/0408232.

## Rank strata of an unmarked lift

For a homogeneous bilinear system b : U × V → W over a fixed finite field of
order q let r(u) be the rank of b(u,–), and let Z count its zero pairs. Then
Z = |V| ∑ᵤ q^(−r(u)). For a nontrivial additive character χ of the field, put
T(u,v,λ) = λ(b(u,v)) on U × V × W*. Orthogonality gives Eχ(T) = Z/(|U||V|).
Thus the normalized count is invariant under permutation of the three tensor
modes, using the corresponding contraction problem in each orientation.
In the unmarked bilinear Lens family this evaluates the lift count after its
explicit positive cohomological rescaling.

Assume U is nonzero. If on nonzero u the maximum and minimum ranks differ by at
most c log_q L for explicit input length L and fixed c, there is a relative-error
randomized approximation scheme polynomial in L and inverse accuracy. Sample
nonzero u uniformly and return q^(−r(u)). Its maximum divided by its minimum is
at most L^c, so its variance divided by the square of its mean is at most L^c.
A sample mean of O(L^c/ε²) trials and median amplification suffice. Restore the
u=0 contribution exactly. When U is zero the count is |V|. The promise may be imposed
in any specified tensor mode. A constant nonzero rank gives an exact formula.
For multiplication in F_(q^d), that formula gives 2q^d−1 pairs although the
normalized density is exponentially small in d. The unrestricted rank-distribution
case is open here. Tensor bias and its relation to rank are studied by A. Cohen
and G. Moshkovitz, Structure vs. Randomness for Bilinear Maps,
https://arxiv.org/abs/2102.04657.

The formal theorem below gives the strict-fibre equivalence induced by translation.
The geometric results above have written proofs.
-/

namespace LensFourConstructions

theorem shear_fibre {X G V : Type*} [AddGroup G] (a : X → G)
    (q : X → G → V) (w : V) :
    Nonempty ({s : X × G // q s.1 (s.2 + a s.1) = w} ≃
      {s : X × G // q s.1 s.2 = w}) := by
  refine ⟨{ toFun := fun s => ⟨(s.1.1, s.1.2 + a s.1.1), s.2⟩
            invFun := fun s => ⟨(s.1.1, s.1.2 - a s.1.1), by simpa using s.2⟩
            left_inv := ?_
            right_inv := ?_ }⟩
  · intro s
    apply Subtype.ext
    exact Prod.ext rfl (add_sub_cancel_right _ _)
  · intro s
    apply Subtype.ext
    exact Prod.ext rfl (sub_add_cancel _ _)

end LensFourConstructions
