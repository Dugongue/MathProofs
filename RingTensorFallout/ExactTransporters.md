# Tensor transporters as explicit split group schemes

For pure labelled free tensor networks, and for marked subspaces given by split inclusions with auxiliary basis sorts, the free three-tensor construction can be made exact on transporter schemes modulo a uniform split solvable group. The comparison is a statement about all base algebras, so infinitesimal stabilizers are included.

## Rank-one labels and the transporter formula

Use the three main corners and the projection tags of the rank-tag compiler. In the commutator bimodule $J/J^2$ before adding the label chain, any directed path has length at most two. For $k$ old vertices, add a rank-one chain $p_0\to\cdots\to p_{k+3}$ and a rank-one tag from $p_i$ to old vertex $v_i$ for $i<k$. All products involving these new off-diagonal arrows vanish. Over every residue field the chain is the unique path of length $k+3$: an excursion through an old vertex can have length at most $k+2$. Thus every vertex is fixed in the semisimple quotient. Over a general ring this follows by residue detection of coordinate idempotents, as in the original compiler. This removes the higher-rank marker spaces without worsening the linear side bound.

Let $c$ count the projection arguments, $v$ the total vertices, and let $J$ be the sum of the off-diagonal corners in the constructed algebra. Then for two inputs of the same free format the ordinary tensor transporter is naturally, as a scheme over the coefficient ring,
$$
 \operatorname{Isom}_{\rm tensors}(T,T')
 \simeq \operatorname{Isom}_{\rm networks}(x,x')\times
 \mathbb A^{3\operatorname{rk}J}\times \mathbb G_m^{2v+2k+5+c}.
$$
For an automorphism this is a product of schemes, with a split group structure described below. The count consequence on any finite coefficient ring is multiplication by $|R|^{3\operatorname{rk}J}|R^\times|^{2v+2k+5+c}$.

The span of commutators is $J$, and $J^2$ is the direct sum of the copy-output and projection-output corners, hence free and a direct summand. We have $J^3=0$. For an algebra isomorphism $\phi$, put $f_i=\phi(e_i)$ and $u=\sum_i f_i e_i\in1+J$. Then $f_i u=u e_i$. Conjugating by $u^{-1}$ gives a vertex-preserving isomorphism. This $u$ is unique because an element of $1+J$ commuting with all vertices has no off-diagonal entries.

In a vertex-preserving isomorphism the two scalar-copy units and the underlying network maps fix the actions on the three copies of each sort. Projection arguments contribute one scalar each, their target maps being forced. Tags and chain edges contribute one scalar each. Thus these isomorphisms are the original network transporter times $\mathbb G_m^{2k+5+c}$. Arbitrarily generated relation images using padded free covers can have additional kernels. The stated product describes pure and split-inclusion records.

Finally any multiplication tensor isotopy with $H(xy)=P(x)Q(y)$ is uniquely
$$
 P(x)=a\psi(x),\qquad Q(x)=\psi(x)b,\qquad H(x)=a\psi(x)b
$$
with $a,b$ units of the target algebra and $\psi$ an algebra isomorphism. In fact $a=P(1),b=Q(1)$ are units since the respective left and right multiplications are invertible, and $\psi=a^{-1}H(-)b^{-1}$. Substituting gives multiplicativity and unitality. This argument works in noncommutative algebras. The two unit parameters each give $(1+J)\times\mathbb G_m^v$ as schemes. Together with the conjugator this proves the product and its functoriality. The normalization and its inverse use only ring operations and inversions already valid on the indicated schemes, so the comparison is scheme-theoretic.

## Rational forms and affine-base torsors

Write $H$ for the source stabilizer and $S$ for the tensor stabilizer. There is a split group map
$$
 S\longrightarrow H\times\mathbb G_m^{2v+2k+5+c}.
$$
The kernel is formed by the two unit parameters in $1+J$ and conjugation by $1+J$. The three $1+J^2$ factors form a normal central layer in that kernel, with the kernel modulo the layer a vector group. The full split quotient acts linearly on the successive quotients, by the induced actions on the corners. Twisting by a torsor of the split quotient therefore keeps the two layers additive groups of vector bundles. Their first fppf cohomology over an affine base is trivial. It follows that the split map is a bijection on first fppf cohomology: each quotient torsor has a lift by the section, and all lifts become equivalent by the trivial first cohomology of its twisted kernel. This describes the torus contribution as a product of Picard sets on an affine base. On fields, or on a local or principal ideal coefficient ring, the split torus contributes no classes. Over a general affine base the free-tensor forms are the classes whose associated three mode bundles are trivial.

In particular over every field $K$, the rational isomorphism classes in the geometric orbit of an encoded tensor are exactly $H^1_{\rm fppf}(K,H)$. The same statement for the source network uses the product of its general linear groups. Over a field the ambient linear groups have trivial first cohomology, so all these classes occur with free modes. This gives a bijection of rational orbits inside the specified geometric orbit, including when $H$ is not smooth.

## Finite-ring fibres for padded quotients and relation images

For a fixed quotient map $p:R^n\twoheadrightarrow M$ with kernel $N$, two invertible lifts of the same quotient isomorphism differ by a matrix $I+C$ in $\mathrm{GL}_n(R)$ with each column of $C$ in $N$. This also applies to a padded generator surjection onto a relation image once the image map is fixed. Over a finite local ring with residue field $k$ of order $q$, write $s=\dim_k\operatorname{im}(N\to k^n)$ and $\mathfrak m$ for the maximal ideal. The exact fibre size when nonempty is
$$
 |\mathrm{GL}_s(k)|q^{s(n-s)}|N\cap\mathfrak mR^n|^n.
$$
Modulo $\mathfrak m$ the matrices act identically on the quotient by the image of $N$. In an adapted basis their diagonal blocks are an arbitrary invertible $s$-square matrix and an identity, and the upper-right block is free. Each reduced column of $C$ has $|N\cap\mathfrak mR^n|$ choices of lift. Invertibility is determined by reduction. Products over the local factors give the count over every finite commutative ring. For quotient isomorphisms between two equal-rank surjections, first lift an invertible comparison of the maps modulo $\mathfrak m$, which exists by elementary linear algebra. For each column correct its error through $\mathfrak m R^n \twoheadrightarrow \mathfrak m M'$ for the target module $M'$. This yields an invertible lift. In particular the calculation keeps these additional free-cover fibres separate from the pure-network product.
