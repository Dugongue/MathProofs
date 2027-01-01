# Extending the completion inequality to paths of length five

For the [positive completion problem](../TernaryCompletion/Completion.md) write $p=p(E),q=q(E),t=t(E)$ for a nonzero Hermitian three-by-three block matrix $E$ with zero diagonal blocks. The quotient to bound is $(p+q)/(t+q)$, whose supremum gives the inverse generalized visibility for three ternary measurements in arbitrary finite dimensions. Use
$$
 r=q/p,\qquad d=t/p .
$$
Write $z$ for the normalized square contribution of Section 4 there, recalled below. We have $1/2\le r\le2$ and $-r\le z\le1$.

**Theorem.** For all real $a,b$,
$$
 (3+12a^2)d\ \ge\
 1+4a+(2+4z)a^2+8ab(1+z)
 -48b^2(d+r). \tag{1}
$$
In particular,
$$
 \frac{p+q}{t+q}<\frac{17}{12}<1+s_*
 \quad\text{if either}\quad
 r\ge\frac{59}{100}\quad\text{or}\quad z\ge-\frac13 .
$$
Here $s_*$ is the [phase parameter](../TernaryPhaseOptimum/Root.md). It suffices to have the second condition for one choice of optimizing isometries and their unitary extensions. The inequality gives a coupled test on $r,z$ as well as these separate cutoffs. Section 4 strengthens (1) further with a weighted overlap term.

The additional paths compare the two routes around a square. They produce a new gain even when the original contribution from squares is negative. In particular $1+z\ge1-r>0$ throughout the interval $1/2\le r<3/5$.

## 1. Transport and the regular test

Use the [regular incidence description](../TernaryCube/Three.md) of the grid $(\mathbb Z/3)^3$. Each coordinate line $h$ has three points $x_i=s_i^{-1}h$ in the group indexing, with $(s_0,s_1,s_2)=(1,u,v)$. Each point belongs to three lines, once in each position. The regular inequality for a minimizer $D$ in $t$ reads
$$
 \bigoplus_x D\ \ge\ \sum_h E^{(h)}
$$
where $E^{(h)}$ is $E$ on the ordered points of $h$ and zero elsewhere. Indeed the $(i,j)$ entry on the line has row $s_i^{-1}h$ and column $s_j^{-1}h$, exactly the translation by $s_i^{-1}s_j$. Thus every family of maps $V_x$ from the block space $K$ to a common space satisfies
$$
 \sum_x\operatorname{Tr}(D V_x^*V_x)
 \ \ge\ \sum_h\sum_{i\ne j}\operatorname{Tr}(E_{ij}V_{x_j}^*V_{x_i}). \tag{2}
$$

Choose isometries attaining
$$
 p=\max_{W_i}\sum_{i\ne j}\operatorname{Tr}(E_{ij} W_j^* W_i)
$$
as in [completion duality](../TernaryCompletion/Completion.md), and extend them to unitaries with common enlarged domain containing $K$. Use the unitary of position $i$ to move from $x_i$ to $h$, and its adjoint in reverse. All transports start with inclusion of $K$. Write $T_{\ell,x}$ for the isometry obtained along the shortest path from $x$ to the line $\ell$ if its distance is one or three in the incidence graph. Such a path is unique since either $x$ belongs to $\ell$ or exactly one of its two fixed coordinates needs to change.

For each ordered pair $h,\ell$ of parallel lines differing in just one fixed coordinate put
$$
 p_{h,\ell}=\sum_{i\ne j}\operatorname{Tr}
 (E_{ij} T_{\ell,x_j}^*T_{\ell,x_i}),
 \qquad z=\frac{1}{108p}\sum_{h,\ell}p_{h,\ell}.
$$
There are four such $\ell$ per $h$, and $-q\le p_{h,\ell}\le p$ follows from the max formula applied with both signs.

## 2. Two more steps

For each $\ell$ take two families of maps $P_{\ell,x},Q_{\ell,x}$. The first is $T_{\ell,x}$ at distance one, $aT_{\ell,x}$ at distance three, and zero otherwise. The second vanishes except at distance five. There $x$ differs in both fixed coordinates from $\ell$. The two orders of changing these coordinates lead to two shortest paths, each consisting of two point-to-point moves through lines followed by the last step into $\ell$. Define $Q_{\ell,x}$ to be the **sum** of these two transports.

Use (2) for $V_x=P_{\ell,x}+bQ_{\ell,x}$ and average over all 27 choices of $\ell$. The short part alone has left side $(3+12a^2)t$ by counting at each point. Its right side is
$$
 (1+4a+2a^2+4za^2)p .
$$
Indeed for each ordered pair of distinct points on $h$, the component $\ell=h$ gives their direct transport product. Four nonparallel lines through the two points contribute the same product with weight $a$, and the two nonparallel lines through the third point on $h$ give it with weight $a^2$, by canceling common final transports. Four parallel lines displaced in one coordinate give the $p_{h,\ell}$ terms after summing pairs. No other line is at distance at most three from both points.

The left side has no mixed term since the supports in $x$ are disjoint. The mixed term on the right is exactly
$$
 8ab(1+z)p . \tag{3}
$$
To check this, first take the term with $Q$ at $x_i$ and $P$ at $x_j$. The change from $x_i$ to $x_j$ must correct one of the two wrong coordinates. Pick one of the two other directions and one of its two nonzero steps, denoted by the vector $v$. This determines the remaining correction and hence $\ell$, the line through $x_j+v$ in the third direction. Conversely these four choices give all possibilities, and $x_j$ is at distance three. One of the paths from $x_i$ goes by $x_j$, so canceling the shared final path leaves $W_j^*W_i$ with weight $a$. The other goes by $x_i+v$ and then across $h+v$ to $x_j+v$. Canceling the common final step into $\ell$ leaves exactly $T_{h+v,x_j}^*T_{h+v,x_i}$ with weight $a$. Thus the first mixed term gives $4ab(1+z)p$. The other term is its conjugate, proving (3).

Choose a positive completion $G$ of $E$ off the diagonal with diagonal trace sum $q$, and factor $G_{ij}=B_i^*B_j$. Write $S=D+\sum_iG_{ii}\ge0$. In (2) the difference of the left and right sides evaluated on $Q$ alone, averaged over $\ell$, is
$$
 \mathcal D=
 \frac1{27}\sum_{\ell,x}\operatorname{Tr}(S Q_{\ell,x}^*Q_{\ell,x})
 -
 \frac1{27}\sum_{\ell,h}
 \left\|\sum_i Q_{\ell,x_i} B_i^*\right\|_{\rm HS}^2 . \tag{4}
$$
This uses the fact that each point occupies every position once. At every point there are twelve lines at distance five, and each sum of two transports has norm at most two. Consequently $0\le\mathcal D\le48(t+q)$. Combining the three terms of the quadratic in $b$ gives (1).

## 3. Explicit consequences

At each $r$ the comparison with $17/12$ asks for $d>d_0=(12-5r)/17$. Testing (1) at $d_0$ and subtracting its left side from its right side, with the difference multiplied by 17, gives
$$
 -19+15r+68a+(-110+60r+68z)a^2
 +136ab(1+z)-576(1+r)b^2. \tag{5}
$$
Positivity suffices since the difference decreases with $d$.

For $59/100\le r\le3/5$ use $a=37/125,b=9/1000$ and $z\ge-r$. At $z=-r$ expression (5) is increasing in $r$ since $15-8a^2-136ab-576b^2>0$. At $r=59/100$ it is strictly positive, as one sees by substitution. In fact
$$
 -\frac{203}{20} +68\frac{37}{125}
 -\frac{2868}{25}\left(\frac{37}{125}\right)^2
 +136\frac{37}{125}\frac9{1000}\frac{41}{100}
 -576\frac{159}{100}\left(\frac9{1000}\right)^2>0 .
$$
For $r\ge3/5$ the same substitution also works since the slope stays positive. In the case $z\ge-1/3$ take $a=1/3,b=1/54$. The minimum of (5) over $r\ge1/2$, $z\ge-1/3$ is at the two lower endpoints. Before multiplying by 17, the short part there gives $-13/918$ and the new gain is $8/243-8/459>13/918$. This proves both assertions.

More generally, when $z>-1$, optimizing $b$ and then $a$ in (1) gives
$$
 (3d-1)\left(12d-2-4z-\frac{(1+z)^2}{3(d+r)}\right)\ \ge\ 4 .
$$
Indeed the optimum $b$ is $a(1+z)/(12(d+r))$, and the resulting quadratic must be nonnegative for all $a$ after moving all terms to the left. Its leading coefficient is positive since its linear coefficient is nonzero. This strictly improves the best bound from the short paths alone when $z>-1$.

## 4. A stronger estimate from the same paths

One may replace the coefficient $48(d+r)$ in the last term of (1) by
$$
 48(d+r)-16r(1-u)-\frac{4(1+z)^2}{3r},\qquad
 u=\frac{z+\sqrt{(4r^2-z^2)(4r^2-1)}}{4r^2}. \tag{6}
$$
We prove this by bounding (4) in both places. All Hilbert-Schmidt inner products below are taken with real part and direct sums over the indicated indices divide their squared norms by 27.

For the negative term in (4) consider only $(\ell,h)$ with support for both $P$ and $Q$ on $h$. These are disjoint nonparallel lines. Exactly one point of $h$, say $x_j$, is at distance three from $\ell$. The other two are at distance five. Use the arrays
$$
 N_{\ell,h}=T_{\ell,x_j}B_j^*,\qquad
 L_{\ell,h}=\sum_i Q_{\ell,x_i} B_i^* .
$$
The norm squared of $N$ is $12q$, since for each $h$ and $j$ one has four choices of $\ell$ with $x_j$ as the unique near point. By (3) their inner product is $4(1+z)p$, removing the scalar factors $2ab$ from the expansion. Thus the subtracted sum of squares in (4) is at least $4(1+z)^2p^2/(3q)$ by Cauchy-Schwarz.

For the first term in (4), use the ordered indices $h,i,j,v$ of the mixed-term count, with $i\ne j$. Write $T_i=T_{h+v,x_i}$ and $T_j=T_{h+v,x_j}$ for this paragraph. With $\widetilde W_i$ denoting the full unitary extensions and $J$ the inclusion, form the three arrays
$$
 X=T_i B_i^*,\qquad
 Y=T_j B_j^*,\qquad
 Z=\widetilde T_j\widetilde W_j^*\widetilde W_i J B_i^* .
$$
Here $\widetilde T_j$ is the same path as $T_j$ without the initial inclusion. Each array has squared norm $8q$, by the four choices of $v$ and the two choices of the other index per fixed point on $h$. The inner products of $X,Y$ and $Z,Y$ are $4zp$ and $4p$ respectively, by the square and the direct transport scores. After normalization, projecting $X,Z$ onto $Y$ and using Cauchy-Schwarz on the two remainders gives
$$
 \langle X,Z\rangle\le8q\left[
 \frac z{2r}\frac1{2r}
 +\sqrt{1-\frac{z^2}{4r^2}}\sqrt{1-\frac1{4r^2}}\right]=8qu .
$$

For each $(\ell,x)$ at distance five, the two possible first moves into distinct coordinate lines give two distinct positions of $x$, called active here. The indexing $h,i,j,v$ exactly records a pair $(\ell,x)$ and a choice of active position $i$. Indeed $x=x_i$, $h$ is the line used first, $x_j$ corrects its coordinate, and $v$ corrects the other one. Composing $X,Z$ on the left with the final unitary passage from $h+v$ via $x_j+v$ into $\ell$ gives precisely the two paths in $Q_{\ell,x} B_i^*$, in opposite orders. On the second path the step back to $x_j+v$ cancels. Thus the contribution of all active $G_{ii}$ weights to the first term in (4) is $\|X+Z\|^2\le16q(1+u)$. Each point at a fixed inactive position has four choices of $\ell$ (both fixed coordinates change and the inactive direction is the direction of $\ell$). Its remaining contribution summed over positions is at most $16q$. The $D$ weight contributes at most $48t$ as before. This proves (6).

## 5. Optimizing the outer maps by polar decomposition

The two transports suffice for explicit cutoffs. A second refinement uses arbitrary maps on the distance-five pairs. It requires no choice of a completing diagonal or of $D$. For each such pair $(\ell,x)$ put
$$
 R_{\ell,x}=\sum_{h\ni x}\sum_{\substack{j\colon d_{\rm inc}(\ell,x_j)=3}}
 T_{\ell,x_j} E_{ji},\qquad x=x_i\text{ on }h .
$$
Here $d_{\rm inc}$ denotes incidence distance. Exactly two terms enter this sum, one for each coordinate that can be corrected. Let $R_x$ be the column obtained by stacking $R_{\ell,x}$ over the twelve lines at distance five from $x$, and set
$$
 g=\frac{1}{27p}\sum_x\operatorname{Tr}\sqrt{R_x^*R_x}.
$$
Then
$$
 (3d-1)\left(12d-2-4z-\frac{g^2}{d+r}\right)\ge4,\qquad
 g\ge\frac{|1+z|}{\sqrt3}. \tag{7}
$$

Indeed replace $Q_{\ell,x}$ by arbitrary maps $U_{\ell,x}$ on these pairs whose stacked columns $U_x$ are contractions, taking zero elsewhere. The mixed term in (2) after averaging is
$$
 \frac{2ab}{27}\sum_x\operatorname{Re}\operatorname{Tr}(U_x^*R_x).
$$
By choosing the polar partial isometries this equals $2abpg$. The cost of these maps in (4) is at most $t+q$, by the contraction condition and nonnegativity of the subtracted term. Optimizing in $b$ and $a$ proves the first bound. The original stacked $Q_x$ has norm at most $\sqrt{48}$, so testing the trace norms with $\pm Q_x/\sqrt{48}$ and using (3) proves the second. In particular the new estimate always implies the bound optimized from (1).

For example $g\ge1$ suffices for the strict $17/12$ comparison throughout $1/2\le r\le3/5$, even using only $z\ge-r$. In fact substitute $d_0=(12-5r)/17$ into
$$
 (3+12a^2)d\ge 1+4a+(2+4z)a^2+\frac{a^2 g^2}{d+r}
$$
with $a=3/10$. The difference of the right and left sides multiplied by 17 is at least
$$
 -19+15r+68a-(110+8r)a^2+\frac{17^2 a^2}{12(1+r)}.
$$
This is positive at $r=1/2$ and increasing throughout the interval. The inequalities leave open the unrestricted comparison for low ratios when the additional contributions are small.
