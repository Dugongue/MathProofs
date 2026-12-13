# A square-class exclusion for cuboid factor triples

Let $a,b,c$ be positive integral edges of a perfect cuboid and $d$ the face diagonal opposite $a$. Put $g=\gcd(a,2)$ and $N=a/g$. For each $i=b,c,d$ the two integers

$$
(\sqrt{a^2+i^2}+i)/g,\qquad(\sqrt{a^2+i^2}-i)/g
$$

have product $N^2$. Integrality for even $a$ follows from parity.

**Theorem.** Suppose $N=P m$ for integers $P>m>0$, and in each pair one member is divisible by $P^2$. Write these members as $P^2 x,P^2 y,P^2 z$ in order. Either of the following conditions rules out a cuboid.

* One of $x,y,z$ divides the product of the other two, and that product is a square.
* $z$ divides $xy$ and $xy/z$ is a square.

No primality or primitivity hypothesis is required. In particular if all three entries are squares, each must have a prime occurring to higher exponent than in the product of the other two. The proof extends the factor construction in [Prime powers on an edge](PrimePowerEdges.md). It is a written exclusion for families of arbitrary prime support.

## Two Pell identities

Put $Y=P^2$. The other members $m^2/x,m^2/y,m^2/z$ are smaller since $Y>m^2$. The difference $Yu-m^2/u$ is strictly increasing for $u>0$, so after swapping $b,c$ we have $x<y<z$ (equal legs cannot have integral hypotenuse). Expanding $b^2+c^2=d^2$ yields

$$
A Y^2-2m^2Y+B=0,\quad A=x^2+y^2-z^2,\quad B=m^4(x^{-2}+y^{-2}-z^{-2}).
$$

Now $0<B<2m^4$ gives $0<A<2$. Thus $A=1$, $x>1$ and

$$
(1-Y/m^2)^2=1-x^{-2}-y^{-2}+z^{-2}.
$$

For either ordering $\{F,L\}=\{x,y\}$ put $K=Lz/F$. For $R=xy/z$, substitution of $x^2+y^2=z^2+1$ gives

$$
(F^2-1)(K^2-1)=\big[Lz(1-Y/m^2)\big]^2,\qquad
(z^2+1)(R^2-1)=\big[xy(1-Y/m^2)\big]^2.
$$

We have $K>1$ and $1<R<x$ since $x^2y^2-z^2=(x^2-1)(y^2-1)>0$.

## When an edge coordinate divides

Assume $K$ is integral and $FK=Lz$ is a square. Write $F=e u^2$, $K=e v^2$ with $e$ squarefree. The first identity gives $F^2-1=D s^2$, $K^2-1=D t^2$ with $D>1$ squarefree and $s,t$ positive integers. A rational square that is integral is an integer square.

For $e>1$, [Bennett and Walsh, Theorem 1.2](https://www.math.ubc.ca/~bennett/paper15.pdf#page=2) gives uniqueness of a positive solution of $e^2 U^4-D V^2=1$. For $e=1$, Cohn's theorem (Theorem 1.1 in the same reference) gives uniqueness except for the pair $\{F,K\}=\{13^2,239^2\}$. But

$$
(L^2+z^2)^2=(F^2-1)^2+4(FK)^2
$$

would be $14$ or $10$ modulo $19$, both nonsquares.

It remains to exclude $F=K$. This gives $F^2=Lz$ and $z^2-Lz=L^2-1$. Hence $\gcd(L,z)=1$, so $L=w^2$ is a square. Now $(2z-L)^2-5w^4=-4$ forces $w=1$ by [Cohen, Section 6.8, immediately before Theorem 6.8.5](https://swc-math.github.io/aws/2006/06CohenExtract.pdf#page=79), contradicting $L>1$.

## When the diagonal coordinate divides

Assume $R$ is integral. The second identity gives $z^2+1=D s^2$ and $R^2-1=D t^2$ with a common squarefree $D>1$. Let $\epsilon=a_0+b_0\sqrt D>1$ be the smallest positive unit greater than one in $\mathbb Z[\sqrt D]$, allowing either norm. Such a least unit exists by discreteness of the integer coefficients for units in any bounded interval above one. Every positive unit is a power of it by division into $[1,\epsilon)$, and its norm is $-1$ because a negative-norm unit exists. Thus

$$
z=(\epsilon^j-\epsilon^{-j})/2,\qquad R=(\epsilon^k+\epsilon^{-k})/2
$$

for positive odd $j$ and positive even $k$.

These integers are coprime. A common odd prime would give $\epsilon^{2j}=1$ and $\epsilon^{2k}=-1$ modulo that prime, incompatible upon raising to powers $k$ and $j$. Also $R$ is odd by squaring the unit $\epsilon^{k/2}$. So if $xy=zR$ is a square, then $R$ is a square. We handle this and the second case of the theorem together.

The fundamental positive norm-one unit is $\epsilon^2$. By Cohn's theorem above, a square $R$ forces $k=2$ or $4$. Furthermore $R<z<R^2$. Indeed $z>y>x>R$, while $x^2=z^2-y^2+1\ge 2z$ and $z^2<2y^2$ give $R^2>x^2/2\ge z$. Consequently $k<j<2k$, since even the value at $j=2k+1$ exceeds $R^2$ by $\epsilon\ge1+\sqrt{2}$. Only $(k,j)=(2,3),(4,5),(4,7)$ remain.

Set $A_0=a_0^2$ and define

$$
f(u)=u^2(z^2+1-u^2)-R^2z^2.
$$

We require $f(x)=0$ with $x^2<(z^2+1)/2$, the increasing branch for positive $u$. In each row the root is strictly between consecutive integers $l$ and $l+1$.

| $(k,j)$ | $R$ | $z^2$ | $l$ |
|---|---|---|---|
| $(2,3)$ | $2A_0+1$ | $A_0(4A_0+3)^2$ | $R$ |
| $(4,5)$ | $8A_0^2+8A_0+1$ | $A_0(16A_0^2+20A_0+5)^2$ | $R+A_0$ |
| $(4,7)$ | $8A_0^2+8A_0+1$ | $A_0(64A_0^3+112A_0^2+56A_0+7)^2$ | $R$ |

Here $A_0\ge4$, as $A_0=1$ gives $R=3$ or $17$. Each of $-f(l), f(l+1), z^2+1-2(l+1)^2$ has degree at most $11$ in $A_0$. Nonnegative forward differences at $4$ and a positive constant term suffice by the Newton expansion in $\binom{A_0-4}{i}$ for integral $A_0\ge4$.

```python
def checks(A):
    r = 8*A*A + 8*A + 1
    for R, w, lo in [(2*A+1, A*(4*A+3)**2, 2*A+1),
                     (r, A*(16*A*A+20*A+5)**2, r+A),
                     (r, A*(64*A**3+112*A*A+56*A+7)**2, r)]:
        def f(u):
            return u*u*(w+1-u*u)-R*R*w
        yield from (-f(lo), f(lo+1), w+1-2*(lo+1)**2)

for values in zip(*(checks(A) for A in range(4,16))):
    assert values[0] > 0
    while values:
        assert values[0] >= 0
        values = [b-a for a,b in zip(values,values[1:])]
```

Thus no integral $x$ exists, proving the theorem.

