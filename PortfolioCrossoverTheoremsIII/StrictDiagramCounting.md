# Exact determinant-constrained isomorphism of finite-field linear diagrams

**Theorem.** Consider an arbitrary finite directed diagram with labelled vertices and arrows. At each vertex let the two input representations assign finite-dimensional vector spaces over the same explicitly presented finite field \(k=\mathbb F_q\), and supply each arrow as a matrix. Given a nonzero determinant target at every vertex, the number of representation isomorphisms attaining those targets is computable in deterministic polynomial bit time. The numbers of vertices and arrows, all vertex dimensions, and the field may vary. One can also count all ordinary isomorphisms and compute the order of the image of the vertex determinant map. No polynomial factorization, discrete logarithm, or extraction of constrained witnesses is needed.

Equivalently, this is a polynomial-time algorithm for exact strict transporter counts under any specified product of special linear vertex groups, with optional independent nonunit determinant targets rejected. The graph labels are fixed. Global arrow basis changes form a different action.

The method extracts the determinant character of the unit group of a finite-dimensional endomorphism algebra without finding the simple algebra factors individually. It uses their sizes and their multiplicity vectors across the vertex spaces. The composition of these data with field norms gives a small-integer exponent matrix even when the multiplicities vanish in the coefficient field.

## 1. The strict endomorphism algebra and its radical

Incompatible vertex dimensions force count zero. A zero-dimensional vertex has only determinant 1 and otherwise contributes no choice. Solve the ordinary strict isomorphism problem and, on a positive answer, produce one isomorphism \(g\). This uses constructive simultaneous conjugacy over finite fields, applied to the two block matrix tuples on the direct sum of vertex spaces. Use each arrow as its single off-diagonal block between the indicated spaces, or its diagonal block for a loop. Include the vertex projections to force a prospective conjugator to act vertexwise. The empty total-space case is immediate. [Chistov–Ivanyos–Karpinski, *Polynomial-time algorithms for modules over finite-dimensional algebras*, Theorem 2](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf)

Let \(E=\operatorname{End}(A)\) be the source strict endomorphism algebra. Compute a basis by the arrow equations and multiply componentwise to obtain structure constants. It acts faithfully on \(V=\bigoplus_v V_v\), the total vertex space. Compute its Jacobson radical \(J\) by the characteristic-coefficient radical algorithm. The following is its form for a faithful action. Let \(p=\operatorname{char}k\). Geometrically let \(\nu_i\) be the composition multiplicities on \(V\) of the simple factors of \(E/J\). Every factor occurs. Otherwise a nonzero idempotent from the absent factor could be lifted to an idempotent acting trivially on all composition factors and hence nilpotently on \(V\), contradicting faithfulness.

Starting at \(I_0=E\), let \(I_\ell\) be the preimage of the factors with \(p^\ell\mid\nu_i\). For \(x\in I_\ell\), the coefficient of \(T^{p^\ell}\) in \(\det(1+Tx|_V)\) is
\[
 \left(\sum_i(\nu_i/p^\ell)\operatorname{tr}(x_i)\right)^{p^\ell},
\]
where the sum is over these factors and \(x_i\) is the simple matrix image. Indeed the determinant is a product over the composition factors, and the characteristic-\(p\) Frobenius identity extracts the first possible nonconstant term of each factor with multiplicity divisible by \(p^\ell\). Inverse Frobenius over \(k\) gives the linear trace functional with these coefficients. Evaluate it on pairwise products in a basis of \(I_\ell\); the nullspace of the resulting pairing is \(I_{\ell+1}\). This follows over the algebraic closure from the nondegenerate trace pairing on each full matrix factor whose coefficient is nonzero, and descends by linear algebra. As \(\nu_i\le\dim_k V\), the resulting chain reaches \(J\) in polynomial time. This computation uses characteristic polynomials and linear equations, with no polynomial factorization. [Cohen–Ivanyos–Wales, *Finding the radical of an algebra of linear transformations*](https://doi.org/10.1016/S0022-4049(97)00010-8)

## 2. Recover multiplicity profiles through the center

Set \(S=E/J\) and compute its center \(Z\) by commutation equations. As \(k\) is finite, there is an abstract decomposition
\[
 S=\prod_i M_{r_i}(K_i),\qquad
 Z=\prod_i K_i,\qquad K_i=\mathbb F_{q^{d_i}}.
\]
The algorithm does not construct this decomposition. For each vertex, form the \(J\)-adic filtration \(V_v \supset JV_v\supset J^2V_v\supset\cdots\), calculating each subspace as a span of images. Its successive quotients are \(S\)-modules. Write \(M_v\) for their direct sum and compute its action matrices over \(k\). The action on a quotient is independent of the lift from \(S\) because multiplying by \(J\) sends one filtration step into the next. Let \(\mu_{vi}\) be the multiplicity of the simple \(K_i^{r_i}\) in \(M_v\).

For a \(Z\)-module \(M\) given by action matrices over \(k\), its dimensions \(\dim_{K_i}(e_i M)\) for \(i\) grouped by common values can be found without factoring \(Z\). Work over the coefficient algebra \(Z\) and impose
\[
 c\,w=c_{\rm coeff}\, w\qquad(c\text{ in a }k\text{-basis of }Z)
\]
on \(M\otimes_k Z\). Over the component \(K_i\), these equations select the eigenspace of the canonical embedding \(Z\to K_i\). Its dimension over \(K_i\) equals \(\dim_{K_i}(e_i M)\). Indeed for the \(i\)-summand the tensor product \(K_i\otimes_k K_i\) splits as one copy for each \(k\)-embedding of \(K_i\), with exactly one equal to the canonical character. The other field factors contribute no vector to that character. The rank computations are implemented by elimination over \(Z\). Multiplication by a candidate pivot separates its zero and nonzero factors as its kernel and image, computed by \(k\)-linear algebra. On the nonzero part inversion solves one linear system. Branching on genuine zero divisors has at most \(\dim_k Z\) leaves, since each split partitions the field factors. Doing all required tests on the same refining partition remains polynomial.

Apply this to the left regular \(S\)-module \(S\) and to each \(M_v\). The former dimensions are \(r_i^2\) and the latter \(r_i\mu_{vi}\). Integer square roots and division therefore give the profiles \((r_i,(\mu_{vi})_v)\) and a direct factor of \(Z\) for each distinct profile. To count the field degrees within a profile, for each \(1\le d\le\dim_k Z\) quotient its algebra by the ideal generated by \(a^{q^d}-a\) for a \(k\)-basis of the profile algebra. This leaves exactly the factors whose degrees divide \(d\), since the Frobenius condition is linear on the basis and determines whether it holds identically on the factor. Its dimension is the sum of their degrees. Subtract the contributions of proper divisors and divide by \(d\) to recover the number of degree-\(d\) factors. These are arithmetic over the explicit center and integer counts in a polynomial range.

## 3. Determine and count the determinant fibers

The kernel of \(E^\times\to S^\times\) is \(1+J\), of order \(q^{\dim_k J}\), and the map is onto. Every element of the kernel has determinant 1 on every vertex, since \(J\) acts nilpotently there. For a quotient unit represented by \(U_i\in\mathrm{GL}_{r_i}(K_i)\), the determinant on vertex \(v\) is
\[
 \prod_i N_{K_i/k}(\det_{K_i}U_i)^{\mu_{vi}} .
\tag{1}
\]
Compute the determinant on the filtration quotients, and use that restriction of scalars converts a \(K_i\)-determinant to its \(k\)-norm. Each residue group determinant and each finite-field norm are onto. Thus the full image \(H\) of the vertex determinant map is the image of the monomial map on copies of \(k^\times\) whose integer column for component \(i\) is \((\mu_{vi})_v\). Repeated columns can be retained or discarded in image computations.

For each requested target \(\delta_v\), set \(b_v=\delta_v/\det(g_v)\). Ordinary transporters form a right torsor under \(E^\times\), so the prescribed fiber is empty exactly when \(b\notin H\). Decide this by integer Smith form with its unimodular multipliers. Integral column operations make bijective changes of the unit variables and integral row operations make bijective changes of the equations and the target. A nonzero diagonal \(e\) permits \(x^e=b'\) exactly if \((b')^{(q-1)/\gcd(e,q-1)}=1\), by cyclicity. A zero row requires its transformed target to be 1. The image has order
\[
 |H|=\prod_{e\ne0}\frac{q-1}{\gcd(e,q-1)}.
\]
Smith form with multipliers has deterministic polynomial bit cost. [Kannan–Bachem, *Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix*](https://doi.org/10.1137/0208040)

The number of automorphisms is
\[
 |E^\times|=q^{\dim_k J}\prod_i \prod_{j=0}^{r_i-1}
                      \big(q^{d_i r_i}-q^{d_i j}\big).
\]
All factor sizes and their multiplicities were recovered in Section 2. For a feasible determinant target, the exact count is \(|E^\times|/|H|\), since each fiber of a surjective homomorphism to its image is a coset of its kernel. The ambient matrix spaces, composition data and exponent matrix have polynomial dimensions. All counts have polynomial bit length bounded by the product of the ambient general linear group orders in logarithmic scale. This proves the theorem.

Classical constructive module isomorphism gives the reference witness and the radical-by-traces calculation is established. The new step is recovering the joint determinant characters and group order from eigenspace dimensions over the unsplit center of the semisimple quotient. It extends the earlier prescribed-determinant counting arguments for binary pencils and geometrically diagonal matrix pencils to arbitrary strict diagrams. It does not require a semisimplicity or bounded-vertex hypothesis.

