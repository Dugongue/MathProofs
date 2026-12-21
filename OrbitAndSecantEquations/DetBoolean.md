# Polynomial-degree separators for the Boolean determinant instances

The specific choice of outside points matters in degree lower bounds. We give the opposite conclusion for the two Boolean reductions below to that of [the exponential separation example](DetExplicit.md).

**Theorem.** Each negative instance in either family of Section 1 admits an equation of the size-$d$ determinant orbit closure separating it, of degree bounded by a fixed polynomial in $d$. The statement uses standard monomial coefficient coordinates in the full ambient space and applies also after restriction to the padded quartic slice in the second family.

One may sum over exponentially many labelings while keeping polynomial degree. This proof does not assert that the resulting separating equations have small circuits. In particular a degree lower bound for ideal generators, or even a pointwise bound at a different family of outside points, cannot be read as an exponential degree lower bound at these Boolean points.

## 1. The two families

In both, $r=d-1$ and there are $2r$ variables in pairs $x_i,y_i$, two scalar markers, a scalar $z$ and the homogenizing variable $w$. Include unused variables as needed. At $w=1$ and all other coordinates zero both families have derivative $dz$. On $z=0$ the tangent quadratic there is $-\sum x_i y_i$. We always polarize so that diagonal evaluation recovers the original homogeneous term.

**Simple markers.** Take $r$ literal indices with involution $i\leftrightarrow\bar i$ pairing opposite literals. Let $\mathcal T$ consist of the distinct clause triples and their complements, all with positive integer weights $b_e$ and distinct indices within each triple. A negative instance means that there is no coloring by two colors with opposite literals different and every triple nonmonochromatic. Set $d_i=w+i t$, $D_S=\prod_{i\notin S}d_i$ with the indices numbered from one. Use
$$
 zD_\varnothing-\sum_i x_i y_i D_{\{i\}}+
 u\sum_{\{i,j\}\text{ opposite}} x_i x_j D_{\{i,j\}}+
 w\sum_{e\in\mathcal T} b_e D_e\prod_{i\in e} x_i.
$$
Thus the tangent cubic has marker terms
$$
         -t\sum_i\left(\sum_{j\ne i}j\right)x_i y_i
                      +u\sum_{\{i,j\}\text{ opposite}} x_i x_j
$$
and the remaining terms are exactly the weighted triples.

**Three-dimensional markers.** Take $p$ vertices, $r=3p$, and group the coordinates at vertex $i$ as triples $x_i,y_i$ indexed by $0,1,2$. Take the quartic construction from [the degree proof, Section 1](DetDegrees.md) with one-dimensional label spaces, no extra pairs and markers $\lambda_i=i$, using a nonzero real scalar tensor on each hyperedge of a three-uniform hypergraph. The negative instances are the non-two-colorable hypergraphs. Homogenize to degree $d$. Here the tangent cubic has marker terms
$$
                   \sum_i x_i^{\mathsf T}(tA+s i B)y_i,
        \qquad A=E_{01}+E_{12},\qquad B=E_{10}-E_{21},
$$
and for each hyperedge a nonzero trilinear term on its three $x$ blocks. We use only these properties of the jets. The proof also permits any real higher order terms on the chart in both families.

## 2. A spectral construction at zeros

Let $F$ be a variable degree-$d$ form and let $a$ be a zero with nonzero partial derivative in $z$. Translate there and choose tangent coordinates by holding $w$ and unused variables fixed and solving the linearized equation for $z$. Write $q,c$ for the polarized tangent quadratic and cubic. Let $E$ be the subspace in these tangent coordinates with markers set to zero, of dimension $2r$. Work first where $q|_E$ is invertible. For each marker direction subtract its $q$-orthogonal projection onto $E$ to obtain $r_t,r_u$ or $r_t,r_s$. Form operators $M_j$ on $E$ for these markers by
$$
                  q(M_j v,w')=-3c(r_j,v,w').
$$
In particular these are self-adjoint for $q$.

For a linear substitution into the determinant the tangent normal form recalled in [the degree proof, Section 1](DetDegrees.md) gives a split $E=E_+\oplus E_-$ into maximal isotropic subspaces on each of which $c$ vanishes. Indeed the matrix at the zero has corank one, and the $2r$ forms from its last row and column give coordinates on $E$ by nondegeneracy of $q|_E$. The adjusted markers are in the common kernel of those forms by the same quadratic normal form. Thus $c(r_j,-,-)$ vanishes on each of the two subspaces, so $M_j$ preserves both.

In the simple case take $S=M_t$. In the second case use
$$
              S=M_tM_s+M_sM_t+(2r+1)M_t M_s^2 M_t .
$$
In both cases $S$ is self-adjoint, and for a determinant the two restrictions are adjoint for the perfect cross pairing. Its characteristic polynomial is therefore the square of a monic degree-$r$ polynomial.

At the test point in either family the characteristic polynomial is likewise a square, with $r$ distinct eigenvalues. Its eigenspaces are exactly the coordinate planes of the $r$ pairs. In the first family this follows from the distinct sums in the marker term. In the second, $M_t,M_s$ act by $A,iB$ on each $y_i$ block and by their transposes on $x_i$. Hence $S$ is diagonal with values
$$
                   i,\quad -(2r+1)i^2,\quad -i
$$
in that order on both blocks, all distinct across all vertices and positions.

For arbitrary $S$ let $g$ be the monic degree-$r$ polynomial whose square matches the leading $r+1$ coefficients of the characteristic polynomial. This is defined polynomially in those coefficients by triangular recursion. On a determinant with $g$ having distinct roots, each corresponding eigenspace is two-dimensional and split into a line of $E_+$ and a line of $E_-$. Indeed $g$ is the common characteristic polynomial of the two restrictions, which are then diagonalizable. Different eigenspaces are orthogonal for $q$, so the restriction to each is nondegenerate.

## 3. An equation by summing instead of multiplying

Take every ordering $\alpha_1,\ldots,\alpha_r$ of the roots of $g$. The positions now refer to the $r$ pairs, including the three positions of each vertex in the second family. Using coordinate directions $e_{x_j},e_{y_j}$ in $E$, set
$$
 \begin{aligned}
   K_i&=\prod_{j\ne i}(S-\alpha_j I),\\
   a_i&=K_i\sum_j e_{x_j},\qquad b_i=K_i\sum_j(e_{x_j}+e_{y_j}),\\
   \Delta_i&=q(a_i,b_i)^2-q(a_i,a_i)q(b_i,b_i).
 \end{aligned}
$$

For both choices of the sign independently at each $i$, take the ordered pair $v_i,w_i$ to be the two vectors
$$
        q(b_i,b_i)a_i+\big(-q(a_i,b_i)\pm\sqrt{\Delta_i}\big)b_i
$$
in either order. When the spectral planes are as above and the $q(b_i,b_i),\Delta_i$ are nonzero, these are nonzero representatives of the two distinct isotropic lines of the corresponding plane. In the determinant case they thus have opposite colors in the split $E_+,E_-$. Include in every summand the common check factor
$$
              \operatorname{disc}(g)\prod_i q(b_i,b_i)\Delta_i .
$$
If this is zero the contribution is set to zero by multiplication.

In the simple case multiply this check by
$$
       \prod_{\{i,j\}\text{ opposite}} c(r_u,v_i,v_j)
              \prod_{\{i,j,k\}\in\mathcal T} c(v_i,v_j,v_k).
$$
In the three-dimensional case multiply the check by
$$
      \prod_{i=1}^p c(r_t,v_{i,0},w_{i,1})c(r_t,v_{i,1},w_{i,2})
                 \prod_{\{i,j,k\}} c(v_{i,b},v_{j,b'},v_{k,b''}).
$$
Here the last product uses one choice of positions $b,b',b''$ per hyperedge at which the prescribed trilinear term is nonzero in the original instance. In each case square the result and sum over all orderings and choices of signs.

At any determinant with a valid chart, every summand vanishes. In the simple case nonvanishing forces the colors of the $v_i$ to solve the coloring instance, since a factor with two same-color inputs and a radical marker vanishes, as does a monochromatic cubic. In the three-dimensional case the first factors force all three $v$'s at a vertex to have the same color, using that $w_{i,j}$ has the opposite color to $v_{i,j}$. The last factors force a proper coloring.

In contrast, at the given test point the $K_i$ are nonzero real scalar multiples of the coordinate plane projections. All orderings have nonzero check factor, positive discriminants $\Delta_i$ and real vectors. The ordering matching the original pairs admits signs choosing the $x$ directions as all $v$'s and the $y$ directions as all $w$'s. Every indicated factor is nonzero for this choice by the displayed tangent cubics. Thus the sum of real squares is positive.

## 4. Polynomial descent and degree

The sum over signs removes all odd powers of the square roots, leaving a polynomial in the roots $\alpha_i$. The sum over orderings makes that polynomial symmetric, since all label-dependent choices refer to positions. Express it in the elementary symmetric functions and substitute the coefficients of $g$. It is now rational in the coefficients of $F$ and coordinates of $a$, with denominators only powers of the chart denominators.

The total degrees, including the powers needed to clear denominators, are polynomial in $d$. Here are details ensuring that the number of summands does not enter this estimate.

* Tangent coefficients use derivatives of order at most three, evaluated at $a$, and solving one linear equation. Each derivative has total degree $O(d)$ in coefficients and $a$. Inverting $q|_E$ uses determinants of order $O(d)$ with common denominators. All subsequent marker operations up to $S$ have bounded word length. Thus all entries of the chart data have common denominator and numerator degrees polynomial in $d$.
* Before substituting the elementary symmetric functions the expression has polynomial degree in the chart data and the roots together. There are $O(d^3)$ cubic factors per product and $K_i$ has degree at most $r-1$ in $S$ and roots. Removing square roots of polynomial-degree discriminants costs at most a polynomial factor. Fundamental symmetric polynomial reduction preserves weighted degree, with the elementary symmetric function of order $i$ given weight $i$. Its substitute from $g$ has degree $i$ in entries of $S$ by the triangular recursion, giving the desired bound.

Clear denominators with one extra power of each chart denominator, using the $z$ derivative and the cleared determinant of $q|_E$. The resulting polynomial $J(F,a)$ vanishes at every zero of a determinant substitution. This includes failed charts by the extra powers. It remains nonzero at the origin of the given affine chart of the negative instance.

Finally let $a_0$ be that chart point ($w=1$, other coordinates zero). Choose a direction $v$ independent of $a_0$ with $F_{\rm test}(v)\ne0$. Divide the polynomial $J(F,a_0+\xi v)$ in $\xi$ by $F(a_0+\xi v)$ and clear powers of the leading coefficient $F(v)$ in the remainder. Ordinary pseudo-division takes polynomially many steps, each increasing the coefficient degree by at most one on replacing a leading power by the division relation. For general determinant substitutions the divisor has degree $d$ and simple roots, since the matrices at $a_0$ and $v$ can be prescribed independently and one may take a diagonal pencil with distinct roots. Hence every remainder coefficient vanishes on a dense family of determinant substitutions, thus on the orbit closure. At the negative instance the constant remainder coefficient is nonzero by evaluation at $\xi=0$, since the divisor vanishes there and its leading coefficient is nonzero. This is the required polynomial-degree equation.
