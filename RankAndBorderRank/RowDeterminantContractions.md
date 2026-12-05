# Row determinant contractions for external permanent powers

Fix $n\ge4$ and distinguish all row factors of $P_n^{\otimes k}$. In a row chart, the evaluation of a covector is its value divided by the value of the anchor covector. Let $A$ be a finite commutative coordinate algebra of length $r$ in common charts and let $\phi\in A^*$ evaluate the external permanent. Write $q_\phi(g)$ for the rank of $(a,b)\mapsto \phi(gab)$.

In each copy select $n-3$ distinct coordinate labels in distinct rows and order those selected positions. The other three labels are complementary. At selected position $i$ let $M_i$ be a $2\times 2$ matrix of evaluations of covectors in that row. Impose these conditions.

- All four covectors use only complementary labels and selected labels up to and including $i$ in that copy.
- The upper-right covector uses only complementary labels and selected labels strictly before $i$.
- Both diagonal covectors have nonzero coefficient on the selected label of position $i$.

Let $d=k(n-3)$ be the total number of positions. Put $A_\phi=A/\{a\in A: \phi(aA)=0\}$. This quotient has a nondegenerate associative pairing induced by $\phi$.

**Theorem.** Regard $\mathcal M=\bigotimes_i M_i$ as a map of free $A_\phi$-modules. Then

$$
2^{k(n-1)}\;\le\;\dim_K\operatorname{im}\mathcal M.
$$

If each $M_i$ has a unit entry in each local factor, its usual determinants $g_i=\det M_i$ give the equality

$$
\dim_K\operatorname{im}\mathcal M=
\sum_{H\subseteq[d]} q_\phi\left(\prod_{i\in H}g_i\right).
$$

In particular, a bound of $r\exp(o(k))$ on the image dimension is sufficient for a torus-invariant parity repair of length at most $r\exp(o(k))$. This construction includes the ordinary quadratic deviations by taking $M_i=\left(\begin{smallmatrix}v_i&1\\u_i&v_i\end{smallmatrix}\right)$. It also allows different diagonal covectors.

## Proof

For each copy restrict its three unselected rows to the complementary labels and form the standard three-row Koszul flattening over $A$. On a pure tensor $a\otimes b\otimes c$, this is the map $u\otimes w\mapsto u(b)c\otimes(a\wedge w)$. Its rank on the scalar permanent $P_3$ is eight over every field. Of the input basis vectors $e_i^*\otimes e_j$, the six with $i\ne j$ map to six distinct coordinate directions with the last label inside the wedge pair. The three vectors with $i=j$ map into the other three coordinate directions. Orient their wedge factors using the volume form. Their $3\times3$ block is skew-symmetric over the integers with all off-diagonal entries $\pm1$. Its determinant is zero and a two-by-two minor is a unit. These facts survive reduction in every characteristic.

After perturbing the first coordinate of $a$ by a formal parameter $t$, the pure-tensor flattening over $A\otimes K((t))$ factors through a free module of rank two. The coordinate is a unit because its multiplication determinant is monic in $t$. Subtracting $(w_1/a_1)a$ from $w$ then makes the first coordinate of $w$ zero without changing $a\wedge w$. Let $F(t)$ be the Kronecker product of the resulting $k$ flattenings. It factors over $A\otimes K((t))$ through free rank $2^k$, with polynomial entries before factorization.

Form the matrix over $A[t]$ given by $F(t)\otimes\bigotimes_i M_i$ and apply $\phi$ entrywise. At $t=0$, each resulting entry is a linear combination of evaluations of visible row words. Index the selected-row blocks by binary strings. Above the block diagonal some position chooses its upper-right entry, which has zero coefficient on the selected label of that position. In each copy, any surviving word must assign every selected label once among the selected rows, since the residual rows use only complementary labels. All selected rows can use only selected labels up to their own index, so the only possible assignment of these labels is the identity. The blocks above the diagonal therefore vanish. Each diagonal block is a nonzero scalar multiple of the scalar external flattening of $P_3^{\otimes k}$ and has rank $8^k$. Choosing a nonsingular minor of this size in each diagonal block produces a block-triangular minor of size $2^d8^k$.

Work over $A_\phi\otimes K((t))$. The free rank-$2^k$ factorization of $F(t)$ implies that $F(t)\otimes\mathcal M$ factors through $2^k$ copies of $\operatorname{im}\mathcal M$ extended to this field. Applying $\phi$ to the entries still factors the linear map of vector spaces through the same intervening space, by restricting its input scalars to $K((t))$ and applying the functional componentwise on the output. Thus its scalar rank is at most $2^k\dim_K\operatorname{im}\mathcal M$. Specialization cannot increase this rank, giving the claimed inequality.

If there is a unit entry in every local factor, elementary operations turn $M_i$ into $\operatorname{diag}(1,g_i)$ up to a unit factor on each local factor separately. Taking the Kronecker product gives one diagonal entry $\prod_{i\in H}g_i$ per subset $H$. The image dimension of each such multiplier is its pairing rank by nondegeneracy on $A_\phi$. Summing proves the formula. For a reduced scheme there is a formula without the pivot hypothesis. On the support points $p$ of nonzero evaluation coefficient, the contribution is $\prod_i\operatorname{rank}M_i(p)$, and these contributions sum to $\dim_K\operatorname{im}\mathcal M$. Thus some factors may have rank zero at a support point, with the entire contribution of that point removed.

The Boolean algebra on $k(n-1)$ square-zero variables, one for each non-anchor label counted separately in each copy, realizes the tensor. In each row assign the corresponding variable to each non-anchor label and $1$ to the anchor. Read out the product of all the variables. A visible word of the permanent uses every variable once, and each other visible word has zero top coefficient. The resulting algebra has length $2^{k(n-1)}$ and is homogeneous in the label weights. This proves the repair consequence. For the standard permanent flattenings see [Han, Ju, and Kim](https://arxiv.org/abs/2503.12032).

## A class covered by row determinants

There are reduced inclusion-minimal examples where row determinants vanish identically and every ordinary quadratic-deviation choice requires exponential rank sum. This holds over any algebraically closed field and for every $n\ge4$.

Fix three complementary labels $A,B,C$ in one copy. For the selected row whose chosen label is $j$, put the row points on the quadric

$$
Q_j=x_j(x_j+x_A)-x_Bx_C.
$$

For the last three rows use any one of these quadrics. Use projective row points in the open chart $x_B\ne0$. The polarization of every chosen quadric has rank four. In particular, the quadric is irreducible, since the polarization of a product of two linear forms has rank at most two. Its coordinate row points in the indicated chart span the row space. Indeed a linear form vanishing on that open dense subset would vanish on the entire irreducible quadric, hence would be divisible by its degree-two equation.

Put $N=n^n$ and $h=\binom{n+1}{2}-1$. Choose $N$ generic Segre points in the product of these row quadrics. They give a basis of the tensor space, since the available Segre points span it and being a basis is an open condition. All basis coefficients of $P_n$ can be taken nonzero. For any fixed slot in the ordered basis, nonvanishing of its coefficient is an open condition and it holds on some basis by permuting a basis in which at least one coefficient is nonzero. These finitely many nonempty opens have nonempty intersection in the irreducible space of configurations. Choose also the projected points so that in each row every $h$ of them impose independent evaluation conditions on quadrics modulo that row's equation. Such conditions are again finitely many nonempty opens. Nonemptiness for any fixed $h$ indices follows because evaluation on the row quadric separates the $h$-dimensional space of quadric restrictions, so one can select $h$ points whose evaluations form a basis of its dual. Thus the projective evaluation scheme is reduced and inclusion-minimal. Its evaluator is unique after fixing any charts, and all point coefficients are nonzero. The same facts hold after taking its external powers, since the points in one copy form a basis and external products of basis vectors form a basis.

Consider any ordinary quadratic deviation in any row on the resulting scheme, using a non-anchor covector $L$ independent of the chosen anchor covector $a$. It has the form $(L/a)^2-U/a$ for some row covector $U$. The quadratic form $L^2-aU$ is nonzero because divisibility of $L^2$ by $a$ would force $L$ proportional to $a$. Its polarization has rank at most three over any field, so it cannot be proportional to the rank-four row equation. It therefore vanishes at at most $b=h-1$ of the one-copy scheme's points. On the reduced scheme $q_\phi$ counts the number of nonzero point values of the multiplier. For any $j$ distinct ordinary deviations in a copy, their product has rank at least $N-jb$ by the union bound. Put $m=n-3$. Summing over the subsets of the $m$ contractions yields a one-copy rank sum at least $2^mN-m2^{m-1}b$.

All multipliers in this calculation are functions of the points in their own copy. Products across copies have support size equal to the product of their support sizes. Although contractions and charts can be chosen anew for each copy, the normalized rank sum on the external powers is uniformly bounded below by

$$
\left[2^m\left(1-\frac{mb}{2N}\right)\right]^k.
$$

The base is greater than one. For $n=4$ it is $63/32$. To see this for all $n\ge4$, observe $mb < n^3\le N$, so $2^m(1-mb/(2N))>2^{m-1}\ge1$. This estimate applies even when the anchors and contracted covectors can be changed and the row-linear correction is arbitrary.

For the determinant theorem, choose the intended rows and selected labels of the construction. On the common chart anchored at $x_B$, use

$$
M_j=\frac{1}{x_B}\begin{pmatrix}x_j&x_B\\x_C&x_j+x_A\end{pmatrix}.
$$

Its determinant vanishes on all scheme points. Thus every nonempty determinant product is zero and the determinant-rank sum equals $r$. The resulting sufficient theorem gives parity repair at no length cost on this family.
