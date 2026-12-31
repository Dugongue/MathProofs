# A prime-field test from the difference of two orbit counts

This chapter gives a **conditional** application of the rank-one case of [OpenAI, The arithmetic tensor curve VII](https://raw.githubusercontent.com/openai/math/main/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/README.md). We use GRH for Dedekind zeta functions, obtained by specializing the stated standard-function assertion to the trivial character over each number field. We do not certify the preprint series here. The earlier [reduction for rigid tensors](../GlobalSpecialLinearTensorIsomorphismByReductionModPrimes/README.md) works through determinant classes. The argument below uses the action on all geometric comparisons, including nontrivial finite projective stabilizers. It does not require a rational ordinary comparison oracle or a supplied transporter.

## 1. The promise and the reduction

Compare rational three-tensors by GL or by SL, in the ordinary three independent spaces of positive dimension. Clear denominators by one common multiplier. Work over $\overline{\mathbb Q}$. For GL divide the stabilizer and transporter by the two-dimensional scalar kernel
$$
               (uI,vI,(uv)^{-1}I).
$$
For SL take the actual stabilizer and transporter. Call the resulting geometric sets $A$ and $T$ respectively, using the source stabilizer. When $T$ is nonempty it is a right torsor for $A$. For GL, normalize the first nonzero matrix entries of the first and second maps to one by the unique scalar correction. The normalized triple is defined over the field of any fixed class. This also works over finite fields.

Fix a polynomial $B$ in the bit length of the two tensors. Assume $|A|\le B$. For the rational decision assume also that if $T$ is nonempty and each Galois element fixes some point of $T$, the whole group fixes a point. The following concrete **sufficient cases** can be used in place of this assumption.

* The Galois action on $A$ is cyclic, including the trivial action. The abstract group $A$ need not be abelian.
* The group $A$ is abelian and for every prime $\ell$ dividing its order the image on its $\ell$-primary part has cyclic Sylow $\ell$-subgroups.
* When nonempty, $T$ is transitive under Galois. A nontrivial transitive action has a fixed-point-free element, since the average number of fixed points is one and the identity fixes more than one.

**Theorem.** Under the analytic assumption the rational decision reduces by a bounded-error polynomial-time **nonadaptive** reduction to the corresponding finite-field tensor decision over prime fields. All questions are reductions of the input pair itself. There is no height promise on a transporter. Under just the size bound the same conclusion holds for comparison over $\overline{\mathbb Q}$. The latter assertion too is under the analytic assumption. The two decisions use opposite tails of the same sampling statistic.

In particular, under the additional hypothesis that the corresponding finite-field language belongs to $M$, each promised decision and its complement admits a bounded-error random choice of a polynomial-time **unique maximum** computation with a total output bit. The total maximum record is unique for every random string. Conditional on a correct output bit there can still be many lower-scoring records.

To verify the first sufficient case, factor both actions through a common finite quotient. Every element in the kernel of the action on $A$ acts on a nonempty torsor by a translation in torsor coordinates. Having a fixed point makes it the identity. The torsor action therefore factors through the cyclic image. A fixed point of a generator suffices. For the second case project the torsor separately to each primary part. By the same argument each projected action factors through the corresponding linear action. A cyclic Sylow subgroup fixes a point $x$ of this projected torsor. Take the list of its translates indexed by left cosets of this Sylow subgroup. Its length $l$ is prime to $\ell$. In affine coordinates sum these translates and divide by $l$ in the primary group. This affine average is independent of the origin and is fixed by the entire action. Combine the points over all primes. For example the condition works for scalar actions on products of groups of roots of unity of common exponent not divisible by eight, since units modulo an odd prime power or modulo four form a cyclic group.

## 2. An integer gap with no splitting-field degree in the denominator

For a finite Galois set $Z$ let $r_Z$ count its orbits. For every element $\sigma$ of a common finite quotient,
$$
        |T^\sigma|=0\quad\text{or}\quad |T^\sigma|=|A^\sigma|.
$$
Indeed one fixed comparison identifies the fixed sets equivariantly for this element. As the identity of $A$ is fixed, the mean of the nonnegative difference is zero exactly when every element has a fixed comparison. By the orbit counting lemma that mean is the **integer** $r_A-r_T$. Thus on every promised rational negative,
$$
           r_A-r_T\ge 1.
$$
For the geometric question the corresponding gap is simply $r_T\ge1$ on positives. These inequalities give a lower density of at least $1/B$ in the finite group for the relevant test. Using just one Frobenius conjugacy class could lose this bound.

Choose one point per orbit of each set and take its field of definition $K_i$. Degrees sum to at most $2B$. Outside a finite set of bad rational primes, reduction is injective and exhaustive on both geometric sets, and the number of rational points of each reduced set is the sum of the numbers of degree-one primes above $p$ in its orbit fields. In fact the points in one orbit are the embeddings of $K_i$, with Frobenius cycles of lengths the residue degrees at an unramified prime.

Let $L$ bound the sum of $\log p$ over bad primes, including ramification, and let
$$
           R= 2+B+L+\sum_i\log|\operatorname{disc} K_i|.
$$
Natural logarithms are used here. For either $Z=A,T$ the prime ideal theorem under Dedekind GRH gives
$$
 \sum_{\substack{x<p\le 2x\\p\ \mathrm{good}}}
     |Z^{\operatorname{Frob}_p}|\log p
 = r_Z x+O\left(\sqrt{x}\,R\log^2(2x)+ B L\right).
$$
Use [Grenié and Molteni](https://arxiv.org/abs/1312.4463) on each orbit field. Terms of norm a rational prime power with exponent at least two have underlying prime at most $\sqrt{2x}$ and total weight $O([K_i : \mathbb Q]\sqrt{x}\log(2x))$ per field. Omitted degree-one terms cost at most $BL$. All constants are effective.

Take $x$ greater than a sufficiently large fixed power of $C R$ with a sufficiently large effective absolute $C$. The error for either set is below $x/10$, and the bad-prime weight is at most $x/(100B)$. Use also the same estimate for the rational field, so the weight of all primes in the interval is between $x/2$ and $2x$. Passing from logarithmic weights to uniform prime sampling loses at most a factor two. For the rational question a positive pair fails the prime-field comparison with probability at most $1/(20B)$. On a negative pair the difference of counts has total weight at least $4x/5$ on good primes. Each term before weighting is at most $B$ and vanishes on comparing primes, so the failure probability is at least $1/(5B)$. For the geometric question use the same bounds on the **success** probability on negatives and positives respectively. Thus polynomially many independent samples with an additive accuracy smaller than $1/(20B)$ suffice. Uniform sampling uses rejection from the integer interval and deterministic primality testing, with a polynomial cutoff since prime density there is $\Omega(1/\log x)$.

## 3. Size of the primes

We justify that $\log R$ is polynomial in the dense bit length $N$, with effective bounds. For both sets write the comparison equations on matrix entries, adding inverse matrices with both inverse identities. In the ordinary case use a disjoint chart per choice of the two first nonzero positions as above, setting earlier entries to zero. For SL impose determinant equations. There are only polynomially many charts and each gives a polynomial number of integral equations in polynomially many variables of polynomial degrees and coefficient bit lengths. Expanding determinants can have many terms, but the degree and coefficient estimates are unchanged and no expansion is needed by the reduction.

By [D’Andrea, Ostafe, Shparlinski and Sombra, Theorem 2.1 and Lemma 2.8](https://arxiv.org/abs/1505.05814), the log product of primes where geometric point counts change, and the sum of absolute logarithmic point heights, are at most $2^{\mathrm{poly}(N)}$. For the height estimate use ambient affine space in arithmetic Bézout, discarding zero equations and treating a nonzero constant separately. Each chart has finitely many distinct points, including the possible empty set.

Here are details for the additional exclusions. For an algebraic coordinate $\alpha$ of degree $d$ its primitive minimal polynomial has coefficient bit lengths $O(d(1+h(\alpha)))$ by the product over conjugates and the leading coefficient formula for the absolute height. Outside the primes dividing the leading coefficient it is integral locally. For each distinct pair of points in a chart take a nonzero coordinate difference. Exclude primes of its leading and constant coefficients as well. The degree of a difference is at most $B^2$, and its height is at most the sum of the two heights plus $\log 2$. We have excluded log weight at most $2^{\mathrm{poly}(N)}$. All reductions are then defined and distinct, and the point count gives exhaustiveness.

Finally in each field choose a primitive element by an integral linear combination of the point coordinates. There are at most $\binom{B}{2}$ hyperplanes of coefficients to avoid to separate the embeddings, so coefficients in $[0,B^2]$ suffice by the grid bound. Its height has the same singly exponential bound. Multiply by the leading coefficient of its minimal polynomial to obtain an algebraic integer. The field discriminant divides the discriminant of this generator, whose logarithm is bounded by summing log upper bounds on the squared conjugate differences. This gives $\log|\operatorname{disc} K_i|\le 2^{\mathrm{poly}(N)}$. Include all ramified primes. These bounds use no equation solving at run time.

We can consequently choose $x=2^{P(N)}$ for a sufficiently large fixed effective polynomial. If a polynomial bound on $R$ itself is available, enumerating all the primes in a polynomial-size interval instead gives a deterministic nonadaptive reduction using the same frequency thresholds.

## 4. Unique maxima

For each prime query append a dummy record of score zero and shift valid scores up by one. On a positive query the unique maximum is genuine, on a negative query it is the dummy. On a fixed random tape maximize the sum of scores of one record per query. This has polynomial range and a unique maximizer, since each coordinate is optimized independently. Its output bit is the prescribed threshold decision. Use a single dummy outcome for a sampling cutoff. Flipping the bit gives the complement. This proves the $M$ consequence and makes no assertion that lower records can be recognized and discarded unambiguously.

The reduction is directed from the rational or geometric problem to prime-field questions. Its use of the analytic theorem does not by itself lower the complexity of an arbitrary instance over a particular finite field.
