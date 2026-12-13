# Excluding body diagonals of the forms $p^3q^2$ and $p^3q^3$

**Theorem.** A primitive perfect cuboid cannot have integral body diagonal $D=p^3q^2$ or $D=p^3q^3$ for distinct primes $p,q$.

We use the [two-prime denominator gaps](two-prime-gaps.md), including its notation. The proof will also eliminate scaled exponent patterns. A denominator always means the reduced denominator of an edge divided by $D$.

## The two divisibility tests

Write $D=p^a q^b$. All cases under consideration have a full denominator $D$, so $p,q\equiv1\bmod4$. Choose Gaussian primes $\pi,\rho$ above $p,q$. Recall how the tests for two smaller exponents $0\le c<a$, $0\le d<b$ work. Align the Gaussian numerators of the two edges whose denominators contain $p^a$ at the same prime over $p$. The real part of the sum of the three squared numerators equals $-D^2$. Reduction at the conjugate prime, as in the linked proof, gives

$$
p^{2(a-c)}\mid \operatorname{Re}(\rho^{2j})\quad\text{or}\quad
p^{2(a-c)}\mid \operatorname{Im}(\rho^{2j}).
$$

The real part occurs for edges of the same parity and the imaginary part for opposite parities. Indeed in the Gaussian representation with unit $\epsilon$ the sign $\epsilon^2$ is positive for an odd edge and negative for an even one, since the squared prime powers and their conjugates have odd real and even imaginary parts. Equal signs give the sum of two conjugates after cancellation, opposite signs their difference.

* For denominators $(D,D,p^c q^d)$ we have $j=2b$.
* For denominators $(D,p^a q^d,p^c q^b)$ we have $j=b\pm d$.

There is a reciprocal test with $p,a,c$ exchanged with $q,b,d$. Writing $\rho^j=R+iS$, a real-part test forces $p^{2(a-c)}$ to divide one of $R\pm S$, and an imaginary-part test forces it to divide $R$ or $S$. This uses coprimality and opposite parity. In either case $p^{2(a-c)}<\sqrt2 q^{j/2}$.

## Two full denominators

Assume $a=3r$ and $c\le2r$. Put $P=p^r$, $Q=q^{b-d}$ and $x+iy=\pi^{2r}$, so $x^2+y^2=P^2$, $x$ is odd and $4\mid y$. We exclude equal parities when $Q^2\ge P^2/\sqrt{2}$ and opposite parities when $Q>P$.

For equal parity the reciprocal test forces $Q^2$ to divide a signed sum of the coordinates of $(x+iy)^3$. Factoring gives

$$
\operatorname{Re}(x+iy)^3\pm\operatorname{Im}(x+iy)^3
=(x\mp y)(P^2\pm4xy).
$$

Here and below a real or imaginary part of a power means taking the power first. A common odd prime of the two factors would divide $6y^2$ by setting $x=\pm y$. Hence $q$ cannot divide both, since $q\ge5$ and $\gcd(x,y)=1$. Also $|x\mp y|\le\sqrt2 P<Q^2$. Thus $Q^2$ divides $P^2\pm4xy$. The quotient is $1\bmod8$ and lies strictly between $-\sqrt2$ and $3\sqrt2$, forcing

$$
Q^2=P^2\pm4xy.
$$

But then $(x\mp y)^2,P^2,(x\pm y)^2,Q^2$ are four distinct squares in arithmetic progression, impossible by the [four-squares theorem](https://kconrad.math.uconn.edu/blurbs/ugradnumthy/4squarearithprog.pdf).

For opposite parity we also assume $Q>P$. This suffices in the applications below. Now $Q^2$ divides either $x(x^2-3y^2)$ or $y(3x^2-y^2)$. The factors in each product cannot share $q$, and the linear factor is too small. The quadratic factor divided by $Q^2$ would lie in $(-3,1)$ and be $1\bmod8$ in the first case, or lie in $(-1,3)$ and be $3\bmod8$ in the second. Both are impossible.

This proves the following two applications.

1. If $a=3r$, $c\le2r$ and $2d\le b$, the direct test gives $P^2\le p^{2(a-c)}<\sqrt2 q^b\le\sqrt2 Q^2$. With opposite parities the direct test uses a single coordinate, giving $P^2<q^b\le Q^2$.
2. If $a=3r$, $b=3s$, $c=2r$, $d=2s$, interchange the primes to arrange $Q=q^s>P$.

## One full denominator, one half exponent

Suppose $a=3r$, $c\le2r$, $2d\le b$ and put $P=p^r$. The reciprocal test gives

$$
q^{2(b-d)}<\sqrt2\,p^{(a+c)/2}\le\sqrt2\,P^{5/2}.
$$

If $2d<b$, the direct test then gives

$$
P^2<\sqrt2\,q^{(b+d)/2}
<2^{7/8} P^{15/8} q^{2d-b},
$$

impossible for $q\ge5$. If $2d=b$, write $Q=q^{b/2}$. Then $P^2$ is at most the prime power in the direct test, which divides a coordinate or signed sum of the coordinates of $\rho^{b/2}$ or its cube. Write $\rho^{b/2}=x+iy$, with $x^2+y^2=Q$. For the cube, the factorizations just used have $Q$ in place of $P^2$ and show that the prime power divides a linear or quadratic factor. No two factors of one product share $p\ge5$. All these factors are bounded in absolute value by $3Q$, so

$$
P^2\le3Q,\qquad Q^2<\sqrt2\,P^{5/2}.
$$

This gives $P^{3/2}<9\sqrt2$, leaving only $P=5$. Then $25/3\le Q<2^{1/4}5^{5/4}<9$, an interval containing no integer.

## Two auxiliary quartics

For nonzero integers $x,y$, put

$$
F(x,y)=x^4-10x^2y^2+5y^4.
$$

Neither $F(x,y)=z^2$ nor $F(x,y)=5z^2$ is possible over the rationals with $xy\ne0$. In fact put $t=x/y$, $w=z/y^2$. In the first case $(t^2,tw)$ lies on $E_1$ below. In the second case $(5t^2,25tw)$ lies on $E_2$.

$$
E_1:\ Y^2=X(X^2-10X+5),\qquad
E_2:\ Y^2=X(X^2-50X+125).
$$

Both curves have only $O,(0,0)$ over $\mathbb Q$. For the [2-isogeny descent formula](https://web.math.pmf.unizg.hr/~duje/pdf/section15-5.pdf#page=2), the first image consists of $1,5$ since negative $X$ is impossible, its square class is supported on the linear coefficient, and the point $(0,0)$ represents $5$. The partners, after scaling $X$ by $4$ and $Y$ by $8$, are

$$
Y^2=X(X^2+5X+5),\qquad
Y^2=X(X^2+25X+125).
$$

Their possible classes are $1,5,-1,-5$ and both contain $5$. Class $-1$ would require a square of the form

$$
-M^4+A M^2N^2-BN^4
$$

with coprime $M,N$ and $(A,B)=(5,5)$ or $(25,125)$. If $M,N$ are odd, the residues modulo $8$ are $7,3$ respectively. If exactly one is even the residue is $3$ or $7$ in either case. This excludes $-1$ and hence $-5$. The product of image sizes is $4=2^{2+\operatorname{rank}}$ in both descents.

Direct counts at the good primes $3,7,11$ give orders $2,6,8$ for $E_1$ and $6,10,8$ for $E_2$. Injectivity on torsion of order prime to the residue characteristic bounds the torsion order by $2$ in both cases. Thus neither curve has a rational point with $X>0$, proving the quartic exclusions.

## One full denominator, two thirds exponents

Now $a=3r$, $b=3s$, $c=2r$, $d=2s$. Put $P=p^r$, $Q=q^s$, arranging $P>Q$. The direct test uses $j=s$ or $5s$. The first is too small since $P^2>\sqrt{2Q}$. Write $\rho^s=x+iy$ with $x$ odd, $y$ even, choosing an associate if necessary. This does not change the alternatives of single coordinates or signed sums. We have $x^2+y^2=Q$.

The coordinates of $(x+iy)^5$ are $xF(x,y)$ and $yF(y,x)$. Their sum and difference are

$$
(x\pm y)(Q^2\pm4Qxy-16x^2y^2).
$$

If $p\ne5$ the factors in each product cannot share $p$, as reduction at a zero of the linear factor leaves $\pm5$ times a fourth power prime to $p$. If $p=5$ and $5$ divides the linear factor, the other factor has valuation exactly one there. For the single coordinates this follows from the formula for $F$. For the signed sums substitute $x=\mp y+5z$, obtaining $-20y^4\bmod 25$.

In fact in this last situation a factor $P^2$ in the product would force the linear factor to have magnitude at least $P^2/5$. Since it is at most $\sqrt{2Q}$ and $P>Q\ge5$, this is impossible. Hence $P^2$ divides the quartic factor.

For any such $x,y$, the values of $F(x,y)/Q^2$ and $F(y,x)/Q^2$ lie in $[-5/4,5]$, by evaluating $1-12u+16u^2$ for $0\le u\le1$. The two numerators are $1$ and $5\bmod8$ respectively. Divisibility by $P^2$ therefore forces the first quotient $F(x,y)/P^2$ to be $1$ and gives no possibility for the other. The square was already excluded. Thus the direct test must use a signed sum. Its quartic factor divided by $Q^2$ lies in $[-5,5/4]$, by using $|xy|\le Q/2$, and the factor itself is $1\bmod8$. It must equal $P^2$, so $P^2\le5Q^2/4$. Equality would force a rational square equal to $5/4$. Thus $Q^2>4P^2/5$.

The signed sum in the direct test means the two edges with full $p$-exponent have the same parity and so are both even. The two with full $q$-exponent therefore have opposite parities. The reciprocal test must use a single coordinate. The smaller index $r$ is impossible since $Q^2>4P^2/5>\sqrt P$. At index $5r$ the same splitting argument applies, even for $q=5$, since $Q^2/5>4P^2/25>\sqrt{2P}$ for $P\ge 5$.

Consequently $Q^2$ divides a quartic factor $F$ with argument pair of squared length $P$. The quotient lies strictly between $-25/16$ and $25/4$ and is $1$ or $5\bmod8$. It must be $1$ or $5$, contrary to the two quartic exclusions.

## Assembly

For a primitive cuboid each prime power in $D$ occurs in full in at least two denominators, by primitivity and reduction of the sum of the edge squares modulo the prime. Thus at least one denominator is full. Three are impossible by unique factorization, since there are only two primitive representations up to signs and order.

If two denominators are full and the third still contains a full prime power, apply [two full denominators](two-full-denominators.md) for a pure power and [common prime power](common-prime-phase.md) otherwise. The normalized exponent is then $2$ or $3$. In every remaining pattern $c<a$ and $d<b$. For $a=3,b=2$ we have $c\le2$, $d\le1$. For $a=b=3$, either one smaller exponent is at most $1$, so interchange the primes to obtain $c\le2,d\le1$, or $c=d=2$. These are exactly the cases proved above. $\square$

This is an informal mathematical proof for the stated families. For context see [Korec](https://www.dml.cz/handle/10338.dmlcz/132903) and the [AMRAL common-hypotenuse study](https://amral.evemisslab.com/en/perfect-cuboid/papers/body-diagonal-factorization/). No priority claim or formal verification is asserted.
