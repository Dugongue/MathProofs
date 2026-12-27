# Five subspaces with loss-controlled decoding

Work over any field. An arrangement is an ordered tuple of subspaces of a finite-dimensional space. Maps are ambient linear maps preserving the indicated subspaces. A subobject here means an injective map of arrangements, with no requirement that the smaller marked spaces be full intersections. Its cost is the decrease in total size, the ambient dimension plus the sum of the marked dimensions.

We use the shift idea of *Four subspaces admit finite dimension tests, five encode every linear rank cone* (RankObservationThresholds, §3, revision 3dbe1ea1077e686e788cab60b1bcd0b723f4c528) and the small-summand approximation question of *Finite rank tests for module hyperfiniteness and almost isomorphism* (RepresentationQuestions, Proof.md, revision 7cdcacbebbaf9dc621cdb54b15f8a6b15de04e25). All arguments needed here are given below. The two full positions of a cyclic shift recover a coordinate space. A final path equation removes the otherwise free return map.

## Theorem

For every positive integer \(n\) there is an additive fully faithful encoding \(E\) of arrangements of \(n\) subspaces in \(W\) into arrangements of five subspaces in dimension \((4n+6)\dim W\). It preserves and reflects injective maps. There is an integer linear functional \(\delta\) on dimensions of finitely many sum and intersection terms, including ambient dimension, with these properties over every field.

1. It is nonnegative. Its zeros are precisely the encodings up to isomorphism.
2. Every pentad contains a zero of cost at most \(C_n\delta\), where \(C_n\) depends only on \(n\).
3. For every finite list of lattice terms in the original variables, the dimension profiles, including ambient and individual dimensions, are integrally linearly isomorphic to the zero slice of a five-variable profile monoid. This holds also for the corresponding **exposed face of the closed cones**, without projecting away extra parameters.
4. The encoding preserves and reflects hyperfiniteness of families. It preserves the minimum total cost of a common subobject up to factors depending only on \(n\).

Here hyperfiniteness means that for every positive \(\epsilon\) each object contains, at cost at most \(\epsilon\) times its size, a direct sum of objects of size bounded solely in terms of \(\epsilon\) and the family.

## Encoding and tests

Put \(d=n+1,\ L=2d+1\), with indices modulo \(L\). Let \(X,Y\) each consist of \(L\) coordinate copies of \(W\), denoted \(X_i,Y_i\). The five spaces in \(X\oplus Y\) are \(X,Y,A,B,C\). Write a link between two copies as the space of differences \(u-v\) of corresponding vectors. Let \(B\) be the sum of links \(X_i,Y_{i+1}\), and \(C\) the sum of links \(X_i,Y_i\). In \(X\), place the whole copy at positions \(0,d\), the given \(U_i\) at \(1\le i\le n\), and zero elsewhere. Their direct sum is \(A\).

For an arbitrary input pentad with ambient space \(V\) define terms
\[
 T(H)=X\cap(C+(Y\cap(B+H))),\quad
 X_d=A\cap T^d(A),\quad X_{d+j}=T^j(X_d)\quad(1\le j<L),
 \qquad Y_i=Y\cap(C+X_i).
\]
On encodings \(T\) acts on subspaces of \(X\) by cyclic shift. The index intervals \([0,d]\) and \([d,2d]\) intersect only at \(d\), so the formulas recover exactly the indicated copies.

List the layers in path order
\[
 (V_0,\ldots,V_{2L-1})=(X_0,Y_1,X_1,Y_2,X_2,\ldots,Y_{L-1},X_{L-1},Y_0)
\]
where the right side specifies the entire list. Set \(h=2L-1\). Each successive edge has label \(B\) or \(C\) according to the links above, and the closing edge \(V_h,V_0\) has label \(C\). For an edge \(e\) with ends \(D,D'\) and label \(M\), set \(R_e=M\cap(D+D')\). Denote the path edges by \(e_j=(V_{j-1},V_j)\) for \(1\le j\le h\) and the closing edge by \(e_*\). Set
\[
 P_1=R_{e_1},\qquad P_j=(P_{j-1}+R_{e_j})\cap(V_0+V_j)\quad(2\le j\le h).
\]

Use the following defects, summed to form \(\delta\). A containment \(H\subseteq K\) costs \(\dim(H+K)-\dim K\), and an equality costs both containments. A direct decomposition \(D=\bigoplus D_i\) costs equality with the sum plus \(\sum\dim D_i-\dim\sum D_i\).

* Require \(V=\bigoplus_j V_j,\ X=\sum X_i,\ Y=\sum Y_i\).
* On each edge require \(R_e+D=R_e+D'=D+D'\) and charge \(\dim(R_e\cap D)+\dim(R_e\cap D')\). For \(M=B,C\) require \(M=\sum_{e\text{ labelled }M}R_e\).
* Require \(P_h\subseteq R_{e_*}\).
* Require \(X_0,X_d\subseteq A\) and \(A=\sum_{i=0}^d(A\cap X_i)\).

All charges vanish on encodings. Indeed, composing the differences along a simple path cancels internal coordinates and leaves exactly the link between its endpoints. For the converse we prove the stronger repair assertion.

## Repair inside the given pentad

Write \(O_n(\delta)\) for an upper bound by a constant depending only on \(n\) times the total defect. First shrink the layers to independent spaces \(D_j\subseteq V_j\). In path order take a complement to the intersection with the preceding sum. The total loss is the directness defect, and their sum has codimension at most \(\delta\) in \(V\). At the two full positions further intersect with \(A\), losing at most \(2\delta\).

On a path edge with old ends \(D,D'\), both dimensions differ from \(\dim R_e\) by \(O_n(\delta)\). Indeed
\[
 \dim R_e=\dim D'-\dim(D\cap D')-
 \operatorname{codim}_{D+D'}(R_e+D)+\dim(R_e\cap D).
\]
The pairwise overlap is bounded by the total directness defect. Intersect \(R_e\) with the sum of the two shrunk ends. This loses at most the sum of the two layer losses. Its coordinate projections now have kernels of dimension at most \(\delta\) each. Taking a complement to the sum of these kernels gives a link between subspaces of the shrunk ends, of codimension \(O_n(\delta)\) at both ends. The sign of the second projection is reversed to interpret the link as differences.

Transport along these partial isomorphisms from \(D_0\), restricting the starting space whenever the next map is undefined. Each restriction costs at most the codimension of the next domain. There are \(h\) steps, and successive dimensions differed by only \(O_n(\delta)\). Thus the transported copies have common dimension \(t\) and miss only \(O_n(\delta)\) dimensions in each original layer.

For every surviving vector, the difference of the first and last images lies in \(P_h\), by adding the successive link vectors. Requiring this difference to lie in \(R_{e_*}\) costs at most the closing containment defect in the starting space. Restrict every copy accordingly. We now have a genuine cycle with identity return, even if the original relations were multivalued. Write \(t'\) for the remaining common dimension.

Take these copies as the new layers, their sums as the new ambient and marked \(X,Y\), and the sums of their links as the new \(B,C\). These are all contained in the original spaces. The ambient loss is \(O_n(\delta)\). The losses for \(X,Y\) follow from their sum tests. For \(B,C\) each original edge has dimension \(t'+O_n(\delta)\) by the displayed formula, also on the closing edge. Each new label has dimension \(Lt'\) by independence of its disjoint links, so the sum tests give the same loss bound. Finally take the sum of the intersections of \(A\) with the surviving \(X_i\) for \(0\le i\le d\). The loss is bounded by the last sum defect and the layer losses. Both markers remain full. This subobject is exactly an encoding, proving 1 and 2.

Every map of encodings preserves all the recovered layers because linear maps preserve inclusions into sums and intersections. On layers its component maps coincide in the chosen coordinates, by preservation of links. Preservation of \(A\) says precisely that this common map preserves all \(U_i\). Conversely any such map acts on every copy, establishing the assertions on morphisms.

## No extra coordinates on the face

Recover each \(U_i\) in \(X_0\) by applying \(T^{L-i}\) to \(X_i\cap A\). Evaluate the requested terms on these recovered spaces. Record their dimensions, the recovered individual dimensions and \(\dim X_0\), together with **only** the dimensions needed to evaluate the charges above. Intermediate subterms need not have recorded coordinates.

At a zero of the charges, all recorded auxiliary dimensions are integral linear combinations of \(\dim W,\dim U_i\). Indeed each layer, link and endpoint relation \(P_h\) has dimension \(\dim W\), each edge sum has twice this dimension, and all tested containments are equalities with the larger space after summing. The dimension of \(A\) is \(2\dim W+\sum_i\dim U_i\). These formulas and the coordinate readout give inverse integral linear maps on the two monoids.

For a subobject of cost \(c\) the loss in any fixed lattice term is at most its number of leaves times \(c\). At a sum or intersection the loss is at most the sum of the two child losses, by the quotient maps for sums and the injection into the two quotients for intersections. Thus repair changes each recorded coordinate by at most a fixed multiple of \(\delta\). For a convergent sequence of positive linear combinations with limiting defect zero, repair each summand. The total weighted error tends to zero by linearity and nonnegativity. The image of the original closed cone under the encoding map is closed because the coordinate readout is a linear left inverse. This proves 3.

## Common subobjects and hyperfiniteness

Writing \(|D|\) for total size, one has
\[
 |E(D)|=(6L+2)\dim W+\sum_i\dim U_i .
\]
Consequently costs of encoded inclusions lie between the original cost and \(6L+2\) times that cost. A common subobject of two encodings of total cost \(c\) has defect \(O_n(c)\) by the term loss estimate, since the finite defect expression depends only on \(n\). Repair it from within. The resulting common subobject has total cost \(O_n(c)\) and descends by full faithfulness and reflection of injections. Encoding a common subobject gives the opposite bound.

For hyperfiniteness, the forward implication follows from additivity and the size comparison. Conversely, take a small-cost subobject of an encoding that is a sum of bounded-size objects. Its defect is bounded by a constant times its cost. Repair **each summand**. Defects add under direct sum, so the extra cost is bounded by the same type of estimate, independently of the number of summands. The repaired injection descends to an injection of a sum of bounded-size arrangements. The size comparison lets the relative cost be arbitrarily small. This proves 4.

These are informal mathematical arguments. No priority claim is made.
