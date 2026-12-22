# Universal quadratic sections in fourth-power dimension for the determinant orbit closure

Work over $\mathbb C$. Write $Z_k$ for the reduced orbit closure of $F=\det$ on the **original** space $V=\operatorname{Mat}_k$. Fix $k\ge 8$, $l=\lfloor k/8\rfloor$ and $N=l^4$. A jet below means the homogeneous Taylor terms at $I$ through the indicated order, including the value.

**Theorem 1.** Every affine scheme presented by arbitrary quadratics (degrees at most two) in $N$ variables is an affine-linear section of $Z_k$, with its full scheme structure. The section uses linear conditions only on the fourth jet. All its points lie in the actual orbit. In particular one can cut out length $2^N$ supported at the determinant. The variable scale is optimal up to constants since the zero system requires dimension at least the number of variables and $\dim Z_k\le k^4$.

**Theorem 2.** Suppose $q :\mathbb C^N\to\mathbb C^s$ is quadratic and its quadratic homogeneous parts have no common nonzero zero. There is a linear observation map on fourth jets such that the closure of the observed orbit has an injective affine slice equal set-theoretically to $q(\mathbb C^N)$. Every positive instance lifts to the orbit. These constructions are explicit and rational for rational data with polynomial cost in $k$ and the size of the quadratic lists. The input convention is jets, without dense expansion of higher terms.

Consequently the worst set-theoretic defining degree among closures of linear fourth-jet observations is $2^{\Theta(k^4)}$, with an NP-complete family of membership queries and exponential lower bounds for every separating equation there on negative instances. This extends [the construction with extra variables](../RecognitionAndEquations/Fourth.md). For comparison, [three fixed directions](../ObservationGeometry/Determinant.md) permit equations up to degree $k$ on $k^2-3$ variables.

## 1. A linear space of cubic data

Divide the indices into two sides of sizes $4l$ and $k-4l$. Let $U$ be the upper off-diagonal block and $W$ the opposite block. They are paired by trace. On each side choose four disjoint groups of $l$ indices identified with $[l]$, and name them $P,Q,R,S$ on each side. For groups $A,B$ use
$$
 u^{AB}_{ij}=E_{A_i,B_j},\qquad w^{AB}_{ij}=E_{B_j,A_i}
$$
where $A_i$ belongs to the first side and $B_j$ to the second. Suppress the second superscript if $A=B$ and allow a single pair index $p=(i,j)$.

For $x=(x_{pa})$ with both $p,a$ pair indices, define $K:U\to W$ by
$$
 K u^P_p=\sum_a x_{pa}w^R_a,\qquad
 K u^Q_p=\sum_a x_{pa}w^S_a,
$$
$$
 K u^R_a=-\sum_p x_{pa}w^P_p,\qquad
 K u^S_a=-\sum_p x_{pa}w^Q_p,
$$
zero on the remaining units of $U$. Extend by zero on $W$ and on the diagonal blocks. Thus $K$ is skew for the trace pairing. Since $K^2=0$, $T=1+K$ preserves this pairing, fixes $I$ and has inverse $1-K$.

Write $F_x(X)=\det(TX)$. Its second jet is constant and its third jet affine-linear in $x$. Indeed
$$
 \log F_x(I+X)=\sum_{j\ge1}\frac{(-1)^{j+1}}{j}\operatorname{tr}((TX)^j).
$$
Trace and trace pairing are fixed. Two $KX$ factors in a cubic trace occur consecutively up to cyclic permutation, and $W W=0$.

This affine-linear parametrization is injective. For $a=(i,j)$ take the three directions
$$
 u^P_p,\quad u^{QR}_{1j},\quad E_{R_i,Q_1}
$$
where the last unit lies entirely on the first side. The mixed coefficient in the cubic log is $x_{pa}$ by following the directed cycle. In detail the shear contributes $E_{R_j,R_i}$ with the row index on the second side and the column index on the first, and the other two directions close the cycle in only one cyclic order. The cubic coefficient of the determinant itself agrees since the three directions are traceless.

## 2. All second moments

Take $a=(i,j)$ and $b=(h,t)$. In the fourth jet use the coefficient of the mixed product of four scalar parameters along
$$
 u^P_p,\quad u^Q_q,\quad u^{RS}_{it},\quad u^{SR}_{hj}.
$$
These directions lie in $U$ and have zero trace and zero pairings, also after shear. Therefore the coefficient is that of $-\tfrac14\operatorname{tr}((TX)^4)$. Only alternating products contribute, so both first directions must contribute their $W$ parts. The only cyclic order giving a nonzero trace follows the index cycle
$$
 R_j\longrightarrow R_i\longrightarrow S_t\longrightarrow S_h\longrightarrow R_j,
$$
alternately on the second and first sides. The mixed coefficient is exactly $-x_{pa}x_{qb}$. This holds also for repeated pair indices because the four input units still lie in disjoint rectangles. Thus every quadratic in $x$ is the restriction of a linear functional on fourth jets, using the value one for constants.

## 3. The third jet determines the whole point

Here is the chart argument for clarity. For $G\in Z_k$ with $G(I)\ne0$ write $g(X)=\log(G(I+X)/G(I))$. Set $\tau=Dg(0)$ and $H=-D^2g(0)$. If $H$ is invertible define
$$
 H(A\circ B,C)=D^3g(0)[A,B,C]/2.
$$
Then
$$
 G(I+X)=G(I)\left[\exp\left(\sum_{j=1}^k
 \frac{(-1)^{j+1}}{j}\tau(X^{\circ j})\right)\right]_{\le k}
$$
for successively multiplied powers. On the orbit, writing $G(X)=\det(LX)$, transport by $(LI)^{-1}L$ identifies the tensors with trace, trace pairing and symmetrized matrix product, giving the identity. It extends by density as a regular identity on the indicated chart of the reduced variety, so it is valid over arbitrary commutative complex algebras on the chart.

Constrain the third jet to the affine space in Section 1. Its inverse coordinates $x$ are linear on that space. The second jet ensures invertibility throughout. Thus the entire section is precisely $G=F_x$ scheme-theoretically. In the coordinate ring of the section, both sides have the prescribed third jet and therefore agree by the formula. Conversely the shear supplies a morphism from affine space to this section, inverse to the coordinates. Section 2 now gives Theorem 1 by adding linear equations. If inconsistent linear constraints present the empty scheme one may instead take the linear constraints fixing the third jet of the determinant and requiring the square of one zero shear coordinate to be one by Section 2. These constraints are consistent in the ambient space since the mixed fourth coefficient uses four traceless directions and can be varied independently by adding a product of the four corresponding entry functions times $(\operatorname{tr}(X)/k)^{k-4}$. For the length claim take the individual squares.

## 4. Escaping lifts

For Theorem 2 observe the value and first two derivatives, and observe the third homogeneous Taylor term modulo the linear space of differences in Section 1. Prescribe these observations as for $F$. Also observe the $s$ outputs realizing $q$ from Section 2. This specifies a slice with free output coordinates.

If observed orbit points converge to such data, write their cubic terms as the cubic terms of $F_{x_\nu}$ plus errors tending to zero by choosing a fixed complement. The lower jets tend to those of $F$. On the chart above the fourth term is of degree at most two in the cubic term, with coefficients regular in lower jets. Indeed the product $\circ$ is affine-linear in the cubic term, and
$$
 \tau(X^{\circ 4})=H(X\circ X,X\circ X)
$$
by the trace identity on the orbit. Thus the observed outputs are quadratic polynomials in $x_\nu$ whose coefficients tend to those of $q$. If $x_\nu$ were unbounded, take a subsequence with norms tending to infinity and unit directions converging. Dividing the outputs by the squared norms gives a common nonzero zero of the leading forms. Hence a convergent subsequence of $x_\nu$ exists and gives the required preimage. Conversely every solution lifts by the shear. This proves the assertion for the Zariski closure by constructibility and Euclidean density over $\mathbb C$.

## 5. Size and complexity

Take $q(x)=(x_1^2,\ldots,x_N^2,\sum_i x_i)$. The reduced slice has equation
$$
 \prod_{\epsilon\in\{\pm1\}^N}\left(b-\sum_i\epsilon_i\sqrt{a_i}\right)=0.
$$
Indeed this is polynomial by sign invariance. It is irreducible by transitivity on distinct linear factors after adjoining the independent roots, and monic in $b$. Every separator at a negative point of the slice restricts to a nonzero multiple, giving degree at least $2^N$, even for coefficientwise limits of bounded-degree computations. Thus formulas with affine inputs need at least $2^N$ leaves and affine-edge arithmetic branching programs at least $2^N$ edges. Binary division-free circuits with free affine operations need at least $N$ multiplications, allowing reuse and cancellation.

At positive integer $w_i$ use $a_i=w_i^2$ and $b=2B-\sum_i w_i$. Membership is subset sum with target $B$. The multiplicity of the reduced slice is the number of solutions, counting zero off it, since each local sign factor has derivative one in $b$. Padding to a fourth power by weights larger than $B$ gives NP-completeness on this family and #P-completeness for multiplicity by [the parsimonious reduction](../RecognitionAndEquations/Tangent.md).

The matching $2^{O(k^4)}$ upper bound for arbitrary linear fourth-jet observations follows from [the normalized parametrization and projection argument](../RecognitionAndEquations/Fourth.md) with $k^2$ variables. On a dense set the Taylor series is $c\det(I+MX)$ with $M$ unital, and through order four the parameters enter in degree at most five in at most $1+k^4$ parameters. This concerns linear observations and does not transfer the separating degree bound to the unprojected variety.


## 6. Symmetric determinants and Pfaffians

Both theorems and the complexity consequences hold for the determinant on symmetric $2n$ by $2n$ matrices and the Pfaffian on alternating $2n$ by $2n$ matrices for $n\ge8$, with $l=\lfloor n/8\rfloor$. Here is the precise change of coordinates. Use $\delta=1$ in the symmetric case and $-1$ in the alternating case. Let
$$
 J=\begin{pmatrix}0&I_n\\ \delta I_n&0\end{pmatrix}.
$$
Use the space of $J$-self-adjoint matrices
$$
 X=\begin{pmatrix}D&U\\ W&D^{\mathsf T}\end{pmatrix},
 \qquad U^{\mathsf T}=\delta U,\quad W^{\mathsf T}=\delta W.
$$
Identify this with the original space by $X\mapsto JX$ and divide the polynomial by its value at $J$. Thus the base point is again $I$ and the log series uses $\lambda\operatorname{tr}$ with $\lambda=1$ or $1/2$ respectively, by the Pfaffian square identity.

The chart argument is unchanged. For an orbit element nonzero at $I$, its representing congruence class at that point is the class of $J$, since every nondegenerate form of that symmetry type over $\mathbb C$ is congruent to $J$. Changing by this congruence scales the determinant or Pfaffian by a constant and gives a unital linear substitution on self-adjoint matrices. The trace pairing is nondegenerate there by the block description. The symmetrized product is closed and successive powers are ordinary powers. Thus both recovery and the quadratic dependence on cubic terms remain valid.

For the shear, choose **eight** disjoint groups of $l$ indices within $[n]$, the four old first-side groups and the four old second-side groups. Replace each designated upper unit $E_{ab}$ inside $U$ by $E_{ab}+\delta E_{ba}$ and its paired lower unit inside $W$ by $E_{ba}+\delta E_{ab}$. The pairs now have pairing two. Extend the same skew map by zero on the unused off-diagonal-block coordinates and on diagonal blocks. For the closing unit of Section 1 use $D=E_{R_i,Q_1}$ with its transpose in the other diagonal block.

Each mixed trace calculation in Sections 1 and 2 is doubled. Indeed the old directed cycle remains, with a reversed copy on the mirrored indices. The first-side and second-side index sets are disjoint even within $[n]$, so no product can switch between copies. The reversed cycle uses an even number of off-diagonal-block factors and thus has the same sign. Consequently multiply the earlier cubic and quartic readings by $1/(2\lambda)$ to recover the same coordinates. The empty-section construction still works by extending the four independent coordinate functions from the traceless subspace to vanish at $I$, and using normalized trace with value one at $I$. Finally the normalized parametrization at a point with nonzero value uses a unital linear substitution as above, so the same degree upper bound holds with $O(n^4)$ parameters.
