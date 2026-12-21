# Full real degree of equality modulo an odd integer

**Status:** Informal mathematical proof for review. No literature-priority claim is made.

Fix an odd integer $m\ge3$. For $n\ge1$, let $E_{m,n}(x,y)=[x\equiv y\pmod m]$ on two $n$-bit integers. Then
\[
\deg_{\mathbb R} E_{m,n}=C_1(E_{m,n})=D(E_{m,n})=2n.
\]
The coefficient of the top monomial in the real multilinear polynomial is the positive integer $\sum_{r\in\mathbb Z/m\mathbb Z}W_r(n)^2$, where
\[
W_r(n)=\sum_{\substack{0\le x<2^n\\x\equiv r\pmod m}}(-1)^{\operatorname{wt}(x)}.
\]

**Proof.** For a Boolean function on $2n$ bits, the coefficient of the product of all variables is its signed sum $\sum_{x,y}(-1)^{\operatorname{wt}(x)+\operatorname{wt}(y)}E_{m,n}(x,y)$, since $2n$ is even. Grouping equal-residue pairs gives exactly $\sum_r W_r(n)^2$.

This sum is nonzero. In the group ring $\mathbb Z[X]/(X^m-1)$, the coefficient vector $(W_r(n))_r$ is represented by $P_n(X)=\prod_{i=0}^{n-1}(1-X^{2^i})$. Evaluate at a primitive complex $m$-th root $\zeta$. Each factor is nonzero because $\gcd(2^i,m)=1$, so $P_n(\zeta)\ne0$. Hence the coefficient vector cannot vanish, and its sum of squares is positive. The full real degree follows.

At the true input $(x,y)=(0,0)$, changing any one bit of either integer changes one residue by $2^i\not\equiv0\pmod m$. Every one of the $2n$ bits is sensitive there. Thus $C_1\ge2n$ and $D\ge2n$; reading all bits gives the reverse bounds. ∎

This theorem concerns real degree and the one side of certificate complexity. Binary algebraic degree and the zero side can depend on the modulus and on $n$; the companion modulus-three note gives their exact values in that case.
