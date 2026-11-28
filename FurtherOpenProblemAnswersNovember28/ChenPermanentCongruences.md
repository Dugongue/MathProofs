# Chen's permanent congruences

Deyi Chen's [MathOverflow question 404768](https://mathoverflow.net/questions/404768/permanents-and-kummer-like-congruence) asks four conjectures about
$$
a(n)=\operatorname{per}\left[\operatorname{sgn}\cos\left(\frac{\pi(i+j)}{n+1}\right)\right]_{1\le i,j\le n}.
$$
Conjecture 1, the Euler-number formula, is proved in Section 4 of Fu–Lin–Sun,
[Permanent identities, combinatorial sequences, and permutation statistics](https://doi.org/10.1016/j.aam.2024.102789).
Here are proofs of Conjectures 2 and 3 and a disproof of Conjecture 4.
The disproof uses the matrix entries directly and does not rely on the
Euler-number formula.

## Conjectures 2 and 3

Let $E_r$ denote the Euler zigzag numbers from $\sec x+\tan x$.
The published formula asserts
$$
a(2m)=\sum_{k=0}^m\binom mk E_{2k},\qquad
a(2m+1)=-\sum_{k=0}^m\binom mk E_{2k+1}.
$$
For any odd integer $L\ge3$, write $K_L(x)=(1+e^{2Lx})/2$.
Finite geometric sums give
$$
\sum_{j=0}^{L-1}(-1)^j e^{(2j+1)x}
   = K_L(x)\operatorname{sech}x,\qquad
\sum_{j=0}^{L-1}(-1)^j e^{2jx}
   = K_L(x)(1-\tanh x).
$$
Here $K_L(0)=1$, and every positive-order derivative of $K_L$
at zero is an integer divisible by $L$. All derivatives at zero of the
other two factors are integers: the even derivatives of $\operatorname{sech}$
are $(-1)^k E_{2k}$, and the odd derivatives of $1-\tanh$ are
$-(-1)^k E_{2k+1}$. Apply the Leibniz rule at zero before taking residues.
Inserting these congruences into the two binomial transforms gives
$$
\begin{aligned}
a(2m)&\equiv\sum_{j=0}^{L-1}(-1)^j\bigl(1-(2j+1)^2\bigr)^m,\\
a(2m+1)&\equiv\sum_{j=0}^{L-1}(-1)^j(2j)\bigl(1-(2j)^2\bigr)^m\pmod L.
\end{aligned}
$$
Take $L=p^h$ with $p$ odd prime. For any integer base $b$
and $m\ge h$, either $p\nmid b$ and Euler's theorem gives
$b^{m+\varphi(p^h)}\equiv b^m\pmod {p^h}$, or $p\mid b$ and
both sides are zero modulo $p^h$. Therefore
$$
a(n+2(p-1)p^{h-1})\equiv a(n)\pmod {p^h}
\quad(p\text{ odd},\ n\ge2h).
$$
For $h=1$ this is Conjecture 2 for all odd primes.

For $p=2$, all even-indexed $E_{2k}$ are odd. Indeed,
induct in the derivative identity $\sec x\cos x=1$; for $k>0$
the sum of the positive even-indexed binomial coefficients in row $2k$
is $2^{2k-1}-1$, which is odd. Also $E_1=1$ and $E_{2k+1}$
is even for $k>0$. In the $2k$th derivative of
$(\tan x)'=1+\tan^2x$, the paired terms cancel modulo two, and the
central coefficient $\binom{2k}k$ is even. The published binomial
formulas now give $a(2m)\equiv0\pmod2$ for $m\ge1$ and
$a(2m+1)\equiv1\pmod2$. This proves the remaining prime-two case
of Conjecture 2. Setting $n=2$ in Conjecture 2 yields
$a(2p)\equiv a(2)=2\pmod p$, proving Conjecture 3.

## Counterexample to Conjecture 4

Take $p=3,h=3,n=5$, so the tested shift in the index is $36$
and the modulus is $27$. For odd size $2m+1$, the matrix is
all $-1$ except in two disjoint reflected corner triangles. In the
upper-left corner the entries with $i+j<m+1$ have increase $2$
over the baseline, and those with $i+j=m+1$ have increase $1$.
The same holds after reflecting both coordinates in the lower-right corner.
The corner boards use disjoint rows and columns.

Let $r_{m,k}$ be the weighted count of $k$ nonattacking rooks in
one triangle. Process the nested rows in order of increasing length.
On a row of length $m$ the new endpoint of weight one lies outside
all shorter rows. After selecting $k-1$ previous rooks, exactly
$m-k$ unused positions of weight two remain on the row. Thus
$$
r_{m,k}=r_{m-1,k}+(2(m-k)+1)r_{m-1,k-1}.
$$
Set $s_{m,t}=r_{m,m-t}$, with out-of-range entries zero. Then
$s_{m,t}=s_{m-1,t-1}+(2t+1)s_{m-1,t}$, starting from
$s_{0,0}=1$. Expand the permanent by choosing some exceptional
entries and all remaining entries from the constant baseline. After
choosing $m-t$ and $m-u$ nonattacking rooks in the two corners,
the $1+t+u$ remaining rows can be assigned bijectively in
$(1+t+u)!$ ways, each with sign $(-1)^{1+t+u}$. Therefore
$$
a(2m+1)=\sum_{t,u=0}^m(-1)^{1+t+u}(1+t+u)!s_{m,t}s_{m,u}.
$$

Only $t+u\le7$ contribute modulo 27, since $27\mid9!$.
The eight recurrence entries and the eight signed contributions grouped
by $d=t+u$, in increasing order, are

| $m$ | $(s_{m,t})_{t=0}^{7}\bmod27$ | Signed contributions modulo 27 | Sum modulo 27 |
|---:|---|---|---:|
| 2 | $(1,4,1,0,0,0,0,0)$ | $(26,16,0,3,15,0,0,0)$ | 6 |
| 20 | $(1,13,10,0,15,6,3,19)$ | $(26,25,0,3,6,0,0,18)$ | 24 |

Thus $a(5)\equiv6$ and $a(41)\equiv24\pmod{27}$, disproving
the originally proposed range $n>h$ in Conjecture 4.
