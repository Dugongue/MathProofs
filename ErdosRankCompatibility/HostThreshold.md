# How many host families can test all infinite patterns?

For positive compact $K\subset[0,1]$, bounded nonempty $A\subset\mathbb R$ and $t\ne0$, write
$$
 B_K(tA)=\{x:x+t A\subset K\}.
$$
Even an uncountable family of hosts can admit the same sequence with large translation sets in every member. We give an exact threshold, in terms of a classical cardinal of the continuum, for reducing translation measure to zero. We also give an equivalent statement about randomized constructions.

Write $g\le^* f$ if $g(i)\le f(i)$ eventually. The bounding number $\mathfrak b$ is the least size of a family in $\mathbb N^{\mathbb N}$ with no common eventual upper bound. See [Blass, Combinatorial Cardinal Characteristics of the Continuum](https://doi.org/10.1007/978-1-4020-5764-9_7). It is uncountable, since diagonal maxima bound countably many functions. No hypothesis on the size of the continuum is needed.

Use the distance $d(K,H)=|K\triangle H|$, identifying hosts at distance zero only for the purpose of measuring compactness. This is the $L^1$ distance of indicators. The embedding conclusions concern the actual sets.

**Theorem.** The following three minima are all $\mathfrak b$.

1. The number of positive compact hosts needed so that for every bounded infinite $A$ some host in the family has $|B_K(tA)|=0$ for all $t\ne0$.
2. The number of totally bounded families of positive compact hosts whose union has the same property.
3. The number of probability laws on positive compact hosts required so that for each bounded infinite $A$, some law gives positive probability to having $|B_K(tA)|=0$ for every $t\ne0$.

In the last minimum the hosts have the Hausdorff Borel structure. All upper bounds can use hosts of length greater than $1-\epsilon$ for any fixed $\epsilon>0$. In all lower bounds one can demand that $A$ be a convergent sequence together with its limit, drawn from any prescribed infinite sequence of distinct positive terms tending to zero, with successive ratios below any prescribed positive envelope.

In particular a single random host law fixed independently of the pattern, even with arbitrarily dependent holes, almost surely admits large translation sets for one common sequence. A positive answer to the full Erdős similarity conjecture would require at least this many families even if one asked only for one witness per pattern. The upper bound here concerns null translation sections. It does not give a family attaining emptiness.

## Lower bound, including uniformity under perturbations

For a totally bounded family $\mathcal F$ put
$$
 \omega_{\mathcal F}(r)=\sup_{K\in\mathcal F,\ |s|\le r}|K\triangle(K+s)|.
$$
This tends to zero by a finite $L^1$ net and continuity of translations on $L^1$. Choose an integer $g_{\mathcal F}(i)$ with
$$
 \omega_{\mathcal F}(i\,2^{-g_{\mathcal F}(i)})\le 2^{-3i}.
$$
For fewer than $\mathfrak b$ such families choose a common eventual bound $f$, increasing to infinity. Put $\beta_i=2^{-f(i)}$. For each of those families, separately, we have
$$
 \lim_{t\to0}\sup_{K\in\mathcal F,\ |u_i|\le\beta_i}
 \left(|K|-\left|B_K(t\{0,u_1,u_2,\ldots\})\right|\right)=0.
 \tag{1}
$$
Indeed the loss is at most the sum of the translation moduli at $|t|\beta_i$, by a union bound. For $|t|\le1$ the tail is dominated by $\sum_i2^{-3i}$ beyond the family's eventual cutoff. Every fixed initial segment costs a quantity tending to zero uniformly. One can also replace the upper bounds by $C\beta_i$ for any fixed finite $C$.

Choose $u_i$ recursively along the specified sequence below $\beta_i$ and the additional ratio bounds. This one pattern defeats all the families for both the nullity and the emptiness requirement. The threshold for sufficiently small dilations may depend on the host. If host lengths are bounded below uniformly within a family, it can be chosen uniformly there.

**Perfect patterns.** The same three minima hold even when the patterns are required to be perfect Cantor sets. Take $u_{i+1}<u_i/4$ and form the compact set of all infinite subsums $\sum_i e_i u_i$ with $e_i\in\{0,1\}$. The map from binary paths is continuous and injective since every term dominates the sum of its successors. At step $i$ we add a translate by $t u_i$ of the finite set of earlier subsums. The extra loss of bases is bounded by $2^{i-1}\omega_{\mathcal F}(|t|u_i)$ by the union bound over earlier subsums. These bounds are summable in the tail, uniformly for $|t|\le1$, and each fixed term goes to zero uniformly in the family. The finite subsums are dense in the full pattern, so compactness of each host passes the tests to all subsums. One may require zero Hausdorff measure for any prescribed gauge by shrinking the $u_i$ further, since $2^i$ intervals of length $2u_{i+1}$ suffice after step $i$. The matching upper bound below already includes every infinite bounded pattern.

Each probability law is carried by a countable union of totally bounded families. Indeed the map $K\mapsto1_K$ into $L^1$ is Borel by approximation with $(1-n\,\mathrm{dist}(\cdot,K))_+$ on the unit interval, and Borel probabilities on the separable complete space $L^1$ are tight. Pull back compact subsets of arbitrarily high probability. Multiplication by a countable cardinal preserves the strict bound below $\mathfrak b$. Thus (1) also defeats fewer than $\mathfrak b$ laws with probability one for each law. For measurability of the event in the theorem, first close $A$. Over compact dilation bands the translation sets have a closed graph and a uniform bounded range, so their lengths are upper semicontinuous by outer regularity. The maximum length on each such band is upper semicontinuous as well. Use countably many bands.

## Matching upper bound

Take an unbounded family of size $\mathfrak b$ consisting of strictly increasing functions $f$ (increase functions pointwise if needed). For each one use the summable weights
$$
     p_j=2^{-j/3}+\sum_{k\ge1:\ f(k)=j} k^{-2}.
$$
The [covering series theorem](../ErdosTranslationSeries/CoveringSeries.md) provides a compact host of the required length making all nonzero translation sections null simultaneously for every pattern with
$$
               \sum_j p_j N(A,2^{-j})=\infty,
$$
where $N(A,r)$ counts covering intervals of length $r$. For an infinite bounded pattern let $g(k)$ be the first resolution index at which this count reaches $k^2$. It exists by considering any $k^2$ distinct points. Some $f$ exceeds $g$ infinitely often. Each such index $k$ contributes at least one through the corresponding spike, proving divergence. This gives the first upper bound. Singletons and point masses give the other two.

In particular no countable union of $L^1$-precompact families can supply avoiding hosts for every rapidly decreasing pattern.
