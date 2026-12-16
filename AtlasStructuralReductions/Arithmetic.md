# Three simultaneous folds for quantitative Zaremba bounds

For a denominator $D>1$ write $K(D)$ for the smallest possible largest
digit of a canonical regular continued fraction of a reduced rational
strictly between zero and one with denominator $D$. This concerns
[ProofAtlas 458](https://www.proofatlas.ai/collaboration/zarembas-conjecture/).
[Shulga's radical bound](https://arxiv.org/abs/2310.09801) gives
$K(p^n)\le p-1$ for primes $p\ge5$. We give smaller explicit bounds
on families with unbounded odd parts of the exponent. These are partial
results. They do not establish an absolute bound for all denominators.

**Theorem.** For all $j,h\ge0$ one has
$$
 K\left(p^{(e\,2^{j+1}+1)2^h}\right)\le B
$$
for every row below and each listed $e$.

| $p$ | $e$ | $B$ |
|---|---|---|
| 11 | 5 | 7 |
| 13 | 2, 3, 4 | 7 |
| 17 | 2, 3, 4 | 8 |
| 19 | 2, 3, 4 | 9 |
| 23 | 2, 3, 4 | 11 |
| 29 | 2, 3 | 14 |
| 31 | 2, 3 | 15 |
| 37 | 2, 3 | 18 |
| 41 | 2, 3 | 20 |

Moreover, for **every sufficiently large prime** $p$, the theorem
holds with $B=(p-1)/2$ simultaneously for all integers
$1\le e\le p/(100\log p)$, with natural logarithm.

A separate **bound-five family** is
$$
 K\left(m\,3^{2^{j+1}-2}p^{2^{j+2}}\right)\le5
 \quad (p\in\{11,13\},\ m\in\{3,5,7,9,11\},\ j\ge0).
$$
In particular taking $p=m=11$ gives an unbounded odd exponent of
eleven.

## The invariant

Use an odd $q>1$ and a unit $b$ modulo $q$. For each of the three
numbers
$$
 x=\{4b/q\},\qquad y=\{b/q\},\qquad w=\{b/q+1/2\}
$$
take the canonical digit word $X,Y,W$ respectively, omitting the
initial zero. Here braces mean fractional part. The denominators
are $q,q,2q$. Assume each word has length at least four.
Write $L(U)$ for the last digit of a word and put
$$
 E(U)=
 \begin{cases}
 u_1 & u_1>1,\\
 1+u_2 & u_1=1 .
 \end{cases}
$$
This is the final digit of the canonicalized reversal. It is also
the first digit obtained by reflecting a fraction larger than $1/2$
about $1/2$.

The general operation is
$$
 q'=zq^2,\qquad
 b'=\frac{(2b+q)zq+\sigma}{2},\qquad z=2d+1,\quad \sigma=\pm1.
$$
The numerator is integral and coprime to $q'$. The new triple is
$$
 x'=x+2\sigma/(zq^2),\qquad
 y'=w+\sigma/(2zq^2),\qquad
 w'=y+\sigma/(2zq^2).
$$
These small changes stay in $(0,1)$ since the old fractions have
denominators $q,q,2q$ and $q\ge3$.

For a word $U$ representing $a/Q$, its product of digit matrices
$\left(\begin{smallmatrix}u&1\\1&0\end{smallmatrix}\right)$
has top row $(Q,R)$, first column $(Q,a)^T$, and determinant
$\delta_U=(-1)^{|U|}$. Thus $r_U=R/Q=[0;\operatorname{rev}U]$
and appending a complete quotient $T$ changes the value by
$$
 \frac{\delta_U}{Q^2(T+r_U)}.
$$
Replacing final digit $l$ by $l-1,1$ gives the alternative word
with the opposite determinant and reverse ratio $1-r_U$.

**Key identity.** We have
$$
 \delta_X=-\delta_W,\qquad r_X+r_W=\tfrac12.
$$
Indeed the two numerators $a$ of $x$ and $c$ of $w$ satisfy
$a\equiv 2c\pmod q$. Also $aR_X\equiv-\delta_X\pmod q$ and
$cR_W\equiv-\delta_W\pmod {2q}$, using $R$ for the integer entry.
Consequently $R_W\equiv 2\delta_X\delta_W R_X\pmod q$.
Both $R_W$ and $2R_X$ lie strictly between zero and $q$, since
canonical words of length at least four have reverse ratios below
$1/2$. The former integer is odd and the latter even, so they
sum to $q$ and the determinants are opposite.

## Word rules

Always choose $\sigma=\delta_X$. Let $U^-$ mean removal of the
last digit and let $\widehat U$ mean the alternative word.
Reversal is denoted by $U^R$. Each list below is concatenated,
then a terminal $a,1$ is replaced by $a+1$ when necessary.

* For $x'$ append $z/2-r_X=d+r_W$ to $X$, giving
  $X,d,W^R$. If $d=0$ this joins $L(X)$ and $L(W)$ into their sum.
* For $y'$ append $z/2-(1-r_W)=d-r_X$ to $\widehat W$.
  If $d\ge1$ this gives
  $\widehat W,d-1,1,L(X)-1,(X^-)^R$.
  When $d=1$ the central $1,0,1$ becomes $2$.
  When $d=0$ use instead
  $$
   W^-,L(W)-2,1,L(X)-2,(X^-)^R.
  $$
  For this last identity the appended complete quotient is
  $-r_X$. The final $1$ of $\widehat W$ followed by that
  quotient becomes $1-1/r_X$. Writing $1/r_X=L(X)+s$,
  the remaining tail after $W^-$ is
  $L(W)-1-1/(L(X)-1+s)$, which is precisely the displayed rule.
* For $w'$ the change relative to $y$ uses multiplier $2z$.
  When $\sigma=\delta_Y$ the list is
  $Y,2z-1,1,L(Y)-1,(Y^-)^R$.
  Otherwise it is $\widehat Y,2z-1,Y^R$.

All zero mergers use $[a;0,b,\ldots]=[a+b;\ldots]$.
For $d=0$ in the second rule there may be one zero if exactly
one last digit is two. Both cannot be two by the key identity.
The zero merges the adjacent $1$ into a neighboring digit from
the old word, increasing that digit by one. Since the old words
had length at least four, these mergers leave the first two and
the final two original positions at the outer ends untouched
before terminal canonicalization. All new words have length at
least four. In the order $X,Y,W$ the new endpoint data are
$$
 E'=(E(X),E(W),E(Y)),\qquad L'=(E(W),E(X),E(Y)).
$$

## Closing the induction

For the table require all digits at most $B$, all $E$ values
between $3$ and $B-1$, and
$$
 L(X),L(W)\ge3,\qquad
 L(X)+L(W)\le B,\qquad E(Y)+E(W)\le B.
$$
The rules with $z=1$ preserve every condition. In particular, the
only merged large digit is $L(X)+L(W)$ and the new sum of the
relevant last digits is $E(Y)+E(W)$. After $j$ such steps from
$q=p^e$ use $z=p$ and keep only $X'$. Its middle digit is
$(p-1)/2\le B$ and its denominator is the required odd power.
If its first digit is one, reflect the value to make its first
digit $E(X)$. Both endpoints are now at least two and below $B$.
The usual squaring fold from a word $U$ is
$U^-,L(U)+1,L(U)-1,(U^-)^R$. It has denominator $Q^2$, by appending
$1-r_U$ and merging the zero. The new endpoints both equal the
old first digit, so this step can be repeated $h$ times.

For the bound-five statement require all digits and $E$ values
at most five. Iterate $z=3$ instead, which preserves these bounds
since $2z-1=5$. The initial seeds $(q,b)$ are $(121,23)$ and
$(169,35)$. After $j$ steps the denominator is
$3^{2^j-1}p^{2^{j+1}}$. Use $z=m$ once and keep only $X'$.
Its middle digit is at most five.

## Uniform seeds by counting

Here is a simple finite estimate for arbitrary odd $q$. Among
reduced numerators modulo $Q$, at most
$$
 \frac{2Q(1+\log Q)}{H}
$$
have any digit at least $H\ge2$. Indeed the convergent preceding
such a digit has denominator $r\ge1$ and numerator $s$ satisfying
$0<|ar-Qs|\le Q/(Hr)$ by the complete quotient formula. This
includes $0/1$ before a large first digit. For each $r\le Q/H$ put
$g=\gcd(Q,r)$. The possible nonzero absolute differences are
multiples of $g$ and for each sign and each difference there are
at most $g$ possible numerators modulo $Q$. Summing $2Q/(Hr)$
over $r$ proves the estimate.

The maps from units $b\bmod q$ to the numerators of $x,y,w$
in their respective moduli are injective. Thus if
$$
 H=\left\lfloor \min(B/2,q^{1/4})\right\rfloor\ge3,\qquad
 \varphi(q)>\frac{8q(1+\log(2q))}{H},
$$
a seed exists with all digits below $H$. We additionally impose
$H^4<q$. Then its words have length at least five, since at most
four digits smaller than $H$ give denominator at most $H^4$ by
the continuant recurrence.
All $E$ values are at most $H$. The preceding squaring induction
works also for these seeds, allowing $E$ values and last digits
equal to two. The initial last-digit sum is at most $2H$ and
subsequent sums are at most $2H$. Each possible zero merger in
the $y'$ rule increases a digit by at most one. To see that these
increases cannot accumulate at one position, observe that the
affected digit is the penultimate digit of $W$ or $X$. After one
step, penultimate digits of all words come from the second or
third digits of the old words, according as terminal canonicalization
was unnecessary or necessary. Starting with length at least five
ensures that the first three digits stay unchanged up to the swap
of $Y,W$. Thus these penultimate digits remain below $H$. The final $X'$ step and reflection use at most $B$ whenever
$(p-1)/2\le B$ and $H<B$.

Take $q=p^e$, $B=(p-1)/2$ and $H$ as above. Then $H^4<q$
since either $e<4$ and $q$ is not a fourth power, or $e\ge4$
and $H<p$. For $1\le e\le3$ the right side of the seed inequality
divided by $q$ tends to zero. For $4\le e\le p/(100\log p)$ it
is at most $(8+8\log 2+8p/100)/\lfloor(p-1)/4\rfloor$, whose
limit is $0.32$. Both estimates are eventually below
$\varphi(q)/q=1-1/p$. This proves the uniform assertion.

## Exact finite checks

The following Python code checks every seed and the endpoint
constraints. It also checks sample iterations directly by the
Euclidean algorithm. The word identities give the infinite extension.

~~~python
from math import gcd

def digits(a,q):
    a %= q
    assert gcd(a,q)==1
    out = []
    while a:
        c,r = divmod(q,a)
        out.append(c)
        a,q = r,a
    return out

def words(b,q):
    return digits(4*b,q),digits(b,q),digits(2*b+q,2*q)

def E(u):
    return u[0] if u[0]>1 else u[1]+1

def advance(b,q,z):
    x,y,w = words(b,q)
    sigma = (-1)**len(x)
    return ((2*b+q)*q*z+sigma)//2, z*q*q

def check(b,q,B,z):
    x,y,w = words(b,q)
    assert min(map(len,(x,y,w)))>=4
    assert max(map(max,(x,y,w)))<=B
    if z==1:
        assert 3<=min(map(E,(x,y,w))) and max(map(E,(x,y,w)))<B
        assert min(x[-1],w[-1])>=3
        assert x[-1]+w[-1]<=B and E(y)+E(w)<=B
    else:
        assert z==3 and max(map(E,(x,y,w)))<=5

seeds = {
    11:{5:32982},
    13:{2:35,3:451,4:5896},
    17:{2:59,3:881,4:14982},
    19:{2:66,3:1267,4:23371},
    23:{2:93,3:2140,4:49178},
    29:{2:152,3:4275},
    31:{2:168,3:5174},
    37:{2:240,3:8737},
    41:{2:289,3:11851},
}

for p,items in seeds.items():
    B = max(7,p//2)
    for e,b in items.items():
        q = p**e
        for j in range(5):
            check(b,q,B,1)
            f,Q = advance(b,q,p)
            assert Q==p**(e*2**(j+1)+1)
            u = digits(4*f,Q)
            assert max(u)<=B
            if u[0]==1:
                u = [u[1]+1]+u[2:]
            for _ in range(3):
                u = u[:-1]+[u[-1]+1,u[-1]-1]+u[-2::-1]
                r,s = 0,1
                for c in u:
                    r,s = s,r+c*s
                Q *= Q
                assert s==Q and max(u)<=B
            b,q = advance(b,q,1)

for p,b in [(11,23),(13,35)]:
    q = p**2
    for j in range(5):
        check(b,q,5,3)
        for m in range(3,12,2):
            f,Q = advance(b,q,m)
            assert Q==m*3**(2**(j+1)-2)*p**(2**(j+2))
            assert max(digits(4*f,Q))<=5
        b,q = advance(b,q,3)
~~~
