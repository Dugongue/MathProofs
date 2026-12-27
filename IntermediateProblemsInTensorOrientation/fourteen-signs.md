# A single determinant product on an arbitrary diagram

Work over $k=\mathbb F_3$. A diagram has named based spaces, named linear and bilinear maps, vector pins and named subspaces. Repeated arguments are allowed. Ordinary isomorphisms consist of one invertible map per vertex respecting all these data. Dual vertices with evaluation allow contravariant positions. A scalar output uses a one-dimensional vertex with a pinned basis.

**Theorem.** Given such a diagram pair and any one product of vertex determinant signs, testing for a transporter with prescribed product reduces by one deterministic polynomial-time many-one transformation to special-linear three-tensor isomorphism. The output is the multiplication tensor of a commutative local unital algebra with radical cube zero. On ordinary transporters all three signs agree and their possible common values are exactly the requested products, up to known frame changes.

This extends the marker construction in *A single quartic syzygy suffices* to arbitrary lists of constraints and a simultaneous product. Ordinary tensor system packing alone does not guarantee this control over signs.

## A symmetric product with a distinguished unit

Check formats and ranks of specified subspaces, rejecting obvious mismatches. For convenience turn a vector pin into a linear arrow from a fixed scalar vertex. To avoid any circular need for pins, implement that scalar vertex as a line identified below with the distinguished unit line. A linear arrow can be imposed by its graph in separate input and output copies. Use distinct fresh copies for each bilinear input occurrence. Identify all copies with their originals by diagonal subspaces. Thus the linear conditions are preservation of a list of subspaces of a single direct sum, including each summand itself.

More precisely let $S$ be the sum of all original vertices, fresh copies, and a further line $ke$. For a fixed scalar vertex mark the diagonal with $ke$. On $S$ define a symmetric bilinear product into a separate copy $W=S$ by
$$
e s=s,\qquad x_i y_i=B_i(x_i,y_i)
$$
for the fresh pair belonging to the $i$th bilinear arrow, with output in its original summand. All unspecified products are zero. These rules are consistent even for repeated vertices. The common radical is zero and the span is $W$.

A pair $(F,H)$ preserving this product and the marked subspaces on $S$ has $F e=\lambda e$ and $H=\lambda F$. Thus $G=\lambda^{-1}F$ fixes $e$ and induces exactly a diagram comparison, since $\lambda^2=1$. Conversely every diagram comparison extends with $\lambda=1$. In particular the sign we need is a product on summands of $G$.

## Removing the subspace markings

For each marked subspace $K$ take two indices with quotient map $p_i:S\to S/K$. For every summand, including $ke$, add one index projecting to that summand. Add one more projection per requested determinant occurrence on the original vertices. If the total of all quotient dimensions $d_i$ is odd, add one projection to $ke$. This makes the total even without changing the requested product on $G$. Use the corresponding lists on the target.

Pair the odd-dimensional indices by disjoint edges. Add disjoint dummy indices with zero projections as needed so that there are at least two indices and the number of edges is congruent to $\dim W$ modulo two. For the parity adjustment use a disjoint triangle. Thus vertex degrees are congruent to $d_i$ modulo two. Let $t$ be the resulting index count. Take pads $Y_i$ of distinct even dimensions larger than $\dim W+t+1$, using consecutive available even sizes.

Use the symmetric map $\beta:M\times M\to N$ with
$$
M=S\oplus\bigoplus_i Y_i\oplus\bigoplus_i k x_i\oplus k z .
$$
Keep the product on $S$ with output $W$. For $s\in S$ and $y\in\bigoplus Y_i$ use the additional rules
$$
(s+y)x_i=(p_i(s),y_i),\qquad (s+y)z=y,\qquad x_i x_j=e_{ij}\quad(ij\text{ an edge}).
$$
All displayed outputs occupy separate summands of $N$, one per marker, one for $z$ and one line per edge. Other products vanish. The output is spanned and its dimension is even.

The vectors of multiplication rank at most $\dim W+t+1$ are exactly $S_0=S\oplus\bigoplus Y_i$. A nonzero marker part acts injectively on some pad. Hence $W=S_0S_0$ and the radical $R=\bigoplus Y_i$ of the restricted product are intrinsic. A marker combination modulo $S_0$ with coefficients $c_i,c_z$ kills precisely the sum of pads with $c_i=c_z=0$ on $R$. The maximal proper kernels omit one pad each, distinguishable by dimension. Their corresponding marker lines are the individual $kx_i$ modulo $S_0$, and intersections recover the pads. Multiplication by each such marker on $S_0$ modulo $W$ recovers $\ker p_i$ upon projecting the kernel to $S_0/R$. Therefore every comparison induces the required marked pair $(F,H)$. Every genuine diagram comparison extends by fixing markers and pads and using the induced quotient maps.

Write $a_i,a_z$ for marker line scalars, the last on the remaining quotient, and $P_i$ for the pad maps. Compute determinants in frames adapted to the output filtration starting with $W$, then the individual marker outputs together, then the $z$ output, then the edges. The sign on $N$ is
$$
\det H\ \prod_i\left(a_i^{d_i+\dim Y_i}\det(F_{S/\ker p_i})\det P_i\right)
\ a_z^{\dim R}\prod_i\det P_i\ \prod_i a_i^{\deg i}.
$$
Indeed shifts by $S_0$ disappear in the corresponding quotients and the extra individual marker terms of the $z$ image disappear after their outputs. All marker scalars and pad signs cancel. The two copies per marked subspace cancel using identical quotient frames. The summand projections contribute $\det F$ once, and $\det H=\det G$ since $H=\lambda F=G$. Across **all** projections the scalar $\lambda$ cancels by even total dimension. What remains is exactly the requested product on $G$.

## Passage to three special-linear maps

Add zero-product directions to $M$ until its dimension $m$ is two modulo four. The original product has zero common radical by the marker rank test, the pad products and the unit on $S$. Thus quotienting out the added directions preserves exactly the attainable output maps. Set $Q=\ker(S^2M\to N)$ for the enlarged map. In
$$
A=k\oplus M^*\oplus Q^*
$$
use the dual of inclusion as radical multiplication into $Q^*$, identifying the dual symmetric square with the symmetric square of the dual by symmetrization. All further radical products vanish. The square of the radical equals $Q^*$, so algebra isomorphisms induce precisely the inverse dual maps from comparisons of $Q$, and conversely every such comparison lifts.

The dimension of $Q$ is odd, hence $\dim A$ even. Since $\det(S^2g)=(\det g)^{m+1}$, the algebra determinant is the sign on $N$ up to the basis corrections from the kernel sequence. These are computable by adjoining lifts of the output basis to a kernel basis. Change the target algebra basis by a reflection if needed to encode the desired sign. Finally an isotopy $h(ab)=f(a)g(b)$ of unital commutative associative algebras is a common isomorphism followed by multiplication by units on the inputs and their product on the output. Evaluate at the units to see that $f(1),g(1)$ act invertibly and divide them out. Unit multiplications have determinant one by the radical filtration and even total dimension. Dualization leaves ternary signs unchanged. This proves the theorem.
