# Prime powers on an edge of a primitive perfect cuboid

A perfect cuboid has positive integral edge lengths, face diagonals and body diagonal. It is primitive if its three edges have greatest common divisor 1. For an edge $a$ write $N=a/\gcd(a,2)$.

**Exclusion theorem.** Let $N=p^k m$ with $p$ prime, $k\ge 1$, $p\nmid m$. Either of the inequalities

$$
p^2\ge 2m^2,\qquad p^{2k}\ge 2m^4
$$

excludes $a$ as an edge of a primitive perfect cuboid. Thus for each fixed $m$ only finitely many prime powers need consideration, with an explicit bound independent of all other lengths.

This sharpens the $p\le m^2$ bound in [Yi Yu, *The Perfect Cuboid Problem (Wikipedia, “Euler brick”): A Prime–Cofactor Bound on Edges*](https://doi.org/10.5281/zenodo.24702719). The proof below controls both parts of the prime power when a factor pair splits it. The result is an elementary written proof. It does not decide whether perfect cuboids exist.

## Three factor pairs

Suppose a primitive perfect cuboid has edges $a,b,c$. Put $d=\sqrt{b^2+c^2}$, and set $\epsilon_b=\epsilon_c=1$, $\epsilon_d=-1$. The three positive numbers $b,c,d$ are distinct since $b=c$ would give an irrational $d$. For $i\in\{b,c,d\}$ the integer $h_i=\sqrt{a^2+i^2}$ gives two positive factors

$$
(h_i+i)/g,\qquad (h_i-i)/g,\qquad g=\gcd(a,2).
$$

They are integral since $h_i$ and $i$ have the same parity when $a$ is even. Their product is $N^2$ and their difference is $2i/g$. This difference is divisible by $p$ precisely when $i$ is, since $p=2$ requires $g=2$. Thus $p\mid i$ exactly when both factors are divisible by $p$.

At most one of $b,c,d$ is divisible by $p$. Indeed two would imply all three by $b^2+c^2=d^2$, contradicting primitivity since $p\mid a$. Call the divisible partner $w$ if it exists, and choose $w=d$ otherwise. Write $x,y$ for the other two partners.

Let $j$ be the smaller $p$-adic valuation of the two factors for $w$, so $0\le j\le k$. Set

$$
n=p^j,\qquad Y=p^{2(k-j)},\qquad X=n^2Y=p^{2k}.
$$

Stripping the powers of $p$ from each pair, in the order with the higher valuation first, gives positive integers $u_i,v_i$ with $u_iv_i=m^2$. In particular $1\le u_i,v_i\le m^2$. We have

$$
2i/g=|Xu_i-v_i|\quad (i=x,y),\qquad 2w/g=n|Yu_w-v_w|.
$$

## The smaller part

Put $S=\epsilon_x u_x^2+\epsilon_y u_y^2$ and $T=\epsilon_x v_x^2+\epsilon_y v_y^2$. The relation on the three partners reads

$$
X^2 S-2Xm^2(\epsilon_x+\epsilon_y)+T+\epsilon_w n^2(Yu_w-v_w)^2=0.
$$

It gives $n^2\mid T$, hence $n^2\mid S$ by

$$
u_x^2u_y^2T=\epsilon_x\epsilon_y m^4 S,\qquad \gcd(n,m)=1.
$$

Also $S\ne 0$, since cancellation would force $u_x=u_y$ and then $x=y$. Therefore $|S|\ge n^2$. Using $|T|\le 2m^4$ and $|Yu_w-v_w|\le Ym^2$ yields

$$
n^2X^2\le 4Xm^2+2m^4+X^2m^4/n^2.
$$

If $n>m$, multiplying by $n^2/X^2$ and using $X\ge n^2$ gives

$$
n^4\le m^4+4m^2+2m^4/n^2<m^4+6m^2<(m+1)^4,
$$

impossible. Hence $n\le m$.

## The larger part

Set $P_i=n^2u_i^2$ for $i=x,y$ and $P_w=u_w^2$. Divide the relation by $n^2$ to get

$$
AY^2-2m^2Y+B=0,\quad
A=P_b+P_c-P_d,\quad B=m^4(1/P_b+1/P_c-1/P_d).
$$

All $P_i$ are positive integers, so $-m^4<B<2m^4$. Suppose $Y\ge 2m^2$. Then

$$
0< A=\frac{2m^2}{Y}-\frac{B}{Y^2}<1+\frac14.
$$

Integrality forces $A=1$. But $P_d=P_b+P_c-1\ge P_b$ gives $B>0$, whence $A<2m^2/Y\le 1$. Thus $Y<2m^2$.

Finally $p^{2k}=n^2Y<2m^4$. If $j>0$ then $p\le n\le m$, and if $j=0$ then $p^2\le Y<2m^2$. This proves both exclusions.

For example, $a=12p^k$ with $p\ge 11$ prime is excluded at every exponent, as is $a=12\cdot5^k$ for $k\ge 3$. In each example $m=6$.
