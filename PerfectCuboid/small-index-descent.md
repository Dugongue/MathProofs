# Further exclusions by the prime divisors of the exponent

We use the notation and the two discriminant identities of [Three edge denominators with a common full prime power](common-prime-phase.md). Thus $D=p^a q^b$, $0<c<a$, $g=\gcd(a,c)$, $n=a/g>m=c/g$, $P=p^g$, and

$$
X_j+iY_j=\pi^{2gj},\qquad L_j=Y_{2j}/Y_2,\qquad K_j=X_{2j}/X_2\quad(j\text{ odd for }K_j).
$$

**Theorem.** The pattern $(D,D,p^c q^b)$ is impossible in each of the following cases.

1. $n\le46$.
2. $3\mid n$ and no prime divisor of $n$ is $\pm1\bmod 12$.
3. $5\mid n$ and no prime divisor of $n$ is $\pm1\bmod 20$.

Consequently no primitive perfect cuboid has diagonal $p^a q$ if the odd part of $a$ is at most $46$, or if the only prime divisors of $a$ are among $2,3,5$. Indeed every possible $n>1$ divides $a$, even $n$ are already excluded, and the other denominator patterns are eliminated in the linked note and its references.

## Two coordinate quotients at index five

For any coprime odd and even integers $x,y$ respectively, with $xy\ne0$ and $x^2+y^2=H^2$, the integer

$$
J=\frac{\operatorname{Re}(x+iy)^5}{x}=x^4-10x^2y^2+5y^4
$$

cannot be a square. Indeed $J/H^4=1-12z^2+16z^4$ with $z=y/H$. If this were $v^2$ then $(4z^2,2zv)$ would be a rational point of positive first coordinate on

$$
E\colon\ Y^2=X(X^2-3X+1).
$$

In fact $E(\mathbb Q)=\{O,(0,0)\}$. Using the [2-isogeny descent formula](https://web.math.pmf.unizg.hr/~duje/pdf/section15-5.pdf#page=2), the first descent image is supported on the signed divisors of $1$ and only the positive class occurs, since $X<0$ is impossible. The partner has linear coefficient $9-4=5$, so at most four classes. Their image sizes multiply to $2^{2+\operatorname{rank} E(\mathbb Q)}$, giving rank zero. Reductions at the good primes $3,7$ have order $4$ each by direct count. The torsion order therefore divides $4$. There is just one nonzero rational point of order two, and duplication shows that a half must have $X=\pm1$, neither of which gives a rational point. This proves the assertion.

We will use this for $J=X_5/X_1$ and $J=K_5=X_{10}/X_2$. In both applications $4\mid y$, so $J\equiv1\bmod 8$. Hence $J$ cannot be a square times a sign and a power of $5$ either.

## A restriction on shared prime divisors

For an odd prime $\ell\ne p$, write $w=(\pi/\bar\pi)^{2g}$ modulo a Gaussian prime over $\ell$. Its order divides $\ell-1$ for $\ell\equiv1\bmod4$, and $\ell+1$ for $\ell\equiv3\bmod4$, since in the latter case Frobenius conjugates $i$ to $-i$.

We use the following simple observation for an odd prime index $d$ and odd $k$. For any of our bases $Z=\pi^{2g}$ or $\pi^{4g}$, consider the real-part quotient

$$
\frac{Z^d+\bar Z^d}{Z+\bar Z}
$$

or the imaginary-part quotient with minus signs. A prime $\ell$ dividing this quotient and the next quotient from $d$ to $dk$ must divide $k$. Indeed $Z^d$ and $\bar Z^d$ are opposite or equal units modulo the prime, so the next quotient reduces to $k$ times a unit. Moreover if $\ell\ne d$, the denominator $Z\pm\bar Z$ cannot vanish there, by the same geometric-sum argument. It follows that the order of $Z/\bar Z$ is divisible by $d$. In these applications all quotients are odd and prime to $p$.

For $d=3$ this order condition requires $\ell\equiv\pm1\bmod12$. For $d=5$ it requires $\ell\equiv\pm1\bmod20$. The modulus $4$ in these conclusions comes from the distinction between the two forms $\ell-1$ and $\ell+1$.

Recall from the [discriminant proof](common-prime-phase.md) that even $n$ are impossible. For odd $n$, either $L_n$ or $K_n$ must be a square up to sign. In the former case $X_n/X_1$ must also be a square up to sign, because

$$
L_n=(X_n/X_1)(Y_n/Y_1)
$$

is a product of coprime integers.

Suppose condition 2 holds. For $K_n$ the observation shows that $K_3$ must be a square up to sign, since $3\nmid K_3$. For $L_n$ it shows that $L_3$ must be a square up to sign times $3$, since $v_3(L_3)=1$. Both are impossible by the two rank-zero calculations in the linked proof. Under condition 3 the same observation with $d=5$ forces $X_5/X_1$ or $K_5$ to be a square up to sign times a power of $5$, excluded above.

## The remaining small indices

We give the details of the bound $46$. Since $3\mid Y_2$, we have $\lambda=X_2/P^2\equiv\pm1\bmod 9$ using $X_2^2+Y_2^2=P^4$. Expanding the imaginary part of $(X_2+iY_2)^j$ and dividing by $Y_2$ gives

$$
L_j/P^{2(j-1)}\equiv j\lambda^{j-1}\pmod9.
$$

For odd $j$ the right side is just $j$. Also $L_j\equiv j\bmod8$. Thus among odd $j\le45$, a positive square requires $j\equiv1\bmod8$ and $j\bmod9\in\{0,1,4,7\}$, leaving $1,9,25$. A negative square requires $j\equiv7\bmod8$ and $j\bmod9\in\{0,2,5,8\}$, leaving only $23$. Indices $9,25$ are excluded for $L_j$ by the preceding arguments.

If both full edges are even, the linked proof requires $n=2r+l$ with $r,l$ odd positive integers and $L_r,L_l$ squares up to sign with opposite signs. For $n\le46$ this leaves only $r=1,l=23$, so $n=25$, already excluded by condition 3.

For opposite parities we need $n=23$ and the integer

$$
F=L_n\pm P^{2(n-m)}L_m
$$

to be a negative square. First suppose $m$ odd. Put $h=(n\pm m)/2$ and $f=(n\mp m)/2$ using the same sign. Then $\gcd(h,f)=1$ and $F=2 Y_{2h}X_{2f}/Y_2=2L_h X_{2f}$ by the sum and difference formulas. If $h$ is odd the valuation at $2$ is one. If $4\mid h$, the odd factor $X_h$ in $L_h=2X_h Y_h/Y_2$ is coprime to $X_{2f}$ since $w^h=w^{2f}=-1$ is impossible when $h/2$ is even and $f$ odd. It is coprime to $Y_h$, and $Y_2\mid Y_h$, so $X_h$ would have to be a square up to sign, contrary to Fermat's descent.

If $h=2r$ with $r$ odd, then $F=4X_{2r}L_r X_{2f}$. Here $X_{2r}=X_2K_r$ and $X_{2f}=X_2K_f$. The quotients $K_r,K_f$ are coprime, and $L_r$ is coprime to each by the order argument in the linked proof. Thus $K_r,K_f$ must be positive squares by their residues modulo $8$, forcing $L_r$ to be a negative square. But $r<n/2<23$, which is impossible.

Finally if $m$ is even, the negative square $F$ is odd and hence $7\bmod8$. This forces $8\mid m$, so $m=8$ or $16$. Dividing by the square $P^{2(n-1)}$ gives residue $23\pm m\bmod9$, hence one of $6,4,7,3$. None is a negative square modulo $9$. This completes the proof. $\square$

The proof uses ordinary mathematical arguments with cited inputs. The stated exclusions leave other exponent patterns open.
