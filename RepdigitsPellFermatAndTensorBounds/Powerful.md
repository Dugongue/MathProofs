# Powerful values along moving progressions and Pell orbits

A single lower bound for the product of primes that occur exactly once gives two rather different algorithms. The first counts parameters of moving polynomial progressions, even when a multiplier can absorb simple prime factors. The second reduces a family of Pell problems to at most 86 tests per coordinate by inequalities alone and 43 with a finite check, uniformly in the discriminant. It also yields many exact orders modulo primes that increase on passing to the prime square.

These are written deductions conditional on the stated inequalities in OpenAI, [*The Erdős–Mollin–Walsh conjecture and gaps in powerful progressions*](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/The-Erdos-Mollin-Walsh-conjecture-and-gaps-in-powerful-progressions-December-14-2026/paper.pdf), December 14, 2026. They have not been formally checked or independently refereed. No finite search from that paper or separate abc hypothesis is needed.

## 1. A product with a moving multiplier

For a positive integer $z$, let $P(z)$ be the product of primes of valuation exactly one in $z$. Thus $P(z)=1$ characterizes powerful integers, including 1. Write $\chi=5/3-\sqrt{5/2}$. For coprime $N>D>0$ the input is

$$
 N^\chi < 2345 D^{5/3} P(N(N^2-D^2)). \tag{1}
$$

Indeed in Corollary 15.14 of the cited paper the extra factors on the left are at least one, and the three simple-prime products on the right multiply to at most twice the product in (1). Only the two neighbors can share a prime, necessarily 2. For $D=1$ this is exactly Theorem 1.2(ii), the only input used in Sections 2–4.

**Absorption bound.** Suppose $c>d>0$, $a\ne0$ are integers, $g=\gcd(c,d)$, and $Z=|a|c(c^2-d^2)$. Then

$$
 c^\chi g^{5/3-\chi}<2345 d^{5/3}\operatorname{rad}(|a|g)P(Z).
 \tag{2}
$$

Here the radical is the product of distinct prime divisors. Apply (1) to $N=c/g$, $D=d/g$. Each simple prime in the reduced product either divides $ag$ or stays simple in $Z$, since the omitted multiplier is $|a|g^3$. This proves (2). As $5/3-\chi>1$, we can discard the gcd at the cost of replacing the radical by $|a|$. This works even if common factors vary with the parameter.

**Counting theorem.** Take nonzero integer polynomials $C,D,A$ of degrees $m,e,b$, respectively, with dense binary coefficients. Let $B\ge1$ be binary. If

$$
 \delta=m\chi-5e/3-b>0,
$$

then counting all integers $t$ satisfying

$$
 |C(t)|>|D(t)|>0,\qquad A(t)\ne0,\qquad
 P\bigl(|A(t)C(t)(C(t)^2-D(t)^2)|\bigr)\le B
$$

belongs to $\#\mathrm P$. Existence belongs to NP. The same conclusions hold for the subfamily with all three terms $|C(t)|,|C(t)|\pm |D(t)|$ powerful, with any additional polynomial-time tests on the parameter and the factorizations. In particular $C=t^{20}+u$, $D=vt+w$ with $v\ne0$ and any nonzero constant multiplier qualify. The case $B=1$ permits the whole product to be powerful even if its factors fail separately.

*Proof.* Put $H$ equal to one plus the sum of all absolute coefficients. For $T=|t|>2H$, the leading term gives $|C(t)|\ge T^m/2$, while $|D(t)|\le HT^e$ and $|A(t)|\le HT^b$. Equation (2) gives $T^\delta<4690 B H^3$. To bound the exponent without numerical rounding, put $h=5(m-e)-3b$. Then $\delta=(2h-3m\sqrt{10})/6$. Its positivity implies $0<h\le5m$ and $4h^2-90m^2\ge1$. Rationalizing gives $\delta>1/(120m)$. Thus

$$
 T\le (4690 B H^3)^{120m}.
$$

The bound has polynomial bit length. Guess a unique fixed-width encoding of $t$ in this interval and its value's sorted prime factorization with exponents. Verify by deterministic polynomial-time primality testing and multiplication. Use canonical lengths and zero padding so exactly one accepting computation remains per valid integer. Additional factorizations are likewise unique. For the three-term condition use $A=1,B=1$ if no extra product constraint is desired. This proves the assertions.

This extends the fixed-step decision problem of *Radical deficiency, primorial Brocard and powerful triples under abc*, Theorem 4, and specializes the polynomial-value question in *m-full values of polynomials*, Theorem 1. All arguments required here are given above. For comparison, a fixed nonzero step $d$ and $|a|=1$, $B=1$ give $c<(2345 d^{5/3})^{12}$, since $\chi>1/12$. The result concerns counting parameters, with no hardness assertion.

## 2. A uniform cutoff in Pell sequences

Fix any nonsquare integer $d\ge2$. Write $\varepsilon=a+b\sqrt d$ for the least positive solution greater than 1 of norm one in $\mathbb Z[\sqrt d]$. Write

$$
 r_j+t_j\sqrt d=\varepsilon^j,\qquad j\ge1.
$$

These give all positive solutions of $r^2-dt^2=1$ by division by a power of the least unit. In particular $a\ge2$ and $\varepsilon\ge2+\sqrt3>3.73$.

**Uniform cutoff.** If every odd prime dividing $r_j$ has valuation at least two, then

$$
 j\le86,\qquad r_j<(4690 P(d))^{12}.
$$

Consequently all powerful first coordinates occur among $r_1,\ldots,r_{86}$, and all powerful second coordinates of even index occur among $t_2,t_4,\ldots,t_{172}$.

*Proof.* Apply (1) with $N=r_j,D=1$. Since $r_j^2-1=dt_j^2$, its simple prime factors divide $P(d)$. Thus

$$
 r_j^\chi<2345 P(r_j) P(d)\le4690 P(d).
$$

Use $d\le a^2-1<\varepsilon^2/4$ and $r_j>\varepsilon^j/2$. We obtain $\varepsilon^{j\chi-2}<(2345/2)2^\chi$. Since $171/2000<\chi<9/100$, the right side is less than 1250, whereas for $j\ge87$ the left side exceeds $(373/100)^{10877/2000}>1250$. These comparisons reduce to $2^9 2345^{100}<2500^{100}$ and $373^{10877}>1250^{2000}100^{10877}$. Finally $t_{2j}=2r_jt_j$ and $\gcd(r_j,t_j)=1$, so a simple odd prime of $r_j$ remains simple in $t_{2j}$. This proves both claims.

**Algorithm and certificates.** For each of the two lists, existence and every polynomial-time predicate of the exact count belong to $\mathrm{UP}\cap\mathrm{coUP}$. The count and the full list are polynomial-time computable with a factoring oracle. The potentially huge fundamental unit poses no difficulty.

Indeed set $L=(4690d)^{12}$. Enumerate convergents $p/q$ of $\sqrt d$ only until $q>L$. Every Pell solution with $r<L$ appears, since $|\sqrt d-r/t|=1/(t^2(\sqrt d+r/t))<1/(2t^2)$ and $r,t$ are coprime. This is Legendre's continued fraction criterion. Denominators grow at least as fast as Fibonacci numbers, and the ordinary square-root algorithm has polynomial bit cost here. For example, iterate complete quotients $(\sqrt d+u)/v$ starting at $(u,v)=(0,1)$ with digit $s=\lfloor(\lfloor\sqrt d\rfloor+u)/v\rfloor$ and new pair $(sv-u,(d-(sv-u)^2)/v)$. After the initial step these quotients have conjugate in $(-1,0)$ and value greater than 1, so $|u|<\sqrt d$ and $0<v<2\sqrt d$.

Retain norm-one solutions with $r<L$ in increasing order, truncating to the first 86. Test $r$ or $2rt$ for powerfulness. The latter yields the even-index point $(2r^2-1,2rt)$. A single list of canonical sorted prime factorizations certifies every outcome, including an empty output, with a unique valid certificate. Guessing this list and deciding the requested predicate or its complement gives both unambiguous machines.

The five-product question in *Powerful Pell coordinates: where abc first enters product systems* motivates this distinction. For positive integers, $z=x^2y^3$ is soluble exactly when $z$ is powerful, since every integer exponent at least two is $2u+3v$ with $u,v\ge0$. The three products $w=xy$, $W=w^2$, $z=Wy$ join the two squares of the Pell equation. The algorithm decides this system for $z=r$ at norm one, and for $z=t$ on its even-index suborbit. The odd-index second coordinates and the negative norm problem remain outside this argument.

## 3. Four complete small cases

For $d=2,3,5,6$ the lists below are exhaustive subject to (1). Each pair is (index, coordinate). The third column counts half-index candidates examined before applying the index cutoff.

| $d$ | $(a,b)$ | Tested | Powerful $r_j$ | Powerful $t_{2j}$ |
|---|---|---:|---|---|
| 2 | (3,2) | 62 | none | none |
| 3 | (2,1) | 87 | none | (2,4) |
| 5 | (9,4) | 42 | (1,9) | (2,72) |
| 6 | (5,2) | 53 | (2,49) | none |

The fundamental pairs can be checked by trying the smaller positive second coordinates. Here is the verification used for the table. It checks prime claims recursively by the Lucas criterion. For each prime power dividing $p-1$, a witness has order divisible by that whole power modulo $p$. Hence the unit group has size at least $p-1$, forcing primality. The bounded trial pass is only an early rejection using one certified simple odd divisor. Run with assertions enabled.

~~~python
from sympy import factorint
from functools import lru_cache
from math import prod,gcd
@lru_cache(None)
def prime(p):
    if p == 2: return True
    f = factors(p-1)
    return all(any(pow(a,p-1,p)==1 and gcd(pow(a,(p-1)//q,p)-1,p)==1
                   for a in range(2, min(p,1000))) for q in f)
def factors(n):
    f = {int(p):int(e) for p,e in factorint(n).items()}
    assert prod(p**e for p,e in f.items()) == n
    assert all(p>=2 and e>=1 and prime(p) for p,e in f.items())
    return f
for d,a,b in [(2,3,2),(3,2,1),(5,9,4),(6,5,2)]:
    r,t,j = 1,0,0
    while True:
        r,t,j = a*r+d*b*t,b*r+a*t,j+1
        if r >= (4690*d)**12: break
        if any(p>2 and e==1 and p<1000 and prime(int(p)) and r%(p*p)!=0
               and r%p==0 for p,e in factorint(r,limit=1000).items()):
            continue
        f = factors(r)
        if all(e>=2 for e in f.values()): print(d,'R',j,r)
        if all(p==2 or e>=2 for p,e in f.items()):
            if all(e>=2 for e in factors(2*r*t).values()):
                print(d,'T',2*j,2*r*t)
    print(d,'tested',j-1)
~~~

## 3a. Halving the uniform index bound

**Computational corollary.** Under (1) the cutoff 86 in Section 2 can be replaced by 43. In particular every powerful even-index second coordinate occurs by index 86. This improvement uses only 230 candidate pairs, independently of $d$.

Indeed if $44\le n\le86$ and $r_n$ has no simple odd factor, then Section 2 gives $\varepsilon^{n\chi-2}<1250$. Since $\varepsilon=a+\sqrt{a^2-1}>2a-1$ and $\chi>171/2000$, it follows that

$$
(2a-1)^{171n-4000}<1250^{2000}.
$$

For each $n$ the left side increases in $a$. The trace coordinate depends only on $a$ since $r_0=1,r_1=a$ and $r_{j+1}=2ar_j-r_{j-1}$ by the quadratic equation of the unit. Testing **every** integer $a\ge2$ satisfying the bound therefore suffices. Each of the 230 resulting coordinates has an odd prime divisor of multiplicity exactly one. The following check uses the recursive primality and factorization functions of Section 3. The two limited calls merely propose divisors, and every successful witness undergoes the same exact test.

~~~python
from itertools import count
checked=0
for n in range(86,43,-1):
    for a in count(2):
        if (2*a-1)**(171*n-4000) >= 1250**2000: break
        x,y=1,a
        for j in range(n-1): x,y=y,2*a*y-x
        for limit in (500, 50000, None):
            if any(p>2 and y%p==0 and y%(p*p)!=0 and prime(p)
                   for p in sorted(map(int,factorint(y,limit=limit)))
                   if limit is None or p<=limit):
                break
        else: raise AssertionError((a,n))
        checked+=1
assert checked == 230
~~~

## 4. Simple primitive factors on a set of positive density

In this section $\varepsilon$ may be **any** positive integral Pell unit greater than 1 of norm one. For an odd prime $p\nmid d$ measure its order in the units of $\mathbb F_p[X]/(X^2-d)$, using $a+bX$ for $\varepsilon$. Let $Q_n$ be the product of odd primes dividing $r_n$ exactly once at which this order is $4n$. Put $s(n)=\sum_{q\mid n,\ q\text{ odd prime}}1/q$.

**Order theorem.** Uniformly in the unit and discriminant,

$$
 n\ge800,\quad s(n)\le1/16\quad\Longrightarrow\quad
 Q_n>\varepsilon^{n/100}.
$$

Each prime counted is a primitive divisor of $t_{2n}$ of multiplicity one. The order modulo $p^2$ is $4np$. The eligible indices have lower natural density greater than $1/6$.

*Proof.* For an odd prime dividing $r_n$ we have $p\nmid d$ and $\varepsilon^{2n}=-1$ modulo $p$. Thus the order is $4k$ with $n/k$ odd. In this algebra, split or inert, a norm-one element of order two is $-1$ (in the split case the coordinates are reciprocal). If $k<n$, choose an odd prime $q\mid n/k$. Then $\varepsilon^{2n/q}=-1$, so $p\mid r_{n/q}$. Removing these divisors costs at most $\prod_{q\mid n,\,q\text{ odd prime}} r_{n/q}\le\varepsilon^{ns(n)}$. From (1),

$$
 Q_n\ge \frac{P(r_n)}{2\varepsilon^{ns(n)}}
 >\frac{\varepsilon^{n(\chi-s(n))-2}}{2345},
$$

using $P(d)\le d<\varepsilon^2/4$ and $2^\chi<2$. Now $\chi-1/16>1/50$, and $\varepsilon^{n/100-2}\ge(3.73)^6>2345$. This proves the bound.

For order $4n$, the first $m>0$ with $p\mid t_m$ is $2n$, since this is equivalent to $\varepsilon^{2m}=1$ modulo $p$. Simplicity follows from $t_{2n}=2r_nt_n$. Also $\varepsilon^{4n}-1=(\varepsilon^{2n}+1)(\varepsilon^{2n}-1)$ with first factor $2r_n\varepsilon^n$ and second a unit modulo $p$. Thus the order must grow modulo $p^2$, and the binomial theorem gives exactly the factor $p$.

To bound the density, restrict to $n$ coprime to $M=3\cdot5\cdot7\cdot11\cdot13$. Their density is $c=5760/15015$. The limiting sum of $s(n)$ over this set up to $x$, divided by $x$, is $c\sum_{q\ge17,\,q\text{ prime}}q^{-2}$. This follows by counting multiples of each fixed prime and bounding the tail by the full tail of the reciprocal squares. Even the sum over odd integers starting at 17 is at most $\tfrac12\int_{15}^\infty u^{-2}du=1/30$. Discarding indices with $s(n)>1/16$ leaves lower density at least $c(1-16/30)>1/6$.

In particular the number of distinct such order-lifting primes up to $X$ has lower limit after division by $\log X/\log\varepsilon$ at least $2688/15015$. Indeed use $n\le\log X/\log\varepsilon$, since $p\le r_n<\varepsilon^n$ and the orders distinguish the indices.

**Comparison.** Samin Riasat, [*On Primitive Divisor Multiplicities of Lucas Sequences*](https://arxiv.org/abs/2611.20650), obtains density one under rational abc for much more general Lucas sequences. The feature here is a numerical test on a single index and a uniform exponential lower bound using only (1). The conclusion gives no density-one assertion. All complexity statements use binary input and the deterministic primality theorem of Agrawal, Kayal and Saxena, *PRIMES is in P*, Annals of Mathematics 160 (2004), 781–793.
