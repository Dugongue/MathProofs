# A signed-sum section of secants of embedded projective spaces and products

Work over $\mathbb C$. Fix integers $d\ge3$, $m\ge2$, $L\ge1$ and $n=3Lm$. Consider either the degree $d$ Veronese of $\mathbb P^{n-1}$ or the Segre of $d$ copies of $\mathbb P^{n-1}$. In both cases use the following fixed rational linear projection, dropping only $m-1$ dimensions.

**Theorem.** The projection embeds the variety, even preserving the spans of all schemes of length at most $4L-1$ in the sense of injecting on each span. For either embedding the $n$th secant variety and the closure of spans of schemes of length at most $n$ have the same following section, set-theoretically. On the open set $\prod_i c_i\ne0$ in explicit linear coordinates $(c_1,\ldots,c_m,s)$ it is
$$
             \prod_{\epsilon\in\{-1,1\}^m}
             (s-\textstyle\sum_i\epsilon_i c_i)=0.
$$
Every point on this union, even outside the open set, is an actual sum of at most $n$ points of the affine cone. For all $c_i\ne0$ it requires exactly $n$, even for border cactus rank, and has a lift in the invertible orbit of the diagonal tensor.

Thus for each fixed $d,L$ a single dense rational point suffices for NP-hard recognition of each of these four rank thresholds (ordinary, border, cactus and border cactus) on each family of embeddings. Indeed, set $s=0$ and take the positive integer inputs of PARTITION as the $c_i$. The restricted decision problem is NP-complete by the sign certificate. The embedding depends only on the size, with no instance-specific projection. This is a weak NP-hardness reduction. It concerns incomplete linear systems and yields no hardness assertion about unprojected minimal border rank.

At every exterior point in the displayed linear space every polynomial separating it from any of these loci has degree at least $2^m$. Restriction yields a nonzero polynomial divisible by all the distinct linear factors displayed above. For instance take $c_i=2^{i-1}$ and $s=0$. This also forces at least $2^m$ variable occurrences in arithmetic formulas and at least $2^m$ edges in affine-label algebraic branching programs by degree, including coefficientwise limits. Multiplicative depth with binary multiplication is at least $m$. No superpolynomial unrestricted circuit size bound follows from this degree count.

## Projection

Use $m$ groups of $L$ triples of variables $(y,z,w)$. On each triple define
$$
 P_\pm=(y\pm z)^d+(y\pm w)^d+(y\mp(z+w))^d,
 \qquad E=(P_++P_-)/2,\quad H=(P_+-P_-)/2.
$$
Interpret forms as symmetric tensors by polarization, also inside the full tensor space. Write $E_i,H_i$ for sums over the triples of group $i$. Quotient by
$$
 K=\left\{\sum_i t_i H_i :\ \sum_i t_i=0\right\}.
$$
Use the class of $\sum_i c_i E_i+s H_1$ as input. These are independent linear coordinates, as seen from the pure $y$ and the $y^{d-3}z^2w$ terms. In particular the projection and quotient basis can be implemented by retaining a complement and the sum of the $H_i$ coordinates, chosen by rational elimination in polynomial time for fixed $d,L$.

Each $H$ has first flattening rank at least two since contracting $d-3$ slots against the $y$ direction gives $-3zw(z+w)$, with independent $z,w$ derivatives. Nonzero elements of $K$ consequently have first flattening rank at least $4L$, by additivity on disjoint blocks and the zero sum.
Every vector in the span of a length $r$ scheme has first flattening rank at most $r$. Indeed, trivialize the factor line bundles over the finite scheme and use a linear functional on its coordinate algebra to evaluate the product of the coordinate functions. Such a functional exists by extending a linear functional from the image of restriction. The flattening factors through this algebra of dimension $r$. This argument also applies to the diagonal embedding. Hence the stated spans inject, and separation of points and tangent vectors gives a closed embedding.

## No extraneous limits

Let $b$ be the sum of all $y$ directions. Contract $d-3$ slots with $b$ to get a three-tensor and contract its first slot with $v$ to get a matrix $M_v$. The matrix $B=M_b$ ignores $K$. On our section it has on each triple the block
$$
 c_i\begin{pmatrix}3&0&0\\0&2&1\\0&1&2\end{pmatrix}.
$$
Its determinant is nonzero when all $c_i\ne0$, proving the lower rank assertion there via the same finite-algebra factorization.

For an original tensor in a scheme span of length at most $n$ with $B$ invertible,
$$
             [B^{-1}M_v,B^{-1}M_u]=0
$$
for all $u,v$. In fact the matrices represent pairings on the last two spaces via the finite algebra, weighted by a product of coordinate functions. Invertibility forces length $n$, both maps from these spaces to the algebra to be isomorphisms, and the weight for $B$ to be a unit since its multiplication has full rank. Thus the normalized matrices are simultaneously conjugate to multiplications by weight ratios. This is the commutation argument of [the cubic section calculation](../ObservationGeometry/Cubics.md).

For any lift of our input write its blocks as $c_i E+t_iH$ with $\sum t_i=s$.
On a triple of group $i$ with $c_i\ne0$, take $v,u$ the $z,w$ directions in that triple. The commutator restricted to that block, using its own inverse block, is a matrix polynomial of degree at most two in $t_i/c_i$. It vanishes at both signs by the independent linear forms of $P_\pm$. It is nonzero at zero. Indeed at zero the normalized $z$ and $w$ matrices send $y$ to $z,w$ respectively and send a vector $h$ in the $z,w$ plane to $y$ times its pairing with $z,w$ respectively under the displayed lower block without $c_i$, divided by three. Their commutator sends $z$ to $(z-2w)/3$. Thus the commutator is its value at zero times $1-(t_i/c_i)^2$.

Assume every $c_i\ne0$. Take a sequence of projected scheme-span points approaching the input and lift each to the corresponding original scheme span. Such sequences suffice for the closure, by constructibility over $\mathbb C$ (use the finite length Hilbert schemes and stratify the restriction maps by rank). Choose a fixed linear splitting of the projection. The lifts equal a convergent part tending to $\sum_i c_i E_i+sH_1$ plus kernel corrections $\sum_i h_i H_i$ with $\sum_i h_i=0$, by absorbing a fixed kernel shift. Throughout the sequence the $B$ matrices converge to the displayed invertible matrix. If the corrections were unbounded, divide the commutator equations by $(\max_i |h_i|)^2$ along a subsequence tending to infinity with the normalized coefficients converging. In each group only the quadratic coefficient survives, times the square of its normalized limiting coefficient. The calculation above shows that all those coefficients must vanish, impossible since some has modulus one. Hence a subsequence of lifts converges and the commutators force $t_i=\pm c_i$ in the limit.

Conversely, given any signs with $\sum_i\epsilon_i c_i=s$, use those $P_{\epsilon_i}$ scaled by $c_i$ in every triple of group $i$. This gives a lift by at most $n$ powers with independent underlying linear forms. When every scale is nonzero one absorbs each scale by taking a $d$th root, giving the asserted orbit. No converse to this construction is required on the excluded coordinate hyperplanes.

For comparison, [Bläser, Ikenmeyer, Jindal and Lysikov](https://goravjindal.github.io/assets/pdf/2018/bijvstoc18.pdf) study generalized matrix completion and its border version. The issue here is keeping a fixed embedding of the source variety and excluding escaping lifts in the projected scheme-span closure. The use of PARTITION follows the classical problem SP12 in Garey and Johnson, *Computers and Intractability* (1979).

## Polynomially bounded inputs

One may also obtain strong NP-hardness with the same span guarantee and the same number of dropped dimensions, up to a change of the size parameter. Replace the single sum by a fixed full row rank matrix $A$ on the hidden coefficients. Require every column nonzero. Then $\ker A$ still has minimum support at least two and precisely the same proof gives the criterion
$$
              s=A(\epsilon_i c_i)_i
$$
on the open set. The input uses any linear right inverse applied to $s$ in place of the old $sH_1$ coefficient vector.

For $v\ge6$ divisible by three take all $M=\binom v3$ triples and two groups per triple. Use $c_i=1$ throughout. Observe the sum of the pair on each triple and, for each vertex, the sum of the first members of pairs incident with it. Prescribe pair sum zero for allowed triples and two otherwise. Prescribe each vertex sum $\binom{v-1}2-2$. Thus the negative first signs select exactly an exact cover by allowed triples, and conversely a cover gives the required signs. This is X3C, problem SP2 of Garey and Johnson. The incidence matrix $D$ of vertices against triples has full row rank since $DD^\top$ has constant positive diagonal and constant strictly smaller positive off-diagonal. The second members give independent controls of the pair sums, so $A$ has full row rank. A right inverse uses $D^\top(DD^\top)^{-1}$ for the first members and subtraction for the second. Inverting a scalar matrix plus a multiple of the all-ones matrix uses only polynomially bounded numerators and a common polynomially bounded denominator. Thus the quotient data have polynomially bounded integer coordinates after common scaling, using the observed rows together with a fixed complement to the $H_i$. Here the number of dropped dimensions is $M-v$.
