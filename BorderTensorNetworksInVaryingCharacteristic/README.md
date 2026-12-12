# A degree penalty for border tensor networks in varying characteristic

**Conditional written theorem.** Fix an integral nonzero tensor $T$ at finitely many planar sites of positive half-perimeter $W$. Write $b=H(T)$ for the geometric value in the [adelic comparison theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex) from the December 12 release. Use the [wire and sum cost conventions](../RamifiedTensorNetworkSavings/).

At each of any collection of primes choose a network architecture of cost at most $b-D_p$, where $D_p>0$. The architecture specifies a finite sum of wire products with independent local maps. Suppose $T$ modulo $p$ belongs to the **Zariski closure** of its outputs over $\overline{\mathbb F}_p$. Let $\delta_p$ be the degree of the projective closure of its affine output variety in **characteristic zero**, using one homogenizing coordinate. If $0<a_p<1$ and
$$
W[-a_p\log a_p-(1-a_p)\log(1-a_p)]<(1-a_p)D_p,
$$
then
$$
\boxed{\displaystyle\sum_p \frac{a_p}{\delta_p}\log p\le\log\|T\|_F.}
$$

For a single architecture with gap $D$ and degree $\delta$ this gives a product bound $\|T\|_F^{\delta/a}$ on **all** primes of border membership. It requires neither a given degeneration nor a bound on the pole orders of one. For instance take the sum of $r$ simple tensors, with cost $W\log r$. The degree is that of the characteristic-zero secant cone in its projective completion, computable by elimination and the Hilbert polynomial. This only gives a positive gap when $b>W\log r$.

## A lifting lemma for polynomial images

Let $F$ be any polynomial map of affine spaces over $\mathbb Z_p$. Write $X$ for the projective closure of its generic image, of dimension $m$ and degree $\delta$. Suppose an affine integral target $t$ reduces to a point in the geometric special-fibre image closure. Then there is a finite extension of $\mathbb Q_p$ and a point $u$ in the source over that extension, possibly nonintegral, with
$$
v_p(F(u)-t)\ge 1/\delta
$$
entrywise for the normalization $v_p(p)=1$. In fact one only needs membership in the special fibre of the flat closure of $X$, which can be larger than the image closure after reduction.

Take the scheme-theoretic closure $\mathcal X$ of $X$ in projective space over $\mathbb Z_p$. It is integral and flat since its affine coordinate rings are torsion free over the discrete valuation ring. Its special fibre contains the image closure in question. Indeed every integral homogeneous equation vanishing on the generic parametrization vanishes identically after substitution, also upon reduction. The generic variety is geometrically integral by the affine-space parametrization. By constructibility there is a dense open $V$ of $X$ in the affine chart all of whose geometric points are actual outputs.

Over the algebraic closure of the residue field choose $m$ hyperplanes through the reduction of $t$ cutting the special fibre down to a finite set. This is possible since flat projectivity gives dimension $m$ there, and the hyperplanes through the point have no other base point. At each step avoid all remaining positive-dimensional components. The choices require only a finite residue extension. Pass to the corresponding unramified base ring $R$ and lift the hyperplanes so their generic intersection with $X$ has length $\delta$ and is contained in $V$. Indeed both conditions hold for general tuples by the definition of degree and dimension of the complement, and lifts of the prescribed coefficients are Zariski dense in the coefficient space. When $m=0$ the empty cut suffices.

Let $\mathcal Y$ be the intersection on $\mathcal X_R$. Both fibres are finite, so this projective quasi-finite scheme is finite over $R$. The selected point lies on a horizontal component. To see this, the total closure remains integral after the unramified base change by flatness and geometric integrality of the generic fibre. Its local dimension at the selected closed point is $m+1$ by the [dimension formula](https://stacks.math.columbia.edu/tag/02JU). The $m$ equations leave local dimension at least one by the principal ideal theorem. A purely vertical component of a finite scheme over $R$ would be zero-dimensional.

The generic field of a reduced horizontal component through that point has degree at most $\delta$ over the fraction field of $R$ by the length bound. Its valuation ring specializes the generic point to the selected point, by normalization of this finite integral component over the complete discrete valuation ring. The generic target coordinates are integral, since the selected point is in the affine chart, and reduce to the coordinates of $t$. The ramification index over $\mathbb Q_p$ is at most $\delta$ because the first extension was unramified. The coordinate differences therefore have valuation at least $1/\delta$. This target lies in $V$, so it is an actual output after a further finite extension. That last extension does not change the normalized valuations of the target coordinates. This proves the lemma.

## Application to network costs

For a fixed architecture the local map entries are free parameters and the output entries are integral polynomials in them. The geometric generic degree over $\mathbb Q_p$ equals the characteristic-zero degree by base change. Applying the lemma supplies an exact network over a finite local extension with the required cost and output precision $1/\delta_p$. Its maps need not be integral. The [ramified savings inequality](../RamifiedTensorNetworkSavings/) applies to exactly this situation and gives the assertion.

One can mix this estimate with the sharper coefficient $a_p$ at primes of actual geometric image membership. There one lifts finitely many local map entries from the residue field to an unramified extension, obtaining precision one directly.
