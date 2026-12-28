# Lifting equivalences through local Frobenius centroids

**Theorem.** Fix $m$. The following invariant class of concise trilinear forms over $k=\mathbf F_q$ admits deterministic ordinary equivalence decision against arbitrary targets in polynomial time in the dense dimensions and $\log q$. One can also give a polynomial-size list of degrees whose multiples are exactly the extensions admitting comparison. All three mode dimensions, the algebra length and embedding dimension, and two module ranks can grow. No algebra presentation or adapted basis is required.

* The centroid $A$ is local with residue field $k$ and one-dimensional socle. The three input spaces are free $A$-modules of minimum rank at most $m$.
* For the balanced $A$-valued form below the residue tensor has zero infinitesimal stabilizer of its line in the product of projective linear groups.
* Its first-order coefficients are independent modulo the tangent image of the ordinary group action at the residue tensor.

These conditions are recognizable. The tensors are geometrically indecomposable as direct sums.

## Recovery

The centroid consists of triples of endomorphisms for which applying any one of them in its slot gives the same form. Compute it by linear equations. For two triples, slide actions from a common slot to two distinct other slots. Their order there is immaterial, so by conciseness the endomorphisms commute. Sliding back proves closure under componentwise composition. Nontrivial idempotents correspond exactly to direct sums by taking images and kernels in each slot. A local algebra with residue $k$ stays local geometrically.

Compute the nilradical $J$ as the eventual kernel of $q$-powering on $A$. Check $\dim A/J=1$ and $\dim\operatorname{Ann}_A J=1$. Lift bases modulo $J$ and test the resulting free presentations by linear algebra. Choose a functional $\lambda:A\to k$ nonzero on the socle. The pairing $\lambda(ab)$ is perfect since every nonzero ideal meets the socle. For the original form $T$ define $f$ by
$$
\lambda(a f(x,y,z))=T(ax,y,z)\qquad(a\in A).
$$
The centroid identities make $f$ trilinear over $A$. Changing the functional scales $f$ by a unit.

For a target with centroid $B$, radical $K$ and form $g$, an equivalence conjugates centroids by a $k$-algebra isomorphism $\phi:A\to B$. The three maps are semilinear for the same $\phi$. Thus the comparison problem is exactly
$$
g=G\cdot\phi(f),\qquad G\in\prod_{s=1}^3\mathrm{GL}_{r_s}(B),
$$
using the independent action on coefficient arrays in free coordinates. Indeed the transported functional differs from the target functional by multiplication by a unique unit, absorbed in a slot in either direction.

Lift a basis of $J/J^2$ to $x_1,\ldots,x_e$ and write
$$
f=f_0+\sum_i x_i f_i\pmod{J^2}.
$$
Let $\mathcal T$ be the image of the sum of the three infinitesimal actions on $f_0$. Require its kernel to consist just of scalar triples with sum zero and the images of the $f_i$ modulo $\mathcal T$ to be independent. The kernel test is equivalent to the projective Lie test since a scalar action is available in one slot. A change of lifted free bases contributes only tangent terms beyond its constant action. Changing the radical basis mixes the classes invertibly. These tests are intrinsic and preserved under extension. Reject mismatched dimensions, radical layer sizes or ranks and failed target tests.

## Unique lifting after residue comparison

Fix a geometric exact matching $G_0 f_0=g_0$ modulo the scalar kernel of product one. Normalize nonzero entries in the first two slot matrices, absorbing the remaining scalar in the third.

Express a basis of $A$ by monomials starting with $1,x_1,\ldots,x_e$. Grow a span under multiplication by generators, retaining independent words. They generate since the lifts span the radical modulo its square and the radical is nilpotent. Express every coefficient of $f$ in this basis. Until the final check treat $\phi(f)$ as polynomial evaluation at unknown $b_i\in K$. No relation in $A$ is presumed to hold at provisional values.

Suppose the equation is solved modulo $K^j$, initially $j=1$. Lift entries provisionally modulo $K^{j+1}$. Put $L=K^j/K^{j+1}$. Correct the matrices by left multiplication by $1+X_s$ with entries of $X_s$ in $L$ and the $b_i$ by $h_i\in L$. The correction to the right side is exactly
$$
\sum_s X_s\cdot_s g_0+\sum_i h_i G_0 f_i.
$$
Indeed $KL=0$, so higher monomials have zero variation. By transversality the $h_i$ are unique on success. The remaining ambiguity consists of scalar increments summing to zero. Remove it by setting the first diagonal entry of each of $X_1,X_2$ to zero. This gives a linear system with at most one solution. Every true lift can follow these choices, since scalar increments summing to zero are realized by two arbitrary principal units and their inverse product in the third slot. Such units lift through all further layers.

Finally test that monomial evaluation defines a unital algebra isomorphism by the basis multiplication table and full rank, and check the original $B$-valued equality. This removes spurious evaluations without any smoothness assumption on the centroid automorphism group.

## Deterministic descent

Use the geometric projective charts of Sections 5–6 of *Fixed numbers of matrix slices over every finite field* on the residue tensor, taking a smallest rank as slice count. The Lie condition implies scalar strict endomorphisms. For each normalized slice matrix the intertwining system thus has a line of solutions whenever an invertible pair exists. Polynomial cofactor charts recover it, imposing invertibility and the full identities. Normalize by first nonzero entries to make charts disjoint. Use the charts before imposing rational point equations. They are zero-dimensional by the Lie condition with polynomial degree by fixed-variable Bézout. Pass to the reduced coordinate algebras by quotienting by the eventual kernel of Frobenius. Each projective match yields an exact triple after one scalar adjustment.

Run the lifts in these finite étale algebras. When a pivot or test element is a zero divisor, split into vanishing and invertible parts by the kernel and image of multiplication. These are complementary ideals. Splittings cannot produce more pieces than the original total dimension. Layer counts, word lengths and matrix sizes are polynomial. The retained geometric points correspond to successful residue matches, each lifting over its own field by the normalized linear procedure. Frobenius cycle lengths give exactly the asserted union of multiples. For each power through the algebra dimension take the dimension of the quotient by the ideal of Frobenius differences on a basis, then subtract shorter cycles. Degree one decides rational comparison.

## Existence

Start with any concise residue form passing the Lie test and with at least $e$ independent transverse directions. Take any split local commutative Frobenius algebra of embedding dimension $e$, independent normal classes as above, and arbitrary higher terms. The resulting scalar form has centroid exactly the prescribed algebra. Indeed a full-rank minor of each residue flattening lifts to a unit. Perfectness of $\lambda$ gives conciseness. The centroid contains $A$, hence commutes with it and acts by $A$-linear matrices. Its identities hold for the $A$-valued form by testing all scalar multiples. Modulo $J$ the centroid is scalar by the Lie test. Subtract that common scalar and repeat on each $J^j/J^{j+1}$, where the equations again reduce to residue centroid equations.

For example use $k[t]/(t^d)$ with $d\ge2$ and residue format $(3,n,n)$ having zero projective Lie stabilizer. Such forms exist for large $n$ by the cited fixed-slice density theorem, and the normal dimension is positive by dimension count. The resulting formats $(3d,nd,nd)$ have all sides unbounded. For growing embedding dimension use $k[x_1,\ldots,x_e]/(x_1^2,\ldots,x_e^2)$ with $e$ within the normal dimension. The proof requires independent normal classes and gives no general bound for large residue ranks.

## Balanced cubes over every finite field

One may fix the residue cube side at $n=8$ and let $d$ grow, giving indecomposable cubes of side $8d$ with a polynomial decision bound independent of $d$. Here is a direct existence proof uniform in the field.

For an $n$-square matrix let its defect be $n$ minus the largest geometric eigenspace dimension. Count triples of infinitesimal matrices of maximum defect $r\ge1$. Each matrix has at most $q^{2nr+1}$ possibilities under the bound on defect. If $r<n/2$ the dominant eigenvalue is rational, so subtract it and use a rank factorization. Otherwise count all matrices. For a fixed triple the kernel of the sum of its actions on the cube has codimension at least $n^2r$. Indeed separate a factor of defect $r$ and view the equation as an intertwining equation against the negative transpose of the sum on the remaining two factors. Each Jordan block of length $b$ on that side contributes at most $b(n-r)$ by summing block minima at its eigenvalue. A nontrivial infinitesimal action stabilizing the line can be shifted by a scalar in one slot to annihilate the tensor without changing the defects. Thus the exceptional probability for a uniform cube is at most
$$
\sum_{r=1}^n q^{6nr+3-n^2r}<1\qquad(n=8).
$$
The linear test over the base field detects geometric kernel growth as well. Hence a residue cube passing the test exists, is concise, and has normal dimension $n^3-3n^2+2>0$. Taking one nonzero normal direction and the univariate algebra above proves the assertion for $m=8$. This is a structured subclass of cubes.
