# Smooth hypersurfaces preserving the sections of projective families

Call a characteristic-zero field $E$ admissible for $b$ if
$$
[E : \mathbb Q(s_1,\ldots,s_j)]\le b
$$
for some algebraically independent tuple of any finite length, including zero. In particular, the coefficients of equations over such a field may themselves be functions of several variables.

**Theorem.** Fix $b,r,q,a\ge1$ and $n>2q$. Let $t$ be the concatenated coefficient list of $r$ forms of degree $a$ on $\mathbb P^q$, with one additional dummy coordinate, viewed as homogeneous coordinates on $\mathbb P^s$. Let $W_t$ be their common zero scheme. For all sufficiently large $d$ there is a single integral **bihomogeneous** equation
$$
 H(t,X)=0,\qquad X\in\mathbb P^n,\qquad\deg_X H=d
$$
such that for **every** admissible field $E$ and **every** $t\in\mathbb P^s(E)$ the hypersurface is smooth, contains $W_t$ scheme-theoretically in the standard linear subspace, and
$$
 H_t(E)=W_t(E).
$$
The threshold and equation are computable subject to the effective height input below. No choice of affine chart, clearing of denominators or coefficient bound enters the evaluation. The dummy coordinate permits all input forms to be zero.

**Family version.** Let $Z\subset B\times\mathbb P^q$ be any closed subscheme, with $B$ projective over $\mathbb Q$. There is an open $B^\circ\subset B$, containing $B(E)$ for every admissible $E$, and a smooth family of hypersurfaces in $\mathbb P^n$ over $B^\circ$ containing $Z|_{B^\circ}$ and having exactly its $E$-points for all such $E$. In particular if $B$ is integral with admissible function field, this keeps **all rational sections**, and does so simultaneously on every integral dominant base change with admissible function field.

Indeed after embedding $B$ projectively, use finitely many bihomogeneous generators with both degrees raised to common values by taking all monomial multiples. Use positive degree in the fibre. Their coefficient forms on $B$ may have common zeros. Append identically zero fibre equations if needed, and for the dummy coordinate issue use the following equivalent variant of the theorem. Allow **any finite list** of dummy coordinates ignored by the input equations. Append all monomials of the common base degree as these coordinates. This gives a morphism to the parameter space. Pull back $H$ and take the open where its fibre discriminant is nonzero. The Jacobian criterion gives smoothness there. Sections at the generic point are rational sections, giving the last assertion.

The arithmetic input is [the effective many-term radical estimate, Theorem 1 and §4](../EffectiveManyTermRadicalBoundsAndUnequalExponentEquations/Proof.md), based on [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). The construction extends [the transformation for integer coefficient vectors](../OnePolynomialTransformsProjectiveSystemsIntoSmoothHypersurfaces/Proof.md). Here both parameters and witnesses can move in the same field. The main additional issues are choosing a large scalar by projective formulas, avoiding exceptional parameters without an archimedean lower bound on a leading coefficient, and controlling denominator primes.

## 1. A rational function uniformly expanding height

Use the absolute logarithmic height $h$ and write $\delta_K=\log|\operatorname{disc} K|/[K : \mathbb Q]$. For a finite place $v$ use integer orders and weight $\lambda_v=\log \#\kappa(v)/[K : \mathbb Q]$. The finite places where a nonzero scalar $z$ has nonzero order have total weight at most $2h(z)$. For a projective tuple $z$, let $\operatorname{rad}_K(z)$ be the total weight where the orders are not all equal. The cited estimate gives, for any minimal vanishing sum of $m\ge3$ nonzero terms over $K$ of absolute degree at most $b$,
$$
 h([z_1:\cdots:z_m])\le
 \left(\binom{m-1}{2}+\epsilon\right)(\delta_K+\operatorname{rad}_K(z))+C_{b,m,\epsilon}.
 \tag{1}
$$
We also use $\delta_{\mathbb Q(t)}\ll_{b,s}1+h(t)$ for projective $t$ of degree at most $b$, and similarly for pairs $(t,P)$ using the Segre embedding. This is the elementary primitive-element estimate in the cited §4. All constants here can be bounded effectively.

For any prescribed $A>0$, construct a rational function $U$ on $\mathbb P^s$ over $\mathbb Q$ which is finite and nonzero at every point of degree at most $b$ and satisfies
$$
 h(U(t))>A(1+h(t)) \tag{2}
$$
there. Choose $l>bs$ and put $F=\sum_{j=0}^s 2^j t_j^l$. At any place over 2 the nonzero summands have distinct orders modulo $l$, so $F$ is nonzero. Form a list $x_i$ consisting of $1,2$ followed by every $t_jt_k^{l-1}/F$ (take $l\ge2$). Write $h_x=h([x_i]_i)$. Then $h_x\ge\log 2$ and $h_x\ge h(t)$ by retaining a column with $t_k\ne0$.

Take
$$
 U=\sum_{i=0}^{m-1}2^i x_i^L
$$
for $L>b m$. Again no sum of nonzero summands vanishes by the 2-adic orders. Thus the relation with $-U$ appended is minimal after dropping zeros. Its projective height is at least $L h_x-O_m(1)$ by keeping the original summands. Its radical is at most $2m h_x+2h(U)+\log 2$, using the entry $1$. Apply (1) over $\mathbb Q(t)$, with its discriminant bounded as above. This gives
$$
 L h_x\ll 1+h_x+h(U)
$$
with constants independent of $L$. Since $h_x$ is bounded below and dominates $h(t)$, choosing $L$ large proves (2). The numerator and denominator of $U$ have the same degree and the displayed denominator $F^L$ never vanishes on our test points.

## 2. A fixed linear system

Use the $r$ equations and all products of a normal coordinate $X_{q+1},\ldots,X_n$, a monomial of degree $a-1$ in $X$, and one coordinate $t_j$, including every dummy coordinate. Repeat each form $5n+2$ times to get $Q_i$, $1\le i\le m$. All have bidegree $(1,a)$. Choose integral linear forms $L_i(X)$ with any $n+1$ independent and with the following property. No projective line supports a forest of $2n-1$ edges on the indices for which the used restrictions are nonzero and proportional along the edges. For a fixed line the restrictions are free binary forms. Rooting each tree, each child costs one dimension by proportionality to its parent. Lines vary in dimension $2n-2$, so the closure of the bad locus is proper for each forest. There are finitely many, and elimination finds suitable forms.

For $D=d-a>0$ use
$$
 G=\sum_i c_i Q_i L_i^D. \tag{3}
$$
For any geometric $t$ this has base locus the support of $W_t$. Indeed at most $n$ linear factors vanish at a point and each form is repeated more often. Bertini gives smoothness off the base locus for general $c$. At a base point choose a nonvanishing $t_j$ and a nonvanishing monomial in the first $q+1$ coordinates. The normal summands then give derivatives spanning all $n-q$ normal directions. Since $n-q>q$, incidence dimension excludes singularities anywhere on the base locus for general $c$. The discriminant $\Delta(t,c)$ of (3) in $X$ is therefore nonzero as a polynomial in $c$ for every $t$. Every summand vanishes scheme-theoretically on $W_t$.

## 3. Excluding unwanted points with moving coefficients

For now take a pair $(t,P)$ of joint degree at most $b$ over $\mathbb Q$. Normalize one nonzero coordinate in each tuple to one. Write $K=\mathbb Q(t)$, $E=K(P)$, $h=h(P)$, and put
$$
 c_i=v_i R^i,\qquad F_i=v_i Q_i,\qquad B'=1+h(t)+\sum_i h(v_i)
$$
for nonzero $v_i,R\in K$. For a solution outside $W_t$ there are more than $4n$ nonzero terms. Partition them into minimal vanishing sums. The orders of nonzero evaluations $F_i(t,P)$ and $L_i(P)$ are supported at places of total weight $O(B'+h)$ since
$$
 h(F_i(t,P))\le ah+B'+O(1),\qquad h(L_i(P))\le h+O(1).
$$
These follow directly by local maxima in the normalized coordinates. Thus the radical in each block is $O(B'+h+h(R))$, independently of $D$. Also $\delta_E\ll B'+h$. Applying (1) in each block (a two-term ratio is $-1$) and dividing the term ratios by the coefficient ratios gives
$$
 D h(L_i(P)/L_j(P))\ll B'+h+h(R)
$$
along any edge within a block.

Connect the blocks internally by trees and retain $2n-1$ edges. The rows $L_i-(L_i(P)/L_j(P))L_j$ have rank $n$, since otherwise their common kernel contains a line through $P$ forbidden by the forest condition. Represent $P$ by signed minors of $n$ independent rows. Local determinant bounds show that $h$ is at most the sum of the corresponding ratio heights plus a fixed constant. Consequently, with $C$ independent of $D,t,v_i,R$,
$$
 (D-C)h\le C(B'+h(R))+CD. \tag{4}
$$

Write $S_1(R)$ for the weight **over $K$** of finite places with order exactly one. At any place $w$ of $E$ above one of them, some surviving $F_i(t,P)$ has nonzero order. Otherwise the orders of all surviving terms would be distinct modulo $D$ since they are congruent to $i e(w/v)$ and $D>mb$, an impossibility for a vanishing sum. The sum of weights above $v$ is at least $\lambda_v/b$. Counting zeros and poles gives
$$
 S_1(R)\le C'(B'+h).
$$
Choose $D$ large enough in (4), depending only on the fixed format and $b$, to obtain
$$
 S_1(R)\le \tfrac14 h(R)+C_D B'. \tag{5}
$$
Here and below one can increase each effective bound to a positive integer.

## 4. Avoidance and simple zeros

Fix a qualifying $D$. Choose $J\ge2$ larger than each individual $c_i$-degree in $\Delta$. The polynomial $\Delta(t,(U^{J^i})_i)$ in $U$ is nonzero at every $t$ by uniqueness of base-$J$ expansions. Its coefficient vector at $t$ has projective height at most $C_1(1+h(t))$ by evaluation of fixed polynomials. Any root of a nonzero polynomial has height bounded by the projective coefficient height plus a constant depending on degree. Indeed at each place divide by the actual leading coefficient and use the local root bound, with factor two only at archimedean places. Thus (2) chooses $U(t)$ avoiding all these roots. Set $v_i=U(t)^{J^i}$.

Now $\Delta(t,(v_i R^i)_i)$ is nonzero in $R$ by testing at one. Any root has height at most $C_2 B'$ and $B'\ll h(U)$ by (2). Take $T=U^p$ and $R=T^{20}-1$ for a sufficiently large fixed $p$. Then $|h(R)-20h(T)|\le\log 2$ and $R$ avoids these roots. We can require $h(R)>4C_D B'$.

To contradict (5), apply (1) with $\epsilon=1/20$ to $1+R=T^{20}$ over $K$. Let $S$ be the weight of the positive orders of $R$. Outside the zeros and poles of $T$ only these places can contribute to the radical. Hence
$$
 20 h(T)\le(21/20)(\delta_K+2h(T)+S)+O(1).
$$
Since $\delta_K\ll 1+h(t)$, increasing $p$ gives $S\ge16h(T)$. Counting multiplicities gives $S_1(R)\ge 2S-h(R)\ge h(R)/2$ after another fixed increase if necessary. This contradicts (5). All choices have been made uniformly in $t$.

Clear the common denominator of the coefficients in (3) using a power of $F$ from §1 and integer constants. This gives integral bihomogeneous $H$, since $U$ is a ratio of equal-degree forms. The clearing factor never vanishes at degree at most $b$. The proof over bounded-degree algebraic points is complete.

## 5. Specializing parameters and witnesses together

Suppose an admissible field gives a bad parameter, either a vanishing discriminant or a point outside the desired subscheme. Spread the parameter and in the second case the witness over a nonempty open of an integral finite étale model of the field over an open of affine $s_1,\ldots,s_j$-space. Shrink to preserve all nonvanishing conditions. The image is open and contains a rational tuple. A closed point above it has degree at most $b$, producing a forbidden algebraic specialization with that **joint** degree bound. The same argument excludes vanishing of the common denominator. The construction itself gives scheme-theoretic containment before specialization. This establishes the theorem and its family version.

