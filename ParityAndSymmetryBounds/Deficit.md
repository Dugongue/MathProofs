# Near the largest possible Sylow order

Let $M$ be a loopless multigraph on $n$ vertices. Regard the unordered pairs as colored by their multiplicities $m_{uv}$, including zero. Write $\Gamma$ for the group of vertex permutations preserving these colors. Let $\mathcal C$ be any polynomial-time available partition into classes each preserved setwise by $\Gamma$. The one-class partition always works. The results also apply to vertex-colored graphs when $\Gamma$ is taken to preserve all the specified vertex colors and $\mathcal C$ is the corresponding partition.

For the line graph $H$ of the subdivision of $M$, with $M$ regular of degree $d\ge3$, the edges of $H$ lying in triangles recover the cliques of incidences at each multigraph vertex. The remaining edges form a matching between cliques. Between two cliques its edges can be permuted freely, and every multiplicity-preserving vertex permutation lifts by bijections between the bundles. Thus for any prime $p$,

$$
v_p(|\operatorname{Aut}(H)|)=F+v_p(|\Gamma|),
\qquad F=\sum_{\{u,v\}} v_p(m_{uv}!).
$$

Here take $\Gamma$ for the underlying multiplicity coloring, using only invariant vertex refinements. Put

$$
U=\sum_{C\in\mathcal C}v_p(|C|!),\qquad
\Delta=U-v_p(|\Gamma|).
$$

The inclusion in the product of the symmetric groups of the classes gives $\Delta\ge0$. For a threshold $e$ the answer is immediate if $e\le F$ or $e>F+U$. Otherwise set $r=F+U-e$. The question is whether $\Delta\le r$.

**Theorem.** The test $\Delta=0$ is in deterministic polynomial time uniformly in $p$. For every $r\ge0$ the test $\Delta\le r$ takes time

$$
2^{O(p(r+1)\log(p(r+1)+1))}\,N^{O(1)}
$$

on inputs of bit length $N$. If the test succeeds the exact deficit is also obtained. In particular the threshold problem is polynomial-time solvable for fixed $p,r$, and for variable parameters with $p(r+1)\log(p(r+1)+1)=O(\log N)$. The full-bound test alone handles every threshold whenever $U\le1$, including $p>n/2$.

The formulas for $M$ assume explicit vertices and pair colors. In the application to $H$, factorial valuations in $F$ and $U$ follow directly by summing the quotients on division by successive powers of $p$.

## Decomposing the coloring

A module is a nonempty set of vertices seen in a single color by each outside vertex, with that color allowed to depend on the observer. Between two disjoint modules every pair has the same color. Two intersecting modules have modular union by using a point of their intersection. The smallest module containing two specified vertices is obtained by repeatedly adding any outside vertex that sees two current vertices differently. Every addition is compulsory and the process ends with a module.

Use one initial partition into children as follows. Within each class $C$ take all maximal modules contained in $C$, testing modularity against the whole graph and allowing $C$ itself. These partition $C$ by the union property. Two vertices in $C$ are in the same part exactly when their smallest joint module is contained in $C$. The quotient has one vertex per child and the common colors between children. Each quotient vertex retains its parent class. All children are passed to the following uncolored recursion, which ignores vertex colors internally because each child has a single vertex color.

For the uncolored recursion the pair colors are retained. A singleton is a leaf. On a larger set, for each occurring pair color $c$ form the graph of all pairs whose color differs from $c$.

* If this graph is disconnected, use its components as the children. They are modules and all edges of the quotient have color $c$. This choice is unique because for every other excluded color the complete set of cross-component edges is still present and connects the graph.
* If no such disconnection occurs, use the maximal proper modules. They partition the vertices. Indeed overlapping distinct maximal proper modules would have union the whole node. Between their intersection and their two differences, every cross pair would have a single common color by symmetry and the two module properties. Excluding that color disconnects the node, a contradiction. Pair closure therefore finds the children. The quotient is primitive, meaning that its only modules are singletons and the whole quotient. A proper nonsingleton module would lift to a larger proper module by taking the union of its children.

All choices commute with isomorphisms. The initial partition is used only once, and below it all internal nodes have at least two children. There are $O(n)$ nodes in total.

## Accounting for the deficit

At a node group the children into classes $j$ by their size $m_j$ and, in the initial partition, by their parent class as well. Write $a_j$ for the number in class $j$. Write $K$ for the group of permutations of the children preserving these classes, the quotient edge colors and the isomorphism types of the induced child graphs. Every member of $K$ lifts by independently choosing child isomorphisms. The kernel consists of the direct product of the child automorphism groups.

In the uncolored recursion let the ambient bound $U$ at a node of size $n$ mean $v_p(n!)$. In the initial partition it is the original sum over parent classes. Define

$$
D=U-\sum_j a_j v_p(m_j!)-\sum_j v_p(a_j!),
\qquad q=\sum_j v_p(a_j!)-v_p(|K|).
$$

Both are nonnegative. For $D$, the group allowing all permutations inside children and all permutations of equal-sized children within their parent class is a subgroup of the ambient group. For $q$ use the inclusion of $K$ in the product on the children. The group order formula now gives

$$
\Delta=D+\sum_{\text{children }X}\Delta(X)+q.
$$

The leaf deficit is zero.

Use $s(m)$ for the sum of base-$p$ digits. Summing $\lfloor m/p^i\rfloor$ over $i\ge1$ counts all factors of $p$ in $m!$ and gives $\left(m-s(m)\right)/(p-1)$. Let $S$ be $s(n)$ at an uncolored node, or $\sum_C s(|C|)$ at the initial partition. Substitution yields

$$
S+(p-1)D=\sum_j\bigl[a_j(s(m_j)-1)+s(a_j)\bigr].
$$

Digit sums are subadditive and submultiplicative by carrying, so $S\le\sum_j s(a_j)s(m_j)$. Consequently

$$
(p-1)D\ge\sum_j(a_j-s(a_j))(s(m_j)-1).
$$

If $a_j\ge p$ then $a_j-s(a_j)\ge p-1$, whence $s(m_j)\le D+1$. Also at any uncolored node each child size $m$ satisfies $s(m)\le s(n)+(p-1)D$ by the preceding identity.

## A rank bound in the quotient

A permutation consisting of one $p$-cycle and fixed points, if it preserves the quotient, has modular support because every fixed vertex sees its orbit uniformly. In a primitive quotient of size greater than $p$ this is impossible. It is also impossible at the initial partition for any quotient size. The cycle would stay in one parent class and the union of its children would be a larger module in that class.

At either of these kinds of nodes put $b=\sum_j\lfloor a_j/p\rfloor$. We claim

$$
b\le 2q.
$$

Take a Sylow $p$-subgroup $P$ of $K$ and a Sylow $p$-subgroup $W$ of $\prod_j S_{a_j}$ containing $P$. By Sylow conjugacy $W$ contains a subgroup $E$ generated by $b$ disjoint single $p$-cycles. Indeed one can first choose the disjoint cycles within the classes and then a Sylow group containing them. Identify $E$ with $\mathbb F_p^b$ by the rotation amounts. For $V=P\cap E$ we have $\dim V\ge b-q$ since $[E:V]\le[W:P]=p^q$.

Consider the coordinate forms on $V$. If a nonzero form is proportional to no other nonzero form, the corresponding single cycle preserves the entire colored quotient. To see this, for a pair touching its support choose an element of $V$ with amount one there and amount zero on the other cycle meeting the pair, if any. The two prescriptions are compatible by independence or by vanishing of the second form. Pairs internal to the support and unary colors require only the first prescription. Thus every unary and binary constraint, including child types, is preserved by that single cycle. This contradicts its exclusion. Hence every nonzero proportionality class contains at least two coordinates. The forms span the dual of $V$, so $\dim V\le b/2$. This proves the claim.

## Testing a bounded deficit

Proceed from leaves upwards, rejecting whenever any nonnegative partial sum in the deficit identity exceeds $r$. In computing $q$, classes with $a_j<p$ may be fixed pointwise. The image of $K$ on all such classes has order prime to $p$, so its kernel has the same valuation as $K$. No comparisons of their internal types are needed. The colors of all pairs to these fixed children must still be respected.

In a monochromatic quotient the group on the children is the product of symmetric groups on the subclasses of identical types within each $j$. Sum the valuations of their factorials. In a primitive quotient of size at most $p$ we may try all permutations. In the remaining primitive and initial quotients reject if $b>2r$. Otherwise the total number of children in classes with $a_j\ge p$ is at most $2pb\le4pr$ by $a_j<2p\lfloor a_j/p\rfloor$ in each such class. Enumerate the permutations on these children, retaining exactly those preserving classes, types and all quotient colors with the other children fixed. This determines $q$.

To justify the type comparisons, a request to compare children in a class with $a_j\ge p$ concerns already accepted subtrees with root digit sum at most $r+1$. Inside such a subtree the sum of the quantities $D$ along any downward path is at most $r$. Hence all its descendant digit sums are at most $pr+1$. In one of its primitive nodes of arity $k>p$ the digit identity gives

$$
k=\sum_j a_j
\le s(n)+(p-1)D+\sum_j(a_j-s(a_j))
\le pr+1+(p-1)r+2pr.
$$

Here $a_j-s(a_j)\le p\lfloor a_j/p\rfloor$ and the rank bound applies because the subtree was accepted.

We can therefore compute isomorphism codes for these subtrees. At a monochromatic node record the color and the sorted list of child codes. At a primitive node minimize the ordered list of child codes together with the ordered quotient color table over all $k!$ orderings. Use distinct tags, lengths and a common singleton code. These are complete invariants by the intrinsic partitions and the lifting property. Store one code per requested node, with each child code appearing once in its parent's chosen encoding. The codes have polynomial length. This proves the stated time bound without requiring isomorphism tests on arbitrary large subtrees.

## The full bound for unrestricted primes

For $r=0$ the rank bound excludes every class with $a_j\ge p$ in the initial quotient and in primitive quotients larger than $p$. In a primitive quotient of size at most $p$, the presence of any class with $a_j\ge p$ forces exactly $p$ children in one class. The condition $q=0$ then requires all children isomorphic and a quotient automorphism cycling all $p$ vertices. These two conditions also suffice by the lifting property. The monochromatic case still uses the factorial rule.

The remaining type comparisons are on children of size $p^k$ by the digit bound. An accepted child of such a size has an automorphism group containing a Sylow $p$-subgroup of $S_{p^k}$. This subgroup is transitive because it is conjugate to one containing a $p^k$-cycle. Therefore when $k>0$ all its own children are isomorphic, and their common size is a smaller power of $p$. The arity divides $p^k$ and is at least $p$. A primitive node here must have arity exactly $p$ by the rank bound. A complete code therefore needs just the arity, the quotient code and one recursive child code, also indicating the node kind. The only outstanding task is to test the prime cyclic action and obtain its quotient code.

## Recovering a prime cyclic order by finite differences

Given a nonmonochromatic symmetric pair coloring on $p$ vertices, seek a bijection to $\mathbb F_p$ under which all translations preserve the colors. Choose any one occurring color and let $A$ be its adjacency matrix. In a valid labeling its degree is constant, say $d$, so reject irregularity. The neighbor differences form a nonempty proper subset $S\subset\mathbb F_p^\times$ with $S=-S$.

Work over $\mathbb F_p$. In the unknown coordinate $x$ let $T$ act by $g(x)\mapsto g(x+1)$. Then

$$
A-dI=f(T),\qquad f(z)=\sum_{s\in S}z^s-d,
$$

using representatives from 1 to $p-1$. The multiplicity $h$ of 1 as a root of $f$ is at least 2 by symmetry and at most $p-2$. Indeed $\left(z-1\right)^{p-1}=1+z+\cdots+z^{p-1}$ over this field, and the positive-degree coefficients of $f$ are not all equal. The nonmonochromatic case requires $p\ge3$.

Since $\left(T-I\right)^p=0$, the factor of $f(T)$ remaining after removing $\left(T-I\right)^h$ is invertible. Every function on the field has a unique polynomial representative of degree below $p$. A finite difference lowers each positive degree in this range by exactly one. Thus

$$
K=\ker(A-dI)=\ker\bigl((T-I)^h\bigr)
=\{(g(x_v))_v: \deg g<h\}.
$$

Compute $K$ directly from $A$ and set $h=\dim K$. Reject unless $2\le h\le p-2$.

Fix three vertices $a,b,c$. An affine change of labels allows $x_a=0$ and $x_b=1$. Try each $x_c=t$ distinct from 0 and 1. For each other vertex $v$, choose $h-2$ positions $R$ disjoint from $a,b,c,v$. Their existence follows from $h\le p-2$. The subspace of $K$ vanishing on $R$ must have dimension two. In valid coordinates it consists of the evaluations of

$$
\left(\prod_{j\in R}(X-x_j)\right)(uX+w),\qquad u,w\in\mathbb F_p.
$$

Take any basis $g,l$ of this subspace in vertex coordinates. The four projective points $[g_i:l_i]$ at $i=a,b,c,v$ are distinct and related to the four labels by one fractional linear transformation, because the common factor cancels. The unique projectivity sending the first three points to $0,1,t$ now recovers $x_v$. Existence and uniqueness follow by first sending an ordered triple to $0,1,\infty$ using ratios of linear forms vanishing at the first and last points, scaled to give 1 at the middle point.

Discard any trial violating a required dimension, distinctness or finiteness condition. Finally verify a bijection and invariance of every color under adding one. Every successful trial supplies the required cycle, and every valid normalized labeling was tried. Minimize the color table over successful labelings and their affine transforms to obtain a complete isomorphism code. This is polynomial time in $p$, which here is the quotient size.

There is also a uniqueness fact useful for [other thresholds](Cells.md). Any two valid labelings differ by a projectivity. Indeed the projectivity matching their three anchor labels also matches each fourth label by applying the same two-dimensional subspace construction to that quadruple in both labelings. Its image of the finite field is the entire finite field, so it fixes infinity and is affine. Thus the cyclic subgroup of translations is unique whenever this nonmonochromatic test succeeds. The full-bound algorithm is now entirely polynomial.
