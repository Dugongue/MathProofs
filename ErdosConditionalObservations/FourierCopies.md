# Fourier decay on the set of surviving copies

A random host can contain a full-dimensional family of copies of a sparse pattern whose parameter measure has polynomial Fourier decay, even when its parameter set has area zero. This permits simultaneous escape from prescribed periodic tests after the host is revealed. The tests use a subsequence, but the copies involve the **entire original pattern**.

## Model and result

Let $A=\{0,a_1,a_2,\ldots\}$ with $0<|a_i|\le1$ and at most $m$ indices in any dyadic band $r\le |a_i|<2r$. For each $n\ge1$ take a nonnegative integer $k_n$, with
$$
 p_n=2^{-n} k_n,\qquad \sum_n p_n<\infty .
$$
Remove $k_n$ open arcs of length $\ell_n=2^{-n}$ from the unit circle at independent uniform centers. Take all centers independent across all levels. Identify the closed remainder with its preimage $F$ in $[0,1]$. Write
$$
 \mathcal R_v=\{(x,t)\in[0,1]\times[1,2]: x+vtA\subset F\}.
$$
The copies are real, without wrapping at endpoints. All assertions are for a fixed pattern and a fixed sequence of positive $v\to0$, with countably many choices allowed simultaneously.

**Theorem.** Almost surely on $|F|>0$, for infinitely many of the prescribed $v$ there is a probability $\mu$ supported on $\mathcal R_v$ such that
$$
 |\widehat\mu(\xi)|\le C_\epsilon(1+|\xi|)^{-1/2+\epsilon}
       \qquad(\epsilon>0,\ \xi\in\mathbb R^2),
 \tag{1}
$$
and
$$
 \iint |y-z|^{-s}\,d\mu(y)d\mu(z)<\infty\qquad(0<s<2).
 \tag{2}
$$
Thus the copy set has Fourier dimension at least one and Hausdorff dimension two. Here the convention for the Fourier transform is the phase $e^{-2\pi i \xi\cdot y}$.

The proof uses normalized survival martingales as in [Adaptive random holes](../ErdosInfiniteCompatibility/AdaptiveHoles.md). The Fourier estimate needs control of boundary intersections with one additional strip at every scale.

## 1. Normalization and two-point estimates

Use the parameter rectangle $D=[0,1]\times[1,2]$. Fix $0<v\le1$. For $y=(x,t)$ let $B_n(y)$ be the set of centers on the circle that delete some point of $x+vt A$ modulo one at level $n$. Its length $b_n(t)$ is independent of $x$ and obeys
$$
 b_n(t)\le C(n+1)2^{-n},\qquad
 |b_n(t)-b_n(t')|\le C|t-t'|.
 \tag{3}
$$
Indeed the $O(n+1)$ entries of magnitude above $2^{-n-2}$ each give an arc. The smaller entries give arcs meeting the base arc, covered together by an interval of length $O(2^{-n})$. For the second estimate sum the symmetric differences under changing $t$, using $\sum_i|a_i|<\infty$.

Start at a large $N$ so $b_n\le1/2$ for $n\ge N$. The initial density on $D$ is one. Expose the centers one at a time in order of level. At each step at level $n$ multiply the current density by
$$
 \frac{1_{\{Z\notin B_n(y)\}}}{1-b_n(t)}
$$
for the newly revealed center $Z$. The densities are martingales pointwise. Through any part of level $n$ they are bounded by
$$
 \exp\left(C\sum_{j=N}^n(j+1)p_j\right)=2^{o(n)} .
 \tag{4}
$$
The bound is deterministic, since the sum divided by $n$ tends to zero.

Put $D_n(y,z)=2^n|B_n(y)\cap B_n(z)|$. This quantity is at most $C(n+1)$ by (3). Its integral over $D^2$ is at most $C(n+1)^2 2^{-n}$, by integrating the two base coordinates separately for each center. Hence $D_n$ has uniformly bounded exponential moments at a sufficiently small positive exponent. At a single step, the expectation of the product of the two multipliers at $y,z$ is at most $\exp(4\cdot 2^{-n} D_n(y,z))$ by the overlap formula. The expected product of densities at any stage is therefore bounded by
$$
 H_N(y,z)=\exp\left(4\sum_{n\ge N}p_nD_n(y,z)\right).
$$
Jensen applied to the normalized weights on a sufficiently late tail gives
$$
 H_N\in L^q(D^2)\quad(1\le q<\infty),\qquad
 \int_{D^2}(H_N-1)\longrightarrow0
 \tag{5}
$$
uniformly in $v$ for the convergence. For the first assertion take the tail weight times $4q$ below the uniform exponential exponent, bounding the finitely many earlier terms by (3). For the second use $e^{wz}-1\le wz e^{wz}$ with $w=4\sum_{n\ge N}p_n$ and $z=D_n$ before averaging.

The measures converge weakly almost surely to a finite measure $\mu_{N,v}$ by $L^2$ martingale convergence of their integrals against a countable dense family of continuous functions, including the constant one. The limit has expected measure Lebesgue measure on $D$, and is supported on the closed set passing every tail test modulo one. For $s<2$ the kernel $|y-z|^{-s}$ lies in some $L^{q'}(D^2)$ with $q'>1$. Hölder's inequality and (5), followed by truncating the kernel and passing to the limit, give finite expected $s$-energy. Countably many exponents tending up to two give (2).

## 2. Boundary length inside a single new deletion

At level $n$ write $\ell=2^{-n}$. Except on a summable sequence of events, the following condition holds at each sufficiently large level $n$. For every $j\le n$, no circle arc of length $20\ell$ contains more than $n^2$ centers of level $j$. To prove this, cover such arcs by arcs of length $22\ell$ on a mesh of step $\ell$. For any fixed mesh arc the expected count at level $j$ is bounded by $22\sup_j p_j$. The binomial tail estimate $(C/n^2)^{n^2}$ follows by a union bound over subsets of $n^2$ trials. There are at most $n 2^n$ choices of level and mesh point. The same condition holds for partially exposed lists whenever it holds for the full list.

For an arbitrary candidate center $Z$ at level $n$, its deletion in $D$ is a union of $O(n+1)$ strips of width $O(\ell)$, clipped to $D$. This follows from the large entries as in (3). The small entries, including zero, give a single interval in each horizontal section before taking residues. Its endpoints come from the smallest and largest of these entries, fixed because $v,t>0$. There are only boundedly many integer translates to consider.

Cover this deletion by $O((n+1)/\ell)$ closed mesh squares of side $\ell$ inside $D$ using the slopes bounded by one. In any such square, a boundary line from an earlier or already exposed center at level $j\le n$ has the form
$$
 x+vta_i=Z'+h\pm 2^{-j-1}
$$
for an integer $h$, allowing the base and the two extreme small entries as well. For fixed entry and sign, the possible centers $Z'$ lie in an arc of length at most $2\ell$. There are $O(j+1)$ entries needed and boundedly many integer translates. Under the preceding condition, the total number of such lines meeting one square, including all levels up to the current exposure, is bounded by a polynomial in $n$. This is still true with the boundaries of the candidate deletion itself added. Each line contributes length at most $\sqrt2\ell$ inside a square.

Consequently the region in the new deletion that has passed all previous tests has area $O((n+1)\ell)$ and boundary length at most polynomial in $n$, uniformly in $Z$. All centers entering the condition for this estimate are in the past.

The deterministic weight given by the product of inverse survival probabilities through this candidate step has supremum $2^{o(n)}$ and Lipschitz constant at most $2^{n+o(n)}$. This uses (3), (4) and $\sum_{j\le n} k_j=O(2^n)$, applied to the derivative of the logarithm. Integrating the weight on the region just described against the Fourier phase therefore gives a bound
$$
 2^{o(n)}\min(2^{-n},|\xi|^{-1}). \tag{6}
$$
At zero use the first bound. The second follows by integrating by parts in a coordinate with frequency at least $|\xi|/\sqrt2$. The boundary term is bounded by weight supremum times perimeter, and the interior term by Lipschitz constant times area, before division by frequency. The regions are finite polygonal unions, so this follows also by slicing into intervals. The factors $2^{o(n)}$ here and below are deterministic.

## 3. Fourier concentration

Fix a frequency $\xi$. The possible next Fourier values of the martingale for different choices of the center differ only in the integrals estimated by (6), as the denominator is deterministic. Hence the corresponding martingale differences are bounded by twice (6). Stop within this level if the past condition from Section 2 fails, that is, replace all subsequent differences in this level by zero as soon as that condition fails for the exposed centers. This is predictable. At all sufficiently large levels, almost surely no such stopping is needed.

For each fixed $0<\epsilon<1/4$, the Azuma–Hoeffding inequality on real and imaginary parts over the $k_n=O(2^n)$ steps bounds the probability that the sum of stopped differences exceeds
$$
 2^{(1/2+\epsilon)n}\min(2^{-n},|\xi|^{-1}) \tag{7}
$$
in magnitude by $4\exp(-2^{\epsilon n})$ for large $n$. Apply a union bound on a square mesh of step $2^{-5n}$ covering $|\xi|\le2^{3n}$, with $2^{O(n)}$ points. By Borel–Cantelli and the preceding stopping argument, the actual differences between successive completed levels satisfy (7) up to a constant for all sufficiently large $n$ throughout the ball. Indeed their Lipschitz constants as functions of frequency are at most $2^{o(n)}$ by bounded support and (4), so the mesh error is negligible.

There is also a deterministic estimate $2^{n+o(n)}/|\xi|$ for the Fourier transform at the end of level $n$. The entire passing region has boundary of length at most $O(1+\sum_{j\le n}(j+1)k_j)$ by the strip description. Apply the same integration by parts with the global weight and domain.

For $R=|\xi|$ large begin at level $\lceil(\log_2 R)/3\rceil$ with this last estimate. Sum (7) for the subsequent levels, using the $R^{-1}$ bound until $2^n$ reaches $R$ and the $2^{-n}$ bound thereafter. Weak convergence gives $O_\epsilon(R^{-1/2+\epsilon})$ for the limit. This proves (1) simultaneously for all positive exponents of loss by using countably many tending to zero.

## 4. Restoring the initial holes and the real endpoints

Take the event of all the preceding almost sure conclusions for all sufficiently large integer $N$ and all the prescribed $v\le1$. Let $O_{N,v}\subset D$ be the open region with $1<t<2$, $2v<x<1-2v$, and $x+vt A$ missing even the **closed** arcs of all levels before $N$. Openness uses compactness of $A$. For each fixed $N$, as $v\to0$ its area tends to the length remaining before level $N$, by considering bases other than the finitely many endpoints. In particular this limit is at least $|F|$.

Condition on the initial levels. The tail is independent of them. For any continuous cutoff $0\le f\le1$ on $D$, the integral against $\mu_{N,v}$ has mean $\int_D f$ and variance at most $\int_{D^2}(H_N-1)$ by (5). Approximate the indicator of $O_{N,v}$ increasingly by continuous functions and use the second moment of total mass to obtain the same estimates for its mass. Fix $\delta>0$. The probability that $|O_{N,v}|\ge\delta$ yet $\mu_{N,v}(O_{N,v})=0$ is at most
$$
 \delta^{-2}\sup_{0<v\le1}\int_{D^2}(H_N-1)=o_N(1).
$$
On $|F|>2\delta$, for fixed $N$ the area condition holds eventually along the prescribed sequence. Thus the event that $|F|>2\delta$ and no choice of $N$ yields positive mass in this open region for infinitely many prescribed $v$ has probability zero, by applying Fatou to eventual failure for each $N$ and then letting $N$ tend to infinity.

On positive mass one can multiply the limit by a smooth nonnegative cutoff compactly supported in $O_{N,v}$, of positive integral, and normalize. This preserves (2), and preserves (1) by convolution with the rapidly decreasing Fourier transform of the cutoff. The resulting support lies in $\mathcal R_v$, as all real displacements are smaller than the endpoint margin. Taking countably many $\delta\downarrow0$ proves the theorem.

## 5. Assigned tests after the host is revealed

Fix a positive integer $k$. For every $v$ from the conclusion, one may select an infinite subsequence of the rows and positive frequency lower bounds on the selected rows, so that the following holds **for every subsequent assignment**. On each selected row $i$ impose at most $k$ additional tests
$$
 \lambda(x+vt a_i)\bmod1\notin J,
$$
with arbitrary real frequencies of magnitude at least their respective lower bounds and arbitrary closed arcs $J$ of length at most a fixed $\rho<\delta_{3k}/2$ from [Escape from thin periodic strips](PeriodicStrips.md). The subset of $\mathcal R_v$ passing all of these tests has Hausdorff dimension two. One may prescribe lower bounds tending to infinity on the original row list before taking the subsequence. For example, for any $c>0$ the sole frequency requirement may be $|\lambda v a_i|\ge c$.

Here is the adjustment to the proof in Sections 4–6 of that note. Use $\mu$ as reference probability in place of normalized area. Its support is compact. For the local averages, every measure $f\,d\mu$ with $f\in L^1(\mu)$ has Fourier transform tending to zero at infinity. This follows from (1) first for finite sums of characters, then by uniform approximation of continuous functions on a compact set by such sums and $L^1$ approximation. This is precisely the decay used when removing the nonconstant characters in the local averages. Accordingly, weak-* convergence against the reference measure and the normalization $f\phi(Z_l)/w$ work unchanged.

For the energy induction use bounded densities relative to $\mu$ on its support. Under a common density bound, weak convergence preserves each energy below dimension two, by truncation and (2). At each stage try candidate rows with indices tending to infinity, so the new group is treated as the single extra group of Section 6. As in that proof the admissibility property for the enlarged slope list excludes only finitely many candidates. If no candidate with index sufficiently large permitted the extension with some finite bound on the next energy, take a failing sequence with proposed bounds tending to infinity. The normalized densities from the local averages then approximate an earlier passing density while preserving the previous strict bounds and keeping the new energy bounded, a contradiction. The resulting weak limit with slightly enlarged forbidden arcs gives the assertion as in Section 4.

## 6. A parameter set of area zero

Take $A=\{0\}\cup\{2^{-i}:i\ge1\}$ and $k_n=\lfloor 2^n/n^2\rfloor$ starting at a sufficiently large level, with zero holes before that. The deterministic sum of lengths is less than one. Yet for every fixed $v>0$ the parameter set has area zero almost surely. For fixed $x,t$ the first order $n$ distinct displacements in a sufficiently small tail of $vt A$ have gaps greater than $2^{-n}$, for example take indices from a fixed large index up to $\lfloor n/2\rfloor$. Their circular phases thus force a single center at level $n$ to hit with probability at least $c n2^{-n}$ for all large $n$. The sum of these probabilities over the independent centers diverges. Fubini proves the area claim. This example also follows from the translation threshold for random hosts.

These statements concern the specified random model and prescribed sequences. The periodic tests in Section 5 are assigned separately by row. There is no conclusion about embeddings in every positive-measure host.


## 7. One deterministic host excluding prescribed rates of Fourier decay

There is a contrasting conclusion for deliberately placed holes. Let $A$ now be any infinite real set, without a gap assumption. Fix a function $\omega(R)\to0$ as $R\to\infty$ with nonnegative values and an error budget $\eta>0$. One compact host $K\subset[0,1]$ of length greater than $1-\eta$ can satisfy the following. The set
$$
 S_A(K)=\{s\in\mathbb R: \exists x,\ x+sA\subset K\}
$$
is null for **every** Borel probability $\sigma$ on $\mathbb R$ satisfying $|\widehat\sigma(\xi)|=O(\omega(|\xi|))$. This also holds for any prescribed countable family of pairs $(A,\omega)$ simultaneously. In particular the scale set can have Fourier dimension zero, by including all rates $(1+R)^{-1/j}$ for positive integers $j$.

It suffices to handle one pair with an arbitrarily small budget. If $A$ is unbounded then only $s=0$ can work, and the construction below still applies. For any $A$ the scale set is Borel since the closed joint condition can be projected from compact boxes and the projections united. Select distinct points $a_1,a_2,\ldots$ from $A$. Let $d_n\downarrow0$ be positive, below $1/4$, with $\sum_n d_n<\eta$. At level $n$ remove the points $y\in[0,1]$ with $\|\lambda_n y\|<d_n/2$ using a positive integer $\lambda_n$ to be chosen. These relatively open deletions cost at most the stated sum.

Take a grid of at most $8/d_n$ equally spaced points of the circle with mesh less than $d_n/4$. At each grid point $z$ use the translate $\psi_z$ of a fixed nonnegative trigonometric polynomial of integral one whose value is at most $1/2$ outside distance $d_n/4$ of its center. A sufficiently high Fejér kernel works for each $n$, since it is at most $1/(L\sin^2(\pi d_n/4))$ there at order $L$. Let $B_n$ be the sum of the absolute values of the nonconstant coefficients.

For every surviving $s$ the list $\lambda_n s a_i\bmod1$ misses an open arc of length $d_n$, since a common translate passes the level test. Hence for some grid point $z$,
$$
 \left|\frac1{M_n}\sum_{i=1}^{M_n}\psi_z(\lambda_n s a_i)-1\right|\ge1/2 .
$$
Choose $M_n$ so $B_n^2/M_n\le d_n^2$. Then choose $\lambda_n$ large enough that $B_n^2\omega(R)\le d_n^2$ for every $R\ge\lambda_n\min_{i\ne j\le M_n}|a_i-a_j|$, making this lower bound on $R$ tend to infinity as well. Here $M_n\ge2$.

For every nonzero integer harmonic the $L^2(\sigma)$ norm squared of its empirical average is bounded by $1/M_n$ plus the maximum absolute Fourier coefficient at the nonzero pair differences times the harmonic and $\lambda_n$. The triangle inequality applied to the polynomial expansion gives squared norm $O_\sigma(d_n^2)$ for the centered average displayed above. Chebyshev and the grid bound give $\sigma(S_A(K))=O_\sigma(d_n)$ at each sufficiently late level. Letting $n\to\infty$ proves the result. A summable allocation of budgets proves the countable statement. $\square$

This argument excludes any family of decay rates dominated, up to multiplicative constants, by the countably many prescribed ones. It does not exclude all measures with Fourier transform tending to zero at an unspecified rate.



## 8. Ordinary scales and logarithmic scales can have opposite Fourier behavior

[Iosevich, Kulkarni, Mora Cuéllar, Rojas Aravena and Yavicoli](https://arxiv.org/abs/2609.04456) prove that a pattern supporting a Rajchman probability, one whose Fourier transform tends to zero at infinity, is avoidable by a periodic host of arbitrarily high density. Their hypothesis is on a measure **on the pattern** and needs no rate of decay. Section 7 uses related large-dilation equidistribution and periodic holes with the measure **on the scales**. It uses a rate to choose frequencies for the host, and applies even to countable patterns, which cannot themselves support a Rajchman probability. Indeed averaging the Fourier transform after modulating by a putative atom recovers its mass.

Write
$$
 A_*=\{0\}\cup\{2^{-j}:j\ge0\}.
$$

**Theorem.** Fix any countable family of infinite subsets $A$ of $A_*$ and any countable list of decay envelopes as in Section 7. For each $\eta>0$ there are compact $K\subset[0,1]$ of length greater than $1-\eta$, a compact set $X$ of positive length, a compact $T\subset[1/8,1/4]$ and a probability $\sigma$ on $T$ satisfying all of the following.

* Every $S_A(K)$ is null for every probability satisfying any one of the prescribed decay envelopes up to constant factors. One may in particular require that every $S_A(K)$ have Fourier dimension zero.
* The simultaneous inclusion
$$
                     X+T A_*\subset K
$$
holds, with all three variables independent.
* $T$ has Hausdorff dimension one, $\sigma$ is Rajchman, and
$$
 \left|\int e^{2\pi i\xi\log t}\,d\sigma(t)\right|
     \le C_\epsilon(1+|\xi|)^{-1/2+\epsilon}\qquad(\epsilon>0).
 \tag{8}
$$

Thus the logarithmic scale set can have full Fourier dimension one while the original scale set has Fourier dimension zero. In fact (10) below gives sharp decay up to arbitrarily small exponent losses for all changes of coordinate with nonzero second derivative, even after arbitrary linear modulation.

### A host and a sequence of binary alphabets

At stage $n\ge1$ use a width $2^{-h_n}$ with $h_n=h_0+n$ and $h_0$ sufficiently large. Assign every pair of a pattern and a rate to infinitely many stages, including the rates $(1+R)^{-1/j}$ for positive integers $j$ and the pattern $A_*$. Use Section 7 at the assigned stages with $\lambda_n=2^{L_n}$ arbitrarily large, removing the open arc $\|\lambda_n y\|<2^{-h_n-1}$ from $[0,1]$ in the indicated phase. Let $K$ be the remainder. Put $L_0=3$, and choose $L_n-L_{n-1}>10h_n$ divisible by $m_n=\lfloor\sqrt{h_n}\rfloor$. Section 7 gives the first conclusion, and choosing $h_0$ large gives the length bound.

For each integer $m$ sufficiently large put $N=2^m$, $J=m^4$ and $B=\lfloor 2^{m-\sqrt m}/J\rfloor$. There is a set $D_m\subset\{0,\ldots,N-1\}$ formed by $J$ disjoint cyclic intervals of length $B$, such that the uniform probability on $D_m$ has characteristic function differing by $o(1)$ from that of the full alphabet, **uniformly on all real frequencies**. In particular
$$
               \log_2|D_m|=m-\sqrt m+O(1).
$$
Indeed take the starts independently and uniformly in the cyclic group. The probability of any intersection is $O(J^2 B/N)=o(1)$. Each random interval characteristic function has expectation equal to the full alphabet characteristic function since each translated index is uniform. On a mesh of spacing $2^{-2m}$ on the frequency circle, Hoeffding's inequality applied to the real and imaginary parts gives error at most $1/m$ for the average simultaneously except with probability at most $4\cdot 2^{2m}\exp(-cJ/m^2)$. Use the $O(2^m)$ Lipschitz bound between mesh points and take a realization with both disjointness and approximation.

Begin the binary expansion of $t$ with $001$. In each range $(L_{n-1},L_n]$ split the positions into blocks of length $m_n$. Independently choose each word uniformly from $D_{m_n}$ written with leading zeros. Let $T$ be the compact image of the allowed sequences under binary summation and $\sigma$ the resulting law. A prefix of length $r$ has probability at most $2^{-r+o(r)}$, since the entropy loss per digit tends to zero on complete blocks and an interrupted final block costs at most its length, which is $o(r)$ by $L_n-L_{n-1}>10h_n$. Hence $T$ has Hausdorff dimension one. The probability has no atoms, so double expansions do not affect mass calculations.

### Common base points

Put $h=h_n$. Consider all $\{2^{L_n-j}t\}$, $t\in T$, $j\ge0$, where braces mean reduction modulo one. These residues can be covered by at most
$$
                   C h^2\,2^{h-c h^{3/4}}
                   \tag{9}
$$
closed circular intervals of length $2^{-h}$. Indeed read $h$ consecutive digits starting at position $L_n-j+1$, extending the digit string to the left with zeros. The corresponding closed binary interval always contains the residue, allowing either endpoint.

For a window within a single range the possible words depend only on the range and the starting position modulo its block length. For windows crossing a boundary the boundary and its offset in the window suffice. Include windows meeting the fixed initial digits and the all-zero case. There are $O(h^2)$ descriptions in all since only the first $n+1$ ranges can be reached. A given window uses parts or all of blocks of total length at most $h+2\sqrt{h+1}$. Each such block has at most $2^{m(1-c_0 h^{-1/4})}$ choices for its length $m\le\sqrt{h+1}$, by the alphabet size bound and a large choice of $h_0$. The fixed digits offer no additional choices. This proves (9).

In $[0,1/2]$ remove every $x$ for which $x+ta$ fails the $n$th test for at least one $t\in T$ and $a\in A_*$. The deletion is relatively open. Its length is bounded by $C' h^2 2^{-c h^{3/4}}$ by (9), since adding an arc of length $2^{-h}$ at most doubles each covering length and the frequency is integer. Include the zero shift as well. The series of these bounds is arbitrarily small for large $h_0$. The compact remainder $X$ has positive length and gives the required simultaneous inclusion since $x+ta\in[0,1]$.

### Fourier decay in the original coordinate

For real $|\xi|\to\infty$ put $q=\lfloor\log_2|\xi|\rfloor$. Keep the block containing position $q$ and its immediate predecessor and successor. Write $(a,b]$ for their union. Independence bounds $|\widehat\sigma(\xi)|$ by the modulus of the characteristic function from these three blocks alone. Replacing their laws by fair bits changes this by $o(1)$ by the uniform estimates on the three alphabet characteristic functions, evaluated at the corresponding rescaled frequencies. For the fair law the modulus is at most
$$
 \frac{1}{2^{b-a}|\sin(\pi \xi 2^{-b})|}
 \le C 2^a/|\xi|
 \longrightarrow0 ,
$$
by the finite geometric series, since $b-q$ and $q-a$ both tend to infinity. This proves qualitative decay.

### Fourier decay after a change of coordinate

We prove more generally, writing $e(v)=\exp(2\pi i v)$, that for every $C^2$ function $\phi$ on $[1/8,1/4]$ with $|\phi''|$ bounded away from zero,
$$
   \sup_{\alpha\in\mathbb R}\left|\int e(\xi\phi(t)+\alpha t)\,d\sigma(t)\right|
        \le C_{\epsilon,\phi}(1+|\xi|)^{-1/2+\epsilon}. \tag{10}
$$
Constants are uniform with fixed upper and positive lower bounds for $|\phi''|$. This gives (8) by taking $\phi(t)=\log t$. Compare the use of Fourier $\ell^p$ estimates for nonlinear images in [Banaji and Yu](https://arxiv.org/abs/2503.07508). Here the varying binary alphabets make the following direct discrete estimate available.

For a block of length $m$, let $N=2^m$ and $Y$ be its integer word. Then
$$
  \sup_{\theta\in\mathbb R}
     \sum_{k=0}^{N-1}\left|\mathbb E e\left((k+\theta)Y/N\right)\right|
          \le C m^5\,2^{\sqrt m}. \tag{11}
$$
Indeed a single ordinary interval of integers gives an unnormalized geometric sum bounded by $\min(N,1/(2\|(k+\theta)/N\|))$ with the first entry used at integral frequency. Summing this bound over $k$ gives $O(N\log N)$ uniformly in $\theta$ by harmonic summation. Split the $J$ cyclic intervals into at most $2J$ ordinary intervals and divide by $|D_m|$.

For independent words with ambient alphabet sizes $N_1,N_2$, concatenation gives the word $Y=Y_1N_2+Y_2$. The left side of (11) for $Y$ is bounded by the product of those for $Y_1,Y_2$ with the corresponding sizes. To see it write $k=i+N_1 j$ with $0\le i<N_1$ and $0\le j<N_2$. The first factor depends only on $i$, and the second factor is evaluated at $(j+(i+\theta)/N_1)/N_2$, so sum over $j$ first. Thus if $r$ ends a block, $L=2^r$ and $q$ denotes the prefix integer through this block, then
$$
         \sum_{k=0}^{L-1}|\mathbb E e(kq/L)|\le L^{o(1)}. \tag{12}
$$
The fixed initial digits cost only a factor eight. Indeed the logarithm of each remaining block bound is $o(m)$ as the block lengths tend to infinity.

For $R=|\xi|$ large choose the first block end $r\ge2\log_2 R$, so that $R^2\le L=R^{2+o(1)}$ by the relative block length estimate. Condition on the tail $z\in[0,1]$ in $t=(q+z)/L$, which leaves the prefix law unchanged. By Fourier inversion of its probabilities on $\mathbb Z/L\mathbb Z$ and (12), it suffices to bound uniformly for all $\beta\in\mathbb R$ the sums
$$
       L^{-1}\sum_{L/8\le j<L/4}
                 e\left(\xi\phi((j+z)/L)+\beta j\right).
$$
Here the extra term $\alpha z/L$ is a constant, and all possible prefix integers lie in the displayed range.

Write $F(j)$ for the phase. The consecutive differences $\Delta_j=F(j+1)-F(j)$ are monotone with spacing between $c R/L^2$ and $C R/L^2$ by integrating the second derivative twice. They have total range $O(R/L)$, so at most $O(1+L/\sqrt R)$ lie within $\sqrt R/L$ of an integer. Their summands cost that number, and we can also omit the final summand. The rest form at most two intervals on which $\|( \Delta_j )\|\ge\sqrt R/L$ and the differences stay in a fixed open unit interval between consecutive integers, splitting at an integer crossing if needed. On either interval write
$$
  e(F(j))=\frac{e(F(j))-e(F(j+1))}{1-e(\Delta_j)}
$$
and sum by parts. The reciprocal has constant real part and monotone imaginary part of magnitude at most $C L/\sqrt R$, giving the same bound for the unnormalized sum. After division by $L$ we obtain $O(R^{-1/2})$ uniformly in $z,\beta$. Applying (12) gives (10). $\square$

For comparison with joint cancellation in [the logarithmic dilation test](LogRajchman.md), take the product of normalized length on $X$ and $\sigma$ on $T$. It has simultaneous decay for the phases
$$
 u(x+\phi(\log t))+v\log t
$$
as $|u|+|v|\to\infty$, uniformly for $\phi$ in each compact family of continuous functions on the relevant log interval. For large $|u|$ use the base factor and Riemann–Lebesgue. For bounded $u$ the test multipliers on the log coordinate form a compact family in uniform norm, so approximate by a finite collection of trigonometric sums and use (8). This example shows that ordinary rate exclusion, even for any countable prescribed list, cannot by itself contradict such joint cancellation.
