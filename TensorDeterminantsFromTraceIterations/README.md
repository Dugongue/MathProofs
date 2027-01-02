# Recovering three tensor determinants from iterated trace contractions

These are informal proofs for three independent changes of variables. All reductions are deterministic, polynomial-time and many-one. The field $k=\mathbb F_q$ is given explicitly. We use the trilinear convention
$$
 T(x,y,z)=y^t A(x)z,\qquad g^t A'(fx)h=A(x).
$$
The three axes have the same odd dimension $n$. The conditions below give reductions to ordinary tensor isomorphism over the same field, including when $n$ is not coprime to $q-1$.

* The theorem below recovers an entire determinant coset by a trace construction and one ordinary comparison. It allows a singular first alternating form.
* [Graph cubes](Graphs.md) gives recovery from unmarked coordinates, an exact count and a graph-isomorphism equivalence in fixed characteristic. Over the ternary field the construction permits every sufficiently large odd side relative to the input size, in particular prime sides. The first alternating form fails throughout the indicated hard family.
* [Separate images of forms](FilteredForms.md) gives a different ternary reduction. It permits exponentially many simultaneous tuple images, with no need to enumerate them.

These results leave [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) open. A reduction on a family of prime-sided cubes does not suffice for the [unrestricted prime-side formulation](../TensorDeterminantsOnCubes/Products.md).

## 1. Intrinsic data

Assume that $A$ is injective and that a line $L$ and complementary hyperplane $R$ of the first space are transported by all comparisons. They may be marked, or recovered in polynomial time. Take any nonzero $x_0\in L$ and suppose $A_0=A(x_0)$ is invertible. Choose a basis $u_1,\ldots,u_{n-1}$ of $R$ and set
$$
 M(u)=A_0^{-1} A(u),\qquad a=\det A_0,\qquad b=\det[x_0,u_1,\ldots,u_{n-1}].
$$
Define $Q(u,v)=\operatorname{tr}(M(u)M(v))$ on $R$, and assume that it is nondegenerate. No nondegeneracy on the full slice space is required. Let $u^i$ be the trace-dual basis and define
$$
 C_0=I,\qquad C_{j+1}=\sum_i M(u_i) C_j M(u^i),\qquad
 \omega_j(u,v)=\operatorname{tr}\big(C_j[M(u),M(v)]\big).
$$
The iteration uses the inverse trace tensor, so it is basis independent. The forms are alternating also in characteristic two. The first step is the quadratic Casimir contraction followed by the trace of a commutator. The later steps insert the preceding matrix between the dual factors.

Take the polynomial
$$
 p_T(t)=\operatorname{Pf}\left(\sum_{j=1}^{n^2}t^{j-1}\omega_j\right)
$$
in the displayed basis of $R$. Assume it is **formally nonzero**. In particular, the test need not succeed at any scalar in $k$. Any common polynomial length bound on the two sides can be used in place of $n^2$. The proof only requires a nonzero polynomial for the prescribed length.

## 2. Determinant identity

Write primes for the corresponding target choices. Every comparison has $fx_0=\lambda x'_0$. Let $P$ denote the matrix of $\lambda^{-1}f|_R$ in the chosen bases. Direct substitution gives
$$
 M'(\lambda^{-1}fu)=hM(u)h^{-1},\qquad
 \det g\det h=\lambda^{-n}a/a'.
$$
The normalized map therefore carries the trace pairing to its counterpart. Induction gives $C'_j=h C_j h^{-1}$ and $\omega_j=P^t\omega'_j P$ in matrix notation. Pfaffian congruence gives $p_T=\det(P)p_{T'}$.

Reject if the two polynomials are not proportional. Otherwise compute the constant quotient and put
$$
 D=\frac{b'}{b}\frac{p_T}{p_{T'}},\qquad E=\frac{a}{a'}.
$$
Every comparison satisfies
$$
 \det f=D\lambda^n,\qquad
 \det g\det h=E\lambda^{-n},\qquad
 (\det f)(\det g)(\det h)=DE. \tag{1}
$$
In particular the product test equals ordinary comparison conjoined with $DE=1$. Changing any of the auxiliary choices leaves this criterion unchanged on comparable pairs by (1). If $\gcd(n,q-1)=1$, scalar rescaling of the three maps with product one makes this also a full special-linear test.

## 3. The exact coset without coprimality

Assume additionally that for the normalized target family $M'(R')$ its common kernel contains a vector outside the sum of its images. This condition is checked by linear algebra. It gives a one-dimensional direct summand with zero action. Indeed take such a vector and a complementary hyperplane containing all images. Arbitrary scaling on the line and identity on the hyperplane commute with every matrix of the family.

**Theorem.** Under these assumptions the determinant set is empty if ordinary comparison fails. If it succeeds the set is exactly
$$
 \left\{\left(Ds,\frac{E}{sc},c\right):
           s\in(k^\times)^n,\ c\in k^\times\right\}. \tag{2}
$$
For this statement the only marks allowed in addition to the trilinear tensor are $L,R$ as subspaces, or transported data imposing no extra restrictions. In particular a chosen vector of $L$ is not pinned.

To prove attainability start with an arbitrary comparison. Rescaling $f$ by any nonzero scalar and $g$ by its inverse realizes any required $\lambda$, without changing $h$. Then postcompose on the third axis with a commuting target matrix $H$ of arbitrary determinant as just constructed. On the second axis use the unique map $G$ satisfying $G^t A'_0 H=A'_0$. Commutation forces $G^t A'(x) H=A'(x)$ for every $x$, and $\det G=(\det H)^{-1}$. The first axis is unchanged. This proves (2).

For prescribed determinants $(u,v,w)$ it is enough to test
$$
 uvw=DE,\qquad (u/D)^{(q-1)/\gcd(n,q-1)}=1
$$
and ordinary comparison. In particular there is no root extraction. When $u=v=w=1$, the second test checks the power class of $D$ even when the product is already one. For a first-axis constraint alone only the power test and ordinary comparison are needed.

The polynomial computation is uniform in the bit length of the field. The Pfaffian degree is at most $(n-1)(n^2-1)/2$. To interpolate, use the base field if it has enough points, and otherwise use an extension larger than the degree. In the second case the required extension has polynomial cardinality, so one may find its defining polynomial by exhaustive monic search and irreducibility testing. Scalar Pfaffians follow by paired elimination with row and column swaps, valid in characteristic two as well. A failed condition on the requested determinants is represented by a fixed negative ordinary instance. The positive branch outputs the ordinary pair, compiling named data if needed.

## 4. Scope

For fixed $k$ the examples in [Graph cubes](Graphs.md) include a recognizable family on which testing all three prescribed determinants is as hard as graph isomorphism under many-one reductions. The diagonal copy of $I$ in that construction has a specific purpose. It links the two coordinate actions, so the determinant on the other slices is controlled by conjugation. The examples have a large inactive subspace. They do not establish this criterion for general scalar-stabilizer tensors.
