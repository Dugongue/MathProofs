# Product tests, Slater determinants and nuclear rank

We address the five items of [S. Friedland, *Tensors, entanglement, separability, and their complexity*, §6, p. 47](https://arxiv.org/pdf/2509.21639v3#page=47). The half-filling hardness statements measure complexity in the number of orbitals with sparse input. The questions about bosons have different answers depending on whether the number of orbitals is fixed. No priority claim is made.

## 1. A sharp exponential gap for Hermitian tensors

Let $B$ be Hermitian on $d$ complex systems. Let $p(B)$ maximize $|\langle x,Bx\rangle|$ on unit products, and $q(B)$ maximize $|\langle x,By\rangle|$ on independent unit products. These are the source's (4.4) and ordinary complex tensor spectral norm, respectively. Then
$$
 p(B)\le q(B)\le 2^{d-1}p(B).
$$
Indeed, choose the phase of the matrix coefficient to make it real. Write each local rank-one matrix $y_jx_j^*$ as $H_j+iK_j$ with $H_j,K_j$ Hermitian. Each has trace norm at most one by the triangle inequality applied to the matrix and its adjoint. On expanding their tensor product against $B$ and taking real parts only even numbers of $K_j$ contribute. Each resulting pairing is bounded by $p(B)$ by spectral decomposition of each Hermitian factor.

For two orthogonal unit vectors $e,f$ put $a=e^{\otimes d}, b=f^{\otimes d}$ and $B=ab^*+ba^*$. Its operator norm and $q(B)$ are one. At any unit product the absolute expectation is at most $2(1/2)^d$, by $|\langle x_j,e\rangle\langle x_j,f\rangle|\le1/2$. Taking each factor $(e+f)/\sqrt2$ attains equality. Thus item 1 has a negative answer, even for a real tensor supported on the symmetric subspace. Positive semidefinite operators still have equality by Cauchy–Schwarz. For prior work on the bipartite product numerical radius and operator norms see [Johnston and Kribs](https://arxiv.org/abs/1304.2328).

## 2. The exterior case and the notation in item 2

Use normalized wedges. For an operator supported on the exterior power, an ordinary product projects to a unit Slater determinant times a scalar of magnitude at most $1/\sqrt{d!}$ by the Gram determinant, with equality on orthonormal inputs. A Slater determinant is the wedge of an orthonormal frame. Thus $q$ is $1/d!$ times the off-diagonal maximum over two Slaters, and $p$ is $1/d!$ times the diagonal maximum, as in (4.40). Denote the dual of this restricted $p$ by $p_a^*$, the a-nuclear norm in (4.41). Denote the ordinary complex tensor nuclear norm by $\nu$.

Item 2 displays a comparison between $\nu$ and “aspec”. Interpreting the latter as (4.40), a single Slater projector has values $d!$ and $1/d!$. The first follows by expanding both wedges in permutations and matching the upper bound by pairing with the projector divided by its $q$. More substantively, both the comparison of the two spectral norms and the comparison $\nu=p_a^*$ suggested by (4.43) fail.

In $n\ge2d$ orbitals let $a,b$ be wedges on disjoint orthonormal $d$-frames $(e_i),(f_i)$ and again $B=ab^*+ba^*$. Then
$$
 q(B)=1/d!,\qquad p(B)=2^{1-d}/d!,\qquad
 \nu(B)=2d!,\qquad p_a^*(B)=2^d d!.
$$
The off-diagonal value follows from the operator norm and the two displayed Slaters. For a unit Slater represented by an orthonormal column matrix, let $E,F$ be its row blocks along those frames. As $E^*E+F^*F\le I$, the product of absolute determinants is at most $2^{-d}$ by the arithmetic and geometric means applied to the $2d$ squared singular values. Equality with positive determinants occurs on the frame $(e_i+f_i)/\sqrt2$. This gives $p$. Expanding wedges gives $\nu\le 2d!$, and pairing with $B/q(B)$ gives equality. Pairing with $B/p(B)$ gives the asserted lower bound on $p_a^*$.

For the matching upper bound take
$$
 Y(\theta)=2^{-d/2}\bigwedge_{i=1}^d(e_i+\exp(i\theta_i)f_i).
$$
Average its projector with $\theta_1,\ldots,\theta_{d-1}$ independent uniform angles and $\theta_d=t-\sum_{i<d}\theta_i$. A Fourier term survives precisely when the two subset indicators in the projector expansion differ by a constant vector. The difference of the averages at $t=0,\pi$ is therefore $2^{1-d}B$. Each average costs at most $d!$ by (4.40) and duality, as required.

**Sharp constants in every exterior dimension.** For $d<n$ set $r=\min(d,n-d)$. Then
$$
         q(B)\le 2^{r-1}p(B),\qquad p_a^*(B)\le 2^{r-1}\nu(B).
$$
To prove the first inequality take any two unit Slaters and diagonalize the cross Gram matrix of their frames by singular value decomposition, changing each wedge only by a phase. Common directions are the pairs with singular value one, at least $\max(0,2d-n)$ in number by dimension. The remaining $s\le r$ pairs span mutually orthogonal two-planes orthogonal to the common directions. Wedge the fixed common frame with a vector from each plane. This is an isometric embedding of the tensor product of the planes and sends all unit products to Slaters. Compress $B$ along this map. Its diagonal product test is at most $d!\,p(B)$ and its off-diagonal test includes the chosen pair. Section 1 bounds their ratio by $2^{s-1}$ for $s\ge1$, while $s=0$ is already diagonal. Maximizing and dividing by $d!$ proves the first bound. For the second use $|\langle C,B\rangle|\le q(C)\nu(B)$ for exterior Hermitian $C$ with $p(C)\le1$.

For attainment take $a,b$ sharing $d-r$ fixed core directions and otherwise supported on two mutually orthogonal $r$-frames perpendicular to the core. For $B=ab^*+ba^*$ the values $q(B)=1/d!$ and $\nu(B)=2d!$ follow as before. Contract a test Slater by the core directions. The result is zero or a scalar of modulus at most one times a unit Slater on the remaining space, as proved at the start of Section 3. The determinant bound on the two remaining frames gives $p(B)=2^{1-r}/d!$, attained by adjoining the core to the equal superposition frame. Pairing with $B/p(B)$ proves equality also in the dual bound.


## 3. Fermionic hardness at half filling

**Encoding.** Use lists of nonzero matrix elements between occupation basis determinants, with orbitals indexed explicitly. The reductions have polynomially many elements and polynomial bit size in the orbital count $n$, as suggested by the phrase “in $n$” of item 3. Writing a dense array on $\bigwedge^{\lceil n/2\rceil}\mathbb C^n$ takes exponential space and writing every ordinary tensor index takes even more. We make no hardness claim with respect to those expanded lengths at half filling. Distance means Frobenius distance unless specified otherwise. Precision is an input.

Let $U,V$ have dimension $m\ge2$ each, and take $2m-4$ additional core orbitals with unit wedge $c$ (empty if $m=2$). Thus $n=4m-4$ and $d=2m-2=n/2$. The isometry
$$
 J(x\otimes y)=c\wedge x\wedge y
$$
uses exterior multiplication with the orthonormal determinant convention. Products go to Slaters. Crucially for **any** unit Slater $Y$ the vector $z=J^*Y$ has Schmidt coefficients $s_i$ with $\sum_i s_i\le1$.

Indeed contraction with each core vector preserves decomposability and does not increase norm. Choose an orthonormal frame in the current occupied subspace aligned with the projection of that core vector to see this, including the case of zero projection. After contraction the result is a scalar of magnitude at most one times an orthonormal two-frame wedge in $U\oplus V$, or zero. Its cross component is $u_U\otimes v_V-v_U\otimes u_V$ up to that scalar. Its matrix trace norm is at most $\|u_U\|\|v_V\|+\|v_U\|\|u_V\|\le1$.

**Spectral norm.** It follows for every bipartite Hermitian $A$ that
$$
 d!\,q(JAJ^*)=q(A),\qquad d!\,p(JAJ^*)=p(A)\quad\text{if } A\ge0 .
$$
Expand both projected Slaters in Schmidt terms for the upper bound on $q$. Use lifted products for the reverse bound, then positivity for the second statement.

For a graph on $m$ vertices sum the projectors onto $(e_i\otimes e_j+e_j\otimes e_i)/\sqrt2$ over its edges to form $A$. The product maximum is $1-1/\omega(G)$ for clique number $\omega$. Indeed for unit inputs $x,y$ put $t_i=(|x_i|^2+|y_i|^2)/2$. Cauchy–Schwarz bounds each contribution by $2t_it_j$. Maximizing this edge sum on the simplex admits clique support, since for a nonadjacent pair one can move all its mass to one endpoint without decreasing the sum. Uniform mass on a largest clique maximizes there and is attained by equal inputs with squared coordinates that mass. This is the Motzkin–Straus argument used in Friedland §5. Thus a rational threshold comparison for $q$ is NP-hard by CLIQUE. The gap for $d!q$ is inverse polynomial, so the unscaled norm needs only polynomially many bits of accuracy. Alternatively multiply the input by $d!$. Even positive sparse instances suffice.

**Distance to mixtures of Slaters.** For any bipartite density matrix $\rho$, write $R=J\rho J^*$. If $u$ is its distance to the convex hull of unit Slater projectors, and $v$ is the distance of $\rho$ to separable states, then
$$
                 u\le v\le u+2\sqrt{2mu}.
$$
The first bound uses lifted product mixtures. For the second take an optimal mixture with random Slater $Y$. Its mean leakage $\mathbb E(1-\|J^*Y\|^2)$ is at most $mu$ by testing against $JJ^*$ of Frobenius norm $m$. The largest Schmidt coefficient of $J^*Y$ is at least $\sum s_i^2=\|J^*Y\|^2$. Hence some lifted unit product has squared overlap at least $\|J^*Y\|^4$ with $Y$, also when the projection vanishes. The corresponding projectors differ in trace norm by at most $2\sqrt{2(1-\|J^*Y\|^2)}$. Average, apply Cauchy–Schwarz, and compress back by $J$ to obtain the second bound. In trace norm the same proof replaces $mu$ by $u$ for trace norm distances.

Consequently a separable YES instance maps to distance zero and a NO instance of distance at least $\eta\le1$ maps to distance greater than $\eta^2/(32m)$. A threshold strictly between these values proves NP-hardness under polynomial-time Turing reductions from [Gharibian's strong weak-membership hardness](https://arxiv.org/abs/0810.4507). In simulating the weak membership oracle reject any input that fails positivity by rational positive-semidefiniteness testing, since such a query cannot be a YES instance. Rectangular local dimensions can be padded to their maximum by isometries, with the same leakage argument for projecting back to the original local subspaces, where projected products remain products. Section 6 gives the stronger many-one conclusion using a separate source proof. The reduction with $d=2$ and no core works also in dense polynomial size for two fermions.

## 4. Bosonic norms in bit complexity

The b-spectral norm tests $x^{\otimes d}$ on both sides with the same unit $x$, and b-nuclear means its dual on bi-symmetric Hermitian operators (4.20), (4.22). On general Hermitian inputs in item 4, interpret those formulas by compression to the symmetric subspace, since the tests and dual candidates live there. Without compression the first quantity is only a seminorm and its polar on the entire space is infinite off that subspace.

For **fixed $n$** both norms can be computed within $2^{-t}$ in time polynomial in $d,t$ and the rational data length. This includes Gaussian rationals. We allow the compressed table of entries indexed by occupation counts on both sides, using a common tensor entry for each orbit. Taking the symmetric projection on both sides for a full input amounts to averaging entries. We use binary precision in the sense that cost is polynomial in the number of requested output bits, with no claim of exact algebraic output for the dual.

Indeed the diagonal form is a real polynomial $P(x,y)$ in $2n$ variables, obtained by writing $z=x+iy$ and expanding
$$
 \sum_{|\alpha|=|\beta|=d} \binom d\alpha\binom d\beta T_{\alpha\beta}\bar z^\alpha z^\beta.
$$
For fixed $n$ this needs only polynomially many coefficients of polynomial bit size. A threshold test on the real sphere is polynomial by [Renegar's fixed-variable decision algorithm](https://www.sciencedirect.com/science/article/pii/S0747717110800033). Bisection gives the norm.

For duality, use the real coordinates of the independent entries in the compressed table. The trace pairing uses a positive diagonal matrix of integer weights, the displayed multinomial products with an additional factor two for real and imaginary off-diagonal coordinates. These weights have polynomial bit length. Here are explicit conditioning bounds for applying [Friedland and Lim on norm duality](https://arxiv.org/abs/1601.07629). Write $b$ for the b-spectral norm. The maximum absolute real coordinate is at most
$$
           (2d+1)^{2n}\,2^{4nd}(2d)^{4nd}(2n)^d b.
$$
To see this, $P$ on the real cube $[0,1]^{2n}$ is bounded by $(2n)^d b$ by homogeneity. Interpolate in each coordinate at $j/(2d)$, $0\le j\le2d$. Each univariate Lagrange basis has coefficient sum in absolute value at most $2^{2d}(2d)^{2d}$ by bounding the numerator and the denominator. Substituting $x=(z+w)/2$, $y=(z-w)/(2i)$ does not increase the coefficient sum. Reading off $w^\alpha z^\beta$ and dividing by the multinomials bounds every coordinate. Conversely $b$ is at most $2n^{2d}$ times the maximum coordinate directly by expansion. Thus Euclidean inner and outer radius bounds have polynomial bit size. Apply norm duality in ordinary Euclidean coordinates to the input multiplied by the diagonal pairing weights. This proves the assertion for the dual as well.

For **variable $n$**, even $d=2$ suffices for NP-hardness. The matrix $A$ in Section 3 is supported on the symmetric subspace and the clique maximizer uses equal inputs. Thus its b-spectral norm returns $1-1/\omega(G)$, as already in Friedland §5. Duality applies since for fixed $d=2$ the polynomial expansions are still of polynomial size and the displayed radius bounds have polynomial bit size. This gives Turing hardness for b-nuclear evaluation with polynomially many requested bits.

## 5. Upper bounds strictly below the ambient dimension

Here is a common improvement for all three ranks in (2.35). We use the atomic normalization of Definition 2.10. Unit atoms are unit products, signed unit powers, and normalized decomposable wedges respectively. Complex phases are allowed. In the exterior convention (2.33) rescale the nuclear norm by $1/\sqrt{d!}$ to use unit wedges. The scaling leaves the minimizing length unchanged. Let $D$ be the **real dimension** of the relevant tensor space, namely the product of dimensions, $\binom{n+d-1}d$ or $\binom nd$, respectively, doubled over the complex field.

* Ordinary tensors, largest mode size $m\ge2$. The maximal nuclear rank is at most $D-(m-1)$ over the reals, and $D-(2m-1)$ over the complex field.
* Symmetric tensors, $n\ge2$. Over the reals the maximal symmetric nuclear rank is at most $D-n+1$.
* Exterior tensors, $2\le d<n$. Over the reals the maximal exterior nuclear rank is at most $D-n+1$ except at $n=4$, where $D-2$ suffices.
* For both symmetric and exterior tensors over the complex field in these ranges the upper bound is $D-k$, where $k$ is the smallest integer satisfying $k(k+1)/2\ge n^2-1$.
* In the exterior case $d=n$ the maximum is one.

**Contact argument.** Let $L$ be a norming functional of dual norm one for a nonzero tensor $T$, identified with a vector via the real Euclidean pairing. Every unit atom $a$ in an optimal decomposition satisfies $\langle L,a\rangle=1$. Let a compact matrix group act orthogonally preserving the atoms. Along the orbit of $L$ the pairing with $a$ has a maximum at $L$. Thus every such atom is orthogonal to the tangent space of the orbit there. If its dimension is $r$, these atoms lie in an affine subspace of dimension at most $D-r-1$, using also the supporting equation. Carathéodory now needs at most $D-r$ atoms. This argument uses the norm-attaining atomic decomposition, not a generic tensor rank decomposition.

On a single ordinary mode use the orthogonal or unitary group. A nonzero fibre of $L$ sweeps its entire sphere, so the orbit has dimension at least $m-1$ or $2m-1$, respectively.

For real symmetric tensors use $SO(n)$. If the homogeneous polynomial of $L$ is nonconstant on the sphere, take a point with nonzero spherical gradient. The stabilizer of $L$ moves this point in a level set of local dimension $n-2$, and its point stabilizer also fixes the gradient, giving dimension at most $(n-2)(n-3)/2$. Subtracting the sum from $n(n-1)/2$ gives at least $n-1$.

If constant, the degree is even and after changing the sign of $T,L$ together the contact atoms are all positive powers. Their closed cone is full-dimensional by polarization and closed because the unit powers are compact on the hyperplane of value one. Subtract a maximal nonnegative multiple of one unit power from $T$ to reach the boundary. At a nonzero remainder a supporting functional gives a nonzero nonnegative homogeneous polynomial $P$ vanishing at all its atom directions. Hence all first derivatives vanish there. Choose a nonzero partial derivative $Q$. The $n$ polynomials $x_i Q$ are independent degree-$d$ functionals vanishing on those atoms. Conic Carathéodory gives at most $D-n$ atoms for the remainder. Restoring the subtracted atom gives $D-n+1$, still optimal since all atoms are contacts. A zero remainder requires just one atom.

For the remaining cases use $SO(n)$ on real wedges and $SU(n)$ on complex wedges and powers. No nonzero functional is invariant. On wedges flip signs of one coordinate in a basis wedge and one outside it. On complex powers use transitivity on the unit sphere and invariance under changing the phase of the argument. For a compact simple Lie algebra $\mathfrak g$ with stabilizer algebra $\mathfrak h$ of codimension $r>0$, the orthogonal complement in an invariant inner product carries a faithful infinitesimal orthogonal action of $\mathfrak h$. Indeed the kernel is an ideal of $\mathfrak h$ commuting with its complement, hence an ideal of $\mathfrak g$. Therefore $\dim\mathfrak g\le r(r+1)/2$. Use the standard simplicity of $\mathfrak{su}(n)$ and of $\mathfrak{so}(n)$ for $n=3$ or $n\ge5$. For $\mathfrak{so}(4)$ choose one of the two simple three-dimensional factors moving $L$, obtaining $r\ge2$ for that factor. This proves all bounds.

## 6. Exact complexity and symmetric cubic tensors

For this section only we invoke the earlier companion argument *One-instance hardness of separability by masking unknown fourth moments*, §§1–4, in the Complexity Bridges collection. The precise inputs used here are its reductions giving real rational bipartite density matrices fixed by partial transpose, with real product decompositions on YES inputs, even when the NO test allows complex products. Its continuous construction reduces the existential theory of the reals to exact separability. Its discrete construction reduces 3-COLOR by a single instance to separability versus inverse-polynomial Frobenius distance $\eta$ from separability. These are dependencies on a separate informal proof. The Turing hardness in §3 and all other preceding arguments are independent of them.

**Slater mixtures.** Section 3 immediately gives many-one NP-hardness for the inverse-polynomial distance threshold and $\exists\mathbb R$-hardness for exact membership, even at half filling in the sparse model. Exact membership also belongs to $\exists\mathbb R$ in that model. If $k$ determinant labels occur in the matrix, any Slater used with positive weight is supported on their span, by positivity. Carathéodory needs at most $k^2+1$ terms. For each term specify $d$ orthonormal columns in $n$ orbitals. Compute the $k$ indicated minors as its coordinates by polynomial-size determinant circuits, and require that their squared absolute values sum to one. By Cauchy–Binet every unlisted minor vanishes. Nonnegative weights summing to one and equality of the listed submatrix, including all its zeros, are polynomial tests using real and imaginary parts. The same proof gives completeness for dense two-fermion input.

**Cubic nuclear norm.** A direct additional consequence is $\exists\mathbb R$-completeness of testing the nuclear norm bound one for symmetric order-three tensors with rational real entries, over either the real or complex field. There is also many-one NP-hardness with inverse-polynomial separation in norm value. Compare [Friedland and Lim on tensor nuclear norms](https://arxiv.org/abs/1410.6072). We concern ourselves with exact and quantitative mapping reductions, without claiming that general NP-hardness of norm computation is new.

Reshape a density matrix $\rho$ as a tensor $T$ in $U\otimes V\otimes (U\otimes V)$ by retaining its two row indices and grouping its column indices. Testing $T$ against the identity matrix gives one. Each unit product atom reshapes back to $a b^*$ for $a$ a unit product and $b$ any unit vector, including any phase in $b$. Thus $\nu(T)\ge1$ and equality is equivalent to separability over the field, by the equality case of Cauchy–Schwarz. More generally if $\nu(T)=1+\epsilon$, average optimal atoms with normalized weights. The mean $\|a-b\|^2$ is $2\epsilon/(1+\epsilon)$. Consequently
$$
      \operatorname{dist}_F(\rho,\mathrm{Sep})
        \le\epsilon+\sqrt{2\epsilon/(1+\epsilon)}.
$$
Indeed the mean of $a b^*$ is $\rho/(1+\epsilon)$, and replacing $b$ by $a$ costs at most the root mean square difference. A NO gap $\eta\le1$ therefore forces $\epsilon>\eta^2/16$.

Embed the three spaces in mutually orthogonal blocks of a direct sum and let $S(T)$ be the average over the six tensor permutations. Then
$$
                   \nu(S(T))=\frac{3^{3/2}}6\nu(T).
$$
For the upper bound on a single unit product, average the cube of $\sigma_1x+\sigma_2y+\sigma_3z$ multiplied by $\sigma_1\sigma_2\sigma_3/6$ over independent uniform signs. This gives its symmetrization at the displayed cost by orthogonality. For the lower bound take a norming spectral functional $F$ for $T$ of spectral norm one. The spectral norm of $S(F)$ is at most $3^{-3/2}$ by the symmetric tensor Banach theorem and the product of the three block lengths on a single unit vector. Its pairing with $S(T)$ is $\nu(T)/6$ by disjoint supports. This proves equality and the upper bound uses only symmetric atoms.

To keep entries rational, first repeat the first factor three times in disjoint coordinates by the linear map $x\mapsto(x,x,x)$. This multiplies the nuclear norm by $\sqrt3$ since it is a scaled isometry with a contractive inverse on the isometric image after normalization. Symmetrize as above and multiply the result by $2/3$. The net factor is exactly one. All dimensions remain polynomial. Finally Carathéodory on unit atoms and zero gives polynomial-length existential certificates for the nuclear unit ball. In the complex case split factors into real and imaginary coordinates as before.

[Check.py](Check.py) tests the phase averaging, signs, occupancy projection and graph calculations by exact finite arithmetic. No computation here certifies the general arguments or their source theorems.
