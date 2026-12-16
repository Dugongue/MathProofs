# Counting optimal scalar policies in a two-controller problem

Consider the Witsenhausen information pattern with independent scalar variables $X,Z$. The first controller chooses any real $u(X)$, the second observes $Y=X+u(X)+Z$ and estimates $V=X+u(X)$. Minimize
$$
\mathbb E[u(X)^2+(V-g(Y))^2]
$$
over measurable real policies, identified up to almost-sure equality under their induced laws.

**Theorem.** From a Boolean formula $f$ one can construct a uniform finite integer source, noise uniform on a union of disjoint intervals of length two with integer endpoints, the exact optimal cost and one optimal policy pair. The number of optimal pairs is exactly $1+\#\mathrm{SAT}(f)$. The coordinates have polynomial magnitude. Every optimum estimates the intermediate state perfectly and every optimal first action belongs to $\{-2,-1,0,1,2\}$ despite unrestricted real actions. This is a non-Gaussian family.

## An exact-one system with a default

Introduce a selector and accept either the all-zero input with selector zero or a satisfying input with selector one. Compile to AND and negation, treating negations as literal signs. Enforce $z=x\land y$ with exact-one clauses $(z,\neg x,p),(z,\neg y,q),(p,q,r)$ on fresh auxiliaries. The first two give $p=x-z,q=y-z$ in integers and the third forces their sum at most one. This uniquely implements the gate. Force output $o$ by $(o,\neg o,\neg o)$, counting occurrences separately. Constants can be pinned similarly. Thus the system has exactly the claimed number of assignments, with a known one.

## Encoding by distances

Use a pair of labelled sites for each bit, one site per literal, and a triple of sites for each clause, one per position. Write $u_i$ for the displacement of site $i$. All tests have the form $|u_i-u_j-c|\ge 2$.

Put $c=0$ between every two sites in each group. At minimum squared displacement the displacements in each pair are $-1,1$, and in each triple are $-2,0,2$, in some order. Indeed centering minimizes cost at fixed gaps, and the centered sum of squares is the sum of squared pair distances divided by group size. At gaps at least two the respective minimal costs are 2 and 8, with equality only as stated. Call a literal true at displacement $-1$.

Add these tests, oriented in the order specified.

1. Around each cyclically ordered clause triple, forbid difference $+2$ by taking $c=2$ on each successive ordered pair, including last to first. Exactly the three rotations of $(-2,0,2)$ remain. The position at $-2$ determines the rotation.
2. Compare each clause site to the site for its literal with $c=-3$. This forbids exactly a selected position at $-2$ with a false literal at $1$.
3. For each pair of positions with literals $a,b$ in one clause, compare the site for $a$ to that for $\neg b$ with $c=-2$. This forbids precisely two true literals. If they are the same site, the two literals are complementary, so omit this automatic test.

On the minimizing grids every allowed difference is at least two from its forbidden value. The surviving grids are in bijection with exact-one assignments. Write $N$ for the number of sites and $B$ for twice the number of pairs plus eight times the number of triples. The grid cost before division by $N$ is $B$.

## Implementing tests by independent noise

Let there be $P$ tests and $M=2P$ noise intervals. Set $R=100MN(B+1)$ and give sites $i=1,\ldots,N$ source values $x_i=R(4N^2 i+i^2)$.

All ordered nonzero differences are distinct. Division by $4N^2$ after removing the factor $R$, with rounding to the nearest integer, recovers $i-j$, and the remaining difference of squares recovers $i+j$. Distinct values differ by at least $R$. Let $D=\max_i x_i$. For test number $h$ on $i,j,c$, place intervals of radius one at the two centres

$$
 10h(D+R)-x_i,\qquad 10h(D+R)-x_j+c.
$$

They are pairwise disjoint. Take $X$ uniform on the sites and $Z$ independently uniform on the union. All numbers have polynomial size even in unary.

For any policy with cost at most $B/N$, each $|u_i|\le\sqrt B$. In observation space, distinct test numbers cannot overlap, nor can translates of one interval from distinct sites. Between the two intervals of a single test, an overlap requires $x_a-x_b=x_i-x_j$ for the transmitting sites $a,b$, since $R>2\sqrt B+5$. Thus only the intended pair can overlap. Its overlap length is $\delta_h=(2-|u_i-u_j-c|)_+$. This verifies that every satisfying grid has cost $B/N$ with the decoder returning the unique intermediate state almost surely.

On this overlap the two observations have equal density contributions $1/(2MN)$. Their intermediate states differ by at least $R-2\sqrt B$. Completing the square shows that the second cost multiplied by $N$ is at least $\delta_h(R-2\sqrt B)^2/(4M)$ for this test alone.

## Ruling out better real policies

Let $\delta$ be the largest deficit among the within-group zero-centred tests. All consecutive gaps are at least $2-\delta$. By the squared-distance identity the first cost multiplied by $N$ is at least $B(1-\delta/2)^2\ge B-B\delta$.

If $\delta>0$, the overlap penalty for a maximizing test exceeds $B\delta$. This contradicts the budget. Thus $\delta=0$ and every group attains its centered minimizing grid. Every other test must also have zero deficit, and the decoder is unique almost surely. This proves the formula, including the absence of extra continuously parametrized minimizers.

On the constructed family one can guess just the finite displacement vector and check the tests and budget. This gives a total #P extension on encoded constructions, and counting optimal pairs there is #P-complete under metric reductions. Counting the pairs other than the supplied one is parsimoniously #P-hard. Deciding uniqueness is coNP-hard even though the optimum value and one attaining pair are supplied.
