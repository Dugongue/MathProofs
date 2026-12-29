# Independent partial tables and simultaneous prediction

This supplies the probability estimate for [depth-four and formula minimization](Circuits.md). All logarithms are base two.

## Source theorem and attribution

Use the weighted cover consequence of the small-soundness PCP theorem from [Hirahara, *NP-Hardness of Learning Programs and Partial MCSP*](https://ieee-focs.org/FOCS-2022-Papers/pdfs/FOCS2022-4Bu7jGV9xIcveUWYj3oWoi/551900a968/551900a968.pdf#page=7), in the form of [Werby, Theorem 2.2 and Appendix A](https://hexagonmath.org/pdf/2612.07651v1#page=5). This is the external hardness input.

For SAT input length $l$ let $\Delta=\lfloor\log l\rfloor$. There are a fixed integer $D\ge1$, a fixed rational $0<\alpha<1$, and a deterministic polynomial reduction to $\nu$ monotone DNFs on $n$ variables of positive integral weights $w_v$. Put $\theta=D\nu$ and $\gamma=\Delta^\alpha$. The numbers $n,\nu,\theta,\max w_v$ are bounded by fixed polynomials in $l$, with $n\ge l$. Each term uses $D$ distinct variables and each DNF has at most $\Delta$ literal occurrences.

* In the yes case a set of weight at most $\theta$ contains a whole term of each DNF.
* In the no case any set of weight at most $\gamma\theta$ contains a term in fewer than a $\gamma^{-1}$ fraction of the DNFs.

Indeed the cited PCP gives constant arity $D$, soundness at most $\Delta^{-\eta}$ and alphabet polynomial in $\Delta^\eta$, for small fixed $\eta>0$. Give each variable-label pair weight equal to the number of constraints reading that variable. A constraint becomes the disjunction of its accepting local assignments. The literal bound follows by choosing $\eta$ small. Lists of total weight at most $\gamma D\nu$ covering at least $\nu/\gamma$ constraints have total list size at most $2D\gamma^2$ on each of at least $\nu/(2\gamma)$ covered constraints, by averaging. Independent uniform choices from nonempty lists then satisfy a fraction at least $(2\gamma)^{-1}(2D\gamma^2)^{-D}$. Take $\alpha<\eta/(2D+1)$. Remove unused variables and pad with weight-one dummy variables as necessary. An empty DNF is an immediate negative instance. Otherwise repeat terms to give every DNF the same number $T$ of terms, preserving $D T\le\Delta$. Distinct copies have distinct occurrence positions.

The masked terms and parity of random-walk lookups are adapted from [Werby, Sections 3–4 and Appendix B](https://hexagonmath.org/pdf/2612.07651v1#page=7). We use full independent tables, permit an arbitrarily small constant entropy saving, and bound the probability of success for an arbitrary fixed predictor. This allows an independent product without paying the description cost of the predictor separately for each copy.

## 1. A short parity with a tunable list bound

Choose a power of two $\lambda$ between $(2n\nu\Delta(1+\max_v w_v))^{12}$ and twice that quantity. For variable $v$ let $r_v=\lceil\log(\lambda w_v)\rceil$. Each of its $2^{r_v}$ table bits is independent and uniform, including the excess over $\lambda w_v$. Write $B=\lambda\theta$. All logarithmic lengths $\log B,\log\lambda$ and $r_v$ are $\Theta(\Delta)$.

Fix any constant $\xi>0$. We choose a walk length $K=O_\xi(\log\Delta)$ such that $2^{D(K+1)}\le\Delta^\xi$ for large inputs. For any fixed Boolean predictor on the walk seed, the probability a random table agrees with it after encoding on at least $1/2+\Delta^{-2}$ of the seeds will be at most $2^{-c 2^{r_v}}$ for a constant $c>0$. This holds for each fixed good generator list below.

Choose a sufficiently small dyadic constant $\beta>0$. On the binary vector space of dimension $r_v$ choose $2^{d_v}$ independent uniform translations with $d_v=\lceil\log(C_\beta r_v)\rceil$. Average their translation operators to form $P$. With probability $1-o(1)$ simultaneously for all $v$, the norm on mean-zero functions is at most $\beta$. The nonconstant binary characters diagonalize the restriction. Each eigenvalue averages independent unbiased signs, so the failure probability is at most
$$
 \sum_v 2^{r_v+1}\exp(-2^{d_v}\beta^2/2)=o(1)
$$
for a large enough constant. Call these lists good and keep them fixed across copies. The reduction need not check goodness.

Start uniformly and apply $K-1$ independent uniform choices from this list. Encode $f_v$ by the XOR of its entries at the $K$ visited sites. Pad the seed with ignored bits to a common length $h=2\max_v r_v$ since $(K-1)\max d_v=O_\xi((\log\Delta)^2)=o(\Delta)$. A particular bit of a walk address uses at most one initial bit and the $(K-1)d_v$ choice bits.

Put $\delta=1/2-\beta$ and suppose two tables have relative Hamming distance in $[\delta,1-\delta]$. The sign of their pointwise XOR is a function $g$ of mean at most $2\beta$ in absolute value. With $M_g$ denoting multiplication and $J$ the projection onto constants,
$$
 \|P M_g P\|\le \|J M_g J\|+2\|P-J\|\le4\beta .
$$
The signed correlation is the expectation of the product of $g$ at the visited sites, giving the alternating operator product with $K-1$ copies of $P$. Group disjoint pairs around $M_g$. The absolute correlation is at most $(4\beta)^{\lfloor(K-1)/2\rfloor}$. Take $K=2\lceil 5\log\Delta/\log(1/(4\beta))\rceil+1$. This gives correlation at most $\Delta^{-5}$ and the desired parity length bound by taking $\beta$ small enough.

Among tables with agreement at least $1/2+\Delta^{-2}$ take a maximal family with all pair distances in this interval. If its size is $a$, the inner product of the sum of the encoded signs with the predictor sign in normalized $L^2$ is at least $2a\Delta^{-2}$. Thus
$$
 4a^2\Delta^{-4}\le a+a(a-1)\Delta^{-5},
$$
so $a=O(\Delta^4)$. All remaining tables lie in balls of relative radius $\delta$ around these tables or their complements. The binary entropy bound on ball volume gives the claimed probability with any fixed $0<c<1-H_2(\delta)$ for large inputs.

## 2. One copy against any fixed predictor

For the $DT$ positions use subsets $S_p$ of a common seed of length $d=128h$, each of size $h$, with pairwise intersections at most $\lceil h/4\rceil$. Greedy selection is polynomial time. The fraction intersecting one earlier set in at least $\lceil h/4\rceil$ is at most $2^h(1/128)^{\lceil h/4\rceil}$ by a union bound, and the search space is polynomial in $l$. Reuse positions for different DNFs.

A copy has inputs $(j,z,x)$ consisting of a DNF index, a $d$-bit seed, and $DT$ masked bits. Invalid indices are undefined. For every term at $j$, label its $D$ positions by its variables. At position $p$ let $m_p$ be the encoded bit of its variable's table at $z|_{S_p}$. Define the partial function when all $T$ parities of the term blocks of $x\oplus m$ agree, with their common parity as the answer. The density is exactly
$$
 \rho_0=\frac{\nu}{2^{\lceil\log\nu\rceil}}\,2^{1-T}.
$$
Sampling a uniform defined entry is equivalent to choosing $j,z$ and a label bit uniformly and independently, then choosing independent uniform blocks of the specified parity and masking them. This holds for every realization of the tables.

**Lemma.** For any fixed total predictor $g$ on these inputs and any fixed good generator lists, on a no instance the probability over the tables that
$$
 \Pr_{\rm defined}[g\text{ correct}]>1/2+2/\gamma
$$
is at most $2^{-c_1\gamma B}$ for some $c_1>0$.

**Proof.** For each $j$ separately process the masks in a fixed order. Replace one mask by an independent fair bit if doing so lowers success, averaged over the sampling just described for $j$, by at most $\Delta^{-2}$. Otherwise retain that position. The total decrease is at most $1/\Delta$. Collect the variables at retained positions over all $j$ in a set $V$.

At any retention test there is a predictor for the encoded bit of that variable with advantage at least $\Delta^{-2}$. Fix all randomness besides the current seed coordinates, including the label, shares, earlier independent replacement bits and seed outside $S_p$, by averaging the difference of success probabilities. For each value of the remaining seed test the success indicator of $g$ at the two possible values of the current mask. Guess the value giving larger success, breaking ties by an independent coin. Relative to replacing the current value by a fair bit, the difference of success indicators in expectation equals the prediction advantage, pointwise. Fix one tie bit by averaging. Every other unreplaced mask in that test is a Boolean function of at most $\lceil h/4\rceil$ of the remaining bits, even if it uses the same table.

For fixed $g$ a list of all these predictors for a given variable can therefore be specified without any random table as input. Allow every choice of $j$, position, frozen randomness, replacement flags and every truth table on each relevant intersection. The logarithm of the number of possibilities is at most
$$
 O(\log l +\Delta 2^{\lceil h/4\rceil})=o(\lambda).
$$
The last equality uses $2^{h/4}\le\sqrt{2\lambda\max w_v}$ and the choice of $\lambda$. This list depends on $g$ and the public data alone. For each variable $v$ the event that some predictor on its list has the required agreement is thus an event of **its own** table alone, of probability at most $2^{-c\lambda w_v/2}$ by Section 1. These necessary events are independent across different variables. This avoids assuming independence of the retention decisions.

If a DNF has no term entirely in $V$, each term has at least one replaced bit, so the resulting masked strings are independent of the label. Its final success is $1/2$. If $w(V)\le\gamma\theta$, overall original success is at most $1/2+1/(2\gamma)+1/\Delta$. Therefore the displayed success in the lemma requires $w(V)>\gamma\theta$. The union bound over at most $2^n$ sets, and $\lambda\gg n$, prove the lemma.

## 3. Independent copies with a common public design

Let $R$ be the smallest power of two at least $B$. Make $R$ independent copies of all the random tables with **the same** DNFs, designs and walk translations. Use a selector $b\in[R]$ either in binary or in the strip encoding of [Circuits](Circuits.md), declaring unused codes undefined. All copies have equal numbers of defined entries. Input length is $\Theta(\Delta)$, so generating the partial truth table is a randomized polynomial-time reduction.

Fix a predictor. Its restrictions at different selectors are fixed. Conditional on the public data, successes on independent copies are independent. Fix $0<\tau<\alpha$. If its overall success exceeds $1/2+\Delta^{-\tau}$ then at least a $\Delta^{-\tau}$ fraction of the copies exceed $1/2+2/\gamma$ for all sufficiently large $l$. Indeed the excess is at most $2/\gamma$ plus half the exceptional fraction. By the lemma the probability of this event is bounded by
$$
 2^R\,2^{-c_1\Delta^{-\tau} R\gamma B}
 \le 2^{-c_2 RB\Delta^{\alpha-\tau}}.
$$
In particular a union bound rules out **all** predictors from any fixed family of log-cardinality $o(RB\Delta^{\alpha-\tau})$, with probability $1-o(1)$. This also holds for public-data dependent families fixed before the random tables. It applies to arbitrary-depth opponents. The yes construction exploits that the choice of a witnessing term at $j$ and every walk address can be shared across the copies.
