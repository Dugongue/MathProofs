# Exact operator-norm hardness for robust rank loss

Fix integers \(k\ge1\) and even \(d\ge2\), and set \(N=k+d\). There is a computable family of rational piecewise-linear fields \(F:X\to\mathbb R^{N\times k}\) on finite simplicial complexes of dimension \(2d\) for which the escape distance
\[
 \rho(F)=\inf\{\|G-F\|_\infty:\ G:X\to\mathbb R^{N\times k}
     \text{ continuous and of column rank }k\text{ everywhere}\}
\]
is either \(0\) or \(1\), and deciding which is undecidable. The norm is the supremum of the Euclidean operator norm. In the case \(\rho(F)=1\), every perturbation of norm at most \(1\) has a rank-deficient value, including at equality. The same statements hold when perturbations are required to be rational piecewise linear on arbitrary subdivisions. The result uses a fixed finite palette of vertex matrices for each \(k,d\).

## Boundary extension and the closed inequality

Let \(A\subseteq X\) be a full subcomplex, so that the vertices in \(A\) of any simplex span a face in \(A\). A barycentric subdivision makes any subcomplex full. Start with a rational PL matrix field \(H:A\to\mathbb R^{N\times k}\) of column rank \(k\) everywhere. Set \(F\) equal to \(H\) at vertices of \(A\) and zero at all other vertices, then interpolate affinely. If \(\alpha(x)\) is the total barycentric weight on the vertices in \(A\) and \(\alpha(x)>0\), define \(a(x)\in A\) by normalizing these weights. Thus \(F(x)=\alpha(x)H(a(x))\), with \(F=0\) where \(\alpha=0\).

For a full-column-rank matrix \(M\), its polar frame \(Q(M)=M(M^\mathsf TM)^{-1/2}\) belongs to \(V_k(\mathbb R^N)\). The polar frame varies continuously, and the straight path from \(Q(M)\) to \(M\) stays full rank by the positive-definite polar factor. [Higham and Schreiber, Fast Polar Decomposition of an Arbitrary Matrix](https://doi.org/10.1137/0911038).

Suppose \(\sigma_{\min}(H(a))\ge r>0\) for every \(a\in A\). A full-rank \(G\) with \(\|G-F\|_\infty\le r\) would yield a homotopy of frames on \(A\) between \(Q(H)\) and \(Q(G)|_A\). For \(0\le s<1\) and every unit vector \(v\), the matrix \(H+s(G-H)\) has
\[
 \|(H+s(G-H))v\|\ge r-sr>0 .
\]
At \(s=1\) it is \(G|_A\), which is full rank by hypothesis. Apply polar normalization on this entire path. The homotopy extension property for a simplicial pair changes \(Q(G)\) into an exact extension of \(Q(H)\). This argument directly includes \(\|G-F\|_\infty=r\).

Conversely, if \(Q(H)\) extends, the homotopy extension property and the polar path give a full-rank continuous extension \(K:X\to\mathbb R^{N\times k}\) of \(H\). For \(0<t<1\), let \(R_t:X\to X\) rescale the total \(A\)-weight from \(\alpha\) to \(\beta=\min(\alpha/t,1)\), preserving the relative weights in \(A\) and outside \(A\). At \(\alpha=0,1\) set \(R_t(x)=x\). These formulas agree on shared faces. They are continuous at \(\alpha=0\) because the rescaled \(A\)-mass vanishes there, and at \(\alpha=1\) because the outside mass vanishes. For \(\alpha\ge t\), \(R_t(x)=a(x)\). Now put
\[
 G_t(x)=\max(\alpha(x),t)K(R_t(x)).
\]
This is continuous and full rank. It equals \(F\) when \(\alpha\ge t\) and satisfies
\[
 \|G_t-F\|_\infty\le t(\|K\|_\infty+\|H\|_\infty).
\]
Thus there are escapes at every positive distance allowance. Each can be replaced by a rational PL escape on a subdivision with a prescribed strictly larger allowance. To do so, choose a sufficiently fine subdivision, approximate the continuous values at its vertices by rational matrices, and interpolate. Uniform continuity gives uniform approximation. The positive minimum singular value of a full-rank field on compact \(X\) preserves rank under a sufficiently small error.

## An exact upper bound from a cubical sphere

Use the fixed rational polyhedral sphere \(S_{\square}=\partial[-1,1]^{d+1}\). Identify its ambient coordinates with \(\operatorname{span}(e_k,\ldots,e_N)\). For a rational PL map \(u:A\to S_{\square}\), take
\[
 H(a)=[\,e_1,\ldots,e_{k-1},u(a)\,].
\]
On \(A\), \(\sigma_{\min}(H)\ge1\), since \(\|u(a)\|_\infty=1\) implies \(\|u(a)\|_2\ge1\). For \(k\ge2\) the least singular value on \(A\) is exactly \(1\). The polar frame is the fixed \((k-1)\)-frame completed by \(u(a)/\|u(a)\|_2\).

For any rational \(\epsilon>0\), increase the \(j\)-th column of \(F\) by \(\epsilon e_j\) for \(1\le j<k\), and its last column by \((1+\epsilon)e_k\). The first \(k-1\) columns become \((\alpha+\epsilon)e_j\). The \(e_k\)-coordinate of the last column is at least \(1+\epsilon-\alpha>0\), so the result is everywhere full rank. The added columns are mutually orthogonal, and the norm of their matrix is \(1+\epsilon\). This is a rational PL escape on the input triangulation, independent of the extension answer. Consequently \(\rho(F)=0\) if the polar boundary frame extends and \(\rho(F)=1\) otherwise. In the latter case there is no full-rank escape at the infimum. If k is one, a hard negative extension instance has at least one nonzero right-hand side b_q. Its equation-sphere map is non-nullhomotopic and hence surjects onto the target sphere, since the complement of a point is contractible. Its minimum boundary norm is therefore also exactly one.

Triangulate \(S_{\square}\) once with rational vertices. A simplicial \(u\) then gives a fixed palette for \(H\). If further subdividing \(A\) while making it full, the new vertex values are barycentric averages of at most \(2d+1\) old values. This preserves the finiteness of the palette for fixed \(k,d\).

## Why these fixed Stiefel extension instances are undecidable

Let \(Y=V_k(\mathbb R^{k+d})\). Forgetting the last vector is a sphere bundle whose fiber inclusion is \(i:S^d\to Y\). Iterating this bundle gives \((d-1)\)-connectedness of \(Y\) and \(d\)-connectedness of the base \(V_{k-1}(\mathbb R^{k+d})\), where the base for \(k=1\) is a point. The homotopy exact sequence therefore makes \(\pi_d(i):\mathbb Z\to\pi_d(Y)\) surjective.

The oriented rank-\(d\) complement bundle \(E\) on \(Y\) is stably trivial, since the ordered frame gives a trivial oriented complementary rank-\(k\) subbundle of the trivial bundle. On the fiber \(S^d\) the bundle \(E\) is its tangent bundle. The Euler class of this restriction evaluates to \(2\), since \(d\) is even. Hence \(i\) has infinite order and \(\pi_d(Y)=\mathbb Z\langle i\rangle\). In rational cohomology put \(c=e(E)/2\); then \(i^*c\) generates \(H^d(S^d;\mathbb Q)\) and \(c^2=0\), since \(e(E)^2=p_{d/2}(E)=0\). [Milnor and Stasheff, Characteristic Classes, Pontryagin and Euler classes](https://www.cjhb.site/Files.php/Books/Topology/John%20W.Milnor/Characteristic%20Classes%20by%20Stasheff%20and%20Milnor.pdf).

The Whitehead square \([i,i]\) has infinite order. If \(m[i,i]=0\) for a positive integer \(m\), the map \(mi\vee i\) on \(S^d\vee S^d\) extends over \(S^d\times S^d\), whose top cell attaches via the universal Whitehead product. The pullback of \(c\) is \(ma+b\), with \(a,b\) the degree-\(d\) classes of the factors. Its square \(2mab\) is nonzero, contrary to \(c^2=0\). In particular this simply connected Stiefel target is not a rational H-space.

Now use the quadratic integer systems \(\sum_{j<\ell} a_{j\ell}^{(q)}x_jx_\ell=b_q\) of Čadek, Krčál, Matoušek, Vokřínek and Wagner. Their construction takes a wedge \(W\) of variable \(d\)-spheres with inclusions \(\nu_j\), and a wedge \(A\) of equation \((2d-1)\)-spheres. On equation sphere \(q\), the map \(g:A\to W\) represents \(\sum_{j<\ell}a_{j\ell}^{(q)}[\nu_j,\nu_\ell]\). The map \(u:A\to S_{\square}\) represents \(b_q[\iota,\iota]\), where \(\iota\) is the degree-one sphere map. Use the mapping cylinder of \(g\) as \(X\), with \(A\) the upper rim. The source construction is effective for simplicial pairs and simplicial sphere maps, with \(\dim X=2d\). Composing into the fixed cubical sphere can be done with a fixed simplicial degree-one map after subdivision. A fixed such map exists by simplicial approximation and can be found by testing degrees of simplicial maps. Replacing maps by homotopic representatives preserves extendability by the homotopy extension property. [Čadek et al., Lemma 2.1 and Sections 5.1, 6](https://arxiv.org/abs/1302.2370).

An extension to \(Y\) exists exactly when a map \(h:W\to Y\) makes \(h\circ g\) homotopic to \(i\circ u\), by the cylinder construction. The restrictions of \(h\) to the \(d\)-spheres are \(x_j i\) for arbitrary integers \(x_j\). By bilinearity and naturality of the Whitehead product, the equation-sphere condition is
\[
 \left(\sum_{j<\ell}a_{j\ell}^{(q)}x_jx_\ell-b_q\right)[i,i]=0 .
\]
Since the square has infinite order, these conditions are exactly the given quadratic equations. Unbased maps give the same test because the target is simply connected. This establishes undecidability for the fixed target even though the boundary map takes values in the single sphere fiber. Manin proved that the appropriate bilinear arithmetic problem reduces to fixed-target extension for every simply connected finite non-rational-H target. He established undecidability for specific targets in that paper. The fiber constraint is used here to obtain the cubical matrix normal form and exact escape distance. [Manin, Theorem 8.1 and Section 1.1](https://arxiv.org/abs/2007.10632).

## Consequences and relation to robust zeros

For any fixed rational \(r\) with \(0<r\le1\), deciding robust rank loss against perturbations of norm at most \(r\) is undecidable. An additive approximation of \(\rho(F)\) with guaranteed error below \(1/2\) would also decide the source problem. At every fixed radius \(r>1\), all fields in this family admit a full-rank escape. The already known rank-one robust-root problem follows the same extension principle. The contribution here is the fixed higher-rank target, the matrix operator norm, the exact escape distance and its closed endpoint. [Franek and Krčál, Robust Satisfiability of Systems of Equations](https://arxiv.org/abs/1402.0858).

For arbitrary rational PL fields and rational \(r>0\), the existence of an escape within closed radius \(r\) can be semidecided. If such a full-rank \(G\) exists, move it slightly towards \(F\). The uniform full-rank margin guarantees that it remains full rank, while its distance to \(F\) becomes strictly below \(r\). Rational PL approximation then gives a witness on a barycentric subdivision. Enumerate subdivisions and rational vertex assignments. On each simplex, failure of full rank is a semialgebraic existential condition in barycentric coordinates and a unit kernel vector, so the exact theory of real closed fields decides it. The norm constraint can be checked at vertices by convexity of the operator norm. The Davis–Putnam–Robinson–Matiyasevich theorem supplies recursively enumerable hardness under computable many-one reductions for Diophantine solvability. Together with the semidecision algorithm, the reduction above makes escape recursively enumerable complete and robust rank loss co-recursively enumerable complete at each fixed rational radius in (0,1]. [Matiyasevich, Diophantine Representation of Enumerable Predicates](https://doi.org/10.1070/IM1971v005n01ABEH001004).

If perturbations must be affine on the input triangulation itself, their real vertex matrices are finitely many existential variables. The same semialgebraic criteria then decide this fixed-mesh problem. At positive radius, shrinking towards the rational input followed by rational approximation also makes the real and rational versions equivalent on that fixed mesh.

## Hermitian variant audit

For \(3\times3\) Hermitian matrices use the simple top eigenspace as target \(\mathbb{CP}^2\), represented by rank-one orthogonal projectors. The matrix \(P-I/2\) has top gap \(1\) and norm \(1/2\). A Hermitian PL approximation with rational real and imaginary entries \(h\) within \(1/16\) has \(\|h\|_\infty\le9/16\) and top gap at least \(7/8\). Its top-projector map is homotopic to \(P\) by the straight interpolation, whose gap is still at least \(7/8\). Finite rational vertex interpolation on a sufficiently fine fixed triangulation of the projector target supplies this approximation for simplicial source maps. On a full \(A\), define \(F=\alpha h(a)\) by the same vertex formula.

If the boundary extends, the homotopy extension property gives an extension \(E\) of the top-projector map of \(h\) itself. Set \(G=F+\delta E(R_t(x))\) with \(0<2t\|h\|_\infty<\delta\). For \(\alpha\ge t\), the added projector is aligned with the simple top eigenspace of \(h(a)\), so the top gap is at least \(\alpha(7/8)+\delta\). For \(\alpha<t\), Weyl's inequality gives gap at least \(\delta-2t\|h\|_\infty>0\). This allows arbitrarily small gapped escapes, including rational PL approximations. Conversely, if \(\|G-F\|_\infty\le7/16\) and \(G\) is everywhere top-gapped, the boundary straight interpolation for \(0\le s<1\) has gap at least \((7/8)(1-s)>0\), and \(s=1\) is gapped by hypothesis. Top projectors and homotopy extension then recover an exact boundary extension.

The rational minimal model of \(\mathbb{CP}^2\) has generators \(x\) of degree \(2\) and \(y\) of degree \(5\) with \(dy=x^3\); the first non-rational-H stage is \(5\). Manin's proof of Theorem 8.1 constructs a pair of dimension at most \(6\) here, alongside its stated cohomological dimension bound. This gives Hermitian decision hardness at closed radius \(7/16\) on that dimension bound. The same construction for rank-one projectors in Hermitian matrices of size m+1 applies to complex projective m-space for each fixed m≥1, using its first non-rational-H stage 2m+1 and source dimension at most 2m+2. The rank-loss argument above has the additional exact alternative \(\rho(F)\in\{0,1\}\). [Manin, Theorem 8.1, proof and Section 1.1](https://arxiv.org/abs/2007.10632).

An exact finite control of the cubical escape used 6,120 rational matrix instances over ranks one through six, three even codimensions and 17 barycentric weight levels. It checked 92,820 entries of the perturbation Gram matrices, full-rank triangular minors and 360 boundary least-singular-value bounds in 69 ms. These checks exercise the linear algebra identities. This is a written mathematical argument without a Lean kernel check.
