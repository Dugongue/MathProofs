# Unambiguous verification from orbit counts and stabilizers

Let $X$ be a nonempty colored graph on $n$ labeled vertices, $K=\operatorname{Aut} X$, and $r_j(G)$ the number of orbits of $G$ on ordered $j$-tuples with repetitions allowed, including $r_0=1$. The results below give **total UP languages**. On graphs outside the specified domain both the square and nonsquare verifiers reject. This qualification matters for unrestricted membership.

## 1. Loss under enlargement

Fix constants $m\ge k\ge2$. Write $H^{(k)}$ for the permutations preserving each $H$-orbit on $k$-tuples setwise. Suppose $H\le K$ and $H=H^{(k)}$. For each representative $a$ of a $k$-tuple orbit of $H$ put

$$
                      w(a)=r_{m-k}(H_a)
$$

where $H_a$ fixes all coordinates of $a$. This counts exactly the $H$-orbits of $m$-tuples over the prefix orbit of $a$.

**Lemma 2.** If $H<K$, two distinct prefix orbits with representatives $a,b$ merge under $K$, and

$$
 r_m(H)-r_m(K)\ge\max(w(a),w(b))\ge r_{m-k}(H).
$$

Without a merger $K$ would lie in $H^{(k)}$. Every extended $K$-orbit above a merged prefix has representatives with both prefixes $a,b$, by acting on the entire tuple. There are at most $\min(w(a),w(b))$ such extended orbits. The two old families alone had size $w(a)+w(b)$. Other mergers cannot offset this loss. The last inequality follows by subgroup inclusion.

**Theorem 3.** Fix a polynomial-time integer lower bound $L(X)\le r_m(K)$ and a polynomial-time test $\mathcal C$ on permutation groups given by generators, independent of the generating set, on whose accepted groups $k$-closure can be computed in polynomial time. Define the domain by

$$
             K\in\mathcal C,\qquad r_m(K)-L(X)<r_{m-k}(K).
$$

Both the square-order and the nonsquare-order parts of this domain are in UP.

Guess $H$ in the unique encoding below. Check $H\le K$ by checking generators on the graph. Check membership in $\mathcal C$, $H=H^{(k)}$ and the displayed inequality with $H$ in place of $K$. Lemma 2 excludes every proper $H$. Conversely $K$ is $k$-closed since adjacency and vertex colors are determined by tuples of length at most two, padded by repetition. This recognizes exactly the stated domain. Test square order by trial division through $n$ since the order divides $n!$.

For example take $L$ to count the colors of any polynomial-time isomorphism-invariant coloring of $m$-tuples, such as stable tuple refinement starting from equality, vertex colors and adjacency. Every color is a union of orbits. The theorem allows a positive deficit. A stronger threshold is the minimum of $\max(w(a),w(b))$ over distinct prefix orbits with the same value of any fixed polynomial-time invariant of pointed graphs, with empty minimum taken as infinity. The same proof works since a merged pair must have equal invariant. For $m=k$ the basic test requires exact orbit counts.

### Two quantitative refinements

For $n\ge k$ the last term of Lemma 2 can be replaced by

$$
               \sum_{\ell=k}^m
               \left\{\begin{matrix}\ell-1\\ k-1\end{matrix}\right\}
               r_{m-\ell}(H),
$$

where braces denote Stirling numbers of the second kind. Indeed two orbits of **distinct-entry** $k$-tuples merge. To see this, take a witnessing prefix and the group element sending it outside its orbit. List its distinct entries and extend to $k$ distinct points. Matching the new tuple by an element of $H$ would match the old one. Now partition the tuples having at least $k$ distinct entries by the first position $\ell$ of the $k$th distinct entry and the equality pattern up to position $\ell-1$. Each piece is equivariantly a distinct-entry $k$-tuple followed by an arbitrary suffix of length $m-\ell$. Apply the merger argument on each disjoint invariant piece. Thus this larger threshold also yields Theorem 3.

A different sufficient test avoids computing a closure. Suppose every nonidentity automorphism moves at least $b$ points, where $2\le b\le n$. A valid lower bound for $n\ge2$ is two plus the minimum, over distinct same-color $u,v$, of the number of other vertices adjacent to precisely one of $u,v$. If the set of pairs is empty take $b=n$. Indeed an automorphism taking $u$ to $v$ cannot fix any of those distinguishing vertices.

Use the test

$$
                      2L(X)>r_m(H)+(n-b)^m .
$$

If $H<K$, Burnside's orbit count gives $r_m(K)\le\alpha r_m(H)+(1-\alpha)(n-b)^m$ with $\alpha=|H|/|K|\le1/2$. Also $r_m(H)\ge L(X)$, so passing the test requires $r_m(H)>(n-b)^m$. These inequalities contradict $r_m(K)\ge L(X)$. This is therefore another terminal for Theorem 5, with its domain determined by substituting the true $K$ in the test.

### Available closure algorithms

* If $H$ has a base of size at most $k-1$ (a tuple with trivial pointwise stabilizer), search all such tuples. Then $H$ is $k$-closed. Match the base by one element of $H$, then append an arbitrary point. The appended tuples force that same element everywhere.
* For $k=2$ one can use rank-three groups by [Skresanov](https://arxiv.org/abs/2202.03746), or abelian groups by the [Ponomarenko–Vasil'ev two-closure theorem for supersolvable groups](https://arxiv.org/abs/1912.10217). Commutation of generators tests the abelian hypothesis.
* For fixed $k\ge4$, [Ponomarenko and Vasil'ev, Theorem 1.1](https://arxiv.org/pdf/2612.38479#page=2) give an algorithm when a fixed alternating group $\operatorname{Alt}(d)$ is excluded as a section. This application uses the cited preprint. For example take fixed $d\ge25$ and require every nonabelian composition factor to have order less than $d!/2$. This is testable by the permutation-group algorithms cited there. A simple section occurs as a section of some factor, by intersecting the subgroup with a composition series and taking images in the simple quotient. Thus the exclusion holds. This includes all solvable groups.

Another consequence concerns explicitly listed partitions of ordered $k$-tuples. Testing whether a partition is the orbit partition of a $k$-closed group in $\mathcal C$ belongs to UP. Guess a group, check closure, class membership and partition equality. Any two such closed groups must both equal the full group preserving each part.

### Unique encoding

Fix the input vertex order. At row $i$ record in strictly increasing order the images of $i$ under the stabilizer of $1,\ldots,i-1$, with the lexicographically least permutation realizing each prefix. Interpret a proposed table by the group generated by its entries. Recompute its table and insist on exact agreement. Stabilizer generators and orbits are polynomial-time operations on permutation groups by [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). To minimize a coset $\pi J$, choose the least image under $\pi$ of the next point's $J$-orbit, update $\pi$ by a transporter in $J$ and replace $J$ by the point stabilizer. Transversals generate the whole group by successive coset decomposition. Thus exactly one table describes each group. Use fixed-width entries, unambiguous lengths and no surplus data throughout.

## 2. Combining pinned certificates by a gcd

**Lemma 4.** Let $H\le K$ and let $S$ be a nonempty finite $K$-set. If $K_x\le H$ for every $x\in S$, then the number of $H$-orbits in $S$ is $[K:H]$ times the number of $K$-orbits.

Indeed the $H$-orbit of $x$ has size $|H|/|K_x|$ because $H_x=K_x$. Within one $K$-orbit the stabilizer orders agree, proving the formula without normality.

At a node choose deterministically a polynomial-size list of nonempty invariant sets $S_j$ of currently unpinned vertices, for example the nonsingleton cells of stable color refinement. Require the counts of $H$-orbits in the $S_j$ to have gcd one. For every $H$-orbit in each such set take the least representative $x$ and verify recursively that the full group after giving $x$ a fresh color is $H_x$. Conjugation by $H$ yields $K_y=H_y$ for all vertices in these sets. By Lemma 4 the index divides the gcd and is one. Counts two and three suffice even when neither set is transitive.

**Theorem 5.** Fix a polynomial-time rule for these sets, a finite ordered list of terminal tests from Theorem 3 or deterministic exact group computations with polynomial cutoffs, and a polynomial node budget. The graphs admitting the resulting certificate and having square order form a language in UP, as do the corresponding nonsquare graphs.

Guess just the root table. Reject groups not preserving the current graph. At each node try the terminal tests on the claimed group in fixed order and end the branch at the first success. A deterministic full-group computation serves as a terminal test only if completed and agreeing with the claim. Otherwise apply the gcd test and recurse, rejecting empty lists or budget overruns. Compute each child group directly from its parent. All lower bounds used at terminals must be valid independently of the guess. Depth is at most $n$ since each descent pins a new vertex. Induction from the leaves proves soundness. Everything after the root guess is deterministic, so at most the full group's table can succeed.

The domain is exactly where this recursion on the true groups succeeds within budget. No polynomial bound for all graphs has been proved. Even on rigid graphs the basic test in Theorem 3 requires $L(X)>n^m-n^{m-k}$. The identity subgroup by itself cannot certify rigidity.
