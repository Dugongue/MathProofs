# One possible odd exponent on a prime graph

A prime graph has no module of size between two and one less than its order. A module is a set seen uniformly from every outside vertex. Primality concerns the graph, independently of number-theoretic primality.

## Theorem 6

Fix a rational $0<\epsilon<1$. Given an $N$-vertex graph $X$ and a prime $p>N^{1-\epsilon}$, impose all the following promises.

* $X$ is prime, has diameter two and vertex connectivity at least $N/2-1$, and has an odd number of spanning trees.
* $|\operatorname{Aut}X|$ is $u^2$ or $p u^2$ with $p\nmid u$. The value of $u$ is unknown.

The square side has a Promise-UP verifier if and only if unrestricted GI belongs to UP and coUP. The same statement with Promise-NP characterizes GI in coNP. Dropping the prime from the input while retaining the promise does not change either equivalence.

### Why one exponent suffices

The large-prime comparison uses the component idea of [Dutta and Kurur](https://arxiv.org/abs/0904.3941). Start with two graphs on the same number of vertices. Make connected copies $A,B$ preserving the original isomorphism test, for example by adding a root joined to the original vertices and distinguishing that root by a private path of length one more than the original order, using inputs of order at least two. The root has unique maximum degree and the path is identified after deleting it by size. Small or unequal-size inputs can be decided directly and replaced by fixed pairs.

Let $p$ exceed the two component sizes, $a=|\operatorname{Aut} A|$, $b=|\operatorname{Aut}B|$ and $\delta=[A\cong B]$. Put $p-1$ copies of $A$ and one $B$ in one disjoint union. In a separate block put the same components but distinguish the last $B$ by its own color. Use color 1 throughout the first block, color 2 on the copies of $A$ in the second block and color 3 on its $B$. The product of the two group orders is exactly

$$
                       ((p-1)!\,a^{p-1} b)^2 p^\delta.
$$

The quantity in parentheses is prime to $p$, since $a,b$ divide factorials of smaller integers. Thus **nonisomorphism** is the square case. Replace colors by attaching three private paths of lengths $1,2,3+c$ to each vertex of color $c$ using a fixed positive palette. Original vertices have degree at least three, the added ones have degree at most two, and every permitted map extends uniquely. This costs a constant factor in vertices. Denote the result by $G$, of size $m\ge4$ without isolates.

### Preserving the exact group while removing every nontrivial module

The following construction works for any such $G$. First attach a single leaf to every vertex to get $Y$. The old points are recovered by deleting the leaves. Let $J$ be a tree with arms of lengths $1,2,2m-3$ at its center. Join $Y$ completely to $J$ to form $Z$. In the complement the two parts are connected of different sizes. The leaves of $Y$ form a clique there and meet every old vertex collectively. A tree with disconnected complement would be a star, since two parts of size at least two joined completely give a four-cycle. Thus $J$ is preserved and fixed since it is rigid. In particular its center is fixed.

Write $L$ for the binary graph Laplacian, all computations in this paragraph being over $\mathbb F_2$. In old and leaf coordinates

$$
 I+L_Y=\begin{pmatrix}L_G&I\\I&0\end{pmatrix}
$$

is invertible and fixes the all-ones vector. The equations for $(x,y)\in\ker L_Z$ are

$$
 (I+L_Y)x=(\textstyle\sum y)\mathbf1,\qquad L_Jy=(\textstyle\sum x)\mathbf1 .
$$

Thus $x$ is constant with zero sum because its length is even, and $y$ is constant by the matrix-tree theorem for $J$. Its odd length gives the same constant. By the matrix-tree theorem $Z$ has odd spanning-tree count. Attach one new leaf to the fixed center of $J$ in $Z$ to obtain $H$. This leaf is unique. The order $h=4m+2$ is even, and the group and spanning-tree count are unchanged.

Now attach one leaf to each vertex of $H$ and **complement** the result to get $X$ on $N=2h$ vertices. The group remains unchanged. Before complementation the graph is prime. A module containing two old vertices contains both their leaves, and a module containing two leaves contains both their parents. A mixed pair consisting of a parent and another's leaf forces the parent's own leaf. If a module contains a parent and its own leaf it contains every neighbor of the parent in $H$, since an outside neighbor would distinguish them. Connectivity then gives the whole graph. Primality is invariant under complementation.

After complementation the new leaves form a clique and every old vertex meets all but one of them. Any two old vertices have a common new neighbor, and an old vertex and its missing leaf also have a common new neighbor. Deleting fewer than $h-1$ vertices leaves this clique nonempty and adjacent to each remaining old vertex. This proves the diameter and connectivity claims.

For the parity assertion write $(x,y)$ for old and new coordinates, and $s=\sum x+\sum y$ in $\mathbb F_2$. On an even number of points complementation adds the all-ones matrix to the binary Laplacian. The kernel equations become

$$
 (L_H+I)x+y=s\mathbf1,\qquad x+y=s\mathbf1 .
$$

Summing the latter gives $s=hs=0$. Hence $x=y$ and $L_Hx=0$, forcing constants. This proves the odd count of spanning trees.

The final order is bounded by $C p s_0$ for an absolute constant $C$ and $s_0$ the maximum connected input size plus one. Choose $p$ above $s_0$ with $p^\epsilon>(Cs_0)^{1-\epsilon}$. Bertrand's postulate and trial division permit a polynomial-size choice in polynomial time for fixed $\epsilon$.

### Closing the equivalence

A unique certificate for the square side gives one for nonisomorphism by this reduction. To certify isomorphism uniquely, guess the least isomorphism in vertex order and require the unique nonisomorphism certificates of all earlier possible next images at every prefix. Distinct colors impose the prescribed partial map. A later isomorphism fails on its first deviation from the least one. The least one has exactly one complete certificate, with fixed ordering and encoding.

Conversely, on any graph ask for each vertex $i$ which images are attainable while fixing $1,\ldots,i-1$. These are pinned GI questions. The product of the row counts is the full group order by orbit-stabilizer. With unique certificates for both answers the transcript is unique. Test squareness by integer arithmetic. This direction uses neither the prime nor the promises. The NP version drops uniqueness and uses ordinary isomorphisms for the positive queries.

## Consequence for the remaining case

On a prime graph of order $N>p$, a single $p$-cycle fixing the rest would have proper modular support. If $N/2<p<N$, every order-$p$ permutation is such a cycle. Thus divisibility in that range is impossible by Cauchy's theorem. The hard family above has $p<N/2$ for sufficiently large inputs. On these instances, testing for isolated cycles cannot detect the odd exponent.

In fact, writing $z$ for the common order of $A,B$, the three color gadgets have sizes 8, 9 and 10 including the point itself. Hence $m=z(17p+1)$ and $N=8z(17p+1)+4$. In the nonsquare case every element of order $p$ must induce a full cycle on the first block of components. The kernel of that component action and the whole second block have order prime to $p$. Thus it moves exactly $8pz$ points before the first leaf attachment. Each of the two uniform leaf attachments doubles the support, and the rigid tree and single extra leaf are fixed. It moves exactly $32pz>N/5$ points in $32z$ cycles. This stronger support promise therefore leaves the equivalence intact.
