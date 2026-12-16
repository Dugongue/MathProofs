# A spatial decomposition and two roots for the connective constant

Let $\mu$ be the connective constant for nearest-neighbour self-avoiding walks on $\mathbb Z^d$, $d\ge2$. Rooted counts start at zero. The range of a path is its diameter in the maximum norm, including both endpoints.

We cut at extrema in path order, so numerous crossings of one grid line can cost just one piece. Evaluating a single polynomial from a box at two levels gives a logarithmic error of $o(1/m)$ at box width $8m$ in the plane, using [Lu, Theorems A and B](https://arxiv.org/pdf/2612.12470v2). The finite certificate itself is unconditional.

The fixed-end bridge bound and perpendicular-face pairing are from [*Finite boxes and the connective constant*](https://itsdavis.com/solved-conjectures/results/square-lattice-saw/), curated by OpenAI Codex and [Cinna Davis](https://itsdavis.com/). Its [locality estimate](https://itsdavis.com/solved-conjectures/results/square-lattice-saw/locality/) uses a translated grid and gives a logarithmic error of order at most $(\log m)\exp(-a_d\log^\ast m)/m$. We give a direct transfer from displacement tails to errors for strips and spatial exclusion.

## The certificate

Fix an integer $m\ge2$. A weak bridge in a signed coordinate starts at a minimum and ends at a maximum in that coordinate. Ties are allowed. Count a walk once per eligible signed coordinate. Let $F_m(z)$ sum $z^{|\beta|}$ over all self-avoiding weak bridges $\beta$ with range at least $m$ and strictly below $8m$. Length counts edges. The sum is finite since each walk fits in a translated box with $8m$ vertices per side. Put

$$
R=(100dm)^{10d},\qquad F_m(s_m)=R^{-16},\qquad F_m(t_m)=R,\qquad 0<s_m<t_m.
$$

The positive roots exist and are unique by positivity and the straight walks.

Let $\mu_b$ denote the growth rate in $\mathbb Z\times\{0,\ldots,b-1\}^{d-1}$, taking the maximum over starting points. Let $\lambda_b$ denote the growth rate on the full lattice with returns forbidden whenever the intervening subwalk has range less than $b$. The three limits exist by submultiplicativity.

**Theorem.** We have

$$
t_m^{-1}\le \mu_{8m}\le\mu\le\lambda_{4m}\le s_m^{-1},
\qquad
\log(t_m/s_m)\le 17\log R/m. \tag{1}
$$

In two dimensions, for some $c>0$ and all sufficiently large $m$,

$$
\log(t_m/s_m)\le m^{-1}\exp(-c\sqrt{\log m}). \tag{2}
$$

This also encloses the growth rate on a square-lattice cylinder of circumference $8m$, by embedding the strip and lifting cylinder walks. These bounds give no identification with a known special constant. All logarithms are natural.

## 1. Splitting an arbitrary walk

Call an endpoint exposed if it is extremal in some signed coordinate on the piece. A walk of range at least $4m$ admits a partition into consecutive nonempty pieces of range less than $4m$, with every cut exposed on both incident pieces. If $K$ pieces have range at least $2m$, the total number can be kept at most $4K-3$.

Take a coordinate of maximal range $D\ge4m$, sign it so a minimum precedes a maximum, and shift its minimum to zero. Choose times $a<b$ with values $0,D$. Let $r$ be the first time after $a$ hitting $\lfloor D/2\rfloor$. Choose $v$ minimizing the coordinate on $[r,b]$, and then $u$ maximizing it on $[a,v]$. Thus $a<u\le v<b$.

Both $[a,u]$ and $[v,b]$ are bridges of range at least $2m$. The intervening interval, if nonempty, is a reverse bridge. Indeed $u\ge r$ by first hitting, so $v$ is still a minimum on $[u,v]$. Cut at $a,u,v,b$, discarding zero-length pieces. The two outside intervals inherit the required exposure at $a,b$. Exposure persists under any further restriction retaining the endpoint.

Repeat on every child of range at least $4m$. Length strictly decreases. In the resulting tree each internal vertex has at most five children and at least two children of range at least $2m$. With $I$ internal vertices the latter children total $I-1+K$, so $I\le K-1$. There are at most $4I+1$ leaves. This proves the assertion even for walks with repeated vertices.

## 2. Fixed ends and the lower bound

Write $x=1/\mu$. In the box of side $8m$ fix a signed coordinate and endpoints $p,q$. Let $B$ sum the weights $z^{|\beta|}$ of bridges with these data. Then $B(1/\mu_{8m})\le \mu_{8m}\le 2d$.

Indeed concatenate any number of such bridges, alternating with time reversal reflected in the longitudinal coordinate, and put one positive longitudinal step after each. The transverse ends match. The occupied slabs are disjoint and the fixed span recovers all separators, even at span zero. For $0<z<1/\mu_{8m}$ the sum of weights of all tube walks from $p$ bounds $(zB(z))^k$ for every $k$. Take roots and use continuity. Summing over endpoints and directions, allowing all placements in the box, gives $F_m(1/\mu_{8m})\le2d(8m)^{2d}2d<R$. This proves the first inequality of (1).

## 3. Mass of exposed pieces

For $1/(2d)\le z\le x$ consider nonempty self-avoiding walks of range less than $4m$ starting at zero with both endpoints exposed. Their total weight is at most $R$. Those with range at least $2m$ have total weight at most

$$
R\sqrt{F_m(z)} \qquad\text{if }F_m(z)\le1. \tag{3}
$$

A bridge of range less than $8m$ with fixed endpoints and direction has mass at most $P=2d(16m)^d$ by summing the placements from Section 2. With the further requirement of range at least $m$ its mass is at most $F_m(z)$ by translation.

Fix the two signed supporting faces and the final vertex. Opposite faces give a bridge. For the same face, split at the first vertex farthest from that face. Both parts are bridges after reversing one. Dropping mutual avoidance bounds the mass by a product for a fixed split vertex. If the original range is at least $2m$, at least one part has range at least $m$, by the triangle inequality.

For perpendicular faces use coordinates $X,Y$ with initial point $p$ on $X=0$ and final point $q$ on $Y=0$, with both coordinates nonnegative. Put $a=X(q)$. For paths with $\max X\le2a$ pair any two by following the first, stepping in the negative $Y$ direction and following the second in reverse under

$$
(X,Y,Z)\longmapsto(2a-X,-1-Y,Z).
$$

This gives a bridge in $X$ of range less than $8m$, with fixed ends. Indeed the $Y$ span is at most $8m-1$ and all additional transverse coordinates stay within $4m-1$ of their common starting values. The unique step across the separating plane recovers the pair. If this family has mass $A$, then $zA^2\le P$. Restricting both members to range at least $m$ gives $zA^2\le F_m(z)$ for the restricted mass.

Otherwise split at the first maximum $M>2a$ in $X$. The prefix is a bridge. For the suffix use $X'=M-X$ so its maximum is at most $M\le 2(M-a)$. The preceding pairing applies to this suffix for fixed split vertex. Again an original range of at least $2m$ forces at least one part to have range at least $m$.

Each factor costs at most $P$, and a required long-range factor costs at most $P\sqrt{F_m(z)}$ when $F_m(z)\le1$. Empty factors cost one. The two supporting directions, final vertex, split vertex or unsplit option, and choice of required factor cost at most $8(2d)^2(8m)^{2d}$ in total. Multiplication by $P^2$ is still below $R$, proving (3).

## 4. The upper bound

If $1/(2d)\le z\le x$ and $F_m(z)\le R^{-16}$, the total weight for the spatially relaxed rule of width $4m$ is finite. Indeed all leaves in Section 1 are self-avoiding under that rule. The first and last leaves each have bounded total weight, say at most $C_m\ge1$, since there are finitely many possibilities. Each interior leaf costs at most $R$, and a large interior leaf costs at most $R^{-7}$ by (3).

The ordered translated pieces reconstruct the walk. Ignore compatibility and sum by their number $L$ and their small or large pattern, with $K$ large pieces. For $K\ge2$ and $L\le4K-3$ the total at a fixed pattern is at most

$$
C_m^2 R^L R^{-8(K-2)}\le C_m^2 R^{16-4K}.
$$

There are at most $2^{4K+1}$ patterns over all such lengths. The sum converges. Walks of smaller range and any bounded number of pieces contribute finite mass as well.

The ordinary susceptibility diverges at $x$ since $c_n\ge\mu^n$. Thus $F_m(x)>R^{-16}$ and $s_m<x$. Apply the same argument at $s_m$, or use $\lambda_{4m}\le2d$ if $s_m<1/(2d)$. This proves the other bound in (1). Every exponent in $F_m$ is at least $m$, so $(t_m/s_m)^m\le R^{17}$.

## 5. Displacement controls both roots

Let $T\ge m$ be an integer. If the contribution to $F_m(x)$ from lengths below $T$ is at most $R^{-16}/2$, the same holds at $s_m$. Dilation of the rest therefore gives

$$
\log(t_m/s_m)\le(17\log R+\log 2)/T . \tag{4}
$$

For $d=2$ use [Lu's preprint, version 2](https://arxiv.org/pdf/2612.12470v2), taking $\gamma=1/2$ in Theorem B. For some $a,C>0$ and all large $n$, the uniform walk has probability at most $\exp(-\sqrt n)$ of Euclidean diameter above $n\exp(-a\sqrt{\log n})$, while $\log(c_n x^n)\le\exp(C\sqrt{\log n})$ by Theorem A. Take $T=\lfloor m\exp((a/2)\sqrt{\log m})\rfloor$. For $m\le n<T$ the diameter threshold is below $m$. The short contribution is at most

$$
4\sum_{n=m}^{T-1}\exp\left(\exp(C\sqrt{\log n})-\sqrt n\right)
\le 4\sum_{n\ge m}\exp(-\sqrt n/2)<R^{-16}/2
$$

eventually. Substitution in (4) gives (2) after decreasing the constant. The asymptotic improvement uses the two cited estimates. The roots, the finite bounds and their computability require neither.

More generally, suppose in any fixed dimension that for some $0<\nu<1$ and $b>0$ the critical mass $x^n$ times the number of $n$-step walks of range above $n^\nu$ is at most $\exp(-n^b)$ for all sufficiently large $n$. The same argument using $T=\lceil m^{1/\nu}\rceil$ gives $O((\log m)m^{-1/\nu})$ for the logarithmic gap. This is a conditional implication.

The accompanying program checks the cuts on all square-lattice self-avoiding walks through length eight and all unrestricted seven-step walks, together with small fixed-end bridge tests. A [companion product](Product.md) gives a separate exact representation of the constant.

[Back to overview](README.md)
