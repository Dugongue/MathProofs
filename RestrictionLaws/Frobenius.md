# One rank-one family and the Hom ranks of abelian varieties

Let $A_1,\ldots,A_s$ be positive-dimensional abelian varieties over a number field $K$. Fix a positive integer $h\ge2$. There is a single affine linear section of symmetric matrices over $K$, with a specified entry equal to one, for which the following holds. Count the rank-one points over the residue field at each good finite place. After an explicit centering and scaling, the **single limiting moment of order $h$** determines the dimensions of all invariant tensors of total degree $h$ on the labelled first cohomologies for the joint Sato–Tate group. For $h=2$ it determines the entire matrix
$$
 \big(\operatorname{rank}_{\mathbb Z}\operatorname{Hom}_K(A_i,A_j)\big)_{ij}.
$$
In particular one second moment gives every pairwise isogeny test over $K$. The sections can be taken with a rank-one point over $K$, so that we are counting all minimizers of a problem whose minimum is already known.

The distributional input is [OpenAI, The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields, Theorem 9.8](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf). We assume its common monodromy and Haar assertions for the product. The section construction and encoding below are independent of that input. We exclude finitely many places throughout.

## The family

Write $g_i=\dim A_i$, $g=\max g_i$, $e_i=(h+1)^{i-1}$. Choose an integer $B>(2gs)^h$ and put $w_i=B^{e_i}$ and $W=\sum_i w_i$. Form the disjoint union of $w_i$ copies of
$$
 A_i\times\mathbb A^{g-g_i}
$$
for each $i$. Replace the projective factor by the disjoint union of its affine locally closed strata obtained by setting the first nonzero homogeneous coordinate to one and all earlier coordinates to zero. This preserves counts over every field and gives an affine scheme of finite type, since finite disjoint unions of affines are affine. The origin on each abelian variety gives a rational point in one stratum.

Choose an affine presentation and turn its equations into quadratics and linear equations by adjoining successive intermediate products, each uniquely specified by earlier coordinates. For variables $z_1,\ldots,z_m$ put $M_{00}=1$, replace $z_i$ by $M_{0i}$ and $z_i z_j$ by $M_{ij}$ in these equations on a symmetric matrix. Rank one forces
$$
 M_{ij}=M_{0i}M_{0j}
$$
by the minors through the specified entry. Conversely this completion has rank one. There is no common scalar ambiguity. All finite presentations and their identifications spread out after inverting finitely many primes, by clearing denominators in the defining maps and identities. At a remaining place of norm $q$ the number of minimizers is exactly
$$
 N_v=\sum_i w_i q^{g-g_i}\#A_i(\mathbb F_q).
$$

## Reading a single moment

Let $u_v$ denote the normalized Frobenius class on the product. The product projections commute with monodromy, so write $\chi_i$ for the trace on the $i$th summand. The Weil formula for point counts and reciprocal pairing of eigenvalues give
$$
 Z_v=\frac{Wq^g-N_v}{q^{g-1/2}}
     =\sum_i w_i\chi_i(u_v)+O(q^{-1/2}).
$$
Indeed the leading product of eigenvalues is $q^{g_i}$, and omitting one eigenvalue gives the negative first correction using the sum of inverses. All further terms satisfy the stated bound for the fixed family.

Under the stated input the unweighted mean of $Z_v^h$ over places of norm at most $X$ tends, as $X\to\infty$, to
$$
 \sum_{|\alpha|=h} B^{\sum_i\alpha_i e_i}
 \binom{h}{\alpha}
 \dim\left(\bigotimes_i V_i^{\otimes\alpha_i}\right)^U ,
$$
where $U$ is the compact group for the product and $V_i$ its indicated complex summands. This follows by averaging each tensor representation to the projection onto its fixed vectors. The exponents are distinct by base $h+1$ expansion. Each coefficient lies between zero and $(2gs)^h$, so the indicated digits of this one integer give the asserted dimensions after division by the multinomial coefficients. The same construction with this choice of weights works at each smaller moment for its own degree.

For $h=2$ each $V_i$ is self-dual by polarization on the kernel of the similitude. The resulting invariant dimensions are the dimensions of equivariant Hom spaces. A maximal compact is Zariski dense in the complex reductive kernel, also meeting its components. Passing to the full similitude group does not change these Hom spaces since homotheties act by the same scalar on every summand. Here we use the homothety theorem for abelian varieties over number fields (Bogomolov), so every similitude in the algebraic monodromy group over an algebraic closure can be multiplied by a scalar to have multiplier one. By the common-group assertion and scalar extension of linear invariants these are the dimensions of the Galois-equivariant Hom spaces on rational Tate modules. Faltings' isogeny theorem identifies them with the asserted ranks (duality merely reverses arrows).

Finally decompose up to $K$-isogeny into simple factors. The ranks are the Gram matrix of the multiplicity vectors with positive weights the dimensions of the simple endomorphism division algebras. Hence $A_i$ and $A_j$ are $K$-isogenous exactly when the sum of the two diagonal entries equals twice their off-diagonal entry. No rate of inference from finitely many primes is claimed.
