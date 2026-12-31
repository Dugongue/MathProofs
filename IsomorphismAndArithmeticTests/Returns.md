# Graph isomorphisms as the exact linear conjugacies of quadratic returns

## 1. A finite theorem independent of realization

Let $k$ be a field equipped with a binary homogeneous quadratic $f(z,w)$ such that $f(1,0)=1$ and $f(z,w)=0$ only at the origin over $k$. Over the reals take $z^2+w^2$. Over every finite field one may take the homogenization of a monic irreducible quadratic, including in characteristic two. For uniform statements on varying fields one can supply this quadratic with the field. Its irreducibility is efficiently testable.

**Theorem.** A simple graph $G$ on $n\ge1$ vertices determines a homogeneous quadratic map
$$
 Q_G:k^{54n+2}\longrightarrow k^{54n+2}.
$$
Assume for the quadratic conjugacy assertion that the characteristic is zero or greater than $54n$. For any two such graphs the sets of linear conjugacies, under both the general and special linear groups, are naturally identified with the graph isomorphisms.
$$
 \{L\in\mathrm{GL}_{54n+2}(k)\mid LQ_G=Q_{G'}L\}
 =
 \{L\in\mathrm{SL}_{54n+2}(k)\mid LQ_G=Q_{G'}L\}
 \ \simeq\ \operatorname{Iso}(G,G').
$$
Here the graphs in the formula have the same order. The construction is uniform polynomial time and preserves composition. For real inputs all the polynomial coefficients are zero or one. Over the reals even **homeomorphism of the projective zero loci** is equivalent to graph isomorphism, with no marking of their points or lines.

The use of coordinate subspaces is related to [the recovery of simplicial complexes from their face rings](https://arxiv.org/abs/math/0702618). We give direct arguments for the sets of rational points, the exact conjugator count and the real topology. Section 5 gives the exact conjugator count for a bilinear multiplication with this diagonal over every field with the stated anisotropic form, including finite fields of small characteristic.

## 2. A bipartite graph without additional choices

Build a bipartite graph $\Gamma(G)$. For each vertex $i$ take core vertices $x_i$ on the left and $y_i$ on the right, joined by a private path of length three. For each edge $\{i,j\}$ put the two direct edges $x_i y_j$ and $x_j y_i$.

At a core vertex attach a graph consisting of three internally disjoint paths from this vertex to a new common terminal. Use the following two triples of path lengths at each kind of core vertex, with the two attachments disjoint except at the core.

| Core | First triple | Second triple |
|---|---|---|
| $x_i$ | $(2,4,6)$ | $(2,4,8)$ |
| $y_i$ | $(3,5,7)$ | $(3,5,9)$ |

All paths in one triple have the same parity. Thus the coloring by sides extends to a bipartition. Each triple $(a,b,c)$ uses $a+b+c-2$ new vertices. Every noncore vertex has degree two or three and each core vertex has degree at least seven. The core is intrinsic, and after its removal the private paths leave two-vertex components while each attachment leaves a tree with a unique vertex of degree three and distinct arm lengths. This recognizes the two kinds of cores, the matching of $x_i$ with $y_i$, and then all original edges. The distinct lengths force each map of attachments once the core images are known. Hence every graph isomorphism extends uniquely and every isomorphism of these bipartite graphs arises this way.


The number of vertices per original vertex is
$$
                   4+10+12+13+15=54 .
$$
Use the same internal ordering of each group of 54 coordinates in all graphs. The permutation extending an isomorphism has determinant one, because it permutes these even-sized groups preserving their internal positions.

## 3. The map and its zero directions

Write $I,J$ for the two sides, $N=54n$ and $u_v$ for the coordinate at each vertex $v$ of $\Gamma(G)$. Write $D(v)$ for its side. Use two additional coordinates $z,w$. Define
$$
 \begin{aligned}
 (Q_G)_v &= u_v\!\sum_{a\in D(v),\,a\ne v}u_a,\\
 (Q_G)_z &= \sum_{\substack{i\in I,\,j\in J\\ ij\notin E(\Gamma(G))}} u_i u_j,\\
 (Q_G)_w &= f(z,w).
 \end{aligned}
$$
The isomorphisms constructed in Section 2 act trivially on $z,w$ and give special-linear conjugacies.

A zero has $z=w=0$. On each side every nonzero coordinate must equal the sum over that side. In characteristic zero this already forces at most one nonzero coordinate there.

Indeed if there are $m>0$ nonzero coordinates on that side, their common nonzero value equals $m$ times itself. This also forces $m=1$ when the characteristic exceeds $54n$. The cross sum now has at most one nonzero summand. Thus the zero set is precisely the union of the planes spanned by endpoint vectors of edges of $\Gamma(G)$.

These are intrinsically the maximal linear subspaces of the zero set. The projection of any such subspace onto either side lies in the union of coordinate axes and therefore in one axis, since vectors on distinct axes have a sum supported at both coordinates. This gives at most one axis on each side, and if both occur in a plane they must form an edge. Each vertex has degree at least two, so the nonzero intersections of distinct maximal planes recover exactly the individual axes and the incidences recover all edges.

Over $\mathbb R$ the projectivization is a union of circles, one per edge. They intersect only at the coordinate points of shared vertices. Locally a nonvertex has two incident arcs, whereas a vertex of degree $d$ has $2d\ge4$. These different local topological types determine the vertices. Removing them leaves two open arcs for every edge. Their pairs of endpoints, ignoring repetition, determine the graph. Consequently a homeomorphism of projective zero sets forces isomorphism, and conversely an isomorphism gives such a homeomorphism.

## 4. Exact quadratic conjugacies

Suppose $LQ_G=Q_{G'}L$. It takes the zero planes and coordinate axes described above to their counterparts. In particular their span $U=k^N$ is invariant between the two models. The induced graph bijection preserves all tags. Compose with its inverse extension to reduce to a self-conjugacy acting diagonally on $U$. Write $v=(z,w)$ and
$$
                     L(u,v)=(Du+Bv,Cv)
$$
with $D$ invertible diagonal. In each vertex equation the term mixing a coordinate $u_a$ from a different vertex on the same side with $v$ vanishes on the left. On the right its coefficient is $D_{aa}(Bv)_i$ in row $i$. Hence $B=0$ since each side has at least two vertices.

Comparison of the same-side coefficients of $u_i u_a$ gives $D_{ii}=D_{ii}D_{aa}$ for $i\ne a$ on that side. Therefore $D=I$. A cross nonedge exists, for instance two matched cores joined only by the private path. Its coefficient gives $C e_z=e_z$ in the padding space. Applying the equation to $e_z$ then gives $C e_w=e_w$. This proves uniqueness. Coefficient comparisons use degree two over fields of more than two elements, or equivalently polynomial identities.

## 5. An all-characteristic bilinear version

For the same $f$ choose any bilinear form $g$ with diagonal $f$, for instance by using the upper triangular coefficient matrix. Define a bilinear multiplication $M_G$ on $U\oplus W$ with $W=k^2$ by
$$
 \begin{aligned}
 (M_G((u,v),(u',v')))_i &= u_i\!\sum_{a\in D(i),\,a\ne i}u'_a,\\
 (M_G((u,v),(u',v')))_z &= \sum_{\substack{i\in I,\,j\in J\\ ij\notin E(\Gamma(G))}}u_i u'_j,\\
 (M_G((u,v),(u',v')))_w &= g(v,v').
 \end{aligned}
$$
It has diagonal $Q_G$. Each original comparison gives a special-linear multiplication isomorphism. We prove the converse over **all** fields admitted in Section 1, with the same $g$ on both sides.

The space $W$ is the unique two-dimensional two-sided ideal. To see this, the quotient by $W$ is the product of the two side algebras with the first displayed multiplication. Each side algebra is simple. For a nonzero ideal vector $u$, if the sum on the side differs from $u_i$ then left multiplication by $e_i$ gives a nonzero multiple of $e_i$. Once the ideal contains $e_i$, multiplying it on the left by each other $e_j$ produces $e_j$. In the remaining case $u$ is a nonzero constant vector, so right multiplication by $e_i$ gives a nonconstant vector to which the first argument applies.

The projection of any two-dimensional ideal to either side is thus zero because both dimensions exceed two. This proves the assertion about $W$. The space $U$ is now intrinsic too, as the left annihilator of $W$. A nonzero $v\in W$ cannot annihilate $W$ since $g(v,v)\ne0$.

In the quotient, left multiplication by a nonzero vector has rank one exactly for a vector on a coordinate axis. Indeed its rows within a side are the rows of the all-ones matrix minus the identity, scaled by the corresponding coordinates. Any two unscaled rows are independent, and nonzero rows from distinct sides have disjoint supports. Thus a multiplication isomorphism is monomial on $U$. In the quotient the products of two distinct basis vectors detect common sides, so this permutation preserves the two sides up to interchange. The same products give unit diagonal factors, since the product of $e_i$ and a different $e_a$ on its side equals $e_i$.

Ordered cross products now detect all cross nonedges and distinguish the sides, since a cross nonedge has nonzero product only from the left to the right. It also forces fixation of $e_z$, then of $e_w$ by squaring. The induced graph isomorphism is the only remaining choice. In particular the table comparison has exactly the original graph isomorphism count even in characteristic two. This is a tensor comparison with **one shared** basis change on the output and both inputs. The proof concerns this action only.

In either version one can encode these instances in the displayed standard vertex order with known tag positions. Reading off the original graph and rebuilding the instance tests this encoding in polynomial time. Thus on that encoding both existence and exact counts transfer in both directions. In particular the graph bounds for limited nondeterminism and smart queries apply there. No recognition of an arbitrarily changed basis is assumed.

## 6. Conditional realization as second-order return data

The transfer here uses an analytic input separate from all the finite proofs. In [OpenAI, *Vacuum gravitational collapse IV*, principal statement “Stabilization and prescription of the return”](https://raw.githubusercontent.com/openai/math/main/preprints/Vacuum-gravitational-collapse-IV-Stabilization-by-focused-gravitational-waves-December-30-2026/build/main.tex#L193-L240) take $d=54n+2$, $A=-I_d$, and the real $Q_G$ above. The claimed prescription for the expanding region at fixed inflow and $\sigma=0$ gives a semisimple unit multiplier of multiplicity $d$, all remaining spectrum strictly contracting, and projected quadratic coefficient $Q_G$ in suitable coordinates on the unit spectral space. We use this statement conditionally. The [obstruction discussion in the same manuscript](https://raw.githubusercontent.com/openai/math/main/preprints/Vacuum-gravitational-collapse-IV-Stabilization-by-focused-gravitational-waves-December-30-2026/build/main.tex#L269-L306) identifies the zero directions with directions extendible to second order for periodic vacuum perturbations. This uses fixed echo, fixed inflow, the prescribed regularity and support conditions, and the quotient by the indicated periodic gauge variations.

Here is the formal reason for the projected coefficient. Write a return near a fixed point to order two as
$$
                  R(a)=Ta+R_2(a)+O(a^3)
$$
in formal degree, and let $\Pi$ be the spectral projection onto its unit eigenspace $E$. For $x\in E$, equality of the first two orders of $R(\epsilon x+\epsilon^2y)$ and $\epsilon x+\epsilon^2y$ means
$$
                     (I-T)y=R_2(x).
$$
Its projected obstruction is $\Pi R_2(x)$, independently of $y$. When $I-T$ is invertible on the chosen complement this is the only obstruction to formal matching. For the analytic problem the admissibility of the correction in the stated function spaces and its physical interpretation are part of the cited input.

A change of coordinates with derivative $L$ intertwining two returns intertwines their spectral projections at linear order. In the second-order conjugacy equation on $x\in E$ the two contributions from its quadratic coordinate correction differ by a vector in the image of $I-T'$ for the target linear return $T'$. Projection kills this difference. Thus $L|_E$ intertwines the projected quadratics. For the $m$-fold return the projected quadratic is $m\Pi R_2(x)$, by iterating the expansion and using $\Pi T=\Pi$. The obstruction locus is therefore unchanged for every positive echo power.

Subject to the cited analytic assertions, the constructed **projected quadratic data** have precisely the graph comparison bijections of Section 1, and their projective second-order direction sets are homeomorphic exactly for isomorphic graphs. This implication uses explicit finite data as the comparison input. It gives no algorithm to construct a metric, no assertion that every linear conjugacy lifts to an isometry or a conjugacy of full returns, and no integration of a second-order direction to an exact periodic solution.
