# Verifying hidden orbits from a bound on their sizes

The orbit partition itself can serve as a witness. For instance, suppose that some specified integer $m$ satisfies
$$
                 m\le |O|<2m
$$
for every orbit of the source automorphism group, apart from a constant number of exceptional orbits of size less than $m$. If all orbit sizes are at most a fixed power of $\log(n+2)$, we obtain the full source group unambiguously in polynomial time. The names, sizes and locations of the exceptional orbits may all be unknown. We also get quasipolynomial ambiguity with polylogarithmically many exceptions, and a version with a preliminary tuple of distinguished vertices that gives polynomial ambiguity.

These are promise results. In particular the lower bound on orbit sizes is substantive. The proof does not yield FewP for unrestricted graph isomorphism, abbreviated GI. It permits arbitrarily many orbits and has no bound on the order of the full group beyond what follows from the hypotheses.

## 1. The verifier

Use explicit graphs with vertex colors or, more generally, the complete ordered pair tables of [the sublinear verifier](../IsomorphismAndArithmeticTests/Graphs.md). All vertices have a fixed input order. A deterministic polynomial-time rule may first select an ordered tuple $P$ of distinct source vertices, possibly empty. Write
$$
 G=\operatorname{Aut}(X),\qquad L=G_{(P)},\qquad
 h=[G:L],\qquad \mathcal O=\operatorname{Orb}(L).
$$
Here $L$ fixes every entry of $P$, and $\mathcal O$ is its partition into point orbits. We measure $n$ by the number of vertices. All logarithms are binary. Assume $n\ge 2$, since the other cases are direct.

Fix a polynomial-time computable integer bound $w\ge 1$ with $\exp((\log(w+2))^C)$ polynomial in $n$ for a sufficiently large absolute constant $C$. This includes all fixed powers of $\log(n+2)$. Let $\mathcal A$ be any polynomial-time predicate on partitions into cells of size at most $w$, using the source and the tuple. Assume that $\mathcal O$ itself has this size bound and passes $\mathcal A$.

Guess a partition $\Pi$ with these checks. Encode it once by the least vertex in the cell of each vertex, with fixed width and all syntax checked. Compute the subgroup
$$
 K_\Pi=\{g\in L : gD=D\text{ for all }D\in\Pi\}.
$$
In this computation color every cell with its own name and give each pin its own extra color. Require that $\operatorname{Orb}(K_\Pi)=\Pi$.

The group computation is deterministic polynomial time by [Babai, Corollary 1.1.4](https://arxiv.org/pdf/1512.03547#page=5). For pair tables one can add a vertex per ordered pair, colored by both endpoint cell names and the pair entry. Separate vertex types for the two incidences encode their order with the same bound $w^2$ on color sizes. For example, join each pair vertex to two new incidence vertices of distinct types, each adjacent to its corresponding endpoint. Include the endpoint cell names on both incidence vertices. This introduces no extra choice of extension. The same time bound holds with any fixed constant multiple of $w$ in place of $w$. To recover generators from decisions try each next point image on the self-comparison with an identity prefix pinned, and extend every successful trial greedily by further decision queries. Each group element factors through the resulting representatives by successive cancellation of its images. No step increases a color size.

For comparison with $Y$, guess an isomorphism $f$ in a unique fixed format and require it to be lexicographically first in $fK_\Pi$. The verification uses only the computed group. Choose the least possible next image in the relevant point orbit, then pass to the corresponding representative and stabilizer, using [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). There is no requirement that $f$ fix the pins. They constrain the subgroup used to reduce ambiguity.

**Proposition 1.** On positives the exact number of accepting paths is
$$
 h\sum_{\Pi}[L:K_\Pi],
$$
over the partitions passing all source tests. On negatives it is zero. Every surviving partition refines $\mathcal O$, which survives with $K_{\mathcal O}=L$.

Indeed $K_\Pi\le L$ and we checked its orbits. Any element of $L$ preserves each of its orbits setwise. Finally the isomorphisms on a positive input form one coset of $G$, partitioned into cosets of $K_\Pi$. The formula continues to hold with extra deterministic source tests, provided the true partition passes to retain completeness.

## 2. Recovering the whole stabilizer

The coarsening step below adapts the [earlier bounded-merge argument, Theorems 6–8](../FewWitnessesAndSmallSupports/Queries.md), used there to separate smart-query scores. Here admissibility or local generation can force the full group. Sections 3 and 4 bound the number of accepting comparisons directly when uniqueness is unavailable.

For an integer constant $c\ge 2$, enumerate every coarsening of $\Pi$ formed by selecting at most $c$ cells and repartitioning just these cells into unions. For every such coarsening $\Pi'$ compute $K_{\Pi'}$. Reject $\Pi$ if any new group is strictly larger. There are $n^{O(c)}$ trials for fixed $c$, all with cell size at most $cw$. This test disregards $\mathcal A$ on the coarsenings. The true partition always passes, since all the groups lie inside $L$.

Write $r_O$ for the number of cells of $\Pi$ in the true orbit $O$, and put
$$
 e(\Pi)=|\Pi|-|\mathcal O|=\sum_{O\in\mathcal O}(r_O-1).
$$

**Theorem 2.** Suppose every refinement $\Pi$ satisfying the size bound and $\mathcal A$ has $e(\Pi)\le b$ for a fixed constant $b\ge0$. Then $L$ is computable by a polynomial-time transducer with exactly one accepting path on the promise. The comparison verifier has exactly $h$ accepting paths on positives. In particular it gives UP if $P$ is empty and FewP if $h$ is polynomial.

In fact at most $2b$ cells participate in splits because $r_O\le 2(r_O-1)$ for $r_O\ge 2$. With $c=\max(2,2b)$ one of the coarsenings is $\mathcal O$. If $\Pi$ properly refines $\mathcal O$ and has passed the orbit test then $K_\Pi<L$, so it fails the coarsening test. The unique surviving partition computes $L$ with no further guesses. This proves all assertions.

Two choices of $\mathcal A$ are useful.

* If the source provides an integer $U$ with $|\mathcal O|\le U\le|\mathcal O|+b$, require $|\Pi|\le U$.
* Assign nonnegative rational weights of polynomial bit length to vertices by a deterministic polynomial-time rule. Write $\mu$ for the additive weight. Suppose every true orbit has weight less than $2$, and at most $b$ have weight less than $1$. Require both conditions on the candidate cells. Each true orbit contains at most one cell of weight at least $1$. Thus $\sum_O(r_O-1)$ is at most the number of candidate cells of weight less than $1$. The weights need not be invariant under $L$. Constant weight $1/m$ gives the size window in the introduction.

If the actual number of true orbits of weight less than $1$ is $a$, the latter bound improves to $b-a$, since each such orbit has no cell of weight at least $1$.

### Local generation

A different sufficient condition gives the same conclusion with no bound on total excess. Suppose for some fixed integers $s,t$ that

1. every true orbit contains at most $s$ cells in each allowed refinement, and
2. $L$ is generated by elements each moving points in at most $t$ true orbits.

Use $c=\max(2,st)$. If $K_\Pi<L$, some such generator lies outside it. Merging the cells within each of the orbits touched by this generator uses at most $st$ cells, and the resulting group contains both $K_\Pi$ and the generator. The coarsening test rejects. Neither the list of generators nor the assignment of cells to true orbits is input. For instance if the true orbit weights all belong to $[1,s+1)$, one can require each cell to have weight in that interval. Condition 1 follows. With weight $1$ this version allows fixed points and other orbits of size at most $s$.

The case of bounded $s,t$ and unit weights alone could also be treated by enumerating permutations of bounded support. With weight $1/m$, orbits can have size up to $(s+1)m-1$ for growing $m$. Related algorithms for finding automorphisms moving few **vertices** include [Arvind, Köbler, Kuhnert and Torán](https://doi.org/10.4230/LIPIcs.STACS.2017.7).

## 3. More than constantly many splits

Now allow $b=b(n)$ in the excess bound, with no enumeration of coarsenings required. For a true orbit $O$ let $a_O$ be the order of the permutation group induced there by $L$. The verifier need not know it.

**Theorem 3.** Put
$$
 M_O=\min\left\{(b+1)^{2|O|},\ 
 a_O^{\,1+\lfloor\log a_O\rfloor}\right\}.
$$
For an isomorphic pair the number of accepting paths is bounded by
$$
 h \sum_{\substack{S\subseteq\mathcal O\\ |S|\le b}}\ \prod_{O\in S} M_O .
$$
In particular, if $b$ and $\log h$ are polylogarithmic, the ambiguity is quasipolynomial whenever for each orbit either its size or $\log a_O$ is polylogarithmic, with uniform powers.

**Proof.** Fix the set $S$ of split orbits. For $O\in S$, at most $b+1$ cells occur, so their possible partitions number at most $(b+1)^{|O|}$ by labeling them in order of least member. Another bound is $a_O^{\lfloor\log a_O\rfloor}$. Indeed the partition there is the orbit partition of the projection of $K_\Pi$ onto $O$. Every subgroup of the local permutation group has a generating list of length at most $\lfloor\log a_O\rfloor$ by strict subgroup growth, and we can pad such lists with identities.

For a fixed partition, the index $[L:K_\Pi]$ counts images of its individually named cells under $L$. Outside $S$ nothing changes. On $O\in S$ there are at most $(b+1)^{|O|}$ assignments of cell names and also at most $a_O$ images. Multiplying the partition and image estimates, separately choosing either pair of bounds on each orbit, gives the result even when the local projections are coupled. Finally $|S|\le b$, so there are at most $(n+1)^b$ choices of $S$. $\square$

## 4. Using computed subgroups on both sides

A further reduction replaces the vertex count in Theorem 3 by counts of orbits of available subgroups. They need not be normal or chosen by an isomorphism-invariant rule.

Compute by deterministic polynomial-time procedures a subgroup $B_X\le L$ on the source, and, given the proposed image tuple $Q=f(P)$, a subgroup $B_{Y,Q}\le \operatorname{Aut}(Y)_{(Q)}$ on the target. For example, one may apply the deterministic stabilizer construction of [the sublinear verifier](../IsomorphismAndArithmeticTests/Graphs.md) to each pinned structure. Require each cell of $\Pi$ to be a union of $B_X$-orbits and each cell of $f\Pi$ to be a union of $B_{Y,Q}$-orbits. Check these requirements on the proposed lexicographic representative itself.

For a realized pin tuple $Q$, each true orbit $O$ has a well-defined image $O_Q$ independent of the isomorphism realizing $Q$, since two such maps differ on the right by an element of $L$. It is an orbit of $\operatorname{Aut}(Y)_{(Q)}$ by conjugation. Thus the true partition still contributes one word for each of the $h$ realized pin tuples.

**Theorem 4.** In the sum of Theorem 3 one may sum separately over the $h$ tuples $Q$, dropping the factor $h$ and replacing the first term of the minimum for $O$ by
$$
 (b+1)^{u_O+v_{O,Q}},
$$
where $u_O$ counts $B_X$-orbits inside $O$ and $v_{O,Q}$ counts $B_{Y,Q}$-orbits inside $O_Q$.

Indeed on $O$ assign cell names to the $u_O$ source orbits. On $O_Q$ assign the same names to the $v_{O,Q}$ target orbits. For fixed $Q$, fixed $\Pi$ and fixed images of its individually named cells, any two maps differ on the right by an element of $K_\Pi$. Only one can be lexicographically first. The local order bounds of Theorem 3 continue to apply by fixing any isomorphism realizing $Q$ to identify the two sides.

**Corollary 5 (overlap of the two orbit partitions).** Suppose every true orbit has size at most $w$. No numerical estimate of the true orbit count need be given to the verifier. Take $\mathcal A$ identically true and use the two subgroup tests. For each realized pin tuple $Q$ write
$$
 m_{O,Q}=\min(u_O,v_{O,Q}),\qquad T_Q=\{O : m_{O,Q}\ge 2\}.
$$
The number of accepting words on positives is at most
$$
 \sum_Q\prod_{O\in T_Q} m_{O,Q}^{u_O+v_{O,Q}}.
$$
Indeed a cell partition and its transported image use the same number of cells in $O$ and $O_Q$. This number cannot exceed $m_{O,Q}$. Thus outside $T_Q$ there is no choice at all. Inside $T_Q$ assign labels from $1$ to $m_{O,Q}$ on the two sides as in Theorem 4, allowing unused labels. This already counts the unsplit choice. In particular when $P$ is empty and $T_Q$ is empty, the verifier is unambiguous, even if each available subgroup separately splits many true orbits.

Put
$$
 d_X=|\operatorname{Orb}(B_X)|-|\mathcal O|,\qquad
 d_{Y,Q}=|\operatorname{Orb}(B_{Y,Q})|-|\mathcal O|.
$$
If $d_X,d_{Y,Q}\le d$ for all realized $Q$, the displayed count is at most
$$
 h(d+1)^{4d}.
$$
Indeed $u_O\le d+1$, and $\sum_{O\in T_Q}u_O\le 2\sum_{O\in T_Q}(u_O-1)\le 2d$. The target bound is identical. In particular we obtain

* promise FewP for polynomial $h$ and $d=O(\log n/\log\log n)$,
* promise FewP even for $d=O(\log n)$ when $m_{O,Q}$ is bounded by a constant,
* quasipolynomial ambiguity for polylogarithmic $d$ and $\log h$.

These conclusions hold even when $w$ grows faster than every fixed power of the logarithm.


### Exceptions measured by vertices

In the weight condition of Section 2, suppose that at most $b$ **vertices** belong to true orbits of weight less than $1$, still with every orbit of weight less than $2$. Require the analogous vertex bound for guessed cells. No auxiliary groups are needed. The number of accepting paths is at most $h(n+1)^{3b}$ regardless of $w$ in its allowed range.

To see this, first list the at most $b$ vertices in light cells in input order and record for each its cell's least vertex. This takes at most $(n+1)^{2b}$ possibilities with padding. The rest of each true orbit is empty or forms a single cell. For any fixed realized $Q$ the images of these listed vertices determine the images of all cells, since the true orbit images $O_Q$ are fixed. This costs at most $(n+1)^b$ more choices. As in Theorem 4 only one comparison survives per choice.

## 5. Pinning and scope

The factor $h$ has the exact product formula
$$
 h=\prod_{i=1}^{|P|}|\operatorname{Aut}(X)_{(P_{<i})}P_i|.
$$
Consequently any of the unique stabilizer conclusions gives FewP when a specified sequence of $O(\log n)$ pins has bounded successive orbit sizes. The same conclusions give quasipolynomial ambiguity for any polylogarithmic number of pins. The size and weight conditions need only hold **after** pinning and apply to the source alone, except when using the extra target estimates of Section 4. If the pins themselves are too light in a weight test, give each weight $1$, since they are now singleton orbits.

There is a further closure for many pins. Suppose $L$ is obtained uniquely and $G$ has a generating set in which each generator moves at most a fixed number $k$ of the pins. Once $L$ is known this alone does not provide all extensions of partial maps. Under the small-orbit hypothesis one can instead use the following condition.


**Corollary 6.** Suppose $G$ has such a generating set. For every $D\subseteq P$ of size at most $k$, suppose the pinned group $G_{(P\setminus D)}$ satisfies one of the unique stabilizer criteria of Section 2 with uniform constants, using a polynomial-time rule for the checks given $X,D$. Then full group recovery is unambiguous and positive comparison is in promise UP, whatever $h$ is.

Run the unique group computation on every one of these polynomially many instances in deterministic order. Their concatenation has a single accepting path. Generate the group from the resulting lists. Every listed permutation lies in $G$, and each of the hypothesized generators belongs to one of these subgroups, so the result is $G$. The lexicographic comparison test with this group finishes the proof. This argument allows generators to move arbitrarily many unpinned vertices.

These results bound the ambiguity of a polynomial-time verifier. They do not bound deterministic search by the number of accepting paths. In particular a promise of small true orbits alone supplies neither the partition nor a tight bound on how many additional cells an incorrect partition can have. Knowledge of a source group also does not supply a certificate that a comparison is empty.


## 6. A connected auxiliary graph permits larger changes

The following extension of the local generation test uses the distance-two argument of [the earlier Theorem 8](../FewWitnessesAndSmallSupports/Queries.md). The improvements here use the degree of a quotient by actual subgroup orbits and two successive families of almost independent bits.

Suppose a deterministic polynomial-time rule supplies a connected simple graph $Z$ on the source vertices preserved by $L$, of maximum degree $\Delta$. It need not be preserved by comparisons. Let $k\ge 2$ be a polynomial-time computable integer with
$$
 k\log(2+\Delta)=O(\log n).
$$
Write $W=kw$ and require $\exp((\log(W+2))^C)$ to be polynomial in $n$ for the same sufficiently large constant as in Section 1.

**Theorem 7.** The conclusion of Theorem 2 holds if either of the following conditions holds.

1. Every allowed refinement has $2e(\Pi)\le k$.
2. Every true orbit contains at most $s$ cells in each allowed refinement, and $L$ is generated by permutations each moving points in at most $t$ true orbits, with $st\le k$.

In particular, under the weight conditions of Section 2 and with $\Delta$ polylogarithmic, one may allow $O(\log n/\log\log n)$ exceptional orbits for unique recovery of $L$. The choice $k=\lceil 2b\rceil+2$ works for a supplied bound $b$ in this range when $w$ is polylogarithmic.

### Separating a set from its neighbors

On a universe of at most $n$ items of a graph of maximum degree $D$, one can list in time $(2+D)^{O(k)}n^{O(1)}$ a family of subsets such that for every $S$ of size at most $k$ some member contains $S$ and avoids its external neighborhood. Here $k\le n$ may be assumed by decreasing it for this auxiliary statement.

We give details. For $M$ bits and error $\epsilon$, one can enumerate in time polynomial in $M/\epsilon$ a multiset of strings in which any prescription of $r$ distinct bits has frequency within $\epsilon$ of $2^{-r}$. Use the finite-field construction of [Alon, Goldreich, Håstad and Peralta](https://www.math.tau.ac.il/~nogaa/PDFS/aghp4.pdf). In a field of characteristic two and order $q$ the least power of two above $M/\epsilon$, take the sequence
$$
  \lambda(xy^i),\qquad 0\le i<M,
$$
for all $x,y$ in the field and a fixed nonzero binary linear functional $\lambda$. A field presentation can be found even by exhaustive search for an irreducible polynomial with trial division in time polynomial in $q$. Each nonempty parity is unbiased in $x$ except where $y$ is a root of a nonzero polynomial of degree below $M$. Its sign expectation thus has absolute value at most $\epsilon$. Expand the indicator of a bit prescription as a product of factors $(1\pm(-1)^{z_i})/2$ to obtain the stated additive bound.

Take $\ell=\lceil\log(8(D+1))\rceil$, $p=2^{-\ell}$. Give each item $\ell$ bits and mark it if they are all zero, with error parameter $\epsilon=p^{k+1}/4$. For a fixed $S$ of size $j\le k$, the frequency of marking all of $S$ is at least $p^j-\epsilon$. The conditional frequency of also marking any one external neighbor is at most
$$
 (p^{j+1}+\epsilon)/(p^j-\epsilon)\le 2p.
$$
Thus conditional on marking all of $S$ the expected number of marked external neighbors is at most $2pkD<k$. Some string marks all of $S$ and fewer than $k$ external neighbors.

For each marking try a second such family with one bit per item and error $2^{-2k-1}$. Keep exactly the marked items with second bit one. For the favorable marking some string keeps $S$ and discards every marked external neighbor, since fewer than $2k$ bits are prescribed. The Cartesian product has the claimed construction time. Both lists are enumerated deterministically.

### Proof of Theorem 7

For each partition passing the basic source tests let $K=K_\Pi$. The quotient $\Gamma$ of $Z$ on its $K$-orbits retains an edge between distinct cells if any edge joins them. Its degree is at most $\Delta$. Indeed for any cell $A$ and any adjacent cell $B$, transitivity on $A$ and invariance of $B$ give **each** point of $A$ a neighbor in $B$. Form the simple graph $J$ joining distinct cells at distance at most two in $\Gamma$. Its degree is at most $\Delta^2$.

For each subset on the separating list for $J$, merge into one cell each component of its induced graph of size at most $k$. Leave all other cells unchanged. Compute the group preserving the new cells, rejecting $\Pi$ if this enlarges $K$. Every cell after merging has size at most $W$. The list bound is polynomial by the hypothesis on $k,\Delta$.

Suppose $K<L$. In case 1 put $F=L$. In case 2 take a specified kind of generator $g$ outside $K$ and put $F=\langle K,g\rangle$. In both cases $K<F\le L$. Let $S$ consist of the $K$-orbits in those $F$-orbits containing more than one $K$-orbit. In case 1 we have $|S|\le 2e(\Pi)$. In case 2 all $K$-orbits outside the true orbits touched by $g$ are preserved by both $K$ and $g$, so $|S|\le st$. Thus $|S|\le k$.

All pieces of each split $F$-orbit belong to a single component of $J[S]$. If all $K$-orbits are in $S$, this follows from connectedness. Otherwise the quotient of $Z$ on $F$-orbits is connected, so take a shortest path from any split $F$-orbit to any unsplit one, with all intermediate orbits split. Every point in each path orbit except the last has a neighbor in the next, by transitivity of $F$ there. Hence the pieces of the penultimate orbit are joined in $J[S]$ through distance two in $\Gamma$ via the unsplit orbit. Working backward, each earlier piece is adjacent to a piece in the next orbit, proving the assertion.

Some listed subset contains $S$ and avoids its external neighbors. The components of $J[S]$ occur intact in that trial and all have size at most $k$. The merged cells are unions of $F$-orbits, including any additional merges outside $S$. Their preserving group thus contains $F$, and $K$ fails. Conversely $L$ can never be enlarged by this test. This proves unique recovery and the asserted comparison counts. $\square$
