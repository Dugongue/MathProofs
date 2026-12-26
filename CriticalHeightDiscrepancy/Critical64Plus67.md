# Critical local corruption forces exactly twice the site height in paired classes

At the simultaneous boundary of the two local correction inequalities, we classify the support and rank structure of every ambiguity. In arbitrarily large scalar rank, a nonzero difference has exactly $2h$ paired components of one common rank. Extra directions of agreement can occur inside the same sites. Passing to a quotient by these directions is essential.

As a consequence an arbitrarily small shortage of sites allowed to spend the maximum budget on either side restores simultaneous correction at the boundary. There is no requirement that the lower-budget sites themselves contain a recoverable rectangle.

## 1. Critical discrepancy

All matrices are over a field, partitioned into row and column sites of arbitrary sizes with positive masses. Support counts whole sites by mass. A family of subspaces has height at most $h$ if adjoining members from zero gives at most $h$ strict increases of span. Use the spans of the scalar rows at each site to define row height, and similarly for column height.

**Theorem 1.** Let $h\ge2$, $a,b>0$. Suppose $L,M$ have both heights at most $h$, and for each matrix every nonzero column and row combination has respective minimum support at least
$$
 d=2(h+1)b,\qquad e=2(h+1)a .
$$
Put $N=L-M$. Every row site of $N$ is supported on column mass at most $2a$, every column site on row mass at most $2b$. If $N\ne0$, the following hold.

* The two matrices have equal rank. Their active sites coincide, and every active site has nonzero discrepancy.
* Active rows and columns each partition into exactly $2h$ groups, of masses $2b$ and $2a$ respectively. The nonzero blocks of $N$ are exactly the paired group products. The groups on each side are the equality classes of local spans in $L$, also in $M$.
* Each paired group submatrix of $N$ has the same positive scalar rank $t$. Any $h$ row groups span the full row space of each matrix, and likewise on columns.
* Quotient the row spaces of $L,M$ by the common subspace of rows obtained with coefficients killing $N$. Each quotient has dimension $ht$. In each quotient every row group contributes dimension $t$ and any $h$ groups give a direct sum equal to the quotient. The analogous column assertion holds.

In particular the active masses are exactly $4hb,4ha$ even when the scalar ranks are much larger than $h$.

### Local relations

A zero row site of $L$ must be zero in $M$ by $2a<e$, and conversely. The same holds on columns. Any linear relation involving rows of at most $h$ sites holds in one matrix exactly when it holds in the other. A difference would produce a nonzero row combination of support at most $2ha<e$. This argument also works on arbitrarily many sites if the union of discrepancy neighborhoods has mass strictly below $e$.

Choose a spanning set of at most $h$ row sites in $L$ by strict increases. Its scalar rank is unchanged in $M$, proving $\operatorname{rank}L\le\operatorname{rank}M$. Reverse the roles for equality, and write $k$ for the common rank.

Every such spanning family must have exactly $h$ members with pairwise disjoint discrepancy neighborhoods each of mass $2a$. Indeed if their union has mass less than $2ha$, adjoining any one additional row site still gives mass less than $e$. Express all rows of $L$ in a scalar basis of the family. Those expressions then hold in $M$, so the column spaces coincide. Every column of $N$ belongs to this space and has support at most $2b<d$, forcing $N=0$.

Any active row site can start an increasing sequence continued to a spanning family, so each is saturated. Two distinct nonzero site spans admit an ordering giving two strict increases and hence have disjoint neighborhoods. For equal spans the scalar expressions between the two sites transfer by the local relation observation since $h\ge2$. Thus their discrepancy rows span the same space and their neighborhoods coincide. The same reasoning applies to columns and to $M$. The bipartite support of $N$ therefore consists of paired complete products of the asserted masses. In particular each row group has mass $2b$ because it is the entire neighborhood of any neighboring column site. Let $n$ be the common group count.

### Dimensions after removing common directions

Write $N_i$ for the matrix on the $i$th paired product and $t_i>0$ for its rank. Let
$$
 K_R=\{z^{\mathsf T} L:z^{\mathsf T}N=0\}
     =\{z^{\mathsf T} M:z^{\mathsf T}N=0\}.
$$
For coefficients $z$ on any at most $h$ row groups,
$$
 z^{\mathsf T}L\in K_R\quad\Longleftrightarrow\quad z^{\mathsf T}N=0 .
$$
For the forward implication subtract a representation in $K_R$ using coefficients $z_0$ killing $N$. Then $z^{\mathsf T}N=-(z-z_0)^{\mathsf T}M$ is supported on at most $h$ column groups and must vanish. The reverse implication is immediate.

Consequently the sum in the quotient over any at most $h$ groups has dimension exactly the sum of the $t_i$ there, since their discrepancy blocks have disjoint column supports. There are at least $h$ groups by the spanning-family argument. Any $h$ distinct groups, with one site chosen from each, give $h$ strict increases already in the quotient since sites in a group have the same original span. They therefore span all rows in the original matrix by height. A nonzero functional annihilating $h-1$ groups exists by strict increase. It gives a column combination of support at most $2b(n-h+1)$, so $n\ge2h$.

All sums of $h$ of the $t_i$ are now equal to $k-\dim K_R$. Since $n>h$, all $t_i$ have one common value $t$, giving $k-\dim K_R=ht$. By symmetry $k-\dim K_C=ht$ for $K_C=L(\ker N)=M(\ker N)$. The proof works for both quotients of both matrices.

### Why there cannot be more groups

For matrices of equal rank $k$ with difference $N$ there is a useful general inequality
$$
 \operatorname{rank}N+\dim K_R+\dim K_C\le2k .
$$
Indeed the block matrix
$$
 \begin{pmatrix}N&M\\ M&-M\end{pmatrix}
$$
has rank $2k$ by adding the second block row to the first and then the second block column to the first. Its top block row has rank $\operatorname{rank}N+\dim K_R$ by projecting the row space of $[N\ M]$ to its first component. In the image of the full matrix the kernel of projection to the top component contains $(0,Mv)$ for every $v\in\ker N$. This proves the inequality.

Here $\operatorname{rank}N=nt$, so $nt\le2ht$. Thus $n=2h$ and all assertions follow. $\square$

## 2. Sharp correction by scarcity of fully allowed sites

An observation has a trusted rectangle omitting row and column mass at most $p,q$. On that rectangle each row has erroneous neighbor mass bounded by its given allowance, at most $a$, and each column by its allowance, at most $b$. Outside the rectangle errors are arbitrary. Assume positive rational site masses and bounds, allowing $p,q$ and individual allowances to vanish. Take $a,b>0$. Ideals have heights at most $h\ge1$ and minimum column and row supports at least
$$
 D=2p+2(h+1)b,\qquad E=2q+2(h+1)a .
$$
Suppose $D>3p$ or $E>3q$. Assume at least one explanation exists.

**Theorem 2.** A single matrix of the true rank agreeing simultaneously on all trusted rectangles can be constructed if either
$$
 |\{i: \text{row allowance at }i=a\}|<4hb
 \quad\text{or}\quad
 |\{j: \text{column allowance at }j=b\}|<4ha .
$$
Here bars denote mass. The output can be chosen intrinsically, equivariant under permutations and independent local basis changes. The guarantee is sharp at equality on both sides, even if all other allowances are zero.

**Proof.** Consider any patch, meaning a matrix on a rectangle missing mass at most $p,q$, satisfying the specified error bounds there, heights at most $h$, and minimum supports at least $D-p,E-q$. Every genuine restriction is such a patch because removing less than the minimum support on either side preserves both full factors.

Two patches restricted to their overlap retain full ranks and supports at least $d,e$ of Theorem 1. Each discrepancy degree is at most twice its allowance. For $h\ge2$, a difference requires exactly $4hb,4ha$ active mass with full allowances on both sides by Theorem 1. For $h=1$ the same required masses follow from the saturation argument before the grouping step. Every active site must be saturated and the minimum active masses are already $d=4b,e=4a$. Thus all patches agree on overlaps with full rank.

For effectivity enumerate the remaining row and column sets and allowed error masks. On one such rectangle with fixed mask there is at most one patch. To see how to recover it, choose at most $h$ row sites and take all columns not masked against any of them. In a true patch these columns preserve full column-site span because at most $ha<E-q$ mass was removed. Thus the ranks of the selected row families can be read on these columns. Maximize over such families to obtain the patch rank and a spanning family when a patch exists. Choose scalar pivot rows there by elimination. For any additional row site remove also its masked columns. The removed mass is at most $(h+1)a<E-q$. Determine all scalar coefficients in the same pivot rows on the remaining columns. These must be the true coefficients. This recovers a full column factor. For each column solve against that factor on unmasked rows, where at most $b<D-p$ mass was lost. Verify the resulting patch, rejecting on any failure. A rank-zero proposal is checked directly. Heights and supports can be checked by finite enumeration of site subsets and span increases. Thus all patches can be found without searching arbitrary field elements.

For positive rank write each patch as a product of full column rank factors. Align each to a reference patch on the full-rank overlap, which determines the change of coordinates uniquely. For any two aligned patches the transition between them is identity, since their common sites with the reference miss at most $3p,3q$ and on one side the reference factor there still spans. Use the factors sitewise on the unions of the patch domains, with zero outside. This gives the unique rank-preserving product there agreeing with every patch, independently of choices. Rank zero gives the zero product. Since the patch family and the gluing are intrinsic, the equivariance follows.

For sharpness let $P$ be the rational orthogonal projection onto the column space of a $2h$ by $h$ Vandermonde matrix at distinct rational arguments. Use $P$ and $P-I$ on a common rectangle of $2h$ paired groups, copying rows and columns on groups of masses $2b,2a$ respectively. Each product has rank $h$ and any $h$ distinct groups span on either side. For the complementary space this follows because a vector orthogonal to the Vandermonde columns vanishing on $h$ coordinates vanishes everywhere by invertibility on the remaining $h$. Give exactly the common groups the full allowances.

Append two private row sets each of mass $p$ and two private column sets each of mass $q$, giving them zero allowances. Use singleton groups no larger than the corresponding common group masses. Extend the two factorizations independently by vectors avoiding the finitely many proper spans that would violate independence of any $h$ groups. Thus the minimum supports are $D,E$ because at most $h-1$ groups can be annihilated and the original groups are largest. Give each explanation its own private sets together with the common rectangle. On that rectangle the disagreement consists of the diagonal group products. Split each group into equal halves with identical coordinates. Take the first product on matched halves of the differing products and the second on opposite halves. Each common row sees error mass $a$ and each common column $b$ in both explanations. Copy the unique required values wherever only one explanation applies, using arbitrary values outside both. There is no simultaneous correction on the common rectangle. $\square$

The construction of Theorem 2 is finite and makes no polynomial-time claim. Theorem 1 concerns actual matrix discrepancies, including the structure of the common-direction quotient, independently of the search for patches.
