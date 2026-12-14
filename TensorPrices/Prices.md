# The cost of a returned auxiliary tensor

Let $k$ be a field. For a finitely presented affine $k$-scheme $X$ with a geometric point, let

$$
 d=d_k(X)=\min\{[E:k]\mid E/k\text{ finite},\ X(E)\ne\varnothing\}.
$$

This is the least degree of a closed point, not the greatest common divisor of those degrees. We use the tensors $S,T$ of [Exact powers](ExactPowers.md). Write $\mathcal C_n$ for all nonzero three-factor tensors $C$ over $k$ for which

$$
 S^{\otimes n}\otimes C\ \longrightarrow\ T^{\otimes n}\otimes C
$$

by three local linear maps on the grouped modes. The same $C$ has to come out. If $X$ is geometrically empty, [the extraction theorem](Catalysts.md) says $\mathcal C_n$ is empty for every $n$. We exclude that case until the examples. Logs are binary.

## 1. Exact optimization without preprint assumptions

For every $n\ge1$ and every restriction-monotone real-valued function $f$ on nonzero tensors,

$$
 \inf_{C\in\mathcal C_n} f(C)
 =
 \inf_{E/k\ \mathrm{finite},\ X(E)\ne\varnothing} f(M_E).       \tag{1}
$$

Here $M_E$ denotes multiplication in $E$, considered over $k$. In particular the infimum does not depend on the power being catalysed. Equation (1) follows because every working catalyst restricts to one of the indicated field tensors, and every indicated field tensor works for every power. This does not assert that an individual catalyst for power $n$ always works for power one.

**Minimum dimensions and rigidity.** Each mode rank has minimum $d$, simultaneously. The catalysts whose three mode ranks all equal $d$ are exactly the $M_E$ of least-degree point fields up to local isomorphism and unused dimensions. Indeed a restriction between tensors of identical mode ranks is an isomorphism on their smallest supporting spaces. Isomorphic multiplication tensors here determine isomorphic fields, since their centroids recover the fields as in [the splitting calculation](Centroid.md). The same classification applies to minimizers of the sum or product of the three ranks.

**Spectral minimum.** A spectral point $F$ is a nonnegative restriction monotone which adds on direct sums, multiplies on grouped products, and sends the scalar one to one. If $k$ is perfect, then simultaneously for **every** such $F$,

$$
 \boxed{\min_{C\in\mathcal C_n} F(C)=d.}                  \tag{2}
$$

Each $M_E$ of degree $d$ realizes all these minima. In fact if $E/k$ is separable of degree $e$ with finite splitting field $L$, the algebra $E\otimes_k L$ is a product of $e$ copies of $L$. Its multiplication tensor over $k$ gives

$$
 M_E\otimes M_L \simeq \Delta_e\otimes M_L .
$$

A nonzero tensor restricts to one, so cancellation of $F(M_L)$ gives $F(M_E)=e$. Apply (1). This is a statement about the cost of the catalyst itself. The inequalities $F(T)\le F(S)$ always hold, even in the geometrically empty case.

**Arbitrary fields.** Write $\widetilde R(U)=\lim_j R(U^{\otimes j})^{1/j}$ for asymptotic tensor rank, with the limit given by submultiplicativity. Even over imperfect fields,

$$
 \min_{C\in\mathcal C_n}\widetilde R(C)
 =\min_{C\in\mathcal C_n}\sup_F F(C)=d .                \tag{3}
$$

Indeed each flattening rank is a spectral point, and $F(U)\le\widetilde R(U)$ by comparison with diagonal tensors on all powers. It remains to prove $\widetilde R(M_E)\le e$ for any finite extension. We give the argument to avoid a separability assumption in (3).

For a separable extension, over its splitting field of degree $a$ the $j$th tensor power has rank $e^j$. A decomposition over an extension of degree $a$ descends with factor at most $a^2$ by expanding the first two vectors of each simple term in a field basis and applying a $k$-linear functional fixing one to the remaining coefficients. This proves the bound in particular over finite fields.

For an inseparable extension the ground field is infinite. Form a tower of simple extensions and write its successive monic relations $f_i$ of degrees $e_i$ in the new variables, representing all coefficients by polynomials in earlier variables. Interpolate each relation linearly with parameter $t$ from $f_i$ to a monic separable polynomial over $k$ of degree $e_i$ in the new variable alone. Such polynomials exist by taking distinct roots in $k$. The resulting algebra over $k[t]$ is free of rank $e=\prod_i e_i$ by successive monic division. Its multiplication tensor $M(t)$ is polynomial of some fixed degree $D$. At $t=1$ the algebra is split étale. The determinant of the trace pairing is nonzero there, so all but finitely many specializations are étale. Indeed the trace pairing commutes with base change, and over an algebraic closure every nilpotent pairs to zero, while a reduced finite algebra there is a product of copies of the ground field.

At each good specialization a splitting field of degree at most $e!$ suffices by the permutation action on the $e$ geometric points. Interpolating $M(0)^{\otimes j}$ at $Dj+1$ good elements of $k$ gives rank at most $(Dj+1)(e!)^2 e^j$. Taking roots proves (3). This does not assert (2) for each spectral point over imperfect fields.

## 2. Euclidean prices and field degrees

Assume the pricing theorem in [OpenAI, Euclidean geometry in the asymptotic spectrum of tensors, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf). This input is conditional. At placements $x=(x_1,x_2,x_3)$ in a real Hilbert space with positive diameter, its price is $W(x)\log F_x(C)$ where

$$
 W(x)=\tfrac12\big(\|x_1-x_2\|+\|x_2-x_3\|+\|x_3-x_1\|\big).
$$

At coincident sites the modes there are grouped. Over perfect $k$ we get

$$
 \boxed{\min_{C\in\mathcal C_n} H(C;x)=W(x)\log d.}        \tag{4}
$$

For three distinct sites apply (2). For two sites, the tensor becomes a matrix whose spectral value is its rank by elementary row and column operations. With a single site the price vanishes. The same minimizing field tensor works for all powers, placements and price systems. The identity quantifies precisely how a field-of-definition obstruction enters a Euclidean measurement. It is the **minimum price of an auxiliary tensor returned intact**. No difference of the two original prices computes it.

For a finite étale algebra $B/k$ of dimension $m$, consider also the conversion $\Delta_m\to M_B$. For this different pair replace $d$ in (4) by the degree of the splitting field $L$, over any ground field. Indeed the [centroid criterion](Centroid.md) shows that every working catalyst carries $L$ in its centroid. This implies it restricts to $M_L$. To see this, regard the tensor as a trilinear form on the dual spaces of its concise supports. The transposed centroid actions make the form balanced over $L$. Take three vectors giving a nonzero value and restrict to the three $L$-lines they generate. The result has form $(a,b,c)\mapsto\ell(abc)$ with $\ell(1)\ne0$. The pairing $\ell(ab)$ is nondegenerate by division, so this is $M_L$ up to local isomorphism. The field $L/k$ is separable and its own tensor works. This proves the formula and the corresponding unconditional assertion for each $F$.

## 3. An arithmetic bound for arbitrary integral lifts

Here is a different use of the proposed arithmetic geometry. Assume only the planar existence and estimate (1.1) of [OpenAI, Arithmetic tensor geometry, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) in this section. Write $P$ for the supremum of the compatible complex prices there. We use distinct planar sites. If $Y$ is a product of shared indices and an integer tensor $Z$ satisfies $Z\equiv Y\bmod 2$, then

$$
 P(Z)\ge w(Y)
$$

where $w$ is the sum of half-perimeters times log label sizes. Indeed apply (1.1) to $Y^{\otimes j}$ and $Z^{\otimes j}$ with no norm error, no denominators and one bit of congruence. The bounded error $\Delta(S)\log 3$ disappears after division by $j$. Each price is additive on powers, hence so is the supremum on powers of one fixed tensor.

**Integral lifts of catalysts.** Take the original affine construction over $\mathbb F_2$. Let $C$ be any working catalyst, and let $Z$ be **any** integer tensor reducing to $C$. Then

$$
 P(Z)\ge W(x)\log d_{\mathbb F_2}(X),                    \tag{5}
$$

with equality for some choice of $C,Z$. In particular the complex price of every lift can be bounded using a polynomial feasibility question in characteristic two. The minimum is over the lift and the choice of a working catalyst. We do not claim equality for every lift or for each separate complex functional.

**Proof.** Extract $C\to M_E$ with $E=\mathbb F_{2^e}$ and $e\ge d$. Since $E/\mathbb F_2$ is Galois, $E^{\otimes j}\simeq E^{\,e^{j-1}}$ as algebras, by splitting one factor at a time. Thus $C^{\otimes j}\to\Delta_{e^{j-1}}$ by restricting each multiplication block to one. Lift the three matrices of this restriction entrywise to integers. Applied to $Z^{\otimes j}$ they give an integral tensor congruent to that diagonal modulo two. Monotonicity and the preceding estimate imply $jP(Z)\ge (j-1)W(x)\log e$. Let $j$ tend to infinity. For equality take $C=M_{\mathbb F_{2^d}}$ and lift a defining monic irreducible polynomial to a monic integer polynomial of the same degree. Its discriminant is odd by separability of the reduction. Multiplication in the integral power basis gives a lift isomorphic over $\mathbb C$ to $\Delta_d$, as required.

**Independent simultaneous tests.** Place any finite collection of these three-mode tasks on triples of distinct sites of a common plane, allowing overlaps. For each task take a working catalyst $C_i$ and let $Z$ be any integral lift of their grouped product. It need not factor integrally. Apply the preceding finite-field restrictions simultaneously to the reduction of $Z^{\otimes j}$. The target is a product of shared labels, so the same calculation gives

$$
 P(Z)\ \ge\ \sum_i W(x^{(i)})\log d_i.                   \tag{6}
$$

Equality is attainable by the product of the displayed integral lifts. If $Z$ is a sum of $b$ complex restrictions of wire products on the same set of sites $S$, with maximum total weighted wire length $L$, then

$$
 L+\Delta(S)\log b\ \ge\ \sum_i W(x^{(i)})\log d_i .
$$

Indeed take a direct sum in separate blocks at every site and then sum locally, using additivity of each spectral point before taking the logarithm. This statement concerns a product of certificates for the individual tasks. It does not require that an arbitrary catalyst for a jointly grouped conversion split into such a product.

For a unit equilateral triangle and $X=\{z^2+z+1=0\}$ over $\mathbb F_2$, the minimum in (5) is $3/2$. One can take the lift from the same polynomial over the integers. Its price can also be checked immediately by splitting the quadratic over $\mathbb C$. The preprint input is what makes the **lower** bound apply uniformly to arbitrary lifts.
