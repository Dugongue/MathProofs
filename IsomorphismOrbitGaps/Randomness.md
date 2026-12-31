# Random bits for independent isomorphisms, witness statistics and orbit sampling

## 1. The cost of recording independent isomorphisms

A public string is chosen uniformly. At each fixed string a deterministic polynomial-time verifier defines a finite set of successful polynomial-length words. Each successful word emits a record. Count the **whole multiset** of emitted records, including repeated copies. Nothing here assumes that one can enumerate the successful words in polynomial time.

Consider a deterministic polynomial-time procedure on $N$ bits making adaptive graph, dense finite-field tensor and special-linear tensor comparisons and exact stabilizer-order requests. All changes of basis are independent across modes. Include the true transcript and output in a record. Specify, in deterministic polynomial time from this transcript, any polynomial-length list of positive comparison calls, repetitions allowed. A mark consists of one transporter per listed call. Include the empty mark for an empty list. Write

$$
H=\prod_i |\operatorname{Iso}(x_i,y_i)|,\qquad J_0=\log_2 H,
$$

and take any polynomially bounded integer $J\ge J_0$ computable in polynomial time from the original input. For example, one can round up the binary logarithm of a known upper bound on the product of the ambient orders. It needs no advice about which calls are positive. Let $R=v\log_2(v+2)+L$, for known upper bounds $v$ on graph vertex counts and $L$ on dense tensor query bit lengths.

**Theorem 1.** For every fixed positive rational $a$, the ideal law consisting of a Poisson number of records of mean one, each carrying the correct transcript and an independent uniform mark, is achievable within total variation $N^{-a}$ using

$$
O_a(R+\log^2(N+2))+
(1+o(1))\,\frac{a\log N}{\log\log N}\,J
\tag{1}
$$

public bits. Here the quotient uses natural logarithms. The probability of exactly one successful word with the correct transcript is at least $1/e-N^{-a}$. For a direct positive test one may suppress all records on negatives for every string of public bits, using the empty multiset there as the ideal law.

Conversely, even with unlimited verification time, for each fixed input with the marked Poisson ideal law the number of public bits is at least

$$
(1-o(1))\,\frac{a\log N}{\log\log N}\,J_0-O_a(\log N).
\tag{2}
$$

Thus the coefficient of the dominant term is exact when $J\sim J_0$ and the first term of (1) is lower order. Examples include comparison of identical complete graphs and of identical zero tensors in format $d\times d\times 1$ over the binary field. In these examples every element is a transporter and one mark suffices. In the latter case the logarithm of the group order is $\Theta(d^2)$ for both groups, by choosing independent columns.

**Input to the proof.** The [short public randomness argument, Section 7](../IsomorphismWitnessBounds/Advice.md) supplies the following intermediate statement, before its last thinning step. With $O_b(R+\log^2(N+2))$ bits one obtains a verifier whose successful set $W$ satisfies, except with probability $O(N^{-b})$,

$$
|W|=P(1\pm N^{-b})
$$

for a known polynomial scale $P\ge N^b$, and all its words certify the true transcript. Here $b$ is any fixed large constant. Use the procedure augmented by order calls for each source, so that each correct word also gives $H$ by the coset formula. Extra calls are dropped from the output. The [support reduction](../IsomorphismWitnessBounds/Compression.md) bounds the log orders needed inside the simulation by $O(R)$ even for rectangular inputs. Marks themselves are checked in the original action. The tensor input to this argument uses the [normalizer count](../IsomorphismWitnessBounds/Orders.md), including the small-prime coding result [Ganz, Proposition 5.1](https://hexagonmath.org/pdf/2612.09926v1#page=12). The graph input uses permutation tables. The [earlier marked isolation argument](../IsomorphismWitnessBounds/Isolation.md) gives high precision with polynomial randomness. The point of (1) is the sharp leading cost of independent marks at inverse-polynomial error.

**Proof.** Take $b>a+4$. Condition on a good initial string. Append any legal mark to each word, using one encoding per choice, giving a domain $D$ of $F=|W|H$ records with the word still attached. On a guessed transcript the cutoff below uses its certified $H$, rejecting nonpositive values and values above $2^J$. For direct positives additionally demand a transporter, including that comparison in the mark or performing the check within the original certificate. For an unmarked direct positive test use the certified transporter of the [reduced comparison](../IsomorphismWitnessBounds/Compression.md), lifting deterministically and checking it directly. The predicted fiber size here is the reduced source order. Thus no negative has a successful word on any public string.

Use a binary field of dimension $r=J+\lceil C\log_2(N+2)\rceil$. Such fields can be constructed deterministically in polynomial time by [Shoup's irreducible polynomial algorithm](https://shoup.net/papers/detirred.pdf). Fingerprint each record by evaluating the polynomial of its padded binary encoding at one shared random field element. With encoding length bounded by $\ell=\operatorname{poly}(N)$, each distinct pair collides with probability at most $\ell 2^{-r}$. Independently choose a uniform polynomial of degree less than $k$ over the field, using $kr$ bits. Retain a record if the polynomial value at its fingerprint, read as an integer from zero, is below $\lfloor 2^r/(PH)\rfloor$. Denote this dyadic success probability by $p$.

In this construction it is wasteful to insist that every fingerprint be distinct. Delete for analysis all records involved in any collision. The expected number deleted is at most $F^2\ell 2^{-r}$. Under both this filter and fully independent Bernoulli sampling, the probability that a deleted record is retained is at most

$$
p F^2\ell 2^{-r}=O(N^{-b})
$$

for $C$ sufficiently large, by the union bound and $F\le 2P2^J$. Thus a field only slightly wider than $J$ suffices.

Condition on the fingerprints. The remaining selections are $k$-wise independent by interpolation. Their **subset law** has distance at most $(2^k+2)(Fp)^k/k!$ from the independent law. Indeed for each exact subset $S$ of size $j<k$ use inclusion-exclusion on additional retained points through total degree $k$. The last two partial sums bracket the probability and agree across the models term by term. The gap is at most $\binom{F-j}{k-j}p^k$. Summing over $S$ costs at most $2^k\binom Fk p^k$, and each upper tail costs at most $\binom Fk p^k$ by its binomial moment.

Take the first sufficiently large integer $k$ with $4^{k+1}/k!\le N^{-a}/4$. Stirling's formula gives $k\sim a\log N/\log\log N$. Since $Fp\le 2$, the subset error is within the indicated budget. For fully independent sampling on all of $D$, replacing each Bernoulli by a Poisson variable of the same mean costs $O(Fp^2)$ by expansion at zero. Adjusting the total mean to one costs at most $|Fp-1|\le N^{-b}+F2^{-r}$ by Poisson addition. The independent Poisson variables with equal means and total mean one give exactly the ideal law after forgetting the words, by the multinomial formula and equal multiplicity of each mark. The initial exceptional probability and all other errors fit in $N^{-a}$ for large $N$. Finitely many smaller lengths allow direct evaluation and finite dyadic approximation. The additional cost $(k+1)r$ proves (1).

For (2) take the largest $s$ with $e^{-1}/s!\ge 2N^{-a}$. Then $s\sim a\log N/\log\log N$. Each particular unordered multiset of $s$ marks has ideal probability at most $e^{-1}H^{-s}$, by allowing all $s!$ orderings. The support of the simulated law must cover at least $N^{-a}$ ideal mass at this size. At most $2^u$ multisets can result from $u$ bits, proving (2). This lower bound concerns the specified output law only. It imposes no advice lower bound for decision. $\square$

## 2. Recovering the entire witness list

Fix a polynomial-time verifier, including its length advice if used. Its accepting set $S$ consists of at most $B$ distinct $m$-bit words. Both parameters are polynomially bounded and known. A total unambiguous transducer has exactly one successful path on every input. All statements use the same advice convention for verification and recovery.

**Theorem 2.** Let $w\mapsto c(w)$ have efficiently computed values in an abelian group with efficient addition and equality and polynomial-length partial sums. Suppose for every input

$$
\sum_{w\in E}c(w)\ne 0
\quad(\varnothing\ne E\subseteq S).
\tag{3}
$$

The following functions are equivalent for total unambiguous polynomial-time computation.

* The sum over $S$.
* The exact count $|S|$.
* The increasing list of all of $S$.

In particular the language and its complement have unambiguous verifiers. In the advised case these conclusions use advice.

**Proof.** Simulate the unique path for the sum. Guess one canonical encoding of a strictly increasing verified sublist, possibly empty, and check equality of its sum to the result. By cancellation a proper sublist passes precisely when the omitted set has zero sum. Hence (3) is the exact criterion for this particular check. A list yields both other functions. The constant weight one in the integers gives the implication from the count. Testing whether the list is empty gives both decision procedures. $\square$

Only $\lceil\log_2(B+1)\rceil$ bits of residue suffice using constant weight one modulo $B+1$. For this universal deletion test, when $2^m\ge B$, a group with at most $B$ elements cannot suffice for all sets. Among the $B+1$ prefix sums of any $B$ distinct words two coincide. If an interval $l\le |S|\le u$ is known, require the guessed size in the interval and use the count modulo $u-l+1$. Thus even a tight relative count estimate plus a short residue can suffice. For example, an integer estimate $t$ with $\bigl||S|-t\bigr|\le d$ needs only the count modulo $2d+1$. Large positive weights alone do not imply difficulty with small moduli. The constant weight $q+1$ modulo $q>B$ works identically to one. In contrast the usual positive labels $1,\ldots,2^m$ include a zero residue modulo every $2\le q\le 2^m$.

If every graph has at least one word, and the **set of projected values** is invariant under isomorphism and disjoint across distinct classes, recovery gives a complete invariant by taking its minimum. One must minimize after projection. If projections are labeled copies this is already a canonical form. In general a complete invariant for all graphs also gives canonization. Encode individual colors by attaching $(n+1)(i+1)$ leaves to a vertex of color $i\in\{0,\ldots,n\}$ in an $n$-vertex graph. Original vertices and colors are recoverable by degrees. Successively try each unchosen vertex with the next new color, keep a minimum invariant and break ties arbitrarily. Isomorphic colored prefixes have the same minimum, and by completeness all tied extensions are isomorphic with the colors respected. The final adjacency matrix in color order is therefore canonical. Polynomially many sequential total unambiguous calls compose by uniqueness, with advice for all polynomially bounded lengths concatenated as needed. Conversely a total unambiguous canonizer supplies a singleton witness system by using its successful computation and projecting to the output. This existential converse makes no assertion about recovering a specified verifier's count from its minimum.

### Recovery from the statistic alone

Encode words as $1+\operatorname{int}(w)$. The first $B$ ordinary positive power sums determine $S$, including the empty set. Pad by zeros to $B$ roots. Newton's recursion

$$
e_0=1,\qquad j e_j=\sum_{i=1}^j(-1)^{i-1}e_{j-i}p_i
$$

computes the monic root polynomial. Strip powers of the variable. For any half-integer threshold $t$, the sign variations in the coefficients of $P(T+t)$ count roots above $t$ exactly. Indeed Descartes' rule bounds both sign counts of roots using $P(t+T)$ and $P(t-T)$. The two variation counts sum to at most the degree, since across a gap of $j$ in nonzero coefficient indices they contribute at most $j$ in total. All roots are real and none is at the threshold, forcing equality. Binary search now finds every integer root. All coefficients and intermediate quantities have polynomial bit length by the product expansion.

Over an explicit finite field take distinct nonzero labels $\alpha_i$ and nonzero weights $c_i$. For $s\le B$ terms, the $2B$ moments $p_j=\sum_i c_i\alpha_i^j$, $0\le j<2B$, recover the support polynomial deterministically. The $B\times B$ Hankel matrix $(p_{u+v})_{0\le u,v<B}$ factors as $V\operatorname{diag}(c_i)V^t$ with $V_{ui}=\alpha_i^u$. Its rank is $s$ and its leading $s\times s$ block is invertible by Vandermonde. For $s>0$ solve

$$
\sum_{j=0}^{s-1}p_{u+j}a_j=-p_{u+s}\quad(0\le u<s).
$$

The polynomial $T^s+\sum_j a_jT^j$ is the product of the root factors by uniqueness. For $s=0$ return one. Field cardinality above $2^m$ allows an injection, but integer reduction into the prime subfield may fail to be one. Polynomial recovery here requires no general finite-field factoring algorithm.

**Theorem 3.** There is a uniform strictly positive integer weight such that **one** sum of $O(B(m+\log(B+2)))$ bits recovers $S$ deterministically in polynomial time without verifier access. When $1\le B\le 2^{m/2}$ this has optimal order in bits for $m\ge1$.

**Proof.** For $B\ge1$ choose a prime $B<p\le 2B$ by Bertrand's postulate and trial division, and the smallest positive $e$ with $p^e>2^m$. Use the field of order $p^e$, constructed by [Shoup's algorithm](https://shoup.net/papers/detirred.pdf) in time polynomial in $p,e$. Label each word by the field vector of the base-$p$ digits of its positive integer label. For each label $\alpha$, concatenate the basis coordinates of $\alpha,\ldots,\alpha^B$, read in $[0,p-1]$, as digits of a single integer in base $1+B(p-1)$. Its first block is nonzero. There are no carries in summing at most $B$ such integers. Reducing the recovered digits modulo $p$ gives the field moments. Newton's recursion applies since $p>B$. After stripping zeros, split the polynomial by gcd with

$$
\operatorname{Tr}(\beta T)-c,\qquad c\in\mathbf F_p,
$$

for every basis vector $\beta$, computing the trace polynomial by iterating Frobenius modulo the current factor. These tests distinguish all roots. Indeed the trace polynomial $\sum_{i=0}^{e-1}X^{p^i}$ is nonzero of degree less than the field size, so for any nonzero difference $z$ the functional $\beta\mapsto\operatorname{Tr}(\beta z)$ is nonzero. Decode the resulting linear factors. This takes polynomial time and $Be\log_2(1+B(p-1))+O(1)$ bits for the sum. The information lower bound is $\log_2\binom{2^m}{B}\ge B(m-\log_2 B)$ bits up to rounding. $\square$

### Why the first $B-1$ integer moments require care

For $B\ge2$ a collision of two distinct sets in those moments forces **at least $2B-1$ available positive labels**. After padding, the two monic polynomials differ by a constant by Newton's identities. It is nonzero, so the padded multisets are disjoint and at least one has size $B$ before padding. Its polynomial has nonzero derivative at zero because all its roots are positive. The other polynomial has the same derivative, so padding used at most one zero. This proves the bound and also proves that an integer collision for some universe is equivalent to an ideal size-$B$ Prouhet–Tarry–Escott solution with distinct entries on each side. Translate both sets to positive integers after padding, using the binomial theorem. The converse follows by enlarging the universe. Compare [Coppersmith, Mossinghoff, Scheinerman and VanderKam](https://arxiv.org/abs/2304.11254) for the ideal problem with multisets. Small collisions include $\{1,5,6\}$ and $\{2,3,7\}$. Perturbing a constant coefficient near a polynomial with distinct positive real roots establishes nonuniqueness over the reals only.

### One integer weight of optimal polynomial degree

There is a sharp version of the recovery problem in which the statistic must be a low-degree polynomial in the bits of a word. Degree here means degree of the multilinear representative on the Boolean cube. This differs from bounding the number of moments of one fixed numerical label.

**Theorem 3a.** For $m,B\ge1$ set

$$
d=\min\{m,\lfloor\log_2(2B)\rfloor\}.
$$

There is a single positive integer polynomial weight of degree $d$ on the $m$-cube whose sum determines every subset of size at most $B$. Evaluation, description length by an arithmetic circuit and deterministic decoding take polynomial resources in $m,B$. Even an arbitrary collection of additive polynomial statistics of degree below $d$ cannot do this. The lower bound holds over any coefficient ring, for exact sums in that ring.

One can instead use $1+Bm$ nonadaptive parity questions of degree at most $d$ over the binary field. Thus for a fixed bounded verifier the following condition is equivalent to total unambiguous list recovery with the same advice convention. A total unambiguous transducer, given the input and an index, returns the parity of the accepting words satisfying the indexed test from the explicit family below.

**Proof.** For the lower bound take a $d$-dimensional coordinate subcube and divide it into the two parity classes. Both have size $2^{d-1}\le B$. Any monomial of lower degree misses a free coordinate. Flipping that coordinate preserves the monomial and exchanges the two classes, so their sums agree.

For the upper bound use the power syndromes underlying [Peterson's decoding of Bose–Chaudhuri codes](https://doi.org/10.1109/TIT.1960.1057586). Identify the word with $\alpha$ in the field of size $2^m$, including zero, by a fixed basis. Use the constant test one and the $m$ coordinate tests for each of

$$
\alpha,\alpha^3,\ldots,\alpha^{2B-1}.
$$

The parities give $p_0$ and all odd moments. Squaring gives the missing positive even moments since the weights are one. Apply the Hankel argument above, which also works for a zero label with the convention $\alpha^0=1$. Split by the trace tests with $p=2$. Conversely the list gives each parity. Unambiguous sequential composition proves the equivalence.

For an exponent $j$ in the display, multiply the Frobenius images corresponding to its one-bits. The number of factors is at most $\lfloor\log_2(2B)\rfloor$ since the smallest integer with $h$ one-bits is $2^h-1$. Each factor is binary linear and each multiplication bilinear. This proves the degree bound after multilinearization.

For the integer weight, lift the circuits **before evaluating them**. Lift the matrix entries for each whole Frobenius map and the structure constants for field multiplication to zeros and ones in the integers. Use ordinary sums and products with no intermediate reductions. The results are nonnegative integers of the same degree bound on the cube. Their parities agree with the desired test values. With $h$ factors each coordinate is at most $m^h(m^2)^{h-1}$, since a product coordinate sums at most $m^2$ terms. Pack the constant one and all lifted coordinates as digits in base $1+B(m+1)^{3\lceil\log_2(2B)\rceil}$. The sum has no carries and uses

$$
O((1+Bm)\log(B+1)\log(m+1))
$$

bits. Reading off the digits modulo two completes decoding. The packing preserves degree and gives a strictly positive weight. $\square$

The degree bound applies to unrestricted recovery of unknown bounded subsets. A verifier-assisted check in Theorem 2 can use degree zero. None of these results supplies an unambiguous parity algorithm for an arbitrary bounded verifier.


**Corollary 3b.** Suppose the size is constrained to $l\le |S|\le u$ on a universe of $U=2^m$ words with $m\ge1$, $0\le l\le u\le U$. Put $b=\min(u,U-l)$. The exact minimum degree for recovery is zero if $b=0$, and otherwise

$$
d_*=\min\{m,\lfloor\log_2(2b)\rfloor\}.
$$

In particular one has the same sharp result for a fixed known size.

**Proof.** Apply Theorem 3a either to the set or its complement, whichever is guaranteed to have size at most $b$. Subtract from the total in the complement case, where $U\le 2u$ and full enumeration is polynomial in the allowed bound $u$. Conversely let $t=2^{d_*-1}\le b$ for $b>0$. Take the two parity classes of size $t$ on a $d_*$-cube, and adjoin the same $\max(0,l-t)$ points outside it to both. There is room since $l+t\le U$. The resulting two sizes lie in the interval, so the same lower bound applies. If $b=0$ the set is fixed. $\square$


## 3. Coset sampling and an estimate from tuple orbits

For a finite group $G$ use unitary irreducibles $\rho$ of degree $d_\rho$ and $\widehat f(\rho)=\sum_g f(g)\rho(g)$. Let $\nu$ be a probability measure, $A$ a subgroup, $D=[G:A]$, $\mu=1/D$ and $P_\rho$ the orthogonal projection onto the $A$-fixed space. Put $r_\rho=\operatorname{rank} P_\rho$.

**Theorem 4.** For uniform $x$ and $f(x)=\Pr_{\sigma\sim\nu}[\sigma^{-1}x\in A]$ the relative variance is

$$
D^2\operatorname{Var} f
=D\sum_{C\in G/A}(\nu(C)-1/D)^2
=\sum_{\rho\ne 1}d_\rho\|\widehat\nu(\rho)P_\rho\|_{\rm HS}^2.
\tag{4}
$$

Averaging this variance ratio over a uniform conjugate of $A$ gives exactly

$$
\sum_{\rho\ne1}r_\rho\|\widehat\nu(\rho)\|_{\rm HS}^2 .
\tag{5}
$$

In particular either right hand side at most $1/16$ is sufficient for relative deviation at least $1/2$ to have probability at most $1/4$, over the corresponding choices.

**Proof.** The value is $\nu(xA)$. This proves the first equality. Also $f=\nu*\mathbf 1_A$ and $\widehat{\mathbf 1_A}(\rho)=|A|P_\rho$ by averaging. Orthogonality of matrix coefficients gives $\mathbf E_x |f(x)|^2=|G|^{-2}\sum_\rho d_\rho\|\widehat f(\rho)\|_{\rm HS}^2$. Subtract the trivial term and multiply by $D^2$. Under conjugation $P_\rho$ is conjugated by $\rho(g)$. Its average is scalar by Schur's lemma and equals $(r_\rho/d_\rho)I$ by trace. Use $\|MP\|_{\rm HS}^2=\operatorname{tr}(M^*MP)$ and Chebyshev's inequality. $\square$

For an arbitrary subset of density $\mu$, the same Plancherel calculation bounds variance by $\beta^2\mu(1-\mu)$ for $\beta=\max_{\rho\ne1}\|\widehat\nu(\rho)\|_{\rm op}$. Thus $\beta\le\sqrt\mu/4$ suffices. If $\nu$ has support size $h$ and $|G|>1$, applying Plancherel to $\nu$ and using $\sum_g\nu(g)^2\ge1/h$ gives $\beta^2\ge (|G|/h-1)/(|G|-1)$. Neither inequality makes small global bias necessary for a particular target. For cosets the actual miss probability is at least $\max(0,1-h/D)$, attained by putting positive mass on as many distinct cosets as possible. In $S_n$ if $A$ contains any odd permutation we may choose **all even** representatives, one per coset. Uniform mass on these $D$ points has $\beta=1$ from the sign character and zero relative variance. Uniform mass on the alternating group even achieves this simultaneously for every such $A$. These are existence statements and do not presume efficient transversal construction.

### A two-sided estimate

Take $G=S_n$ and $0\le k\le n/2$. Let $o_j$ count the $A$-orbits on ordered lists of $j$ distinct points, $o_0=1$. Define

$$
b_j=\sum_{i=0}^j(-1)^{j-i}\binom ji o_i.
$$

Let $E_k$ denote the fraction of the total Plancherel energy of $\mathbf 1_A$ in partitions with first row at least $n-k$, including the trivial representation.

**Theorem 5.** Each $b_j$ for $0\le j\le k$ is nonnegative and

$$
\frac1D\sum_{j=0}^k\left(\binom nj-\binom n{j-1}\right)b_j
\ \le\ E_k\ \le\
\frac1D\sum_{j=0}^k\binom nj b_j
\ \le\ \frac{\binom nk\,o_k}{D},
\tag{6}
$$

where $\binom n{-1}=0$. The first two expressions bounding $E_k$ have ratio at least $1-k/(n-k+1)$, taking the smaller divided by the larger. Thus the tuple counts alone determine this fraction to relative error $O(k/n)$ for $k=o(n)$. The estimates also hold for the nontrivial contribution, subtracting $1/D$ throughout.

**Proof.** By the projection formula $E_k=D^{-1}\sum_{\lambda_1\ge n-k}d_\lambda r_\lambda$. The permutation representation on ordered $i$-tuples is induced from the trivial representation of $S_{n-i}$. Its $A$-fixed dimension is $o_i$. By Frobenius reciprocity and the [Young branching rule](https://arxiv.org/abs/math/0503040), the multiplicity of $\lambda$ is the number of standard fillings of $\lambda/(n-i)$. Only $\lambda=(n-j,\tau)$ with $0\le j\le i$ and $\tau\vdash j$ occur. The skew first row is separated from $\tau$ since $n-i\ge i$. Consequently this multiplicity is $\binom ij d_\tau$, with $d_\varnothing=1$. Binomial inversion gives

$$
b_j=\sum_{\tau\vdash j}d_\tau r_{(n-j,\tau)}.
$$

For an ordinary tableau of shape $(n-j,\tau)$ choose the $j$ entries below the first row and a standard tableau of shape $\tau$ for their relative order. This gives the upper bound $\binom nj d_\tau$. Every choice where at each initial segment the number of top entries is at least the number of lower entries works, since the $i$th lower entry then follows at least $i$ top entries. There are $\binom nj-\binom n{j-1}$ such choices by reflecting up to the first violation. This proves the first two inequalities. Finally $o_k=\sum_j\binom kj b_j$ and $\binom nj\le\binom nk$ for $j\le k$. The ratio follows termwise. $\square$

For the stabilizer of a distinguished $t$-subset, $2\le t\le n/2$, realized by a clique and isolated vertices, $o_j=2^j$ for $j\le t$ and hence $b_j=1$. In fact the lower bound is attained for every $k\le t$. For each $j$ exactly one summand in the formula for $b_j$ contributes, and it is the two-row shape. To see the latter, the $A$-fixed dimension on unordered $j$-subsets is $j+1$ by intersection size. This representation contains only partitions with first row at least $n-j$ as it embeds in the ordered tuple representation. At each level $i\le j$ there is just one candidate with $A$-fixed vectors, of multiplicity one there, by $b_i=1$. The representation on unordered $j$-subsets is multiplicity free, since all equivariant matrices are symmetric (their entries depend only on intersection size), hence commute. It therefore contains all $j+1$ candidates. In particular at level $j$ invariance under permutations of the $j$ entries in the ordered tuple representation is required. Equivalently, the $S_{n-j}$-fixed space of shape $(n-j,\tau)$ must contain a trivial $S_j$ summand. That fixed space is the representation of shape $\tau$ by the Young orthogonal form, since the first $n-j$ entries occupy the top row and the remaining entries form $\tau$ with all contents shifted by one. Thus $\tau=(j)$. The ballot condition in the proof is then necessary as well. Consequently

$$
E_k=\binom nk/\binom nt.
$$

Taking $t=\lfloor n/2\rfloor$ and $k=o(n)$ gives exponentially small low-degree energy even though the even transversal above balances every coset exactly. The support required for this example is exponential, as follows directly from the miss bound.
