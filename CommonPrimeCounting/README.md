# Intersecting counting oracles by common prime powers

## Results for named classes

Use EP for nondeterministic polynomial time with zero accepting paths on no inputs and a power of two (including one) on yes inputs. MNP uses instead a positive Mersenne number $2^j-1$. See [Borchert, Hemaspaandra and Rothe](https://eccc.weizmann.ac.il/report/1996/045/) and [Cox and Pay](https://eccc.weizmann.ac.il/report/2018/166/download/). These are promises on the machine on **all** inputs. GapP consists of differences of two #P functions. SPP consists of languages whose zero-one characteristic functions are in GapP, as in [Fenner, Fortnow and Kurtz](https://doi.org/10.1016/S0022-0000(05)80024-8). For a prime $p$, membership in $\mathrm{Mod}_p\mathrm P$ means nonzero acceptance count modulo $p$ exactly on yes inputs. Class oracles allow an arbitrary fixed language in the indicated class, queried adaptively.

**Theorem 1.** The following are unconditional identities.

$$
\begin{aligned}
 \mathrm{GapP}^{\mathrm{EP}}\cap\mathrm{GapP}^{\mathrm{MNP}}&=\mathrm{GapP},\\
 \mathrm{SPP}^{\mathrm{EP}}\cap\mathrm{SPP}^{\mathrm{MNP}}&=\mathrm{SPP},\\
 \mathrm{Mod}_p\mathrm P^{\mathrm{MNP}}&=\mathrm{Mod}_p\mathrm P\quad\text{for every fixed prime }p,\\
 \mathrm{Mod}_p\mathrm P^{\mathrm{EP}}&=\mathrm{Mod}_p\mathrm P\quad\text{for every fixed odd prime }p.
\end{aligned}
$$

The modular identities still hold with the indicated oracle class $\mathcal C$ enlarged to $\mathrm{SPP}^{\mathcal C}$. All identities hold relative to every common base oracle available to all machines. In particular $\mathrm{EP}\cap\mathrm{MNP}\subseteq\mathrm{SPP}$, even when the two accepting computations bear no relation to one another.

**Theorem 2.** For polynomially listable length-dependent target sets there is an exact criterion for the first two types of identity to hold relative to every base oracle. The obstruction is a superpolynomial **common prime power** across the lists, allowing different query lengths. The modular identity for intersections has the same criterion restricted to the selected prime. The precise quantifiers appear below.

**Theorem 3.** There is a recursive oracle $O$ such that

$$
 \mathrm{FewP}^O\subsetneq \mathrm{EP}^O\cap\mathrm{MNP}^O
 \subseteq \mathrm{SPP}^O.
$$

Section 9 of the cited 2018 Cox–Pay report states an equality of the middle intersection with UP in the ordinary setting. Requiring a *single machine* to meet both promises would indeed force exactly one accepting path on yes inputs. Language-class intersection allows different machines. The oracle example rules out this inference as a relativizing argument. It does not refute an unrelativized equality.

## Counting tools

We use signed path weights $+1,-1,0$. This describes GapP by counting positive and negative leaves separately. Polynomial products multiply signs on sequential independent branches. Sums over polynomial-length strings use a preliminary guess of the string. Polynomial-time computable integer constants of polynomial bit length are realized by branching over an interval and using a common sign. These arguments also work with any fixed oracle. For a #P count $g$ and a polynomially bounded nonnegative $k$, the function $\binom{g}{k}$ is a #P count by guessing a strictly ordered list of $k$ accepting paths, using unique padded path descriptions.

Modulo $p$ the same signed operations are available to ordinary counts since a negative sign can be replaced by $p-1$ copies. If $h$ tests membership by nonvanishing, $h^{p-1}$ represents the characteristic function modulo $p$. Given such a representation, simulate an oracle call by guessing the answer and multiplying by the representation for yes or one minus that representation for no. For each outer path, only the correct transcript has nonzero total weight modulo $p$, and its weight is one. This works also for arbitrary signed outer computations, and justifies the enlargement to $\mathrm{SPP}^{\mathcal C}$ whenever the inner oracle admits such a representation. Unused answer slots can be forced to a unique default.

For exact simulation suppose, for every query of length at most $m$, a signed computation gives $D\chi$ where $\chi$ is its characteristic value and $D$ is a positive polynomial-bit integer depending only on $m$. Use weights $D\chi$ and $D-D\chi$, and pad unused query slots with weight $D$. With $q$ slots this produces $D^q$ times the requested GapP oracle function. All length and query bounds may be chosen polynomial in the outer input length.

## Proof of Theorem 1

For each oracle machine choose a polynomial bound on the bit length of all its counts through the maximum query length. Let $T$ list every allowed positive value through that bit bound. Put $D=\prod_{a\in T}a$. If $g$ is the machine's accepting count, the expression

$$
 D-\prod_{a\in T}(a-g)
$$

equals $D\chi$. Thus a function in the first intersection has two GapP multiples with polynomial-time computable scales, one a power of two, one odd. Their greatest common divisor is one. The extended Euclidean algorithm supplies polynomial-time computable signed coefficients expressing one as a linear combination. Applying this combination recovers the exact function in GapP. Apply the result to characteristic functions for SPP. Reverse inclusions ignore the oracle.

For EP and odd $p$, the count is already nonzero modulo $p$ on yes inputs. For MNP the case $p=2$ is immediate. For odd $p$, write $e$ for the multiplicative order of two modulo $p$. If $e$ does not divide $j$, then $p$ does not divide $2^j-1$. Otherwise

$$
 v_p(2^j-1)=v_p(2^e-1)+v_p(j/e).
$$

Indeed raising $1+p^s u$, with $s\ge1$ and $p\nmid u$, to an exponent prime to $p$ preserves the valuation of the difference from one, whereas raising it to $p$ increases that valuation by exactly one by binomial expansion. Thus $p^{v_p(2^j-1)}$ is at most a fixed constant times $j$, polynomially bounded in input length.

For any positive $g$ with $v_p(g)=s$, the coefficient of $z^{p^s}$ in $(1+z)^g$ is nonzero modulo $p$ since this polynomial equals $(1+z^{p^s})^{g/p^s}$ over the prime field. If $B$ bounds the relevant prime powers, the characteristic function modulo $p$ is therefore

$$
 1-\prod_{p^i\le B,\ i\ge0}\left(1-\binom{g}{p^i}^{p-1}\right).
$$

For $g=0$ every binomial in the product vanishes. The counting tools now give the modular identities.


## Theorem 2 in detail

Fix a nonempty finite family of lists $T_i(m)$ of positive integers printable in binary in polynomial time on $1^m$. Let $R_i^O$ consist of languages recognized by #P machines with oracle $O$ whose accepting counts at length $m$ are zero on no inputs and belong to $T_i(m)$ on yes inputs. This length-dependent version is related to the restricted counting framework in [Gaps, Ambiguity, and Establishing Complexity-Class Containments via Iterative Constant-Setting](https://arxiv.org/abs/2109.14764).

Write $U_i(n)=\bigcup_{m\le n}T_i(m)$. Let $b(n)$ be the largest prime power $p^s$, $s\ge1$, dividing at least one element of **each** $U_i(n)$, defaulting to one if none exists. Define $b_p(n)$ by fixing the prime. For an outer class $F$, write $F[O,R_i^O]$ for access to both $O$ and a language in $R_i^O$.

For each $F$ separately among GapP and SPP,

$$
 \left(\forall O,\ \bigcap_i F[O,R_i^O]=F^O\right)
 \quad\Longleftrightarrow\quad b(n)\text{ is polynomially bounded}.
$$

For $F=\mathrm{Mod}_p\mathrm P$ the equivalence holds with $b_p$ in place of $b$. In the failure direction one recursive oracle suffices for GapP and SPP simultaneously. For fixed-prime failure the same oracle can also witness the modular failure.

### Sufficiency

Take a common bound $n$ on query lengths, polynomial in the input length. Each list $U_i(n)$ yields the exact scale $D_i=\prod_{a\in U_i(n)}a$ by the previous argument. Suppose $B$ is a polynomial upper bound on $b(n)$. For each prime $p\le B$ choose an index $i$ where all $k_a=p^{v_p(a)}$ for $a\in U_i(n)$ are at most $B$. Such an index exists since otherwise every list would have a target divisible by the first power of $p$ greater than $B$. Put

$$
 c_a=\binom{a}{k_a},\qquad D_{i,p}=\prod_{a\in U_i(n)}c_a.
$$

Each $c_a$ is nonzero modulo $p$ and efficiently computable by ordinary integer arithmetic since $k_a$ is polynomially bounded. A further exact simulation scale is furnished by

$$
 D_{i,p}-\prod_{a\in U_i(n)}
 \left(c_a-\binom{g}{k_a}\right)=D_{i,p}\chi .
$$

No prime exceeding $B$ divides every $D_i$, and no smaller prime divides all the additional scales together with the originals. Raising the scales to their query bounds preserves this gcd of one. There are polynomially many polynomial-bit scales, all computed uniformly by trial division up to the polynomial bound and by ordinary arithmetic. Iterated extended gcd gives a uniform Bézout combination with polynomial bit lengths, since each iteration increases the bit bound by at most a polynomial. The finite set of oracle simulations can be selected by index. This proves the GapP assertion and hence the SPP assertion. For the fixed-prime result use just that prime and its selected index at each input length, with $B$ bounding $b_p(n)$, to invert the resulting scale modulo $p$. This choice can depend on length.

### Necessity

Assume no polynomial bound exists. Diagonalize against all polynomially clocked signed counting machines, requiring the characteristic function of a single unary language $L$ to differ from each gap. For a fixed-prime failure interleave all modular machines as well, raising their accepting counts to the power $p-1$ to get zero-one tests modulo $p$.

At a stage choose a fresh $n$ and a common prime power $p^s$ greater than the current polynomial degree bound below. Use the fixed prime in the fixed-prime case. Choose $m_i\le n$ and $a_i\in T_i(m_i)$ divisible by $p^s$. All $m_i$ may be required to exceed the previously frozen lengths by making the prime power exceed every earlier target in those finite prefixes. The choices are effective by exhaustive finite tests and increasing $n$.

Use disjoint oracle formats. At routing addresses containing $1^n$, write a stage flag and all $m_i$ in a standard self-delimited or padded format. At data addresses containing $i,1^{m_i}$ and a binary index, reserve $N_i=p^{t_i}-1$ positions with $t_i$ minimal such that $N_i\ge a_i$. The available index width is a fixed polynomial in $m_i$ because $p\le a_i$ and $p^{t_i}\le p(a_i+1)$. Use all zeros outside the reserved positions. Either all blocks are empty or each has exactly $a_i$ ones. The second choice means $0^n\in L$. Nonstage lengths and nonunary words are negative.

For each $i$, the auxiliary language on $0^m$ testing whether data block $(i,m)$ is nonempty belongs to $R_i^O$ by guessing an index of the prescribed width and querying its bit. Nonunary words have count zero. Each block is used at most once. Using the routing bits and this one auxiliary query decides $L$ in deterministic polynomial time for every $i$. Thus $L$ and its characteristic function are in the respective intersections.

On input $0^n$ freeze all bits accessible by the candidate apart from the reserved data, with routing already fixed. Its gap is an integer multilinear polynomial in the unfixed bits of degree at most the clock. Indeed sum signed path contributions times the products of the queried bits or their complements along each transcript, then multilinearize. For modular candidates allow the clock times $p-1$ as degree bound after powering. Choose $p^s$ above this bound as stipulated.

No such polynomial can be zero at the all-zero input and one everywhere on the product of the prescribed slices, even modulo $p$. To see this, for $N=p^t-1$ all $\binom{N}{a}$ are nonzero modulo $p$ by expanding $(1+z)^{p^t-1}$ as $(1+z^{p^t})/(1+z)$ in the prime field. For $0<j<p^s$ and $p^s\mid a$ we have $\binom{a}{j}=0$ modulo $p$ by the same powering rule. Hence

$$
 \binom{N-j}{a-j}\binom Nj=\binom Na\binom aj
$$

makes the sum of any degree-$j$ squarefree monomial over the weight-$a$ slice zero modulo $p$. Every nonconstant monomial uses such a positive degree in some block. Its sum over the product is zero, while the product of slice sizes is nonzero. This proves the contradiction by summation.

Choose a violating assignment and freeze through all query, routing and data lengths, setting other new bits to zero. Increase the frozen cutoff strictly at every stage. This defines a recursive oracle and proves necessity.


## Proof of Theorem 3

For completeness the known lower inclusions relativize. Given a FewP machine of count $g\le q(n)$, successively choose positive integers $c_k$ so that

$$
 \sum_{j=1}^k c_j\binom{k}{j}
$$

is a permitted target at $k=1,\ldots,q(n)$. Choose the first target strictly above the partial sum through $k-1$ and set $c_k$ equal to the difference. For either powers of two or positive Mersenne numbers the next target is at most twice the partial sum plus two. Thus the maximum coefficient bit length rises by $O(k+1)$ at step $k$. These coefficients are polynomial-time computable and the same sum with $\binom{g}{j}$ through $q(n)$ is a #P count, zero exactly for $g=0$. This argument is the iterative constant-setting method of the cited restricted counting literature.

For strictness use two disjoint oracle blocks at each length parameter $n$, each with $2^n$ positions. Both may be empty, both may have size one, or their sizes may be $2^r,2^r-1$ respectively for $r\ge1$. Accept $0^n$ if the blocks are nonempty, rejecting other words. One positive oracle query after guessing an index gives each of the two required acceptance promises.

Diagonalize against machines with clock $t(n)$ and claimed ambiguity bound $q(n)$. At a fresh large $n$ first try empty blocks. If the machine accepts, keep them empty. Otherwise try for every index $j$ the singleton at $j$ in both blocks. If any such choice is rejected, use it. In the remaining case choose one accepting path for each singleton pair. Each path probes a positive bit at its own index, since otherwise it would survive the empty assignment.

Draw an edge from $j$ to every other index probed by its chosen path. The undirected graph has average degree at most $2t(n)$ and hence an independent set of size at least $2^n/(2t(n)+1)$. Indeed in a random ordering take vertices preceding all their neighbours and use convexity of $1/(x+1)$ on degrees. Choose the smallest $r\ge1$ with $2^r-1>q(n)$ and take that many independent indices. Set both blocks positive there and add one extra positive index in the first block outside the union of the selected indices and probes. These choices fit for large $n$ since the selected size and the number of probes are polynomially bounded. Every selected path survives. They remain distinct because each saw a positive at its own index and queried no other selected index. This violates the claimed bound.

Freeze through the clock and the block lengths and start the next stage beyond the frozen prefix, using zero for unspecified bits. The construction is recursive. The upper inclusion is Theorem 1.


## Fixed positive counts and the parity question

[Cox and Pay, Definition 26 and Section 9](https://eccc.weizmann.ac.il/report/2018/166/download/#page=13) ask in particular about a relativized separation of their semantic class $\mathrm{F}_{=}\mathrm P$ from parity. We use the nondegenerate convention intended by the comparison with WPP, requiring the polynomial-time target $f(x)$ to be positive. Allowing zero targets with just the two displayed implications would make every language qualify via identically zero counts. The positive convention requires a #P count equal to $f(x)$ on positives and zero on negatives. Both machines have access to the base oracle.

**Theorem 4.** For one recursive oracle $O$ the following hold simultaneously.

* A single unary language in $\mathrm{F}_{=}\mathrm P^O$ lies outside $\mathrm{Mod}_p\mathrm P^O$ for **every** fixed prime $p$, including parity. In particular it belongs to neither $\mathrm{EP}^O$ nor $\mathrm{MNP}^O$.
* Another unary language with at most two accepting paths lies outside $\mathrm{F}_{=}\mathrm P^O$. Thus even $\mathrm{FewP}^O$ fails to be contained in that class, and each of $\mathrm{EP}^O$, $\mathrm{MNP}^O$ and their intersection is incomparable with it.

For the first assertion take one target list in Theorem 2 consisting of $a(n)=(n!)^n$ for positive $n$, with target one at zero. Every fixed prime has valuation at least $n$ for $n\ge p$. Here we need no routing. Use an oracle block at each $n$ of capacity at least $(a(n)+1)^2$ with a fixed polynomial index width. Accept $0^n$ exactly if it has $a(n)$ marked positions, with empty the only other choice. Guessing an index realizes the count. Diagonalize over all pairs of a prime and a modular machine. Take $n$ fresh and sufficiently large for the degree bound of Theorem 2. Restrict the current block to the first $p^t-1$ positions with $t$ minimal for this to cover $a(n)$. The same slice summation defeats the machine. The modular inclusions of Theorem 1 now exclude both named classes.

For the second assertion use independent blocks of $2^n$ positions allowing zero, one or two marks. The second language tests nonemptiness on $0^n$ by guessing one position. At a fresh large length challenge a clocked candidate count and target. Simulate the target on empty new data and keep every position it queries fixed. Unless it is already invalid, this leaves a fixed positive value $f$ and $M$ free positions, where $M$ exceeds twice the count machine's polynomial clock $t(n)$ plus two.

If the count is positive on empty data or different from $f$ on any free singleton, use that violation. Otherwise each singleton $j$ has $f$ accepting paths, each querying its own mark. On a uniformly random pair of distinct free positions, conditional on including $j$, each such path survives with probability at least $1-t(n)/(M-1)$. The surviving paths from the two singletons are disjoint since each probes its own mark and avoids the other. Thus the average count on pairs is at least
$$
 2f(1-t(n)/(M-1))>f.
$$
Choose a violating pair. Interleave the two constructions on disjoint formats, freezing all other accessible positions at each stage as in Theorem 3. This proves the simultaneous assertions.

In particular this answers the **oracle** alternative about parity in the cited report under the stated convention. The same distinction between ordinary and relativized claims applies to its listed FewP inclusion. No ordinary noncontainment follows from these oracle witnesses.
