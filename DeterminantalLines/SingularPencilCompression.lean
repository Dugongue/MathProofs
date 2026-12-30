import Mathlib.LinearAlgebra.Eigenspace.Minpoly
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv

/-!
# Lines through points of a general linear determinant

Let $k$ be an algebraically closed field and $n\ge 2$. Write $V=k^n$ and
let $L:V\to\operatorname{Mat}_n(k)$ be linear. Assume $\det L(x)$ is a
nonzero form and set
$$
X_L=\{[x]\in\mathbf P(V)\mid \det L(x)=0\}.
$$
General means on a nonempty Zariski open set of the coefficient space
$\mathcal A=\operatorname{Hom}(V,\operatorname{Mat}_n(k))$.
All lines and points are geometric. We count distinct projective lines contained
in the hypersurface. The classical tangent-section definition of a star point
is a separate condition, discussed below.

## Answer for smooth hypersurfaces

**Theorem.** For $n\ge5$ no such hypersurface is smooth. For $2\le n\le4$
a general one is smooth and contains no lines. Consequently no nonempty set
of concurrence points exists in the proposed generic smooth family.

**Smoothness.** The locus of matrices of corank at least $c$ has codimension
$c^2$. Indeed, choosing a $c$-plane in the kernel costs $nc$ equations and
provides $c(n-c)$ parameters, with a unique choice at corank exactly $c$.
At corank at least two every cofactor vanishes. The differential of the
determinant therefore vanishes in every direction there.

If $L$ has a nonzero kernel vector it gives a singular point. Otherwise
$\mathbf P(L(V))$ is an $(n-1)$-plane. For $n\ge5$ it meets the projective
corank-two-or-higher locus by the projective dimension theorem, and the
intersection has dimension at least $n-5$. For general $L$ the intersection
has dimension $n-5$ for $n\ge5$ and is empty for $n\le4$. This also follows
by counting four conditions at any fixed $[x]$ and varying $[x]$.

There are generically no other singularities. At a fixed $[x]$ the corank-one
condition costs one parameter. In a basis starting with $x$, each of the
$n-1$ other basis images would have to lie in the same proper tangent
hyperplane to the determinant, independently. This costs $n$ parameters in
total, while $[x]$ varies in only $n-1$. These arguments work in arbitrary
characteristic. For the characteristic-zero statement see
[Alper, Bogart and Velasco, Theorem 1.7](https://arxiv.org/pdf/1505.02205).

**Lines.** Fix a projective line in $\mathbf P(V)$. In coordinates on its
underlying two-space the restriction is $sA+tB$, with $A,B$ unrestricted.
The following pencil criterion is formalized in the accompanying Lean theorem.

> The pencil is everywhere singular if and only if there are subspaces $U,W$
> with $\dim W<\dim U$ and $A(U)+B(U)\subseteq W$.

For each scalar $\lambda$ choose $v_\lambda\ne0$ with
$Av_\lambda=\lambda Bv_\lambda$. Let $U$ be their span. Then $A(U)\subseteq B(U)$.
If $B|_U$ were injective, the endomorphism $(B|_U)^{-1}A|_U$ of $U$ would have
every scalar as an eigenvalue, impossible over an infinite field. Thus $W=B(U)$
works. Conversely every member maps $U$ into a smaller space, so has a kernel.

Write $r=\dim U$ and enlarge $W$ to dimension $r-1$. At fixed $U,W$ the
two inclusions impose $2r(n-r+1)$ independent linear conditions. Varying the
two subspaces returns $r(n-r)+(r-1)(n-r+1)$ parameters. The difference is
$n+1$ for every $1\le r\le n$. Thus the pairs defining a singular pencil
have codimension at least $n+1$. Compare the complete description of the
ambient scheme of lines by [Chan and Ilten, Theorem 1.1](https://arxiv.org/pdf/1312.2577).

The source lines vary in $\operatorname{Gr}(2,n)$ of dimension $2(n-2)$.
The incidence of a matrix system and a contained line has dimension at most
$$
\dim\mathcal A + 2(n-2)-(n+1)=\dim\mathcal A+n-5.
$$
For $n\le4$ its image lies in a proper closed subset. The general determinantal
quartic has no lines, even though its coefficients are constrained by the
determinantal presentation. The cubic here is a plane curve. The familiar
cubic surface in $\mathbf P^3$ has a different degree and ambient dimension
pair. For $n=1$ a nonzero linear form in one variable cuts out the empty scheme
in $\mathbf P^0$.

## What changes on the smooth locus of a singular determinant?

For $p\in X_{L,\mathrm{sm}}$ write $\ell(p)$ for the number of contained
lines through $p$, with $\infty$ denoting infinitely many. For general $L$
the following statements hold.

* For $n\ge10$, the set $\ell(p)=\infty$ contains a dense open subset of
  a projective plane. For $n\le9$ it is empty.
* Every finite value satisfies $\ell(p)\le\lfloor(n-2)/2\rfloor$.
* For every integer $2\le r\le\lfloor(n-2)/2\rfloor$, the locus
  $\ell(p)=r$ is nonempty of dimension $n-2-2r$. The same formula holds
  for $r=1$ when $n\ge5$, and for $r=0$ in every dimension considered.

In particular, no lower threshold on the number of lines gives a nonempty
finite locus for all large $n$. If one excludes infinite counts and takes the
largest finite count, the locus is finite for even $n\ge6$ and one-dimensional
for odd $n\ge7$. This makes no claim about the growth of the even-case
cardinality or selections using additional geometric data.

### Planes from a common kernel

Write $L(x)=\sum_j x_j A_j$. For $v\in V$ form the matrix
$C(v)=[A_1v\ \cdots\ A_nv]$. Its coefficients are just a permutation of the
coefficients of $L$. A three-space $P\subseteq\ker C(v)$ for $v\ne0$ gives a
projective plane on which all matrices kill $v$. Such a plane exists for
general $L$ exactly when $n\ge10$, by the codimension-nine corank condition.
The same holds with left and right interchanged.

To see that a general such incidence meets the smooth locus, vary $[v]$ and
$P\in\operatorname{Gr}(3,n)$. The $3n$ equations $L(P)v=0$ on $L$ are
independent. The incidence is a vector bundle over an irreducible base and
dominates $\mathcal A$ for $n\ge10$. Having some point of the plane of
corank one is open, by restricting the minors to the plane, and nonempty,
since all columns besides the one killed in adapted coordinates are free.
This open set still dominates. For general $L$, corank-one points are smooth,
so a dense open in such a plane works. All lines in the plane through any
one of its points lie on $X_L$.

### Counting independent directions

Set $m=n-1$. A smooth point has corank one. Use row and column operations
to put its matrix and a direction matrix in the form
$$
A=\begin{pmatrix} I_m&0\\0&0\end{pmatrix},\qquad
B=\begin{pmatrix}Y&b\\c&d\end{pmatrix}.
$$
Here $c$ is a row. The Schur complement gives
$$
\det(A+tB)=\det(I_m+tY)\bigl(td-t^2 c(I_m+tY)^{-1}b\bigr).
$$
Expanding at zero, this vanishes identically precisely when $d=0$ and
$cY^j b=0$ for all $j\ge0$. Equivalently there exists a subspace $W\le k^m$
with
$$
YW\subseteq W,\qquad b\in W,\qquad c|_W=0,\qquad d=0.
$$
For the forward implication take the span of the $Y^j b$. Adding a multiple
of $A$ to $B$ changes $Y$ by a scalar matrix and preserves this test.

For $\dim W=a$ the four requirements cost $a(m-a)+(m-a)+a+1$ linear
equations. Varying $W$ returns $a(m-a)$ parameters, leaving $m+1=n$
conditions. The count is an upper bound on dimension even when a direction
has many witnesses.

Consider $r$ ordered line directions at $[x]$ independent in $V/kx$.
Once $x$ and lifts of the directions are fixed, their $r+1$ matrix
evaluations are freely specifiable. The point costs one condition for
corank one and the directions cost at least $rn$. Varying the point and
directions returns $(n-1)+r(n-2)$ parameters. For general $L$ the incidence
has dimension at most
$$
(n-1)+r(n-2)-1-rn=n-2-2r. \tag{1}
$$
A negative bound means the incidence is empty. All dimension counts use
finitely many strata of finite type, so generic bounds hold simultaneously.

### Why dependent directions force a plane

From a dependent family of distinct directions take a minimal dependent
subfamily, consisting of $r$ independent directions and one more, $r\ge2$.
The extra direction is a linear combination of the first $r$ with nonzero
coefficients, costing $r-1$ projective parameters. Absorb these scalars in
the matrices $B_i$ and test their sum. Use $W_i$ as above and set
$$
H=\bigcap_i W_i,\quad S=\sum_i W_i,\quad h=\dim H,\quad u=m-\dim S,
\qquad (D,b,c)=\sum_i(Y_i,b_i,c_i).
$$

If all $b_i$ vanish, the entire projective $r$-space through the point
spanned by those directions has a common kernel vector. If all $c_i$ vanish
it has a common left kernel vector. We exclude all other cases.

1. **Cancellation in the last column.** Suppose $b=0$ but some $b_i\ne0$.
   Put $s=\dim S$ and $a_i=\dim W_i$. Then $\sum_i a_i>s$. Choosing $S$
   first and the $W_i$ inside it costs
   $u(\sum_i a_i-s)\ge u$ parameters relative to independent Grassmannians.
   The sum map from $\bigoplus_i W_i$ onto $S$ imposes another $s$ conditions
   for cancellation, at least $m$ in total. The same argument in the dual
   space treats $c=0$ with some $c_i\ne0$.

2. **Both sums nonzero.** In the unrestricted space of matrices $D$ the
   condition that $cD^j b=0$ for all $j$ costs at least $m-1$. Indeed $cb$
   must vanish. An invariant $a$-space containing $b$ inside $\ker c$ costs
   $a(m-a)$ equations and varies in dimension $(a-1)(m-1-a)$.
   The difference is $m-1$.

   For fixed $W_i$, the allowed $D$ form the sum of their stabilizer
   algebras. This sum has codimension $hu$. Under the trace pairing its
   annihilator consists of the maps killing $S$ with image in $H$, as one
   sees in a basis adapted to each $W_i$. Restriction can therefore lose
   at most $hu$ of the $m-1$ conditions. But the relative positions of the
   $W_i$ already cost at least $hu$. Indeed for the first two spaces, with
   intersection dimension $h_2$ and sum of codimension $u_2$, the cost is
   $h_2u_2\ge hu$, by choosing their sum first. The total cost is at least
   $m-1$.

Outside the common-kernel and common-left-kernel cases the dimension bound
relative to the coefficient space is therefore at most
$$
n-2-2r+(r-1)-(m-1)=-r-1<0.
$$
Thus for a general system any such minimal dependence spans a space carrying
a common right or left kernel. In particular a finite collection comprising
**all** lines through a smooth point must have independent directions.
Infinitely many lines force a dependent subfamily, hence a plane of the kind
already counted. This proves the dichotomy and the upper bounds.

### Zero or one line

The bound (1) for one direction shows that a general point has no lines.
For $n\ge5$, the same construction with $C(v)$ as for the planes gives
an $(n-5)$-dimensional locus of $[v]$ for which $C(v)$ has corank exactly
two. Indeed, the general section of the corank-at-least-two locus has that
dimension, and the deeper locus has strictly smaller dimension or is empty.
Each such $[v]$ gives the projective line $\mathbf P(\ker C(v))$.

The incidence of $L,[v]$, a two-space in $\ker C(v)$ and a marked point
on its projective line is irreducible by the same vector bundle argument.
On its nonempty open where $C(v)$ has corank two and the marked matrix has
corank one, it still dominates. To see nonemptiness, prescribe the column
along $v$ at each basis vector to arrange the chosen kernel of $C(v)$,
then prescribe all other columns at the marked point freely. Its general
fiber over $L$ has dimension $n-4$, since the unrestricted incidence has
relative dimension $(n-1)+2(n-2)+1-2n=n-4$. At a smooth marked point
the right kernel recovers $[v]$, hence the line, so the point image has the
same dimension. The two-direction bound in (1) is smaller, leaving points
on exactly one line.

### Attaining each finite count from two to the bound

Here is a local construction proving dominance over the space of coefficients.
Fix $r\ge2$ with $m\ge2r+1$. At the point matrix $A$ above, use the following
sufficient test for a line of direction $B$ with $b,c\ne0$.
$$
d=0,\qquad cb=0,\qquad Yb=0\pmod {kb}. \tag{2}
$$
This chooses $W=kb$ in the line test. These are $m+1$ equations on a chart
where one coordinate of $b$ is nonzero. We construct an incidence where their
differentials, together with the point equation, are independent in the point
and direction variables alone.

Take a basis of $k^m$ beginning with $e_1,\ldots,e_r,f_1,\ldots,f_r$ and
write $e_i^*,f_i^*$ for the corresponding dual rows. Choose a system with
matrix images $A,B_1,\ldots,B_m$ of a basis of $V$. For $i\le r$ set
$$
b_i=e_i,\qquad c_i=f_i^*,\qquad d_i=0.
$$
Take $w_{ij}=\alpha_{ij}f_i+\alpha_{ji}f_j=w_{ji}$ for $i\ne j\le r$,
where $(\alpha_{ij})$ is invertible, has zero diagonal and all off-diagonal
entries nonzero. Such a choice exists over any infinite field, since a cyclic
permutation matrix witnesses that the determinant polynomial on zero-diagonal
matrices is nonzero. Set $Y_i e_j=w_{ij}$ for $i<j\le r$ and set the other
columns of $Y_i$ to zero. Thus $Y_i e_i=0$ and each $Y_i$ kills the span of
the $f_j$.

For $j>r$ take $b_j=0$, take $c_{r+i}=e_i^*$ for $1\le i\le r$ and the
remaining $c_j=0$, and take $d_j=0$ except $d_m=1$. For each $i\le r$
choose the columns $Y_j e_i$ for $j>r$ to complete
$\{w_{ij}:j\le r,\ j\ne i\}$ to a basis of $k^m/ke_i$. This is possible
because each $w_{ij}$ has a nonzero $f_j$ coordinate that is absent from
the others for fixed $i$. The column choices for different $i$ are independent.
The point is smooth by $d_m=1$, and the first $r$ directions satisfy (2).

Use point coordinates $t_j$ and direction coordinates $z_{ij}$, giving
matrices
$$
A'=A+\sum_{j=1}^m t_j B_j,\qquad B_i'=B_i+\sum_{j\ne i}z_{ij}B_j.
$$
Write $P=\sum t_jY_j$, $h=\sum t_j b_j$, $q=\sum t_j c_j$ and $T=I+P$.
Multiply all matrices on the left and right, respectively, by
$$
\begin{pmatrix}T^{-1}&0\\-qT^{-1}&1\end{pmatrix}
\quad\text{and}\quad
\begin{pmatrix}I&-T^{-1}h\\0&1\end{pmatrix}.
$$
On the point equation $t_m-qT^{-1}h=0$ this restores the point matrix to
$A$. The point differential at the origin is $t_m$. We now use $t,z$ also
for first variations. When the coefficients vary, the same normalization
uses the four actual blocks of the point matrix in place of $T,h,q,t_m$ on
the open chart $\det T\ne0$. The computation that follows fixes the matrix
coefficients and differentiates in the point and direction variables.

For the last equation of (2) the differential at direction $i$ is
$$
\sum_{j\ne i} z_{ij}(Y_j e_i+Y_i b_j)-Y_i(Pe_i+Y_i h)
\pmod {ke_i}.
$$
Indeed, the first variations of $Y_i,b_i$ after normalization are
$\sum z_{ij}Y_j-PY_i$ and $\sum z_{ij} b_j-Pe_i-Y_i h$. The varying
quotient contributes no correction since $Y_i e_i=0$ at the origin.
The coefficients of the $z_{ij}$ form the chosen basis. Thus we can eliminate
all $z_{ij}$. The point term belongs to the span of the $w_{ij}$ for
$j\le r$, so the solution has $z_{ij}=0$ for $j>r$.

The differential of the first equation of (2) is then
$z_{im}-c_i h-qe_i=-t_{r+i}$. For the middle equation, restrict to variations
supported on $t_1,\ldots,t_r$. Now $Pe_i+Y_i h$ lies in the span of the
$f_j$, so all the eliminated $z_{ij}$ vanish. The variation of $c_i$ is
$-qY_i$, which kills $e_i$. Hence the middle differentials reduce to
$$
-c_i(Pe_i+Y_i h)=-\sum_{j\ne i,\ j\le r}\alpha_{ij} t_j.
$$
These are independent by construction. Together with $t_m$ and the
$-t_{r+i}$ this gives full row rank.

By the relative Jacobian criterion the incidence projects smoothly to the
coefficient space near this example, so its image contains a nonempty open.
The relative dimension is
$m+r(m-1)-1-r(m+1)=n-2-2r$. On this open incidence the directions have
$b_i,c_i\ne0$. An additional line in their span would create a minimal
dependence involving at least one of them, already excluded for general
systems. An additional independent line belongs to the projection of the
$(r+1)$-direction incidence, whose dimension bound in (1) is two smaller.
Removing it leaves a nonempty locus of the asserted dimension. Forgetting
the ordering of the $r$ lines has finite fibers there, proving the claim
for the points themselves.

### A different definition of star point

Under the [tangent-section definition of Cools and Coppens](https://arxiv.org/abs/0903.2005),
a star point requires the embedded tangent hyperplane section to be a cone
with that vertex. On a plane cubic this gives flexes, even though no
projective line lies on the smooth curve.

For $n\ge4$ a general $L$ has no such smooth point even on the possibly
singular hypersurface. In the block coordinates above, the quadratic term on
the tangent directions $d=0$ is $-cb$. A cone would require that term to
vanish identically since a homogeneous equation of a degree-$n$ cone with
this vertex uses only direction coordinates. The tangent hyperplane is not
a component, since the general hypersurface is irreducible. Indeed two
distinct factors would intersect in dimension at least $n-3$, and a repeated
factor would be singular along a hypersurface, both excluded by smoothness
or the singular-locus dimension above.

Condition on a fixed point of corank one and a nonzero tangent functional
$d$ on the direction space. Its kernel has dimension $a=n-2$. On that
kernel $b$ and $c$ are freely variable linear maps into $k^m$ and its dual.
If $b$ has rank $s$, the cost is $(a-s)(m-s)$. In bases with $b$ in rank
normal form, vanishing of the quadratic polynomial $c(z)b(z)$ imposes
$s(a-s)+s(s+1)/2$ independent conditions on $c$, one for each monomial
involving one of the first $s$ coordinates. The total is
$$
(a-s)m+s(s+1)/2\ \ge\ a(a+1)/2>a.
$$
This exceeds the $n-2=a$ parameters available after imposing the point
condition. Hence there are generically no such points.

## Verification scope

The linear algebra equivalence for singular pencils is formalized as
`DeterminantalLines.singularPencil_iff_compression`.
The geometric dimension counts and the Jacobian argument above are ordinary
mathematical proofs.
-/

open Module

namespace DeterminantalLines

/-- If every scalar occurs as a generalized eigenvalue of a pair, both
maps send one subspace into the same strictly smaller subspace. -/
theorem compression_of_all_scalars {K V : Type*} [Field K] [Infinite K]
    [AddCommGroup V] [Module K V] [FiniteDimensional K V] (A B : V →ₗ[K] V)
    (h : ∀ t : K, ∃ v : V, v ≠ 0 ∧ A v = t • B v) :
    ∃ U W : Submodule K V, finrank K W < finrank K U ∧
      U.map A ≤ W ∧ U.map B ≤ W := by
  classical
  let v (t : K) := (h t).choose
  have hv (t : K) : v t ≠ 0 := (h t).choose_spec.1
  have he (t : K) : A (v t) = t • B (v t) := (h t).choose_spec.2
  let U := Submodule.span K (Set.range v)
  have mem (t : K) : v t ∈ U := Submodule.subset_span (Set.mem_range_self t)
  let f := B.comp U.subtype
  have hk : LinearMap.ker f ≠ ⊥ := by
    intro hker
    obtain ⟨g, hg⟩ := f.exists_leftInverse_of_injective hker
    let T : Module.End K U := g.comp (A.comp U.subtype)
    refine Set.infinite_univ (α := K) ?_
    apply (Module.End.finite_hasEigenvalue T).subset
    intro t _
    let u : U := ⟨v t, mem t⟩
    have hu : u ≠ 0 := fun hz => hv t (congrArg Subtype.val hz)
    refine Module.End.hasEigenvalue_of_hasEigenvector (x := u) ⟨?_, hu⟩
    apply Module.End.mem_eigenspace_iff.mpr
    change g (A (v t)) = t • u
    rw [he, map_smul]
    exact congrArg (fun w : U => t • w) (LinearMap.congr_fun hg u)
  have hr : U.map B = LinearMap.range f := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨x.val, x.property, rfl⟩
  refine ⟨U, U.map B, ?_, ?_, le_rfl⟩
  · rw [hr]
    have hpos : 0 < finrank K (LinearMap.ker f) := Submodule.one_le_finrank_iff.mpr hk
    calc
      _ < finrank K (LinearMap.range f) + finrank K (LinearMap.ker f) :=
        Nat.lt_add_of_pos_right hpos
      _ = _ := f.finrank_range_add_finrank_ker
  · apply Submodule.map_le_iff_le_comap.mpr
    apply Submodule.span_le.mpr
    rintro _ ⟨t, rfl⟩
    change A (v t) ∈ U.map B
    rw [he]
    exact (U.map B).smul_mem t ⟨v t, mem t, rfl⟩

/-- A pencil is entirely singular exactly when its two generators
simultaneously compress a subspace. No independence of the generators
or restriction on the characteristic is needed. -/
theorem singularPencil_iff_compression {K : Type*} [Field K] [Infinite K]
    {n : ℕ} (A B : Matrix (Fin n) (Fin n) K) :
    (∀ s t : K, (s • A + t • B).det = 0) ↔
      ∃ U W : Submodule K (Fin n → K), finrank K W < finrank K U ∧
        U.map A.toLin' ≤ W ∧ U.map B.toLin' ≤ W := by
  constructor
  · intro h
    apply compression_of_all_scalars
    intro t
    obtain ⟨v, hv, he⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr (h 1 (-t))
    refine ⟨v, hv, ?_⟩
    rw [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
      one_smul, neg_smul, ← sub_eq_add_neg] at he
    exact sub_eq_zero.mp he
  · rintro ⟨U, W, hdim, hA, hB⟩ s t
    let f := (s • A + t • B).toLin'.comp U.subtype
    have hf (u : U) : f u ∈ W := by
      change (s • A + t • B).mulVec u.val ∈ W
      rw [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec]
      exact W.add_mem (W.smul_mem s (hA ⟨u.val, u.property, rfl⟩))
        (W.smul_mem t (hB ⟨u.val, u.property, rfl⟩))
    let g := f.codRestrict W hf
    have hk : LinearMap.ker g ≠ ⊥ := LinearMap.ker_ne_bot_of_finrank_lt hdim
    obtain ⟨u, hu, hn⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hk
    refine Matrix.exists_mulVec_eq_zero_iff.mp ⟨u.val, fun hz => hn (Subtype.ext hz), ?_⟩
    exact congrArg Subtype.val (show g u = 0 from LinearMap.mem_ker.mp hu)

end DeterminantalLines
