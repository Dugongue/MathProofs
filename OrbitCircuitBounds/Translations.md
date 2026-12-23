# One partial orbit problem for both signed-sum obstructions

The [signed-sum theorem in Part II of Claude's paper](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/statements.tex) rules out simultaneous low overhead for look-ups and translations. Here both become the same question about an elementary abelian group acting on colored sets. We measure the length of a shared description. Expanded copies of the same coloring are not charged as separate input data.

For $K=\mathbb F_2^p$ use $l$ factors of $K\times\mathbb F_2$. Factor $i$ acts by $(g_i,h_i)$. Give it the following disjoint sets of points.

* On $p$ pairs the bits of $g_i$ swap the respective pairs.
* On an arbitrary number of copies of $K$ it translates by $g_i$.
* On a copy of $K\times\mathbb F_2$ it translates by $(g_i,h_i)$.

Additionally a single pair shared by all factors is swapped by $\sum_i h_i$. This is a permutation action since the swap exponents add. Colorings are binary. Ask whether a source coloring can be moved to agree at all specified target points, allowing wildcards elsewhere. Pin $g_i$ to any supplied address by starting its pairs at $(1,0)$ and prescribing their orientations. We consider the following two formats, a restriction of this same action.

1. One factor, $S$ full ordinary copies of $K$ with input source and target arrays, all other points except address pairs ignored. Charge $B=S2^p$.
2. $l=2^m$, $m\ge p$, no ordinary copies, one common binary table on the doubled copy repeated for every factor. Require color one at $(0,0)$ of every doubled target. Pin the shared pair, initially $(1,0)$, to orientation $b$. Charge $B=p2^m$.

In each format the actual bits supplied, including addresses, are $O(B)$. A signed sum of size $s$ is $2^{-e}\sum_{y\in\{0,1\}^z}\sigma(x,y)$ with $0\le e\le z\le s$ and a size-$s$ Boolean circuit encoding zero or a sign in two bits.

**Theorem.** There is $\alpha>0$ such that for every sufficiently large multiple $p$ of 129, one cannot choose even one $S\ge1$ and one $m\ge p$ for which both formats admit signed sums of size at most $\theta p^\alpha B$ and pointwise error at most $2^{-\theta B}$ for every positive integer $\theta$.

**Proof.** Format 1 is exactly the translation test, since the prescribed address is the only possible shift. In format 2 write a ternary table entry as $f(a)=v_a(-1)^{s_a}$ with $v_a$ a bit. Color $(a,h)$ by $v_a[h=s_a]$, costing $O(2^p)$ gates once. The pins force $g_i=a_i$, so the specified doubled target reads this color at $(a_i,h_i)$. If any entry is zero both shared orientations fail. Otherwise all $h_i$ are forced and the shared orientation records precisely the parity of the signs. The difference between the yes indicators at orientations zero and one is therefore $\prod_i f(a_i)$.

Use accuracy parameter $\theta+1$ in both approximations. To subtract two signed sums with guess lengths $z_i$ and normalization exponents $e_i$, put $e=\max e_i$. In branch $i$ allow $e-e_i$ additional free bits and require all unused bits to vanish in a common guess register of length $\max_i(z_i+e-e_i)$, plus a branch bit. Use exponent $e$ and negate the second branch. This costs linear overhead, including the zero tests, and the error is at most $2^{1-(\theta+1)B}\le2^{-\theta B}$. The two original tasks would now both have overhead $O(p^\alpha)$. Choosing $\alpha$ below the cited exponent contradicts the signed-sum theorem for large $p$.

This conclusion uses the source's obstruction to halving universal signed sums, before the passage to ordinary circuit predictors. It concerns simultaneous overhead with arbitrary requested precision. It does not give a lower bound for each format separately or for expanded coloring length.
