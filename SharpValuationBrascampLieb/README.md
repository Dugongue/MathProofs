# The exact two-parameter stability region for nonlinear Brascamp–Lieb discrepancies

Work over an algebraically closed field of characteristic zero. Let $\pi_j:X\to Y_j$ be smooth dominant maps between smooth irreducible varieties, fix a closed point $x$ of $X$ and put $n=\dim X\ge2$, $d_j=\dim Y_j>0$. Let $W_j\subset V=T_x^*X$ be the cotangent images. Assume positive weights $a_j$ with
$$
 \sum_j a_j d_j=n,\qquad
 \delta(U)=\dim U-\sum_j a_j\dim(U\cap W_j)\ge0
 \quad(U\subseteq V).
$$
For a real valuation $v$ centered at $x$ of finite log discrepancy put
$$
 m=v(\mathfrak m_x),\quad A=A_X(v),\quad
 B=\sup_{0\ne f\in\mathfrak m_x}\frac{v(f)}{\operatorname{ord}_x f},\quad
 D=A-\sum_j a_j A_{Y_j}(v|_{k(Y_j)}).
$$
All valuations are trivial on the ground field.

**Theorem.** For nonnegative $\alpha,\beta$ the inequality
$$
 \boxed{\displaystyle D\ge\alpha(A-nm)+\beta(B-m)}
$$
holds for every such real valuation if and only if
$$
 \alpha\dim U+\beta\le\delta(U)
 \qquad(0\ne U\subsetneq V).
$$
In particular $B$ and the restricted discrepancies are finite. The constants are sharp for the **given nonlinear maps**. Even divisorial valuations of weights one and two already force all the inequalities.

This strengthens the [divisorial estimate](../DivisorialBrascampLieb/README.md). If $\gamma$ is the minimum proper nonzero defect and is positive, the result gives simultaneous control of the entire valuation by its discrepancy loss,
$$
 m\operatorname{ord}_x f\le v(f)\le(m+D/\gamma)\operatorname{ord}_x f.
$$
Hence equality $D=0$ among arbitrary real valuations forces a multiple of ordinary order. In the semistable case with a proper tight space, a nonordinary equality valuation always exists.

## A bound for divisors

Start with a normalized divisorial valuation. As in the [divisorial proof](../DivisorialBrascampLieb/README.md), let $\lambda_1\le\cdots\le\lambda_n$ be the elementary divisor orders of the pullback of regular differentials to the logarithmic lattice at the divisor. Their sum is $A$. In the reduced Smith basis over the residue field, let $U_i$ be spanned by the last $n-i$ vectors. The minor estimate there, before taking a uniform minimum, gives
$$
 D\ge\sum_{i=1}^{n-1}(\lambda_{i+1}-\lambda_i)\delta(U_i).
$$
Indeed the discrepancy of a restricted valuation is bounded above by the order of the target differential wedge. A unit minor for its source cotangent space chosen by taking the earliest independent rows uses exactly $\dim(W_j\cap U_i)$ rows after index $i$. Summing these minor bounds gives the estimate. All the assumed inequalities hold after residue extension since any nonempty locally closed incidence stratum over the algebraically closed ground field has a ground-field point.

In characteristic zero $\lambda_1=m$. For each regular parameter its logarithmic lattice differential has order exactly the parameter value by differentiation of a unit times a positive power of the uniformizer. Taking the minimum over a parameter basis proves the identity. Also $B\le\lambda_n$. Indeed the inverse differential matrix has entries of valuation at least $-\lambda_n$. Thus each ordinary partial derivative in étale coordinates lowers valuation by at most $\lambda_n$, since the differential in the logarithmic lattice has order at least the function value. A derivative of total order $\operatorname{ord}_x f$ can be chosen to give a unit.

Use $\delta(U_i)\ge\alpha(n-i)+\beta$ above and telescope. This gives $D\ge\alpha(A-nm)+\beta(\lambda_n-m)$ as required. All quantities scale with the valuation.

## Passage to real valuations

We use [Jonsson and Mustaţă's log-smooth retraction description of log discrepancy](https://arxiv.org/abs/1011.3699), in particular lower semicontinuity and the supremum over retractions. A valuation of finite discrepancy centered at $x$ can be approximated by scaled divisorial valuations centered at $x$ with convergence of discrepancy as well as pointwise convergence.

For detail, prescribe a finite list of nonzero local functions and a positive tolerance. Choose a log-smooth retraction with discrepancy within tolerance from below. Refine the model to resolve the chosen functions and the maximal ideal, retaining the boundary. Discrepancy of the retraction is nondecreasing under refinement and bounded by $A$. The retraction now agrees on those functions by monomiality of their pullbacks. Approximate its positive weights on the same stratum by positive rationals. The discrepancy and selected values are linear in the weights there, and rational weights give scaled divisorial valuations. The center stays at $x$ since the maximal ideal retains positive value. This gives the required net as the list enlarges and the tolerance decreases.

Each restriction converges pointwise under this approximation and is centered at the corresponding image point. Lower semicontinuity of the restricted discrepancies, continuity of $m$ and convergence of $A$ therefore pass the inequality to the limit, first replacing $B$ by $v(f)/\operatorname{ord}_x f$ for any fixed $f$, then taking the supremum. The independent bound $B\le A$ passes in exactly the same way.

## Necessity for fixed nonlinear maps

Fix a proper nonzero $U$ of dimension $h$ and choose regular parameters whose first $h$ differentials span $U$. Assign these parameters weight two and all others weight one. The monomial valuation has
$$
 A=n+h,\qquad m=1,\qquad B=2 .
$$
We show each restriction is itself monomial in suitable target parameters. Choose those so that exactly $h_j=\dim(W_j\cap U)$ basis differentials span the intersection. The remaining $d_j-h_j$ parameters pull back with independent linear initial forms in weight-one variables. Each of the first $h_j$ pulls back with initial form equal to a linear form in weight-two variables plus a quadratic in weight-one variables. Those linear parts in weight two are independent. Consequently the full set of initial forms is algebraically independent, by extending the two sets of independent linear parts to bases and using a triangular change of variables.

Thus no lowest-weight polynomial in the target parameters cancels under pullback, proving the monomial claim by expansion in the completed local rings. The restricted discrepancy is $d_j+h_j$, so $D=\delta(U)$ and testing this valuation forces precisely $\alpha h+\beta\le\delta(U)$. This completes the equivalence. $\square$

**Quantitative consequence.** If $\gamma>0$ and $\mathfrak a_s(v)=\{f:v(f)\ge s\}$ in the local ring, then for every $s>0$
$$
 \mathfrak m_x^{\lceil s/m\rceil}\subseteq \mathfrak a_s(v)
 \subseteq \mathfrak m_x^{\lceil s/(m+D/\gamma)\rceil}.
$$
In particular the colength volume, defined using $\limsup_{s\to\infty}n!\operatorname{length}(\mathcal O_{X,x}/\mathfrak a_s(v))/s^n$, lies between $(m+D/\gamma)^{-n}$ and $m^{-n}$ by the regular local Hilbert function.
