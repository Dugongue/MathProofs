# Low degrees in the graded Foulkes problem and multiplicity thresholds for clique unions

Let $X_{k,l}$ be the set of partitions of $[n]$ into $k$ blocks of size $l$, where $n=kl$. Regard each point as the zero-one vector whose pair coordinates $x_{ij}$ indicate membership in a common block. These are the adjacency vectors of all relabelings of the disjoint union $kK_l$ of equal cliques. All representations and polynomial spaces below are over $\mathbb C$.

Write $R$ for the polynomial ring in the unordered pair variables, $V_d(k,l)$ for the image on $X_{k,l}$ of the polynomials of degree at most $d$, and $J(k,l)$ for the ideal of highest homogeneous parts of the vanishing ideal. In particular, for a homogeneous polynomial $p$ of degree $d$,
$$
p\in J(k,l)_d\quad\Longleftrightarrow\quad
p|_{X_{k,l}}\in V_{d-1}(k,l).
\tag{1}
$$
Here $V_{-1}=0$. Indeed the kernels on the right in successive homogeneous degrees form a homogeneous ideal, whose nonzero homogeneous elements are exactly the leading forms of vanishing polynomials. The degree $d$ quotient is $V_d/V_{d-1}$.

## Results

**Theorem 1.** Let $a>b\ge 2$ and $n=ab$. The ideal inclusion in [Zhu, Conjecture 3.2](https://arxiv.org/pdf/2602.12623#page=7),
$$
J(a,b)_d\subseteq J(b,a)_d,
\tag{2}
$$
holds in each of the following ranges.

- It holds in every degree on every isotypic component of shape $\lambda$ satisfying $n-\lambda_1\le a$.
- It holds on the entire homogeneous piece whenever at least one of
$$
d\le b-1,\qquad 2d\le a,\qquad
4d<(b+1)(a-d+1)
$$
holds.

There is equality in (2) through degree $b-2$, and through degree $b-1$ if $a\ge 2b-2$. On the shapes in the first assertion the ideal inclusion gives a graded module surjection and, after forgetting degrees, the usual Foulkes multiplicity inequality on those shapes. The proof is for the ideal inclusion itself. It does not resolve the conjecture in all degrees. Zhu proves the full $b=2$ case in Theorem 3.4. For background on stability of the ungraded multiplicities see [Bowman and Paget](https://kar.kent.ac.uk/102689/7/1-s2.0-S0021869323004738-main.pdf).

**Theorem 2.** Fix different ordered factorizations $n=kl=k'l'$ with all four factors at least two. Put $m=\min(k,l,k',l')$. Compare the two clique unions by multiplicities in the filtered evaluation images $V_d$. The first degree in which a multiplicity differs belongs to $\{m-1,m\}$. It is exactly $m$ if every one of these two graphs with exactly $m$ cliques has clique size at least $2m-2$. This condition includes the case when neither graph has exactly $m$ cliques.

For the support filtration, where a monomial is allowed if its variables together use at most $s$ distinct vertex labels, the first differing multiplicity occurs at
$$
s=\begin{cases}
m+1 & \text{if the two minima }\min(k,l),\min(k',l')\text{ differ},\\
m+2 & \text{if the factorizations are interchanged}.
\end{cases}
$$

This quantifies the example after [Grochow and Urisman, Proposition 6.10](https://arxiv.org/pdf/2606.26244v2#page=35). In particular the pair $mK_{m+1},(m+1)K_m$ needs degree at least $m-1=(1-o(1))\sqrt n$ despite having different edge counts. Both are characterized by their symmetries since their automorphism groups are transitive on edges and on distinct nonedges. The first degree here concerns multiplicities of the entire image through that degree. Comparing multiplicities in the filtered kernels gives the same first difference since the ambient space is common. Ordered adjacency variables, diagonal variables and Boolean reduction also give the same images on these simple graphs.

## 1. Marking vertices

Fix a set $U$ of $r$ labels, and let $H$ be the full symmetric group on its complement, fixing $U$ pointwise. The restriction of a partition to $U$ can be any partition $Q$ of $U$ with at most $k$ blocks, all of size at most $l$. These conditions suffice by filling each existing block to size $l$ and creating the remaining blocks from the unmarked vertices. Two extensions of the same restriction are related by $H$.

For a partition $P$ of $U$, write
$$
c(P)=r-\#\{\text{blocks of }P\},\qquad
z_P(Q)=\mathbf 1_{\{P\text{ refines }Q\}}.
$$
The function $z_P$ is represented by a monomial of degree $c(P)$ using the edges of a tree in each block. Conversely any monomial using only marked labels represents the function for its partition into connected components, with cost $c(P)$ at most its degree.

**Averaging lemma.** As a representation of $S_U$, the space $V_d(k,l)^H$ is the span of $z_P$ for $c(P)\le d$ on the feasible restrictions $Q$. Moreover the average over $H$ of any degree $d$ monomial can be written
$$
\sum_{c(P)=d} \gamma_P z_P+\sum_{c(P)<d}\gamma'_P z_P
\tag{3}
$$
where the first coefficients can be chosen independently of the ordered factorization of $n$.

To prove this, hold all marked labels fixed. For a monomial using $t$ unmarked labels, the average is a sum over injections of these labels into the complement of $U$, divided by $(n-r)_t$, the falling factorial. Impose the required distinctness and avoidance of marked labels by inclusion-exclusion on equalities. In each resulting quotient the remaining free labels can be assigned arbitrarily from $[n]$. Contradictory identifications of marked labels contribute zero, as do loops. Merge repeated edges.

In a connected component with $h\ge1$ marked labels and $j$ free labels, the sum over free choices is a scalar times the indicator that the marked labels are in one block. Indeed all assigned vertices must lie in that block, and the scalar counts assignments to a fixed $l$-element block with unequal endpoints on edges. It is independent of the particular marked labels since their images are distinct. This component uses at least $h+j-1$ original edges and costs only $h-1$ in the resulting $z_P$. A component with no marked label contributes just a scalar, and has at least one edge since only labels occurring in variables are used, apart from the fixed marked set. Therefore any surviving term with even one free label has cost strictly less than $d$. Terms of cost $d$ have no remaining free labels, so their coefficients depend only on the identifications and the averaging denominator. This proves (3). Averaging polynomial preimages of fixed functions gives the asserted spanning statement.

The same reasoning applies to the support filtration, since the final nonsingleton blocks use no more labels than the original monomial. In particular at support bound $s\ge r$ the fixed image is the full function space on feasible restrictions. Indeed the $z_P$ for feasible $P$ alone give an invertible triangular evaluation matrix there, ordered by refinement.

We recall how these local statements test entire representations. Every irreducible constituent of the homogeneous degree $d$ polynomial space has shape $\lambda$ with $n-\lambda_1\le2d$. Indeed each monomial orbit span is a quotient of the permutation representation on injections of its used labels. By [Young’s rule](https://arxiv.org/pdf/math/0609258#page=9) the irreducibles having a nonzero $H$-fixed vector are precisely those with $n-\lambda_1\le r$ (apply the rule to the pointwise stabilizer of $r$ labels). This also gives the analogous bound $s$ for the support filtration.

Consequently, to prove an inclusion of invariant subspaces on all shapes with $n-\lambda_1\le r$, it suffices to check inclusion of their $H$-fixed parts. Otherwise the image of the first space in the quotient by the second has such a constituent, yielding a nonzero fixed vector which lifts by averaging. For comparing multiplicities it also suffices to know the $S_U$-modules of fixed vectors for all $r$ through the relevant bound. For each $\lambda$ take $r=n-\lambda_1$ and then invariants under the Young subgroup inside $S_U$ of block sizes $\lambda_2,\lambda_3,\ldots$. This gives dimensions fixed by the Young subgroups of $S_n$. By Young’s rule they are unitriangular combinations of multiplicities in dominance order.

## 2. Independence for bounded partitions

On the restrictions with at most $k$ blocks of size at most $l$, discard the identically zero columns $z_P$ with a block larger than $l$. The remaining columns with $c(P)\le d$ are independent under any of the following conditions.

1. $r\le k$.
2. Every partition $Q$ with more than $k$ blocks, all of size at most $l$, can have its blocks grouped into at most $k-d$ collections, each containing at most $l$ elements of $U$ in total.

In the first case all row partitions with the size bound are available and the evaluation matrix on the full set of such partitions is triangular with diagonal one.

For the second case suppose a combination $f$ of the columns vanishes on all feasible restrictions. Regard the same expression as a function on all partitions with the size bound. We show by induction on the number $s$ of blocks that it vanishes there as well. For $s>k$ group the blocks of $Q$ as stipulated into $p\le k-d$ nonempty collections. Coarsen $Q$ by merging blocks only within each collection. Every proper such coarsening keeps the size bound and has fewer blocks, so gives zero.

On this interval the function is thus $f(Q)$ times the indicator of its bottom element $Q$. Each column $z_P$ restricts either to zero or to a column of the same kind for a partition of the $s$ blocks, with cost at most $d$. To see this, take a forest representing $P$ and identify vertices according to $Q$. Edges crossing between collections make the column zero, and loops here impose no further equality. The remaining edges enforce a partition of cost at most the number of edges in the forest.

The bottom indicator on this product of partition lattices has a nonzero coefficient on the column for the top element, of cost $s-p>d$. In fact on one collection of $j$ blocks the coefficient is $(-1)^{j-1}(j-1)!$. This follows by expanding the bottom indicator as a sum over permutations weighted by their signs, imposing equality along every cycle. At a partition the sum is the product of the sign sums on the parts, which vanishes unless all are singletons. The top coefficient counts signed single cycles. The coefficients multiply over collections and the column basis is triangular. Thus $f(Q)=0$. Induction proves the claim, followed by the same triangular argument as in the first case.

Here are three useful instances for $r\le2d$.

- If $k\ge d+1$ and $l\ge 2d$, one collection suffices.
- If $k\ge d+2$ and $l\ge d+1$, at most two collections suffice. In fact a partition with $s>k$ parts has total weight $r<2s$. Its positive part sizes in increasing order have all subset sums from zero to $r$. Otherwise at some position $i$ the size exceeds the preceding sum plus one, hence is at least $i+1$. The total excess above one per part is then at least $i(s-i+1)\ge s$, impossible. The subset-sum assertion follows inductively by adjoining each size to the preceding interval of sums. If $r>l$, choose a collection of weight exactly $l$, leaving weight at most $l$.
- If $4d<(l+1)(k-d+1)$, a minimum grouping has $p\le k-d$ collections provided $k>d$. Indeed for $p\ge2$ any pair of collections has combined weight at least $l+1$. Summing over pairs gives $p(l+1)\le2r\le4d$, as claimed. In the application $k=a>b=l$, the strict inequality itself forces $k>d$.

## 3. Transfer of leading forms

Suppose the independence statement of §2 holds for $(k,l)=(a,b)$ on $r$ marked labels. For a homogeneous $H$-fixed polynomial $p$ of degree $d$, compute (3) linearly from its monomials, since averaging gives back $p$. If $p\in J(a,b)_d$, its evaluation has a representative of degree at most $d-1$, which we may average as well. Comparing with (3) and using independence, every $\gamma_P$ at cost $d$ with all blocks of size at most $b$ is zero.

The remaining top columns each have a block of size greater than $b$. On $X_{b,a}$ such a column belongs to $V_{d-1}(b,a)$. Indeed, select $b+1$ vertices in the block and represent $P$ by a forest in which those vertices induce a tree. They cannot all be in distinct blocks of the target. Expand the indicator that they are all distinct in block membership by the signed permutation identity of §2. It vanishes, and the coefficient of the one-block partition is $(-1)^b b!\ne0$. Hence the indicator of membership in one block for these vertices has a representative of degree at most $b-1$. Multiplying by the remaining $d-b$ tree edges proves the claim.

The coefficients at cost $d$ in (3) are the same for $X_{b,a}$, so (1) now gives $p\in J(b,a)_d$. For $r=a$ this proves the first assertion of Theorem 1 in every degree by the fixed-space test. For $r=\min(n,2d)$ the three degree ranges in that theorem follow from §2, using $a\ge b+1$ in the first range.

For equality through $d\le b-2$, both parameter orders satisfy $k\ge d+2$, $l\ge d+1$. No column of cost at most $d$ can have a block larger than $d+1$, so the same argument works in both directions. When $d=b-1$ and $a\ge 2b-2$, the order $(b,a)$ instead uses the one-collection condition, and again neither loses a column by the size bound. This proves Theorem 1.

More generally, whenever the columns in §2 are independent, the fixed space of the degree $d$ graded quotient is the permutation representation of $S_U$ on the partitions $P$ with $c(P)=d$ and block sizes at most $l$. Indeed (3) identifies a basis of the filtered fixed space indexed by costs at most $d$ and the same basis in lower cost gives the preceding fixed space. Taking fixed vectors commutes with passing to the quotient by averaging. In these ranges this gives a graded character formula by the unitriangular inversion of §1.

### Explicit character in the range of independence

Here is a direct formula for part of [Zhu, Problem 4.1](https://arxiv.org/pdf/2602.12623#page=20). Suppose $n\ge2r$ and the independence statement holds at degree $d$ for every marked set of size at most $r$. Let $B_{j,d,l}$ be the permutation module of $S_j$ on partitions of $[j]$ into blocks of sizes **between two and $l$**, with exactly $j-d$ blocks. Include the empty partition for $j=d=0$. For every $\nu\vdash r$ the multiplicity of shape $(n-r,\nu)$ in $V_d/V_{d-1}$ equals
$$
\operatorname{mult}_{\nu}(B_{r,d,l}).
\tag{4}
$$
In particular this holds for $X_{a,b}$ for all $r\le a$ in every degree when $b\ge2$. It also holds for the degree ranges of Theorem 1 on $X_{a,b}$ when $r\le\min(2d,n/2)$.

We prove (4) by induction on $r$. For a partition $\gamma$ of $r$, further take fixed vectors for the Young subgroup of type $\gamma$ on the marked labels. In the permutation basis above, the resulting dimension counts orbits. Classify these orbits by the numbers $\beta_i\le\gamma_i$ of nonsingleton labels in each color, meaning those labels belonging to blocks of size at least two. For $j=\sum_i\beta_i$, the count for this choice is
$$
\dim B_{j,d,l}^{Y_\beta}
=\sum_{\tau\vdash j} K_{\tau,\beta}\operatorname{mult}_{\tau}(B_{j,d,l}),
$$
since after choosing the nonsingleton labels the others have a unique partition into singleton blocks. Here $Y_\beta$ permutes within color classes and the Kostka notation allows a composition as weight, ignoring zero parts.

Alternatively apply Young’s rule in $S_n$ with weight $(n-r,\gamma)$. A constituent $(n-j,\tau)$ contributes per copy
$$
K_{(n-j,\tau),(n-r,\gamma)}
=\sum_{\substack{\beta\le\gamma\\ \sum_i\beta_i=j}} K_{\tau,\beta}
$$
where the inequality is componentwise. Indeed all $n-r$ ones in a semistandard tableau fill the left part of the first row. The remaining boxes of that row are strictly to the right of all boxes of $\tau$ since $n-r\ge r$. After filling $\tau$ with the chosen weight, the upper row is forced. Equating the two expressions for the dimension, terms with $j<r$ cancel by induction. The remaining Kostka matrix in size $r$ is unitriangular, proving (4), including the base case with the empty partition.

## 4. First differing multiplicities

For the two ordered factorizations of Theorem 2, in every degree $d\le m-2$ the two-collection condition applies to both graphs. No column of cost at most $d$ exceeds the size bound. Thus §1 gives identical fixed-space representations on all $r\le\min(n,2d)$ and hence identical filtered multiplicities. The same argument at $d=m-1$ applies whenever the number of cliques is at least $m+1$. For a graph with exactly $m$ cliques it applies using the one-collection condition if the clique size is at least $2m-2$. This proves the degree lower bounds.

At support bound at most $m$, all restrictions on at most that many marked labels are feasible for both graphs. Their fixed-space representations in the support filtration therefore agree. If the minima differ, marking $r=m+1$ labels gives all partitions for one graph and omits at least one for the other. At support $m+1$ the fixed spaces are full function spaces on these restrictions. They have distinct dimensions and hence some multiplicities differ. This also occurs by ordinary degree $m$, since all partitions on $m+1$ labels have cost at most $m$ and their columns span.

It remains to compare interchanged factors, say $(m,h)$ and $(h,m)$ with $h>m$. At $r=m+1$ the first graph omits only the discrete partition, the second only the one-block partition. Both omitted points are fixed by all of $S_U$, so the two full function spaces are isomorphic as $S_U$-modules. Together with the smaller restrictions this proves equality of multiplicities at support $m+1$.

Now take $r=m+2\le n$. The first graph excludes the discrete partition and the $\binom r2$ partitions consisting of a pair and the remaining singletons, from the bound on the number of blocks. The second graph excludes the one-block partition and the $r$ partitions with one singleton and one block of size $m+1$, from the bound on block sizes. If $h=m+1$, the first also excludes the one-block partition and the second also excludes the discrete partition. These are all exclusions. The counts differ since $\binom r2>r$ for $r\ge4$. This proves the support claim.

Finally the columns of cost at most $m$ on these $r$ labels omit only the one-block column. For the second graph that column is identically zero. For the first graph the discrete partition is impossible, so its identically zero indicator expresses the one-block column in terms of the others by the same signed permutation formula. Thus the fixed dimensions already differ at ordinary degree $m$, completing Theorem 2.