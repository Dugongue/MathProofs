# A square-root threshold for partial permanents

For an $n$ by $n$ matrix let $P_{n,k}$ sum the products of entries over all $k$-edge bipartite matchings. Equivalently it is the sum of the permanents of all $k$ by $k$ submatrices. No division is involved. Take $1\le k\le n$, $1<B\le B_0$ with $B_0$ fixed and $q=1-1/B$.

**Theorem.** There are positive constants depending only on $B_0$ such that the following hold.

* On the two values $\{1,B\}$, any size-$s$ nonnegative arithmetic circuit giving a factor-$K$ approximation satisfies
$$
\log K\ge c q^2 k^2/n
\qquad\text{or}\qquad
\log(s+1)\ge c q k,
\quad\text{provided }q^2k^2/n\ge C. \tag{1}
$$
* On the entire box $[1,B]^{n^2}$ a single power of a linear form, times a constant, achieves absolute log error at most $C' q^2 k^2/n$ in size $O(n^2+\log(k+1))$.
* For any fixed $K>1$, if $qk\ge A_K\sqrt n$ for a sufficiently large constant $A_K$, the optimal log size is $\Theta(q k)$ on either domain. If $qk\le a_K\sqrt n$ for a sufficiently small positive constant $a_K$, the power of a linear form suffices.

The constants leave a gap in the transition window. For example, at $B=2$, a factor-two approximation for $k$ a sufficiently large constant times $\sqrt n$ has size $\exp(\Theta(\sqrt n))$. A sufficiently small constant gives polynomial size. The result also holds for complete $r$-partite $r$-uniform matchings with $n$ vertices per part and for complete $r$-uniform matchings on $rn$ vertices, for any fixed $r\ge2$. Replace the input size in the upper bound by the number of edges.

## 1. The lower bound for dispersed partial matchings

We detail the changes to [the two-weight theorem](TwoWeights.md), keeping the same circuit model. For any simple $r$-uniform hypergraph on $rn$ vertices consider a nonnegative distribution on matchings of **exactly** $k$ edges. A sufficient condition is
$$
\max_M \Pr(M)\le e^{Ak}(k/n^r)^k. \tag{2}
$$
This scale takes the choice of the covered vertices into account. For the complete partite family there are $\binom nk^r(k!)^{r-1}$ matchings. Using $\binom nk\ge(n/k)^k$ and $k!\ge(k/e)^k$ proves (2). The complete nonpartite family contains this many as well.

Here are all the changes needed for the proof.

1. The expansion, correlated-bit estimate (3) and moment bound at the anchor use only disjointness. They are unchanged.
2. For $|L|\le\eta n^r$ the number of matchings having at least $j=\lceil k/8\rceil$ edges in $L$ is at most
$$
\binom kj (\eta n^r)^j ((rn)^r)^{k-j}/k!.
$$
Indeed order the edges, mark any $j$ of the required positions, ignore compatibility in the upper count, and divide by the $k!$ orders. By (2) the probability is at most $(2er^r e^A)^k\eta^{k/8}$. Choose $\eta$ small enough to obtain $e^{-(2+\log B_0)k}$. The independent-bit mean divided by the all-ones value is now $((1+B)/2)^k\ge B^{k/2}$. Thus the anchor and suppression proof gives
$$
\mathbb E_H u^{|S\setminus L|}\le 8K^2 e^{-7 k q/64}
$$
with the same $u=1/(64B_0)$, using $k$ in place of $n$ in the weight estimates.
3. Keep the activity **count** threshold $\alpha n$, with $\alpha,J$ chosen from this $\eta$ as before. Set the activity **probability** threshold to $p=\kappa q k/n$. The gate traversal, context construction, second moment and extraction bound (7) are unchanged. If there were $J$ broad records then the auxiliary union would have expected excess at least
$$
rn p^2/\binom J2
= r\kappa^2 q^2 k^2/(n\binom J2).
$$
This contradicts (7) when $\log K\le c_0q^2 k^2/n$ for small $c_0$ and $q^2 k^2/n$ sufficiently large.
4. The union of preferred sets still has at most $\eta n^r$ edges. Outside it the expected number of marks is at most $2Jr\kappa q k+C_2(1+\log K)$. Since $q^2 k^2/n\le qk$, the same Jensen comparison bounds the selected record mass by $\exp(-qk/32)$ after adjusting constants. Its inverse-polynomial lower bound in circuit size gives (1).

This proves the lower bound, including for nonuniform weights satisfying (2).

## 2. A power of the mean

Let $m$ be the number of edges and $N_k$ the number of matchings in either complete family. Put $\bar x=m^{-1}\sum_e x_e$. The approximant is
$$
F_k(x)=N_k\bar x^k.
$$
Its constants can be built into the circuit. We prove
$$
\left|\log\frac{P_{n,k}(x)}{F_k(x)}\right|\le C_r(B_0) q^2 k^2/n. \tag{3}
$$
Here the notation $P_{n,k}$ also denotes the corresponding complete hypergraph polynomial.

### Short matchings

Suppose $k\le n/2$. Let $Z_i$ be the average product of the weights of a uniform $i$-matching, with $Z_0=1$. For an $i$-matching $M$ let $A_e(M)$ indicate that edge $e$ is disjoint from $M$. The fraction of available edges
$$
f_i=m^{-1}\sum_e A_e(M)
$$
is independent of $M$. It is $(1-i/n)^r$ in the partite case and $\binom{r(n-i)}r/\binom{rn}r$ otherwise. For $i<k\le n/2$ both are bounded below by a positive constant depending only on $r$, as is seen directly from the product of the $r$ ratios.

Use the law on $i$-matchings proportional to their weight product and put $p_e=\mathbb E A_e$. Appending a uniform available edge to a uniform $i$-matching produces a uniform $(i+1)$-matching because each has exactly $i+1$ predecessors. Hence
$$
Z_{i+1}/Z_i=(mf_i)^{-1}\sum_e p_e x_e,\qquad m^{-1}\sum_e p_e=f_i. \tag{4}
$$

For any two vertices in one part, or any two vertices in the nonpartite case, swapping them changes at most two matched edges and changes the weight by a factor at most $B^2$. The probability under the tilted law that a given vertex is covered is therefore at most $B^2 i/n$, by comparison with the average coverage in its part or in the full set.

For two edges $e,e'$ take a permutation mapping $e$ to $e'$ made of at most $r$ disjoint transpositions, one in each part when appropriate. In the nonpartite case pair the two set differences. Compare $p_e$ and $p_{e'}$ by transporting the sum over $M$. The weight ratio lies between $B^{-2r}$ and $B^{2r}$, and equals one unless some moved vertex is covered. By the previous paragraph
$$
|p_e-p_{e'}|\le (B^{2r}-1)2rB^2 i/n\le C_r(B_0) q i/n.
$$
In particular $|p_e-f_i|$ has the same bound. Subtract $\bar x$ in (4). The deviations sum to zero, so we may replace $x_e$ in the difference by $x_e-1$. This supplies the second power of $q$, since $B-1\le B_0 q$. Thus
$$
|Z_{i+1}/Z_i-\bar x|\le C_r(B_0)q^2 i/n.
$$
Both quantities compared are at least one. Taking logs and summing over $i$ proves (3).

### Longer matchings

For $k>n/2$, write $\ell=\log B\le B_0 q$. Generate an ordered uniform matching by taking the first $k$ entries of each of $r$ independent uniform permutations, aligning the positions in the partite case. In the nonpartite case use the first $rk$ entries of one permutation of all vertices, grouped into blocks of size $r$. Write $Y$ for the sum of the log weights. Each selected edge is marginally uniform. A transposition changes at most two terms of $Y$, by at most $2\ell$ in total.

Expose the selected positions successively. Two choices at one exposure admit paired completions by swapping the two proposed entries. Thus each martingale increment has conditional range of length at most $2\ell$. For a centered variable with range length $a$ the log moment generating function at one is at most $a^2/8$, by integrating the tilted variance bound $a^2/4$ twice. Iteration and Jensen give
$$
0\le \log Z_k-\mathbb E Y\le rk\ell^2/2.
$$
Applying the same single-variable bound to the log weight of a uniform edge yields $0\le k\log\bar x-\mathbb E Y\le k\ell^2/8$. Their difference is $O_r(k\ell^2)$, which implies (3) since $k>n/2$.

## 3. A size upper bound for higher accuracy

For any multilinear polynomial with nonnegative coefficients and degree at most $k$, sample monomials independently according to the normalized coefficients. Multiply the empirical mean of their values by the all-ones polynomial value. At any given corner the sampled values divided by $B^k$ lie in $[0,1]$ and have expectation at least $B^{-k}$. The multiplicative Chernoff bound gives failure probability at most $2\exp(-T\epsilon^2 B^{-k}/3)$ for $T$ samples and relative error $\epsilon\le1/2$. This form follows by bounding each exponential moment by the chord between zero and one. Therefore $O((m+1)\epsilon^{-2} B^k)$ samples suffice by a union bound over $2^m$ corners. Each of the two comparison differences is multilinear, so coordinatewise interpolation extends the inequalities to the full box.

There exists a single circuit of size $O((k+1)(m+1)\epsilon^{-2} B^k)$ by hardwiring such a sample. This is a nonuniform existence assertion. For fixed factor $K>1$ choose $\epsilon$ so that $[1-\epsilon,1+\epsilon]\subseteq[1/K,K]$. Since $\log B\le B_0 q$ and $m\le(rn)^r$, the log size is $O(qk+\log n)$. Now (1) and (3) give the stated regimes.

In particular when $qk/\sqrt n\to\infty$, the optimal absolute log distortion at polynomial size is $\Theta(q^2 k^2/n)$ for these complete families, allowing a polynomial budget large enough for the power of the mean.
