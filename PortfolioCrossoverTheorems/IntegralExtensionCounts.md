# Integral extension uniqueness is undecidable beneath identical rational and congruence data

**Theorem.** There exist one compact connected oriented hyperbolic three-manifold \(C\) with connected totally geodesic boundary \(A\), and one fixed closed aspherical six-manifold \(Y\), with the following property. For each nonnegative integer \(n\) there are computable based boundary marks \(f_{0,n},f_{1,n}:A\to Y\), for which:

1. Both marks extend over \(C\). The second always has exactly one extension up to homotopy fixing \(A\). The first has either exactly one or countably infinitely many, and the set of inputs with infinitely many is complete among the computably enumerable sets. In particular equality of the integral extension counts is co-c.e.-complete.
2. The full sets of relative extension classes for the two marks are isomorphic after passing to the rational version of the fixed target group. Their full systems of relative extension classes after passage to a fixed cofinal congruence tower of finite target quotients are isomorphic as inverse systems of finite sets. An isomorphism of the inverse limits gives a bijection of the profinite extension sets.
3. One fixed central winding annulus encodes the input \(n\). The choice between the two marks is a fixed binary winding on another annulus. The two sets of congruence isomorphisms can be chosen by one rule independent of \(n\).

The rational and profinite identifications in the statement are each compatible within their own systems. They need not be identified with the same linear operator on an adelic space.

## 1. The two integral models

Write
\[
q_0(x,y)=x^2+xy+6y^2,\qquad
q_1(x,y)=2x^2+xy+3y^2,
\quad
Q_i=\{(x,y):q_i(x,y)=1\}.
\]
Over the integers \(Q_0\) has exactly \((1,0),(-1,0)\) and \(Q_1\) has no point. Indeed
\[
4q_0(x,y)=(2x+y)^2+23y^2,\qquad
8q_1(x,y)=(4x+y)^2+23y^2.
\]
In both cases a nonzero integral \(y\) is impossible, and then the equations reduce to \(x^2=1\) and \(2x^2=1\), respectively.

Over \(\mathbb Z[1/2]\) the matrix \(T\) given by
\[
T(x,y)=(x+3y/2,\,-x/2+y/4)
\]
has determinant \(1\), and direct expansion gives \(q_0(T(x,y))=q_1(x,y)\). This supplies \(Q_1\simeq Q_0\) over \(\mathbb Q\), and over every \(\mathbb Z_p\) with \(p\) odd. Over \(\mathbb Z_2\) choose the root \(s\) of \(2s^2+s+2=0\) with residue \(0\bmod 2\), which exists by the simple-root form of Hensel's lemma. Then
\[
T_2(x,y)=((2s+1)x+3y,\,-x+sy)
\]
has determinant \(2s^2+s+3=1\), and expansion using the root equation gives \(q_0(T_2(x,y))=q_1(x,y)\). In detail its coefficients in \(x^2,xy,y^2\) are \(2+2(2s^2+s+2)\), \(1+(2s^2+s+2)\), and \(3+3(2s^2+s+2)\). Thus one invertible matrix over \(\widehat{\mathbb Z}=\prod_p\mathbb Z_p\) and its coherent reductions modulo all \(m\) give the desired trace isomorphisms. They are effective modulo \(m\): invert \(2\) modulo the odd part, lift the single root \(s\) modulo the \(2\)-part, and apply the Chinese remainder theorem.

## 2. Turning the discrepancy into an undecidable count

Fix a polynomial \(P(n,\mathbf w)\) over \(\mathbb Z\) whose integral witness set defines a c.e.-complete language of nonnegative \(n\). The Davis–Putnam–Robinson–Matiyasevich theorem gives such a polynomial, with nonnegative witnesses replaced by sums of four integral squares if required. Put \(B_n=\{ \mathbf w:P(n,\mathbf w)=0\}\). Define the affine schemes
\[
S_{i,n}=\operatorname{Spec}\mathbb Z\ \amalg\ (B_n\times\mathbb A^1_{\mathbb Z}\times Q_i).
\]
These are fibres of one affine finite-presentation family over \(\mathbb A^2_{\mathbb Z}\), using \(q_i=q_0+i(q_1-q_0)\) and taking the disjoint union of the base scheme and the indicated closed subscheme. The disjoint union of two affine schemes is affine via the product coordinate algebra. For connected rings, in particular \(\mathbb Z,\mathbb Q,\mathbb Z_p\), its points are the ordinary disjoint union of the two branch point sets. For a ring with nontrivial idempotents the points split across the clopen pieces; the scheme product isomorphisms using \(T,T_2\) preserve the first branch and apply to every clopen piece.

Over \(\mathbb Z\), the branch \(\operatorname{Spec}\mathbb Z\) gives a distinguished extension witness on every seed. For \(i=1\) the other branch is empty. For \(i=0\) the other branch is nonempty exactly when \(P(n,\mathbf w)=0\) has an integral witness, and the unused affine-line coordinate then gives infinitely many points. There are at most countably many integral points in a fixed finite tuple of coordinates. This proves the exact integral profiles. Section 1 gives scheme isomorphisms between the two fibres after base change to \(\mathbb Q\) or \(\widehat{\mathbb Z}\), and their reductions commute with every transition \(\mathbb Z/m'\to\mathbb Z/m\) for \(m\mid m'\).

## 3. Realizing the full extension sets

Use the exact affine-scheme realization on an entire connected geodesic boundary. Its target is \(Y=BG(\mathbb Z)\), the closed six-dimensional mapping torus of an order-six automorphism of a five-dimensional Heisenberg nilmanifold. Its arithmetic group functor is
\[
G(R)=H_5(R)\rtimes\mathbb Z,\qquad
H_5(R)=R^2_p\times R^2_q\times R_z,
\quad
(p,q,z)(p',q',z')=(p+p',q+q',z+z'+p\cdot q').
\]
The unit generator of the \(\mathbb Z\) factor acts on \(p,q\) by \(U,U^{-\mathsf T}\), respectively, where \(U=\left(\begin{smallmatrix}0&-1\\ 1&1\end{smallmatrix}\right)\), and fixes \(z\). The exact realization gives, for any one affine finite-presentation integer family, a single \(C,A\) and a mark for every tuple of parameter values, with natural bijection between the scheme's \(R\)-points and the based homotopy classes of extensions fixing the prescribed boundary map to \(BG(R)\). Its two parameters here are the windings described in the theorem. [Exact affine-scheme realization on totally geodesic boundary](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/OverallProofCrossovers/Topology.md)

Here the exactness of that theorem matters. It uses arithmetic letters forced onto horizontal coordinate lines by fixed group-word selectors. The anchor letters, left and right copies of intermediate wires, sums and commutators are all uniquely obtained from an arithmetic assignment. Relative homotopy classes into the aspherical target correspond to based group homomorphisms extending the prescribed restriction, since \(A\) is connected. The source is the hyperbolic relative replacement of a word-bouquet complement; the replacement map is the identity on the boundary and its fundamental-group kernel is perfect. The targets in this proof are solvable, so homomorphisms to them factor uniquely through the replacement. This explains why the realization preserves the complete point sets and applies to quotients as follows.

Use the finite groups
\[
G_m=H_5(\mathbb Z/m)\rtimes(\mathbb Z/6m).
\]
The action is defined since \(U^6=I_2\). These are a cofinal tower of finite quotients of \(G(\mathbb Z)\): given a finite quotient, take \(m\) divisible by the orders of the images of the four horizontal unit generators, the central unit, and the semidirect generator. The kernel of reduction to \(G_m\) lies in the given quotient kernel by expressing elements in the Heisenberg normal form and then using the semidirect exponent. For \(m\mid m'\) the reduction maps are compatible. In these finite targets the same word selectors apply. In particular each arithmetic letter has zero cyclic quotient because its selector makes it a commutator. On \(H_5(\mathbb Z/m)\) the selectors are exactly the original polynomial identities in \(\mathbb Z/m\); the cyclic anchor is fixed to the given residue of the unit generator. Thus extensions to \(BG_m\) are again in natural bijection with \(S_{i,n}(\mathbb Z/m)\), with the prescribed quotient marks and with all reductions commuting. A compatible family of these based homomorphisms is a homomorphism to their inverse limit, which is the profinite completion of the integral target group. This proves the finite and profinite assertions from the isomorphisms of Section 2. The rational calculation uses the original target functor with \(R=\mathbb Q\).

## Relation to previous results

The forms of discriminant \(-23\) are classical. The calculation above uses an explicit integral \(2\)-adic change of basis because a rational equivalence alone would not identify the complete finite tower. The antecedent fixed hyperbolic extensions give undecidable integral existence despite local solubility and finite-quotient compatibility. This construction makes integral existence automatic on both marks, identifies all extension sets coherently on the congruence tower, and places the computability distinction solely in integral enumeration. Kapovich and Millson's hyperbolic realization concerns representation-space singularities. The present statement uses exact point functors for solvable targets to compare cardinalities on a fixed marked boundary. [Kapovich–Millson, *On the deformation theory of representations of fundamental groups of compact hyperbolic 3-manifolds*](https://www.math.ucdavis.edu/~kapovich/EPR/KM_1996.pdf) · [Portfolio, fixed three-manifold undecidability](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/HeadlineResearchProofs/TopologyFixedThreeManifolds.md) · [Matiyasevich, Diophantine representation](https://doi.org/10.1007/BF01094400)

