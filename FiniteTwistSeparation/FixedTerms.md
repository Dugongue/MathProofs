# Simultaneous recovery of fixed terms from finite observations

The lifting problem in [Finite powers in a separation argument](LiftedTerms.md) gives fixed upper terms and many multisets of lower terms. Here we prove a linear bound on the number of observations from which the fixed terms **cannot be read off directly**. The same observations work at arbitrarily many places. The bound on failures is sharp even for two twists.

This concerns the term identities in the [separation argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/RecurrencesAndSeparation/Separation.lean) and [lift setup](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/RecurrencesAndSeparation/LinearIndependence.lean) of the anonymous project *gln*. We use the algebraic multiset formulation, with all needed hypotheses below. The examples concern this formulation.

## 1. A selection lemma

Write
$$
 D(H)=\max(H,2H-2).
$$
Suppose $H\ge1$ and $w\in\mathbb R^H$ has strictly positive coordinates. Take $b>0$ and a nonempty set of places. At each place $v$ let $E_v$ be a nonnegative real matrix with $H$ columns and finitely many rows, with column sums $w$. Let $C_v$ be a nonnegative column of total mass $b$ indexed by these rows.

Let $m_j$ be any nonempty family of nonnegative columns of length $H$ with $w\cdot m_j\ge b$. We say a row at $v$ detects $j$ when the corresponding coordinate of $E_vm_j-C_v$ is strictly positive.

**Lemma.** There is a single set of at most $D(H)$ rows across the places detecting every $j$ such that
$$
 w\cdot m_j>b\qquad\text{or}\qquad E_vm_j\ne C_v\text{ for some }v .
 \tag{1}
$$

To prove it, normalize each column to $p_j=bm_j/(w\cdot m_j)$ and let $P$ be their real affine hull. It has dimension at most $H-1$. Regard the rows of
$$
 p\longmapsto E_vp-C_v
$$
as affine functions on $P$. Their sum for each $v$ vanishes identically. Thus their nonnegative span is their linear span $W$, because each negative row is the sum of all its companions at its place.

If the rows have no common zero in $P$, then $1\in W$. Indeed a finite basis of the rows gives an inconsistent affine linear system, so linear elimination gives a nonzero constant. Express $1$ as a nonnegative combination of at most $\dim W\le H$ rows. To see the size bound, take an expression with minimal support. A dependence would allow varying the coefficients until one vanishes with none negative. Some selected row is positive at each $p_j$, hence also at $m_j$ by nonnegativity of $E_v$ and $m_j\ge p_j$.

Suppose instead the rows have a common zero in $P$. Their dimension $d$ is at most $\dim P\le H-1$. When $d=0$, every $p_j$ satisfies all equations. Any one row with positive coordinate of $C_v$ then detects all columns with excess mass, as required.

For $d>0$, choose at most $2d$ rows whose nonnegative span is $W$. Here is a proof. Choose a nonzero row and express its negative as a nonnegative combination of linearly independent nonzero rows by the same minimal support argument. Together these $k+1$ rows positively span a subspace of dimension $k\ge1$, since they have a dependence with all coefficients strictly positive. Project onto the quotient and continue by induction. The selected rows in the quotient can be lifted, since every remaining correction in the previous subspace is available as a nonnegative combination. The total number is at most $k+1+2(d-k)\le2d$.

If the selected rows are all nonpositive at $p_j$, every row is zero there since $W$ contains both signs. Also, at least one selected row has positive coordinate of $C_v$. Otherwise all selected rows are nonnegative at every $p_j$, forcing all of them to vanish there by the same argument with signs reversed. They would then vanish on $P$, contradicting $d>0$. That one row detects excess mass whenever all rows vanish at $p_j$. This proves the lemma. $\square$

## 2. The linear bound

Let $X$ be a set with positive integral weights, and $L$ another set. Each $y\in L$ lifts to a finite nonempty multiset $\Delta(y)$ on $X$. Extend weights and lifts additively, taking $w(y)=w(\Delta(y))$. Suppose we have an upper multiset $U$ of weight $b>0$ and lower multisets $Y_j$ of weight at most $s$ with
$$
 \Delta(Y_j)\ge U \qquad(j\in J\ne\varnothing),
$$
where the inequality compares multiplicities. Let
$$
 \mathcal H=\{y:w(y)\le s,\ \Delta(y)\text{ meets }U\},\qquad
 H=|\mathcal H|<\infty,\qquad B_j=Y_j|_{\mathcal H}.
$$
Meeting refers to supports. In particular $H\ge1$ and $\Delta(B_j)\ge U$.

For each place in a nonempty family, let $E_v$ assign to a lower label $y$ a multiset of cardinality $w(y)$ in some set depending on $v$. Use its additive extension. Assume
$$
 E_v(Y_j)=C_v+O_{v,j},\qquad |C_v|=b,\qquad
 \#\{j:a\in O_{v,j}\}\le h_0
 \tag{2}
$$
for every place and every value $a$.

**Theorem.** Apart from at most $D(H)h_0$ indices $j$ we have
$$
 \Delta(B_j)=U,\qquad E_v(B_j)=C_v\quad\text{for every }v .
 \tag{3}
$$
In particular, $|J|>D(H)h_0$ suffices for a simultaneous solution occurring as a submultiset of an observation.

Apply Section 1 to the multiplicity vectors of the $B_j$ on $\mathcal H$. At $v$ take the rows indexed by the support of $C_v$ and all values occurring in the $E_v(y)$ with $y\in\mathcal H$. This gives finite matrices even if the ambient value sets are infinite. Since $\Delta(B_j)\ge U$ and all weights are positive, failure of the first equality of (3) is equivalent to excess mass. Hence all failures are detected by the selected rows. By (2), each such row detects at most $h_0$ indices, since $B_j\le Y_j$. This proves the theorem.

In [Finite powers](LiftedTerms.md), apply this with $U=U_0$. Once (4) there has been reached, the extra bound (6) there can therefore be reduced to $|J|>D(H)h_0$ for conclusion (7) when the place set is nonempty. The case $b=0$ has the immediate solution given by the empty multiset. The new threshold guarantees occurrence, without insisting on repeated occurrence of any one solution. We did not need separation of the moving terms in this last step.

For simultaneous solvability with a given $U$ one also needs to test only subfamilies of at most $H$ places, even if different observations are used for different subfamilies. Indeed on the affine hyperplane $w\cdot m=b$, the affine equations given by all rows have a basis of size at most $H$. Use the places supplying these rows. Every integral nonnegative solution there with lift $U$ solves the entire system. If the basis is empty and the place set nonempty, one arbitrary place suffices.

## 3. Sharpness for recovery from observations

Fix $H\ge2$ and $h_0\ge1$. Use $H$ static lower labels $y_1,\ldots,y_H$ each lifting to the same weight-one upper label $x_0$. Put $U=H[x_0]$. At the $i$-th place, $1\le i<H$, assign the value $1$ to $y_i$ and $2$ to all other static labels. Let $C_i$ be one copy of $1$ and $H-1$ copies of $2$.

For the observations use each of the following multiplicity vectors exactly $h_0$ times, at distinct successive exponents $j$ starting at zero:
$$
 \mathbf 1\pm(e_i-e_H)\qquad(1\le i<H).
$$
At each exponent append one fresh lower label lifting to $z_j$ of weight one. At the $i$-th place for a vector with displayed index $i$, let the appended label give the value $2$ for the plus sign and $1$ for the minus sign. At every other place assign it a fresh value different from $1,2$. Then (2) holds. At any given place the extra copy of $1$ occurs at $h_0$ exponents and the extra copy of $2$ at $h_0$ exponents. The remaining extra values are distinct. Yet (3) fails at **every** exponent, exactly $(2H-2)h_0$ of them. In fact the only static solution has multiplicity vector $\mathbf1$, which occurs in none of these observations as a submultiset lifting to $U$.

To realize the separated upper twists in this example, take upper labels $x_m,z_m$ for all integers $m$, all of weight one, with the shift adding one and the identity as the two permutations. Use the independent functions of positive integers $h$
$$
 \phi_{x_m}(h)=(2^m)^h,\qquad
 \phi_{z_m}(h)=(3\cdot 2^m)^h .
$$
Independence follows from Vandermonde since the bases are distinct. The shift multiplies by $2^h$ and the lift sum of each observation is $H+(2^h)^j 3^h$. Thus the separated two-twist hypotheses in Section 1 of [Finite powers](LiftedTerms.md) hold, with the sample threshold there satisfied for sufficiently large $h_0$. We can append arbitrarily many successful observations using the vector $\mathbf1$ and fresh moving labels giving fresh values at every place.

For $H=1$ sharpness of the abstract bound already follows by taking $U=[x]$, a unique lower label lifting to $2[x]$, and $h_0$ copies of the observation consisting of that lower label once. At a single place use two copies of one value, of which one is prescribed. This establishes sharpness for the number of failures in Section 2. It does not assert a lower bound on the number of powers for every method of finding a solution outside the observations. These proofs are informal.
