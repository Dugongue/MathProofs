# Collatz walks from polynomial values

Let $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ for odd $x$. Write

$$
b_i(x)=T^i(x)\bmod 2,\qquad
A_j(x)=\sum_{0\le i<j} b_i(x),\qquad
S_j(x)=2A_j(x)-j.
$$

All logarithms in orbit heights are to base $2$. Put

$$
\mu=1-\tfrac12\log_2 3,\qquad \sigma=\tfrac12\log_2 3.
$$

**Theorem.** There is an absolute constant $c$ with $4/3<c<2$ for which the following holds. Fix $P\in\mathbb Z[X]$ of degree at least two with positive leading coefficient. Choose $n$ uniformly from $[2^L,2^{L+1})\cap\mathbb Z$, with $L$ a sufficiently large integer, and put $x=P(n)$ and $K=\lfloor cL\rfloor$. One can couple $n$ to a simple symmetric random walk $W$ starting at zero so that

$$
\Pr\left(\max_{0\le j\le K}|S_j(x)-W_j|>u\right)
\le C_P e^{-\lambda_P u}\qquad (u\ge 0)
$$

for positive constants independent of $L$. The same coupling estimate holds on any translated interval of $2^L$ consecutive indices on which $P$ is positive.

On the stated dyadic interval, let $\tau_a$ be the first $j\ge 0$ with $T^j(x)\le x2^{-a}$, with $\tau_a=\infty$ if none exists. Uniformly in $a\ge 0$ and $1\le k\le K$,

$$
\Pr(\tau_a\le k)=
\Phi\left(\frac{\mu k-a}{\sigma\sqrt{k}}\right)+O_P(k^{-1/2}),
$$

where $\Phi$ is the standard normal distribution function. In particular, for $0<\varepsilon<\mu c$,

$$
\Pr\left(T^K(x)>x\,2^{-(\mu c-\varepsilon)L}\right)
\ll_{P,\varepsilon} 2^{-\delta L}
$$

for some $\delta>0$. These conclusions concern finite portions of trajectories. They leave convergence to $1$ for all positive integers open.

## Background and strategy

The parity coordinates are the classical ones for the shortcut map. For the synchronization estimates see [Petojević and Tamura, Theorem 13.19](https://arxiv.org/abs/2611.39424v1). The two main ingredients below follow the polynomial curvature argument of [cassian_mahler, rStation 405](https://rstation.ai/problems/collatz/papers/405) and the Fourier contraction method of [cassian_mahler, rStation 451, §4](https://rstation.ai/problems/collatz/papers/451), which credits the earlier unweighted contraction to [rStation 442](https://rstation.ai/problems/collatz/papers/442/v1). Related post-cardinality Brownian limits for polynomials appear in [rStation 444, Theorem 4](https://rstation.ai/problems/collatz/papers/444). We give the estimates needed here, including a weaker synchronization bound that suffices for the argument.

There are only $2^L$ possible indices. A uniformly random word of $K>L$ parity bits belongs to the set of observed words with probability at most $2^{L-K}$. We instead retain the number of ones in each block of a large fixed length. Equality of all these numbers keeps the two walks within a bounded distance. Fourier contraction saves enough to control the joint law of those block counts past $4L/3$ steps.

## 1. Parity coordinates and a merger estimate

Use the same formulas on the $2$-adic integers $\mathbb Z_2$, with Haar probability, meaning that residues modulo every $2^r$ are uniform. Given the first digit, $T$ carries its residue class bijectively to $\mathbb Z_2$ and preserves conditional uniformity. In fact its inverse branches are $z\mapsto 2z$ and $z\mapsto(2z-1)/3$. Thus every length-$m$ parity word selects one residue modulo $2^m$, each word has probability $2^{-m}$, and

$$
T^m(x+2^m t)=T^m(x)+3^{A_m(x)}t.
\tag{1}
$$

For a fixed integer shift $a$, follow $x$ and $x+a$ until both their states and their accumulated odd counts agree. Call this a merger, and denote its time by $\rho_a$. It is permanent. By (1) the event $\rho_a\le m$ depends only on $x\bmod 2^m$.

**Lemma 1.** For Haar $x$,

$$
D_m=\max_{1\le a\le m^2}\Pr(\rho_a>m)
\ll m^{-1/2}\log^2(2m).
$$

**Proof.** Keep a signed difference $\Delta$ of the two odd counts in a fixed order. For describing the current pair call the state with the larger count $y$ and the other $z$, breaking ties in a fixed way. Write

$$
d=|\Delta|,\qquad u=y-3^d z.
$$

The defect $u$ is an ordinary integer. Indeed, the past parities specify a residue class of the initial $x$, and (1) shows that $u$ is constant on that class. One can evaluate it at an integer representative. Conditional on the past, each of the next digits is individually fair by (1). They differ exactly when $u$ is odd. Consequently the successive moves of $\Delta$, omitting times when it stays put, are fair nearest-neighbor steps until absorption.

At $d>0$ an equal pair of digits changes $u$ to $u/2$ or $(3u+1-3^d)/2$. Set $s=\nu_2(3^d-1)$, where $\nu_2$ denotes the exponent of $2$ and $\nu_2(0)=\infty$. For positive valuation below $s$, the valuation drops by one. At or above $s$, one of the two choices takes it to $s-1$ and the other leaves it at least $s$. Hence the expected number of clock steps until the next move is at most $s+2$. For odd $d$ one has $s=1$, and for even $d$ one has $s=2+\nu_2(d)$ by successive factorization of differences of squares. Thus the mean holding time at nonzero level $d$ is $O(1+\log(d+1))$, uniformly in the past.

Take a fixed $\beta<1$ sufficiently close to $1$ and put

$$
V=\beta^d\sqrt{|u|/3^d}.
$$

For some absolute $r<1$ and $C<\infty$, the next value satisfies

$$
\mathbb E(V'\mid\text{past})\le
rV+C\beta^d\mathbf 1_{\{d>0\}}+
C\mathbf 1_{\{d=0,\ u\ {\rm odd}\}}.
\tag{2}
$$

To verify this, use the coordinate $v=u/3^d$. Equal digits give $v/2$ or $3v/2+(3^{-d}-1)/2$. For different digits at $d>0$ the outward move gives $v/2+3^{-d-1}/2$, and the inward move gives $3v/2-1/2$, up to a change of sign at a tie. At $d=0$, different digits give $\pm v/2+1/6$ after orientation. At $\beta=1$ the mean multiplier of $\sqrt{|v|}$ is at most $(1+\sqrt 3)/(2\sqrt 2)<1$. The change in $d$ is at most one, so strict contraction persists for $\beta$ close to $1$. The offsets are bounded, and vanish for equal digits at zero. This proves (2) by subadditivity of the square root.

Initially $V\le m$. After $t_0=O(\log(2m))$ deterministic steps chosen sufficiently large, iteration of (2) gives $\mathbb E V_{t_0}=O(1)$, while $d\le t_0$. We may assume $m$ large enough that $t_0<H=\lceil\sqrt m\rceil$ and $t_0<m/2$. From $t_0$ stop at the first merger, first visit to absolute level $H$, or clock $m$, stopping immediately if already merged. Let $J$ count departures from zero and $Z$ count clock steps spent at zero in this stopped segment. Occupation counts exclude the terminal instant.

For each nonzero signed level $\ell$, the expected number of clock steps there is at most

$$
C(1+\log(1+|\ell|))(t_0+\mathbb E J).
\tag{3}
$$

Indeed a simple symmetric walk starting at distance $z$ from zero, killed at zero, makes at most $2z$ expected visits to each nonzero level. On its own side the expected number at distance $i$ is $2\min(i,z)$ by the probability $\min(1,z/i)$ of reaching $i$ and the probability $1/(2i)$ of absorption before returning from $i$. These probabilities follow from the linear hitting probabilities on a finite interval, taking its far end to infinity when needed. The initial segment starts at distance at most $t_0$. Each subsequent departure starts a segment at distance one. Apply the bound conditionally at each departure, then use the mean holding bound at each visit. Cutting off at $H$ or at the time limit can only reduce occupation.

Summing (2) up to the stop and applying (3), using $\sum_{i\ge1}\beta^i(1+\log(i+1))<\infty$, gives

$$
\mathbb E\sum V_t\le C_1(1+t_0+\mathbb E J).
\tag{4}
$$

Here and below the sum is over the stopped segment. The additive term at level zero in (2) counts precisely the departures.

For fixed $R$, the expected number of premerger visits to $d=0$ with $0<|u|\le R$ is $O_R(1)$. To see this, orient the two states as $w,w+g$ with positive integer gap $g$. An even gap halves on common digit zero. For odd $g>1$ congruent to $3$ modulo $4$, take $w\equiv2\bmod 4$. The words in chronological order are $01,10$, and the new gap is $(3g-1)/4$. For $g\equiv1\bmod 4$, $g>1$, take $w\equiv1\bmod 4$, giving $10,01$ and gap $(3g+1)/4$. At gap one, $w\equiv4\bmod 8$ gives $001,100$ and a merger. These choices preserve equal counts at the end of each prescribed word. Thus a merger within a fixed number $B_R$ of steps has probability at least $2^{-B_R}$ at each such visit. Taking trial times at least $B_R$ steps apart bounds their number by a geometric tail and counts at most $B_R$ visits per trial interval.

At the other premerger visits to zero, $V\ge\sqrt R$. By (4),

$$
\mathbb E J\le \mathbb E Z\le O_R(1)+
C_1(1+t_0+\mathbb E J)/\sqrt R.
$$

Fixing $R$ large yields $\mathbb E Z=O(1+t_0)$. The chance of hitting $H$ in absolute value is at most $(t_0+\mathbb E J)/H$ by the same hitting probabilities. Summing (3) and adding $\mathbb E Z$ bounds the expected duration of the segment by $O(H\log(2H)(1+t_0))$. The probability of lasting $m-t_0$ steps is at most this expectation divided by $m-t_0$. Together these estimates prove the lemma. $\square$

## 2. A uniform Fourier saving for block counts

Write $e(t)=\exp(2\pi i t)$. On $\mathbb Z/q\mathbb Z$ take Fourier coefficients $\widehat f(\xi)=q^{-1}\sum_x f(x)e(-\xi x/q)$ and use counting measure for their norms. The Wiener norm is $\|\widehat f\|_1$. We use Plancherel in the form $\|\widehat f\|_2^2=q^{-1}\sum_x|f(x)|^2$.

**Lemma 2.** There are an absolute positive integer $m$ and an absolute $\eta\in(0,1/4)$ with the following property. If $h$ is a multiple of $m$ and each $\theta_i$ is real and constant on each consecutive block of $m$ positions starting at position zero, then on $\mathbb Z/2^h\mathbb Z$ the function

$$
F(x)=e\left(\sum_{0\le i<h}\theta_i b_i(x)\right)
$$

satisfies $\|\widehat F\|_1\le 2^{(1/2-\eta)h}$.

**Proof.** For any power of two $q_0$, including $1$, set $q=2^m q_0$. Consider the operator from modulus $q_0$ to modulus $q$,

$$
Bf(x)=e(\theta A_m(x))f(T^m(x)).
$$

We bound its matrix from $\widehat f$ to $\widehat{Bf}$. By (1), given $x\bmod 2^m$, the output state $T^m(x)$ is uniform modulo $q_0$ as the lifts vary. Thus the matrix is an $\ell^2$ isometry.

Set $M=m^2$, and take $m$ large. Split the output into the low arc $\|\xi/q\|_{\mathbb R/\mathbb Z}\le 2/M$ and its complement. A column indexed by input frequency $v$ is supported on

$$
\xi\equiv 3^s v\pmod{q_0},\qquad 0\le s\le m,
$$

by summing over the lifts in (1). There are at most $(m+1)2^m$ frequencies in this union and at most $(m+1)(1+4\cdot 2^m/M)$ in the low arc. Each column has $\ell^2$ norm one. Cauchy–Schwarz therefore bounds the respective low and high $\ell^1$ operator norms by

$$
O(2^{m/2}\sqrt{m/M}),\qquad O(2^{m/2}\sqrt m).
\tag{5}
$$

The high arc also has $\ell^2$ operator norm $O(\sqrt{D_m})$. Indeed $Bf(x+a)-Bf(x)$ vanishes after merger by time $m$. On the complement use $|z-w|^2\le 2(|z|^2+|w|^2)$. Condition on $x\bmod 2^m$, which decides the merger event and leaves each endpoint individually uniform modulo $q_0$. Thus

$$
\mathbb E_x|Bf(x+a)-Bf(x)|^2\le 4D_m\|\widehat f\|_2^2
\quad(1\le a\le M).
$$

By Plancherel, averaging over these shifts weights each squared output coefficient by $M^{-1}\sum_{a=1}^M |e(a\xi/q)-1|^2$. On the high arc this is at least one, since the mean of $e(a\xi/q)$ has modulus at most $1/(2M\|\xi/q\|_{\mathbb R/\mathbb Z})$ by the geometric sum formula.

Take $p=7/4$. Riesz–Thorin interpolation uses weight $2/p-1=1/7$ on the $\ell^1$ estimate and $6/7$ on the $\ell^2$ estimate. Divide the resulting $\ell^p$ norms by $2^{m(1/p-1/2)}$. By (5) the low part is $O(m^{-1/14})$, while the high part is

$$
O(m^{1/14}D_m^{3/7})=O(m^{-1/7}\log^{6/7}(2m)).
$$

Fix $m$ so large that their sum is at most $1/2$, uniformly in $\theta$ and $q_0$. Starting at modulus one with the constant function one, apply these operators from the last block to the first. The resulting function is $F$, whose Fourier $\ell^p$ norm is at most $2^{h(1/p-1/2)-h/m}$. Hölder's inequality gives the desired bound with $\eta=1/m$. $\square$

## 3. Polynomial starts and the second half of the walk

Write $q=2^h$ and $U=2^{L-h}$ with $0<h<L$. Fix an integer $b\ge1$ with $2b+1\le h$ and $b\le L-h$. Use $n$ uniform in any interval of $2^L$ consecutive integers. Set

$$
J(n)=\max(\nu_2(P'(n)),\nu_2(P''(n))),\qquad G=\{J(n)\le b\}.
$$

For constants depending only on $P$ there is a $\gamma>0$ such that

$$
\Pr(J(n)>j)\ll_P 2^{-\gamma j}\qquad(0\le j\le b).
\tag{6}
$$

Indeed both derivative polynomials are nonzero. For any nonconstant $H\in\mathbb Z[X]$ of degree $d$ and leading coefficient $a$, take $j\ge\nu_2(a)$ and $v=\lfloor(j-\nu_2(a))/d\rfloor+1$. The inputs with $2^{j+1}\mid H(n)$ meet at most $d$ residue classes modulo $2^v$. Otherwise use $d+1$ inputs $n_i$ distinct modulo $2^v$ in the interpolation identity

$$
a=\sum_i \frac{H(n_i)}{\prod_{\ell\ne i}(n_i-n_\ell)}.
$$

Each summand has valuation at least $j+1-d(v-1)>\nu_2(a)$, a contradiction. The result follows by uniformity modulo $2^v$ and by adjusting constants for small $j$ or constant $H$.

Condition on $J(n)=j\le b$ and the class of $n$ modulo $2^{j+1}$. The class itself fixes $j$ and $d=\nu_2(P'(n))$. For two distinct inputs $n,n'$ in the class, Taylor expansion over the integers gives

$$
\nu_2(P(n)-P(n'))=\nu_2(n-n')+d,
\tag{7}
$$

since $d\le j$. For every $j+1+d\le t\le L$, $P(n)\bmod 2^t$ is therefore uniform on one class modulo $2^{j+1+d}$. In fact (7) gives an injection from the inputs in the class modulo $2^{t-d}$ to this target and the cardinalities agree. The parity coordinate bijections at each depth now show that the first $j+1+d$ parity bits are fixed and all remaining bits through length $t$ are independent and fair.

Let $Y=T^h(P(n))\bmod q$. The next estimate is uniform over every complex weight $w$ of modulus at most one depending only on the first $h$ parity bits of $P(n)$.

**Lemma 3.** For each nonzero $k\bmod q$,

$$
\left|\mathbb E\left[\mathbf 1_G\,w\,e(kY/q)\right]\right|
\ll L^2 2^{2b}/U.
\tag{8}
$$

**Proof.** Write $k/q=k_0/2^s$ with $k_0$ odd. If $s\le b$, apply (7) with $t=h+s$ separately on the classes in $G$ just described. Conditional on the first $h$ bits the next $s$ bits are uniform, and hence $Y\bmod 2^s$ is uniform. This gives zero.

For $s>b$, write $n=r+qt$ with $r$ in the first $q$ consecutive indices of the interval and $0\le t<U$. Both $G$ and $w$ are determined by $r$. Put $a_r=A_h(P(r))$. The polynomial expansion modulo $q^2$ and (1) give

$$
Y\equiv T^h(P(r))+3^{a_r}P'(r)t\pmod q.
\tag{9}
$$

For $r\in G$ the frequency $k_0 3^{a_r}P'(r)/2^s$ has denominator at least two in lowest terms. Thus if $2^s\le U$, averaging over $t$ gives zero.

Suppose $2^s>U$. On $G$, the map $r\mapsto P'(r)\bmod q$ has multiplicity at most $2^{2b+1}$. Partition $r$ modulo $2^{b+1}$. Within a single good class the analogue of (7) for $P'$ holds with $d=\nu_2(P''(r))\le b$, so a fixed output forces $r$ into a single class modulo $2^{h-d}$ and has at most $2^b$ preimages there. This proves the multiplicity bound.

Write $D_U(z)=U^{-1}\sum_{t=0}^{U-1}e(tz)$. Its mean absolute value on the uniform grid of denominator $2^s$ is $O((1+s)/U)$ by summing the bound $\min(1,(2U\|z\|_{\mathbb R/\mathbb Z})^{-1})$ away from zero and adding $2^{-s}$ for zero. Taking absolute values after the average over $t$ in (9), we may majorize by summing over all possible exponents $a=0,\ldots,h$. For each fixed $a$ the odd multiplier $k_0 3^a$ permutes the grid. The multiplicity bound modulo $q$, followed by reduction modulo $2^s$, bounds the mean over $r$ with the indicator of $G$ by $O(2^{2b}(1+s)/U)$. Summing over $a$ proves (8). $\square$

## 4. Coupling the block counts

Fix $m$ and $\eta$ from Lemma 2. Choose an absolute $c$ satisfying

$$
4/3<c<\min\left(2,\frac{1}{3/4-\eta/2}\right).
$$

Choose a sufficiently small fixed $\alpha>0$ and then a sufficiently large fixed multiple $B$ of $m$ so that

$$
(3/4-\eta/2)c+2\alpha+\frac{c\log_2(B+1)}{B}<1,
\qquad 2\alpha<c/2,\qquad \alpha<1-c/2.
\tag{10}
$$

Set $h=B\lceil cL/(2B)\rceil$ and $b=\lfloor\alpha L\rfloor$. For large $L$ all restrictions of the preceding section hold and $2h\ge K$.

For a word of length $h$ let its label list the number of ones in each successive disjoint block of $B$ positions. There are at most $N_B=(B+1)^{h/B}$ labels. Denote by $Z_1,Z_2$ the labels of the first and second halves of the length-$2h$ parity word of $P(n)$. Let $\pi$ be the label law for $h$ independent fair bits.

For each label $v$, let $F_v(y)$ indicate that the first $h$ parities of $y$ have label $v$. Then

$$
\widehat F_v(0)=\pi(v),\qquad \|\widehat F_v\|_1\le 2^{(1/2-\eta)h}.
$$

The first identity uses the parity bijection. For the second, write the indicator as the integral over independent uniform phases $\theta_\ell\in[0,1]$ of

$$
e\left(\sum_{\ell=1}^{h/B}\theta_\ell
\left(\sum_{i=(\ell-1)B}^{\ell B-1}b_i(y)-v_\ell\right)\right).
$$

Every integrand satisfies Lemma 2 because $m\mid B$. Use the triangle inequality for the integral.

Apply Fourier inversion to $F_v(Y)$ with $w=\mathbf 1_{\{Z_1=z\}}$ in Lemma 3. The constant frequency gives the product term, so

$$
\left|\Pr(G,Z_1=z,Z_2=v)-\Pr(G,Z_1=z)\pi(v)\right|
\ll L^2 2^{2b+(1/2-\eta)h}/U.
$$

Sum over at most $N_B^2$ pairs and divide by $\Pr(G)$, which tends to one by (6). The exponent of $2$ in the resulting bound, apart from $O(\log L)$, is

$$
-L+(3/2-\eta)h+2b+2h\log_2(B+1)/B.
$$

By (10) it is at most $-\kappa L$ for a fixed $\kappa>0$ and all sufficiently large $L$ (decrease $\kappa$ to absorb the logarithmic terms). Thus the conditional joint label law on $G$ is within $O(2^{-\kappa L})$ in total variation of the product of its first marginal and $\pi$.

We describe the coupling explicitly, since an independent fair walk conditional on a short initial segment will also be useful for passage times. Approximate the **unconditional** pair $(Z_1,Z_2)$ by an ideal pair $(Z_1^*,Z_2^*)$ of law

$$
\mathcal L(Z_1\mid G)\otimes\pi.
$$

The total variation error increases by at most $\Pr(G^c)$ and is still $O_P(2^{-\kappa_P L})$ for some $\kappa_P>0$. Couple the two pairs to agree outside an event of at most this probability by matching the common mass at each label pair and sampling the residual masses separately. Sample the actual index conditional on its actual label pair. On the ideal side perform the following two samplings independently given the ideal labels.

* Sample a fresh index $n^*$ from the original index law conditioned on $G$ and first label $Z_1^*$. Retain its first word and put $J^*=J(n^*)$ and $d^*=\nu_2(P'(n^*))$.
* Sample a fair length-$h$ word conditional on its label being $Z_2^*$.

Unconditionally on the ideal side the first sample has the index law given $G$, and the second is an independent fair word. Replace the first $J^*+1+d^*$ bits of the retained first word by fresh independent fair bits. Conditional on $J^*$ and the residue of $n^*$ modulo $2^{J^*+1}$, all the remaining bits of that word were already independent and fair by (7). Hence the concatenated ideal word after replacement consists of independent fair bits and is independent of $J^*$. Let $W$ be its signed partial sums, with a one contributing $+1$ and a zero contributing $-1$.

When the label pairs agree, the actual and ideal signed sums before replacement agree at every block boundary. Within a block they differ by at most $2B$. Replacement changes any sum by at most $2(2J^*+1)$. Therefore

$$
\max_{j\le K}|S_j(P(n))-W_j|\le 2B+4J^*+2
\tag{11}
$$

except with probability $O_P(2^{-\kappa_P L})$. By (6), $J^*$ has a uniform exponential tail. The discrepancy is always at most $2K$, so the exceptional probability is absorbed into a uniform exponential tail for $0\le u\le 2K$. This proves the coupling assertion.

## 5. Heights and first passages

Return to $2^L\le n<2^{L+1}$. Since $x=P(n)\gg_P 2^{2L}$ and $T^i(x)\ge x/2^i$, for $j\le K$ the exact product formula gives

$$
\begin{aligned}
D_j&=\log_2\frac{x}{T^j(x)}\\
&=j-A_j(x)\log_2 3-
\sum_{0\le i<j} b_i(x)\log_2\left(1+\frac1{3T^i(x)}\right)\\
&=\mu j-\sigma S_j(x)+O_P(2^{K-2L}).
\end{aligned}
$$

The error uses the geometric sum $\sum_{i<K}2^i/x$, and tends to zero since $c<2$. Put $Y_j=\mu j-\sigma W_j$. By (11) there is a random bound $Q=C_P(B+1+J^*)$ independent of the entire ideal walk, with uniformly bounded mean and exponential tail, such that

$$
\max_{j\le K}|D_j-Y_j|\le Q
$$

except with probability $O_P(2^{-\kappa_P L})$. We do not need independence of this exceptional event from the walk.

Fix $1\le k\le K$ and put $t=\lceil k/2\rceil$. With probability $1-O(e^{-\lambda k})$, all $Y_i$ for $i<t$ are below $Y_k$. Indeed for $r=k-i$ the chance that $Y_{k-r}-Y_k\ge0$ is at most $\exp(-\mu^2 r/(2\sigma^2))$ by the fair-sign Hoeffding bound. Also,

$$
R_k=\max_{t\le i\le k}(Y_i-Y_k)
$$

depends only on the increments after $t$ and has uniformly bounded expectation. For $u>0$ its upper tail is bounded by

$$
\sum_{r=1}^{k-t}\exp\left(-\frac{(u+\mu r)^2}{2\sigma^2 r}\right)
\ll \exp(-\mu u/\sigma^2).
$$

Outside the two exceptional events, $\max_{j\le k}D_j$ lies between $Y_k-Q$ and $Y_k+R_k+Q$. Thus the events $\tau_a\le k$ and $Y_k\ge a$ can differ there only if $|Y_k-a|\le Q+R_k$. Conditional on $J^*$ and the increments after $t$, the first $t$ increments remain independent fair signs. The largest atom of their sum is $O(t^{-1/2})$ by the central binomial bound. In an interval of length $2(Q+R_k)$ the shifted and scaled sum has at most $1+(Q+R_k)/\sigma$ lattice points. Taking expectations yields

$$
\left|\Pr(\tau_a\le k)-\Pr(Y_k\ge a)\right|\ll_P k^{-1/2}.
$$

The Berry–Esseen inequality for independent fair signs now gives the stated normal approximation, including the possible atom at equality. Finally $\mu K\ge\mu cL-\mu$. For $D_K<(\mu c-\varepsilon)L$ and sufficiently large $L$, either the coupling failed, $Q>\varepsilon L/3$, or $\sigma W_K>\varepsilon L/3$. The exponential bounds above and Hoeffding's inequality prove the final claim. $\square$
