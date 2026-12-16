# Strict lonely times near a progression with unrestricted replacements

There are $n-1$ distinct positive integer speeds in $V$ and one stationary observer. Put

$$
P_g=\{g,2g,\ldots,(n-1)g\},\qquad
L(V)=\max_{t\in\mathbb R/\mathbb Z}\min_{v\in V}\|vt\| ,
$$

where $\|\cdot\|$ is distance to the nearest integer. For $\Delta\ge0$ let $D(V,\Delta)$ be the normalized Lebesgue measure of the times when every distance exceeds $(1+\Delta)/n$. Throughout, $g$ is a fixed positive integer.

**Theorem 1.** Write $r=|P_g\setminus V|$. For every $\epsilon>0$ there are $c,\alpha>0$ such that for all sufficiently large $n$,

$$
(\log n)^{2+\epsilon}\le r\le\alpha n
\quad\Longrightarrow\quad
D(V,c r/n)\ \ge\ c(r/n)^2. \tag{1}
$$

In the whole range $0\le r\le\alpha n$ we have $L(V)\ge1/n$. The inserted speeds can be arbitrarily large and need not be divisible by $g$. Even the constants can be taken uniform for $g/\varphi(g)$ bounded, where $\varphi$ is Euler's totient.

**Theorem 2.** There are $\beta>0$ and $N$ such that for $n\ge N$ the lonely runner bound $L(V)\ge1/n$ holds if all but at most $\beta n$ speeds belong to $\{g,2g,\ldots,2ng\}$. For $g=1$ this permits a positive proportion of unrestricted exceptions above $2n$. For any fixed $\epsilon>0$ one can choose $\beta,N,c>0$ so that throughout this range, writing $R=\min(|P_g\setminus V|,|P_{2g}\setminus V|)$,

$$
R\ge(\log n)^{2+\epsilon}\quad\Longrightarrow\quad
D(V,cR/n)\ge c(R/n)^2 .
$$

Theorem 2 uses the stability theorem of [Nacu, Theorem 1.2](https://hexagonmath.org/pdf/2612.01658v1). Nacu and [Peng](https://arxiv.org/abs/2612.20846) prove the conjecture under a maximum speed bound $(2+\eta)n$ for some absolute $\eta>0$ and large $n$. Here the exceptions have no size bound. The unrestricted conjecture remains open in this work.

The case of merely finding a time near $P_1$ has strong prior results. [Alvarez](https://delphi.science/r/palomar/PALOMAR-2026-12-13-000014) gives a classification for arbitrary insertions with $256r\le n$ and reports a wider range $29r\le n$ in a subsequent draft. See also [Zhang](https://arxiv.org/abs/2608.13599v3) for single replacements. Our objectives are a lower bound for the **measure** at an increased clearance and the treatment of general fixed dilations. We use short intervals at rational times and the idea of matching holes to multiples as in the replacement literature. The proof averages over units and moving offsets together. A final restriction on small prime divisors clears many matched multiples simultaneously.

## 1. Two counting estimates

Put $f(b)=b/\varphi(b)$, with $f(1)=1$. We use Mertens' product estimate $\prod_{p\le z}(1-1/p)^{-1}=O(\log(2z))$. In particular $f(b)\ll\log(2b)$. In any interval of length $Y$ in $[1,n]$,

$$
\sum_{b\ \mathrm{in\ the\ interval}} f(b)^2\ll Y+(\log(2n))^2 . \tag{2}
$$

Indeed expand $f(b)^2=\sum_{e\mid b}c(e)$ over squarefree $e$ with multiplicative coefficients $c(p)=(1-1/p)^{-2}-1$. The sum of $c(e)/e$ converges and $\sum_{e\le n}c(e)\le\prod_{p\le n}(1+c(p))$.

For each fixed $\eta>0$, if $b\le n^2$, every interval of length $Y\ge(\log n)^{2+\eta}$ has at least

$$
c_\eta Y/f(b) \tag{3}
$$

integers coprime to $b$ for large $n$. Here and below positive constants in estimates need not be the same at each occurrence. To verify (3), choose fixed $a>1$, $s>2$ with $as<2+\eta$, set $z=(\log n)^a$ and use the [linear sieve, Theorem 2, lower bound (13)](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/) at level $z^s$. For each prime $p<z$ exclude residue zero if $p\mid b$, and an independent uniform random residue otherwise. For each realization the sieve density is $1/p$ and every squarefree remainder is $O(1)$ by the Chinese remainder theorem. Since the lower sieve function at $s$ is positive, the sifted count is at least a constant times $Y\prod_{p<z}(1-1/p)$, absorbing the $O(z^s)$ error. Averaging and dividing by the survival probability for the random exclusions gives a lower bound $\gg_\eta Y/f(b)$ before the large primes. Primes $p\ge z$ dividing $b$ remove at most $O((\log n)(Y/z+1))$ integers, which is negligible since $f(b)\ll\log\log n$ for $b\le n^2$. The latter estimate follows by splitting the product at $(\log n)^2$, with $O(\log n)$ prime divisors above this cutoff.

## 2. A random offset at a missing speed

A hole is a $d\in[1,n-1]$ with $gd\notin V$. Write $D=n-d$ for its deficit. Take $a$ uniformly among units modulo $gd$, and independently take $z$ uniformly in $[b,2b]$ or $[b,(1+\xi)b]$ for $0<\xi\le1$ fixed, with $0<z<1$. Our time is

$$
t=\frac{a+z/n}{gd}.
$$

For $gd=1$ take $a=0$. We will use a threshold $(1+\Delta)/n$ with $0\le\Delta\le1/100$. A speed blocks if its distance is at most this threshold.

**Offset estimate.** A speed $v$ not divisible by $gd$ blocks with probability at most $C_\xi f(g)f(d)/n$, uniformly in $b$ and $v$. For $v=kgd$ the same bound holds provided $kb>1+\Delta$.

For the first assertion let $s=gd/\gcd(v,gd)\ge2$ and $x=v/(gd)$. The unshifted phase is a uniform unit fraction modulo $s$, since reduction of units onto a divisor is surjective with equal fibers. For $s\ge n/4$, fixing $z$ gives at most $1+3s/n$ blocking residues, enough since $f(s)\le f(g)f(d)$. Otherwise put $B=xb/n$. If $2B<1/(2s)$ there is no block. For $1/(4s)\le B<1$, at most $O(Bs+1)$ starting fractions can hit a blocking interval under the shift between $B$ and $2B$. For each such fraction the probability over the shift is $O_\xi(1/(Bn))$. This gives $O_\xi(f(s)/n)$. If $B\ge1$ the shift covers an interval of length $\xi B$, so the bound follows by counting whole and partial periods. For an integral $x=k$ with $kb>1+\Delta$ the shift misses the interval about zero, and can reach another only if $B\ge1/3$. The same period count applies.

For different holes all the sampling arcs are disjoint up to endpoints, even allowing all $0<z<1$. Indeed after multiplication by $g$ they start at reduced fractions of denominator $d$ and extend to the right by $1/(dn)$. Distinct denominators $d,d'<n$ give spacing at least $1/(dd')$. Within one denominator the arcs on the original circle are disjoint as well. Thus an event of probability $p$ in a given experiment gives a set of times of measure

$$
\frac{\xi b}{n f(gd)}p. \tag{4}
$$

For $d\ge2$ let $u$ be the unique integer in $[D,n)$ with $au\equiv-1\pmod d$. As $a$ varies, $u$ is uniform on the integers of this interval coprime to $d$. In particular it is the largest template index with residue $-1$. An index $w<n$ moves by $wz/n$ in units of $1/d$. For $z\le0.55$, all residues other than $0,-1$ remain at distance at least one in these units. The negative unit residue stays at distance at least $1-uz/n$ if this is positive. Thus nonzero residues are safe whenever

$$
uz<D-\Delta d. \tag{5}
$$

Throughout, when we use (5), we have $D>\Delta d$. At $d=1$ only the zero residue occurs.

## 3. Small numbers of edits

Suppose $r<(\log n)^{2+\epsilon}$ and $L(V)<1/n$. Take $\Delta=0$. No hole has $d\le n/3$. Indeed for $0.51\le z\le0.55$ all nonzero template residues are safe by $1-z>d/n$, and all multiples $kgd$ have $k\ge2$. For such template multiples $kz/n$ lies strictly between $1/n$ and $0.55$, giving safety for large $n$. Each of the $r$ extras costs $O(f(g) f(d)/n)$ in probability by the offset estimate, even at integral multiples since $2(0.51)>1$. Their sum is $o(1)$.

For $d>n/3$ take $D/n\le z\le 1.02D/n$. In this paragraph $z$ may exceed $0.55$ but is below $0.7$. Require $u\in[D,D+d/2]$, a condition of probability bounded below by (3). Then $uz\le (n-d/2)1.02D/n<D$. Nonzero residues are again safe, since the bound for residues other than $0,-1$ works for every $z<1$. All integral multiples with $k>n/D$ satisfy the offset estimate. If $k=n/D$ the only additional endpoint $z=D/n$ has measure zero. No retained template index can be an integral multiple with $k<n/D$ and $k\ge2$ since $kd<n$ and $kD<n$ would imply $kn<2n$. The template zero residues with $k\ge n/D$ are safe away from the endpoint because $kz/n<0.7$.

Consequently each hole has a partner $gkd$ among the extras with $2\le k<n/D$, since otherwise the total blocking probability of the extras is again $o(1)$. We have

$$
(k-1)n<kd<kn .
$$

Thus $k=\lceil kd/n\rceil$ and the partner determines its hole. There are exactly $r$ extras, so this gives a bijection and no speed is divisible by $gn$. The time $1/(gn)$ gives the required distance, a contradiction. The argument also covers the case of no edits.

## 4. Where the holes must lie if strict times are rare

We prove (1) by contradiction, with $f(g)$ bounded by a fixed constant. If the assertion fails we may choose a sequence with

$$
n\to\infty,\qquad (\log n)^{2+\epsilon}\le r=o(n),\qquad
\Delta=o(r/n),\qquad D(V,\Delta)=o((r/n)^2). \tag{6}
$$

Indeed take both the proposed constants in (1) tending to zero. All estimates below are along this sequence. Constants may depend on $\epsilon$ and the bound for $f(g)$.

For each hole use $0.51\le z\le0.55$. For $d\le n/3$ all retained template indices are safe as in Section 3. For $d>n/3$ with $D\ge r$, require $D\le u<D+\min(D/2,d/2)$. Condition (5) holds since $uz\le0.825D$ and $\Delta d=o(r)$. Zero residues are again safe since the multiplier is at least two. By (3) with $\eta=\epsilon/2$ the event on $u$ has probability $\gg D/n$. Consequently for **each** hole with $D\ge r$, the measure contributed to $D(V,\Delta)$ in (4) is at least

$$
c_1\frac{D}{n^2 f(d)}-C_1\frac{r}{n^2}.
$$

Indeed each extra costs $O(f(gd)/n)$ in probability by the proof of the offset estimate, also when it is an integral multiple. Applying (4) cancels this totient factor. Summing disjoint contributions and using the trivial estimate for $D<r$ gives

$$
\sum_{d\ \mathrm{hole}}\frac{D}{f(d)}\ll r^2 . \tag{7}
$$

For any fixed $L\ge2$, all but $O(rL^{-1/3})$ holes satisfy

$$
r/L\le D\le Lr,\qquad f(d)\le L . \tag{8}
$$

The lower cutoff costs at most $r/L$ holes. Among $D\le Lr$, (2) bounds the number with $f(d)>L$ by $O(r/L)$. In a dyadic range $Ur<D\le2Ur$ with $U\ge L$, the number with $f(d)>U^{2/3}$ is $O(r U^{-1/3})$ by (2), and the same bound for the others follows from (7). Summing the geometric series proves (8).

## 5. Most holes have small multipliers

Fix a sufficiently large integer $K$, independent of $n$, and put $L=K^{1/4}$. For a hole satisfying (8), take

$$
1.2/K\le z\le 2/K,\qquad D\le u<KD/3 .
$$

The upper limit for $u$ is below $n$ for all large $n$. The event has probability $\gg KD/n$ by (3), with constant independent of $K$ once $n$ is sufficiently large depending on $K$. It makes every retained template speed safe by (5) and $d>n/2$. If the hole has no partner $gkd$ with $2\le k\le K$, every extra costs $O(f(gd)/n)$ by the offset estimate, with absolute implied constant. By (4) this hole contributes measure at least

$$
c_2\frac{D}{n^2 f(d)}-C_2\frac{r}{Kn^2}
\ \ge\ \frac{c_2 r}{2L^2 n^2}
$$

for sufficiently large $K$. By (6) the number of such holes without partners is $o(r)$ at fixed $K$. Assign one partner to each remaining hole satisfying (8). Since $kD\le KLr<n$, the same ceiling argument as in Section 3 ensures distinctness. Thus at most $O(rK^{-1/12})+o(r)$ extras are unassigned, with implied constant independent of $K$.

## 6. Clearing the assigned extras simultaneously

By (8) with a sufficiently large fixed $L_0$ independent of $K$, at least half the holes have $r/L_0\le D\le L_0 r$ and $f(d)\le L_0$. At each such hole go back to $0.51\le z\le0.55$. Require

$$
D\le u<3D/2,\qquad \gcd(u,W)=1,\qquad W=\prod_{p\le K}p.
$$

This has probability $\gg r/(n\log(2K))$ by (3) applied to $dW$ and Mertens' estimate, with implied constant independent of $K$ for sufficiently large $n$. As before it clears the retained template.

An assigned extra has the form $gkh$ with $2\le k\le K$ and $n-h\le Lr$. If it blocks, there is an integer $e$ such that

$$
akh\equiv-e\pmod d,\qquad |khz/n-e|\le (1+\Delta)d/n .
$$

Since $khz/n\ge 2(0.51)(1-Lr/n)>1+\Delta$ eventually, and $0.55k+1+\Delta<2k$, we have $0<e<2k$. Now

$$
k(h-d)\equiv eu\pmod d .
$$

At fixed $K$ both sides have magnitude $O_K(r)=o(d)$, so equality holds over the integers. Coprimality of $u$ and $k$ forces $k\mid e$, hence $e=k$ and $h=d+u\ge n$. This is impossible for a hole.

The unassigned extras cost only $O((r/n)K^{-1/12})+o(r/n)$ in probability at each of these holes. Choose $K$ large enough that this costs at most half the allowed probability for all large $n$. By (4) and disjointness the total measure is $\gg_K(r/n)^2$, contradicting (6). This proves (1), and Section 3 completes Theorem 1.

## 7. Arbitrary exceptional speeds and the scale of the estimate

For Theorem 2 suppose there is a sequence of failures with $n\to\infty$ and only $o(n)$ exceptions outside $\{g,2g,\ldots,2ng\}$. For a failure of the ordinary bound we have $L(V)<1/n$ and $D(V,0)=0$. For a failure of the quantitative assertion take $c\to0$ and observe that $D(V,0)\le D(V,cR/n)+2cR/n=o(1)$, since changing the threshold affects a set of measure at most $2cR/n^2$ per speed. Replace the exceptions by unused members of that set. Each removed speed can expose at most $2/n$ additional measure of strict times. Dividing all the new speeds by $g$ preserves that measure since multiplication by $g$ preserves circle measure. The resulting subset of $[1,2n]$ has strict measure $o(1)$. By [Nacu's stability theorem](https://hexagonmath.org/pdf/2612.01658v1) it differs from $P_1$ or $P_2$ by $o(n)$ replacements. Undoing the division and replacements gives $o(n)$ distance from $P_g$ or $P_{2g}$ for the original set. Theorem 1 applies in either case and excludes the failure. This establishes the existence of the positive exceptional fraction. No numerical value for it is asserted.

The quadratic order in (1) is sharp. Take $1\le r<n/4$, retain $1,\ldots,n-1-r$ and double the remaining speeds $n-r,\ldots,n-1$. We claim that even at the original threshold the strict measure is

$$
O\left((r/n)^2\right).
$$

Indeed between adjacent Farey fractions of order $n-1-r$ with denominators $a,b$ the remaining length is at most $(n-a-b)_+/(nab)$ by the two boundary constraints. Here we use the elementary Farey identities giving spacing $1/(ab)$ and $a+b>n-1-r$. Each ordered pair of denominators occurs at most once by the determinant-one equation. For $a\le b$ with positive contribution we have $b\gg n$ and at most $\min(r,a)$ choices of $b$ because $n-r\le a+b<n$ and $b\le n-1-r$.

Suppose a strict time exists inside one of these contributing intervals, with endpoints $p/a,q/b$ in either order. Let $x=|at-p|$ and $y=|bt-q|$. We have $bx+ay=1$ and both $x,y>1/n$, so

$$
b(x-1/n)+a(y-1/n)=(n-a-b)/n\le r/n .
$$

If $a\ge2r$ then $b\ge2r$ as well, giving $|x-y|<1/(2n)$. The signed errors have opposite signs. But $n-r\le a+b<n$, so the inserted speed $2(a+b)$ has distance at most $2|x-y|<1/n$, a contradiction. Thus only $a<2r$ contribute. Summing $O(r/(n^2 a))$ per pair over these $a$, using at most $a$ choices of $b$ and symmetry, gives the claim.

The companion program checks finite versions of the unit counts, partner uniqueness, simultaneous clearance and Farey bound. The general results require the arguments above. In particular no statement here excludes counterexamples with many speeds far from both progressions.

[Back to overview](README.md)
