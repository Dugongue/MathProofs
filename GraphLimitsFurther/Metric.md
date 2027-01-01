# The exact cone optimum in a cross-distance interval

[Justin Bronder, Open Problem 6.3](https://hexagonmath.org/pdf/2612.13359v1#page=16) asks whether the cone example optimizes the CAT(0) edge sum of $K_4\sqcup K_3$. We prove that it does when the twelve cross distances lie in $[13/28,15/28]$. The proof permits arbitrary asymmetry within this interval, which strictly contains the box $[23/48,25/48]$ of [Bronder, Theorem 3.4](https://hexagonmath.org/pdf/2612.13359v1#page=9). The unrestricted value remains open here.

Let $A$ have four labels and $B$ three. Denote the distances within $A$ by $a_{ij}$, those within $B$ by $b_{kl}$, and the cross distances by $x_{ik}$. Write $a,b,m$ for the respective averages over six, three and twelve entries. For the full distance matrix $D$ we require

$$
Z(D)=2\max_p p^\top Dp\le 1,
$$

with $p$ ranging over probability vectors on the seven labels. The objective is $F=6a+3b$.

**Theorem.** Among CAT(0) configurations satisfying this normalization and $13/28\le x_{ik}\le15/28$, the largest possible $F$ is exactly

$$
M=\max_{0\le\theta\le\pi/2}
\frac{12\cos\theta+6\sin\theta}
{\max_{0\le t\le1}
\left(3t^2\cos\theta+\tfrac83(1-t)^2\sin\theta+4t(1-t)\right)}.
$$

At every maximizer the distances are constant on each of the three blocks. All terminating decimals below denote exact rationals.

## Reduction to a comparison of means

Use the product of two metric stars, one with four rays and one with three, with the Euclidean product distance. This is CAT(0). Place each label of $A$ on a different ray of the first star at radius $u=\cos\theta$, keeping its second coordinate at the center. Do the reverse for $B$ at radius $v=\sin\theta$. This is the cone example of [Bronder, Section 3](https://hexagonmath.org/pdf/2612.13359v1#page=7). Its three distances are $2u,2v,1$. For fixed mass $t$ on $A$ the quadratic form is maximal when the masses in each group are uniform. Thus the denominator defining $M$ is precisely the normalization factor for this example.

The maximum exists by continuity and exceeds $6.24$, as witnessed by $(u,v)=(336,377)/505$ and the value $10490/1681$ in Bronder's Theorem 3.2. Uniform tests on each clique give $a\le 2/3$ and $b\le3/4$ for every normalized configuration. If $F>6.24$, then $a^2+b^2>1$. Indeed, $b>2.08-2a$, and $a^2+(2.08-2a)^2$ decreases up to $a=2/3$ on the allowed interval, where it still exceeds one. Hence a maximizing cone after normalization has cross distance

$$
\tfrac12\sqrt{a^2+b^2}\in [1/2,15/28].
$$

For the upper bound it suffices to prove that whenever $F>6.24$ in the stated interval,

$$
4m^2\ge a^2+b^2. \tag{1}
$$

Indeed, the product of stars with radii $a/2,b/2$ then has the same edge sum and cross distance at most $m$. Its uniform tests at every mass split are bounded by the corresponding tests on $D$. This gives $F\le M$ by homogeneity. If (1) is strict, all mixed tests for the stars are strictly below one. The cross distance for the stars before any rescaling is strictly above $1/2$ since $a^2+b^2>1$. Consequently their quadratic test increases from either pure endpoint toward the interior, since both pure values are at most one. Thus the maximum test is mixed and the stars can be scaled up if (1) is strict.

## The quadrilateral slacks

Assume henceforth $F>6.24$ and $4m^2\le a^2+b^2$. We will show that each distance block is constant and equality holds. Set $y_{ik}=x_{ik}^2$, write $Y$ for their mean and decompose

$$
y_{ik}=Y+r_i+c_k+w_{ik}.
$$

Here $r_i,c_k$ are row and column means minus $Y$, and $w$ has zero row and column sums. Define

$$
R=3\sum_i r_i^2,\quad C=4\sum_k c_k^2,\quad
W=\sum_{i,k}w_{ik}^2,\quad V=R+C+W=\sum_{i,k}(y_{ik}-Y)^2.
$$

For each pair $i<j$ and $k<l$, put

$$
E_{ij,kl}=y_{ik}+y_{il}+y_{jk}+y_{jl}-a_{ij}^2-b_{kl}^2.
$$

These eighteen numbers are nonnegative by CAT(0) midpoint comparison. Let $E$ be their sum and set

$$
P=3\sum_{i<j}(a_{ij}-a)^2+6\sum_{k<l}(b_{kl}-b)^2.
$$

Summing the slacks gives

$$
0\le E+P=18(4Y-a^2-b^2)\le72(Y-m^2).
$$

In particular $\sqrt Y\ge 1/2$. Since the mean minimizes squared deviation,

$$
12(Y-m^2)\le\sum_{i,k}(x_{ik}-\sqrt Y)^2
\le \frac{V}{(13/28+1/2)^2}.
$$

The range of the $y_{ik}$ has length at most $1/14$. Bounding the variance by squared deviation from the midpoint of this interval gives

$$
V\le 3/196,\qquad E+P\le 6.5V<0.1. \tag{2}
$$

We need some consequences of projecting the slack array onto its rows, columns and mixed part. All norms used below are Euclidean norms of the entries.

**Mixed part.** Subtract row and column means from the $6$ by $3$ slack array and add back the grand mean. This orthogonal projection leaves precisely the array of the four-entry sums of $w$ on the rectangles. Its squared norm is $2W$, by applying the identity

$$
\sum_{i<j}(z_i+z_j)^2=(n-2)\sum_i z_i^2
$$

to zero-sum vectors of lengths $n=4,3$ successively. A sharper projection suffices here. The row-pair vectors of the form $(z_i+z_j)_{i<j}$ with $\sum_i z_i=0$ form a three-dimensional subspace of $\mathbb R^6$ orthogonal to constants. The corresponding column-pair space has dimension two in $\mathbb R^3$. Projecting onto the tensor product of these spaces also leaves exactly the same array. By permutation symmetry the squared norm of the projection of any coordinate vector onto either factor is the dimension divided by the number of coordinates, by taking the trace. Each projected array coordinate vector therefore has norm $\sqrt{(3/6)(2/3)}$. Nonnegativity of the slacks gives

$$
\sqrt{2W}\le E/\sqrt3,\qquad
W\le E^2/6\le 0.11V. \tag{3}
$$

**Row and column parts.** Write $\overline{a^2},\overline{b^2}$ for the means of the squared internal distances. If $e_{ij}$ denotes the mean of $E_{ij,kl}$ over column pairs, then

$$
a_{ij}^2-\overline{a^2}=2(r_i+r_j)-e_{ij}+E/18.
$$

For the average $e'_{kl}$ over row pairs we similarly have

$$
b_{kl}^2-\overline{b^2}=2(c_k+c_l)-e'_{kl}+E/18.
$$

A sum $r_i+r_j$ is the difference of the means on this pair and its complement, hence at most $1/14$. A sum $c_k+c_l$ is the negative of the remaining column deviation, hence at most $(2/3)/14$. Also $\overline{a^2}-a^2$ and $\overline{b^2}-b^2$ are each at most $P/18$. Thus (2) gives

$$
a_{ij}^2\le4/9+2/14+0.1/18<0.594,\qquad
b_{kl}^2\le9/16+4/42+0.1/18<0.665. \tag{4}
$$

Let $P_A,P_B$ be the two terms of $P$. In the first projection identity, the norm of $(e_{ij}-E/18)$ is at most $\sqrt{5/6}\, E/3$, by centering six nonnegative entries of sum $E/3$. Similarly the column error has norm at most $\sqrt{2/3}\, E/6$. On the left, the norm of the centered squares is at most the norm about the constant $a^2$ or $b^2$, respectively. Using (4) to bound $a_{ij}+a$ and $b_{kl}+b$ and the zero-sum identity above gives

$$
\begin{aligned}
1.44\sqrt{P_A}+\sqrt{5/18}\,E&\ge\sqrt{8R},\\
1.57\sqrt{P_B}+\tfrac13 E&\ge\sqrt{6C}.
\end{aligned}
$$

For example the first line follows by multiplying the row identity's norm bound by $\sqrt3$, and the second by multiplying by $\sqrt6$. Dividing by $1.44$ and $1.57$ and applying the triangle inequality to the two coordinates gives the weaker convenient estimate

$$
\sqrt P\ge1.56\sqrt{R+C}-0.84 E.
$$

If $V>0$, then (2) implies $E/\sqrt V\le 6.5\sqrt3/14<0.81$. By (3),

$$
\sqrt P\ge(1.56\sqrt{0.89}-0.84\cdot0.81)\sqrt V,
\qquad P>0.60V. \tag{5}
$$

## Moving the two midpoints

For each rectangle let

$$
\begin{aligned}
L&=y_{ik}+y_{il}-y_{jk}-y_{jl},\\
N&=y_{ik}-y_{il}+y_{jk}-y_{jl},\\
H&=y_{ik}-y_{il}-y_{jk}+y_{jl}.
\end{aligned}
$$

The CAT(0) comparison at arbitrary positions on the two geodesics gives, for $s,t\in[-1,1]$,

$$
0\le E_{ij,kl}+sL+tN+stH+s^2a_{ij}^2+t^2b_{kl}^2.
$$

Indeed take weights $(1+s)/2,(1-s)/2$ on $i,j$ and $(1+t)/2,(1-t)/2$ on $k,l$. Apply convexity of squared distance along each geodesic with the CAT(0) subtraction of the product of the weights times the squared length. The right side bounds four times the squared distance between the resulting points.

Only $w$ contributes to $H$, so $|H|\le2\sqrt W$ by Cauchy–Schwarz. By (2) and (3) we have $\sqrt W<0.041$. Bounding $stH$ from above by $\sqrt W(s^2+t^2)$ and using (4), we may replace the quadratic terms by $0.635s^2+0.706t^2$. Take $s=-L/(2\cdot0.635)$ and $t=-N/(2\cdot0.706)$, admissible because $|L|,|N|\le 2/14$. This proves

$$
E_{ij,kl}\ge\frac{L^2}{4\cdot0.635}+\frac{N^2}{4\cdot0.706}.
$$

Over all rectangles $\sum L^2=16R+4W$ and $\sum N^2=18C+6W$. These follow by taking pairwise differences in one coordinate and pairwise sums in the other, using the zero-sum identity and $\sum_{i<j}(z_i-z_j)^2=n\sum_i z_i^2$ for centered vectors. The mixed terms vanish by the zero marginal sums of $w$.

Consequently $E\ge6.25(R+C)+3.6W$. If $V>0$, combining (3) and (5) gives

$$
E+P>(6.25-2.65\cdot0.11+0.60)V>6.5V,
$$

contradicting (2). Thus $V=0$. Equation (2) implies $P=E=0$, so the three blocks are constant and $4m^2=a^2+b^2$. This proves (1) and the equality statement.
