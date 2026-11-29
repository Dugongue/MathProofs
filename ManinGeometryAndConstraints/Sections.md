# Mixed Euler twisting and undecidable sections

For every odd \(m\ge3\) and even \(s\ge2\), put \(R=2m+s\). There is a fixed smooth bundle \(p:Y\to B=S^{2m}\times S^s\) with fiber \(S^m\times S^m\times S^{R-1}\). Given a finite simplicial complex \(X\) of dimension at most \(R\) and a PL map \(f:X\to B\), deciding whether \(f^*Y\) has a section is recursively enumerable complete. Hardness also holds for closed connected oriented PL input manifolds of fixed dimension \(2R+1\). The last stage of the bundle construction is the sphere bundle of an actual stably trivial real vector bundle. Each fiber is a rational H-space, while the twisting precludes a product of sphere bundles even at the level of rational cohomology over \(B\).

## Fixed geometric realization

Set \(Z=S^{2m}\times S^m\times S^m\) and \(P=S^s\times Z=B\times S^m\times S^m\). Let \(a,c,u,v\) be the integral orientation classes of the \(2m,s,m,m\) factors. There are maps \(q_1,q_2:Z\to S^{2m}\) pulling the orientation back to \(a\) and \(uv\). Use projection for \(q_1\) and the smash quotient \(S^m\times S^m\to S^m\wedge S^m\) for \(q_2\).

Collapse \(S^s\vee Z\) in \(P\) to obtain \(\Sigma^s Z\). Pinch the suspension to a wedge of two copies, apply \(\Sigma^s q_1\) and \(\Sigma^s q_2\), and fold the target spheres. The resulting \(h:P\to S^R\) pulls the orientation back to \(c(a+uv)\) by naturality and additivity of suspension. Choose a smooth representative and set \(\xi=h^*TS^R\), \(Y=S(\xi)\), \(p:S(\xi)\to P\to B\). Then \(\xi\oplus\mathbb R\) is trivial and \(e(\xi)=2c(a+uv)\). The factor two is the Euler number of the even sphere.

Over any \(b\in B\), the restriction of \(h\) to the two \(m\)-sphere factors is nullhomotopic. In the unsmoothed construction, deform the \(S^s\)-coordinate of \(b\) to its basepoint, where the quotient map is constant. Thus the restricted vector bundle is trivial and that fiber of \(p\) is a product. The composite is a proper smooth submersion, so Ehresmann's theorem gives smooth local triviality.

## Exact section criterion

A first-stage lift of \(f\) is a pair \(x,y:X\to S^m\). Write \(a_f=f^*a\), \(c_f=f^*c\), and \(\bar x,\bar y\) for the pulled-back degree-\(m\) orientation classes. For \(\dim X\le R\), the first obstruction to a unit section of the pulled-back oriented rank-\(R\) bundle is its Euler class. Its fiber is \((R-2)\)-connected and there are no cells above dimension \(R\), so vanishing is sufficient. Consequently
\[
 f\text{ lifts to }Y\quad\Longleftrightarrow\quad
 \exists x,y:X\to S^m,\qquad 2c_f(a_f+\bar x\bar y)=0\ \text{in }H^R(X;\mathbb Z).
\]
In particular, if multiplication by \(c_f\) kills every product of degree-\(m\) classes, the necessary and sufficient condition is \(2c_fa_f=0\), with constant \(x,y\) sufficing.

## Computable reduction

Use the undecidable integer systems
\[
 \sum_{i<j}A^{(q)}_{ij}(x_i y_j-x_j y_i)=b_q.
\]
Solvability is recursively enumerable complete by the computable reduction in Čadek et al. from Diophantine solvability and the Davis–Putnam–Robinson–Matiyasevich theorem. [Čadek et al., Lemma 2.1](https://arxiv.org/abs/1302.2370), [Matiyasevich, Diophantine Representation of Enumerable Predicates](https://doi.org/10.1070/IM1971v005n01ABEH001004).

Form \(X_0\) from a wedge of variable \(m\)-spheres with inclusions \(i_j\). Attach a \(2m\)-cell per equation by \(2\sum_{i<j}A^{(q)}_{ij}[i_i,i_j]\). For odd \(m\), the Whitehead square of the identity of \(S^m\) is killed by two, by graded symmetry. Thus assigning any integer degrees to the wedge spheres kills every doubled attaching map and extends to \(X_0\). This argument applies independently to both sphere maps.

Let \(t_i\) and \(e_q^*\) be dual classes for the \(m\)-sphere and \(2m\)-cell bases. For \(i<j\), \(t_it_j=\sum_q2A^{(q)}_{ij}e_q^*\). To verify the coefficient, project the wedge to its \(i,j\) summands. Each projected attaching map is \(2A^{(q)}_{ij}\) times the product attaching map of \(S^m\times S^m\). Extend the wedge projection to the product by mapping each cell with this relative degree, using an attaching homotopy and then the top-cell characteristic map. Pullback of the product orientation gives the formula. Odd degree and torsion-free \(H^{2m}(X_0;\mathbb Z)\) give \(t_i^2=0\) and \(t_jt_i=-t_it_j\).

Collapse the wedge and define \(f_0:X_0\to S^{2m}\) by degree \(-2b_q\) on the quotient sphere of cell \(q\). Let \(X=X_0\times S^s\) and \(f=f_0\times\operatorname{id}\). This has an effective PL model of dimension \(R\) using simplicial attaching maps and mapping cylinders. Maps and cup calculations transport across the model equivalences. [Čadek et al., Sections 4 and 6](https://arxiv.org/abs/1302.2370).

Künneth gives \(H^m(X;\mathbb Z)=H^m(X_0;\mathbb Z)\) since \(m\) is odd and \(s\) even. Every pair of sphere maps gives degree vectors and every such pair of vectors is realized by maps pulled back from \(X_0\). In the basis \(e_q^*c_f\) of \(H^R(X;\mathbb Z)\), the Euler class has coefficients \(4(\sum_{i<j}A^{(q)}_{ij}(x_i y_j-x_j y_i)-b_q)\). The groups are free in the displayed degrees, so the section criterion is exactly integer solvability. For semidecision on all inputs of dimension at most \(R\), enumerate sphere maps on subdivisions and evaluate the integral Euler criterion. Simplicial approximation guarantees eventual success on every positive instance.

For the closed PL version, embed the finite \(R\)-complex in \(\mathbb R^{2R+1}\) by affine general position. Take its computable derived regular neighborhood \(N\), which collapses onto \(X\). Double \(N\) along its boundary and compose folding with a PL retraction to obtain \(r:D(N)\to X\) restricting to the identity on \(X\). The closed connected oriented double has dimension \(2R+1\), and \(f\circ r\) lifts exactly when \(f\) lifts. Restrict or compose a lift to prove the two directions. [Hudson and Zeeman, On Regular Neighbourhoods](https://www.lms.ac.uk/sites/default/files/1964%20On%20Regular%20Neighbourhoods.pdf).

## Intrinsic twisting

The Gysin sequence of \(S(\xi)\to P\) gives \(H^m(Y;\mathbb Q)=\langle U,V\rangle\), the pullbacks of \(u,v\), since \(m<R-1\). Its degree-\(R\) pullback kernel is exactly the span of \(c(a+uv)\). Since \(ac,cuv\) are independent Künneth products on \(P\),
\[
 p^*(ac)\ne0,\qquad p^*c\,UV=-p^*(ac)\ne0 .
\]
Changing the basis \(U,V\) scales \(UV\) by a nonzero factor.

For a fiber product of oriented sphere bundles of dimensions \(m,m,R-1\) over \(B\), degree-\(m\) cohomology can have rational rank two only if both degree-\((m+1)\) Euler classes vanish rationally. Indeed the two degree-\(m\) fiber generators transgress to these classes and \(H^m(B;\mathbb Q)=0\). The last Euler class is a multiple of \(ac\). A nonzero multiple forces \(ac\) to pull back to zero, since the pulled-back last bundle has a section. If all three Euler classes vanish rationally, the Gysin sequence lifts all three fiber generators, and their products give a Leray–Hirsch basis over the base. Then the analogues of \(p^*(ac)\) and \(p^*c\,UV\) are independent. This proves there is no isomorphism over \(H^*(B;\mathbb Q)\) to the rational cohomology ring of such a fiber product.

## Attribution and checks

The current version of Manin's paper provides the mixed Euler-term counterexample in the case \(m=3,s=2\) and identifies the limitation of reasoning from the fiber's rational H-space type. The additions here are the explicit stably trivial vector-bundle realization, uniform odd-sphere family, exact obstruction formula, closed PL input version, and cohomological distinction from products. The theorem concerns sections of the fixed composite bundle. The Euler criterion for its final vector-bundle stage uses the stated dimension bound. [Manin, current version, Section 1.4 and Example 1.3](https://arxiv.org/html/2007.10632#S1.SS4).

An exact arithmetic control compared 1,915 cup pairings and Euler coefficients on 420 degree assignments, with 214 zero outcomes and 206 nonzero outcomes. It checked the factor four and skew sign in 14 ms. The geometric and topological arguments above are written proofs without a Lean kernel check.
