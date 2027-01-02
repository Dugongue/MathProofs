# A smooth rational hypersurface retaining the point counts at every prime

Here is a variant of [Strong approximation and integral attainment](Local.md) in which the reduction modulo two also carries the original zeta function. The change of the quadratic part and the use of two different linear factors are both important. We also obtain a topological suspension formula.

Take **any** integer polynomial $P(e,x)$ with a parameter $e$ and a list $x$ of length $d$. Fix any even $r\ge4$. Define
$$
\begin{aligned}
 D&=v(v+1)+\sum_{i=1}^4 b_i^2+(2w-1)^2,\quad A=P(e,x)D,\\
 W&=(2y-1)(3z-1)A,\\
 Q&=\sum_{i=1}^r (u_i^2+u_i h_i+h_i^2),\\
 \mathcal Y: \quad & t(t+1)+W^2+Q=0 .
\end{aligned}
$$

**Theorem.** This is a smooth family over the integer parameter line with geometrically integral rational fibres. For each integer $e$ the following hold.

* Integral solvability is equivalent to that of $P(e,x)=0$. The family has sections over every strict overring of $\mathbb Z$ in $\mathbb Q$. Over every number field the generic fibre has strong approximation off a finite set of places exactly when that set contains a finite or complex place.
* Over $\mathbb C$ the fibre has the homotopy type of the $2r$-fold unreduced suspension of $Z=\{t(t+1)+W^2=0\}$ in the coordinates $(x,v,b,w,y,z,t)$. Thus it is at least $(2r-2)$-connected. Over number fields all adelic points pass étale Brauer–Manin descent.
* For every finite field, its cardinality of points and that of $P(e,x)=0$ determine one another by explicit affine formulas with nonzero slope depending only on the field and $d,r$. Hence each local zeta function determines the other, even at primes of bad reduction of the input.

For a Diophantine polynomial representing a computably enumerable complete set this combines computably enumerable complete integral solvability with the three assertions. By §5 of the linked proof the same family occurs as the normalized full-subrank witnesses of a tensor with just one variable entry.

## 1. Geometry and approximation

The proof over the integers is by positivity. The two linear factors never vanish, $D>0$, $Q$ is positive definite and $t(t+1)$ is nonnegative. Conversely a solution of the input extends by $t=u=h=0$. The sections with $D=0$ in §2 of the linked proof work unchanged.

Project to $(e,x,v,b,w,z)$, leaving $y,t,u,h$ in the fibres. In characteristic two the $t$ derivative is one. Otherwise simultaneous vanishing of the $t,u,h$ derivatives gives $t=-1/2$ and $Q=0$ by Euler's identity, even in characteristic three. Thus $W^2=1/4$ and the $y$ derivative is nonzero. This proves smoothness. In odd characteristic replace $y$ by $W$ on the open where $(3z-1)A\ne0$ if this polynomial is nonzero. When it vanishes identically keep $y$ free and set $W=0$. In characteristic two use $z$ instead, with coefficient $A$. The open in each nontrivial replacement is dense by monicity in $t$. More precisely, localization at the coefficient is injective, so integrality on the open implies integrality on the whole fibre. In each case the remaining quadric has a smooth rational point at the origin and is geometrically integral. Indeed each pair in $Q$ factors into independent linear forms over an algebraic closure except in characteristic three, where it is a square. Even there we have at least four independent squares. A product of two linear forms has polar rank at most two. Projection from the origin gives rationality.

For approximation in characteristic zero, fix the base variables including $z$. Completing the square in $t$ and using
$$
 4(u_i^2+u_ih_i+h_i^2)=(2u_i+h_i)^2+3h_i^2
$$
gives a nondegenerate quadratic form at level one after replacing $y$ by $2W$ or leaving it free when its coefficient is zero. This form contains $r+1\ge5$ unit squares, so the same isotropy argument and [Colliot-Thélène and Xu, Proposition 3.2](https://arxiv.org/abs/1112.2991) apply. Every base point has the lift $y=1/2$, $t=u=h=0$, integral at odd places for integral base coordinates. The smooth projection argument in §2 of the linked proof therefore gives sufficiency including arbitrary local opens. Conversely integrality at all finite places, $|t|<1$ at all complex places and $0<|t|_v<1$ at one place above three contradict the norm bound if only real places are omitted. The same local construction works with $h=0$, $y=1/2$ and $u_1=3$ at that finite place, all other $u_i=0$. Positivity still forces $-1\le t\le0$ at every real embedding.

## 2. The entire homotopy type

Over $\mathbb C$ write $Q=\sum a_i c_i$ by a linear change. The projection from $U=\{a\ne0\}$ to the direction $a/\|a\|$ is a homotopy equivalence to $S^{2r-1}$ by the affine bundle argument of [§3](Local.md). Its complement $B=Z\times\mathbb C^r_c$ is smooth by the $t,y$ derivative test and its normal bundle is trivialized by the differential of $a$. Take a tubular neighborhood $N$ with this identification. Then $N\simeq B$ and $U\cap N\simeq B\times S^{2r-1}$. The map to $N$ corresponds to projection on $B$. The map to $U$ corresponds up to homotopy to projection on the sphere. Indeed shrink each nonzero normal vector radially to zero in tubular coordinates and take the direction of $a$ along this path. The direction extends at the limit as the original unit vector by the chosen differential.

The homotopy pushout of $U\leftarrow U\cap N\to N$ is the whole space up to homotopy. For this open cover the double mapping cylinder projects to the space with a homotopy inverse given by a subordinate partition of unity, interpolating along the interval over the intersection. Hence the desired space is homotopy equivalent to the double mapping cylinder of the two projections, namely the join $S^{2r-1}*B$. Since $B\simeq Z$, associativity of joins gives the stated suspension. This argument applies also to the sum of squares in the linked proof. For the geometric fundamental group, constant Brauer group and finite étale descent use the comparison and Kummer argument in §3 there, with the same rational point and connectivity.

## 3. An invertible point-count formula

Work over $\mathbb F_q$ at any parameter. Write $L$ for the input count, $B$ for the count of $A=0$ in $N=d+6$ variables and $D_0$ for the count of $D=0$ in six variables. Then
$$
 q^N-B=(q^d-L)(q^6-D_0),\qquad
 D_0=\begin{cases}
 q^5& q\text{ even},\\
 q^5-\epsilon^3 q^2 &q\text{ odd},
 \end{cases}
$$
where $\epsilon$ is the quadratic character of $-1$ for odd $q$. For even $q$ solve uniquely for $b_1$ since squaring is bijective. For odd $q$ use the six-square count of [§4](Local.md).

For the count $Z_0$ of the same equation defining $Z$, now over the finite field,, set
$$
 m=\begin{cases}q-1 &\operatorname{char}\mathbb F_q\in\{2,3\},\\
 q-2 &\text{otherwise},\end{cases}
 \qquad
 c=\begin{cases}q&q\text{ even},\\q-\epsilon&q\text{ odd}.\end{cases}
$$
When $A=0$ each base point has $2q^2$ lifts. Otherwise for each nonzero $W$ there are $m+1$ pairs $(y,z)$ giving it. This follows by fixing a nonzero first factor when both factors vary, and by leaving the unused variable free when one is constant. For $W=0$ there are $q^2-(q-1)(m+1)$ such pairs. The conic in $t,W$ has $c$ points by solving for $W$ in characteristic two or using two squares in odd characteristic, of which two have $W=0$. Hence
$$
 Z_0=2q^{N+2}+(q^N-B)(m+1)(c-2q).
$$

Finally put $H=r$ except in characteristic three, where $H=r/2$. The number of representations of $s$ by $Q$ is
$$
 q^{2r-1}+\eta q^{2r-H-1}(q\,\mathbf1_{s=0}-1),
 \qquad
 \eta=\begin{cases}
 1 &\operatorname{char}\mathbb F_q\ne3,\\
 \epsilon^{r/2}&\operatorname{char}\mathbb F_q=3 .
 \end{cases}
$$
Indeed outside characteristic three a single pair is either split or a quadratic norm, so the coefficient of $q\,\mathbf1_{s=0}-1$ for one pair is $1$ or $-1$. Convolution of $r$ identical distributions gives the formula since $r$ is even and this centered function convolves with itself to $q$ times itself. In characteristic three each pair is $(u_i-h_i)^2$ with one free coordinate, so the same calculation applies to $r/2$ pairs of squares with $r$ free coordinates. Summing gives
$$
 \#\mathcal Y_e(\mathbb F_q)
 =q^{N+2r+2}+\eta q^{2r-H-1}(qZ_0-q^{N+3}).
$$
Each displayed change of count is invertible over $\mathbb Q$ since $D_0<q^6$ and $c<2q$. Applying these identities over every extension gives both directions for the local zeta functions $\exp(\sum_{j\ge1}\#X(\mathbb F_{q^j})T^j/j)$.

The same count information is retained by the [open graph packing construction](Graph.md) and the [integral Hessian construction](Cubic.md). Apply each to the affine scheme of the given fibre and divide its count by that of its indicated smooth factor. The factors have integral points, so the divisors are nonzero over every finite field. This conclusion concerns the specified solution loci. It does not require any inference from a graph optimum.
