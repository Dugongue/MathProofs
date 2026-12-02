# Complexity of extension for homogeneous cup polynomials

Fix \(m\ge2\), \(r\ge1\), \(d\ge2\), \(R=\mathbb Z/m\), and \(D=2d\). Let \(G\) be a finitely generated abelian group with a fixed surjection \(G\to R^r\). Let \(u_i\in H^2(K(G,2);R)\) be the coordinate classes. For a homogeneous polynomial \(F\in R[U_1,\ldots,U_r]\) of degree \(d\), put
\[
 P_F=\operatorname{hofib}\bigl(K(G,2)\xrightarrow{\,F(u_1,\ldots,u_r)\,} K(R,D)\bigr).
\]
Fix a finite simplicial target \(Y\) with a \(D\)-connected comparison \(Y\to P_F\). One can use a finite \(D\)-skeleton of a finite-type CW model for \(P_F\) and a finite simplicial replacement.

**Theorem.** Relative extension of a prescribed simplicial map \(A\to Y\) is in P on finite simplicial pairs of dimension at most \(D-1\). For pairs of dimension at most \(D\) it is in P if \(F(U+V)=F(U)+F(V)\) as a polynomial identity over \(R\), and NP-complete otherwise. Hardness holds for simply connected sources and one fixed prescribed map from a finite wedge of two-spheres.

Formal additivity is an explicit test. It is equivalent to \(F=\sum_i c_i U_i^d\) with \(c_i\binom dj=0\) in \(R\) for \(0<j<d\). The test concerns polynomial identities, including polynomial data that may vanish as a function on \(R^r\). The result extends the single-power classification. [Earlier classification](https://github.com/Dugongue/MathProofs/blob/9e73e76/ManinExtensionComplexity/PrimitivePostnikovComplexity.md)

## Algorithms

Extension through dimension \(D\) transfers across the \(D\)-connected comparison by relative obstruction theory. The fiber of \(P_F\to K(G,2)\) is \(K(R,D-1)\), so below dimension \(D\) extension only requires solving the degree-two cocycle equations. In dimension \(D\) use the cocycle model of \(K(G,2)\) and Alexander–Whitney products. A map into the homotopy fiber is represented by a \(G\)-valued two-cocycle \(b\) and an \(R\)-valued \((D-1)\)-cochain \(h\) with \(\delta h=k(b)\), where \(k\) evaluates \(F\) on the reductions of \(b\). Choose a fixed simplicial representative of the comparison into the Kan homotopy-fiber model. Composition with the boundary input supplies the prescribed cochains. For NP membership, guess the reduction of \(b\) to \(R^r\). Check linearly that it lifts to a cocycle with the exact boundary, and that the computed \(k(b)\) has a primitive with the prescribed boundary. These are polynomial bit-time integer and modular linear problems. [Hatcher, obstruction theory](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf) · [Kannan–Bachem](https://doi.org/10.1137/0208040)

If \(F\) is formally additive, the invariant is primitive in cohomology. Its additive difference as a cocycle on \(K(G,2)^2\) vanishes on the axes and has zero absolute class. Its relative class is also zero because restriction to the axes is surjective in degree \(D-1>0\), using the two projections. Thus, if \(b_0\) is a chosen cocycle extension and \(\widetilde h\) a cochain extension, the obstruction for \(b=b_0+z\) is
\[
 [k(b_0)-\delta\widetilde h]+[k(z)]\in H^D(X,A;R).
\]
The same identity on two relative cocycles proves that \(z\mapsto[k(z)]\) is additive. Compute generators of the relative cocycle group, evaluate this map on them, and solve a linear system to cancel the constant obstruction. This proves the polynomial branch.

## Extracting a prime-field pairing

Suppose \(F\) is not additive. Let \(s\ge2\) be the largest number of vector blocks for which \(F(U_1+\cdots+U_s)\) has a nonzero monomial using all blocks. Select a nonzero component \(T\) of positive block multidegree \((a_1,\ldots,a_s)\), \(\sum a_i=d\). It is the coefficient of \(t_1^{a_1}\cdots t_s^{a_s}\) in \(F(\sum t_i v_i)\).

Splitting any block into two independent blocks shows that the additivity difference is zero, since all its monomials would use \(s+1\) blocks. Splitting each block into its coordinate axes then writes \(T\) as a sum of monomials with one coordinate raised to degree \(a_i\) in each block. Thus one tuple of coordinate unit vectors has nonzero evaluation. Evaluation is \(R\)-multilinear because an additive map between modules over the cyclic ring \(\mathbb Z/m\) is automatically \(R\)-linear. Fix the last \(s-2\) vectors at their values from a nonzero evaluation. This gives a nonzero bilinear pairing \(B\). If its values generate a subgroup of \(R\) of order \(n>1\), take a prime \(p\mid n\) and use \((n/p)B\). Its values generate the subgroup of order \(p\), so after identification with \(\mathbb F_p\) the scaled pairing factors through a nonzero bilinear pairing \(b\) on \(\mathbb F_p^r\).

## Realizing pairing tests by attaching maps

Use one based two-sphere for each vector variable and fixed sphere copies for constants. Map the constant spheres to chosen preimages in \(\pi_2(Y)\cong G\). For a test of \(T\), use \(Q=\prod_{i=1}^s\mathbb{CP}^{a_i}\). Attach its proper product CW skeleton to the lower complex along the two-sphere axes. Use distinct sphere copies for the slots of a test. The additional cells have dimension at least four and at most \(D-2\). Thus every assignment in \(G\) to the spheres respecting the marks extends to \(K(G,2)\) on the lower complex, and it lifts into \(P_F\) there because the lift obstruction is in degree \(D\).

The remaining top attaching sphere gives an element of \(\pi_{D-1}(P_F)\cong R\). It is \(T(v_1,\ldots,v_s)\), up to the common choice of orientation. To compute it extend the base map over the top cell, and use that the \(j\)-th coordinate class on \(Q\) becomes \(\sum_i (v_i)_j t_i\) where \(t_i\) is the projective generator. Evaluation of \(F\) on the top class extracts the desired coefficient. The evaluation agrees with the relative obstruction since the proper skeleton has dimension at most \(D-2\), and the fiber exact sequence identifies this obstruction with the attaching-sphere class. The sum of a fixed number of based attaching maps imposes the corresponding linear combination of tests, using degree maps for fixed coefficients. The projective pieces and the sphere axes can be triangulated together. For each fixed top attachment use a simplicial mapping cylinder and cone of the attaching sphere. The finite menu of pieces gives polynomial output size with source dimension \(D\). [Attaching-map encoding](https://arxiv.org/pdf/1302.2370)

## Encoding Boolean circuits

Choose \(u,v\) with \(b(u,v)=1\). For each wire \(w\) introduce separate left and right vectors \(L_w,R_w\), with pairing equations
\[
 b(L_w,v)=b(u,R_w)=w,\qquad
 b(L_w,e_j)=b(u,e_j)b(L_w,v)\quad(1\le j\le r).
\]
Here \(w\) abbreviates the common pairing value and the \(e_j\) are marked basis vectors. The row equations imply \(b(L_x,R_y)=xy\). Every assignment to the scalar wires can be realized by \(L_w=wu\), \(R_w=wv\), and lifted to \(G\). Enforce \(x^2=x\) for input wires, \(xy=z\) for AND, \(x+z=1\) for NOT, and output \(1\). Each equation is implemented as a fixed linear combination of scaled pairing tests. Idempotents over the prime field are exactly \(0,1\), giving a many-one reduction from Boolean circuit satisfiability. The marked maps depend only on the fixed polynomial and pairing. The construction preserves simple connectivity and proves NP-hardness.

The key difference from scalar evaluation is that the projective spaces distinguish formal coefficients. For example \(x^2y+xy^2\) vanishes as a function on \(\mathbb F_2^2\) but has a nonzero mixed component. Likewise \(2x^2y^2\) modulo \(8\) vanishes on coefficientwise reduction modulo \(2\), yet its \((1,1,2)\) component yields a nonzero pairing of order two. This is a written proof. The finite-field arithmetic was separately checked on small examples. [Polarization background](https://arxiv.org/abs/1509.05707)
