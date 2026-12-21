# A strict hierarchy of adaptive query budgets between complete problems

Fix integers $d\ge2$ and $k\ge1$. There are languages $A,B$ in deterministic $O(n^d)$ space, both PSPACE-complete under ordinary deterministic logspace many-one reductions, such that

* $k+1$ parallel queries to $B$ give $A$ exactly in linear time by parity.
* Every deterministic multitape procedure using at most $k$ adaptive queries, at most $n^d$ advice bits and time $o(n^{2d}/\log^2(n+2))$ has absolute advantage at most $2^{-\Omega_{d,k}(n)}$ for $A$ at all sufficiently large lengths, uniformly over the advice.

The distribution is uniform on all strings of the input length. The constants in the exponent may depend on the fixed budgets. There is no length-preservation or injectivity restriction on the queries. They are written explicitly. The result concerns queries to the specified target. Both languages allow ordinary polynomial-time many-one reductions to one another by completeness.

The construction uses the two-tape clock, signing lemma and sparse padding in [the one-query proof](Lifting.md). For several queries one must control products with collisions and widely different output lengths. We process dyadic bands in increasing order, retaining bounds on every unfinished coefficient.

## 1. Terms of a reduction

Use signs as answers. Enumerate the clocked simulations of Section 2 of the one-query proof, running all constantly many possible reply paths. For each fixed eligible program the simulation includes its behavior eventually, for all advice. Enforce the clock and query bound also on hypothetical branches, giving default answers on failure. This preserves any legal actual execution. Use read-only advice, recording queries by copying the transitions of the simulated query tape. With fixed $k$ copying even the entire tape at each call is linear in the clock. As in that proof one can compare query words on two simulated paths, inspect any addressed bit, or determine their lengths, in space $O(n^d)$ by applying Williams's theorem to the clocked operations. There are $2^{O(n^d)}$ descriptions, and query lengths are bounded by a fixed $P(n)=O(n^{2d})$.

For a given reply path the indicator that it occurs is the product of $(1+\sigma B(y))/2$ over its queries and stipulated replies $\sigma$. Expand and multiply by the path output bit in sign notation. Summing paths gives constantly many terms of the form

$$
 c(x)\prod_{y\in Q(x)} B(y)
$$

with a fixed denominator dividing $2^k$, suppressed below. The numerator $c$ is a ternary function of the simulation alone, zero for unused paths. Delete even repetitions of a word. In particular $Q$ has at most $k$ distinct words. No actual oracle values are needed to form the terms.

## 2. Target format and source signing

Use a fixed-width prefix for a tag $i=0,\ldots,k$, and write $y=iz$ for a valid query. Invalid tags or too short words give the constant sign one. Set

$$
 B(iz)=h_i(z)\quad(1\le i\le k),\qquad
 B(0z)=A(z)\prod_{i=1}^k h_i(z).
$$

On the sparse padded acceptance strings $z$ of the one-query proof set every $h_i(z)=1$ and prescribe the padded answer for $A(z)$. We can use just $p=\lfloor |z|^{1/(4d)}\rfloor$ arbitrary payload bits followed by zeros, with bounded small lengths handled separately. These exceptions through query length $P(n)$ number $2^{O(\sqrt n)}$. Both languages are complete by the same unary-space padding, using tag zero for the target. The full product on a fixed $z$ is always $A(z)$.

Partition positive tail lengths into bands $[l,2l)$ for powers of two $l$. Treat length zero separately as short. For source length $n$ declare a band short when $l<n/(128k\cdot 4^k)$. For a term group inputs first by their **entire list** of short and exceptional queries, ignoring invalid words. Use canonical sorted lists. There are at most $2^{n/(32\cdot 4^k)}$ such groups for large $n$ since each short tail has length below $n/(64k\cdot4^k)$, and exceptional words contribute only $O_k(\sqrt n)$ bits to the description of a list. Their answers multiply to one constant sign per group, which can be left unevaluated.

For each other tail $z$ record the subset of queried tags. Its incidence vector maps over the binary field to the monomial in the $k$ formal signs $h_i(z)$ after substitution. The kernel consists of zero and the all-ones vector. The latter is excluded by the query budget. Thus every such tail occurs in the monomial. Given the monomial, at most $2^k$ lists of tags are possible, using at most one complementary choice per tail. The additional factors $A(z)$ from tag zero are determined by those lists.

Choose $A$ by the weighted signing lemma of the one-query proof, using as rows $c$ restricted to every fiber of the **full** valid query list for every term and simulation. A fiber can be named by a representative input. Equality of lists uses a constant number of comparisons of simulated strings, so the space bound holds even for long words. Overwrite the sparse acceptance strings. For $N=2^n$, the resulting sums of $c(x)A(x)$ on individual fibers, divided by $N$, have magnitude at most

$$
 n^{O(1)} N^{-1/4}+2^{O(\sqrt n)}/N.
$$

By the kernel observation, when coefficients for identical formal monomials are combined their magnitudes are at most $2^{-n/5}$ for large $n$, even allowing the unevaluated signs $A(z)$. In each short-list group their absolute sum is at most its mass, the number of inputs in that group divided by $N$. Empty groups can be discarded.

## 3. One band at a time

Subdivide the groups further by the sorted list of distinct remaining bands, at most $k$ of them, at a multiplicative cost polynomial in $n$. This does not split full fibers or interfere with the kernel argument. Put $\delta_j=1/(5\cdot 4^j)$. After $j$ of a group's bands have been assigned, require that every coefficient indexed by an exact remaining list of tagged queries have magnitude at most $2^{-\delta_j n}$. Their absolute sum remains at most one. This invariant is a mathematical bound. The construction does not have to evaluate the factors $A(z)$ at future long tails.

At the current band $[l,2l)$ consider each group using it and each fixed **exact list of future tagged queries** in that group. Drop the common unevaluated future factors. What remains is a multilinear polynomial $F$ of degree at most $k^2$ in the signs of this band. Its coefficients have absolute sum at most one. For this assertion and the induction, maintain the coefficient bound indexed by **exact lists** at the remaining bands, combining complementary tag patterns only when their band is processed. Thus at initialization the full fiber bound suffices. After combining current complementary patterns the largest coefficient before assigning this band is at most $2^k 2^{-\delta_j n}$, hence

$$
 \|F\|_2^2\le 2^k 2^{-\delta_j n}
$$

under independent signs, by orthogonality of distinct sign monomials. Requiring $|F|\le2^{-\delta_{j+1} n}$ gives exactly the next bound on the chosen future list, with no future answers needed. More explicitly, the list-indexed version is the invariant used throughout, including when different lists would define the same formal monomial. At the end there is just the empty list.

Here is a seed satisfying every such requirement at the current band. The number of tests is at most $2^{C l^d}$ for a fixed $C$, since $n\le C_k l$, and the group and future list can be specified by a representative input. Take $j$ separately for each test and set $p=\lceil D l^d/n\rceil$ with a sufficiently large constant $D$. Relevant $n$ satisfy $l\le P(n)$, so $\log p=O_{d,k,D}(\log n)$. By the Boolean hypercontractive inequality,

$$
 \mathbb E F^{2p}\le (2p-1)^{k^2p}\|F\|_2^{2p}.
$$

For completeness the scalar inequality $\big((a+b)^{2p}+(a-b)^{2p}\big)/2\le(a^2+(2p-1)b^2)^p$ follows by comparing coefficients, using the successive ratios of $\binom{2p}{2i}/\binom pi$. Split a polynomial as $G+xH$ in the last sign, apply this inequality and the triangle inequality in $L^p$, obtaining $\|F\|_{2p}^2\le\|G\|_{2p}^2+(2p-1)\|H\|_{2p}^2$. Induction on variables proves the displayed estimate.

Use signs of bias at most $2^{-E l^d}$ from a seed of length $O_E(l^d)$ as in [the signing lemma](Checkpoints.md), numbering the at most $k2^{2l}$ positions injectively. The moment changes by at most the bias since the absolute coefficient sum in the power is at most one. Markov's inequality bounds the probability of violating the next threshold by

$$
 2^{p(k^2\log_2(2p-1)+k-\delta_j n/2)}
 +2^{-E l^d+2p\delta_{j+1}n}.
$$

Choose $D$ so $\delta_k D/4>C+2$, then $E$ so the second exponent is below $-(C+2)l^d$ for large $l$, using $pn\le Dl^d+n$. The first exponent is at most $-\delta_k pn/4$ eventually. A union bound proves existence.

Search all seeds, taking the first passing one or a default if none exists. Finite initial failures affect only bounded source lengths because every band left after short-list grouping grows at least linearly in the source length. By induction on bands, for all sufficiently large source lengths the tests can be met. To avoid any dependence of the cutoff on previous defaults, impose tests **only for source lengths above a fixed threshold** where the initialization, moment and union estimates all hold, with all participating bands above their required thresholds. Such a constant exists by the uniform estimates. Below it impose no tests.

For a specified seed compute each test by enumerating the source inputs, retaining those matching the representative's short list, band list and exact future list. Evaluate only the signs of processed and current bands, including their tag-zero $A$ factors, and $A$ on the source input. Recover these tails by probing the simulation. Comparisons of longer words use equality tests, never storage of the words. All loops and sums fit in $O(l^d)$ space. Thresholds are checked by fixed integer powers since the $\delta_j$ are fixed rationals. Rebuild earlier band seeds in increasing order and keep them. Their total size is $O(l^d)$ by geometric summation. The first signing never consults the band seeds. Hence evaluating $B$ has the claimed space bound.

Finally sum over groups. There are at most $2^{\delta_k n/2}$ groups including the polynomial band factor for large $n$, and each final coefficient is bounded by $2^{-\delta_k n}$. The constant number of terms and suppressed fixed denominators preserve exponentially small advantage. This proves the theorem.

The proof relies on the signing and simulation facts proved or cited in the linked companion notes. For the general moment method see [O'Donnell, Analysis of Boolean Functions](https://arxiv.org/abs/2105.10386). The exponentially small advantage concerns time- and advice-bounded reductions to this chosen target. It does not separate P and PSPACE.

