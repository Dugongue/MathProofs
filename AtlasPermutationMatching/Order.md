# Finding a prefix order and testing the limits jointly

The extension in [Exchange](Exchange.md) allows **any** chord order.
We give a polynomial-time construction within a factor three of the
minimum number of blocks in that test, even allowing the cycle to be
cut at any point. Then we exhibit a single family on which all three
parameter bounds grow linearly.

## A canonical order

Fix a scan cut. Between consecutive endpoints in the linear order,
let $a_i(p)$ be the coefficient of chord bit $x_i$ in the scan state
after $p$ endpoints. Thus $a_i$ is zero off its interval and is a
constant sign on the interval, positive if the row comes first.
The interval length is at least three since chords avoid boundary
edges. For an order split into $b$ blocks, let $J$ consist of pairs
adjacent **within** a block. Substituting differences of prefixes,
the precise condition from Exchange is

$$
 \sum_{\{i,j\}\in J}|a_i(p)-a_j(p)|\le2\quad(1\le p\le2N).
$$

Each internal prefix has coefficient equal to the difference of its
two adjacent bit coefficients. Boundary prefixes are fixed by totals.

Write $f_i,l_i$ for first and last endpoint positions. Join $i,j$ in
a graph $H$ when both $|f_i-f_j|=2$ and $|l_i-l_j|=2$. Each vertex
has at most one neighbour on either side in first-endpoint order,
so the components are paths, allowing singletons. **Use one block per
path, in path order.** This always passes. The two signs on an edge
of $H$ are equal. Its contribution at a scan gap is bounded by the
number of its first-endpoint and last-endpoint pairs straddling that
gap. In the entire linear order only two pairs at distance two can
straddle a gap, and each is used at most once.

For the converse, sum the condition over $p$. The cost of any pair
of opposite signs or disjoint intervals is the sum of interval
lengths, at least six. Otherwise it is
$|f_i-f_j|+|l_i-l_j|$, a sum of two positive even integers. Hence
every pair costs at least four, and every pair outside $H$ at least
six. If $e$ pairs of $J$ lie outside $H$, then

$$
 4(N-b)+2e\le4N,\qquad e\le2b .
$$

Thus $H$ has at least $N-b-e$ edges and at most $3b$ components.
Trying all cuts and using the best such construction gives a polynomial
algorithm with this guarantee over **all** orders, partitions and cuts.
Reversing the traversal changes neither the test nor the set of
possible component counts. The mixed integer algorithm of Exchange
now applies with at most three times the optimal number of integer
variables, with no supplied order. This comparison concerns the
unconstrained choice of order for the exact total question.

## A simultaneous obstruction

Use the cubic brace in [Algebra](Algebra.md), with odd $m\ge3$,
$N=3m+2$ and word

$$
 U\,V\,T_1\cdots T_m\,U\,V\,T_m\cdots T_1 .
$$

Use red target $r=m+2$, so the blue volume is $2m$. Within each
triple the first two letters are adjacent in both copies, and appear
with opposite parities in their two copies. Their two boundary edges
give a directed two-cycle after red contraction. Choose all $m$ of
these disjoint two-cycles and keep the other chords red. This proves
feasibility.

* **Length bound.** With the red base, every feasible length
  certificate in [Blocks](Blocks.md) charges at least $m$ on this
  very matching. With a blue minimum-red base the blue edges give
  one zero component because they form one alternating cycle. Every
  red edge becomes a positive loop. Now the certificate must charge
  at least $m+2$. The corresponding unoptimized gaps are two and
  one, respectively.
* **Determinant bound.** Algebra proves rank at least $m-1$ at the
  displayed cut. Under a change of cut, keep the switch bits on their
  physical endpoints. The interior indicator for chord $j$ at other
  endpoints is complemented exactly if its two ends change order.
  Write $w_j$ for this change bit and $z_j$ for the sum of its two
  switches modulo two. The crossing matrix is unchanged. The switched
  matrix changes by $zw^T+wz^T$ with diagonal unchanged, so the rank
  remains at least $m-3$ for every cut. Reversing the linear word
  keeps interior indicators unchanged.
* **Prefix bound.** In the displayed word, two private letters in
  different triples $i,j$ have nested intervals. The sum of absolute
  endpoint differences equals $6|i-j|$, since their offsets occur in
  both copies. Moving the cut complements either interval indicator
  or leaves it unchanged on the circular gaps. Their unsigned
  symmetric difference therefore has size either $6|i-j|$ or
  $2N-6|i-j|$, both at least six. They cannot be joined in $H$.
  Within one triple, consecutive letters have unsigned difference
  two or $2N-2$, excluding an edge of $H$ as well, since such an
  edge has unsigned difference four. This leaves at most one edge
  per triple and at most four more edges incident with $U,V$.
  Hence $H$ has at least $2m-2$ components at every cut and every
  passing partition has at least $(2m-2)/3$ blocks.

The ordinary scan remembering open chords also encounters all $N$
open at the midpoint of the displayed word. Even after a rotation,
a scan of half the circle opens both special letters, but may open
fewer private letters. The three lower bounds above already hold
independently of that scan. They concern the parameters of these
algorithms only. This family has a direct solution as shown above.
