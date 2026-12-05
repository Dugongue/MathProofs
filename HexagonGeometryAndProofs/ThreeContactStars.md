# Three contact stars and fat points

**Theorem.** Let \(n\ge2\) and let \(r_1,r_2,r_3\ge n\). For a general collection of three disjoint root sets of these sizes, the union of the three degree-\(n\) root-subset configurations in \(\mathbb P^n\) has the same Hilbert function as three noncollinear fat points of respective multiplicities \(r_1-n+1,r_2-n+1,r_3-n+1\). In characteristic zero the root-subset configurations are contact stars on one rational normal curve. The conclusion holds over arbitrary characteristic for the evaluation-hyperplane construction, with generality interpreted over an algebraic closure.

More generally, for any three choices of root sets the formula below computes the Hilbert function using a single triple-intersection dimension in a univariate evaluation space. This separates the general-fat-point correspondence from special incidences. For \(n=2\), it gives the three-star case of Conjecture 4.8 of Carlini–Catalisano–Favacchio–Guardo for general arrangements. The theorem applies in all higher dimensions and also gives a formula at special arrangements. [Carlini–Catalisano–Favacchio–Guardo, Conjecture 4.8](https://arxiv.org/pdf/2102.05128#page=14) · [Graham, Section 3](https://hexagonmath.org/pdf/2612.00438v1#page=3)

## An exterior-power formula for arbitrary triples

Let \(U_1,U_2,U_3\) be subspaces of \(V\), and write
\[
a_i=\dim U_i,\qquad d_{ij}=\dim(U_i\cap U_j),\qquad
h=\dim(U_1\cap U_2\cap U_3),\qquad v=\dim(U_1+U_2+U_3).
\]
Set \(\tau=a_1+a_2+a_3-d_{12}-d_{13}-d_{23}+h-v\). For any \(n\ge1\),
\[
\dim\!\left(\wedge^n U_1+\wedge^n U_2+\wedge^n U_3\right)
=\sum_i\binom{a_i}{n}-\sum_{i<j}\binom{d_{ij}}{n}
+\binom h n-\tau\binom h{n-1}. \tag{1}
\]

Here is a decomposition proof. Split off the common intersection by projecting onto it. All three \(U_i\) split under that projection. In the remaining space the triple intersection is zero. Next project onto \(U_1\cap U_2\) along a complement containing \(U_3\), which is possible since their intersection is zero. Again all \(U_i\) split. This projection also kills \(U_1\cap U_3\) and \(U_2\cap U_3\). Repeat for the remaining two pair intersections. We are left with pairwise disjoint \(U_i\). The two projections from \(U_3\cap(U_1+U_2)\) into \(U_1\) and \(U_2\) are injective, since \(U_3\cap U_i=0\) for \(i=1,2\). Choose bases \(e_i,f_i\) of their images so that the corresponding basis of the intersection with \(U_3\) is \(e_i+f_i\). Complete these bases inside the three subspaces. The complement of \(U_3\cap(U_1+U_2)\) in \(U_3\) is disjoint from \(U_1+U_2\). Extending to an ambient basis gives the following decomposition:

- Individual coordinate lines, each lying in the subspaces specified by its membership set.
- One summand \(A\oplus B\) with subspaces \(A,B,\{a+Ta:a\in A\}\), where \(T:A\to B\) is an isomorphism.

Counting dimensions shows \(\dim A=\dim B=\tau\). In particular \(\tau\ge0\).

In an exterior power, decompose by the subset of individual coordinate lines chosen and by the number \(j\) of remaining factors from \(A\oplus B\). In a summand with no remaining factor, the rank is ordinary inclusion–exclusion on the chosen coordinate lines. If \(j>0\), the side spaces from \(A\oplus B\) both have zero pairwise intersections, and so do the first and third or second and third spaces. For \(j\ge2\) all three are jointly independent. In fact the component in \(\wedge^{j-1}A\otimes B\) of a wedge from the graph of \(T\) is the map which sums the \(j\) possibilities for the single \(B\)-slot. It is injective from \(\wedge^j A\): in paired bases of \(A,B\), the mixed terms of distinct increasing \(j\)-subsets have disjoint support, and each basis wedge has a mixed coefficient \(1\) or \(-1\). This holds in characteristic two. For \(j=1\), with all three side spaces selected there is a deficit of \(\tau\) from the sum of their dimensions. When only one or two are selected there is no deficit. All three side spaces can occur together in such a summand exactly when all \(n-1\) chosen individual coordinate lines lie in \(U_1\cap U_2\cap U_3\). There are \(\binom h{n-1}\) choices. This proves (1).

## Applying the formula to arbitrary contacts

Put \(E=d+n\) for the degree \(d\) under consideration, and let \(U_i\subset K[z]_{<E}^*\) be the spans of evaluations at the roots of the three sets \(T_i\). Using the same determinant isomorphism as for two stars, the left side of (1) is the Hilbert function of their union. In this application
\[
a_i=\min(E,r_i),\quad
d_{ij}=a_i+a_j-\min(E,|T_i\cup T_j|),\quad
v=\min(E,|T_1\cup T_2\cup T_3|).
\]
The remaining parameter \(h\) is \(E\) minus the dimension of the sum of the three annihilator spaces \(U_i^\perp\). An element of the \(i\)-th annihilator is a polynomial of degree \(<E\) divisible by the root polynomial \(P_i=\prod_{t\in T_i}(z-t)\). Thus \(h\) is determined by the rank of the map adding the three polynomial multiples. This gives a degree-by-degree formula even when some roots are shared. [Determinant isomorphism](TwoContactStars.md)

## Generic rank and comparison with fat points

Assume the three sets are pairwise disjoint. If some \(r_i\ge E\), then \(U_i=K[z]_{<E}^*\), the Hilbert function is already \(\binom E n\), and the corresponding fat point on its own imposes all the conditions of this degree. Suppose now \(r_i<E\) for every \(i\). For a general choice of the root polynomials,
\[
h=\max(0,r_1+r_2+r_3-2E). \tag{2}
\]
To verify maximal rank in this calculation, homogenize every polynomial in two variables, so the ambient degree is \(E-1\). A degree-\(r_i\) monomial choice for \(P_i\) gives a consecutive interval of \(E-r_i\) monomials in the image \(P_i K[z_0,z_1]_{E-1-r_i}\). The interval's starting index can be any integer from 0 through \(r_i\), by varying the exponent of \(z_1\) in \(P_i\). These three intervals can be chosen to cover \(\min(E,\sum_i(E-r_i))\) monomials. Add intervals after the current covered prefix whenever they fit, and place the next interval at the right endpoint of the ambient list when it would overrun. In the latter case it overlaps the prefix and completes the list. This proves maximal rank for a specialization. The nonvanishing rank minor defines a nonempty open. Transforming the degree-\(r_i\) binary forms back to monic squarefree forms with disjoint roots is valid on the intersection with a second nonempty open of the irreducible parameter space. Since the total number of points is finite, one obtains an open for all degrees at once: once \(E\ge r_1+r_2+r_3\), all root evaluation vectors together are independent and the result has saturated.

Put \(R=r_1+r_2+r_3\). If \(h>0\) then \(R>2E\), every pair has \(r_i+r_j>E\), and (2) gives
\[
\tau=R-(2R-3E)+(R-2E)-E=0.
\]
If \(h=0\) then \(\binom h{n-1}=0\) since \(n\ge2\). Thus the last term of (1) vanishes for a general arrangement. The Hilbert function in the unsaturated single-star case is
\[
\sum_i\binom{r_i}{n}
-\sum_{i<j}\binom{r_i+r_j-E}{n}
+\binom{R-2E}{n}, \tag{3}
\]
where a top index less than \(n\) gives zero.

Move three noncollinear fat points to the first three coordinate points of \(\mathbb P^n\). In degree \(d\), the monomials excluded by the ideal of the \(i\)-th fat point are exactly those with exponent of its own coordinate at least \(d-(r_i-n+1)+1=E-r_i\). The Hilbert function of the union counts the union of these three monomial sets. For any \(k\) of the sets, the intersection is counted by subtracting the \(k\) exponent lower bounds and distributing the remaining degree over \(n+1\) variables. Its size is \(\binom{\sum_{\text{chosen }i}r_i-(k-1)E}{n}\), using zero when no monomial survives. Inclusion–exclusion gives (3). This proves the theorem.

## A special arrangement

The generality qualifier affects the answer even for three triangles in the plane. Over any infinite field of characteristic different from 3, choose three distinct nonzero scalars \(b_i\) for which \(z^3-b_i\) splits, or work over an algebraic closure. For a root \(t\) of one of these cubics, the polynomial obtained by deleting \(t\) is \(z^2+tz+t^2\). Thus all nine points lie on the nonsingular conic \(c_0c_2=c_1^2\) in coefficient coordinates. Three noncollinear double points have Hilbert function 6 in degree two, whereas these nine points have Hilbert function 5. Formula (1) recovers the drop: at \(E=4\) the three root cubics span a pencil, so \(h=2,\tau=1\) and \(9-3+1-2=5\). The two-star theorem holds for every disjoint arrangement. The three-star correspondence requires a generality hypothesis.

