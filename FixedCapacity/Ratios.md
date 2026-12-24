# Every ordinary capacity as a relative rate on a fixed graph

All graphs are finite, simple and nonempty. Write $`U\preceq V`$ if there is a map from $`U`$ to $`V`$ preserving distinct nonadjacent pairs. Such maps are called cohomomorphisms. They compose and respect strong products. Use $`E_s`$ for the edgeless graph of order $`s`$, $`K_s`$ for a clique, $`\sqcup`$ for disjoint union and $`\vee`$ for join. Write $`H^n`$ for strong powers.

For a graph $`H`$ let $`B(H)`$ be the subgraph induced on its vertices of minimum degree. Define

```math
q(H)=\max\{s:E_s\boxtimes B(H)\preceq H\}.
```

Equivalently one can put $`s`$ images of $`B(H)`$ in $`H`$, each by a cohomomorphism, with distinct images disjoint and with no edges between them. This uses a single unmarked graph. The maximum is finite since $`s\le\alpha(H)`$. The size of a closed neighborhood multiplies under strong products, so $`B(H^n)=B(H)^n`$. Consequently $`q(H^n)`$ is supermultiplicative and the following limit exists.

```math
Q(H)=\lim_n q(H^n)^{1/n}.
```

## The fixed transfer

For any finite list of graphs $`G`$ there exist common integers $`M>m\ge2`$ and one connected graph $`H_G`$ of diameter two per list member such that

```math
\alpha(G^n)\le q(H_G^n)\le\Theta(G)^n\quad(n\ge1),
\qquad Q(H_G)=\Theta(G).
\tag{1}
```

Here $`\Theta(G)=\sup_n\alpha(G^n)^{1/n}`$ is ordinary Shannon capacity. Every product with $`u`$ factors chosen among the $`H_G`$ and $`v`$ factors chosen among the $`B(H_G)`$ has independence number exactly $`M^u m^v`$, **with a unique maximum code**. Factors can be repeated and mixed arbitrarily. The graphs $`B(H_G)`$ are all mutually equivalent under cohomomorphisms in both directions.

Thus the set of individual values of $`Q`$, even on graphs with the displayed elementary mixed independence numbers, contains every ordinary capacity. No precision parameter occurs in (1). For a single input two effectively specified candidate graphs suffice, with the smaller of their two relative rates giving the answer. The choice of which candidate realizes equality need not be effective.

This is a transfer **from** ordinary capacity. In the constructed graph $`\Theta(H_G)=M`$, and a noncomputable value of $`Q`$ would concern an additional comparison with a minimum-degree subgraph. This does not exhibit an ordinary capacity of halting degree.

## Spectral facts

A spectral point $`f`$ is a real-valued nonnegative graph parameter monotone under $`\preceq`$, additive on disjoint unions, multiplicative on strong products and normalized by $`f(K_1)=1`$. Then

```math
\alpha(U)\le f(U)\le |V(U)|
```

by comparison with edgeless graphs. We use [Zuiddam's spectral theorem](https://arxiv.org/abs/1807.00169), giving $`\Theta(U)=\min_f f(U)`$ with attainment, and the identity $`f(U\vee V)=\max(f(U),f(V))`$ of Vrána, recorded in [Luchnikov, Wittebol and Zuiddam, Lemma 4.2](https://arxiv.org/pdf/2512.05357#page=5).

## A finite family of regular graphs

Let $`g\ge2`$ bound all input orders and choose an integer $`k`$ larger than the list length, with $`k\ge2`$. We need $`k`$ regular graphs $`X_i`$ on a common vertex set and an integer $`R`$ with the following properties.

* Each $`X_i`$ has a fitting matrix of rank at most $`R`$ over its own field. This means diagonal one and zeros on distinct nonadjacent pairs.
* For all $`i\ne j`$, $`\alpha(X_i\boxtimes X_j)>(4gR)^2`$.

Use the modular intersection method of [Alon](https://web.math.princeton.edu/~nalon/PDFS/shann3.pdf). For a large integer $`b`$ take all $`b`$-subsets of $`[2b]`$. Choose $`k`$ different primes $`p_i>\sqrt b`$ of size $`O_k(\sqrt b)`$ by Bertrand's postulate. Join different subsets $`S,T`$ in $`X_i`$ when $`b-|S\cap T|`$ is divisible by $`p_i`$. The symmetric group acts transitively. Each graph has a nonedge since two subsets can differ by one exchange. At most one prime divides a given nonzero difference, so the diagonal subset pairs are independent in any two different factors. Over $`\mathbb F_{p_i}`$ the matrix

```math
1-(b-|S\cap T|)^{p_i-1}
```

fits $`X_i`$. With $`S`$ fixed this is a polynomial in the binary indicator variables of $`T`$. Reducing all powers to square-free monomials bounds its rank by

```math
R=\sum_{j<\max_i p_i}\binom{2b}{j}.
```

Since $`\log R=O_k(\sqrt b\log b)`$ and the number of subsets is at least $`2^b`$, the two properties hold for large enough $`b`$. Take $`m=2R`$ and $`M=2gm`$.

Fix one minimizing spectral point $`f_G`$ for every input. For any spectral point $`f`$, at most one index satisfies $`f(X_i)\le M`$ by the pairwise independence bound and multiplicativity. Thus a **single** index $`i`$ satisfies

```math
f_G(X_i)>M\quad\text{for every input }G.
\tag{2}
```

In particular this works for the finite list of all graphs up to any fixed order. Put $`X=X_i`$ and use its field throughout.

## The comparison and the minimum-degree set

Set

```math
B=E_m\vee X,\qquad P_G=B\boxtimes G,\qquad A_G=E_M\vee P_G.
```

In particular $`B\boxtimes G`$ is an induced subgraph of $`A_G`$. By (2) and the join formula,

```math
f_G(A_G)=f_G(B)f_G(G)=f_G(B)\Theta(G).
\tag{3}
```

Choose a vertex $`z`$ of $`G`$ and let $`S=V(B)\times\{z\}`$ in $`P_G`$. We now make this copy of $`B`$ intrinsic. For $`v`$ in $`S`$ let $`d(v)`$ be its number of distinct nonneighbors in $`A_G`$. Put $`D=|V(A_G)|+1`$. Add a single clique of new vertices. For every $`v\in S`$ give precisely $`D-d(v)`$ members of this clique the sole nonneighbor $`v`$, each new vertex assigned once. Write $`H_G`$ for the result.

The selected vertices now have exactly $`D`$ nonneighbors each, other old vertices have their original counts, and new vertices have one each. Therefore $`B(H_G)`$ is precisely the copy on $`S`$. The graph remains a join with $`E_M`$, giving connectivity and diameter two. Each selected vertex has an old nonneighbor in $`P_G`$, since $`m\ge2`$ and every vertex of $`X`$ has a nonneighbor. Sending each new vertex to any such nonneighbor of its assigned vertex, while fixing the old graph, is a cohomomorphism. Indeed the sole distinction involving that new vertex is preserved. Thus $`H_G`$ and $`A_G`$ are cohomomorphically equivalent. All spectral values are unchanged.

For each $`n`$ an independent set in $`G^n`$ gives

```math
E_{\alpha(G^n)}\boxtimes B^n
\preceq G^n\boxtimes B^n\preceq H_G^n.
```

Conversely $`E_s\boxtimes B^n\preceq H_G^n`$ implies

```math
s f_G(B)^n\le f_G(H_G)^n=f_G(B)^n\Theta(G)^n.
```

This proves (1) at every length. The lower comparison used only the induced subgraph and hence holds for **every** candidate $`X_i`$. For a single input choose $`k=2`$. Both candidates give relative rates at least $`\Theta(G)`$ and at least one gives equality, proving the assertion about their minimum.

## Uniqueness in arbitrary mixed products

Each factor has the form $`E_h\vee U`$, with $`h=m`$ or $`M`$, where $`U`$ has a fitting matrix of rank at most $`h/2`$ in the common field. For $`B`$ this is the matrix for $`X`$. A fitting matrix for $`B`$ of rank at most $`m`$ is obtained by writing the matrix for $`X`$ as pairings of row and column vectors in dimension $`m`$ and adjoining the standard basis vectors on both sides for $`E_m`$. Cross entries of a join are unrestricted. Tensor this representation with an identity matrix for $`G`$ to fit $`P_G`$ in dimension at most $`mg=M/2`$. Pull the vectors back along the retraction of the enlarged payload onto $`P_G`$. The fitting property is preserved because distinctions are preserved.

For any product of such factors, use the first $`h/2`$ coordinates for all row and column vectors of $`U`$ in each factor and assign distinct standard unit vectors on both sides to the $`h`$ baseline letters. Tensor products give a fitting matrix for the mixed product. The code rows are linearly independent, since their pairings with the corresponding columns form an identity matrix.

In fact if a code contains a word with a nonempty set $`J`$ of positions outside the baselines, its size is at most

```math
\prod_i h_i-\prod_{i\in J}(h_i/2).
```

Order each baseline so that where the chosen word uses a baseline letter its vector is in the last half. Consider the product basis indices agreeing with the chosen word on those positions and lying in the last half at every position in $`J`$. Every row of a word with any nonbaseline letter vanishes on all these indices. And no pure baseline word at such an index can occur in the code, because it would be confusable with the chosen word. The dimension loss proves the estimate. The entire baseline product is independent, so it is the unique maximum code.

## A pointwise identity with no choice of index

For a single graph use the two candidates, abbreviated $`H_i,B_i`$ for $`i=1,2`$. Every spectral point satisfies

```math
\frac{f(H_i)}{f(B_i)}
=\max\{M/f(B_i),f(G)\}.
```

At least one index has $`f(X_i)>M`$, so the smaller ratio is always exactly $`f(G)`$. This holds on the whole spectrum at once. In particular, form

```math
P=H_1\boxtimes H_2,\qquad
T=(B_1\boxtimes H_2)\vee(H_1\boxtimes B_2).
```

Then $`f(P)=f(T)f(G)`$ for **every** spectral point. By the [asymptotic comparison theorem](https://arxiv.org/pdf/2512.05357#page=5), $`P`$ and $`T\boxtimes G`$ are equivalent under asymptotic cohomomorphism. This last statement mixes different fields, so the earlier mixed-product uniqueness assertion is only made for the common-index construction. The spectral identity does not justify canceling $`\Theta(T)`$ from an ordinary product, since ordinary capacity need not be multiplicative.
