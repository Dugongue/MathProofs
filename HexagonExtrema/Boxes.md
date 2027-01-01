# Geometric domination of lattice boxes of arbitrary shape

Write $[a]=\{1,\ldots,a\}$ and let $B=[a_1]\times\cdots\times[a_d]$ with positive integer side lengths in nondecreasing order. A set $S\subseteq B$ covers its own points and all points of $B$ on lines through two distinct points of $S$. Write $D(B)$ for the least size of a set covering $B$.

For each nonempty list of side lengths, define

$$
V=\prod_{i=1}^d a_i,\quad V_j=\prod_{i=1}^j a_i,\quad
M=\min_{1\le j\le d} V_j^{1/(2j-1)},\qquad
G(a_1,\ldots,a_d)=\sqrt{V/M}.
$$

Define $F(a_1)=1$ and, for $d\ge2$, set

$$
F(a_1,\ldots,a_d)=
\min\left\{a_1 F(a_2,\ldots,a_d),\ G(a_1,\ldots,a_d)\right\}.
$$

**Theorem.** For every fixed $d\ge1$, uniformly over all side lengths,

$$
D(B)\asymp_d F(a_1,\ldots,a_d).
$$

The same order suffices and is necessary for covering any fixed positive fraction of $B$, with constants also allowed to depend on that fraction.

This answers [Problem 15.9 of *Geometric domination in lattice grids*, Hexagon 2612.07591v1](https://hexagonmath.org/pdf/2612.07591v1#page=47). The proposed order in that problem fails already for $[n]^2\times[n^2]$. Here $M=n^{2/3}$, $G=n^{5/3}$ and $F(n,n^2)=n$, so the order is $n^{5/3}$. The proposed expression gives $\min(n^2,n^2,n^{8/5})=n^{8/5}$, smaller by a factor of $n^{1/15}$.

The two branches of the formula have different geometric origins. Slicing fixes the shortest coordinate. In the other branch, a projection to the first $j$ coordinates limits how many pairs can reach a typical fiber. The matching construction uses short directions on those coordinates, extending the two endpoints along the remaining axes by a common interpolation rule.

## The lower bound from projected endpoints

Fix $0<\tau\le1$. We prove by induction on $d$, for every such $\tau$, that a set $S$ covering at least $\tau V$ points has size $s\gg_{d,\tau} F$. The case $d=1$ follows from $s\ge1$.

First count the points covered within their own layer of constant first coordinate, using only selected points of that layer. If they number at least $\tau V/2$, then at least $\tau a_1/4$ layers have covered fraction at least $\tau/4$. Induction in these layers gives $s\gg_{d,\tau} a_1 F(a_2,\ldots,a_d)$.

Otherwise at least $\tau V/2$ points are covered by lines on which the first coordinate varies. Lines containing fewer than $M$ points of $B$ account for at most $s^2 M$ points. If this is at least $\tau V/4$, we have $s\gg_\tau G$. We may therefore assume that at least $\tau V/4$ points are covered by lines on which the first coordinate varies and which contain at least $M$ points of $B$.

Choose $j$ attaining the minimum defining $M$, so $V_j=M^{2j-1}$. Project to the first $j$ coordinates and write $W=V/V_j$ for the size of a fiber. For a projected point $q$, call a selected point eligible if some line through it with varying first coordinate and at least $\max(2,M)$ grid points meets the fiber of $q$ at a grid point. Let $e(q)$ be the number of eligible selected points.

Each selected point is eligible for at most

$$
O_d(V_j/M^{j-1})
\tag{1}
$$

projected points. For $j=1$ this is immediate. Otherwise, write $y$ for the selected point's projection and $v$ for the primitive integer direction of a witnessing line. The lattice points on the line differ by integer multiples of $v$, by Bézout's identity. In every coordinate $|v_i|\le2a_i/M$, since for $M\ge2$ the span is at least $(M-1)|v_i|$, and for $M<2$ the line still has at least two grid points by the definition of eligibility.

We have $q_i-y_i=t v_i$ for a single integer $t$ with $|t|\le a_1$, because $v_1\ne0$. For $t\ne0$ there is also the bound $|v_i|\le a_i/|t|$. Since $M\le a_1\le a_i$, the number of projected points for fixed nonzero $t$ is at most

$$
O_d\left(\frac{V_j}{\max(M,|t|)^j}\right).
$$

Summing over $t$ gives (1) since $j\ge2$, and $t=0$ contributes just one point.

Each line in the count meets a given fiber at most once, and both endpoints of a selected pair defining it are eligible there. Thus such lines cover at most $\binom{e(q)}2$ points of the fiber. At least $\tau V_j/8$ fibers have at least $\tau W/8$ points covered by these lines. On each, $e(q)\gg_\tau \sqrt W$. Summing and using (1) gives

$$
V_j\sqrt W\ll_{d,\tau}\sum_q e(q)
\ll_d s V_j/M^{j-1}.
$$

It follows that $s\gg_{d,\tau} M^{j-1}\sqrt W=\sqrt{V/M}$, completing the induction.

## An interpolation lemma for long sides

We use coordinates starting at zero in this lemma.

**Lemma.** Let $p$ be an odd positive integer and $a\ge(100p)^2$. There is a set $U\subseteq\{0,\ldots,a-1\}$ of size $O(\sqrt a)$ such that for every integer $2p\le t<3p$ coprime to $p$ and every $0\le x<a$ integral there are $u,w\in U$ with

$$
x=(1+t/p)u-(t/p)w.
\tag{2}
$$

**Proof.** Set $L=\lfloor(a-1)/p\rfloor$ and choose $q$ to be the largest power of two at most $\sqrt a/(100p)$. We have $L\ge a/(2p)$ and $4pq\le L/20$. Form a set $T\subseteq\{0,\ldots,L\}$ from the multiples of $q$ and two intervals of $4pq$ consecutive integers each, one starting at zero and one starting at $\lceil 3L/8\rceil$. The second interval lies in $[3L/8,L/2]$. Then $U=pT$ has size $O(L/q+1+pq)=O(\sqrt a)$.

Put $\alpha=p+t$ and $\beta=t$. These are coprime, of opposite parity, and $3p\le\alpha<4p$, $2p\le\beta<3p$. We seek $\alpha A-\beta B=x$ with $A,B\in T$.

* If $\beta$ is odd, choose $B$ in the first interval solving $\beta B\equiv-x\pmod{\alpha q}$. It exists since $\beta$ is coprime to $\alpha q$ and the interval has length at least $\alpha q$. Then $A=(x+\beta B)/\alpha$ is a nonnegative multiple of $q$ at most $(L+1)/3+L/20\le L$.
* If $\alpha$ is odd, choose $A$ in the second interval solving $\alpha A\equiv x\pmod{\beta q}$. Now $B=(\alpha A-x)/\beta$ is a multiple of $q$. It is nonnegative since $\alpha A\ge9pL/8\ge p(L+1)>x$, and at most $L$ since $\alpha A\le2pL\le\beta L$.

Taking $u=pA$ and $w=pB$ proves (2). The same $U$ works for all the indicated $t$. $\square$

## The upper bound

We use induction on dimension and, within a dimension, on volume. In one dimension two points suffice, or one for a singleton. Slicing into $a_1$ layers gives the first branch of $F$ by induction. It suffices to treat the case $F=G$.

For use when $M$ is bounded, any box admits a covering set of size $O_d(\sqrt V)$. Indeed, in each interval $\{0,\ldots,a-1\}$ with $a\ge9$ put $q=\lfloor\sqrt a\rfloor$ and take all multiples of $q$ in the interval together with $\{0,\ldots,2q-1\}$. Every $x$ in the interval is $2u-w$ with $u=q\lceil x/(2q)\rceil$ and $w=2u-x$ in the selected set. Here $u\le (a-1)/2+q\le a-1$. For smaller intervals take every point. The Cartesian product works since the coefficients are common to all axes. If the two endpoints coincide the point is itself selected. Translation gives the asserted bound.

### Directions on the first coordinates

Choose a fixed $0<\delta<1/4$ with $4\binom d2\sqrt\delta\le1/2$, then choose $c>0$ with $2c<\min(1/100,\delta/4)$. Assume $M$ sufficiently large in terms of these constants, as the preceding construction treats bounded $M$.

Take $j$ attaining $M$. For $i\le j$ we have $M\le a_i\le M^2$. Indeed the lower bound is $M\le a_1$, and the upper bound follows from $V_j=M^{2j-1}$ and $V_{j-1}\ge M^{2j-3}$ for $j\ge2$, with $a_1=M$ if $j=1$. For $i>j$ we have $a_i\ge M^2$ by $V_{j+1}\ge M^{2j+1}$ when $j<d$.

By Bertrand's postulate choose an odd prime $cM\le p\le 2cM$. For $i\le j$ put

$$
r_i=\min\left(p-1,\left\lfloor\frac{\delta a_i}{4p}\right\rfloor\right).
$$

We claim $\prod_{i\le j}(r_i+1)>p^{j-1}$. In fact,

$$
\prod_{i\le j}\frac{r_i+1}{p}
\ge\prod_{i\le j}\min\left(1,\frac{\delta a_i}{4p^2}\right).
$$

If all factors on the right are one, the claim follows. Otherwise put $D=\delta M^2/(4p^2)>1$. The product on the right is at least $D\prod_{i\le j}(a_i/M^2)=D/M>1/p$, since at least one factor uses the second entry and $a_i/M^2\le1$.

In the first $j$ coordinates take the union $Y$ of the two residue classes $0$ and $(1,0,\ldots,0)$ modulo $p$, restricted to their box. In each coordinate $i>j$ take the set $1+U_i$ from the lemma with $a=a_i$, possible since $a_i\ge M^2\ge(100p)^2$. The product

$$
S_0=Y\times\prod_{i>j}(1+U_i)
$$

has size $O_d((V_j/p^j)\sqrt{V/V_j})=O_d(G)$, since $p\asymp_d M$ and $a_i\ge M$ for $i\le j$.

Let $Q$ be a target point and $Q'$ its first $j$ coordinates. Suppose that in at most one of these coordinates the distance to the nearer end is less than $\lfloor\delta a_i\rfloor$. Choose one of the two residue classes $z$ distinct from $Q'$ modulo $p$. As in the short-direction argument of Lemma 3.1 of the cited paper, project the integer vectors in $\prod_{i\le j}\{0,\ldots,r_i\}$ into $\mathbb F_p^j/\langle z-Q'\rangle$. There are more vectors than the $p^{j-1}$ possible images. A difference $v$ of distinct vectors with equal image satisfies $|v_i|\le r_i$ and is a nonzero multiple of $z-Q'$ modulo $p$, since $r_i<p$.

Reverse $v$ if necessary so that in the exceptional coordinate it points toward the farther end or has zero component. All points $Q'+hv$ for integers $0\le h\le4p$ are in the projected box since $4p r_i\le\lfloor\delta a_i\rfloor$. There is a unique $t$ in $[2p,3p)$ with $Q'+tv\equiv z\pmod p$, and $t$ is coprime to $p$. Thus $Q'+tv$ and $Q'+(t+p)v$ are distinct points of $Y$. The linear combination with coefficients $1+t/p$ and $-t/p$ gives $Q'$.

For each remaining coordinate apply (2) to $x=Q_i-1$ with this very same $t$. Adding one to both endpoints preserves the interpolation since the coefficients sum to one. We have obtained two distinct points of $S_0$ whose line contains $Q$.

### The remaining boxes

The remaining targets belong to at most $4\binom j2$ boxes, formed by choosing two of the first $j$ axes and an end on each, then keeping only the $\lfloor\delta a_i\rfloor$ layers at that end on both axes. Ignore empty boxes. Each such box $B'$ has smaller volume. To control its cost even after reordering the sides, observe that

$$
G=\max_{\varnothing\ne J\subseteq\{1,\ldots,d\}}
\left(\prod_{i\in J}a_i\right)^{(|J|-1)/(2|J|-1)}
\left(\prod_{i\notin J}a_i\right)^{1/2}.
$$

Indeed, for fixed cardinality the maximum takes the shortest sides in $J$. In every term, the exponents of any two distinct coordinates sum to at least $1/2$. For a singleton $J$ at most one exponent is zero, and for larger $J$ all exponents are at least $1/3$. Consequently

$$
F(B')\le G(B')\le\sqrt\delta\,G(B)=\sqrt\delta\,F(B),
$$

where the functions of boxes use sorted side lengths. The sum of all child costs $F(B')$ is therefore at most $F(B)/2$. Taking the induction constant at least twice the constant for $S_0$ and large enough for the bounded-$M$ and lower-dimensional cases closes the induction. The resulting set covers the whole box.
