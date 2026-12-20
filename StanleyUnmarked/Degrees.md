# Reading an unordered pair from degrees alone

Let $T$ be a finite tree with at least two vertices. Its generalized degree sequence counts vertex subsets $A$ by their order, the number of edges they induce and the number of edges crossing from $A$ to its complement. Only the entries where $A$ induces **one or two connected components** will be needed.

**Theorem.** In the multiset of degrees of $T$, choose two occurrences. Suppose that for any two submultisets of the same cardinality and sum, their numbers of chosen occurrences agree. Then the generalized degree sequence distinguishes $T$ from every other tree. In particular, so does the ordinary chromatic symmetric function.

The test uses multiplicities. It can be checked by multiplying one factor $1+u v^d w^\epsilon$ per vertex, where $d$ is its degree and $\epsilon$ indicates a chosen occurrence. For each pair of exponents of $u,v$ there must be at most one exponent of $w$ with nonzero coefficient. Singletons force equal degrees to have the same designation. Thus the selection is determined by degree classes and applies to every rival with the same degree histogram. No vertices are marked in the input.

**Example.** Suppose all but two degrees are one modulo three and the two remaining degrees are both two modulo three. The degree sum of a subset minus its order reads off its number of exceptional vertices modulo three, which gives the number exactly. The same argument works whenever the exceptional increments over one have a common residue of additive order at least three. One can start with any tree whose degrees are one or four and subdivide two edges once, or a single edge twice. Neither the branching pattern nor the distances to the two new vertices are prescribed.

## Extracting the required counts

The generalized degree sequence follows from the chromatic symmetric function by [Aliste-Prieto, Martin, Wagner and Zamora](https://arxiv.org/abs/2402.10333). Here is a direct inversion. Power-sum inclusion-exclusion recovers the spanning forest polynomial $U_T$, with one variable $x_j$ per component of order $j$. A forest with $r$ components on $n$ vertices has $n-r$ edges and hence sign $(-1)^{n-r}$ in the power-sum expansion.

Evaluate $U_T$ at $x_j=t^j u+v$. Coloring each component red or blue, let $A$ be the red vertices. If $A$ has size $i$ and the induced red and blue forests have $k$ and $l$ components, all crossing edges must be cut. The contribution from this choice is

$$
t^i u^k(1+u)^{i-k}v^l(1+v)^{n-i-l}.
$$

This follows by summing independently over the retained edges of each color. For fixed $i$ the products are independent by their distinct lowest powers in the two variables, or by dividing out $(1+u)^i(1+v)^{n-i}$ and changing coordinates. Thus the counts by $(i,k,l)$ are known. There are $i-k$ internal red edges and $h=k+l-1$ crossing edges. In particular we know the degree histogram from $i=1$.

Call the two chosen vertices $a,b$ and their number inside $A$ the count $j(A)$. The test determines it from $i$ and $2(i-k)+h$. We can now recover

$$
C_j=\sum_{A\,\mid\, k=1,\ j(A)=j} y^{|A|} z^{h},\qquad
F=\sum_{A\,\mid\, k=2,\ j(A)=2} y^{|A|} z^h.
$$

Here $k$ always counts components of the **induced** subgraph. In particular two adjacent connected sets do not form a two-component set.

## Factoring along the hidden path

For a rooted tree $B$, write $S_B$ for the sum of $y^{|A|}z^{|\partial A|}$ over connected sets containing its root, with boundary counted inside $B$. A child branch $D$ contributes $z+S_D$, so

$$
S_B=y\prod_D(z+S_D).
$$

By [Burghart’s rooted invariant](https://arxiv.org/abs/2302.08394), this determines $B$. Indeed $z+S_D$ is monic in $y$, is a power of $y$ modulo $z$ and has constant coefficient $z$. Eisenstein and recursive factorization recover the rooted branches.

Write $W=C_2$. The least $y$-degree of $W$ is the number $L$ of vertices on the path from $a$ to $b$. A set containing both includes that path, giving

$$
W=y^L\prod_D(z+S_D),
$$

where $D$ ranges over the branches off the path, rooted at their first vertices. Hence all off-path rooted trees are known, with multiplicity but without placement.

From $C_0$ subtract the contributions of sets wholly inside individual branches $D$. In each branch these are its ordinary connected-set sum plus $(z-1)S_D$, correcting the boundary at the attachment. Denote the result by $I$. It counts sets meeting an interior interval of the path but missing both endpoints.

## Removing a false contribution to the product

Let $J$ be the contribution to $F$ in which both endpoints belong to the same component. For a branch $D$ and subset $B\subseteq V(D)$, let $k_D(B)$ count induced components, zero for the empty set. Write $r_D$ for the branch root. Define

$$
V_D=\sum_{k_D(B)-\mathbf1_{r_D\in B}=1}
 y^{|B|}z^{|\partial_D B|+\mathbf1_{r_D\notin B}}.
$$

When the entire path is present, one component in $D$ joins the path exactly when it contains $r_D$. The displayed constraint therefore leaves one additional component. All other branches contribute no additional component. Consequently

$$
J=\sum_D V_D\,\frac{W}{z+S_D}.
$$

This uses only the recovered multiset. It handles the possibility that the extra component and a portion of the path component occupy the same branch.

Let $P$ and $Q$ sum the connected sets containing just $a$ and just $b$, respectively, with the same weights as $C_1$. We know $P+Q=C_1$. We claim

$$
PQ=F-J+(L-1)z^2 W+WI.
$$

To prove it, write $w_i$ for $y$ times the product of branch factors at path position $i$. Then $P$ is $z$ times the sum of nonempty proper prefix products of the $w_i$, and $Q$ is the analogous suffix expression. Their relative positions give three cases.

* A nonempty gap gives two induced components separating the endpoints. Their weight multiplies without any shared boundary edge. This gives exactly $F-J$.
* Adjacent segments split the path at any of its $L-1$ edges. Each has that edge in its boundary, giving $z^2 W$ per split.
* Overlapping segments share a nonempty interval strictly inside the path. Each such interval specifies exactly one prefix and suffix. The product repeats the factors on that interval. The sum is $WI$ because the interval has two exposed path edges. Branch choices on the overlap are independent in the two factors.

The quadratic with this product and sum gives the unordered pair $P,Q$. The rooted polynomials at the two sites are $P+W,Q+W$. Either identifies the full tree. This proves the theorem.

The [earlier two-mark method](../StanleyTreeMethods/TwoMarks.md) selected two separate marked components in arbitrary spanning forests. The present identity needs only induced subsets, for which the correction $J$ is essential. It gives no claim of reconstruction from the generalized degree sequence for all trees.
