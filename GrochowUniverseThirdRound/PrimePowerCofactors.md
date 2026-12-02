# Minimum equation counts for simultaneous rank drop

Let \(q=p^e\) with \(p\) an odd prime and \(e\ge1\). Let \(m\ge1\) and let \(M_1,\ldots,M_m\) be independent generic \((q+1)\times q\) matrices over an algebraically closed field \(k\). The least number of homogeneous equations of positive degrees prime to \(p\) whose common zero set forces every matrix to have rank less than \(q\) is exactly \(qm\). The field \(k\) can have any characteristic. The vanishing equations in the upper bound are defined over the prime field and force rank drop over every extension.

There is also a version allowing nonzero maximal minors. Write \(\Phi\) for the vector of all signed maximal minors, grouped in \(m\) blocks of dimension \(q+1\). If \(v\) homogeneous equations of positive degrees prime to \(p\) have common zeros contained in \(\Phi^{-1}(A)\), where \(A\) is any linear subspace of dimension \(a\), then \(v+a\ge qm\). This extends the previous \(q=3\) result, where the bound gave the exact strength of the five-block determinant family. [Earlier cofactor argument](https://github.com/Dugongue/MathProofs/blob/a1f9414b0a5ed76cd08db9ee40b44f9103113937/GrochowUniverseSecondRound/ExactQuinticStrength.md)

## Equations that attain the bound

Fix a nondegenerate alternating form \(\omega\) on \(k^{q+1}\), possible because \(q+1\) is even. For a matrix with columns \(u_1,\ldots,u_q\), take the \(q-1\) quadratics \(\omega(u_1,u_j)\) for \(2\le j\le q\). As the last equation take the Pfaffian of the alternating matrix \((\omega(u_i,u_j))_{2\le i,j\le q}\). Its degree in the matrix entries is \(q-1\). These degrees are prime to \(p\).

If the columns were independent, their span would be a hyperplane. Its orthogonal complement under \(\omega\) has dimension one and is contained in that hyperplane, so the restricted alternating form has one-dimensional radical. Under the equations the first row and column of its Gram matrix vanish, and the remaining even block has zero Pfaffian. Its rank is at most \(q-3\), since alternating rank is even and the determinant is the square of the Pfaffian. This contradicts the required rank \(q-1\). Impose these \(q\) equations independently for each matrix. The same proof works in characteristic two because it uses alternating forms and the integral Pfaffian identity. [Pfaffian expansion and determinant identity](https://arxiv.org/abs/2509.06294)

## Lower bound with an allowed cofactor subspace

Let \(P=\mathbb P^{mq(q+1)-1}\) be the joint projective matrix space with hyperplane class \(h\). Suppose \(v+a<qm\). We show that every integral codimension-\(v\) subvariety \(Y\) of \(P\) supported in \(\mathbb P(\Phi^{-1}(A))\) has degree divisible by \(p\). All Chow groups in this argument have integer coefficients before reduction modulo \(p\).

Call a matrix active if its generic rank on \(Y\) is \(q\). For active matrices the left annihilator line has coordinates given by the cofactor direction in \(\mathbb P^q\). Their joint directions lie in the closure \(B\) of the image of the corresponding rational projection from \(\mathbb P(A)\) to the product of these \(\mathbb P^q\)'s. If a matrix is active then \(a\ge1\), the projection is defined at the generic point of \(Y\), and \(\dim B\le a-1\). If no matrix is active, let \(B\) be a point. For each inactive matrix choose a right kernel line in \(\mathbb P^{q-1}\) by linear algebra over the function field of \(Y\).

Let \(B'=B\times\prod_{i\text{ inactive}}\mathbb P^{q-1}\). The incidence of matrices annihilated by these lines is a projective bundle over \(B'\). A specified left line gives \(q\) independent equations in its matrix block. A specified right line gives \(q+1\). Each block uses independent entries. The relative hyperplane class is the restriction of \(h\), and the closure of the rational lift of \(Y\) is birational to \(Y\). Denote the hyperplane classes of the directions by \(z_i\). The projective bundle formula and the regular-section formula compute the pushforward of the lift as a sum of pushforwards of \(h^j\alpha\) intersected with
\[
\prod_{i\text{ active}}(h+z_i)^q
\prod_{i\text{ inactive}}(h+z_i)^{q+1}
\]
and then integrated over \(B'\), where \(\alpha\) ranges over cycles from the base. The regular-section formula applies on every base cycle, since the linear constraints have constant rank, including over singular base cycles. [Projective bundle formula](https://stacks.math.columbia.edu/tag/02TX) · [Regular-section formula](https://stacks.math.columbia.edu/tag/0FA8)

Modulo \(p\), an active factor is \(h^q+z_i^q\). An inactive factor reduces to \(h^{q+1}+h^qz_i\), using \(z_i^q=0\) on \(\mathbb P^{q-1}\). In a surviving monomial, choosing \(z_i^q\) from \(b\) active factors requires \(qb\le\dim B\), because those classes come from \(B\). The monomial therefore has \(h\)-exponent at least \(qm-qb\ge qm-a+1>v\) when some matrix is active. If all matrices are inactive the exponent is at least \(qm>v\). It follows that the codimension-\(v\) class of \(Y\) in \(P\) is zero modulo \(p\), proving the degree divisibility.

The tuple of the \(v\) equations is a nowhere-zero section of the direct sum of the bundles \(\mathcal O(d_j)\) outside their common zero set. Thus the top Chern class vanishes on that open set, and Chow localization represents \((\prod_j d_j)h^v\) by a cycle supported inside the common zero set. For \(v=0\) the common zero set is all of \(P\), so the same support statement holds directly. Every component of the cycle has degree divisible by \(p\) by the preceding argument. The resulting contradiction to \(p\nmid\prod_j d_j\) proves the bound. [Chow localization](https://stacks.math.columbia.edu/tag/02RV) · [Split-bundle top Chern classes](https://stacks.math.columbia.edu/tag/02TZ)

## The Chow image for rectangular rank loci

There is an exact integral formula that applies to rectangular matrices of all sizes. For \(s\ge n\ge2\), let \(X\) be the projective locus of \(m\) independent \(s\times n\) matrix blocks, each of rank less than \(n\), in their joint projective entry space \(P\). Write \(D=\dim P\). For \(0\le v\le D\), the image
\[
\operatorname{CH}_{D-v}(X)\longrightarrow\operatorname{CH}^{v}(P)=\mathbb Z h^v
\]
is the ideal of \(\mathbb Z\) generated by
\[
\left\{\prod_{i=1}^m\binom{s}{u_i}:\ 0\le u_i\le n-1,\quad
                 \sum_i(s-u_i)\le v\right\}
\]
times \(h^v\), with the empty generating set giving zero. This calculates the ambient image for simultaneous rank loci. For related projective-bundle calculations for individual determinantal strata, see [Pragacz's note on their Chow groups](https://www.impan.pl/~pragacz/download/AD1.pdf).

To prove the formula, choose a right kernel line in every block. This gives the incidence \(I\) over \((\mathbb P^{n-1})^m\), now with \(s\) defining equations for each block. It maps properly onto \(X\). Every integral cycle of \(X\) admits a birational lift because the kernels contain lines over its function field. The projective bundle formula writes the Chow groups of \(I\) in terms of the base hyperplane classes and \(h\). In calculating the pushforward, the coefficient of \(z_1^{n-1}\cdots z_m^{n-1}\) in
\[
 h^j\prod_i z_i^{n-1-u_i}(h+z_i)^s
\]
is the stated product times \(h^{j+\sum_i(s-u_i)}\). Every eligible product appears by taking \(j=v-\sum_i(s-u_i)\ge0\), even if this power of the relative class is outside the range of the free basis in the projective bundle formula. It is still a Chow class on \(I\). Conversely the free basis and the base monomial basis show that these products span the image. Chow localization then gives the degree-by-degree annihilator of \(h^v\) on the complement of \(X\). This uses the same incidence calculation in both directions, without needing a complete-intersection description of \(X\). [Projective bundle formula](https://stacks.math.columbia.edu/tag/02TX) · [Chow localization](https://stacks.math.columbia.edu/tag/02RV)

For example, in the square case \(s=n=q=p^e\) for any prime \(p\), every surviving mod-\(p\) incidence term uses \(h^q\) per block. As above, at least \(qm\) equations of degrees prime to \(p\) are needed to force simultaneous rank drop, and one can attain this bound by setting the entries in one column of each matrix to zero. For a single square block this is the degree restriction underlying the prime-size determinant strength argument. [Chen–Zhao, Sections 3–4](https://arxiv.org/html/2607.21015v1#S3)

These are written proofs. Lean verifies the two modular identities and the numerical exponent bound in [PrimePowerIncidence.lean](PrimePowerIncidence.lean). The equation-count theorem concerns a forced rank drop as a zero-set implication. For a composite prime-power matrix size, a strength decomposition can have factors of degrees divisible by \(p\).
