# Comparing, naming and reproducing one exact mean

Choose four horizontal initial velocity fields. In every trial excite two of them with equal positive amplitudes and observe the mean vertical velocity at the origin at one fixed time. There is a family of fair-bit preparations for which even the **mean initial field is fixed**. We compare three tasks on descriptions of these preparations.

* **Compare.** Decide whether two readings are equal.
* **Name.** Give a binary string that agrees exactly on equal readings. This is a complete invariant.
* **Reproduce.** Return a preparation with the same reading, choosing the very same preparation on every description in a class. This is a canonical form.

We prove an oracle separation between naming and reproducing even with at most **two descriptions per reading**. With free access to an exact equality test, a complete invariant takes polynomial time. Yet for a suitable decision oracle even randomized polynomial-time lists fail to give a common representative with inverse polynomial probability. The separation uses an exact bound on the average accuracy of adaptive polynomial zero tests for majority.

Every assertion holds also with $2m$ fields and exactly $m$ excited per trial, for any fixed $m\ge2$. All moments of orders below $m$ are identical. Distinct readings first differ at order $m$.

## 1. The thresholds

The preparation uses a decision oracle $A$. A procedure on its descriptions may have **any** decision oracle $B$. This distinction lets us ask exactly which access suffices, for instance whether access to comparison alone suffices. There is one uniform preparation rule for all $A$ and a polynomial-time recognizable subfamily. In each task the output preparation, when required, must be a description in the indicated family. In the subfamily all classes have size one or two. In the full family every class is finite.

Use $\mathsf C_{=}\mathsf P^A$ for zero tests of differences of accepting-path counts and $\mathsf{PP}^A$ for strict positive tests of such differences. Equivalently the latter uses a strict majority of fair tapes. Write $\mathsf{NP}^{\mathsf{PP}^A}$ for nondeterministic polynomial time with a complete $\mathsf{PP}^A$ oracle.

**Theorem 1.** Each row gives an exact criterion for deterministic polynomial time with oracle $B$.

| Task | Classes of size at most two | Full family |
| --- | --- | --- |
| Compare, or name | $\mathsf C_{=}\mathsf P^A\subseteq\mathsf P^B$ | $\mathsf C_{=}\mathsf P^A\subseteq\mathsf P^B$ |
| Order by the calibrated mean | $\mathsf{PP}^A\subseteq\mathsf P^B$ | $\mathsf{PP}^A\subseteq\mathsf P^B$ |
| Reproduce | $\mathsf{PP}^A\subseteq\mathsf P^B$ | $\mathsf{NP}^{\mathsf{PP}^A}\subseteq\mathsf P^B$ |

The last row is unchanged if one only asks for an equivalent description of length at most $s^{1-\epsilon}$ times minimum length, for some fixed $0<\epsilon<1$, on inputs of bit length $s$. It is also unchanged for exact length minimization.

For either column put $\mathcal D$ equal to the class on the left of the inclusion in its last row. The randomized criteria for reproduction are as follows, with worst-case polynomial clocks.

| Requirement | Exact criterion |
| --- | --- |
| Compute a fixed canonical form with probability at least $2/3$ on each input | $\mathcal D\subseteq\mathsf{BPP}^B$ |
| Always return an equivalent description, with inverse polynomial probability of agreement on equivalent inputs | $\mathcal D\subseteq\mathsf{RP}^B$ |
| Always return an equivalent description, with any strictly positive probability of agreement on equivalent inputs | $\mathcal D\subseteq\mathsf{NP}^B$ |

Agreement uses independent runs and the combined length of the two inputs. The last row can guarantee inverse exponential in a polynomial.

**Theorem 2.** The following statements hold for almost every oracle $A$ under independent fair bits, and also for some decidable oracle $A$. Take $B$ to be the equality oracle of the subfamily with classes of size at most two.

1. Both families have polynomial-time complete invariants with $B$. They admit always-correct randomized answers with strictly positive agreement.
2. Calibrated order on the subfamily is outside $\mathsf{BPP}^B$.
3. Even on the subfamily, no randomized polynomial-time procedure with $B$ can give explicit lists such that on every equivalent pair the two lists have an equivalent representative in common with inverse polynomial probability. Arbitrary spurious entries are allowed.

All assertions permit a bound on the relative lengths of equivalent descriptions with any prescribed slowly growing exponent. More precisely, for any nondecreasing unbounded positive integer function $g$ polynomial-time evaluable on unary input one can bound every equivalent length by $(s+2)^{g(s+2)}$ for all sufficiently large $s$.

The same oracles in Theorem 2 work simultaneously for all these length bounds and all fixed moment orders.

These are relativized results. If the same oracle is used for preparation and processing, the three deterministic criteria are equivalent. Indeed $\mathsf C_{=}\mathsf P^A\subseteq\mathsf P^A$ already puts $\mathsf{coNP}^A$ in $\mathsf P^A$ by testing for no accepting path. Then $\mathsf{NP}^A=\mathsf P^A$, and one may guess an exact count, check it and compare it to a threshold. This puts $\mathsf{PP}^A$ and then $\mathsf{NP}^{\mathsf{PP}^A}$ in $\mathsf P^A$. No unrelativized separation is claimed.

## 2. A preparation whose collisions test exact counts

Use the fields of [One time, every order, §§1–2](../ContrastThresholds/Windows.md) at any of its specified times, for example time one. These are small data for unforced incompressible Navier–Stokes on $\mathbb R^3$ with viscosity one. Select one field from each of $m$ disjoint pairs with coefficient $1/\sqrt m$. Let $E,O$ be the uniform laws on the even and odd choices. Their mean readings $v_E,v_O$ differ. The law $pE+(1-p)O$ has calibrated reading

$$
\frac{v-v_O}{v_E-v_O}=p .
$$

In every trial the free heat reading is zero and the radial energy spectrum is the same by the cited theorem. All such laws have the same moments below order $m$, and any two different ones first differ at order $m$ by the product formula there. The calibration simply orients the order by the two fixed reference readings. Reversing that orientation changes no complexity criterion. We use only dyadic $p$, generated by polynomially many fair bits. The tests concern descriptions, with no real-number oracle.

### Records

A count record $r$ specifies a Boolean circuit with oracle gates for $A$, on $q$ input bits, where all input wires are explicitly given. Denote its number of accepting inputs by $N_r$. Exact tests $N_r=t$ are complete for $\mathsf C_{=}\mathsf P^A$, and $N_r>t$ tests are complete for $\mathsf{PP}^A$, by polynomial-time many-one reductions. Indeed an integer gap is a sum of $-1,0,1$ over fixed-length strings. Choose a uniform string, accept on $1$, reject on $-1$ and use a fair coin on zero. The acceptance count minus half the number of tapes is the gap. Unroll the polynomial-time tests as circuits with the same oracle. Conversely the threshold itself is a count, using binary comparison and padding as needed.

Give a count record a candidate $w$ of precisely $q+1$ bits, read as a nonnegative integer. Set

$$
G(r,w)=N_r-\operatorname{val}(w).
$$

There is exactly one zero candidate.

In the full family add history records. Use the universal unary-clock nondeterministic acceptance problem with queries to the complete strict-count test just described. This is complete for $\mathsf{NP}^{\mathsf{PP}^A}$ by inserting the machine and clock. The candidate $w$ gives an accepting transcript, including all nondeterministic choices and **claimed exact counts** for all the oracle queries. Give it fixed polynomial length by allocating and padding slots. Check the syntax, ordinary steps, thresholds against claimed counts and all query descriptions along this transcript. Use a fixed negative reply for malformed queries. If the checks fail put $G=1$. Otherwise put

$$
G(r,w)=\sum_i (N_{r_i}-t_i)^2 ,
$$

where $r_i$ are the well-formed circuit queries and $t_i$ their claimed counts. The zero candidates are exactly the honest accepting histories, even with adaptive queries. Both definitions give integer gaps. Sums and products use disjoint choices of indices and independent tapes with multiplication of signs. When lengths are padded, force unused bits to zero in a contributing summand to preserve its integer value.

### Descriptions and probabilities

Write $n=|r|\ge1$, $l=l(r)$ for the prescribed candidate length, and $\gamma(r)=1^n0r$. For $d\ge1$ in unary use the following two descriptions with common key $(r,d)$.

$$
a(r,d)=0\gamma(r)1^d0\,0^{(n+2)^d},
\qquad b(r,d,w)=1\gamma(r)1^d0w .
$$

Call the first the anchor. Syntax including its length is recognizable in polynomial time by capping arithmetic at one more than the supplied length. Take the subfamily to be the descriptions of count records. One may include every malformed string as a separate singleton by giving it its own disjoint key. For the optional length restriction require $d\le\max(1,\lfloor g(n)/4\rfloor)$. Every fixed $d$ is still available at all sufficiently large lengths. Given a description of length $s$, its key has $n,d\le s$. Every candidate with that key has length polynomial in $s$, and the anchor adds at most $(s+2)^{\max(1,g(s+2)/4)}$ bits to the header length. This proves the asserted bound. This use of unbounded exponents follows [the canonical form construction, §7](../CubicChainsAndFluidTraces/Canonization.md).

For a fixed record let $M$ be a polynomial-time specified polynomial bound in $n$ with $|G|<2^M$. Put

$$
R(r,w)=G(r,w)\big(2^{M+l+2}+\operatorname{val}(w)\big).
$$

Distinct nonzero-gap candidates have distinct values of $R$. In fact division of $|R|$ by $2^{M+l+2}$ with remainder gives quotient $|G|$ and remainder $|G|\operatorname{val}(w)$. Multiplication by the displayed integer is again a gap operation, using binary comparison.

Choose a common polynomial tape length $u=u(r)$ so $R$ is the sum of signs in $\{-1,0,1\}$ over these tapes, and put $R=0$ on the anchor. A fair-bit test can have probability

$$
p_0=\tfrac12+R/2^{u+2}
$$

by the sign rule above mixed equally with a fair coin. In particular $1/4\le p_0\le3/4$. Encode the key by a prefix-free word of length $k$ with integer value $j$, for instance $\gamma(r)1^d0$ with a type prefix. Use

$$
p=(j+p_0)/2^k .
$$

To generate it, draw a uniform $k$-bit integer and accept below $j$, using the $p_0$ test on equality. On acceptance draw from $E$, otherwise from $O$. Distinct keys have disjoint open probability intervals. Thus within each key the anchor and all zero candidates constitute one class, and all other candidates are singletons. In a count record the calibrated order between a candidate and its anchor is the sign of the exact count difference. The preparations are uniform in $A$ and the entire description need never contain an explicit probability table. Both reference means and all preparations use the same $2m$ fields.

## 3. Proof of the oracle criteria

The sampler can be unrolled with oracle gates. Equality of two probabilities is an exact count test after padding random tapes to the same length, and strict order is a strict count test. Conversely use $d=1$ and compare a count candidate with its anchor. These comparisons give both completeness statements. A complete invariant is obtained with exact tests alone. On the anchor and zero candidates return the key tagged zero. On any other candidate return the full description tagged one. Comparing complete invariants gives comparison in the other direction.

On count records, a strict-count oracle determines $N_r$ by binary search, so it gives both members of the nonsingleton class. On the full family the predicate

$$
\text{there exists an equivalent description of length }s'
\text{ extending a specified prefix}
$$

is in $\mathsf{NP}^{\mathsf{PP}^A}$ with $s'$ given in unary, by guessing the description and testing equality. Here an exact test can be performed by two strict tests. Search lengths up to the input length, then choose the first feasible bits at minimum length. This proves deterministic sufficiency in both cases.

For the converse, an accepting history record has a zero candidate of length polynomial in $n+d$, with exponent independent of $d$. The same holds for the unique zero candidate of a count record. If a canonical form has clock $C(s+1)^b$, choose a single fixed $d$ large enough that its output on a zero candidate must be shorter than $(n+2)^d$ for all sufficiently large $n$. This is possible because the candidate length is at most $(n+d+2)^c$ for an absolute $c$, so $d>bc+1$ suffices eventually. On the anchor the canonical form must then return a zero candidate whenever one exists. The anchor is writable in polynomial time in $n$ for this fixed $d$.

Thus a single call on a count anchor gives the exact count, and on a history anchor the type of the returned description decides acceptance. No verification of the output is needed. Finitely many smaller sizes can be handled by fixed tables. For approximate minimization take $d$ with $d\epsilon>c$. At anchor length $s\ge(n+2)^d$ the bound $s^{1-\epsilon}(n+d+2)^c<s$ rules out returning the anchor when a zero candidate exists. This proves all the deterministic rows.

For randomized computation of a fixed canonical form the same length argument works. The correct output on a short candidate fits the clock because it occurs on some tape. On the anchor, the resulting decision is correct with probability at least $2/3$. In reverse, under the stated bounded-error inclusion, amplify the count comparisons or prefix tests to have total error below $1/3$, using fresh coins and a union bound over the polynomially many adaptive tests. Default to the original on malformed results.

Suppose instead every answer is equivalent to its input. Choose $d$ after the worst-case clock as above. No possible answer on a zero candidate can be the anchor. For an anchor to agree with this candidate it must therefore return a zero candidate. With inverse polynomial agreement this happens with inverse polynomial probability in $n$, since the two inputs have polynomial length for fixed $d$. Repeat the anchor call and accept a history input if the returned description is a candidate. For a strict count test require also that the reported count exceed the supplied threshold. These tests have no false positives. This gives the one-sided inclusion. For merely positive agreement guess the random tape nondeterministically, giving the nondeterministic inclusion.

Conversely, the one-sided inclusion allows the same searches as before, with amplification. Validate the result by an additional one-sided test for equivalence and syntax, reverting to the original on failure. Equivalence belongs to $\mathcal D$ in either column. No wrong representative can be returned, and the probability of the true fixed canonical form can be made at least $3/4$ on each input. Finally the nondeterministic inclusion gives a polynomial certificate of equivalence. With probability one half return the input. Otherwise guess any description at most as long as the input together with a proposed certificate. Return that description if verified and the input otherwise. Use padded guesses giving every possible string and certificate of the prescribed bounds probability at least inverse exponential in a polynomial. Both runs can produce the shorter input. This finishes Theorem 1.

## 4. Exact average accuracy of polynomial zero tests

Here is a finite query theorem independent of the preparations. Let $X$ be uniform on $\{0,1\}^N$, $N\ge1$, and let $W$ be its Hamming weight. An adaptive procedure asks whether real polynomials in $X$ vanish. The sum of the degrees along any branch is at most $D$, a nonnegative integer. Allow arbitrary choices of coefficients and computation between queries, and also independent randomness. Fix an integer $0\le t<N$ and put

$$
r=\max(t,N-t-1).
$$

**Lemma.** The maximum probability of correctly deciding $W>t$ is exactly

$$
2^{-N}\sum_{j=0}^{\min(N,r+D)}\binom Nj .
\tag{5}
$$

**Proof.** Fix the coins and order the nonempty leaves of the decision tree from left to right, taking the zero child first. For each leaf $u$ let $p_u$ be the product of the polynomials queried along its path for which the answer was nonzero. This polynomial has degree at most $D$, is nowhere zero on the leaf, and vanishes on **all earlier leaves** by the first differing answer. This step permits fully adaptive queries.

Let $C_u$ consist of the correctly classified points of this leaf. All lie on the same side of the threshold. On the side $W\le t$ any prescribed values can be interpolated in degree at most $t$. Indeed use the monomials indexed by subsets of size at most $t$. Evaluating at the corresponding indicator vectors gives the inclusion matrix, triangular with diagonal one in increasing order of size. On the other side use the same argument in the coordinates $1-X_i$, in degree at most $N-t-1$.

Thus for each point $x\in C_u$ there is a polynomial $q_x$ of degree at most $r$ equal to $1/p_u(x)$ at $x$ and zero on $C_u\setminus\{x\}$. The products $p_u q_x$ across all leaves are linearly independent as functions on the cube. Their evaluation matrix on the correctly classified points is block triangular with identity diagonal blocks. After reduction by $X_i^2=X_i$, the dimension through degree $r+D$ is the sum in (5). This bounds the number of correct points and hence also the randomized average.

For equality predict the larger side except on the $D$ layers of the smaller side closest to the threshold, taking the entire smaller side if necessary. Test those layers by the product of their linear weight differences. By binomial symmetry this gives exactly (5). At $D=0$ just use the larger side. $\square$

For strict majority (5) is at most

$$
1/2+O((D+1)/\sqrt N),
\tag{6}
$$

by the central binomial estimate. A procedure listing at most $L$ integers therefore has

$$
\Pr(W\text{ belongs to the list})
\le O((D+L+1)/\sqrt N).
\tag{7}
$$

Indeed test its entries individually by degree-one queries. When a test succeeds use that weight to decide majority, otherwise toss a fair coin. This increases the degree budget by at most $L$ and gives advantage half the hit probability. The scale in (7) for $L\ge1$ is sharp up to absolute constants. Test $D$ central weights individually, returning a hit if found and otherwise listing the next $L$ central weights. The central $\lfloor\sqrt N\rfloor$ layers each have probability of order $1/\sqrt N$ by the binomial formula.

## 5. A comparison oracle that cannot reproduce

For any oracle $A$ take $B(A)$ to answer equality questions on the count subfamily, rejecting syntactically invalid queries. The complete invariant of §3 works on both families with this oracle by completeness. For the lower bound we may replace this oracle by

$$
B_*(A)=\{(r,t):N_r=t\}
$$

on arbitrary count records. The two oracles are polynomial-time interreducible by §3. This replacement removes any dependence of the lower bound on the specified exponent or the order of the moment. It even suffices for comparisons of arbitrary unary-clock fair-bit samplers on the same alphabet by [One time, every order, §2](../ContrastThresholds/Windows.md).

Consider a fresh length $n$. Regard the $N=2^n$ bits of $A$ on words of that length as variables $X$, and provisionally fix all other lengths used in a computation. Use the count record $r_n$ for the circuit on $n$ input bits making just the oracle query on its input and returning that bit. Its count is $W$. Its description has length polynomial in $n$ and at least $n$.

A fixed syntactically valid equality query of length $s$ to $B_*(A)$ is a zero test of a polynomial in $X$ of degree polynomial in $s$. Indeed fix an input of the queried circuit. Its evaluation follows a binary decision tree making polynomially many oracle queries along each branch. Sum the path indicator products for its accepting leaves, using factors $X_i$ and $1-X_i$ at length $n$ and fixed bits elsewhere. Sum over all circuit inputs and subtract the queried threshold. This works for adaptive oracle queries within the circuit. A malformed equality query is constant. Thus any polynomially clocked procedure with $B_*(A)$ on inputs of length polynomial in $n$ gives, after fixing its own tape, a zero-test tree of total degree polynomial in $n$. If the procedure also has direct access to $A$, those queries cost just one degree each. All lengths of $A$ ever needed are bounded by a polynomial in $n$ fixed by the clocks.

By (6), any such procedure asked for the majority of the fresh layer has average success at most $1/2+\mathrm{poly}(n)2^{-n/2}$. By (7), any such procedure asked for a list containing $W$ has average hit probability at most $\mathrm{poly}(n)2^{-n/2}$. The averages include both the fresh layer and the procedure's coins.

**Random oracles.** Fix a clocked machine on unary inputs $1^n$. All the preceding bounds hold conditionally on any assignment of the other layers. For lists, Markov's inequality shows that the probability over $A$ of hit probability greater than $2^{-n/3}$ is at most $\mathrm{poly}(n)2^{-n/6}$. This is summable, so almost surely all sufficiently large layers have hit probability at most $2^{-n/3}$.

For majority, at each sufficiently large length the conditional probability over the fresh layer that the machine has success at least $2/3$ is at most $4/5$, again by Markov's inequality. Choose an increasing sequence of tested lengths each beyond the query bound of all preceding tests, including all underlying queries to $A$. Prior test outcomes are independent of the current fresh layer. Conditioning on all layers other than that one therefore bounds the probability of passing any $j$ consecutive tests in the sequence by $(4/5)^j$, by induction. Almost surely the machine fails infinitely many tests. Intersect over the countably many clocked machines.

**A decidable oracle.** Enumerate all polynomially clocked randomized machines of these two kinds on unary inputs $1^n$, visiting each infinitely often. At a stage consider candidate lengths $n$ beyond all lengths fixed so far. For each candidate provisionally set all still undecided lengths through the current query bound other than $n$ to zero. Choose the fresh layer so the current machine has success at most $3/5$ on the majority task or at most $2^{-\lfloor n/3\rfloor}$ on the list task, according to its type. The averages prove that the choice exists. Fix this layer permanently as well. All subsequent assignments preserve the performance on that input. One can take the first successful finite choice in a systematic search through lengths and assignments, since these rational success probabilities involve only finitely many bits and tapes with known clocks. At each stage freeze an entire initial segment through at least the new length, so the resulting oracle is decidable.

**Consequences.** In both versions, majority of the fresh layer on unary input is outside $\mathsf{BPP}^{B_*(A)}$ and hence outside $\mathsf{BPP}^{B(A)}$. By comparing the candidate for $2^{n-1}$ with its anchor at $d=1$, calibrated order would decide this language. This proves the second assertion of Theorem 2.

Finally suppose a polynomial-time list procedure on preparations achieves the common-representative guarantee. Choose a fixed $d$ large enough for its output on the short count candidate to have no room for the anchor, as in §3. Given $1^n$, run the procedure on the known anchor $a(r_n,d)$ alone. Parse all reported candidate descriptions with that key and list their integers. The unknown true candidate and the anchor form the entire two-element class. Whenever the two answer lists have a representative of the class in common, it must be that candidate. Thus this one run lists $W$ with inverse polynomial probability in $n$. It has polynomial clock in $n$ for the fixed $d$, contradicting the choice of the oracle. The argument even permits correlated answers with the prescribed marginal laws.

On the other hand the strictly positive agreement procedure of §3 needs just equality on a proposed pair, available with $B(A)$. This proves Theorem 2. The separation is achieved with the same observation time and moment order for all machines. It concerns finite descriptions and makes no assumption about the precision of a physical measurement.
