# A positive limit for Hanna's factorial-squared sequences

Paul D. Hanna's June 2026 OEIS entries report numerical evidence that seven normalized sequences have finite, nonzero limits. The table links to the **Comments** in each entry. We prove these predictions together, including equality of the two limits in each paired row. We also give a first correction term. The predictions concern limits, independently of the congruence conjectures in the same entries.

| Parameter $q$ | Exponential series $A$ | Diagonal series $B$ | Divisor for the coefficients |
|---|---|---|---|
| 1 | [A397242](https://oeis.org/A397242) | [A397241](https://oeis.org/A397241) | $(n!)^2$ |
| 2 | [A397346](https://oeis.org/A397346) | | $2^n(n!)^2$ |
| 3 | [A397348](https://oeis.org/A397348) | | $3^n(n!)^2$ |
| 4 | [A397245](https://oeis.org/A397245) | [A397244](https://oeis.org/A397244) | $4^n(n!)^2$ |
| 5 | [A397345](https://oeis.org/A397345) | | $5^n(n!)^2$ |

For A397244 we use the divisor in its displayed limit. The subsequent numerical example omits the exponential factor in the printed divisor. Václav Kotěšovec reports a common numerical value for the first pair. We establish convergence without assuming the accuracy of any decimal estimates.

## Theorem

Fix any real $q\ge 1$, and put $s=\sqrt q$. Write $A=\sum a_n x^n$ and $B=\sum b_n x^n$ for formal series with constant and linear coefficients 1, determined respectively by

$$
\log A=x+\sum_{n\ge2}\left(1-\frac1{qn^2}\right)a_n x^n,
$$

$$
sn[x^n]B^{sn}=(sn-1)[x^n]B^{sn+1}\qquad(n\ge2).
$$

There exists $1/(4q)\le C_q\le 4/q$ such that

$$
\frac{a_n}{q^n(n!)^2}
=C_q\left(1-\frac{2-1/q}{n}+O_q(n^{-2})\right),
$$

$$
\frac{b_n}{q^n(n!)^2}
=C_q\left(1-\frac{2-1/q+1/\sqrt q}{n}+O_q(n^{-2})\right).
$$

## Reduction to a summable quadratic recurrence

Set $z_n=a_n/(q^{n-1}(n!)^2)$ for $n\ge1$. Compare coefficients in $xA'=A\,x(\log A)'$. The contribution involving $a_n$ on the right for $n\ge2$ is $(n-1/(qn))a_n$. Moving this term to the left gives

$$
a_n=qn a_{n-1}+n\sum_{i+j=n,\ i\ge1,\ j\ge2}(qj-1/j)a_i a_j.
$$

Thus $z_1=1$, $z_2=1/2$, and for $n\ge3$ the two endpoints combine to give

$$
z_n=\left(1-\frac1{qn(n-1)}\right)z_{n-1}
+\sum_{i+j=n,\ i,j\ge2}
 \frac{n(j-1/(qj))}{\binom ni^2} z_i z_j. \tag{1}
$$

The summands are nonnegative. Iterating just the first term gives
$z_n\ge(1-\sum_{m=3}^{\infty}1/(m(m-1)))/2=1/4$ for $n\ge2$.

For an upper bound let $M_n=\max_{2\le i\le n}z_i$. Symmetry in $i,j$ gives

$$
T_n=\sum_{i=2}^{n-2}\frac{n(n-i)}{\binom ni^2}
=\frac{n^2}{2}\sum_{i=2}^{n-2}\binom ni^{-2}.
$$

By (1), $M_n\le M_{n-1}+T_n M_{n-1}^2$, hence $1/M_n\ge1/M_{n-1}-T_n$. The seven sums from $n=4$ through $10$ add to $37939/35280$. For $n\ge11$ remove the two terms with $i=2,n-2$ and bound every remaining binomial coefficient below by $\binom n3$. This gives

$$
T_n\le\frac{4+18(n-5)/(n-2)^2}{(n-1)^2}\le\frac6{(n-1)^2}.
$$

Therefore $\sum_{n\ge4}T_n\le37939/35280+6/9<7/4$, using the integral bound for the tail. Since $1/M_3=2$, all $z_n\le4$.

In particular $|z_n-z_{n-1}|\le 4/(qn(n-1))+16T_n$ for $n\ge3$. This proves absolute summability of the differences. Write $L=\lim z_n$ and $C_q=L/q$. For example, an explicit error estimate for $N\ge10$ is

$$
|q C_q-z_N|\le \frac4{qN}+\frac{96}{N-1}.
$$

To extract the first correction, use $z_n=L+O(n^{-1})$ in (1). The term $i=2$ contributes $2L/n^2+O(n^{-3})$ since $z_2=1/2$. The term $j=2$ is $O(n^{-3})$. The total for $i,j\ge3$ is also $O(n^{-3})$, by the same $\binom n3$ bound. Consequently

$$
z_n-z_{n-1}=(2-1/q)L/n^2+O(n^{-3}).
$$

Summing from $n+1$ to infinity proves the first expansion.

## Reduction of the diagonal condition to the same recurrence

Define $B$ by $B(x A(x)^s)=A(x)$, possible since $xA(x)^s=x+O(x^2)$. We use the formal coefficient rule for $Y=xH(Y)$ with $H(0)=1$,

$$
[x^n]F(Y)=\frac1n[t^{n-1}]F'(t)H(t)^n,\qquad n>0.
$$

Indeed, differentiate the left series and take the residue of $x^{-n}F'(Y)\,dY$. Substituting $t=Y$ gives the rule. Residues are invariant here because powers $t^k\,dt$ with $k\ne-1$ are exact derivatives and $dY/Y$ has residue 1.

Apply the rule with $Y=xA^s=xB(Y)^s$ to $F=B$ and $F=\log B$. We obtain

$$
a_n=\frac{[t^n]B^{sn+1}}{sn+1},\qquad
[x^n]\log A=\frac{[t^n]B^{sn}}{sn}.
$$

The defining equation of $A$ yields exactly the diagonal condition. This determines each $b_n$ uniquely for $n\ge2$ because $(sn)^2-(sn-1)(sn+1)=1$.

In the reverse direction $B(t)=A(X)$ where $X=t A(X)^{-s}$. The same rule gives, for $n\ge2$ and $P=A-1$,

$$
b_n=\frac{[x^n]A^{1-sn}}{1-sn}
=a_n-\frac{sn}{2}[x^n]P^2+
\sum_{k=3}^n\frac{\binom{1-sn}{k}}{1-sn}[x^n]P^k. \tag{2}
$$

We bound the whole sum since $k$ can grow with $n$. For $m\ge2$,

$$
\sum_{i=1}^{m-1}(i!)^2((m-i)!)^2\le3((m-1)!)^2.
$$

Indeed the two endpoints contribute at most 2 after division by $((m-1)!)^2$, and for $m\ge3$ the remaining terms contribute at most $4(m-3)/(m-1)^2\le1$. Induction by convolution using $z_i\le4$ gives

$$
[x^n]P^k\le4^k 3^{k-1}q^{n-k}((n-k+1)!)^2\qquad(1\le k\le n).
$$

Also $|\binom{1-sn}{k}/(1-sn)|\le((s+1)n)^{k-1}/k!$. The geometric mean of the largest $k-1$ factors of $n!$ is at least $(n!)^{1/n}\ge n/e$, the last inequality following by integration of $\log t$. Thus, after division by $q^{n-1}(n!)^2$, the absolute value of the sum in (2) is at most

$$
4\sum_{k=3}^n\frac{1}{k!}
\left(\frac{12(s+1)e^2}{qn}\right)^{k-1}=O_q(n^{-2}).
$$

In $[x^n]P^2$ the two endpoints give $2a_{n-1}$ for $n\ge3$. After division by $q^{n-1}(n!)^2$ the rest is bounded by $(16/q)\sum_{i=2}^{n-2}\binom ni^{-2}=O_q(n^{-4})$. Hence

$$
\frac{b_n}{q^{n-1}(n!)^2}=z_n-\frac{s}{qn}z_{n-1}+O_q(n^{-2}),
$$

which proves the second expansion and equality of the leading constants.

## Exact arithmetic check

For a shorter interval, repeat the reciprocal bound starting at $M_N$. If $1/M_N-6/(N-1)>0$, we can use $D=\min(4,(1/M_N-6/(N-1))^{-1})$ as a global bound for $z_i$ with $i\ge2$. Otherwise take $D=4$. Dropping the positive sum in (1) gives a lower bound by a product as before. Dropping the negative increment gives an upper bound by a tail sum. Together they yield

$$
z_N(1-1/(qN))\le qC_q\le z_N+6D^2/(N-1).
$$

This Python code reproduces the finite sum and gives rational intervals containing $C_q$ for positive integer $q$. The final lines round the endpoints outwards in units of $10^{-6}$.

```python
from fractions import Fraction as F
from math import comb, factorial

assert sum(F(n*(n-i), comb(n, i)**2)
           for n in range(4, 11) for i in range(2, n-1)) == F(37939, 35280)

def bounds(q, N):
    assert type(q) is int and q >= 1 and N >= 10
    # h[n] = a[n] / n is integral by the recurrence before normalization.
    h = [0, 1]
    M = F(0)
    for n in range(2, N + 1):
        h.append(q*(n-1)*h[n-1] + sum(
            i*h[i]*(q*(n-i)**2 - 1)*h[n-i] for i in range(1, n-1)))
        z = F(n*h[n], q**(n-1) * factorial(n)**2)
        M = max(M, z)
    D = 1 / max(F(1, 4), 1/M - F(6, N-1))
    return z*(1-F(1, q*N))/q, (z+6*D**2/(N-1))/q

for q in range(1, 6):
    low, high = bounds(q, 200)
    print(q, low*10**6 // 1, -(-high*10**6 // 1))
```
