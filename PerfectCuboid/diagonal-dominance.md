# Excluding large prime powers in a cuboid diagonal

A perfect cuboid has positive integral edges, all three face diagonals integral and integral body diagonal $D$. It is primitive when its three edges have greatest common divisor $1$.

**Theorem.** Suppose $D=p^a m$ with $p$ prime, $a\geq 1$, $p\nmid m$ and $p^2>\sqrt{2}\,m$. No primitive perfect cuboid has this diagonal if either of the following holds.

1. $p^a>3m^2$.
2. $a$ is even and $p^a>m^2$.

In particular this excludes **every** $D=p^a m$ with $a\geq 2$ and $m<p$ under the same primality and coprimality hypotheses. For $a\geq 4$ it excludes the larger range $m<p^2/\sqrt{2}$. The cofactor may have arbitrarily many prime divisors.

## Proof

Write $A_j$ for the edges and $B_j$ for the face diagonals opposite them. Then

$$
A_j^2+B_j^2=D^2,\qquad \sum_{j=1}^3 A_j^2=D^2.
$$

If $2\mid D$, the first equations force all edges even. If a prime $3\bmod 4$ divides $D$, the same equations force it to divide every edge, since $-1$ is a nonsquare. Thus we may assume $D$ odd and $p\equiv 1\bmod 4$. Write $p=\pi\bar\pi$ in the Gaussian integers, with nonassociate conjugate primes.

Let $Z_j=A_j\pm iB_j$, choosing the signs independently so that $v_\pi(Z_j)\geq v_{\bar\pi}(Z_j)$. The norm gives

$$
Z_j=\pi^{2a-2t_j}p^{t_j}z_j,\qquad
t_j=v_{\bar\pi}(Z_j)\in[0,a],\qquad z_j\bar z_j=m^2.
$$

Some $t_j$ is zero by primitivity. The two length identities give

$$
\sum_{j=1}^3 (Z_j^2+\bar Z_j^2)=-2D^2. \tag{1}
$$

Reduction modulo $\bar\pi$ rules out a unique zero among the $t_j$.

### Exactly two zeros

Suppose $t_1=t_2=0$ and $t_3=t>0$. Reducing (1) modulo $\bar\pi^{2t}$ and cancelling $\pi^{4a}$ gives

$$
\bar\pi^{2t}\mid z_1^2+z_2^2.
$$

The sum cannot vanish, since that would give $A_1^2+A_2^2=D^2$ and $A_3=0$. Exactly one factor $z_1\pm i z_2$ is divisible by $\bar\pi$, since $2z_1$ is a unit there. Consequently $\bar\pi^{2t}$ divides one nonzero factor.

Divide $z_1,z_2$ by a Gaussian greatest common divisor, leaving coprime numbers $w,w'$ of equal norm. Their equality $w\bar w=w'\bar w'$ implies $w\mid\bar w'$, hence $w'=\epsilon\bar w$ for a unit $\epsilon$. The discarded factor was prime to $\bar\pi$. Thus $\bar\pi^{2t}$ divides a nonzero number $w+\eta\bar w$ for a Gaussian unit $\eta$.

Write $w=u+iv$. The four choices give $2u$, $2iv$, $(1+i)(u+v)$ and $(1-i)(u-v)$. As $p$ is odd and $v_{\bar\pi}(n)=v_p(n)$ for rational integers $n$, a nonzero integer among $u,v,u+v,u-v$ is divisible by $p^{2t}$. Therefore

$$
p^2\leq p^{2t}\leq \sqrt{2}\,|w|\leq \sqrt{2}\,m,
$$

contrary to hypothesis.

### Three zeros

Put $H=z_1^2+z_2^2+z_3^2$. Equation (1) now reads

$$
\pi^{4a}H+\bar\pi^{4a}\bar H=-2p^{2a}m^2.
$$

Thus $\bar\pi^{2a}\mid H$. Put $H=\bar\pi^{2a}T$. Then

$$
\operatorname{Re}(\pi^{2a}T)=-m^2,\qquad
1\leq |T|\leq 3m^2/p^a.
$$

This already proves the first exclusion. For the second, $|T|^2<9$. Each $z_j$ has odd norm, so its square has odd real part and imaginary part divisible by $4$. Hence $|H|^2\equiv 1\bmod 8$. Since $p^{2a}\equiv 1\bmod 8$, the positive integer $|T|^2$ must equal $1$. Further, $\pi^{2a}$ has even imaginary part and $m$ is odd, so $T=\pm1$.

Write $\pi^a=U+iV$ with $U,V$ nonzero, since $\pi^a$ and its conjugate are coprime nonunits. We obtain

$$
|U^2-V^2|=m^2,\qquad U^2+V^2=p^a.
$$

If $a$ is even, multiplication yields $X^4-Y^4=(mp^{a/2})^2$ for $X=\max(|U|,|V|)$ and $Y=\min(|U|,|V|)>0$. This contradicts Fermat's descent theorem for the difference of fourth powers.

Finally, for $m<p$ an odd exponent $a\geq 3$ gives $p^a>3m^2$ since $p\geq 5$. For $m<p^2/\sqrt{2}$, exponent $4$ meets the second test and $a\geq 5$ meets the first. $\square$

## Context and scope

Korec's [*Lower bounds for perfect rational cuboids*](https://www.dml.cz/handle/10338.dmlcz/132903), Theorem 5.1, rules out prime powers and products of two primes. The [AMRAL common-hypotenuse study](https://amral.evemisslab.com/en/perfect-cuboid/papers/body-diagonal-factorization/) treats related low-support cases. For the descent used above see Keith Conrad, [*Proofs by Descent*](https://kconrad.math.uconn.edu/ross2007/descent.pdf), Theorem A.1.

This is a mathematical proof of exclusions in the stated ranges. It does not settle the unrestricted cuboid problem. No priority claim or formal verification is asserted.
