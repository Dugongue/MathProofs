# A prime detecting every numerical multiplier of a minimal planar order

Write $v(x)=x^2+x+1$. Let $D$ be an abelian planar difference set of order $n\ge2$. Thus $|D|=n+1$ in a finite abelian group $G$ of order $v(n)$, with each nonzero difference represented once. Write $M$ for the group of numerical multipliers, the scalar units modulo $\exp G$ taking $D$ to a translate.

**Theorem.** Fix $p\in\{2,3,5\}$. Suppose some abelian planar order divisible by $p$ is not a prime power. Take the least such order $n$, and any $G,D$ at that order. Then

1. $M$ is cyclic of odd order.
2. There is a prime $q\mid v(n)$ such that the reduction $M\to\mathbf F_q^\times$ is **injective**. In fact this holds for every $q\mid v(n)$ at which the residue of $p$ has its full order in $M$.
3. Write $L$ for that full order of $p$. Every smaller period $d$ of $p$ on a nonzero element of $G$ has the form $3e$, with
$$
 |G[p^d-1]|=v(p^e),\qquad p^{2e}\le n,\qquad 3\nmid L/d .
\tag{1}
$$

The descent to 1 has a version without minimality. For **any** $n$ divisible by $p$ with noncyclic $M$, a proper fixed subgroup carries a plane of order $m\ge2$ with $m^2\le n$, divisible by $p$ and not a prime power.

The prime-power conjecture [ProofAtlas 441](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) is left open. The arguments build on [Cinna Davis and OpenAI, Numerical multipliers of abelian planar difference sets](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/), their [fixed-subgroup and orientation arguments](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/counting/), [Five Eisenstein angles](../FiveEisensteinAngles/PlanarAngles.md) and [Numerical multipliers of abelian planes of square order](../SquareOrderMultipliers/Cyclicity.md). The new restrictions use orders of the same scalar on different fixed planes, and a joint comparison of the Eisenstein arguments of all intersections of maximal proper period groups.

## 1. Small multipliers and fixed groups

Translate $D$ uniquely to have sum zero, using $(n+1,v(n))=1$. Then $M$ preserves $D$. Each prime dividing $n$ belongs to $M$ by the first multiplier theorem, proved in [Five Eisenstein angles](../FiveEisensteinAngles/PlanarAngles.md). In particular $n$ is a multiplier. If $H$ is a nontrivial fixed group of any subgroup of $M$, every nonzero difference in $H$ is represented by a pair fixed elementwise by uniqueness. Hence $D\cap H$ is planar, say of order $m$, allowing $m=1$. If $H<G$, each coset outside $H$ contains at most one point of $D$. This gives $n-m\le v(n)/v(m)-1$, or $m^2\le n$.

We recall the small-prime extraneous multiplier result of Xiang and coauthors, as recorded in [Theorem 5.10](https://udspace.udel.edu/server/api/core/bitstreams/2c2de737-bb4f-41b9-9dee-26412a36a65f/content#page=31). Here is a short planar proof for a set $B$ of order $m\ge2$ in $H$ preserved by the scalar $p$. If $p\nmid m$, work in $\mathbf F_p[H]$ modulo the line spanned by the all-ones element $J$, an ideal. Write $B$ also for the sum of its elements and $B^-$ for its reflection. Then $BB^-=m$ and $B^p=B$, so $B^{p-1}=1$ in this quotient.

* For $p=2$, the coefficients of $B$ away from zero must be constant, impossible by its size.
* For $p=3$, the same holds for $B^2$. But unordered pair sums in $B$, including doubles, are unique by difference uniqueness. Away from zero both coefficients $1$ and $2$ occur.
* For $p=5$, we get $B^2=m^{-2}(B^-)^2$ in the quotient. If $m^2=1$ modulo five, augmentation and $5\nmid |H|$ give equality of the two squares in the group ring itself. Their integer coefficients are in $\{0,1,2\}$, so they coincide over the integers too. The coefficients equal to one identify the doubles, giving $B=-B$. This contradicts uniqueness of pair sums for $|B|\ge3$. If $m^2=-1$ modulo five, $B^2+(B^-)^2$ is constant modulo five, hence constant over the integers since all its coefficients lie between zero and four. Its average is $2+2m/v(m)$, not an integer.

Thus $p\mid m$. Since $p\mid n$ and all multipliers commute, this applies to every fixed plane of order at least two. At the least order in the theorem, every such proper fixed plane therefore has order $p^e$ for some $e\ge1$.

We will use two elementary constraints on scalar actions.

* For $n\ge6$, nonidentity multipliers $u,w$ cannot have disjoint primary supports, meaning that on each primary component at least one acts trivially. Otherwise a point $x\in D$ moved by both would give four distinct points $x,ux,wx,uwx$ with $x+uwx=ux+wx$. Thus $D$ lies in the union of their fixed groups. This contradicts $n+1>2(\sqrt n+1)$ by the fixed plane bound, allowing also a trivial fixed group with at most one point.
* Reduction on all primes dividing $|G|$ together is faithful on $M$. Indeed, if the kernel contained a multiplier $u$ of prime order $r$, its only possible nontrivial action is on the $r$-primary group, by the orders of kernels of reduction on local unit groups. On that component of exponent $r^a$ we must have $a\ge2$ and $u\equiv1\bmod r^{a-1}$ by the binomial theorem, since $r$ is odd. Thus $(u-1)^2G=0$. For a moved $x\in D$ the difference $ux-x=u^2x-ux$ then has two representations. Some point is moved because $D-D=G$.

## 2. Exact order on a plane of order $p^e$

We need the following special case of Zsigmondy's theorem.

**Lemma.** For every odd $e\ge1$ there is a prime $q\mid v(p^e)$ with $\operatorname{ord}_q(p)=3e$. The scalar $p$ then has order $3e$ on every abelian group of order $v(p^e)$. For even $e\ge2$ its order on such a group is even.

Here are details of the primitive-prime argument in the cases used below. The geometric-sum proof in the GLn source [not_sq_dvd_geom_sum_of_odd and existsPrimeOrderOfEqPrimePow_holds](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/Algebra/Zsigmondy/PrimePowerOrders.lean) treats prime-power periods. To handle all odd multiples of three we retain its valuation step under Möbius inversion.

Put $h=3e$ and first suppose it odd. The integer $\Phi_h(p)$ is odd, since it divides the sum of the first $h$ powers of $p$ when $p$ is odd, and divides $p^h-1$ otherwise. For an odd prime $q$ dividing this cyclotomic value let $a=\operatorname{ord}_q(p)\mid h$. For $t\ge1$,
$$
 \nu_q(p^{at}-1)=\nu_q(p^a-1)+\nu_q(t).
$$
Indeed raising a number congruent to one modulo $q$ to the $q$th power raises the valuation of its difference from one by exactly one, by binomial expansion. Exponents coprime to $q$ leave the valuation unchanged. When $a<h$, Möbius inversion gives
$$
 \nu_q(\Phi_h(p))=\sum_{t\mid h/a}\mu(h/(at))\nu_q(t)
 =\mathbf 1_{\{h/a\text{ a positive power of }q\}}.
$$
Here $\nu_q(t)$ counts the positive powers of $q$ dividing $t$. Such a $q$ must be the largest prime factor $Q$ of $h$ since $a\mid q-1$. If no prime has order $h$, the value is therefore at most $Q$. But
$$
 \Phi_h(p)\ge p^{\varphi(h)}\prod_{j\ge1,\ j\ \mathrm{odd}}(1-2^{-j})
 \ge 2^{\varphi(h)}/3
$$
by the cyclotomic product formula and the sum of the odd geometric series. For $Q\ge5$ we have $\varphi(h)\ge2(Q-1)$, and for $Q=3$, $h\ge9$ we have $\varphi(h)\ge6$. Both contradict the upper bound. For $h=3$ use $\Phi_3(p)=v(p)>3$. A prime with order $3e$ divides $v(p^e)$ and forces the scalar to have that order on the group, since $v(p^e)\mid p^{3e}-1$.

For even $e$ we only need that the order of $p$ is even. In fact $v(p^e)=v(p^{e/2})v(-p^{e/2})$ and $p^{3e/2}$ is minus one modulo the second factor, an odd integer greater than one. This gives the needed evenness without a primitive-prime theorem for even $h$.

## 3. Rank two forces descent

If $n$ is a square, $M$ is cyclic by the [square-order theorem](../SquareOrderMultipliers/Cyclicity.md). Conversely, an involution in $M$ forces $n$ to be a square by the involution argument there. Thus a noncyclic $M$ has odd order, and $n\ge6$ since $v(2),v(3),v(5)$ are prime. Also $3\nmid v(n)$, since the scalar $p$ is either three or minus one modulo three.

Suppose $M$ is noncyclic and choose an elementary abelian subgroup $P$ of rank two at an odd prime. On each primary component the image is cyclic. List the distinct kernel lines of nontrivial images, and let $U_i$ be the group fixed by line $i$. At least two lines occur by faithfulness. On the primary components assigned to line $i$, $U_i$ contains the whole component. On all others its fixed points are those of $P$. Consequently for $b=|G^P|$,
$$
 |U_i|>b,\qquad \gcd(|U_i|,|U_j|)=b\quad(i\ne j).
\tag{2}
$$
Thus these proper fixed groups are distinct in size, and all have plane orders $m_i\ge2$. By Section 1, $p\mid m_i$.

For any multiplier, its order on each $U_i$ divides the least common multiple of its orders on all other $U_j$. Otherwise raising it to this least common multiple gives a nonidentity multiplier supported only on components assigned to $i$, disjoint from the support of a generator of line $i$. Section 1 precludes this.

Suppose all $m_i$ are prime powers, so $m_i=p^{e_i}$. Section 2 and oddness of $M$ imply that the $e_i$ are odd and that the orders of $p$ on these fixed groups are $3e_i$. Hence
$$
 e_i\mid\operatorname{lcm}_{j\ne i}e_j \quad\text{for every }i .
\tag{3}
$$
For $a,c$ among the exponents, write $g=\gcd(a,c)$. Then
$$
 \gcd(v(p^a),v(p^c))=
 \begin{cases}
  1 &\nu_3(a)\ne\nu_3(c),\\
  v(p^g)&\nu_3(a)=\nu_3(c).
 \end{cases}
\tag{4}
$$
Indeed a common prime power is prime to three, and modulo it the order of $p$ divides $3g$, with its three-part equal to those of $3a$ and $3c$ since $p^a,p^c$ have order three. Thus $p^g$ has order three even after reduction to the underlying prime. This proves divisibility into $v(p^g)$. For the reverse divisibility use $3\nmid ac/g^2$ in the second case.

If $b=1$, (2) and (4) force all three-adic valuations to be distinct, contradicting (3) at the largest. Otherwise all the pairwise gcds of exponents equal the same $g$. Each $e_i/g$ is coprime to all others, so (3) forces them all to equal one. This contradicts distinct sizes. Hence some $m_i$ is not a prime power, proving descent.

Now take $n$ minimal as in the theorem. Then $M$ is cyclic by descent. If $n=t^2$, the scalar $t^3$ fixes a plane of order $t$ by the square-order argument. Since $p\mid t$ and $t$ cannot be a prime power, this contradicts minimality. Thus $M$ is odd and $3\nmid v(n)$ as before.

## 4. The lattice of proper periods

In the rest of the proof fix this least order. Let $L$ be the order of $p$ in $M$, and put $F_d=G[p^d-1]$ for $d\mid L$. If $d<L$ occurs as a period of a nonzero point, $F_d$ is a proper nontrivial fixed subgroup and has size greater than three. Its plane has order $p^e$ by Section 1, and the period of the scalar on $F_d$ is exactly $d$. By Section 2, $d=3e$. In particular $3\mid L$ whenever such a proper period occurs. The scalar $n$ has order three on each subgroup of prime order, since $3\nmid v(n)$. Whenever $3\mid L$, cyclicity of $M$ gives
$$
 n=p^{L/3}\ \text{or}\ p^{-L/3}\quad\text{as scalars}.
\tag{5}
$$
If $d$ is a proper period and $3\mid L/d$ this would fix $F_d$ pointwise. Thus $3\nmid L/d$, proving (1).

We claim some prime divisor of $v(n)$ has $\operatorname{ord}_q(p)=L$. Suppose otherwise, so there are proper periods. List the maximal proper periods on nonzero points, ordered by divisibility, as $d_1,\ldots,d_k$. There must be at least two, since all primes occur in some $F_{d_i}$, and if a single $d_1$ sufficed then $p^{d_1}$ would be the identity by faithfulness of joint reduction.

Write $c_i=L/d_i$. For distinct $i,j$ the least common multiple of $d_i,d_j$ is $L$. Indeed a smaller common multiple $a=\operatorname{lcm}(d_i,d_j)$ gives $F_a$ of scalar order $a$ because it contains both period groups. An element of an abelian group attaining its exponent has that full scalar period, contrary to maximality. Hence the $c_i$ are pairwise coprime integers greater than one and prime to six.

For nonempty $S\subseteq\{1,\ldots,k\}$ put
$$
 d_S=\gcd_{i\in S}d_i=\frac{L}{\prod_{i\in S}c_i},\qquad
 e_S=d_S/3,\qquad H_S=\bigcap_{i\in S}F_{d_i}=F_{d_S}.
$$
The last equality follows by taking periods. The $e_S$ are distinct positive odd integers, with smallest value $g=L/(3\prod_i c_i)$. Moreover
$$
 |H_S|=v(p^{e_S}).
\tag{6}
$$
Indeed for $i\in S$ the ratio $(d_i/3)/e_S$ is prime to three. Therefore $v(p^{e_S})$ divides $v(p^{d_i/3})=|F_{d_i}|$. By Section 2 a prime dividing $v(p^{e_S})$ gives period $d_S$ on a subgroup of prime order inside $F_{d_i}$. Apply (1).

## 5. A possible extra prime in the order formula

Let
$$
 A=\prod_{\varnothing\ne S\subseteq\{1,\ldots,k\}} |H_S|^{(-1)^{|S|+1}}.
$$
For each prime $q\mid |G|$ the $q$-parts of $F_{d_i}$ form a chain, since each is the kernel of a scalar on the $q$-primary group $G_q$. Thus $\nu_q(A)=\max_i\nu_q(|F_{d_i}|)$ by inclusion-exclusion, and $A\mid |G|$.

If the full scalar period on $G_q$ is proper, it occurs on an element of maximum order in $G_q$. Some $F_{d_i}$ then includes $G_q$. The only possible missing factors occur when the full period on $G_q$ is $L$ but $a=\operatorname{ord}_q(p)<L$. In that case
$$
 L/a=q^b,\quad b\ge1,\qquad q\equiv1\pmod{2a}
\tag{7}
$$
by reduction on units and oddness of $a$. There is at most one such $q$, since for two such primes each would divide the other's predecessor.

For this possible $q$ let $s=\nu_q(p^a-1)$. By (1),
$$
 \nu_q(|F_a|)=\nu_q(v(p^{a/3}))=s,
$$
because $q\nmid p^{a/3}-1$. But $F_a$ contains $G_q[q^s]$ and the exponent of $G_q$ exceeds $q^s$. Thus $G_q$ must be cyclic, otherwise the order of this kernel would exceed $q^s$. The valuation identity of Section 2 implies $|G_q|=q^{s+b}$. The subgroup of index $q$ in $G_q$ has period $L/q$, which is a maximal proper period. Relabel so that $d_1=L/q$. Its period group meets $G_q$ in exactly that index-$q$ subgroup and every other proper period group meets it in a subgroup no larger. Thus
$$
 |G|=A\quad\text{or}\quad |G|=q A ,
\tag{8}
$$
where in the second case $c_1=q$, $a=L/q^b$, and $q\ge 2a+1$.

## 6. Comparing all the Eisenstein arguments

Use $\omega=(-1+i\sqrt3)/2$ in the Euclidean ring $\mathbf Z[\omega]$. For each $S$ choose
$$
 z_S=p^{e_S}-\omega\quad\text{or}\quad p^{e_S}-\bar\omega
 \qquad\text{so that}\qquad z_S\mid n-\omega .
\tag{9}
$$
This is possible by (5). On $H_S$ the scalar $n$ is either $p^{e_S}$ or its square, since $L/d_S$ is prime to three. Thus $n$ is congruent to $p^{e_S}$ or $-1-p^{e_S}$ modulo the exponent of $H_S$. Since both residues and $n$ are roots of $v$ modulo $|H_S|$, the same congruence holds modulo $|H_S|$ by uniqueness of lifting simple roots at primes different from three. This gives (9) by reducing $\omega$ modulo the indicated factor.

For a rational prime dividing $v(n)$, only one of the two primes above it divides $n-\omega$, since $n-\omega$ and $n-\bar\omega$ are coprime. Consequently the product
$$
 Z=\prod_{S\ne\varnothing} z_S^{(-1)^{|S|+1}}
$$
is an Eisenstein integer dividing $n-\omega$ of norm $A$, by the same chain calculation as in Section 5. This applies as well to any subfamily of the maximal period groups and all its nonempty intersections.

Put $\alpha_x=\arctan(\sqrt3/(2x+1))$ for $x\ge2$. Then
$$
 \frac{\sqrt3}{2x}\frac2{\sqrt7}
 \le \sin\alpha_x\le\alpha_x<\frac{\sqrt3}{2x}.
\tag{10}
$$
If $|G|=A$, $Z$ and $n-\omega$ are associates. Hence a signed sum of $\alpha_n$ and the $\alpha_{p^{e_S}}$, each occurring once, is zero modulo $\pi/3$. Its absolute value is less than $\pi/3$, since
$$
 \frac{\sqrt3}{2}\left(\frac1n+\sum_{j\ge1,\ j\ \mathrm{odd}}p^{-j}\right)
 \le \frac{\sqrt3}{2}\left(\frac16+\frac23\right)<\frac{\pi}{3}.
$$
It cannot be zero. The term for $g$ dominates all others, whose sum in absolute value is at most
$$
 \frac{\sqrt3}{2p^g}
 \left(\frac1{p^2-1}+\frac{p^g}{n}\right)
 <\frac{\sqrt3}{2p^g}\frac2{\sqrt7}.
$$
Here $\max_S e_S\ge5g$ because $k\ge2$ and $c_i\ge5$, so $n\ge p^{10g}$ by (1).

Suppose instead $|G|=qA$. Let $Z'$ denote the analogous product on the subfamily with index one omitted. Then $Y=(n-\omega)/Z'$ is an Eisenstein integer with
$$
 q\le N(Y)\le q\, v(p^E),\qquad E=d_1/3=L/(3q).
$$
Indeed the extra contribution to $A$ from adding $F_{d_1}$ divides $|F_{d_1}|$ by the prime-by-prime maximum formula. Also $q\mid v(p^E)$ by the description of $G_q\cap F_{d_1}$. The integer $Y$ cannot be real, since a rational integer dividing $n-\omega$ is a unit. Therefore
$$
 |\sin\arg Y|\ge \frac{\sqrt3}{2|Y|}\ge\frac{\sqrt3}{2v(p^E)}.
\tag{11}
$$
But all exponents in $Z'$ are at least $qg$, which is greater than $6E$. In fact $E=(a/3)q^{b-1}$ and $q^{b-1}\mid g$ since $c_1=q$ is coprime to the other $c_i$. Now use $q>2a$ in (7). Also $n\ge p^{2qg}$ by (1). From the explicit arguments of the factors in $Z'$ we get
$$
 |\sin\arg Y|\le\alpha_n+\sum_{1\notin S,\ S\ne\varnothing}\alpha_{p^{e_S}}
 \le\frac{\sqrt3}{2}\left(p^{-12E}+\frac{p^{-6E}}{1-p^{-2}}\right)
 <\frac{\sqrt3}{2v(p^E)}.
$$
For the last inequality use $v(x)\le 2x^2$ for $x\ge2$. This contradicts (11). Both cases of (8) have been excluded, proving that some underlying prime has full period $L$.

## 7. From one scalar to all multipliers

Fix any prime $q\mid |G|$ with $\operatorname{ord}_q(p)=L$. Suppose the kernel of $M\to\mathbf F_q^\times$ is nontrivial. Its fixed group $H$ contains a subgroup of order $q$, so it is a proper fixed plane of order $p^e$ with scalar period $L$. Section 2 gives $L=3e$ with $e$ odd. Thus (5) applies even if no proper period occurs. By (5) every prime divisor $r$ of $|G|$ has $p^e$ of order three modulo $r$. Thus $r\mid v(p^e)=|H|$. Every member of the kernel is therefore one modulo every such $r$, contradicting faithfulness of joint reduction. This proves the theorem.
