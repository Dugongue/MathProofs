# A fixed coefficient projection of the determinant orbit closure

Over $\mathbb C$ let $Z_k$ be the orbit closure of the determinant of order $k$ in $k^2$ variables. Write
$$
 m=\left\lfloor\frac{(k-1)^2-1}{5}\right\rfloor,\qquad k\ge4 .
$$
There is a fixed list of $O(k^4)$ monomial coefficients in a rational coordinate system, with projection $\pi_k$, and an injective rational affine map $B_k(a,T)$ of $m+1$ scalars into the list space such that
$$
 B_k(a,T)\in\overline{\pi_k(Z_k)}
 \iff \exists u\in\mathbb C^m :\quad u_i^2=a_i,\qquad\sum_i u_i=T.
$$
Every yes instance lifts to an actual orbit point. Even allowing the observations to be limits of observations of arbitrary orbit points adds no yes instances on this slice. Both the list and map are uniform with polynomial bit cost.

Consequently single-point recognition for this **closed projected image** is NP-hard. Every equation of the image separating any no instance of this slice has degree at least $2^m$, even after restriction to the slice. This implies exponential arithmetic formula and algebraic branching program size with affine inputs, including their coefficientwise border versions. The projection matters. These conclusions do not assert such lower bounds for the unprojected orbit closure or exponential size for unrestricted arithmetic circuits.

## A partial Gram matrix with stable decoding

Use the ordinary symmetric bilinear dot product on $\mathbb C^r$, $r\ge3$. Record inner products with a fixed orthonormal frame to specify individual coordinates. Use five rows per index, with all coordinates beyond the third pinned to zero. Prescribe the displayed constants, leaving stars unobserved.
$$
 H_i=(1,0,*),\quad L_i=(0,1,*),\quad U_i=(*,*,1),
 \quad V_i=(1,1,*),\quad E_i=(0,*,1).
$$
Prescribe the last of the first three entries of $L_1$ as zero and that of $V_m$ as $-T$. Prescribe
$$
 H_i^2=1+a_i,\quad H_i\cdot U_i=L_i\cdot U_i=U_i\cdot V_i=
 V_i\cdot E_i=0,\qquad E_i\cdot L_{i+1}=0\quad(i<m)
$$
where only the final relation requires $i<m$, and $H_i^2$ denotes the dot square.
Writing $u_i=-(H_i)_3$ gives $u_i^2=a_i$. With $s_0=0$ and $s_i=s_{i-1}+u_i$, the forced rows are
$$
 L_i=(0,1,-s_{i-1}),\quad U_i=(u_i,s_{i-1},1),\quad
 V_i=(1,1,-s_i),\quad E_i=(0,s_i,1).
$$
Thus precisely the required sums occur.

This remains necessary if all recorded entries converge to their prescribed values and the frame Gram matrix tends to the identity. Indeed express rows by their pairings with the frame. The row pairing is then computed using the inverse frame Gram matrix, tending to the identity. For $H_i$ the diagonal equation is quadratic in its sole unknown with leading coefficient tending to one and bounded remaining coefficients. Thus these rows stay bounded. Pass to a subsequence where they converge. Starting with $L_1$, the two equations for $U_i$ have limiting coefficient matrix equal to the identity on its two unknowns. The successive equations for $V_i,E_i,L_{i+1}$ each have limiting coefficient one on their unknown. Hence all rows converge by induction and solve the stated system. This argument also works when the final entry of $V_m$ is observed independently and one checks its limiting equation.

## A general source of Gram observations

Let $F$ be a homogeneous form of degree at least two on an $n$-space with a nonzero smooth zero $e$. Assume its Hessian on the tangent hyperplane at every smooth zero has rank at most $r$, attained at $e$, with $r\ge3$. Choose $b$ with $DF(e)b=1$. Take a frame of $r$ tangent vectors with restricted Hessian Gram matrix the identity, and $5m$ further tangent vectors in the radical independent modulo $e$, possible for $5m\le n-r-2$. Euler's identity puts $e$ in this radical.

Consider the orbit forms having a smooth zero at $e$. Observe the first derivative there, all Hessian entries with one slot $b$, the frame Gram matrix and the preceding partial Gram entries using the further vectors as rows. Prescribe the first derivative and frame as for $F$. For the entries against $b$, first choose the tangent vectors orthogonal to $b$ for the Hessian by shifting them by multiples of $e$, possible since $D^2F(e)[e,b]=\deg(F)-1$. Prescribe these entries as for $F$ as well. Then the same equivalence holds in the closure of these observations. Indeed all Gram solutions lift by the invertible substitution adding frame combinations to the row vectors and fixing the other basis elements. Conversely for a convergent sequence of observations, correct each frame and row vector $v$ to a tangent vector by replacing it with
$$
 v-\frac{DP(e)v}{DP(e)b}b
$$
for the current form $P$. This changes observed Hessian entries by quantities tending to zero. The invertible frame saturates the rank bound, so the Schur complement is zero and the partial Gram argument applies.

For the determinant we can remove the restriction of a prescribed zero altogether. The geometric rank bound is the classical small-dual-variety method of [Landsberg, Manivel and Ressayre](https://math.univ-lyon1.fr/~ressayre/PDFs/lmr.pdf). We give the needed calculation and the extra observations controlling moving zeros.

## Recording a moving zero by ordinary coefficients

Put $e=\mathrm{diag}(I_{k-1},0)$ and $b=E_{kk}$. In the remaining directions write a matrix as
$$
 X=\begin{pmatrix}C&x\\ y^t&0\end{pmatrix},\qquad {\rm tr}(C)=0 .
$$
Use the frame of off-block directions $E_{jk}-E_{kj}$ followed by $E_{jk}+E_{kj}$ for $1\le j<k$. Use any $5m$ elements of the usual traceless basis (off-diagonal units and consecutive diagonal differences) in the upper block for the rows. Complete by the remaining traceless basis elements. These are rational coordinates, with $e,b$ as the first two basis elements.

For the determinant the constant, linear and quadratic parts in $X$ at $e+tb$ are
$$
 t,\qquad 0,\qquad -\tfrac t2{\rm tr}(C^2)-y^t x .
$$
This follows by block expansion using the inverse of $I+C$ as a formal series. In particular at $t=0$ the Hessian divided by two on the tangent hyperplane has rank $r=2k-2$. The frame has Gram matrix $J=\mathrm{diag}(I_{k-1},-I_{k-1})$, and $e$ and the traceless block lie in the radical. All smooth determinant zeros have matrix rank $k-1$ by the cofactor formula and are equivalent by left and right multiplication. Thus the same rank bound applies to every smooth zero of every orbit form. The preceding Gram calculation works unchanged with $J$ since only the first three coordinates are used and $J^{-1}=J$ restricts to the identity there. The limiting inverse Gram matrix in the decoding argument is then $J$.

For an arbitrary form $P$ record the coefficients in $t$ of

* $P(e+tb)$ and all first derivatives there along the frame and row directions,
* the entries of $\tfrac12D^2P(e+tb)$ on the frame pairs and on the specified partial Gram pairs.

Each scalar recorded is a monomial coefficient up to a known nonzero factor, since the two directions in the pencil are basis vectors. Equivalently undo the factors in the prescribed list. There are $O(k^3)$ pairs and directions and $O(k)$ coefficients each. Prescribe the value polynomial $t$, the first derivatives zero, the frame matrix $J$, and the partial Gram entries as in the construction **plus** the contribution of $-\tfrac t2{\rm tr}(C^2)$ by polarization on the corresponding pair. This is $B_k$, visibly injective from the diagonal pins and terminal pin. All constants follow from the displayed basis and have polynomial bit size. A solution lifts by adding the indicated first three frame combinations to the row vectors as above. The term involving $C$ is unchanged.

For the converse take orbit forms whose observations tend to the target. Such a sequence exists for any point in the closed image since the orbit image is constructible over $\mathbb C$ and Euclidean dense in its Zariski closure. The polynomials $P(e+tb)$ tend coefficientwise to $t$, so they have simple roots $t_P$ tending to zero along the sequence by stability of a simple root. At $e+t_P b$ the derivative along $b$ tends to one and the observed first derivatives tend to zero. All Hessian entries involving $b$ and these directions stay bounded by differentiating the recorded univariate polynomials. The tangent corrections in the preceding argument therefore preserve all limiting Gram entries. Rank saturation now gives the required solution. No bound on hidden coefficients of $P$ is used.

## Complexity

For integer subset sum with weights $w_i$ and target $d$, use $a_i=w_i^2$ and $T=2d-\sum w_i$, padding the weights by zeros to the next available capacity. This gives the polynomial-time reduction from the classical NP-complete [knapsack equality problem](https://doi.org/10.1007/978-1-4684-2001-2_9).

The monic polynomial
$$
 R(a,T)=\prod_{\epsilon\in\{\pm1\}^m}
 \left(T-\sum_i\epsilon_i\sqrt{a_i}\right)
$$
has polynomial coefficients in $a$ by sign invariance and is irreducible. Indeed after substituting $a_i=z_i^2$ in any factorization, the distinct monic linear factors in $T$ are permuted transitively by sign changes of the independent $z_i$. A factor coming from the original ring must take all of them or none. Its zero set is precisely the slice just proved. Thus every separating equation pulls back to a nonzero multiple of $R$ by the Nullstellensatz. In particular its $T$-degree alone is at least $2^m$.

An arithmetic formula with affine leaves has degree at most its number of leaves, and an algebraic branching program with affine edge labels has degree at most its longest path length. These degree caps persist under coefficientwise limits. Binary arithmetic circuits with arbitrary reuse similarly require multiplicative depth at least $m$, as degree at most doubles per multiplication layer.
