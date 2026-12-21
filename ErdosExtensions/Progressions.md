# Adjacent progression lengths in online colouring

Write $W_j(q)$ for the first interval length forcing a monochromatic nonconstant $j$-term arithmetic progression in every $q$-colouring. Let $P_j(k)$ be the first length where Painter cannot win with $k$ tokens per point. In each round Lister marks a nonempty subset of unpainted points, spending one token at each. Painter permanently paints a progression-free subset of those marked with a fresh colour. An unpainted point left with no tokens loses the game for Painter.

**Theorem.** For some fixed $3\le j\le64$, infinitely many integers $q$ satisfy

$$
P_{j+1}(\lfloor\exp((\log q)^{0.9991})\rfloor)
\ge \exp((\log W_j(q))^{1.001}).
$$

All logs are natural. This is an inverse comparison related to [Erdős 142](https://www.erdosproblems.com/142). It leaves the index unspecified and gives no asymptotic formula for extremal set sizes.

**Endpoints.** Let $r_j(M)$ be the largest size of a $j$-progression-free subset of $[1,M]$. We use [Raghavan](https://arxiv.org/abs/2603.27045) and [O'Bryant, Corollary 1](https://arxiv.org/abs/0811.3057), respectively, in the forms

$$
r_3(M)/M\le \exp(-c(\log M)^{1/6}/\log\log M),\qquad
r_{65}(M)/M\ge\exp(-C(\log M)^{1/7}).
$$

The second uses $\lceil\log_2 65\rceil=7$. By the largest colour class, $W_3(q)\le\lceil\exp((\log q)^{6.01})\rceil$ eventually. Conversely $q$ independent translates of an extremal set by uniform offsets from $1-M$ through $M-1$ leave expected uncovered size at most $M\exp(-q r_j(M)/(2M))$. When this is below one, assign each point the first covering colour. Thus for real $Q$ sufficiently large and $X=\log Q$, the interval of length $T=\lfloor\exp(X^{6.99})\rfloor$ admits a proper $\lceil Q\rceil$-colouring for length 65, since $X-CX^{6.99/7}$ dominates $\log\log T$.

**Online transfer.** An interval of size $M$ properly coloured with $r\ge2$ colours is paintable with $k>r\log M$ tokens. Start all weights at one. Paint the marked portion of the class with largest marked weight, remove those weights and multiply remaining marked weights by $r/(r-1)$. Total weight never increases. A surviving point marked $k$ times would weigh more than $M$, impossible.

**Comparison.** Put $a_j=1+0.001(65-j)$, $q_j=\lceil\exp(X^{a_j})\rceil$ and $M_j=\min(T,W_j(q_j)-1)$. Then $\log M_3\le X^{6.39}$ and $\log M_{65}\ge X^{6.98}$ eventually. Since $6.39(1.0013)^{62}<6.98$, some adjacent pair satisfies

$$
\log M_{j+1}\ge(\log M_j)^{1.0013}.
$$

Thus $M_j<T$ and $M_j=W_j(q_j)-1$. Also $0.9991a_j>a_{j+1}$, so $\lfloor\exp((\log q_j)^{0.9991})\rfloor>q_{j+1}\log T$ eventually. Apply online transfer to the ordinary colouring of $M_{j+1}$. As $W_j(q_j)\to\infty$, decreasing the exponent to $1.001$ absorbs the subtraction of one. A fixed index recurs along an unbounded sequence of $Q$, proving the assertion.

Informal proof using the cited bounds. No priority claim.
