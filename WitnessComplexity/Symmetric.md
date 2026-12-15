# Complexity of symmetric subrank and symmetric border subrank

Let $D_{d,r}(z)=\sum_{i=1}^r z_i^d$. The symmetric subrank of a form $F$ is the greatest $r$ for which some linear substitution gives $D_{d,r}$. For symmetric border subrank the diagonal form need only belong to the closure of the substituted forms. We use Euclidean closure over the reals and Zariski closure over the complex numbers. See [Biaggi, Draisma, de Nooij and van Santen](https://arxiv.org/abs/2604.12801) for the geometric setting.

**Theorem.** For every fixed degree $d\ge4$, on dense integer forms, each threshold decision is NP-hard over the complex numbers and $\exists\mathbb R$-complete over the reals. In the complex reduction positive instances have exact rational substitutions. In the real reduction even the negative instances have exact complex substitutions. These are deterministic polynomial-time many-one reductions.

All these hardness results hold for forms
$$
 F(x,y)=\sum_j y_j P_j(x),\qquad \dim x=n,\qquad \deg P_j=d-1,
$$
at threshold $n$. Positive instances admit an exact restriction and negative instances fail even the border test. For exact symmetric subrank in each fixed degree $d\ge5$ we also give equivalence to polynomial feasibility over every field of characteristic zero.

These are written proofs for independent review. The problem extracts a diagonal form from the input. Waring rank asks for a decomposition in the opposite direction.

## 1. What survives a limiting substitution

Let $\mathcal G$ be a finite list of degree $e$ homogeneous polynomials on coefficient vectors in $K^n$. Take as the $P_j$ a basis of the degree $d-1$ forms killed by all
$$
 (\partial_i g)(\partial_x),\qquad g\in\mathcal G,\quad 1\le i\le n.
$$
A polynomial in a coefficient vector acts by substituting the partial derivatives in its place. We use $e<d$, except that we also allow $e=d$ over the reals if all the $g$ are nonnegative.

* If the common singular vectors, where every first derivative of every $g$ vanishes, span $K^n$, there is an exact substitution at $n$.
* An exact substitution at $n$ requires a basis of common zeros of the $g$. A border substitution at $n$ requires at least one nonzero common zero.

For the first assertion choose a basis of singular vectors $v_i$. Each $(v_i^t x)^{d-1}$ belongs to the space spanned by the $P_j$, by differentiation. Substitute linear functions of $x$ for the $y_j$ to make $\sum_i(v_i^t x)^d$, then change coordinates.

For the second assertion every substitution producing a smooth projective hypersurface must have injective $x$ part. Indeed any nonzero vector mapped to $x=0$ is a zero where all first derivatives vanish. Smoothness here means absence of a nonzero singular vector over an algebraic closure. The singular locus in the space of forms is closed by projection from projective space. Thus even in the border problem the threshold cannot exceed $n$, as the diagonal form is smooth.

At threshold $n$ write the $x$ substitution as $x=Az$ with $A$ invertible. In $x$ coordinates the resulting form is a sum of linear forms times the $P_j$. It is killed by $g(\partial_x)$ by the product rule, since each $(\partial_i g)(\partial_x)$ kills every $P_j$ and Euler's identity implies the same for $g(\partial_x)$. In $z$ coordinates the resulting form $H$ therefore satisfies
$$
 g(B\partial_z)H=0,\qquad B=A^{-t}.
$$
In a real convergent sequence normalize $B$ by its norm and take a subsequential limit. The equations persist with a nonzero matrix. Over the complex numbers the incidence defined by these equations in $(H,[B])$ has closed projection by projectivity, and we work in the smooth open neighborhood of the diagonal form. Substituting the diagonal form gives
$$
 \frac{d!}{(d-e)!}\sum_i g(B e_i) z_i^{d-e}=0.
$$
Thus each column is a common zero, using nonnegativity when $d=e$ over the reals. In the exact case the columns form a basis.

For a system of quadrics $q$ we can use $g=q^2$ when the degrees allow it. Every common solution is then singular for the list. The basis computation throughout uses rational linear algebra in polynomial dimension for fixed degrees. Determinant bounds give polynomial bit size, and denominators can be cleared separately in each basis vector without changing its span.

## 2. Real hardness in degree four and above

Start with [ETR-INV, Theorem 7 of Abrahamsen, Adamaszek and Miltzow](https://arxiv.org/pdf/1704.06969). Its variables lie in $[1/2,2]$ and its equations have types $X=1$, $X+Y=Z$, $XY=1$. Introduce slack variables by $X-1/2=a^2$ and $2-X=b^2$. All coordinates in a feasible real assignment now have absolute value at most two.

For the extra complex promise homogenize these equations, including the slack equations, to degree two in a new variable $v$. Add $v^2=v$ and $h^2=v-1$. Over the reals this forces $v=1$, $h=0$. Over the complex numbers there is always the assignment with $v=0$, all old variables zero and $h=\sqrt{-1}$. Replace every square by a product with a separate copy tied by linear equality. Call the resulting coordinates $X_i$ and put $U_i=X_i+4$.

Use homogeneous coordinates $s,x_i$ and one $w_{ij}$ for each distinct unordered product of different indices needed after the shift. Translate the equations linearly in the symbols $1,U_i,U_iU_j$ by replacing them respectively with $s^2,x_i^2,w_{ij}^2$. Add
$$
 s w_{ij}=x_i x_j,\qquad x_i^2+a_i^2=9s^2,\qquad w_{ij}^2+b_{ij}^2=49s^2
$$
with fresh coordinates $a_i,b_{ij}$. A nonzero real solution has $s\ne0$, and normalization to $s=1$ recovers a solution of the initial instance.

Conversely a feasible assignment has $2\le U_i\le6$. Take $s=1$, choose $x_i$ with $x_i^2=U_i$, set $w_{ij}=x_i x_j$, and take square roots for the slack coordinates. All coordinates are nonzero. This also works over the complex numbers for the displayed assignment there, since $|U_i|\le6$ and $U_i\ne0$. Independently vary the signs of the $x_i,a_i,b_{ij}$, updating the products. Each coordinate transforms by a distinct sign character, including the constant coordinate and the pair characters. Summing these vectors against any one character isolates its coordinate by cancellation. Hence they span. Apply Section 1 to the squares of the homogeneous quadratic equations. This proves the real lower bounds and the complex promise.

## 3. Complex hardness from a matrix space

In the complex quartic case a sum of complex squares can vanish by cancellation. Instead we use cubic differential operators. Take the matrix space from [the masked moment construction](Moments.md) with $k=2$ and $t=3$, using the first flattening. In a positive instance it has a basis of rational rank-one matrices. In a negative instance it contains no nonzero matrix of rank at most two over the complex numbers.

Take $n$ to be the dimension of that space. In a rational basis its general element is a matrix of linear forms in $n$ coordinates. Take as $\mathcal G$ all its minors of size three. Each rank-one matrix is singular for all these cubics because its minors of size two vanish. On a negative instance there is no nonzero common zero. Section 1 gives the complex result for every $d\ge4$, with the positive substitution defined over the rationals.

## 4. Exact feasibility and upper bounds

For any characteristic-zero field and $d\ge5$ use the quadratic equations from the affine chart of [the ordinary subrank construction](Subrank.md), namely $xx^t\in W$ for its explicitly constructed matrix space $W$. Every $e_i$ with $i>0$ solves them and a solution with $x_0=1$ is equivalent to feasibility of the original polynomial system. Thus the solutions span precisely in the feasible case. Apply Section 1 to the squares of these equations. This establishes the lower reduction without assuming decidability over the rationals.

For general input forms cap the threshold at the number of variables, since the first derivative space of any restriction has at most that dimension, a closed rank bound attained at $r$ by the diagonal form on $r$ variables. Exact restriction uses polynomially many coefficient equations in the entries of a substitution. For real border restriction take the graph of the map sending a substitution to all residual coefficients, and the plane on which residuals are zero and the substitution is unrestricted. Their distance is the infimum of the residual norm. Both sets have polynomial descriptions. Membership follows by the distance-zero theorem of Schaefer and Štefankovič, see [Schaefer, Cardinal and Miltzow, A40](https://arxiv.org/pdf/2407.18006).

## 5. Tensoring with an auxiliary form

The separation in Sections 2 and 3 persists at the product threshold $na$ after grouping with any symmetric order-$d$ tensor on $a$ coordinates that itself restricts to $D_{d,a}$. In fact the negative assertion uses no hypothesis on the auxiliary tensor beyond its format.

Identify forms with symmetric coefficient tensors in characteristic zero. The grouped form is still linear in the enlarged $y$ block, with $na$ coordinates in the enlarged $x$ block. For each auxiliary linear functional $\lambda$ use
$$
 \widetilde g(v)=g((1\otimes\lambda)v).
$$
Its first derivatives kill all the new coefficient forms in the differential sense of Section 1. Indeed contracting $e-1$ slots uses the original derivative on the original slots and $\lambda$ on each auxiliary slot, up to the scalar from differentiating the linear projection. The contraction on each original $P_j$ gives zero. Thus the necessity argument applies unchanged, with a single normalized inverse transpose for all these equations. For a nonzero column of the resulting matrix choose $\lambda$ projecting it to a nonzero vector. This forces a nonzero original common zero, excluded in the negative cases. Positive exact restrictions tensor together. Grouping here pairs corresponding tensor slots and does not mean multiplying the two polynomials.

