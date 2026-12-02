# Three quadratic products without internal block terms

Let \(k\) be algebraically closed, of arbitrary characteristic. Suppose \(F\) is a multilinear form on four finite-dimensional vector spaces \(X_1,\ldots,X_4\), and
\[
 F=q_1q_4+q_2q_5+q_3q_6.
\]
Assume each \(q_i\) restricts to zero on each individual \(X_j\). Equivalently, every \(q_i\) is a sum of bilinear forms on pairs of distinct blocks. Then \(F\) has ordinary partition rank at most three. In particular, homogeneous strength three implies partition rank three under this hypothesis. The statement concerns the existence of one such decomposition. No bound on the polar ranks of its factors is needed.

## The matrix attached to one block

Write \(W=k^3\oplus(k^3)^*\), \(Q(s,h)=h(s)\), \(b\) for its polar pairing, and \(q=(q_1,\dots,q_6)\). Fix a block \(x\) and denote the three other blocks collectively by \(t\). Then \(q=M(t)x+C(t)\). Comparing degrees in \(x\) gives
\[
 Q(C)=0,\qquad Q(M(t)x)=0,\qquad F=b(M(t)x,C(t)).
\]
In particular the image of \(M(t)\) is totally singular and its generic rank is at most three. If the rank is at most two, or the full image for all parameters lies in a single maximal totally singular space, the rank-two and designated-block theorems in the [companion proof](QuarticCriteria.md) give the conclusion. In the fixed-space case the first factor consists of the coordinates of \(M(t)x\) and the second consists of the dual projection of \(C(t)\). This invocation uses the hypothesis on the internal terms of \(C\).

Suppose the generic rank is three. Choose \(t_0\) with rank three, possible since \(k\) is infinite. Choose hyperbolic coordinates on \(W\) with the first \(k^3\) equal to its image, and write \(x=(s,l)\), where \(s\in k^3\) and \(l\) is in the kernel at \(t_0\). In these coordinates \(M(t_0)x=(s,0)\). The first variation of \(Q(M(t_0+ht)x)=0\), with \(h\) an indeterminate, makes the dual component of \(M(t)x\) an alternating matrix applied to \(s\). Indeed it pairs to zero with \(s\) for every \(s,l\), so it vanishes on the \(l\)-columns and its three-by-three part is alternating, including zero diagonal in characteristic two. Thus
\[
 M(t)x=(P(t)s+N(t)l,\ a(t)\times s).
\]
The cross product uses the determinant in three coordinates. All three coefficient arrays are linear in \(t\). If \(a=0\) the image is fixed. Otherwise, over the function field \(k(t)\), isotropy implies
\[
 N(t)l\in k(t)a(t),\qquad P(t)s\in\operatorname{span}(s,a(t))\quad(s\notin k(t)a(t)).
\]
The first follows by varying \(s,l\) independently. For the second use the vanishing of \(\det(Ps,a,s)\). Substituting \(s+a\) also shows \(Pa\in k(t)a\), since \(Pa\) lies in every plane through \(a\). On \(k(t)^3/k(t)a\) the induced map fixes every line, and therefore is scalar. Consequently \(P=\lambda I+a d^\mathsf T\) over \(k(t)\). The scalar \(\lambda\) is a root of the monic characteristic polynomial of \(P\), so it belongs to the integrally closed polynomial ring \(k[t]\). Scaling \(t\) shows it is homogeneous of degree one, allowing zero.

If the values of \(a\) lie in a line, choose its direction as the first basis vector. On \(s_2=s_3=0\), the entire \(M(t)x\) has only its first component. There \(F\) is a single product \(B(x,t)D(t)\), with \(B,D\) quadratic. If the product is nonzero, both factors are block-homogeneous on this restricted four-block space. This follows by adding the highest and the lowest degree in each block in the polynomial domain. Lift the partition product and add the two discarded \(x\)-slices. This proves the bound in this case.

Otherwise the coordinates of \(a\) are linear forms with gcd one. Since the columns of \(P-\lambda I\) and of \(N\) are linear polynomial vectors proportional to \(a\), their multipliers are constants. It follows that
\[
 M(t)x=(\lambda(t)s+a(t)d(x),\ a(t)\times s)
\]
for a scalar linear form \(d\) on the \(x\)-space. Identify \(W\) with \(\Lambda^2 E\) for \(E=k^4=k e_0\oplus k^3\), using the Pfaffian as the split quadratic form. In coordinates \(e_0\wedge k^3\oplus\Lambda^2 k^3\) this display is a wedge of one linear function of \(x\) and one of \(t\). For example \((\lambda,a)\wedge(-d,s)\) has coordinates \((\lambda s+d a,a\times s)\). Absorbing a sign into one map gives notation
\[
 M(t)x=u(x)\wedge v(t).
\tag{1}
\]
The same interpretation in a previously fixed exterior space may instead use \(E^*\) and the volume identification \(\Lambda^2 E^*\simeq\Lambda^2 E\). Here is the coordinate justification. A maximal totally singular space of bivectors is either \(e\wedge E\) for a line \(ke\), or \(\Lambda^2 H\) for a hyperplane \(H\). Indeed, the planes of its nonzero decomposable bivectors pairwise intersect. Given two distinct ones, any third either contains their intersection line or belongs to their three-space. A plane of the first kind outside the three-space cannot meet a plane of the second kind missing that line. Maximality now gives the two listed spaces. In primal or dual coordinates as appropriate, choose \(e_0\) to represent the first common line and choose any complementary three-space. This gives exactly the hyperbolic coordinates used above, after a basis change on the pivot variables. Thus each application of (1) uses the same fixed \(E\) or its dual, with the usual volume identification.

## Compatibility between blocks

Suppose, for contradiction, that the partition rank exceeds three. The preceding argument supplies (1) at every block \(i\). The map \(u_i\) is surjective, since \(F=b(M_i x_i,C_i)\) depends on \(x_i\) only through \(u_i(x_i)\), and three effective coordinates would give three slices. Write \(v_i(t)=\sum_{j\ne i}v_{ij}(x_j)\). The contribution of a pair to \(q\) is
\[
 q_{ij}=u_i(x_i)\wedge v_{ij}(x_j)
\]
in the primal or dual coordinates of vertex \(i\).

For any nonzero \(v_{ij}\) its rank is at least three. To prove this, view the \(i\)-th argument of \(F\) as an element of the four-space via \(u_i\). Substituting \(v_i(t)\) into that argument makes the wedge in (1) vanish. The three summands after expanding \(v_i(t)\) have different repeated block degrees, so substituting \(v_{ij}(x_j)\) alone also annihilates \(F\). At rank one the coefficient of that image direction vanishes identically, leaving three slices. At rank two use coordinates in which \(v_{ij}=(y_1,y_2,0,0)\) with independent \(y_1,y_2\) in block \(j\). If \(f_1,f_2\) are the first two coefficients of \(F\) in block \(i\), then \(y_1f_1+y_2f_2=0\). Coprimality and multilinearity give \((f_1,f_2)=(y_2 H,-y_1 H)\) with \(H\) bilinear on the two remaining blocks. These two directions contribute one partition product, and the other directions contribute two slices. Both ranks contradict the supposition.

Join \(i,j\) by an edge when \(q_{ij}\ne0\). Fix a generic \(x_i\) on an edge. The image of \(x_j\mapsto q_{ij}\) has dimension three by the rank just proved. For a rank-three \(v_{ij}\), generic \(u_i(x_i)\) lies outside its image, and for rank four wedging kills one direction. The image is therefore the full maximal space of bivectors with common line \(k u_i(x_i)\), in the coordinates of \(i\). Seen from \(j\) the image is the maximal space with common line \(k v_{ji}(x_i)\), in the coordinates of \(j\). The two types of maximal spaces are distinct: the planes through a fixed line are not all contained in a fixed three-space. Hence both vertices use the same primal or dual space, and their common lines agree generically. It follows that \(v_{ji}=c_{ji}u_i\) for a nonzero constant. For instance the coordinates of the surjective linear map \(u_i\) have gcd one, so a rational proportionality multiplier has constant denominator and degree zero. Reversing the endpoints gives
\[
 q_{ij}=c_{ij}\,u_i(x_i)\wedge u_j(x_j)
\tag{2}
\]
with consistent choice of primal or dual on each connected component.

An isolated vertex makes \(F=0\). If all four vertices have the same type, the Pfaffian of the sum in (2) is a scalar multiple of the determinant of the four vectors \(u_i(x_i)\). Each edge individually has zero Pfaffian, intersecting edges pair to zero, and disjoint edges pair to a signed determinant. For the alternating form \(\omega(e_1,e_2)=\omega(e_3,e_4)=1\) with the other independent entries zero, the four-vector determinant is
\[
 \omega_{12}\omega_{34}-\omega_{13}\omega_{24}+\omega_{14}\omega_{23},\qquad
 \omega_{ij}=\omega(u_i,u_j).
\]
These are three partition products in every characteristic. If both types occur there must be two isolated edges forming a matching. The primal bivector \(u\wedge v\) paired against the dual bivector \(h\wedge j\) evaluates, up to a constant, to \(h(u)j(v)-j(u)h(v)\), giving two products. This exhausts the possibilities and proves the theorem.

## What changes with internal terms

There is also a case with unrestricted internal terms on one block. Suppose \(x\) is that block, the other three have no internal terms, and the coefficient vectors of the vector-valued quadric \(C(t)=q(0,t)\) span at most three dimensions. Then \(\operatorname{pr}(F)\le3\). Indeed, comparison in degree one in \(x\) still gives exactly \(F=b(M(t)x,C(t))\). Choose a basis of the coefficient span of \(C\). Its coordinates are sums of bilinears between pairs of the three other blocks, while their partners are bilinear in \(x,t\). The designated-block theorem applies directly. This requires neither isotropy of the entire coefficient span nor a bound on the rank of \(M\).

If \(q=A(x)+M(t)x+C(t)\) has a pure quadratic component on block \(x\), the coefficient identity becomes \(Q(M(t)x)=-b(A(x),C(t))\). In particular deleting the four pure components need not preserve the Pfaffian. For example the identity \(x^2 yz-(xy)(xz)=0\) leaves a nonzero polynomial after its pure component is deleted. This invalidates the direct reduction of unrestricted strength three to the theorem. The [strength-two and linear-factor results](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/StrengthPartitionRank/StrengthTwoMultilinearForms.md) and the [original question](https://arxiv.org/html/2607.21015v1#S6) give the surrounding scope. This is a written proof.
