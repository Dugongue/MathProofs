# Three edge denominators with a common full prime power

Let $p,q$ be distinct primes, $a,b$ positive integers and $0<c<a$. A denominator below is the reduced denominator of an edge divided by the integral body diagonal $D$ of a perfect cuboid.

**Theorem.** For $D=p^a q^b$, the denominator pattern

$$
D,\quad D,\quad p^c q^b
$$

is impossible whenever $n=a/\gcd(a,c)$ is even or at most $16$. It is also impossible for every $n$ that is a power of $3$ greater than $1$.

The proof combines a discriminant that removes $q^b$ entirely with an elliptic curve of rank zero. We give all arguments for this pattern here. A consequence for arbitrary denominator patterns when $b=1$ follows at the end.

## Coordinates

The full denominators give primitive Pythagorean triangles with hypotenuse $D$, so $p,q\equiv1\bmod4$. Fix Gaussian primes $\pi,\rho$ above $p,q$. Write $g=\gcd(a,c)$, $m=c/g$, and $P=p^g$. Thus $n>m>0$ and $\gcd(n,m)=1$. Put

$$
X_j+iY_j=\pi^{2gj}=P^j e^{ij\theta},
\qquad e^{i\phi}=\rho^{2b}/q^b.
$$

For $j>0$ the coordinates $X_j,Y_j$ are nonzero, coprime and prime to $p$. These properties follow from coprimality of $\pi,\bar\pi$. The first coordinate is odd and the second divisible by $4$. In particular $X_{2j}\equiv1\bmod8$ and

$$
X_{2j}=X_j^2-Y_j^2
$$

is never a square up to sign. Otherwise multiplication by $X_j^2+Y_j^2=P^{2j}$ contradicts [Fermat's descent theorem for differences of fourth powers](https://kconrad.math.uconn.edu/ross2007/descent.pdf#page=9).

For an edge $A$ with opposite face diagonal $B$, the legs $A/D,B/D$ have equal reduced denominators. Their numerator pair in lowest terms gives a primitive Gaussian representation. For the two full denominators, unique factorization gives $\pi^{2a}\rho^{2b}$ and $\pi^{2a}\bar\rho^{2b}$ up to units and conjugation. Using the same representation twice would give two equal edges or two whose squares already sum to $D^2$. Both are impossible. The third pair comes from $\pi^{2c}\rho^{2b}$ with possible conjugation of $\pi$. In all three cases the chosen Gaussian products have odd real and even imaginary parts.

Accordingly the three values $(A^2-B^2)/D^2$ are

$$
\epsilon_1\cos(2n\theta+2\phi),\quad
\epsilon_2\cos(2n\theta-2\phi),\quad
\epsilon_3\cos(2m\theta\pm2\phi).
$$

The sign $\epsilon_i$ is $1$ for an odd edge and $-1$ for an even edge. Exactly one edge is odd, by reducing the sum of edge squares modulo $4$. These three displayed values sum to $-1$.

## Arithmetic of the coordinates

Define

$$
L_j=Y_{2j}/Y_2,\qquad K_j=X_{2j}/X_2\quad(j\text{ odd for }K_j).
$$

These are integers by factoring the difference or the odd sum of powers of $\pi^{4g}$ and $\bar\pi^{4g}$. For any prime $\ell\ne 2,p$, work modulo a prime over $\ell$ and set $w=(\pi/\bar\pi)^{2g}$. Then

$$
\ell\mid X_j\iff w^j=-1,\qquad
\ell\mid Y_j\iff w^j=1.
$$

In particular $\gcd(L_i,L_j)=1$ for coprime indices. A common odd prime would give $w^{2i}=w^{2j}=1$, hence $w^2=1$. At such a prime the difference-of-powers quotients reduce to the indices times units, impossible. The same proof for $K_i,K_j$ at coprime odd indices uses $w^2=-1$ and the odd sum of powers. The prime $p$ never divides the coordinates. For $2$, we use

$$
K_j\equiv1\bmod8,\qquad L_j\equiv j\bmod8,\qquad v_2(L_j)=v_2(j).
$$

Indeed $L_0=0$, $L_1=1$, and $L_{j+2}=2X_2 L_{j+1}-P^4 L_j$ has coefficients $2,-1$ modulo $8$. The valuation follows by repeated use of $L_{2j}=2X_{2j}L_j$.

## Odd indices giving squares up to sign

For odd $j$ with $1\le j\le15$, the only $L_j$ that can be a square up to sign is $L_1=1$. The same exclusion holds at every $j=3^r$, $r\ge1$.

First $j\equiv1$ or $7\bmod8$ is required, leaving $1,7,9,15$ in the indicated range. Since $p\ne3$, one of $X_1,Y_1$ is divisible by $3$ by reduction of $X_1^2+Y_1^2=P^2$ modulo $3$. Thus $3\mid Y_2$ and $X_2\equiv\pm1\bmod3$. The recurrence gives $L_j\equiv jX_2^{j-1}\bmod3$. In particular $L_7$ is $1\bmod3$, whereas its residue modulo $8$ would require a negative square. Also $L_{15}=L_3 (Y_{30}/Y_6)$ has valuation one at $3$. Indeed

$$
L_3=3X_2^2-Y_2^2
$$

has valuation one there, and the quotient with index $5$ based on $X_6+iY_6$ is nonzero modulo $3$ by the same recurrence.

For $j=3^r$ every prime of $L_3$ different from $3$ is prime to $Y_{2j}/Y_6$. In fact modulo such a prime, $\pi^{12g}$ and its conjugate agree and are units, so the latter quotient is $3^{r-1}$ times a unit. Thus if $L_j$ were a square up to sign, then $L_3=\pm3s^2$ for some integer $s$. The sign is positive by reduction modulo $8$.

Put $T=X_2/P^2$ and $Z=Y_2/P^2$. We have $Z\ne0$, $T^2+Z^2=1$ and $4T^2-1=3v^2$ for a rational $v$. Hence $3v^2+4Z^2=3$. Parametrizing this conic from $(1,0)$ gives $Z=3u/(1+3u^2)$ for some nonzero rational $u$ (take $u=2Z/(3(1+v))$). Then

$$
F^2=9u^4-3u^2+1,\qquad F=T(1+3u^2).
$$

This gives a point $(x,y)=(9u^2,9uF)$ with $x>0$ on

$$
E\colon y^2=x(x^2-3x+9).
$$

Here $E(\mathbb Q)=\{O,(0,0)\}$. For completeness, use [descent by a 2-isogeny](https://web.math.pmf.unizg.hr/~duje/pdf/section15-5.pdf#page=2). For $y^2=x(x^2+Ax+B)$ the descent map takes $O$ to $1$, $(0,0)$ to $B$, and other points to $x$, modulo rational squares. Its image is supported on signed divisors of $B$. The product of the sizes of the images for $E$ and its partner with coefficients $-2A,A^2-4B$ is $2^{2+\operatorname{rank} E(\mathbb Q)}$.

Here the first image can only contain $1,3$ by positivity. The class $3$ would require coprime integers $M,N$ with $3(M^4-M^2N^2+N^4)$ square, by substituting $x=3M^2/N^2$. The inner factor is $1\bmod3$. Thus the first image is trivial. The partner has $B'=-27$, so its image has size at most $4$. This proves rank zero. Good reduction at $5,7$ gives group orders $4,8$ by direct counting, so the rational torsion order divides $4$ by prime-to-characteristic injectivity. There is only one rational point of order two. A point doubling to it would have $x^2=9$ by the duplication formula, and neither $x=3$ nor $x=-3$ gives a rational point. This proves the assertion and excludes all the stated powers of $3$.

There is an analogous exclusion for $K_{3^r}$, $r\ge1$. Here

$$
K_3=X_2^2-3Y_2^2\equiv1\bmod3.
$$

Every prime of $K_3$ is prime to $X_{2\cdot3^r}/X_6$, since the odd sum-of-powers quotient reduces to $3^{r-1}$ times a unit at primes where $\pi^{12g}$ and its conjugate are negatives of one another. Thus if $K_{3^r}$ is a square up to sign then $K_3$ is too, with positive sign by reduction modulo $8$. This would make both $1-Z^2$ and $1-4Z^2$ squares, say $T^2$ and $W^2$, with $Z=Y_2/P^2$ as above. Then

$$
(x,y)=(1/Z^2,TW/Z^3)
$$

lies on $y^2=x(x-1)(x-4)$, with $y\ne0$ since $T\ne0$ and $K_3\ne0$.

This curve has rank zero by the same descent formula. The only possible nontrivial class on the first curve is $2$, which would require $2M^4-5M^2N^2+2N^4$ square for coprime $M,N$. This is $2\bmod4$ if one is even and $7\bmod8$ otherwise. The partner has $B'=9$, giving at most four classes. Good reductions at $5,7$ both have order $8$, so the rational torsion order divides $8$. The three nonzero points of order two have no rational halves. Indeed translating any of their roots to zero and using duplication requires the translated $x$-coordinate squared to equal the translated linear coefficient. Those coefficients are $4,-3,12$ respectively, and the first gives $x=\pm2$, neither of which yields a rational point. Hence all rational points are killed by $2$, a contradiction.

## Removing the common angle

If rational $R,S$ satisfy $R\cos(2\phi)+S\sin(2\phi)=-1$, then $R^2+S^2-1$ is a rational square, by taking the perpendicular component. We apply this to the sum of the three signed cosines. Put $C_j=\cos(2j\theta)$ and $S_j=\sin(2j\theta)$.

### Full edges of opposite parity

The first two terms combine to $\pm 2S_n\sin(2\phi)$, and the third edge is even. The square just obtained is $4S_n(S_n\pm S_m)$. After clearing square denominators this says

$$
L_n\big(L_n\pm P^{2(n-m)}L_m\big)
$$

is a square. Its factors are coprime and nonzero. Nonvanishing also follows from the fact that $\pi/\bar\pi$ is not a root of unity, using the sum and difference of sines. Thus $L_n$ is a square up to sign. Even $n$ is impossible since $L_n=2 X_n L_{n/2}$, with $X_n$ odd and coprime to $L_{n/2}$, and $X_n$ cannot be a square up to sign. Odd $n$ in the claimed ranges were excluded above.

### Both full edges even

The first two terms now combine to $-2 C_n\cos(2\phi)$ and the square is $4C_n(C_n-C_m)$. Equivalently

$$
X_{2n}\big(X_{2n}-P^{2(n-m)}X_{2m}\big)
$$

is a square, again with both factors nonzero. A common prime of $X_{2n}$ and $X_{2m}$ would give $w^{2n}=w^{2m}=-1$, which requires $n,m$ both odd. If there is no common prime then $X_{2n}$ must be a square up to sign, already excluded. Thus $n,m$ are odd.

Write $(n+m)/2,(n-m)/2$ as $h,l$ in either order, choosing $h$ even and $l$ odd. They are coprime. The difference of cosines gives

$$
X_{2n}-P^{2(n-m)}X_{2m}=-2 Y_{2h}Y_{2l}.
$$

If $4\mid h$, the odd factor $X_h$ in $Y_{2h}=2X_hY_h$ is coprime to $Y_h,Y_{2l}$ and $X_{2n}$. Indeed $w^h=-1$ cannot coexist with $w^{2l}=1$ since $h$ is even and $\gcd(h,2l)=2$, or with $w^{2n}=-1$ since $h/2$ is even and $n$ odd. This again forces a forbidden square up to sign.

It remains that $h=2r$ with $r$ odd. Substitution gives the square condition

$$
-K_n K_r L_r L_l\quad\text{is a square},
$$

after removing the square $(2 X_2Y_2)^2$. The four factors are pairwise coprime. Indeed $\gcd(n,r)=\gcd(r,l)=1$, and $w^{2i}=-1$ and $w^{2j}=1$ are incompatible for odd $i,j$. Each $K$ is a positive square by its residue modulo $8$. This excludes $n=3^j$ for every $j\ge1$. Furthermore one of $L_r,L_l$ must be a negative square. For $n\le16$ this is impossible since both odd indices are smaller than $n=h+l$.

## Consequence for $D=p^a q$

For a primitive cuboid, both prime powers must occur in full in at least two denominators each. Indeed at least one edge is prime to the indicated prime and reduction of the sum of the edge squares modulo that prime rules out exactly one. Three full denominators are impossible since there are only two primitive representations up to order and signs. If there is a pure prime-power denominator, the [two-full-denominator theorem](two-full-denominators.md) or the [one-full-denominator theorem](one-full-denominator.md) applies, allowing the primes to exchange roles. Otherwise all three denominators contain $q$ and the pattern of this note applies. Thus no primitive perfect cuboid has $D=p^a q$ when the odd part of $a$ is at most $16$ or is a power of $3$.

For context see [Korec's work](https://www.dml.cz/handle/10338.dmlcz/132903) and the [AMRAL low-exponent analysis](https://amral.evemisslab.com/en/perfect-cuboid/papers/body-diagonal-factorization/). This is an informal mathematical argument for restricted families. No priority claim or formal verification is asserted.
