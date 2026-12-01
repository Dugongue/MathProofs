# One contraction norm and the product of the three root signs

Let \(k=\mathbb F_3\). Suppose a balanced source tensor has odd side \(n\) and, in one specified mode, its **formal** contraction determinant is
\[
 p_T(u)=c\,N_{E/k}(\ell(u))
\]
with \(E\) a commutative finite étale algebra of dimension \(n\), \(c\ne0\), and \(\ell:U\to E\) a vector-space isomorphism. Equivalently the formal determinant splits over the algebraic closure into \(n\) linearly independent linear forms, up to their scalars. For the converse equivalence, normalize each factor over its Galois orbit by setting its first nonzero raw coefficient equal to one. The normalized forms then give a Frobenius-equivariant linear isomorphism to the product of embedding coordinates, which descends to the asserted étale model.

**Result.** On this source promise a deterministic polynomial-time ordinary-TI oracle algorithm computes the exact three-sign profile against an arbitrary raw target. If \(E\) is a field, **one ordinary decision suffices**. The same calculation in even dimension computes exactly the possible values of the product character. No claim about the contraction determinants in the other modes is needed.

## A calibrated character

Recover the field-algebra coordinates described below on both inputs. Use the same standard models, bases and order of factors of equal degree on both sides, with field isomorphisms computed as in [the field subpencil proof](Field.md). Write \(L_T:E\to U_T\) for the field-algebra-to-raw label frame. It satisfies \(p_T(L_T(x))=p_T(L_T(1))N(x)\). Put
\[
 \omega_T=\det(L_T)\,p_T(L_T(1))\in k^\times.
\]
For any actual transporter \(M_B(fu)g=hM_A(u)\), write \(f=L_B m_a\sigma L_A^{-1}\). Here \(a\in E^\times\) and \(\sigma\) is a \(k\)-algebra automorphism of the common model \(E\). To see this, a similitude of the norm permutes its geometric factor lines by uniqueness of factorization. After division coordinatewise by \(f(1)\) in field-algebra coordinates, it fixes \(1\) and acts only by a permutation of the embedding coordinates. This permutation commutes with Frobenius, hence is a \(k\)-algebra isomorphism. Equivalently use conjugation on the intrinsic multiplication algebra.

Taking determinants on the label space gives the frame ratio times \(N(a)\det_k\sigma\). Evaluating the slice determinant identity at \(L_A(1)\) gives \(\det h/\det g=p_B(L_B(1))N(a)/p_A(L_A(1))\). The two occurrences of \(N(a)\) cancel over the ternary field. Thus
\[
  \boxed{\det f\,\det g\,\det h=(\omega_B/\omega_A)\det_k\sigma.}
\]
It is essential to compute the pair offset. Computing the abstract sign subgroup of the field automorphisms alone would not supply it.

For \(E\) a field of odd degree, every \(\sigma\) has odd order, hence determinant \(+1\). After ordinary TI accepts, the boxed ratio is the product sign of every transporter. All four triples with this product occur: scalar stabilizers \((sI,tI,stI)\), \(s,t\in k^\times\), give the whole product-positive subgroup when \(n\) is odd. Hence signed feasibility is equality of the two offsets. This also proves choice-independence of the character computation despite independent anchors and independent field isomorphisms.

## A single raw scalar in the odd field case

For a field \(E\) of odd degree, the offset can even be computed on each input independently without putting two fields into a common basis. Choose any nonzero anchor \(u_0\); its contraction is regular. Use the recovered product normalized at \(u_0\), with unit \(u_0\), trace pairing \(B\), and field Frobenius \(F\) given by cubing in that product. Form
\[
 J(x,y)=B(x,(F-F^{-1})y).
\]
The adjoint of \(F\) under trace is \(F^{-1}\), so \(J\) is alternating. Its radical consists of \(F^2\)-fixed vectors, exactly the line \(k u_0\) since the field degree is odd. This holds also when the characteristic divides the degree. Pick any lifts \(v_1,\ldots,v_{n-1}\) of a basis modulo that line. In the original label coordinates compute
\[
 \boxed{\quad I(T)=p_T(u_0)\,
   \frac{\det[\,u_0,v_1,\ldots,v_{n-1}\,]}
        {\operatorname{Pf}\big(J(v_i,v_j)\big)} .\quad}
\]
For \(n=1\) take the empty Pfaffian to be one. Both basis determinants change by the same factor on changing quotient basis; adding multiples of the unit to lifts has no effect. An isomorphism of two normalized fields fixes their units across the pair and preserves \(J\). The determinant on their quotients is the source-to-target Pfaffian ratio. Thus the determinant of this field isomorphism in raw frames is the ratio of the target and source quantities \(\det[\,u_0,v\,]/\operatorname{Pf}(J(v,v))\). An ordinary label transporter is such a field isomorphism followed by multiplication by a unit \(a\). Its determinant gains \(N(a)\); the raw slice determinant identity contains the same multiplier. Hence
\[
              \det f\,\det g\,\det h=I(B)/I(A).
\]
Applying the identity to the identity transporter with independently chosen anchors proves anchor-independence. A reflected matrix vertex leaves the normalized slice traces unchanged and reverses the raw contraction determinant. The formula therefore detects the reflection immediately. It fixes the signed answer after one ordinary TI decision. All arrays are polynomial size; Frobenius and its inverse are obtained by cubing basis vectors and inverting the resulting linear map, and Pfaffians use alternating elimination.

## Finding a rational frame without searching for a rational regular slice

For a field norm, every nonzero rational label is regular and the [trace recovery](Norm.md) directly returns a multiplication table. A product of fields can have many nonunits. First pass to an auxiliary finite extension of cardinality greater than \(n(n-1)\) and \(O(n^2+1)\). On the moment curve \(x(t)=(1,t,\ldots,t^{n-1})\), each nonzero factor rules out at most \(n-1\) values of \(t\). Testing determinants therefore finds an invertible slice in polynomial time. For fixed base field one can construct this logarithmic-degree auxiliary extension by elementary enumeration and irreducibility testing.

Compute the bilinear and trilinear trace forms at that anchor and reconstruct multiplication in its normalized coordinates. The trace proof uses only a product of independent separable factors and works unchanged in the split product over the algebraic closure. In particular the trace pairing is nondegenerate. The subalgebra of endomorphisms consisting of multiplication operators is *independent of the anchor*: replacing \(\ell(x)\) by \(\ell(x)/\ell(x_0)\) merely rescales the list of available multipliers by a unit. Thus over the auxiliary field this algebra is the scalar extension of the base-field algebra \(\ell^{-1}m_E\ell\subseteq\operatorname{End}_k(U)\). Intersect its computed span with base-field matrices by linear equations in extension coordinates. This recovers the full rational multiplication algebra.

Its Frobenius-fixed subalgebra is a product of copies of \(k\), one per simple field. Jointly split the raw label space by the eigenspaces of a basis of that subalgebra, using the three base-field eigenvalues. These are the individual component spaces: their distinct evaluation characters are separated by the fixed subalgebra. Obtain the projections from the resulting direct sum and restrict the recovered algebra to each summand. It acts there by its regular field module. Choose a nonzero rational vector in each summand; using field multiplication on that vector gives the component frame. Their sum is \(L_T(1)\), now a rational regular label. All steps are polynomial in the dense input size, including identification of isomorphic field factors. Given a promised source, one may first ask ordinary TI and proceed only on YES, so the target inherits the promise.

## Which discrete algebra actions are realized?

On products of fields the possible determinants of \(\sigma\) depend on which discrete actions actually lift. To pin one factor action, choose the target factor of the same degree and one of the degree-many field isomorphisms to it. Mark, on the root label vertex, the source and target multiplication operators for the component idempotent and for a field generator supported on that component. Conjugating these two operators correctly imposes the requested action and leaves the component multiplier free. A polynomial list of operator pins fits in a single fixed-signature diagram as the images of a fixed reference-space basis under a map to the root endomorphism space. Force the reference basis by a shift and a fixed cyclic vector. The tensor-system compiler gives ordinary decision queries over the base field. [Tensor systems, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4.Thmtheorem1)

For the given pair fill in a full discrete action greedily using these queries. At each factor the number of candidates is at most the sum of the degrees of all target factors, namely \(n\). Retain only a feasible prefix. A completed action yields \(\det_k\sigma\) directly by its matrix on the common algebra. On the source stabilizer use the chain fixing each successive factor and its entire field action. At every level try every image of the next factor and every field isomorphism to it, with the prefix fixed. Complete each feasible choice by the same search. The corresponding actual cosets have representatives with those discrete actions; the algorithm needs only their discrete matrices. Their determinants together with the next stabilizer's determinants generate the current sign image, by coset coverage. The final kernel acts identically on the algebra. This takes polynomially many feasibility queries and obtains the complete set of attainable values of the boxed character, including its translation for the given pair. For odd \(n\) each attainable product gives all four root triples of that product as above.

The source promise is a real restriction. Trace multiplication at one anchor can be formed on many other tensors, but the proof identifying its algebra across changes of anchor uses the formal norm factorization. A nondegenerate trace matrix at just one point is insufficient to invoke this theorem.
