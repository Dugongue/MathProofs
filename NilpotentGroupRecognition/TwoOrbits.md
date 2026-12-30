# Two orbits per color, including unequal sizes

We separate the group-theoretic step from its algorithmic consequence. Orbit sizes within a color need not be equal. All groups act on a finite vertex-colored simple graph $X$, with $K=\operatorname{Aut}(X)$. One may use any graph-invariant color refinement.

## The normalizer theorem

Let $1\ne H\le K$ be a group of odd prime power order, with prime $p$. Assume either

* $H$ is abelian and $N_K(H)=H$, or
* $N_K(Z(J(H)))=H$ with the convention in [the Hall test](Hall.md).

Suppose there are at most two $H$-orbits per color. Impose the following additional condition **only when $p+1$ is a power of two**.

For each two-orbit color with sizes $a,pa$ record a point stabilizer in $H$ on the smaller orbit. Require these recorded subgroups to be normal in $H$ and totally ordered by inclusion. For each color with two equally large orbits, require every recorded subgroup to be contained in both orbit point stabilizers. Normality makes this independent of the point choices. In particular, for a cyclic group the comparability is automatic, while containment for equal pairs is still a separate test.

**Theorem 1.** Under these hypotheses $K=H$.

**Proof.** As in [the normal complement argument](Hall.md#extracting-a-normal-complement), $H$ is Sylow in $K$, $N_K(H)=H$ and $K=N\rtimes H$ for a normal subgroup $N$ of order prime to $p$. If $N\ne1$, the Belyaev–Hartley argument there gives a nonzero elementary abelian subgroup $R\le N$ normal in $K$, of characteristic $q\ne p$.

On a $K$-orbit consisting of one $H$-orbit, $N$ acts trivially. In fact the $N$-orbits have size prime to $p$ dividing a power of $p$. On a $K$-orbit consisting of two equally large $H$-orbits the $N$-orbits have size two, since $p$ is odd and the number of blocks is the $p$-part of the degree of this action.

Call a $K$-orbit active if $R$ acts nontrivially on it. On an active orbit formed from two unequal $H$-orbits the sizes are $a$ and $ap^j$ with $j>0$. There are $a$ blocks of $N$, each containing one point of the smaller orbit and $p^j$ points of the larger. In a block $B$ the setwise stabilizer $D_B=H_{\{B\}}$ is the stabilizer of its unique smaller-orbit point $x_B$. It is transitive on the remaining points. Indeed a member of $H$ between two of them preserves the block. The orbit $Rx_B$ is nontrivial by normality and activity. It is preserved by $D_B$, so must be all of $B$. Consequently

$$
                       |B|=1+p^j=q^e .
$$

The left side is even, so $q=2$. We have $j=1$. For even $j>0$ an odd square is one modulo eight, giving a number greater than two congruent to two modulo eight. For odd $j>1$ the factor $(p^j+1)/(p+1)$ is odd and greater than one. Both contradict the equality.

If no unequal pair is active, all active $R$-orbits have size two. The [line translation argument](Hall.md#translating-the-fibres) gives a nonidentity element of order two centralizing $H$, impossible. Thus an unequal pair is active, $p+1=2^e$, and all unequal active pairs have ratio $p$.

Choose an active unequal pair with minimal recorded subgroup $D$, and one of its blocks $B$. By the extra condition $D$ fixes every active block setwise. For active equal pairs the stabilizer of a block equals the stabilizer of either point in it since each constituent orbit meets it once. For active unequal pairs the statement follows from the chain and normality. Each active block $C$ is one $R$-orbit, a torsor for $V_C=R/L_C$ where $L_C$ is the action kernel. Give it origin at the smaller-orbit point in the unequal case and at either point in the equal case. The group $D$ fixes these origins and acts linearly on each $V_C$.

The $D$-module $V_B$ is irreducible since $D$ is transitive on its nonzero vectors. Every other $V_C$ has dimension at most $\dim V_B$. If $L_C\ne L_B$, the image of $L_C$ in $V_B$ is a nonzero invariant subspace. Indeed containment in $L_B$ would force equality by the dimensions. Thus this image is full and the joint action of $R$ gives all pairs of translations on $B,C$. The same independence holds between any block with kernel $L_B$ and any block outside that class. A vertex fixed by $R$ places no constraint.

On the class of blocks with kernel $L_B$, identify all coordinates using $R/L_B$ and the chosen origins. The translations act diagonally. So does $D$, by its conjugation action on this common quotient. Together they are transitive on ordered pairs of distinct coordinates, and also on equal pairs. Thus between any two blocks of the class adjacency depends only on equality of coordinates. The same holds inside each block. Adjacencies to points outside the class are constant as the coordinate varies, by the independence above. Colors are constant on each block.

It follows that the entire symmetric group on $p+1$ coordinates acting diagonally on this class and fixing the rest lies in $K$. Its image in $K/N$ is trivial, since transpositions generate it and the quotient has odd order. But then $p$ divides $|N|$, a contradiction. This proves the theorem.

## A total recognition theorem with no normalizer oracle

Fix a positive integer $c$. Consider graphs whose full group is a nontrivial abelian $p$-group for some odd prime $p$. Require the orbit and extra stabilizer conditions of Theorem 1 on this full group. On each individual vertex orbit require the induced abelian group to have at most $c$ generators. There is no bound on the number of colors, exponent, or total number of group generators.

**Theorem 2.** This language is in UP. Every graph with a nonnilpotent full group has zero accepting words.

Guess the [canonical table](Recognition.md) of $H$, verify the group and orbit conditions and form a group of allowed permutations as follows. For each color try both orbit matchings when there are two orbits, respecting sizes. A transitive abelian action modulo its kernel is regular. On each orbit list every bijection conjugating that regular action onto the matched one by specifying an image of one point and images of at most $c$ generators. Obtain generators, or reject excessive rank, by enumerating tuples in the induced regular group of order at most $n$. Check homomorphism and bijectivity by propagation. These choices give a polynomial list per color. The product of the local groups contains $N_K(H)$, even if some local conjugacies are mutually inconsistent.

Impose all graph rectangles successively, retaining the subgroup after each. Each rectangle sees only the local groups at its two endpoints. Enumerate that joint image, retaining its kernel and lifts of its successful elements by Schreier generators and membership reduction. The cost is polynomial by the local list bound. Demand that the final group be precisely $H$. Then $N_K(H)=H$, so Theorem 1 gives fullness. At the true table the intersection equals $H$ automatically. No other choice contributes to ambiguity.

The generator condition may be replaced by the [projective budget of the graded test](Graded.md) on each orbit, applying that algorithm to the proposed action against itself. Its root factorials are bounded by two. This includes regular orbit groups with unbounded numbers of distinct cyclic orders, each occurring once. For the nonabelian clause one may instead certify $Z(J(H))$ by [the elementary subgroup rule](Jordan.md) and use the stated normalizer tests on that subgroup.

In particular the odd-prime abelian result for at most two orbits **in total** needs no additional stabilizer test, since there is at most one pair and all subgroups are normal. Choosing colors for this conclusion must respect the full graph group. Arbitrarily naming the unknown orbits would invalidate soundness.
