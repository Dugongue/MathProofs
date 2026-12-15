# Compressing mixtures of independent, identically distributed observations

**Written proofs for independent review.** All ranks below are over the reals. Inputs use binary rationals and explicit arrays. For every fixed $d\ge 2$, the following problem is $\exists\mathbb R$-complete under deterministic polynomial-time many-one reductions.

> Given a rational probability law of $d$ categorical observations, a rational representation of that law as a finite mixture of i.i.d. laws, and an integer $k$, can the same law be represented using at most $k$ components?

The new components can have arbitrary real probabilities. The supplied representation can be checked directly. The conclusion holds also if the smaller mixture is allowed to approximate the law arbitrarily closely. When $d=2$, the joint probability matrix can be positive definite.

Write $r_+(A)$ for the minimum number of products of nonnegative vectors summing to an array $A$, allowing different vectors in different modes. Write $c_d(T)$ for the minimum number of terms $w v^{\otimes d}$, $w\ge 0$, $v\ge 0$, summing to $T$. This is completely positive rank. We prove two precise transfers.

* For every fixed $d\ge 2$, an arbitrary nonnegative array $A$ of order $d$, with sum of dimensions $n$, gives a symmetric completely positive tensor $T$ in dimension $O_d(n)$ with $c_d(T)=B+r_+(A)$. The integer $B$ depends only on the format. A rational decomposition is supplied for rational inputs.
* For an $m\times l$ matrix $A$ there is a positive definite version in dimension $N=m+l+O(\sqrt m+\sqrt l)$ with $c_2(T)=N+r_+(A)$. Thus here the nonnegative rank is exactly the excess of completely positive rank over ordinary rank.

Both transfers recover a factorization of $A$ from any target decomposition, losing at least the indicated offset in length. The constructions use zeros. They give no claim about strictly positive entries or hardness of testing membership in the cone without a length bound.

We use the $\exists\mathbb R$-completeness of nonnegative matrix rank due to [Yaroslav Shitov, Theorem 7](https://vixra.org/pdf/2101.0167v1.pdf), also see [the universality preprint](https://arxiv.org/abs/1606.09068). Shitov already established completeness for matrix completely positive rank. His Example 21 and Theorem 24 use a four-cycle and quadratically many auxiliary coordinates. The arguments here use higher moments for arbitrary order and a different matrix construction to control dimension and the exact excess above rank. No priority claim is intended.

## 1. Reserving one block of a symmetric tensor

Use disjoint coordinate sets $I_1,\ldots,I_d$ of the given sizes, called the original groups. The block with exactly one index from each group must equal $A$ in group order. Put $S=\sum A_{i_1\dots i_d}$.

First form a rational tensor $P_0$ by adding, for each entry, the term
$$
 A_{i_1\dots i_d}(e_{i_1}+\cdots+e_{i_d})^{\otimes d}.
$$
Here and below the index $i_j$ labels a coordinate in $I_j$. Another extension $P$ comes from any product decomposition of $A$. Normalize each nonzero factor to coordinate sum one, collecting the product of its original sums in a weight $w$. Replace this weighted product by $w v^{\otimes d}$ where $v$ concatenates the normalized factors. The weights sum to $S$. Both extensions have the prescribed block and all their entries lie in $[0,S]$.

The symmetric difference $P_0-P$ is supported on index multisets missing a group. We will write it as
$$
 P_0-P=\sum_{a=1}^L b_a v_a^{\otimes d},\qquad |b_a|\le S,
$$
where $L=O_d(n^d)$ and every $v_a$ is a fixed nonnegative integer vector missing a designated group $h(a)$. Indeed for each such multiset list its entries $i_1,\ldots,i_d$ with multiplicities $m_i$. Its symmetric indicator tensor is
$$
 \frac{1}{\prod_i m_i!}
 \sum_{\varnothing\ne J\subseteq [d]}(-1)^{d-|J|}
 \Big(\sum_{j\in J} e_{i_j}\Big)^{\otimes d}.
$$
Inclusion-exclusion retains precisely the words using every labeled position, and each distinct word then occurs $\prod_i m_i!$ times. Use a separate label $a$ for each summand, even for repeated directions, and designate the first group missing from the entire multiset. This proves the bound and makes the list independent of the decomposition.

## 2. Varying the last moment with all earlier moments fixed

Let $\eta=4^{-d}/2$. For $|u|\le\eta$ consider the roots $t_0(u),\ldots,t_{d-1}(u)$ of
$$
 \prod_{j=1}^d(X-j)-u=0
$$
in increasing order. Each interval $[j-1/4,j+1/4]$ contains one root. The unperturbed product has opposite signs at its endpoints, with absolute values at least $4^{-d}$. Thus all roots are positive and simple. By Newton's identities their power sums through degree $d-1$ are constant, and
$$
 \sum_s t_s(u)^d - \sum_s t_s(0)^d=d u.
$$
Indeed only the constant coefficient changes, by $-u$, and its multiplier in the last identity is $d$.

For each missing group $h$ allocate $d$ disjoint sets of auxiliary coordinates, called parts. Each coordinate in a part has labels $(j,s)$, with $1\le j\le q$ and $s\in\mathbb Z/d\mathbb Z$. Take $q$ the least positive integer with $q^d\ge L$. Assign to each $a$ with $h(a)=h$ a distinct tuple $(j_1,\ldots,j_d)$ from $[q]^d$. The total dimension is $n+d^3 q=O_d(n)$.

For this $a$ and $s=(s_1,\ldots,s_d)$ write $z_{a,s}$ for the sum of the $d$ coordinate vectors labeled $(j_i,s_i)$ in the respective parts for $h(a)$. Set $C=(1+S)/\eta$ and define
$$
 Q_a(u)=C\sum_{s\in(\mathbb Z/d\mathbb Z)^d}
 \big(z_{a,s}+t_{s_1+\cdots+s_d}(u)v_a\big)^{\otimes d}.
$$
A mixed entry using $k$ original coordinates and $d-k$ auxiliary coordinates, $1\le k<d$, fixes at most $d-k$ residues, or is zero if incompatible. At least one residue remains free. The sum of residues is therefore uniformly distributed over all completions, so the entry uses only the constant $k$-th power sum. Pure auxiliary entries are constant as well. On the original coordinates each root occurs $d^{d-1}$ times, giving
$$
 Q_a(u)-Q_a(0)=C d^d u\,v_a^{\otimes d}.
$$

## 3. Equality of lengths

Output
$$
 T=P_0+\sum_a Q_a(0),\qquad B=L d^d.
$$
This gives an explicit rational representation since $t_s(0)=s+1$ for representatives $0,\ldots,d-1$. Given an optimal decomposition of $A$, form $P$ as above. For $u_a=b_a/(C d^d)$ we have $|u_a|\le\eta$ and
$$
 T=P+\sum_a Q_a(u_a).
$$
This proves the upper bound with $B$ additional terms.

Conversely, consider any power decomposition with positive weights and nonzero nonnegative vectors. Two distinct coordinates in one auxiliary part never occur together in the displayed construction. The tensor entry with one of them repeated $d-1$ times and the other once is zero. Hence no vector in any decomposition uses both. The same argument forbids mixing auxiliary coordinates for different $h$ and forbids using an auxiliary coordinate for $h$ together with an original coordinate in $I_h$.

Each of the $B$ distinct tuples specified by $(a,s)$ has a strictly positive entry on its $d$ auxiliary coordinates. At least one term must cover each tuple, and a term covers at most one by the prohibitions just proved. Every term touching an auxiliary coordinate vanishes on the prescribed block. Restricting the remaining terms to that block recovers a nonnegative product decomposition of $A$. This gives the matching lower bound.

## 4. A smaller positive definite matrix construction

Let $A$ be a nonnegative rational $m\times l$ matrix, $m,l\ge 1$. For each side of size $p\in\{m,l\}$ use a separate copy of the following construction even if $m=l$. Choose $a=1+\lceil\sqrt{p+1}\rceil$. Take a bipartite graph with $a$ vertices on each side. Include all edges incident to the first vertex on either side, then any $p+1$ further edges. There is room since $(a-1)^2\ge p+1$. With $v=2a$ vertices and $e=v+p$ edges, form the $v\times e$ incidence matrix $H$, changing one incidence of the first further edge from 1 to 2. The first $v-1$ edges form a spanning tree. A left null vector has opposite values on opposite sides by the tree edges and is zero by the modified edge. Thus the first $v$ columns are invertible as a square matrix.

Choose a rational $p\times e$ matrix $W$ with last $p$ columns the identity and $WH^{\mathsf T}=0$, solving on the first $v$ columns. Then $WW^{\mathsf T}\succeq I$. The row $b$ obtained by summing the rows of $H$ is strictly positive and orthogonal to every row of $W$.

Use the known factorization $A=U_0V_0^{\mathsf T}$ with $U_0=A$ and $V_0=I_l$. On each side denote its corresponding factor by $F_0$. Choose the integer
$$
 D=1+\lceil (m+l)(1+S)\rceil.
$$
For any optimal factorization $A=UV^{\mathsf T}$ we may normalize each pair of nonzero columns to have equal coordinate sums. Each pair's common sum is the square root of its mass, so on either side the corresponding $F$ has squared Frobenius norm at most $S$. In particular $D^2>S$.

Define
$$
 R_0=D^2 WW^{\mathsf T},\quad
 M=1+\lceil\operatorname{tr}(R_0+F_0 F_0^{\mathsf T})\rceil,\quad
 Y_0=M\mathbf 1 b + D W,
$$
where $\mathbf 1$ is the column of $p$ ones. The $v+p$ rows of $[H^{\mathsf T}\;Y_0^{\mathsf T}]^{\mathsf T}$ are independent, since subtracting the common row offset reduces the bottom block to $DW$. They are nonnegative, since each entry of $DW$ has absolute value at most $\sqrt{\operatorname{tr} R_0}< M$.

Use these two square matrices as diagonal blocks of a matrix $Z_0$, on disjoint columns. Append $l$ additional columns consisting of $U_0,V_0$ on the two original row groups and zeros on all auxiliary rows. Set $T=Z_0 Z_0^{\mathsf T}$. This is positive definite with a supplied rational nonnegative factor. Its order $N$ is the sum of the two edge counts.

In any nonnegative Gram representation each positive edge entry among the auxiliary rows needs a column. No column can cover two edges because auxiliary rows in the same part have pairwise zero inner products, and the two auxiliary graphs are orthogonal to each other. Such a column also avoids the opposite original row group by the prescribed zeros. Thus at least $N$ columns are unavailable for the cross block $A$, proving $c_2(T)\ge N+r_+(A)$.

For the converse replace $F_0$ on each side by $F$ from an optimal normalized factorization and set
$$
 R=R_0+F_0F_0^{\mathsf T}-FF^{\mathsf T}.
$$
This is positive definite by $D^2>S$. Take a matrix $X$ with rows in $\ker H$ and $XX^{\mathsf T}=R$, for instance $R^{1/2}$ times a matrix of orthonormal rows spanning that kernel. Each entry has absolute value at most $\sqrt{\operatorname{tr} R}<M$. Replace $Y_0$ by $M\mathbf 1 b+X$. Nonnegativity holds, inner products with the auxiliary rows are unchanged, and the change in the original Gram block cancels the change in $FF^{\mathsf T}$. The cross block remains $A$. This realizes $N+r_+(A)$ columns as claimed.

## 5. Complexity and probability laws

All lists have polynomial size for fixed order. The rational output formulas use polynomial bit length, including the matrix solves by the determinant bound. No perturbed roots or unknown factors are needed to produce an instance. A matrix becomes an order-$d$ array by adjoining modes of size one, which preserves nonnegative rank by absorbing scalar factors. The reductions and the cited matrix theorem give hardness. For membership, linear dependence eliminates terms from any conic representation longer than the ambient dimension by moving the weights until one vanishes. Thus binary budgets can be capped there. Polynomial equations and inequalities for the weights, vectors and entries give an existential formula of polynomial size.

Divide the tensor by its total mass. Each term normalizes to a product of $d$ copies of one probability vector by moving the $d$-th power of its coordinate sum into the weight and dividing by that total mass. This preserves rationality of the supplied mixture. Conversely every such mixture gives a power decomposition. For a fixed budget the map from the simplex of weights and the product of component simplices is continuous with compact image. Hence arbitrarily accurate approximation at that budget gives the same decision.

One can also obtain an additive separation. For any fixed $0<\epsilon<1$, distinguishing $c_d(T)\le k$ from $c_d(T)\ge k+N^{1-\epsilon}$ in dimension $N$ is $\exists\mathbb R$-hard under this promise. Take $t$ disjoint copies of an instance of dimension $N_0$, with equal mixture weights. Any component crossing copies would create a positive mixed entry where the target is zero. The optimum therefore multiplies by $t$. Taking $t=N_0^j$ for a fixed integer $j\ge(1-\epsilon)/\epsilon$ gives $t\ge (tN_0)^{1-\epsilon}$, as required. This separation concerns component count only.
