# Effective interpolation near rectangular weights for Segre–Veronese varieties

This gives explicit constants for [the rectangular neighborhood theorem](RepSegre.md), including its symmetric and partially symmetric versions. Work over $\mathbb C$. Fix $N\ge4$, positive integers $k_1,\ldots,k_p$ with $m=\sum_j k_j\ge3$, and set
$$
 V=\bigotimes_{j=1}^p\operatorname{Sym}^{k_j}\mathbb C^N,\qquad
 L=\mathrm{GL}_N^p,\qquad G=\mathrm{SL}_N^p .
$$
Let $X_r$ be the closure of sums of $r$ tensors $\bigotimes_j v_j^{k_j}$. Write $Z_T=\overline{L T}$. Use the multiplicity convention of the linked proof with partitions $\lambda^{(j)}$ now of sizes $k_jd$. Again set $b=\sum_j(\lambda^{(j)}_1-\lambda^{(j)}_N)$. Define
$$
 B=(\dim V+pN^2)\,N^{2p}m^{2p(N^2-1)},\qquad
 D=N+1 .
$$

**Theorem.** A single $P$ of rank $N+1$ works simultaneously for every $d\ge 8D B^2$ and $b\le d/(4NB)$. In this range,
$$
 m_{X_{N+1}}(\lambda)\ge
 \left(1+\left\lfloor\frac{d}{4D B^2}\right\rfloor\right)^N\dim W_\lambda,\qquad
 m_{Z_P}(\lambda)=\dim W_\lambda\ge m_{Z_T}(\lambda)
$$
for all $T\in V$. Rank $N$ fails even for occurrence. For fixed total tensor order the logarithm of the degree cutoff is $O_m(N^2)$.

## 1. The frame and its periods

View $V$ inside the full order-$m$ tensor space by repeating each slot $k_j$ times. Use the same simplex frame and nearby coefficients as in Section 1 of [the tensor proof](RepSegre.md),
$$
 P=\sum_{i=1}^{N+1}a_i \bigotimes_j u_i^{k_j}.
$$
Grouping the repeated array into three nonempty groups again gives Kruskal ranks at least $N$ since contractions recover the frames up to nonzero rescalings. Hence the rank is $N+1$, and the projective stabilizer consists only of scalar matrices when the $a_i$ are distinct with nonzero sum and no zero entry. At $a_i=1$ the moment map is zero for $G$, since it is zero already for the full product of special linear groups, and the stabilizer in $G$ is finite. This again permits taking $P$ stable with the stated coefficients by openness. Its affine stabilizer in $G$ is
$$
 H=\{(z_j I)_j:z_j^N=1,\ \prod_j z_j^{k_j}=1\}.
$$
The scalar multiples in $G P$ are precisely $\mu_M P$, with
$$
 M=N/\gcd(N,k_1,\ldots,k_p)
$$
and $\mu_M$ the group of $M$th roots of unity. Consequently the gcd of degrees of homogeneous invariants nonzero at $P$ is $M$ by closed orbit separation as in the tensor proof.

Set $X=X_{N+1}$, $A=\mathbb C[X]$, $R=A^G$. By the grouped uniqueness argument the generic fiber of the sum map on rank-one tensors is finite, so
$$
 \dim R=(N+1)(p(N-1)+1)-p(N^2-1)=D .
$$

## 2. Cost of producing the full multiplicity space

Apply [Derksen, *Polynomial bounds for rings of invariants*, Theorem 1.1 and Proposition 1.2](https://sites.lsa.umich.edu/hderksen/wp-content/uploads/sites/614/2018/05/A.I.a.7.pdf) to the representation
$$
 V\oplus E,\qquad E=\bigoplus_{j=1}^p(\mathbb C^N)^{\oplus N},
$$
using standard copies in each factor. The action is faithful, the group has $pN^2$ matrix coordinates with $p$ determinant equations of degree $N$, and the action entries have degree at most $m$. Thus the null cone is cut out by homogeneous invariants of degree at most $N^p m^{p(N^2-1)}$, and $B$ bounds the generator degrees. By complete reducibility the same bound holds for $(A\otimes\mathbb C[E])^G$ and $R$. Take generators homogeneous separately in $V$ and $E$.

The positive degrees among the generators of $R$ nonzero at $P$ have gcd $M$, since a homogeneous invariant nonzero there contains at least one monomial nonzero there. They generate every multiple of $M$ at least $B^2$. Indeed modulo one such degree $a\le B$, each reachable residue is a sum of fewer than $a$ generator degrees by taking a shortest path. These residues form the subgroup of multiples of $M$ modulo $a$. Fill out to the required degree by adding copies of $a$.

Let $U=W_\lambda^*|_G$. As $H$ acts trivially, the equivariant maps $U\to A$ evaluate at $P$ onto all of $U^*$, by the closed-orbit argument in Section 2 of [the tensor proof](RepSegre.md). We show that degrees at most $NBb$ suffice to span these evaluations.

Indeed $\mathbb C[E]$ contains a copy of $U^*$ as $G$-module in degree
$$
 h=\sum_{j,i}(\lambda_1^{(j)}-\lambda_i^{(j)})\le Nb .
$$
For slot $j$ take the partition with parts $\lambda_1^{(j)}-\lambda_{N+1-i}^{(j)}$. By the Cauchy formula its Schur module on the dual standard space occurs in polynomials on the $N$ copies. On $\mathrm{SL}_N$ this is the Schur module of the original partition on the standard space by duality. Fix an equivariant projection onto this copy of $U^*$ in degree $h$.

View equivariant maps as elements of $(A\otimes U^*)^G$, embed using that copy and expand in the invariant generators. Each monomial of auxiliary degree $h$ has at most $h$ factors of positive auxiliary degree. All other factors are ordinary invariants, hence contribute only scalars to evaluation at $P$. Removing them and projecting back to $U^*$ therefore gives a spanning set of evaluations from degrees at most $Bh$. In all nonzero components the degree is congruent to $d$ modulo $M$ by the center of $G$.

Raise these maps to one degree $e$, the least integer congruent to $d$ modulo $M$ with $e\ge NBb+B^2$. Use invariant multipliers taking value one at $P$, as justified by the residue argument. Then $e\le d/2$ under the stated bounds. Choosing a basis at $P$ gives $\dim U$ lifts independent over $R$ by the evaluation determinant. A multiplier nonzero at $P$ in degree $s=d-e$ yields all copies on $Z_P$, the most possible on any single orbit closure by evaluation. Taking all multipliers gives
$$
 m_X(\lambda)\ge \dim U\cdot\dim R_s.
$$

## 3. Counting and sharpness

Choose $D$ algebraically independent homogeneous generators $f_i$ among a generating set of $R$ of degrees at most $B$, and put $a=\deg f_1$. In the product of $f_i^a$ for $2\le i\le D$, let each exponent of $f_i^a$ range independently from zero to $\lfloor d/(4D B^2)\rfloor$. These monomials have degrees at most $d/4$, divisible by $a$. Raise them to a common degree $l=a\lfloor d/(4a)\rfloor$ by powers of $f_1$. Independence follows from algebraic independence. Multiply by one nonzero invariant of degree $s-l$, possible because $M$ divides this difference and $s-l\ge d/4\ge B^2$. This proves the claimed lower bound.

Finally $X_N$ is the orbit closure of $\sum_{i=1}^N\bigotimes_j e_i^{k_j}$. Take $d=Nt$ and rectangles $(k_jt)^N$ in every slot, moving one box from the last row to the first in slot one. The representation $W_\lambda$ is the first-slot traceless adjoint twisted by $\prod_j\det_j^{k_jt}$. On diagonal matrices with $\prod_j z_{ji}^{k_j}=1$ separately for each index $i$, this twist is trivial. These matrices stabilize the displayed tensor and force any fixed vector to be diagonal. Indeed when $p>1$ the first slot can be an arbitrary diagonal matrix by adjustment in a second slot. When $p=1$ its entries can independently be $m$th roots of unity. Simultaneous permutations then exclude fixed vectors on the traceless diagonal subspace, even with a sign twist. Evaluation gives $m_{X_N}(\lambda)=0$ while the theorem guarantees occurrence on $Z_P$ for all sufficiently large $t$.

For all rectangles without the box move, the representation is one-dimensional. Here $m_X(\lambda)=\dim R_d=O(d^N)$ by homogeneous Noether normalization, so the exponent in the theorem cannot be raised. In particular these results apply to Waring rank ($p=1$) for every form degree $m\ge3$.
