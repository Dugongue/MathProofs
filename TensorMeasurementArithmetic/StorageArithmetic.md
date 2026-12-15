# Arithmetic in the optimal storage of a three-dimensional code

We use a finite list of experiments. All experiments share a single collection of labeled nonzero columns in $K^3$ over a finite field $K$ of order $q$. The experiments specify what the **optimum** must be. Each experiment may use its own optimal pure encoding. The only unknown design data common to them are the columns. We allow repeated projective points.

For a column $v_j$, store the symbol $u^t v_j$ at each of two distinct leaves, with $u$ ranging over $K^3$. Thus at most three field elements generate all the clean data. A test protects both copies of each label in a set $S$ of size at most three. Allow either no erasure or a blank in any one of the other leaves. Use the exact marginal model of [Erasure storage](ErasureStorage.md), requiring the center together with any set of leaves to reveal exactly the recorded symbols there. Let $N$ be the number of labels and $D(S)$ the minimum center dimension.

**Calibration.** The exact formula is

$$
D(S)=\lceil\sqrt{q+1}\rceil^{2(N-|S|)}q^{\operatorname{rank}(v_j:j\in S)}.
\tag{1}
$$

Indeed each unprotected leaf has all symbols connected through the blank. The protected leaves have two disjoint determining sets for their projected code, obtained by taking the first and second copies. Apply Theorem 1 and the linear mask construction of [Erasure storage](ErasureStorage.md). In particular this works also when $q$ is nonsquare. A test will specify an integer exponent for the last factor of (1).

**Universality theorem.** Given a system of polynomial equations over the integers, one can construct a finite list of these tests, of size polynomial in the arithmetic circuit description, such that over every finite field:

* The tests can be met precisely when the equations have a common solution in the field.
* Designs modulo common invertible row transformations and independent nonzero column scalings correspond bijectively to the solutions.

In particular with $N$ labeled columns the number of actual column arrays is

$$
|\mathrm{GL}_3(K)|(q-1)^{N-1}\cdot\#\{\text{solutions over }K\}.
$$

The count is for column arrays, not quantum encodings. All tests have arity at most three even for equations with arbitrarily many variables. A test involving three labels leaves six individual sites protected.

## Construction and proof

By (1) one may prescribe the ranks of labeled sets of at most three columns. Thus two points can be required to coincide or to be distinct. To require a point on a line specified by two distinct points, prescribe rank two for the triple. All defining pairs below are distinct even if some computed numbers are zero or one. We use the classical [von Staudt construction in projective coordinates](https://escholarship.org/content/qt01q1x044/qt01q1x044.pdf). Here only specified ranks are constrained, so incidental coincidences are harmless.

Take independent points $H,V,O$. On $OH$ put $I$ different from both endpoints, and on $OV$ put $J$ different from both endpoints. By a unique projective coordinate choice these become

$$
H=(1,0,0),\quad V=(0,1,0),\quad O=(0,0,1),\quad
I=(1,0,1),\quad J=(0,1,1).
$$

Indeed fixing the first three leaves diagonal scalings and the last two fix their ratios. Intersect $IJ$ with $HV$ to obtain $D=(1,-1,0)$. The construction works in characteristic two as well.

A number $a$ is a point $X(a)$ on $OH$ distinct from $H$, so has coordinates $(a,0,1)$. Use $O,I$ for zero and one. The line from $X(a)$ in direction $D$ intersects $OV$ in $Y(a)=(0,a,1)$. The reverse operation uses the same direction. All intersections below are prescribed by the two line tests, and each has a unique result.

For inputs $a,b$, intersect $X(a)V$ and $Y(b)H$ to get $P=(a,b,1)$.

* The line $PD$ meets $OH$ at $X(a+b)$.
* Intersect $IV$ and $Y(b)H$ to get $B=(1,b,1)$. The line $OB$ meets $X(a)V$ at $(a,ab,1)$ since $OB$ is never vertical. Project horizontally onto $OV$ and then use direction $D$ to obtain $X(ab)$.

Use fresh labels for constructed points, including copies when needed. Subtraction can use the uniquely determined number $c$ satisfying $c+1=0$, followed by multiplication by $c$ and addition. Constants given in binary require only repeated doubling and addition. Set equation outputs equal to $O$ by pair tests. Inputs and all intermediate points are uniquely recovered or forced in the normalized frame. Conversely every solution yields a design. This proves the bijection. The group of common row operations and column scalings has stabilizer of size $q-1$ because the frame fixes every projective transformation and every column is nonzero. Orbit counting proves the formula.

## Counting complexity and extension degrees

Over $\mathbb F_2$ the design existence problem is NP-complete. Membership uses the columns as a polynomial witness and checks small ranks. Boolean circuit satisfiability reduces by using $xy$ for AND and $1-x$ for NOT, naming every gate and requiring output one. Modulo equivalence, the construction preserves the exact count of satisfying inputs. For unrestricted input lists that include the indicated frame, counting normalized designs is in $\#\mathrm P$ by guessing unique normalized representatives. It is therefore $\#\mathrm P$-complete by the same circuit reduction. To see count hardness directly, the acceptance test for any polynomial-time binary witness relation has a polynomial-size circuit obtained by unrolling its bounded computation, with no additional choices at internal gates.

Now fix a prime $p$ and vary $K=\mathbb F_{p^s}$. For these rank tests, **the possible sets of successful degrees are precisely finite unions of**

$$
\{dr:r\ge h\},\qquad d,h\ge1.
$$

The list may also have no successful degrees. Indeed the rank conditions define a constructible set over the prime field, by vanishing and nonvanishing of minors. Partition its geometric points into disjoint locally closed irreducible pieces permuted by Frobenius. To see this, in the closure take on each component the open part away from all other components and away from the closure of the complement of the constructible set in its closure. A dense constructible set contains a dense open subset, by writing it as a finite union of locally closed sets. The remainder has lower dimension and one repeats. The procedure is invariant under Frobenius. A piece of orbit length $d$ is defined over $\mathbb F_{p^d}$, as seen by taking reduced echelon bases for the bounded-degree vanishing polynomials of its closure and closed boundary. A rational point in that orbit requires $d\mid s$ by disjointness. Conversely a nonempty such piece has points over every sufficiently large multiple of $d$ by [Lang–Weil, Theorem 7.7.1](https://math.mit.edu/~poonen/papers/Qpoints.pdf). Each exceptional smaller successful degree contributes all its multiples by base extension.

For the reverse implication impose a root of a fixed degree-$d$ irreducible polynomial over $\mathbb F_p$ and the equation

$$
u\prod_{\ell=1}^{h-1}(z^{p^{d\ell}}-z)=1.
$$

A root requires $d\mid s$. When $s=dr$ with $r<h$, the factor at $\ell=r$ vanishes for all $z$. For $r\ge h$ a generator over $\mathbb F_{p^d}$ avoids all the forbidden subfields. This realizes one tail. Encode union by orthogonal idempotent selectors summing to one, multiplying each system by its selector. Use $1=0$ for the empty union. Lift coefficients to integers and use the theorem.

Thus tests on three labels can require every proper finite extension and exclude just the prime field. A single pair of ordinary tensor isomorphism classes cannot have this pattern. Over the algebraic closure a nonempty isomorphism space is a translate of the stabilizer. Its finitely many connected components are permuted by Frobenius. A rational point requires a fixed component, and a fixed component of the reduced transporter has a rational point by [Lang's theorem](https://math.stanford.edu/~conrad/249CS13Page/handouts/langunirat.pdf) applied to the connected reduced identity component of the stabilizer. Hence only finite unions of full sets of multiples occur, which cannot miss just degree one since a prime larger than all generators would also be missed.

## A formal coordinate check

The following Lean 4.33.0 lemma verifies the normalized determinant equations for addition and multiplication even over commutative rings. The entries $u,v$ denote the affine coordinates of $P$, $s$ is the sum output and $t$ the product height. The projective interpretation, storage theorem and complexity conclusions above are written arguments over fields.

~~~lean
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

def detRows {K : Type} [CommRing K] (p q r : K × K × K) : K :=
  p.1 * (q.2.1 * r.2.2 - q.2.2 * r.2.1) -
  p.2.1 * (q.1 * r.2.2 - q.2.2 * r.1) +
  p.2.2 * (q.1 * r.2.1 - q.2.1 * r.1)

theorem affineGateEquations {K : Type} [CommRing K] (a b u v s t : K) :
    (detRows (a,0,1) (0,1,0) (u,v,1) = 0 ∧
     detRows (0,b,1) (1,0,0) (u,v,1) = 0 ∧
     detRows (u,v,1) (1,-1,0) (s,0,1) = 0 ∧
     detRows (0,0,1) (1,v,1) (u,t,1) = 0) ↔
    u = a ∧ v = b ∧ s = a + b ∧ t = a * b := by
  simp only [detRows]
  constructor
  · rintro ⟨h₁,h₂,h₃,h₄⟩
    have hu : u = a := by linear_combination -h₁
    have hv : v = b := by linear_combination h₂
    subst u
    subst v
    exact ⟨rfl,rfl,by linear_combination h₃,by linear_combination h₄⟩
  · rintro ⟨rfl,rfl,rfl,rfl⟩
    refine ⟨?_,?_,?_,?_⟩ <;> ring
~~~
