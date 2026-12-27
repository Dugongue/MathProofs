# A density obstruction to low totient multiplicity at every polynomial scale

Write $V(n)=\#\{z\ge1:\varphi(z)=\varphi(n)\}$. Carmichael's conjecture says that $V(n)\ge2$ always. The classical prime-forcing argument is developed in [Ford, §7.3](https://www.ford126.web.illinois.edu/wwwpapers/totients.pdf). For a recent computational bound see [Hernandez](https://aixiv.online/abs/2612.07675). [Yu](https://aixiv.online/abs/2612.01964) gives an exponential multiplicity bound for multiples of $N!$ having few prime squares in a window near $N^{2+\delta}$ for some $\delta>0$.

Here the scale exponent can be prescribed arbitrarily above one. We also allow a much smaller supply of small prime powers. The main estimate keeps track of how many prime predecessors can be accommodated **simultaneously**. Only the asymptotic density corollaries use a prime distribution preprint.

## A quantitative estimate

Fix $A>1$, $0<b\le1$ and constants $0<l<u$. Put $X=y^A$, $M=y^b$, and let $y$ be sufficiently large. Suppose
$$
 v_q(n)\ge1+\lceil M/q\rceil\qquad(q\le y,\ q\text{ prime}).
 \tag{1}
$$
Take the primes $p$ in $(lX,uX]$ with every prime factor of $p-1$ at most $y$. Write $D$ for the number of these primes with $p^2\nmid n$, and $\eta=D\log X/X$. Then
$$
 \eta\ge M^{-1/4}\quad\Longrightarrow\quad
 \log V(n)\ge c\eta M\log y
 \tag{2}
$$
for some $c>0$ depending only on the fixed parameters.

In particular the proportion of all primes in this interval which have smooth predecessor as above but fail to divide $n$ to order at least two is
$$
 O\left(M^{-1/4}+\frac{\log V(n)}{M\log y}\right).
$$
At multiplicity one the single-prime exchange already forces $D=0$ if the powers in each predecessor fit. Estimate (2) is useful even when many distinct preimages are allowed.

### Proof

All window primes exceed $y$. If at least $D/2$ of the exceptional primes occur exactly once, remove any subset of these from $n$ and multiply by the product of their predecessors. All factors inserted are already present among the small primes, so multiplicativity gives unchanged totient. The large prime supports distinguish the results. Since $X/\log X$ dominates $M\log y$, this proves (2) in this case.

Otherwise at least $D/2$ are absent. Discard those with $q^2\mid p-1$ for any prime $q>\sqrt M$. The number discarded is at most
$$
 \sum_{j>\sqrt M}uX/j^2=O(X/\sqrt M)=o(D)
$$
by the hypothesis on $\eta$. Let $\mathcal P$ be the remaining absent primes and $P=|\mathcal P|\ge D/3$.

We seek many distinct $k$-subsets $S$ of $\mathcal P$ satisfying
$$
 \sum_{p\in S} v_q(p-1)\le L_q=\lceil M/q\rceil
 \qquad(q\le y).
 \tag{3}
$$
For each such subset the integer
$$
 n\frac{\prod_{p\in S}p}{\prod_{p\in S}(p-1)}
$$
has unchanged totient. Indeed (1) and (3) leave the small prime support unchanged after division, and all the inserted primes are new. Distinct subsets again give distinct supports.

Take $k=\lfloor c_0\eta M\rfloor$ with $c_0>0$ sufficiently small. Sample in order, each time uniformly from unused members of $\mathcal P$ avoiding every $q>\sqrt M$ already used $L_q$ times as a divisor of selected predecessors. Each predecessor involves at most $K=\lceil 2(A+1)/b\rceil$ such primes, each to exponent one. Thus at every step
$$
 \sum_{q\ \mathrm{saturated},\ q>\sqrt M}\frac1q
 \le M^{-1}\sum_{q\ \mathrm{saturated},\ q>\sqrt M} L_q
 \le Kk/M .
$$
The Brun–Titchmarsh inequality bounds the number of window primes congruent to one modulo any $q\le y$ by $C X/(q\log X)$, since $\log(uX/q)\gg\log X$. Hence at most $CKk X/(M\log X)$ candidates are excluded by saturation. As $k/P=O(M\log X/X)=o(1)$, at least $P/2$ choices remain at every step after decreasing $c_0$. All large-prime inequalities in (3) hold by construction.

For $q\le\sqrt M$ we have
$$
 \sum_{p\in\mathcal P} v_q(p-1)\le C' X/(q\log X).
$$
Indeed sum Brun–Titchmarsh over $q^j\le X^{1/2}$, using $\varphi(q^j)\ge q^j/2$. The remaining powers contribute $O(\sqrt X)$ by summing $uX/q^j$, admissible since $q\le y^{1/2}$ and $A>1$. At any step the conditional mean of $Z=v_q(p-1)$ is therefore at most $C''/(\eta q)$, regardless of the history. Also $0\le Z\le H=\log_2(uX)$. Convexity gives
$$
 \mathbb E(e^{Z/H}\mid\text{history})\le
 \exp\left(\frac{(e-1)C''}{H\eta q}\right).
$$
Iterating and using Markov's inequality bounds the chance of exceeding $L_q$ by $\exp(-M/(2qH))$ if $c_0$ is small enough. Summing over $q\le\sqrt M$ gives $o(1)$.

Thus the probability of satisfying all of (3) is at least $1/2$. Every ordered history has probability at most $(2/P)^k$, so at least $(P/2)^k/(2k!)$ subsets work. The logarithm is at least $k\log(P/(2k))-\log 2$, proving (2) since $P/k\gg X/(M\log X)$ and $A>b$. $\square$

## Consequences of the prime predecessor law

Use the [OpenAI Poisson–Dirichlet preprint](https://github.com/openai/math/tree/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026) for convergence of the largest log-normalized prime factor of $p-1$. Write $\rho(A)$ for the Dickman probability that the largest part of a parameter-one Poisson–Dirichlet partition is at most $1/A$. This probability is positive and the distribution is continuous. For example in the uniform stick-breaking construction each individual piece is atomless and a positive maximum is attained. Taking sufficiently many successive breaking fractions in a fixed small interval inside $(0,1/A)$ also leaves a remainder below $1/A$ with positive probability.

In the fixed window the proportion of primes with $y$-smooth predecessor tends to $\rho(A)$. Indeed $\log y/\log(p-1)$ tends uniformly to $1/A$, so sandwich by two fixed thresholds, subtract the endpoint counts and use the prime number theorem. Consequently if (1) holds and $\log V(n)=o(M\log y)$, then
$$
 \liminf_{y\to\infty}
 \frac{\#\{lX<p\le uX:p\text{ prime},\ p^2\mid n\}}
 {\pi(uX)-\pi(lX)}
 \ge \rho(A).
$$
This applies along any such sequence of integers $n=n(y)$. In particular $\log n$ then grows faster than every fixed power of $y$, by choosing $A$ successively larger.

For $N!\mid n$ take $b=1$ and $y=N/4$. Indeed $\lfloor N/q\rfloor\ge1+\lceil y/q\rceil$ for $q\le y$. Rescaling the window constants gives the following form. For **every** fixed $A>1$ and $\epsilon>0$, if at most a fraction $\rho(A)-\epsilon$ of the primes in $(N^A/2,N^A]$ have squares dividing $n$, then $V(n)\ge\exp(c_{A,\epsilon} N\log N)$ for all sufficiently large $N$. In particular this holds uniformly under any fixed bound $\log n\le N^B$ by choosing $A>\max(B,1)$.

The general conjecture remains open here. A hypothetical counterexample need not supply (1) for arbitrarily large $y$, and the density argument by itself gives no way to propagate that hypothesis.
