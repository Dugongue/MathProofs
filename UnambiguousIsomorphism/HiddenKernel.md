# Unambiguous isomorphism from a small point stabilizer in a hidden kernel

Here is a sufficient condition for unambiguous graph isomorphism. A special case is a graph whose full automorphism group acts regularly and has a bounded number of generators. The group may be nonsolvable, with no restriction on the sizes of its simple factors. Neither its order nor a generating set is supplied. The proof also covers an unbounded number of orbits, large point stabilizers away from one point, and an exponential quotient action.

## Setting and conclusion

Use explicit finite relational structures of fixed maximum arity on $n\ge1$ points, including directed or undirected graphs and named colors. From the source $X$, a fixed deterministic polynomial-time rule provides a partition $\mathcal B$ of the domain and a solvable permutation group $\Gamma$ on the parts. Every automorphism must send parts to parts and induce an element of $\Gamma$. For example use any invariant vertex coloring and the trivial group. One part consisting of all points is always an option.

Let $G=\operatorname{Aut}(X)$ and let $K$ be the kernel of the action on parts. Fix positive constants $b,c,C$. On positive instances assume the following.

1. Within each part there are at most $b$ orbits of $K$.
2. For at least one point $x$, its stabilizer $K_x$ has order at most $c$.
3. For $d$ the minimum number of generators of $K$, one has $|K|^d\le(n+2)^C$.

The last condition holds in particular for bounded $d$, since $|K|\le cn$. It also allows arbitrary groups with $\log^2(2+|K|)=O(\log n)$ for a suitable fixed $C$, by strict subgroup growth.

**Theorem.** There is a polynomial verifier with exactly one accepting certificate on isomorphic inputs under these hypotheses and none on any nonisomorphic input. The source kernel has a unique certificate on every source satisfying the hypotheses. From that certificate one can obtain the entire source automorphism group in deterministic polynomial time. No assertion of unambiguity on isomorphic inputs outside the promise is made.

The first stage checks a guessed kernel against normalizers of bounded-index subgroups. It suffices to find a single such subgroup normal in the true kernel. The second stage lifts the action on the parts using the small number of orbits per part.

## Normalizer calculation

We spell out the algorithm used in both stages. Suppose $N$ is given by its elements with a generating tuple of length $e$, has at most $r$ orbits in each part for constant $r$, fixes the parts setwise and satisfies $|N|^e\le(n+2)^{O(1)}$. For any solvable group $\Delta$ supplied on the parts, we can obtain the full group of automorphisms of $X$ that normalize $N$ and induce an element of $\Delta$. We do not assume that $N$ is solvable.

Use a larger permutation domain

$$
 \mathcal B\times [r]\times N.
$$

In each part $B$ order the $N$-orbits and choose one point $x_{Bi}$ in each. A position $(B,i,g)$ represents $g x_{Bi}$. Excess slots are marked unused, and the occupied positions carry a binary relation of representing the same point. Pull back the given structure to occupied positions and use a separate null value on tuples involving unused positions. Repetitions cause no problem even for large stabilizers.

Use the group of permutations of these positions of the form

$$
 (B,i,g)\longmapsto
       (\delta B,\rho_B i,\alpha(g)h_{Bi}),
$$

where $\delta\in\Delta$, each $\rho_B$ is an arbitrary permutation of $[r]$, the elements $h_{Bi}\in N$ are independent, and the automorphism $\alpha$ of $N$ is common to all slots. This is a group by composition. It has polynomially many generators from the separate actions. All automorphisms of $N$ can be listed by trying images of the $e$ generators, propagating values along generator products, and testing the resulting table for multiplicativity and bijectivity.

A permutation preserving the marks, the equality relation and the pulled-back structure induces a genuine automorphism $f$ of $X$ with

$$
 f(ax)=\alpha(a)f(x)\qquad(a\in N).
$$

Conversely, a normalizing automorphism with allowed action on parts induces such an $\alpha$ by conjugation. It permutes the occupied orbits, can be extended arbitrarily on the unused slots, and its images of the chosen base points provide the required $h_{Bi}$ on occupied slots. Thus projecting the stabilizer of these colors and relations gives exactly the desired group.

### Why the lifted color stabilizer takes polynomial time

Use the block recursion of [Luks](https://doi.org/10.1016/0022-0000%2882%2990009-5) on **tuples of parts**. This is important because the group on the larger domain can have large simple factors. We include details. Use [standard permutation group algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) throughout.

For each arity impose all ordered tuple colors, retaining the previous stabilizer. At a recursive call a subgroup $M$ preserves a set $I$ of part tuples. In a coset $\sigma M$ seek the elements preserving the prescribed colors over $I$. Here $\sigma$ need not preserve $I$. Since $M$ preserves that domain, a nonempty answer is one element times the source stabilizer inside $M$. Process different $M$-orbits of $I$ successively, retaining the smaller coset after each.

For a transitive action on more than one part tuple, choose a maximal proper system of blocks, allowing singleton blocks in the primitive case. One can start with the equality partition and repeatedly join two distinct classes and all their translates, taking the equivalence closure, whenever the result is still proper. This tests polynomially many choices and leaves a primitive quotient on $m\ge2$ blocks. Its order is at most $m^a$ for an absolute constant $a$ by the [primitive group bound of Babai, Cameron and Pálfy](https://doi.org/10.1016/0021-8693(82)90323-4), since this action is a section of a solvable group. List the quotient with lifts and the kernel by orbit traversal and Schreier generators. Split the current coset by this quotient and within each piece process its $m$ blocks successively. At each return combine the successful cosets by taking one representative and generating the right subgroup from the returned subgroups and the differences from that representative. The coset property proves exactness.

At one tuple of parts, the remaining group fixes each part occurring there. On all positions within those parts the induced group has size at most

$$
 |\operatorname{Aut}(N)|\,(r!\,|N|^r)^k
$$

for arity $k$. List this image with lifts, test its elements with the current coset representative, and keep the kernel and the differences between successful lifts. This terminal computation is polynomial even when $N$ is nonsolvable. For each fixed part tuple the product of the splitting degrees $m$ on its path is bounded by the initial number of tuples, since each split reduces the current set size by that factor. Thus the products of the corresponding quotient orders are polynomial as well. More explicitly the transitive split gives at most $m^a m$ subcalls on sets of size $|I|/m$, and intransitive splits have total size $|I|$. Charging a polynomial local cost per node gives a polynomial bound. Generator lists are reduced after each step.

This proves the normalizer calculation. When the parts are individually fixed, there is no need for a primitive group bound. One can directly process the single-tuple cases.

## Checking a candidate

Guess $H$ by the sorted list of all its permutations, with unique encoding and no surplus data. Check closure, identity, inverses, preservation of $X$ and preservation of each part, so $H\le K$. Check that $H$ satisfies the three displayed structural conditions in place of $K$. The list has length at most $cn$ by the point stabilizer condition. For the generator test, if $H$ is nontrivial, enumerate tuples in increasing length up to the largest integer $e$ with $|H|^e\le(n+2)^C$. Use the first generating tuple found and reject on failure. For $H=1$ use the empty tuple.

Put $t=bc$. Under the promise on the true source, every candidate that has passed has

$$
 [K:H]\le t .
$$

Indeed let $x$ be a point with $|K_x|\le c$ and $B$ its part. Even without knowing $x$ we have

$$
 |K|=|K_x|\,|Kx|\le c |B| \le cb |H|,
$$

the last step using the candidate orbit bound. It is crucial that the small point stabilizer belongs to the true kernel, while the orbit bound in this estimate belongs to the candidate.

List the kernels of all homomorphisms from $H$ into $S_t$. Try the images of the chosen generators, propagate and check the table. This takes polynomial time since $t$ is fixed and $e\le\log_2 |H|$ for a minimum generating tuple of a nontrivial group. One of these kernels is

$$
 N_*=\bigcap_{k\in K} kHk^{-1}.
$$

Indeed restrict to $H$ the left action of $K$ on the cosets of $H$ and pad by fixed points. Its kernel is the indicated intersection, which lies in $H$ and is normal in $K$.

For every listed kernel $N$, the index $[H:N]$ is at most $t!$. It has at most $bt!$ orbits per part by splitting each $H$-orbit. Schreier generators from the chosen tuple of $H$ give at most $2e\,t!$ generators for $N$, using the tuple and its inverses. Thus the enumeration cost for automorphisms of $N$ is bounded by

$$
 |N|^{2e\,t!}\le(n+2)^{2Ct!}.
$$

Apply the normalizer calculation with $\Delta=1$ and require

$$
 N_K(N)\le H
$$

for every listed $N$. The test uses the input relations and the parts, never a supplied list for $K$. For $N=N_*$ the normalizer is all of $K$. Thus the tested inclusions force $H=K$. Conversely $H=K$ passes all inclusions. This proves that the sorted list of the true kernel is the only passing certificate under the promise.

Finally use the normalizer calculation for $N=K$ with $\Delta=\Gamma$. Since $K$ is normal in $G$, this gives the entire group $G$. Guess one isomorphism to the target, check its defining relations and require it to be lexicographically least in its coset modulo $G$. This check is deterministic by stabilizer chains, choosing each least feasible next image in the appropriate point orbit. Exactly one word survives on promised positives. The explicit isomorphism check rules out every negative.

## Two-sided comparison

If both kernels satisfy the promise and the partitions are the same named colors with $\Gamma=1$, the kernel certificates alone also suffice for exact counting, including zero. Indeed every isomorphism conjugates the source kernel to the target kernel. Unequal orders or unequal named part lists imply failure. Otherwise try the possible images of a source generating tuple in the target kernel to find an abstract group isomorphism, rejecting the comparison if none exists. Identify the kernels through one such isomorphism and use the same padded positions on both sides, with the same fixed number $b$ of slots per color. Run the lifted transporter between the two pulled-back structures. Every genuine isomorphism lifts by the same orbit argument, and every success descends. Count zero on failure and $|G|$ on success, since the original comparisons form a coset. The number of padded lifts is irrelevant.

## Scope and examples

With a single part the result gives unambiguous comparison on graphs with a boundedly generated automorphism group, boundedly many orbits and one bounded point stabilizer. This includes every regular automorphism group of bounded generator number. More generally the group can act freely on arbitrarily many orbits when a visible invariant coloring groups them in bounded batches. Neither the order of the group nor the number of orbits within each batch is specified.

For an example with a large quotient let $A$ be any finite group generated by two elements and use points $(i,\epsilon,g)$ with $1\le i\le m$, $\epsilon\in\{0,1\}$ and $g\in A$. Name each $i$ by a vertex color. Record equivalence of the first two coordinates as a binary relation. Its classes form the parts. Record separately equality of the third coordinate and the two directed relations of right multiplication by the generators within every part. Any automorphism on the third coordinates is common to all parts by the equality relation. It commutes with the right generators, so is a left translation, and every such translation works. The two parts within each $i$ can independently be interchanged. Hence $K$ is the diagonal regular action of $A$ within the parts and the quotient is $C_2^m$. The hypotheses hold with $b=c=1$. Even alternating groups of unbounded degree are available as $A$ by taking odd degree $s\ge5$, an $s$-cycle and a three-cycle on its first three consecutive entries. The successive consecutive three-cycles obtained by conjugation generate the alternating group. This follows by induction, with the first two generating $A_4$ and the alternating group on at least four letters transitive on ordered pairs of distinct letters.

The example illustrates the parameter range. The proof uses the hidden kernel only through its generators, orbits and one small stabilizer. It gives no bound of this form for arbitrary graph automorphism groups.
