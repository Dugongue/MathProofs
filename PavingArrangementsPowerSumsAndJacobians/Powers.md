# Sums of powers in characteristic greater than the exponent

Let $V_e$ be the space of homogeneous forms of degree $e$ in $n$ variables. Fix $n\ge3$, $k\ge2$, $d\ge1$, and $N=k^{n-1}$. Consider

$$
\Psi:(V_d)^N\longrightarrow V_{kd},\qquad
(G_1,\ldots,G_N)\longmapsto\sum_i G_i^k .
$$

**Theorem.** Over any algebraically closed field of characteristic zero or $p>k$, every degree-$kd$ form is a sum of $N$ such powers. There is no restriction involving $d$ and $p$. Except for $(n,k)=(3,2)$, every form has a representation at which the differential is onto, including the zero form.

In the regular cases the restriction of the universal map over $\mathbb Z[1/k!]$ to its smooth locus is smooth and surjective. In particular families of forms have such representations étale locally. Over a strictly henselian local ring in which $k!$ is invertible the representation exists over the ring itself.

When $(N-1)\dim V_d<\dim V_{kd}$ the maximum and generic numbers of summands both equal $N$, by the dimension bound on the image with $N-1$ summands. For fixed $n,k$ this holds for all sufficiently large $d$ by the leading terms of the binomial coefficients.

[Brosch and Shapiro, *A uniform bound for sums of powers of complex forms*](https://arxiv.org/abs/2612.09441), hereafter BS, prove the complex bound and also treat binary forms. We follow their diagonal orbit and unit-square construction (Lemmas 2–3 and Proposition 4). The new step is to balance **all the partial sums** of the remaining exponents. This replaces a lift involving high-degree multinomials with initial coefficients involving at most $k$ factors. We make no positive-characteristic assertion about binary forms with $k\ge3$.

## 1. A regular zero

Work over an algebraically closed field as in the theorem. Set one variable to 1, giving polynomials of degree at most the specified bound in $X,Y,Z_1,\ldots,Z_{n-3}$. For a residue vector $\gamma$ modulo $k$ in these free coordinates let $P_\gamma$ keep exactly its monomials. It suffices to find $G$ of degree at most $d$ and a residue $\chi$ with

$$
P_\chi(G^k)=0,\qquad H\longmapsto P_\gamma(G^{k-1}H)
\ \text{onto }P_\gamma V_{kd}\quad\text{for every }\gamma,\quad H\in V_d. \tag{1}
$$

Indeed use the $N$ diagonal translates of $G$ by $g\in\mu_k^{n-1}$ and multiply each by a scalar whose $k$th power is $g^{-\chi}$. The power sum is $NP_\chi(G^k)$. Its differential image is the span of all translates of $G^{k-1}V_d$, which contains every projected image by character orthogonality. The nonzero scalar $k$ in the differential is harmless.

A surjective differential gives a smooth point, so the image of the smooth locus contains an open neighborhood of zero. Every line through zero meets this open set away from zero. Scaling all summands by a common scalar gives every target with surjective differential. Existence of a smooth zero may be checked over a larger field, since the equations and the nonvanishing minor conditions define a finite type locus over the original algebraically closed field.

## 2. The weights

Write an exponent as $(a,b,z)$, with $z$ the tail. Write $z^*_j=\sum_{h\le j}z_h$. Give it three weights in decreasing order of priority,

$$
\sum_j(z^*_j)^2,\qquad -\left(\sum_j z^*_j\right)^2,\qquad a^2+b^2.
$$

Encode the lexicographic comparison of sums of $k$ weights by a single integral weight $w$ using sufficiently large successive multipliers. All relevant exponents are bounded. One can add a common constant to make weights nonnegative. Use coefficient $\tau^{w(a,b,z)}c_{abz}(\tau)$ in $G$, with $\tau$ a formal parameter and all constant terms nonzero.

Consider an output monomial $(ki+r,kj+s,T)$ with $0\le r,s<k$. Write $T^*_j=k h^*_j+R_j$ with $0\le R_j<k$, taking $h$ to be the successive differences of the floors. The first weight is minimized by balancing each prefix among the $k$ factors, raising precisely $R_j$ of them by one above $h^*_j$. The second weight forces these raised sets to be nested. Indeed its minimization maximizes the sum of pairwise intersection sizes of the raised sets, and all upper bounds are attained simultaneously by raising the first $R_j$ factors. This prescription has nondecreasing prefixes on each factor, since equal successive floors have nondecreasing residues. Thus it gives valid nonnegative tails and determines a unique multiset. At least one factor has tail $h$, since $\max_j R_j<k$.

Let $B$ be the last prefix residue, zero for empty tail. Put

$$
m=k-B,\qquad l=d-|h|,\qquad L=l-i-j,\qquad D=r+s .
$$

There are $m$ factors with available $X,Y$ degree $l$ and $B$ with degree $l-1$. The output degree condition is $D+B\le kL$. The last weight independently balances the first two exponents to $i,i+1$ and $j,j+1$. For every row divide by the power of $\tau$ given by these three unrestricted minima. Even if some corners are unavailable this gives no negative powers. At $\tau=0$ keep precisely the balanced choices that fit the degree bounds.

In the matrix for the second part of (1) scale each multiplier monomial by $\tau^w c_{abz}(0)$. Order the column tails by their prefix vectors lexicographically, and group rows by $h$ in the same order. At $\tau=0$ only multiplier tails with prefixes at least those of $h$ occur. For fixed $\gamma$ and $h$ the output tail $T$ is unique, since its prefix residues are known. Full row rank on the diagonal blocks therefore suffices. Rank at $\tau=0$ after these scalings implies rank over the Laurent series field.

## 3. Cancellation for $k\ge3$

Use $\chi=(k-1,k-1,0,\ldots,0)$. Take independent units $u,v$ transcendental over the ground field and set

$$
\lambda=-(k-1),\qquad c_{abz}(0)=\lambda^{ab}u^{(d-|z|)a}v^{(d-|z|)b}.
$$

For a cancellation row all tails coincide, and $L\ge2$. Write $a_0,b_0,c_0,d_0$ for the coefficients at the lower left, lower right, upper left and upper right corners of the unit square based at $(i,j)$ in that layer. The initial equation is

$$
k d_0^{k-2}\big(a_0d_0+(k-1)b_0c_0\big)=0.
$$

Indeed the two low coordinates belong either to the same factor or to different factors. Our constants solve it. Use the upper right coefficients as unknowns in increasing $i+j$ within each tail. The initial Jacobian is triangular with nonzero pivots $k d_0^{k-2}a_0$. Formal implicit lifting of the scaled equations, keeping the other coefficients fixed, gives exact cancellation.

## 4. Diagonal blocks for $k\ge3$

Identify the column indexed by multiplier powers $(a,b)$ with the formal monomial $x^a y^b$. Set $A=m-1$ and

$$
W=1+P+Q+\lambda PQ,\quad W_e=W\ (e\ge2),\quad
W_1=1+P+Q,\quad W_0=1 .
$$

Up to a nonzero scalar each diagonal row is $x^iy^j S_L(x,y)$, where

$$
S_L=[P^rQ^s]\,
W_L(P,Q)^A W_{L-1}(u^{-1}P,v^{-1}Q)^B W_L(xP,yQ). \tag{2}
$$

Omit a factor with zero exponent. Indeed one occurrence of the minimal tail is assigned to the multiplier. The remaining tail assignments give a multinomial on $k-1$ factors, nonzero in our characteristic. Divide each square by its lower left coefficient and absorb $\lambda^ju^l,\lambda^iv^l$ into $P,Q$. The short layers have the extra $u^{-1},v^{-1}$. The multiplier records its increments in $x,y$. This proves (2), also when different tails have the same total degree.

Within a fixed $h$, a dependence groups as a sum of $S_L$ times homogeneous polynomials of degrees $l-L$. Thus nonzero constant terms eliminate groups in increasing degree, by taking the lowest degree left. The final group needs only a nonzero symbol. The case $L=0$ occurs only for $D=B=0$, when all symbols are 1.

**Coefficient fact.** For $a\le k-1$, the coefficient of $P^iQ^j$ in $W^a$ is $\binom ai h_j$, where $h_j=[Q^j](1+Q)^{a-i}(1+\lambda Q)^i$. All boundary coefficients of this square are nonzero. For fixed $i$ there are no two consecutive zeros in range. Logarithmic differentiation after clearing the denominator gives

$$
(j+1)h_{j+1}=(a-i+i\lambda-(1+\lambda)j)h_j+
\lambda(a-j+1)h_{j-1}.
$$

Two consecutive zeros propagate back to $h_0=1$, a contradiction. All required integers are invertible.

**Case $A,B>0$.** For $L\ge3$ split $r$ between powers $A,B$ so the smaller power gets either zero or its full exponent. This is possible by giving it zero if the larger can hold $r$, and its full exponent otherwise. For $0<s<k-1$ there are at least two consecutive choices for the larger power's share of $s$. One works by the coefficient fact, and the smaller power uses a boundary coefficient. The endpoints are automatic. Distinct splits have distinct powers of $u,v$, so the constant term is nonzero.

For $L=2$ put $e=(r-A)_++(s-A)_+$ with $z_+=\max(z,0)$. If $e\le B$, give the excesses to the triangular factor $W_1^B$. The remaining coefficient of $W^A$ is on the boundary if either index was at least $A$. If both were smaller, try allocating $(0,0)$ or, when $s>0$, $(0,1)$ to the triangular factor and apply the coefficient fact. Thus the constant term is nonzero. If $e>B$, both excesses are positive since each is at most $B$. Also $e\le B+2$ by $D+B\le2k$. Assign one or both increments to the multiplier to reduce the excess to at most $B$. The preceding argument gives a nonzero coefficient of $S_2$. No $L=1$ row exists here since $D>m$. When $L=1$ is present, $D\le m$ and the coefficient of $P^rQ^s$ in $(1+P+Q)^{m-1}(1+xP+yQ)$ is a nonzero polynomial. This finishes the case.

**Cases with just one power.** For $B=0$ the common symbol at $L\ge2$ is

$$
S=[P^rQ^s]W^{k-1}W(xP,yQ).
$$

The possible last symbol at $L=1$ is $T=[P^rQ^s](1+P+Q)^{k-1}(1+xP+yQ)$ with $D\le k$. For $A=0$ we have $B=k-1$. After replacing $x,y$ by $ux,vy$ as new variables and removing a common scalar, the same $S$ occurs at $L\ge3$. The possible $L=2$ symbol is now $T=[P^rQ^s](1+P+Q)^{k-1}W(xP,yQ)$ with $D\le k+1$. If $D\le1$ in this latter case, the symbols for $L\ge2$ have nonzero constants and the possible $L=1$ symbol is nonzero directly. Otherwise no $L=1$ row exists. In both cases $T$ is nonzero whenever present, by allocating any excess over $k-1$ to the multiplier. Its constant is nonzero exactly when $D<k$.

If $S$ has a nonzero constant the lowest-degree argument applies. Otherwise $r,s>0$ and the linear coefficients are nonzero by the coefficient fact and symmetry. Write $b=[P^r Q^s]W^k$. The coefficients of $S$ sum to $b$, and those containing $x$ sum to $rb/k$ by symmetry among factors, with an analogous identity for $y$. Thus

$$
S=(b/k)\big((k-s)x+(k-r)y-(k-D)xy\big),\qquad b\ne0 .
$$

Any dependence now reads $SH+TJ=0$ with $J$ homogeneous of the last degree and $\deg H<\deg J$ when both are nonzero. If $D\ge k$, the least degree of $SH$ is at most $\deg J$ while $TJ$ starts strictly higher. If $D<k$, the displayed inhomogeneous quadratic is irreducible, since a factorization would require the product of a linear polynomial in $x$ and one in $y$, impossible with zero constant and both linear terms present. It divides neither $T$ of degree at most two with nonzero constant nor a nonzero homogeneous binary form over the algebraic closure. This rules out a dependence. If only one symbol occurs, multiplication by it is injective. This proves (1).

## 5. Squares in at least four variables

Now $k=2$ and the tail is nonempty. Set the first two residues and the final tail residue of $\chi$ to 1, all others zero. Use the same weights with new nonzero constant coefficients. For cancellation the balanced tails are $h$ and $h+e_{\rm last}$, and $L\ge2$. Use the corner notation of Section 3 with primes for the higher tail. The initial equation after division by two is

$$
d_0a'_0+b_0c'_0+c_0b'_0+a_0d'_0=0
$$

where $d'_0=0$ at $L=2$. For fixed earlier tail entries build the layers in decreasing order of the last tail entry. Give the two axes of each layer independent indeterminates and solve for $d_0$ in increasing $i+j$. Every solution coefficient at $(a,b)$ with $a>0$ depends affinely with nonzero slope on its axis value at $(a,0)$. Indeed that variable propagates through the lower right term with multiplier $-c'_0/a'_0$, and the two smaller first indices never use it. Induction gives nonzero coefficients and triangular pivots $a'_0$, so formal lifting again applies.

For rank there is only one other factor after assigning the multiplier to $h$. In a row the column $(i,j)$ gives the unique lowest-degree term with nonzero coefficient if $D\le L-B$. If this fails the allowed cases $(B,L,D)$ are $(0,1,2),(1,2,2),(1,1,1)$. Each is a final group for its fixed residues. In the last case there is just the column $(i+r,j+s)$. In the first two the lowest terms occur at $(i+1,j)$ and $(i,j+1)$, both nonzero. In a nonzero relation the largest first index of a participating row gives an uncancelled term by incrementing that index. This proves full row rank.

## 6. Ternary squares and passage to families

For $n=3,k=2$ the determinant argument of [BS, §6](https://arxiv.org/pdf/2612.09441#page=6) gives the field assertion. We detail the characteristic issue. A reduced plane curve over an algebraically closed field has finitely many singular points and its tangent lines form a family of dimension at most one. A general line thus cuts it in distinct points even in positive characteristic. Put that line at $z=0$. For the resulting squarefree binary section of degree $2d$, BS Lemma 6 gives a regular preimage under the determinant of a two-by-two matrix of degree-$d$ forms. Its proof uses alternating triangular matrices with the distinct linear factors on the diagonals and $z$ off the diagonal. The ideal induction there uses only the adjugate identity and the fact that coprime binary forms of degrees $a,b$ generate degree $a+b-1$, valid in every characteristic.

Smooth openness gives a Zariski neighborhood of the section in the determinant image. Thus $F(x,y,tz)$ belongs to the image for some nonzero $t$, and rescaling recovers $F$. For an arbitrary nonzero form remove a square factor leaving a squarefree form of even degree, allowing a constant. Restore the square factor after writing each of the two products in the determinant as a sum of two squares by polarization. The zero form is immediate.

In all the regular cases the Jacobian criterion on affine spaces over $\mathbb Z[1/k!]$ gives smoothness wherever the differential in the summand variables is onto. The preceding geometric fiber argument proves surjectivity there. Smooth surjections have sections étale locally on the target. Pullback gives the family statement and the strictly henselian conclusion.
