# Factor orders inside graphs and ordinary tensors

Can selection be read on isomorphism classes, with an intrinsic operation giving exactly the allowed factors? Two classes of linear order and linear mode dimension have the same subobject order despite their different automorphisms.

## Simple graphs

Take $B_0=K_{2,5}$ and $B_1=K_{3,4}$. In each block choose one vertex of the smaller part as entrance and one of the larger as exit. For a nonempty word $w$ take disjoint blocks in order and add a bridge from each exit to the next entrance. Forget all marks, colors and directions. Call the resulting simple graph $G(w)$. Different choices of ports give isomorphic graphs.

**Claim.** $G(u)$ occurs as an induced subgraph of $G(w)$ precisely when $u$ is a factor of $w$. In particular graph isomorphism recovers the exact word.

Every internal edge lies on a cycle, and no bridge does. Thus a copy of a block lies entirely in one host block. Both have seven vertices and the copy is induced, hence fills that block and has its type. Connectivity forces a consecutive set of blocks. Every joining edge points intrinsically from a larger part to a smaller one using the bipartitions after deleting bridges. This determines the order whenever there is more than one block. Conversely take the induced graph on any consecutive set. The vertex subsets giving copies correspond bijectively to occurrences.

The length of a member is its order divided by seven. On an induced member with $k$ blocks the edge count lies between $11k-1$ and $13k-1$. Attaining either extreme is exactly homogeneity. Thus the run statistic is the maximum $k$ attaining either edge bound in an induced member. These graphs have maximum degree at most six and pathwidth at most six, using one bag per block with two-vertex bridge bags interleaved.

## Ordinary three-tensors

Fix any finite field $K$. For $w$ of length $l$ form a unital associative algebra $A(w)$ on orthogonal vertex idempotents $e_0,\ldots,e_l$ summing to one and arrow spaces $V_i$ of dimension $2+w_i$, for $1\le i\le l$. The diagonal acts by

$$
e_j v=[j=i-1]v,\qquad v e_j=[j=i]v\quad(v\in V_i).
$$

All products of arrows vanish. These rules are associative by the commuting left and right diagonal actions. Take the ordinary multiplication tensor $T(w)$, allowing independent invertible changes on its three ordered modes. No unit, basis, diagonal or vertex labels are supplied. Its mode dimensions are equal and at most $4l+1$.

**Why the algebra is intrinsic.** An equivalence of multiplication tensors of unital associative algebras gives linear isomorphisms $f,g,h:A\to B$ with $f(x)g(y)=h(xy)$. For $a=f(1)$ and $b=g(1)$ we have $h(x)=f(x)b=a g(x)$. The two multiplication operators are bijective, so $a,b$ are units. Then $h(xy)=h(x)b^{-1}a^{-1}h(y)$, making $x\mapsto (ab)^{-1}h(x)$ an algebra isomorphism. Conversely an algebra isomorphism gives a tensor equivalence.

The radical $J$ is the sum of the arrow spaces, since it is square-zero and the quotient is a product of fields. Left and right multiplication on $J$ factor through that quotient. The primitive factors of $A/J$ and the dimensions of their ordered components in $J$ recover a directed path with multiplicities $2$ and $3$, hence the word.

**Claim.** Among these isomorphism classes, taking an arbitrary idempotent corner $eAe$ and retaining members of the class gives precisely the factor order.

Write $e=d+r$ with $d$ a sum of vertex idempotents and $r\in J$. Idempotence gives $dr+rd=r$ and $drd=0$. With $x=rd-dr$ one has

$$
(1+x)d(1-x)=d+xd-dx=d+r.
$$

Thus the corner is isomorphic to the diagonal corner on a vertex subset. It retains exactly the arrows with both ends selected. A path with at least one edge results exactly for a consecutive interval with at least two vertices. Conversely every such interval gives its indicated member. Conjugation preserves the subset modulo $J$, so occurrences correspond bijectively to inner conjugacy classes of idempotents giving the requested corner. Taking a corner amounts to restricting both inputs and projecting the output by $z\mapsto eze$ in a multiplication presentation.

Length is $\dim(A/J)-1$. On a member corner of length $k$ the radical dimension lies between $2k$ and $3k$. The largest $k$ attaining either extreme is the run statistic. All operations above are independent of which unital associative presentation of the tensor is chosen.

## What transfers

Read the intrinsic ordered block types or arrow multiplicities with the heads of [the selection theorem](Scales.md). A step reads one type per head, with endmarkers. For each target member of a demanded length there must be one induced member or one member corner with its full profile. Order candidates by length and then the intrinsic type sequence. Ask whether the first accepted passing member exists and its extremal subobject statistic equals $n$.

On descriptions $(M,n)$ both translations are the identity. The factor claims identify every profile witness, so they preserve selection including ties and failures. For own-length demand and $s(q)=q$ this transfers Theorems 1, 2 and 4 of [Uezato](https://hexagonmath.org/2612.07767v1), and for all lengths it transfers Theorem 3. In particular increasing accepting heads strictly raises the own-length degree for $h\ge2$, and for $g\ge2$ the problem with $h$ observing heads does not reduce to that with $h+1$. The converse in the latter comparison for $g,h\ge2$ is not inferred. The power schedules and finite demand lists transfer as well.

The order identification also preserves simultaneous packing of **edge positions**. Disjoint block intervals correspond to corner intervals sharing at most endpoint vertices and no arrows. Requiring orthogonal idempotents would forbid adjacent factors. Two one-letter factors in a two-letter word need four distinct vertices for orthogonal two-vertex corners, while the algebra has only three.

These are selection problems over unbounded families. Isomorphism of two supplied members reduces to equality of their intrinsic words. No bound on unrestricted GI or TI follows from the degree statements.
