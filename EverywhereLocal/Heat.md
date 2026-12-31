# A relative heat profile for every finite-energy Navier–Stokes flow in three dimensions

Consider the unforced incompressible equations with viscosity one on $\mathbb R^3$,

$$
\partial_tu=\Delta u+\mathcal D(u\otimes u),\qquad
\mathcal D=-\mathbb P\operatorname{div},\qquad
\operatorname{div} u=0 ,
$$

where $\mathbb P$ is the Leray projection. Write $H_t=e^{t\Delta}$ and use the unitary Fourier transform.

## 1. Results

**Relative approximation theorem.** For every finite-energy Leray–Hopf solution there is a real solenoidal $g\in L^2$, with bounded Fourier support, such that for $s=0,1$,

$$
\|u(t)-H_tg\|_{\dot H^s}
\le o(t^{-1/4})\,\|H_tg\|_{\dot H^s}
\qquad(t\longrightarrow\infty).
\tag{1}
$$

Here $\dot H^0=L^2$ and $\|\cdot\|_{\dot H^1}=\|\nabla\cdot\|_2$. For a solution eventually zero take $g=0$. There is no spatial localization assumption, polynomial decay hypothesis or lower bound on the energy. The profile is allowed to differ from the initial datum. The same profile works for both norms, with each error measured against the corresponding norm. In either norm the power $1/4$ is optimal. There is no prescribed vanishing factor that improves it for all solutions, even allowing the choice of any free heat trajectory.

**Converse.** Every nonzero real solenoidal $g\in L^2$ occurs in (1) for a global regular solution with arbitrarily small $H^4$ datum, dropping the bounded Fourier support requirement on the prescribed $g$. If its spectrum reaches zero, the datum may instead be taken arbitrarily close in $H^4$ to any given global regular $H^4$ datum and equal to it on any given bounded region.

In particular the possible nonzero large-time energy laws, up to relative error $o(t^{-1/4})$, are exactly Laplace transforms of nonzero nonnegative integrable densities with bounded support in $[0,\infty)$. The corresponding dissipation law is obtained by differentiating that transform and multiplying by $-1/2$, with its **own relative error**. Among nonzero completely monotone functions this permits precisely those with no pure exponential leading term, including the exclusion of a positive constant leading term. The proof includes a local analytic change of data simultaneously describing every exponential decay threshold.

The argument concerns the eventual regular part of the solution. It establishes neither regularity at earlier times nor uniqueness across a possible singularity. The same construction applies separately to each Leray–Hopf continuation.

**Background.** See Wiegner's [decay results for weak solutions](https://doi.org/10.1112/jlms/s2-35.2.303), Fujigaki and Miyakawa's [whole-space asymptotic profiles](https://doi.org/10.1137/S0036141000367072), and Foias and Saut's [normalization theory](https://www.numdam.org/item/AIHPC_1987__4_1_1_0/) in the discrete spectral setting. The order of preparation in [OpenAI, *Robust blowup in unforced 3D Navier–Stokes V*, §§3–4](https://raw.githubusercontent.com/openai/math/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/paper.pdf) motivates the choice to prescribe the late evolution before specifying the full initial state. The proof here is independent of any blowup claim. Its main step is to decide separately at **each interaction of each Fourier tree** whether to integrate from zero or from infinity. The decision uses the slowest original input below the interaction. Arbitrarily sparse spectra make the distinction important.

## 2. The analytic change of data

Write $\|A\|_s=\||\xi|^s A(\xi)\|_2$ for nonnegative Fourier envelopes. For physical velocity fields $h$, the unadorned norm $\|h\|_2$ always means $L^2$. For two Fourier envelopes put

$$
K(A,B)(\xi)=|\xi|^{-1}(A*B)(\xi).
$$

We will use the inequalities

$$
\|K(A,B)\|_s\le C\|A\|_s\|B\|_{1/2}
\qquad(s=0,1/2,1).
\tag{2}
$$

Indeed take inverse Fourier transforms $a,b$ of the envelopes. For $s=0$ use $L^{6/5}\hookrightarrow\dot H^{-1}$ and $a\in L^2,b\in L^3$. For $s=1/2$ use $L^{3/2}\hookrightarrow\dot H^{-1/2}$ and $a,b\in L^3$. For $s=1$ use $a\in L^6,b\in L^3$. All follow by Sobolev embedding, first by approximation. The two inputs can be exchanged. The analogous bound with $H^4$ on all three factors follows from (2) at zero by distributing $\langle\xi\rangle^4$ over the convolution, bounding it by a constant times the sum of the two input weights.

### Trees with mixed time boundaries

Start with a small real solenoidal $h\in H^1$. A leaf counts as its own descendant. For each ordered full binary tree with $n$ leaves use frequencies $\eta_1,\ldots,\eta_n$ at the leaves. Each vertex $v$ carries the sum $\xi_v$ of its descendant frequencies, and we set

$$
\lambda_v=|\xi_v|^2,\qquad m_v=\min_{i\text{ below }v}|\eta_i|^2 .
$$

A leaf contributes $e^{-t|\eta_i|^2}\widehat h(\eta_i)$. At each internal vertex apply the Fourier multiplier of $\mathcal D$ to the tensor product of the two child contributions. Call the result $G_v(\tau)$, absorbing Fourier normalization constants. **Keep the original leaf frequencies fixed** while making the following choice of time integral.

$$
V_v(t)=
\begin{cases}
\displaystyle\int_0^t e^{-\lambda_v(t-\tau)}G_v(\tau)\,d\tau,
   & \lambda_v\ge m_v,\\[6pt]
\displaystyle-\int_t^\infty e^{\lambda_v(\tau-t)}G_v(\tau)\,d\tau,
   & \lambda_v<m_v .
\end{cases}
\tag{3}
$$

At the root integrate over $\sum_i\eta_i=\xi$, with ordinary convolution measure. Take the sum over all trees, including the one-leaf term. Denote the resulting velocity by $U(h,t)$.

To justify the construction, for each vertex with $n_v$ leaves set

$$
\omega_v=\max\{m_v,\lambda_v/(2n_v)\}.
$$

The absolute value at $v$ is bounded by

$$
e^{-t\omega_v}\prod_{w\text{ internal below or at }v}\frac{C}{|\xi_w|}
\prod_{i\text{ below }v}|\widehat h(\eta_i)|.
\tag{4}
$$

In fact if the children have rates $\omega_1,\omega_2$ then their sum is at least $2m_v$ and at least $\lambda_v/(2n_v)$ by weighted Cauchy–Schwarz. Suppress subscripts. In the backward case $2m-\lambda\ge\lambda$, giving the bound after multiplication by $C|\xi|$. In the forward case, after weighting by $e^{\omega t}$ the two scalar rates in the time convolution are $\lambda-\omega$ and $\omega_1+\omega_2-\omega$, both nonnegative. If $\lambda\ge2m$ the first is at least $\lambda/2$. Otherwise $\omega=m$ and the second is at least $m>\lambda/2$. Integrating the faster exponential gives (4). Values at zero intermediate frequency may be discarded as null sets.

We need also a bound that resolves the difference between the output rate and the minimum. At the root, keep all factors of (4) except the exponential and replace that exponential by

$$
C e^{-tm}\left(e^{-tm/2}
 +\mathbf 1_{\lambda\ge m}e^{-t(\lambda-m)/2}\right).
\tag{5}
$$

Indeed in the forward integral first factor out $e^{-tm}$. The two remaining rates are $\lambda-m$ and at least $m$. Split both rates in half. One pair of halves contributes at most $e^{-t\min(\lambda-m,m)/2}$ and the remaining integral is at most $4/\lambda$. In the backward case the output already has decay $e^{-2mt}$.

### Convergence and the equation

Ignoring the exponential, (4) integrates to the iterated positive convolution (2), with constants exponential in $n$. For any designated leaf, place norm $s$ along its path to the root and norm $1/2$ on every sibling subtree. The bound is

$$
C^{n-1}\|h\|_{\dot H^s}\|h\|_{\dot H^{1/2}}^{n-1},
\qquad s=0,1/2,1 .
\tag{6}
$$

There are at most $4^{n-1}$ ordered trees. These estimates control even the Fourier envelope obtained by taking absolute values before frequency integration and then taking the supremum over time. Thus for small $H^1$ data the series converges uniformly in time in $H^1$. Dominated convergence gives continuity. Multilinearity gives an analytic map of $h$ near zero. The same is true on a small $H^4$ ball using the weighted version of (2).

For every fixed choice of frequencies both lines of (3) satisfy

$$
V_v(t)=e^{-\lambda_v t}V_v(0)+\int_0^t e^{-\lambda_v(t-\tau)}G_v(\tau)\,d\tau .
$$

Once this identity is used at the root, the forward integral has no decision depending on the descendant frequencies. Summing the child pairs therefore gives precisely the ordinary mild equation for $U$ with datum

$$
\mathcal W(h)=U(h,0)=h+O(\|h\|_{H^1}^2).
$$

All rearrangements in the finite forward integral are legitimate by the absolute envelopes and (2), or first for frequency truncations and then by domination. The even frequency tests in (3) preserve reality, and the projection preserves solenoidality. The analytic inverse function theorem gives a local analytic diffeomorphism $\mathcal W$ at zero in $H^1_\sigma$ and separately in $H^4_\sigma$. The two maps agree on their common small domain. We use $\mathcal V$ for the inverse.

The constructed mild solution is the regular $H^1$ flow. For local uniqueness, the convection term from two $H^1$ fields is bounded in $L^{3/2}$ by Hölder, hence in $\dot H^{-1/2}$. The heat estimate into $H^1$ on short intervals costs at most $C(t-\tau)^{-3/4}$, an integrable kernel. This proves the usual local contraction and continuation. Smoothness at positive times also follows from (4) since $|\xi|^k e^{-t|\xi|^2/(2n)}\le C_k(n/t)^{k/2}$, and any fixed polynomial in $n$ is absorbed by the convergent series on a smaller ball.

## 3. A relative estimate, including spectra with large gaps

Put $M_s(t)=\|H_t h\|_{\dot H^s}$ and $b=\|h\|_{\dot H^{1/2}}$. For every tree with $n\ge2$ leaves we prove the bound

$$
C^n n\,t^{-1/4} M_s(t)\|h\|_2 b^{n-2},
\qquad s=0,1,
\tag{7}
$$

for its $\dot H^s$ norm. For each fixed tree and fixed $h\ne0$ its norm is in fact $o(t^{-1/4}M_s(t))$. All constants are independent of the positions of the frequencies in the data.

Partition by a leaf attaining the minimum $m$, breaking ties by order. Assign $e^{-tm}$ to that leaf, replacing its envelope by $A_t(\eta)=e^{-t|\eta|^2}|\widehat h(\eta)|$. Except where explicitly retained, restrictions on the other frequencies can now be dropped in the positive majorant. We give the estimates for one designated leaf.

### Low frequencies of the minimum

In the resulting iterated majorant, if the designated frequency has magnitude in $[r,2r)$, the subtree at its first parent has norm $s$ bounded by

$$
C^{n'}r^{1/2}\|\mathbf1_{[r,2r)}(|\cdot|)A_t\|_s
\,\|h\|_2 b^{n'-2},
\tag{8}
$$

where $n'$ counts the leaves of that subtree. For $s=0$ put the sibling in norm zero and the designated leaf in norm $1/2$ in (2). For $s=1$ the multiplier $|\xi|^{-1}$ cancels the derivative. Use Young's inequality with the leaf in Fourier $L^1$ and the sibling in Fourier $L^2$. The leaf's $L^1$ norm is bounded by $Cr^{1/2}$ times its norm one by Cauchy–Schwarz. In both cases propagate (8) to the root by (2), with norm $1/2$ on every further sibling.

For $tm\le1$ sum (8) over dyadic annuli meeting the ball of radius $t^{-1/2}$, keeping the cutoff in the last annulus and using Cauchy–Schwarz. The squared weights sum to $O(t^{-1/2})$. For the first term of (5) the same argument on all scales uses

$$
\sum_{r\ \mathrm{dyadic}} r e^{-tr^2}\lesssim t^{-1/2}.
$$

This proves (7) for both contributions. On $tm\ge M$ the first term of (5) even gives a constant tending to zero as $M\to\infty$ after the factor $t^{-1/4}$ is removed, by the Gaussian tail of the same dyadic sum.

### The forward boundary near equal rates

For the second term of (5) it remains to treat $tm\ge1$. Put

$$
j\le tm<j+1,\qquad k\le t\lambda<k+1,
\qquad k\ge j\ge1,
$$

and let $a_j$ be the norm $s$ of $A_t$ on this input shell. Thus $\sum a_j^2\le M_s(t)^2$. Use norm zero on each root child, taking the designated leaf in norm zero on its shell and one leaf of the opposite child in norm zero. Bound their convolution pointwise by Cauchy–Schwarz. Before the final root multiplier this costs at most

$$
C^n(t/j)^{s/2}a_j\,\|h\|_2 b^{n-2}.
$$

On the output shell the $L^2$ norm of $|\xi|^{-1}$ is bounded by $Ct^{-1/4}k^{-1/4}$ by radial integration. Restoring the derivative and (5), the contribution in norm $s$ to shell $k$ is bounded by

$$
C^n t^{-1/4}\|h\|_2 b^{n-2}
\, k^{-1/4}
\sum_{j=1}^k e^{-(k-j)/2}
\left(\frac{k+1}{j}\right)^{s/2}a_j .
$$

Since $(k+1)/j\le k-j+2$, this has the required square sum by discrete Young's inequality. On $tm\ge M$ with integer $M\ge1$ we gain $M^{-1/4}$ from the output factor. Combining all parts and summing over the designated leaf proves (7).

### Vanishing of the normalized error for each fixed tree

The preceding tail bounds allow restriction to $tm\le M$ for fixed large $M$. On this range we can use (8) alone, with constant depending on $M$. By (4) we may further restrict to $t\lambda\le L$ with arbitrarily small loss for fixed $n,M$ and sufficiently large $L$. Indeed on the complement, after assigning $e^{-tm}$ to the leaf, the remaining factor is at most $e^{M-L/(2n)}$.

Let $B$ denote the time-independent positive convolution envelope of the root child opposite the designated leaf. It has finite norms zero and $1/2$ by (6). If the designated leaf is itself a root child, then the sibling frequency must have magnitude at most $(\sqrt M+\sqrt L)/\sqrt t$. Apply (8) with $\|B\|_0$ restricted to this shrinking ball. It tends to zero.

Otherwise the child containing the designated leaf already has the gain (8) after summing its dyadic annuli, in norm $s$. For sibling frequencies smaller than $\rho$ use (2) with $\|\mathbf1_{|\xi|<\rho}B\|_{1/2}$, arbitrarily small as $\rho\downarrow0$. For sibling frequencies at least $\rho$, once $t$ is large the designated child has frequency at least $\rho/2$ because the output has magnitude at most $\sqrt{L/t}$. Its norm zero on this range is bounded by $(2/\rho)^s$ times its norm $s$ for $s=0,1$. Cauchy–Schwarz bounds the convolution pointwise, and the final multiplier in norm $s$ costs an additional

$$
\left\|\mathbf1_{|\xi|\le\sqrt{L/t}}|\xi|^{s-1}\right\|_2
=O_{L,s}(t^{-1/4-s/2}).
$$

First choosing $M,L$, then $\rho$, and finally taking $t$ large proves the fixed-tree assertion. Summability in (7) now gives

$$
\|U(h,t)-H_t h\|_{\dot H^s}
=o(t^{-1/4}) M_s(t),\qquad s=0,1 .
\tag{9}
$$

The use of shells of width $1/t$ in **squared** frequency is what permits comparison against $M_s(t)$ at the same time. Replacing it by $M_s(t/2)$ would lose the relative conclusion for rapidly decaying data.

## 4. From small solutions to every Leray–Hopf solution

We include the restart argument to specify the weak-solution scope. The energy inequality gives arbitrarily late admissible restart times with $f=u(T_0)\in H^1$ and $\|\nabla f\|_2$ arbitrarily small. Thus $\|f\|_{\dot H^{1/2}}$ is small by interpolation, even if its $L^2$ norm is large.

To see directly that the restart becomes small in $H^1$, use the ordinary forward mild equation with the Fourier envelope

$$
A(\xi)=\operatorname*{ess\,sup}_{t\ge0} e^{\sqrt t|\xi|}|\widehat w(t,\xi)|.
$$

The forward bilinear term is again bounded by $CK$ on these envelopes. Indeed $\sqrt t\le\sqrt\tau+\sqrt{t-\tau}$ and the triangle inequality distribute the earlier weight to the two inputs. The excess exponential is absorbed by half the heat decay since $e^{z-z^2/2}$ is bounded on $z\ge0$. Integration of the remaining heat factor gives $C/|\xi|$ after the multiplier. The free heat term has envelope bounded by $C|\widehat f|$. By (2) the Picard series converges in all three envelope norms when $\|f\|_{\dot H^{1/2}}$ is small. Use one leaf in norm zero or one and all others in norm $1/2$ as in (6). This gives a global continuous $H^1$ mild solution with $H^1$ norm tending to zero by dominated convergence.

It coincides with the given weak solution by weak–strong uniqueness. In detail the relative energy inequality for the difference $d$ bounds its convection term by

$$
\|w\|_6\|d\|_3\|\nabla d\|_2
\le \tfrac12\|\nabla d\|_2^2+C\|w\|_6^4\|d\|_2^2 .
$$

Here $w$ is the strong restart. The usual cross test is justified first away from the restart by smoothness of $w$ and solenoidal approximation, then by taking the initial endpoint down to the admissible time using strong right continuity there. The displayed bound is integrable on finite intervals by the energy class and bounded $H^1$ norm of $w$. Gronwall gives equality. This is the classical eventual regularity mechanism of [Leray](https://doi.org/10.1007/BF02547354).

Choose a later $T$ with $u(T)$ in the small inverse chart of Section 2. For $h=\mathcal V(u(T))$, the flow at $T+\tau$ is $U(h,\tau)$. If $h=0$ the conclusion follows. Otherwise pick $b_1<b_2$ with positive Fourier mass of $h$ in $|\xi|^2\le b_1$. Define

$$
\widehat g(\xi)=\mathbf1_{|\xi|^2\le b_2} e^{T|\xi|^2}\widehat h(\xi).
$$

In either norm the discarded heat tail is $O(e^{-b_2(t-T)})$ and the retained part is bounded below by a positive constant times $e^{-b_1(t-T)}$. Equation (9) therefore gives (1) in the original clock. The choice of a bounded frequency set avoids applying the backward heat operator to arbitrary data.

## 5. Spectral thresholds and realization

For $h\ne0$ let $\alpha(h)$ be the essential lower endpoint of $|\xi|^2$ under $|\widehat h(\xi)|^2\,d\xi$. Equation (9) implies

$$
\lim_{t\to\infty}-t^{-1}\log\|U(h,t)\|_2
=\lim_{t\to\infty}\frac{\|\nabla U(h,t)\|_2^2}{\|U(h,t)\|_2^2}
=\alpha(h).
\tag{10}
$$

Indeed exponential tilting by $e^{-2t|\xi|^2}$ puts asymptotically all mass within any fixed distance of the lower endpoint, by comparison with the positive mass in the interval of half that width. The tail of the first moment has the same exponential comparison because $h\in H^1$. The logarithmic limit follows from the same upper and lower bounds. This also proves (10) for any solution not eventually zero with $h$ taken at the restart. In particular no such flow decays superexponentially.

More precisely, for every $a\ge0$, in the same small $H^1$ chart,

$$
\sup_{t\ge0}e^{at}\|U(h,t)\|_2<\infty
\quad\Longleftrightarrow\quad
\widehat h=0\ \text{a.e. on }\{|\xi|^2<a\}.
\tag{11}
$$

This follows from (9) and the exact heat criterion, including equality at the threshold. The sets on the left in physical initial coordinates are analytic submanifolds, simultaneously straightened by $\mathcal V$ into nested closed linear subspaces intersected with the chart. For $a>0$ they have infinite codimension. No conjugacy of the two evolution laws is claimed.

### Prescribing a profile

For any prescribed nonzero solenoidal $g\in L^2$, choose $b>\alpha(g)$ so close to the endpoint that $h$ defined by $\widehat h=\mathbf1_{|\xi|^2\le b}\widehat g$ is arbitrarily small in $H^4$. This is possible since spheres have Lebesgue measure zero. Take initial datum $\mathcal W(h)$. The heat difference discarded by the cutoff is exponentially small relative to either retained norm, using positive mass below some $b'<b$ and one unit of smoothing for the discarded derivative. Hence (9) gives (1) for the prescribed $g$.

For the stronger local prescription when $\alpha(g)=0$, fix a global regular $H^4$ datum $f_*$ and a ball containing the region to be kept unchanged. Choose $T$ so late that $\Phi(f)=S_Tf$ sends a neighborhood of $f_*$ into a small $H^4$ inverse chart. Such a time exists by the weighted estimate in Section 4. The forward map is smooth there by short-time contraction and continuation.

Put $P_a=\mathbf1_{|\xi|^2<a}$ as a Fourier projection. On this neighborhood,

$$
\operatorname{Lip}_{H^4}\big(P_a\mathcal V\Phi-P_a\big)\longrightarrow0
\qquad(a\downarrow0).
\tag{12}
$$

To prove it, first note that $P_a(\mathcal W-I)$ has Lipschitz constant $O(a^{1/4})$ on a sufficiently small $H^4$ ball. At the root of every nonlinear tree, use the two child bounds in norm zero. Their convolution is bounded pointwise, and the $L^2$ norm of $|\xi|^{-1}$ on the low ball is $O(a^{1/4})$. The $H^4$ output weight there is bounded for $a<1$. Taking differences by replacing one leaf and summing proves the estimate. Composition with the inverse gives the same bound for $P_a(\mathcal V-I)$. Finally $P_a(\Phi-I)$ has Lipschitz constant $O_T(a+a^{5/4})$. The linear difference costs $Ta$. In the finite-time Duhamel integral use the $L^2$ bounds for both factors and their Lipschitz dependence, and the $L^2$ norm of $|\xi|$ on the low ball. This proves (12).

Take a smooth compact cutoff $\chi$ equal to one on the fixed ball. For a low field $q=P_a q$ set

$$
E q=\operatorname{curl}\left[\chi(x)
\left(\int_0^1 r q(rx)\,dr\right)\times x\right].
$$

The curl without cutoff equals $q$ by solenoidality and integration of $\partial_r(r^2 q(rx))$. Thus $(I-E)q$ vanishes on the ball. Fourier Cauchy–Schwarz bounds the $C^5$ norm of $q$ there and on the support of $\chi$ by $C a^{3/4}\|q\|_{H^4}$, so $\|Eq\|_{H^4}\le C_\chi a^{3/4}\|q\|_{H^4}$.

Solve on the low subspace

$$
P_a\mathcal V\Phi(f_*+(I-E)q)=P_a e^{-T\Delta}g ,
\tag{13}
$$

where the inverse heat multiplier is only applied below the cutoff. The left side minus $q$ has Lipschitz constant tending to zero by (12). The residual at zero tends to zero by strong convergence $P_a\to0$. The correction map $q\mapsto q-P_a\mathcal V\Phi(f_*+(I-E)q)+P_a e^{-T\Delta}g$ is a contraction on a ball of twice its initial residual norm. This produces a perturbation as small as desired, supported outside the prescribed region. From time $T$ the constructed solution has heat profile agreeing with $H_t g$ on the entire low ball in the original clock. Since $\alpha(g)=0$, both discarded parts are exponentially negligible relative to the retained profile. Equation (9) proves the claim.

The same argument preserves finitely many smooth equalities $F(f)=F(f_*)$ whose derivative is onto on variations vanishing on the ball. Indeed add $Dc$ to the perturbation for a fixed right inverse $D$ in these variations and a finite vector $c$. In the joint correction the diagonal derivatives are close to the identity. The upper right block is small by (12) and $\|P_aD\|\to0$. The lower left is small by $\|DF(f_*)P_a\|\to0$ and the estimate on $E$, using finite rank. Shrinking the neighborhood gives the same contraction.

## 6. The exact class of energy and dissipation laws

Write $E(t)=\|u(t)\|_2^2$ and $D(t)=\|\nabla u(t)\|_2^2$. Unless the solution is eventually zero, there is a nonzero nonnegative integrable density $p$ of bounded support on $[0,\infty)$ such that

$$
\begin{aligned}
E(t)&=\big(1+o(t^{-1/4})\big)\int_0^\infty e^{-t\lambda}p(\lambda)\,d\lambda,\\
D(t)&=\tfrac12\big(1+o(t^{-1/4})\big)\int_0^\infty \lambda e^{-t\lambda}p(\lambda)\,d\lambda .
\end{aligned}
\tag{14}
$$

Conversely **every** such density gives the two asymptotics for some global regular solution, even with arbitrarily small $H^4$ initial velocity. If the essential support reaches zero the local prescription in Section 5 is available as well.

For necessity use the pushforward of $|\widehat g(\xi)|^2d\xi$ under $\xi\mapsto2|\xi|^2$. It has a density by polar coordinates, and (1) gives both estimates independently. For sufficiency choose a real even tangential field $b(\theta)$ on the sphere with $\int_{S^2}|b|^2=1$, for example a normalized projection of a fixed vector onto tangent planes. Set

$$
\widehat g(r\theta)=\left(\frac{4p(2r^2)}r\right)^{1/2}b(\theta)
\qquad(r>0).
$$

This has the required pushforward, is solenoidal and has the symmetry of real data. Apply Section 5.

For example the energy can be asymptotic to the Laplace transform of a density supported on a sequence of disjoint arbitrarily narrow intervals accumulating at zero, with arbitrarily large ratios between consecutive frequency scales. There is no doubling condition on that measure. On the other hand a pure exponential $Ce^{-bt}$ with $C>0$ cannot be an energy equivalent on the whole space. The logarithmic rate would place the bottom at $b$, and multiplying the first line of (14) by $e^{bt}$ then gives a limit of zero by absence of an atom.

### Intrinsic formulation by complete monotonicity

A smooth function $F:(0,\infty)\to\mathbb R$ is completely monotone if $(-1)^jF^{(j)}\ge0$ for every $j\ge0$.

**Energy classification.** A nonzero completely monotone $F$ occurs with

$$
E(t)=F(t)(1+o(t^{-1/4})),\qquad
D(t)=-\tfrac12 F'(t)(1+o(t^{-1/4}))
$$

if and only if $F$ is **not asymptotic to $C e^{-bt}$** for any $C>0$ and $b\ge0$. Moreover every solution not eventually zero admits such an $F$. This classification refers to the entire late-time tail, with no passage to subsequences.

The last assertion and necessity follow from (14) and the endpoint argument above. For sufficiency, by Bernstein's theorem (Schilling, Song and Vondraček, *Bernstein Functions*, 2nd ed., Theorem 1.4) write

$$
F(t)=\int_{[0,\infty)}e^{-t\lambda}\,d\mu(\lambda)
$$

with $\mu$ positive, and let $b$ be the bottom of its support. The excluded case is exactly $\mu(\{b\})>0$ by the same endpoint argument applied after exponential tilting by one time unit to give a finite measure. We may truncate at any $B>b$ at exponentially small relative cost for both $F$ and $-F'$. Indeed both representing measures have positive mass below $(b+B)/2$ and finite tails after tilting by one time unit.

The truncated measure may be singular, with atoms accumulating arbitrarily fast at $b$. For each $b<\lambda\le B$ set

$$
m(\lambda)=\int_{[b,(b+\lambda)/2]}\min(1,s)\,d\mu(s)>0,\qquad
\delta(\lambda)=\min\{1,(\lambda-b)^4m(\lambda)\}.
$$

Replace the point at $\lambda$ by the uniform probability on $[\lambda,\lambda+\delta(\lambda)]$ and integrate these probabilities against the truncated measure. This yields a nonzero density supported in $[b,B+1]$ by Tonelli. For either kernel $s^j e^{-ts}$, $j=0,1$, the absolute change per point is at most $C_B(1+t)\delta(\lambda)e^{-t\lambda}$ by differentiation in $s$. The full integral of the original kernel is at least $m(\lambda)e^{-t(b+\lambda)/2}$. The relative cost per point is thus at most

$$
C_B(1+t)(\lambda-b)^4 e^{-t(\lambda-b)/2}=O_B(t^{-3}),
$$

uniformly in $\lambda$. Integration over the finite truncated measure gives the same relative order. Formula (14) now supplies the desired global regular solution. In particular this permits $F$ given by singular spectral measures and by infinite discrete sums of exponentials with no lowest rate. If $b=0$, the local prescription applies. For example, $F(t)=\exp(-a\sqrt t)$ with any $a>0$ is realized with $D(t)\sim aF(t)/(4\sqrt t)$ even under that prescription. Indeed it is completely monotone, as is seen inductively since $-d/dt$ sends each $t^{-q}F(t)$, $q\ge0$, to a nonnegative linear combination of terms of the same kind.

## 7. Optimality of the power

We construct a **single** solution for which no heat trajectory can have relative velocity error $O(t^{-1/4-\varepsilon})$ for any $\varepsilon>0$.

Choose a real solenoidal Schwartz field $v$ with smooth Fourier support in $1<|\xi|<2$ such that $\mathcal D(v\otimes v)\ne0$. For an explicit choice, take a real Schwartz $\psi$ with nonzero smooth Fourier transform supported in this annulus and set $v=(\partial_2\psi,-\partial_1\psi,0)$. The matrix $A=\int v\otimes v$ is nonzero with third diagonal entry zero, hence nonscalar. At small frequencies in any direction $\theta$ with $A\theta$ not parallel to $\theta$, the projected divergence has nonzero leading term proportional to $|\xi|\mathbb P(\theta)A\theta$.

Set $R_j=e^{j^2}$ and $b_j=c e^{-j^{3/2}}$ with $c>0$ sufficiently small. Let

$$
h(x)=\sum_{j\ge1}b_j R_j^{-3/2}v(x/R_j),\qquad u(t)=U(h,t).
$$

The series converges in $H^4$ and the datum $\mathcal W(h)$ may be taken arbitrarily small. On each compact interval of positive times,

$$
w_j(t,x)=b_j^{-1} R_j^{3/2}u(R_j^2t,R_jx)
\longrightarrow H_t v
\quad\text{in }C_tL^2_x .
\tag{15}
$$

Indeed for the heat profile the $j$th term gives precisely $H_tv$. The earlier terms cost at most $C b_j^{-1}e^{-l(R_j/R_{j-1})^2}\sum_{i<j}b_i$ on $t\ge l>0$. The later terms cost at most $C b_j^{-1}(\sum_{i>j}b_i^2)^{1/2}$ by disjoint Fourier supports. Since $b_{j+1}/b_j\to0$, the ratio tends to zero, the earlier bound vanishes, and $R_j^{-\delta}/b_j\to0$ for every $\delta>0$. Equation (9) gives (15).

The equation for $w_j$ has nonlinear coefficient $\epsilon_j=b_j R_j^{-1/2}$. Suppose a free heat trajectory approximated $u$ with the stated improved rate. After the same rescaling the heat trajectories $z_j$ would satisfy

$$
\|w_j-z_j\|_{C_tL^2_x}=O(R_j^{-1/2-2\varepsilon})=o(\epsilon_j)
$$

on each of these intervals by (15). Thus $(\partial_t-\Delta)(w_j-z_j)/\epsilon_j$ tends to zero distributionally. But on solenoidal compactly supported smooth tests it tends by (15) to $\mathcal D(H_t v\otimes H_t v)$, since the quadratic tensors converge in local time uniformly in spatial $L^1$. This distribution acts nontrivially on such tests for sufficiently small positive times. Indeed at zero its curl is nonzero by the Fourier argument, and one may test against the curl of a compact field and use continuity. The contradiction proves optimality.

The same example proves sharpness with the gradient norm alone. In (15) one also has convergence in $\dot H^1$ on each window. For $i<j$ the rescaled gradient introduces a factor $O(R_j/R_i)$ absorbed by half the exponential decay. For $i>j$ its factor is bounded by a constant. Apply (9) with $s=1$ to pass from the heat profile to the solution. An improved relative gradient bound would therefore give $\|\nabla(w_j-z_j)\|_{C_tL^2_x}=o(\epsilon_j)$. Testing with curls as above, place one derivative on the difference. This again gives zero in the limit and the same contradiction.

In fact **no prescribed vanishing factor works universally** in place of the little-oh in (1). Given $\rho(t)>0$ tending to zero, choose the $R_j$ recursively still larger, with $R_j/R_{j-1}\ge e^{2j-1}$ and $\rho(t)\le b_j^2$ whenever $t\ge R_j^2/j$. All convergence estimates above remain valid. A relative error $O(t^{-1/4}\rho(t))$ in either norm would now give a scaled error $O(R_j^{-1/2}b_j^2)=o(\epsilon_j)$ on every compact positive time interval. This proves the stronger assertion.
