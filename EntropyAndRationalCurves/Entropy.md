# Uniform union-closed lifts and cut entropies

Use natural logarithms. Let $X$ be uniform on a union-closed family $\mathcal F$ of $m\ge2$ distinct sets on a finite ground set. Write $J_u=\{i: \Pr(i\in X)>u\}$ and use the conditional entropy from [Ganz](https://hexagonmath.org/pdf/2612.04713v1)

$$
H_u=H(X\cap J_u\mid X\setminus J_u)=\log m-H(X\setminus J_u).
$$

Let $R_m(u)$ be the infimum of $H_u/\log m$ at size $m$, and $R(u)=\inf_m R_m(u)$. Write $c$ for the infimum of the maximum element frequency over these families. We use the known bounds $0<c\le1/2$ as in [Long](https://hexagonmath.org/pdf/2612.06955v1). Frankl's conjecture is $c=1/2$.

## 1. An exact variational formula at every limiting size

For $0\le u\le1$ let $E(u)$ be the supremum of $H(P)/\log N$ over arbitrary probability laws on union-closed alphabets $S$ of $N\ge2$ sets, with every element frequency at most $u$. Then

$$
\lim_{m\to\infty}R_m(u)=R(u)=1-E(u).
$$

The limit holds also for separating families, in which distinct elements have distinct incidence columns.

**Proof.** Project $\mathcal F$ onto the complement of $J_u$. The projected law lives on a union-closed alphabet of size at most $m$, so its entropy is at most $E(u)\log m$, including the singleton case. The endpoints follow directly. Fix $0<u<1$.

It suffices to approximate laws with rational masses, strict frequency bounds and $\varnothing\in S$. Indeed, first pass to $S^k$ on disjoint blocks with the product law, then adjoin the empty set if necessary. The denominator increases by at most $\log(1+N^{-k})$ over $k\log N$. Mix in an arbitrarily small mass at the empty set, then approximate rationally.

For such a law let $n$ be the largest multiple of a common denominator below $(\log m-\sqrt{\log m})/\log N$. Then $N^n=o(m)$ and $n\log N\sim\log m$. Let $T\subset S^n$ consist of the words with symbol counts $nP(a)$. Its uniform law has marginal $P$ at each position, and the multinomial formula gives $\log|T|=nH(P)+O_S(\log n)$.

Choose nonnegative integers $b_t$ differing by at most one with sum $m-N^n$ over $t\in T$. Give each $t$ its own disjoint block of $b_t$ new elements in a fixed order. Include one row for every old word in $S^n$ containing all new elements. For each $t$ include also the $b_t$ rows with old word $t$, all other blocks full, and its own block a proper initial segment of any length from zero through $b_t-1$. These rows are distinct. Two different deficient blocks give a full union, and with the same deficient block the rows are nested. This proves union closure.

The uniform old-word law contains the uniform law on $T$ as a mixture component of weight at least $1-(N^n+|T|)/m$ by taking the same number of extra rows for every word in $T$. Thus all old frequencies eventually lie below $u$, and by concavity the old entropy is at least $(1-o(1))\log|T|$. The rare projection retains all old coordinates. Taking limits and the supremum proves the equality. Deleting duplicate columns preserves all row distinctions and both projected entropies since duplicates have equal frequency. ∎

## 2. An integrated lower bound and a sharp threshold equivalence

Put $q=1-c$ and $z=1-u$. For $0<u<c$,

$$
R(u)\ \ge\ \log(1/z)\int_q^z
\frac{1-q/t}{t\log^2(1/t)}\,dt
\ >\ (c-u)^2 .
$$

Moreover Frankl's conjecture holds if and only if

$$
R(1/2-\delta)\sim \frac{2}{\log 2}\delta^2
\qquad(\delta\downarrow0).
$$

**Proof.** On a fixed alphabet of size $N$ containing the empty set, let $D(z)$ be one minus the maximal entropy divided by $\log N$ subject to each absence probability being at least $z$. This is nonnegative and convex by mixing optimizers. We use the differential inequality of Long, equation (3), in normalized form at differentiability points,

$$
D(z)+z\log(1/z)D'(z)\ge 1-q/z .
$$

Writing $a(z)=\log(1/z)$ gives $(D/a)'\ge (1-q/z)/(za^2)$. Convexity gives absolute continuity on compact interior intervals. Integrate from $q$, discard the nonnegative initial term and use Theorem 1, whose proof permits restricting to alphabets containing the empty set.

For $f(z)=(z-q)^2$ we have $f+za f'<1-q/z$ on $q<z<1$ since $z(z-q)+2z^2a\le z^2(1-2\log z)<1$ by monotonicity. Integrating with $f(q)=0$ gives strictness.

At $z=q+\delta$ the integral bound is asymptotic to $\delta^2/(2q^2\log(1/q))$ by the first-order expansion of the integrand. The one-bit alphabet with Bernoulli law of parameter $u$ yields $R(u)\le1-h(u)/\log 2$ by Theorem 1, with $h$ binary entropy. At $q=1/2$ the quadratic coefficients agree by Taylor expansion. If $c<1/2$ then for every $u>c$ some family has all frequencies below $u$, giving $R(u)=0$. ∎

## 3. Simultaneous cut rates with prescribed frequency caps

Fix $S$ as above containing the empty set, with ground set $V$, positive caps $u_v\le1$ and a list of views $B_1,\ldots,B_k\subseteq V$, $k\ge1$. Let $K$ be the laws on $S$ satisfying all caps and write $P_B$ for the restriction law on $B$.

Consider union-closed families of $m_n=n^2 N^n$ rows projecting onto $S^n$, with arbitrary extra coordinates, and with each copy of $v$ occurring in at most fraction $u_v$ of rows. Write $Y$ for a uniform full row and $Y_i$ for its restriction to the $n$ copies of $B_i$. Form the complex unit tensor

$$
\Psi=m_n^{-1/2}\sum_y |y_1\rangle\otimes\cdots\otimes |y_k\rangle\otimes |y\rangle
$$

in orthonormal label bases. For nonempty $I\subseteq[k]$ let $s_I$ be the entropy of the reduced state on those legs, and $B_I=\bigcup_{i\in I}B_i$.

The achievable simultaneous lower bounds $r_I$ on $\liminf_n s_I/n$, allowing families for every sufficiently large $n$, are exactly those satisfying

$$
\exists P\in K\quad \forall I\ne\varnothing,\qquad r_I\le H(P_{B_I}).
$$

In particular, write $\rho(\Psi)$ for the limiting log partition rank per copy required to approximate grouped tensor powers in Frobenius norm to any fixed error in $(0,1)$. Then

$$
\lim_{n\to\infty}\sup_{\mathcal F}\frac{\rho(\Psi)}n
=\max_{P\in K}\min_i H(P_{B_i})
=\min_{\lambda\in\Delta_k}\max_{P\in K}\sum_i\lambda_i H(P_{B_i}),
$$

where $\Delta_k$ is the probability simplex. The tensor-power limit is taken first.

**Proof.** Tracing out the full row label kills all off-diagonal terms. The remaining labels in $I$ encode exactly the projected word on $B_I$, including when views overlap. Hence $s_I$ is its Shannon entropy. If $P_j$ is the old symbol law at position $j$, then $\bar P=n^{-1}\sum_jP_j\in K$ and subadditivity followed by concavity gives $s_I\le nH(\bar P_{B_I})$ simultaneously. Compactness gives the asserted converse by passing to a subsequence.

For achievability fix $P\in K$. For each nonempty symbol $a$ take count $\lfloor(n-1)P(a)\rfloor$ and assign all remaining slots to the empty symbol. The resulting type $P^{(n)}$ tends to $P$ and has frequencies at most $(1-1/n)u_v$. Apply the block construction in Theorem 1 with this type and size $m_n$. The uniform type component has weight at least $1-2/n^2$, so even the full old-coordinate frequencies obey the caps for large $n$. Every projection of the uniform type law is uniform on its projected type class since position permutations act transitively there. Thus for every $I$

$$
s_I\ge (1-2/n^2)\big(nH(P^{(n)}_{B_I})-O_S(\log n)\big).
$$

This proves simultaneous attainment. By the fixed-error theorem of [Barez](https://hexagonmath.org/pdf/2612.06905v1), $\rho$ equals minimum bipartition entropy. Every cut has a side omitting the full row label, so this minimum is $\min_I s_I=\min_i s_{\{i\}}$ by Shannon monotonicity. The preceding bounds prove the first equality. The second follows from the convex minimax theorem since the payoff is continuous, concave in $P$ and linear in $\lambda$ on compact convex domains. ∎
