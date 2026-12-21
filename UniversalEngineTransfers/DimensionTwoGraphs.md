# Sharp dimension two for projective schemes from unlabelled graphs

Let $k$ be infinite and finitely generated over its prime field. For a fixed scheme $F$ with a binary relation $E\subset F\times F$, the solution scheme of a graph has one variable in $F$ per vertex and imposes $E$ on every edge. In the construction below the relation is symmetric.

**Theorem.** There is a smooth cubic over $k$ whose scheme $F$ of largest planes is a finite disjoint union of projective planes $\mathbb P^2_k$, with the following property. Put $f$ equal to the vector dimension of the common intersection of all largest geometric planes. Use only the relation
$$
                            \dim(U\cap V)=f+1 .
$$
It is closed on $F\times F$. For every projective $k$-scheme $X$ there are two finite simple graphs, with no named constants, whose solution schemes form a presentation
$$
                         R \rightrightarrows W\longrightarrow X .
$$
Both arrows are projections of vertex lists. The maps $W\to X$ and $R\to W\times_X W$ admit Zariski local sections, and $X$ has an open cover by schemes isomorphic to opens in $W$. In particular the diagram is a universal coequalizer over $X$, and is a coequalizer on all local $k$-algebras. The graphs can be connected and of bounded degree.

Dimension two is sharp for the open-cover property. Even allowing arbitrary closed binary relations and unary conditions on projective schemes of dimension at most one cannot give such local isomorphisms for all smooth projective surfaces.

## 1. Keeping all auxiliary types small

We refine [the descent construction](OneCubicDescent.md) to a finite language of **binary** closed relations on disjoint unions of closed subschemes of $\mathbb P^2$. We give the changes explicitly.

Write scalars on $\mathbb P^1$ as $[x:1]$. For addition or multiplication of specified finite scalars $x,y$ use a variable $[u:v:w]\in\mathbb P^2$ and binary cross equations to its two inputs requiring $u=xw$ and $v=yw$ in their finite charts. These force $w$ to be a unit locally after trivialization. For the result $[a:b]$ use
$$
                  aw=b(u+v) \quad\text{or}\quad aw^2=buv.
$$
Negation and inversion on specified nonzero inputs use projective transformations. Unary relations for zero, one and a fixed list of field generators therefore suffice for all constants. Every auxiliary projective point in these operations is unique on schemes.

A finite truth table uses a disjoint union of singleton types, one per permissible row, with binary graphs of projections. In particular this gives deterministic gates on the two-point Boolean type.

## 2. Ratios, matrices and shifted sums

Use the projective pair and triple variables of [the descent construction, Section 1](OneCubicDescent.md). Pair consistency for any projective triple is binary. A condition supported on at most three positions, with one optional external projective parameter, can be imposed on a local tuple with that parameter by a single binary relation, plus pair consistency. The decoding argument there works over arbitrary schemes. Its key identity is that the decoded subtuple on the support is locally a scalar multiple of this tuple, even when the scalar is a zero divisor.

For the symmetric matrix $y$ the only former four-position equations needed here are its minors. For $i\ne k$ and $j\ne l$ require equality of the two projective pair variables
$$
                           [y_{ij}:y_{il}]=[y_{kj}:y_{kl}].
$$
These brackets denote the assigned ratios, which are present even when both decoded coordinates vanish. Each decoded pair is a scalar multiple of the corresponding ratio, so its determinant with the other pair vanishes scheme-theoretically. On the open where all positions are units, the pair equality follows from the determinant. Reordering a pair is permitted by a binary graph. Thus soundness on the whole scheme and local isomorphism on the chosen opens both survive.

For each linear form in the matrix positions impose the shifted sums
$$
             w_0=h y_*,\qquad w_i=w_{i-1}+c_i y_i .
$$
Each equation uses at most three positions and one scalar. Use a **single common** $w_0$ for all linear forms of a candidate. Equations setting a form equal to zero just identify its final value with $w_0$. Zero linear forms may be represented by taking one zero coefficient. The nonvanishing argument is unchanged. After a candidate coordinate change making all matrix entries nonzero, each additional sum forbids at most one shift $h$ at the point in question.

For the relative construction of [Section 3 of the descent argument](OneCubicDescent.md), the graph of a morphism to an earlier conjunction is read by lists of linear slices $L$ in the matrix positions. Each target variable $t$ has a fixed projective embedding, using disjoint coordinate blocks if necessary. If $w_i',w_j'$ are the final sums for two slice entries, the graph equation becomes
$$
                      t_i(w_j'-w_0)=t_j(w_i'-w_0).
$$
This uses just three positions and one target variable. The equality on a local projective triple is a binary closed relation. This common shift is what permits the relative step with projective planes throughout.

## 3. Disjunctions without larger relations

For an optional private variable of a candidate use the disjoint union of its original type with a single inactive point. Relate it by a binary condition to the candidate selector, requiring the original summand when selected and the inactive point otherwise. For a test between private variables allow its original relation and the pair of inactive points. For a test between a private variable and an unconditional target or coefficient variable allow the original relation and the full product with the inactive point on the private side. Unary conditions are extended in the same way.

Exactly one candidate is selected by deterministic Boolean gates as in [the descent argument](OneCubicDescent.md). These changes reproduce the disjoint union of the candidate schemes. All original projective types of the optional variables are just points, lines and planes, and the target variables remain unconditional. In particular the construction does not recursively add inactive states to earlier variables. The finite list of types and binary relations is fixed before the input $X$ is specified.

The ratio decoding, the open cover by coordinate changes and shifts, and the relative procedure applied to $W\times_X W$ now prove the presentation assertions by [One cubic and descent](OneCubicDescent.md). Apply [Unlabelled plane graphs](UnlabelledPlaneGraphs.md) with $n=2$ to this one binary language. The graph translations retain the old variables and all their auxiliary choices. To bound degrees while preserving the two projections, split occurrences inside the old blocks first. For each old variable used in new tests, attach a chain of fresh equal copies to one existing representative and distribute the new occurrences on it. This increases the old degree bound by at most one before the fixed graph replacements. Retain the connecting edges in the old blocks when connecting the enlarged graph. Thus both maps still forget vertices. The coequalizer assertions follow by local sections as in the descent argument.

## 4. Why curves cannot give these local isomorphisms

Work over an algebraic closure. For any conjunction of unary and binary closed relations on projective schemes of dimension at most one, each reduced irreducible component of the solution scheme is birational to a product of smooth projective curves, with an empty product allowed.

Indeed let $Z$ be such a component. Replace each variable space by the reduced closure of the projection of $Z$ onto it, a point or an integral curve. The resulting reduced solution space still has $Z$ as an irreducible component. Ignore constant coordinates, unary conditions and repeated-variable constraints, which now impose no conditions on the reduced projections. Draw an edge between two remaining variables if a relation on them cuts out a proper closed subset of their product. Each such product is an integral surface. The image of $Z$ on an edge is therefore a curve dominant over both factors. The two coordinate function fields in $k(Z)$ are algebraic over each other in the sense that their compositum is finite over each.

The reduced solution space decomposes as the product of the systems on the connected blocks of this graph, since all remaining cross-block relations are full. Over an algebraically closed field its irreducible components are products of components of the factors. In each block the coordinate fields of the corresponding component generate its function field, and by connectivity their compositum is algebraic over any one of them. Hence this component has dimension one. Normalization gives the claimed birational description.

Choose $d\ge4$ prime to the characteristic and the smooth Fermat surface $S$ of degree $d$ in $\mathbb P^3$. Smoothness follows from its partial derivatives, and two positive-degree hypersurface components would meet and produce a singularity. We have
$$
                    H^0(S,\Omega_S^1)=0,\qquad
                    H^0(S,\Omega_S^2)\ne0.
$$
In fact the conormal sequence has first term $\mathcal O_S(-d)$, whose first cohomology vanishes by the restriction sequence and [projective-space cohomology](https://stacks.math.columbia.edu/tag/01XS). The middle term $\Omega_{\mathbb P^3}^1|_S$ has no sections by the Euler sequence. Taking determinants gives $\Omega_S^2=\mathcal O_S(d-4)$, which has nonzero sections.

These spaces of regular differentials are birational invariants of smooth projective varieties. A rational map to a proper variety extends at every codimension-one point of a smooth source by the valuative criterion. Pullbacks on the resulting open extend over the remaining codimension at least two by normality and local freeness. Birational inverse maps give inverse pullbacks since they do so on dense opens.

On a product of two smooth projective curves, vanishing of all regular one-forms forces vanishing of all regular two-forms. Indeed both curves then have no regular one-forms, and the two-form bundle is the exterior tensor product of their one-form bundles. This excludes $S$ from the birational description above. An isomorphism from a nonempty open of $S$ to an open of a solution scheme would make it birational to one of its reduced irreducible components. That contradiction proves sharpness. $\square$
