# Conditional equidistribution after observing other CM points

**Scope.** We prove a case of [ProofAtlas v36 status 12, rank 160](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) for products of compact Shimura curves with pairwise distinct CM fields, and a uniform version for a growing number of fields. The estimates use temperedness and uniform central Lindelöf bounds over $\mathbb Q$ through degree four as external inputs. The isolation of independent class group actions and the projection estimates are unconditional. The argument permits common ramified primes, arbitrary dependence between the quadratic characters and unequal rates of growth. It does not treat all Shimura varieties.

## Statement

Fix a compact Shimura curve $Y$ over $\mathbb Q$ from an indefinite rational quaternion division algebra $B$ at maximal order level. Write $m$ for normalized hyperbolic area. Choose a CM point $x$ of maximal imaginary quadratic order, of fundamental discriminant $-D$, with field $K_1$. Let $y$ be a finite tuple of other CM points on maximal-level quaternionic Shimura curves over $\mathbb Q$, with no field equal to $K_1$. The other fields may repeat and the other orders need not be maximal. Let $r$ be the total number of distinct fields including $K_1$. Give the Galois orbit of $(x,y)$ over $\mathbb Q$ its uniform probability and write $(X,Y')$ for a random conjugate. Let $\omega(D)$ count distinct prime divisors and set
$$
J=(2r)^{\omega(D)} .
$$

**Theorem.** Assume that unitary cuspidal representations over $\mathbb Q$ of degrees at most four are tempered and that their standard central values are $O_\varepsilon(C^\varepsilon)$ in the analytic conductor $C$. For each fixed finite linear combination $f$ of simultaneous Hecke and Laplace eigenfunctions on $Y$, with $m(f)=0$,
$$
\big\|\mathbb E[f(X)\mid Y']\big\|_p
\ll_{Y,f,\varepsilon} J^{1-1/p}D^{-1/4+\varepsilon},
\qquad 2\le p\le\infty. \tag{1}
$$
The constant is independent of the number, sizes and conductors of the auxiliary orbits. In particular for every fixed $\delta>0$ we have the following as $D\to\infty$.

* If $r\le(\log D)^{1/2-\delta}$ then for each fixed continuous $f$ the expectation of $(f(X)-m(f))b(Y')$ tends to zero uniformly over **all** functions $|b|\le1$.
* If $r\le(\log D)^{1/4-\delta}$ then $\mathbb E[f(X)\mid Y'=y']\to m(f)$ uniformly in every attained value $y'$.

For a fixed product of such compact Shimura curves, take CM points of maximal orders whose fields are pairwise distinct at each step and whose individual discriminants all tend to infinity. Their joint orbit measures tend to the product volume. In particular this applies to generic sequences of this form, since bounded fundamental discriminant on a fixed curve gives only finitely many CM points and a fixed CM coordinate defines a proper special subvariety.

## 1. An integral isolation lemma

For the $r$ distinct imaginary quadratic fields $K_i$, take a ring class field $L_i$ for each, choosing the Hilbert class field for $K_1$ and a conductor divisible by all the corresponding conductors in $y$ for the others. Write $A_i=\operatorname{Gal}(L_i/K_i)$ additively. These extensions are Galois over $\mathbb Q$, with conjugation on $A_i$ given by the quadratic sign of $K_i$ since conjugation inverts ideal classes. Put $K=K_1\cdots K_r$, $L=L_1\cdots L_r$, and $U=\operatorname{Gal}(K/\mathbb Q)$. Then
$$
W=\operatorname{Gal}(L/K)\hookrightarrow\prod_i A_i
$$
is stable under the diagonal action of $U$ through the distinct signs $\kappa_i$. This follows by lifting an element of $U$ to $L$. The choice of lift has no effect since $W$ is abelian. The projection of $W$ onto $A_1$ contains $2A_1$. Indeed every element of $A_1$ lifts to an automorphism of $L$ over $K_1$, and its square acts trivially on $K$ since $U$ has exponent two.

Put $k=\lfloor\log_2 r\rfloor$. There exist $g_1,\ldots,g_k$ in $\ker\kappa_1$ for which no other $\kappa_i$ is trivial on all these elements. Each other sign is nontrivial on that kernel. When $s>0$ rivals survive, averaging the number of survivors after one more choice over the whole kernel gives $s/2$. The identity leaves $s$, so some choice leaves $s'<s/2$, hence $s'+1\le\lfloor(s+1)/2\rfloor$. Starting from $s+1=r$, after at most $k$ choices no rivals remain. Pad with identities if needed. The empty list works for $r=1$. On $W$ apply successively the endomorphisms $1+g_j$. The first coordinate is multiplied by $2^k$ and all others are killed. We have proved
$$
(2^{k+1} A_1)\times 0\times\cdots\times0\subset W. \tag{2}
$$

The calculation is a denominator-sensitive form of the character projection in [IsotypicProjection, comp_proj and proj_idem](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/RepresentationTheory/SumsOfLinearCharacters/IsotypicProjection.lean). Multiplication by an integer is retained because division by two would discard precisely the torsion relevant here. Compare Kühne, [Intersections of Class Fields, Corollary 1](https://arxiv.org/abs/1709.00998), for the general class-field setting.

For abstract sign actions the projector loss $2^k$ from a given first projection is sharp when $r=2^k$. Take $U=\{\pm1\}\times(\mathbb F_2)^k$ and all $r$ signs $(s,x)\mapsto s(-1)^{a\cdot x}$ with $a\in(\mathbb F_2)^k$. In $(\mathbb Z/2^{k+1})^r$ let $W$ be generated by the sign translates of the all-ones vector. It projects onto every coordinate, but the sum of entries of each generator is divisible by $r$, by character orthogonality. Thus a vector supported on one axis must have entry divisible by $r$, and the sum over $x$ gives $r$ on the trivial-$a$ axis alone. This sharpness example concerns stable subgroups, without a claim of realization by class fields.

Let $H=2^{k+1}A_1$. Then
$$
I=[A_1:H]\le 2^{(k+1)\omega(D)}\le J.
$$
Indeed $|A_1/2A_1|=|A_1[2]|\le2^{\omega(D)}$. To see the latter bound, a class of order dividing two has an ideal representative $\mathfrak a$ with $\bar{\mathfrak a}=(u)\mathfrak a$. The norm of $u$ is one. Write $u=b/\bar b$ by Hilbert 90, or take $b=1+u$ unless $u=-1$, in which case take a nonzero purely imaginary element. Then $b\mathfrak a$ is fixed by conjugation. Removing rational principal factors leaves only ramified primes, each needed at most once since its square is principal. Each quotient $2^j A_1/2^{j+1} A_1$ is an image of $A_1/2A_1$, proving the estimate.

## 2. The single packet estimate

By the main theorem of complex multiplication for Shimura curves, over $K_1$ the conjugates of $x$ form a packet parametrized by the ideal class group $A_1$, acting by reciprocity through $L_1$. Over $\mathbb Q$ there are at most two such packets. The analogous actions on $y$ factor through the other $L_i$ over their respective fields. See Blomer–Brumley–Khayutin, [The mixing conjecture under GRH, §3, Remark 3.1 and Proposition 7.3](https://arxiv.org/abs/2212.06280). The stabilizer at finite places in the torus is the image of the units of the defining order, yielding the indicated class group quotient.

On each first-coordinate packet put $F(a)=f(a\cdot x_0)$ for a base point $x_0$. With probability normalization its Fourier coefficients satisfy
$$
|\widehat F(\chi)|\ll_{Y,f,\varepsilon}D^{-1/4+\varepsilon}
\qquad(\chi\in\widehat A_1), \tag{3}
$$
including the trivial character. By linearity take one nonconstant Hecke and Laplace eigenfunction and let $\pi$ be its Jacquet–Langlands transfer to $\mathrm{GL}_2/\mathbb Q$. The maximal level fixed space at the finite places is a spherical line at split primes and an order-unit fixed line at division primes. The connected curve has only constants from the one-dimensional spectrum. The toric period formula [Blomer–Brumley–Khayutin, (6.5) and the paragraph following it](https://arxiv.org/pdf/2212.06280#page=23) gives
$$
|\widehat F(\chi)|^2\ll_{Y,f}
D^{-1/2} L(1,\chi_{K_1})^{-2}
|L(1/2,\pi\times\theta_\chi)|,
$$
or zero when the local period is obstructed. Here $\theta_\chi$ denotes induction of the unramified class character and $\chi_{K_1}$ the quadratic field character. The finitely many inverse local corrections at primes dividing the discriminant of $B$ are bounded since the reciprocal polynomials have bounded degree and bounded roots in the tempered normalization. The archimedean factor and adjoint denominator are fixed. Siegel's bound gives $L(1,\chi_{K_1})^{-1}\ll_\varepsilon D^\varepsilon$, with possible ineffectivity.

To apply the input with fixed ground field use [D. Ramakrishnan, Modularity of the Rankin–Selberg L-series, Theorem M](https://arxiv.org/abs/math/0007203) for the degree-four isobaric transfer. When $\theta_\chi$ is reducible use the two character twists separately. Its conductor is $D$ by the conductor-discriminant formula for induction, and its infinite type is fixed. The finite conductor of the product is $O_\pi(D^2)$ by [An Upper Bound on Conductors for Pairs](https://www.sciencedirect.com/science/article/pii/S0022314X97921429). The archimedean factors are fixed. The isobaric constituents are unitary in this normalization. Indeed the unramified product roots have modulus one, and after writing any constituent as a real norm twist of a unitary cusp representation, temperedness of the latter forces the real twist to vanish. The finite conductors multiply and the archimedean parameters together are bounded by the fixed product gamma factors. For the last observation, the shifts in a product of real gamma factors can be recovered with multiplicities by subtracting the pole count at $s+2$ from that at $s$. Thus the asserted central bound, applied to at most four unitary constituents, gives $L(1/2,\pi\times\theta_\chi)\ll_{\pi,\varepsilon}D^\varepsilon$. This proves (3).

The inputs are the conclusions of [Local operator bounds](../LocalOperatorBounds/LocalOperators.md) and [the weighted disc criterion](../WeightedDiscCriterion/Subconvexity.md) specialized to degrees at most four over $\mathbb Q$. Those implications use specified assertions of [the GLn release](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Main.lean#L111-L136). We do not independently establish the deep inputs. The remaining argument works with any bound replacing the right side of (3).

## 3. Conditioning without counting the auxiliary orbit

By (2), for each $h\in H$ there is an automorphism acting by $h$ on the first packet and trivially on every other ring class field. These automorphisms preserve the uniform orbit law and fix $Y'$. Hence before conditioning one may replace $f(X)$ by its subgroup average. On an individual packet, using reciprocity or its inverse gives the same projection
$$
P_HF(a)=|H|^{-1}\sum_{h\in H}F(a+h).
$$
The first marginal is a mixture of uniform packet laws by invariance under the subgroup fixing $K_1$. No assertion about the conditional law being uniform on an entire packet is necessary.

The projection retains exactly the $I$ characters trivial on $H$. This follows by translating the sum of the values of a nontrivial character by an element on which it differs from one. With $M$ the bound in (3), Parseval gives $\|P_HF\|_2\le\sqrt I M$, while summing absolute values gives $\|P_HF\|_\infty\le I M$. These estimates hold on each packet with the same constants. Interpolation gives $\|P_HF\|_p\le I^{1-1/p}M$ and conditional expectation is a contraction, proving (1).

The elementary bound $\omega(D)\le(1+o(1))\log D/\log\log D$ follows from $D\ge\omega(D)!$. Hence $r\le(\log D)^c$ gives $J\le D^{c+o(1)}$ for fixed $c\ge0$. Use $p=2$ and Cauchy–Schwarz for bounded tests of the other coordinates, and $p=\infty$ for every fibre. Finite Hecke–Laplace sums are uniformly dense in continuous functions on the compact curve by smoothing and spectral expansion, diagonalizing the Hecke operators on each Laplace eigenspace. Subtracting the mean and uniformly approximating proves both assertions.

Finally, for a fixed number of coordinates with distinct fields, replace one continuous factor at a time in a product test by its mean. The bounded-test estimate makes each error tend to zero. Density of sums of products proves convergence to product volume. The same telescoping proof applies to a growing number of factors with tests bounded by one from a fixed finite collection of spectral sums on a fixed finite collection of curves, if the fields are distinct and $r\le(\log D_{\min})^{1/2-\delta}$, where $D_{\min}$ is the least absolute discriminant tending to infinity. Each error is then $O(D_{\min}^{-\delta/4})$ by taking $\varepsilon$ small enough in (1), so their sum tends to zero.

