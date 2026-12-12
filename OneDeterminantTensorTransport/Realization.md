# Every determinant coset occurs on a concise matrix pencil

**Theorem.** Let $k=\mathbb F_q$, $m=q-1>1$, and $K=(\mathbb Z/m)^3$ in logarithmic notation. There is a single format $(r,n,n)$ depending only on $q$, with $r,n$ divisible by $m$, such that every nonempty affine subgroup of $K$ occurs as the simultaneous determinant set of two concise tensors in this format. The source can always be taken as an upper bidiagonal pencil with a formally nonzero determinant polynomial. There are arbitrarily large common formats of this kind.

Use bilinear coordinates $hA(v)g^{-1}=B(fv)$ with determinant order $(f,g,h)$. Any conversion to three natural tensor actions changes signs of some coordinates and preserves the assertion. It suffices to realize every subgroup on a self-comparison. Postcomposing the target by arbitrary diagonal changes translates that subgroup arbitrarily and preserves concision.

## 1. The pencil

Choose at most three generators $(a_i,b_i,c_i)$ of the required subgroup $H$, padding with zero triples to use indices $1,2,3$. Such generators exist by lifting $H$ to a lattice containing $m\mathbb Z^3$ in $\mathbb Z^3$ and taking a basis. Include a fourth triple indexed by zero equal to the negative sum of the others.

Take $V=\bigoplus_{i=0}^3 V_i$. Choose $r_i=\dim V_i\ge3$ congruent to $a_i$ modulo $m$. Their sum is divisible by $m$. For each $i$ mark in $V_i^*$ the coordinate forms and the sums of consecutive coordinate forms. Regard them as forms on the whole of $V$. They are pairwise nonproportional, including in characteristic two. Fixing every one of these lines forces the dual action to be scalar on each $V_i^*$.

Give every marked form a distinct positive integer multiplicity. Arrange that the total $n_i$ in each block is congruent to $c_i-b_i$ modulo $m$. This is possible by making all but one multiplicity per block distinct large multiples of $m$, then taking the exceptional ones successively larger in the required residue classes. Put $n=\sum n_i$, a multiple of $m$. Make it large enough that among $j=1,\ldots,n-1$ there are at least $3(m-1)$ positions with $n-j\equiv1\bmod m$.

List the forms with these repetitions as $\lambda_1,\ldots,\lambda_n$, writing $i_j$ for the block of $\lambda_j$. Put them on the diagonal of the $n$ by $n$ pencil $A(v)$. For each $1\le j<n$ put a form $\mu_j$ on its superdiagonal in position $(j,j+1)$. We will specify its block $e_j$ below. Within any desired block we can choose $\mu_j$ outside $\operatorname{span}\{\lambda_j,\lambda_{j+1}\}$ because $r_{e_j}\ge3$. All other entries are zero.

The diagonal forms span $V^*$ and
$$
 \det A(v)=\prod_{j=1}^n\lambda_j(v)
$$
is nonzero as a polynomial. Consequently the label map has zero kernel and the two matrix modes have no common kernel or cokernel, since the pencil is invertible over the rational function field. This proves concision. The argument uses polynomial identities, even when there is no invertible slice rational over $k$.

## 2. All automorphisms

For any self-comparison, taking formal determinants shows that $f$ preserves each marked line in the dual action by unique factorization and distinct multiplicities. Thus $f$ acts by scalars $t_i$ on $V_i$. Conversely assign any $t_i\in k^\times$ and construct diagonal $g,h$ with diagonal entries $g_j,h_j$ given by
$$
 g_1=1,\qquad h_j=t_{i_j}g_j,\qquad
 g_{j+1}=g_j t_{i_j}/t_{e_j}\quad(j<n).
$$
These satisfy the comparison on every entry.

We must exclude unseen determinant freedom for a fixed label. Consider an ordered self-comparison $hA(v)=A(v)g$. The two matrices preserve the standard prefix flags. Here is the proof. For the first coordinate vectors on the matrix input and output, set $x=g e_1$ and $y=h e_1$. Then $A(v)x=\lambda_1(v)y$. If the last nonzero coordinate of $x$ were $j>1$, row $j$ would force $\lambda_j$ proportional to $\lambda_1$, and row $j-1$ would force $\mu_{j-1}$ into the span of $\lambda_{j-1},\lambda_j$. This is excluded. So both $x$ and $y$ are on their first coordinate lines, and the diagonal entries there coincide. Passing to the quotient by the first lines gives the same situation on a shorter chain. This proves upper triangularity and equality of corresponding diagonal entries throughout.

Now the $(j,j+1)$ comparison is
$$
 (h_{jj}-g_{j+1,j+1})\mu_j
 =g_{j,j+1}\lambda_j-h_{j,j+1}\lambda_{j+1}.
$$
It forces adjacent diagonal values to agree. All diagonal entries therefore equal a common scalar. Both determinants are one since $m\mid n$. Two comparisons for the same label differ by such an ordered comparison. The diagonal lifts above consequently give the full determinant set.

## 3. Prescribing the exponents

Use $\epsilon_i$ for the standard basis vectors in the four-dimensional exponent module $(\mathbb Z/m)^4$. The exponent vectors of the three determinants as monomials in the $t_i$ are
$$
 (r_i)_i,\qquad
 B=\sum_{j=1}^{n-1}(n-j)(\epsilon_{i_j}-\epsilon_{e_j}),\qquad
 B+(n_i)_i .
$$
Start with all $e_j=0$. The sum of the coordinates of $B$ is zero. At a reserved position of weight one modulo $m$, switching $e_j$ from $0$ to $i$ adds $\epsilon_0-\epsilon_i$. For each $i=1,2,3$ use between zero and $m-1$ of its reserved positions to attain $B_i=b_i$. The zeroth coordinate then follows automatically. The choice of $\mu_j$ in its assigned block remains possible independently at every position.

The three exponent rows are now exactly $(a_i)_i,(b_i)_i,(c_i)_i$ modulo $m$, so the determinant image is precisely $H$.

To see the common-format assertion, first equalize $r$ across the finitely many subgroups by adding multiples of $m$ to $r_0$ before choosing multiplicities. Then choose the indicated multiplicities for each group. Finally equalize $n$ by adding a multiple of $m$ to the largest individual multiplicity of each construction. It stays unique and preserves every residue condition. Make these choices before assigning the superdiagonal positions. The same reasoning allows arbitrarily large common sizes. Alternatively, sizes can be chosen uniformly without listing subgroups by taking $r_i$ between $3$ and $m+2$ first, padding to a common sum, and leaving a sufficiently large final multiplicity on a designated form to reach a common multiple of $m$.

## Consequence for methods

The character-image lower bound in [OneMode](OneMode.md) holds even with the promise of a genuine concise tensor pair in a known common format, provided the algorithm's only information about the pair is the queried determinant images. The proof compares pairs in that same format. It does not constrain algorithms that inspect the pencil entries. In fact the construction deliberately displays information in the entries that a scalar projection discards.
