# A projective line reduction for three by three matrix multiplication

Work over $\mathbb C$ with tensor border rank allowing arbitrary summands. Symmetry need not fix a decomposition. It acts here on limits of their entire spans.

We use the Borel fixed point method of border apolarity, as in Conner, Harper and Landsberg, *New lower bounds for matrix multiplication and the 3x3 determinant*, arXiv:1911.07981. The aim is to bound the number of free parameters in an exact membership test. Finding equations for its closed locus remains a separate problem.

## 1. Eliminating one factor

Let $T\in A\otimes B\otimes C$ and $W=T(C^*)\subset A\otimes B$. For $1\le r\le\dim(A\otimes B)$ let $\mathcal G_r$ be the closure in $\operatorname{Gr}(r,A\otimes B)$ of the spans of $r$ independent elementary tensors $a_i\otimes b_i$.

**Span criterion.** Border rank at most $r$ is equivalent to the existence of $E\in\mathcal G_r$ containing $W$.

**Proof.** For a tensor of rank at most $r$, extend the span of its first two factors to dimension $r$ by elementary tensors. These span the ambient space. The incidence $T\in E\otimes C$ projects to a closed set of tensors by projectivity of $\mathcal G_r$. This proves necessity for border rank. Conversely in a Grassmann chart about $E$ write nearby planes as graphs of maps from $E$ into a fixed complement. Move all slices of $T$ along the graph. This gives a regular family specializing to $T$. Over the dense set of elementary spans the resulting tensors have rank at most $r$. $\square$

Take three-dimensional $U,V,H$, and put $A=U\otimes H$, $B=H^*\otimes V$. The nine output slices of matrix multiplication span
$$
 W=U\otimes \langle I_H\rangle\otimes V
    \subset U\otimes\operatorname{End}(H)\otimes V .
$$
Indeed the output $(i,j)$ pairs the inner indices by the identity. Every nonzero member has matrix rank at least three. Looking only for elementary matrices in $W$ loses the freedom in the extra $r-9$ dimensions of $E$.

## 2. The grid of invariant planes

**Theorem.** For $9\le r\le20$ the border rank test reduces to intersection of $\mathcal G_r$ with a finite union of points, projective lines and plane conics in Plücker space. The candidate families are defined over the rationals. The intersections are tested over the complex numbers.

**Proof.** The upper triangular groups of $U,V,H$ act on the outer indices and by conjugation on the middle factor. They preserve both $W$ and the elementary tensors. Thus the solution locus inside $\mathcal G_r$ is projective and stable under a connected solvable group. If nonempty it contains a fixed point by the Borel fixed point theorem. Conversely such a fixed point suffices by the span criterion.

Invariance under the outer diagonal tori gives a direct sum
$$
 E=\bigoplus_{i,j=1}^3 u_i\otimes E_{ij}\otimes v_j .
$$
Each $E_{ij}\subseteq\operatorname{End}(H)$ contains $I_H$. Invariance under outer transvections is equivalent to
$$
 E_{ij}\subseteq E_{ab}\qquad(a\le i,\ b\le j).
$$
Invariance under the inner diagonal torus gives
$$
 E_{ij}=D_{ij}\ \oplus\!
 \bigoplus_{(s,t)\in F_{ij}}\mathbb C e_{st},
 \qquad s\ne t,\qquad
 \mathbb C I_H\subseteq D_{ij}\subseteq\mathrm{Diag}_3 .
$$
Here $e_{st}$ are the matrix units. For inner invariance impose $[e_{ab},E_{ij}]\subseteq E_{ij}$ for each $a<b$. Differentiating conjugation proves necessity. Exponentiating the commutator gives sufficiency since the transvections and diagonal torus generate the group.

Only dimension-two $D_{ij}$ can vary. Such a plane is a line modulo scalars, parametrized by $\mathbb P^1$. If two entries of a nonscalar generator coincide, this is one of three fixed rational choices. Call the other planes regular. For a regular plane, commutators with a generator give all three strictly upper matrix units. Each such block costs at least four of the extra dimensions
$$
 q=\sum_{ij}(\dim E_{ij}-1)=r-9 .
$$
So does every block northwest of it, by inclusion. Two incomparable regular blocks would have northwest rectangles whose union has size at least three. This would cost at least twelve. Since $q\le11$, all regular blocks are comparable, hence have the same diagonal plane. There are at most two of them.

Fix the discrete choices of dimensions, roots $F_{ij}$ and repeated-entry lines. Represent the common remaining diagonal generator by $\operatorname{diag}(s,t,0)$, with $[s:t]\in\mathbb P^1$. Use it in each of the $m\le2$ regular slots. The Plücker wedge is homogeneous of degree $m$ and nowhere zero, since in every slot the generator remains independent of the scalar. With two slots, expansion in the two independent diagonal directions modulo scalars gives independent coefficients of $s^2,st,t^2$, distinguished by the choices of basis vectors in these slots.

The remaining tests for containment and conjugation invariance either hold identically, fail identically or restrict the parameter to a rational point. Indeed the only varying diagonal spaces coincide, and containment of a fixed vector in such a plane is one linear condition. Commutators of matrix units are fixed, and commutators of a diagonal generator with upper units are linear multiples of those units. For a whole parameter family retain also its specializations with repeated entries, keeping its chosen root spaces unchanged. The conditions are closed and all these points still contain $W$. Configurations with fewer roots at special values are covered by the separate discrete choices. Taking all admissible patterns proves the theorem. $\square$

## 3. A complete obstruction in one parameter

For degree $b>0$ let $J_b$ be the homogeneous forms $P$ of degree $b$ on $\bigwedge^r(A\otimes B)$ for which
$$
 P\left(\bigwedge_{i=1}^r (a_i\otimes b_i)\right)=0
$$
identically in all the vectors. These are finite linear conditions on coefficients, by polynomial identity. The common zeros in projective space of all the $J_b$ are exactly $\mathcal G_r$ by definition of Zariski closure. In particular the test includes the Plücker equations.

For a line or conic substitute its wedge into these forms. A degree $b$ form gives a binary form of degree $mb$. The family has a solution if and only if all restrictions vanish identically or all nonzero restrictions have a common linear factor. Indeed a projective point on a line of parameters is cut out by one linear equation and the field is algebraically closed. On a discrete candidate simply require every value to vanish.

**Finite certificates of failure.** On each failed family choose one nonzero restriction. For each distinct root choose another restriction excluding it. This gives at most $1+mb$ forms for that family if the first has degree $b$ before restriction. A failed discrete candidate needs just one form. Conversely any such covering by exclusions proves border rank greater than $r$. This gives no small bound on the degree needed to start or finish the exclusions.

**A preliminary filter.** On any candidate $E$ write $M$ for its generic matrix of linear forms and $R=\operatorname{Sym}(E^*)/I_2(M)$. A necessary condition is $\dim R_j\ge r$ for every $j\ge1$. On an elementary span, powers of dual basis coordinates interpolate the $r$ basis points. The inequality is closed on Grassmann charts, since it bounds above the rank of the degree-$j$ multiples of the minors. This filter alone does not certify membership. In particular a passing invariant plane need not have an invariant basis of elementary tensors.

The grid argument works unchanged for rectangular outer dimensions and inner dimension three whenever $r-\dim W\le11$. Its one-parameter bound uses the two-dimensional diagonal quotient of the inner algebra. Larger inner dimension requires a new analysis.
