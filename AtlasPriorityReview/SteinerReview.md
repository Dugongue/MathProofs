# ProofAtlas 490 · What the planar argument establishes

**Finding.** The sharp bound $\sigma=\sqrt3/2$ and the inequality for marks on the union of minimum spanning trees are already Theorems 1.1 and 2.1 of Ilia Bardamov, [The Steiner ratio of the Euclidean plane](https://arxiv.org/abs/2612.20640v1), submitted 13 December 2026. The reviewed note expressly builds on this work. Bardamov's introduction also records Jialin He's ultrametric approach and a parallel proof project. We have no basis to assign priority among those efforts. The geometry, contact count and lattice argument have close antecedents in [Sections 3–6](https://arxiv.org/pdf/2612.20640). No first-solution claim is warranted.

## Why movable heights give the same marked bound

For distinct planar sites define $u_*(p,q)$ to be the smallest possible largest step on a path of sites from $p$ to $q$. Every ultrametric $u$ bounded by the Euclidean distances satisfies

$$
u(p,q)\le u_*(p,q)\le |p-q|.
$$

The first inequality follows along every path and the second uses the direct step. Thus every equality edge for $u$ remains one for $u_*$. Such edges for $u_*$ are exactly those that occur in at least one minimum spanning tree. An edge excluded by a strictly cheaper path loses by exchange. Otherwise process it first among ties in Kruskal's algorithm.

Keep all marks and their endpoint distances fixed. At any threshold the $u_*$ classes refine the $u$ classes. Consequently the number reached by the marks can only increase. Integrating that number less one gives $G_u(X)\le G_{u_*}(X)$. The right side is exactly Bardamov's marked functional because the $u_*$ classes are the Euclidean threshold components. His theorem therefore implies the entire movable-height assertion. The reverse implication uses $u=u_*$. The variation changes the proof, with no gain in the scope of this inequality.

## Checks on the separate variation proof

* **Compactness.** Fix the finitely many possible assignments of endpoints in turn and allow closed segments, repeated labels and zero heights. With maximum height one, positive objective forces bounded mark diameter. Every used site lies within distance one of a mark. An unused site could be dropped without changing the reached count, contradicting minimality. An interior mark reaching an endpoint is allowed. The phrase about a coincidence contradicting minimality refers to two site labels coalescing or two mark labels coalescing. A mark at a site is legitimate. After identifying coincident sites the replacement $\min(1,u_*)$ preserves every contact and keeps the maximum height one. It raises the secondary sum of squares strictly if any distinct sites still have zero height.
* **Two-sided feasibility.** Within a fixed strict order of height classes move ties together. For each contact the radial derivative equals the assigned height derivative. Projection on the original segment then certifies both signs of the distance inequality. Only a contact carrying an interior mark needs to retain equality. Parallel relative velocities preserve that segment and give affine link lengths. The original tree cost on the hierarchy is affine in the heights. The cost after adding links is a minimum of affine functions. The resulting convex objective, after charging the affine moving network length, attains an interior maximum. The secondary sum of squares excludes a nonzero motion.
* **Geometry.** If there are at least three marks, a cut away from the leaves gives two marked trees, one with strictly fewer marks. The choice $\gamma>1/\sigma$ gives a strict inequality on that side. The other side uses the same normalized maximum if it retains the original number of marks. This is enough to put all sites on one face. For two marks at most one is interior, hence there are at most three sites. Adding the common neighbor gives $h\le2N-3$ for $h$ contacts on $N$ sites. The velocity count gives $h\ge 2N+c-4$ for $c$ distinct heights. Thus $c=1$, and equality forces a triangulated disk on the side opposite the added vertex. Its equilateral triangles propagate a single unit lattice. The barycentric estimate on each elementary triangle uses the sum of positive coordinate changes, equal to the largest absolute change because the three changes sum to zero.

No substantive gap was found in these steps. The next argument checks the fractional conclusion separately.


## The allocation theorem is equivalent to the ordinary ratio bound

Here is a second derivation. It works in **any metric space** and needs no marked inequality. Fix $\alpha>0$. Assume each finite metric tree connecting a nonempty finite terminal set has length at least $\alpha$ times the length of a minimum spanning tree of that set. Extra vertices in the space are allowed. All edges are charged their metric lengths.

Take a terminal set $P$ with at least two points and minimum spanning lengths $d_j$. Write $k(t)$ for the number of components at distance threshold $t$ on $P$. Let each tree $T$ with nonnegative weight $w_T$ carry nonempty terminals $P_T\subseteq P$, meeting $k_T(t)$ of these components. Suppose

$$
\sum_T w_T(k_T(t)-1)\ge k(t)-1
$$

at each threshold. Write $b_i$ for its individual edge lengths and $w_i$ for the weight of the tree containing edge copy $i$.

For fixed $s>0$, cut the $r$ edges of $T$ longer than $s$. In a remaining component with carried terminals $Q$, the number of ambient threshold classes meeting $Q$ is at most the number found using paths only through $Q$. Thus integrating the ambient count minus one up to $s/\alpha$ costs at most the full minimum spanning length on $Q$. The scalar hypothesis bounds this by the component length divided by $\alpha$. There are at most $r+1$ components carrying terminals. Passing from the sum of their counts minus one apiece to $k_T(t)-1$ costs at most $r$ at each level. Multiplication by $\alpha$ and summation with weights gives

$$
\sum_j \min(\alpha d_j,s)
=\alpha\int_0^{s/\alpha}(k(t)-1)\,dt
\le \sum_i w_i\min(b_i,s).
$$

The left identity uses the minimum spanning tree component formula. At $s$ tending down to zero, division by $s$ gives $\#\{j\}\le W=\sum_i w_i$.

Place mass $w_i$ at $b_i$ and unit mass at each $\alpha d_j$, padding the latter measure at zero to total mass $W$. Divide both measures by $W$. The displayed comparisons mean that the first distribution dominates the second for increasing concave tests. Indeed on this finite support interpolate linearly and extend with zero final slope. The resulting test is a constant plus a nonnegative combination of truncations.

By the supermartingale form of Strassen's theorem, as in [Nutz and Stebegg, Proposition 2.1](https://arxiv.org/pdf/1609.02867), there is a coupling from the first distribution to the second with conditional expected output at most the input. Split duplicate atoms proportionally among their labels, undo normalization and discard the zero padding. The remaining masses satisfy

$$
z_{ij}\ge0,\quad \sum_i z_{ij}=1,\quad
\sum_j z_{ij}\le w_i,\quad \sum_j \alpha d_j z_{ij}\le w_i b_i .
$$

These are exactly the two budgets of the reviewed note. Its linear separation argument proves the finite coupling step directly. Conversely take one connecting tree of weight one and sum the length budgets to recover the scalar hypothesis. A singleton has no demands.


**Scope.** The partition contribution is classical. See [Könemann, Pritchard and Tan, Definition 5](https://arxiv.org/pdf/0712.3568) and [Chakrabarty, Könemann and Pritchard, equation (5)](https://arxiv.org/pdf/0910.0281). Testing only the distance partitions is weaker than testing every partition. For $P=\{0,1,3\}$ on a line the tree joining just $1$ to $3$ with weight two passes every distance test, yet fails the partition isolating $0$. The allocation certifies cost, without asserting connectivity of the union. We found no exact earlier statement of this combination in the sources reviewed. Its equivalence to the scalar bound and its use of classical transport make a separate first-discovery claim unwarranted.
