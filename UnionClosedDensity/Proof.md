# Frankl's conjecture at density 17/80

**Theorem.** Let $\mathcal F$ be a finite union-closed family with a nonempty member on a ground set of size $n$. If $|\mathcal F|\ge (17/80)2^n$, some point belongs to at least half the members.

Our input is the boundary method and local theorem of X. Bai, [*The union-closed sets conjecture for dense families*](https://www.alphaxiv.org/abs/2612.union-closed-sets-conjecture-dense-families), and the antipodal argument of *An antipodal Fourier estimate and abundant elements in union-closed families*. The new estimate uses the integrality of an odd function on the sign cube. A derivative test controls large individual coefficients. For small coefficients we evaluate a characteristic function at a period of the integers. We state the boundary implication used below explicitly. The density restriction remains.

## 1. Distance from linear functions

Let $D$ be an odd function of independent uniform signs with values in $\{-1,0,1\}$. Write

$$
 s=\mathbb E D^2,\qquad c_i=\mathbb E[D x_i],\qquad
 L=\sum_i c_i x_i,\qquad u=\sum_i c_i^2,\qquad
 \delta=\mathbb E(D-L)^2=s-u .
$$

We claim

$$
 \delta\ge\frac{4s}{3}\left(\frac25-s\right). \tag{1}
$$

The cases $s=0$ and $s\ge2/5$ are immediate. For $0<s\le4/25$ and $u>0$ put $J=L/\sqrt u$. Then $\mathbb E J^2=1$ and $\mathbb E J^4\le3$ by expansion. Cauchy–Schwarz on the support of $D$ and then on the covariance gives

$$
 u=(\mathbb E DJ)^2\le s\,\mathbb E[D^2 J^2]
 \le s\big(s+\sqrt{2s(1-s)}\big).
$$

This also holds if $u=0$. Now $\sqrt{2s(1-s)}\le7/15+s/3$ on this interval, since the difference of the squares in the latter direction is $(49-380s+475s^2)/225$, decreasing and positive there. This proves (1).

Suppose $4/25\le s\le2/5$. If $a=|c_i|\ge1/6$ for some $i$, then $a\le\mathbb E|D|=s$. Let $\partial_i$ be half the difference of the positive and negative slices. We have

$$
 \delta\ge\mathbb E(\partial_iD-c_i)^2
 =\mathbb E(\partial_iD)^2-c_i^2
 \ge a(1/2-a).
$$

The first inequality uses contraction of the half-difference in mean square. The last uses $\mathbb E\partial_iD=c_i$ and the half-integral values of $\partial_iD$. The lower bound is at least $\min(1/18,s(1/2-s))$ by concavity. Both terms dominate the right side of (1), whose maximum is $4/75$.

It remains to consider $|c_i|<1/6$ for every $i$. If (1) fails, then $\delta<4/75$ and

$$
 u>s-\frac{4s}{3}(2/5-s)\ge 68/625 .
$$

Independence gives

$$
 \mathbb E\cos(2\pi L)=\prod_i\cos(2\pi c_i)
 \le \exp(-2\pi^2 u)<0.118 ,
$$

using $\log\cos x\le-x^2/2$ for $|x|<\pi/2$ by integration of the tangent, with natural logarithm. On the other hand, $R=\operatorname{dist}(L,\mathbb Z)$ has $\mathbb E R^2\le\delta$ since $D$ is integral. The function $t\mapsto \cos(2\pi\sqrt t)$ is decreasing and convex on $[0,1/4]$ since $\sin x-x\cos x\ge0$ for $0\le x\le\pi$. Thus

$$
 \mathbb E\cos(2\pi L)=\mathbb E\cos(2\pi R)
 \ge\cos\left(2\pi\sqrt{\mathbb E R^2}\right)
 >\cos(4\pi/\sqrt{75})>0.118 .
$$

For exact numerical checks, $\sum_{j=0}^6 y^j/j!>500/59$ at $y=2(3.1415)^2(68/625)$, and $1-x^2/2+x^4/24-x^6/720>59/500$ at $x=4(22/7)/\sqrt{75}$. Use $3.1415<\pi<22/7$ and the Taylor bounds. This contradiction proves (1).

## 2. Fourier estimate

For any indicator $g$ on a uniform sign cube write $p=\mathbb E g$ and $W_k$ for the squared Walsh mass at degree $k$. Apply (1) to $D(x)=g(x)-g(-x)$. Then $s\le2p$, the odd mass of $g$ is $s/4$, and $W_1=u/4$. Bounding the weights for even positive degrees by $1/3$ and those for odd degrees above one by $1/4$ gives

$$
 \sum_{k\ge1}\frac{W_k}{k+1}
 \le \frac{p-p^2}3-\frac{s}{48}+\frac u{16}
 \le \frac{p-s/2}3+\frac s2\cdot\frac7{20}
 \le \frac7{20}p . \tag{2}
$$

The middle inequality uses $p^2\ge s^2/4$ and $u\le7s/15+4s^2/3$.

## 3. Application to union-closed families

We use the following implication from Sections 2–3 of *An antipodal Fourier estimate and abundant elements in union-closed families*, following Bai. Suppose in every positive dimension, for each down-set $Q$ of density $q$ and each coordinate $j$, writing $t_j$ for the fraction of all vertices in $Q$ missing $j$ that leave $Q$ on adding $j$ (denominator the whole cube), one has

$$
 q(1-q)\le\sum_j t_j(t_j+\beta).
$$

Then for $n\ge2$, if every ordered pair $i\ne j$ has at least $(\beta/4)2^n$ members of $\mathcal F$ containing $i$ and missing $j$, the mean size in $\mathcal F$ is at least $n/2$. Indeed the boundary proof there uses that when $q+\max_j t_j\le1-\beta$ the displayed estimate implies $\sum_j t_j\ge q$ by division by $1-q$. The subsequent boundary comparison has expansion factor one and is independent of the numerical value of $\beta\in(0,1)$.

For $\beta=7/40$ the required inequality follows from (2). Let $g_j$ be the absent slice minus the present slice of $1_Q$ at $j$, an indicator with mean $2t_j$. Its Walsh coefficient at $S$ is twice that of $1_Q$ at $S\cup\{j\}$ with absence encoded by the positive sign. Counting each nonconstant coefficient of $1_Q$ once by Parseval gives

$$
 q(1-q)=\frac14\sum_j\sum_{k\ge0}\frac{W_k(g_j)}{k+1}
 \le\frac14\sum_j\left(4t_j^2+\frac7{20}\cdot2t_j\right).
$$

Finally, Bai's local theorem states that if $\mathcal F$ contains more than $2^{|Y|}/4$ subsets of a set $Y$, at least one nonempty, then some point of $Y$ belongs to at least half of $\mathcal F$. For $n\ge4$ apply this whenever more than $2^{n-4}$ members miss both points of some pair, taking $Y$ to be the remaining ground set. Otherwise, if no point has frequency at least one half, the number containing $i$ and missing $j$ for each ordered pair is at least

$$
 |\mathcal F|/2-2^{n-4}\ge (7/160)2^n .
$$

The boundary implication now contradicts the assumed frequencies. For $n\le3$, a singleton member gives the conclusion by adjoining it to members missing its point. Without singletons any two nonempty members intersect, so one or two nonempty members suffice. With at least three nonempty members the mean size is at least $3/2$. This completes the proof.

