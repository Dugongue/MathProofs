# Fractional observation orders from exterior volumes and bilinear maps

Use [the weighted string convention](../EngineStringCodes/Proof.md). There are $m$ Dirichlet strings of positive algebraic lengths, $q$ surviving channels and an interval of length at least twice the sum of all lengths. The reports are fixed mixtures of left endpoint derivative traces. The mixing field is $\mathbb K=\mathbb R$ or $\mathbb C$, and $e=\dim_{\mathbb R}\mathbb K$ is one or two. The packets themselves allow independent complex coefficients of both frequency signs. Write $t=s+1$, where $s$ is the order of the observation inequality.

The number of actual reports is $q+2a+b$ for $a$ arbitrary pointwise corruptions and $b$ marked erasures, including moving fault sets. As in [the channel proof](../EngineStringCodes/Proof.md), sufficiency on $q$ rows implies sufficiency with this overhead by Vandermonde encoding. Necessity follows on the $q$ rows left by any fixed deletion of the overhead. If $q\ge m$, the infimum $t$ is zero by separate observation and a single high mode. If $q\le0$ no estimate is possible.

## Bounds when $1\le q<m$

For each subset $S$ with $|S|\ge2$ put
$$
g=|S|-1,\qquad d=\operatorname{rank}_{\mathbb Q}(\ell_j:j\in S)-1,
\qquad g=qk+u,\quad0\le u<q,\quad c=q-u.
$$
If some $d=0$ has $g\ge q$, the strings in this set have infinitely many common frequencies and there is no estimate. Otherwise interpret $k/d$ as zero when $k=0$. Define
$$
H=\max_S\max\left\{\frac{k}{d},\frac{k+1}{d+ec}\right\}.
\tag{1}
$$

**Upper bound.** Almost every $q$ by $m$ matrix over $\mathbb K$ gives the estimate at every $t>H$.

**Ordinary lower bound.** Every matrix requires $t\ge \max_S k/d$. Indeed, for $k>0$ simultaneous approximation produces packets of diameter $O(\omega^{-1/d})$ near arbitrarily high frequencies $\omega$. There are $qk<|S|$ scalar moment constraints through order $k-1$. Cancel these moments as in [the packet argument](../EngineGenericStrings/Proof.md). The trace for a packet of unweighted coefficient norm comparable to one has size $O(\omega^{1-k/d})$.

**Bilinear lower bound.** Suppose $q\le g<2q$, and put $v=g+1-q$. If for some integer $j$
$$
e(q-v)<j<d,\qquad 0\le j\le eq,\qquad \binom{eq}{j}\text{ is odd},
\tag{2}
$$
then every matrix requires $t\ge2/(2d-1)$. Both lower bounds persist with any finite number of extra scalar linear readings.

## Projective obstruction and anisotropic approximation

We prove the bilinear bound first. Use a reference string in $S$ and choose $\alpha_1,\ldots,\alpha_d$ among the length ratios so that $1,\alpha_1,\ldots,\alpha_d$ form a rational basis of their span. Express all ratios as $b_{i0}+\sum b_{ij}\alpha_j$ with rational coefficients. Fix a positive integer $D$ clearing all denominators. For a positive integer $N$ and an integer vector $p$, let $y=N\alpha-p$. The reference frequency is $\omega=\pi DN/\ell_{\rm ref}$. On string $i$ use mode number $D(b_{i0}N+\sum b_{ij}p_j)$. Its frequency differs from $\omega$ by
$$
x_i(y)=-\frac{\pi D}{\ell_i}\sum b_{ij} y_j.
$$
These are real linear forms in $y$. When $y$ is small and $N$ large the indicated modes are positive.

Restrict the surviving mixer $U$ to the columns of $S$. Its kernel contains a $\mathbb K$-subspace $V$ of dimension $v$. Consider the real bilinear map
$$
\mathbb R^d\times V\longrightarrow\mathbb K^q,\qquad
(y,w)\longmapsto U\operatorname{diag}(x_i(y))w.
$$
It vanishes on some pair of unit vectors $(y_0,w_0)$ by the [Hopf–Stiefel condition for nonsingular bilinear maps](https://bpb-us-w2.wpmucdn.com/u.osu.edu/dist/c/5162/files/2018/02/lec1-1vg0bmy.pdf). Indeed, in the absence of such a pair there would be a projective map from $\mathbb{RP}^{d-1}\times\mathbb{RP}^{ev-1}$ to $\mathbb{RP}^{eq-1}$ pulling the degree-one class back to $X+Y$. The pullback follows by restricting to each factor, where the map is projectivization of a linear injection. Its $eq$th power must vanish modulo $(X^d,Y^{ev})$ over the two-element field, impossible by (2).

For large $B$ choose an orthonormal basis with first vector $y_0$. Divide the unit cube in the original coordinates into boxes in these rotated coordinates of side $B^{-1}$ along $y_0$ and $B^{-2}$ in the other directions, intersecting with the cube. At most $C B^{2d-1}$ nonempty boxes arise. Compare more than that many successive fractional parts of multiples of $\alpha$. Subtraction gives $1\le N\le C'B^{2d-1}$ and $p$ with
$$
y=\gamma y_0+O(B^{-2}),\qquad |\gamma|\le C''B^{-1}.
$$
The $N$ are unbounded because the ratios include an irrational. In the packet at the resulting frequencies take $w_0$ times $\omega$ divided entrywise by the derivative multipliers. The constant Taylor term cancels by $w_0\in V$. The linear term after removing the common phase has size $O(\omega B^{-2})$ by the bilinear identity. All higher terms together have the same bound on a fixed interval. Since $\omega\le C''' B^{2d-1}$, this gives a trace of size $O(\omega^{1-2/(2d-1)})$ while the unweighted input norm stays comparable to one. This proves the claimed obstruction. The disjoint-packet argument in [EngineStringCodes](../EngineStringCodes/Proof.md) handles supplementary scalar readings.

## Projection probabilities and balanced coloring

For $\lambda=\pi n/\ell_i$ take the nearest nonzero signed frequency $\lambda_j$ on each string. The offsets $x_j=\lambda_j-\lambda$ are uniformly bounded with $x_i=0$ and no value occurring more than $q$ times by the proportionality hypothesis. Draw independent entries of $U$ uniformly from the unit ball of the field. With $u_j$ the columns, set
$$
b_j=(u_j,x_j u_j,\ldots,x_j^{m-1}u_j).
$$
Let $A$ comprise all columns except $b_i$. Let $D_i$ be the distance of $b_i$ to its span. Write $E_r$ for the first $r$ coordinate vectors inserted in the constant block, $0\le r\le q$. The columns of $[A,E_r]$ thus include $r$ formal copies of offset zero in prescribed distinct coordinate colors.

Order the offsets including the target zero. Choose $M\ge1$ larger than every possible diameter. At level $\tau\ge0$, form consecutive clusters by joining across gaps at most $M\exp(-\tau)$. Use these same clusters when counting the columns of $A$ alone or adding the formal columns. Put $g(\tau)$ equal to the number of other strings in the target cluster. For $h$ columns in a cluster the minimum number of same-color unordered pairs with $q$ colors is
$$
f(h)=\sum_{j=0}^{h-1}\lfloor j/q\rfloor
$$
by balancing color counts. Cycling through the colors along the ordered columns realizes the minimum on every consecutive block simultaneously. The added columns can be placed consecutively at zero and the colors rotated to put them in their prescribed colors.

Let $C_r$ be the integral over levels of the sum of $f(h)$ over clusters counting the columns of $[A,E_r]$. This is finite if every exact multiplicity after addition is at most $q$. Then
$$
C_r-C_0=\int_0^\infty \chi_r(g(\tau))\,d\tau,
\qquad \chi_r(g)=r\lfloor g/q\rfloor+\max(0,r+(g\bmod q)-q).
\tag{3}
$$
Any coloring gives a product of within-color pair distances at most a constant times $\exp(-C_r)$, and the cyclic one gives a lower bound by a positive multiple of this quantity. Indeed for a pair of distinct offsets, let $\rho$ be the largest intervening gap divided by $M$. The distance lies between $M\rho$ and $mM\rho$, and the time in a common cluster is $-\log\rho$. Equal same-color offsets give zero product, and cyclic coloring avoids them for finite cost.

For $\operatorname{vol}(B)=\sqrt{\det(B^*B)}$ two determinant estimates follow.

1. $\operatorname{vol}(A)\le C\exp(-C_0)$. Expand each maximal minor by assigning the columns to coordinate colors. A nonzero term for fixed assignment is the product of chosen entries of $U$ times determinants of powers of offsets for each color. These alternating polynomials are divisible by their Vandermondes with bounded polynomial quotients on the bounded interval. Sum over finitely many terms and use the sum of squared minors.
2. For finite $C_r$, some maximal minor $P$ of $[A,E_r]$ has a monomial with coefficient of modulus at least $c\exp(-C_r)$. Use the cyclic assignment. In each color with $h$ assigned columns select powers $0,\ldots,h-1$, which exist since $h\le m$. The monomial selecting that color's entry for each random column has coefficient equal up to sign to the product of the ordinary Vandermondes. The added columns have fixed colors. No other assignment yields that monomial.

In particular $A$ has full column rank almost surely by the second estimate at $r=0$. For $0<\beta<e$,
$$
\mathbb E|P|^{-\beta}\le C_\beta\exp(\beta C_r).
$$
Indeed for a uniform variable $z$ in the field unit ball, $\mathbb E|a z+b|^{-\beta}\le C_\beta |a|^{-\beta}$ by integrability at zero and boundedness outside a neighborhood. Integrate successively in the chosen monomial's variables. Linearity in each column leaves exactly the indicated nonzero coefficient at the end.

Condition on $A$ and write $\Pi$ for orthogonal projection off its span. Then $\operatorname{vol}(\Pi E_r)=\operatorname{vol}([A,E_r])/\operatorname{vol}(A)$. Also condition on the last $q-r$ target coordinates. The event $D_i\le\delta$ puts the first $r$ in the inverse image of a translated ball under $\Pi E_r$. Its probability is at most one and at most
$C(\delta^r\operatorname{vol}(A)/|P|)^e$ by the real Jacobian, which squares the complex volume in the complex case. Taking the smaller bound, weakening the exponent to $\beta$ and averaging gives
$$
\Pr(D_i\le\delta)\le C_\beta\delta^{\beta r}
\exp\left(\beta\int_0^\infty\chi_r(g(\tau))\,d\tau\right).
\tag{4}
$$
For $r=0$ use the trivial bound one. Taking a weighted geometric mean of the bounds for adjacent integers proves (4) for real $0\le r\le q$ by linear interpolation in (3), provided the upper adjacent order used has finite cost.

## Arithmetic cost and summability

Set $R=1/(eH)$. We have $0<R\le q$ since a subset of size $q+1$ gives $H\ge1/q$. For every subset in (1),
$$
e\chi_R(g)=e\max(kR,(k+1)R-c)\le d.
\tag{5}
$$
This follows by substituting (1). A cluster consisting only of the target also satisfies (5) with $g=d=0$. In particular if $g_0$ other offsets are exactly zero the associated strings have rank one, so $R\le q-g_0$. Thus (4) applies at $r=R$.

For $n>0$ sufficiently large the moduli $|x_j|$ for $j\ne i$ equal $\pi/\ell_j$ times
$$
a_j(n)=\|n\ell_j/\ell_i\|_{\mathbb R/\mathbb Z}.
$$
Negative modes follow by reflection, and bounded modes require only strict positivity of the distances $D_i$ almost surely. That positivity follows from the nonzero minor argument with a single added zero column, or by interpolation within each exact coincidence group using the almost surely independent mixer columns there.

For the dyadic block $N\le n<2N$ classify every positive $a_j$ by $(\exp(-h_j-1),\exp(-h_j)]$ with nonnegative integer $h_j$. Zero is a separate class and we set $h_j=0$ there. Distances for rational ratios are either zero or uniformly bounded below. Each irrational ratio has $a_j\ge c_\eta n^{-1-\eta}$ for any $\eta>0$ by the [independent Subspace Theorem estimate](../EngineStringPorts/Proof.md). Hence there are $O_\eta((1+\log N)^{m-1})$ classes of tuples.

In each class take
$$
B=\max_J \sum_{j\in J}h_j
$$
where $J$ ranges over sets of ratios independent over the rationals together with one. Then
$$
\int_0^\infty d(\tau)\,d\tau\le B+C,
\tag{6}
$$
where $d(\tau)$ is the rational rank of lengths in the target cluster minus one. Indeed the time $w_j$ for which another string lies in this cluster is within a fixed additive constant of $h_j$ for irrational ratios by the gap comparison and the formula for $|x_j|$. Rational ratios add no rank, even when their cluster time is infinite. For the others, process the ratios in decreasing order of $w_j$, keeping each one that increases the rank modulo one. At each level the kept elements still present form a basis of the elements present. Integrating shows that the rank integral is the sum of the chosen weights, proving (6).

Apply the same independent Subspace Theorem estimate to a maximizing $J$. Its product of distances is at least $c_\eta (2N)^{-1-\eta}$ and at most $\exp(-B)$, so $B\le(1+\eta)\log N+C_\eta$. Two distinct $n,n'$ in the class give product at most $2^{|J|}\exp(-B)$ at denominator $|n-n'|$ by the circle triangle inequality. The lower estimate again gives separation at least $c'_\eta\exp(B/(1+\eta))$. Thus a nonempty class has size at most
$$
C'_\eta N\exp(-B/(1+\eta))
$$
using the preceding bound on $B$ to absorb the initial one.

For $t>H$ take $\delta=N^{-t}$ and $\beta<e$ sufficiently close to $e$ that $\beta Rt>1$. Then take $\eta>0$ with $\beta/e\le1/(1+\eta)$. By (4)–(6) the total probability bound summed over a class is at most
$$
C N^{1-\beta Rt}\exp\left((\beta/e-1/(1+\eta))B\right)
\le C N^{1-\beta Rt}.
$$
This is summable over dyadic $N$, even with the logarithmic number of classes. Borel–Cantelli and the finite exceptions show that almost surely
$D_i\ge c_t(1+|\lambda|)^{-t}$ at every target. Take a countable sequence of $t$ decreasing to $H$ and rescale the sampling region to obtain the asserted full Lebesgue measure statement.

Finally, normalize the projected target column to form a degree-at-most-$(m-1)$ row polynomial whose value on each neighbor column is zero and on the target has modulus $D_i$. For complex columns use conjugate coefficients for this row. The [maximal-degree Fourier test](../EngineGenericStrings/Proof.md) isolates the target with derivative gain bounded below by $c|\lambda|D_i$. Its simultaneous estimate uses bounded offsets, bounded polynomial coefficients and the progression structure. Repeated neighbor frequencies cause no problem because the row polynomial separates their columns and all quotients at a shared frequency have removable singularities there. This proves the upper bound.

## Exact families and a separation of fields

* If $q$ divides $m-1$, (1) equals the ordinary lower bound. For $u=0$ use $d\le qk$ to dominate the second fraction by the first. Otherwise extend $S$ by $c$ indices. Its new $d$ increases by at most $c$ and the moment order becomes $k+1$, again dominating the second fraction.
* For $q=2$ over $\mathbb C$ this equality holds for every finite case. The extra term is dominated when $d\le2ck$. In the remaining cases $g=2k+1$, $d=2k+1$, $c=1$, so it is below $1/2$, already required by any three strings.
* More generally take $1\le c$ with $ec<q$ and $\binom qc$ odd. Use $m=2q-c+1$ lengths of rational rank $ec+2$ with every set of that size independent. Then the optimal infimum of $t$ is exactly
$$
\frac{2}{2ec+1}.
$$
Indeed $d=\min(g,ec+1)$ on all sets. For $g<q$ the second term in (1) is at most $\max(1/q,1/(ec+1))$. For $q\le g\le 2q-c$, $d=ec+1$ and the second term is largest at the full set. There $v=q-c+1$ and $j=ec$ satisfies (2), using $(1+z)^{eq}=(1+z^e)^q$ modulo two. The bilinear lower bound matches the upper bound.

For instance take $m=5,q=3$ with every four lengths independent and total rank four. Over the reals the last family with $c=2$ gives $t=2/5$. Over the complex numbers (1) and the ordinary lower bound both give $t=1/3$. This comparison counts one complex report as one channel.

## Computation

The program tests the minimum rational rank at each cardinality, keeping one witnessing subset. Both upper and ordinary lower fractions are nonincreasing in the rank. For (2), if a larger $d$ permits an index $j$ absent at the minimum $d_0$, then $d\ge d_0+1$ and $2/(2d-1)<1/d_0$, already dominated by the ordinary lower bound at $d_0$ since $q\le g<2q$. The rank-one impossible case was removed. Thus the minimum at each size suffices for every bound implemented. With full rational independence all ranks are known from cardinality alone.
