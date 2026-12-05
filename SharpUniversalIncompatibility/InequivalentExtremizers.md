### Inequivalent extremizers in dimension eight

There are uncountably many inequivalent sharp triples in dimension eight,
even up to simultaneous unitary conjugation and permutations of settings
and outcomes. To construct them, work in $\mathbb C^4\otimes\mathbb C^2$
and represent the unit quaternions by their standard complex $2\times2$
unitary matrices, with adjoint given by quaternion conjugation. Index
rows and columns by $0,1,2,3$, and set
$$
H=\begin{pmatrix}
 1&1&1&1\\ 1&-1&1&-1\\ 1&1&-1&-1\\ 1&-1&-1&1
 \end{pmatrix},
 \qquad (E_0,E_1,E_2,E_3)=(1,\mathbf i,\mathbf j,\mathbf k).
$$
For a real parameter $\alpha$, define
$$
U=\cos\alpha+\mathbf j\sin\alpha,\quad
 m_{ab}=\mathbf 1_{\{a\in\{1,3\},\,b\in\{2,3\}\}},\quad
 W_{ab}=H_{ab}U^{m_{ab}},\quad Z_{ac}=H_{ac}E_a.
$$
Let $P$ be the coordinate PVM and let the column blocks of $W/2$
and $Z/2$ be the outcome isometries for $Q$ and $R$.
The matrix $Z/2$ is unitary by rowwise unitary multiplication. The
modified columns $2,3$ of $W/2$ stay mutually orthonormal since
their entries in each row have the same unitary factor. Each unmodified
column is orthogonal to either modified column separately on rows
$\{1,3\}$ and on rows $\{0,2\}$. Indeed, columns $2,3$ of $H$
are opposite on the first set and equal on the second, and taking the sum
and difference of their inner products with an unmodified column gives
the two partial inner products. This proves unitarity of $W/2$.

The overlaps with the coordinate PVM are unbiased since all the blocks
of $W$ and $Z$ are unitary. To check the remaining relations, fix
$b,c$ and put $M_{bc}=\tfrac12\sum_e W_{eb}^*Z_{ec}$, the normalized
overlap for $Q,R$. For $e\ne a$, the product
$W_{ab}W_{eb}^*Z_{ec}Z_{ac}^*$ is, up to sign,
$U^{m_{ab}-m_{eb}}E_eE_a^*$. The factor $E_eE_a^*$ is
skew-Hermitian. If the exponent is nonzero, the two rows are on
opposite sides of $\{1,3\}$, so this factor anticommutes with
$\mathbf j$ and $U^s E_eE_a^*=E_eE_a^*U^{-s}$ for every integer
$s$. Hence the product is skew-Hermitian in either case.
The off-diagonal terms in $M_{bc}^*M_{bc}$ cancel in adjoint pairs
by unitary conjugation of these products, and the diagonal terms sum
to $I_2$. Thus $M_{bc}$ is unitary. The Hermitian part of
$W_{ab}M_{bc}Z_{ac}^*$ is $I_2/2$, coming from the term $e=a$.
Cyclic permutation of these three unitary factors preserves this
Hermitian part by conjugation. This gives the three anchored
identities for a $3$-fold unbiased triple, so each triple has
visibility $\eta_\star$. [Designolle and Farkas, Eq. (9) and Eq. (20)](https://arxiv.org/html/2609.20728v1)

For an ordered unbiased pair with normalized overlap blocks $T_{ab}$,
changes of outcome isometries act as $T_{ab}\mapsto L_a^*T_{ab}R_b$.
Thus each product $T_{ab}T_{eb}^*T_{ef}T_{af}^*$ changes by conjugation.
The finite multiset of their traces over all ordered setting pairs,
distinct rows and distinct columns is invariant under unitary conjugation
and relabeling. For $P,Q$ the product with $a=1,e=0,b=2,f=0$ is $U$.
Its trace $2\cos\alpha$ is injective on $(0,\pi/2)$, so any given
equivalence class accounts for only finitely many parameters there.

At $\alpha=\pi/2$, the above $P,Q$ product is the nonscalar block
$\mathbf j$. Also,
$$
\begin{aligned}
 2M_{00}&=1+\mathbf i+\mathbf j+\mathbf k,&
 2M_{20}&=1+\mathbf i-\mathbf j+\mathbf k,\\
 2M_{21}&=1-\mathbf i-\mathbf j-\mathbf k,&
 2M_{01}&=1-\mathbf i+\mathbf j-\mathbf k .
\end{aligned}
$$
Consequently $M_{00}M_{20}^*M_{21}M_{01}^*=\mathbf k$, so $Q,R$
also has a nonscalar product. Reversing an ordered pair takes each
product to a conjugate of its adjoint, so the property of having only
scalar products depends only on the unordered pair. The $P,R$ pair has
only scalar products because $Z_{ac}=H_{ac}E_a$.

In the construction of Designolle and Farkas, the coordinate
measurement has scalar products of this form with each of the other
two measurements, since both overlap arrays have scalar blocks after
independent row gauges. The count of pairs having only scalar products
is invariant under relabeling, which distinguishes the example at
$\alpha=\pi/2$ from every triple in that construction. [Designolle and Farkas, Theorem 7](https://arxiv.org/html/2609.20728v1#S3.SS3)
