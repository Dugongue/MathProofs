# Rational Diophantine systems reduce to a connector-relaxed embedding problem

An input consists of a finite simplicial two-complex \(K\), a core subcomplex \(K_0\), an anchor \(A_0\subset K_0\), and finitely many surfaces \(W_i\) attached by their boundary circles to \(K_0\). The union of these parts is \(K\). Ask for a PL map \(f:K\to\mathbb R^4\) with the following properties.

- Its restriction to \(K_0\) is an embedding.
- Its restriction to each \(W_i\) is an embedding and has image disjoint from \(f(A_0)\).

Different connectors can meet one another and can meet the core away from their prescribed attaching circles, provided that they avoid the anchor. The core in the reduction below consists of the anchored sphere pair, the modified cap, four pin annuli, free circles, and detached marked tori.

**Theorem.** There is a computable many-one reduction from rational polynomial solvability to this problem. In particular it is recursively enumerable complete using the Diophantine definition of \(\mathbb Z\) over \(\mathbb Q\) of Bhargava and Burungale. The reduction uses orientable genus-one connectors with at most three boundary circles each. [Bhargava and Burungale, Theorem A](https://arxiv.org/abs/2611.16130v2)

## Periods and pins

Use the [modified cap](Alternative.md) on the [designated-link anchor](LinkGadgets.md). Call the two linking periods of an oriented loop its vector \((A,B)\). In every core embedding the corresponding local link \(\lambda\) is odd. The linking-cup identity still applies because the cap is an oriented surface with the original boundary. Consequently, for every detached marked torus the two marked period vectors have determinant zero.

Make four distinct pin annuli, each attached to the anchor by exactly one boundary circle. For a seam on the second sphere encircling the designated common point, the outgoing circle has first period \(\lambda\). For an ordinary seam on the first sphere bounding a disk away from the second sphere, the outgoing circle has second period zero. Take the two symmetric choices for the remaining pins. Coherent orientations on the seams give the same \(\lambda\) by symmetry of linking in the local link sphere. All four outgoing circles are separate. Add equality constraints between the first two and between the last two, implemented below. Denote the resulting vectors by
\[
     E=(\lambda,0),\qquad F=(0,\lambda).
\]
The constraints on different coordinates follow from the pin annuli in the complement of the relevant sphere, even though the seams lie on the other sphere.

These pins have simultaneous core embeddings at unit scale. Work in the coordinate neighborhood of the designated vertex, with the cap on the angular quadrant away from its two tube supports. For the meridian seams take separate radial bands and use the product pin with constant phase in the angle normal to the seam sphere. The phase can be chosen away from the quadrant. For the ordinary seams take small circles in private patches away from both the other sphere and the cap. The offset normal to the seam sphere can make one turn as the seam is traversed. The outgoing period vectors can thus be selected as \(E,E,F,F\) at \(\lambda=1\). The finite patches and pin strips avoid one another and can be separated from the two cap tubes by taking the tubes in another rectangle of radii. All free loops and detached tori below can be placed in that same local complement, using disjoint small neighborhoods away from the pins.

## Enforcing vector sums and determinants

Use a separate oriented free circle for each free vector. A signed vector relation \(P=Q\), \(P=0\), or \(P+Q=R\) is imposed with a genus-one surface, with the boundary orientations given by the signs. Its boundary homology relation gives the desired equality in every permitted map. Its attaching circles are distinct and disjoint within each surface. When a vector appears twice in one equation use additional circle occurrences linked by equality surfaces.

A zero determinant of two given vectors is imposed by a detached marked torus. Attach a separate equality surface from each marked torus circle to its prescribed free vector. Thus each connector uses at most one of the intersecting marked circles of any torus. Intermediate free vectors and vector-sum constraints allow the determinant columns to be arbitrary finite signed sums.

For completeness, suppose values for the vectors and the pins have been chosen to satisfy these constraints at \(\lambda=1\). Place all free circles in the explicit local complement with the given periods. Each pair of dependent integral vectors has the form \(kv,lv\) for a single integral vector \(v\) and coprime integers \(k,l\) unless both vectors are zero. Take an embedded oriented core loop with vector \(v\), and put a product torus around it in \(S^1\times D^3\). The required basis comes from a unimodular change of marking with first row \((k,l)\), so the vectors on the marked circles are exactly \(kv,lv\). Use a small ball torus for a zero pair. All finitely many cores can be chosen by general position for circles in dimension four inside any free product rectangle of the local complement. This places the tori simultaneously and disjointly. The other free circles can be chosen in separate balls or thin tubes about disjoint core loops.

The full local complement after tubing has integer Heisenberg fundamental group. The [interior connector theorem](Alternative.md) supplies an embedded genus-one surface for each prescribed boundary link with signed period sum zero. Apply that theorem to one connector at a time, in the complement of the anchor. The only circles it needs to avoid are the other boundary components of that same connector. Their images are disjoint within the connector by construction. The resulting PL maps agree on the prescribed boundary identifications and so assemble to the required PL map of \(K\). Each piece can be subdivided along the attaching circles, and the unlabelled interiors can be triangulated to give a finite simplicial input effectively.

## The arithmetic reduction

For each scalar register \(s\), take vectors \(H_s,V_s\). Impose
\[
  \det(H_s,E)=0,\qquad \det(V_s,F)=0,\qquad
  \det(H_s+V_s,E+F)=0.
\]
The first two constraints give \(H_s=(X_s,0)\), \(V_s=(0,Y_s)\). The third gives \(X_s=Y_s\) since \(\lambda\ne0\). Represent the rational scalar \(s\) by \(X_s/\lambda\).

The constants zero and one use \(H_0=0\) and \(H_1=E\). An addition \(s+t=r\) uses \(H_s+H_t=H_r\). A multiplication \(st=r\) uses
\[
     \det(H_s+F,H_r+V_t)=0,
     \qquad\text{equivalently}\qquad
     X_s X_t=\lambda X_r.
\]
Each equation follows by expanding the two columns. Conversely any simultaneous integer solution of the scalar gates is realized with \(X_s=Y_s=s\) at the unit-scale embedding. These tests allow an effective circuit for any polynomial with integral coefficients.

For a polynomial \(p\), homogenize at a common denominator \(d\) to obtain \(P\), and require
\[
     P(u_1,\ldots,u_n,d)=0,\qquad
     d^2=1+s_1^2+s_2^2+s_3^2+s_4^2 .
\]
The second equation gives \(d\ne0\) over \(\mathbb Q\), so a rational solution of this system yields \(p(u_1/d,\ldots,u_n/d)=0\). Conversely a rational zero of \(p\) has a common nonzero integer denominator \(d\) and corresponding integral numerators \(u_i\). Lagrange's four-square theorem gives integral \(s_j\) for the nonnegative integer \(d^2-1\). In particular the topological completeness argument needs only integer register values at the unit-scale model, although extraction gives rational values.

The relaxed problem is recursively enumerable. Enumerate finite rational subdivisions and test feasibility of vertex-image coordinates for each subdivision. The conditions that a finite PL map is injective on a specified subcomplex, or that two finite subcomplex images are disjoint, are first-order conditions over real closed fields, expressed using convex coordinates in the simplices. Any PL witness admits such a subdivision up to a small simplicial perturbation of subdivision vertices in the source and transport of the map. The Diophantine definition of the integers over the rationals and the Davis–Putnam–Robinson–Matiyasevich theorem give recursive enumerability completeness.

The geometric statements are written PL proofs. The companion Lean file checks the determinant identities and the algebraic nonzero-denominator implication. Ordinary PL embeddability requires simultaneous disjointness outside the prescribed abstract incidences, including between connectors and between a connector and the nonanchor core.
