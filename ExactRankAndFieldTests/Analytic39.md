# Rigidity of local tensor moments in the real Grothendieck problem

Write $S(A)$ and $V(A)$ for the scalar sign maximum and real unit-vector maximum of a finite matrix, and $K=\sup V/S$. Consider any sequence with
$$
 V(A)=1,\qquad S(A)\to\lambda=1/K,\qquad
 \sum_{ij}a_{ij}\langle u_i,v_j\rangle\to1
$$
for unit vectors in arbitrary dimensions. The vectors need only be asymptotically optimal. Choose any sets of rows $I$ and matrices $B$ on them satisfying
$$
 S(A_{I,*}-B)=o(1),\qquad \sum_{i\in I,j}|b_{ij}|\le M<\infty .
$$
Put $t_{ij}=\langle u_i,v_j\rangle$. All claims also hold with the two sides exchanged.

**Theorem 1.** For every fixed odd positive integer $m$, in the Hilbert tensor norm,
$$
 \sum_{i\in I}\left\|\sum_j b_{ij}
 (v_j^{\otimes m}-t_{ij}^{m}u_i^{\otimes m})\right\|\longrightarrow0.        \tag{1}
$$
This also holds with $a_{ij}$ replacing $b_{ij}$ in the conclusion. In particular, for any choice of orthogonal projections $P_i$ onto spaces of fixed bounded dimension containing $u_i$, and any fixed continuous odd function $F$ on the unit ball of a common Euclidean frame for these spaces,
$$
 \sum_{i\in I}\left|\sum_j b_{ij}
 \big(F(P_iv_j)-F(t_{ij}u_i)\big)\right|\longrightarrow0 .              \tag{2}
$$
The identifications with the frame may vary freely by row.

**Theorem 2.** Suppose also that $\liminf\sum_{i\in I,j}a_{ij}t_{ij}\ge\alpha>0$. There is a $\delta=\delta(M,\alpha)>0$ independent of the dimension bound in (2) such that
$$
 \liminf\sum_{i\in I,j}|b_{ij}|\,|t_{ij}|(1-\|P_iv_j\|^2)\ge\delta .     \tag{3}
$$
Thus for the positive semidefinite matrices $Q_i=\sum_j|b_{ij}t_{ij}|v_jv_j^t$, deleting any fixed number of leading eigenvalues in every row leaves total trace bounded away from zero. Indeed enlarge the leading eigenspaces by the row directions.

In particular, along extremizing sequences with bounded total absolute mass, a nonvanishing part of the correlation must escape **every** fixed local dimension even in weighted mean square. The dimension bound may be arbitrarily large before taking the sequence limit. This refines [local dimension escape](../ArithmeticRankAndLocalDimension/Groth38.md) under the stated variation hypothesis, which is needed in our proof. The earlier exact-span obstruction does not impose that hypothesis.

We use the Gaussian and Fourier results of [Singh](https://hexagonmath.org/2612.12164v1) as preprint inputs. The distinction from the spherical argument of [local dimension escape, §§2–4](../ArithmeticRankAndLocalDimension/Groth38.md) is that the projected measures can live anywhere in a ball. The trace recursion for their moments is lost. We replace it by a sparsity argument for Hermite series and prove rigidity rather than seeking an immediate contradiction.

## 1. Projecting the signed measures

Fix the frame dimension $d\ge2$, taking extra zero coordinates if needed. Identify each row direction with $e=e_1$ by a row-dependent isometry and write $w_{ij}$ for the projected column in that frame. For arbitrary subsets $J\subset I$ pass to a subsequence on which
$$
                 \sum_{i\in J,j} b_{ij}\delta_{w_{ij}}\ \to\ \mu
$$
weakly on the closed ball, possible by bounded variation. Set $C_m=\int w^{\otimes m}\,d\mu$. We will show that for odd $m$ these tensors are multiples of $e^{\otimes m}$. Here and below subsequences retain the chosen projections.

Use independent Gaussian coordinates indexed by $s$ with positive integer grades $a_s$, infinitely many of every grade. Oddness means antisymmetry under the simultaneous changes of signs in odd grades. For odd Gaussian signs $f,g$, write $c_j$ for the inner products of their projections onto Hermite monomials of grade $j$ (multi-index $\beta$ has grade $\sum a_s\beta_s$). The series $H_c(z)=\sum c_jz^j$ has coefficient absolute sum at most one.

Singh's Lemma 1 provides a law with $\mathbb E c_j=\lambda 1_{j=1}$. The bounded functions in that lemma can be made signs by using private fresh coordinates for independent randomization, after relabelling. To preserve oddness, multiply a fresh uniform sign threshold rule by a fresh grade-one sign, applying the threshold to the original function multiplied by this same fresh sign. The auxiliary variables are private to each side, so taking conditional expectations preserves the inner products of projections.

Passing to a common subsequence let $\tau_j=\lim\sum_{ih}a_{ih}t_{ih}^j$, with $|\tau_j|\le1$ by the vector norm and $\tau_1=1$. For $0<t\le1$ let $f_t$ denote Gaussian noise averaging with correlations $t^{a_s}$. Then
$$
 D_t(c)=\lambda-\sum c_j t^j\tau_j\ge0,\qquad
 \mathbb E D_t=\lambda(1-t).
$$
Indeed evaluate $f_t$ at the row vectors and $g$ at the columns using independent standard Gaussian tensors $Y_s$, with coordinate $\langle Y_s,v^{\otimes a_s}\rangle$ at $v$. The expected score follows from the Hermite correlation formula, and every score is at most $S(A)$. Absolute summability permits passage to the limit. Thus almost surely
$$
          D_1=0,\qquad \sum_{l\ge1}2^{3l/4}D_{1-2^{-l}}<\infty .        \tag{4}
$$

Take now the Gaussian tensors on the common frame, put $X_s=\langle Y_s,e^{\otimes a_s}\rangle$ and define
$$
 R(Y)=\int\mathbb E_Z\,g\left(
 \left(\langle Y_s,w^{\otimes a_s}\rangle+
 (1-\|w\|^{2a_s})^{1/2}Z_s\right)_s\right)d\mu(w),
$$
with fresh independent standard normals. This is bounded by $M$. The integrand is continuous in $w$ with values in Gaussian $L^2$, by approximation of $g$ by cylinder polynomials and contraction. Hence the analogous responses of the empirical measures converge weakly in $L^2$. In the normalized Hermite isometry their limit has component
$$
                         g_\beta C_m                                \tag{5}
$$
of ordinary row degrees $\beta_s$ and grade $m$, grouping the $m$ slots into $\beta_s$ blocks of size $a_s$ per row. This follows by the generating function for Hermite polynomials, integrating out the independent residuals.

For each sign pair with (4) one has
$$
 R=f(X)|R|,\qquad
 \mathbb E(|R|-f_t(X)R)\le D_t(c).                                  \tag{6}
$$
Indeed the expected gain from optimizing the signs on $J$ in the original Gaussian experiment is bounded by the score deficit. Replacing $A$ on those rows by $B$ changes this gain by at most $2S(A_{I,*}-B)$, since sign norm contracts under row restriction and bounds pairings with entries of modulus at most one on each side. For each row rotate the whole experiment into its chosen frame and condition on the frame tensors. The column marginals give exactly the residuals above. Summing the conditioned responses before taking absolute value only decreases the gain. Pass by weak lower semicontinuity and set $t=1$. These arguments apply equally with $f$ and $g$ interchanged.

## 2. A sparsity lemma

Suppose some odd $C_m$ is transverse, meaning it is not a multiple of $e^{\otimes m}$. Then the set $E$ of positive odd grades where $C_m$ is a multiple satisfies
$$
                              \sum_{m\in E}1/m<\infty .               \tag{7}
$$
To see this choose an odd monomial $P$ of degree $b$ with a perpendicular factor and $\int P\,d\mu\ne0$. The bounded analytic function on the right half-plane
$$
                         z\mapsto\int P(w)\|w\|^z\,d\mu(w)
$$
is nonzero by continuity at zero. It vanishes at all $m-b>0$ for $m\in E$, by expanding the even radial power. The Blaschke zero condition after mapping to the disk by $(z-1)/(z+1)$ gives (7).

A bounded Gaussian function whose Hermite grades belong to $E$ must vanish. Indeed shift any finite list of scalar arguments by $z^{a_s}h_s$ for arbitrary real $h_s$, and take the Gaussian expectation. Its power series is entire by the Hermite generating function and Cauchy–Schwarz, supported on $E$, and bounded on the real axis. For each $m\in E$, the distance of $x^m$ from the closed span of all other $x^j$, $j\in E$, in $L^2[0,1]$ is
$$
             (2m+1)^{-1/2}\prod_{j\in E\setminus\{m\}}
                         \frac{|j-m|}{j+m+1}>0 .
$$
For finite sets this is the Gram determinant quotient using the Cauchy determinant, and the limit is positive by (7). Evaluating the entire function at $z=Rx$ now bounds its coefficient of degree $m$ times $R^m$ uniformly in $R$, so that coefficient vanishes. Varying the finite list and $h_s$ gives all Hermite coefficients.

Consequently, if $R$ ignores all perpendicular entries of one tensor row $s$, then $g$ ignores coordinate $s$. Indeed by (5), each nonzero $g_\beta$ involving that row forces $C_m$ to be supported in the scalar direction in that row's slots. Full symmetry implies $m\in E$. Apply the lemma to the bounded difference of $g$ and its average over that coordinate. The implication survives orthogonal mixing within any grade by Gaussian invariance and the formula for $R$.

## 3. Excluding a transverse moment

We detail the Fourier step so the use of a ball in place of the sphere is explicit. Since $\mathbb E H_c(i)=i\lambda$, choose signs satisfying (4) with
$$
                \operatorname{Im} H_c(i)>2\log(1+\sqrt2)/\pi .
$$
Here we use the strict inequality for $\lambda$ of [Braverman, Makarychev, Makarychev and Naor](https://arxiv.org/abs/1103.6161). The same work gives the reverse weak inequality for a single real grade-one Gaussian direction, including pairs bounded by one, by the kernel identity of Singh §9.

On a finite prefix of tensor rows write $x,z$ for the scalar and perpendicular entries and $p,\omega$ for their frequencies. For almost every fixed tail the Fourier transform of $R$ is supported on the closed cone
$$
          \{(\xi_s v^{\otimes a_s})_s: \|v\|=1,\ \xi_s\in\mathbb R\}
$$
and annihilated by every polynomial vanishing there. Indeed at each nonzero $w$ in the integral, after conditioning, the dependence factors through evaluation at $w/\|w\|$, and at zero it is constant. This gives the assertion by distributional testing and Fubini.

Every such polynomial jointly at most linear in $p$ also annihilates the transforms of $R_\pm=\max(\pm R,0)$. By (6), $\mathbb E |R|1_{f(X')\ne f(X)}\le D_t/2$ for the noisy copy. Differentiating the Gaussian kernel and applying Hölder with the fresh normal in $L^4$ gives
$$
 \mathbb E |R|\,|\partial_s f_t(X)|\le C_M(1-t^2)^{-1/2}D_t^{3/4}.
$$
This is summable along the dyadic sequence in (4), as is $\mathbb E|f_t R-|R||$ by (6). Thus on almost every tail the error and derivative products converge to zero locally in $L^1$ on each prefix. Multiplication by $f_t$ in the physical variables commutes with perpendicular differentiation and produces only perpendicular derivatives of these error products in the product rule. Passing to the limit gives the assertion.

For a row $r$ with grade at least two, on any chart $\omega_{r,l\cdots l}\ne0$ with $l\ne1$, the incidence equations
$$
 p_s\omega_{r,l\cdots l}
      =\omega_{r,1l\cdots l}\omega_{s,l1\cdots1}
$$
solve for every $p_s$ as a smooth function $\beta_s(\omega)$. Thus the partial Fourier transforms in $z$ of $R,|R|$ are $e^{i\beta\cdot x}U(\omega),e^{i\beta\cdot x}V(\omega)$ there by the first-order equations in $x$. By (6), $V=f(X)U$ for almost every $x$, testing on compact subsets of the chart. If both signs occur then $U=0$. These charts cover the cone where the row has nonzero perpendicular frequency. The support theorem for distributions on linear subspaces now makes $R$ polynomial in this row's perpendicular variables, hence independent of them by boundedness. Almost every tail has both signs eventually as the prefix increases by the reverse martingale theorem and oddness. Therefore $g$ ignores all higher grades by §2, as does $f$ by interchange.

For grade-one prefixes the cone is the rank-one matrix cone including zero. Its minors, at most linear in the first column, annihilate the transforms of $R_\pm$, and on charts with a nonzero perpendicular entry they generate the smooth vanishing ideal by solving off the pivot row and column. [Singh, Lemma 3](https://hexagonmath.org/pdf/2612.12164v1#page=7) therefore applies. Its separation condition $R_+(x,z)R_-(x,w)=0$ follows from (6), and boundedness gives polynomially weighted square integrability. Any two support points from opposite transforms with nonzero perpendicular frequencies have the same column line.

Here are details of removing the tail. Some finite prefix of length $h$ has perpendicular entries on which $R_+$ genuinely depends, since otherwise oddness gives the same independence for $R_-$ and §2 would make $g$ constant. By oddness there is such dependence for both parts on sets of positive measure. Their conditional variance events on the first $h$ perpendicular rows have eventually positive conditional probabilities given the tails beyond $n$, by reverse martingale convergence. On such sections both transforms have frequencies with nonzero perpendicular projection onto the first $h$ rows, since otherwise boundedness and the support theorem give independence. Thus all perpendicular columns lie on one line $L_n$, measurable from that tail by countable distributional tests on open direction charts.

For $n'>n$ the shorter perpendicular spectra lie columnwise in the projection of the longer line whenever it exists, almost surely. Indeed on a longer section boundedness implies invariance under translations of any perpendicular column orthogonal to the line, by the same support theorem. Restrict to directions supported on the first $n$ rows and use Fubini, with a measurable choice of bases and countable dense translations. When both lines exist the projection therefore equals the shorter line. For each $r\ge h$ projections of the longer lines onto $r$ rows are eventually a single line almost surely, deterministic by tail triviality. The resulting lines are consistent. The response thus ignores every perpendicular row direction orthogonal to that line in the first $r$ rows. Applying §2 after orthogonal mixing makes $g$ independent of those Gaussian directions. Their increasing union spans a subspace of codimension at most one after closure, because modulo the union all finite vectors are multiples of a fixed vector on the first $h$ rows. Independence here means measurability on the orthogonal complement, which passes to the closure by continuity of the Hermite tensors in each slot. Hence $g$ uses one direction. Conditioning $f$ on that same direction preserves every $c_j$, contradicting the one-variable bound. This excludes the transverse moment.

## 4. From finite frames to full tensor norms and trace escape

It follows by subsequences and arbitrary row selection that the sum of the absolute contractions of the differences in (1) against any fixed frame tensor tends to zero. Indeed choose $J$ by the sign of the contraction and use that the limit tensor is exactly its own projection onto the scalar axis. The scalar coordinate alone contributes no difference. Changing identifications gives (2) by odd polynomial approximation.

Write $T_i$ for the inner difference summed over $j$ in (1), and $m_i=\sum_j|b_{ij}|$. Since $T_i$ is orthogonal to $u_i^{\otimes m}$,
$$
 \|T_i\|^2\le m_i\max_j|\langle T_i,v_j^{\otimes m}\rangle|.
$$
Choose a two-dimensional frame per row containing $u_i$ and a maximizing $v_j$. The sum of the maxima tends to zero by the finite-frame assertion on each of the finitely many tensor coordinates. Cauchy–Schwarz gives (1). Replacing $B$ by $A$ costs at most $2K S(A_{I,*}-B)$ by testing each row sum against a unit tensor and using the definition of $K$.

Finally put $c_m'=\sum_{i\in I,j} b_{ij}t_{ij}^m$. For odd $m\ge1$ the difference $c_m'-c_{m+2}'$ equals
$$
 \sum_{i\in I,j} b_{ij}t_{ij}^m(1-\|P_iv_j\|^2)+o(1)
$$
by (2) applied to the odd polynomial $w_1^m\|w\|^2$ in aligned frames. If (3) failed uniformly, choose for each integer $k$ a sequence and a fixed dimension bound with liminf below $1/k$. Extract one term far enough that the displayed errors for odd $m\le k$ and the asymptotic hypotheses have errors below $1/k$, and the proposed leakage is below $2/k$. Then along this diagonal sequence every $c_m'$ tends after extraction to the same $c\ge\alpha$, by the sign norm estimate on the first moment.

Use §1 on the diagonal sequence with $J=I$ and projection onto the scalar axis. Now $C_m=c e^{\otimes m}$ for every odd $m$, so (5) gives $R=c g(X)$. By (6) almost every realizing pair for the law has $f=g$ almost surely. Thus $\mathbb E H_c(1)=1$ (here the subscript denotes the random correlation coefficients), contradicting $\lambda<1$. This proves (3).
