# Arithmetic conditions for removing a witness multiplier

## 1. What is bounded

Let $X$ be the comparison set of two systems of dense tensors over an explicitly presented finite field. Allow named spaces, repeated and dual slots, and simultaneous equations on products of determinants. Let $H$ be the stabilizer of the source subject to the homogeneous determinant conditions. Then $X$ is empty or a coset $gH$. Write $h=|H|$, let $N$ be the order of the ambient product of general linear groups and let $L$ be its bit length. In this model $N$ is computable in polynomial time. The prime and the coefficients of a dense irreducible polynomial specify the field, and dimensions, slots and tensor entries are charged explicitly. We use the model of [Ganz, Theorem 1.1](https://hexagonmath.org/pdf/2612.09926v1).

A count is the number of binary witnesses of polynomial length accepted by a deterministic polynomial-time predicate. EP asks for count zero on negatives and a power of two on positives, including possibly one. A gap is a difference of two counts. A supported gap has no contributing paths of either sign on negatives. See [Borchert, Hemaspaandra and Rothe](https://arxiv.org/pdf/cs/9907041) and [Fenner, Fortnow and Kurtz](https://www.cse.sc.edu/~fenner/papers/gaps.pdf).

**Theorem 1.** Tensor comparison admits EP acceptance on each of the following promises.

* The order $h$ has at most one odd prime divisor. This prime may vary with the input and need not be supplied.
* All prime divisors of $h$ belong to any one fixed finite set $S$ of primes. Their exponents are independent and unbounded.
* The order lies on a polynomial list satisfying the arithmetic condition of Section 4.
* For odd field characteristic $p$, $H$ has an odd-order Hall subgroup with normal Sylow $p$-subgroup and abelian quotient by that subgroup. In characteristic two an abelian odd-order Hall subgroup suffices.

Only positive inputs need to meet the promise. Each statement gives an ordinary EP result for a uniform family guaranteed to meet its hypothesis. None requires recognizing the promised instances. There is no bound on the numbers of Sylow subgroups. In the second and third cases one also obtains signed exact tests for the possible stabilizer orders whenever the order meets the promise.

Here a Hall subgroup of odd order has index a power of two. No group of automorphisms is provided on input. An abstract group presented for isomorphism and the stabilizer of a tensor encoding of that group can have very different orders.

### Dependencies

1. For a prime $\ell\mid N$ and $0\le j\le\nu_\ell(N)$ there is a uniform gap
$$
 A_{\ell,j}=[j=\nu_\ell(h)]\,h/\ell^j .
$$
This is [the signed flag identity (2) and the local counts in Section 3](https://hexagonmath.org/pdf/2612.09926v1#page=8). There is also a supported gap for $[X\ne\varnothing]$ by Section 10 of that paper.
2. For each prime there are polynomially verified codes for a family of $\ell$-subgroups of $H$ containing all Sylow subgroups once each. A code for $P$ has two independent decorations with counts $|X|/|P|$ and $|N_H(P)|/|P|$. See [the unsigned comparison proof, Section 3](../PowerCountsAndWitnessSeparation/structure.md#3-multiplicity-from-a-normalizer-and-a-transporter). At the largest possible order $\ell^j$ the decorated count on positives is
$$
 [H:N_H(P)]\, [H:P]\, [N_H(P):P]=(h/\ell^j)^2 .
$$
There is no decoration of the first kind when $X$ is empty.
3. There is an unsigned count $f$ equal to zero off the language and $Q2^{e(h)}$ on it with $Q$ positive in FP and $e(h)=(m+1)\Omega(h)$ for a known polynomial length $m$. Here $\Omega$ counts prime factors with multiplicity. By [the scale-removal lemma](../PowerCountsAndWitnessSeparation/structure.md#4-removing-the-scale-when-the-exponent-is-accessible), a supported gap of value $2^{e(h)}$ on positive inputs suffices for EP. The lemma is pointwise and thus also applies under a promise.
4. If a verifier has polynomially many ordered score levels, no witnesses on negatives and a power of two as the count at the highest occupied level on positives, then the decision has EP acceptance. See [the score elimination theorem](../PowerCountsAndWitnessSeparation/counting.md#3-only-the-first-successful-test-needs-to-respect-the-count-promise). Lower levels may have arbitrary counts.

All guessed complete integer or field factor lists have unique sorted encodings and are verified on each relevant branch. No deterministic integer factorization algorithm is required. A trivial ambient group may be handled by direct comparison.

## 2. One varying odd prime

At score zero use two independent elements of $X$. At score $j>0$ use one of the decorated codes in item 2 for **any** odd prime and order $\ell^j$, including the prime in the witness. A positive instance with $h=2^a$ has only the score zero and its count is $2^{2a}$. If $h=2^a\ell^b$ with $b>0$, only $\ell$ contributes to nonzero scores and the top count is again $2^{2a}$. A negative input has none. The bound $j\le L$ permits item 4.

For two odd primes, taking the product of the two local top counts would leave odd factors. For example $h=168$ gives $56^2$ and $24^2$ at three and seven. A positive truth-table closure rule needs EP tests to begin with. We instead use the local signed indices as separate coordinates and remove the scale after recovering a statistic of the order.

## 3. Exact interpolation of integer-valued observations

An integer-valued polynomial has rational coefficients and takes integer values on all of $\mathbb Z^d$. For distinct vectors $u,v\in\mathbb Z^d$ put
$$
 g(u,v)=\gcd_i |u_i-v_i|,\qquad
 B(u,v)=\max\big(\{1\}\cup\{p^{\nu_p(g(u,v))}:p\mid g(u,v)\}\big).
$$

**Lemma 2.** The minimum total degree of an integer-valued polynomial equal to one at $u$ and zero at $v$ is $B(u,v)$. When this bound is polynomial, a separator evaluable by a uniform gap on GapP coordinates is obtainable in polynomial time, with no factorization of $g(u,v)$.

**Proof.** Write $B=B(u,v)$. For each $1\le k\le B$ and each coordinate take the integer
$$
 d_{i,k}=\binom{u_i}{k}-\binom{v_i}{k}.
$$
The binomial polynomials have their usual falling-factorial meaning, including for negative arguments. A prime dividing all these differences would divide $g$ by the case $k=1$. For $p\mid g$ let $a=\nu_p(g)$ and choose a coordinate where the valuation of the difference is $a$. Put $k=p^a$. In formal series modulo $p$,
$$
 (1+T)^{u_i}=(1+T)^{v_i}(1+T^{p^a})^{(u_i-v_i)/p^a}.
$$
The coefficient difference at degree $p^a$ is nonzero modulo $p$. Thus the displayed integers have gcd one. By the extended Euclidean algorithm choose integer coefficients $b_{i,k}$ with $\sum b_{i,k}d_{i,k}=1$. Then
$$
 P_{u,v}(Z)=
 \sum_{i,k} b_{i,k}\left(\binom{Z_i}{k}-\binom{v_i}{k}\right)
$$
has the required values. One can include all $k$ up to a known polynomial bound and check the gcd. Binomial values have polynomial bit length, as do the coefficients from successive pairwise gcd updates since their bit lengths grow at most additively by a polynomial at each update.

Conversely, if $p^a\mid g$, the same series identity gives equal residues modulo $p$ at every coordinate in every binomial degree below $p^a$. Any integer-valued polynomial of total degree $D$ is an integer combination of products $\prod_i\binom{Z_i}{k_i}$ of total degree at most $D$. Indeed the coefficients in this triangular basis are the corresponding iterated forward differences at zero. Hence $D<p^a$ precludes a separator. For $g=1$ a constant still cannot separate distinct points.

Finally, for a gap $Z_i=c-d'$ with $c,d'$ counts, use the coefficient of $T^k$ in
$$
 (1+T)^c(1+T)^{-d'}.
$$
Choose an increasing tuple of accepted $c$-witnesses and a weakly increasing tuple of accepted $d'$-witnesses of combined length $k$, assigning sign $(-1)$ to the power of the second length. The empty tuple is unique and no nonempty tuple is available from a zero count. This is the binomial series for the gap. It uses at most $k$ original witnesses. Integer coefficients use signs and bounded tags. This proves the uniform evaluation assertion. $\square$

**Corollary 3.** Suppose a vector of polynomially many uniform gaps takes values in a polynomial-time list of polynomially many distinct polynomial-bit vectors, with $B(u,v)$ polynomially bounded for every pair. Then for every listed $u$ its equality bit is a uniform gap. So is any prescribed polynomial-bit integer weight of the selected vector computable from the label in polynomial time.

Indeed take $\prod_{v\ne u} P_{u,v}$ and then a weighted sum over $u$. Multiplication guesses a private signed term per factor, with a product of signs, and requires only polynomial length. The empty product is one. This proof extends to a list computed from a uniquely verified transcript by using that transcript once before the sum. As with the tensor tests, a guessed invalid transcript contributes no terms. For promised families use a fixed clock and a polynomial cap on the binomial degrees and give zero on verification failure.

## 4. Arithmetic criterion for the order

For each divisor $d$ of $N$ define its vector
$$
 V(d)=\big(d,\ ([j=\nu_\ell(d)]\,d/\ell^j)_{\ell\mid N,\ 0\le j\le\nu_\ell(N)}\big),
$$
where the outer index runs over primes. The vector $V(h)$ consists of uniform gaps by item 1 and ordinary counting of elements of $H$.

For different divisors $d,d'$ consider $g=g(V(d),V(d'))$. A prime $p$ divides $g$ only if it divides both orders with the **same positive valuation** $a$. Indeed, the first coordinate forces divisibility of both or neither if the difference is zero modulo $p$. In the neither case a prime $\ell$ on which the exponents differ gives a nonzero coordinate difference modulo $p$. Unequal $p$-valuations also give a $p$-unit difference at one of the $p$ coordinates. For equal positive valuations the precise formula is
$$
 \nu_p(g)=\min\left(a,\ \nu_p(d/p^a-d'/p^a)\right).
 \tag{1}
$$
The $p$-coordinate gives the second bound. Every other difference is divisible by $p^a$ and a switched coordinate at another prime has valuation exactly $a$.

**List condition.** Given the input and the verified factorization of $N$, suppose a polynomial-time list of polynomially many distinct divisors contains $h$ whenever $X$ is nonempty. For each pair and each shared positive valuation as in (1), require
$$
 p^{\min(a,\,\nu_p(d/p^a-d'/p^a))}\le P(n)
$$
for a common polynomial $P$ of input length $n$. This is sufficient even when the number of primes grows. In particular it suffices that no two candidates share a positive valuation at any prime. For that case the interpolation uses only linear factors.

By Corollary 3 the gap weighted by $2^{(m+1)\Omega(d)}$ at the selected label has the required value on positives. Multiply it by the supported signed decision in item 1, so on negatives neither sign has any paths, including when the list misses $h$. Item 3 gives EP. This proves the third case of Theorem 1. The very same argument gives exact signed order bits whenever the list contains the true order, using the appropriate bit of $d$ as weight. The gap construction itself is total. Its bit interpretation is asserted only within the stated domain.

### Fixed prime support

Let $S$ be fixed. List every divisor of $N$ supported on $S$. There are at most $(L+1)^{|S|}$ choices. For each $p\in S$ and pair in (1), the two $p$-free parts $u,v$ satisfy
$$
 \nu_p(u-v)=\nu_p(u/v-1),\qquad
 u/v=\prod_{q\in S\setminus\{p\}} q^{b_q}\ne1,\qquad |b_q|\le L.
$$
[Kunrui Yu, *p-adic logarithmic forms and group varieties II*, Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf#page=2) gives
$$
 \nu_p(u/v-1)\le C_S\log\max(3,L)
$$
for a constant depending only on $S$. To apply that theorem, all bases are fixed rational $p$-units and the bound on the exponents can be taken to be $\max(3,L)$. One may work in the fixed field $\mathbb Q(\zeta_{12})$ with a prime above $p$, which satisfies the auxiliary root-of-unity hypotheses for every $p$. On rational numbers the prime-ideal valuation equals the rational valuation times the ramification index. All heights, local constants, degrees and numbers of bases are bounded in terms of $S$ alone. The case with no remaining base cannot give distinct orders with the same $p$-valuation.

Thus the required binomial degrees are polynomial for this fixed $S$. This proves the second case. The constant can be extremely large. This is a polynomial-time verifier bound with $S$ fixed before the input, with no uniform degree asserted as $S$ changes.

**Example.** The order of $\mathrm{GL}_3(\mathbb F_2)$ is $(8-1)(8-2)(8-4)=168$. For a single fixed order, the earlier small-index argument already suffices. For $H$ a product of $r$ copies with unknown $r$, the candidate orders $168^r$ have no repeated positive valuation between distinct candidates. Even the linear version of the interpolation works. The fixed-support theorem includes all orders
$$
 2^a3^b7^c
$$
without any relation among the exponents or any restriction on the isomorphism type. For instance a cyclic order-seven multiplication subgroup on $\mathbb F_8$ has normalizer of order $21$ in $\mathrm{GL}_3(\mathbb F_2)$. A normalizing matrix acts on its generated field by a field automorphism and the centralizer consists of the seven nonzero multiplications. Frobenius supplies all three automorphisms. Hence the direct product has $8^r$ Sylow seven-subgroups. A bound on their number would lose these examples.

### A limit of the arithmetic method

Take $d=3^r$ and $d'=3^r(3^r+1)$. Formula (1) forces degree at least $3^r$ for any integer-valued polynomial separating their index vectors. These can be stabilizer orders in the same ambient groups. Over $k=\mathbb F_{3^r}$ take two named planes. On the first fix a single nonzero vector and determinant one, leaving a unipotent group of size $3^r$. On the second use either two fixed basis vectors or a fixed endomorphism given by multiplication by a generator of the quadratic field extension as a $k$-algebra, together with determinant one. Its commutant is the extension field, and determinant on its units is the norm. The norm kernel has order $3^r+1$. The input length is polynomial in $r$ in both cases. One may use zero tables for unused slots.

This is a degree barrier for a **single integer-valued polynomial in the indicated coordinates** working on both labels. It is no hardness statement for these instances. Their groups are abelian and other certificates already suffice. Richer observations and instance-specific reasoning lie outside the obstruction.

## 5. A Hall subgroup construction with varying prime support

We prove the last case independently of interpolation. In odd characteristic $p$ guess one coded $p$-subgroup $P\le H$ and give first priority to $\log_p|P|$. On each space take the intrinsic flag obtained by repeatedly taking fixed vectors on successive quotients. Choose canonical splittings. Let $B_F$ preserve these flags, let $\pi$ project to the graded blocks and let $U$ be its unitriangular kernel. For Sylow $P$,
$$
 H\cap U=P,\qquad H\cap B_F=N_H(P),\qquad
 G=\pi(H\cap B_F)\simeq N_H(P)/P .
$$
Indeed $U$ is a $p$-group containing $P$, and the normalizer preserves the intrinsic flags. By hypothesis some Sylow $P$ is normal in an odd Hall subgroup with abelian quotient, and by conjugacy this holds for every Sylow choice. Thus $[H:H\cap B_F]$ is a power of two and $G$ has an abelian odd Hall subgroup. In characteristic two choose $P=1$ and the trivial flag by convention. Then $G=H$ and the same conclusions hold.

Use [the direct graded tests in the appendix of the signed tensor paper](https://hexagonmath.org/pdf/2612.09926v1). These give $|G\cap A^\times|$ and translate nonemptiness for a commutative reduced unital graded block algebra $A$, with unique transcripts. For a prescribed target flag, identify it with the source flag by the chosen splittings, pull back the target and adjust determinants. The proof of the graded torus test works unchanged for two different tables. It normalizes them separately, using that the unipotent factors have determinant one, and imposes equality on each successive level. This tests existence of a comparison over a prescribed graded translate without counting lifts.

Guess $A$ by its echelon basis, put $K=G\cap A^\times$ and let $R$ be the odd part of $K$. Require $A=k[R]$ over the base field $k$ by rejecting if any maximal proper unital subalgebra has the same odd part of its intersection order. This suffices because $K$ is abelian. The subalgebra list uses maximal subfield restrictions and identifications between isomorphic field factors. Give second priority to the bit length of $|R|$.

Every abelian odd Hall subgroup of $G$ occurs. Its span is reduced by simultaneous diagonalization since its order is prime to $p$, and taking the intersection cannot increase its odd part. Conversely each candidate has order dividing the odd part of $|G|$. A proper divisor has smaller bit length, so the top codes give precisely the abelian odd Hall subgroups, once each. These are conjugate. Match their Sylow subgroups one prime at a time. Both next subgroups are Sylow in the centralizer of all previously matched subgroups, so one may conjugate inside that centralizer. Thus the number of codes is $[G:N_G(R)]$, a power of two.

Finally guess the target flags of the same dimensions and a graded subspace $aA$ of maps from source to target. Use the primitive-idempotent rule of [the unsigned proof](../PowerCountsAndWitnessSeparation/structure.md#3-multiplicity-from-a-normalizer-and-a-transporter). For each field idempotent $e$ take the first echelon basis map $v_e$ with $v_e e\ne0$, put $a=\sum_e v_e e$ and check invertibility and equality of the subspaces. Require a comparison carrying the flags to these flags with graded map in $aA^\times$, using only the graded translate test.

For fixed top $P,A$ on positives, there are $[H:H\cap B_F]$ target flag tuples. For each such tuple the graded comparisons form a translate of $G$. Two of their graded maps give the same subspace exactly when their ratio lies in $K$. The number of subspaces per flag tuple is therefore $[G:K]$, a power of two since $R\le K$. These counts are constant across the top choices by conjugacy. The number of choices of $P$ is $[H:N_H(P)]$ for odd $p$, again a power of two, and one by convention in characteristic two.

Every optimal choice has a decoration on positives. A negative input admits no passing translate test at any score. Both score ranges are polynomial and can be combined by mixed radix. The product of the four counts at the top is a power of two. Item 4 proves EP. $\square$

The arithmetic proof and the Hall subgroup proof impose different hypotheses. Neither establishes unrestricted EP membership.

## 6. The public-coin upper bound

For clarity, comparison in the explicit model already has an elementary $\mathsf{NP}\cap\mathsf{coAM}$ argument without any prime restriction. Include the determinant right sides as extra coordinates. The full product of general linear groups acts on a tuple $(x,t)$ by
$$
       g(x,t)=(gx,(\chi_i(g)t_i)_i),
$$
where $\chi_i$ are the given determinant characters. Compare $(x,\mathbf1)$ to $(y,\delta)$, with $\delta$ the required right sides. Membership in NP follows by giving $g$.

For the complement, take the union of the two orbits and decorate every element $z$ by one group element stabilizing $z$. The set $Y$ of distinct pairs has size $N$ for equal orbits and $2N$ for disjoint ones, by orbit-stabilizer. It has an NP membership test given an orbit choice and a transporter. These extra proofs are outside the encoding being hashed.

Here is the set-size argument in the spirit of [Goldwasser and Sipser](https://www.cs.toronto.edu/tss/files/papers/goldwasser-Sipser.pdf). Use canonical fixed-length encodings of elements of $Y^5$. Arthur sends a uniformly random affine binary map to a range of size $R$, the smallest power of two at least $4N^5$. Merlin must give a point mapping to zero, with its membership proofs. Distinct inputs have pairwise independent uniform images by the random linear part and translation. For equal orbits the expected number of hits is at most $1/4$. For disjoint orbits the mean is $32N^5/R>4$ and the variance is at most the mean. The union bound in the first case and Chebyshev's inequality in the second give soundness at most $1/4$ and completeness above $3/4$. All bit lengths are polynomial. The public randomness is essential to this proof of the bound. It supplies no deterministic short certificate for every noncomparison.
