# Actual trial bijections

Take the matrix $M$ of the [sparse row lemma](../PrimeShiftCertificates/Rigidity.md), with $s$ columns and more than $s$ but $O(s)$ rows of weight seven. It has full column rank over $\mathbb F_2$ and $\mathbb F_3$. For an absolute $\delta>0$ and $R=\lfloor\delta s\rfloor$, every coefficient vector $w$ of weight at most $R$ satisfies

$$
|\operatorname{supp}(M^\top w)|\ge3|\operatorname{supp}w|
$$

over either field. For each $q=2,3$ fix $b=b_q$ outside the column space over $\mathbb F_q$. Write $S_i$ for the support of row $i$ and order each support once.

## The two components

For $Q=\mathbb F_q^2$ with basis $e_1,e_2$ and $\tau=0,1$ make a colored graph $D_q^\tau$. For variable $j$ use a fiber $x_{j,a}$ indexed by $a\in Q$. For each direction $h=1,2$ and $a\in Q$ join consecutive vertices of

$$
x_{j,a},\quad y_{j,h,a},\quad z_{j,h,a},\quad x_{j,a+e_h}.
$$

Give each role with fixed $j,h$ a separate color, suppressing $h$ for $x$. For each row $i$ give a separate color to the assignments $a:S_i\to Q$ with $\sum_{j\in S_i} a_j=\tau b_i e_1$. Join each to $x_{j,a_j}$ for every $j\in S_i$. Keep prime types separate. Colors do not specify the values or $\tau$.

Any color-preserving map must commute with both coordinate successors on each variable and so translate by a vector in $Q$. Its action on the row vertices is forced by their neighbors. Hence each graph is rigid by full column rank in each coordinate, and $D_q^0$ and $D_q^1$ are nonisomorphic by inconsistency in the first coordinate.

In each component use a root and two identically colored slots adjacent to it. At slot $i=0,1$ of $A$ attach copies of $D_2^i,D_3^i$. At slot $i$ of $B$ attach $D_2^i,D_3^{1-i}$. Attaching means joining the slot to all vertices of the copies. Use the same role colors across slots. The root and slot colors are private. The binary type forces matching equal slots and the ternary type then forbids an isomorphism. Each component is rigid and connected.

## Removing all colors at linear cost

List the $l$ colors in the same order on the two sides. Adjoin a clique of hubs $u_1,\ldots,u_l$. Join each old vertex of color $i$ to $u_i$ only among these hubs. For $1\le i<l$ add a vertex adjacent to $u_i,u_{i+1}$, and attach one pendant leaf to the first such vertex. There are no other new edges.

For large $s$ the hub clique is the unique clique of size $l$. Indeed the old graph has bounded clique number, each old vertex sees only one hub, and the other new vertices have bounded degree. Vertices with two hub neighbors specify the edges of a path on the hubs. The marked first edge fixes the orientation for $l\ge3$. Thus the hubs are individually recoverable, and vertices with one hub neighbor are the old vertices with their colors recovered. There is unique extension on all added vertices. The resulting ordinary graphs are rigid and nonisomorphic of common order $m=\Theta(s)$ because all role fibers have constant size and $l=O(s)$.

## Restricting to permutations indexed by scalar assignments

Given the proof field $F$, take $q=3$ if its characteristic is two and $q=2$ otherwise. Align the slots identically for $q=3$ and interchange them for $q=2$. This matches like copies of the other prime type by the identity. For the selected prime, one copy requires a map from type zero to one, the other from one to zero.

For $t\in\mathbb F_q^s$ define a bijection from type zero to one as follows. On variable fibers translate by $t_j e_1$. On a row assignment add $t_j e_1$ at its first six positions, and at its last position add

$$
\left(b_i-\sum_{j\text{ among the first six}}t_j\right)e_1 .
$$

This gives a bijection of the row fibers for **every** $t$. Use its inverse on the other copy. Map roots, slots and all added encoding vertices as prescribed. Call the resulting full bijection $P_t$. Every nonconstant discrepancy depends on at most the seven coordinates of one row and vanishes whenever $(Mt)_i=b_i$ for that row. All other discrepancies vanish identically. Indeed only the incidence between a row and its last variable can fail.

## Restricting a low-rank function

Use the subgroup $\Gamma$ on the source that independently applies all even permutations within each individual variable role fiber and row fiber in each slot, fixing the rest. It need not preserve graph edges. We have $P_t=P_0 u(t)$ where $u(t)$ acts by a translation on each active fiber. For a row use the first six entries as free coordinates. The translation vector is linear in at most six of the $t_j$, with a negative sign for the inverse map.

Within each active fiber the regular translation group of $\mathbb F_q^a$, with $a=2$ or $12$, consists of even permutations. In odd order this follows by cycle lengths, and in the binary case a nontrivial translation has $2^{a-1}$ swaps. Its even normalizer acts transitively on nontrivial characters over a splitting field of characteristic different from $q$. Indeed elementary transvections of determinant one generate the special linear group and act transitively as a group on nonzero covectors. In the ternary case these transvections have odd order. In the binary case for $a\ge3$ they have $2^{a-2}$ swaps. For $a=2$ over the binary field the cyclic group of order three already suffices.

Let $H$ have translate span dimension $L\ge1$ under $\Gamma$. Pass to a field extension containing a primitive $q$th root. The commuting translation factors act diagonally in a common basis since the characteristic differs from $q$. An occurring character nontrivial on $h$ factors forces at least $2^h$ distinct occurring characters by the independent normalizers. Hence $h\le\log_2 L$. Evaluating the translate by $u(t)$ at $P_0$ expresses $H(P_t)$ as a sum of characters on $\mathbb F_q^s$ of support at most $6\log_2 L$. Each nontrivial factor contributes at most six coordinates. The zero function needs no such factors.

This bound applies equally to intermediate lines of a derivation. The [character argument](Calculus.md) shows that this support restriction is incompatible with the proposed certificates.
