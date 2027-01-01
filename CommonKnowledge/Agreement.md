# How many random bits must two representatives share?

A polynomial-time name can specify a very large class. Even if at least a quarter of all strings belong to it, choosing the same member on two inputs can require almost the full length of a string in shared randomness.

We construct one decidable oracle and one length-preserving relation with a polynomial-time complete invariant. At every sufficiently large length $n$ there is just one nonsingleton class, of density at least $1/4$. For uniform polynomial-time procedures the sharp threshold for near-perfect agreement is

$$
n-O(\log n)\quad\text{shared fair bits}.
$$

Every fixed logarithmic saving is possible. Any eventual saving growing faster than every constant times the logarithm defeats even inverse polynomial agreement on some pairs. More generally, **the optimal asymptotic guarantee with shared entropy rate $r$ is $\min(r,1)$**. The lower bound permits arbitrary oracle queries, private randomness, invalid answers and even polynomial-size lists.

A second application recovers the exact finite-seed tradeoff of [From weak pair tests to uniform canonical choices](../IndependentTraces/Choice.md) for every class size in a model with certificates. The processor can inspect any part of a static oracle, including parts it has never reached. Here the certificate requirement matters. We distinguish this result from the first, which asks only for ordinary common representatives.

## 1. The large class

Write $N=2^n$. An oracle specifies a subset $M_n$ of the $n$-bit strings by direct membership, with $|M_n|\ge N/4$. Give members the common name $(1,n)$, and give each remaining string $x$ the name $(0,x)$. Write $E$ for equality of these names. Thus $E$ is in $\mathsf{Ker}$, the class of polynomial-time complete invariants, relative to the same oracle used by the processor.

The two calls receive their own inputs and the same seed, independent of the inputs. Private coins are independent conditional on the seed. Score one if the answer lists on two distinct members of $M_n$ have an entry of $M_n$ in common. A single answer is a list of length one. Write $p_n$ for the minimum probability of success on such pairs, ignoring finitely many small lengths. A processor has a worst-case polynomial clock, with explicit lists. Seed laws may vary with length. For the simultaneous oracle assertion require a clocked polynomial-time generator using fair bits and the length alone, independently of the oracle, to produce the seed supplied to both calls. Count the Shannon entropy of that seed in bits.

**Theorem 1.** There is a decidable choice of the oracle with the following properties.

1. Given any fixed positive integers $c,d$, a uniform procedure using $\max(0,n-\lfloor c\log_2 n\rfloor)$ shared fair bits for large $n$ returns a single equivalent member on every string and has $p_n\ge1-n^{-d}$ for large $n$.
2. If the common seed consists of $n-\omega(\log n)$ fair bits, no uniform processor has $p_n\ge n^{-d}$ eventually for any fixed $d>0$.
3. If the seed entropies satisfy $\limsup H_n/n\le r$, then $\liminf p_n\le\min(r,1)$. This bound can be attained for each rational $r\ge0$, even with one always-valid answer. For arbitrary real $r\ge0$ it is the supremum.

The positive results hold for every sequence of sets of the indicated density.

## 2. A product law controlling adaptive access

We give the common ingredient for both the lower bounds and the later finite-class result.

Let $X$ be an array of independent bits of means $p_j$. A randomized algorithm asks at most $Q$ adaptive bit questions. Let $\delta_j$ be the probability it ever asks for bit $j$. Its output $Z$ is either a coordinate unit vector in a finite-dimensional Euclidean space or zero. Set $g(X)=\mathbb E[Z\mid X]$.

**Lemma 2.** If $\delta_j\le\tau$ on all bits of nonzero variance, then

$$
\mathbb E\|g(X)-\mathbb E g(X)\|^2\le 2Q\tau .
\tag{1}
$$

**Proof.** Use the [revealment argument of O'Donnell, Saks, Schramm and Servedio](https://arxiv.org/abs/cs/0508071). Run on $X$ with independent private randomness, remembering the order of first queries. Starting from $X$, successively replace the queried coordinates in that order by their bits in an independent copy $X'$. At the end the hybrid $Y$ has the original product distribution conditional on the transcript and private randomness. Indeed all inspected bits have been refreshed and the others had never been examined. Consequently

$$
\mathbb E\langle Z,g(X)-g(Y)\rangle
=\mathbb E\|g(X)-\mathbb E g(X)\|^2.
$$

Immediately before a first query of $j$, conditional on the past transcript and coins, the hybrid again has the original product law. Its bit $j$ is about to be independently refreshed. Thus telescoping and $\|Z\|\le1$ bound the last display by

$$
\sum_j\delta_j\,\mathbb E\|g(X)-g(X^{(j)})\|,
$$

where $X^{(j)}$ refreshes just that bit. The expectation vanishes on constant bits. On any other bit it is at most $2\delta_j$, by using common coins on the two arrays and noting that the outputs agree until that coordinate is inspected. Now $\sum_j\delta_j\le Q$. $\square$

Here is the device for enforcing the hypothesis **without** assuming a nonadaptive algorithm. Suppose there are $D$ experiments, each costing at most $Q$ bit questions. Write $r_j(p)$ for the sum of their query probabilities at bit $j$. These are continuous in $p$ by finiteness. We have $\sum_j r_j\le DQ$. Let $\psi$ be continuous on $[0,\infty)$, equal to one through $\tau/2$, zero from $\tau$ on, and linear between. Given prescribed means $q_j\in[0,1]$, take a fixed point of the continuous cube map

$$
p_j\longmapsto q_j\psi(r_j(p)).
\tag{2}
$$

At most $2DQ/\tau$ positions differ from their prescribed means, every nonconstant bit has query probability at most $\tau$ in each experiment, and every bit with positive mean has the same bound. The last assertion uses that large query probabilities force a constant **zero**. Brouwer's theorem allows additional continuous parameters of the prescribed means to be chosen simultaneously by a second fixed-point condition. We use this in §6.

## 3. A finite lower bound on agreement

Fix all oracle bits outside length $n$. Choose a set $S$ of $K\ge1$ seed values. Let $Q\ge1$ bound the queries of one call including checking all its reported entries by membership, and let $L\ge1$ bound the list length. Such polynomial bounds are available even with invalid entries, discarding wrong lengths.

For each seed in $S$ consider the following experiment. Draw a uniform string $x$ of length $n$, check membership and abort on a nonmember. Otherwise run the processor, check its list, and select a uniform position in the list padded to $L$. Return the axis of that string if valid and zero otherwise. Include the input membership question in $Q$. Uniform position sampling here is just an averaging operation.

Take $D=K$ and $\tau=16KQ/N$ in (2) with all $q_j=1$. At most $N/8$ positions change. Thus every possible array has at least $7N/8$ members. For each selected seed, $\mathbb E g$ has every coordinate at most $\tau$, since a valid report requires querying that position and constant zero bits give no reports. Its coordinate sum is at most one. By (1),

$$
\mathbb E\|g(X)\|^2\le (1+2Q)\tau .
$$

For a fixed array, $\|g(X)\|^2$ is the probability of a common valid selected position on two independent experiments with that seed. A list hit contributes at least $1/L^2$ to this selection probability conditional on the two inputs and lists. Restricting the independent uniform inputs to distinct members costs at most a factor four for $N\ge4$. Average with the actual seed probabilities, bounding the contribution from outside $S$ by its mass. Some deterministic legal array therefore has

$$
p_n\le
\Pr(\text{seed outside }S)+
\frac{64 L^2(1+2Q)KQ}{2^n}.
\tag{3}
$$

The bound is on an ordinary pair of distinct inputs, and the processor may inspect membership anywhere. Checking the outputs when defining the experiment is essential for allowing arbitrary guesses.

For fair bits take all seeds in (3). For entropy take the $K=\lfloor 2^{n-\lceil\sqrt n\rceil}\rfloor$ most probable seeds, or all if fewer. Every omitted atom has probability at most $1/K$, hence the omitted mass is at most $H_n/\log_2 K$. The error in (3) tends to zero even after all polynomial costs.

### One oracle

Enumerate clocked polynomial-time processors and seed generators, each infinitely often. At each stage take a fresh sufficiently large length, set all other undecided lengths through the query bound to full sets, and choose a legal array at this length satisfying (3). Freeze this entire initial segment, including at least the new length. Alternate choices with all seeds and the entropy truncation for every machine. The array can be chosen decidably by finite search, since the right side of (3) uses just a rational omitted mass and integer parameters, and success probabilities for fixed arrays are rational. No real fixed point has to be found during this selection. This gives both lower bounds of Theorem 1.

## 4. Getting back the logarithmic saving

Write $b=n-\lfloor c\log_2 n\rfloor$ for the number of available shared bits at large $n$. Regard them as a uniform vector in the subspace $U\subseteq\mathbb F_2^n$ with the last $n-b$ coordinates zero. We give a short deterministic list of shifts that works for **every** set of density at least $1/4$.

For any inverse polynomial $\delta>0$ make a polynomial-size multiset $T$ of $n$-bit vectors such that the absolute average of every nonconstant binary character over $T$ is at most $\delta$. Here is the small-bias construction. Take a binary field of size $q$ between $n/\delta$ and $2n/\delta$ and a nonzero binary linear functional $\ell$ on it. For each pair of field elements $a,t$ include

$$
\big(\ell(a),\ell(at),\ldots,\ell(at^{n-1})\big).
$$

For any nonzero character the average over $a$ vanishes unless $t$ is a root of a fixed nonzero polynomial of degree below $n$, giving the bound. The field can be presented uniformly by searching for a monic irreducible polynomial of the required logarithmic degree, using trial division through half that degree. The standard existence of finite fields ensures success.

Let $f$ be the membership indicator, of mean $\mu\ge1/4$, and put $P(x)=\mathbb E_{t\in T} f(x+t)$ using multiset multiplicity. By orthogonality of characters and Parseval,

$$
\mathbb E_{x\in\mathbb F_2^n}|P(x)-\mu|^2\le\delta^2.
$$

On $U$ the expectation is at most $2^{n-b}\delta^2$, by nonnegativity. The probability there that no shift works is at most $16\cdot 2^{n-b}\delta^2$. Choose $\delta$ an inverse polynomial making this at most $n^{-d}$. Both calls on members inspect the same shifted list in a fixed order and return the first member, falling back to their own inputs only when the list fails. Nonmembers return themselves. This proves the bit upper bound.

For $0\le r\le1$ use a public selector with dyadic success probability tending to $r$, choosing the high-agreement procedure with that probability and the identity otherwise. Include the shared bits in the seed only on success. Entropy is at most one plus the selection probability times $n$, and $\liminf p_n\ge r$. For rational $r$ the selector needs only a polynomial clock, and approximation from below gives the stated supremum for real rates. Above one use the full procedure. This finishes Theorem 1. $\square$

## 5. A second problem with a fixed number of choices

In this second model the seed law is supplied externally. For a finite seed law of positive rational masses $\alpha_1,\ldots,\alpha_K$ define

$$
H_m(\alpha)=
\min_{\substack{d_s\ge1\ {\rm integers}\\
\sum_s(d_s-1)=m-1}}\sum_s\frac{\alpha_s}{d_s}.
\tag{4}
$$

For $K$ equal masses write $m-1=K(q-1)+r$ with $0\le r<K$. Then

$$
H_m=\frac{K-r}{Kq}+\frac{r}{K(q+1)}.
$$

Balancing the $d_s$ minimizes their sum of reciprocals. In particular private coins alone give $1/m$, and $K\ge m-1$ gives $1-(m-1)/(2K)$.

Fix $m\ge2$. We consider two tasks, both with full access to a static decision oracle.

* **Choosing a nonempty row.** On input $1^n$ there are $m$ public rows of $N=2^n$ bits and at least one row has at least $N/4$ ones. A correct answer is any row containing a one. Two procedures using the same rule must agree on a correct answer. They need not give an address proving correctness. This is a total search problem under the stated oracle promise.
* **Choosing a representative with a path certificate.** There are $m$ public labels at each length under consideration. For each directed edge $i\to j$, $i\ne j$, the oracle has a row of $N$ bits. For each unordered pair at least one direction has density at least $1/4$. A call on label $i$ may return any label $j$ with an explicit directed path from $i$ to $j$, accompanied by a one-address on each edge of the path. Empty paths are allowed. Calls on different labels must agree on the label and both certificates must be correct. The certificates can differ. Membership of a vertex in the common class is trivial. The certificate records how the representative can be reached.

The second task can use $m$ distinguished padded strings of each sufficiently large length, with every other string a singleton. Giving the length as a common tagged name on these strings realizes a length-preserving $\mathsf{Ker}$ relation. Every pair has a directed edge in some direction, so the underlying undirected component is the whole class. The directional certificate is an additional requirement. In particular the lower bound below for $m>2$ does not assert an oracle separation for uncertified choice on classes of size exactly $m$.

**Theorem 3.** For each fixed $m$ there are decidable oracles satisfying the respective promises such that for every fixed finite rational seed law the sharp supremum of uniform polynomial-time agreement probabilities on both tasks is (4). Arbitrary errors count as failures. No procedure can improve the bound eventually by an inverse polynomial. The positive guarantees, to within any fixed positive error, work on every legal oracle.

### Positive guarantees

For the first task a private sampler picks a row and address uniformly and retries on a zero. Its eventual answer has a probability distribution $\pi$ on correct rows. Each trial succeeds with probability at least $1/(4m)$, so truncation after sufficiently many trials costs arbitrarily small error. Equivalently each trial can use the next power of two above $m$ and reject extra indices, decreasing the success bound by at most a factor two. By independent repetitions the frequencies of the $m$ possible outputs can be estimated to any fixed precision with arbitrarily small error probability. Use only rows on which a one has been found.

For the second task a local list samples one uniform address per outgoing edge and reports successful endpoints with the addresses. The lists have directional probability at least $1/4$ in one direction on every pair. Use the threshold construction of [Uniform canonical choices, §§2–3](../IndependentTraces/Choice.md). We recall the reason it gives a common distribution with certificates. For thresholds on a fine regular grid in $[1/16,1/8]$ draw arrows where the reporting probability is at least the threshold. The graph has an arrow between every two vertices, hence a unique sink strongly connected component reachable from every start. Its lexicographically first member is the ideal output for that threshold. Give each threshold equal weight to define $\pi$. Each call estimates the outgoing probabilities at visited vertices by independent samples and explores the reachable graph. Except at an arbitrarily small fraction of thresholds near one of the at most $m^2$ true probabilities, sufficiently precise estimates give exactly the true reachable graph. With probability arbitrarily close to one all estimates are this precise. Every empirical arrow used has a recorded witness, so every selected vertex has an actual certified path, with fallback to the start in case of irregularity.

In both cases each call thus privately approximates the same $\pi$ in total variation, to arbitrarily high constant precision and confidence. Lay out its atoms as consecutive intervals in label order on $[0,1]$, and separately lay out the seed intervals of lengths $\alpha_s$. Conditional on $s$, select the atom containing an independent uniform point of its seed interval. If this interval intersects $d_s$ atoms in positive length then the ideal conditional collision probability is at least $1/d_s$. At most $m-1$ internal atom boundaries split seed intervals. Hence $\sum_s(d_s-1)\le m-1$, giving (4) as a lower bound by increasing integers if needed. An estimation error of total variation $\gamma$ moves each atom boundary by at most $\gamma$, costing at most $(m-1)\gamma$ per call averaged over the seed. Dyadic rounding of cumulative conditional probabilities costs arbitrarily little and uses bounded private bits. These estimates prove the lower side of the supremum.

## 6. Simultaneous ties in a static oracle

We give the obstruction for both tasks. Fix $n$, all oracle information outside this trial, a processor and its seed law. In the second task include verification of the submitted certificate. On an invalid report in either task retain zero instead of an axis for the purpose of **scoring**. We describe below how the experiments in Lemma 2 can be run without needing a test for nonemptiness.

Let $u$ vary in the simplex on the $m$ indices, and fix a small real $\lambda>0$. For the first task prescribe the same mean on every bit in row $j$,

$$
q_j=\min(1,2m u_j).
$$

Some row has prescribed mean one. For the path task prescribe on edge $i\to j$ the mean

$$
q_{ij}=\frac{u_j+\lambda}{u_i+u_j+2\lambda}.
$$

At least one direction in each pair has prescribed mean at least $1/2$.

Use one experiment per seed for the first task, and one per starting label and seed for the second. In the first task the observed output vector $Z$ for Lemma 2 is the reported row axis, whether or not the row contains a one, or zero on a malformed answer. In the second it is the reported axis after verification, with fallback to the starting axis on failure. This only increases the score, and always produces a certified answer. Let $Q\ge1$ bound bit queries and certificate lengths, and put $D=K$ or $mK$ for the number of experiments. In (2) use

$$
\tau=32DQ/N .
$$

We seek a simultaneous fixed point in $u,p$. At any solution of the bit equations at most $N/16$ bits in total differ from their prescribed means.

For each seed $s$ define an averaged probability vector $b^s$ as follows.

* On the nonempty row task let $g^s(X)$ be the private output distribution in the experiment, possibly of mass less than one. For the definition of $b^s$ only, move all mass on empty rows and any missing mass to the first nonempty row and average over $X$. If all rows are empty use a fixed probability vector. This definition is continuous in the bit means since it averages a function of a finite array. It makes no demand on the processor.
* On the path task let $g_i^s(X)$ be the verified distribution with fallback on input $i$, and put $b^s=\sum_i u_i\mathbb E g_i^s(X)$.

At any solution of the bit equations, $u_j=0$ implies $b^s_j<1/(2m)$ for every seed, provided $\lambda$ is sufficiently small. For the first task the value is zero, since row $j$ is empty and the row prescribed mean one has at least $15N/16$ certain ones. For the second, start with distribution $u$. Except with probability $m\sqrt\lambda$, the starting coordinate has weight at least $\sqrt\lambda$. A certified path to $j$ then contains a simple path of length at most $m-1$ to it. Along some edge the ratio of destination weight plus $\lambda$ to source weight plus $\lambda$ must be at most $\lambda^{1/(2(m-1))}$. Each bit in such an edge row has mean at most this quantity since $p\le q$. The probability that **any** bit on any such edge is one is at most $m^2 N\lambda^{1/(2(m-1))}$. Choose $\lambda$ after $N$ to obtain the bound. This estimate works even for a processor searching all rows in any order.

### The joint fixed point

Choose $d_s$ attaining (4), and let $\beta_s=(d_s-1+1/K)/m$, which sum to one. Fix $0<\gamma<1/(2m)$. Normalize the coordinates

$$
\left(b^s_j-\max_i b^s_i+\gamma\right)_+
$$

to a probability vector $v^s$, and put $v=\sum_s\beta_s v^s$. These functions are continuous everywhere. On the product of the bit cube and the simplex use the map (2) on the bits and on the simplex use the normalization of

$$
(u_j+1/m-v_j)_+,\qquad 1\le j\le m .
$$

The normalizing sum is at least one. At a Brouwer fixed point the bit equations hold. If $u_j=0$, the face bound gives $v_j=0$, forcing a positive new coordinate. Hence $u$ is interior, the normalization is by one, and $v$ is the barycenter.

The support of every $v^s$ has size at least $d_s$, since otherwise its contribution $\beta_s$ would fall into at most $d_s-1$ coordinates with total mass at most $(d_s-1)/m$. Let $\gamma$ decrease to zero and take a convergent subsequence, keeping the selected subsets of indices fixed. At the limit each $b^s$ has at least $d_s$ equal maxima. In particular

$$
\max_j b^s_j\le 1/d_s .
\tag{5}
$$

The bit equations persist by continuity. The limit is still interior, since on a face the strict face bound would exclude that coordinate from every $v^s$ along the subsequence, contrary to the barycenter condition. This is the simultaneous tie argument of [Uniform canonical choices, §4](../IndependentTraces/Choice.md), with the additional bit equations controlling the use of a static oracle.

### Passing to one deterministic array

For the first task write $\bar g^s=\mathbb E g^s(X)$, and let $h^s(X)$ be $g^s(X)$ restricted to nonempty rows, without renormalizing. The expected score conditional on the seed is

$$
\mathbb E\langle g^s(X),h^s(X)\rangle
\le \langle\bar g^s,b^s\rangle+\sqrt{2Q\tau}
\le 1/d_s+\sqrt{2Q\tau}.
$$

Indeed $\mathbb E h^s\le b^s$ coordinatewise. Cauchy–Schwarz and (1) apply to the **raw** output, since $\|h^s\|\le1$. This avoids assuming an emptiness test among the queries. All arrays of positive probability are legal. Averaging over seeds and then taking some array gives score at most $H_m(\alpha)+\sqrt{2Q\tau}$.

For the path task put $B_i=(\sqrt{\alpha_s}\,\mathbb E g_i^s)_s$. By (5),

$$
\left\langle B_i,\sum_j u_j B_j\right\rangle\le H_m(\alpha)
\quad\text{for every }i.
$$

If all off-diagonal inner products exceeded this value, positivity of all $u_i$ would force every squared norm to be smaller, contradicting Cauchy–Schwarz. Fix distinct $i,j$ with inner product at most the bound. By (1) their actual expected agreement, averaged over the same static array, exceeds this inner product by at most $2Q\tau$, by bounding the covariance for each seed. This estimate allows both calls to access any common bits of the array.

For every unordered pair one direction has expected row sum at least $7N/16$. The variance is at most $N/4$ by independence, so the probability that the array is illegal is $O(m^2/N)$ by Chebyshev's inequality. Conditioning on legality increases the expected score by at most $O(m^2/N)$ for large $N$. Hence a legal deterministic array exists with score at most

$$
H_m(\alpha)+2Q\tau+O(m^2/N)
$$

on that pair. Both error bounds are smaller than any inverse polynomial for fixed $m,K$ and polynomial clocks.

For either task enumerate the clocked machines with all fixed finite rational seed laws, using a fresh sufficiently large length at each stage as in §3. At intervening lengths use full rows. The finite selection can simply minimize the score over legal arrays and tested pairs, with the first task using its one input. The argument above guarantees the bounds, and the scores are rational. This gives decidable oracles and proves Theorem 3. $\square$

The roles of validity in the two applications are different. In the large class the processor can check membership directly and the answer itself is the representative. In nonempty row choice the report needs no witness. For a path on $m$ vertices it must establish reachability by explicit edges. The latter gives sharpness for all $m$ with certificates, while [the two-member obstruction](../IndependentTraces/Choice.md) also works without them.
