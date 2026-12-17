# Tour universality at every long length in a single symmetric orientation

The same family accommodates the search bound, algebraic projections, linear extension complexity, local equations and an approximation gap. Only the labels and requested length change. The first theorem also allows an arbitrary base orientation, without transitivity.

## The cycle inside a blow-up

Let $B$ be an oriented graph containing a directed cycle of order $g\ge3$. Replace each vertex by $d$ independent points and each arc by all forward arcs between the corresponding classes. Write $P_L$ for the sum of arc monomials of all simple directed paths of length $L$, and $Q_L$ for the convex hull of their arc indicators.

**Theorem 1.** For every $g+1\le L\le gd-1$, put
$$
r=1+\left\lfloor (L-1)/g\right\rfloor.
$$
The complete directed tour polynomial of order $r$ is a projection of $P_L$ using only zero, one and distinct surviving variables. The directed tour polytope is integrally affinely isomorphic to a face of $Q_L$. More generally any prescribed subdigraph on those $r$ labels works, provided it has a tour for the face assertion. All surviving paths have the same two endpoints. The same reductions therefore work if just those endpoints are specified.

**Proof.** Number the cycle layers from zero through $g-1$. Put $r$ output terminals $O_i$ in layer zero and $r$ input terminals $I_i$ in layer one, $0\le i<r$. Retain $O_i\to I_j$ with variable $y_{ij}$ exactly for the allowed nonloop transitions. For each $1\le i<r$ make a private chain from $I_i$ through one point in each of layers $2,\ldots,g-1$ to $O_i$. Give chain arcs weight one. This uses $g(r-1)+2$ vertices. Put
$$
p=L-1-g(r-1)\in\{0,\ldots,g-1\}.
$$
Add a forced prefix of $p$ fresh vertices in layers $g-p,\ldots,g-1$ ending with an arc into $O_0$, with no prefix for $p=0$. If $p=g-1$ then $r<d$ by the bound on $L$, so the extra point in layer one is available. Every other layer has room by $r\le d$. Set all other arc weights to zero.

There are exactly $L+1$ designated vertices. Every surviving path must exhaust them. Its start is the beginning of the prefix or $O_0$ and its end is $I_0$. All internal links are forced by the unique permitted successor of each nonterminal chain vertex and by the endpoint constraint. The successive transitions read a tour rooted at zero. Every such tour gives a unique path. This proves the polynomial identity over every commutative semiring. Setting the sum of the killed arc coordinates to zero defines a face when feasible, and the remaining coordinates other than the tour entries are constant. This proves the integral affine assertion. $\square$

## Symmetry, girth and the length parameter

Take the base to be just the directed $g$-cycle. The host on $N=gd$ points is a Cayley digraph on $\mathbb Z/g\times\mathbb Z/d$ with steps $(1,j)$ for all $j$. It is regular of indegree and outdegree $d$, vertex transitive and arc transitive, since rotations and independent permutations within layers preserve it. It has directed girth exactly $g$ by reduction modulo $g$. A path of any feasible length is found by cycling through the layers and taking the next unused point of each.

For fixed $g$ and $g+1\le L\le gd-1$ we obtain
$$
2^{\Omega(L/g)}\le \operatorname{xc}(Q_L)
\le 2^{O(L)} N^{O(1)}
$$
as $L/g$ grows. The first inequality follows by projecting the directed tour face onto the undirected travelling salesman polytope and using [Rothvoß](https://arxiv.org/abs/1311.2369). It applies also to the fixed endpoints of Theorem 1.

Here is an existence proof of the upper bound for **any** directed host, using the color-coding idea of Alon, Yuster and Zwick. With $s=L+1$, give vertices independent uniform colors in $[s]$. The probability of distinct colors on a particular $s$-set is $s!/s^s\ge e^{-s}$ by integrating $\log x$ from 1 to $s$. With $\lceil e^s(1+s\log N)\rceil$ colorings, a union bound over at most $N^s$ sets leaves positive probability of covering them all. For each coloring use a layered acyclic network whose states are a used color set and the current vertex. Each step follows a host arc into a new color. Use a common source and sink across all colorings, entering at singleton states and leaving at full color sets. The unit flow polytope projects onto $Q_L$ by summing flow on copies of each arc. Flow decomposition proves containment in one direction and coverage proves the other. Restricting the initial and final choices gives the fixed-endpoint version.

Thus for fixed $g$ and $L$ at least a positive constant times $\log N$, the extension complexity is $2^{\Theta(L)}$. For **every** fixed $g$, both $L=2d$ and $L=2d+1$ give exponential complexity in $N$ for large $d$. These are the lengths studied by [Brukhman](https://arxiv.org/abs/2612.09406) and [Cheng and Folz](https://arxiv.org/abs/2612.21328). This example does not settle the latter authors' larger-girth conjecture.

The two length families are also VNP-complete under projections over every field. For hardness take $d$ linear in the desired tour order, padding a smaller tour by replacing the root by a directed chain of the requisite extra order, all internal links at weight one. Redirect incoming arcs to the first and outgoing arcs from the last. Each additional vertex is forced, preserving all weights. Apply Theorem 1 and the directed tour completeness theorem of Valiant. Membership uses the [position indicators](poly2.md) with $L+1$ rows, exactly one choice per row and at most one per column, enforced on Boolean inputs by $\prod_{i<j}(1-B_{iv}B_{jv})$ for column $v$.

## A positive-weight obstruction at every length

The [finite grid proof](positive.md) transfers to the layered host even when the path is shorter than a Hamilton path. Here are the necessary adjustments, since unused vertices can now enter a path. For $r\ge3$ use $r$ in place of the tour order, $R=1000r^2K^2$, $M=R$ and $\eta=N^{-12}/R$. Freeze all nondesignated arcs at $\eta$. An $L$-arc path using $b$ killed arcs may omit $t$ of the $L-r$ designated chain and prefix links. It has $r+t-b$ transitions, hence $t\le b$.

For each choice of the used vertices and omitted links, the retained links must be present or the choice is impossible. On the $L+1$ used vertices they leave $L+1-(L-r-t)=r+1+t$ blocks including singletons. Every run of outside vertices requires at least its size in killed arcs unless the entire path lies outside. If some designated vertex occurs, at most $b$ exchanges give at most $(b+1)N^{2b}$ choices. If none occurs, $b=L\ge4$ and $N^{b+1}\le N^{2b}$. Thus at most $N^{2b+2}$ choices always suffice. The number of orders of the blocks is at most $(r+1+t)!$. Requiring $r-j$ marked permutation edges reduces this to at most $(1+t+j)!$ by contraction, or zero if incompatible. These are exactly the two factorial counts used in the finite grid proof, multiplied by at most $N^{2b+2}$ for the vertex choice. The choice of $\eta$ keeps the original leakage bounds unchanged, since $N^{2b+2}N^{-12b}\le N^{-8b}$ for $b\ge1$. All remaining arguments apply verbatim. The size lower bound is
$$
\binom r{\lfloor r/3\rfloor}/(100r^3 K^2)
$$
on the three positive values $\{\eta,1,R\}$. In particular the two threshold lengths give exponential monotone size even for polynomial distortion at polynomial dynamic range, for fixed $g$.

## Packing many hard faces

For $r\ge2$ and $a\ge1$ with $ar\le d$, set $L=g(r-1)+1$. Partition $ar$ points in each layer into $a$ blocks of size $r$. Run the construction independently in the corresponding blocks. For ordered tuples of $a$ vertex-disjoint length-$L$ paths, using separate arc coordinates per tuple position, the joint incidence polytope has a face equal up to constant coordinates to the Cartesian product of $a$ directed tour polytopes. Indeed kill all arcs outside the designated construction separately in each position. The disjointness conditions are then automatic. The joint enumerator restricts to a product of independent tour polynomials. The same proof works for arc-disjoint tuples. This product statement uses no additivity conjecture about extension complexity.

## Joint geometric and algebraic realization

Fix $g$ and an integer $t\ge1$. On a sufficiently large layered host put the sparse equations of [the local recovery theorem](geo2.md) on distinct tails, padding with tautologies to a multiple of $g$. Choose $d$ large enough for $L=N-t\ge g+1$. For **every** length-$L$ path the tested ideal is the same after any base change. Among paths of exactly that length the tour face in Theorem 1 therefore consists of one copy of that same parameter scheme for each allowed tour. More precisely, the disjoint union of the path witness schemes indexed by the surviving paths is isomorphic over the base to the product of the prescribed scheme and the constant finite scheme of allowed tours. The isomorphism follows component by component from the identical ideals and the lift bijection. The zero weights select paths and impose no extra equations on the parameters.

The real gap theorem in that note also works for Hamilton paths of these layered hosts at fixed $g$. Pad its list of $m'$ tests with fewer than $g$ fresh unary tests to a multiple of $g$. A satisfying assignment extends and the cyclic traversal visits all vertices. If at least $\rho m'$ tests fail for every assignment, at most $N-\rho m'$ tails can be used. Repeating the original instance enough times before the bounded-occurrence reduction ensures $m'\ge g$ and $\rho m'\ge2$, giving a gap at least $\rho/4$ relative to $N-1$. This part uses the bounded-occurrence gap construction, with no need for a tour projection.
