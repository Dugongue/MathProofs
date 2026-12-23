# How the observation sets limit unique ergodicity

We compare laws matching a nonconstant finite iid source $p$ on a nonempty family of sets in a countably infinite amenable group $G$. Work on the support alphabet of $p$ with at least two letters. Let $M$ be the orbit closure of the family in $\{0,1\}^G$, as in [Rates.md](Rates.md). Write $\delta$ for the uniform upper density from that proof and $p_*=\min_b p_b$. All logarithms in this note are to base two.

## An exact alternative

If $M$ has zero topological entropy, the following are equivalent.

1. $\delta=0$.
2. A stationary match exists whose support carries just one invariant probability.
3. At **every** rate $0\le a<H(p)$ there is a strictly ergodic match, mixing of all orders. For $a>0$ it can be a generating name of any Bernoulli action of that entropy.

Thus the positive-density matches in [Rates.md](Rates.md) for such masks can never have uniquely ergodic support, even if one gives up the entropy minimum and full support.

The implication from 1 to 3 combines [Strict.md](Strict.md) and [Positive.md](Positive.md). The implication from 3 to 2 is immediate. For the converse we prove a quantitative bound which also applies to masks of positive topological entropy.

## Information in a random subset

Let $Y$ be a stationary match whose support $K$ carries a unique invariant law $\mu$. Let $T$ be any stationary random subset of $G$ almost surely contained in some member of $M$. Put $\alpha=\Pr(e\in T)$. Then

$$
\alpha\le p_*,\qquad
\min\{h(T),h(Y)\}\ge \alpha\log(1/p_*).
\tag{1}
$$

In fact for every finite $E$ both block entropies are at least $|E|\alpha\log(1/p_*)$.

Choose a least likely letter $b$. For every admissible $T$, every finite part of $T$ can be assigned $b$ throughout by a point of $K$, since its law under $\mu$ is product. By compactness there is a point equal to $b$ on all of $T$. There is a stationary coupling of $T$ with $Y$ having this property. To see it, first choose such a point measurably, fixing coordinates in a prescribed enumeration and at each step taking the first extendible symbol. Extendibility of a given prefix is closed in the subset variable by compactness. The domain of admissible subsets is itself compact by projecting the closed inclusion relation. Average the joint law of the chosen point and $T$ by inverse shifts over right Følner sets. Every limit is invariant, retains the $T$ law and the closed constraint, and has first marginal $\mu$ by uniqueness. This also proves $\alpha\le p_*$.

In this coupling condition on $T\cap E=U$, for any value of positive probability. The conditional output law on $E$ is supported on the event of all $b$ on $U$, of unconditional probability exactly $p_*^{|U|}$. Its relative entropy against the unconditional output law is therefore at least $|U|\log(1/p_*)$, by grouping that event and its complement. Averaging gives this bound with $|E|\alpha$ for the mutual information between the two blocks. Each block entropy dominates the mutual information, proving (1).

There exists an invariant mask law on $M$ of intensity $\delta$. Take a maximizing mask on each Følner window and average its inverse shifts over that window. The intensity of a subsequential limit is $\delta$ by the density limit proved in Rates.md. If $M$ has zero topological entropy then $h(T)=0$ for this law, so (1) implies 1.

Even for masks with many patterns the test applies to every invariant law on their subsets. For example a family containing a periodic positive-density set in $\mathbb Z$ fails the test, regardless of how many other sets are added.

## The largest possible minimum at small density

For iid fair bits let $L(\delta)$ denote the supremum over mask spaces in $\mathbb Z$ of uniform density exactly $\delta$ of the infimum entropy rate of a stationary match. Here we impose no unique ergodicity. Then as $\delta\downarrow0$,

$$
L(\delta)=\Theta\big(\delta\log(1/\delta)\big).
$$

Indeed let $k$ be the largest trace size on a finite set $F$ of size $n$. Apply Carathéodory's theorem to the expectations of all nonconstant products of at most $k$ distinct coordinate signs. Under fair independent signs these expectations are zero. They can be kept zero with a law on at most $\sum_{j=0}^k\binom nj$ points. All laws on at most $k$ coordinates are then uniform by expanding the products of the single-sign indicators. By the finite-volume formula of [Rates.md, Theorem 2](Rates.md), the infimum rate is at most the binary entropy $H_2(\delta)$ for $\delta<1/2$, using $k/n\to\delta$ on intervals.

Conversely, take $m=\lceil 2/\delta\rceil$ and the family allowing up to two sites in each aligned block of length $m$, with all its translates. Adjoin the rotation masks of slope $\delta$ from Rates.md and take the closure. The resulting density is exactly $\delta$ since the maximum trace size of this union is the larger of the two individual maxima. On $b$ aligned blocks the $(m+1)^b$ monomials choosing at most one sign per block are orthonormal for every match. Each atom therefore has mass at most $(m+1)^{-b}$ by Bessel's inequality. This gives the lower bound $\log(m+1)/m$ and proves the stated order. By contrast the rotation masks alone have minimum $\delta$.
