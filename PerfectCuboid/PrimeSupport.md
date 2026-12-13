# Prime support and the dominant prime on a cuboid edge

We use the factorization from [Prime powers on an edge](PrimePowerEdges.md). The arguments below give further exclusions for a primitive perfect cuboid. They are elementary written proofs.

For an edge $a$, let $N=a/\gcd(a,2)=p^k m$ with $p$ prime, $k\ge 1$ and $p\nmid m$. Let $M$ be the product of the full prime powers in $m$ at primes congruent to $1$ modulo $4$, with empty product $1$.

**Theorem.** Either of these tests rules out the edge.

1. $p\equiv 3\pmod 4$ and $p^{6k}\ge 32m^{10}$.
2. $p>m$ and $2m^2-1\ge M^4(M^2+1)$.

For example, the second test excludes every $p>m$ when $m\ge 2$ has no prime factor congruent to $1$ modulo $4$. An example separating the first test from the earlier prime-power bound is $N=3^7\cdot 40$, since $3^7<\sqrt{2}\,40^2$ while $3^{42}>32\cdot 40^{10}$.

## Notation

The other edges are $b,c$ with $d^2=b^2+c^2$. For $i=b,c,d$ the positive factor pair of $N^2$ has difference $2i/\gcd(a,2)$. At most one partner $w$ has $p$ on both sides of its factor pair. If there is no such partner put $w=d$. Call the other two partners $x,y$. Strip the powers of $p$ from each factor pair, larger valuation first, obtaining $u_i v_i=m^2$. Write $j$ for the smaller valuation of the factors at $w$, and put $n=p^j$, $Y=p^{2(k-j)}$, $X=n^2Y$.

We recall the bounds $n\le m$, $Y<2m^2$ of the linked proof. In its notation $S=\epsilon_x u_x^2+\epsilon_y u_y^2$, where the signs are positive at edges and negative at $d$. It gives

$$
n^2\mid S,\qquad n^2|S|\le m^4+4m^2+2m^4/n^2.
$$

## A split at an edge

For an odd $p$ and $j>0$ with $w$ an edge, we prove $n^3<2m^2$. We have $m\ge n\ge 3$. Write $u_x=e r$, $u_y=e s$, with $r,s$ coprime. Since $u_x,u_y$ divide $m^2$, their least common multiple $ers$ divides $m^2$. Since $x\ne y$ we have $r\ne s$. Now

$$
n^2\mid (r+s)(r-s).
$$

An odd prime cannot divide both factors, so $r+s\ge n^2$. If $n^4\le 5m^2$ then $n^{12}\le 125m^6<16m^8$, as required. Otherwise

$$
|r-s|=\sqrt{(r+s)^2-4rs}>n^2/\sqrt{5}.
$$

Thus $|S|>n^4/\sqrt{5}$, and

$$
n^6<\sqrt{5}\,m^4(1+4/m^2+2/n^2)\le (5\sqrt{5}/3)m^4<4m^4.
$$

When $p\equiv3\pmod4$, $p\mid d$ would force $p\mid b,c$ by the nonsquareness of $-1$ modulo $p$. So a split can only be at an edge. The bound $n^3<2m^2$ also holds when $j=0$. Hence $p^{6k}=n^6Y^3<32m^{10}$.

## A dominant prime

Suppose $p>m$. The bound $n\le m$ forces $n=1$, so $Y=p^{2k}>m^2$. Put

$$
A=u_b^2+u_c^2-u_d^2,\qquad B=v_b^2+v_c^2-v_d^2.
$$

The three factor pairs give $AY^2-2m^2Y+B=0$. As $-m^4<B<2m^4$, we have $0<A<3$. If $A=2$, then $u_d^2=u_b^2+u_c^2-2$. Neither $u_b$ nor $u_c$ is 1, since consecutive positive integers cannot both be squares. Hence $u_d>\max(u_b,u_c)$ and $B>0$, contradicting $A=2m^2/Y-B/Y^2<2$. Therefore $A=1$, whence

$$
B=Y(2m^2-Y)\ge 2m^2-1.
$$

Here $Y$ is an integer in $(m^2,2m^2)$.

Every prime divisor of $v_d$ is $1$ modulo $4$. Indeed if $2\mid v_d$ then $2\mid m$, so $B\equiv-1\pmod4$ would be a sum of two squares modulo $4$. If an odd prime $q\equiv3\pmod4$ divides $v_d$, then $q\mid m$ and $B\equiv -Y^2\not\equiv0\pmod q$. At least one of $v_b,v_c$ is a unit modulo $q$. If both were units, $u_b,u_c$ would both vanish modulo $q$, so $A=1$ would give $u_d^2\equiv-1\pmod q$. With just one unit, the equation for $B$ makes $-Y^2$ a square modulo $q$, again impossible.

Consequently $h=v_d\le M^2$. The three $u_i$ are distinct because the partners are distinct. Relabel so $u_b<u_c<u_d$, possible since $u_d^2=u_b^2+u_c^2-1$. Then $v_c\ge h+1$ and

$$
u_b^2=1+u_d^2-u_c^2>m^4\left(\frac1{h^2}-\frac1{(h+1)^2}\right).
$$

It follows that

$$
2m^2-1\le B<2v_b^2-h^2
<\frac{2h^2(h+1)^2}{2h+1}-h^2
< h^2(h+1)\le M^4(M^2+1).
$$

This proves the second test.
