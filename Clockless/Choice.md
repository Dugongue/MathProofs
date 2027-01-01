# Choosing between two counts by interpolation and tournaments

Suppose each label carries a proposed count. An experiment has exactly two correct labels, one for each of two unrelated circuits. The task on either correct label is to agree on a single one of them. There is no requirement to prefer the first circuit, the shorter circuit or any other prescribed side.

**Even inverse polynomial agreement forces uniform recovery of arbitrary counts.** The proof converts local choices into a tournament. Randomly sampled winners can solve most vertices, but the exceptional vertices could include every instance of interest. We remove the exceptions by interpolation on a product grid. The spectral gap of resampling one coordinate gives enough contraction to pass through polynomially many levels.

All partners have exactly equal length. The experiments are fair-bit preparations for a single mean velocity reading. The complete invariant uses just one exact-count test. There is no auxiliary oracle giving random names.

## 1. Uniform equivalences

The sampling circuits in this section are ordinary Boolean circuits. Let $E$ be the language of pairs $(r,t)$ such that circuit $r$ accepts exactly $t$ inputs. Write $B$ for an arbitrary decision oracle available to the processor, including the possibility of no oracle. A canonical form chooses one member of each class, identically on all inputs in that class.

**Theorem 1.** The family in §2 has classes of size one or two, each contained in a single length. On its full domain the following are exact criteria for randomized polynomial time with $B$.

| Guarantee on the processor | Necessary and sufficient inclusion |
| --- | --- |
| A fixed canonical form with probability at least $2/3$ on each input | $\mathsf{PP}\subseteq\mathsf{BPP}^B$ |
| Always equivalent output, with inverse polynomial agreement | $\mathsf{PP}\subseteq\mathsf{ZPP}^B$ |
| Always equivalent output, with strictly positive agreement | $\mathsf{PP}\subseteq\mathsf{NP}^B$ |

The processors have worst-case polynomial clocks. Agreement on a pair means that independent runs on the two inputs return the same label. The inverse polynomial bound is uniform in their length. In the middle row one can equivalently use $\mathsf{RP}^B$ since $\mathsf{PP}$ is closed under complement (replace an integer gap $g$ tested for strict positivity by $1-g$) and one-sided procedures for complementary languages can be raced. We use $\mathsf{ZPP}^B$ in its expected polynomial time, zero-error sense.

If $E\in\mathsf P^B$, even **explicit lists with arbitrary spurious entries** and inverse polynomial probability of a common representative have the middle criterion. Here arbitrary coupling of the two outputs preserving their marginal laws is allowed. In this case the first two criteria coincide.

The criteria involve the ordinary class $\mathsf{PP}$ on the left regardless of $B$. Section 6 gives a nonuniform theorem even for relativized sampling. Section 7 proves a sharp size bound for that model with a random oracle.

## 2. The preparations

Write $c(r)$ for the number of accepting inputs of a circuit with explicitly given input wires. Permit gates for a sampling oracle $A$ when indicated, using the same definition of $c$. A key is an ordered pair $(r_0,r_1)$ of count records. Set $\ell=1+\max(q_0,q_1)$ for their input lengths $q_i$. A description consists of the key, a side $i\in\{0,1\}$ and an $\ell$-bit unsigned integer $w$. Call it correct if $w=c(r_i)$.

For this key the two correct descriptions are to share one reading, with every other description a singleton. To realize this equality pattern put

$$
T=2^{2\ell+1}+i2^\ell+w,\qquad
F=(c(r_i)-w)T.
$$

On a nonzero value of $F$, dividing $|F|$ by $2^{2\ell+1}$ gives quotient $|c(r_i)-w|$ and remainder $|c(r_i)-w|(i2^\ell+w)$, since this latter product is less than $2^{2\ell+1}$. This recovers the side and candidate. Exactly the two correct descriptions have $F=0$.

Encode the key by a prefix-free binary word of length $a$ and value $j$, for example by prefixing its unambiguous binary encoding by its length in unary and a delimiter. Assign the calibrated mean

$$
p=2^{-a}\left(j+\frac{1}{2}+\frac{F}{2^{3\ell+3}}\right).
$$

The inner fraction $1/2+F/2^{3\ell+3}$ lies strictly between zero and one. Draw uniform independent integers $u,v$ of $\ell,2\ell+2$ bits. Evaluate the indicated circuit on the low $q_i$ bits of $u$, requiring all extra bits to vanish for acceptance. Subtract the indicator of $u<w$ from this acceptance bit and multiply by the indicator of $v<T$. Accept on sign $+1$, reject on sign $-1$, and toss a fair coin on zero. This implements the inner fraction. An initial uniform $a$-bit draw accepts below $j$, rejects above it and uses this test on equality. The open intervals for different keys are disjoint.

Use the two parity laws of [One time, every order, §§1–2](../ContrastThresholds/Windows.md) as in [Comparing, naming and reproducing one exact mean, §2](../UniversalSampling/Names.md). For any fixed $m\ge2$, choose one of each of $m$ pairs of horizontal initial fields with amplitude $1/\sqrt m$, uniformly with even parity on acceptance and odd parity on rejection. The mean vertical velocity at the origin at time one for the resulting unforced Navier–Stokes flow on $\mathbb R^3$ is affine in $p$ with nonzero slope. The same $2m$ fields work for the whole family, with identical radial energy spectrum in every trial and initial moments independent of the description below order $m$. Distinct readings first differ at order $m$. All complexity questions are about finite descriptions.

The key tagged as correct, or the full description tagged as incorrect, gives a complete invariant with one exact-count test. Conversely $c(r)=t$ is tested by comparing the description proposing $t$ on $r$ to the one proposing zero on a rejecting circuit in the same key. Out-of-range targets can be rejected directly. For sampling relative to $A$, denote the corresponding exact-count language by $E_A$. Invalid strings can be treated as separate singletons for the equivalence problem.

## 3. Transporting a count

Suppose first that exact verification is available. Given a known count $c(r)$ and a target record $s$, use the two records as a key, in a fixed sorted order. Run the processor on the correct endpoint for $r$. If its list contains the correct opposite endpoint, extract $c(s)$ by verification. Otherwise report failure. A single answer counts as a list of length one.

A common representative on a pair must be one of its endpoints. At least one endpoint's list must therefore contain the other endpoint. For every two distinct records, in at least one direction this procedure succeeds with probability at least half the agreement guarantee, even under the allowed coupling. For a fixed canonical form computed with probability $2/3$, one direction succeeds with probability at least $2/3$ directly.

We will use the following consequence for records through a prescribed length $p$. Repeat with sufficiently many independent tapes and keep any verified answer. With probability at least $1-\rho$, **all** pairs have at least one successful direction simultaneously when these tapes are fixed and reused. Indeed there are at most $2^{2p+2}$ pairs, the key and candidate lengths are polynomial in $p$, and the per-pair failure probability decays exponentially in the number of repetitions divided by a polynomial in $p$. Polynomially many bits in $p+\log(1/\rho)$ suffice. The tapes may be padded to a common length.

For always equivalent single answers without exact verification, there is a one-sided test for $E$ by comparing the two outputs on the test pair of §2. False equalities never pass. For inverse polynomial agreement amplify this test so that all potential verification calls on records and candidates of the required polynomial lengths succeed on true equalities simultaneously, except with probability at most $\rho$. Fix and reuse those tapes as well. Incorrect counts can never be accepted, even on the exceptional tapes. For the first row of Theorem 1, amplify the fixed canonical output by plurality on each input before comparing. This gives bounded-error verification, again with simultaneous correctness except on an event of probability at most $\rho$. In this case errors on exceptional tapes are allowed.

Consequently, on good tapes the following deterministic operation is available for any two records in the length bound. From the true count at one, it either gives the true count at the other or reports failure. At least one of the two directions works. A record reaches itself by copying. These directed edges form a tournament with possible extra reverse edges. If vertices are indexed by points that can give identical records, those vertices reach one another as well.

## 4. From tournaments to exact summation

**Lemma 2.** Suppose count records on ordinary circuits admit the deterministic operation of §3 throughout the polynomial length range used below. With this operation and exact verification, polynomially many random choices and polynomial work suffice to obtain the count of a given circuit with probability at least $9/10$. Every returned count is correct.

**Proof.** Express the accepting assignments of the given circuit by a conjunction of clauses, giving each gate an extra variable constrained to its correct value and requiring the output to be one. With a fixed Boolean basis this uses polynomially many clauses and variables, and each accepting input extends uniquely. Replace each literal by $z_j$ or $1-z_j$, each disjunction by one minus the product of the complemented literals, and the conjunction by multiplication. The resulting integer polynomial $P$ takes the desired indicator values on the Boolean cube of dimension $h$. Let $d\ge1$ bound its degree, for instance one plus the number of literal occurrences. The case $h=0$ is immediate.

Choose $M$ a power of two between $64hd$ and $128hd$, and let $G=\{0,\ldots,M-1\}$. At level $i$ the vertices are $z\in G^i$. The desired value is

$$
f_i(z)=\sum_{y\in\{0,1\}^{h-i}} P(z,y).
$$

It is a polynomial of degree at most $d$ in each coordinate. A vertex is represented by a polynomial-size count record. Indeed, each summand can be evaluated by integer arithmetic with polynomial bit lengths, since its factors are products and differences of at most polynomially many bounded grid values as in the clause formula. Take an explicit common power of two $U$ strictly greater than every absolute summand, for instance $U=(2M)^{2d}$. Count pairs $(y,v)$ with $0\le v<2U$ and $v<U+P(z,y)$. This count differs from $f_i(z)$ by the known offset $2^{h-i}U$. Binary arithmetic gives the indicated Boolean circuit uniformly. All levels and vertices use polynomial record lengths. Interpolation on $d+1$ grid points has polynomial bit cost by the Lagrange formula, since products of grid differences and sums of polynomially many fractions with these denominators have polynomial bit lengths.

At level $h$ every value is directly known. At each subsequent level a **table** will consist of polynomially many vertices with verified values. Its direct answers at any vertex are obtained by trying the operation from every table entry to the requested vertex. Failures are allowed. The table does not refer to any tables at deeper levels. This last property will keep the total work polynomial.

### Repair by coordinate interpolation

Suppose the direct procedure at level $i\ge1$ fails on a set $S$ of uniform fraction $\epsilon\le1/2$. At a requested point try its direct answer and all $i$ coordinate lines through it. On a line with $d+1$ or more answers interpolate the requested value. Write $U_i$ for the points still unanswered. Every line through one of these points contains at most $d$ direct successes.

Take $X$ uniform on the grid and form $Y$ by independently resampling one uniformly chosen coordinate of $X$. Then

$$
\Pr(X\in S,\ Y\notin S)\ge \frac{\epsilon(1-\epsilon)}{i}.
\tag{1}
$$

Indeed expand the indicator of $S$ in an orthonormal product basis with the first basis element constant in each coordinate. Resampling averages out exactly the basis functions nonconstant in that coordinate. Hence the resampling operator has eigenvalue at most $1-1/i$ on every nonconstant product. Subtract its quadratic form from the squared norm of the indicator to get (1). On $U_i$ the conditional probability of exit is at most $d/M$. Off $U_i$ it is at most one. Therefore, writing $\mu_i$ for uniform measure on $G^i$,

$$
\mu_i(U_i)\le
\epsilon\left(1-\frac{1-\epsilon}{i}+\frac dM\right).
\tag{2}
$$

For a parent $z\in G^{i-1}$ try all $M$ children $(z,t)$ with this repair. From any $d+1$ successes interpolate the last variable, and take $f_i(z,0)+f_i(z,1)=f_{i-1}(z)$. Each parent where this fails has at least $M-d$ unrepaired children. Thus the parent failure fraction is at most

$$
\epsilon\,\frac{1-1/(2h)+d/M}{1-d/M}
\le \epsilon\left(1-\frac1{4h}\right).
\tag{3}
$$

All these tests to obtain a parent value use only the direct procedure at level $i$. The estimates include the one-point level $0$.

### Replacing a procedure by a table

Let $V$ be the set of parents on which this procedure succeeds. Draw $R$ independent uniform parents, retaining in the new table just those in $V$ and their values. The expected fraction of the full parent grid lying in $V$ but unreached from the table is at most $1/(R+1)$. To see this, add a further independent draw. Among the $R+1$ positions at most one belongs to $V$ and is unreached from all the other positions belonging to $V$, by the tournament property. Exchangeability gives the bound for the last position, including when samples repeat.

With $R=100h^2$, Markov's inequality makes this extra fraction at most $1/(8h)$ except with probability at most $8h/(R+1)$. By (3) the total direct failure fraction for the new table is then at most $1/2$. Start with the everywhere correct evaluation at level $h$ and make these replacements down to level $1$, conditionally on the preceding tables at each stage. A union bound gives total failure probability below $1/10$. Finally (3) gives failure fraction strictly less than one at level $0$, hence success there. Check the final count by exact verification.

Each stage makes only polynomially many calls on the previous table. Its entries already contain the counts, so no recursive evaluation is charged inside those calls. This proves the lemma. $\square$

## 5. Proof of the uniform criteria

For the first two rows fix the tapes of §3 with $\rho$ sufficiently small, for example $1/100$ for each of the two tape choices. Use Lemma 2 on the resulting operations. The success probability exceeds $2/3$. In the middle row, and also for lists when verification is supplied, a final verification has no false positives. Restart independently on failure to obtain expected polynomial time with zero error. In the first row the whole procedure has bounded error. The polynomial clocks of each attempt can be enforced even on bad tapes by rejecting malformed values or oversized arithmetic results.

Arbitrary exact counts give strict majority. Conversely, strict count thresholds are in $\mathsf{PP}$ by padding with a comparison circuit, and every $\mathsf{PP}$ decision reduces to strict majority on the random tapes of a polynomial-time machine. Thus bounded-error access to $\mathsf{PP}$ gives exact counts with bounded error by binary search and amplification. Compute the canonical form choosing side zero on the correct descriptions and leaving every other description alone. For zero-error expected polynomial access, truncate the count computation with probability of timeout at most $1/8$ and return the input on timeout. This always preserves equivalence and gives constant agreement. If $E\in\mathsf P^B$, bounded-error counts can themselves be checked and retried, establishing the stated coincidence.

For the strictly positive row, equality of the two outputs on some pair of tapes witnesses an exact count, since the outputs must be equivalent to their inputs. Thus $E\in\mathsf{NP}^B$. Guessing the count with this certificate also decides a strict comparison. Conversely, exact equality reduces to testing that an integer gap squared is zero, a $\mathsf{PP}$ test. More explicitly for $g=c(r)-t$, the integer $1-2g^2$ is positive exactly at zero. Represent $g$ by a sum of signs in $\{-1,0,1\}$ using the difference of two indicators. Multiply such sums by independent choices and pad unused bits with required zeros for addition. A fair coin on zero converts the resulting gap into a strict majority test. Hence the inclusion gives certificates for true counts. With probability one half return the input. Otherwise guess the opposite candidate and certificates for both counts, moving to the opposite description only if both checks pass. This always stays equivalent and gives strictly positive agreement. This completes Theorem 1. $\square$

## 6. Arbitrary sampling oracles and nonuniform advice

The operation argument has a second consequence which needs no interpolation. Let the circuits in §2 now use any oracle $A$. Assume $E_A\in\mathsf P^B$.

**Theorem 3.** The following are equivalent.

1. $\mathsf{PP}^A\subseteq\mathsf P^B/\mathrm{poly}$.
2. Polynomial-size deterministic circuits with $B$ give canonical forms.
3. Polynomial-size randomized circuits with $B$ give explicit lists with inverse polynomial probability of a common representative on every pair, allowing arbitrary spurious entries and arbitrary couplings.

**Proof.** Binary search with the indicated advice gives the canonical form as in §5. Polynomially many input lengths of the advised threshold procedure can be covered by polynomial advice. The second assertion immediately gives the third.

For the converse fix good tapes as in §3, separately for all required processor lengths, and put them in advice. For all records through length $p$ a set of at most $2p+3$ records reaches every vertex, counting each vertex as reaching itself. Indeed, in any induced subtournament some vertex reaches at least half the remaining vertices including itself. Remove those reached and repeat. Put these records and their actual counts in the advice as well. The operation now recovers every count through length $p$ using the supplied advisers, so also decides strict threshold tests. $\square$

Lemma 2 uses a polynomial representation for which the summands are efficiently evaluable on a grid. Arbitrary oracle gates need not supply such an extension. The uniform claim in Theorem 1 concerns ordinary sampling circuits.

## 7. A sharp bound with an ordinary random oracle

There is a quantitative separation already for $B=A\oplus E_A$. No independently supplied name bits are involved. Use the explicit circuit size convention of [Sharp circuit bounds, §1](../UnlabelledSampling/Circuits.md), charging wires, inputs, gates, random bits and output positions. The count gates accept unrestricted descriptions of circuits using $A$.

Take $A$ with independent fair bits. Put $K=2^n$, $b=64n$ or $n^2$, $N=2^b-1$. For each $x\in\{0,1\}^n$ take two count records $r_0(x),r_1(x)$, each accepting on the corresponding bit of $A$ at address

$$
1^n0xiu,\qquad |u|=b,
$$

where $i$ is the side. Reject the all-ones $u$ unconditionally. Write $W_{xi}$ for their counts. Take a fixed uniform circuit encoding with lengths independent of the value of $x$ and the side. At parameter $n$ consider the $K$ pairs of correct descriptions for these keys. The distribution below chooses $x$ uniformly and gives the processor the two correct endpoints separately.

**Theorem 4.** Almost surely, for all sufficiently large $n$ and all $n\le s\le bK/n$, the common-representative probability of any size-$s$ randomized list circuit with $A,E_A$ gates is

$$
O\!\left(\frac{sn}{bK}\right).
\tag{4}
$$

Arbitrary couplings and spurious entries are allowed. The order is sharp for every range $2^{\delta n}\le s\le bK/n$ with fixed $0<\delta<1$. Perfect agreement on these pairs costs $\Theta(bK/n)$. These pairs are sampled uniformly among the specified keys, with no assertion of positive density among arbitrary candidate strings.

**Proof.** Fix a circuit and a side $i$. Conditional on $A$, let $h_x$ be the probability its list on the correct side-$i$ endpoint contains the other endpoint. For $k$ distinct rows $x$, fix all oracle bits except the $k$ opposite rows of $N$ fair bits. The $k$ input descriptions are now fixed because their own counts are fixed.

Simulate the $k$ runs with independent coins by adaptive polynomial zero tests on the remaining bits. An $A$ gate costs degree at most one. For an exact-count query the inner circuit is fixed along the path. On any fixed input its accepting paths give products of at most $s$ bit or complemented-bit factors. Sum over accepting paths and inputs and subtract the requested count. This gives a single zero test of degree at most $s$. Thus total degree is at most $k(s+s^2)$. A hit requires listing each opposite weight among at most $s$ proposed integers. By [the direct product bound, Lemma 2, equation (4)](../UnlabelledSampling/Circuits.md),

$$
\mathbb E\prod_{x\in T} h_x
\le \left(\frac{C(s^2+2s+1)}{\sqrt N}\right)^{|T|}
\le 2^{-b|T|/3}
$$

for every subset $T$ and all sufficiently large $n$ in the stated size range. The expectation includes the oracle. No independence between distinct rows' prediction procedures is assumed.

Using $0\le h_x\le1$, convexity and expansion give for $t=b(\log 2)/4$

$$
\mathbb E e^{t\sum_x h_x}
\le \big(1+2^{-b/3}(e^t-1)\big)^K\le2
$$

eventually. Thus $\sum_x h_x>a sn/b$ has probability at most $2^{1-asn/4}$. There are at most $2^{O(s\log(2s))}=2^{O(sn)}$ circuit descriptions of size at most $s$. Choosing $a$ sufficiently large makes the union bounds summable over $s,n$ and both sides. Almost surely only finitely many lengths fail. A common representative requires at least one hit, so addition of the two marginal bounds proves (4).

For sharpness store the opposite counts for a block of $q$ rows with a common prefix, with $q$ a power of two comparable to $sn/b$ times a sufficiently small constant. On this block always choose side one when correct. Off the block return the input. Verification and parsing take polynomial size and the table costs $O(bq/\log q)$ by [the elementary table construction, §6](../UnlabelledSampling/Circuits.md). Here $\log q=\Theta_\delta(n)$, so the construction fits size $s$ and agrees on a fraction $q/K$. Storing the whole table gives perfect agreement on the specified pairs. $\square$

The same calculation gives a search interpretation. In the proof replace the prediction of the opposite label by prediction of its integer from $x$ and the certified first count. Conditional on the fixed first rows the inputs are still fixed. Given $x$, the unique accepted witness $w$ for $c(r_1(x))=w$ is checkable by one $E_A$ query. Even with the true count of $r_0(x)$ supplied, explicit lists of size and circuit cost bounded by $s$ hit this witness on at most the fraction in (4), almost surely at all sufficiently large lengths. Thus the obstacle persists for a total search problem with unique answers and independently certified input data.
