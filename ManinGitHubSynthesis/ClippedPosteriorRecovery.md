# Sharp clipping and posterior recovery in a stationary Manin/Lens fibre

Use total variation in the convention \(d_{\rm TV}(p,q)=\sup_E|p(E)-q(E)|\), which is half the \(L^1\) error. We first sharpen the public clipped log-scaling estimate. We then give exact bounds for recovering the stationary entropy minimizer when only a finite observation and a lower bound on its surviving reference mass are available.

## 1. The exact clipped log-scaling constant

Let \(p,q\) be probability laws on a common finite or countable set. Suppose \(p_i=q_i\exp(v_i-f_i)\), the real numbers \(f_i\) have span at most \(2B\), and
\[
 |v_i-\operatorname{clip}_{[-B,B]}f_i|\le e,\qquad B,e\ge0.
\]
Then, except at the removable zero case \(B=e=0\),
\[
 d_{\rm TV}(p,q)\ \le\
 \frac{(\exp e-1)(1-\exp(-2B-e))}
      {\exp e-\exp(-2B-e)}.
 \tag{1}
\]
The zero case has bound \(0\), and (1) is sharp for every pair \((B,e)\). For \(B=0\) the formula is \(\tanh(e/2)\), and for fixed \(e>0\) it increases to \(1-\exp(-e)\) as \(B\) increases. [Public clipped-marginal estimate](https://github.com/Dugongue/MathProofs/blob/19e45359/ProductTensorsAndMonopoleCounts/ClippedMarginals.lean)

For any likelihood ratio \(r=p/q\) in \([\ell,u]\) with \(\ell\le1\le u\) and \(\ell<u\), the chord of \(x\mapsto |x-1|\), and \(\mathbb E_q[r]=1\), give
\[
 d_{\rm TV}(p,q)\le \frac{(u-1)(1-\ell)}{u-\ell}.
\]
The two-point law with \(r\) attaining the two endpoints and mean one attains equality. Coordinates where \(q=0\) also have \(p=0\) and can be discarded. This sharp fixed-likelihood-ratio inequality is classical. [Binette, Corollary 5](https://arxiv.org/abs/1805.05135)

There cannot be strict clipping at both ends, by the span assumption. By replacing \(f,v\) with \(-f,-v\) and swapping \(p,q\), assume that all \(f_i\ge -B\). Write \(c=\max(0,\inf_i f_i-B)\). The upper excesses \((f_i-B)_+\) range between \(c\) and \(c+2B\). Therefore \(u=\exp(e-c)\) and \(\ell=\exp(-2B-e-c)\) bound \(r\). Normalization forces \(u\ge1\). Now \(R=u/\ell=\exp(2B+2e)\). The chord bound is \((R+1-u-R/u)/(R-1)\), increasing for \(1\le u\le\sqrt R\). Because \(u\le\exp e\le\sqrt R\), the maximum occurs at \(c=0\), giving (1). If \(R=1\), normalization gives \(r=1\). For equality take two coordinates \(f=(B,3B)\), \(v=(B+e,B-e)\). The resulting ratios are \(\exp e,\exp(-2B-e)\); choose their \(q\)-probabilities to give mean one. If \(e=0\), take \(p=q\). This proves the sharp clipped bound including its attainability.

## 2. Exact minimax radius for finite stationary observations

Use the binary closed-set specialization of the stationary Manin/Lens model. In the Hopf chart of \(H=(|z_1|^2+|z_2|^2)/2\), the ratio \(w=z_2/z_1\) is constant and the common phase rotates. Encode the visible and witness tapes in the real and imaginary Cantor coordinates of \(w\), using ternary digits \(0,2\). The visible tape enumerates forbidden binary cylinders. In the \(k\)-th phase arc of length \(2^{-k-1}\), test that the witness avoids the forbidden cylinders whose records are completed in the first \(k+1\) visible bits. These tests are clopen on the two Cantor coordinates and extend to open sets in the chart by finite unions of open rectangles. Their union with the open phase arcs is one fixed open observer. On the marked Cantor witness slice each invariant law is a witness law tensored with Haar phase, by averaging over one period. Observation mass one is therefore exactly the requirement that the witness law give mass one to the closed set \(A\) specified by all the forbidden records. Every negatively named closed subset of Cantor space occurs. The reference witness law \(\rho\) is fair-coin measure. If \(\rho(A)>0\), the minimum-relative-entropy supported law has witness marginal \(\rho_A=\rho(\,\cdot\mid A)\): for a law \(\mu\) supported on \(A\) its entropy relative to \(\rho\) is its entropy relative to \(\rho_A\) minus \(\log\rho(A)\). The latter relative term is minimized uniquely at \(\rho_A\). The periodic phase is unchanged. [Manin/Lens stationary witness model](https://hexagonmath.org/2612.00539v1)

At a finite stage of the negative description, let \(B_0\supseteq A\) be the surviving clopen witness set and promise \(\rho(A)\ge\lambda>0\), where \(\lambda\le \rho(B_0)\). Then among all estimates \(\nu\) the exact worst-case total-variation error is
\[
 \inf_\nu\ \sup_{\substack{A\subseteq B_0\ {\rm closed}\\\rho(A)\ge \lambda}}
 d_{\rm TV}(\nu,\rho_A)=1-\frac{\lambda}{\rho(B_0)}.
 \tag{2}
\]
A computable estimate reaching this radius is \(\rho_{B_0}\) with the stationary phase. For nested \(A\subseteq B_0\), the overlap of the two conditional densities is \(\rho(A)/\rho(B_0)\). Thus its error has the exact value \(1-\rho(A)/\rho(B_0)\).

For the lower bound partition \(B_0\) into its equal-mass cylinders at a common depth. If there are \(m\) cells, choose the \(\lceil m\lambda/\rho(B_0)\rceil\) cells with smallest \(\nu\)-mass and let \(A\) be their union. Then \(\rho(A)\ge\lambda\) and \(\nu(A)\le\lceil m\lambda/\rho(B_0)\rceil/m\), even if \(\nu\) puts mass outside \(B_0\). Testing the event \(A\) gives error at least \(1-\nu(A)\). Let the depth tend to infinity. Tensoring both laws with the same Haar phase preserves their total variation, and testing the witness event is also valid for estimates with some other phase marginal.

In the usual negative-name representation, allowing a computable estimator to inspect the entire name does not improve the uniform radius \(1-\lambda\) when the only fixed promise is \(\rho(A)\ge\lambda\). The constant estimate \(\rho\) attains that error. Suppose instead a weakly continuous estimator of witness marginals had worst-case error \(r<1-\lambda\). At the name of the whole witness space, consisting of empty deletion stages, choose a finite union \(A\) of low-output-mass cylinders by the proof of (2), so that the output mass of \(A\) is strictly below \(1-r\). Its mass remains below \(1-r\) on a whole finite prefix of the source name, because \(A\) is clopen and weakly continuous evaluation applies. Delay the deletions defining \(A\) until after that prefix. The true conditional law has mass one on \(A\), contradicting the assumed error bound. Therefore there is a sharp gap between computable uniformly approximate posterior recovery and the exact selection rule, even under a positive surviving-mass promise.

## 3. Combining clipping error and undecided witness mass

Write \(q=\rho_{B_0}\), and let \(s\) be an approximate recovered law with a likelihood envelope \(0\le\ell\le ds/dq\le u\), where \(\ell\le1\le u\) and \(\ell<u\). For instance one can use the ratio limits derived in §1 when the estimator has a certified clipping residual. For \(a=q(A)>0\), put \(m_a=\max(a\ell,1-(1-a)u)\). Then the sharp worst-case error under these hypotheses is
\[
 d_{\rm TV}(s,q(\,\cdot\mid A))\ \le\
 1-a\ell-(m_a-a\ell)\frac{\min(u,1/a)-\ell}{u-\ell}.
 \tag{3}
\]
This is a worst case over both \(s\) and \(A\) of this mass. If the supplied information is \(a\ge a_0>0\), the worst bound is (3) at \(a_0\).

Indeed on \(A\) the ideal conditional law has density \(1/a\). The common mass is the integral over \(A\) of \(\min(ds/dq,1/a)\). The chord lower bound for this concave function gives at least
\[
 a\ell+(s(A)-a\ell)\frac{\min(u,1/a)-\ell}{u-\ell}.
\]
The constraints give \(s(A)\ge m_a\). On a nonatomic space take the two endpoint densities in suitable proportions on \(A\) to achieve \(m_a\), and take a constant density on the complement so \(s\) is normalized. The required proportions lie in the allowed range, because \(a\ell\le m_a\le au\) and \((1-a)\ell\le 1-m_a\le(1-a)u\). This gives equality, with the \(a=1\) case obtained by using just the endpoints on the full space. In the fair-coin witness space one can select closed \(A\) of any prescribed mass by the binary expansion map from tapes to the unit interval and a closed interval under uniform measure. The lower bound on common mass is nondecreasing in \(a\): when \(m_a=a\ell\) it is \(a\ell\); when \(m_a>a\ell\) and \(u\le1/a\) it is \(m_a\); in the remaining case it is \(1+\beta\ell-\beta/a\), with \(\beta=(u-1)/(u-\ell)\). These expressions agree at the boundaries. The constant-density case \(\ell=u=1\) gives common mass \(a\) and recovers (2).
