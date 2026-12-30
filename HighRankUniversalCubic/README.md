# Universal incidence on cubics with uniformly high tangent rank

Work over the rationals, testing smoothness and ranks geometrically. For every integer $R\ge2$ the [simultaneous incidence construction](../LinesAndFieldsOnCubics/Simultaneous.md) can be carried out with the additional requirement that the second fundamental form have rank at least $R$ at **every** geometric point. The number of variables can be taken arbitrarily large. In fact the full affine Hessian can be required to have rank at least $R+2$ at every nonzero vector.

In particular a single smooth rational Fano cubic can have all the following properties.

1. The full one-step extension family of marked planes realizes any one prescribed projective morphism over a projective base. This assertion is unconditional and the family is fixed before choosing the cubic.
2. In every positive degree and with any number of markings, the whole genus-zero stable-map stack over an algebraic closure is integral, of expected dimension, locally a complete intersection and terminal in smooth charts. The coarse space has rational singularities.
3. For every smooth projective curve of genus $g\ge1$ over the algebraic closure and every line bundle of degree at least $3g$, the full coefficient scheme of maps to the cubic has terminal singularities, including at tuples with base points.
4. Any two rational points can be joined by at most three rational lines with polynomial height bounds. Under the [integer-definition hypothesis of the distance theorem](../LinesAndFieldsOnCubics/RationalCubic.md), this same cubic can have diameter exactly three with universal computably enumerable adjacency at distance two.

The rank assertion is an open-condition refinement **inside** the prescribed family. A generic smooth cubic need not carry the prescribed linear spaces.

## 1. Keeping the incidence equations and the real inequalities

Use [the simultaneous construction, §§1–4](../LinesAndFieldsOnCubics/Simultaneous.md) and its [distance block, §§1–5](../LinesAndFieldsOnCubics/RationalCubic.md). We recall the parts needed for the rank argument. The variables are
$$
 s'=(s_1,\ldots,s_6),\quad u=(x,v,Y,Y'),\quad z,w ,
$$
where $Y$ includes the $c$ free coordinates $C$ of the incidence plane, and $z,w$ each have size $2r$. Keep all prescribed equations and the original core sizes fixed while increasing $c$ and taking $r=c$. Thus $\dim u=2c+O(1)$.

In the coupling terms
$$
 \sum_j l_j\big(J_j(C)+J_j(C')\big)
$$
absorb the small coefficients into $J_j$. Here the $l_j$ are the individual coordinates of $(s',x,v,z,w)$, and $C'$ is the matching block in $Y'$. Allow each $J_j$ to vary in the space of squarefree quadratic monomials on $C$ **excluding** all monomials reserved as $M_i$ in the incidence construction. More precisely use their linear span. The excluded list has size independent of $c$. Require the $J_j$ to be linearly independent. There are $O(c)$ forms in a space of dimension $\binom c2-O(1)$, so this is a nonempty open condition.

This change preserves each step reading the extension equations. In the coefficient of the first power of an extending vector, the terms independent of the marked matrix parameters involve the $J_j$ multiplied by the outside vector coordinates. They are separated from the squares and the reserved $M_i$. A constant left inverse on the $J_j$ coefficients forces all these outside coordinates to vanish even over nonreduced test rings. The remaining pivots and the prescribed quadratic equations are unchanged.


The pairs $J_j(C)+J_j(C')$ vanish on the two complementary conjugate planes. For the polar subtraction at the graph marks only the six coefficients of $s'$ contribute to the difference, and each normalized secant coordinate has absolute value at most one. Requiring the sum of absolute values of the monomial coefficients of these six forms to be less than half the positive coefficient of $s_1(\|Y\|^2+\|Y'\|^2)$ gives the same positivity, by $2|ab|\le a^2+b^2$. This holds over ordered fields too. For the global three-line argument the coefficients of $z,w$ change only the linear conditions for joining to the two coordinate planes. All new terms with bounded coefficients are still $O((1+\|s'\|)/M^2)$ on failure of both suitability tests with $s_1=1$, where $M$ is the large routing scale. At $s_1=u=z=w=0$ they vanish on the joins to either coordinate plane. Thus the same open coefficient bounds and proof work for a sufficiently large fixed $M$. Smoothness still holds on a nonempty Zariski open by the original specialization, which is contained in this enlarged coefficient space.

## 2. Two diagonal Hessian blocks

Put $b=R+2$ and choose $c$ large relative to $b$ and all fixed data. Up to the factor two, the $zz$ and $ww$ Hessian blocks are respectively
$$
 s_1 I+M\big(A(u)+B(x)+R_0(w)\big),\qquad
 s_1 I+M\big(A(u)-B(x)+S_0(z)\big).
$$
Here $A$ is the freely varying linear family of symmetric matrices on the enlarged input, and $R_0,S_0$ are the cross families of the distance construction with $R_0(a)[a]=S_0(a)[a]=0$. The coupling of §1 contributes nothing to either block.


For general coefficients the first block has rank at least $b$ whenever $(s_1,u,w)\ne0$. For $u\ne0$ its variation contains every symmetric matrix. If $u=0$ and $w\ne0$, the variation contains every symmetric matrix $H$ with $H[w]=0$. Indeed choose coordinates with $w=e_1$. Writing $H[a]=\sum_{j>1}a_j h_j(a)$ for linear forms $h_j$, the allowed cross term
$$
 \sum_{j>1}(w'_1 a_j-w'_j a_1)h_j(a)
$$
in variable input $w'$ and quadratic argument $a$ evaluates at $e_1$ to $H[a]$. If only $s_1$ is nonzero the assertion is immediate.

The locus of symmetric $2c$ by $2c$ matrices of rank below $b$ has codimension $(2c-b+1)(2c-b+2)/2$, by choosing the kernel and a form on the quotient. Even losing one condition for the hyperplane restriction, this exceeds the projective parameter dimension $\dim u+2c$. The incidence dimension estimate proves the claim, with openness by projectivity. The second block satisfies the same assertion with $(s_1,u,z)$, and the two nonempty opens intersect since the full coefficient space is irreducible.

The only remaining nonzero vectors are supported on $(s_2,\ldots,s_6)$. There the $CC$ Hessian block varies through the symmetric matrices corresponding to the linear span in §1, by varying just one $J_j$ whose coefficient is nonzero. This space has codimension $c+O(1)$ in all symmetric $c$ by $c$ matrices. The rank failure thus costs at least
$$
 (c-b+1)(c-b+2)/2-c-O(1)
$$
conditions, more than the dimension four of the remaining projective locus. This proves the asserted uniform Hessian bound on a nonempty Zariski open.


## 3. Simultaneous consequences

Intersect the indicated Zariski opens with the nonempty real open of §1 and take rational coefficients by density. At each geometric point of the smooth cubic restriction of the Hessian to the tangent hyperplane loses at most two ranks. The radial direction is in the radical there by Euler's identity, so quotienting by it loses no further rank. This proves the second fundamental form assertion.

Choose the total number of variables at least $5256$. The stable-map conclusion now follows from [the unrestricted leaf case](../StableCubicTrees/README.md) and [terminality on the stack](../TerminalCubicMaps/TerminalTrees.md). The positive-genus assertion is [the uniform coefficient theorem](../UniformCubicDomains/README.md). The distance assertions and the full one-step incidence assertion follow from the preserved constructions of §1.

In particular under the same integer-definition hypothesis one may prescribe, on **one fixed plane** of this cubic, the [nested hierarchy of exact rational images](../FixedPlaneImages/README.md). Use the quadratic presentation in §4 there, with external base a point and no further relative Veronese, so the lines in that presentation are retained. The entire scheme of one-step directions is preserved in its designated embedding. Larger linear extensions are exactly linear spaces in those directions, so all the higher schemes and their morphisms are preserved too. Their rational images can therefore be any fixed finite nested list of computably enumerable subsets of the rational projective line, simultaneously with the universal distance graph and the geometric singularity conclusions above. These tests on marked linear spaces and on two-line chains are distinct from rational solubility of the ambient cubic, which already has rational points.
