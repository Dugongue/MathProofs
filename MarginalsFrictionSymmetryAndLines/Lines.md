# How many lines can hide a failure of constructibility?

A smooth surface over $\mathbf Q$ can have a line over every completion yet have no line over any tower of quadratic extensions. **Seven geometric lines are necessary and sufficient.** With nilpotent Galois group on the lines the minimum rises to **twelve**. Both answers count all lines on the surface over an algebraic closure.

There is a stronger local requirement. For every choice of $r$ places, ask for one Galois orbit of lines that supplies a line at each chosen place. The orbit may depend on the places. With nilpotent group, the exact minimum under this requirement is

$$
3(1+3+\cdots+3^r).
$$

We prove a prime-parametrized version, classify the equality actions and realize them as full finite étale schemes of pairwise skew lines on smooth surfaces in $\mathbf P^3$. The lower bounds apply to arbitrary finite Galois sets. All statements hold over any number field.

## 1. The two minima

Fix a number field $k$. Let $\Omega$ be a nonempty finite set with continuous absolute Galois action, let $K$ be its splitting field and put $G=\operatorname{Gal}(K/k)$. Thus $G$ acts faithfully. In the geometric application $\Omega$ is the set of all geometric lines on a projective variety with finitely many lines. A line is **constructible** if defined over a finite tower of quadratic extensions of $k$. Over $\mathbf Q$ this is the usual field criterion for straightedge-and-compass construction, allowing complex coordinates.

For each place $v$ choose a decomposition group $D_v\le G$. Write $(L_r)$ for the following condition, where $r\ge 1$.

> For every set of at most $r$ places there is an orbit $O\subset\Omega$ such that $O^{D_v}$ is nonempty at each of those places.

The fixed points can differ from place to place. Conjugating a decomposition group does not affect the condition. For lines, fixed points are exactly lines over $k_v$ after choosing a prolongation of $v$, by Galois descent.

**Theorem 1.** Under $(L_1)$, if no point is constructible, then $|\Omega|\ge 7$. At equality the only possible actions are those of $A_4$ and $S_4$ on four letters together with their three partitions into two unordered pairs. Both occur.

**Theorem 2.** Suppose $G$ is nilpotent and $(L_r)$ holds. Let $p$ be a prime such that the size of every orbit has some prime divisor at least $p$. Then

$$
|\Omega|\ \ge\ N(p,r)=p\,\frac{p^{r+1}-1}{p-1}.
$$

Equality holds exactly for the action of $G=\mathbf F_p^{r+1}$ on the disjoint union of $G/H$ over all hyperplanes $H$, with every decomposition group cyclic. Such examples exist. For $p=2$ the exclusion is simply that there is no $k$-point. For $p=3$ it is precisely that there is no constructible point.

**Theorem 3.** Any such Galois set of size $N$ (indeed any nonempty finite Galois set) is the full geometric line set of a smooth surface in $\mathbf P^3_k$, with pairwise skew lines and reduced line scheme, in every degree

$$
d\ge t+5,\qquad t=\min\{j\in\mathbf Z_{\ge 0}:(j+2)(j+3)\ge 6N\}.
$$

Thus the minima in Theorems 1 and 2 are attained by surfaces, for example in every degree at least $9$ for seven lines and at least $11$ for twelve. The degree bound is sufficient. We make no claim of optimal degree.

## 2. Constructibility and the seven-point action

For an orbit $G/H$, the field of a point is $K^H$. Its normal closure has group the permutation image of $G$ on the orbit, since the kernel is the intersection of all conjugates of $H$. A point is constructible exactly when this image is a $2$-group. Indeed, normalizing a quadratic tower gives a $2$-extension by induction, adjoining all conjugate square roots at each step. Conversely a finite Galois $2$-extension has a tower of quadratic steps by a subgroup chain. For nilpotent $G$, a subgroup of $2$-power index contains every odd Sylow subgroup, which is normal, so the image is a $2$-group. This proves the interpretation in Theorem 2.

By Chebotarev, $(L_1)$ implies that each $g\in G$ fixes a point somewhere in $\Omega$. A single transitive orbit of size greater than one is impossible. The average number of fixed points is one by orbit counting, whereas the identity fixes more than one. Each orbit has size at least three. With at most six points the only remaining possibility is two triples. A Sylow $3$-subgroup maps onto a Sylow $3$-subgroup in each transitive cubic image. The two kernels cannot cover it, since two proper subgroups cannot cover a group. An element outside both acts by a three-cycle on each triple, a contradiction.

At seven there is a triple and a quadruple. Write $A\le S_3$ and $B\le S_4$ for the two transitive images. As the quadruple is nonconstructible, $|B|$ is divisible by three as well as four. Hence $B=A_4$ or $S_4$. The kernel of $G\to B$ embeds as a normal subgroup of $A$. If nontrivial, it contains the three-cycles. Fix a double transposition in $B$. Some lift has even action on the triple. Indeed if the kernel contains an odd element one may change parity, and otherwise the sign descends to $B$, where every homomorphism to $\{\pm1\}$ kills the double transpositions (they are conjugate and the product of two distinct ones is the third). Multiplying this even lift by a suitable kernel element now gives a three-cycle on the triple and a double transposition on the quadruple. This contradicts $(L_1)$.

Thus $G=B$. Its normal Klein four subgroup $V$ of double transpositions and the identity maps trivially to $A$, which has no nontrivial normal $2$-subgroup. The resulting transitive action of $B/V$ on the triple is the partition action up to relabelling. Indeed $A_4/V$ is cyclic of order three and $S_4/V$ is $S_3$, whose subgroups of index three are conjugate.

Conversely every permutation of four letters fixes a letter or preserves a partition into two pairs. A double transposition preserves its two pairs and a four-cycle preserves its opposite pairs. Both groups are solvable, so each has a realization over $k$ with every decomposition group cyclic by [Sonn, proof of Theorem 2.2 and subsequent remark](https://arxiv.org/pdf/math/0612528). Every such group fixes a point on one orbit, by applying the preceding observation to its generator. Neither orbit has a $2$-group as permutation image. This proves Theorem 1.

## 3. Several places and a blocking set

Take one representative stabilizer $H_i$ per orbit. Choose a prime $q_i\ge p$ dividing $[G:H_i]$. Each $H_i$ is contained in a normal subgroup $M_i$ of index $q_i$. Indeed the finite nilpotent group is the direct product of its Sylow subgroups, and the projection of $H_i$ to the $q_i$-factor is proper (its order divides $|H_i|$). Enlarge this projection to a maximal subgroup of that factor and take the inverse image. A maximal subgroup of a finite $q$-group is normal of index $q$ by the normalizer condition.

Given any $r$ elements of $G$, Chebotarev supplies distinct unramified places with the respective Frobenius conjugacy classes. By $(L_r)$ each element belongs to some conjugate of the **same** $H_i$, so all belong to $M_i$ by normality.

Group the $M_i$ by their primes $q$. They are kernels of linear forms on $V_q=G^{\rm ab}/qG^{\rm ab}$. The map from $G$ to the product of these $V_q$ is onto by the Chinese remainder theorem. Consequently for some $q$ every $r$-tuple in $V_q$ lies in one of the selected hyperplanes. Otherwise lift a missing tuple for each prime simultaneously, contradicting the preceding paragraph.

Write $V=V_q$. Necessarily $\dim V\ge r+1$, since otherwise a spanning tuple is missed. The distinct selected forms up to scalar give a set $B\subset\mathbf P(V^*)$ meeting every projective subspace of codimension $r$, by taking annihilators of spans of $r$ independent vectors.

We recall the Bose–Burton bound with its equality case. Such a set in projective dimension $n\ge r$ contains at least $1+q+\cdots+q^r$ points, with equality only for a projective $r$-plane. In dimension $r$ every point is required. In higher dimension, if some point is missing, project from it to a complementary hyperplane. The image still meets every codimension-$r$ subspace there, since the cone over each such subspace has codimension $r$ upstairs. Induction proves the bound (the whole space has strictly more points). At equality projection from **every** outside point is injective on $B$. Thus every secant lies entirely in $B$. Closure under joining two points says precisely that the affine cone including zero is a vector subspace, and the size gives its dimension.

Every distinct selected form costs at least one orbit of size at least $q$. Hence

$$
|\Omega|\ge q|B|\ge q(1+q+\cdots+q^r)\ge N(p,r).
$$

At equality $q=p$, each orbit has size $p$, all $H_i=M_i$ are distinct and there are no other orbits. The forms span a space of dimension $r+1$. Their common kernel in $G$ is trivial by faithfulness, so $G$ is the elementary abelian group of rank $r+1$ and all hyperplanes occur.

In this action $(L_r)$ means that any $r$ decomposition groups together span a proper subspace. Cyclic groups suffice. If one group has dimension at least two, at most $r-1$ further Frobenius elements suffice to complete its span to $G$. Chebotarev supplies them at distinct new places, contradicting $(L_r)$.

### Cyclotomic attainment

Here is a direct construction of the equality groups. Choose $r+1$ distinct primes $\ell_i$ different from $p$, successively requiring complete splitting in the compositum of

$$
k^{\rm nor},\quad \mathbf Q(\zeta_p),\quad
\mathbf Q(\zeta_{\ell_j}),\quad
\mathbf Q(\zeta_p,\sqrt[p]{\ell_j})\quad (j<i),
$$

where $k^{\rm nor}$ is the normal closure over $\mathbf Q$. Chebotarev permits each choice. In $\mathbf Q(\zeta_{\ell_i})$ take the unique degree-$p$ subfield $E_i$. The compositum $E$ has group $\mathbf F_p^{r+1}$ by cyclotomic independence. For $j<i$, the new prime splits in $E_j$ by its congruence modulo $\ell_j$, and the old prime splits in $E_i$ because $\ell_j$ is a $p$th power modulo $\ell_i$. Indeed the $p$th powers in the cyclic group modulo $\ell_i$ form the unique index-$p$ subgroup.

The inertia at $\ell_i$ in $E$ is the full $i$th factor by total ramification there, and its decomposition group is that same factor. Other finite places are unramified and archimedean groups have order at most two. The inertia factors generate the group, so $E\cap k^{\rm nor}=\mathbf Q$ since the chosen primes split in $k^{\rm nor}$. Thus $Ek/k$ has the required group, and its local groups inject into the cyclic local groups over $\mathbf Q$. Taking all hyperplane orbits proves attainment in Theorem 2.

## 4. Prescribing the full line scheme

Write $Z$ for the finite étale $k$-scheme corresponding to $\Omega$. We can place its geometric points as $N$ general lines of $\mathbf P^3$ compatibly with descent. In a standard affine chart of the Grassmannian each line is a graph of a two-by-two matrix. Take its entries in the coordinate algebra of $Z$. In a $k$-basis these choices have $4N$ free scalar parameters. After base change to an algebraic closure this is exactly the parameter space of $N$ independently chosen matrices, since the algebra splits into $N$ factors. The $k$-points are Zariski dense because $k$ is infinite. Thus we can meet any required nonempty open conditions, including distinctness and pairwise skewness.

Let $Y$ be the union of those lines. For a general choice the [Hartshorne–Hirschowitz maximal rank theorem](https://arxiv.org/abs/1708.07610) gives surjectivity of restriction of degree-$t$ forms to $Y$, since

$$
\binom{t+3}{3}\ge N(t+1).
$$

It follows that $\mathcal I_Y$ is $(t+1)$-regular. Indeed $H^1(\mathcal I_Y(t))=0$ by surjectivity, $H^2(\mathcal I_Y(t-1))=0$ since $H^1(\mathbf P^1,\mathcal O(t-1))=0$, and $H^3(\mathcal I_Y(t-2))=0$ by the dimension of $Y$ and projective space cohomology. Hence $\mathcal I_Y(m)$ is globally generated for $m=t+1$ by Castelnuovo–Mumford regularity.

For an elementary alternative one may take $m=N$ without maximal rank. Multiply one plane through each line. Off the lines the planes can all avoid a given point. On a line the other planes can avoid the point while the plane through that line supplies either normal direction. These products generate the ideal sheaf with this twist.

Take $d\ge m+4$ and vary $F$ in $H^0(\mathcal I_Y(d))$. Away from $Y$ a degree-$m$ generator nonzero at a given point, multiplied by arbitrary forms of degree $d-m$, supplies all first jets. Singularity there imposes four independent linear conditions while the point varies in dimension three. On $Y$ the generators span the two conormal directions, so singularity imposes two conditions while the point varies in dimension one. Both bad incidences have image of dimension strictly smaller than the parameter space.

For any other line $L$ choose a degree-$m$ generator nonzero somewhere on $L$. Multiplying by the forms of degree $d-m$ gives a restriction space on $L$ of dimension at least $d-m+1\ge5$. Thus containing $L$ imposes at least five conditions while $L$ varies in dimension four. This excludes every extra geometric line for general $F$. The three dimension counts leave a nonempty open set and hence a $k$-rational choice.

Finally each prescribed line on the smooth surface $X$ has normal bundle $\mathcal O_{\mathbf P^1}(2-d)$ by the normal sequence in $\mathbf P^3$. It has no sections, so the tangent space of the line scheme vanishes at every geometric point. The finite scheme is therefore reduced geometrically, and descent identifies it with $Z$. This proves Theorem 3.

## Context

Xuda Ye's [*Straightedge and Compass*](https://github.com/xuda-ye-math/Straightedge-and-Compass/blob/4d751cde12c000e1e30440bd91e4374273d0f166/README.md), section 1 on Gaussian periods and quadratic steps, motivates the field restriction. The classical Gauss–Wantzel criterion concerns regular polygons. Here the extension needed to specify a line is measured by its full permutation image. The geometric argument gives a quantitative finite case of the method of prescribing a full scheme of lines.

The local fixed-point viewpoint occurs in [Jahnel and Loughran, *The Hasse principle for lines on diagonal surfaces*](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/hasse-principle-for-lines-on-diagonal-surfaces/D9ACDB9933D65A5FD3F724888274B1A3) and in the theory of intersective polynomials. The solvable realizations used above are due to the construction discussed by [Sonn, *Polynomials with roots in $\mathbf Q_p$ for all $p$*](https://arxiv.org/abs/math/0612528). The finite-geometric inequality is the classical theorem of R. C. Bose and R. C. Burton, *A characterization of flat spaces in a finite geometry and the uniqueness of the Hamming and the MacDonald codes*, Journal of Combinatorial Theory **1** (1966), 96–104.
