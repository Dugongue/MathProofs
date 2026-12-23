# Sparse first visits in the Collatz inverse tree

Use the shortcut map $T(x)=x/2$ on even integers and $T(x)=(3x+1)/2$ on odd integers. An odd step is a departure from an odd integer. All starts and targets are positive integers. Write $J_H(x)$ for the number of odd steps before time $H$, and call an integer prime to 3 a ternary unit. Logarithms are natural unless otherwise indicated.

## 1. An exact asymptotic at small odd counts

**Theorem 1.** Let $K\to\infty$ with

$$
K\le H\exp(-c\sqrt{\log H}),\qquad c>\sqrt{\log 3}
$$

for a fixed $c$. Fix $m=2^a q$ with $q$ odd. Let $j$ be the number of odd steps in the first $a$ steps of the class $r\bmod 2^a$. Uniformly for every ternary unit $y$ and every residue $r\bmod m$, the number of starts with

$$
x\equiv r\pmod m,\qquad T^H x=y,\qquad J_H(x)=K
$$

is asymptotic to

$$
\boxed{\displaystyle
\frac{1}{2\cdot3^{K-1}q}\binom{H-a}{K-j}.}
$$

The same equivalent holds if we require $T^i x>y$ for all $0\le i<H$. Thus it holds for first visits as well. For a proportion tending to one of these starts, $x/(2^H3^{-K}y)$ tends to one, uniformly in the target.

The range includes $K\le H^{1-\delta}$ for every fixed $\delta>0$ with $K\to\infty$. One may even prescribe a growing initial parity word of length $a$ with bounded $j$, together with a class modulo fixed odd $q$, provided the growth condition holds with $H-a$ in place of $H$. This version gives a limit law at the two ends of the path in Section 5.

A word with $K$ odd steps requires one unit residue of the target modulo $3^K$. There are $2\cdot3^{K-1}$ such residues. The issue is to prove a relative error tending to zero even at the least frequent target, while controlling first visits.

Plasma AI, [*Limit laws, the backward tree and orbit constraints for the Collatz map*](https://github.com/plasma-ai/collatz/blob/356812b5f350b4c518d42897b2b8d17495ff7754/paper/README.md), studies inverse words and [prescribed histories](https://github.com/plasma-ai/collatz/blob/356812b5f350b4c518d42897b2b8d17495ff7754/paper/parts/p04_backward_tree/prescribed_histories.tex). Its proposition “First visits in a narrow range” gives an exponential lower bound on compact subintervals of a positive range of odd proportions. Here the proportion tends to zero. We prove the relative asymptotic directly.

## 2. Counting gaps that preserve ternary units

Starting at a unit $u$, take $g-1$ reverse halvings and one reverse odd step. The new value is

$$
I_g(u)=(2^g u-1)/3,\qquad g\ge1.
$$

An admissible gap has integral output prime to 3. First require this at **every** gap. Later we remove the last unit restriction and impose the starting congruence.

Use power series in $z$. Put $B=z/(1-z)$ and define

$$
(Af)(u)=3\sum_{g\ge1} z^g {\bf1}_{g\ {\rm admissible\ at}\ u} f(I_g(u)).
$$

The summand is zero for inadmissible gaps. For $0\le p\le n$ set

$$
F_{n,p}(N,u)=[z^N]\frac{B^{n-p} A^p\mathbf1(u)}{1-z}.
$$

This counts positive gap vectors with sum at most $N$ and the first $p$ gaps admissible, weighted by $3^p$. The last $n-p$ gaps have no restrictions.

**Lemma 2.** For $1\le n\le N\exp(-c\sqrt{\log N})$ with $c>\sqrt{\log 3}$ fixed,

$$
F_{n,p}(N,u)=(1+o(1))\binom Nn
$$

uniformly in $n,p,u$ as $N\to\infty$. For $n=0$ the equality is exact.

### A finite character estimate

Write $U_e=(\mathbb Z/3^e\mathbb Z)^\times$. A nontrivial multiplicative character has level $e$ if $e$ is the least exponent through which it factors. The group $U_e$ is cyclic with generator 2. Indeed $v_3(4^{3^i}-1)=i+1$ by cubing and induction, and 2 has order 2 modulo 3.

For a character $\chi$ of level $e\ge1$, define $h(v)=3\chi((v-1)/3)$ on $U_{e+1}$ when the argument is an integral unit, and zero elsewhere. In its character expansion $h=\sum_\psi c_\psi\psi$ the coefficient is

$$
c_\psi=\frac{1}{|U_e|}\sum_{u\in U_e}\chi(u)\overline{\psi(1+3u)}.
$$

It vanishes for characters of level at most $e$, including the constant, by summing over the fibers modulo $3^{e-1}$ in $u$ (over all units for $e=1$). For level $e+1$ we claim $|c_\psi|\le C3^{-e/2}$ with an absolute $C$.

To see this, square the modulus of the unnormalized sum, put $u=tv$ in the double sum and then $w=v/(1+3v)$, a permutation of $U_e$. The result is

$$
\sum_{t\in U_e}\chi(t)\sum_{w\in U_e}\overline{\psi(1+3(t-1)w)}.
$$

The inner sum is $|U_e|$ for $t=1$. For $t\ne1$ with $v_3(t-1)=e-1$ it is $-3^{e-1}$, and for smaller valuations it is zero. Indeed subtract the sum over multiples of 3 from the sum over all residues $w$. Each sum runs uniformly over a principal unit subgroup, and a character of level $e+1$ has zero sum on each such subgroup containing $1+3^e\mathbb Z$ modulo $3^{e+1}$. Only the multiples sum at valuation $e-1$ is trivial. There are at most two exceptional nonidentity $t$. This proves the claim.

### Averaging the coefficients

Put $\lambda=n/N$, $r=1-\lambda$, $b=B(r)$, $L=\log(1/\lambda)$, $\alpha=\log 3$ and set

$$
d=\lfloor 2L/\alpha\rfloor,\quad
W=\lfloor 1/(\lambda L^2)\rfloor,\quad
S_W=(1+z+\cdots+z^{W-1})/W,\quad S=S_W^{d+1}.
$$

The coefficients of $S$ are a probability distribution supported on $[0,w]$ with $w=(d+1)(W-1)$ and $\lambda w=o(1)$. For a scalar series take the norm $\sum_i |[z^i]f|r^i$. For functions on the units sum these norms over their character coefficients. This dominates the scalar norm at every input. Multiplication by $S_W$ has norm at most one.

If $|\omega|=1$ and $\omega\ne1$, each coefficient of $S_W\sum_{g\ge1}\omega^g z^g$ has modulus at most $2/(W|1-\omega|)$ by summing consecutive powers. Thus the scalar norm is at most $2/(W\lambda |1-\omega|)$. For the input $\chi$ above, $A\chi$ uses $h(2^g u)$ at gap $g$. All output characters have level $e+1$. As $\psi$ runs over the characters of $U_{e+1}$, the numbers $\psi(2)$ run once over all roots of unity of order dividing $2\cdot3^e$. Summing reciprocals of distances to 1, excluding 1, gives at most $C(e+1)3^e$ by the harmonic sum. The character estimate therefore bounds the norm of $S_W A$ on level $e$ by

$$
 C L^2(e+1)3^{e/2}.
$$

For $E=A\mathbf1-B\mathbf1$ the function being expanded is $3{\bf1}_{(v-1)/3\ {\rm integral\ unit}}-1$ on $U_2$. It is centered since two of the six residues qualify. Thus $S_WE$ has norm $O(L^2)$ and only levels 1 and 2 occur. Iteration, using one averaging factor at each step, yields for $0\le j\le d$

$$
\|S A^j E\|\le D_j=\exp\big(\alpha j^2/4+C(j+1)\log L\big)
$$

with an absolute constant enlarged if necessary. The quadratic term comes from summing $(e/2)\log 3$ over consecutive levels. In particular

$$
D_j b^{-j-1}\le e^{-(j+1)L/3},\qquad
n D_d b^{-d-1}\le n\exp(-L^2/\alpha+O(L\log L))=o(1).
$$

The first inequality uses $j\le 2L/\alpha$ and $\log b=L+O(\lambda)$. The second uses $L\ge c\sqrt{\log N}$ and $c^2>\alpha$.

### A uniform bound before extracting coefficients

We have the identity

$$
B^{n-p}A^p\mathbf1
=B^n\mathbf1+\sum_{j=0}^{p-1} B^{n-1-j}A^j E.
$$

At $z=r$ let $M$ be the largest of $\sup_u A(r)^i\mathbf1(u)/b^i$ for $0\le i\le n$. It is finite by the geometric series. Since $S(r)\ge r^w=1-o(1)$, for $j\le d$ we have $\sup_u |(A^j E)(r,u)|\le 2D_j$. For $j\ge d$, positivity of $A(r)$ gives the bound $2D_d M b^{j-d}$. Divide the identity by $b^n$ at $r$ and maximize over $p$ to get

$$
 M\le1+2\sum_{j<d}D_j b^{-j-1}+2nD_d b^{-d-1}M.
$$

Thus $M\le2$ for large $N$. In particular, at any input the scalar norm of $SA^j E$ for $j\ge d$ is at most $2D_d b^{j-d}$, by taking absolute coefficients in $A^{j-d}(SA^d E)$.

### Extracting and removing the average

For any $m\ge0$,

$$
\sup_{h\ge0}r^h b^{-m}[z^h]\frac{B^m}{1-z}
=\sup_{h\ge m}\binom hm\lambda^m r^{h-m}\le\frac{C}{\sqrt{m+1}}.
$$

For $m>0$ consecutive terms have ratio $r(h+1)/(h+1-m)$, so the maximum is at $\lfloor m/\lambda\rfloor$ up to a tie. Stirling's bounds there give the inequality uniformly for $\lambda\le1/2$. At $h=N,m=n$ the expression is also bounded below by a positive constant times $1/\sqrt{n+1}$ by the same bounds.

Multiply the identity by $S/(1-z)$ and take the coefficient at $N$ or $N+w$. Relative to $\binom Nn$, convolution with the preceding supremum bound costs for each $j<\min(p,d)$ at most

$$
 C r^{-w}\sqrt{\frac{n+1}{n-j}}\, D_j b^{-j-1}.
$$

Their sum tends to zero since the square root is at most $\sqrt{j+2}$ and $r^{-w}=1+o(1)$. For $d\le j<p$ replace $D_j b^{-j-1}$ by $2D_d b^{-d-1}$. The square roots sum to $O(n)$, so this contribution tends to zero as well.

The main term is an average of $\binom{N+s}{n}$ for $|s|\le w$. These are uniformly asymptotic to $\binom Nn$ by the product formula and $\lambda w=o(1)$. The original counts are cumulative, so the two averaged coefficients bound the unaveraged count at $N$ from below and above. This proves Lemma 2. $\square$

## 3. Imposing the starting residue

A prescribed parity word of length $a$ fixes one residue class modulo $2^a$. Indeed, after $i$ specified steps the map has form $(3^{j_i}x+c_i)/2^i$, with $j_i$ the odd count so far. Adding $2^i$ to a start preserves those steps and reverses the next parity. Write $z=T^a x=(3^j x+c_a)/2^a$. As $x$ ranges through the required class modulo $2^a q$, $z$ ranges through one class $R$ modulo $3^j q$. Conversely every positive $z$ in that class yields the specified positive start by the inverse word. Each integral reverse odd step on a positive value gives a positive odd integer. Equivalently, integrality and the required parity of the reverse steps follow by comparison with one representative of the class.

Set $N=H-a$, $n=K-j$, and write $3^j q=3^b M$ with $(M,6)=1$. An inverse word from $y$ is specified by $n$ positive gaps of sum at most $N$, followed by enough reverse halvings to fill the time. All except possibly the last odd output must be ternary units, since a multiple of 3 can never become a unit by doubling.

Reserve the last $\ell$ gaps, with $\ell$ fixed and $n>\ell$. After the first $n-\ell$ admissible gaps let the current unit be $u$ and the time left be $h$. In the forward direction let $0\le p_1<\cdots<p_\ell<h$ be the odd departure positions in these $h$ steps. The residue condition on $z$ is exactly

$$
\sum_{i=1}^{\ell}3^{\ell-i}2^{p_i}
\equiv 2^h u-3^\ell R\pmod {3^{\ell+b}M}.
$$

Indeed the affine expression for the forward word gives this congruence. Conversely it gives integral $z$. Peeling the reverse steps from the end, every required division by 3 is integral because any denominator 3 left at one step cannot be canceled by later doublings or maps $v\mapsto(2v-1)/3$. The parity word then holds and all values are positive.

Let $D$ be the order of 2 modulo $M$ (take $D=1$ for $M=1$), and $P=\operatorname{lcm}(D,2\cdot3^{\ell+b-1})$. Split each of the last gaps into blocks of length $P$, writing it as $P v+s$, $v\ge0$, $1\le s\le P$. In any complete product of such blocks, before enforcing the time cutoff, the residues of $p_i$ are independent uniform modulo $P$. Indeed the positions in reverse order are $h$ minus successive partial sums of the gaps. This is an invertible affine change modulo $P$. In testing a block that crosses the cutoff we extend the congruence periodically to all positions, interpreting negative powers by modular inverses.

For independent position residues the ternary congruence fixes $p_\ell$ uniquely modulo $2\cdot3^{\ell+b-1}$ given the others, since the required value of $2^{p_\ell}$ is a unit. Its probability is the reciprocal of this period. Given success, the earlier residues retain their product law. The class of $p_\ell$ modulo $D$ is a uniform lift of the class fixed modulo $\gcd(D,2\cdot3^{\ell+b-1})$. This latter class depends only on $u,h,R$ and the last $s_0=1+v_3(D)$ positions, for $\ell>s_0$. Indeed the powers of 3 in all earlier terms vanish modulo $3^{s_0}$.

Consequently the first $\ell-s_0$ positions still contribute independent terms modulo $M$, independent of the remaining terms. For $M>1$ any nontrivial additive character has mean of modulus at most $\rho_M<1$ on each of the first $\ell-s_0$ terms. The multiplier $3^{\ell-i}$ is a unit, and the powers 1 and 2 give distinct phases. There are only finitely many such multipliers and characters. Fourier inversion gives the fraction satisfying both parts of the congruence as

$$
\frac{1+O_M(\rho_M^{\ell-s_0})}{2\cdot3^{\ell+b-1}M}.
$$

For $M=1$ the error is zero. The estimate is uniform in $h,u,R$.

Sum first over product blocks wholly inside the time cutoff for a lower bound, and then over those meeting it for an upper bound. The union of the former covers all vectors of sum at most $h-\ell P$, and the latter lies within sum $h+\ell P$. Thus, apart from the displayed fraction with its two error signs, the bounding counts are

$$
3^{-(n-\ell)}F_{n,n-\ell}(N\pm\ell P,y).
$$

For the upper bound this comparison may include extra initial paths, which only increases the bound. Lemma 2 applies with any slightly smaller $c$ still above $\sqrt{\log 3}$, and the fixed shifts have negligible relative effect on the binomial. Let $N$ tend to infinity first and then $\ell$ tend to infinity. Since $n+b=K+v_3(q)$, the resulting equivalent is the one in Theorem 1.

## 4. Excluding earlier visits

Write $G_i$ for the sum of the first $i$ inverse gaps and put $A_0=\lfloor\frac12\log_2(N/n)\rfloor$. Discard words for which $G_i\le 3i+A_0$ for some $1\le i\le n$. There are at most $2^{3i+A_0}$ choices of such a prefix, by recording its cumulative positions. If $i<n$ its last state must be a unit. Ignoring the starting residue, Lemma 2 bounds the remaining choices by

$$
2\cdot 3^{-\max(n-i-1,0)}\binom N{n-i}.
$$

This also covers $i=n$. Relative to the main term, the discarded fraction is at most

$$
O_{q,j}\left(2^{A_0}\sum_{i=1}^n(48n/N)^i\right)=o(1).
$$

After $i$ inverse odd steps the value is

$$
\frac{2^{G_i}}{3^i}\left(y-\sum_{t=1}^i3^{t-1}2^{-G_t}\right).
$$

The sum is $O(2^{-A_0})$, and the prefactor exceeds $2^{A_0}(8/3)^i$. Hence every state after leaving $y$ in reverse exceeds $y$, including the intervening doublings. At $z$ the prefactor is $2^N/3^n$. Reversing the prescribed prefix can reduce a positive value by at most a factor of 3 at each of its boundedly many odd steps, and every other step doubles it. This proves the strict inequality along the whole path. Applying the same displayed identity to the full word, the remaining $j$ corrections have sum at most $j3^{K}2^{-N}=o(1)$. This proves Theorem 1. $\square$

## 5. Independent Poisson limits at both ends

**Theorem 3.** Choose uniformly among the starts with $T^H x=y$ and $J_H(x)=K$ in Theorem 1, initially without a residue restriction. For each odd departure time $i$ place points at $iK/H$ in a left process and $(H-i)K/H$ in a right process. On bounded intervals these converge jointly to independent rate-one Poisson processes. The residue of $x$ modulo any fixed odd $q$ converges to a uniform class independent of both. These conclusions persist under the first-visit or strict restriction.

Moreover the limiting first point of the right process describes a numerical feature of the start. Jointly with the preceding convergence,

$$
-\frac KH\log_2\!\left(y-3^K2^{-H}x\right)
$$

converges to that same first point, which is exponentially distributed with mean one.

**Proof.** Put $\tau=K/H$. Prescribe the whole initial word on $a=\lfloor t/\tau\rfloor$ sites with $j$ odd departures, and prescribe a residue modulo $q$. Also prescribe the first $s$ reverse gaps, all admissible, with total $G\le C/\tau$. Here $t,C,j,s$ are fixed. Their endpoint is a ternary unit, so applying Theorem 1 to the remaining forward word and dividing by the unrestricted count gives probability

$$
(1+o(1))\frac{3^s}{q}
\frac{\binom{H-a-G}{K-j-s}}{\binom HK}
=(1+o(1))\frac{3^s}{q}\tau^{j+s}e^{-t-\tau G}.
$$

The first step uses all visits. The error is uniform, since $a+G=O(H/K)$ and one may reduce $c$ slightly. For the second equality, use falling factorials to remove $j+s$ successes, then multiply the remaining avoidance factors. The sum of their logarithms is $-(a+G)K/H+o(1)$, with errors $O(1/K+K/H)$ for bounded $t,C,j,s$.

For any incoming unit exactly two gaps per six are admissible. Consequently the reverse gap vectors scaled by $\tau$, counted with weight $(3\tau)^s$, give ordinary volume in the limit on bounded boxes. This follows successively in each coordinate, since the one-dimensional error is $O(\tau)$ uniformly in the incoming state. Approximation by boxes extends it to the simplex of bounded total gap and continuous integrands there. The left locations give ordinary ordered Riemann sums with weight $\tau^j$. Thus the limit on $0<u_1<\cdots<u_j<t$ for exactly these left points and on positive first $s$ right spacings $v_i$ has density

$$
q^{-1} e^{-t}\prod_{i=1}^s e^{-v_i}.
$$

These masses exhaust probability upon summing over $j$ and the classes, and increasing the bound on the right spacings. They identify both processes, since the partial sums of independent mean-one exponentials tend to infinity almost surely. The strict restriction deletes a vanishing fraction.

Finally condition on the first admissible reverse gap $g\le C/\tau$. The remaining word is uniform among the unrestricted arrivals at $I_g(y)$ with parameters $H-g,K-1$. Section 4 shows that its total additive correction in target units is $o(1)$ in probability uniformly in this range. Hence the full correction is $2^{-g}(1+o(1))$ in probability, by the inverse formula with the factor 3 on the remaining sum. Letting $C$ grow proves the last assertion. $\square$

All arguments above concern finite inverse paths. They do not imply that every orbit reaches 1.
