# One join changes the cost of prescribing a denominator

Throughout, order means number of vertices. Let $\mathcal P$ denote disjoint unions of strong products of the complementary symplectic pair $G,H$ and the one-vertex graph. Let $\mathcal C$ allow also [perfect graph substitutions](Closure.md). The graph join adds every edge between its two sides.

## 1. Linear order for every denominator

**Theorem 1.** If $k\ge2$, every reduced rational $r$ of denominator $k$ with $r\ge63k+8$ occurs on $O(r)$ vertices. A single join of members of $\mathcal P$ suffices, together with isolated vertices. One more universal vertex gives diameter two. The order bound has optimal growth since any capacity is at most the order.

For prime $k>7$ the [prime obstruction](Denominators.md) requires capacity at least $k^2/2$ inside $\mathcal P$. Thus one join drops the cost from quadratic to linear. The [partition construction](Rational.md) has the smaller sufficient threshold $5k+1$ for unrestricted graphs, with a quadratic term in the order.

**Proof.** Write the fractional part as $u/k$, put $h=7k+u$, and $t=h/k$. Use the join with sides described by the polynomials

$$
P(X,Y)=(k+1)X+63k-h,\qquad Q(X,Y)=X+hY .
$$

Here integers denote isolated letters. By the [one-variable formula](Closure.md) the capacity is the minimum on $[7,9]$ of the maximum of $P(x,63/x)$ and $Q(x,63/x)$. At $t$ they agree at $63k+t$. The first increases and the second has negative derivative there. For $x<t$ the second is strictly larger than its value at $t$ by convexity. Thus the minimum is exactly $63k+t$. Add $r-63k-t$ isolated letters, a nonnegative integer. This adds the same constant to the minimum, and the order assertion follows from $h<8k$. $\square$

## 2. Interpolation using both coordinates

**Lemma.** Let $a,h$ be coprime positive integers with $7<t=h/a<9$. Write $b=h/\gcd(h,63)$, so $63/t$ has reduced denominator $b$. Fix $m\ge1$. Every reduced rational $r$ with denominator dividing $(ab)^m$ and

$$
r\ge 100(m+1)(a+h)9^m
$$

is realized by one join of members of $\mathcal P$ with isolated padding, on $O(r+(a+h)63^m)$ vertices.

**Proof.** The two denominators are coprime. By the Chinese remainder theorem write the target residue modulo one as a sum of residues of denominators dividing $a^m$ and $b^m$. For a reduced fraction $c/d$ every residue of denominator dividing $d^m$ has the form $\sum_{j=1}^m e_j(c/d)^j$ modulo one with $0\le e_j<d$. Indeed after multiplication by $d^m$ choose the digits from $m$ down to one, using invertibility of $c$ modulo $d$. For $d=1$ use zero digits.

This gives $D(X,Y)$ with pure powers from one to $m$, coefficients below $a$ on the $X$ side and below $b$ on the $Y$ side, realizing the target residue at $(t,63/t)$. Put $d(x)=D(x,63/x)$ and $s=t d'(t)$. Take

$$
\lambda=1+\lfloor |s|/h\rfloor,\qquad
\mu=1+\lfloor |s|/(63a)\rfloor,\qquad
L=\max(\lambda h,63a\mu).
$$

Use the join of the two expressions

$$
D+\lambda a X+L-\lambda h,\qquad
D+\mu h Y+L-63a\mu.
$$

At $t$ they both have value $d(t)+L$. Their derivatives in $\log x$ there have opposite strict signs, and the expressions are convex in $\log x$. Thus the minimum of their maximum occurs at $t$. We have $d(t)\le 2(a+h)9^m$, $|s|\le m d(t)$ and $L\le |s|+\max(h,63a)$. The assumed threshold allows isolated padding. The two copies of $D$ use $O((a+h)63^m)$ vertices and the additional contributions use $O(r)$, since $h/a$ lies between seven and nine. $\square$

Using $h=7a+1$ alone gives order $O(r+a63^m)$ and threshold $O((m+1)a9^m)$ for any denominator dividing $a^m$. This reduces the quadratic dependence on the base in the [stationary construction](Capacities.md).

## 3. A two-sided arithmetic criterion

For $k\ge2$ let

$$
D_m(k)=\prod_{p^e\parallel k}p^{\lceil e/m\rceil},\qquad
W_m(k)=\min_{AB=D_m(k),\ \gcd(A,B)=1}\max(A,B),
$$

and put

$$
Z(k)=\min_{m\ge1}\max(7^m,W_m(k)).
$$

The minimum exists since $7^m$ grows without bound.

**Theorem 2.** Every capacity $T$ of reduced denominator $k\ge2$ in $\mathcal C$ satisfies $T\ge Z(k)$. Conversely, for any $m\ge1$, all rationals of denominator $k$ above

$$
C(m+1)9^m W_m(k)\log^2(2W_m(k))
$$

occur by the single-join construction, for an absolute $C$. Thus there is an absolute $C'$ such that every rational of denominator $k$ above $Z(k)^{C'}$ occurs, even on at most $r+Z(k)^{C'}$ vertices after increasing $C'$ if necessary. This determines the order of the logarithm of the sufficient threshold up to absolute factors in this class.

**Lower bound.** Use the [minimum formula](Closure.md). At the minimizing point $t$, every active branch has the form $c+F(t)+H(63/t)$ for nonnegative integer coefficients and zero constant terms in $F,H$, after replacing $XY$ by $63$. All exponents have magnitude at most $m=\lfloor\log_7 T\rfloor$. Endpoint values are integers, as are constant branches, so we have an interior point and $m\ge1$.

Take a nonzero relation $P(t,63/t)=0$ given by the difference of two distinct active Laurent polynomials or the derivative of a single active one with respect to $\log x$. After collection it is a signed sum of a constant and pure positive powers of $X,Y$. Each coefficient has magnitude at most $T$. For a difference this follows from nonnegativity before subtraction. For a derivative use $j\le 7^j$ for each exponent $j\ge1$. Let $u,v$ be the absolute coefficients of the highest and lowest Laurent exponents, using the coefficients **before** replacing $Y$ by $63/X$.

After substitution and clearing negative exponents, the leading coefficient for $X$ has magnitude $u$ if the highest exponent is nonnegative. If all powers are negative, divide the polynomial in $Y$ by its lowest power first and then substitute $Y=63/X$ and clear powers of $X$. This also gives leading magnitude $u$. Thus $ut$ is an algebraic integer. By symmetry $v(63/t)$ is an algebraic integer. It follows that $\operatorname{lcm}(u^m,v^m)T$ is an algebraic integer and hence an integer since $T$ is rational. Each maximal prime power of $D_m(k)$ divides at least one of $u,v$. Assigning it wholly to that side gives $W_m(k)\le T$, as required.

**Upper bound.** Choose a minimizing split $A,B$ for $W=W_m(k)$. For each prime dividing both $63$ and $B$ multiply $B$ by that prime's full power in $63$. Call the result $B'$. Then $B'\le63B$ and $\gcd(A,B')=1$.

Take $U=C_0W\log^2(2W)$ for a sufficiently large absolute constant. Choose distinct primes $\ell_1,\ell_2$ not dividing $63AB$ such that

$$
U<A\ell_1<1.05U,\qquad
8U<B'\ell_2<8.1U .
$$

Indeed both prime intervals have fixed relative width and lower endpoints at least a fixed multiple of $C_0\log^2(2W)$. By the prime number theorem the number of choices in each eventually exceeds the $O(\log(2W))$ possible excluded primes plus one. A larger constant covers bounded $W$. Take $a=A\ell_1$ and $h=B'\ell_2$. These are coprime, $7<h/a<9$ and $B$ divides $h/\gcd(h,63)$. The lemma applies because $k\mid (AB)^m$. This proves the estimate. At a minimizer for $Z(k)$ both $m\le\log_7 Z(k)$ and $W_m(k)\le Z(k)$, proving the polynomial bounds. For the additive order estimate, the initial join costs $O((m+1)(a+h)63^m)$ before padding, and at most $r$ padding vertices are needed. $\square$

**Squarefree consequences.** For squarefree $k$ the split is independent of $m$. Writing $W=W_1(k)$, the necessary bound is $W$, the sufficient bound $O(W\log^2(2W))$. In particular when $k$ is the product of two comparable distinct primes the cost is between $\sqrt k$ and $O(\sqrt k\log^2 k)$. For a single prime the linear threshold of Theorem 1 matches the lower bound up to constants.

The [sum of prime-power blocks](Thresholds.md) can do much better for many distinct small primes, since it uses an additional supply of graphs beyond the fixed pair. The lower bound here concerns the substitution class only.
