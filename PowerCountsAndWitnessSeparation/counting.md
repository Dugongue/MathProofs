# Positive truth-table closure for EP and limits of listed counts

## 1. Power-of-two witnesses

Borchert, Hemaspaandra and Rothe ask whether EP is closed under disjunctive reductions or union in [*Restrictive Acceptance Suffices for Equivalence Problems*, Section 4](https://arxiv.org/pdf/cs/9907041#page=11). We obtain an affirmative answer to both questions by a single unsigned construction. We make no historical priority claim.

A **count** means the number of accepted binary strings of a prescribed polynomially bounded length for a deterministic polynomial-time verifier. Unused bits must be canonical. Such functions form #P. A language is in $\mathsf{EP}$ when there is a count which is zero on negative instances and a power of two on positive instances, including possibly one. A positive truth-table reduction generates a polynomial list of queries without using the answers. Its polynomial-time decision function on the answer bits is nondecreasing in every coordinate on the whole Boolean cube.

**Theorem 1.** $\mathsf{EP}$ is closed under deterministic polynomial-time positive truth-table reductions, including disjunction, threshold and majority. The same holds for powers of any common integer base $b\ge2$ of polynomial bit length, with the base known to the construction. All constructions relativize.

For the ordinary class use $b=2$. For any other fixed base the analogous class allows powers of that base. If the base varies the conclusion is a count that is zero or a power of the supplied common base. A polynomial list of queries to one fixed EP language suffices for the usual closure statement. Several fixed languages can be combined by tagging.

### The two-input case

Let $x,y$ be the counts, with positive values among $1,2,\ldots,2^m$ restricted to powers of two. Put
$$
 D=2^{m(m+1)/2},\qquad
 p(X)=\prod_{j=0}^{m}(1-X/2^j)=1-XJ(X)/D.
$$
The polynomial $J$ has integer coefficients. On the allowed positive values $xJ(x)=D$. With a sufficiently large power of two $C$ consider
$$
 D(x+y)+xy\big(C-J(x)-J(y)\big).
$$
If both counts vanish the value is zero. If exactly one is positive the value is $D$ times that count. If both are positive it is $Cxy$. Thus every positive value is a power of two.

The bracket is an unsigned count. Each $J(x)$ expands into a difference of two counts with polynomial witness lengths, by choosing a monomial and guessing witnesses for its factors and a tag below the absolute coefficient. The coefficients have polynomial bit length and are computable by successively multiplying the linear factors. Write $J(x)+J(y)=a-b'$ with $a,b'$ such counts. Choose $C$ to be the size of the binary witness domain of $a$, padding canonically to a known sufficient length. Then $C-a$ counts the strings on which the deterministic verifier for $a$ rejects, and $b'$ is added by a disjoint alternative. This argument takes no complement of an existential decision. The old predicate is evaluated on a specific string.

For polynomially many queries we give a direct construction to control the growth of witness lengths.

## 2. A formula for an arbitrary monotone decision

Let $k\ge1$ be the number of rows, $c_i$ their counts and $R=\{i\mid c_i>0\}$. For now allow each row a polynomial-time computable polynomial-size list $L_i$ of possible positive counts of polynomial bit length. Empty lists may be augmented by one. We require $c_i\in L_i\cup\{0\}$. Let $h(S)$ be a monotone polynomial-time Boolean decision on subsets of $[k]$, with the original input also available.

Choose a positive integer $D$ divisible by each $\prod_{a\in L_i}a$. Its bit length is polynomial, for example by taking the product over all the lists. When the lists consist of powers of $b$ we may take $D$ a power of $b$. Define
$$
 p_i(X)=\prod_{a\in L_i}(1-X/a)=1-XJ_i(X)/D.
$$
Each $J_i$ has integer coefficients, obtained by subtracting the numerator of $D p_i$ from $D$ and shifting degrees down by one. The degrees, bit lengths and time to obtain the coefficients are polynomial, since the sum of the absolute coefficients of $D p_i$ is at most $D2^{|L_i|}$. Each $J_i(c_i)$ has a uniform signed witness representation with a polynomial length bound $w$ independent of the values of the counts. A signed representation is a deterministic polynomial-time predicate on a fixed-length string with values $-1,0,1$, summed over strings. Use the monomial construction above, with the sign of the coefficient and a distinguished empty tuple for a constant term.

Let $Z$ be a sufficiently large positive integer specified below. For $0\le s\le k$ set $q_s=D^k Z^s$. We claim that the following value is a genuine unsigned count,
$$
 F=\sum_{S\subseteq[k],\,h(S)=1}
 q_{|S|}\prod_{i\in S}c_i\prod_{j\notin S}p_j(c_j).
 \tag{1}
$$
When evaluated, every term vanishes except possibly $S=R$. Indeed, a positive index left outside gives a zero $p_j$, and a negative index included gives a zero $c_i$. It follows that
$$
 F=h(R)\,q_{|R|}\prod_{i\in R}c_i .
 \tag{2}
$$
Empty products equal one.

### Regrouping and removing the signs

Expand every $p_j(c_j)$ in (1). Group the terms by the set $T$ of indices supplying a factor $c_i$, counting both the original indices in $S$ and indices added in the expansion. Every surviving group has $h(T)=1$ by monotonicity. Conversely every $T$ with $h(T)=1$ has the term from $S=T$. For $t=|T|$ its entire contribution is
$$
 \left(\prod_{i\in T} c_i\right)
 \left[
 q_t+
 \sum_{\substack{S\subsetneq T\\ h(S)=1}}
 (-1)^{t-|S|}
 \frac{q_{|S|}}{D^{t-|S|}}\prod_{j\in T\setminus S} J_j(c_j)
 \right].
 \tag{3}
$$
The fractions here are integers by the factor $D^k$. Monotonicity is used only in ensuring the leading positive term is always present.

For $t\ge1$ the lower sum inside the brackets has a signed witness domain of size at most
$$
 B_t=2^{k+kw}q_{t-1}.
$$
Indeed use a bit vector for $S$, $k$ strings of $w$ bits, and a tag in $[0,q_{t-1})$. Test the subset and $h$ conditions. Require the tag to be below $q_{|S|}/D^{t-|S|}$ and require zero strings outside $T\setminus S$. Multiply the signs including the displayed sign. Invalid records give zero. All integers used for bounds have polynomial bit length provided $Z$ does. The record domain can be indexed by $[0,B_t)$ by mixed radix, even when a tag range is not a power of two.

Choose $Z\ge 2^{k+kw}$, taking for instance $b^{k+kw+1}$ for the common-base claim. Then $B_t\le q_t$. If the positive and negative records of this sum number $P_t,N_t$, the bracket is
$$
 (q_t-N_t)+P_t.
$$
Count all indices in $[0,q_t)$ except those below $B_t$ decoding to negative records, and separately count all positive records. This is an unsigned polynomial-time test. Indices outside the specified ranges are rejected, including during complementation. For $t=0$ only the leading term occurs.

Finally guess $T$ once, require $h(T)=1$, include one ordinary accepting witness per index in $T$, and use the bracket test. All choices have polynomial length and unique padding. This realizes (1) by (3). For powers of $b$ the product in (2) and both scaling factors are powers of $b$. The case $k=0$ is a deterministic decision. This proves Theorem 1. $\square$

### Consequences for listed counts

For $\mathsf{ListP}$, defined in Section 4 of the same [paper](https://arxiv.org/pdf/cs/9907041#page=11), the positive count must lie in a polynomial-size list of positive integers computable in polynomial time from the input. Zero is reserved for negative inputs. Formula (2) proves closure under monotone truth tables with a **constant** number of queries. Enumerate all possible support sets and choices of positive counts and list the resulting positive values of (2). More generally the proof works whenever the possible products of the selected positive counts are covered by a polynomial-time computable list of polynomial size. One includes all $k+1$ possible scaling factors.

For instance, suppose the positive counts are products of powers of a fixed finite collection of integer bases, each at least two. The bases can also be supplied on the instance, provided their number is fixed and they are common to the rows. The witness bound gives a polynomial bound on each exponent. Enumerate the possible exponent vectors to form the lists. Both $D$ and $Z$ may be taken to be products of powers of those bases. In (2) the aggregate exponents still have polynomial bounds. Thus this restricted form of acceptance is closed under arbitrary polynomial-time positive truth-table reductions. General ListP lists need not have this product property.

## 3. Only the first successful test needs to respect the count promise

Here is a different relaxation. Use polynomially many uniformly specified NP verifiers, in order of increasing score $1,\ldots,k$. A yes instance has at least one occupied row. Let $h$ be the **highest** index with positive count. The guarantee is imposed on $c_h$ alone. Counts on all lower rows can be arbitrary, even outside their proposed lists. Equivalently inspect rows in descending score order and require the condition only on the first nonempty one. On a no instance all rows are empty.

**Theorem 2.** Requiring $c_h$ to be a power of two gives exactly EP. Requiring $c_h\in L_h$ for polynomial-time supplied lists gives exactly ListP. This also holds for any common base and for the fixed number of common bases described above.

**Proof.** One row gives one implication. For the other, keep the notation $D,J_i,p_i,q_i$ with $Z$ to be chosen again. Consider
$$
 G=\sum_{i=1}^k q_i c_i \prod_{j=i+1}^k p_j(c_j).
 \tag{4}
$$
On a negative input this is zero. On a positive input every summand below $h$ contains $p_h(c_h)=0$, even if other factors are neither zero nor one. The higher terms vanish since their own counts are zero. Thus $G=q_h c_h$. This is a power of two in the first case and belongs to $\bigcup_i q_i L_i$ in the second.

To implement (4), expand it formally and group by the **largest** contributing index $a$. There is a leading term $q_a c_a$. Every other term comes from some $i<a$ and a subset $U\subseteq\{i+1,\ldots,a-1\}$, with one more nonconstant factor at $a$. After removing $c_a$, its contribution is
$$
  (-1)^{|U|+1}
  \frac{q_i}{D^{|U|+1}}\,
  c_i J_a(c_a)\prod_{j\in U}c_j J_j(c_j).
$$
This is an integer coefficient times a signed product on specified witness strings. In particular no active lower count needs to be a power of two or even to lie on its list.

Take $m$ a common upper bound on the original witness lengths. Use $k$ bits to specify $i$ by a one-hot encoding and $k$ bits for $U$, at most $k(m+w)$ bits for the witness strings, and an integer below $q_{a-1}$ for the coefficient tag. Require unused positions to be zero. Thus $Z\ge 2^{2k+k(m+w)}$ suffices to fit the signed lower sum in $q_a$ slots. Complement its negative records and add its positive records as in Section 2. Pair this unsigned bracket with a witness for $c_a$ and sum over $a$. This proves the claim. $\square$

The uniqueness condition of the [unique score construction](../UniqueScoresAndIsomorphism/structure.md) is therefore one instance of a more general elimination of score levels. In particular a verifier with an unknown highest occupied score and a power of two optimal witnesses needs no separate procedure for finding that score to obtain an EP test. Theorem 2 does require an ordering. Sections 4 and 5 show what can go wrong if one is merely told that some row has count one.

**Corollary.** ListP is closed under polynomial-time disjunctive reductions. Use the tests as score rows in any fixed order. All nonempty rows have a listed count, so in particular the highest one does. Together with the bounded-query result of Section 2 this gives closure under polynomial-size disjunctions of bounded-width conjunctions. Section 6 gives a different relativized behavior for unrestricted conjunctions.

## 4. Two rows against adaptive listed counts

We use the following notation from the [earlier notes on isolation](../UniqueScoresAndIsomorphism/counting.md).

* A language belongs to $\mathcal I_2$ if it has two #P counts which are both zero on no instances, and on yes instances at least one of them is exactly one. Either row can be that row and the other count is unrestricted.
* A language belongs to $\mathcal D$ if it has two counts $a,b$ that both vanish on no instances and satisfy $a-b=1$ on yes instances. In particular $\mathcal I_2\subseteq\mathcal D$ by $x+y-xy$ for the two row counts $x,y$.
* A language belongs to $\mathcal E$ if some NP verifier for it has its language of extendible witness prefixes in SPP. Here SPP means that the characteristic function is a difference of two #P counts.

The definition of $\mathcal D$ yields another collapse. If there are polynomially many pairs $(a_i,b_i)$, all individually zero on negatives and at least one satisfying $a_i-b_i=1$ on positives, the result still lies in $\mathcal D$. Expand $1-\prod_i(1-a_i+b_i)$ over nonempty index sets, choosing one contributing path for each selected index. The sign is determined by the term, and on negatives there are no paths contributing either sign. Conversely one pair suffices for every $\mathcal D$ language. This relaxation permits cancellation within a row.

For an oracle $O$ and classes $\mathcal C_1^O,\mathcal C_2^O$ write $\mathsf{BPP}^{O,\mathcal C_1^O,\mathcal C_2^O}$ for polynomial-time randomized decision with error at most $1/3$, direct access to $O$, and adaptive access to one fixed total language from each class. The inner verifiers and list generators may query $O$.

**Theorem 3.** There is an oracle $O$ such that
$$
\begin{aligned}
 \mathcal I_2^O
 &\not\subseteq
 \mathsf{BPP}^{O,\mathsf{ListP}^O,\mathcal E^O},\\
 \mathsf{NP}^O\cap\mathsf{SPP}^O
 &\not\subseteq
 \mathsf{BPP}^{O,\mathcal D^O,\mathsf{ListP}^O}.
\end{aligned}
$$
In particular replacing the highest-score condition of Theorem 2 by the condition that **some** occupied row has one witness does not suffice for a relativizing reduction to ListP, even with two rows. The theorem does not imply an unrelativized separation.

### A sensitivity bound

For background see [Nisan and Szegedy, *On the degree of Boolean functions as real polynomials*](https://web.vu.lt/mif/s.jukna/boolean/Nisan-Szegedy.pdf). We supply the needed estimate. A real polynomial of degree $d$ that takes only values zero and one on the Boolean cube changes from its value at the origin on at most $4d^2$ singleton inputs.

Indeed restrict to the $r$ changing coordinates and complement the output if necessary to put value zero at the origin. Average the multilinear representation on independent bits of mean $p$. The resulting polynomial $Q(p)$ has degree at most $d$, lies between zero and one on $[0,1]$, has $Q(0)=0$ and $Q'(0)=r$. For $d=0$ the result is immediate. Otherwise interpolate at $p_j=j^2/d^2$ for $0\le j\le d$. The absolute derivative at zero of the $j$th interpolation polynomial, $j\ge1$, is
$$
 \frac{d^2}{j^2}
 \prod_{\substack{1\le i\le d\\ i\ne j}}\frac{i^2}{|i^2-j^2|}
 =\frac{d^2}{j^2}\frac{2(d!)^2}{(d-j)!(d+j)!}
 \le\frac{2d^2}{j^2}.
$$
Summing and using $\sum_{j\ge1} j^{-2}\le2$ proves the bound.

A proposed machine count on fixed input, as a function of the unfixed oracle bits, is a polynomial of degree at most the time bound. Sum over transcripts, multiplying each queried bit or its complement according to the prescribed answer. This holds also for a difference of counts. If the count has a fixed range of at most $l$ integers, the indicator of change from any one value in that range is a polynomial in the count of degree at most $l$, by interpolation. This applies to ListP including zero in the allowed range. When the range list itself is generated with oracle access, fix the bits probed while producing it at the base point. On the remaining subcube the same list is used, at a cost of excluding at most the time bound many coordinates from the sensitivity estimate. All applications below admit one common polynomial upper bound on the resulting number of sensitive coordinates.

### Stage convention

Use separate tags for the two separations. At length $n$ each tag has a block of rows of $N=2^n$ bits per row. An address encodes the tag, $1^n$, a row index and an $n$-bit position. Each tag defines a unary language by its rule for accepting $1^n$, rejecting nonunary strings. The block restrictions will all allow the empty block.

Interleave requirements over clocked outer algorithms and inner representations with explicit polynomial bounds. At a stage take $n$ larger than all previously frozen lengths. Hold other fresh bits at zero. Use a polynomial $t=t(n)\ge1$ bounding the running times, query lengths and list sizes of all computations under consideration, including inner prefix tests for all possible queries over all outer random strings. The overheads from nesting a fixed number of machines are polynomial. Ensure fixed witness lengths by canonical padding, checking that padding deterministically.

If any allowed placement makes a proposed representation fail its defining requirements on a relevant input, fix that placement. For $\mathcal E$ this includes incorrect signed decisions at any relevant prefix. Thus otherwise we may assume simultaneous validity on every allowed placement for the relevant inputs. After settling the stage freeze all lengths up through the block and every possible queried address, including all computations on all coins and guesses. Unused blocks remain empty. Each failed candidate therefore stays failed.

### First block

Use two rows, with the empty block legal and negative. Every block with at least one row a singleton is legal and positive. These are all legal placements. Guessing positions in each row gives an $\mathcal I_2^O$ representation.

Fix a query to the ListP language. When positive at the empty block, choose a witnessing path. It stays positive on all but at most $t$ singleton placements in the first row. Suppose instead the query is negative at the empty block.

Let $a_x$ be its count when the only mark is $x$ in the first row. Write $b_y$ for the analogous count for the second row and $c_{xy}$ for the count with both marks. For fixed $x$ the second row can vary **arbitrarily**. Every setting is legal. By the sensitivity estimate there are at most $s$ positions $y$ with $c_{xy}\ne a_x$, where $s$ is polynomial. Similarly at most $s$ positions $x$ fail $c_{xy}=b_y$ at each fixed $y$.

When $a_x>0$, at most $4t$ positions $y$ can disturb at least one quarter of its accepting transcripts, since each transcript probes at most $t$ positions. The analogous statement holds for $b_y>0$. Discard these exceptional pairs as well. On any pair remaining after both tests, the three counts coincide. If they had a common positive value $c$, more than $3c/4$ paths from each singleton would survive on the pair. These two families of surviving paths are disjoint. Every path from a singleton must probe that singleton mark, since none accepts on empty. A path from the opposite singleton that survives the addition cannot probe the new mark. Thus the pair would have more than $c$ accepting paths.

Consequently every $x$ with $a_x>0$ must have **all** its pairs discarded. At most $2N(s+4t)$ pairs were discarded, so at most $2(s+4t)$ singleton changes are possible. This proof also works if a fixed polynomial-size range per query is promised throughout the stage without being enumerated, since only its size was used for interpolation.

For completeness the $\mathcal E$ query bound from [the prefix separation](../UniqueScoresAndIsomorphism/structure.md#5-two-obstructions-to-improving-the-witness-descriptions) has a short sensitivity proof. A query positive at empty again has a persistent path. For a query negative at empty and a fixed prefix $z$, write $U,V$ for the sets of first-row and second-row singletons respectively on which $z$ has an accepted extension. If $|U|>8t^2$ then $|V|\ge N-2t$. Otherwise choose a witness for each singleton in $U$. Some position outside $V$ is probed by fewer than half the chosen witnesses by averaging. Mark it. The prefix is dead on the empty first row and becomes live on more than $4t^2$ first-row singletons. Its signed indicator on this entire cube has degree at most $t$, a contradiction.

The same implication holds with the rows exchanged. Thus if $|U|>8t^2$ then both sets have size at least $N-2t$ for large $n$. If this occurs at the root, at least one child retains $(N-2t)/2>8t^2$ first-row singletons. Iteration gives a single full witness accepting on more than $t$ such placements. That is impossible since its deterministic verification on the empty block rejects and probes at most $t$ positions.

For fixed outer random bits follow the empty-block transcript. Every direct or inner query changes on only polynomially many first-row singleton placements. Any first difference must occur on this transcript. The chance of change for a uniform singleton is $o(1)$ by a union bound. Averaging also over outer coins shows that correctness with error at most $1/3$ on every placement is impossible. Fix a failing legal placement.

## 5. Three rows and cancellation on no instances

For the second block use rows $W,+,-$. Write $u,v$ for the numbers of marks in the last two rows. A legal negative placement has $W$ empty and $u=v$. A legal positive placement has $W$ nonempty and $u-v=1$. The unary language lies in $\mathsf{NP}^O\cap\mathsf{SPP}^O$ by testing $W$ and by the gap $u-v$.

Compare the all-empty block to a positive block with one uniform mark in $+$ and one independent uniform mark in $W$, keeping $-$ empty. We claim that each fixed inner query changes its answer with probability at most a polynomial divided by $N$. In either inner class take its **positive count** to mean the ListP count or the first count in the pair specifying $\mathcal D$. On all legal placements this count is positive precisely for a yes answer. Any query positive at empty has a witnessing path there, which survives with probability at least $1-2t/N$.

Suppose now that a query is negative at empty. Pair the positions of $+$ and $-$ by a bijection and activate each pair by a common bit, holding $W$ empty. Every setting in this cube is legal. The query's answer has polynomial sensitivity at zero. For $\mathcal D$ use the degree-$t$ signed polynomial and for ListP the range argument in Section 4. Consequently the query is positive on at most polynomially many of the $N$ single-pair placements, with a bound independent of the bijection. Averaging over a uniform bijection gives the same probability bound for two independent uniform marks in $+$ and $-$.

Consider the **illegal** placement with just the positive-row mark $y$ and all other rows empty. If the positive count is nonzero, one accepting path survives adding a random negative-row mark with probability at least $1-t/N$, making the query positive on the resulting legal balanced pair. The preceding bound therefore implies that only polynomially many $y$ have nonzero positive count at this illegal placement.

Fix a remaining $y$, and vary $W$, with $-$ still empty. Every nonempty $W$ gives a legal placement. For $\mathcal D$ let $p$ be the signed count on this cube. It is Boolean away from the origin. The polynomial $p(p-1)$ has degree at most $2t$ and vanishes away from the origin. Since $2t<N$, it vanishes everywhere. Indeed a nonzero function supported only at the origin has multilinear polynomial a nonzero multiple of $\prod_{i=1}^N(1-X_i)$, by uniqueness of multilinear representations. At the origin the positive count is zero so the Boolean value of $p$ must be zero. Sensitivity gives at most $4t^2$ positive singletons of $W$.

For ListP fix the positions in $W$ probed by its list generator at the origin, holding them at zero. On the resulting cube its count is zero at the origin, and at every other point belongs to the fixed list augmented by zero. This uses no correctness requirement on the list generator at the illegal origin. Its output can be parsed by a fixed polynomially bounded convention, rejecting malformed representations at legal inputs. Applying the interpolation and sensitivity argument again gives only polynomially many exceptional singletons, including those excluded by fixing probes.

In both cases, averaging over $y$ proves the query-change claim. The first-difference argument on the outer transcript applies exactly as before. This proves the second exclusion and completes Theorem 3. $\square$

One feature of these separations is that giving a polynomial-time algorithm both forms of evidence through adaptive decision queries can still leave a gap in a relativized world. The ordinary closure theorems in Sections 1–3 hold without any oracle assumption. No strict separation of unrelativized classes is inferred.

## 6. Conjunction has an oracle threshold for ListP

Disjunction in Theorem 2 can tolerate polynomially many distinct count lists. Conjunction poses a different question. We give a quantitative oracle distinction. The argument uses only finite probabilities and polynomial-time witness bounds.

**Theorem 4.** Let $k(n),r(n)\ge1$ be polynomially bounded integers computable in polynomial time on $1^n$. Consider a uniform conjunction of $k(n)$ tests on length-$n$ inputs. Each test has a #P count and a polynomial-time supplied list of at most $r(n)$ possible positive values, with zero meaning no. All tests satisfy their count conditions on every input.

* If $r(n)^{k(n)}$ is polynomially bounded, the conjunction belongs to ListP.
* If $r(n)^{k(n)}$ is not polynomially bounded, there is an oracle relative to which such a conjunction lies outside ListP. The lists in the individual tests can depend only on $n$ and the row number.

The first assertion counts tuples of witnesses and enumerates the possible products. In particular a fixed list bound of two suffices for logarithmically many conjuncts, and the second assertion gives a relativized obstruction for any larger asymptotic order. For example, take $r(n)=n$ for positive lengths. Every unbounded $k(n)$ as in the theorem then admits a relativized obstruction, however slowly it grows.

### The oracle blocks

Use the stage convention from Section 4 with a new tag. On the current input $1^n$ write
$$
 d=\lfloor n^{1/3}\rfloor,\quad l=\min(k(n),d),\quad r=r(n),\quad
 s=2^{\lfloor n/3\rfloor},\quad
 \epsilon_i=2^{-4di},\quad \Delta_i=s\epsilon_i\quad(1\le i\le l).
$$
Work at sufficiently large lengths that the $\Delta_i$ are positive integers. At other lengths one can use only empty blocks with fixed rejecting tests. As before all nonunary inputs can be rejected. Each of $l$ rows has $2^n$ positions. Its legal weights are zero and
$$
 s+a\Delta_i,\qquad 0\le a<r,\quad a\ \text{integral}.
$$
A test guesses a marked position in its row. Any additional conjuncts are fixed yes tests. The conjunction is positive when all $l$ rows have nonzero weight.

Let $t=t(n)$ be a polynomial upper bound on the time of a proposed ListP verifier, witness length, number of queries, time of the list generator and its output list size. We may take $n$ arbitrarily large with $r^l>t$. Indeed at lengths with $k(n)\le d$ the exponent is unchanged. Where $k(n)>d$ and $r\ge2$ the truncated power already exceeds every polynomial for large $n$. In all cases we selected, $r\ge2$.

Hold all probes of the proposed list generator on the empty block at zero. Retain $2^{n-1}$ positions per row outside them, and keep every other position zero. The proposed list is fixed throughout this restricted block. Its length is at most $t$. Suppose for contradiction that the proposed verifier and list work on all legal settings.

### Positive requirements of transcripts

Write $C(X)$ for the proposed count on a set $X$ of marked positions. List all possible accepting transcripts of the verifier on all its witness strings and all possible oracle replies within this block. Omit transcripts inconsistent on a repeated probe or with any fixed bit. For transcript $u$ let $P_u,N_u$ denote its disjoint sets of required positive and negative positions. There are at most $2^{2t}$ transcripts, by encoding the witness and reply bits with consistent padding. On any given placement, each accepted witness has just one consistent transcript.

Every $P_u$ meets every row. Otherwise leave a missed row empty, and in each other row take exactly $s$ positions containing its positive requirements and avoiding its negative ones. This is possible since $s\gg t$ and $2^{n-1}\gg s+t$. The transcript would accept a legal negative placement.

Define
$$
 F(X)=\#\{u\mid P_u\subseteq X\},\qquad R(X)=F(X)-C(X).
$$
Both $F$ and $R$ are nondecreasing. For $R$ the extra requirement is $N_u\cap X\ne\varnothing$. If each row of $X$ has size at least $s$, then $F(X)>0$ by restricting to exactly $s$ positions in each row and using correctness there.

### A set with small individual contributions

Set
$$
 L=2^{\lfloor n/4\rfloor},\quad \lambda=2^{\lfloor n/20\rfloor},
 \quad \delta=2^{-\lfloor n/40\rfloor},\quad
 M_i=s+(r-1)\Delta_i .
$$
There exists a set $X$ with all the following properties, writing $X_i$ for its part in row $i$.

1. $M_i\le |X_i|\le M_i+2L$ for every $i$.
2. For every marked position $y$, at most $\delta F(X)$ of the transcripts counted by $F(X)$ require $y$ positively.
3. $R(X)\le\delta F(X)$.

To prove this, first select positions independently with probability $p_i=(M_i+L)/2^{n-1}$ in row $i$. Reweight each resulting set by $(1+F(X))^{-\lambda}$ and normalize to a probability distribution. Since the weights lie between $2^{-(2t+1)\lambda}$ and one, any event's probability increases by at most a factor $2^{(2t+1)\lambda}$. In the initial product distribution the probability that the first condition fails is at most
$$
 2l\exp\big(-L^2/(6s)\big)
$$
for large $n$. Indeed a binomial variable of mean $\mu=M_i+L\le 2s$ has centered exponential moment at parameter $v$ bounded by $\exp(\mu(e^v-1-v))$. For $|v|\le1$ use $e^v-1-v\le v^2$ and $v=\pm L/(2\mu)$ to get two tails bounded by $\exp(-L^2/(4\mu))$. Here $\mu/s\to1$ uniformly, yielding the displayed constant for large $n$. Even after reweighting the failure probability tends to zero, since $L^2/s$ grows as $2^{n/6+O(1)}$.

Condition on all positions except $y$ in row $i$. Write $F_1,F_0$ for the two possible counts when it is selected or omitted. The conditional odds of selection are
$$
 \frac{p_i}{1-p_i}\left(\frac{1+F_0}{1+F_1}\right)^\lambda .
$$
If marking $y$ violates the second condition then $F_1-F_0>\delta F_1$ and $F_1\ge1$. The ratio in parentheses is at most $1-\delta/2$. Thus the union bound over at most $l2^n$ positions gives probability tending to zero for failure of the second condition, since $\lambda\delta$ grows exponentially.

For the third condition use zero for all ratios with vanishing denominator. For a fixed transcript let $f_u(X)=[P_u\subseteq X]/F(X)$. For $y\in N_u$ this function is nonincreasing when $y$ is turned on, since $y\notin P_u$. Its conditional selection probability under the reweighting is at most $p_i$ by the displayed odds. Consequently
$$
 \mathbb E\big[[y\in X]f_u(X)\big]\le p_i\mathbb E[f_u(X)].
$$
This follows immediately by conditioning on the other positions and comparing the two values of $f_u$. Sum over negative probes and transcripts, using $\sum_u f_u\le1$, to obtain $\mathbb E[R(X)/F(X)]\le t\max_i p_i$. This is $o(\delta)$, so Markov's inequality proves the third condition with probability tending to one. Fix a set satisfying all three.

### Separating all the target sizes

For a vector $a\in\{0,\ldots,r-1\}^l$, take independently in each row a uniform subset of $X_i$ of size $s+a_i\Delta_i$. Write $Y(a)$ for the union. Every such placement is legal and positive. For a transcript counted by $F(X)$ let $b_i=|P_u\cap X_i|$. Each $b_i\ge1$ and $\sum_i b_i\le t$. Its probability of being counted by $F(Y(a))$ is
$$
 H_u(a)=\prod_{i=1}^l\frac{(s+a_i\Delta_i)_{b_i}}{(|X_i|)_{b_i}},
 \qquad (v)_b=v(v-1)\cdots(v-b+1).
$$
Uniformly in $u,a$ this probability is at least $1/2$ for large $n$. Each required position is lost with probability at most $r\epsilon_1+2L/s$ and $t(r\epsilon_1+2L/s)=o(1)$.

If two vectors first differ at index $i$, with $a_i>a'_i$, then
$$
 H_u(a)-H_u(a')\ \ge\ \epsilon_i/8
$$
for every such transcript at large $n$. To see this, in the ratio $H_u(a)/H_u(a')$ the factors at row $i$ are all at least one, with at least one at least $1+\epsilon_i/2$ since $s+(r-1)\Delta_i\le2s$. Each later factor is at least $1-2r\epsilon_{i+1}$ using $s-t\ge s/2$. The product of the later factors is at least $1-2tr\epsilon_{i+1}\ge1-\epsilon_i/8$ for large $n$ since $\epsilon_{i+1}/\epsilon_i=2^{-4d}$. For the final row use an empty later product. The ratio exceeds $1+\epsilon_i/4$. Multiplying by $H_u(a')\ge1/2$ proves the estimate. Thus distinct target vectors have expected $F(Y(a))$ values separated by at least $\epsilon_l F(X)/8$.

The variance is at most $t\delta F(X)^2$. Indeed, two transcripts with disjoint positive sets have nonpositive covariance for inclusion under these restrictions. Conditioning on inclusion of one set only decreases the chance of including the other in a sample without replacement in each row. For each transcript at most $t\delta F(X)$ others intersect its positive set, by the second property of $X$. Bound their covariances by one and sum ordered pairs.

Since $\epsilon_l\ge2^{-4n^{2/3}}$, we have $t\delta=o(\epsilon_l^2)$. For each vector $a$ there exists a placement with $F(Y(a))$ within $\epsilon_l F(X)/64$ of its expectation by the variance bound. These placements can be chosen separately. Also
$$
 0\le F(Y(a))-C(Y(a))=R(Y(a))\le R(X)\le\delta F(X)
$$
by monotonicity. The corresponding actual counts are consequently pairwise distinct and positive. This forces at least $r^l$ entries in the common proposed list, contradicting $r^l>t$.

A legal failing placement can therefore be fixed at every stage. Interleaving with Section 4 gives the same oracle for the earlier separations and for any countable family of the parameter choices in Theorem 4, with separate tags. This proves Theorem 4. $\square$

The argument uses the freedom to take count lists supported on closely spaced integers with different spacings in different rows. The common-base condition of Theorem 1 forbids these lists. In particular there is no contradiction between polynomial conjunction closure for EP and the relativized failure of that closure for general ListP.
