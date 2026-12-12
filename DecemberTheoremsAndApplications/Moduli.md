# Which finite tests can see an obstruction?

The [two-prime argument](TwoPrimes.md) gives a system soluble modulo every odd prime power but insoluble modulo 203. Here is an exact classification of the moduli for a family containing that example. It also shows that **no prescribed finite list of odd primes suffices across the family**, even when mixing those primes at arbitrary depths. The proof uses only arithmetic of orders and the Chinese remainder theorem, independently of the general decision algorithm.

## The classification

Let $D\ge1$, $a=4^D$ and $Y=a^x$. Ask for an integer $x$ with
$$
 x(2x-1)=0,\qquad Y^2=1+2(a-1)x,\qquad (2x-1)(Y+1)=0.
$$
The sole integer candidate $x=0$ fails the last equation. The formal variety in $(x,Y)$ is zero-dimensional. It satisfies the projection condition of the general result.

For an odd prime $p$ put $N_p=\operatorname{ord}_p(a)$. Given an odd modulus $m$, form
$$
 A=\operatorname{lcm}_{p^h\parallel m,\ N_p\ {\rm odd}}(p^h N_p),\qquad
 B=\operatorname{lcm}_{q^k\parallel m,\ N_q\ {\rm even}}(q^k N_q),
$$
with empty lcm equal to one. The congruences have a simultaneous solution precisely when both tests pass.

* All primes in the second group have the same $v_2(N_q)$, vacuously so if empty.
* $\gcd(A,B)=1$.

In particular every failure has a witness supported on two distinct primes already at depth one.

**Proof.** Modulo $p^h$ the first equation forces either $x=0$ or $2x=1$ since the two factors are coprime. In the first case the remaining test is $a^x=-1$, forcing even $N_p$. In the second it is $a^{2x-1}=1$, forcing odd $N_p$. The order modulo $p^h$ equals $N_p$ times a divisor of $p^{h-1}$ by reduction on unit groups. Consequently the odd-order branch is exactly $2x\equiv1\bmod p^h N_p$. The even-order branch is exactly
$$
 x\equiv0\bmod p^h,\qquad x\equiv N_p/2\bmod N_p.
$$
For sufficiency in the latter case the order modulo $p^h$ divides $2x$ and reduction modulo $p$ selects the negative square root of one.

Combine the odd-order branches into $2x\equiv1\bmod A$. The even-order branches require divisibility by the whole odd part of $B$, and for each $q$ they require $v_2(x)=v_2(N_q)-1$. These requirements are compatible exactly under the two displayed tests by the Chinese remainder theorem. Each violation involves two primes, and increasing exponents changes neither the prime supports nor the required valuations.

For $D=1$ the orders at 7 and 29 are 3 and 14. The two local requirements are $x\equiv11\bmod21$ and $x\equiv203\bmod406$. Their disagreement modulo 7 proves failure. Exhaustively checking $0\le x<1218$, a common period, gives the same conclusion.

## Escaping any finite list

Given a finite list of odd primes, choose $D$ a common multiple of their orders of 4. Then all their $N_p$ equal one. Every modulus supported there passes, including arbitrary combinations of prime powers.

Yet for every fixed $D$ there are infinitely many obstructing pairs outside any prescribed finite list. Choose a prime $p\equiv3\bmod4$ larger than $a+1$ and all primes on the list. Such primes are unbounded by the usual argument with four times a product minus one. Since $a$ is a square, $N_p$ divides the odd number $(p-1)/2$. Take any prime divisor $q$ of
$$
 (a^p+1)/(a+1)=a^{p-1}-a^{p-2}+\cdots-a+1.
$$
This integer is odd and greater than one. Its gcd with $a+1$ divides $p$ by evaluation at $-1$, hence is one. Thus $a^p\equiv-1\bmod q$ but $a\not\equiv-1\bmod q$. It follows that $N_q=2p$, so $q>p$. The second group now forces divisibility of $x$ by $p$ and the first forbids it. This gives an explicit way to find fresh pairs without a bound from analytic number theory.
