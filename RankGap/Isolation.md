# Isolating rational fractional Haemers approximation with a growing gap

All graphs are finite, simple and nonempty. Write $h_k$ for the fractional Haemers bound over $k$, defined by the infimum of normalized block fitting ranks, and $h=h_{\mathbb Q}$. Write $\alpha,\Theta,\vartheta$ for independence number, Shannon capacity and Lovász theta. All logarithms are binary.

**Theorem.** Fix positive rational exponents
$$
 \gamma<1/5,\qquad \beta+\gamma<1.
$$
Uniform approximation of $h$ to arbitrary absolute accuracy is equivalent to solving the following promise problem. The input is a graph $J$ on $n$ vertices with an indicated independent set of size $b$. It is promised that
$$
 \alpha(J)=\Theta(J)=\vartheta(J)=b,\qquad
 h_k(J)=b\quad(0<\operatorname{char} k\le(\log n)^\gamma).
$$
Distinguish
$$
 h(J)=b \qquad\text{from}\qquad h(J)\ge b\,2^{(\log n)^\beta}.
$$
One may require $n\ge 2$, connectivity, diameter at most two, and the same field promise for any additional prescribed finite list of primes. A promise solver need only be correct and terminate on promised inputs.

More precisely, every rational separated comparison $h(G)\le a$ versus $h(G)\ge a'$ with $1\le a<a'$ maps by a single effective transformation to the two displayed cases. This is a computability reduction with no polynomial size claim. In particular it gives no undecidability assertion by itself.

## A selector including characteristic two

Use strong products, disjoint unions and joins. We use multiplicativity of $h_k$ and $\vartheta$, additivity on disjoint union, and the maximum rule on joins. See [Bukh and Cox](https://arxiv.org/abs/1802.00476), [Zuiddam](https://arxiv.org/abs/1807.00169) and [Vrana](https://arxiv.org/abs/1903.01857). We also use $h_k(C_5)=5/2$ over every field by the odd cycle theorem of Bukh and Cox, and $\vartheta(C_5)=\sqrt5$.

For each prime $p$ take $q=p^4$, $N=4q$ and let $B_p$ have as vertices the $2q$-subsets of $[N]$ containing $1$. Join two distinct vertices if their intersection has size $q$. Write $v=\binom{N-1}{2q-1}$. We claim
$$
 h(B_p)=R_p:=v/(N-1),\quad
 h_k(B_p),\vartheta(B_p)\le R_p,\qquad
 h_k(B_p)\le\sum_{j=0}^{q-1}\binom Nj\quad(\operatorname{char}k=p). \tag{1}
$$

There is a Hadamard matrix of order $N$. For odd $p$ apply Xia and Liu to the prime power $p^2\equiv1\bmod4$ (see [Theorem 4.2.4 here](https://pure.uva.nl/ws/files/1740879/129863_thesis.pdf#page=102)). For $p=2$ use tensor powers of the order-two matrix. Normalize first row and column to all positive. Positive entries of the remaining rows give a clique of size $N-1$. Permutations fixing $1$ act transitively. Translating the clique gives a fractional clique cover of weight $R_p$, hence the upper bounds for every field and theta.

In the complement the Gram matrix of balanced sign vectors divided by $N$ is a rational fit of rank at most $N-1$, since all vectors have zero sum. The diagonal independent set in the product with the complement now gives $h(B_p)\ge R_p$. In characteristic $p$ use instead on $B_p$ the matrix
$$
 \binom{|S\cap T|-1}{q-1}\pmod p.
$$
For $1\le j\le 2q$ the coefficient of degree $q-1$ in $(1+z)^{j-1}$ is one precisely when $j=q,2q$ and zero otherwise in this field, by $(1+z)^q=1+z^q$. This gives a fit. The entries count $(q-1)$-subsets of $(S\cap T)\setminus\{1\}$, giving the claimed rank bound by incidence factorization.

We may use a larger fixed power $q=p^{4j_p}$ for finitely many small primes so that for some effective absolute $\delta>0$,
$$
 h_k(B_p)\le R_p 2^{-\delta N}\quad(\operatorname{char}k=p),\qquad N=O(p^4).
$$
Indeed $v\ge 2^{N-1}/(N+1)$ and the sum in (1) is at most $2^{N H_2(1/4)}$, where $H_2(1/4)<1$ is binary entropy. Take a positive rational $\delta<1-H_2(1/4)$ and increase the power until the bounds suffice. All preceding arguments still apply.

## A single product for many characteristics

Choose rational $\eta,\lambda$ satisfying
$$
 \gamma<\eta<1/5,\qquad \beta<\lambda<1-\eta .
$$
For a large integer $L$ form the strong product $P$ of the selectors for $p\le L^\eta$, each with multiplicity $\lceil L^{1-\eta}/N_p\rceil$, where $N_p$ is the adjusted order. Write $R=h(P)$, a known positive rational by (1). Then
$$
 \log |V(P)|\le\sum_{p\le L^\eta}(L^{1-\eta}+N_p)=O(L+L^{5\eta})=O(L).
$$
All field bounds and theta on $P$ are at most $R$. Each selected characteristic has field bound at most $R\,2^{-\delta L^{1-\eta}}$.

For $s=|V(G)|$ take a positive integer $l$ with $s(\sqrt5/(5/2))^l\le1$. Put $m=\lceil L^\lambda\rceil$ and
$$
 A=P\boxtimes(G\boxtimes C_5^{\boxtimes l})^{\boxtimes m},
 \quad T=R(5/2)^{lm},\quad b=\lceil T a^m\rceil .
$$
Then $h(A)=T h(G)^m$ and $\vartheta(A)\le T$. Over each selected characteristic,
$$
 h_k(A)\le T\,s^m 2^{-\delta L^{1-\eta}}\le T
$$
for all sufficiently large $L$. Take $J$ to be the join of $A$ with an edgeless graph on $b$ vertices. Since $b\ge T$, the asserted equalities follow from the join rule and the indicated independent set. The diameter claim follows from the join.

For fixed input $G,a,a'$ we have $\log n=O(L)$, so the selected primes include all primes required in the theorem for sufficiently large $L$. If $h(G)\le a$ then $h(J)=b$. If $h(G)\ge a'$ then
$$
 \log(h(J)/b)\ge m\log(a'/a)-1\ge (\log n)^\beta
$$
eventually, since $b\le2Ta^m$. The choices are effective. For instance use $\lceil\log n\rceil$ in both required exponent tests, round the resulting powers up to integers, and increase $L$ until the inequalities follow from the displayed bounds. The strict asymptotic margins ensure termination.

## Using a partial promise solver

Conversely to solve the promise with an approximation algorithm, approximate to error less than $1/4$ and use the gap for $n\ge2$. To approximate $h(G)$ with a promise solver, begin with $[1,s]$. For a nondegenerate current interval use two comparisons with threshold pairs at fractions $(1/5,2/5)$ and $(3/5,4/5)$ along the interval. Run the solvers on their transformed instances in parallel until either returns a binary answer. At least one is promised. Even if the first answer comes from an unpromised instance it is safe to keep the interval up to that pair's higher threshold on a low answer, or from its lower threshold on a high answer. In fact outside that pair's open gap the reduction guarantees correctness, and inside it either interval contains the value. This contracts the width by a factor at most $4/5$ each round.

The amplification starts with separated comparisons. It does not amplify an arbitrarily small strict inequality with unknown gap into a decision procedure for exact equality.

## Restriction to one fixed input

In the forward transformation one can even take $G$ to be the same graph $U$ from the [universal graph argument](Universal.md) in every query. A solver for just this subfamily recovers $h(U)$ by the interval argument, hence every $h(G)$ uniformly by the positive series there. One can supply the parameters of the construction with the instance. Thus the absence of a promise solver on this fixed-input family is equivalent to the existence of an individual noncomputable rational fractional Haemers bound.

