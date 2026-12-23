# One ordinary comparison for coupled exterior multiplication

Use the trilinear convention of [the linked family](Linked.md). We strengthen the decision result there to a deterministic same-field polynomial-time **many-one** reduction for arbitrary simultaneous determinant prescriptions. This also works for the following perturbations over any fixed finite field. No basis or decomposition is given.

## A class defined by the source

Use $r\ge8$, $d=\lfloor r/2\rfloor$, $U=k^r$ and

$$
 Y=\bigoplus_{j=0}^{d-1}\bigwedge^j U,\qquad
 Z=\bigoplus_{j=1}^{d}\bigwedge^j U,\qquad M=Y\oplus Z^\vee.
$$

On three copies of $M$ write $u_i$ for the degree-one part of $y_i$ in $v_i=(y_i,z_i)$. Put $D_i=\ker u_i$ and $E_i=(\bigwedge^2 U)_i^\vee\subset D_i$. Start with the cyclic sum of $z_{i+2}(u_i\wedge y_{i+1})$. Add **any** trilinear form vanishing whenever two arguments are in their respective $D$ spaces or one argument is in its $E$ space. This includes arbitrary trilinear forms on the three $r$-dimensional quotients and arbitrary terms using two such quotients and a third argument modulo $E$. Allow arbitrary independent changes of the three bases.

**Theorem.** For every source in this class, against an arbitrary target of matching format, a single ordinary TI instance decides if there is a comparison with the three requested determinants. On the unperturbed family this holds even though static equivariant spanning lists on every mode require superpolynomial size, and the tensor is geometrically indecomposable.

## Recovering the spaces

The recovery in [Linked.md](Linked.md#exposing-the-hidden-quotients) still works. For a vector in $D_i$ the contracted bilinear form vanishes on $D_{i+1}\times D_{i+2}$, so its rank is at most $2r$ by a row and column partition. For a vector outside $D_i$ the restriction to this product has rank at least $\binom{r-1}{2}>2r$. The elementary subspace membership procedure there recovers $D_i$ in $q^r\operatorname{poly}(\dim M)$ time.

Write $U_i=M_i/D_i$. The restrictions to $U_i,D_{i+1},D_{i+2}$ do not change. Take their last two kernels $K_{i+1},L_{i+2}$ respectively. In the displayed presentation these are $Z_{i+1}^\vee$ and $Y'_{i+2}\oplus E_{i+2}$ with $Y'$ obtained from $Y$ by omitting degree one. Thus $E_i=K_i\cap L_i$ and the two natural projections identify

$$
 D_i/E_i \ \simeq\ (D_i/K_i)\oplus(D_i/L_i).
$$

The restrictions with an argument in $E_{i+2}$ still descend to $U_i,U_{i+1},E_{i+2}$ and induce the exterior product $U_i\times U_{i+1}\to E_{i+2}^\vee$ in the original presentation.

Run the same bounded computations on the target. Abort with a fixed no pair on any failed required dimension, descent, splitting or template test below. This is safe under the source hypothesis. If even an ordinary comparison exists, the target is another scrambled presentation in the class and all the computations are valid there. Conversely retain the entire original trilinear form in the final comparison. No test on an arbitrary target can create a spurious yes answer.

## Determinants on the large quotients

Use the named subspaces and quotients on both sides, with inclusions and projections. These data respect every comparison. For each $i$ regard the restricted form as a multiplication with labels $U_i$ from $D_{i+1}/K_{i+1}$ to $(D_{i+2}/L_{i+2})^\vee$. Choose any basis of $U_i$. Find endpoint bases identifying the multiplication with the template

$$
 x\times(y_j)_{j\in J}\longmapsto (x\wedge y_j)_{j\in J},\qquad
 J=\{0,2,3,\ldots,d-1\},
$$

where the spaces in position $j$ are $\bigwedge^j U_i$ and $\bigwedge^{j+1} U_i$. Any choice of label basis works because a change of labels lifts by exterior powers. With fixed labels the endpoint basis problem is constructive module isomorphism. On the direct sum of the two endpoints use as operators the two summand projections and the individual arrows, extended by zero. An intertwining isomorphism is exactly a pair of endpoint changes. Use [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf), which costs polynomial time over a fixed finite field.

Let $g$ denote the as yet unknown label comparison on $U_i$. In the template coordinates the diagonal blocks of the two endpoint comparisons in degree order are respectively

$$
 \lambda_j\bigwedge^j g,\qquad
 \lambda_j\bigwedge^{j+1}g\quad (j\in J)
 \tag{2}
$$

for nonzero scalars $\lambda_j$, and all other blocks move only towards higher degrees. To prove this, first compose with inverse exterior powers to make the label change identity. Denote the resulting endpoint maps by $P,Q$. Then $Q(x\wedge y)=x\wedge P(y)$. For a basis wedge indexed by $I$, the value $P(e_I)$ is killed by multiplication by each $e_a$ with $a\in I$. Thus only supersets of $I$ occur. The same argument for $Q$ uses a presentation of each output basis wedge as $e_a\wedge e_I$. At equal degrees there is no mixing. The diagonal coefficient on each $I$ equals that on every one-letter enlargement. The incidence graph between $j$-sets and $(j+1)$-sets is connected because single replacements connect all $j$-sets. This proves (2), including $j=0$.

Mark the descending degree filtrations and their graded identifications. Force the exterior powers of $g$ by successive exterior multiplications starting at the pinned scalar line. For each $j$ introduce a line with unknown multiplier $\lambda_j$ and use the two tensor product identifications in (2) on the graded pieces. Every comparison extends by the proof just given, independently of the template bases found on the two sides. The determinant on a block of degree $a$ with this multiplier is

$$
 \lambda_j^{\binom ra}(\det g)^{\binom{r-1}{a-1}},
$$

using exponent zero for the second factor if $a=0$. The top exterior line supplies $\det g$. The determinant identity follows by triangularization. Multiply the blocks and invert the result on the dual endpoint to get the actual determinants on both quotient types.

## The remaining layer and the ambient volumes

For the recovered product $F:U_i\times U_{i+1}\to E_{i+2}^\vee$, solve for maps $H:U_i\to U_{i+1}$ such that $F(x,Hx)=0$ identically. Use diagonal and polarized basis equations, valid also in characteristic two. In template coordinates $x\wedge Hx=0$ forces $H$ scalar by using individual basis vectors and their pairwise sums. Thus there is one line of solutions and every nonzero solution is invertible. Choose such a map on each side. The products $F(x,Hy)$ identify $\bigwedge^2 U_i$ with $E_{i+2}^\vee$. An actual comparison with quotient maps $g_i,g_{i+1}$ necessarily satisfies $g_{i+1}H=\mu H' g_i$ with $\mu\ne0$. Consequently its action on the dual of $E_{i+2}$ is $\mu\bigwedge^2 g_i$ in these identifications. Force this graded action by another scalar line and the same tensor product construction. Its determinant is $\mu^{\binom r2}(\det g_i)^{r-1}$. Invert for $E_{i+2}$.

For each mode concatenate an ordered basis of $E_i$, lifts of the two quotient bases of $D_i/E_i$ and lifts of a basis of $U_i$. If the resulting matrices in the original coordinates are $C_i,C'_i$, the ambient determinant is the product of the calculated graded determinants times $\det C'_i/\det C_i$. This factor also accounts for any independent basis choices used by the module algorithms. Use bilinear multiplication of lines to take products and powers, and pairings to invert. Mark the desired final scalar by a nonzero vector on each side. The scalar equations must all hold on the **same** comparison. The [packing argument](Branch.md#packing-the-named-data) gives one ordinary tensor pair.

The total exterior dimension $2^r$ and the membership cost $q^r$ are polynomial in the dense input size for fixed $q$. This proves the reduction. The quotient dimension bound is important. Encoding an arbitrary tensor in the perturbation on $U_1,U_2,U_3$ would cost exponential size in its side length.
