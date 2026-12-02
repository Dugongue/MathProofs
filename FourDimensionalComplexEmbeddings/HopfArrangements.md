# Simultaneous integer winding data in a Hopf sphere arrangement

Take m distinct complex lines through the origin of \(\mathbb C^2\), and compactify each by the common point at infinity in \(S^4\). Their union is a two-dimensional polyhedron whose constituent spheres meet at the origin and infinity. Fix orientations given by the complex lines, and denote by \(\alpha_i\) the linking cohomology class dual to the oriented sphere \(i\) in degree one of the complement. A marked torus has an oriented homology basis consisting of two specified circles. Its periods \(r_i\in\mathbb Z^2\) are the two values of \(\alpha_i\) on that basis.

**Theorem.** A tuple of integer rows \(r_1,\ldots,r_m\) is realized by a marked embedded PL torus in the complement of the fixed Hopf arrangement exactly when the differences
\[
r_1-r_m,\ldots,r_{m-1}-r_m
\]
span a space over \(\mathbb Q\) of dimension at most one. Any finite set of such tuples is realized by mutually disjoint tori in the same complement. The implied cup evaluations on each torus are exact. If \(r_i=b+n_i u\) for a common primitive integer row \(u\) and \(n_m=0\), then
\[
 \det(r_i,r_j)=(n_j-n_i)\det(b,u).
\]

For \(m=2\) the condition on differences is automatic. The two periods may therefore be chosen independently at any number of disjoint tori. The fixed two-sphere identity in [LinkGadgets.md](LinkGadgets.md) reads the determinant as a linking number with the cycle joining the two common points. For general m the theorem gives an exact simultaneous compatibility test, including arrays of arbitrary integer magnitudes.

## The complement and the necessary relations

Choose nonzero linear forms \(\ell_i\) with the prescribed lines as kernels. On the complement write \(z=t w\), where \(t=\ell_m(z)\ne0\) and \(w\) lies in the complex affine line \(\ell_m(w)=1\). Each \(\ell_i(w)\) with \(i<m\) has a unique zero \(p_i\) on this affine line, and the zeros are distinct. In these coordinates the complement is
\[
 \mathbb C^\times\times
 \bigl(\mathbb C\setminus\{p_1,\ldots,p_{m-1}\}\bigr).
\]
The phase of \(\ell_i(z)\) measures linking with sphere \(i\). This can be checked on a positively oriented meridian of each sphere, since the meridians form the dual basis under Alexander duality. The class \(\alpha_m\) is pulled back from the first circle coordinate. The difference \(\alpha_i-\alpha_m\) is pulled back from winding about \(p_i\) in the punctured plane. Products of any two of these differences vanish because the punctured plane retracts onto a graph. On a marked torus the evaluation of such a cup product is exactly \(\det(r_i-r_m,r_j-r_m)\), using its oriented homology basis. Thus every pair of differences is dependent.

## Construction realizing all compatible rows

Set \(b=r_m\). If some difference is nonzero, choose a primitive integer generator \(u\) of their common rational line intersected with \(\mathbb Z^2\). Every difference is \(n_i u\) for an integer \(n_i\). If all are zero choose any primitive \(u\) and set all \(n_i=0\).

Write the complement as \(S^1\times Y\), where \(Y=(0,\infty)\times(\mathbb C\setminus\{p_1,\ldots,p_{m-1}\})\). Choose an oriented embedded loop \(L\) in \(Y\) with winding \(n_i\) about every \(p_i\), as measured by the second factor. First represent the desired homology class as a loop, and then perturb it to a PL or smooth embedded loop in the three-manifold \(Y\). For finitely many requested tuples use general position to make the loops disjoint. This works also for all-zero windings, using a small circle in a ball. The oriented normal bundle of each loop in the oriented three-manifold is trivial, so each product torus \(S^1\times L\) has a product neighborhood \(T^2\times D^2\), and these neighborhoods can be taken disjoint.

It remains to put a new embedded marked torus in this neighborhood whose projection to the product core has integer period matrix with rows \(b,u\). In fact any integer two-by-two matrix \(M\) occurs as the projection's homology map. To see this, use Smith normal form and change source and target torus coordinates by their unimodular automorphisms. This reduces to \(\operatorname{diag}(a,c)\) with \(a,c\ge0\). In circle coordinates \(s,t\in\mathbb R/\mathbb Z\), use
\[
  (s,t)\longmapsto
  ((a s,c t),\epsilon(e^{2\pi i s}+\delta e^{2\pi i t})).
\]
If \(a>0\), choose \(\delta>0\) smaller than half the separation between distinct \(a\)-th roots of unity, with an arbitrary small choice if \(a=1\). Points in a common fiber with different \(s\)-coordinates then have different normal coordinates, even if \(c=0\). Points with the same \(s\) and distinct \(t\) are separated by the second exponential. If \(a=0,c>0\), interchange the two coordinates in this argument. For the zero matrix use a small standard torus inside a ball in the interior of the product neighborhood. The displayed embeddings are smooth immersions as well as injective. A tangent vector in the kernel of the core differential lies in at most one coordinate direction when at least one of \(a,c\) is positive, and the normal differential is nonzero in that direction. Compactness makes them embeddings. Approximate inside the disjoint neighborhoods by PL embeddings preserving the homotopy classes of the two marked circles. The winding evaluations are unchanged. The ambient arrangement can be put in compatible PL form by triangulating the transverse arrangement near the two common points and on the remaining smooth portions. [A quantified form of Whitney triangulation](https://doi.org/10.1007/s00454-020-00250-8) · [Alexander duality](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf)

Finally, winding about \(p_i\) on the core torus is \(n_i\) times the class of \(L\). Pullback to the new embedded torus gives \(\alpha_i=b+n_i u\) on its marked basis, as required. Expanding the determinant gives the asserted evaluation formula. Removing a point in the complement of the entire finite arrangement and all the constructed tori gives the corresponding realization in \(\mathbb R^4\).

This is a relative prescription of orientations, markings and integer linking data. The theorem supplies both existence and a finite compatibility test under those prescriptions. An abstract embedding decision instance contains no numerical linking declarations. [The two-sphere anchor and its exact coefficient](LinkGadgets.md)
