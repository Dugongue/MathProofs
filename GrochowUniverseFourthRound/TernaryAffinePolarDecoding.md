# Ternary affine polar decoding from partial reflections

Let \(Q\) be a nondegenerate quadratic form on \(\mathbb F_3^d\), \(d\ge10\), and join distinct affine vectors \(x,y\) when \(Q(y-x)=0\). Delete \(r\) vertices and flip at most \(e\) adjacencies incident to each survivor. If
\[
                             r+3e\le 3^{d-3}/8,
\]
then there is a deterministic polynomial-time recognition and reconstruction algorithm from observed adjacency alone, without \(d,r,e\), or the form type. The full graph, all erased vertices and the true adjacency on the survivors are recovered. Observed graph isomorphisms extend uniquely to affine similarities of the reconstructed forms. Complementary adjacency is also allowed when the same convention is used for the two observations.

This strengthens the general nonbinary theorem in the special case \(q=3\). Ternary collinearity alone recovers the affine translation group from dense partial reflections. It removes the fourth-point test and allows a larger mixed error budget. The even-dimensional instances belong to Grochow–Urisman Question 1.9. [General nonbinary decoder](NonbinaryAffinePolarDecoding.md) [Grochow–Urisman, Question 1.9](https://arxiv.org/html/2606.26244v2#S1.SS3)

## Decode collinearity

Let \(M=3^d\) and let \(S\) denote the observed survivor set. Its order \(N\) determines \(d\) from the disjoint intervals \([M/2,M]\). Add loops for testing the zero relation. For three distinct survivors \(x_0,x_1,x_2\), the common full neighbors satisfy
\[
 Q(y-x_0)=0,\qquad B(y-x_0,x_i-x_0)=Q(x_i-x_0)\quad(i=1,2).
\]
If the differences are independent, the affine kernel has codimension two. Its restricted polar form has rank at least \(d-4\ge6\), so the true count lies in \([7\mu/8,9\mu/8]\) for \(\mu=3^{d-3}\), by the character estimate in the general nonbinary proof. If dependent, the two linear equations are inconsistent or reduce to one equation. The true count is then zero or at least \((7/8)3\mu\). The observed intersection size differs by at most \(r+3e\le\mu/8\). Therefore the observed size lies in the closed interval \([3\mu/4,5\mu/4]\) exactly for affine independence. Its negation is the exact collinearity relation on distinct survivors.

## Recover the translation group

For \(a\in S\), define a partial map \(R_a:S\rightharpoonup S\). Set \(R_a(a)=a\). For \(x\ne a\), define \(R_a(x)\) to be the third point on the line through \(a,x\) when this point is a survivor. Recover it from the collinearity relation. Over \(\mathbb F_3\) there is only one other point on that line, namely \(-a-x\). Thus \(R_a\) is the restriction of the affine point reflection \(x\mapsto-a-x\) to pairs of surviving source and image.

For \(a,b\in S\), form \(T_{a,b}=R_b\circ R_a\) as a partial map. It is the restriction of the translation \(x\mapsto x+a-b\). Its domain has at least \(M-3r\) points, since the failures are at the source, intermediate point, or final image. Each bad set has cardinality at most \(r\), because the corresponding affine maps are bijective. Every translation occurs: for every \(v\in\mathbb F_3^d\), both \(a\) and \(a-v\) survive for some \(a\), since \(M>2r\).

Consider two of the partial maps. Their domains intersect in at least \(M-6r>0\) points. If their translations are the same they agree on every common point, and if different they agree on none. Thus agreement anywhere on the common domain is an exact equivalence test. Enumerate equivalence classes of these maps. To multiply two classes, compose any representatives. The composition has domain at least \(M-6r\) because the ambient extensions are bijective. Its domain intersects every third representative's domain in at least \(M-9r>0\) points. Compare by agreement on a common point to find the unique class of the composition. This gives the full additive group of translations. All strict size inequalities follow from \(r/M\le1/216\).

Choose an observed origin \(o\). The vertex \(x\) receives the group label \([T_{x,o}]\), the translation by \(x-o\). The group is canonically a vector space over \(\mathbb F_3\), with multiplication by two given by addition to itself. Choose a basis and express the observed labels in those coordinates. By extending them to all group elements we obtain the complete affine space and the erased point positions.

## Recover and verify the quadratic model

Use the observed row at \(o\) as a noisy table of the value \(Q(v)^2\) on the recovered differences, with one for nonadjacent vertices, zero for adjacent vertices and the diagonal, and arbitrary values for erased vertices. The general nonbinary proof gives the self-contained correction step: the sum of a polynomial of degree at most four on any affine three-flat over \(\mathbb F_3\) is zero. At a target point, each such flat votes for minus the sum of its other points. The proportion of bad flats is at most
\[
                   (r+e)\frac{27-1}{M-1}<\frac14.
\]
The bound follows from \(r+e\le M/216\) and holds for all dimensions in this theorem. The majority recovers the exact form's zero set. Solve the linear homogeneous equations for quadratics vanishing on that set. The two-hyperbolic-pair argument in the general nonbinary proof needs only \(d\ge6\) and shows that their solution space is the scalar line through \(Q\).

On arbitrary input the algorithm checks the reconstructed translation table and coordinates, the nondegenerate recovered form, and the actual deletion and maximum incident flip counts. A resulting full model satisfying the inequality certifies acceptance. All enumeration is polynomial in \(M\), which is at most \(2N\). The collinearity relation, the translation classes and group law are intrinsic. Choosing corresponding origins transports affine coordinates by a linear change of basis. The corrected norm set and the scalar uniqueness then make the coordinate change a similarity. Finally \(N>M/2\) implies that the survivors affinely span, which forces uniqueness of the extension.

This is a written proof.
