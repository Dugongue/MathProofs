# 397 · From hypergraph dualization to a single cyclic orbit

Let $\operatorname{Tr}(H)$ consist of the inclusion-minimal sets meeting every hyperedge of $H$. Let $\mathcal D(G)$ consist of the inclusion-minimal dominating sets of a simple undirected graph $G$, using closed neighborhoods. Write a subscript $s$ for the sets of size exactly $s$.

**Theorem.** A hypergraph with $v$ vertices and $m\ge1$ edges can be transformed deterministically in polynomial time to a circulant graph on a prime number $p=O((v+m+1)^4)$ of vertices such that

$$
 |\mathcal D_s(G)|=2p\,|\operatorname{Tr}_s(H)|\qquad(s\ge7).
$$

The $2p$ copies are translations and reflections, and the proof gives a decoder. Moreover,

* both the domination number and independence number of $G$ are two,
* the complement is triangle-free with degree less than $\sqrt p$,
* the closed neighborhoods are the $p$ distinct translates of a single symmetric set.

Consequently output-polynomial enumeration for this graph class is equivalent to the unrestricted Atlas target. There is also a complexity result for the **largest** minimal dominating set. For each fixed $0<\epsilon<1/4$, approximating its size by returning a minimal dominating set within a factor $p^{1/4-\epsilon}$ is NP-hard even on this class.

The unconditional enumeration question stays open here. The optimization hardness alone has no such consequence for total enumeration time.

## Building the displacement set

Number the edges $E_i$ by $1\le i\le m$ and vertices by $1\le j\le v$. Include a dummy index $j=0$ in no edge. Choose an odd prime $q>\max(m,v,2)$, put $B=4q+1$, $Q=B^4$ and choose a prime $8Q<p<16Q$. Both choices can use Bertrand's postulate and trial division. Take $q$ to be the first eligible prime. With brackets for the least residue modulo $q$, set

$$
 R_i=Q+i+B[i^2],\qquad C_j=B^2 j+B^3[j^2].
$$

Work in the additive group modulo $p$. Define

$$
 S=\{\,\pm(R_i+C_j):0\le j\le v,\ j\notin E_i\,\}.
$$

The nonzero differences **outside** $S$ give adjacency in $G$. Thus a set $X$ fails to dominate exactly when $X\subseteq a+S$ for some $a$. We call this containment a fit. The problem has become enumeration of minimal failures of fit.

No signed sum of at most four positive labels $R_i+C_j$ can vanish modulo $p$ without vanishing coordinatewise in the five base-$B$ positions. Indeed each label lies between $Q$ and $2Q$, so there is no wraparound at zero. Each of the four lower signed digit sums has absolute value less than $B$. Successive reductions modulo $B$ force them all to vanish, followed by the leading sum. The same argument applies when some summands use only row or only column digits.

In particular the signed labels are distinct. A triangle in the complement would give a vanishing sum of three signed labels, impossible in the leading digit. The complement is nonempty by the dummy index and has degree $|S|\le2q^2<\sqrt p$. Since $|S-S|\le |S|^2<p$, some pair cannot fit, yet every singleton fits. These observations give both asserted graph parameters. The neighborhoods are distinct since a nonempty proper subset of a group of prime order has no nonzero period.

## A rigid pair or a common line

The map $x\mapsto(x,x^2)$ over the odd field of order $q$ recovers an ordered pair of distinct indices from its vector difference. Division of the difference of squares by the difference gives the sum. A vector sum recovers the unordered pair, since it determines the sum and product, including for equal indices.

For two distinct points $x,y$ in a translate of $S$, consider the ordered pair of labels representing them. Its difference $x-y$ fixes the five signed digit differences by the no-carry observation.

1. If the leading difference is $2$ or $-2$, the two signs are opposite and specified. Their row indices are determined up to interchange by the row sum and their column indices up to interchange by the column sum. There are at most four representing ordered pairs, hence at most four translates fitting $x,y$.
2. For leading difference zero the signs agree. If both the row and column vector differences are nonzero, each choice of common sign determines both ordered pairs of indices. There are at most two fitting translates.
3. Otherwise the pair has either a common row or a common column. Which one holds is intrinsic to its difference. In every fit both signs agree.

Now take $X\in\mathcal D_s(G)$ with $s\ge7$. For any fixed pair in $X$, each deletion of a third point gives a translate fitting that pair. These $s-2$ translates are distinct, since one fitting two different deletions would fit $X$. Therefore every pair is in case 3.

In a fit of any one deletion, all labels have the same sign and share a row or share a column. Indeed if two have the same row and different columns, every other label must share their row in order to agree in a coordinate with both. The other case is symmetric. All deletion fits use the same varying coordinate since two deletions overlap in a pair.

For this varying coordinate, an ordered pair of actual points determines the indices and translation once the sign is known. Three actual points determine even the sign. Changing sign reverses the two indices of every ordered pair, and reversing two pairs with a common first point but different second points gives inconsistent first indices. Here the translation absorbs the constant coordinate. As the deletions overlap in at least three points, all their representations agree. Consequently either $X=a+\sigma R(I)$ or $X=a+\sigma C(T)$ for some sign $\sigma$, with $R(I)$ and $C(T)$ denoting sets of the corresponding labels.

The row alternative always fits because $S$ contains every $R_i+C_0$. This is the purpose of the dummy index. It prevents a second family of large outputs for the transposed instance.

## Recovering the original transversals

For **every** set of column indices $T$ of size at least three, $C(T)$ fits exactly when some $E_i$ misses $T$. The reverse direction uses the labels in row $i$. For the forward direction, pair differences force the common row, and the three-point argument forces the original column indices in that row. Translation and reflection do not affect fit.

Apply this to $X=a+\sigma C(T)$ and each one-point deletion. Nonfit and deletion fits say exactly that $T$ is a minimal transversal. It cannot contain the dummy index. Conversely every original minimal transversal of size at least seven gives such an $X$. Uniqueness of the representation on triples makes the multiplicity exactly $2p$, proving the identity.

To enumerate, handle an empty edge family directly. Test original sets of sizes zero through six directly, then run the restricted enumerator. Discard its answers of size at most six and retain only those represented at shift zero and positive sign. There are at most $\sum_{s=0}^6\binom ps$ discarded small answers and the total large output is polynomial in the original combined size. In the reverse direction use the closed neighborhoods as hyperedges. This proves the output-polynomial equivalence. The same construction tests a proposed complete list by adjoining the small target answers and all translated and reflected copies of the large proposed answers, after checking the proposed small part.

Under the Exponential Time Hypothesis, [Kobayashi, Kurita and Wasa](https://arxiv.org/abs/2610.11473) give a lower bound ruling out total time $N^{o(\sqrt{\log N/\log\log N})}$ for combined size $N$. The polynomial increase in combined size preserves that conditional obstruction.

## Approximation gap

The maximum cardinality of a minimal dominating set is the upper domination number $\Gamma(G)$. The amplification below uses the private-vertex idea of [Bazgan et al., Theorem 1](https://hpi.de/friedrich/docs/publications/2016/IWOCA.pdf). We give the estimates to track the change of exponent through the cyclic encoding.

Start with an $n$-vertex graph $F$ of independence number $\alpha$. Choose a fixed integer $d\ge2$ with $1/d<2\epsilon$ and assume $n\ge d$. Make a hypergraph with the original vertices and an extra vertex $z_U$ for every $d$-subset $U$ of original vertices. Use as edges all edges of $F$ and all sets $U\cup\{z_U\}$.

For a minimal transversal, let $I$ be the original vertices it omits. Then $I$ is independent. The selected extra vertices are precisely those with $U\subseteq I$, since each has only one incident edge. Conversely a maximum independent $I$ gives a minimal transversal of this form. Each original vertex outside $I$ has a neighbor in $I$ witnessing its necessity, and each selected extra vertex is forced. Thus if $\alpha\ge 2d$ then the largest minimal transversal has size at least

$$
 \binom{\alpha}{d}\ \ge\ (\alpha/2)^d/d!.
$$

There are $O(n^d)$ vertices and edges, so our target graph has $p=O(n^{4d})$ vertices. The identity for sizes at least seven implies $\alpha^d\le c_d\Gamma(G)$ for a constant $c_d$, allowing a larger constant for small $\alpha$.

Suppose a polynomial algorithm returned a minimal dominating set of size $s\ge \Gamma(G)/p^{1/4-\epsilon}$. Then

$$
 \alpha^d \le O_d(s\, n^{d(1-4\epsilon)}).
$$

For $s>2n$ and $n\ge4$, decode the transversal. Its omitted independent set satisfies $|I|^d\ge \binom{|I|}d\ge s-n>s/2$. Hence $\alpha/|I|\le O_d(n^{1-4\epsilon})$. For $s\le2n$ a singleton independent set already gives ratio at most $O_d(n^{1-4\epsilon+1/d})$. Both bounds imply ratio $n^{1-\epsilon}$ for sufficiently large $n$, and finitely many smaller sizes can be solved directly. Complementing $F$ contradicts [Zuckerman's maximum clique hardness](https://toc.cs.uchicago.edu/articles/v003a006/) unless $\mathrm P=\mathrm{NP}$.

## Implicit graph check

The example tests the fit predicate and all large original subsets directly using a displacement list. Intersecting the possible shifts for each point avoids allocating a matrix of order $p$. The proof above handles the converse classification of arbitrary large target answers.

~~~python
from itertools import combinations
from math import isqrt

def after(n):
    while True:
        n += 1
        if all(n % i for i in range(2,isqrt(n)+1)):
            return n

def compile_graph(v,edges):
    q = after(max(2,v,len(edges)))
    B = 4*q+1
    Q = B**4
    p = after(8*Q)
    R = [Q+i+B*(i*i%q) for i in range(1,len(edges)+1)]
    C = [B**2*j+B**3*(j*j%q) for j in range(v+1)]
    S = {(sign*(r+c))%p for r,e in zip(R,edges)
         for j,c in enumerate(C) if j not in e for sign in (-1,1)}
    return p,S,R,C

v = 8
edges = [{i} for i in range(1,7)] + [{7,8}]
p,S,R,C = compile_graph(v,edges)
assert len(S)**2 < p and not any((x+y)%p in S for x in S for y in S)

def fits(points):
    x = next(iter(points))
    return any(all((y-x+a)%p in S for y in points) for a in S)

assert fits(set(R))
count = 0
for s in range(3,v+1):
    for indices in combinations(range(1,v+1),s):
        t = set(indices)
        x = {C[j] for j in t}
        assert fits(x) == any(not (e&t) for e in edges)
        if s >= 7 and not fits(x) and all(fits(x-{a}) for a in x):
            count += 1
            assert fits({(42-c)%p for c in x}) is False
assert count == 2
~~~
