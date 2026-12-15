# Symmetric subrank and symmetric border subrank are NP-hard for cubics

*Written proof for review. No formal verification or priority claim.*

Let $P$ be a cubic form over the complex numbers on a vector space $E$. Its symmetric subrank is the largest $s$ for which the Fermat cubic $\Phi_s(u)=\sum_{j=1}^s u_j^3$ is a restriction $P\circ H$ by a linear map $H\colon \mathbb C^s\to E$. For symmetric border subrank one takes the closure of this family of restrictions for each $s$. See [Symmetric subrank and its border analogue](https://arxiv.org/abs/2604.12801). Over $\mathbb C$ the Euclidean and Zariski closures here agree since the family is the image of a polynomial map and hence constructible.

**Theorem.** Given an explicitly listed rational cubic and a positive integer $s$, it is NP-hard under deterministic polynomial-time many-one reductions to distinguish these alternatives.

* A rational linear map restricts the cubic exactly to $\Phi_s$.
* Even the complex symmetric border subrank is strictly less than $s$.

The threshold is an upper bound on the symmetric border subrank throughout the construction. In particular the result applies to the exact and border problems separately, and to real restrictions and their Euclidean limits.

## 1. A cubic associated to a space of quadrics

Use the [gap between absence and spanning of rank-one matrices](Spanning.md), applied to the [graph three-colorability problem](https://www.sciencedirect.com/science/article/pii/0304397576900591). For its rational symmetric matrix space $L$, put $r=\dim L$ and let $V$ be the sum of the images of all matrices of $L$, computed using any basis of $L$. Write $n=\dim V$. By symmetry $L\subseteq \operatorname{Sym}^2 V$, so we may regard it as a space of quadratic forms on $V^*$. Explicitly, for a matrix $B$ of basis columns of $V$, choose a left inverse $C$. Then every matrix $M$ of $L$ satisfies $M=B(CMC^{\mathsf{T}})B^{\mathsf{T}}$ and the smaller matrix has the same rank. Use these smaller coordinates throughout.

On a positive input there is a basis of $L$ consisting of squares $\ell_1^2,\ldots,\ell_r^2$ of rational linear forms on $V^*$, since the original matrices are squares of rational vectors. The $\ell_i$ span $V$ by the definition of $V$. Therefore $r\ge n\ge1$. If $r<n$ or $n=0$, the graph must be a negative instance and one may output the zero cubic at threshold one.

Otherwise set

$$
k=2r-n,\qquad s=n+k=2r.
$$

In particular $k\ge r$. Choose any rational basis $q_1,\ldots,q_r$ of $L$ without a coloring. Use the variables $x\in V^*$, $z\in\mathbb C^k$ and $\binom{k+1}{2}$ independent variables $y_{ab}$ indexed by $1\le a\le b\le k$. Define

$$
P(x,z,y)=\sum_{i=1}^r z_i q_i(x)
+\sum_{1\le a\le b\le k} y_{ab} z_a z_b .
$$

All dimensions and even the size of the full coefficient array are polynomial in the listed graph input size. The bases and coordinate changes used here require only rational linear algebra on matrices of polynomial size and bit length. Minors bound the bit lengths of the resulting rational coefficients polynomially. Thus this is a polynomial-time construction in the ordinary bit model.

## 2. A rank-one basis gives an exact restriction

Work over the rationals on a positive input. Map $V^*$ injectively into $\mathbb Q^{2r}$ by

$$
A(x)=(\ell_1(x),-\ell_1(x),\ldots,\ell_r(x),-\ell_r(x)).
$$

Its image $K$ lies in the zero locus of $\Phi_s$. For a vector $u\in\mathbb Q^{2r}$ the directional derivative there is

$$
(D_u\Phi_s)(Ax)=3\sum_{i=1}^r (u_{2i-1}+u_{2i})\ell_i(x)^2 .
$$

The resulting linear map from $\mathbb Q^{2r}$ to $L$ is surjective and vanishes on $K$. It remains surjective on any complement of $K$, which has dimension $k$. Choose a basis $b_1,\ldots,b_k$ of such a complement mapping to $q_1,\ldots,q_r,0,\ldots,0$, by lifting the basis of $L$ and adjoining a basis of the kernel on the complement.

The isomorphism $J(x,z)=Ax+\sum_a z_a b_a$ now gives

$$
\Phi_s(J(x,z))=\sum_{i=1}^r z_iq_i(x)+R(x,z),
$$

where every monomial of $R$ contains at least two $z$ factors, counting multiplicity. Indeed the constant and linear parts in $z$ are determined by the vanishing and derivative identities. Assigning two such factors of each monomial to a pair $a\le b$ expresses $R$ as $\sum_{a\le b}Y_{ab}(x,z) z_a z_b$ with rational linear $Y_{ab}$. Substitute $y_{ab}=Y_{ab}(x,z)$ in $P$ and then precompose with $J^{-1}$. This is the required rational restriction.

## 3. A limiting restriction forces a nonzero square

For any number of variables $m$, write a restriction as $P_j=P(X_j,Z_j,Y_j)$ where $X_j,Z_j,Y_j$ are linear maps on $\mathbb C^m$. If $v$ lies in the kernel of the joint map $G_j=(X_j,Z_j)$ then $D_v^2 P_j=0$, since $P$ is linear in $y$ apart from terms independent of $y$.

Suppose $P_j$ converges coefficientwise to $\Phi_m$. Then $G_j$ is injective for all sufficiently large $j$. Otherwise take a subsequence of unit kernel vectors tending to a unit vector $v$ by compactness. Continuity yields

$$
0=D_v^2\Phi_m=6\sum_{i=1}^m v_i^2 u_i ,
$$

which forces every $v_i=0$, a contradiction. Consequently $m\le n+k=s$ for every limiting Fermat restriction.

Now take $m=s$. Discard finitely many terms, so $G_j$ is an isomorphism, and write $A_j x=G_j^{-1}(x,0)$. For any fixed coordinate direction $e_h$ of $\mathbb C^s$,

$$
(D_{e_h}P_j)(A_j x)=\sum_{i=1}^r (Z_j e_h)_i q_i(x)\in L_{\mathbb C}.
$$

The terms from differentiating $q_i$ or any term containing two $z$ factors vanish at $Z_j A_j x=0$. This uses no bound on the other entries of the restriction maps.

Normalize $A_j$ by a matrix norm to $B_j=A_j/\|A_j\|$. By quadratic homogeneity the same subspace membership holds with $B_j$ in place of $A_j$. On a subsequence $B_j$ converges to some $B$ of norm one. Continuity and closedness of the fixed linear space $L_{\mathbb C}$ imply

$$
3((Bx)_h)^2=(D_{e_h}\Phi_s)(Bx)\in L_{\mathbb C}
$$

for every $h$. At least one row of $B$ is nonzero. This produces a nonzero rank-one matrix in $L_{\mathbb C}$, impossible on a negative input. Thus the stated alternatives hold. $\square$

The choice $s=2r$ lets the paired linear forms cancel the cubic while retaining all their squares in the derivatives. The limiting argument needs only a single nonzero row after normalization. It makes no classification assumption on linear spaces in the Fermat hypersurface.
