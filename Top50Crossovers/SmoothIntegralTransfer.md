# Smooth arithmetic character families over the integers

Let \(X\subseteq \mathbb A^r_{\mathbb Z}\times\mathbb A^d_{\mathbb Z}\) be cut out by integer polynomials \(P_j(\mathbf t,\mathbf y)\), where \(\mathbf t\) denotes the parameters. There are two smooth affine families over \(\mathbb A^r_{\mathbb Z}\) with the following properties.

1. The first family has nonempty geometrically integral rational fibres in every characteristic. A closed immersion from \(X\) induces a bijection on integral points in every integral fibre.
2. The second family has nonempty geometrically integral fibres in every characteristic. Every characteristic-zero geometric fibre has only constant invertible regular functions and admits a dominant map to an elliptic curve. In each integral fibre its integral points are canonically the integral points of \(X\) times an explicit fixed power of \(\mathbb Z\).

Both families admit a rational section and a profinite integral section over the entire parameter base. For each family the integral surgery chart identifies it with a closed trace-defined locus of the natural \(\mathrm{SL}_2\) character scheme of one closed orientable hyperbolic rational homology three-sphere. The sections lift to representations, and their finite-ring reductions are surjective onto \(\mathrm{SL}_2(\mathbb Z/m\mathbb Z)\). Consequently a fixed universal Diophantine polynomial gives either conclusion for all computably enumerable languages in a single family. All integer and local solubility claims use the displayed integral models.

## 1. Smooth rational fibres with exact integral witness sets

Put
\[
Q(v)=(2v-1)(3v-1),\qquad J=Q(v)^2\left(v^2+\sum_jP_j(\mathbf t,\mathbf y)^2\right).
\]
Define \(Y\) by the affine equation \((1+J)w=1\). Projection to \((\mathbf t,\mathbf y,v)\) identifies it with the principal open \(D(1+J)\) of relative affine space. The projection from this open to the parameter space is smooth over \(\mathbb Z\). In any geometric fibre, at least one of \(1/2,1/3\) is defined. Substituting it for \(v\) makes \(J=0\), so the open fibre is nonempty. A nonempty open in affine space is geometrically integral and rational.

At integral points \(1+J\) is a positive integer unit, so it is \(1\). The equality \(J=0\) forces \(v=0\) and every \(P_j=0\), since \(Q\) has no integral root. The immersion from \(X\) sets \(v=0,w=1\). Its image is closed, as one may impose the remaining equations \(P_j=0\) together with those two coordinate equations. It preserves exactly the integral witness sets.

The rational section takes \(\mathbf y=0,v=1/2,w=1\). The profinite section takes the same values except that \(v=1/3\) in \(\mathbb Z_2\). Both formulae define sections over the whole base, since the \(Q(v)\) factor vanishes identically.

## 2. Smooth affine fibres with constant units

To obtain different geometry, introduce \(u,z\) and put
\[
G=u^2+J,\qquad f=z^3+z-G^2.
\]
Let \(V=V(f)\), and write \(\xi=(\mathbf y,u,v,z)\) for its \(d+3\) nonparameter coordinates. Define the affine scheme
\[
\widetilde V=V\left(f,\ \sum_{i=1}^{d+3} b_i\frac{\partial f}{\partial \xi_i}-1\right)
\]
using \(d+3\) further variables \(b_i\).

The projection \(\widetilde V\to V\) has image the relative smooth locus \(V^{\mathrm{sm}}\). Indeed \(f\) is monic in \(z\), so \(V\) is finite free over the relative affine space with coordinates \(\mathbf y,u,v\), and \(V\) is flat over the parameter base. The relative hypersurface Jacobian criterion therefore detects smoothness by the witness partial derivatives. On each open where one derivative is invertible, the displayed equation in the \(b_i\) solves for that \(b_i\), giving a trivial affine-space bundle of rank \(d+2\). Thus \(\widetilde V\) is smooth over the parameter base.

In any geometric fibre, write \(k\) for the algebraically closed residue field and \(K=k(\mathbf y,v)\). The polynomial \(z^3+z-(u^2+J)^2\) is irreducible over \(K(u)\). A root in that field would be polynomial in \(u\) because the equation is monic and \(K[u]\) is integrally closed. A nonconstant root would have degree in \(u\) satisfying \(3\deg_u(z)=4\), and a constant root is impossible as the right hand side has degree four. The cubic therefore has no root and is irreducible. Monicity then shows \(V\) is geometrically integral in that fibre. The point \(u=z=0,\ \mathbf y=0\), with \(v=1/2\) or \(v=1/3\) whenever defined, lies in \(V^{\mathrm{sm}}\) because \(f_z=1\). The smooth locus in the fibre is thus a nonempty open, and the locally trivial affine-space bundle over it is integral as well.

For any integral solution, \(z(z^2+1)=G^2\) gives \(z\ge 0\). A positive \(z\) is coprime to \(z^2+1\), so the square product would force \(z^2+1\) to be a square. It lies strictly between \(z^2\) and \((z+1)^2\). Thus \(z=G=0\), which gives \(u=v=0\) and every \(P_j=0\). At such a point \(f_z=1\) and every other witness derivative vanishes. The affine-bundle equation becomes \(b_z=1\), with \(d+2\) free integral coordinates. Conversely all those choices give integral solutions on \(\widetilde V\), proving the claimed product on witnesses.

The rational and profinite sections take the same \(\mathbf y,v\) as before and set \(u=z=0,\ b_z=1,\ b_i=0\) for \(i\ne z\).

### Characteristic-zero units

Fix any geometric parameter of characteristic zero. At a singular point of its fibre \(V\), \(3z^2+1=0\) and \(G^2=z^3+z=2z/3\ne0\). The derivative in \(u\) then forces \(u=0\). There are only finitely many possibilities for \(z\) and \(G\). With these fixed, the remaining equation \(J(\mathbf y,v)=G\) is of degree six in \(v\) with nonzero constant leading coefficient. The singular locus therefore has dimension at most \(d\), whereas \(V\) has dimension \(d+2\). The hypersurface is Cohen–Macaulay, and the codimension estimate makes it regular in codimension one. Serre's criterion makes it normal. Removing its singular locus preserves its regular functions and units.

The fibre \(V\) itself has only constant units. Over an algebraic closure of \(k(\mathbf y,v)\), consider the normalization of the projective curve with function field defined by \(z^3+z=(u^2+J)^2\). It has just one point above \(u=\infty\). Indeed the pole of \(u\) at such a point has positive order \(e\), so the pole order of \(z\) is \(4e/3\). Thus \(3\) divides \(e\), and the degree-three map to the \(u\)-line has room for just one point above infinity. A unit of the affine curve has zero valuation at every point over finite \(u\), since it and its inverse are regular there. Its divisor is then supported at one point, so its divisor of degree zero is zero. It is constant on the projective curve. A unit of the full fibre, viewed on this curve, must therefore be independent of \(u,z\). Uniqueness of the remainder of degree less than three in \(z\) in the monic presentation shows that it and its inverse belong to \(k[\mathbf y,v]\). Hence it belongs to \(k^\times\).

The affine-space bundle \(\widetilde V\to V^{\mathrm{sm}}\) also preserves units. On a trivializing open of the integral base, an invertible polynomial in the bundle coordinates is a unit in the base ring. These local units agree on overlaps, so they descend. This gives only constant units on the fibre of \(\widetilde V\).

Finally the map \((\mathbf y,u,v,z)\mapsto (G,z)\) induces a dominant map to the affine curve \(x^2=z^3+z\), whose smooth projective completion in characteristic zero is elliptic. Dominance follows because \(G\) is nonconstant in \(u\) and the target is an integral curve. Restricting to the open smooth locus and composing with the affine-space bundle preserves dominance. Such a fibre cannot be unirational in characteristic zero. A dominant rational map from projective space to the elliptic curve would restrict to a nonconstant rational map from a suitable projective line, which extends to a morphism and contradicts Riemann–Hurwitz.

## 3. Hyperbolic character loci

The integral surgery chart in the companion proof, *Universal integral solubility in smooth hyperbolic character fibres*, embeds affine space of any fixed dimension as a closed word-trace-defined locus of the natural \(\mathrm{SL}_2\) character scheme of a closed orientable hyperbolic rational homology three-sphere. The inverse image in the representation scheme is a product with \(\mathrm{PGL}_2\). Each affine coordinate is a difference of two fixed traces. The normalized frame includes the elementary matrices
\[
\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
\begin{pmatrix}1&0\\-1&1\end{pmatrix}.
\]
Apply the chart with room for all the displayed variables and impose the respective one or two equations on those trace coordinates. The section points lift using the normalized frame, which generates \(\mathrm{SL}_2(\mathbb Z)\) and every congruence quotient \(\mathrm{SL}_2(\mathbb Z/m\mathbb Z)\). Taking a Davis–Putnam–Robinson–Matiyasevich polynomial for one fixed universal enumeration gives the simultaneous completeness result. [Matiyasevich](https://m.mathnet.ru/php/archive.phtml?jrnid=im&option_lang=eng&paperid=1910&wshow=paper)

The principal-open family upgrades the companion proof to a morphism smooth over the entire integral base and gives geometrically rational fibres. The companion monic cubic retains a finite flat degree-three projection with three auxiliary variables and exact witnesses. The second family here removes the dependence on nonconstant units in characteristic zero and instead uses an affine-space bundle to obtain smoothness over the entire integral base. Its integral witnesses therefore carry the stated free-coordinate factor. These are informal proofs for fixed trace loci. Publication priority and Lean formalization remain unverified.

Poonen established undecidability even when the affine generic fibre has a smooth geometrically integral projective closure, using an integer-positivity construction and resolution over \(\mathbb Q\). The conclusions here concern two different constraints on the same arithmetic model across a parameter family. The maps are smooth over \(\mathbb Z\), with sections over \(\mathbb Q\) and \(\widehat{\mathbb Z}\). [Poonen, Lemmas 4.1–4.2 and Corollary 4.3](https://math.mit.edu/~poonen/papers/automorphism.pdf)
