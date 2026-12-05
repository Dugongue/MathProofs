# Parity repair from square-zero row contractions

Let $P_n=\sum_{\sigma\in S_n}e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(n)}$. Keep all $nk$ row factors of its external power separate. An apolar scheme of length $r$ gives, after choosing a common chart for each row, a finite commutative algebra $A$ of dimension $r$, row-coordinate evaluations $a_{bij}\in A$, and a linear functional $\phi:A\to K$ satisfying

$$
\phi\left(\prod_{b=1}^k\prod_{i=1}^n a_{bi,j(b,i)}\right)
 = [\text{the labels in each copy form a permutation}].
$$

Indeed the ring of the scheme in these charts has dimension $r$. A choice of nonvanishing sections trivializes the Segre line bundle on the scheme and apolarity extends its tensor of evaluations to a functional on $A$. Over an algebraically closed field, a common chart exists for each row since the scheme has finite support.

## Square-zero contraction criterion

Assume characteristic two. Suppose that in copy $b$ one can select $d_b\le n-1$ distinct rows and linearly independent covectors from their label spaces whose evaluations in $A$ square to zero. Identify the label spaces with the same $K^n$ when testing independence. Put $m_b=n-d_b$. Then

$$
r\ \ge\ 2^{\sum_b d_b}\prod_b L_{m_b},\qquad
L_1=1,\quad L_2=2,\quad L_3=4,\quad
L_m=\binom{m}{\lfloor m/2\rfloor}\quad (m\ge4).
$$

In arbitrary characteristic the same bound holds if the chosen covectors in each copy are distinct members of the coordinate dual basis. The remaining row labels may be relabeled after the contractions.

In particular, $n-3$ such contractions per copy suffice when $n\ge3$. The resulting estimate $r\ge2^{k(n-1)}$ gives a fully parity-graded replacement of length at most $r$. If all but $h$ copies meet the criterion, the same replacement has length at most $2^{(n-1)h}r$. Thus $h=o(k)$ suffices for subexponential overhead at fixed $n$.

### Proof

Write $v_1,\ldots,v_d$ for all the selected evaluations and $s=v_1\cdots v_d$, where $d=\sum_b d_b$. In characteristic two the scalar evaluation of $P_n$ on row covectors is their determinant. Complete the selected covectors to a basis of the dual label space in each copy. Restrict the remaining rows to the span of the complementary basis elements. The resulting tensor is $P_{m_b}$ multiplied by the nonzero determinant of the basis change. In arbitrary characteristic, contraction with distinct coordinate covectors retains exactly the terms that use those labels in the prescribed rows. For every copy the residual tensor on the other labels is $P_{m_b}$.

Combining the restrictions over all copies gives $s\ne0$. Let $Q=A/\operatorname{Ann}_A(s)$. The functional $u\mapsto\phi(su)$ descends to $Q$. Dividing by the product of the nonzero basis determinants in characteristic two then gives an evaluation model of the residual external product over $Q$. Its length is $q=\dim_K sA$.

The algebra $B=K[z_1,\ldots,z_d]/(z_1^2,\ldots,z_d^2)$ acts on $A$ through $z_i\mapsto v_i$. Choose $a_1,\ldots,a_q\in A$ such that $sa_1,\ldots,sa_q$ are a basis of $sA$. The map $B^q\to A$ with standard generators sent to the $a_i$ is injective. To see this, the socle of $B^q$ is spanned by $z_1\cdots z_d$ times its standard generators. Every nonzero submodule meets the socle, by taking a maximal nonzero power of the maximal ideal applied to that submodule. The map is injective on the socle by construction. Consequently $r\ge2^dq$.

For $m=1$ use the rank-one scalar flattening. For $m=2$ use the matrix flattening with rank two. For $m\ge4$ split the rows into groups of sizes $\lfloor m/2\rfloor$ and $\lceil m/2\rceil$. The coefficient matrix has one nonzero all-ones block for each choice of the labels used in the first group. Distinct choices have disjoint row and column sets. Its rank is $L_m$. Each of these flattenings factors through a free module of dimension one for a decomposable tensor over an arbitrary coefficient ring.

For $m=3$ use the Koszul flattening $V^*\otimes V\to V\otimes\bigwedge^2V$, defined on a simple tensor $a\otimes b\otimes c$ by $u\otimes w\mapsto u(b)c\otimes(a\wedge w)$. For $P_3$, split the source basis $e_i^*\otimes e_j$ into $i\ne j$ and $i=j$. The six off-diagonal basis elements map to the six distinct output basis elements with third-row label $j$ and wedge label pair the complement of $i$. On the remaining three basis elements the matrix is skew-symmetric with zero diagonal and all off-diagonal entries $\pm1$, using output wedge orientations from the volume form. This matrix has determinant zero over every field, including characteristic two, and a nonzero two-by-two minor. Thus the Koszul rank is eight.

The Koszul flattening of a simple tensor over $Q$ factors through rank two whenever the first coordinate of $a$ is a unit. In this case $a\wedge w$ is determined by the two coordinates of $w-(w_1/a_1)a$ beyond the first. If $a_1$ is arbitrary, perturb it by $t$ and work in $Q\otimes_K K((t))$. Multiplication by $a_1+t$ has determinant monic in $t$, so $a_1+t$ is a unit. This applies even when the projected row on the residual label space has no unit coordinate in $Q$.

Take the Kronecker product of all these flattenings. Over $Q\otimes_K K((t))$ the flattening of the perturbed simple tensor factors through a module of dimension $2^c$, where $c$ counts the copies with $m_b=3$. Applying the residual functional to every matrix entry factors the resulting scalar matrix through the underlying $K((t))$-vector space of that module, of dimension $2^c q$. The matrix entries are polynomials in $t$, so all larger minors still vanish at $t=0$. There the rank is the product of the ranks of the scalar flattenings of the $P_{m_b}$. Dividing by $2^c$ yields $q\ge\prod_b L_{m_b}$.

For the parity-graded replacement use one variable $z_{bj}$ for each nonanchor label $j\ge2$ in each copy. Assign the same $z_{bj}$ to every row coordinate of label $j$ in copy $b$ and assign $1$ to the anchor coordinates. In the Boolean quotient by all $z_{bj}^2$, read out the coefficient of $\prod_{b,j}z_{bj}$. This gives exactly the external permanent and has length $2^{k(n-1)}$. Each variable has its own label grading, so the kernel is label-torus invariant. $\square$

### A row-wise Frobenius test

In characteristic two, let the Frobenius rank of a row be the dimension of the linear span of the squares of its $n$ evaluated coordinates. The covectors with square-zero evaluations form a subspace of dimension at least $n$ minus that rank. This follows by linearizing the condition $\sum_j u_j^2 a_{bij}^2=0$ over a perfect field. Therefore $n-3$ rows of Frobenius rank at most three in one copy suffice. Each corresponding subspace has dimension at least $n-3$, so one can choose independent covectors greedily. In charts where the first coordinate is one, the sufficient condition can also be expressed using only the other coordinates. It suffices that $n-3$ rows have the squares of those coordinates spanning a subspace of dimension at most two.

The same estimate applies to a characteristic-zero evaluation algebra given integrally over a discrete valuation ring with residue characteristic two, if the algebra is finite free and its reduced coordinates satisfy the characteristic-two criterion. Its length equals that of the reduced algebra. An integral evaluating functional suffices. Alternatively, suppose the span of the visible row words is saturated in the finite free algebra and the generic evaluator has the prescribed integral values on those words. The evaluator then extends, because a saturated submodule of a finite free module over a discrete valuation ring is a direct summand.

## Repair using the ranks of square products

The same contractions can be used when none of their evaluations square to zero. For $g\in A$, let $q_\phi(g)$ denote the rank of the pairing $(a,b)\mapsto\phi(gab)$ on $A$. Select $d_b$ linearly independent covectors in distinct rows per copy in characteristic two, or distinct coordinate covectors in distinct rows in arbitrary characteristic. Write $v_1,\dots,v_d$ for their evaluations, $d=\sum_b d_b$, and $s=\prod_i v_i$. Then

$$
2^{d}\prod_b L_{n-d_b}
\ \le\ 2^{d}q_\phi(s)
\ \le\ \sum_{H\subseteq[d]} q_\phi\left(\prod_{i\in H}v_i^2\right).
$$

In particular, select $n-3$ contractions per copy for fixed $n\ge3$. If the sum on the right is at most $r\exp(o(k))$, there is a fully parity-graded replacement of length at most $r\exp(o(k))$. A sufficient case is that all products of $h+1$ distinct squares pair to zero, with $h=o(k)$. The sum is then bounded by $r\sum_{j\le h}\binom dj$, since every product on more than $h$ indices also pairs to zero.

**Proof.** The quotient by $\{a\in A: \phi(saA)=0\}$ has dimension $q=q_\phi(s)$. The residual functional on this quotient gives the restricted external tensor $\bigotimes_bP_{n-d_b}$ up to a nonzero scalar. The same flattenings as above therefore give $q\ge\prod_b L_{n-d_b}$.

Choose $a_1,\ldots,a_q,b_1,\ldots,b_q\in A$ so that $(\phi(sa_u b_v))_{u,v}$ is invertible. For each subset $I$ put $v_I=\prod_{i\in I}v_i$. Form a block matrix indexed by two subsets $I,J\subseteq[d]$, with block entries $(\phi(v_I v_{J^c}a_u b_v))_{u,v}$. Keep only the blocks with $I\subseteq J$. The resulting matrix is block upper triangular in an ordering by cardinality, with every diagonal block equal to the chosen invertible matrix. Its rank is $2^dq$.

The mask $[I\subseteq J]$ equals $\sum_{H\subseteq I\setminus J}(-1)^{|H|}$ over any field. The matrix term indexed by $H$ has zero blocks outside rows $I\supseteq H$ and columns $J$ disjoint from $H$. On those rows and columns its entries are the pairing of $v_{I\setminus H}a_u$ and $v_{J^c\setminus H}b_v$ with multiplier $\prod_{i\in H}v_i^2$. Its rank is at most $q_\phi(\prod_{i\in H}v_i^2)$. Sum these upper bounds on the rank of the masked matrix. $\square$

### Quadratic defects relative to row covectors

Suppose the selected covectors are distinct coordinate covectors whose labels exclude the anchor label of their copy. Use that common anchor in the selected rows. Order the selected positions. In position $i$, let $u_i$ be the evaluation of any covector in the span of the complementary labels and the selected labels of that copy with index at most $i$. Then

$$
2^d\prod_b L_{n-d_b}\ \le\
\sum_{H\subseteq[d]}q_\phi\left(\prod_{i\in H}(v_i^2-u_i)\right).
$$

In particular one may use an arbitrary monic scalar quadratic $v_i^2-\delta_i v_i-\gamma_i$ at each position. For a reduced diagonal sign scheme in characteristic different from two, taking $u_i=1$ gives the bound $r$ because $v_i^2=1$ in the anchor chart. In characteristic two the argument also allows the selected independent noncoordinate covectors if all chart covectors on the selected rows lie in the complementary dual label subspace used for the residual restriction.

To prove the inequality, let $F(t)$ be the residual flattening matrix of the simple row evaluations over $A$, without application of $\phi$. Perturb the residual first coordinates in the three-row Koszul factors by $t$, as in the proof above. Over $A\otimes_KK((t))$ the matrix factors as $U(t)V(t)$ through a free module of dimension $c=2^{\#\{b:n-d_b=3\}}$. All entries of $F(t)$ are polynomials.

For each $H\subseteq[d]$ form the scalar block matrix indexed by $I,J\subseteq[d]$ whose blocks are zero unless $H\subseteq I\setminus J$. In such a block apply $\phi$ entrywise to

$$
v_{I\setminus H}v_{J^c\setminus H}
\left(\prod_{i\in H}(v_i^2-u_i)\right)F(t).
$$

Its rank is at most $c\,q_\phi(\prod_{i\in H}(v_i^2-u_i))$ because the blocks use the row factors $v_{I\setminus H}U(t)$ and the column factors $v_{J^c\setminus H}V(t)$. Sum with signs $(-1)^{|H|}$. For each $I,J$, this replaces factors $v_i^2$ on $I\setminus J$ by $u_i$.

Order the subsets by the integer represented by their incidence bits, with index $d$ the most significant bit. If $I<J$, the largest differing index $j$ belongs to $J\setminus I$. At $t=0$ the evaluated block uses the anchor in row $j$, and all replacements $u_i$ satisfy $i<j$. Thus every covector in the copy of $j$ has zero component on its selected basis covector of index $j$. Each evaluation vanishes by the missing-label property for the permanent or by alternation for noncoordinate covectors in characteristic two. The sum at $t=0$ is block lower triangular. Every diagonal block retains all selected contractions and is the scalar flattening of the residual external tensor. Choose any nonsingular minor of this diagonal block with size at least $c\prod_b L_{n-d_b}$. Retaining it in every block produces a nonsingular block lower triangular minor. Rank cannot increase on specialization, so the size of this minor gives the inequality.

### Linearly deep square products with subexponential repair

Fix $n\ge4$, put $D=k(n-1)$ and $d=k(n-3)$, and start with the Boolean algebra on the $D$ nonanchor labels. Attach a single chain $K[w]/w^{D+1}$ by the fiber product over $K$, identifying $w^D$ with the Boolean top monomial $y$. In each copy select $n-3$ positions with distinct rows and nonanchor labels. At each selected position use the coordinate $z_{bj}+w$, and elsewhere retain the Boolean row coordinates. The evaluating functional reads the coefficient of $y$. An actual row word can use the chain in at most $d<D$ positions, so its evaluation equals its Boolean part.

One can pass to the subalgebra generated by the row coordinates and then take the quotient by the radical of the evaluation pairing. It still has length $r\ge2^D$. Indeed for each label there is a row using its unmodified Boolean coordinate. The entire Boolean algebra lies in the generated subalgebra, and its own pairing is nondegenerate.

Choose the selected coordinates as contractions, so all $v_i^2=w^2$. Products of $h$ distinct squares pair nontrivially for every $h\le\min(d,\lfloor D/2\rfloor)$ by multiplying by $(z_{bj}+w)^{D-2h}$ for any selected position when $h>0$. Their nonzero depth is linear in $k$, and the number of nonzero square-product pairings grows exponentially. Every nonempty square product lies in the chain ideal, so its pairing rank is at most $D+1$. The sum in the theorem is at most

$$
r+(D+1)2^d\ \le\ r\left(1+(D+1)4^{-k}\right).
$$

Thus the criterion certifies parity repair at asymptotically unit overhead for this choice of contractions despite linear depth.

## All rows can have maximal Frobenius rank near the Boolean length

Here is a characteristic-two family showing why the row-wise test requires a hypothesis even on inclusion-minimal Gorenstein schemes. Put $D=k(n-1)\ge3$. Let $B_0$ be the Boolean algebra on the $D$ nonanchor labels, with top monomial $y$. Attach one chain $K[w_{bij}]/w_{bij}^{D+1}$ for every nonanchor row coordinate by taking the fiber product with $B_0$ over the residue field. Identify every chain socle $w_{bij}^D$ with $y$. Mixed positive-degree products of distinct factors vanish. Put $x_{bij}=z_{bj}+w_{bij}$ for the nonanchor evaluations, put $1$ for the anchors, and read out the coefficient of $y$.

An actual row word uses every chain at most once. Its evaluation equals its Boolean part. Pass to the subalgebra generated by the row coordinates and quotient by the radical of the associative evaluation pairing. This is a standard-graded local Gorenstein evaluation algebra for the same tensor. Nondegeneracy of the pairing implies that every nonzero ideal contains an element with nonzero evaluation. Any functional giving the tensor must send $y$ to one, because an actual permutation word has value $y$. Since the algebra is graded with one-dimensional degree-$D$ part, every nonzero ideal meets that part. Consequently no proper subscheme of this scheme is apolar.

The squares of all nonanchor coordinates are linearly independent in the quotient. A linear combination with nonzero coefficient of $w_{bij}^2=x_{bij}^2$ pairs nontrivially with $x_{bij}^{D-2}$, since $w_{bij}^D=y$ and the other chains have zero mixed products. Together with $1$ these squares give full Frobenius rank in every row. In a different chart at the support point a row covector is divided by a common unit, preserving which covectors square to zero.

The length is at most $2^D+kn(n-1)(D-1)$ by construction and at least $2^D$. For the lower bound, fix one row coordinate for each label. In degree $d$, take the squarefree products of these coordinates on all $d$-element label subsets. Pair these against products on the complements of the same subsets. Every pairing uses at least two label coordinates because $D\ge3$ and no chosen coordinate occurs more than twice. Thus no chain contributes. The Boolean contribution is one precisely for equal subsets. These degree-$d$ products stay independent after taking the pairing quotient, which gives the claimed lower bound by summing over $d$.

The length ratio to $2^D$ tends to one for fixed $n$ as $k$ grows. This construction itself admits the Boolean replacement. It shows that maximal Frobenius rank in each row is compatible with existence of a parity repair of no length cost.

The estimate above uses the socle bound for actual apolar schemes to amplify the residual flattenings. For the general tensor flattening context see [Han, Ju, and Kim, *Recursive Koszul flattenings of determinant and permanent tensors*](https://arxiv.org/abs/2503.12032).
