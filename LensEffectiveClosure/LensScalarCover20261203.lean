import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Data.Int.GCD

/-!
## Tensor isomorphism from characteristic lines

Let T be an explicit tensor in U ⊗ V ⊗ W over a fixed finite field F_q. The
three modes are ordered. Solve the linear equations for its derivation space

D(T) = {(A,B,C) : (A⊗1⊗1 + 1⊗B⊗1 + 1⊗1⊗C)T = 0}.

Suppose that in each mode the projected operators have a common eigenspace
decomposition into lines. It is found by successively intersecting subspaces
with the λ-eigenspaces of the projections of a basis of D(T), enumerating
λ in F_q. Check that the intersections span at each step and that the
final nonzero subspaces all have dimension one. From D(gT) = gD(T)g⁻¹,
every tensor isomorphism sends these lines to the corresponding lines.
This holds for any bases of D(T) used in the computation.

In nonzero representatives of the lines, the nonzero tensor coordinates
form the edges of a three-partite support hypergraph. Suppose that the
supports of two tensors have a polynomially computable, unique
mode-preserving isomorphism. One sufficient test is simultaneous color
refinement on the disjoint union of the support incidence graphs. Start
with the colors of the three modes and the edge type, and refine by each
vertex's old color and the multiset of its neighbors' colors. If the stable
colors distinguish all lines in each mode, equality of colors forces the
match. Check that this match preserves the support.

Form the integer incidence matrix M with one row per edge and one column
per line. Let r be the vector of target-to-source nonzero coefficient
ratios in the aligned bases. A tensor isomorphism exists exactly when
the monomial map φ_M has r in its image on (F_q^×)^(number of lines).
Its equation at an edge e reads ∏_(v∈e) x_v = r_e. A solution gives the
actual linear isomorphisms by taking x_v as the scalings of the aligned
line representatives.

Choose integer unimodular multipliers L,R with LMR in Smith form, of
nonzero entries s₁,…,s_b, and set r′ = φ_L(r). The identity
φ_(PQ) = φ_P ∘ φ_Q for integer matrices includes negative powers. The
Smith equations therefore require r′_i = 1 beyond rank b, and for i ≤ b
they require r′_i^((q−1)/gcd(q−1,s_i)) = 1, since F_q^× is cyclic of order
q−1. These are sufficient. At fixed q, choose a root of each passing scalar
equation by enumerating the fixed field, set unused variables to 1 and
apply φ_R. This gives witness maps in polynomial time. Integer Smith
normal form with multipliers has polynomial bit complexity. For an
explicit variable field and given aligned frames, the decision stage
also takes time polynomial in log q using modular exponentiation.

Brooksbank, Maglione and Wilson use derivation algebras in tensor
isomorphism (https://arxiv.org/abs/2005.04046). The monomial test is
related to torus orbit algorithms (https://doi.org/10.4230/LIPIcs.CCC.2021.32).
Smith normal forms with integer multipliers are computed in polynomial
time by Kannan and Bachem (https://doi.org/10.1137/0208040).

## Descent and finite extension tests

The derivation kernel commutes with field extension by linear algebra.
Distinct eigencharacters of the split frames remain distinct, and the
support is unchanged. Thus the unique support alignment continues to
hold over finite extensions. If the tensors are isomorphic over both
F_(q^m) and F_(q^n), put d = gcd(m,n). Norm their scaling solutions down
to F_(q^d). Their monomial equations now have right sides r_e^(m/d)
and r_e^(n/d), respectively. Take coordinatewise products of integer
powers of the normed solutions, with coefficients chosen by Bézout
for m/d and n/d. This gives a solution for r_e over F_(q^d).

In particular the degrees admitting isomorphism are empty or all positive
multiples of a single integer. Multiples of any yes-degree are yes-degrees
by inclusion of fields. When the set is nonempty its least element
divides all others by gcd closure. Over a nonempty family of extension
degrees, simultaneous isomorphism is equivalent to isomorphism at their
gcd, since some finite subfamily has the same gcd. In particular,
quadratic and cubic witnesses give an isomorphism over the base field.

A degree m given in binary need not cause the construction of a field
of size q^m. For each positive Smith entry s_i, let
u_i = (q^m−1) mod (s_i(q−1)) and g_i = gcd(u_i,s_i). Then g_i
equals gcd(q^m−1,s_i) and (q^m−1)/g_i ≡ u_i/g_i modulo q−1.
Since r′_i belongs to the base field, the extension test is exactly
r′_i^(u_i/g_i) = 1 in F_q. Modular exponentiation thus gives an exact
test polynomial in the original input size and log m. Zero Smith
rows still require equality with 1.

## An unmarked family with a genuine quadratic test

The support is built from the projective plane over F_5 and can be
used over any odd coefficient field. Points are nonzero vectors in F_5³
normalized to leading nonzero entry 1. Order the first six row points as

(1,0,0), (0,1,0), (1,1,1), (1,2,3), (1,3,4), (0,0,1)

and the first six column points as

(1,1,4), (1,3,1), (1,2,2), (0,1,0), (0,0,1), (1,0,0).

Append the remaining points in lexicographic order separately on each
side. Include precisely the zero dot products, deleting the five
pairs (9,30), (12,24), (16,26), (27,29), (29,12) with zero-based indices.
In the first six rows and columns the incidences are pairs
(p_j,j), (h_j,j+1 mod 6), where

p = (3,3,4,0,0,5),    h = (2,2,5,1,1,4).

Give the two incidences for each j their own shared third-mode line.
Give every other incidence a distinct singleton third-mode line.
The counts of colors in the four vertex types after successive
incidence-graph refinement rounds are

(1,1,1,1), (2,2,2,1), (2,2,2,5), (9,9,5,5), (9,9,5,51),
(27,30,52,51), (27,30,52,175), (31,31,169,175),
(31,31,169,181), (31,31,175,181).

All the lines are thus distinguished. One may stretch the singleton
incidence (6,9) into any odd-length path alternating the two modes,
with singleton third-mode lines on all new incidences. To recover the
labels, compress its degree-two interior in the bipartite support;
all original rows and columns have degree at least 5. The recovered
original color labels distinguish the endpoints. Distances from its
row endpoint label the path. This gives arbitrarily large supports
and a polynomial alignment.

Two distinct rows have at most one common column, and conversely,
because the intersection of two independent kernels in F_5³ is
one-dimensional. Stretching adds no four-cycle. Each row and column has
at least two singleton incidences. For any distinct rows i,i′ choose
a singleton incidence (i,j) absent at (i′,j). The derivation equation
on (i′,j,k), with k its singleton line, has the sole contribution
A_(i′,i) times the nonzero coefficient. The second mode cannot
contribute at this singleton line in row i′, and the third mode
cannot contribute at the absent pair (i′,j). Hence A is diagonal,
and so is B by the column argument. C is diagonal because at every
present row-column pair just one third-mode line occurs.

For diagonal derivations the paired supports give
b_(j+1)−b_j = a_(p_j)−a_(h_j). Over odd characteristic the first
six row and column eigencharacters, after their common offsets,
are respectively (0,u,v,u+v,s+t,s) and (0,u,2u,2u+t,u+t,t),
with u,v,s,t independent. Noncore entries vary independently.
The negatives of the first six third-mode eigencharacters, after
removing the common offset, are
(u+v,2u+v,s+t+2u,2u+t,u+t,s+t).
These six functionals are distinct. All singleton sums are distinct
from them and from each other, since a singleton contains an
independently variable noncore vertex and distinct incidents with
the same noncore vertex have different opposite weights. Thus
the derivation eigenspaces are the claimed characteristic lines.

For two assignments of nonzero coefficients put s_j equal to the
ratio of their target-to-source coefficient ratios at (p_j,j) and
(h_j,j+1), in that order. The paired scaling equations divide to
(x_(p_j)/x_(h_j))(y_j/y_(j+1)) = s_j. Their product is necessarily
(x₃x₀/(x₂x₁))². Conversely, if ∏_j s_j is a square, choose x₃ to be
a square root and take the other row variables equal to 1. Starting
at y₀ = 1, solve recursively around the cycle. The product condition
makes the final equation hold. Set any other column variable to 1
and take the required third-mode scalar on each paired or singleton
line. Thus equality is fully decided by this one square test. If
one assignment has all coefficients 1 and the other changes one
core coefficient to a nonsquare, they are isomorphic exactly over
the even-degree extensions. In an odd field a nonsquare becomes a
square in extension degree m exactly when
(q^m−1)/(q−1) = 1 + q + ⋯ + q^(m−1) is even.

Lean certifies the multiplicative Bézout step used for descent.
-/

namespace LensScalarCover

theorem gcd_power_lifts {A B : Type*} [Group A] [Group B] (f : A →* B)
    (z : B) (m n : ℤ) (x y : A) (hx : f x = z ^ m) (hy : f y = z ^ n) :
    ∃ w : A, f w = z ^ (Int.gcd m n : ℤ) := by
  refine ⟨x ^ Int.gcdA m n * y ^ Int.gcdB m n, ?_⟩
  rw [map_mul, map_zpow, map_zpow, hx, hy, ← zpow_mul, ← zpow_mul,
    ← zpow_add, ← Int.gcd_eq_gcd_ab]

end LensScalarCover
