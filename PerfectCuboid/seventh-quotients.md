# The second cubic at index seven

**Theorem.** Suppose $x,y$ are nonzero rational numbers and

$$
J(x,y)=x^6-21x^4y^2+35x^2y^4-7y^6.
$$

Then $J(x,y)$ cannot be $-7$ times a rational square.

Together with the [first cubic at index seven](IndexSeven.md) this extends the [final coordinate quotient restrictions](final-quotients.md) to the prime seven. The resulting exclusions for a primitive perfect cuboid with body diagonal $p^a q^b$, for distinct primes $p,q$, include the following.

| $b$ | Excluded $a$ |
|---|---|
| $2$ | $2,3,4,5,6,7,8,11,13,14$ |
| $3$ | $3,4,5,6,7,8,11,13,14,17,26$ |
| $4$ | $6,7,11,13,14$ |
| $5$ | $6$ |

## A second descent in the cyclic cubic field

If $J(x,y)=-7z^2$, then $(X,Y)=((y/x)^2,z/x^3)$ is an affine rational point on

$$
E\colon\quad Y^2=F(X)=X^3-5X^2+3X-1/7.
$$

We prove $E(\mathbb Q)=\{O\}$. Use the field $K=\mathbb Q(\theta)$ from [the first cubic](IndexSeven.md), with $f(\theta)=0$ for $f(t)=t^3-6t^2+5t-1$. Recall that the integer ring is $\mathbb Z[\theta]$, all ideals are principal, the three embeddings are real, and units modulo squares are distinguished by their signs. As there, order the embeddings by increasing values of $\theta$. In fact the roots lie in $(3/10,31/100),(1/2,1),(1,6)$ by sign changes.

Put $\lambda=(4\theta-1)^{-1}$. Substitution shows $F(\lambda)=0$, so $F$ is irreducible. The three values of $\lambda$ are positive and decreasing. Suppose $(X,Y)$ is an affine rational point. At $7$, the valuation of $X$ must be negative, since otherwise $v_7(F(X))=-1$. At any prime where $X$ has negative valuation, the leading term dominates, so that valuation is even. Write $X=A/B^2$ in lowest terms, with $7\mid B$. Then $C=YB^3$ is an integer and

$$
\gamma=A-B^2\lambda,\qquad
N(\gamma)=C^2=A^3-5A^2B^2+3AB^4-B^6/7
$$

give an algebraic integer and its norm. Indeed $7\lambda$ is integral by the equation for $\lambda$, and the norm is prime to $B$.

The prime two is inert by irreducibility of $f$ modulo two. At every odd prime dividing $C$, any prime ideal dividing $\gamma$ fixes the residue of $\lambda$ at $A/B^2$ and hence that of $\theta$ at $(1+1/\lambda)/4$. Here the residue of $\lambda$ is nonzero since $(4\theta-1)\lambda=1$ and the prime is away from $7$. Thus only one prime ideal can occur over this prime and it has residue degree one, using the integral basis $1,\theta,\theta^2$. The norm is square, so each such exponent is even. The exponent over two is even as well, since the residue degree is three. Therefore $\gamma$ is a square times a unit.

The signs of $\gamma$ are $+++$ or $--+$ by the order of the roots and positivity of the norm. For $--+$ use the unit

$$
\varepsilon=1-2\theta',\qquad \theta'=-4+16\theta-3\theta^2 .
$$

In fact $f(\theta')=0$ by substitution, and the first embedding sends $\theta'$ into $(1/2,1)$ by the root bounds. Thus $\theta'$ cycles the roots, giving the asserted signs for this conjugate of the unit $1-2\theta$. Consequently either $\gamma$ or $\varepsilon\gamma$ is a square.

## The local test at two

We exclude the second case. Work locally at two. Since $\lambda\equiv-1\bmod4$, if $A+B^2$ is odd then $\gamma$ is congruent to an odd rational integer modulo four. The norm is a square so this integer is $1\bmod4$. But $\varepsilon\equiv1+2\theta^2$ is not a square modulo four. In the integral basis the list of all square residues is

$$
(0,0,0),(0,0,1),(0,1,0),(1,0,0),
(1,2,1),(1,3,2),(2,3,3),(3,3,1),
$$

obtained by squaring the eight triples of zeros and ones.

Otherwise $A,B$ are both odd and $X$ is a 2-adic unit. If $X\equiv1\bmod4$ then $X-\lambda$ has valuation one at two, impossible. Write $X=4t-1$. Now

$$
\frac{\gamma}{4B^2}=\frac{X-\lambda}{4}=t+\frac{\theta}{1-4\theta}\equiv t+\theta\bmod4 .
$$

By the same list, $(1+2\theta^2)(t+\theta)$ can be square modulo four only when $t\equiv3\bmod4$. But then

$$
\frac{F(4t-1)}{64}=t^3-2t^2+t-1/7
\equiv5\bmod8 ,
$$

impossible for a rational square. This excludes $\varepsilon\gamma$ being a square in all cases.

Thus $X-\lambda$ is a square in $K$. By taking conjugate square roots with product $-Y$, the [halving formula](https://arxiv.org/abs/2302.00568) used in the first cubic gives a rational half of $(X,Y)$. So $E(\mathbb Q)=2E(\mathbb Q)$, and finite generation gives rank zero. The discriminant of $F$ is $4096/49$. At the good primes $5,13$, direct counts give orders $5,8$ respectively. By prime-to-characteristic injectivity under good reduction the torsion is trivial. This proves the theorem. $\square$

## Coordinate restrictions

For the lemma on $S(F_j)$ in [final quotients](final-quotients.md), the ratio $j/g$ must now be prime to $7$ as well. Indeed if $7\mid j/g$, put $t=j/7$, $x=X_t,y=Y_t$. The same last-step argument makes $F_j/F_t$ a square up to sign and possibly a factor of seven. For the real quotient this is $J(x,y)$, which is $1\bmod8$, so the only possibilities are a square and $-7$ times a square. For the imaginary quotient it is $-J(y,x)$, which is $7\bmod8$, giving the same possibilities for $J(y,x)$. Both are excluded by the two cubic descents, since $x^2+y^2=p^{2t}$ is square as required for the first.

Hence for two full denominators the reduced denominators $\alpha,\beta$ of $c/a,d/b$ must have equal valuations at $2,3,5,7$. For one full denominator neither of $J,K$ in the [one-full test](final-quotients.md) can be divisible by $3,4,5,7$.

## Diagonal table

Here is the complete calculation for the table. Primitivity requires at least one full denominator and three are impossible as in [final quotients](final-quotients.md). Pure prime powers are covered by [one full denominator](one-full-denominator.md) and [two full denominators](two-full-denominators.md). The [small-index proof](small-index-descent.md) handles $D,D,p^c q^b$ and its transpose since the exponents are at most $46$.

For the two remaining patterns with $0<c<a,0<d<b$, first discard the [cubic cases](cubic-diagonals.md) and then apply the restrictions just proved. For two full denominators the [half-exponent exclusion](two-prime-gaps.md) also applies. For one full denominator use the size inequality of [final quotients](final-quotients.md) in both prime orders. The following Python code completes without an exception.

~~~python
from math import gcd

table = {
    2: [2, 3, 4, 5, 6, 7, 8, 11, 13, 14],
    3: [3, 4, 5, 6, 7, 8, 11, 13, 14, 17, 26],
    4: [6, 7, 11, 13, 14],
    5: [6],
}

def cubic(a, b, c, d):
    return a % 3 == 0 and 3*c <= 2*a and 2*d <= b

for b in table:
    for a in table[b]:
        for c in range(1, a):
            for d in range(1, b):
                if cubic(a,b,c,d) or cubic(b,a,d,c):
                    continue
                if 3*c == 2*a and 3*d == 2*b:
                    continue
                u, v = a // gcd(a,c), b // gcd(b,d)
                if 2*c > a or 2*d > b:
                    if gcd(210, (u//gcd(u,v)) * (v//gcd(u,v))) == 1:
                        raise ValueError("two full", a,b,c,d)
                for h in (a-c, a+c):
                    for k in (b-d, b+d):
                        J = h // gcd(h, a * (k // gcd(k,b)))
                        K = k // gcd(k, b * (h // gcd(h,a)))
                        if any(t % 4 == 0 or gcd(t,105) > 1 for t in (J,K)):
                            continue
                        e = 16*(a-c)*(b-d) - h*k
                        if e > 0 and 5**e >= 2**min(4*(b-d)+k,4*(a-c)+h):
                            continue
                        raise ValueError("one full", a,b,c,d,h,k)
~~~

This proves the stated exclusions. For background see [Korec](https://www.dml.cz/handle/10338.dmlcz/132903). Other exponent patterns remain open.
