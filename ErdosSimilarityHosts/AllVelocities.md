# Every lacunary family at every typical base, with arbitrary coefficients

Write $\|z\|$ for distance to the nearest integer. Call a bounded list of positive speeds $(w_i)$ admissible if
$$
 \sup_{\rho>0}\#\{i: \rho\le w_i<2\rho\}<\infty .
$$
Finite lists are allowed. This includes every positive sequence whose successive ratios tend to zero, and finite unions of Hadamard lacunary sequences. Bounded changes of individual speeds by factors bounded away from zero preserve admissibility.

**Theorem.** Given $\epsilon>0$, a Hausdorff gauge $g$ with $g(r)/r\to\infty$ at zero and a countable family of arbitrary null sequences of nonzero real numbers, one can choose a compact $E\subset[0,1]$ of measure greater than $1-\epsilon$ and a full-measure subset $E_*\subset E$ with the following properties.

* For each prescribed sequence, the exceptional scale and translation sets satisfy assertions 1 and 2 of [the cross-section theorem](../ErdosSimilarityFibres/CrossSections.md). In particular almost every scale admits no translation, and every nonzero scale admits only a null set of translations.
* For any finite number of bases in $E_*$, with repetitions allowed, and for **every** bounded list of nonzero real displacements $(v_i)$ with admissible absolute values, assign each displacement an arbitrary one of those bases $x(i)$. For every $\eta>0$,
$$
 \mathcal H^g\{t\in(0,\eta): x(i)+t v_i\in E\ \text{for every }i\}=\infty.
$$
This set has Hausdorff dimension one. Neither the displacements nor the assignments need be prescribed in advance.

The second assertion also holds on $0<t<\min(1,\eta)$ with $t v_i$ replaced by $f_i(t)$, where $f_i(0)=0$ and the real functions on $[0,1]$ satisfy
$$
 w_i\le |f_i'(t)|\le 2w_i,\qquad
 |f_i'(t)-f_i'(s)|\le C|t-s|^\alpha
$$
for one admissible list, one finite $C$ and one $\alpha>0$. Any finite collection of such lists can be combined. For example the linear version simultaneously treats arbitrary independent choices $v_i=c_i u_i$ with $0<\inf|c_i|\le\sup |c_i|<\infty$ on each of finitely many lacunary sequences.

This is an existence result for a host with many copies. In particular the conclusions about null projections, even together, do not force small families of copy parameters at typical bases. We use the sparse open sets and the two deletions of [CrossSections](../ErdosSimilarityFibres/CrossSections.md), changing the scale retention argument. The finite estimate below uses the delayed dependence idea of lacunary Diophantine approximation, compare [Peres and Schlag](https://arxiv.org/abs/0706.0223).

## 1. A finite estimate with arbitrary phases

Fix $h\ge2$ and at most $h$ speeds per dyadic factor of two. Choose $L=2^d$ so large that, writing $M=hd$,
$$
 6M(3p+2/L)<1/4
$$
for all sufficiently small $p>0$. Fix any such $p<1/100$. Let finitely many speeds lie between $a>0$ and $A_0\ge a$. On a dyadic interval $J$ of depth $b$ inside $[1,2]$, consider continuously differentiable phases $\phi_i$ with
$$
 R w_i\le|\phi_i'|\le2R w_i,\qquad R a\ge L 2^b.
$$
Then at least the fraction
$$
 c=2^{-2-\lceil\log_L(A_0/a)\rceil}
$$
of $J$ satisfies $\|\phi_i(u)\|>3p$ for all $i$. The phase origins are arbitrary.

Group by $L^k\le Rw_i<L^{k+1}$, starting at $k_0=\lfloor\log_L(Ra)\rfloor$ and ending at $k_1=\lfloor\log_L(R A_0)\rfloor$. Each group contains at most $M$ speeds. Use cells of length $L^{-k}$ at level $k$. At step $k$ discard the level-$(k+2)$ cells meeting the bad set of any phase in that group. A discarded cell lies in $\|\phi_i\|\le3p+2/L$ for one such phase. On a level-$k$ cell a single such enlarged condition has relative length at most $6(3p+2/L)$.
 Indeed the phase is monotone and traverses an interval of length at most $2Rw_i L^{-k}$, meeting the periodic condition in length at most $2(3p+2/L)(2Rw_i L^{-k}+1)$. Divide by the lower speed and use $Rw_i L^{-k}\ge1$.

Write $P_k$ for the length left in $J$ after processing groups through $k-2$, taking $P_{k_0}=P_{k_0+1}=|J|$. It is a union length of whole level-$k$ cells up to endpoints, since $J$ fits the initial grid. Therefore
$$
 P_{k+2}\ge P_{k+1}-P_k/4 .
$$
Induction gives $P_{k+2}\ge P_{k+1}/2$. The number of groups is at most $2+\lceil\log_L(A_0/a)\rceil$. This proves the bound. There is no loss from passing over empty groups other than that already allowed in $c$.

## 2. Using the estimate inside the cross-section construction

We specify all changes to that proof. At stage $h$ choose $p=p_h$ small enough for Section 1 as well as the summable budgets there. Test only the first $h$ prescribed sequences for the two nullity assertions, without any lacunarity assumption on them. Use precisely the same open gate $V$ and closed enlarged gate of radius $\gamma$, the same periodic deletion inside $V$ with frequency $Q$, and the same independent marks of probability $p$ on a fine grid of mesh $\Delta$ inside the gate in the sense of that construction.

For retaining scales now take *all* families of at most $h$ bases, up to $h$ speeds in any factor of two, maximum speed at most $h$, and derivatives with Hölder bound $h$ and exponent $1/h$. At bases outside the enlarged gate and $0\le t\le1$ all terms with $w_i<\gamma/2$ automatically miss the gate by $|f_i(t)|\le2w_i$. Thus the number of remaining terms is bounded by some finite $N$ determined by $h,\gamma$ alone, and their speeds lie in $[a,A_0]=[\gamma/2,h]$. Decrease $\gamma$ if necessary so $a<h$. These choices and $c$ precede the choice of starting depth $b$.

For $1\le j\le b$ and $u\in J$ of depth $b$ inside $[1,2]$, use the phases
$$
 \phi_i(u)=Q(x(i)+f_i(2^{-j}u)).
$$
Choose the integer $Q$ so large that $Q2^{-b}a\ge L2^b$, in addition to the scale exclusion requirement in the cross-section construction. At least $c|J|$ of the interval avoids the periodic deletion with margin $3p$ by Section 1. This step is deterministic and has no exceptions in the coefficients or bases.

## 3. Uniformity for smooth families

For fixed data the expected length in that good portion of $J$ at which all retained positions are farther than $3\Delta$ from marked cells is at least
$$
 c(1-p)^{9N}|J|.
$$
Each position excludes at most nine possible marked cells on the circle. Changing one mark can change the length by at most $C_0\Delta$, with $C_0$ depending only on the fixed stage and $b$. Indeed each trajectory is monotone, of speed at least $2^{-b}a$ and at most $2h$, so its time in the $3\Delta$ neighborhood of one cell is $O(\Delta)$ including the bounded number of possible wraps. Sum over the $N$ trajectories. The bounded differences estimate in [CrossSections](../ErdosSimilarityFibres/CrossSections.md) gives probability at most $\exp(-c_0/\Delta)$ of losing half the expected lower bound, where $c_0>0$ can depend on all the fixed stage parameters and $b$.

The family of lists of trajectories $x(i)+f_i(2^{-j}u)$ has a sup norm net at resolution $\Delta/10$ of log cardinality
$$
 O_h\big(N\Delta^{-h/(h+1)}\log(1/\Delta)\big)=o(1/\Delta)
$$
for each stage. In fact use a uniform partition of $[1,2]$ with mesh a sufficiently small fixed multiple depending on $h$ of $\Delta^{h/(h+1)}$. Linear interpolation of the endpoint values on a subinterval of length $\lambda$ has error at most $h\lambda^{1+1/h}$, by comparing the derivative to its average. Round endpoint values in the bounded range to multiples of $\Delta/100$. Two functions with the same rounded data then differ by less than $\Delta/10$ in sup norm. Use an actual list for each nonempty class, taking the finite union over lengths up to $N$.

A union bound over these representatives and the finite interval and band choices works as $\Delta\to0$, also imposing the fixed-dilation nullity estimate of the cross-section proof. By taking $Q\Delta$ sufficiently small, points successful for a representative give phases farther than $2p$ from integers and positions farther than $2\Delta$ from marked cells for every list it represents. This transfer uses only the phase and distance margins, without needing the permitted sets of $u$ for two different lists to coincide. Take a final dyadic depth sufficiently large for whole cells meeting the successful points to keep margins $p$ and $\Delta$ respectively. This is uniform by the upper speed bound. The available descendant fraction can be taken to be
$$
 \sigma_h=\tfrac14 c(1-p)^{9N}
$$
as fixed before $b$. If there are no retained terms, every descendant is permitted.

## 4. Assembly

Use the starting and final depths, prior endpoint neighborhoods, exceptional gauges and compact host as in Section 4 of [CrossSections](../ErdosSimilarityFibres/CrossSections.md), with the new $\sigma_h$. Both projection conclusions use only the gates and the nullity tests, which are unchanged. Use the full-measure subset of bases eventually outside the enlarged gates and endpoint neighborhoods. Every finite choice of such bases and every fixed family as in the theorem is covered from some stage onward. The uniform estimates impose no requirement on how the family was selected. Start at any sufficiently late $H$ with $j=b_H$ for every subsequent stage. Earlier deletions and the endpoints of the unit interval are avoided because the whole displacement is bounded by a fixed multiple of $2^{-b_H}$. The descendant fractions give the same cylinder mass bound as there, hence infinite $g$-measure in arbitrarily small positive bands. As there, replacing $g$ by $\min(g(r),r\log(1/r))$ near zero gives the dimension assertion. This proves the theorem. $\square$

One may also keep the original simultaneous conclusions of [CrossSections](../ErdosSimilarityFibres/CrossSections.md) for prescribed and almost every coefficient list on arbitrary null sequences. At each stage use the smaller of the two available fractions before choosing $b$, impose both requirements on $Q$ and intersect the two events of probability tending to one for the fine marks. In this case keep the original exceptional sets of bases as well.


## 5. Growing shell counts and general moduli of continuity

The host can support a larger class than bounded shell counts. There exists a nondecreasing sequence $D_k\to\infty$, depending on the construction, such that the same simultaneous conclusion holds for every bounded speed list satisfying
$$
 \#\{i:2^{-k-1}\le w_i<2^{-k}\}\le C' D_k
 \qquad(k\in\mathbb Z)
$$
with an arbitrary finite constant $C'$. This still requires finite multiplicity away from zero. The rate of growth of $D_k$ is not prescribed.

Indeed in Section 1 use aligned dyadic speed bins for grouping, first splitting the $R w_i$ into $L$-ratio groups as before. A group meets at most $d+2$ ordinary speed bins, so choose $M=h(d+2)$ before $p$. At stage $h$ only speeds at least $a_h=\gamma_h/2$ matter. Choose increasing positive integers $k_h$ tending to infinity with $2^{-k_h}<a_h$. For each integer $k$ take $D_k$ to be the square root of the first $h\ge2$ with $k\le k_h$. Then the relevant aligned shell counts are at most $C'\sqrt h\le h$ for all sufficiently large stages. The bound $N$ can include all occupied aligned bins meeting $[a_h,h]$ with $h$ entries apiece. This choice of envelope after the construction does not change the estimates used to construct the host.

One can also prescribe countably many arbitrary moduli of continuity tending to zero at zero, allowing the derivatives of any one family to share a constant multiple of any one of them. Include the first $h$ moduli with constants at most $h$ at stage $h$. We justify the entropy estimate replacing the Hölder calculation. For a common derivative modulus $\omega$ and fixed derivative bound at this stage, choose $J=J(\Delta)\to\infty$ so slowly that $J\Delta\to0$ and $J\omega(J\Delta)\le1/100$. Such a choice follows by holding each integer $J$ fixed down to a sufficiently small threshold. Use mesh at most $J\Delta$ with $O(1/(J\Delta))$ intervals. The interpolation error is at most $\Delta/100$. After rounding, the first value has $O_h(1/\Delta)$ options and each next one has $O_h(1+J)$ options given the preceding one, by bounded speed. Thus the log cardinality per trajectory is at most
$$
 O_h\left(\log(1/\Delta)+\frac{\log(1+J)}{J\Delta}\right)
 =o(1/\Delta).
$$
The concentration and transfer proof is unchanged. Include the Hölder moduli in the list to retain all earlier conclusions.


## 6. Independently moving the base at every index

In fact there are increasing compact subsets $K_H\subset E_*$ exhausting $E_*$ up to a null set such that all the scale-retention conclusions hold when **each** $x(i)$ is any member of one fixed $K_H$. Infinitely many distinct bases are allowed. The target of every displaced point remains $E$.

Take compact subsets of the Borel sets of good bases for which the endpoint and enlarged-gate conditions hold at every stage from $H$ onward, choosing losses tending to zero, then take finite unions up to the current index. The uniformity over bases in Section 3 already allows independent choices for the finitely many active terms, since each trajectory is discretized separately. Inactive terms at any such stage stay out of the gate by the same bound for every base in $K_H$. All positions simultaneously avoid the earlier deletions on a sufficiently late starting band by the uniform endpoint distances at that starting stage. This proves the assertion.

For instance one can make $|K_H|>1-\epsilon$ for some $H$. For every sequence of points $x_i\in K_H$ and every choice of real numbers $1\le |c_i|\le2$, the positive $t$ arbitrarily near zero with
$$
 x_i+t\,c_i/i!\in E\qquad(i\ge1)
$$
have Hausdorff dimension one and infinite $g$-measure in every positive initial interval. Nevertheless, by including the reciprocal factorial sequence among the prescribed tests, for each fixed nonzero $t$ the possible *common* bases of its unmodified copy form a null set, and for almost every such $t$ there is no common base.


**Countably many sequences.** For any countable list of admissible displacement sequences, one can even specify positive upper bounds $\delta_j$ so every choice $0<|c_j|\le\delta_j$ works simultaneously, with the $j$th sequence multiplied by $c_j$ and the same parameter $t$ for all of them. Allow any bases in one $K_H$ as above. Indeed let $m_j$ bound the shell counts of the $j$th sequence for arbitrary factor-two shells. Take increasing indices $k_j$ so $D_{k_j}\ge\sum_{i\le j}m_i$. Choose $\delta_j$ so the scaled magnitudes are all below $2^{-k_j}$ even at that upper bound. The combined list then satisfies the aligned shell bound in Section 5, as each occupied shell receives only the corresponding initial segment of possible contributions.

## 7. Analytic germs

For every nonconstant real analytic germ $F$ in one variable with $F(0)\in E_*$ and every bounded nonzero sequence $(u_i)$ with admissible absolute values, the positive parameters $t$ arbitrarily close to zero satisfying
$$
 F(tu_i)\in E\qquad\text{for every }i
$$
have Hausdorff dimension one. To see this write $F(z)=F(0)+c z^q+O(z^{q+1})$ with $c\ne0$. For fixed sufficiently small $\lambda>0$ set
$$
 f_i(s)=F(\lambda u_i s^{1/q})-F(0),\qquad 0\le s\le1.
$$
Its derivative, with continuous extension at zero, is $(\lambda u_i)^q H(\lambda u_i s^{1/q})$ where $H(z)=F'(z)/(qz^{q-1})$ extends analytically with $H(0)=c$. Thus the derivative magnitudes are between $w_i$ and $2w_i$ for $w_i=3|c||\lambda u_i|^q/4$ after reducing $\lambda$. These speeds are admissible, and the derivatives have a common Hölder bound with exponent $1/q$ by boundedness of $H'$ on a small compact interval. Apply the theorem and use $t=\lambda s^{1/q}$, which is bi-Lipschitz on each compact interval away from zero. Countable stability of Hausdorff dimension gives the assertion.
