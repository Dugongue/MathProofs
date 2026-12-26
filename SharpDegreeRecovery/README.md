# Sharp equivariant recovery under mixed bounded-degree errors

Let a symmetric bilinear form $A$ be given on the direct sum of arbitrary finite-dimensional site spaces over any field. An explanation is a symmetric form $L$ of rank at most $r\ge1$ and at most $p$ wholly corrupted sites such that on the remaining sites each row has at most $d$ off-diagonal block errors. Diagonal blocks can always be wrong.

**Theorem.** With output rank at most $r+k$ for any integer $k\ge0$, the optimal worst-case principal deletion loss under site permutations and independent local basis changes is
$$
 \Theta\left(r(d+1)+p+\frac{rp}{k+1}\right).
$$
The deterministic upper bound takes $f(r,p,d)N^{O(1)}$ exact field operations, equality tests and discrete bit operations, for explicit input size $N$. One equivariant output agrees with each possible ideal after at most the stated number of site deletions, which can depend on the explanation. The lower bound permits arbitrary editing and is already scalar.

Thus the rank penalty for equivariance at exact rank falls on the **whole-site** budget. Even when $k=0$, ordinary bounded-degree errors cost only order $r(d+1)$. This extends the [diagonal tradeoff](../DiagonalRankFrontier/README.md). The degree restriction is on the unknown graph, without a supplied error mask. The result does not assert the same bound for bounded degeneracy.

The proof uses an equivariant rough estimate to isolate a bounded set of sites. Inside it, topology guarantees clean interpolation from a dense system of block rows. A second application of the same spanning principle makes the final rank correction depend on $p$ alone.

## 1. Clean spanning rectangles

Use the principal weights for block rows from [Section 1 of polynomial-loss recovery](../PolynomialLossEquivariantRecovery/README.md). If their span has dimension $s$, the weights sum to $s$ and the weight of any subset is at most its row rank. A maximum weight bound $\lambda$ is equivalent to the full set minimizing row rank minus $\lambda$ times cardinality. Trimming to the largest minimizer costs at most $s/\lambda$ sites and gives that weight bound. A linear image preserves the bound since rank deficits can only decrease. Thus trimming the coefficient rows of a symmetric factorization and then restricting the pairing to the retained span and quotienting by its radical also gives this bound for the new form. Equivalently one may use the ordinary block rows of the symmetric matrix, since right multiplication from full coefficient coordinates into the complete rows is injective.

**Lemma.** Suppose the maximum weight is at most $1/(8(b+1))$. Given a graph of maximum degree $b$ on the sites, and at most $2(b+1)$ forbidden sites, one can find two disjoint spanning sets avoiding all forbidden sites with no graph edge between the sets. This is an existence statement.

*Proof.* We give the topological argument to clarify its use for unbounded blocks. It is an instance of the matroid and complex intersection method of [Aharoni and Berger](https://citeseerx.ist.psu.edu/document?doi=0c6556c96ec732791b13e3e1ee1c3752f4dcd49a&repid=rep1&type=pdf). For a simplicial complex write $\eta\ge t$ if reduced homology over the binary field vanishes in all integer dimensions at most $t-2$, using augmented chains. The complex with only the empty face has $\eta=0$.

Here are the needed facts.

1. If every union of $j$ vertex colors induces a complex with $\eta\ge j$, there is a face using every color. Indeed map the augmented chains of the simplex on the colors to the complex, preserving augmentation and sending each face to a chain on just its colors. Construct inductively by filling the already mapped boundary using the vanishing condition. Composing with the color projection gives the identity by induction, since the top chain on each simplex with its specified boundary is unique. Thus the full simplex occurs in the projection.
2. Join adds lower bounds for $\eta$ by the shifted tensor product of augmented chains over a field. The independence complex of a rank-$a$ matroid has $\eta\ge a$ by deletion and contraction at a nonloop. A coloop gives a cone, and otherwise deletion keeps the rank and the link has rank $a-1$, so adjoining the cone on the link preserves the required vanishing by the reduced exact sequence. The rank-zero case starts the induction.
3. The independence complex of a graph on $l$ vertices of maximum degree at most $D\ge1$ has $\eta\ge l/(2D)$. For an edge $uv$, deleting just the edge gives a larger complex. Its relative chains modulo the original consist of faces containing $u,v$, hence are augmented chains shifted by two on the independence complex outside the two closed neighborhoods. At most $2D$ vertices are removed. Induct on edge and vertex counts and use the pair exact sequence, starting with the edgeless case. Replacing any vertices by nonempty independent clusters of identical neighbors preserves homotopy type. Collapse each cluster to a representative, since each face together with its image is still independent and the straight-line homotopy stays in the complex.

Make two copies of all scalar rows, the two summands of a direct sum matroid $M$. Each scalar row in each copy is a separate color. We want to choose a spanning set under conflicts between opposite copies at equal or adjacent sites, forbidding the specified sites altogether. Use the independence complex of this conflict graph on allowed colors, joined to the independence complex of the dual matroid $M^*$ on a second version of **all** colors. A face covering all colors gives the desired spanning set on the graph side, since the complement is independent in the dual.

To verify the color condition let $X$ be any set of colors and let $l$ count distinct allowed site-copy pairs represented there. The graph on these pairs has maximum degree at most $D=b+1$, with the scalar choices just independent clusters. Write
$$ a=\operatorname{rank} M-\operatorname{rank}_M(\overline X), $$
where the first term denotes total rank. By the weight inequalities, $a\le(l+4D)/(8D)$, since a site-copy whose rows are entirely outside $X$ retains its full contribution. For $l<4D$ this gives $a=0$, and otherwise $a\le l/(2D)$. Thus the graph side has $\eta\ge a$. The restricted dual has rank $|X|-a$ by matroid duality. The join meets the condition of fact 1. This proves the lemma. $\square$

In particular, on a symmetric form with the stated weight bound, two such spanning sets give a disjoint clean rectangle attaining the full rank, since its coefficient rows span on both sides. With $i,j$ and all their neighbors forbidden we can moreover read the $ij$ block by interpolation through that rectangle.

## 2. A bounded set containing the difficult part

Let $D_0=d+1$ and $z=p+rD_0$. First use [equivariant recovery by continuous weights](../IntrinsicBlockRecovery/README.md) to get a symmetric matrix $P$ of rank at most $r$ agreeing with the hidden ideal off a set of at most $B=f_0(r,p,d)$ sites. We only need a computable parameter bound, for example seven times the last scale there. Form the graph of off-diagonal disagreements of $A$ with $P$.

Enumerate all inclusion-minimal deletions of at most $B+p$ sites leaving maximum degree at most $d$. At a violation branch on a center and $d+1$ of its neighbors, checking minimality at success. Every minimal deletion appears since any extension must meet the current star. There is a solution by the guarantee on $P$. Their union $C$ is intrinsic, has parameter-bounded size and leaves maximum degree at most $d$. Put $H=I\setminus C$, with $I$ the original sites.

For **every** choice of at most $p$ rows of sites to omit in $C$, enumerate all inclusion-minimal deletions of at most $p+d|C|$ column sites in $H$ making the remaining rectangle of $A[C,H]$ have rank at most $r$. Branch on the column sites of a nonsingular minor of order $r+1$, rejecting over-budget branches. Let $J$ be the union of all column deletions found across all choices. This is intrinsic and parameter-bounded. For the true corrupted rows in $C$ a solution exists by deleting corrupted columns and the remaining erroneous neighbors. Consequently $A[C,H\setminus J]$ has rank at most $r$ after ignoring corrupted rows.

Write $D=C\cup J$, $W=H\setminus J$. On pairs not both in $D$, use $A$ across $C,W$ and use $P$ on all remaining pairs, reflecting consistently. These prescriptions have at most $d$ off-diagonal disagreements per site with the observation, since all uses of $P$ are inside $H$.

They agree with each ideal after $O(z)$ site deletions. For clarity, a rank-$t$ block matrix with at most $a$ nonzero blocks in each column site has at most $ta$ nonzero row sites. Take a basis of scalar columns and count the union of their supports. On uncorrupted $H$, the difference $P-L$ has rank at most $2r$ and at most $2d+1$ nonzero blocks per column site. Across uncorrupted $C,W$ the difference $A-L$ has rank at most $2r$ and at most $d$ nonzero blocks per column site. Discard the indicated row sites and all corruptions for this comparison only.

## 3. Voting on the bounded set

On $D$ enumerate the following distinct pairs $(S,Q)$, where $S\subseteq D$ omits at most
$$ u=p+8rD_0 $$
sites and $Q$ is a symmetric form on $S$ of rank at most $r$. Require maximum row weight at most $1/(8D_0)$ and at most $d$ off-diagonal disagreements with the observation per site on $S$. There is at least one such pair by ignoring corrupted sites of $D$ and trimming the ideal there at $1/(8D_0)$.

The indicated family is **finite even over infinite fields** and can be listed in parameter time times a polynomial. Try all $S$ and all graphs of degree at most $d$ on $S$ as exact disagreement graphs. For each putative rank $s\le r$ and each ordered target pair $i,j$, including $i=j$, try all disjoint subsets $U,V$ of $S$ avoiding both targets and their graph neighbors, with no graph edge between $U$ and $V$.

Require $A[U,V]$ to have rank $s$. The lemma ensures success for a true candidate with its exact graph. On any successful choice take scalar pivot lists $U',V'$ of a nonsingular $s$-minor there and fill
$$
 Q_{ij}=A[i,V'](A[U',V'])^{-1}A[U',j].
$$
Indeed all used blocks must be correct for a candidate and the pivot attains its rank. At rank zero use zero. Check the whole prediction including the exact graph, failing if no required rectangle exists. This gives every valid pair, with no coordinate dependence after verification.

Use the uniform distribution on the distinct pairs. Remove sites of $D$ absent with probability at least $1/8$, at cost at most $8u$. For the other pairs of sites in $D$, take a block value if supported by strictly more than half the total probability, an absent endpoint causing abstention. Otherwise use the observed block. Call the resulting global matrix $M$, keeping the prescriptions outside $D$ from Section 2.

The graph of off-diagonal differences of $M$ with $A$ has maximum degree at most $3d$. Indeed at most $2d$ within-set neighbors can have disagreement supported by a strict majority by summing probabilities, and the outside prescriptions cost at most $d$.

Fix an explanation. Each $(S,Q)$ agrees with its ideal restriction apart from at most $p+2r(2d+1)$ sites, by discarding corruptions and applying the scalar-column count to the difference. Remove for analysis the sites bad inside $S$ with probability at least $1/8$, costing at most eight times this budget. Among the remaining retained sites each pair is present and good with probability greater than $1/2$ by summing the four marginal failure probabilities. The majority is therefore correct. With Section 2 this proves that $M$ agrees with $L$ after at most $O(z)$ further deletions.

## 4. Rank repair charged only to whole corruptions

Let $I'$ denote the remaining labels. Minimize
$$
 \operatorname{rank} M[X,Y]+(r/z)(|I'\setminus X|+|I'\setminus Y|).
$$
As in [the diagonal argument](../DiagonalRankFrontier/README.md), this is submodular in $X$ and the complement of $Y$. Indeed adding the missing row coordinate units to the columns of $Y$ gives their span dimension equal to this rank plus a modular term, and one can complement both variables. Take the largest minimizer in the indicated order. Agreement shows the optimum is $O(r)$, so restricting to $X\cap Y$ costs $O(z)$ sites and leaves rank $O(r)$. This step prevents large individual wrong blocks from inflating the rank.

Set $\lambda=1/(16(4d+1))$. Trim the remaining principal form to the largest row minimizer at $\lambda$. This costs $O(rD_0)$ sites. On the new square the weights are at most $\lambda$. We claim **a further deletion of at most $2p$ suffices to reach rank $r$ or less**.

In the analysis remove the remaining $p'\le p$ corruptions and trim the surviving rows to the largest minimizer at $2\lambda$, still using all columns of the square before these removals. If this drops $l$ more sites, the rank deficit from the original square is at least $2\lambda l$ by comparison with the untrimmed survivors. It is at most $\lambda(p'+l)$ by the original base inequalities. Hence $l\le p'$. Restricting columns preserves the new weight bound. On these sites the off-diagonal disagreements with $L$ have degree at most $4d$. Apply Section 1 at $b=4d$ with no forbidden sites. The surviving rank is attained on a disjoint clean rectangle and is therefore at most $r$, proving the claim.

Use [rank-loss rounding](../RobustTensorWidth/README.md). List the inclusion-minimal deletions of at most $2p$ sites reaching rank at most $r$, by branching on the row and column sites of any offending $(r+1)$-minor. Delete every label in a fraction at least $(k+1)/(2(r+k+1))$ of the resulting nonempty family. This costs at most $4p(r+k+1)/(k+1)$ sites. A surviving minor of order $r+k+1$ would lose in expectation fewer than $k+1$ of its scalar rows and columns under a uniformly chosen listed deletion, counting multiplicities. Each deletion must remove at least that many if the minor is nonsingular.

Return the surviving restriction with touching blocks at discarded sites zeroed. All operations on sets and votes are intrinsic. All branch depths and bounded-set sizes depend only on $r,p,d$, and linear algebra and submodular minimization use polynomial work with absolute exponent. This proves the upper bound.

## 5. Lower bounds

On the zero observation compare the zero ideal with $r$ disjoint all-ones squares of size $d+1$, zero elsewhere. Both are valid, and the union of two exceptional sets must cover their $r(d+1)$ diagonal differences. This gives $\Omega(r(d+1))$. The [diagonal examples](../DiagonalRankFrontier/README.md) already give $\Omega(p+rp/(k+1))$ with no off-diagonal errors except at corrupted sites. For the rank-dependent term those observations consist of $r+k+1$ interchangeable classes of size $\lfloor p/(k+1)\rfloor$ with ones within classes. Agreement on both a within-class and an across-class pair forces the entire equivariant prediction to equal the observation, exceeding the rank allowance. Combining the bounds finishes the proof. $\square$
