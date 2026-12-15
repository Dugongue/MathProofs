# Which extensions supply a tensor witness?

Fix a finite field $\mathbb F_q$. Write $M(d,h)=\{dr:r\ge h\}$ for positive integers $d,h$. The spectrum of a question is the set of positive degrees $s$ at which it has a positive answer over $\mathbb F_{q^s}$.

**Classification.** Allow the format to vary.

| Question | Possible spectra |
| --- | --- |
| Are two ordinary three-tensors isomorphic? | Finite unions of $M(d,1)$ |
| Does an $n\times n\times m$ tensor with $m\ge n$ restrict to the diagonal of size $n$? | Finite unions of $M(d,h)$ |

The empty union is allowed. Every spectrum in the second row can be realized by **one** tensor with that same spectrum at every positive power, testing for the full new size. It can simultaneously have maximal asymptotic subrank over every extension.

For the first row, [the proof for transporters](PathTensors.md) uses Lang's theorem on a connected group. A Frobenius-stable component of an isomorphism space immediately supplies a point. Directed stars realize all nonempty possibilities. A zero tensor and a nonzero one realize the empty spectrum.

### A finite-type calculation

For the second row, the restriction equations are polynomial. More generally let $Y$ be any affine scheme of finite type over the finite field. Pass to the reduced geometric set and partition it into finitely many disjoint locally closed irreducible pieces permuted by Frobenius. To do so, remove from each irreducible component its intersections with all other components, then repeat on the union of the intersections, whose dimension has dropped. Each orbit of pieces of length $d$ has a representative defined over $\mathbb F_{q^d}$. Indeed the closure and its closed boundary are stable under the $d$th power of Frobenius. In each bounded degree the subspaces of polynomials vanishing on them have unique reduced row echelon bases, hence those bases have coefficients fixed by that power.

A rational point can occur on this orbit only in degrees divisible by $d$, by disjointness. Conversely the geometrically irreducible representative has points over every sufficiently large extension of $\mathbb F_{q^d}$ by the [Lang–Weil estimate, Theorem 7.7.1](https://math.mit.edu/~poonen/papers/Qpoints.pdf). Equivalently apply the estimate to the closure and discard its lower-dimensional boundary. A zero-dimensional piece is already a single rational point over its field of definition. This gives a tail $M(d,h)$ for each orbit. Every exceptional smaller degree $s$ giving a point contributes all of $M(s,1)$ by extension of scalars. This proves the upper classification.

### Building a prescribed delay

Over $\mathbb F_{q^d}$ take the affine line with the roots of

$$
g(z)=\prod_{j=1}^{h-1}(z^{q^{dj}}-z)
$$

removed. Regard the result as an affine scheme over $\mathbb F_q$ by composition of structure maps. A point in degree $s$ must embed the constant field, so $s=dr$. If $r<h$ the factor for $j=r$ excludes all elements. For $r\ge h$ a generator of the degree-$r$ field extension belongs to none of the smaller fields in the product. This realizes exactly $M(d,h)$, including $h=1$. One can present the constant field by an irreducible polynomial and invert $g$ by an extra equation $ug=1$.

Take the finite disjoint union of these affine schemes, using the empty scheme for the empty spectrum. Apply [the full-subrank construction](Arithmetic.md) to this single affine scheme. Its witness formula preserves the spectrum at every finite power, and its weight estimate gives the asymptotic assertion. In particular the classification does not require changing tensors as the extension varies.

**Strict separation.** The equation $u(z^q-z)=1$ gives all degrees except one. No finite union of $M(d,1)$ can have that spectrum. Without the generator one, a prime greater than every generator is missed. Thus even the record of full subrank over every proper finite extension, at every finite power, together with maximal asymptotic subrank over the base, can fail to certify a single full restriction over the base.

**A second consequence.** On the constructed families, tensor product implements intersection of spectra by the product theorem. Disjoint union of the affine inputs followed by the construction implements union. Hence one can impose a finite collection of simultaneous or alternative requirements on extension degrees and obtain one restriction problem whose answer is unchanged by taking any positive power. This is an existence and construction statement. It gives no small-format claim.
