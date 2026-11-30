# Spectral unbiasedness implies all algebraic cycle identities

This proves the missing implication in Designolle and Farkas's higher-order equivalence, for every number of settings, every outcome number, and every positive outcome rank. It also gives a finite averaged-moment test for the complete algebraic structure. These proofs are informal and concern finite-dimensional complex Hilbert spaces.

[Designolle and Farkas, definitions and Theorem 3](https://arxiv.org/html/2609.20728v1#S3.SS1) · [Discussion and open directions](https://arxiv.org/html/2609.20728v1#S6)

## Theorems

Let $k,n\ge 2$, let $r\ge 1$, and let $P_{a|j}$ be $k$ projective measurements with $n$ outcomes of common rank $r$ on $\mathbb C^{nr}$. Write $S=\sum_{j=1}^k P_{a_j|j}$ for the selected sum and choose the $a_j$ independently and uniformly when using $\mathbb E$. The following conditions are equivalent.

1. Every selected sum has characteristic polynomial $\mu_{k,n}(z)^r$.
2. For every setting subset, anchor and selection, the anchored simple-cycle sum satisfies the algebraic unbiasedness identity of Designolle and Farkas.
3. For each $m=2,\ldots,k$, the averaged trace of $S^{2m}$ is $r$ times the sum of the $2m$th powers of the zeros of $\mu_{k,n}$, counted with multiplicity.

There is also an exact nonnegative identity before reaching full unbiasedness. Assume the algebraic identities for all subsets of size below $m$, where $2\le m\le k$. Then
$$
\mathbb E\operatorname{Tr}(S^{2m})-
r\sum_{\mu_{k,n}(\rho)=0}\rho^{2m}
=
m\sum_{\substack{J\subseteq[k]\\|J|=m}}\mathbb E\operatorname{Tr}(D_{J,i(J)}^2).
\tag{1}
$$
Here $D_{J,i}$ is the defect in the anchored cycle identity, written on the $r$-dimensional outcome subspace, and $i(J)$ is any choice of anchor in $J$. In particular the trace benchmark is a lower bound under these hypotheses, and attaining it tests exactly the next order. The identity also measures the sum of squared defects when the benchmark is nearly attained.

## Weighted characteristic polynomial at the first uncontrolled order

Put $\alpha=1/n$, $a_s=(n)_s/n^s$, $a_0=1$, $c_s=(s-1)!\alpha^{s-1}$ for $s\ge2$, and $t_A=\prod_{j\in A} t_j$. Here $(n)_s$ is the falling factorial, so $a_{s+1}=(1-s\alpha)a_s$ for every $s\ge0$, including the cases where both sides vanish. Define
$$
p_J(z,\mathbf t)=\sum_{A\subseteq J}(-1)^{|A|}a_{|A|}z^{|J|-|A|}t_A,\qquad
Q_J(x,\mathbf t)=\sum_{A\subseteq J}(-1)^{|A|}a_{|A|}x^{|A|}t_A .
\tag{2}
$$
In particular $Q_{[k]}(x,\mathbf 1)=x^n\mu_{k,n}(1/x)$, as polynomials.

Fix all outcomes temporarily. Write $P_j=V_jV_j^*$ for isometries $V_j\colon \mathbb C^r\to\mathbb C^{nr}$, let $K_{ij}=V_i^*V_j$, and use $G_J=(K_{ij})_{i,j\in J}$ and $T_J=\mathrm{diag}(t_j I_r)_{j\in J}$. For an anchor $i\in J$, the rooted cycle sum $C_{J,i}$ adds $\prod K$ along all cyclic orderings of $J$ beginning at $i$, with an edge back to $i$. Let $D_{J,i}=C_{J,i}-c_{|J|}I_r$ when $|J|\ge2$. Reversal pairs each term with its adjoint, so $D_{J,i}$ is Hermitian.

The scalar polynomials satisfy
$$
p_J=(z-t_i)p_{J\setminus\{i\}}-
\sum_{\substack{i\in U\subseteq J\\|U|\ge2}}
c_{|U|}t_Up_{J\setminus U}.
\tag{3}
$$
For a proof, expand a sum over permutations of $J$ with a weight $z-t_j$ for a singleton cycle and weight $-\alpha^{s-1}\prod_{j\in U}t_j$ for any particular cycle on $s\ge2$ vertices $U$. Group by the cycle containing $i$ to obtain (3). Alternatively, expand out the singleton weights and fix the $s$-element subset contributing variable factors. Its coefficient is
$\sum_{\pi\in S_s}(-1)^{\#\mathrm{cycles}(\pi)}n^{\#\mathrm{cycles}(\pi)-s}=(-1)^s(n)_s/n^s$,
by $\sum_{\pi\in S_s} y^{\#\mathrm{cycles}(\pi)}=\prod_{h=0}^{s-1}(y+h)$. The latter identity follows inductively by inserting the new label into an existing cycle or making it a singleton.

For a set $J$ on which every subset satisfies its cycle identity, the block inverse of $L_J=zI-G_JT_J$ is
$$
(L_J^{-1})_{ij}
=\frac{1}{p_J}
 \sum_{\gamma:i\to j\ \mathrm{simple\ path}}
p_{J\setminus\gamma}
\left(\prod_{v\in\gamma\setminus\{i\}}t_v\right)K_\gamma .
\tag{4}
$$
A vertex singleton is the only simple path from $i$ to itself. Thus the claimed diagonal block is $(p_{J\setminus\{i\}}/p_J)I_r$. Prove the formula by induction on $|J|$, starting with the inverse of $(z-t_i)I_r$. In the diagonal Schur complement, insert the induction formula for the inverse on $J\setminus\{i\}$. Multiplying a path from $u$ to $v$ on the two sides by $K_{iu}t_u$ and $K_{vi}t_i$ closes it into a simple cycle anchored at $i$, and supplies the vertex factors for all vertices in that cycle. The diagonal Schur complement multiplied by $p_{J\setminus\{i\}}$ therefore equals
$$
(z-t_i)p_{J\setminus\{i\}}I_r-
\sum_{\substack{i\in U\subseteq J\\|U|\ge 2}}
t_Up_{J\setminus U}C_{U,i}.
\tag{5}
$$
Under all cycle identities, this is $p_J I_r$ by (3). For the off-diagonal inverse block, the first row block inversion formula prepends $i$ and its edge $K_{iu}t_u$ to paths beginning at $u\ne i$ in the complementary set. Its factor $p_{J\setminus\{i\}}/p_J$ cancels the denominator from the inverse on the complement. This proves (4). The block determinant formula likewise proves $\det L_J=p_J^r$ inductively.

If all proper subsets of $J$ satisfy their cycle identities, (5) still applies. Only $U=J$ can contribute a defect. Its contribution is $-t_JD_{J,i}$. The complementary determinant $p_{J\setminus\{i\}}^r$ cancels the Schur complement denominator. Thus $\det L_J=\det(p_JI_r-t_JD_{J,i})$ even without the order-$|J|$ identity. Let $S_J(\mathbf t)=\sum_{j\in J}t_jP_j$. Sylvester's determinant identity gives
$\det(I_{nr}-x S_J(\mathbf t))=\det(I_{|J|r}-x G_JT_J)$;
it applies to the rectangular maps assembled from the $V_j$, with either order of $T_J$ and $G_J$ having the same determinant. Substitute $z=x^{-1}$ and normalize both monic determinants by their dimension. The result is
$$
\det(I_{nr}-x S_J(\mathbf t))
=\det\bigl(Q_J(x,\mathbf t)I_r-x^{|J|}t_JD_{J,i}\bigr)
\tag{6}
$$
at the first uncontrolled order. All identities here can be read as formal polynomial or rational-function identities, so the auxiliary weights need no positivity restrictions.

## The first uncontrolled moment

For $b\ge1$ define the two homogeneous weighted moment polynomials
$$
M_{J,b}(\mathbf t)=\mathbb E\operatorname{Tr}(S_J(\mathbf t)^b),
\qquad
B_{J,b}(\mathbf t)=-br[x^b]\log Q_J(x,\mathbf t).
\tag{7}
$$
Logarithms are formal series at $x=0$. By (2), $B_{[k],b}(\mathbf 1)=r\sum_{\mu_{k,n}(\rho)=0}\rho^b$. With all identities on $J$, the determinant calculation and the formal identity $\log\det(I-xA)=-\sum_{b\ge1}x^b\operatorname{Tr}(A^b)/b$ show $M_{J,b}=B_{J,b}$ for every $b$.

Suppose all identities below $m$ hold. For each particular size-$m$ subset $J$ choose $i\in J$ and put $D=D_{J,i}$. Uniform averaging gives $\mathbb E D=0$. Indeed, fix the anchor outcome $P_i$ and its isometry. A cycle term becomes the compression by $V_i$ of an ordered product of the distinct other projections. Averaging successively over their outcomes evaluates that product to $\alpha^{m-1}I$ by completeness and independence; there are $(m-1)!$ terms. Take the log of (6) after factoring out $Q_J I_r$. This writes it as
$$
r\log Q_J-\sum_{v\ge1}\frac{\operatorname{Tr}(D^v)}{v}
                   \left(\frac{x^mt_J}{Q_J}\right)^v.
$$
The expected $v=1$ term is zero. At $x^{2m}$ only $v=2$ remains and its denominator contributes its constant term $1$. Consequently
$$
M_{J,2m}-B_{J,2m}=m t_J^2\mathbb E\operatorname{Tr}(D^2).
\tag{8}
$$

The lift from $m$ settings to $k$ uses the exact singleton rule. If $j\in J$ and $b\ge2$, cyclicity of trace and $\mathbb E P_{a_j|j}=\alpha I$ give
$$
[t_j^1]M_{J,b}=b\alpha M_{J\setminus\{j\},b-1}.
\tag{9}
$$
The benchmark satisfies the same rule. Write $Q_0=Q_{J\setminus\{j\}}$. Splitting (2) according to whether $j$ lies in the support and applying $a_{s+1}=(1-s\alpha)a_s$ gives $Q_J=Q_0-t_jx(Q_0-\alpha xQ_0')$. Hence
$[t_j^1]\log Q_J=-x+\alpha x^2Q_0'/Q_0$.
Apply $-br[x^b]$ to obtain (9) with $B$ in place of $M$. The degree-one benchmark and actual polynomial are both $r\sum_{j\in J}t_j$. Setting a variable to zero simply deletes that setting in both polynomials.

Now inspect any monomial of $M_{[k],2m}-B_{[k],2m}$. Restrict to its support by setting other variables to zero. If it has an exponent of one, apply (9) and repeat as needed. With at least one deletion the degree drops below $2m$, so an endpoint with all exponents at least two has support at most $m-1$. Its difference is zero by the exact lower-order determinant calculation. A degree-one endpoint also has difference zero. With no singleton the support has size at most $m$. Supports strictly smaller than $m$ again have zero difference. A size-$m$ support must have every exponent two, so its coefficient is given by (8). This proves the stronger polynomial identity
$$
M_{[k],2m}-B_{[k],2m}
   =m\sum_{|J|=m} t_J^2\mathbb E\operatorname{Tr}(D_{J,i(J)}^2).
\tag{10}
$$
At $\mathbf t=\mathbf1$, this is (1).

## Induction and implications

Spectral unbiasedness gives every benchmark in condition 3. Under condition 3, start at $m=2$, whose proper subsets require no cycle relations. Assuming the lower-order identities, (1) is a sum of nonnegative squared norms equal to zero. Each expectation is a finite average of nonnegative terms. Every $D_{J,i(J)}$ vanishes for every selected outcome string. The anchor was arbitrary, so all order-$m$ identities hold. Induct up to $m=k$. Conversely, condition 2 gives the exact characteristic polynomial by the weighted block determinant without defects and the specialization $Q_{[k]}(x,\mathbf1)=x^n\mu_{k,n}(1/x)$. The usual definition uses the order-$k$ algebraic relations alone, since these imply all lower-order identities by heredity.

As consequences, every subtuple of a spectral $k$-UM is spectral, and the algebraic-$k$-UM maximal-eigenspace parent result applies to spectral $k$-UMs as well. The equivalence and moment test apply to any existing tuple at finite positive rank.

## Evidence and attribution

The unweighted simple-path resolvent and the conditional converse were established in the earlier MathProof note *Algebraic higher-order unbiased measurements have the exact spectral parent*. The weighted first-defect formula, exact singleton rule, and least-order squared-defect detection give the unconditional converse here. The argument uses the algebraic and spectral definitions, polynomial, and algebraic heredity from Designolle and Farkas. The proof above requires no four-setting rigidity theorem or verified existence of higher-order tuples. Lean formalization and independent external review remain pending.
