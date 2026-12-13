# Two primes in the cofactor of a dominant prime power

**Theorem.** Let $p^k>m$ where $p$ is prime, $k\ge 1$, $p\nmid m$, and $m$ has at most two distinct prime divisors. No primitive perfect cuboid has a normalized edge $N=p^k m$ for which the prime $p$ occurs on just one side of each of the three associated factor pairs. In particular **if $p>m$, there is no such normalized edge**, without any hypothesis on the pairs.

Here $N=a/\gcd(a,2)$ for an edge $a$. For the other edges $b,c$ and their face diagonal $d$, the pairs are $(h_i+i)/g,(h_i-i)/g$ where $g=\gcd(a,2)$, $i=b,c,d$, $h_i^2=a^2+i^2$. A prime dividing $N$ occurs on both sides exactly when it divides $i$.

For instance, all normalized edges $p^k 5^s 13^t$ with $s,t\ge1$ and $p>5^s13^t$ are excluded. This includes primes within the interval $(m,\sqrt{2}m)$ where the size bound alone leaves the first power of $p$ undecided.

The proof is elementary and applies without a cutoff on the exponents. It uses the factor identities from [Prime powers on an edge](PrimePowerEdges.md) and [Prime support and the dominant prime](PrimeSupport.md).

## Two facts about Pell equations

We give the details of the prime support arguments used below. In $R=\mathbb Z[\sqrt D]$ for a nonsquare positive integer $D$, write $\bar z$ for conjugation. For positive norm-one units $z$ write $x_j=(z^j+z^{-j})/2$.

We will use this elementary lifting observation. Suppose $\beta+1=\ell^e u$ in $R$ for a prime $\ell$, $e\ge1$, with $u$ a unit modulo $\ell$. For odd $h$ the exact power of $\ell$ dividing $\beta^h+1$ in $R$ is $\ell^{e+v_\ell(h)}$. Indeed an odd power prime to $\ell$ preserves the exponent and the unit property by the binomial expansion about $-1$. For odd $\ell$, raising to $\ell$ increases the exponent by one with unit leading coefficient after division, since all terms beyond the linear one are divisible by $\ell^{e+2}$. Divisibility of a rational integer in $R$ is ordinary divisibility, by the basis $1,\sqrt D$.

**Lemma 1.** If $1<F<G$ are integers and $(F^2-1)(G^2-1)$ is a square, then some prime divisor of $G$ does not divide $F$.

*Proof.* Write $F^2-1=D f^2$, $G^2-1=D g^2$ with the same squarefree $D>1$. The positive norm-one units greater than 1 in $R$ are powers of the least such unit $z$. Indeed the integer part $(z+z^{-1})/2$ increases strictly for $z>1$, and division by a suitable power leaves a unit in $[1,z)$. Thus $F=x_r$, $G=x_s$ for $0<r<s$. Set $t=\gcd(r,s)$ and $h=s/t$.

Suppose every prime of $G$ divides $F$. If an odd prime $\ell$ divides both, then $z^{2r}=z^{2s}=-1$ modulo $\ell$. Raising to the powers $s/t$ and $r/t$ shows that those two coprime integers are both odd. Bézout then gives $z^{2t}=-1$ modulo $\ell$, hence $\ell\mid x_t$. If 2 divides both, the recurrence $x_{j+2}=2x_1x_{j+1}-x_j$ with $x_0=1$ gives $r,s$ odd and $x_1,x_t$ even. In all cases $h$ is odd, so $h\ge3$.

For every $\ell\mid G$ apply the lifting observation to $\beta=z^{2t}$, using $\beta+1=2x_tz^t$. Since $\beta^h+1=2Gz^s$, we get $v_\ell(G)=v_\ell(x_t)+v_\ell(h)$. Thus $G\mid h x_t$. But $Z=z^t\ge 2+\sqrt3$ gives $G>Z^h/2> hZ>h x_t$ for $h\ge3$, a contradiction. $\square$

**Lemma 2.** If $W$ is a prime power and $s,T>1$ are integers then $W^2-(s^2+1)T^2=-1$ is impossible.

*Proof.* In $\mathbb Z[\sqrt{s^2+1}]$ the least positive unit greater than 1 of either norm is $z=s+\sqrt{s^2+1}$. Indeed such a unit has positive integral coefficients $x,y$ with $y\ge1$ and $x^2\ge(s^2+1)y^2-1\ge s^2$. Division as above gives $W+T\sqrt{s^2+1}=z^h$ with $h\ge3$ odd. Then $2W=z^h-z^{-h}$. The quotient

$$
W/s=(z^h-z^{-h})/(z-z^{-1})=z^{h-1}+z^{h-3}+\cdots+z^{1-h}
$$

is a rational integer by conjugation. It is greater than $h$ since opposite exponents contribute more than 2. As $s>1$ divides the prime power $W$, both are powers of one prime $\ell$. Apply the lifting observation with $\beta=-z^2$ and $\beta+1=-2sz$. We get $v_\ell(W)=v_\ell(s)+v_\ell(h)$, contradicting $W/s>h$. $\square$

## The integer triple forced by dominance

Set $Y=p^{2k}>m^2$. For an unsplit prime the three pairs have entries $Yu_i,v_i$ with $u_iv_i=m^2$. Thus $2i/g=|Yu_i-v_i|$. The proof in the dominant-prime section of [Prime support](PrimeSupport.md) uses $p>m$ only to force an unsplit prime and $Y>m^2$. It gives, after interchanging $b,c$ if needed,

$$
1<U=u_b<V=u_c<W=u_d,\qquad U^2+V^2=W^2+1,
$$

$$
B=(m^2/U)^2+(m^2/V)^2-(m^2/W)^2=Y(2m^2-Y).
$$

Here $U=1$ would give $V=W$. Each prime of $m^2/W$ is $1$ modulo $4$. We also have

$$
\gcd(U,V,W)=1,\qquad \operatorname{lcm}(U,V,W)=m^2.
$$

The first equality follows from the equation with constant 1. For the second, if a prime dividing $m$ occurs to less than its full exponent in $m^2$ in all three entries, it divides $B$, whereas $B\equiv -Y^2$ modulo that prime. Also $W<\sqrt2 V$, so $V$ cannot divide $W$.

If $m$ has at most one prime factor, three divisors larger than 1 cannot have gcd 1. Let the primes of $m$ be $q,r$.

## Case 1. The largest entry has both primes

Write $W=q^a r^b$ with $a,b>0$. Since the gcd is 1, relabel the primes so $U=q^c$, $V=r^d$. We have $b<d$ since $V\nmid W$, so $V$ is a square by the lcm formula.

If $c\le a$ then $U^2\mid V^2-1$. Since $\gcd(V-1,V+1)\le2$, the prime power $U^2$ is at most $V+1$ for odd $q$, or at most $2(V+1)$ for $q=2$. But $U^2=W^2-V^2+1\ge2(V+1)$. Equality for $q=2$ gives $V=2^{2c-1}-1$ with $c\ge2$, impossible for a square modulo 8.

Thus $c>a$, so $q,r$ both divide $m^2/W$ and are odd. Now $q^{2a}\mid V^2-1$, $r^{2b}\mid U^2-1$, giving

$$
W^2\le(V+1)(U+1)<U^2+V^2-1=W^2.
$$

The strict inequality follows from $U\ge2$ and $V\ge3$.

## Case 2. The largest entry is a prime power

Write $W=q^a$. At least one of $U,V$ is a power of $r$, by the gcd formula. If $U\mid V$ set $s=V/U>1$. Then $W^2-(s^2+1)U^2=-1$, impossible by Lemma 2.

If both $U,V$ are prime powers and $U\nmid V$, then $V$ cannot be a power of $q$ because $V\nmid W$. Thus $U$ is a power of $q$ dividing $W$, and $V$ is a power of $r$ with full exponent in $m^2$. The argument for $U^2\mid V^2-1$ in Case 1 applies again.

It remains that one of $U,V$, say $L$, is a power of $r$, and the other, $H$, has both prime factors. Its $q$-exponent is strictly smaller than $a$ since $H<W$. Its $r$-exponent is strictly smaller than that of $L$, since otherwise $L\mid H$ would imply $U\mid V$. Therefore $m^2=LW$, and $K=LW/H$ has precisely the same two prime factors as $H$.

The equations for the triple now give

$$
B=K^2+W^2-L^2=K^2+H^2-1,\qquad
(Y-m^2)^2=m^4-B=(H^2-1)(K^2-1).
$$

If $H\ne K$, this contradicts Lemma 1. If $H=K$ then $H^2=LW$, so $W^2-LW=L^2-1$. Both $W,L$ are squares because they are coprime with square product. The prime power $W>L$ divides $(L-1)(L+1)$. For odd $q$ this forces $W=L+1$, impossible for squares. For $q=2$, $L$ is an odd square greater than 1, so $L+1$ is twice an odd integer. Thus $W/2$ divides $L-1$ and $L-1=W/2$. Substitution of $W=2L-2$ gives $(L-1)(L-5)=0$, again impossible. This finishes the proof.
