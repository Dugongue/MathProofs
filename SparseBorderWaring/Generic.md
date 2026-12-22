# Generic Jordan block counts and maximum ranks in all characteristics

One coordinate in a smoothable local complete intersection can control an entire open set of multiplication operators. We give the same formula over every field, including characteristic zero, for all the first powers through a prescribed polynomial bound. It holds for arbitrary higher-order perturbations of the chosen linear forms. It gives PSPACE-complete comparisons for the **number** of blocks of the generic Jordan partition and the **maximum** rank in a succinct space of commuting nilpotent matrices.

The local convention for generic Jordan type uses a general element of the maximal ideal, as in [Iarrobino, Macias Marques and McDaniel](https://arxiv.org/abs/1802.07383). Compare the study of multiplication operators in [Border Waring Rank Computations](https://github.com/barni120400/border-waring-rank/tree/9311dbd51827bc5dec40f104d44577c2809a4865) and the graded construction in [LinearCI](../IntegralDerivativeGeometry/LinearCI.md). Here the last relation is inhomogeneous in the standard grading. We make no assertion about the characteristic-zero generic Jordan type of a standard graded complete intersection.

## The local family

Let $P=\sum_{S}x_S$ be a nonzero homogeneous multilinear form of positive degree $D$ on $n_0$ variables with each support listed once. Choose $n\ge n_0+2$ by adding unused variables. For an integer $d>n$ put
$$
 B=K[t_1,\ldots,t_n]/(t_1^2,\ldots,t_n^2),\qquad
 L=\sum_S t_{[n]\setminus S},\qquad
 A=B[z]/(z^d-L).
$$
Subscripts on monomials denote squarefree products. Write $h$ for the dimension of the span of all partial derivatives of $P$ over $K$, including $P$ itself. A monic basis of $A$ is $z^a t_I$ for $0\le a<d$ and $I\subseteq[n]$. Thus $N=\dim A=d2^n$. Since $L^2=0$, all generators are nilpotent and the ring is local with maximal ideal $\mathfrak m=(z,t_1,\ldots,t_n)$. All relations have order at least two. The displayed generators form a basis modulo $\mathfrak m^2$. The equations are a regular sequence by successive monicity. In particular $A$ is Gorenstein. It is smoothable over the algebraic closure. Indeed replace $t_i^2$ by $t_i^2-s t_i$ and the last relation by $z^d-L+bz+c$. The same basis gives a finite free family. For $s\ne0$ and generic $b$, the $2^n$ resulting univariate polynomials have nonzero derivatives as polynomials. A generic $c$ avoids their finitely many critical values. The resulting fibre is split and reduced.

The perfect pairing extracting the coefficient of $t_{[n]}$ in a product in $B$ identifies multiplication by $L$ with the matrix
$$
 ([I\cap J=\varnothing]\,[I\cup J\in\operatorname{supp}(P)])_{I,J\subseteq[n]} .
$$
This is the direct sum up to permutations and zeros of the derivative matrices of $P$, since complementary orders pair and all monomials are squarefree. In particular $\dim B/(L)=2^n-h$.

## The quotient formula

**Theorem.** For every $\ell\in\mathfrak m$ with nonzero $z$ coefficient modulo $\mathfrak m^2$, and simultaneously for $1\le r\le d-n$,
$$
 A/(\ell^r)\cong (B/(L))[u]/(u^r),\qquad
 \operatorname{rank}(m_\ell^r)=(d-r)2^n+rh,
$$
where $m_\ell$ denotes multiplication by $\ell$.

**Proof.** Complete the polynomial ring at the variables and lift $\ell$ with zero constant term. The change of coordinates fixing the $t_i$ and setting $u=\ell$ is invertible as a formal change. One solves for $z$ degree by degree, dividing only by its nonzero linear coefficient. Write $z=Z(t,u)$ with zero constant term. Modulo the squares $t_i^2$ and $u^r$, every monomial of degree at least $n+r$ is zero. Hence $Z(t,u)^d=0$, leaving the single additional relation $L=0$. These finite quotients are unchanged by completion. Taking dimensions proves the rank formula.

The open chart is dense over the algebraic closure and contains $z$. The rank of any such power is maximal there since a larger rank somewhere would be witnessed by a nonzero minor on a nonempty open set intersecting that chart. This proves maximality over every base field, even for the simultaneous tests. It also applies to the smaller space spanned by the original linear generators. In particular the number of blocks of the geometric generic Jordan partition is $2^n-h$ and every block has length at least $d-n$. Indeed the dimensions of the successive cokernels increase by $2^n-h$ at each step through that power. We do not require the later ranks to be constant throughout the chart.

## Complexity and representation

Use a sparse list for $P$ and unary $n,d$. The [exact threshold theorem](../IntegralDerivativeGeometry/Threshold.md) gives $h=K'+2w$ with a known offset for any polynomial-space output $0\le w<2^q$ of polynomial bit length. On the same input the number of generic blocks is $2^n-K'-2w$, and every displayed maximum rank is
$$
 (d-r)2^n+rK'+2rw.
$$
Thus the two statistics are complete for polynomial-space functions of polynomial output length under polynomial-time metric reductions. For the generic block count and for maximum rank at $r=1$ the binary threshold decision is PSPACE-complete even when the two possible answers are the threshold and two less. Use the complement of the desired bit for the decreasing statistic. Taking $d=n+R$ permits every initial interval of polynomial length $R\ge1$. The upper bounds on this family follow by the [implicit rank algorithm](../GeometricIPSAndDerivativeBits/RankBits.md). The [one-variable comparison](../IntegralDerivativeGeometry/Calibration.md) transports as well, since replacing one variable in a support replaces just one variable in its complement. In particular even testing equality of generic block **counts** on two such nearly identical presentations is PSPACE-complete.

Explicitly, in the monic basis the matrices $m_{t_i}$ are partial shifts on subsets. The matrix $m_z$ shifts the layer except at layer $d-1$, where it returns to layer zero by multiplication by $L$. These are commuting nilpotent zero-one matrices. Each column and row has at most $\max(1,|\operatorname{supp}P|)$ nonzero entries with polynomial-time access. The unit is a cyclic vector for the generated unital algebra. Already in their linear span the maximum ranks above are attained. Allowing every element of the radical gives the same maxima. The complexity assertions use the indicated succinct presentation or the equivalent layer description with its supplied list. They do not give hardness with respect to the size of the expanded matrices.

## Integral version

The same construction over $\mathbb Z$ works for any polynomial $\ell$ with zero constant term and $z$ coefficient a unit. Here completion is with respect to the variable ideal, which acts nilpotently on $A$. The change of coordinates and quotient formula still hold. Therefore the additive cokernel of $m_\ell^r$ is the direct sum of $r$ copies of the cokernel of multiplication by $L$ on $B$. The complement pairing is unimodular over $\mathbb Z$. Thus the torsion subgroup consists of $r$ copies of the combined derivative torsion.

In particular [integral universality](../IntegralDerivativeGeometry/Smith.md) prescribes an arbitrary finite abelian torsion group at the first power and its repeated direct sums throughout the interval. If the length $h$ drops by $w_p$ on reduction modulo a prime $p$, then the maximum rank at power $r$ drops by exactly $r w_p$. This holds for the very same family and interval in all characteristics. The construction requires no choice of a Frobenius power.
