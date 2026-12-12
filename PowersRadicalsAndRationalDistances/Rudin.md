# Exact maxima for powers in long arithmetic progressions

**Written proof under announced hypotheses.** We use the superelliptic clause of Alpöge and collaborator's [EffectiveMordellSharp, statement 16](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/). The final section also uses rational $abc$. There is no formal verification or priority claim.

## 1. The exact square maximum

Write $Q(N;q,a)$ for the number of squares, including zero, among $a+qi$ for $0\le i<N$, with $a,q$ integers and $q>0$. Reversal handles negative steps. Write $P_j$ for the generalized pentagonal numbers in increasing order, starting at $P_0=0$.

**Theorem 1.** For every sufficiently large $N$,
$$
\max_{a,q}Q(N;q,a)=Q(N;24,1)=\#\{j:P_j<N\}.
$$
Write this count as $m$. Up to reversal and multiplication by a positive square, all maximizing progressions have step 24 and intercept $1+24s$ with
$$
P_{j+m-1}-N+1\le s\le P_j\quad\text{for some }j\ge0.
$$
At $N=P_{m-1}+1$ the unique such intercept is 1. Excluding step 24 after removal of a common square, the sharp asymptotic maximum is $(16/\sqrt{120}+o(1))\sqrt N$.

An explicit threshold for the exact conclusions is $N\ge N_0$ where
$$
C=50\cdot105^{4\cdot10^{15}},\qquad D=4^{\,2^{4C}},\qquad N_0=(100D)^4.
$$
[González-Jiménez and Xarles](https://arxiv.org/abs/1301.5122) formulated the strong and super-strong conjectures and verified their indicated ranges through 52. [Kravatskiy](https://arxiv.org/pdf/2611.37753) gives the order of magnitude from rational $abc$. The exact results here use a stronger hypothesis. The intervening lengths remain to be checked.

### Six square terms bound the coefficients

Suppose $\gcd(a,q)=1$ and $a+qi_j=x_j^2$ at six distinct indices. Then
$$
f(X)=\prod_{j=1}^6(X+i_j),\qquad f(a/q)=\left(\prod_jx_j/q^3\right)^2.
$$
The polynomial is squarefree even if one hit is zero. Statement 16 at exponent 2, degree 6 and field degree 1 applies with auxiliary integer 3. It gives
$$
\log\max(|a|,q)\le105^{2\cdot10^8}(1+h_U(f))+105^{4\cdot10^{15}}.
$$
The coefficient norm is at most $N^6$ by multiplication. The sum of logarithmic coefficient heights $h_U$ is at most $42\log N$. Thus $|a|,q\le N^C$.

### A uniform gap

In a primitive progression ($\gcd(a,q)=1$) with a square, let $r(q)$ be the number of roots of the unit $a$ modulo $q$, meaning solutions to $x^2=a$, with $r(1)=1$. This is the kernel size of squaring on the unit group. Nonnegative roots lie in an interval of length at most $\sqrt{q(N-1)}$ even if the progression crosses zero. Hence
$$
Q(N;q,a)\le r(q)q^{-1/2}\sqrt N+r(q).
$$
At six or more hits $r(q)\le DN^{1/4}$. Indeed each prime power gives at most four roots. Each prime $p\ge2^{4C}$ is odd and has $p^{1/(4C)}\ge2$, covering its local factor in $r(q)$. Smaller primes together contribute at most $D$. Allow an extra 5 in the resulting bound for fewer hits.

At odd prime powers $p^e$ the local factor in $r(q)/\sqrt q$ is $2/p^{e/2}$. At $2,4,8,16,\ldots$ it is $1/\sqrt2,1,\sqrt2,1,\ldots$, decreasing after 8. These counts follow by factoring $x^2-1$. For $2^e$ with $e\ge3$, one of $x\pm1$ has valuation one and the other is divisible by $2^{e-1}$. The unique best modulus is $24$, giving $c=8/\sqrt{24}$. Changing the 2-part retains at most $1/\sqrt2$ of its best factor, changing the 3-part at most $\sqrt3/2$, and adding any other primes at most $2/\sqrt5$. The second coefficient $b=16/\sqrt{120}$ occurs at 120. By periodicity of roots, steps 24 and 120 with intercept 1 give $c\sqrt N+O(1)$ and $b\sqrt N+O(1)$ hits. The former gives at least $c\sqrt N-10$ by counting full periods.

### Common divisors and endpoints

Remove the largest common square from $a,q$. Write the remaining pair as $(gu,gv)$ with $g$ squarefree and $\gcd(u,v)=1$. A hit forces $g\mid u+vi$, hence $\gcd(v,g)=1$ and $i$ lies in a single residue class modulo $g$. Starting at the least index $i_0$ in the class, divide this subsequence by $g^2$. It becomes primitive, with intercept $(u+vi_0)/g$, step $v$ and length at most $\lceil N/g\rceil$, preserving all hits. If $g>1$ the count is at most $c\sqrt{N/2+1}+DN^{1/4}+5$. Primitive cases other than 24 give at most $b\sqrt N+DN^{1/4}+5$. Both lose to the prefix at $N\ge N_0$ since $c-b>0.17$, $c/\sqrt2<b$ and $DN^{1/4}\le\sqrt N/100$. This proves the gap and second coefficient.

Unit squares modulo 24 are 1. The positive roots prime to 6 are 1 and $6h\pm1$ for $h\ge1$. Thus the hits at intercept $1+24s$ correspond to the $P_j$ in $[s,s+N-1]$, where $P_{2h-1}=h(3h-1)/2$ and $P_{2h}=h(3h+1)/2$. The gaps $d_i=P_{i+1}-P_i$ satisfy $d_{2h}=2h+1$ and $d_{2h+1}=h+1$ for $h\ge0$. Any sum of $\ell\ge2$ consecutive gaps is uniquely smallest starting at 0. Shifting by two increases every gap, and shifting from 0 to 1 adds $d_\ell-d_0>0$. No interval can beat the prefix. The equality intervals are exactly those stated, and at a jump only the first block fits and fills the interval.

A finite test for the full conjectures follows. For $53\le N<N_0$, a candidate reaching the prefix has at least six hits. The index spacing forces $g\le N$. Enumerate all primitive pairs $(w,v)$ bounded by $N^C$, $1\le g\le N$ and $0\le i_0<g$. Reconstruct the pair $(g(gw-vi_0),gv)$, normalize and count directly. This search is far beyond practical reach.

## 2. Exact formula for each higher exponent

**Theorem 2.** Fix $k\ge3$ and count integer $k$th powers, allowing negative values for odd $k$. The following formulas hold for every sufficiently large length with a computable threshold depending only on $k$.

* For odd $k$ the maximum is the largest $m$ with
$$
\lfloor(m-1)/2\rfloor^k+\lceil(m-1)/2\rceil^k\le N-1.
$$
The optimal step after removing common $k$th powers is 1.
* For even $k$, for each prime power $u=p^e\le(2k)^{k/(k-1)}$ compute $b(u)=\#\{z\bmod u:z^k=1\}/u^{1-1/k}$. At each prime retain every choice maximizing $b$, comparing also with the option $u=1$ of value 1. Take products of these independently selected local maximizers to form $\mathcal Q_k$. The exact maximum is
$$
\max_{q\in\mathcal Q_k}\#\{x\in\mathbb Z_{\ge0}:\gcd(x,q)=1,\ x^k\le a_q+q(N-1)\},
\qquad a_1=0,\quad a_q=1\ (q>1).
$$
For fourth powers one takes the better of the two progressions starting at 1 with steps 5 and 80. At 5 all four units work, at 16 the eight units tie with the trivial 2-part, and all other local options are worse.

**Proof.** In a primitive progression with $3k$ hits use the same construction with $3k$ distinct factors. The product at $a/q$ is the $k$th power of $\prod x_j/q^3$. Statement 16 applies with auxiliary integer 3 and gives $q,|a|\le N^{C_k}$ with, for instance,
$$
C_k=(4+3k(3k+1))(15(3k+1))^{4\cdot10^{15}}.
$$
For a solvable unit class the root count $r_k(q)$ is a product of kernel sizes. Each odd prime power contributes at most $k$ by cyclicity and each 2-power at most $2k$ by the unit group decomposition. Splitting at $(2k)^{2kC_k}$ gives $r_k(q)\le D_kN^{1/(2k)}$ for an effective constant as before.

The real root interval has length at most $(qN)^{1/k}$ for even $k$ taking nonnegative roots, and $2^{1-1/k}(qN)^{1/k}$ for odd $k$ by concavity across zero. Thus the number of hits is at most
$$
c_k r_k(q)q^{1/k-1}N^{1/k}+D_kN^{1/(2k)}+3k,\qquad
c_k=\begin{cases}1&k\text{ even},\\ 2^{1-1/k}&k\text{ odd}.\end{cases}
$$
The leading factor apart from $c_k$ is multiplicative. Every local term outside the finite search is strictly below 1 with a uniform computable gap since $2k/u^{1-1/k}$ decreases to zero. The finitely many local nonmaximizers within the search also have a fixed gap.

For odd $k$ the 2-part kernel is trivial. At an odd prime power $u$ the kernel size is at most $\min(k,u/2)$ since $-1$ is outside it. For $u\le k^{k/(k-1)}$, $u^{1/k}\le k^{1/(k-1)}<2$ so every nontrivial local choice loses. For larger $u$ use the bound $k$. Step 1 realizes the optimal leading coefficient by centering an interval about zero. Among $m$ increasing integer roots the smallest span of their powers comes from consecutive roots as close to centered as possible, by minimizing $(x+m-1)^k-x^k$ over integral $x$. This gives the formula.

For even $k\ge4$ any local term at least 1 must have the entire unit group as kernel. Indeed $u^{1/k}\le(2k)^{1/(k-1)}\le2$ in the finite search while a proper subgroup has size at most $\varphi(u)/2<u/2$. Thus the only possible unit power class at any maximizing $q>1$ is 1. The indicated prefix attains the leading coefficient up to $O_k(1)$ by periodicity. Write its allowed nonnegative roots in increasing order as $z_0,z_1,\ldots$, so $z_{i+\varphi(q)}=z_i+q$, also for $q=1$. The span $z_{j+m-1}^k-z_j^k$ strictly increases when $j$ increases by a period for $m\ge2$. For each $0<j<\varphi(q)$ the span exceeds that at zero once $m$ is large, since $z_{j+m-1}^k-z_{m-1}^k\ge k z_{m-1}^{k-1}$ eventually exceeds $z_j^k-z_0^k$. This proves prefix optimality.

Finally for $g=\gcd(a,q)$ write $(a,q)=(gu,gv)$ and put $h=\prod_{p^e\parallel g}p^{\lceil e/k\rceil}$ and $l=h^k/g$. Every hit has $l\mid u+vi$. As before, this selects a single residue modulo $l$ if there are hits. Dividing that subsequence by $h^k$ gives a primitive progression of length at most $\lceil N/l\rceil$. Unless $l=1$, the leading coefficient is at most $2^{-1/k}$ times the optimum asymptotically. All gaps and error bounds are effective. This proves Theorem 2.

[Hajdu and Tengely](https://doi.org/10.1007/s11139-020-00331-5) and [Hajdu and Papp](https://math.unideb.hu/sites/default/files/inline-files/papera_revised.pdf) treat local leading constants for fixed progressions. [Alderliefste, §4](https://hexagonmath.org/2612.00882v1) studies conditional order bounds. Here the maximum is exact with both coefficients free to vary with $N$.

## 3. Combining all positive powers

**Theorem 3.** Count distinct values $x^k$, $x\ge1$, $k\ge2$, including 1 once. Among primitive progressions of $N$ positive integers, $1+24i$ attains the maximum for every sufficiently large $N$, assuming also [rational abc, statement 4](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/).

**Proof.** Nonsquare powers contribute $O(N^{1/3})$ uniformly. For cubes use Theorem 2. If three terms $A<B<C'$ are powers with exponents at least 4 at indices $i<j<l$, then
$$
(l-j)A+(j-i)C'=(l-i)B.
$$
The common divisor of the three terms is at most $N^3$ since $\gcd(A,B)$ divides $j-i$ by primitivity and the coefficients are at most $N$. The radical of their product is at most $N^3(C')^{3/4}$. Applying rational $abc$ with exponent $11/10$ gives $C'\ll N^3(N^3(C')^{3/4})^{11/10}$, hence $C'\ll N^{36}$ even for the largest such hit. Only $O(\log N)$ exponents occur above the value 1. Apply Theorem 2 through exponent 144 and count at most $O(N^{1/4})$ bases per exponent beyond 144. This proves the assertion, including the case of fewer than three such terms.

The fixed gap in Theorem 1 forces step 24 and the presence of a square forces $a=1+24s$ with $s\ge0$. For $0<s\le N$ the loss relative to the prefix at the left is at least $c\sqrt s-10$. The gain at the right is at most
$$
c(\sqrt{N+s}-\sqrt N)+O(1)+O(sN^{-2/3}+\log N).
$$
Indeed squares use the periodic root count. For each exponent $k\ge3$ the interval of bases has length at most $24s(24N)^{1/k-1}/k$ by concavity. Count cubes separately and use $O(sN^{-3/4}\log N)$ for the other lengths. Since $\sqrt{N+s}-\sqrt N\le(\sqrt2-1)\sqrt s$, the loss exceeds the gain for $(\log N)^4\le s\le N$ once $N$ is large. For $s>N$ the shifted interval has at most $c(\sqrt2-1)\sqrt N+O(1)$ squares and $O(N^{1/3})$ other powers.

For $0<s<(\log N)^4$ the added interval eventually contains at most one power. Two squares already have a larger gap. For any other two powers $X<Y$ with $d=Y-X$, one exponent is at least 3. Divide $X+d=Y$ by the common gcd $g$ and apply $abc$ to get $Y/g\ll((d/g)Y^{5/6})^{11/10}$. Hence $Y^{1/12}\ll d^{11/10}$, impossible here. At least one power, namely 1, was lost. No shift can improve the prefix.
