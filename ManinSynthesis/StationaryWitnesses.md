# Branch priors from one stationary observation of the Hopf flow

There is one strictly convex quadratic Hamiltonian on standard symplectic \(\mathbb R^4\), one fixed compact regular energy surface, and one fixed effectively open observation on that energy surface with the following properties. The visible mark is a binary tape. Over each mark the invariant probability laws giving the observation mass one are computably affinely homeomorphic to the probability laws on the branch space decoded from that tape. Exact feasibility is analytic-complete, and exact invariant-law selection has the Weihrauch degree of Baire closed choice. At every positive observation tolerance there is a uniform computable stationary selection, including over marks for which the exact problem is infeasible. Imperfect stationarity and imperfect observation give a sharp quantitative bound on the mass of witnesses failing any specified finite test.

## 1. The Hamiltonian and its fixed observation

Let \(\mathcal B=\mathbb N^{\mathbb N}\), let \(\mathcal C=2^{\mathbb N}\), and put
\[
 e(z)=\sum_{i\ge0} 2z_i3^{-i-1},\qquad K=e(\mathcal C)\subseteq[0,1].
\]
The map \(e\) and its inverse on \(K\) are computable. A visible tape \(x\in\mathcal C\) enumerates forbidden cylinders in \(\mathcal B\) using complete unary records \(0^j1\). The record \(j=0\) is a no-op. Positive records name nonempty-length finite Baire prefixes, using a fixed effective coding. The empty prefix is never named. This convention retains all negatively named closed sets, since an instruction forbidding the empty prefix can be replaced by the dovetailed enumeration of all one-digit cylinders. Write \(A_x\subseteq\mathcal B\) for the closed set specified by the tape.

A binary witness tape \(z\) represents a branch \(y\) through the unary code \(u(y)=0^{y(0)}1\,0^{y(1)}1\cdots\). At test \(k\ge0\), read the forbidden records completed in the first \(k+1\) visible bits. Require \(z\) to contain its first \(k+1\) complete unary blocks and enough additional complete blocks to compare with every forbidden prefix just read. Accept the test if each comparison avoids the forbidden prefix. Denote the successful relation by \(V_k\subseteq\mathcal C^2\). The \(V_k\) are decreasing and effectively open. Presence of finitely many delimiters and avoidance of the finite set of forbidden prefixes are certified by finite tape prefixes. Each additional test retains the earlier constraints. Their intersection consists exactly of \((x,u(y))\) with \(y\in A_x\). These tests are globally open because a witness tape may lack a requested delimiter. Their restrictions to a supplied coordinatewise bounded unary carrier are clopen.

For each \(k\) choose an effectively open \(U_k\subseteq\mathbb R^2\) so that the sequence decreases,
\[
 U_k\cap(K\times K)=(e\times e)(V_k),\qquad
 U_k\subseteq\{w\colon \operatorname{dist}(w,K\times K)<2^{-k}\}.
\]
Construct these uniformly by replacing each binary cylinder in the effective open name of \(V_k\) with a rational open interval meeting \(K\) just in its Cantor image. Take the union of the corresponding rectangles, intersect the first \(k+1\) resulting open sets, and intersect the displayed open neighborhood. The Cantor set and its distance function are computable. It follows that
\[
 \bigcap_k U_k
 =\{(e(x),e(u(y))):x\in\mathcal C,\ y\in A_x\}.
 \tag{1}
\]

Take \(H(z_1,z_2)=(|z_1|^2+|z_2|^2)/2\) with standard symplectic form and \(\iota_{X_H}\omega=-dH\). The level \(H=1/2\) is \(S^3\). The Hamiltonian is analytic with Hessian \(I\), and its flow is \(\Phi_s(z_1,z_2)=e^{is}(z_1,z_2)\). On the Hopf chart \(z_1\ne0\) use coordinates
\[
 g(w,t)=\frac{e^{2\pi i t}}{\sqrt{1+|w|^2}}(1,w),\qquad
 w=a+ib\in\mathbb C,\quad t\in\mathbb R/\mathbb Z.
\]
The observable coordinates \(a,b\) are constant along trajectories and phase advances by \(s/(2\pi)\). Over visible tape \(x\) require that the probability law assign mass one to the compact invariant set
\[
 \Gamma_x=\{g(e(x)+ib,t):0\le b\le1,\ t\in\mathbb R/\mathbb Z\}.
\]
Let \(I_k=(2^{-k-1},2^{-k})\subset\mathbb R/\mathbb Z\), taking the interiors of these arcs. Define the one fixed observation
\[
 O=\bigcup_{k\ge0}g(U_k\times I_k)\subseteq S^3 .
\]
This is effectively open in the surface. The chart and its inverse are computable, and the image of an effectively open set in the chart is effectively open. The arcs have Haar lengths \(2^{-k-1}\) and cover the circle up to a countable null set.

## 2. Exact stationary sources and the approximation threshold

**Theorem 1.** Over \(x\), the \(\Phi\)-invariant probability laws \(\nu\) with \(\nu(\Gamma_x)=\nu(O)=1\) are computably affinely homeomorphic to \(\mathcal P(A_x)\), the probability laws on \(A_x\). The extreme laws are the normalized orbit measures of the individual encoded branches.

In the chart every invariant law on \(\Gamma_x\) has the form
\[
 \nu=g_*(\delta_{e(x)}\otimes\lambda\otimes m),
\]
where \(\lambda\) is a law on the witness coordinate interval and \(m\) is normalized circle Haar measure. Indeed average the translates of \(\nu\) over one full period. The average has precisely this product form, first on product tests and then on all Borel sets, while invariance leaves \(\nu\) unchanged. Invariance under one fixed computable time \(s\) with \(s/(2\pi)\) irrational also implies full flow invariance by density and continuity. The product form conversely gives invariance.

Put \(U_k(x)=\{b\in[0,1]:(e(x),b)\in U_k\}\). For the observation deficit one has the exact formula
\[
 1-\nu(O)=\sum_{k\ge0}2^{-k-1}\lambda\bigl(U_k(x)^c\bigr).
 \tag{2}
\]
All summands are nonnegative with positive coefficients. Thus zero deficit is equivalent to \(\lambda(\bigcap_k U_k(x))=1\). By (1) this is exactly the witness-coordinate pushforward of a Baire law on \(A_x\). The correspondence is affine and the Dirac laws on \(A_x\) give the extremal, ergodic periodic-orbit laws on the surface.

For one initial point the same formula is its limiting fraction of time outside \(O\), because the orbit is periodic. If its first failed test is \(k\), this fraction is \(2^{-k}\). If there is no failed test, the fraction is zero.

Use ordinary weak names of probability measures, over Baire space or the compact surface respectively. To compute the forward map, first compute the coded binary cylinder masses from the Baire cylinder masses. A binary prefix \(v=u(\sigma)0^r\) has preimage mass
\[
 \mu([\sigma])-\sum_{j<r}\mu([\sigma^\frown j]).
\]
Thus the unary pushforward is computable. Product with computable Haar and pushforward by the chart on the compact marked region are computable. To compute the inverse from a valid \(\nu\), evaluate its witness marginal on the Cantor cylinder \([u(\sigma)]\), obtaining \(\mu([\sigma])\). In the weak representation this is computable because the support is contained in \(K\), and the cylinder and the other Cantor points are separated by a positive effective gap. Use a computable continuous function equal to its indicator on \(K\). This describes the weak Baire law: clopen cylinder masses give lower approximations to open-set masses by enumerating finite disjoint unions of cylinders. The inverse is continuous on the specified family. For example, weak convergence of the coded laws to another law in the family gives convergence of Baire cylinder masses, and then the open-set criterion for weak convergence. The terms “giving mass one” are intentional: in unbounded Baire instances the topological support of the coded law may meet unary boundary points of measure zero.

**Consequences for exact selection.** Choosing any such \(\nu\) on nonempty exact fibres is Weihrauch-equivalent to \(\mathrm C_{\mathcal B}\). A branch gives its normalized orbit law. Conversely from a feasible law pick successive children of positive cylinder mass, using a dovetailed search for a strict positivity certificate at every step. The resulting branch belongs to \(A_x\), since \(\mu(A_x)=1\) and \(A_x\) is closed. Feasibility is analytic-complete by the universal forbidden-cylinder names. Choosing the orbit law over the least decoded branch has the relativized hyperjump degree, by the existing represented branch argument. Alternatively it is characterized by lexicographically maximizing the Baire cylinder masses in any computable node order listing ancestors first and smaller siblings first. This follows because at the first cylinder distinguishing a competing point from the least branch, the least branch lies in that cylinder. A probability that agrees at the earlier cylinder masses is concentrated on the corresponding earlier membership constraints.

For binary fibres with at most \(k\) branches, the prior results on pruned trees apply to the ergodic-component weights. Giving every marked branch a component with weight at least \(2^{-(k-1)}\) has degree \(\operatorname{Sort}_k\) from negative names. A pruned tree computes such a law by giving half the incoming mass to each child at an actual split. Each branch sees at most \(k-1\) splits. Conversely the probability of every cylinder is computable from the law and either vanishes or is at least this positive floor. The full pruned tree is thereby computable. The stated threshold is sharp for continuous assignments from pruned names by the earlier two-child normalization lower bound. These are component weights, rather than atoms of the invariant law on the surface. [Marked dynamics and restricted choice](FiniteWitnesses.md)

**Theorem 2.** For every positive tolerance \(\eta\) there is a uniform computable procedure from \(x\) and a positive rational lower bound for \(\eta\) producing an invariant \(\nu\) on \(\Gamma_x\) with \(1-\nu(O)\le\eta\). This holds on all visible tapes using the rootless-record convention, including tapes with \(A_x=\varnothing\). At tolerance zero the infeasibility and exact selection statements are those of Theorem 1.

Indeed choose \(n\) with \(2^{-n}\le\eta\). Read the finite first \(n\) visible bits and select a natural number different from every initial digit of a forbidden prefix completed there. There are only finitely many such digits. Use the Baire sequence beginning with that number and followed by all zeros. Its unary tape passes every test \(k<n\). The computable orbit law of this encoded point has deficit at most the remaining arc mass \(2^{-n}\) by (2). Negative inputs exist in this representation. For example enumerate every one-digit forbidden cylinder. Thus in the unbounded case the infimum of the deficit can be zero without being attained.

With a supplied coordinatewise bound on Baire witnesses, require the witness marginal to be carried by the corresponding compact unary carrier. Within that carrier each finite test is clopen. If for every \(n\) a permitted invariant law has deficit less than \(2^{-n}\), then every finite test is nonempty. Indeed an empty \(k\)-th test forces deficit at least \(2^{-k}\) by (2) and the decreasing tests. The nested compact test sets therefore have a common valid point. Conversely a branch gives zero deficit. On this bounded representation exact selection has the degree of Cantor closed choice, by fixed-width binary encoding of bounded coordinate blocks. The bound is essential to this conclusion from finite feasibility.

## 3. Sharp witness detection with a stationarity defect

**Theorem 3.** Let \(\nu\) be any probability supported on \(\Gamma_x\) and let \(\lambda\) be its witness marginal. For \(k\ge0\) measure the observation deficit and a finite phase stationarity defect by
\[
 \eta=1-\nu(O),\qquad
 \varepsilon_k=\|\nu-(\Phi_{2\pi/2^k})_*\nu\|_{\rm TV}.
\]
Then
\[
 \lambda\bigl(U_k(x)^c\bigr)
 \le \min\{1,\ 2^k\eta+(2^k-1)\varepsilon_k\}.
 \tag{3}
\]
Each coefficient in (3) is sharp over this same fixed flow and observation. At a fixed finite test no all-times stationarity estimate is needed.

Put \(N=2^k\), and partition the phase circle into the \(N\) half-open arcs \(J_j=[j/N,(j+1)/N)\). Set \(a_j=\nu(U_k(x)^c\times J_j)\) in chart coordinates. The test-tail arc \(J_0=[0,2^{-k})\) lies in the union of clock arcs at indices at least \(k\) and their omitted endpoints. A witness failing test \(k\) fails every later test. Thus \(a_0\le\eta\), including any mass at omitted endpoints. Time \(2\pi/N\) cyclically permutes the arcs and fixes the witness coordinate. Total variation on the disjoint events defining the \(a_j\) gives
\[
 \tfrac12\sum_{j=0}^{N-1}|a_j-a_{j-1}|\le\varepsilon_k .
\]
For any cyclic vector the difference between its maximum and minimum is at most half its total variation around the circle. Hence \(a_j-a_0\le\varepsilon_k\) for every \(j\), which gives (3) on summation.

For sharpness use the no-op visible tape. The witness \(z_-=1^k0^\infty\) first fails at test \(k\), while \(z_+=1^\infty\) passes every test. Give the good witness its orbit law with the residual total mass. At the bad witness place mass \(u\) on \(J_0\) and mass \(u+v\) on each other arc, uniformly within each arc, where \(u,v\ge0\) and \(Nu+(N-1)v\le1\). The observation deficit is \(u\). For \(N\ge2\) the one-arc stationarity defect is \(v\), since the shift just moves the unique lower-mass arc. The failing witness mass is \(Nu+(N-1)v\). Given arbitrary upper budgets \(\bar\eta,\bar\varepsilon\ge0\) with \(N\bar\eta+(N-1)\bar\varepsilon>0\), take \((u,v)\) equal to those budgets times \(\min\{1,1/(N\bar\eta+(N-1)\bar\varepsilon)\}\). This attains the right-hand side of (3) under the two budgets simultaneously. With zero combined budget the good orbit law suffices. For \(N=1\) the defect is zero, and the same construction attains \(\min\{1,\bar\eta\}\) by using the bad and good orbit laws.

There is also a sharp finite-resolution estimate for the entire clock distribution. Write \(\nu^{(k)}\) for the projection to witness coordinate and the \(N\) clock arcs, and \(u_N\) for the uniform law on the arcs. Then
\[
 \|\nu^{(k)}-\lambda\times u_N\|_{\rm TV}
 \le \frac{\lfloor N^2/4\rfloor}{N}\varepsilon_k .
 \tag{4}
\]
Average all \(N\) cyclic translates of \(\nu^{(k)}\) to obtain \(\lambda\times u_N\). The TV distance of the translate by \(j\) is bounded by \(\min(j,N-j)\varepsilon_k\), by stepping around the shorter side of the cycle. The average of these bounds is the coefficient in (4). For even \(N\), put one witness at a point and choose clock density constant on each arc with masses \(1/N+h\) on the first half and \(1/N-h\) on the last half, where \(0<h\le1/N\). The one-step defect is \(2h\) and the deviation from uniform is \(Nh/2\), so the coefficient is exact.

## Scope and comparison

The Manin–Lens recurrence compiler supplies the exact marked branch interpretation and weak measure-level questions for recurrent fibres. Here the dynamical invariant laws are those of a different, explicitly specified fixed flow, with one observation-mass constraint over a visible mark. The marked test relation is realized by the open observation itself. The unobserved Hopf flow has many ordinary invariant measures, so the exact selection result concerns the mass-one constrained fibre. The previous channel obtains the same branch-law simplex as inverse priors of one fixed stochastic channel in total variation. The constructions here give intrinsic invariant laws on a strictly convex regular Hamiltonian energy and quantify detection under finite observation and phase-stationarity errors. [Manin–Lens deposit, §§16–19](https://hexagonmath.org/2612.00539v1) · [Prior channel realization](EntropyPriors.md#5-exact-fibre-preservation-by-a-reversible-channel)

Galatolo–Hoyrup–Rojas study effective invariant laws and exhibit computable systems lacking computable invariant measures. Coronel–Frank–Hoyrup–Rojas realize general finite-dimensional semicomputable simplices as entire invariant-measure simplices of computable minimal Cantor systems. The results here use an elementary fixed periodic flow and variable full-observation constraints, with arbitrary represented branch spaces and explicit quantitative stability. [Galatolo–Hoyrup–Rojas](https://arxiv.org/abs/0903.2385) · [Coronel–Frank–Hoyrup–Rojas](https://doi.org/10.1016/j.tcs.2022.09.001)

Verification status. Written proofs with explicit coordinate and measure calculations. No Lean claim.

