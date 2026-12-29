# Indecomposability, height and integer points

We use the triple and coordinate bases of [Projective diagrams](Universality.md). All arguments concern the full tight-plane scheme in the indicated dimension. The integer-point assertion concerns one specified affine chart.

## 1. There is no orthogonal splitting

Use a copy of every $B_j$ as extra coordinates at every source, as in the construction, including projections for unrelated vertices. The two arrows testing each extra coordinate make all these projections zero on the selected source lines. Thus adding these copies imposes no incidence conditions between unrelated points.

On the original half of the normalized representation, a commuting endomorphism acts separately on each vertex, identically on its repeated copies, by the matrix units. It intertwines every individual arrow. The projections to the extra coordinates force the ordinary source space $A_i^0$ into itself. All contractions kill the extra summands, and their joint kernel is exactly the sum of those summands, so these too are preserved as a group.

Write $P,Q$ for the endomorphisms at $A_i^0,B_i$. For every nonzero $v$, all contractions of $P v^{[d]}$ are the corresponding coordinates of $v$ times $Q v^{[d-1]}$. If that last vector is zero, then $P v^{[d]}=0$. Otherwise the contraction lemma forces the two power lines to be the ones for $v$, since the proportionality coefficients recover $[v]$. Thus every degree-$d$ power line is an eigenline of $P$. The Veronese variety is irreducible and spans the ambient space, so containment in the finite union of eigenspaces forces $P$ scalar. Contractions are surjective, giving the same scalar for $Q$.

The projection arrows now prescribe the action on each extra summand as the scalar at its target. Testing the extra coordinates against the source's own sink identifies this scalar with the local scalar. Consequently there is just one scalar on the original half. The adjoint half has the same conclusion by taking adjoints. The separated projections exclude intertwiners between the halves. Hence the joint commutant is exactly $\mathbb C\oplus\mathbb C$.

A simultaneous orthogonal direct sum for the three forms would give an idempotent in this commutant self-adjoint for $H_0$, by taking the projection along the other summand. The adjoint exchanges and conjugates the two scalars. Only zero and the identity qualify. This proves indecomposability, even after passing from real symmetric forms to complex Hermitian forms.

## 2. Exact heights

Use one vertex of the diagram over $\mathbb Q$. Write $a=w_A$, $b=w_B$ for the source and sink multiplicities. Under the scheme isomorphism the selected plane consists of the entire dual source, $a$ copies of the line of $v^{[d]}$ and $b$ copies of the line of $v^{[d-1]}$. The extra coordinates of the source line vanish. In the indicated basis every nonzero Plücker coordinate is, up to sign, a product of one coordinate per line. Every such product occurs. Thus the pulled-back Plücker bundle is $\mathcal O_X(e)$ with

$$
e=da+(d-1)b,\qquad h_{\rm Pl}(W_v)=e\,h(v)
$$

for the absolute logarithmic heights defined with maximum norms. Indeed at each place every product is bounded by the $e$-th power of the largest coordinate norm, attained by taking pure powers of that coordinate. The formula also holds over number field extensions.

Choose the chart taking the zeroth pure power in every copy and all the fixed dual-source coordinates. On this chart the reduced column basis of the plane has entries zero, one or monomials in $v_j/v_0$, and every such ratio occurs by replacing just one factor of a pure power. Thus the plane has integral chart coordinates exactly when all the affine coordinates of the point are integers. This specifies the integral structure without any choice of an integral model for a determinantal scheme at bad primes.

## 3. Undecidability along one rank-two direction

There exist fixed integral symmetric matrices $H_0,H_1,H_2,R$, with $H_0$ invertible and $\operatorname{rank} R=2$, a fixed dimension and one fixed Grassmann chart such that the set of nonnegative integers $t$ for which

$$
(H_0,H_1,H_2+tR)
$$

has an integral tight plane in that chart is computably enumerable complete. Every labelled binary restriction has constant congruence class as $t$ varies. All matrix-substitution determinants are constant in $t$. Every triple is indecomposable with density exponent $1/3$.

Indeed, choose a computably enumerable complete set and apply the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem). Replace each nonnegative witness by a sum of four squares to get an integer polynomial $P(y,z)$ with unrestricted integral witnesses $z$. In coordinates $x_0,y,z$ take a homogeneous degree-$d$ version of $P$ and the single moving equation

$$
(y-tx_0)x_0^{d-1}=0.
$$

Take $d$ at least three and at least the total degree of $P$. The first equation may be multiplied by an extra power of $x_0$ to reach this degree. No condition at infinity is needed. The chart in Section 2 imposes exactly $y=t$ and $P(t,z)=0$ over the integers.

Place the moving equation arrow in one multiplicity slot. Its change in the off-diagonal block of $S$ has the form $t E_{uv}\otimes b_0 F$ up to a fixed nonzero rational scalar, with $b_0$ the chosen mixed coordinate vector and $F$ the pure $x_0^d$ functional. In the corresponding block of $K$ the multiplicity factor becomes

$$
(\delta_v I-K_B)e_u e_v^{\mathsf T}S_A^{-1},
$$

where $\delta_v$ is a source tag. This has rank one by disjointness of tags. The full change in $K$ has rank one, hence the symmetric off-diagonal doubling has rank two. Clear one common denominator on all four matrices. This changes none of the tight planes or comparisons between parameters. In particular no computable function of $t$ bounds the minimum multiplicative Plücker height on all nonempty integral charts in this family. Such a bound would bound every integral affine coordinate by Section 2 and decide the complete set by finite search.

## 4. A square-zero difference with identical binary data

Apply the simultaneous construction to the two abelian varieties $A',A$ in [Ganz, The Grothendieck ring of varieties is not reduced in characteristic zero](https://hexagonmath.org/pdf/2612.01162v1) over $\mathbb Q$. That result supplies the nonzero difference and the three isomorphic products. With the same size, rank and labelled binary data, the two tight schemes $T',T$ satisfy

$$
0\ne [T']-[T],\qquad ([T']-[T])^2=0
\quad\text{in }K_0(\mathrm{Var}_{\mathbb Q}).
$$

Indeed their classes equal the original classes and the three products cancel in the square. More generally every difference of classes of projective varieties over $\mathbb Q$ occurs with these matching data by the same two-object comparison. No statement about survival after inverting the affine line is needed.


## 5. Local equivalence and global sheaves

With the same fixed format, take arbitrary square complex matrices $Z_0,Z_1,Z_2$ of any common order. Then

$$
\det(Z_0\otimes H_0+Z_1\otimes H_1+Z_2\otimes H_2)
$$

is independent of every equation coefficient. Indeed, multiply on the left by $I\otimes H_0^{-1}$. After reordering, the two halves are block triangular in opposite directions and all diagonal blocks are fixed. This also proves equality of all word traces of the two normalized generators. Every real binary restriction containing $H_0$ has density exponent zero. For $(x,y)\ne(0,0)$ the operator $xD+yK$ is diagonalizable because the copy matrices have simple disjoint spectra, repeated by identity factors inside a vertex. Block elimination across disjoint spectra leaves a direct sum of diagonalizable matrices. The same holds on the adjoint half.

There is a global distinction even for the **undoubled** matrices. Over the complex projective plane form

$$
0\longrightarrow \mathcal O(-1)^N
\xrightarrow{zI+xD+yK} \mathcal O^N
\longrightarrow \mathcal F\longrightarrow 0,\qquad N=\dim M.
$$

The determinant is nonzero as a polynomial, giving injectivity. In each fixed format the sheaves are locally isomorphic on the plane by the local equivalences in [Universality](Universality.md), and their restrictions to each individual projective line are isomorphic by the elementary-divisor argument there. Nevertheless every $\mathcal F$ is simple, and nonisomorphic diagrams in this format give nonisomorphic sheaves.

Indeed $H^0(\mathcal O(-1))=H^1(\mathcal O(-1))=0$, so the middle term maps to $\mathcal F$ by the canonical evaluation of global sections. A morphism of these sheaves induces a constant matrix on the middle terms and hence also a constant matrix on their kernels, which are sums of $\mathcal O(-1)$. Comparing the coefficients of $z$ identifies the two matrices. The remaining coefficients say precisely that this common matrix intertwines $D,K$. In the endomorphism case Section 1 gives only scalars. In the isomorphism case the intertwiner is invertible and its inverse adjoint on the second half gives congruence of the triples. This would identify all selected tight schemes and their incidence graphs.

For instance, take all smooth plane cubics in a fixed coordinate plane over $\mathbb C$ using a single degree-three equation. Distinct elliptic $j$-invariants give pairwise nonisomorphic simple sheaves in one fixed format with all these local and line restrictions identical up to isomorphism.

