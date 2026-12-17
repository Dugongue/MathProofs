# A sharp size law near the all-ones input

Write $B_h=[e^{-h},e^h]^m$, with $m$ the number of variables and $0<h\le1$. Approximation is multiplicative and uniform. All circuit size bounds here allow nonnegative real constants. The upper bounds are nonuniform existence statements.

## A counting criterion for high-entropy families

Use the notation of [the partition principle](Principle.md). Suppose each individual matching under the normalized coefficient distribution has probability at most
$$
e^{An} n^{-(r-1)n} \tag{3}
$$
for a fixed $A$. Then the partition hypothesis holds. Equivalently, the min-entropy, defined as minus the logarithm of the largest atom, is at least $(r-1)n\log n-An$. It applies to a subfamily retaining an $e^{-O(n)}$ fraction of a uniform family satisfying (3), or after any reweighting that increases probabilities by at most $e^{O(n)}$.

**Proof.** Take any partition into parts of size at most $\alpha rn$. Encode the uncovered set using at most $2^{rn}$ choices. With those points removed, take the first remaining point in a fixed order and specify the other $r-1$ points of its edge, then remove that edge and continue. Indicate internal versus crossing steps with at most $2^n$ bit patterns, since the number of steps is determined by the uncovered set. An internal step has at most $(\alpha rn)^{r-1}$ choices and any step at most $(rn)^{r-1}$. If fewer than $n/4$ edges cross and $b=o(n)$, at least $n/2$ steps are internal for large $n$. Consequently the probability of this event is at most
$$
2^{(r+1)n}r^{(r-1)n} e^{An}\alpha^{(r-1)n/2}.
$$
Choose $\alpha$ small enough for an exponential saving. This proves the criterion without any regularity or independence requirement. $\square$

Examples include the following families.

* **Permanent.** The $n!$ matchings of the complete bipartite graph have equal coefficients.
* **Hafnian.** The complete graph on $2n$ vertices has at least $n!$ perfect matchings by fixing a bipartition.
* **Multidimensional permanent.** For fixed $r$ there are $(n!)^{r-1}$ matchings in the complete $r$-partite $r$-uniform hypergraph with $n$ points per part. There are at least as many in the complete $r$-uniform hypergraph on $rn$ points.
* **Directed tours and paths.** Give each vertex an outgoing and an incoming copy and identify $i\to j$ with the pair consisting of the outgoing copy of $i$ and the incoming copy of $j$. A Hamilton cycle is a perfect matching on the copies, while a Hamilton path misses two points. Tours are counted once up to cyclic rotation. The complete digraph has $(n-1)!$ tours and $n!$ paths. The same argument applies to every orientation with at least $e^{-O(n)}n^n$ directed Hamilton paths or cycles, respectively.

## Three positive weights suffice for partite families

For an $r$-partite target, perform the sign test of the principle separately on each part with $z=h$, changing the weight of an edge according to its point in that part. Each part contributes at most $b+2\log K/\log\cosh h$ to expected defect. Since $r$ is fixed this only changes constants. Thus even multidimensional permanents need just the grid $\{e^{-h},1,e^h\}$.


For nonpartite graphs the original grid of the principle already has three values. The [corner test](Corners.md) also gives a three-value conclusion for arbitrary fixed uniformity by separate convexity.

## A simultaneous upper bound by sampling

Let $P$ be **any** nonzero multilinear polynomial with nonnegative coefficients of degree at most $n$ in $m$ variables. For $0<\varepsilon\le1/2$ there is a sum of at most
$$
O\bigl((m+1)\varepsilon^{-2}e^{2nh}\bigr)
$$
weighted monomials approximating $P$ to relative error $\varepsilon$ throughout $B_h$.

Sample independently from the normalized coefficients and multiply the average of the sampled monomials by $P(\mathbf1)$. At a fixed corner each monomial divided by $e^{nh}$ lies in $[0,1]$ and its expectation is at least $e^{-2nh}$. For $T$ samples the multiplicative Chernoff bound gives failure probability at most $2\exp(-T\varepsilon^2 e^{-2nh}/3)$. This form follows by bounding the exponential moment of a $[0,1]$ variable by the chord through the endpoint values and applying the usual Bernoulli tail bound. A union bound covers all $2^m$ corners. The two differences expressing the relative-error inequalities are multilinear. Each interior value is a convex combination of corner values by interpolation one variable at a time. Thus a single choice of samples works throughout the box. Each term needs only $O(n+1)$ gates.

**Consequence.** For any family satisfying the partition principle with polynomially many variables, fix $K>1$. For some constant $A_K$ and all sufficiently large $n$, the minimum monotone size of a factor-$K$ approximation on $B_h$ satisfies
$$
\log(s+1)=\Theta(nh)
\qquad\text{whenever}\qquad A_K/\sqrt n\le h\le1.
$$
Indeed choose $A_K$ so that $c A_K^2>\log K$ in the principle. The lower bound uses only the stated grid. For the upper bound take $\varepsilon$ small enough that $[1-\varepsilon,1+\varepsilon]\subseteq[1/K,K]$. The term $O(\log n)$ is absorbed since $nh\ge A_K\sqrt n$. In particular at $h=A_K/\sqrt n$ the size is $\exp(\Theta(\sqrt n))$, although all weights approach one.

## The distortion scale of small circuits

For the uniform permanent, hafnian, complete directed tours and paths, and the complete uniform and partite hypergraph families above, there is a polynomial-size monotone circuit with
$$
|\log(F(x)/P(x))|\le C_r nh^2
\quad (x\in B_h).
$$
In conjunction with the principle, this pins down the order of the optimal log distortion for any polynomial size budget large enough to include the construction, whenever $nh/\log n\to\infty$.

Here is the construction. Write $Z$ for the sum of the log weights of a random target monomial, $d$ for its fixed degree, and $p_e$ for the probability it uses variable $e$. Compute
$$
F(x)=P(\mathbf1)\left(\sum_e p_e x_e/d\right)^d.
$$
The degree-zero case uses the constant. The positive linear form is the mean weight of an edge drawn with probabilities $p_e/d$. Jensen's inequality and the exponential moment bound for a variable in an interval of length $2h$ put $\log(F/P(\mathbf1))$ between $\mathbb EZ$ and $\mathbb EZ+dh^2/2$.

To control $\log(P/P(\mathbf1))=\log\mathbb E e^Z$, generate a uniform matching of the complete hypergraph by grouping a uniform permutation of $rn$ points into blocks of size $r$. Each matching has the same number of representations. For a partite matching use $r-1$ independent uniform permutations, indexed by the first part. For tours or paths use a uniform order of the vertices and respectively include or omit the closing arc. A transposition in one permutation changes at most four edge terms, hence changes $Z$ by at most $8h$. Expose the permutations one entry at a time. Conditional completions for two possible next entries are paired by swapping these entries in the remaining permutation. Thus each conditional expectation increment has conditional range of length at most $8h$. For a centered variable supported in an interval of length $a$, the log moment generating function at one is at most $a^2/8$. Indeed its second derivative is a tilted variance at most $a^2/4$, and its value and first derivative at zero vanish. Iterating this bound over at most $rn$ exposures gives
$$
\mathbb EZ\le\log\mathbb E e^Z\le\mathbb EZ+8rnh^2.
$$
These estimates prove the assertion. For the converse, polynomial size excludes the size alternative of the principle in the stated regime.

For fixed $K>1$ this exhibits two regimes. For a sufficiently small constant times $1/\sqrt n$, the displayed power of a linear form suffices. For a sufficiently large constant times $1/\sqrt n$, the exponential-in-$\sqrt n$ lower bound already applies. The constants leave an interval at the transition. For the permanent, the [critical-window argument](Transition.md) determines the exact fixed constant separately.

These are nonnegative addition–multiplication circuit bounds. Algorithms using other operations, such as the approximation methods studied in [Barvinok, *Approximating permanents and hafnians*](https://math.lsa.umich.edu/~barvinok/noze.pdf), have different computational resources.
