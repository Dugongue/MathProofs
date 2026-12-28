# Unsigned counts for unrestricted tensor comparison

## 1. A polynomial list despite unrestricted stabilizers

**Theorem 1.** Ordinary and determinant-constrained tensor comparison in the dense finite-field model have an unsigned polynomial-time witness predicate whose count is zero on negative instances and belongs to a polynomial-time computable polynomial-size list on positive instances. In particular
$$
 \mathrm{TI}_{\rm fin},\ \mathrm{TI}_{\rm SL,fin}\ \in\ \mathsf{ListP}.
$$
More precisely there are a positive integer $Q(x)$ in FP, a known polynomial bound $L$, and a uniform family of #P counts, one for each binary integer base $b\ge2$, with value on a positive input
$$
 Q(x)\,b^{e(x)},\qquad 0\le e(x)\le L(|x|).
$$
The scale and exponent are independent of the base. The exponent encodes the number of prime factors of the stabilizer order counted with multiplicity. The predicate does not receive that order or the exponent.

The model is that of [Exact signed counting for tensor isomorphism over finite fields, Theorem 1.1](https://hexagonmath.org/pdf/2612.09926v1). A field is presented by a binary prime and a dense monic irreducible polynomial. Use named finite-dimensional spaces, dense arrays with explicit slot lists, repeated spaces and duals allowed. One change of basis acts on every occurrence of a given space. Equations on products of determinants may have signed binary exponents and arbitrary nonzero right sides. Dimensions, slots and entries are charged explicitly. Reject malformed encodings. Zero dimensions can be removed by the conventions of that theorem.

The proof uses the subgroup codes and uniquely verified tensor section tests from Sections 2, 5, 6 and 9 of the cited preprint. We specify the dependence below. We do not assume a general conversion from SPP to ListP. For EP and ListP see [Borchert, Hemaspaandra and Rothe, Sections 2 and 4](https://arxiv.org/pdf/cs/9907041).

We keep the full comparison coset, the order of a proposed subgroup and two orbit counts. Replacing the comparison set by its decision bit would lose the information used by the proof.

## 2. An unsigned conversion using a score

A #P count counts strings of polynomial length tested deterministically in polynomial time. Require a single encoding of all padding and auxiliary data. Consider such a verifier assigning an integer score between $0$ and $s$, for a known polynomial bound $s$. Let $c_i$ count the words of score $i$. Empty support means no. Suppose the highest occupied row $h$, if any, has **exactly** $D$ words, where $D$ is a known positive polynomial-bit integer. Lower counts are arbitrary.

**Lemma 2.** If $D$ is in FP, one can obtain count zero on no instances and
$$
 D^{s+1} b^{h(m+1)}
$$
on yes instances. Here $m$ is a known common polynomial witness length for the original rows, and $b\ge2$ is supplied in binary. The special case $D=1$ gives the [unique highest score construction](../UniqueScoresAndIsomorphism/structure.md#2-turning-the-last-nonempty-row-into-a-power-of-two).

**Proof.** Start with a domain of size $U_{-1}=1$ and no accepting strings. Put
$$
 U_i=D b^{m+1}U_{i-1},\qquad
 F_i=D F_{i-1}+c_i(U_{i-1}-F_{i-1}).
$$
Use a tag in $[0,D)$, a base-$b$ digit, a word of $m$ base-$b$ digits, and a previous domain element. Binary encodings outside any of the required ranges are invalid, even when complementing a test. There are two disjoint accepting cases.

* With digit zero and the new word all zero, allow every tag and require that the previous element be accepted.
* With digit one and tag zero, require an original binary score-$i$ word in the new positions and require that the previous element fail its test.

The verifier uses one recursive evaluation on a specified shorter word. The second term complements that deterministic test only within its domain. This yields exactly the recurrence with polynomial time and length. If there is no occupied row the count remains zero. At the highest occupied row the two terms combine to $D U_{h-1}$. Later rows multiply by $D$ each, giving the stated formula. $\square$

It suffices to have a refinement of each score by polynomial-bit labels, possibly exponentially many. Suppose only one label at the top is occupied and its count $d$ can be computed from the label and divides a known $D$. Multiply each accepted word by $D/d$ tags, using its own label. For lower rows a label can use a hypothetical count that differs from its actual count. One must ensure polynomial-time tests, positive scaling on the true top and no new occupied rows. Uniquely checked auxiliary field and factorization transcripts can be included inside each **original** word. These transcripts need not be computed to choose $D$ or the domain sizes.

## 3. Multiplicity from a normalizer and a transporter

Let $G$ be the ambient product of general linear groups. Write $N=|G|$, let $H$ be the stabilizer of the source satisfying the homogeneous determinant equations, and let $X$ be the comparison set. Thus $X$ is empty or $gH$. Put $a=|H|$. Both membership predicates are deterministic polynomial-time tests. The ambient order is in FP by multiplying the factors $q^d-q^i$, $0\le i<d$, for each dimension $d$ over the field of order $q$.

Use the primes $\Pi$ dividing $N$, adjoining 2 if absent. Let $t=|\Pi|$. The sorted factorization has a unique verifiable encoding by checking products, primality and distinctness, with canonical binary representations. Guess this encoding **inside** each witness. The choice of $t$ here does not require a deterministic factorization algorithm.

For every $\ell\in\Pi$ we require a family of codes for some $\ell$-subgroups $P\le H$, containing every Sylow $\ell$-subgroup once. There may be smaller subgroups. Each code must give $|P|$ and permit two independent unsigned decorations with counts
$$
  \frac{|X|}{|P|}\quad\text{and}\quad
  \frac{|N_H(P)|}{|P|},
$$
respectively. The first count is zero when $X$ is empty. A decoration need not literally output a representative if the count is realized in another way.

Here are the precise inputs to this requirement from the tensor proof.

**Small primes and defining characteristic.** For $\ell$ at most the sum of dimensions, or equal to the characteristic, use the [prime-power subgroup codes of Section 5](https://hexagonmath.org/pdf/2612.09926v1#page=12). These give a unique polynomially verifiable code, generators, membership and order, and a unique representative of each $gP$. Check the generators in $H$. For one decoration guess a canonical representative and test membership in $X$. For the other, test membership in $H$ and normalization of $P$ on its generators. Containment of the conjugate in $P$ implies equality by equal orders. These are unsigned tests with the unique field transcripts of the cited result. If the total dimension is less than two and the characteristic is odd, use the next construction for $\ell=2$. Use the direct trivial-group case below if $N=1$.

**Larger nondefining primes.** Use [Sections 6 and 9 of the tensor proof](https://hexagonmath.org/pdf/2612.09926v1). We recall why the tests remain unsigned. For a commutative reduced unital subalgebra $A$ of the block matrix algebra, the tensor section test counts $H\cap A^\times$ and decides nonemptiness for $H$ or $X$ in a prescribed translate of $A^\times$, by a uniquely verified computation. This uses the tensor-specific section test. Merely signed access to the same answers would be insufficient here.

Write $K=H\cap A^\times$, and let $P$ be its $\ell$-primary subgroup. Guess the unique echelon basis of $A$, checking the algebra conditions, and require $A=k[P]$ where $k$ is the ground field. To test this equality it suffices that no maximal proper unital subalgebra $B$ of $A$ has $|H\cap B^\times|$ with the same $\ell$-part as $|K|$. Indeed equality of the parts says that $B$ contains $P$, since $K$ is abelian. The maximal subalgebras in a product of fields are obtained by a maximal subfield restriction or identification of two isomorphic factors via a field isomorphism. This gives a polynomial list using the field transcripts of Section 6. Hence there is a single passing code for each represented $P$. Every Sylow group occurs. At such a prime all $\ell$-subgroups are abelian and their spans are reduced, by the large-prime argument there. For a Sylow $P$ its span cannot enlarge the $\ell$-part inside $H$.

Guess a subspace $U=gA$ by its unique echelon basis. For each primitive idempotent $e$ choose the first basis vector $u_e$ with $u_e e\ne0$, rejecting on failure. Set $r=\sum_e u_e e$. Check that $r$ is invertible, $U=rA$ and $X\cap rA^\times$ is nonempty. For a genuine $gA$, the element $g^{-1}r$ is nonzero on every field factor, proving invertibility. Two elements of $X$ yield the same subspace precisely when their quotient, in the order $g^{-1}g'$, is in $K$. Thus the count is $|X|/|K|$. Multiply by $|K|/|P|$ by a tag.

For the normalizer run the construction with $H$ in place of $X$ and require also $rAr^{-1}=A$. Inside $H$ normalization of $P$ implies preservation of its span and the converse holds since $P$ is characteristic in $K$. The condition is unchanged under right multiplication by $A^\times$. Therefore the second count is precisely $|N_H(P)|/|P|$ after the same tag multiplication. This explains why no unsigned test for being a Sylow subgroup was required.

### The last occupied score

Take one such code per prime, with both decorations. Write $\ell^{j_\ell}$ for the coded order. Before adding any more tags, score the tuple by
$$
 i=\sum_{\ell\in\Pi} j_\ell,\qquad d=\prod_{\ell\in\Pi}\ell^{j_\ell}.
$$
We have $d\mid a$ and $a\mid N$. If $X$ is empty there are no witnesses. Otherwise the largest score is $h=\Omega(a)$, where $\Omega$ counts prime factors with multiplicity and $\Omega(1)=0$. There is just one vector $(j_\ell)$ at that score, since each coordinate is bounded by the corresponding valuation of $a$ and the maxima can be attained simultaneously.

At the top fix a Sylow $\ell$-subgroup $P$. All such subgroups are conjugate in $H$. Thus summing over codes and decorations at this prime gives
$$
 [H:N_H(P)]\cdot\frac{a}{|P|}\cdot
 \frac{|N_H(P)|}{|P|}
 =\left(\frac{a}{|P|}\right)^2 .
$$
The product over primes is $a^{2(t-1)}$. In particular **the number of distinct Sylow subgroups has disappeared**. No evaluation of their number is used.

Put $s=\operatorname{bitlength}(N)$ and $D=N^{2s}$. Then $h\le s$ and $t-1\le s$. Use one extra tag of range
$$
 D/d^{2(t-1)}
$$
at **every** score. This is a positive integer with polynomial bit length even away from the top. The highest count is now $D$. All transcripts, including the factorization of $N$, have a common polynomial length $m$ after canonical padding. The construction can use a fixed polynomial upper bound for $m$ without knowing the factorization. Lemma 2 yields Theorem 1 with
$$
 Q(x)=D^{s+1},\qquad e(x)=(m+1)\Omega(a).
$$
The same proof handles a trivial ambient group by direct comparison, with $Q=1$ and $e=0$. The list for base two contains at most $s+1$ numbers of polynomial bit length. $\square$

**Other comparisons.** This is a general theorem for a group of known ambient order with the positive subgroup and decoration tests in this section. It does not require the normalizer-of-normalizer step of the signed decision proof. In particular it applies to the matrix version when all relevant tests have unique transcripts. The version with arbitrary signed membership tests alone is outside these hypotheses.

## 4. Removing the scale when the exponent is accessible

The factor $Q$ can have odd divisors. Theorem 1 alone therefore gives no EP assertion. Here is one sufficient condition for removing it, and an application where the order of the stabilizer itself may be exponential.

**Lemma 3.** Suppose a count $f$ is zero off a language and $Q2^e$ on it, with $Q>0$ in FP, and $0\le e\le l$ for a known polynomial bound $l$. Suppose the language has a signed decision representation supported on its positive instances, meaning two #P counts that vanish separately off the language and differ by one on it. Suppose also that $e$ on positive inputs can be supplied by a polynomial-time computation with SPP queries. Then the language is in EP. It suffices more generally that $[x\text{ positive}]2^e$ be represented by a signed count with both signs absent on negative inputs.

**Proof.** In the first formulation compute the integer $2^e$ by signed terms. Guess the answer to each oracle query, multiplying by the GapP characteristic bit or its complement as appropriate. The product kills every wrong transcript in the sum. Multiply by the given supported decision representation, so there are no terms of either sign on negative inputs. All transcripts are clocked, including incorrect ones. Write the resulting two #P counts as $a,b$, with $a-b=2^e$ on positive inputs.

There is an integer polynomial $R$ of polynomial degree and polynomial coefficient bit length satisfying $fR(f)=K$ at every allowed positive value of $f$. Take
$$
 K=\prod_{j=0}^{l}(Q2^j),\qquad
 R(Y)=\frac{K-\prod_{j=0}^{l}(Q2^j-Y)}{Y}.
$$
The numerator has zero constant term. Thus only a formal shift of coefficients is used. Both $K$ and the coefficients of $R$ are computable in FP. The upper bound $J=Q2^l$ on the factors gives coefficient bit length $O((l+1)\log(2J))$. Expanding the polynomial on a count gives a GapP function by guessing a monomial, a coefficient tag and independent tuples of counted words.

Choose a sufficiently large polynomial integer $T$ and write
$$
 2^T=C Q+r,\qquad 0\le r<Q.
$$
Consider the expression
$$
 r a+(K-r)b+ f\big(C-R(f)b\big).
$$
This is an unsigned count. Indeed $K\ge Q$. For the bracket write $R(f)b=u-v$ with $u,v$ unsigned counts. Choose $T$ so that $C$ exceeds the entire binary witness domain of $u$, whose length is polynomial and independent of $T$. For instance take that length plus the bit length of $Q$ plus two. Embed the domain into $[0,C)$ and complement the test there, then add $v$. This uses no division of a #P function.

On a positive input the expression equals
$$
 r(a-b)+K b+C f-fR(f)b=(r+C Q)2^e=2^{T+e}.
$$
On a negative input $a,b,f$ all vanish. This proves the lemma. $\square$

The identity is uniform for a variable scale, including a scale of exponential magnitude. Using base $b_0\ge2$ throughout, with $b_0^T$ in place of $2^T$, proves the corresponding assertion for that base.

### A polynomial number of Sylow subgroups

**Corollary 4.** For tensor comparison on the promise that the number of Sylow $\ell$-subgroups of $H$ is polynomially bounded for each prime $\ell$, one obtains EP acceptance. This includes nilpotent stabilizers of arbitrary size. No generating lists or orders are supplied. The statement is an acceptance guarantee on this promise, or an ordinary EP result for any uniform family satisfying it.

**Proof.** Fix the promised polynomial bound $B$ and use the codes of Section 3 without decorations. For each prime guess a nonempty sorted list of at most $B$ distinct codes, all of the same order $\ell^j$. Use canonical transcripts. Maximize the pair $(j,\text{list length})$ in this order, for example by score $(B+1)j+\text{list length}$. On the promise the unique optimal list is the list of all Sylow subgroups. Combine the primes with a sum of these scores and include the uniquely verified ambient factorization. Hence the global maximizer is unique and has polynomial score.

To see that the needed information can be recovered without a promise oracle, let $u_i$ count lists of global score $i$ and $v_i$ count those satisfying any specified polynomial-time condition. Then
$$
 \sum_i v_i\prod_{j>i}(1-u_j)
$$
is an ordinary GapP expression. On promised inputs it gives the truth bit of that condition on the unique optimum. Lower terms vanish because of the factor from the top, and upper terms vanish since those rows are empty. One may also replace $v_i$ by a weighted sum with any polynomial-bit integer weight, in particular $2^{(m+1)\sum_\ell j_\ell}$ where $j_\ell$ is read from the list. No correctness off the promise is required.

For tensor comparison both signed path types can be required to vanish on a negative input by the outer decoration check in [Corollary 10.1 of the signed tensor proof](https://hexagonmath.org/pdf/2612.09926v1#page=29), as explained in the [supported comparison argument](../UniqueScoresAndIsomorphism/structure.md#4-where-cancellation-enters). Multiply the weighted gap by that signed decision, then apply Lemma 3. A finite nilpotent group has a unique Sylow subgroup for every prime, so $B=1$ suffices there. $\square$

The number of individual Sylow subgroups is bounded separately per prime. There is no polynomial bound required on the number of tuples consisting of one Sylow subgroup for every prime. Even on the promise, a unique optimal list of subgroups need not give a canonical representative in the full transporter.

### A stronger conclusion at small prime-power index

Suppose that for **some** prime $\ell$ the index of a Sylow subgroup in $H$ is at most a specified polynomial $B$. For this promise the comparison itself has a verifier with a unique highest-scoring witness, in the sense of [the score condition](../UniqueScoresAndIsomorphism/structure.md). For each possible choice of $\ell$ use a nonempty sorted list of at most $B^2$ distinct records. A record consists of a subgroup code of order $\ell^j$ and its first decoration only. Use common $\ell,j$ within a list. Prefer larger $j$ within the prime, then longer lists. This alone could make a prime of large index win with too many records. To avoid that problem order first by the integer **order** $\ell^j$ in the sorted list of all prime powers dividing $N$, including 1, then break ties between primes by their index in $\Pi$, then prefer longer lists. There are polynomially many ordered keys and ranks are computed from the verified factorization.

On a positive input the winning prime power is the largest Sylow order of any prime. Its index is at most $B$. At this order the number of subgroup codes is at most the index, by conjugacy, and the first decoration count is that same index per code. All records together therefore fit in the bound, and the only maximizing list is the entire list. On a negative input there is no decoration for any record. All lengths and scores are polynomial. This also covers the trivial group by the adjoined prime.

## 5. Positive combinations with different scales

Write $\mathcal G_b$ for the languages with a #P count that is zero on negatives and has the form $Q(x)b^e$ on positives for a single positive FP scale $Q$, a fixed integer base $b\ge2$, and an unknown nonnegative exponent $e$. The exponent is polynomially bounded by the witness length. In the relativized definition FP and #P may both access the oracle. This is local notation. Directly
$$
 \mathsf{EP}\subseteq\mathcal G_2\subseteq\mathsf{ListP}.
$$

**Theorem 5.** Each $\mathcal G_b$ is closed under deterministic polynomial-time positive truth-table reductions. It also equals the class defined by a polynomial range of scores where only the highest occupied row $h$ has to have count $Q_h(x)b^e$. Here the positive scales for all rows must be uniformly computable in polynomial time.

**Proof.** For the score assertion, let $A=\prod_i Q_i$ and multiply each score-$i$ witness by $A/Q_i$ using an integer tag. The highest occupied count is now $A b^e$. Apply [the score formula (4)](counting.md#3-only-the-first-successful-test-needs-to-respect-the-count-promise) with lists consisting of $A b^j$ over all feasible exponents. A witness length bound suffices for the exponent range. The formula gives $D^k Z^h A b^e$ on positives, with $D$ in FP and $Z$ chosen to be a power of $b$. Thus the scale is $D^k A$. The converse uses one row.

For the truth-table assertion let $k$ be the number of queries, $Q_i$ the scales, $A=\prod_i Q_i$, and $c_i$ the counts. The zero-query case is deterministic. Use the lists $Q_i b^j$ and the polynomials $p_i,J_i$, common denominator $D$, and signed witness length $w$ from [the positive truth-table proof](counting.md#2-a-formula-for-an-arbitrary-monotone-decision). In its formula (1) replace the coefficient $q_{|S|}$ by
$$
 q(S)=D^k Z^{|S|}\prod_{i\notin S}Q_i,
 \qquad Z=b^z\ge 2^{k+kw} A .
$$
One can use $z=k+kw+\operatorname{bitlength}(A)$. After grouping by $T$, the leading coefficient is $q(T)$. For $t=|T|\ge1$, all lower terms together have a signed witness domain of size at most
$$
 2^{k+kw}D^k Z^{t-1}A\le q(T).
$$
Indeed the coefficient tag for $S\subsetneq T$ ranges below the integer $q(S)/D^{t-|S|}$, bounded by $D^k Z^{t-1}A$. Thus the same rejection test inside the leading interval realizes the bracket by an unsigned count, including when some $Q_i$ have prime factors outside $b$. For $T$ empty there are no lower terms.

Let $R$ be the true set of yes answers. The only possible nonzero summand is the one for $R$. On a positive decision the output is
$$
 q(R)\prod_{i\in R}c_i
 = D^k A\, b^{z|R|+\sum_{i\in R} e_i}.
$$
The scale is independent of the unknown set $R$. On a negative decision the count is zero. $\square$

**Consequence.** Any polynomial-time nonadaptive batch of the comparisons of Theorem 1 with a monotone polynomial-time final decision lies in $\mathcal G_2$, hence in ListP. Fields, dimensions, determinant data and stabilizers can all differ across the batch. This includes asking whether at least a given number of the comparisons succeed. The proof also works for a fixed finite collection of common bases by using all possible exponent vectors and taking $Z$ to be a power of the first base.

## 6. How much does the scale change?

**Proposition 6.** Relative to one oracle,
$$
 \mathsf{EP}^O\subsetneq\mathcal G_2^O
 \subsetneq\mathsf{ListP}^O\subsetneq\mathsf{NP}^O .
$$
The first separation even excludes deterministic polynomial-time adaptive access to an EP language together with direct access to $O$.

**Proof.** For the first step use an oracle block with $2^n$ positions at each length $n\ge1$, containing either zero or $s=3^{\lfloor n/2\rfloor}$ marks. The language on $1^n$ asks whether the block is nonempty. It is in $\mathcal G_2^O$ by guessing a single marked position, with scale $s$ and exponent zero. Reject all other strings.

Freeze everything except one fresh block. If an inner EP representation is invalid for any legal block and relevant query, fix that violation. Otherwise, on legal placements the membership bit is represented over $\mathbb F_3$ by the **square** of the inner count, since powers of two are units modulo three. The count has polynomial degree as a function of the block bits by summing over verifier transcripts. Squaring doubles the bound. Direct queries have degree at most one. Expand a deterministic outer computation over all transcripts, multiplying the answer polynomials or their complements along each path. This gives a polynomial of polynomial degree for its answer on all legal placements, even for adaptive queries.

For sufficiently large $n$, restrict to $2s-1\le 2^n$ positions and take the multilinear representative. If the computation were correct its constant term would be zero and its degree would be less than $s$. Sum over placements of exactly $s$ marks. A monomial of degree $j$ with $1\le j<s$ contributes
$$
 \binom{2s-1-j}{s-j}\equiv0\pmod 3,
$$
since $(1+X)^{2s-1-j}=(1+X^s)(1+X)^{s-1-j}$ over $\mathbb F_3$. The target sum is $\binom{2s-1}{s}\equiv1$ by the same identity. This contradiction gives a failing placement. Use the [fresh block convention](counting.md#stage-convention) to preserve it.

For the second step apply [Theorem 4 on conjunctions](counting.md#6-conjunction-has-an-oracle-threshold-for-listp) with $k(n)=n$ and $r(n)=2$ for positive lengths. The single language that takes a row index along with the input and performs that row's test belongs to ListP, with at most two listed positive values. Reject malformed encodings. If this language belonged to $\mathcal G_2^O$, Theorem 5 would put the conjunction in $\mathcal G_2^O$, contradicting that theorem on conjunctions. The conjunction itself belongs to $\mathsf{NP}^O$ by guessing all witnesses, giving the last strict step. Use distinct tags and freeze all queried lengths at each stage to obtain one oracle. $\square$

More generally the same argument at the second step excludes membership of this two-value language in **any** subclass of relativized ListP closed under uniform polynomial conjunctions. This includes the variant of Theorem 5 with any fixed finite set of common bases. The results leave open whether arbitrary tensor comparison in Theorem 1 admits a power-of-two count without a scale.

## 7. Adaptive queries and the role of prefix information

Use [Selman's positivity condition as stated in Definition 1.1 of *On the Power of Positive Turing Reductions*](https://arxiv.org/pdf/cs/9906028#page=2). A deterministic polynomial-time oracle machine $M$ is positive when $A'\subseteq A$ implies $L(M^{A'})\subseteq L(M^A)$ for all pairs of answer sets. Later queries can depend on earlier answers. The clock applies to every answer history.

**Theorem 7.** Let $A$ be the queried language.

1. If $A\in\mathsf{EP}$ or $A\in\mathcal M$, then $L(M^A)$ belongs to the same class for any fixed number of rounds of parallel queries. More generally let $q_i$ be the number of queries in round $i$, possibly depending on earlier rounds. It suffices that $\prod_i(q_i+1)$ be polynomially bounded along every history.
2. The same holds for $\mathcal G_b$ if a positive integer in FP is divisible by the product of scales of the yes queries along the truthful accepting history on each positive input.
3. If $A\in\mathcal E$ or $A\in\mathcal D$, then $L(M^A)$ belongs to the same class with **arbitrary polynomial-time adaptivity**.

All three assertions relativize with a background oracle held fixed. In parts 1 and 2 it is sufficient that $L(M^{A'})\subseteq L(M^A)$ for every $A'\subseteq A$.

**Proof of parts 1 and 2.** Guess an accepting answer transcript, deriving each query by simulating the machine. Require consistent answers on repetitions, unique padding, and a witness for every yes answer. There are no guessed proofs of no answers. Any passing transcript is realized by the subset of $A$ consisting of its yes queries. Positivity gives soundness. Conversely, the truthful accepting transcript has witnesses.

Score by the numbers of yes answers per round, with the first round most significant. Start with the interval $[0,1)$. In round $i$ split the current interval into $q_i+1$ equal half-open intervals and keep the one indexed by the number of yes answers, starting at zero. For a polynomial upper bound $B$ on the product in part 1 and final left endpoint $v$, use score $\lfloor Bv\rfloor$. All arithmetic uses polynomial-bit rationals. Compared with the truthful transcript on a positive input, the first differing round asks exactly the same queries and can only lose yes answers. Its final interval lies to the left of the truthful one and has length at least $1/B$. Thus the truthful transcript wins strictly. For EP, its witness count is a product of powers of two, with the empty product one. Apply [Theorem 2 for scores](counting.md#3-only-the-first-successful-test-needs-to-respect-the-count-promise). The one-round case gives a second proof of positive truth-table closure.

For $\mathcal M$, within the transcript use the sum of the individual witness scores as a secondary score. A common polynomial bound on that sum lets us encode the two priorities by one polynomial-range score. Each yes answer now contributes a unique best witness, so the overall maximizer is unique.

For $\mathcal G_b$, write $C(x)$ for the supplied multiple. Compute the product $P$ of scales along the guessed transcript with one factor per yes answer, including repetitions. Reject if $P$ does not divide $C$. Add a tag of range $C/P$. The truthful top row now has count $Cb^e$, where $e$ is the sum of the true yes exponents. Apply Theorem 5. $\square$

**Application to tensor queries.** Part 2 holds for the comparisons of Theorem 1 whenever the field orders on the truthful yes queries belong to a polynomial-size list computed in advance. The comparisons themselves can still depend on all previous rounds. Choose a common polynomial upper bound $u\ge1$ on the number of queries, the number of spaces per query, all dimensions and the bit lengths of ambient orders on well-formed queries. Such a bound follows from the time bound and the explicit presentation. Form
$$
 C=\left(\prod_{q}\prod_{d=1}^{u}
       \prod_{i=0}^{d-1}(q^d-q^i)\right)^{2u^3(u+1)}
$$
over the listed integers $q\ge2$. The expression has polynomial bit length. Each ambient order is a product of at most $u$ general linear orders. Its scale in Theorem 1 raises it to $2s(s+1)$ with $s\le u$. Thus the displayed exponent covers all repetitions in all yes queries together. In particular the conclusion applies over one fixed field. This method also proves the nonadaptive result when the queried fields vary freely, since their orders can then all be read in advance.

**Proof of part 3.** Recall that SPP characteristic bits may be composed through a deterministic polynomial-time oracle computation. Guess a consistent answer transcript, multiply the signed characteristic bits for its yes answers and their signed complements for its no answers, and sum over accepting transcripts. Only the truthful transcript can have nonzero product. Polynomially many products, sums over polynomial-length strings and integer signs have GapP representations by recording one term of each factor and multiplying their signs.

For $\mathcal D$ start with the signed test whose two signs vanish separately off $A$. Use that expansion for every yes query and one minus that expansion for every no query. On a negative outer input, every consistent accepting transcript must have a false yes answer by positivity. Thus it has a factor with no paths of either sign. The signed test is supported as required.

For $\mathcal E$ use an NP witness consisting first of the answer transcript in chronological order, then one witness of the given verifier for each yes answer. Use fixed polynomial bounds for both parts, canonical zero padding, and deterministic checks of consistency, acceptance and all witnesses. We show how to decide extendibility of any prefix with SPP queries.

* During the transcript part, replay the supplied answers. Reject inconsistent repetitions, invalid padding and any claimed yes outside $A$. Membership in $A$ uses the empty prefix of its verifier. Let $F$ be the set of queries already answered no. Simulate the machine on $A\setminus F$. This oracle realizes all answers so far. If the simulation accepts, a completion exists by choosing witnesses for its yes answers. Conversely any valid completion is realized by its set of yes queries, a subset of $A\setminus F$. Positivity implies acceptance on $A\setminus F$.
* Once the answer block is complete, check the transcript, then test the supplied witness prefixes for the individual yes queries, using the given SPP prefix test. Check padding directly. The missing suffixes can be chosen independently.

The resulting prefix predicate is in SPP by the signed composition just proved. This proves the claim for $\mathcal E$. $\square$

With one query per round the naive mixed-radix score in part 1 can be exponential. Part 3 works with that many histories because signed composition can eliminate incorrect transcripts. This leaves the unrestricted positive Turing closure question for EP unresolved here.
