# Compression preserving the growth constant without a polynomial recurrence

Let $c_n$ count the $n$-step nearest-neighbor self-avoiding walks from zero on $\mathbb Z^d$, $d\ge2$. Write $\mu=\lim c_n^{1/n}$ and $x=1/\mu$. Let $P_i$ count distinct vertices after projecting a walk by deleting coordinate $i$. Write $H$ for the first-coordinate span (maximum minus minimum). For an integer statistic $S$ put
$$
 A_n(q)=\sum_{|\omega|=n}q^{S(\omega)},\qquad F(z,q)=\sum_{n\ge0}A_n(q)z^n.
$$

**Theorem.** For every real $0<q<1$, both $S=P_1+P_2$ and $S=H$ give $\lim A_n(q)^{1/n}=\mu$. Moreover $F$ is **not D-finite** over $\mathbb C(z)$ in the following cases.

* $S=P_1+P_2$ in all dimensions, including the simple cubic lattice.
* $S=H$ in the plane, using a recent fold estimate.
* $S=H$ in all dimensions for transcendental $q$.

In these cases no nonzero linear recurrence with polynomial coefficients in length holds even eventually for the scalar totals. The first two conclusions include rational weights arbitrarily close to one. They allow cancellations between words in a proposed recurrence. They give no conclusion at $q=1$ or about the arithmetic nature of $\mu$.

The first statistic in the plane sums the side lengths of the bounding rectangle in vertices. In three dimensions it counts two projected sets, omitting holes. For background see [Compressed self-avoiding walks, bridges and polygons](https://arxiv.org/abs/1506.00296). Our walks have no half-space restriction.

## 1. Retaining the rate

A bridge in coordinate one stays strictly above its start after departure in that coordinate and ends at a maximum. Let $b_m$ count such bridges. Recall why $b_m^{1/m}\to\mu$. Concatenation gives supermultiplicativity. Cut an ordinary walk at its first minimum, reverse the prefix and prepend a positive step to the suffix, translating as needed. Both arms stay strictly above their starts after departure. Cut each at successive last extrema, alternating maxima and minima. Reflect alternate pieces to obtain bridges with strictly decreasing positive spans on each arm. Concatenate these into one bridge of length $m+1$ for a walk of length $m$. Given the two span lists the cuts are recovered as last visits to cumulative levels. Each list has at most $\sqrt{2(m+1)}$ entries at most $m+1$, so the cost is subexponential.

Fix $m$ and retain a most frequent bridge endpoint, leaving $B\ge b_m/(2m+1)^d$ choices. Make a column by concatenating an even number $k$ of independent choices, reflecting all transverse coordinates on even pieces. The transverse endpoint returns to zero after each pair, and transverse coordinates remain within $2m$ of their starting values. Make $k$ columns spaced $D=4m+2$ apart in coordinate two. Traverse alternate columns downward by reflecting coordinate one. To join successive columns step one unit outward beyond the end face, travel $D$ steps in coordinate two and step inward to the next start. Columns have equal longitudinal extent and disjoint transverse bands. Connectors outside the same face have disjoint intervals. Fixed cuts recover all $B^{k^2}$ choices.

The length is $N=mk^2+(k-1)(D+2)$. Only coordinates one and two have ranges growing with $k$, each at most $O_m(k)$. Both statistics are thus $O_{m,d}(k)$. Take the smallest positive even $k$ giving $N\ge n$ and truncate at $n$. This costs at most $(2d)^{N-n}$ in multiplicity with $N-n=O_m(\sqrt n)$ and neither statistic increases. The lower exponential rate is at least $B^{1/m}$. Let $m$ grow and use $A_n(q)\le c_n$.

## 2. Smooth critical boundary

The two projections together determine a vertex. Hence $P_1P_2\ge n+1$ and $P_1+P_2\ge2\sqrt{n+1}$. By [Hutchcroft, Theorem 1.2](https://arxiv.org/pdf/1708.09460),
$$
 x^n A_n(q)\le q^{2\sqrt{n+1}}\exp(o(\sqrt n)).
$$
Thus $\sum_n n^j x^n A_n(q)<\infty$ for every nonnegative integer $j$.

For a single span, put $M_h=\sum_{H(\omega)\le h}x^{|\omega|}$ over all lengths. Section 1 bounds this by $\mu$ times the square of the critical mass of strict half-space walks of span at most $h+1$, including the empty walk. In every dimension bridges of given positive span $s$ have mass at most one. Concatenating them allows unique recovery by last visits to levels $s,2s,\ldots$. At $0<z<x$ every power of their mass is bounded by $\sum c_nz^n$. Pass to the limit from below. Thus decreasing lists give $M_h\le\mu\,4^{h+1}$ in general.

In the plane use [Lu, version 2, Section 2.4, equation (2.6)](https://arxiv.org/pdf/2612.12470v2) with the untruncated critical weight ($m=\infty$ there). For a group of consecutive branches with spans in $[r,2r)$, $r$ dyadic, the logarithm of the total weight including the empty choice is at most $\exp(C\sqrt{\log(2r)})$. This is the intermediate group estimate before substituting length for maximum span. Multiply over dyadic groups up to $h+1$, dropping avoidance between groups and reflecting to fix their starting signs. This gives
$$
 \log M_h\le \exp(C'\sqrt{\log(h+2)})=o(h).
$$
This step depends on the preprint's fold estimate.

Split at $j$ weakly ordered vertex times with repetitions allowed. The $j+1$ walks have span at most $h$ and recover the marked walk by concatenation. Hence
$$
 \sum_{H(\omega)\le h}\binom{|\omega|+j}{j}x^{|\omega|}\le M_h^{j+1}.
$$
Sum against $(1-q)q^h$ over $h\ge0$ to obtain all the finite moments for $S=H$ in the plane.

## 3. From smoothness to the obstruction

For algebraic $q$, D-finiteness over the complex numbers would give an equation over $\mathbb Q(q)$. For fixed order and polynomial degree the coefficient equations have finitely many columns and rank is detected by finite minors. The series would be a G-function. Each coefficient is an integer polynomial in $q$ of degree at most $2(n+1)$ with coefficient sum at most $(2d)^n$. Conjugates are exponentially bounded and a common denominator for the first $n+1$ terms is $D^{2(n+1)}$ for an integer $D$ making $Dq$ integral.

By [the André–Chudnovsky–Katz theorem, Theorem 5 here](https://arxiv.org/pdf/1902.07049), the minimal equation is regular singular with rational exponents. The positive radius point $x$ is singular by Pringsheim's theorem, hence algebraic under this hypothesis. Near it on the left the function is a finite sum of rational powers of $x-z$ times powers of its logarithm times convergent analytic series. All left derivatives have finite limits by Section 2. After collecting like terms, the lowest nonanalytic power or logarithmic term would violate this for some derivative. Thus the function extends analytically, a contradiction.

For transcendental $q$, vanishing of the requisite maximal minors implies those integer polynomials vanish identically. An equation with the same bounds would exist at $q=1/2$. This proves the first two cases.

## 4. One span in any dimension at transcendental weight

For $S=H$ let $G_h(z)$ count walks of span at most $h$. Its coefficients $a_{n,h}$ are submultiplicative by cutting. Their growth constant $\lambda_h$ is positive since transverse walks qualify. The bound $G_h(x)=M_h<\infty$ implies $\lambda_h<\mu$, since $a_{n,h}\ge\lambda_h^n$. Also $\lambda_h\to\mu$. Concatenate arbitrary bridges of length $m$ in direction two with a common endpoint, reflecting coordinate one on even pieces. The first-coordinate span is at most $4m$, so $\lambda_{4m}\ge B^{1/m}$ using the choices in Section 1 with axes interchanged. Consequently the positive singularities $1/\lambda_h$ of $G_h$ take infinitely many distinct values.

At a transcendental weight the minors argument would give a nonzero differential operator in $z$ with coefficients polynomial in $z,q$ killing $F$, by solving over $\mathbb Q(q)$ with $q$ now indeterminate. Since $F/(1-q)=\sum_h q^hG_h(z)$, the same operator kills this series. Remove the highest common power of $q$ and write the operator as $\sum_{i=0}^s q^i L_i$ with $L_0\ne0$. Then
$$
 L_0G_h=-\sum_{i=1}^{\min(s,h)}L_i G_{h-i}.
$$
Inductively all these germs continue along any path avoiding the finite zero set of the leading coefficient of $L_0$, starting at an ordinary point in their common disk. This follows from the inhomogeneous linear equation, or division if the order is zero. For a positive radius point outside that set one can approach from inside its disk, detouring around earlier exceptional points, and continue through it. This contradicts the infinitely many positive singularities. The argument leaves single-span compression at algebraic weights in dimension three open.

[Finite checks](compression_checks.py) test the projection inequality, small counts and independent column choices.
