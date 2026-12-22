# Which rank inequalities hold for all tensors?

Use the [guide](README.md) for the separated-family input and notation. All fields below are arbitrary but fixed. In a polynomial of tensors, add by direct sum, multiply by grouped tensor product and interpret nonnegative integer coefficients by copy counts. Write $T^\alpha$ for a grouped monomial and $\mathbf1$ for the scalar tensor.

## 14. A finite criterion for universal rank inequalities

**Theorem.** Let $P_1,\ldots,P_a,Q_1,\ldots,Q_b$ be homogeneous polynomials of a common positive degree in $m$ variables with nonnegative integer coefficients, $a,b\ge1$. For nonnegative real coefficients $u_i,v_j$, the inequality

$$
\sum_i u_i R(P_i(T))\le\sum_j v_j R(Q_j(T))
$$

holds for every tuple of three-tensors over the field if and only if for all $a$ vectors $x_s\in\mathbb R_{\ge0}^m$,

$$
\sum_i u_i\max_{s\le a}P_i(x_s)\le
\sum_j v_j\max_{s\le a}Q_j(x_s).
$$

Consequently validity is field independent and is decidable for real algebraic coefficients by real closed field quantifier elimination. Strict failure has symmetric binary witnesses of common side with full flattenings and individual exponents arbitrarily close to $2/\sqrt3$.

**Proof.** For each left term choose a maximizing spectral point and take its evaluations on the input tuple as one row. The left side is then exact. Restricting the right maxima to these points can only decrease that side.

For the converse we give the realization argument, which will also be useful below. A strict violation persists under a small perturbation to strictly positive rows. Fix finitely many rows $x_s$. Take the separated family $B_s$ of the guide with ranks $r_s=n^{1+o(1)}$ and common side $\lceil n^\beta\rceil$, duplicating a sample row if only one is needed. Set $L=\lceil(\log n)\max_s r_s\rceil$ and take

$$
C_i=\bigoplus_s\lfloor L x_{si}/r_s\rfloor B_s .
$$

At a spectral point set $y_s=F(B_s)/r_s$. These lie in $[0,1]$ and their pair products are uniformly $o(1)$, so all but one are uniformly $o(1)$. Consequently $(F(C_i)/L)_i$ is bounded coordinatewise by some row plus $o(1)$. Conversely, maximizing $B_s$ gives at least the entire row $x_s$ up to $o(1)$. Hence the normalized ranks of all fixed homogeneous polynomials tend to the indicated row maxima by positivity and continuity.

Every column uses $n^{o(1)}$ blocks for fixed rows. Equalize sides by adding diagonal tensors on extra coordinates. This costs $n^{\beta+o(1)}=o(L)$ in every spectral evaluation, and preserves binary entries, symmetry and conciseness. Each input has rank of order $L$ and common side $n^{\beta+o(1)}$. Choosing the separated patch sufficiently close to equilateral gives the asserted exponent. A strict violation persists for sufficiently large scale. $\square$

## 15. Complete mixed-power profiles, including infinitely many exponents

**Theorem.** Let $\mathcal A$ be any subset of $\mathbb N^m\setminus\{0\}$ containing the coordinate vectors. A function $c \colon \mathcal A\to[0,1]$ is a simultaneous limit

$$
c_\alpha=\lim_n R(T_n^\alpha)/\prod_i R(T_{i,n})^{\alpha_i}
$$

for nonzero inputs exactly when $c_{e_i}=1$ and there is a nonempty compact $X\subset[0,1]^m$ with $c_\alpha=\max_{x\in X}x^\alpha$. An exponent zero contributes factor one even at zero. For finite $\mathcal A$ at most $|\mathcal A|$ points are needed. One may require symmetric binary concise witnesses of common side and limiting cubic exponent $2/\sqrt3$.

**Proof.** At each scale choose a maximizing point for each monomial and record its row of evaluations normalized by the separate ranks. These rows lie in the compact cube. Pass to a diagonal subsequence along which every designated row converges. Every limit row respects all upper bounds by continuity and its own designated bound is attained. Take the closure of the rows.

Conversely exhaust $\mathcal A$ by finite sets including all coordinate vectors. Select a maximizing row in $X$ per exponent. Apply the realization in Theorem 14, including the equalization step. The coordinate maxima are one, so division by the individual ranks has the required limit. At stage $n$ choose a sufficiently close patch and sufficiently large scale to make all the finitely many errors less than $1/n$ and the exponent losses less than $1/n$. $\square$

**Finite positive case.** With $h_\alpha=-\log c_\alpha$, the criterion reduces to a nonnegative supporting vector $u_\alpha$ for each exponent, satisfying

$$
\langle\alpha,u_\alpha\rangle=h_\alpha,\qquad
\langle\gamma,u_\alpha\rangle\ge h_\gamma\quad(\gamma\in\mathcal A).
$$

Indeed zeros of a maximizing row can be replaced by sufficiently small positive entries without spoiling any of the finitely many positive upper bounds or its attained value. Take negative logarithms. Conversely exponentiate the negatives of the supporting vectors.

## 16. The sharp inference rule for bounds on products

**Theorem.** Suppose a finite collection of normalized monomial ranks $c_\alpha(T)=R(T^\alpha)/\prod_i R(T_i)^{\alpha_i}$ has upper bounds $b_\alpha\in(0,1]$ for exponents $\alpha$ involving at least two distinct inputs. For any nonzero exponent $\gamma$, the strongest universal upper bound in the limiting sense is

$$
\inf\left\{\prod_\alpha b_\alpha^{\lambda_\alpha}:
\lambda_\alpha\ge0,\quad\sum_\alpha\lambda_\alpha\alpha\le\gamma\right\}.
$$

The bound is also a supremum over actual tensors obeying all the inequalities exactly, even subject to the symmetry and common-format restrictions of Theorem 14.

**Proof.** Every normalized spectral row $x$ is positive for a fixed nonzero input tuple. Since $x_i\le1$, any feasible combination gives $x^\gamma\le\prod_\alpha(x^\alpha)^{\lambda_\alpha}\le\prod_\alpha b_\alpha^{\lambda_\alpha}$. Maximize over points.

For sharpness put $h_\alpha=-\log b_\alpha$. The dual of maximizing $\sum\lambda_\alpha h_\alpha$ with the displayed capacities is minimizing $\gamma\cdot u$ over $u\ge0$ with $\alpha\cdot u\ge h_\alpha$. Both sides are feasible and the maximum is finite. By linear programming duality take a minimizing $u$. The row $\exp(-u)$ realizes the proposed bound. Add all coordinate unit rows to normalize the columns. These added rows vanish on every constrained monomial by the support assumption. To make the bounds strict before approximation, replace $u$ by $u+\delta(1,\ldots,1)$ for $\delta>0$. Apply Theorem 15 to these finitely many rows and exponents. At sufficiently large scales the constraints hold exactly and the target approaches the optimum as $\delta$ decreases. $\square$

For instance any prescribed symmetric array of pair ratios in $[0,1]$ with diagonal one occurs as a limit, even with every product involving three distinct inputs tending to zero after normalization. Use the private unit rows and, for each pair $ij$, a row supported on that pair with both coordinates $\sqrt{c_{ij}}$. Apply Theorem 15. There is no positive semidefiniteness requirement.

## 17. Reconstructing every polynomial rank from mixed powers

**Theorem.** For fixed nonzero tensors $T_1,\ldots,T_m$ define $h(\alpha)=\log R(T^\alpha)$, with $h(0)=0$. Extend to nonnegative rationals by homogeneity and then to the nonnegative orthant by continuity. For $P=\sum_{j=1}^s a_j X^{\alpha_j}$ with positive integer coefficients, of any degrees,

$$
\log R(P(T))=\max_{p\in\Delta_s}
\left[H(p)+\sum_j p_j\log a_j+
h\left(\sum_jp_j\alpha_j\right)\right].
$$

Here $H(p)=-\sum p_j\log p_j$. In particular all polynomial direct-sum ranks are determined by the monomial ranks alone. Moreover uniform error at most $\epsilon$ in $h$ on the exponent hull changes the answer by at most $\epsilon$.

**Proof.** The spectral formula gives $h(x)=\max_F\sum_i x_i\log F(T_i)$ on integral inputs. Its right side is a continuous homogeneous extension, since all log evaluations are between zero and the corresponding log ranks. For each point, the log of the sum $\sum_j a_jF(T^{\alpha_j})$ is the maximum of entropy plus the average of the log summands. Indeed subtracting the proposed expression from the log sum gives relative entropy against the normalized summands, nonnegative by the logarithm inequality, with equality at that distribution. Maximize over spectral points and interchange the two maxima. The error assertion follows by comparing at the same probability vector. $\square$

## 18. Exact support-function criterion for multiplicative rank inequalities

**Theorem.** For nonnegative vectors $\alpha_j,\beta_l$ of integer exponents and nonnegative real weights $a_j,b_l$, consider

$$
\prod_j R(T^{\alpha_j})^{a_j}\le
\prod_l R(T^{\beta_l})^{b_l}.
$$

Suppose the weighted exponent totals agree coordinatewise. This inequality holds universally for nonzero tensors if and only if for every choice of nonnegative vectors $u_1,\ldots,u_s$, one per left term,

$$
\sum_j a_j\min_{i\le s}\langle\alpha_j,u_i\rangle
\ \ge\ \sum_l b_l\min_{i\le s}\langle\beta_l,u_i\rangle .
$$

**Proof.** Cancel the individual ranks using the balanced totals and take negative logarithms. At fixed inputs the negative logarithms of normalized monomial ranks are minima over nonnegative vectors $u(F)_i=-\log(F(T_i)/R(T_i))$. Retain one minimizer for each left term. The left side stays fixed and the right side can only increase, proving sufficiency.

Conversely assume a strict numerical failure. Subtract from every row its common vector of coordinate minima. Each new row is nonnegative and every column has minimum zero. The same difference between the sides persists by balance. Exponentiate the negatives of the rows and use Theorem 15 on the nonzero exponents, treating constant terms separately. All limiting monomial values are positive. Strict failure therefore holds on actual tensors at a sufficiently large scale. $\square$
