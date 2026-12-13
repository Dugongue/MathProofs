# A cubic descent at index seven

**Theorem.** If a primitive perfect cuboid has space diagonal $p^a q$ for distinct primes and the odd part of $a$ is less than $2039$, that odd part has a prime square divisor $R^2$ with $R\ge11$. In particular **all odd parts below $121$ are excluded**.

We extend the [prime-index argument](PrimeIndex.md). The new step rules out every odd index divisible by seven for the signed-square condition, without a size bound.

## An elliptic curve with trivial rational group

Let $f(T)=T^3-6T^2+5T-1$. We prove directly that

$$
E\colon y^2=f(x)
$$

has no affine rational point. The polynomial is irreducible by the rational root test, with discriminant $49$. The roots lie in $(0,1/2),(1/2,1),(1,6)$ by changes of sign. Thus $K=\mathbb Q(\theta)$ for a root $\theta$ is a totally real cyclic cubic, since the discriminant is a square.

The field discriminant divides $49$ with square quotient. The [Minkowski bound](https://kconrad.math.uconn.edu/blurbs/gradnumthy/classgpex.pdf) is at most $6\cdot7/27<2$. Thus all ideal classes are principal. The discriminant cannot be $1$, since the bound would be below $1$. This gives integer ring $\mathbb Z[\theta]$.

Write $x=A/B^2,\ y=C/B^3$ in lowest terms with $B>0$, using valuations in the monic equation. Put $\alpha=A-B^2\theta$. Its norm is $C^2$, coprime to $B$. Over each rational prime dividing the norm only one prime ideal can divide $\alpha$, since the residue of $\theta$ must be $A/B^2$ and $\theta$ generates the integer ring. This prime has residue degree one. Thus $(\alpha)$ is a square ideal and $\alpha$ is an integral square times a unit.

In the embeddings ordered by the roots, $\alpha$ has signs $+++$ or $+--$. The unit $\eta=1-2\theta$ has norm one and signs $+--$. Its conjugates give the other two patterns with two negative entries. These and $-1$ generate all signatures. Dirichlet's unit theorem gives exactly eight unit classes modulo squares, so signatures determine them. Thus either $\alpha$ or $\eta\alpha$ is a square.

Reducing $C^2=A^3-6A^2B^2+5AB^4-B^6$ modulo four gives $A\equiv1$ for even $B$ and $A\equiv2$ for odd $B$. Hence $\eta\alpha$ reduces to $1-2\theta$ or $2-5\theta+2\theta^2$. Neither is a square. In the basis $1,\theta,\theta^2$ the complete list of square residues modulo four is

$$
(0,0,0),(0,0,1),(0,1,0),(1,0,0),
(1,2,1),(1,3,2),(2,3,3),(3,3,1).
$$

This follows by squaring the eight triples of zeros and ones using $f(\theta)=0$. Hence $x-\theta$ is a square in $K$.

Take conjugate square roots $r_i$ of $x-\theta_i$ with product $-y$. With $s_1=\sum r_i,\ s_2=\sum_{i<j}r_i r_j$, the point $(x+s_2,-y-s_1s_2)$ is rational and doubles to $(x,y)$ by the [halving formula](https://arxiv.org/abs/2302.00568). Thus $E(\mathbb Q)=2E(\mathbb Q)$, and finite generation implies rank zero. The good reductions at $3,5$ have orders $1,5$ respectively by direct count. Prime-to-characteristic torsion injects under good reduction, so the torsion is trivial as well.

## A real-part quotient

For nonzero integers $X,Y$ with $X^2+Y^2=H^2$, put

$$
J=\frac{\operatorname{Re}((X+iY)^7)}{X}
=H^6-24H^4Y^2+80H^2Y^4-64Y^6.
$$

If $J$ were a square then $f(H^2/(4Y^2))=J/(64Y^6)$ would be a rational square, a contradiction.

## Application to the diagonal

Use $z=u+iv$ and $L_j$ from [PrimeIndex.md](PrimeIndex.md). Suppose $7\mid j$ with $j$ odd and $L_j$ a square up to sign. Write $Z=z^{j/7}=U+iV$ and $Z^2=X+iY$, so $4\mid Y$ and $X^2+Y^2=H^2$ with $H=U^2+V^2$. The final quotient

$$
L_j/L_{j/7}=\operatorname{Im}(Z^{28})/\operatorname{Im}(Z^4)
$$

can share only the prime seven with $L_{j/7}$. Indeed the latter divides $\operatorname{Im}(Z^4)$, and at any odd prime dividing that imaginary part the quotient reduces to seven times the sixth power of the real part, which is a unit before multiplication by seven. Thus the quotient is a signed square or seven times a signed square. The first case is excluded by [the small-index proof](common-prime-phase.md) applied to $Z$. In the second, its residue $7\bmod8$ forces positive sign.

This quotient equals $J\cdot\operatorname{Im}((X+iY)^7)/Y$ with coprime factors. Since $4\mid Y$ and $X$ is odd, $J\equiv1\bmod8$. Thus $J$ is a square or $-7$ times a square. The former has just been excluded.

In the latter case $3\mid X$. Indeed one of $X,Y$ is divisible by three since $H$ is a power of a prime $1\bmod4$. If $3\mid Y$, then $J\equiv X^6\equiv1\bmod3$, impossible for $-7$ times a square. Hence $U^2\equiv V^2\equiv1\bmod3$.

Put $x+iy=Z^7$. In the [four coprime factors](PrimeIndex.md) of the final quotient the last two have product $J=(x+y)(x-y)/((U-V)(U+V))$. Thus $x/U$ is a square up to sign, positive since $x/U\equiv1\bmod4$. But modulo three, $Z^7=\bar Z/(U^2+V^2)$ by the order of the multiplicative group of the field of nine elements. Therefore $x/U\equiv-1\bmod3$, a contradiction.

## The cosine case and the conclusion

The same index rules out the cosine alternative when $7\mid n$. Indeed [that alternative](common-prime-phase.md) requires $K_n=\operatorname{Re}(z^{4n})/\operatorname{Re}(z^4)$ to be a square, with $n$ odd. Take $X+iY=z^{4n/7}$. Now $3\mid Y$, since modulo three fourth powers in the field of nine elements lie in the prime field. As before $J$ shares only a possible factor seven with $K_{n/7}$, since modulo an odd prime dividing $X$ the real-part quotient reduces to $-7Y^6$. Thus $J$ is a square or $-7$ times a square by its residue modulo eight. Both are excluded above. Hence no normalized index divisible by seven can work in either parity case, even beyond the computational range.

Finally, if the odd part of $a$ is below $2039$, [the discriminant and prime-index proof](PrimeIndex.md) leaves only a square $n>1$ dividing that odd part, with $L_n$ a signed square. Seven cannot divide $n$ by the preceding argument. If its prime divisors are confined to $3,5$, [small-index descent](small-index-descent.md) excludes it. Thus $n$ contains the square of a prime at least $11$, proving the stated exclusion. This argument leaves the general perfect cuboid problem open.
