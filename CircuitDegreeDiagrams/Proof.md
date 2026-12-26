# Every nontrivial interval of circuit degrees contains a compact universal family for finite joins

No randomness or density assumption on the endpoints is needed. Even the full join structure of an entire nonuniform degree order can be copied continuously on representatives into a compact part of any nontrivial interval. The copies have ambient finite meets, which can lie outside the copied order. In the dual result we can instead prescribe the finite meet comparisons.

## 1. The precise statement

Work with arbitrary binary languages. Count inputs, gates and wires of nonuniform oracle circuits against $(n+2)^k$ at input length $n$ with a fixed integer $k\ge1$. Use constants, negation, binary AND and OR, and oracle gates querying the word on their ordered wires. Allow arbitrary depth, or require depth at most $k\lceil\log_2(n+2)\rceil$ and at most $k$ oracle gates per path. The third model allows unbounded AND, OR and majority and imposes depth at most $k$. Each gate costs one in depth. These are polynomial size, bounded-round NC¹ and TC⁰. Take degrees under mutual reduction, writing $[A]$ for the degree of $A$. Tagged union $\oplus$ realizes joins.

Fix any languages $B,H$. In each model where $H$ does not reduce to $B$ consider the interval
$$
[[B],[B\oplus H]] .
$$
We write the double brackets to distinguish degrees from languages. This covers arbitrary nontrivial intervals by choosing the upper representative for $H$.

**Theorem 1.** One compact family of languages in the interval, with the same order of degrees for all the indicated models, has the following properties.

* There are continuous distributive lattice operations on the family which give actual binary meets and joins in the full degree orders. Its least degree is $[B]$ and its greatest is strictly below $[B\oplus H]$.
* On any nonempty compact zero-dimensional metrizable space $X$, prescribe $x\vdash F$ for points $x$ and nonempty finite subsets $F$ of $X$. Assume truth for $x\in F$, persistence under enlargement of $F$, and the rule
$$
x\vdash F,\qquad y\vdash G\quad(y\in F)
\quad\Longrightarrow\quad x\vdash G.
$$
  Then a continuous map $x\mapsto L_x$ into the family with
$$
x\vdash F\quad\Longleftrightarrow\quad [L_x]\le\bigvee_{y\in F}[L_y]
$$
  exists exactly when truth on tuples of each fixed arity, ignoring repetitions, is $F_\sigma$ (a countable union of closed sets).
* The same criterion holds separately for prescribing $\bigwedge_{y\in F}[L_y]\le [L_x]$.

**Corollary 2.** Every one of the three entire degree orders embeds preserving finite nonempty joins into every indicated interval of any of the three orders. The map on languages can be continuous. Even a finite join of arbitrary languages is sent to a representative of the actual join of their images. The embedding need not send the original bottom to the interval bottom.

Indeed take $X$ the Cantor space of languages with the product topology and use the source finite join comparisons. For a fixed reduction budget the condition is closed. Each input length has only finitely many possible circuits, each inspecting finitely many oracle bits across the inputs of that length. Intersect over lengths and take the countable union over budgets. The tagged join on representatives is continuous. A source join $x$ of $F$ satisfies $x\vdash F$ and all $y\vdash\{x\}$ for $y\in F$. Thus the image degree is exactly the join, and singleton comparisons give the embedding. The same closed-budget argument proves necessity in Theorem 1, using the continuous operations in the family for the dual assertion.

The result complements *A compact universal lattice for countable unions of closed comparisons*, which gives simultaneous two-sided inequalities $\bigwedge A\le\bigvee D$ in special random intervals. A distributive lattice cannot represent all two-sided diagrams, as shown already by the five-element nondistributive diamond. For comparison with uniform orders see [Sublattices of the polynomial time degrees](https://www.sciencedirect.com/science/article/pii/S0019995885800206).

## 2. A sparse sequence of lengths

Assume at least one indicated model. Consider the space
$$
\mathcal D=\prod_{i\ge1}\{0,1,\ldots,i,\infty\},
$$
with the finite discrete factors given their usual order, $\infty$ largest. Define
$$
u\preceq v\quad\Longleftrightarrow\quad
\exists c\in\mathbb N\ \forall\text{ sufficiently large }i,\quad
v_i\le u_i+c,
\tag{1}
$$
where $\infty+c=\infty$. The join operation is minimum, the meet maximum. These operations are coordinatewise and continuous. The ordinary reversed coordinate order gives a distributive lattice of codes. The preorder (1) allows bounded shifts and finite exceptions in degree.

For each $i$, and each indicated model, choose one working length and one reserved length, in successive order of stages and a fixed order inside stages. At a choice of a length $n$ for a model at stage $i$ require that no circuit in that model with oracle $B$ computes $H$ on all words of length $n$ at budget
$$
k_i=2^{4(i+2)}.
$$
There are arbitrarily large such $n$ since finitely many exceptions can be hardwired with an increased budget. After each chosen $n$ require the very next chosen length to exceed
$$
2^{2^{n^{\,2^{i+2}}}}.
\tag{2}
$$
We can take all choices sufficiently large for the elementary estimates below. None of these length selections is required to be computable.

The representative for $u$ includes $B$ by a tag. At each working length $n$ of stage $i$ with $u_i$ finite it also reports the $n$-bit input slice of $H$, padded to payload length
$$
p(n,u_i)= n^{\,2^{u_i}} .
$$
Use the first $n$ bits as the argument and ignore any trailing bits. Use a separate tag for these payloads and return zero on unused lengths. Reserved lengths supply no payload. Include one more tagged component giving a fixed injective binary code of $u_i$ on strings of length $i$, for instance by addressing a bit of its binary representation, encoding $\infty$ by $i+1$. This last component has polynomial-size lengthwise advice and constant-depth circuits.

Use fixed equal-length tags. The map is continuous and injective, hence a homeomorphism onto its compact image. Every representative lies below $B\oplus H$ by direct forwarding with truncation and above $B$. A comparison in (1) gives a reduction by padding or truncating, since
$$
p(n,v_i)\le p(n,u_i)^{2^c}
$$
when the left stream has a finite delay and the comparison holds there. At most finitely many exceptional slices require hardwiring. Minimum gives the join since the earlier payload can always be read from the corresponding one of the two oracles.

Conversely fix one indicated model and suppose (1) fails. Fix a proposed reduction budget $k$, and take arbitrarily large $i$ with $u_i$ finite and $v_i>u_i+c$, for an integer $c$ with $2^c>2k$. Use that model's working length $n$ at stage $i$. In computing the tagged payload at $p(n,u_i)$ no query can see $v$'s payload for that same $n$, since it is absent or too long. Nor can it see any later payload by (2).

This would give a forbidden circuit on $n$ bits. To see the bounds, restrict to the input tag and append zeros after the $n$ arguments. Each oracle gate has fixed query length. Replace its tagged cases by forwarded $B$ queries, advice on the code, and direct lookup of any earlier payload. For a previous raw length $n'$ the whole $H$ table there has size $2^{n'}<\log_2 n$ by (2). For each query length only one payload is possible, by the gaps. Such a replacement uses polynomial size in the circuit input length with an absolute exponent, constant depth in TC⁰ or depth logarithmic in that length with binary gates. There is at most one $B$ layer per substitution and only boundedly many substitutions along a path when depth is restricted.

For fixed $k$ these sizes are at most $(n+2)^{C_k 2^i}$ and logarithmic depths at most $C_k2^i\lceil\log_2(n+2)\rceil$. Constant depths and oracle rounds when restricted remain bounded in terms of $k$. All fit $k_i$ eventually, a contradiction. The same argument at the reserved lengths, now testing $H$ on the unpadded length itself, shows that $H$ does not reduce even to the stream with zero delay everywhere. The stream constantly $\infty$ gives just the base in degree.

### Greatest lower bounds against arbitrary languages

Let an arbitrary language reduce to two stream representatives with common budget $k$. At input length $m$ let $n$ be the latest working raw length at most $(m+2)^k$, if any. At this raw length pick the reduction from the stream with the larger delay, including the case of an absent payload. All queries to this payload are available unchanged from the maximum stream. Earlier payloads are directly hardwired as above, since for all earlier raw lengths $n'$ one has
$$
2^{n'}<\log_2 n\le k\log_2(m+2).
$$
At most one table is required per query length. Later payloads are inaccessible. Base queries are forwarded and code answers supplied by advice. When there is no such $n$ use either side. These substitutions have the same size and depth properties as before, and the choice of side is allowed separately at each length. Thus the common language reduces to the maximum stream, which is already below both streams by (1). This proves the meet assertion in each model.

## 3. Universality by finite proofs

Choose refining finite clopen partitions $\mathcal P_n$ of $X$ with mesh tending to zero. Exhaust the true tuples at each arity by increasing closed sets $K_c$ with $c$ positive, using the empty set if the number of right arguments exceeds $c$. A rule of cost $c$ at stage $n$ has as its root the cell of the left argument of a tuple in $K_c$ and as children the cells of its right arguments. Use costs only through $n$.

For each nonempty subset $D$ of the cells, define $r_{n,D}(P)$ as the minimum cost of a finite proof from root $P$ to leaves in $D$, capped at $n$ and taken as $n$ when no proof exists. A leaf costs zero. At a rule add its cost to the maximum of the child costs. Assign a separate coordinate $i\ge n$ to every such pair $(n,D)$, in order of nondecreasing stage. There are finitely many at each stage. With $P_n(x)$ denoting the cell containing $x$, put
$$
u_i(x)=n-r_{n,D}(P_n(x)).
$$
These streams depend continuously on $x$.

If $x\vdash F$, a fixed rule cost $c$ is available for that tuple at all stages $n\ge c$. Thus
$$
r_{n,D}(P_n(x))\le c+\max_{y\in F}r_{n,D}(P_n(y)).
$$
Equivalently $\min_{y\in F}u_i(y)\le u_i(x)+c$. This gives the required comparison.

Conversely suppose this comparison holds in (1). Use at each late stage the coordinate with $D$ exactly the cells of $F$. The comparison gives a bounded proof cost for the root cell of $x$. For a fixed bound, depth and branching are bounded since costs are positive and bound the number of children. With stages tending to infinity take a subsequence with identical proof shape, costs, arities and matches of leaves to elements of $F$. Choose witnessing tuples in the closed sets for every rule occurrence and take convergent subsequences simultaneously. Equal cells force equal limiting points, and the closed sets retain truth. Induction up the tree using the stated rule and enlargement gives $x\vdash F$. The zero-cost case follows from $x\in F$. This proves sufficiency.

Finally, to prescribe $\bigwedge_{y\in F}[L_y]\le [L_x]$ use delays $r_{n,D}(P_n(x))$ instead. The same inequality becomes exactly the comparison from the maximum stream to $x$, with the same converse. This finishes Theorem 1. $\square$
