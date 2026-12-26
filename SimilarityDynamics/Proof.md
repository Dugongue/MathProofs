# Translate covering numbers for slopes from positive-entropy processes

## 1. Statement

Fix any sequence of distinct real numbers $(a_i)_{i\ge1}$. For $E\subset[0,1]$, offsets $z=(z_i)\in\mathbb R^{\mathbb N}$ and a real slope $t$, let $C_N(t,z;E)$ be the least number of translates of $E$ covering

$$
 \{z_i+t a_i:1\le i\le N\}.
$$

The translating parameters can depend on $N,t,z$. With $z=0$, the value one at all lengths is equivalent for compact $E$ to fitting the whole scaled pattern in a translate, by compactness after fixing the first point. Use natural logarithms.

Fix any countable dictionary of real affine maps $x\mapsto r x+d$ with $0<|r|<1$. For a finite alphabet of $b\ge2$ such maps $f_i$ define

$$
 f_w=f_{w_1}\circ\cdots\circ f_{w_n},\quad
 R_n=\max_g\#\{w:|w|=n,\ f_w=g\},\quad
 \kappa=\limsup_n n^{-1}\log R_n .
$$

A stationary ergodic process $\omega$ on the alphabet, of entropy rate $h>\kappa$, gives the slope law of

$$
 \pi(\omega)=\lim_{n\to\infty} f_{\omega_1\ldots\omega_n}(0).
$$

Contraction on the finite alphabet ensures convergence. No geometric separation condition is required. With no exact coincidences at any fixed word length, $\kappa=0$.

**Theorem.** Prescribe the dictionary, a countable list of atomless Borel probability measures on the line and $0<\eta<1$. There is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ with the following property for each law $\mu$ on the list and **every** process law just described. Write $\sigma=1$ for the list and $\sigma=(h-\kappa)/\log b$ for a process law. For an absolute $c>0$,

$$
 C_N(t+u,z;E)\ \ge\
 c\,\sigma\,\frac{\log N}{\log\log\log N}
 \qquad\text{for all sufficiently large }N
 \tag{1}
$$

for every $u\in\mathbb R$, every offset sequence $z$, and $\mu$-almost every $t$, in that order. The exceptional null set can depend on $u,z,\mu$.

Moreover, given any $g(N)=o(\log N)$, the same $E$ can be required to satisfy $C_{N_j}(t+u,z;E)>g(N_j)$ eventually along a single sequence $N_j\to\infty$, with the same quantifiers.

For example include the maps $x\mapsto(x+i)/b$, $0\le i<b$, for every integer $b\ge2$. This treats every ergodic invariant probability of positive entropy for multiplication modulo one by **any** of these integers. Indeed the digit process is stationary ergodic with the same entropy, since the half-open digit partition generates the Borel sets, and distinct words give distinct maps. This includes singular measures, even biased independent binary digits whose Fourier transform does not decay. For the latter, the nonzero Fourier coefficient at frequency one repeats at powers of two by invariance. It is nonzero since the independent digit factors are nonzero and their deviations from one are summable.

The unrestricted Erdős similarity problem requires avoidance for every nonzero slope and remains open here. Compare Yi Yu's results on [arbitrary offsets](https://aixiv.online/abs/2612.00235) and [sublogarithmic covers on selected prefixes](https://aixiv.online/abs/2612.00808), and the finite translated tables of *Arbitrarily slow growth of translated exceptional menus*. The aim here is to obtain quantitative bounds for every large prefix, allowing both the offsets and the growing number of translates, and to cover uncountably many laws by one construction. The key is a finite count on every translate of a table, used inside conditional distributions of words given the infinite future.

## 2. A finite deletion

Let $N$ be sufficiently large, $2\le L\le N^{1/1000}$ an integer, $0<p<1/4$ and $k\ge1$ an integer satisfying

$$
 \frac{L p^k}{k^2}>4k\log(8L). \tag{2}
$$

For **any** finite table $F\subset\mathbb R$ of size at most $N^{1/16}$, and any one atomless Borel probability $\nu$, there is a compact $E_0\subset[0,1]$ of measure at least $1-5p$ such that for every $u,z$ the bad slopes

$$
 B=\{t:C_N(t+u,z;E_0)\le k\}
$$

satisfy, for an absolute $C$,

$$
 |B\cap F|\le C L^4,\qquad \nu(B)\le C L^4 N^{-1/4}. \tag{3}
$$

These events are measurable. A fixed nonempty group of indices can be covered by one translate exactly when the differences from its first entry belong to the compact image of a finite product of $E_0$ under the corresponding difference map. Take a finite union over partitions.

**The circle test.** On the circle of length one there is an open set $U$ of length at most $4p$ such that the intersection of any $k$ translates contains an interval of length $1/(2L)$. Independently mark each of the $L$ grid points $j/L$ with probability $p$. For a fixed tuple of $k$ grid shifts, each candidate center on the grid requires at most $k$ marks for membership in the intersection of the shifted marked sets. Each required list intersects at most $k^2$ lists counting itself, by taking differences of shifts. Greedy selection thus provides at least $L/k^2$ disjoint lists. The probability of missing a tuple is at most $\exp(-Lp^k/k^2)$. By (2), a union bound over $L^k$ tuples and Markov's inequality allow success with at most $2pL$ marks. Take open neighborhoods of radius $1/L$ about the marks. Rounding arbitrary shifts to the grid costs at most $1/(2L)$, proving the assertion.

Put $e(x)=\exp(2\pi i x)$. If a finite list $y_i$ misses an interval of length $1/(2L)$ modulo one, then

$$
 \left|N^{-1}\sum_{i=1}^N e(m y_i)\right|\ge 1/(8L)
 \quad\text{for some }1\le m\le H=\lceil100 L^2\rceil. \tag{4}
$$

Indeed put a triangular tent of height one on the interval with half-width $w=1/(4L)$. Its coefficients have magnitudes $w(\sin(\pi m w)/(\pi m w))^2$, interpreted as $w$ at zero, by convolution. They sum in magnitude to one by evaluation at the peak, with tail past $|m|=H$ at most $2/(\pi^2 wH)<w/2$. Averaging the identically vanishing tent values proves (4).

**Choosing a frequency.** Let

$$
 v_m(t)=N^{-1/2}\big(e(m\lambda a_i t)\big)_{i=1}^N,\qquad
 Q_m(s,t)=\langle v_m(s),v_m(t)\rangle .
$$

We can choose real $\lambda>1/p$ so that simultaneously for $1\le m\le H$,

$$
 |Q_m(s,t)|\le N^{-1/4}\quad(s\ne t\in F),\qquad
 \iint |Q_m(s,t)|^2\,d\nu(s)\,d\nu(t)\le N^{-1/2}. \tag{5}
$$

Indeed averaging over $\lambda\in[R,2R]$ as $R\to\infty$ gives mean square $1/N$ for each pair of distinct slopes by distinctness of the $a_i$. Bounded convergence and atomlessness give the same limit for the integral. For large enough $R$ the total failure probability is at most $2H(|F|^2+1)N^{-1/2}<1$.

Let $E_0$ be the complement in $[0,1]$ of the points with $\lambda x\bmod1\in U$. Its measure is at least $1-4p-1/\lambda$. If $t\in B$, the phases $\lambda(z_i+(t+u)a_i)$ miss an intersection of $k$ translates of $U$, repeating a translate if needed. By (4) we have

$$
 |\langle v_m(t),w_m\rangle|\ge 1/(8L)
$$

for some $m$, where $w_m$ is a unit vector determined by $m,\lambda,u,z$ alone, using the conjugate phases of $\lambda m(z_i+u a_i)$.

For each $m$ the sum of these squared inner products over $F$ is at most two by the absolute row sums of the Gram matrix in (5). Their integral over $\nu$ is at most $N^{-1/4}$, since the positive matrix $\int v_m(t)v_m(t)^*\,d\nu(t)$ has squared Hilbert–Schmidt norm equal to the double integral in (5). Summing over $m$ proves (3).

## 3. Conditional slopes

For a fixed alphabet of size $b$ take

$$
 n=\left\lfloor\frac{\log N}{16\log b}\right\rfloor,\qquad
 F=\{f_w(0):|w|=n\}.
$$

These tables satisfy the size bound. The linear parts of the $f_w$ take at most $(n+1)^b$ values since they depend only on the symbol counts. Given the tail after $n$ symbols, put $y=\pi(\text{tail})$. Within a class with fixed linear part $r$, the possible slopes are $f_w(0)+ry$. By (3), at most $CL^4$ **distinct** constant terms in that class can lead to $B$, uniformly in the tail, by replacing $u$ by $u+ry$ in the table test. Each can arise from at most $R_n$ words. Hence at most

$$
 CL^4 (n+1)^b R_n \tag{6}
$$

prefixes can lead to $B$ given this tail.

Almost surely the conditional probability $P_n$ of the realized prefix given the remaining infinite tail satisfies

$$
 -n^{-1}\log P_n\longrightarrow h.
$$

Indeed, let $I$ be minus the logarithm of the probability of the realized first symbol conditional on its infinite future. Its expectation is the entropy rate, since conditioning on successively longer finite futures gives the differences of successive block entropies, and finite-alphabet conditional entropies converge by martingale convergence. The reverse chain rule writes $-\log P_n$ as the sum of the first $n$ shifts of $I$. Apply the ergodic theorem.

Fix $\xi=(h-\kappa)/4$. By conditioning on the tail in (6), for all sufficiently large $N$,

$$
 \Pr\{\pi(\omega)\in B,\ P_n\le e^{-n(h-\xi)}\}
 \le CL^4(n+1)^b e^{-n(h-\kappa)/2}. \tag{7}
$$

The information cutoff holds eventually almost surely. We only require summability for the events on the left of (7), so no convergence rate for the ergodic theorem is needed.

## 4. Construction

For each prescribed law make one construction using that law as $\nu$, $F=\varnothing$, and $q=1$. For each finite alphabet from the dictionary and **each** integer $q\ge1$ make one construction using its tables in Section 3 and any atomless auxiliary $\nu$. There are only countably many constructions. In each, use a positive budget parameter $\delta<1/8$ and put

$$
 N_j=\lceil\exp(\exp j)\rceil,\quad
 p_j=\delta/(j+1)^2,\quad \gamma=1/(1024q),\quad
 L_j=\lfloor N_j^\gamma\rfloor,\qquad
 k_j=\left\lfloor\frac{\gamma\log N_j}{4\log(1/p_j)}\right\rfloor .
$$

For all sufficiently large $j$, (2) holds because $L_j p_j^{k_j}\ge N_j^{3\gamma/4}/2$. Take one compact set from Section 2 at each such stage. Choose the budget parameters so the sum of all losses $5p_j$ is less than $\eta$, allowing the extra constructions below, and take the compact intersection $E$.

For a prescribed law, (3) gives summable bad probabilities. For a process law use $q=\lceil1/\sigma\rceil$ so that $\sigma/2048\le\gamma\le\sigma/1024$. The right side in (7) is summable, since apart from constants and logarithmic factors it is at most $N_j^{4\gamma-\sigma/32}$. In either case Borel–Cantelli gives, for each $u,z$,

$$
 C_{N_j}(t+u,z;E)>k_j
 \quad\text{eventually for almost every }t .
$$

For $N_j\le N<N_{j+1}$ use monotonicity, $\log N\le3\log N_j$, $\log\log\log N\ge\log j$, and $\log(1/p_j)\le3\log j$ eventually. This proves (1), for instance with $c=1/100000$.

For the final assertion repeat the constructions with a common increasing sequence $N_j\ge\exp(\exp j)$ chosen so that $g(N_j)/\log N_j\le j^{-2}$. All estimates at the selected lengths still apply and $k_j>g(N_j)$ eventually in each construction, proving the assertion.

