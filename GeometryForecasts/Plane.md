# Rational points near lines on random plane curves

Research argument for independent review. No claim of priority.

## Target and scope

Fix $d\ge4$, $N=\binom{d+2}2$. Choose the coefficients of a homogeneous ternary form $F$ of degree $d$ independently and uniformly in $[-H,H]\cap\mathbb Z$, with $H\ge2$ integral. Write $P=(x,y,z)$ for a primitive integral representative of a rational projective point and $B=\|P\|_\infty$.

[Poonen and Voloch, Conjecture 2.2(i)](https://math.mit.edu/~poonen/papers/random.pdf#page=2) predicts that the probability of a rational point tends to zero. Here we treat a family of shrinking neighborhoods of lines, allowing arbitrarily large point heights and growing denominators. The unrestricted conjecture remains open in this argument.

**Theorem 1 (large points).** For every $0<\delta<1/(10d+1)$ there is an integer $K=K(d,\delta)$ such that

$$
\Pr\big(\exists P: \ F(P)=0,\ B\ge H^K,\ \min(|x|,|y|,|z|)\le B^\delta\big)
\ll_{d,\delta} H^{-1}.
$$

**Theorem 2 (all heights, moving lines).** There are positive $\sigma_d,\tau_d$ such that

$$
\Pr\big(\exists P,\ a\in\mathbb Z^3:\ F(P)=0,\ 0<\|a\|_\infty\le H^{\tau_d},\
|a\cdot P|\le B^{\sigma_d}\big)\ll_d H^{-1/2}.
$$

Section 7 proves a finite-place counterpart, uniform in the prime. Theorem 1 is proved here independently of any previous counting estimate for integral points. Theorem 2 also uses the fixed polynomial range proposition of the companion research note *Integral zeros of random plane curves have probability of order 1/H*, restated precisely below. Both arguments allow all choices of $P$ and, where relevant, $a$ after seeing the equation.

## 1. Families and expansions

We adapt the integral tail argument from that note. In the proof of Theorem 1, $C$ denotes an adjustable positive constant depending only on $d,\delta$. All powers $H^C$ can be fixed independently of $K$, which we take sufficiently large. By permutation take $|z|\le B^\delta$ and $B=|y|$. Write

$$
F(X,Y,Z)=\sum_{j=0}^d Z^{d-j} F_j(X,Y).
$$

Discard singular curves by the nonzero discriminant and the polynomial grid bound. A smooth plane curve here is geometrically irreducible by Bézout. Discard also zero and reducible leading binary forms $F_d$ over $\mathbb Q$. These exclusions cost $O_d(H^{-1})$. Indeed a factor of degree $e\le d/2$ and exact coefficient height $m$ has $O_d(m^e)$ choices. By Gauss's lemma and compactness of the unit spheres for the coefficient norm, the complementary integral factor has height $\ll_d H/m$. Thus the count for the leading form is

$$
1+O_d\left(\sum_{e=1}^{\lfloor d/2\rfloor} H^{d-e+1}
\sum_{m\ll_d H} m^{2e-d-1}\right)=O_d(H^d).
$$

If $2e=d$ the logarithm is absorbed since $e\ge2$. In particular $z\ne0$. Choose $z>0$ and set

$$
X=x/z,\quad Y=y/z,\quad R=|Y|=B/z,\qquad
\theta=\delta/(1-\delta)<1/(10d).
$$

Then $R\ge H^{K(1-\delta)}$ and $z\le R^\theta$.

Fix the four pieces $F_d,F_{d-1},F_{d-2},F_{d-3}$. Denote their evaluations at $(T,1)$ in this order by $A,G,J,U$. For some real root $\alpha$ of $A$,

$$
 X=\alpha Y+\beta+\gamma/Y+\eta/Y^2+O(H^C R^{-3}),                              \tag{1}
$$

where every evaluation below is at $\alpha$ and

$$
\begin{aligned}
\beta&=-G/A',\\
\gamma&=-(A''\beta^2/2+G'\beta+J)/A',\\
\eta&=-(A''\beta\gamma+A'''\beta^3/6+G'\gamma+G''\beta^2/2+J'\beta+U)/A'.
\end{aligned}
$$

Indeed the coefficients in the expansion belong to $\mathbb Q(\alpha)$ with absolute multiplicative heights $\le H^C$, by the root height bound and elementary height inequalities. Nonzero absolute values and nonzero root separations are at least $H^{-C}$ by the reciprocal height bound in bounded degree. Since $|A(X/Y)|\ll_d H/R$, factorization first gives a root within $O_d((H/R)^{1/d})$, necessarily real by separation and conjugation, then within $H^C/R$. On this neighborhood the derivative of $F(T,1,1/Y)$ in $T$ differs from $A'(\alpha)$ by $O(H^C/R)$. Substitution of $\alpha+\beta/Y+\gamma/Y^2+\eta/Y^3$ annihilates the terms through order three in $1/Y$. The mean value theorem gives (1).

We exclude $\gamma=0$ for any root. For fixed $F_d,F_{d-1}$ and the other coefficients of $F_{d-2}$ it fixes at most one value of the coefficient of $Y^{d-2}$ per root, at a total probability cost $O_d(H^{-1})$. Hence $|\gamma|\ge H^{-C}$.

We will use a projective elimination bound. If coprime homogeneous integral forms of positive degrees $e,l$ and coefficient heights $M_1,M_2$ vanish at $P$, then

$$
 B\ll_{e,l}M_1^l M_2^e.                                                        \tag{2}
$$

For $z\ne0$, substitute $X=T Z-sY$ with $s,T$ indeterminates. The binary Sylvester resultant in $Y,Z$ is a nonzero polynomial in $(s,T)$ of bounded degree since a generic line misses the finite intersection. Its coefficient height is $\ll_{e,l}M_1^l M_2^e$ by expansion. Substitution of $T=(x+sy)/z$ gives zero, so this resultant is divisible by the primitive polynomial $zT-x-sy$ by Gauss's lemma. Compactness for coefficient norms bounds the height of this factor as asserted. Permute coordinates if necessary.

Thus two distinct retained forms in the family cannot share a point of height $B\ge H^K$. They are irreducible and cannot be proportional since their nonzero leading pieces agree, so (2) would give $B\ll_d H^{2d}$.

## 2. Reduction to a bounded number of conics

Fix a family and root. Lift $P$ to the integral vector

$$
 V=(y^2,yz,z^2,xz,x^2,xy),\qquad w=X-\alpha Y-\beta.
$$

Use the six linear forms on $V$ given by

$$
 z^2(Y^2,\ Y,\ 1,\ w,\ w^2,\ Yw-\gamma).
$$

Their determinant has modulus one by triangularity after reordering, with coefficients in $\mathbb Q(\alpha)$ of heights $\le H^C$. By (1) their respective absolute values are bounded by $H^C z^2 R^{a_i}$ for

$$
 a=(2,1,0,-1,-2,-1).
$$

Apply [Evertse, *On the quantitative Subspace Theorem*, Theorem B, (2.3)–(2.4)](https://arxiv.org/pdf/1008.2268#page=6) over $\mathbb Q$ with $S=\{\infty\}$, six variables, six forms, degree bound $d$, height bound $H_0=H^C$, $C_\infty=1$ and saving $1/16$. The vector height is $B^2$. Take exponent one for the first form, which has value $B^2$, and

$$
 c_i=\frac{a_i+(2-a_i)\delta}{2}+\frac1{20}
$$

for the other five. These exponents are at most one, with total including the first form $(-1+13\delta)/2+1/4<-1/16$ since $\delta<1/41$. The inequalities follow from $z^2 R^{a_i}=B^{a_i}z^{2-a_i}$, absorbing $H^C$ by the slack for $K$ large. The large height condition $B^2>\max(2H_0,6^{192})$ holds as well. Hence all the vectors lie in $O_d(1)$ proper rational linear spaces. A nonzero rational linear equation for each gives a homogeneous conic, possibly reducible, with no a priori coefficient bound.

## 3. Lines and spacing with variable denominators

On a fixed affine line there are $O_{d,\delta}(1)$ such points. Two distinct rational points force the line to be rational. For $Y$ fixed, distinct $X$ have spacing at least $1/(z_1 z_2)\ge R^{-2\theta}$, inconsistent with (1). Otherwise write $X=(p/q)Y+b$ with $q>0$, $\gcd(p,q)=1$. Put $u=p/q-\alpha$, $v=b-\beta$. Then

$$
 uY^2+vY=\gamma+\eta/Y+O(H^C R^{-2}).
$$

The absolute value of the left side is between $|\gamma|/2$ and $2|\gamma|$. This meets only boundedly many dyadic shells $L\le R<2L$. Either the two terms are comparable within a factor two, forcing $R\asymp |v/u|$, or the dominant one has magnitude comparable to $|\gamma|$. Here $u\ne0$ by irreducibility. Treat the two signs in a shell separately.

For a pair of distinct points the relation $q(X_1-X_2)=p(Y_1-Y_2)$ gives

$$
 |Y_1-Y_2|\ge q/(z_1 z_2)\ge q(2L)^{-2\theta}.
$$

Subtract (1) for the pair to obtain $|q\alpha-p|\le H^C L^{-1+2\theta}$. Thus $|p/q|\le H^C$, and

$$
 1\le |F_d(p,q)|\le H^C q^{d-1} L^{-1+2\theta}.
$$

Consequently the spacing in $Y$ is at least $H^{-C} L^{(1-2d\theta)/(d-1)}$, with positive exponent.

Set $s=Y/L$, $a_2=uL^2$, $a_1=vL$. The points satisfy

$$
 |a_2s^2+a_1s-\gamma-\eta/(Ls)|\le H^C L^{-2},\qquad 1\le |s|\le2.
$$

If $|a_2|\ge|\gamma|/16$, the expression inside the absolute value has second derivative of constant sign and magnitude $\gg|\gamma|$. Its band has at most two intervals per sign of $s$, each of length $\le H^C/L$, by splitting at the possible critical point and integrating the curvature bound. Otherwise nonemptiness gives $|a_1|\ge |\gamma|/3$ for $K$ large. The first derivative then has magnitude $\gg|\gamma|$ throughout the interval, yielding an even shorter band. The resulting $Y$ intervals have lengths $\le H^C$, smaller than the spacing for large $K$. This proves the claim, including lines of arbitrarily large coefficient height. A component at infinity contributes nothing.

## 4. Irreducible conics

Let $Q$ be a geometrically irreducible conic from Section 2, with primitive integer equation of height $M$. Choose $\epsilon>0$ so that

$$
 d\big(3\epsilon+10\theta(1+\epsilon)\big)<1.
$$

Suppose there are five distinct points in $L\le R\le L^{1+\epsilon}$, with $L\ge H^{K(1-\delta)}$. Their five evaluation rows $V$ have rank five by Bézout. The signed maximal minors give a nonzero integral multiple of the coefficient vector of $Q$. In particular their maximum is at least $M$.

Use the improved column basis

$$
 z^2(Y^2,\ Y,\ 1,\ w,\ w^2,\ Yw-\gamma-(\eta/\gamma)w).
$$

By (1) the powers of $R$ after removing the row factor $z^2$ are now $(2,1,0,-1,-2,-2)$ up to $H^C$. The inverse column transformation is bounded by $H^C$. The largest five exponents sum to zero and the positive ones sum to three. Expansion of each minor and the five row factors therefore give

$$
 M\le H^C L^{3\epsilon+10\theta(1+\epsilon)}.
$$

Apply (2) to $Q$ and the smooth equation of any of these points. The degrees ensure coprimality. We get $L\le B\ll_d H^2 M^d$, a contradiction for large $K$. Thus there are at most four points per such interval.

If there are at least five points in total, let $R_0$ be the fifth smallest $R$, breaking ties arbitrarily. Bounded $R$ allows finitely many points since $z\le R^\theta$. The original minors for these first five points give $M\ll R_0^{10(1+\theta)}$. Every subsequent point therefore satisfies $R\le B\ll_d H^2 R_0^{10d(1+\theta)}\le R_0^{12d}$ by (2). Boundedly many successive intervals of the above type suffice, proving the required uniform bound.

For each family we have boundedly many points, each determining at most one retained equation. There are $O_d(H^{4d-2})$ families, and $N-(4d-2)=(d-2)(d-3)/2\ge1$. Summing, adding the excluded equations and taking all six permutations proves Theorem 1.

## 5. Removing the lower cutoff and varying the line

The additional input for this section is the following fixed polynomial range estimate from *Integral zeros of random plane curves have probability of order 1/H*, polynomial-range proposition, Sections 1–7. Among integral bivariate polynomials of total degree at most $d$ and coefficient height at most $T$, the number admitting an integer zero of sup norm at most $T^K$ is $O_{d,K}(T^{N-1})$ for each fixed $K$. Only this bounded range is used here.

Take $\delta=1/(20d+2)$ in Theorem 1 and its associated integer $K\ge1$. Set

$$
 \rho=\min\left(\delta,\frac{1}{4K(d(N-1)+1)}\right).
$$

For $B\ge H^K$ Theorem 1 suffices for the event $|z|\le B^\rho$. The case $z=0$ was already counted by reducibility. For $1\le z\le H^{K\rho}$ the map $F\mapsto F(X,Y,z)$ is injective on coefficient vectors with output height at most $T=Hz^d$. An integer zero $(x,y)$ of size $B\le H^K$ lies in the range $T^K$. The proportion, summed over all these positive $z$, is bounded by

$$
 \ll_{d,K} H^{-1}\sum_{z\le H^{K\rho}} z^{d(N-1)}\ll_d H^{-3/4}.
$$

Thus the all-height estimate for a single coordinate is $O_d(H^{-3/4})$.

Now take

$$
 \tau_d=\frac1{8(dN+3)},\qquad \sigma_d=\rho/2.
$$

Points with $B\le H^{1/6}$ already cost $O_d(H^{-1/2})$ by counting triples and fixing a coefficient with nonzero evaluation. For a nonzero $a$ of norm at most $H^{\tau_d}$ choose a matrix $D$ whose last row is $a$ and whose first two rows are coordinate vectors chosen so $\det D\ne0$. Its adjugate has entries bounded by $H^{\tau_d}$. The primitive representative $P'$ of $DP$ has height $B'\ge B/(3H^{\tau_d})$, since the nonzero integral vector $\operatorname{adj}(D)P'$ is a rational multiple of the primitive $P$ and hence an integer multiple. For $B>H^{1/6}$ this gives $B'\ge B^{1/2}$ for $H$ sufficiently large. Its last coordinate has absolute value at most $|a\cdot P|\le B^{\sigma_d}\le (B')^\rho$.

The integral substitution $F\mapsto F(\operatorname{adj}(D)\,\cdot)$ is injective and sends the coefficient box into one of height $T=\lceil C_d H^{1+d\tau_d}\rceil$. The transformed form vanishes at $P'$. Applying the single-coordinate estimate in that larger box and summing over all allowed $a$ costs at most

$$
 \ll_d H^{3\tau_d} T^{N-3/4}H^{-N}
 \ll_d H^{-3/4+(dN+3)\tau_d}=H^{-5/8}.
$$

This proves Theorem 2 after including the small points.

## 6. Where the argument stops

For a fixed $H$ the permitted $a$ form a finite set. Directions outside their finitely many projective lines have a neighborhood where $|a\cdot P|\gg_H B$ simultaneously for all those $a$. There are primitive representatives of arbitrarily large height with directions there, so the estimates do not cover projective space by taking more charts of the allowed size. This observation concerns candidate locations, without claiming they occur on a random curve.

More quantitatively, the factor $z^2$ in each of six quadratic forms changes the sum of the powers of $B$ from $-1$ to $-1+13\delta$. Even a perfect removal of constants fails to give a negative sum by this estimate when $\delta\ge1/13$. The determinant step with five rows imposes the stronger restriction $10d\theta<1$. On balanced triples with $z\asymp B$, the expansion parameter $1/Y$ itself can have constant size. A prediction based solely on the shared equation lattice thus misses an essential hypothesis of the integral argument, namely a place at which many equations admit a shared sufficiently accurate expansion.

## 7. A uniform finite-place extension

**Theorem 3.** Let $0<\delta<1/(10d+1)$. For any prime $\ell$, the probability of a primitive zero with $B\ge H^K$ and

$$
 \ell^{v_\ell(z)}\ge B^{1-\delta}
$$

is $O_{d,\delta}(H^{-1})$, where $K$ and the implied constant are independent of $\ell$. Here $v_\ell(0)=+\infty$. For sufficiently large $K=K(d,\delta)$ the probability of the same event with $z$ replaced by $a\cdot P$ for **some** $0<\|a\|_\infty\le H^{\tau_d}$ and **some** prime $\ell\le H^{\tau_d}$ is $O_{d,\delta}(H^{-3/4})$.

This covers, for instance, triples whose coordinates are comparable in ordinary absolute value, one of which is a large power of a small prime.

### Local expansion and subspaces

For a fixed prime use the exclusions in Section 1, which include $z=0$ among the discarded cases. Primitivity allows us to take $|y|_\ell=1$ by swapping the first two coordinates if necessary. Set

$$
 q=\ell^{v_\ell(z)},\qquad B^{1-\delta}\le q\le B\le q^{1+\theta},\qquad
 |Y|_\ell=q,\qquad \theta=\delta/(1-\delta).
$$

Again $X=x/z$, $Y=y/z$. Formula (1) holds with the error measured in the $\ell$-adic norm and bounded by $H^C q^{-3}$, for a root $\alpha\in\mathbb Q_\ell$. In detail, $|A(x/y)|_\ell\le q^{-1}$. Bounds by $H^C$ for the local norms of roots, reciprocals of nonzero root differences, and the algebraic coefficients and their nonzero reciprocals hold uniformly in $\ell$ by the degree and absolute height bounds. Factoring gives a root in the algebraic closure within $H^C q^{-1/d}$, hence a unique such nearby root by separation for $K$ large. It is fixed by the local Galois group, so belongs to $\mathbb Q_\ell$. Factoring again improves the distance to $H^C/q$. Substitution of the same approximate root as before gives residual at most $H^C q^{-4}$ in $F(T,1,1/Y)$. The divided difference between the approximate and actual roots, if distinct, is within $H^C/q$ of $A'(\alpha)$ by polynomial expansion. Its norm is thus at least $H^{-C}$, proving the assertion.

Apply Evertse's Theorem B as in Section 2 with $S=\{\infty,\ell\}$. At infinity take the coordinate forms on $V$ with all six exponents one. At $\ell$ take the six forms of Section 2. Their local values are bounded by $H^C q^{a_i-2}$. Take exponent zero for the first form (value of norm one) and

$$
 -(2-a_i)(1-\delta)/2+1/20
$$

for the other five, all negative. Both determinants are units and both local constants equal one. The total exponent is again $(-1+13\delta)/2+1/4$. There are at most twelve distinct forms. All other height and degree conditions hold as before. This gives boundedly many conics uniformly in the prime.

### Local control of conics

For a geometrically irreducible conic suppose five points satisfy $L\le q\le L^{1+\epsilon}$, $L\ge H^{K(1-\delta)}$. Each original maximal minor has ordinary absolute value $\ll L^{10(1+\theta)(1+\epsilon)}$. Its $\ell$-adic norm is at most $H^C L^{-10}$ by the improved column transformation of Section 4, since the five largest local exponents after including $z^2$ sum to $-10$ and all are nonpositive. For a nonzero minor these two bounds imply only that it is divisible by a large prime power. To bound the primitive coefficients we use their **common** divisor. All the integral minors are divisible by $\ell^j$, where $j$ is the minimum valuation of the nonzero minors and $\ell^j\ge H^{-C}L^{10}$. Dividing the vector of minors by its gcd gives the primitive conic, so

$$
 M\le H^C L^{10\theta+10\epsilon(1+\theta)}.
$$

Choose $\epsilon$ sufficiently small that $d(10\theta+10\epsilon(1+\theta))<1$. This contradicts (2) as in Section 4. The fifth smallest $q_0$, if present, bounds $M\ll q_0^{10(1+\theta)}$ by ordinary minors, and hence $q\le B\le q_0^{12d}$ for all subsequent points. This again gives a uniform bound.

### Local control of lines

A line with fixed $Y$ has fixed $q$. For two distinct points on it, $X_1-X_2$ has $\ell$-adic norm at least $q^{-2\theta}/2$. Indeed, writing $z_i=q t_i$, we have $|t_i|\le q^\theta$ and $\ell\nmid t_i$. The nonzero numerator $x_1t_2-x_2t_1$ has ordinary size at most $2q^{1+2\theta}$ and denominator $q t_1 t_2$ of local norm $1/q$. This lower bound contradicts (1).

For a nonhorizontal rational line $X=(h/j)Y+b$ with $j>0$ and $\gcd(h,j)=1$, set $u=h/j-\alpha$ and $v=b-\beta$. The maximum of

$$
 |u|_\ell q^2,\qquad |v|_\ell q,\qquad |\gamma|_\ell
$$

must occur at least twice by (1) and the strict smallness of the remaining terms. Thus there are at most three possible $q$ per line. Fix one, let $D=\max(|h|,j)$, and suppose we have a pair of distinct points. Then

$$
 (x_1t_2-x_2t_1,\ y_1t_2-y_2t_1)=m(h,j),\qquad
 0<|m|\le 2q^{1+2\theta}/D.
$$

Subtracting (1) gives
$$
 |h-j\alpha|_\ell\, |m|_\ell q\le H^C/q,
 \qquad |h-j\alpha|_\ell\le H^C q^{-1+2\theta}/D.
$$

The latter bound is strictly less than one, and $|\alpha|_\ell\le1$ since $\alpha$ is close to $x/y$. Hence $|j|_\ell=1$ by coprimality. Since $F_d(h,j)$ is a nonzero integer and $|F_d(h,j)|_\ell\le |h-j\alpha|_\ell$ by integral polynomial evaluation, we have

$$
 1\le |F_d(h,j)|\,|F_d(h,j)|_\ell\le H^C D^{d-1}q^{-1+2\theta}.
$$

It follows that

$$
 |Y_1-Y_2|_\ell=q|mj|_\ell\ge D q^{-2\theta}/2
 \ge H^{-C} q^\kappa,\qquad \kappa=(1-2d\theta)/(d-1)>0.
$$

Suppose there are three points. Write $s_i=qY_i$, so $|s_i|_\ell=1$ and $|s_i-s_j|_\ell\ge H^{-C}q^{-1+\kappa}$ for distinct indices. The quadratic

$$
 L(s)=(u/q^2)s^2+(v/q)s-\gamma
$$

takes values within $H^C q^{-2}$ of $\eta q/s_i$ in local norm. The degree-at-most-two interpolant of $1/s$ at these units has integral local coefficients. Indeed it is $(s^2-e_1s+e_2)/e_3$, with $e_i$ the elementary symmetric functions of the three units. The interpolation error in each coefficient is at most $H^C q^{-2\kappa}$ by the two difference factors in each Lagrange denominator. The constant coefficient would satisfy

$$
 |\gamma|_\ell\le H^C\max(q^{-1},q^{-2\kappa}),
$$

contradicting $|\gamma|_\ell\ge H^{-C}$. This bounds each line. The family count and uniqueness are unchanged, proving the fixed-prime assertion.

### Simultaneously varying primes and lines

Choose $\delta'$ strictly between $\delta$ and $1/(10d+1)$. With the same $D$ as the substitution matrix in Section 5, write $DP=gP'$ for a primitive $P'$ and integer $g>0$. Primitivity implies $g\mid\det D$, so $g\le H^{\tau_d}$. Thus $B/(3H^{\tau_d})\le B'\le3 H^{\tau_d} B$ and the last coordinate of $P'$ has prime part at least $B^{1-\delta}/H^{\tau_d}\ge (B')^{1-\delta'}$ for $K$ large. Increase $K$ also to ensure that $B'$ exceeds the fixed-prime threshold for $\delta'$ at coefficient height $T=\lceil C_d H^{1+d\tau_d}\rceil$. Union over all such $a,\ell$ costs at most

$$
 \ll_{d,\delta} H^{4\tau_d} T^{N-1} H^{-N}
 \ll_{d,\delta} H^{-1+(d(N-1)+4)\tau_d}\ll_{d,\delta} H^{-3/4}.
$$

Distinct primes can divide the same coordinate without any single prime part meeting the threshold. The argument here still requires concentration at a single place.
