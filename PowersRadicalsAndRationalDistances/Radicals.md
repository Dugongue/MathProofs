# A radical bound for any number of summands under truncated Vojta

This is a written argument assuming the rational-point case of Alpöge and collaborator's announced **VojtaConjecture**, specifically the bounded-degree clause of `VojtaBothDegrees` with both fields equal to $\mathbb Q$. It has not been formally verified. The constants in the sharp estimates below are ineffective. A coarse effective bound already gives finiteness by the unit-equation argument in [Effective](Effective.md). That note also gives an explicit combined search for the equal-exponent range.

## What follows

Fix $n\ge3$. Let $a=(a_1,\dots,a_n)$ consist of nonzero integers with sum zero, gcd one and no nonempty proper vanishing subsum. Write $H=\max |a_i|$, and put

$$
R_j=\prod_{\#\{i:p\mid a_i\}\ge j}p,\qquad
A_n=\binom{n-2}{2},\quad B_n=\max(A_n,n-2),\quad M_n=\binom{n-1}{2}.
$$

The product is over primes. In particular $R_1$ is the radical of the product, and $R_{n-1}=1$ by primitivity and the sum relation.

**Theorem.** For each $\epsilon>0$,

$$
H\ll_{n,\epsilon} R_1^\epsilon
\max\left(R_1^{A_n},\ \prod_{j=1}^{n-2}R_j^{\,n-1-j}\right). \tag{1}
$$

It follows that

$$
H\ll_{n,\epsilon} R_1^{M_n+\epsilon},
\qquad
H\ll_{n,\epsilon} R_1^\epsilon
\left(\prod_{i=1}^n\operatorname{rad}(|a_i|)\right)^{B_n}. \tag{2}
$$

Indeed $\prod_j R_j=\prod_i\operatorname{rad}(|a_i|)$ and $\sum_{j=1}^{n-2}(n-1-j)=M_n$.

* **Browkin's strong $n$-conjecture.** The quality limsup for pairwise coprime tuples, even allowing zero subsums, is at most $B_n$, hence finite for every $n$. This gives Conjecture 1.4 of [Hölzl, Kleine and Stephan](https://doi.org/10.1017/S1446788725000084) under the stated input. In particular the bounds are $2$ for four terms and $3$ for five. To include zero subsums, split into minimal zero-sum blocks. Every block is primitive by pairwise coprimality, two-term blocks have entries of magnitude one, and a block's radical divides the total radical. Apply (1) to the block containing a largest entry, using monotonicity of $B_n$. Any tuple containing zero has all other entries of magnitude one and does not affect the limsup.
* **The original Browkin–Brzeziński conjecture.** Equation (1) gives the predicted upper bound $2n-5+\epsilon$ for $n=5,6$ whenever no prime divides three entries. Indeed only $R_1,R_2$ occur and $A_n\le 2n-5$ for these two values. The same conclusion holds if the primes dividing three or more entries belong to a fixed finite set, with a constant depending also on that set. Without this restriction (1) gives exponents $6+\epsilon$ and $10+\epsilon$, respectively. The full sharp assertion for $n\ge5$ stays open here. For $n=5$ the same predicted upper bound also follows whenever $R_3\le(R_1/R_2)^2$ by direct substitution.
* **Variable powers.** Fix $n$. Among signed powers $a_i=\pm x_i^{k_i}$, $x_i,k_i\in\mathbb Z_{>0}$ satisfying the hypotheses, only finitely many distinct tuples of values occur with $\sum_i 1/k_i<1/B_n$. For a common exponent $k$ this includes all $k>nB_n$ at once, in particular $k\ge16$ for five terms and $k\ge37$ for six. This proves the Lander–Parkin–Selfridge inequality for every sufficiently large exponent at each fixed total number of terms, with no explicit threshold here. It does not exclude all the finite exceptions.

For the variable-power assertion, sums of $n$ reciprocals strictly below $1/B_n$ have a uniform gap from that threshold. Otherwise pass to a subsequence in which each denominator is fixed or tends to infinity. The fixed terms already sum to the threshold by passage to the limit, contrary to strict inequality. Thus $\sum_i 1/k_i\le \sigma<1/B_n$. Since $\prod_i\operatorname{rad}(|a_i|)\le H^\sigma$, the second bound in (2) with $(B_n+\epsilon)\sigma<1$ bounds $H$. For common exponents in a primitive nondegenerate relation, $H\ge2^k$ because entries all of magnitude one would force a two-term cancellation. For any equality of two different multisets of positive powers, cancel common terms and take a minimal zero-sum block. Its size $m$ lies between $3$ and $n$. Divide its bases by their common gcd and apply the preceding bound with $m$. This bounds the possible exceptional exponents for fixed $n$, even when the original relation was imprimitive or decomposable.

## 1. Geometry and the arithmetic input

Use the hyperplane $\sum X_i=0$ in $\mathbb P^{n-1}$. Restrict to its open set $U$ where every nonempty proper subsum is nonzero. On each positive dimensional geometrically integral closed subvariety $Y$ of the hyperplane over $\mathbb Q$ meeting $U$, take a smooth projective resolution $f:X\to Y$ such that the reduced inverse image $D$ of the coordinate boundary has simple normal crossings. This uses resolution of pairs in characteristic zero. Put $d=\dim X$, $L=f^*\mathcal O(1)$, and $s_i=f^*X_i$. Thus $L$ is big and globally generated, the $s_i$ have no common zero, and their ratios generate $\mathbb Q(X)$. We use additive notation for divisor classes.

For any union $E$ of components of $D$ defined over $\mathbb Q$, the [announced truncated Vojta inequality, statement 24](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/) yields, away from a proper closed subset of $X$, for rational $P$ and every fixed $\eta>0$,

$$
h_{K_X+E}(P)\le N^{(1)}_{E,S}(P)+\eta h_L(P)+O(1). \tag{3}
$$

Here $S$ includes the infinite place and finitely many bad primes. Heights are logarithmic, with $h_L(P)=\log H+O(1)$ when $f(P)=[a]$. For $E=D$, the count is at most $\log R_1+O(1)$. On curves, let $D_j$ consist of the geometric points where at least $j$ sections vanish, taken with multiplicity one. These divisors descend to $\mathbb Q$, and their counts are at most $\log R_j+O(1)$. Indeed, the morphism, sections and closed incidences extend after excluding finitely many primes. At a good prime, meeting $D_j$ on reduction forces at least $j$ coordinates of the reduced projective point to vanish. One may split the finite support over a number field to check these incidences. Primitivity identifies these coordinates with the entries divisible by the prime. Truncation charges that prime at most once. The argument for $D$ in any dimension uses the same incidence for one coordinate.

It suffices to prove (1) on a dense open of each such $Y$. Restrict to where $f$ is an isomorphism and remove the images of all proper closed exceptional subsets used in the proof. These images are proper by dimension and projectivity. Repeat on the irreducible components of the complement that meet $U$. An irreducible variety over $\mathbb Q$ with several geometric components has all rational points in their intersections, so one can descend in dimension there as well. Zero-dimensional strata contribute only finitely many primitive choices up to sign. This finite induction permits constants depending on each chosen stratum.

## 2. A determinant estimate in arbitrary dimension

Write $T=K_X+D$. The logarithmic one-forms $d\log(s_i/s_1)$ span the cotangent space generically because the ratios generate the function field in characteristic zero. Choose $d$ of them forming a generic basis $\omega_1,\ldots,\omega_d$. Their wedge $\theta$ is a nonzero global section of $T=\det\Omega_X^1(\log D)$. Write $\partial_1,\ldots,\partial_d$ for the dual rational derivations.

Choose $t$ sections $u_1,\ldots,u_t$ from the $s_i$, linearly independent over $\mathbb Q$. In a rational frame of $L$, write the row of their coefficients as $u$. Over $F=\mathbb Q(X)$ form the spaces $V_b$ spanned by all rows obtained from $u$ by words of length at most $b$ in the $\partial_i$, including the empty word. Each inclusion is strict until dimension $t$ is reached. Indeed a plateau gives a subspace stable under all $\partial_i$. Its reduced row echelon basis has derivative rows in the subspace with all pivot entries zero, hence those rows vanish. The common constants are $\mathbb Q$ by geometric integrality and characteristic zero, so a proper such subspace would give a constant linear relation on $u$.

Choose a basis of rows adapted to this filtration, and denote their word lengths by $b_1,\ldots,b_t$ in increasing order. Thus $b_\ell\le\ell-1$. Let $W$ be the determinant of these rows. Changing the frame multiplies $W$ by the same factor as $\prod_i u_i$, since all other terms in the Leibniz expansion of each row have lower order and lie in the span of preceding rows. Consequently

$$
\Phi=\theta^q W/\prod_{i=1}^t u_i,\qquad q=\sum_\ell b_\ell,
$$

is a nonzero rational section of $qT$.

Here is the local estimate, including the possible zeros of $\theta$. At the generic point of any prime divisor use a regular frame of $L$, a local basis of logarithmic vector fields $v_i$ dual to a frame of $\Omega_X^1(\log D)$, and write $\theta=h$ times the corresponding determinant frame. By the adjugate formula $\partial_i=h^{-1}w_i$ for regular logarithmic vector fields $w_i$. A word of length $b$ in the $\partial_i$ agrees with $h^{-b}$ times the corresponding word in the $w_i$ modulo lower-order rows. The terms from differentiating $h^{-1}$ have lower order. All shorter words in the $w_i$ are in the appropriate $V_{b-1}$ over $F$, since $w_i=h\partial_i$. Thus in the determinant one can clear every factor $h^{-b}$ using $\theta^q$. At a component of $D$ all the $w_i$ preserve every power of its local ideal. Elsewhere each $u_i$ is a unit at the generic point. It follows that $\Phi$ is regular.

More precisely, suppose there is a relation $\sum_i c_i u_i=v$, all $c_i\in\mathbb Q^\times$, where $v$ is a nonzero constant linear combination of a previously chosen group of sections. At a component of $D$ let $m$ be the minimum vanishing order of that previous group and $m'$ the minimum after adjoining the $u_i$. If $m'<m$, replace a column of order $m'$ in $W$ by the column of $v$. This changes $W$ by a nonzero constant, by multilinearity. The same local computation now gains at least $m-m'$ orders of vanishing in the numerator while the denominator is unchanged. Therefore $\Phi$ vanishes to order at least $m-m'$.

One saving is available when the ratios of the $u_i$ generate $F$. Then the rows of orders zero and one have rank $d+1$ by the differential criterion. Choose all $d$ first derivatives. In the local calculation the first derivative rows together cost only one factor $h^{-1}$, because their change-of-basis matrix from the $v_i$ has determinant $h^{-1}$. After clearing the higher rows modulo earlier rows as above, the first derivative rows may be changed simultaneously to the $v_i$ without any further derivatives. The regularity and vanishing estimates still hold with

$$
q=1+\sum_{b_\ell\ge2} b_\ell\le \binom{t-d+1}{2}.
$$

Indeed the $t-d-1$ remaining lengths are bounded successively by $2,3,\dots,t-d$. All estimates in codimension one give genuine global sections since $X$ is smooth.

## 3. Handling extra linear relations

Start with $s_1$. If the current index set $I$ is proper, the sum of the remaining sections is a nonzero element of the span of the current ones, since it equals $-\sum_{i\in I}s_i$ and $Y$ meets $U$. Express this sum in a basis drawn from the remaining sections and retain just the terms with nonzero coefficients. Adjoin this independent block of size $t$ and apply Section 2 with that sum as $v$. Continue until all sections have been used.

At each prime divisor the decreases $m-m'$ telescope to $\operatorname{ord}(s_1)$ because the final sections have no common zero. Multiplying the resulting sections and dividing by $s_1$ gives a nonzero global section of

$$
q_{\rm tot} T-L,\qquad q_{\rm tot}\le\sum_{\rm blocks}\binom{t}{2}.
$$

If there are at least two blocks, their sizes sum to $n-1$ and the sum of binomials is at most $A_n$, by convexity. In the one-block case $t=n-1$ and the omitted $s_1$ is a linear combination of the block. Its ratios therefore generate $F$. If $d\ge2$, the saving in Section 2 gives $q_{\rm tot}\le\binom{n-d}{2}\le A_n$.

An effective divisor has height bounded below off its support, hence $h_L\le q_{\rm tot}h_T+O(1)$ there. By (3) for $D$, this gives

$$
\log H\le A_n\log R_1+M_n\eta\log H+O(1).
$$

This covers every stratum except possibly curves with one independent block of size $n-1$.

## 4. Curves and the number of entries divisible by each prime

On a remaining curve, any $n-1$ sections are independent because their sole relation is the sum. In a local frame take the ordinary Wronskian of any $n-1$ sections with derivative orders $0,\dots,n-2$ in a parameter $z$. Multiply by $(dz)^{M_n}$ and divide by the product of **all** $n$ coefficients. This is a nonzero rational section of $M_n K_X-L$. Independence gives nonvanishing by the filtration argument in dimension one. Changes of parameter are triangular in derivative order and changes of frame cancel except for the inverse factor of $L$. The omitted column may be changed up to sign using the sum relation.

At a geometric point where exactly $r$ sections vanish, omit a nonvanishing one. There are at least two nonvanishing sections. In each determinant term the loss of order relative to the denominator is at most the sum of the $r$ largest derivative orders, since derivatives of units are regular and an order-$b$ derivative lowers a vanishing order by at most $b$. Thus

$$
\sum_{j=1}^{n-2}(n-1-j)(K_X+D_j)-L
$$

has a nonzero global section. Apply the height bound from effectivity and then (3) separately for every $D_j$, including any empty divisor. This gives

$$
\log H\le \sum_{j=1}^{n-2}(n-1-j)\log R_j + M_n\eta\log H+O(1).
$$

In both cases the radical expression on the right is at most $M_n\log R_1$. Choose $\eta>0$ with $M_n\eta<1$ and $M_n^2\eta/(1-M_n\eta)\le\epsilon$. Absorb the height term, then apply the finite induction from Section 1. This proves (1).

## Comparison

The [Wikipedia list](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_mathematics) includes both the $n$-conjecture and the Lander–Parkin–Selfridge conjecture. The sharp $n$-conjecture is Conjecture 1.2 in [Hölzl–Kleine–Stephan](https://arxiv.org/abs/2409.13439). Their Conjecture 1.4 is the finiteness statement for pairwise coprime tuples proved above under the Vojta assumption. Ramaekers's different prediction of quality one with pairwise coprimality and no zero subsums already has [counterexamples](https://arxiv.org/abs/2610.16323).

The curve argument is in the tradition of [Brownawell and Masser, *Vanishing sums in function fields*](https://doi.org/10.1017/S0305004100066184). The higher-dimensional step uses the same order filtration together with a determinant of logarithmic one-forms, and accounts for dependent sections by telescoping the fixed divisors. The proof above includes all these steps. No priority or independent-verification claim is made.
