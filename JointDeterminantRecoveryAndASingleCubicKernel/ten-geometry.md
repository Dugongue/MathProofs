# A sharp flag obstruction for joint residual normalizers

This note concerns the two maps in *A parity obstruction for Koszul determinant lines and a degree-six replacement* and the derivation algebra in *Adaptive determinant recovery using normalizers*. The example distinguishes three questions. The tangent algebra loses the finite orientation character. Splitting the entire residual representation into invariant flag steps can require steps of order $n^6$. Even discarding modules whose determinants cancel leaves a linear obstruction for bounded-degree constructions of the specified kind.

## A scalar tangent algebra with a finite sign

Work over $k=\mathbb F_3$. Take $n\ge16$ divisible by eight and prime to three, and put
$$
V=\langle x_1,\ldots,x_n\rangle,\qquad
q=\sum_i x_i^2,\qquad
Q=\langle q,\ x_ix_j\ (i<j)\rangle\subset S^2 V.
$$
Write $m=\binom n2+1$. Dual multiplication gives the unital commutative algebra $k\oplus V^*\oplus Q^*$ with radical cube zero, in which the last summand kills the radical. Its dimension is even and its radical square equals the radical annihilator, by independence of the quadrics and nondegeneracy of $q$.

The stabilizer on $V$ over $k$ is the signed permutation group. Indeed $Q^\perp$ under symmetric duality is the traceless diagonal space. Its rank-two elements have images precisely the coordinate two-planes in the dual. Nonzero intersections of distinct such planes recover the coordinate lines. Thus all stabilizers are monomial, and all signed permutations preserve $Q$. Over an extension preserving the extra square forces all squared diagonal multipliers equal.

The Lie algebra of linear substitutions preserving $Q$ is scalar. In the derivative of $x_ix_j$ the only possible square terms have indices $i,j$, hence both their coefficients must vanish. This kills every off-diagonal entry. Applying the derivative to $q$ makes all diagonal entries equal. On a homogeneous construction of weight $d$ the infinitesimal action is consequently multiplication by $d$ times the scalar. In particular the unital associative envelope on any single such module is scalar, and on the joint modules it can only separate degrees modulo three. This assertion concerns the induced tangent action from the original quadratic data.

Write a signed permutation as $x_i\mapsto\epsilon_i x_{\pi(i)}$. Its determinant signs on $V,Q$ are respectively
$$
v=\operatorname{sgn}(\pi)\prod_i\epsilon_i,\qquad
w=\operatorname{sgn}(\pi)^{n-2}\left(\prod_i\epsilon_i\right)^{n-1}.
$$
A transposition exchanges $n-2$ pairs of edge monomials. Thus the algebra sign $vw$ is precisely $\operatorname{sgn}(\pi)$. This is nontrivial even on ordinary permutations.

## Where the sign lies

Since $m\equiv1\pmod4$, the selected second map is $D:S^3Q\to S^6V$. Its source determinant is $w$ and target determinant $v$, since $\binom{m+2}2$ and $\binom{n+5}5$ are odd. The first map is the ordinary $M:V\otimes Q\to S^3V$, with total sign trivial since $m+\binom{n+2}2$ is even. It is surjective since all mixed cubic monomials occur and $x_iq$ supplies the missing cubes.

There is an explicit signed permutation module decomposition
$$
\operatorname{coker}D\simeq
(k^n/k\mathbf 1)\oplus\bigwedge^2 k^n\oplus\bigwedge^2 V,
$$
where $k^n$ carries ordinary permutations and $V$ carries the signed action. To verify it first discard the monomials of degree six with no exponent exceeding three. All are products of three edge monomials: sort the six letters and pair positions three apart. The remaining relations come from products containing $q$.

* The products $q(x_ix_j)^2$ impose $x_i^4x_j^2+x_j^4x_i^2=0$. Products of $q$ with two edges sharing just one index kill the monomials of type $(4,1,1)$. Disjoint edges give nothing further.
* The products $q^2 x_ix_j$ impose $x_i^5x_j+x_j^5x_i=0$ after the preceding eliminations.
* The last relation is $q^3=\sum_i x_i^6$.

These exhaust the products and give the displayed summands in order from the sixth powers, the type $(4,2)$ and the type $(5,1)$. The first summand contributes $\operatorname{sgn}(\pi)$, the second contributes $\operatorname{sgn}(\pi)$ and the third contributes $v$. Hence the cokernel determinant is $v$ and the kernel determinant is $w$. Restricted to ordinary permutations the entire sign comes from the cokernel.

## Sharp width for the full flag

Consider any filtration of the joint module
$$
\mathcal H=\ker M\oplus\operatorname{coker}M\oplus\ker D\oplus\operatorname{coker}D
$$
by subspaces invariant under every original automorphism, over any extension of $k$. Some step has dimension at least $\binom n6$.

Indeed the diagonal sign group $\{\pm1\}^n$ acts with characters indexed by subsets of coordinates. For a fixed six-set, the fifteen perfect matchings yield distinct basis monomials in $S^3Q$ mapping to the same monomial in $S^6V$. Their differences give a nonzero weight with precisely this six-set in $\ker D$. Weight spaces are exact under subquotients because the sign group is split of order prime to three. In a step where one such weight survives, permutation symmetry forces the entire orbit of $\binom n6$ distinct weights. The trivial upper bound $\dim\mathcal H=O(n^6)$ proves sharp order. In particular the scalar tangent envelope has an odd-dimensional simple factor of dimension one with a multiplicity of this order.

Even the cokernel by itself has a step of dimension at least $n-1$ since $k^n/k\mathbf1$ is absolutely simple here. The sum-zero hyperplane identifies with the quotient since $3\nmid n$, and subtracting a transposed vector from any nonconstant vector yields a nonzero multiple of a coordinate difference. The orbit of that difference spans the hyperplane.

## A lower bound after determinant cancellations

More generally restrict to ordinary permutations and take any family of modules obtained by sums and invariant subquotients of tensor words in $V,V^*$ of length at most $d<n/2$. This includes all the displayed residual terms for $d=6$. If a product of their determinants gives the sign character, then some retained module has dimension at least $n/2$.

To see this use $n/2$ disjoint transpositions. A basis of simultaneous eigenvectors on $V$ or $V^*$ has weights supported on at most one of these generators. Hence on the tensor words and their subquotients each weight has support at most $d$. Some nonempty support must occur to give the required determinant. Permuting the pairs forces at least $\binom{n/2}{j}\ge n/2$ weight spaces for a support of size $1\le j\le d<n/2$. This also applies to selected invariant flag quotients even when other quotients are discarded. The linear order is attained by the single permutation quotient $k^n/k\mathbf1$ above.

The limitations are specific. A permutation of many one-dimensional spaces is different from an invariant flag of such spaces. Indeed the annihilator planes already exhibit a coordinate configuration on this family. The bounds do not rule out recovering orientation from its permutations, using other intrinsic algebras or breaking symmetry with markings. They show why the joint transfer followed solely by the induced derivation algebra and small invariant steps cannot be universal.


## A sharp cubic obstruction even for exact linear spans

For the [single cubic kernel](ten-cubic.md) take the same quadrics but now use $n\equiv1\pmod4$, $n\ge9$. Again the annihilator is traceless diagonal, the group is signed permutation and $VQ=S^3V$. The codimension is $n-1$, even, and the quotient product has zero common radical since the square of each basis variable survives modulo $Q$. Its output is the permutation quotient $k^n/k\mathbf1$ and its determinant is the permutation sign. Thus the cubic kernel carries that sign.

For every triple of distinct indices the three tensors $x_i\otimes x_jx_l$ obtained by choosing the first index in the triple have one common image. Their differences give a nonzero weight in the kernel for the coordinate sign group supported on exactly those three indices. The orbit argument now forces a step of dimension at least $\binom n3$ on every invariant filtration of that kernel. Its full dimension is $O(n^3)$.

More strongly consider the [linear category test](ten-joint.md) on this diagram with no symmetry-breaking marks. At **every** truncation degree, even for the exact linear span, some retained simple matrix size for the cubic sign is at least $\lfloor n/2\rfloor$. Indeed restrict to ordinary permutations. Each simple layer of the source algebra filtration is an invariant subquotient for this group because the algebra contains all actual automorphisms. After splitting its coefficient field it decomposes into natural modules of dimension the matrix size, individually permutation-invariant because the action is by elements of that matrix algebra. The product of their determinants is the norm sign. Since the required character on permutations is nontrivial, at least one retained orbit contributes a nontrivial sign and some split constituent has nontrivial determinant. Such a constituent is a subquotient of the cubic tensor power over the splitting field. The disjoint transposition proof with $\lfloor n/2\rfloor$ pairs and degree three forces the asserted dimension. The same proof covers cancellations using other linear representations realized as invariant subquotients of sums of tensor words of degree below $\lfloor n/2\rfloor$, when the identities hold on the whole source group.

Nevertheless the coordinate planes can be recovered directly on arbitrary presentations. In the traceless diagonal space the three-by-three minors span the products of three distinct diagonal coordinates on the trace-zero hyperplane. In any changed basis these spans transform by compound matrices. On a projective chart $\lambda=1$, each mixed cubic with two occurrences of $t_i$ and one of $t_j$ obeys $t_i^2t_j=-t_it_j^2$ modulo the minors by the trace relation. Also $t_it_j=(\lambda_i-\lambda_j)t_i^2t_j$ there, taking any expression $\lambda=\sum_i\lambda_i t_i$. If the coefficient difference is zero, multiply the resulting degree-two relation by $t_i$ to kill the cubic. Otherwise the cubic reduces to degree two. Finally the trace relation reduces $t_i^3$ to these mixed cubics. Thus the degree-three chart test with multiplication closure from *Determinant recovery from long Frobenius orbits with vanishing contraction determinants* succeeds. Explicitly take multiplication by each variable on polynomials through degree two followed by these reductions. Quotient by the stable span of commutator images and defining equation images evaluated on the operators. The resulting commuting operators satisfy all equations and are generated from one, so evaluation on one and the natural quotient to the chart ring are inverse. Every projective solution has two opposite nonzero coordinates and hence is rational. Splitting the reduced ring by joint eigenvalues recovers all planes, or equivalently one can intersect the left eigenspaces for each of the three possible eigenvalues of each variable in turn.

After one ordinary equivalence test, the intersections of the planes give the intrinsic unordered frame of dual lines. Match the lines by successive pins and stabilizer transversals, as in the adaptive argument. In the associated primal frames the quotient images of the basis squares are independent of the signs chosen on the individual frame vectors. Thus the permutation determines the quotient action completely on its spanning set, even between different presentations. This proves polynomial recovery on this family despite the lower bound at every unmarked truncation degree.
