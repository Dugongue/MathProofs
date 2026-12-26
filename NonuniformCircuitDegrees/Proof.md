# Universal intervals of nonuniform circuit degrees

The distinction between one circuit at each length and one machine for all lengths has two effects. In a nontrivial interval of circuit degrees, padding alone can realize a universal preorder that is a countable union of compact relations. Even if one insists that every language in a countable family belong to a given time class, one hard language suffices to realize every arithmetical $\Sigma^0_2$ preorder by polynomial-time selections of lengths.

The last assertion makes contact with [Kintali, Theorems 1.1 and 1.2](https://shivakintali.github.io/papers/NEXP.pdf). We give equivalences, without assuming either separation. The interval theorems do not require those separations.

Background includes [Sublattices of the polynomial time degrees](https://www.sciencedirect.com/science/article/pii/S0019995885800206), [Lattice embeddings for abstract bounded reducibilities](https://doi.org/10.1137/S0097539701385958), [Ianovski, Ng, Miller and Nies on computable reducibility](https://arxiv.org/abs/1302.0580), and [Louveau and Rosendal on complete quasi-orders](https://homepages.math.uic.edu/~rosendal/PapersWebsite/CompleteAnalytic.pdf). The distinctions of interest here are nonuniform oracle circuits, preservation of meets in the ambient order, and keeping the effective family inside one language by length restrictions.

## Models and notation

A language is a point of $2^{\{0,1\}^*}$ with the product topology. Write $F\le G$ when, at each input length $n$, a circuit with oracle $G$ computes $F$ on that whole length. The circuit may depend arbitrarily on $n$. A single integer budget $k\ge1$ bounds all lengths. Count gates, input nodes and wires, with total size at most $(n+2)^k$. An oracle gate of arity $q$ reads a word of length $q$ in wire order. Constants and negation are allowed. We consider each of the following orders separately.

* **P/poly.** Use binary AND and OR, with no depth bound.
* **Bounded-round oracle NC¹.** Use the same ordinary gates. Depth is at most $k\lceil\log_2(n+2)\rceil$, and at most $k$ oracle gates occur on any path. An oracle gate has depth cost one.
* **Oracle TC⁰.** Use unbounded AND, OR and majority. Every gate costs one and depth is at most $k$.

Budget constants may increase on composition. Indeed substituting a circuit on $q$ inputs at each oracle gate costs polynomial size in $n+2$. In the bounded-round model each substituted circuit has depth $O(\log(n+2))$, and each path enters only a bounded number of them. The new bound on oracle nesting is the product of the old bounds. The same substitution proves transitivity for the other two models. Mutual reduction defines degrees, with least degree the ordinary class without an oracle. Joins are given by tagged union $F\oplus G$, using the first bit to choose the language on the remaining bits and rejecting the empty word. A query to a tagged union can be implemented by querying both languages on the suffix and selecting by the tag.

Two observations will be useful.

1. A reduction at length $n$ and budget $k$ is a clopen condition on the two languages, since both the list of candidate circuits and the relevant portions of the oracles are finite. Thus $\le$ is $K_\sigma$, a countable union of compact sets.
2. At input length $n$ one may replace any oracle on queries of length $q\le\log_2 n$ by its truth table. This costs polynomial size and constant depth with unbounded fan-in, or depth $O(q+1)$ with binary gates. In the bounded-round model this cost occurs only a bounded number of times per path. This is why we specify the oracle convention. We make no assertion for logarithmic depth with unrestricted nesting of oracle gates.

## 1. A lattice with unbounded coordinate gaps

Let $P=\prod_{r\ge1}\{0,\ldots,r\}$, ordered by

$$
a\preceq b\quad\Longleftrightarrow\quad \sup_r(a_r-b_r)<\infty .
$$

The quotient by bounded absolute difference is a lattice under coordinatewise minimum and maximum.

**Theorem 1.** In each model, for any $B<A$ there is a continuous map $a\mapsto D_a$ strictly between these degrees such that

$$
D_a\le D_b\quad\Longleftrightarrow\quad a\preceq b.
$$

The degree of $D_{\min(a,b)}$ is the greatest lower bound in the full degree order, and the degree of $D_{\max(a,b)}$ is the least upper bound. The whole image lies in a single strict subinterval. The same map works for finitely many of the models simultaneously if $B\le A$ in each and $A$ has arbitrarily large common hard lengths against $B$ at each budget.

**Proof.** At stage $r$ choose three lengths in increasing order, called mandatory, variable and omitted. At each such length $n$ the slice $A_n$ must have no circuit with oracle $B$ of budget

$$
K_r=(r+2)^2 2^{2r}.
$$

Such lengths are unbounded, since a finite set of exceptional lengths can be hardwired. Associate to each choice the window from $n$ to $t=n^{2^r}$. Choose the next length greater than $2^{t^2}$, starting with $n\ge4$.

Define $D_a=B\oplus E_a$. At a mandatory window keep $A_n$ at length $n$. At a variable window keep it at length

$$
N_a=n^{p_a},\qquad p_a=2^{r-a_r}.
$$

The value on a word of that length is $A$ of its first $n$ bits. All other slices of $E_a$ are zero. The map is continuous since each bit depends on at most one coordinate. It is below $A$ by nonuniform choice of slices and the given reduction of $B$.

When $a_r-b_r\le c$ for all $r$, with $c\ge0$, the query to the corresponding slice in $E_b$ has length at most $N_a^{2^c}$. Copy the first $n$ bits and append zeros. Nonuniformity supplies the choice of lengths for free.

Conversely fix a proposed reduction budget $k$. At the input for a variable slice of $D_a$, fix the tag and padding, leaving $n$ variables. Suppose $2^{a_r-b_r}>4(k+1)$. For sufficiently large $r$ the query to the corresponding slice in $D_b$ exceeds the entire size budget, since $N_b=N_a^{2^{a_r-b_r}}$. No later window is accessible either. All earlier windows have maximum word length at most $\log_2 n$. Replace each query by a tag selection between a $B$ query and a small table or zero. The resulting circuit for $A_n$ with oracle $B$ has budget at most $C_k 2^r$ for a constant independent of the profiles. Indeed there are at most $(N_a+3)^k$ tables of size $O(n(1+\log n))$. Binary lookup has depth $O(\log n)$ and occurs at most $k$ times per path in the bounded-round model. Oracle nesting does not increase. This contradicts the chosen budget for every sufficiently large such $r$.

At mandatory lengths a reduction of $D_a$ to $B$ would immediately violate the budget. At omitted lengths a reduction of $A$ to $D_a$ is impossible by the same table argument. The constant zero profile and $(r)_r$ bound the image strictly inside the given interval.

The maximum profile reduces to the join since at each length one can use the appropriate summand. For the meet, let $H$ reduce to both languages with budget $k$. At input length $m$ look at the windows meeting

$$
(\log_2(m+2), (m+2)^k].
$$

For all large $m$ there is at most one. Indeed if an earlier window ends at $t>\log_2(m+2)$ then the next begins beyond $2^{t^2}>(m+2)^k$. On this one window choose the reduction whose oracle agrees with $D_{\min(a,b)}$ there. All other accessible payload lengths are common zeros or small enough for truth tables. Windows refer to payload lengths without the tag. Choose either reduction when there is no relevant window. This proves the ambient meet assertion. $\square$

In particular a language outside ordinary NC¹ gives the same strict comparisons in both the bounded-round NC¹ and TC⁰ models over the empty oracle. Ordinary TC⁰ circuits of any fixed budget have an ordinary NC¹ budget depending only on it, by logarithmic-depth addition and comparison at each majority gate. Choose the hard lengths for the larger budget. Unconditionally there are languages outside P/poly by counting circuits, so the result is nonvacuous in all three models.

## 2. Descriptive complexity on every strict interval

**Theorem 2.** Every $K_\sigma$ preorder on a Polish space is Borel reducible to each of the three reduction orders on every strict interval. For a zero-dimensional Polish domain the reduction is continuous. The analogous assertions hold for equivalence relations and mutual reducibility. The reduction orders and mutual reducibility on the whole language space are themselves $K_\sigma$.

**Proof.** Write the given relation $R$ as an increasing union of compact sets $K_j$, $j\ge1$. At level $m$ choose a finite Borel partition such that each part intersects the union of the two projections of $K_m$ in diameter at most $1/m$ in a compatible metric. Use finite covers of that compact union by small balls and disjointize, adding the remainder. For a zero-dimensional domain use clopen neighborhoods instead.

On the parts add a directed edge of cost $j$ from $U$ to $V$ if $K_j$ meets $U\times V$, for $j\le m$. Write $d_m$ for shortest directed distance capped at $m$, counting an unreachable target as distance $m$ and allowing empty paths. For each part $V$ record the coordinate

$$
f_{m,V}(x)=d_m([x]_m,V).
$$

Assign all these coordinates to distinct increasing positions $r\ge m$ of $P$ and fill unused positions with zero. If $xRy$ via $K_j$, the triangle inequality gives $f_{m,V}(x)-f_{m,V}(y)\le j$ for every coordinate, including the earlier levels by capping.

Conversely suppose all differences are bounded above by an integer $c$. Use $V=[y]_m$. For $m>c$ there are paths of cost at most $c$ from $[x]_m$ to $[y]_m$. As $R$ is reflexive, $x,y$ eventually lie in the compact projections. If infinitely many paths have length zero, $x=y$. Otherwise pass to a subsequence of one fixed positive number of edges. Witness each edge by a pair in the single compact set $K_c$. By compactness pass to simultaneous limits. Endpoints in the same part differ by at most $1/m$, so the limiting edges concatenate from $x$ to $y$. Transitivity gives $xRy$. Compose with Theorem 1. For equivalence relations use both directions. The last assertion follows from observation 1 and closure under finite intersection. $\square$

## 3. Effective profiles without a time bound on finding hard lengths

The previous construction can use the location of a hard truth table as advice. That would not place the resulting languages inside a small uniform time class. We now use whole windows. Even if a proposed reduction cannot reach the encoding of its own input length, it might use arbitrarily many shorter slices from the same window.

**Theorem 3.** Let $A$ be decidable and outside ordinary NC¹. For any uniformly computable sequence of profiles in $P$ there is a single polynomial-time procedure on a profile index and a unary length that either rejects the length or returns a prefix length. At an accepted length, use $A$ on that prefix. The resulting languages realize $\preceq$ exactly, simultaneously under bounded-round NC¹ and TC⁰ reductions. The same conclusion for P/poly reductions holds if $A$ is outside P/poly. Each lies strictly between the bottom and $A$ in the indicated orders. Pointwise minima and maxima, when included, give ambient meets and joins.

For $A$ outside TC⁰ alone the conclusions for that order hold on the subspace of profiles with $a_r\in\{0,r\}$. In this case the prefix operation can be replaced by pure length selection, with order given by almost inclusion.

**Proof.** First take the NC¹ case. Each role at stage $r$ starts at $s$ and runs through some $t$ until a length in $[s,t]$ has been certified hard for budget $K_r$ against ordinary NC¹. Enlarge $t$ at will. Reserve the full window $[s,t^{2^r}]$, and make the next start greater than $2^{(t^{2^r})^2}$. On a variable interval and profile $a$, encode **every** $A_n$ for $s\le n\le t$ at length $n^{p_a}$ by taking the first $n$ bits. At mandatory intervals use exponent one. Omitted intervals are entirely blank. At stage $r$ consult only indices through $r$ and let the remaining profiles use default coordinate zero. This changes each profile only finitely.

Here are details of the clock. A fixed machine first computes the required finite list of profile values. At a start it records the current tick as $s$. It searches successive lengths from $s$ for a failed budget by decidability and finite enumeration. It waits at least through the witness length, records the end tick $t$, and waits past the prescribed gap before starting again. One can implement each tick by one simulated machine step and a bounded number of operations on the current tick counter, including copying its binary value when starting or stopping. Long computations of waiting targets are themselves simulated step by step. Require $s\ge 2^r$ as well. The first $m$ ticks can therefore be reproduced in polynomial time in $m$. To classify length $m$ it suffices to inspect starts through $m$, replacing unfinished ends by $m$. Test exact powers by integer arithmetic capped at $m+1$. The candidate root never exceeds $m$, so later events cannot change the answer. This proves the clock assertion even when the hard lengths and the profile computations have no given time bounds.

The positive, strict endpoint and lattice arguments of Theorem 1 work for these windows. The constructed language is now the payload alone, with no tag or base oracle. For the maximum, choose one oracle for the entire window according to the larger coordinate, including lengths where its answer is zero. The top reduction uses the unpadded prefix. We verify the crucial negative direction.

Fix a candidate reduction from profile $a$ to profile $b$ of bounded-round NC¹ budget $k$. On a late variable window write $p=p_a$, $q=p_b$, and suppose $q/p$ is sufficiently large depending only on $k$. Fix the padding bits for the input slice $n^p$ for every $s\le n\le t$. Earlier queries can be replaced by tables as before, and later queries cannot occur. Each query to the same window is either zero or an evaluation of $A_l$ on the first $l$ bits of a word of length $l^q$. We have

$$
l\le(n^p+2)^{k/q}\le n^\theta,\qquad \theta=2kp/q.
$$

This gives circuits for all $A_n$ on the interval, using only earlier $A_l$ **within the interval**, with size at most $n^{C_k p}$, depth at most $C_k p\log_2 n$, and at most $k$ remaining oracle gates per path. Here $C_k$ is fixed independently of the window. If any slice fails to have such a circuit the proposed reduction already fails.

Induct on $n$ from $s$ and replace the remaining gates by ordinary circuits. For $2k\theta\le1$ the resulting depth is at most

$$
C_k p\log_2 n+k\cdot 2C_k p\theta\log_2 n\le 2C_k p\log_2 n.
$$

Taking also $\theta\le1/4$, the size is at most

$$
n^{C_kp}(1+n^{2C_kp\theta})\le n^{2C_kp}
$$

for large $s$. Substitution shares the subcircuits feeding a gate. This proves the inductive bounds, since queries below $s$ were already eliminated. But $2C_k p<K_r$ eventually, contradicting the certified slice. The same argument works for TC⁰ reductions by simulating their ordinary portions in NC¹, and for P/poly against a P/poly lower bound by retaining just the size induction.

Finally for pure selection use the variable interval unpadded when the coordinate is $r$ and leave it entirely blank when the coordinate is zero. On a distinguishing interval no same-window query survives. Thus the original constant-depth budget argument works against an ordinary TC⁰ lower bound. The same selection argument applies in both other models. $\square$

The quantifier over the profile family matters. The clock is chosen for a given uniformly computable list. There is no enumeration of all total computable functions implicit in the proof.

## 4. One language realizes every arithmetical preorder

Let $\mathcal T$ be a class of decidable languages closed under polynomial-time selection of lengths. Examples are NEXP and NSUBEXP, the latter with a machine allowed to depend on each fixed positive exponent. Let $\mathcal C$ be one of the ordinary circuit classes above, with its corresponding reduction.

**Theorem 4.** The following are equivalent.

1. $\mathcal T\not\subseteq\mathcal C$.
2. Some $A\in\mathcal T$ has polynomial-time length restrictions strictly between the bottom degree and $A$ realizing every $\Sigma^0_2$ preorder on the integers. One polynomial-time predicate on an index and a unary length suffices for the entire collection. Each preorder is represented by a computable map to indices, preserving and reflecting comparisons. On the whole indexed collection the comparison and equivalence relations are complete at level $\Sigma^0_2$ under computable componentwise reductions.

The same construction can use any given $A\in\mathcal T\setminus\mathcal C$. For the NC¹ witness it works simultaneously for both NC¹ and TC⁰. In particular the two instances with $(\mathrm{NEXP},\mathrm{TC}^0)$ and $(\mathrm{NSUBEXP},\mathrm{NC}^1)$ are equivalent respectively to the two separation statements in Kintali's paper. All the selected languages in the second instance inherit the original order of quantifiers on time.

**Proof.** We give the computable coding explicitly. Enumerate predicates

$$
R_e(i,j)\quad\Longleftrightarrow\quad \exists v\ \forall u\ P_e(i,j,v,u)
$$

with primitive recursive matrices, using a total universal evaluator. This includes every $\Sigma^0_2$ relation, by putting bounded computation records into the universal test. There is no need to recognize which indices describe preorders.


Use coordinates coding quadruples $(b,x,y,t)$ with $x,y\le b$, in an effective enumeration. On the integers through $b$ put an edge from $i$ to $j$ if there is $v\le b$ passing all tests through $t$. Take reflexive transitive closure. If $y$ is unreachable from $x$ **for the first time** at this $t$, output the set of all vertices reachable from $x$. Otherwise output the empty set. Put a coordinate into $S_{e,i}$ when its output set contains $i$. These sets are uniformly computable, with at most one nonempty output per $(b,x,y)$.

Suppose $R_e$ is a preorder. A true comparison $iR_e j$ is an edge at every time for every sufficiently large $b$. Each output there containing $i$ also contains $j$. Conversely if $i$ is not related to $j$, at each $b\ge\max(i,j)$ the tentative graph eventually stabilizes inside $R_e$, since there are only finitely many potential witnesses to refute. No path from $i$ to $j$ can then remain. The coordinate of their first disconnection at that level separates them. Thus

$$
iR_e j\quad\Longleftrightarrow\quad S_{e,i}\subseteq^* S_{e,j}.
$$

Apply the pure length selection construction of Theorem 3 to this single family indexed by $(e,i)$. It preserves strictness at the endpoints. Comparison on the family is itself $\Sigma^0_2$ by the budget definition and decidability at each finite length. Mutual comparison has the same upper bound. Applying the construction to equivalence relations gives completeness there too. Conversely any such strict intermediate degree witnesses noncontainment. $\square$

The effective and topological conclusions concern different collections. Arbitrary profiles in Theorem 1 may give undecidable languages. Theorem 4 realizes countable presentations by uniform restrictions of a decidable language, without inferring an effective time bound for locating a hard slice.

