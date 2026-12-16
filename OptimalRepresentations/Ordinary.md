# Counting shortest tensor decompositions over every field with the answer to rank supplied

Let $F$ be any fixed field. Count decompositions of an ordinary three-way tensor as unordered sets of rank-one **tensors**. Factor rescalings with product one do not change a summand. We give a polynomial-time metric reduction, with a single oracle value, from counting satisfying assignments to this count.

**Theorem.** The count is #P-complete on the following explicit family, uniformly for all fields of a given characteristic, in particular over the real and complex numbers. The oracle receives a simple graph and a nonnegative unary chain length specifying the tensor. Its first-mode slices (write $r$ for their number on the instance in question) are independent symmetric matrices of rank one with at most 36 nonzero entries each. Thus a shortest decomposition is visible in the input. All optimal decompositions form a finite set, with no additional solutions after field extension. Each is rational over the prime field. The tensors are concise and have border rank $r$ over the algebraic closure.

The hardness also holds for the number of shortest decompositions obtained by replacing **just one** matrix direction of the displayed basis, retaining the others and recomputing all first-mode coefficients. This second assertion holds at every fixed positive grouped tensor power. We distinguish retained directions from retained full summands.

## An explicit family

For a graph $G$ on $n$ vertices put $r=1+n+|E(G)|$. Write $x_C=(1,\mathbf 1_C)$ for a clique $C$, including the empty clique. The slices are $M_C=x_C x_C^t$ for $|C|\le2$. Their span $W$ consists exactly of symmetric matrices satisfying

$$
M_{ii}=M_{0i}\quad(i>0),\qquad M_{ij}=0\quad(i,j>0\text{ distinct and nonadjacent}).
$$

Indeed the free positions $00$, $0i$ and edges give the containment vector $b(C)=([A\subseteq C])_{|A|\le2}$ indexed by cliques. The displayed columns are unit triangular by inclusion. The other two flattenings have full rank since the empty and singleton vectors span. First-mode flattening gives the lower bound $r$ even in the closure by minors, and the slices give equality.

The rank-one lines of $W$ are exactly the $M_C$ for arbitrary cliques. Over any extension a symmetric rank-one matrix has the form $\lambda xx^t$ with $\lambda\ne0$. The diagonal equations exclude $x_0=0$. Normalize $x_0=1$ and obtain $x_i^2=x_i$, together with the nonedge constraints. This projective section is reduced. In the chart $M_{00}=1$ the two-by-two minors give the factorization by the first column over arbitrary commutative algebras, and the binary equations cut out a product of copies of the field before the nonedge constraints discard factors. There are no geometric points outside the chart.

Every length-$r$ decomposition supplies a basis of rank-one directions of $W$ by flattening, and every such basis gives one decomposition by unique expansion of the original slices. Thus the count is precisely the number of bases among the containment columns over $F$. This proves membership in #P by guessing sorted clique lists and testing the determinant. In characteristic zero one can test over the rationals with polynomial bit complexity by integer elimination. This argument does not assume that arbitrary complex decompositions have short descriptions.

## One changed direction

Let $c_j$ count bases omitting exactly $j$ of the displayed columns. Then $c_0=1$. For $k\ge3$ define

$$
w(k)=\binom{k}{2}+k[1-k\ne0\text{ in }F]+[\binom{k-1}{2}\ne0\text{ in }F].
$$

An extra clique of size $k$ has expansion coefficients one on its edges, $1-k$ on its vertices and $\binom{k-1}{2}$ on the empty set, by matching the free positions. It can replace exactly the columns with nonzero coefficients. Consequently

$$
c_1=\sum_{C\mid |C|\ge3} w(|C|).
$$

We first recover a satisfying assignment count from this integer. Make a graph with $m$ parts from a fan-in-two Boolean circuit evaluating the formula. Use one part per gate truth table, per input bit and for a test that the output is one. Vertices are locally satisfying assignments on the wires of that part. Join vertices in distinct parts exactly when they agree on common wires. A clique of size $m$ gives a consistent assignment and gate values are unique. Thus there are exactly $\#\mathrm{SAT}$ such cliques. Add three singleton parts adjacent to all other parts, updating $m$, so $m\ge3$. Write $N$ for the resulting number of vertices, taking elementary constant instances separately.

Replace each vertex by a clique of $t=10(N+1)^2$ twins, joining different clusters completely precisely on old edges. For each old clique of size $s$ the weight contribution from new cliques supported exactly on it is

$$
L_s=\sum_{k\ge3} w(k)[z^k]\big((1+z)^t-1\big)^s.
$$

These integers have polynomial bit length and are computable by polynomial multiplication. Write $D=2^t-1$. We have $L_m\ge D^m$, and all cliques with fewer than $m$ clusters contribute together at most $2^N(Nt+1)^2D^{m-1}<D^m$. The inequality follows from $N+2\log_2(Nt+1)<t-1$ for $N\ge1$. Thus $\lfloor c_1/L_m\rfloor$ is the desired number. This works in small characteristics since $w(k)$ always counts at least the edges.

## Recovering one change from the unrestricted count

Write $n$ for the vertex count of the graph after the twin replacement and keep $r$ for the number of displayed slices of this graph. We enlarge the tensor by attaching the following chain to each displayed point separately.

To attach one link at a binary point $x$ with first coordinate one, adjoin three coordinates $y_1,y_2,y_3$, padded by zero on all old points. Add the seven points $(x,y)$ with $y$ ranging over the nonzero binary triples. Here points stand for their symmetric outer products. Increase the slice space by their span. In projection to entries involving new coordinates there are six free coordinates, the three $y_j$ and their three pair products. Any six of the seven columns are independent in this projection. Indeed the three singletons and three pairs are triangular, and inclusion-exclusion gives the unique relation with all coefficients nonzero. In the full space it gives

$$
\sum_{y\ne0}(-1)^{|y|+1} M_{(x,y)}=M_{(x,0)}.
$$

The rank increases by six. Take the columns for singletons and pairs as additional displayed slices. Continue at the singleton $y=(1,0,0)$ of this link, always with new coordinates, for $h$ links in each chain.

There are no unintended rank-one points. Each diagonal still equals its first-row entry and all matrices are symmetric. Hence every rank-one line has a normalized binary representative. Its old part belongs to the old section, and every new coordinate $y_j$ satisfies $(u_i-x_i)y_j=0$ for every old coordinate $u_i$ of that representative, by the linear constraints on the mixed entries. Any nonzero new coordinate therefore forces the old point to be $x$. This proves the claim inductively, including reducedness by the same binary chart argument. First-mode independence persists, and the other modes stay concise since subtracting the old point from each new singleton gives its unit vector.

For sparsity, on each chain replace the first bit of link $i$ by that bit minus the first bit of link $i+1$, taking the final successor as zero. This triangular transformation acts by congruence on the slices. Along a chain the first bits at any point form an initial run of ones followed by zeros, and the remaining two bits can be nonzero only at the last used link. A point on a chain has at most three nonzero old coordinates including the leading one. Thus transformed points have at most six ones, with entries still binary in every characteristic. For the original graph points outside the chains only the displayed ones need satisfy the sparsity bound. All ranks and counts are invariant. A sorted list of old cliques and chain point labels, tested by elimination, still gives the #P certificate. On tensor input alone the ordered displayed coordinates and construction labels may also be specified and checked by regeneration.

For a chain of length $h$ rooted at a displayed point, include the root itself among the available columns. Let $a_h$ count selections that span all $6h$ fresh rows in projection and supply the root direction as well, independently in the full space. Let $b_h$ count selections forming a basis on the fresh rows alone. All interaction with the old space is along the root, since the old projection of every new column equals the root. Thus each basis of the enlarged space induces a basis of the original space by replacing each full chain by its root and each projection-only selection by nothing. Indeed each chain must cover its own fresh rows, and eliminating those rows leaves exactly the claimed old columns. Conversely every such combination works.

At length zero $a_0=b_0=1$. For the first link, treat the continuation at one of the seven new points as either supplying that point or omitting it after elimination. Covering the first six fresh rows requires six or seven of the seven. For exactly six there are six ways to omit a noncontinuing point if the continuation supplies its point, and one way otherwise. This gives the projection-only count when the root is omitted. To supply the root one may also take those same choices with the root included, or take all seven with the root omitted. Hence

$$
b_h=6a_{h-1}+b_{h-1},\qquad a_h=7a_{h-1}+b_{h-1}.
$$

In particular $\gcd(a_h,b_h)=1$ by subtraction, and $b_h\ge 7^h$ by induction. Choose $h=3n+5$, so $b_h>r2^n\ge c_1$. The number $Z$ of all shortest decompositions on this **one** enlarged instance satisfies

$$
Z=\sum_{j=0}^r c_j a_h^{r-j} b_h^j.
$$

Therefore $c_1$ is the least nonnegative residue modulo $b_h$ of

$$
\frac{Z-a_h^r}{b_h}\,(a_h^{r-1})^{-1},
$$

where inversion is modulo $b_h$. All dimensions and bit lengths are polynomial in the formula size, including the output count since a basis has polynomially many points with polynomial descriptions. This proves the theorem for all shortest decompositions.

## Grouped powers

For a fixed $p\ge1$ group tensor factors mode by mode in the $p$-fold tensor power of the original graph tensor. Its slice space is $W^{\otimes p}$ and the displayed basis is the ordered-product basis. The rank is $r^p$ by flattening. Its rank-one matrix lines are precisely products of the old rank-one lines. Indeed a rank-one matrix in this space is symmetric and thus proportional to $zz^t$. Swapping the row and column index in just one factor preserves every element of the space. On $zz^t$ these equalities are the two-by-two minors of the corresponding flattening of $z$. Vanishing for every factor forces $z$ to be a pure product, by successively factoring off one mode. Contracting all the other paired modes by functionals nonzero on their factors shows that each individual matrix belongs to $W$.

The total number of one-direction replacements is therefore

$$
(r+c_1)^p-r^p.
$$

Indeed the support size of a product column in the displayed basis is the product of the individual support sizes. Summing over every ordered tuple gives the first term and deleting displayed columns subtracts the second. Integer root extraction recovers $c_1$. This proves the second hardness statement, and the tuple descriptions give #P membership for fixed $p$.
