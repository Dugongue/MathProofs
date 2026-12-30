# Terminality on the stable-map stack

In the setting of [rational singularities of stable maps to cubics](../StableCubicTrees/README.md), the same open locus of the genus-zero Kontsevich stack has **terminal singularities in smooth charts**. The argument uses [terminality for binary parametrizations](README.md) and gives no terminality assertion on the coarse quotient.

For clarity, let $Y\subset\mathbf P^{n-1}$ be a smooth cubic in characteristic zero, $n\ge9$, with degree $e\ge1$ and any number of markings on the stable maps. Let the core be the minimal subtree containing the positive-degree components of the domain. Count a singleton core as one leaf. The open locus has at most $n-3$ leaves in general, at most $2(n-3)$ if the second fundamental form has positive rank everywhere, and no restriction if it has rank at least two everywhere. In particular the conclusion holds in all degrees for a general smooth cubic, and for all smooth cubics here when $e\le n-3$.

## 1. The estimate at a single node

First hold the source and its line bundle fixed. Suppose the source has exactly one node, with two components of degrees $e_1,e_2\ge0$, $e_1+e_2=e$. In the open set of tuples of sections without common zeros, write $Z$ for the zero scheme of the $c=3e+1$ cubic coefficient equations. We use the fixed-source complete intersection statement from [Stable cubic trees, §4](../StableCubicTrees/README.md). We claim that at every length $N$ the jets of $Z$ centred in its singular locus cost at least $cN+1$ in the ambient coefficient jets.

Use compatible trivializations at the node. The two tuples share a primitive vector $p(t)$ giving the node value over $k[t]/(t^N)$. Stratify by the second Smith order $h$ of [Stable cubic trees, §2](../StableCubicTrees/README.md). The choice of this vector subject to the cubic costs at least $N+(n-3)h$. Each positive-degree tuple with this vector fixed costs at least $3e_iN-h$ more by the fixed-endpoint estimate of §3 there. A degree-zero component adds no variables or equations. Thus for $h>0$ the total excess over $cN$ is at least $(n-5)h$, more than required.

For $h=0$ we need a strict gain at the centre. If both component maps are free, the fixed-source scheme is smooth there. Indeed for a free binary tuple $x$ defining $g$, the kernel bundle $E$ of
$$
 \mathcal O(e_i)^n\longrightarrow\mathcal O(3e_i),\qquad \delta\longmapsto df_x(\delta)
$$
is an extension of $g^*T_Y$ by $\mathcal O$. Both $H^1(E)$ and $H^1(E(-1))$ vanish since the summands of $g^*T_Y$ have nonnegative degrees. Thus the component tuple scheme is smooth there by the Jacobian criterion and evaluation to the punctured affine cubic cone is smooth, since evaluation on $H^0(E)$ surjects onto the tangent space of the cone. This includes constant maps. The fixed-source scheme is their fibre product over that smooth cone.

For either component the nonfree locus evaluates into a proper closed subset of $Y$ at the node. To see this, freeness is open by the vanishing criterion for $H^1(g^*T_Y(-1))$. If a reduced component of its complement dominated $Y$ by evaluation, generic smoothness would give evaluation surjectivity at one point for sections of $g^*T_Y$ at a general tuple. Splitting on $\mathbf P^1$ would force all summands to be nonnegative. Therefore the finitely many image closures lie in a proper closed subset of the irreducible $Y$. In particular the node vector of every singular tuple has centre over this proper subset, taking the union for both components. This costs at least one beyond $N$ on the primitive cubic jet by smoothness of the punctured cone. The two fixed-endpoint estimates have no loss for $h=0$. This proves the claim.

Consequently $Z$ is normal. At length two, the tangent fibre of a singular point has dimension at least $\dim Z+1$, so the claim gives singular codimension at least two. Apply Serre's criterion. Each integral component locally has irreducible ordinary jet schemes at every length, since the smooth centres give an irreducible open of the expected dimension and the strict bound excludes any further component by the equation count. Thus $Z$ has rational, equivalently canonical, singularities by [Mustaţă's jet criterion](https://arxiv.org/abs/math/0008002). All assertions are local and persist on imposing the open marking and stability conditions.

## 2. Adding the smoothing parameter

Work on the smooth base charts and vector-bundle ambient spaces $M$ of [Stable cubic trees, §5](../StableCubicTrees/README.md). Denote by $J$ the ideal of the $c$ equations and by $V$ their zero scheme. In this range $V$ is a normal complete intersection, flat over the base. On the smooth-source locus terminality follows from the [binary result](README.md) by smooth changes of source coordinates, markings and bundle frames.

At a chart point with exactly one node write $H\subset M$ for the smooth divisor on which the node persists. The scheme $V_H=V\cap H$ has canonical singularities locally there by §1. Here the passage from the fixed source to the one-node stratum involves only smooth parameters. More explicitly, after labelling the branches and choosing frames locally in the smooth topology, the two smooth rational components can be identified with fixed projective lines with their attaching points fixed. The line bundles have fixed degrees, and choices of their standard identifications can be made compatible at the node by a scalar. These choices are smooth locally, by the frame torsors for the pointed lines and the line bundles. The markings vary in open configuration spaces and impose no additional equations. The tuple equations thus become the fixed ones after a smooth cover, and canonicity is local for smooth covers.

Let $W$ be the closed locus of singular points of $V$ lying in $H$, shrinking to this chart. It lies in the singular locus of $V_H$, since the rank of the equations cannot increase on restriction. If nonempty it is therefore a proper closed subset of each component it meets. By [inversion of adjunction for local complete intersections](https://arxiv.org/pdf/math/0301164#page=1), in the convention that powers of ideals give their coefficients in a pair,
$$
 \operatorname{mld}_W(M,J^c\cdot\mathcal O_M(-H))
 =\operatorname{mld}_W(H,(J|_H)^c)
 =\operatorname{mld}_W(V_H)\ge1.
$$
The first equality uses the smooth Cartier inclusion and the second uses the normal complete intersection of codimension $c$ in $H$. Every divisorial valuation centred in $W$ has order at least one on $H$. Removing that boundary gives
$$
 \operatorname{mld}_W(M,J^c)\ge2.
$$
Equivalently length-$N$ jets satisfying the equations and centred there cost at least $cN+2$, by the [contact-locus formula for minimal log discrepancies](https://arxiv.org/abs/math/0209392).

## 3. At least two nodes

Near a point with at least two nodes let $H_1,H_2$ be the divisors of two independent node parameters in $M$. The fixed-source log canonical pair of [Stable cubic trees, §4](../StableCubicTrees/README.md) gives
$$
 (M,J^c\cdot\mathcal O_M(-H_1-H_2))\quad\text{log canonical}
$$
locally at that point. Indeed take the coordinate slices of the smooth base as in §5 there and leave these two parameters for the last two steps. At the penultimate step retain the divisor with coefficient one on the last slice. At the last step its restriction is the same coordinate divisor on that slice by transversality. Inversion of adjunction therefore keeps both divisors. The ideal of equations restricts to the actual system on each slice and does not contain any slice in its zero set.

The resulting contact estimate gives cost at least $cN+2$ over $H_1\cap H_2$ without a singularity restriction on the centre. Apply this to every pair of node divisors. Together with §2 and the smooth-source result, this proves that jets centred in the singular locus have codimension at least two inside the expected jet dimension. These local bounds apply to the finite stratification by the nodes present, shrinking or taking smooth charts as needed. The jets have the expected dimension and are complete intersections by the previously established rational singularities. They are smooth above the smooth locus, hence normal by Serre's criterion. [Ein and Mustaţă, Theorem 1.3](https://arxiv.org/pdf/math/0301164#page=1) gives terminality.
