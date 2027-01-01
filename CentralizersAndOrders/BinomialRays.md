# Congruence conditions for vanishing on shifted binomial rays

[Hongjian Li, Pingzhi Yuan and Weilin Zhang, Problem 6.8](https://arxiv.org/pdf/2612.43690#page=20) ask for an arithmetic description of eventual vanishing without assuming a primitive root. Their Proposition 6.7 gives a finite reachability test. Here the shift enters through one block of residue inequalities and a fixed collection of subsets of residue classes independent of the shift. The collection can be large. For an infinite family we reduce the interior condition to just one digit-sum inequality.

## The criterion

Let $p$ be prime, $0<b<a$, $p\nmid a$, with $a$ allowed to be composite. For integers $c,d$ put

$$
x=b(c+1)-ad,\qquad z=[c+1]_a.
$$

Brackets denote least nonnegative residues. Division inside brackets uses the modular inverse, and every residue modulo 1 is zero. The pair $(x,z)$ is a complete invariant of shifts modulo $(c,d)\mapsto(c+at,d+bt)$ for $t\in\mathbb Z$, by subtraction of the two defining equations.

In $\mathbb Z/a\mathbb Z$ put $U=\{r:br\ne0\}$ and $y_r=[br]_a$. Define $B$ as the union of all subsets $S$ of $U$ satisfying

$$
1\notin S,\qquad pS=S,\qquad
j+[-(y_r+bj)/a]_p\ge p
\quad(r\in S,\ 1\le j<p,\ r+j\notin S).
\tag{1}
$$

For prime $a$ these are tests on unions of cosets of $\langle p\rangle$ avoiding the coset of 1. In general use orbits of multiplication by $p$, including orbits of nonunits.

For $0\le y\le a$ with $y\equiv br\pmod a$, define $D(r,y)$ as follows.

* For $0<y<a$ require $r\in B$.
* For $y=0$ or $a$ require $j+[-(y+bj)/a]_p\ge p$ for every $u\in r\langle p\rangle$ and $1\le j<p$ such that $u+j\notin B$.

Take the least power $P=p^\ell>\max(0,-x,x-a)$ with $\ell\ge0$. For $0\le J<P$ put

$$
I_J=[-(x+bJ)/a]_P,\qquad
y_J=(x+aI_J+bJ)/P,\qquad r_J=[(z+J)/P]_a.
$$

Retain $J$ exactly when

$$
[I_J]_{p^s}+[J]_{p^s}<p^s\qquad(1\le s\le\ell).
\tag{2}
$$

**Theorem.** We have

$$
p\mid\binom{an+c}{bn+d}\quad\text{for all sufficiently large }n
\quad\Longleftrightarrow\quad
D(r_J,y_J)\ \text{for every retained }J.
$$

This is a nonrecursive arithmetic condition. The shift-dependent block has $P\le p\max(1,-x,x-a)$. For $0\le x\le a$ the condition reduces to $D(z,x)$ alone. If $\gcd(a,b)=1$, then $z=[x/b]_a$. In this case $x=0$ qualifies exactly when $p\mid a-b$, and $x=a$ exactly when $p\mid b$. All other qualifying values of $x$ describe precisely the additional families beyond Theorem 1.3 of the paper.

## Why the block suffices

Start from $(z,x)$. Read digits from least significant to most significant, using $i$ for a lower digit and $j$ for the complement of an upper digit, so the upper digit is $p-1-j$. Lucas' theorem requires $i+j<p$ for a nonzero binomial coefficient modulo $p$. From a pair $(r,y)$ with $y\equiv br\pmod a$ allow any $0\le j<p$ with

$$
i=[-(y+bj)/a]_p,\qquad i+j<p.
$$

The next pair is $([(r+j)/p]_a,(y+ai+bj)/p)$, preserving the congruence. Iterating for $k$ digits with numbers $I,J$ formed by the respective digits gives

$$
\left([(z+J)/p^k]_a,\frac{x+aI+bJ}{p^k}\right).
$$

Conversely divisibility of $x+aI+bJ$ by $p^k$ forces each of the successive digit congruences, by reduction modulo successive powers. The no-carry inequalities (2) say exactly that the digit pairs are allowed.

The final pair is $(1,b)$ precisely when $N=p^k-1-J$ satisfies $N\equiv c\pmod a$ and

$$
aI=bp^k-x-bJ=b(N-c)+ad.
$$

Thus $N=an+c$, $I=bn+d$ with integer $n$, and the upper digits dominate the lower ones. Conversely every proper value nonzero modulo $p$ gives such a word by taking $p^k>N$. Here proper means $0\le I\le N$.

Every allowed digit preserves $0<y<a$ because $ai+bj\le a(p-1)$. In this interior the second coordinate is uniquely determined by the first. Choosing $j=0$ is always possible and multiplies the first coordinate by $p^{-1}$ modulo $a$. Thus a word reaching $(1,b)$ can be extended by any multiple of the multiplicative order of $p$ modulo $a$ with $j=0$, returning to $(1,b)$. The upper number grows without bound. Even if the first index was negative this produces arbitrarily large positive indices.

Consequently eventual vanishing means that no word reaches $(1,b)$. We can restrict attention to words of length at least $\ell$. For their first $\ell$ digits we necessarily have $I=I_J$. Since (2) implies $I_J+J\le P-1$, we have

$$
-1<x/P\le y_J\le a+(x-a)/P<a+1.
$$

Thus the integer $y_J$ lies in $[0,a]$.

## The fixed residue conditions

In the interior, any subset satisfying (1) traps every allowed word starting in it. Indeed $p^{-1}S=S$, and (1) prohibits each exit. Conversely the set of interior residues from which no word reaches $(1,b)$ excludes 1 and is closed under every allowed digit. In particular it is invariant under multiplication by $p^{-1}$ since this is a finite permutation. The remaining closure conditions are exactly (1). This proves the test by $B$.

At either endpoint $j=0$ preserves the endpoint and runs through the orbit of $r$. Every permitted $j>0$ enters the interior since $0<b<a$ and $i+j<p$. The endpoint test says precisely that all such exits lead to $B$, proving the theorem.

For coprime $a,b$ both endpoints have $r=0$. At $y=0$, if $p\mid a-b$ every positive $j$ gives $i=p-j$, and otherwise $j=1$ is permitted and enters the orbit of 1. At $y=a$, if $p\mid b$ every positive $j$ gives $i=p-1$, and otherwise $j=1$ again works. This proves the stated endpoint simplifications.

## A digit-sum family

For $m\ge2$ take $1\le k<m$ coprime to $m$ and

$$
a=(p^m-1)/(p-1),\qquad b=(p^k-1)/(p-1).
$$

These are coprime by the Euclidean algorithm on the exponents. Throughout $0<x<a$ the criterion is simply

$$
\text{eventual vanishing}\quad\Longleftrightarrow\quad
s_p((p-1)x)<k(p-1),
$$

where $s_p$ is the base-$p$ digit sum.

Write $W=(p-1)y$ in $m$ digits. Since $a\equiv b\equiv1\pmod p$, the allowed $j$ are precisely $0\le j\le[-y]_p$, the units digit of $W$. Modulo $p^m-1$ the step replaces $W$ by $W-j+jp^k$ and rotates right once, by the formula for the next pair. The subtraction has no borrow. Every carry, including one from the last place back to the first, decreases the digit sum by $p-1$. The residue remains nonzero since the interior is preserved. Hence weight never increases. The target has $W=p^k-1$, of weight $k(p-1)$.

Rotations in either direction are available by repeating $j=0$. By rotating before and after a step with $j=1$ we can transfer a unit from any occupied digit to the digit $k$ places ahead cyclically, provided the latter has space. These directed steps form a single cycle because $\gcd(k,m)=1$.

At fixed weight these transfers permit every redistribution of units subject to capacity $p-1$ at each site. Indeed a unit can be sent down any simple directed path from an occupied site to a site with space, restoring the intermediate sites. Induct on path length. If the next site has space, make the first transfer and then use the shorter path. If full, use the shorter path first and then replace the unit at the next site. Thus one can always send a unit from a surplus site to a deficit site relative to a desired configuration.

If the weight exceeds the target weight it is at least $(k+1)(p-1)$ and at most $(m-1)(p-1)$, because the digit sum is a multiple of $p-1$ and the all-full representation is excluded. In particular $k\le m-2$. Redistribute to make site 0 full, site 1 empty and site $m-k$ occupied, numbering from the units digit. These conditions are compatible by the weight bounds and the three sites are distinct. Transfer one unit from $m-k$ into the full site 0 using the same rotated digit step. Exactly one carry occurs, into site 1. This reduces the weight by $p-1$.

Repeating until the target weight is reached and redistributing gives $W=p^k-1$. Coprimality of $a,b$ ensures the first coordinate is then 1. This proves the converse.
