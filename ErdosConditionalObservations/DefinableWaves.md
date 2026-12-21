# Nonlinear periodic deletions from definable families

A phase test can have arbitrarily many periods, and even infinitely many oscillations near a pole. We prove a simultaneous embedding theorem that charges only the forbidden fraction of the phase circle and the actual length deleted on the line. It allows unbounded variation of the local oscillation rate, including transitions between bounded and diverging rates inside a single test.

## 1. The theorem

Fix an o-minimal expansion of the real field. Fix a definable family of real one-variable functions $f_\theta$, each continuous on its open domain $U_\theta$, also varying definably. We allow **arbitrary primitives** $\Phi$ of members of the family, meaning $\Phi'=f_\theta$ on $U_\theta$ with a separate additive constant on each component. A test with open arc $J\subset\mathbb T=\mathbb R/\mathbb Z$ deletes
$$
 H=\{y\in(0,1)\cap U_\theta:\Phi(y)\bmod1\in J\}.
$$
Neither the primitive nor the periodic deletion needs to be definable. The family of derivatives may be enlarged by affine substitutions in the argument, multiplication by constants and finite unions of families, all still definable. Use $\chi(p)=p\log(e/p)$ on $0<p\le1$, $\chi(0)=0$.

**Theorem.** Given any sequence of distinct positive numbers tending to zero, there is a subsequence $(a_i)$ with the following property. For **every** countable family of the stated tests satisfying
$$
 E=[0,1]\setminus\bigcup_j H_j,\qquad
 |E|>0,\qquad
 \sum_j \left(\chi(|J_j|)+\chi(|H_j|)\right)<\infty ,
 \tag{1}
$$
and every $\eta>0$, the set of parameters
$$
 \{(x,t):0<t<\eta,\ x\in E,\ x+t a_i\in E\text{ for all }i\}
$$
has Hausdorff dimension two. One may require infinite Hausdorff $g$-measure for any gauge with $g(r)/r^2\to\infty$ fixed before the selection.

Examples include all rational derivatives of any fixed bounded degree, with unbounded coefficients, logarithmic phases $u\log|y-c|$ about arbitrary centers, and real exponentials with varying exponents. For the exponential examples take the real exponential field, an o-minimal structure by Wilkie’s theorem, as discussed in [Wilkie’s Bourbaki survey](https://eprints.maths.manchester.ac.uk/1745/). For rational derivatives the real field alone suffices. For logarithmic phases with $|u|\ge\max(|c|,|1-c|)$, finiteness of $\sum_j\chi(|J_j|)$ suffices. Indeed the phase derivative has magnitude at least one and is monotone on each side. After substituting the phase variable, the inverse derivative weights summed over integer shifts of each residue are bounded by their integral plus their supremum on each side. Each quantity is at most one. Thus $|H_j|\le4|J_j|$.

The theorem extends [the result for affine periodic tests](PeriodicHosts.md), using its weighted torus estimate and slope selection lemma. For background on o-minimality and its finiteness implications see [the Encyclopedia of Mathematics](https://encyclopediaofmath.org/wiki/O-minimal), [uniform finiteness](https://wp.math.berkeley.edu/model-theory/2024/10/30/uniform-finiteness/) and [monotonicity](https://wp.math.berkeley.edu/model-theory/2024/10/14/monotonicity-theorem/). For a different use in torus equidistribution see [Bersudsky](https://arxiv.org/abs/2003.04112).

We use only that each fixed definable family on the line has a uniform finite bound for the number of intervals and isolated points in a member, and that definable one-variable functions in a fixed family have uniformly bounded partitions into monotonicity intervals and points. These follow from o-minimal cell decomposition. In particular both facts apply to fixed finite linear combinations of the derivatives after affine substitutions. Increasing the number of summands may increase the bounds without restriction.

## 2. A local selection principle

Work on the parameter rectangle $D=[1/4,1/2]\times[1,2]$ with observations $y=x+a t$, $0\le a<1/8$. Enlarge the fixed derivative family by all affine substitutions and scalar multiples as above, including constant derivatives. Fix also a family $\mathcal B$ of measurable subsets of the circle, compact in symmetric difference modulo null sets. Include all arcs, the empty set and all translates, preserving compactness. We use two types of tests.

* In a phase test one may further restrict its active set to $|f_\theta|>M$ with any fixed cutoff $M\ge0$, or use its entire domain.
* In an affine test forbid $\lambda y\bmod1\in B$ for $B\in\mathcal B$ and $|\lambda|\ge1$.

The charge of a test is $\chi(p)+\chi(\delta)$, where $p$ is the forbidden circle length and $\delta$ the actual forbidden length in $(0,1)$, including the active restriction. A group at one slope may have countably many tests of total charge at most $q=1/100$. In every case the area removed in $D$ is at most $\delta$ by integration in $x$.

**Selection claim.** Take provisional distinct slopes $b_i\in(0,1/8)$ tending to zero, with supplied positive thresholds $M_i\to\infty$. There is a subsequence of pairs such that arbitrary groups at the selected slopes, with active derivatives of magnitude at least $M_i$ there, and one further group at slope zero without a threshold, leave a passing parameter set of dimension two and infinite prescribed gauge measure. For this assertion the physical forbidden sets must be open. Here the threshold for an affine test means $|\lambda|\ge M_i$.

We recall what is needed from Sections 1 and 2 of [Periodic hosts](PeriodicHosts.md). The torus property $\mathcal P(A)$ for a finite list $A$ of slopes holds initially at $A=\{0\}$ and is preserved on adding any real slope except finitely many. Here is its consequence under the charges above. There is a number $\beta_A>0$ that lower bounds the passing probability on each translated torus for the following finite tests.

* Their nonzero integer characters $v_j$ have at most one distinguished group at each $a\in A$ and at most one additional group. Use circle sets in $\mathcal B$, with $\sum_j\chi(p_j)\le q$ in each group.
* On the real span of the characters there are linear functionals $U,W$ with $U(v_j)\ne0$ and $W(v_j)=a U(v_j)$ for every distinguished character of slope $a$.
* Each additional character $v$ has $(v,0)$ outside the span of $(-a v_j,v_j)$ for the distinguished characters.

Indeed the cost $h$ in that result is bounded by $\chi$ for these widths, and the total cost is bounded by $(|A|+1)q$. For the single additional group use $(v,0)$ as the representative vector in the required plane. In particular the bound does not depend on how many characters the finite tests use. This uniformity will permit countably many positions in a group.

## 3. Preparing the induction

Use the continuous auxiliary gauge $g_*$ of Section 3 of [Periodic hosts](PeriodicHosts.md), satisfying
$$
 g_*(r)/r^2\to\infty,\qquad
 g_*(r)/g(r)\to0,\qquad
 g_*(r)=O_s(r^s)\quad(0<s<2).
$$
For probabilities on $D$ put
$$
 \mathcal J(\nu)=\sup_{z,\ 0<r\le1}\nu(\overline B(z,r))/g_*(r).
$$
This is continuous under weak convergence with a common density bound. The contribution of small radii is uniformly small. On the remaining compact range convergence of ball masses is uniform by subsequences of centers and radii, since all limiting boundaries are null.

At a finite list $A$ of selected slopes, including zero, maintain $\mathcal P(A)$ and the following statement. Every permitted collection of groups, now allowing measurable forbidden sets, admits a passing probability density with $\mathcal J<C_{|A|}$ and density bounded by a fixed number $D_A$. Here “passing” means almost everywhere for the probability. The constants $C_m$ increase strictly to a finite limit. Choose the first one large enough. At the base the total area removed is at most $q$, so normalized area on the complement has a common density bound and a uniform bound on $\mathcal J$.

Suppose this holds for $A$. We show that it extends to all sufficiently late candidates with new density bound $2D_A/\beta_A$, so one may also keep $\mathcal P$ by avoiding finitely many choices. Suppose to the contrary that we have failing assignments along a sequence of candidates indexed by $l$. Within each group order the tests by decreasing $\max(p,\delta)$, padding by empty tests. Since $u/\chi(u)\to0$, the tails in both circle length and physical length tend uniformly to zero. In particular the areas removed by all tails tend uniformly to zero.

The old tests have passing densities $f_l$ from the induction hypothesis. Pass to a subsequence on which $f_l\to f$ weak-* in $L^\infty(D)$. Then $f$ is a probability density with $f\le D_A$ and $\mathcal J\le C_{|A|}$. We do not assume convergence in measure of the old tests. A test may have bounded rate on part of the rectangle and unbounded rate on another part.

## 4. Separating bounded and diverging derivatives

We will use this elementary compactness fact. On a bounded rectangle, a sequence of sets whose horizontal and vertical sections consist of at most $C$ intervals and points has an $L^1$ convergent subsequence. A translation by $(u,v)$ changes each indicator extended by zero in $L^1$ by at most $C'(|u|+|v|)$, by slicing in both coordinates. Thus replacing the indicators by averages on squares of side $r$ costs at most $O(r)$ in $L^1$, by averaging these translation estimates. Finite-dimensional compactness and diagonal extraction suffice.

At each test position pass to a subsequence fixing its type and with forbidden circle sets converging in measure. For arc tests take the centers and lengths convergent too. For affine tests also arrange convergence to a finite frequency or divergence in magnitude. Write $\Psi_{j,l}(x,t)$ for the phase of position $j$ at example $l$. In a phase test put both the phase and the gradient equal to zero on the inactive region, retaining the separate active indicator. The two entries of the gradient on the active region are
$$
                 f_{\theta_{j,l}}(x+a_{j,l}t)\,(1,a_{j,l}).
$$
For affine tests use the whole domain with constant derivative $\lambda_{j,l}$. These gradient formulas are valid off the finitely many boundaries of the active sets for each test.

For each finite integer combination of these gradients, each coordinate and each integer $m\ge1$, the subset where the coordinate has absolute value at most $m$ is cut by a definable condition. More precisely, it is a subset of $D$ in a fixed definable family, with all slopes and derivative parameters allowed to vary. The compactness fact applies by uniform finiteness. Thus after a countable diagonal extraction all these memberships stabilize eventually at almost every point of $D$, as do the individual active indicators. At such a point each coordinate in each combination is bounded along the sequence or diverges in absolute value.

For an individual position call the point **fast** for that position if the first coordinate of its gradient diverges in magnitude. For a fixed position, off its fast region the failure indicators can be made to converge in measure by further extraction. Indeed restrict first to the current condition that the derivative has magnitude at most $m$. For a phase test this splits the observation domain into boundedly many pieces of bounded derivative and constant derivative sign, by uniform finiteness. The arc preimage on each has at most $O(1+m)$ interval components. Pullbacks to the rectangle have the required sectional bounds. For an affine test with bounded frequencies, convergence in measure follows directly from convergence of frequencies and circle sets, using continuous approximation and the uniform preimage length bound $(1+2/|\lambda|)|B|$ for sets $B$ in the circle.

Use these extractions for all $m$ and positions. The bounded regions where the derivative is eventually at most $m$ exhaust the complement of the fast region up to null sets. This proves convergence there. At a position of the new group, outside its fast region the test is eventually inactive a.e., since the supplied thresholds tend to infinity.

Write $F_l$ for the indicator of passing every test **outside its own fast region**, and $G_l$ for passing every test **inside its own fast region**. Each places no condition on the unmentioned region for that test. Their product is the full passing indicator. By convergence for each fixed position and the uniform tails, $F_l$ converges in measure to some $F$. Since $f_l$ passes the old tests, and nonfast failures of new tests have vanishing area, $\int_D f_l(1-F_l)\to0$. Hence
$$
                    f(1-F)=0\quad\text{almost everywhere}. \tag{2}
$$

## 5. The torus can depend on the parameter point

After extraction let $G_l\to w$ weak-* in $L^\infty(D)$. We prove
$$
                    w\ge\beta_A\quad\text{almost everywhere}. \tag{3}
$$
For a fixed finite truncation of the tests, partition $D$ measurably by the subset of positions fast at the point. Use just these positions in each part. Subdivide the part further by their lattice $\Lambda$ of integer combinations having both gradient entries bounded at the point. There are countably many possibilities since each subgroup of a finite-rank integer lattice is finitely generated. Each $\Lambda$ is saturated, so its annihilator $H$ in the phase torus is a connected torus. The individual restricted characters $v_i$ are nonzero since the retained positions are fast. The empty list requires no proof.

**Oscillation on each part.** For any $c\notin\Lambda$,
$$
        \exp\left(2\pi i\sum_i c_i\Psi_{i,l}(x,t)\right)
        \longrightarrow0
        \quad\text{weak-* on the part}. \tag{4}
$$
Indeed divide the part according to which derivative diverges in magnitude, choosing the first when both do. On the chosen piece take any $L^1$ test weight, extended by zero to $D$. For fixed $M>0$ the integral where the relevant derivative has magnitude at most $M$ tends to zero in absolute value by dominated convergence. Restrict the integrand on the whole rectangle to the condition that the derivative has magnitude greater than $M$. Approximate the extended weight by rectangular step functions in $L^1$. On a rectangle, slice in the relevant direction. Uniform finiteness and monotonicity for the derivative, and uniform finiteness of all active pieces of the fixed truncation, split each slice into boundedly many intervals on which the phase is differentiable and the derivative is monotone with absolute value above $M$. The number is independent of $l$ and $M$. The exponential integral on each is $O(1/M)$ by the first derivative estimate, which follows by substituting the phase as variable and using the variation bound of the inverse derivative. Endpoints can be approached from within. A boundary parallel to the slicing direction affects only a null set of slice parameters. This gives (4) by letting $M$ grow for each fixed approximating step function. No regularity of the part itself was needed.

**Admissibility.** In a part of positive area take one typical point. Let $B$ have as rows an integer basis of $\Lambda$. The two columns of gradient values at this point satisfy the relations in $B$ up to bounded errors. Project each onto $\ker B$, changing all entries by bounded amounts. This gives two functionals on the real character space $\mathbb R^m/\operatorname{span}_{\mathbb R}\Lambda$, where $m$ is the number of retained positions. Project this pair of functionals further to the fixed equations $W(v_i)=aU(v_i)$ for the old positions.

Again the changes are bounded, because the old slope equations hold exactly for the original columns. Both projections use only the bounded inverse of a fixed linear map on the orthogonal complement of its kernel. Every evaluation of the first functional still diverges in magnitude. Taking a sufficiently late pair therefore meets the requirements for the old positions. Every new representative $v$ has $(v,0)$ outside the span of the old $(-a v_i,v_i)$ by evaluation with the same pair. Thus the limiting circle tests pass on every coset of $H$ with probability at least $\beta_A$, since their widths retain the charge bounds by continuity.

**Putting the estimates together.** For continuous functions on the phase torus, replacing each by its average over translates by $H$ changes the pullbacks by a weak-* null sequence on the part by (4), first for characters then by uniform approximation. The same lower bound for passing transfers to the limiting indicators. For clarity, the phase of each fast coordinate converges in distribution on the part to uniform measure after normalizing its area. This is (4) for multiples of that coordinate character. For forbidden arcs, approximate the limiting indicators by continuous functions except on small fixed neighborhoods of their endpoints. Their pullback errors tend to zero as those neighborhoods shrink, using uniformity in the limit. We take the arc centers and lengths convergent at extraction, so the same is true with varying arcs. For affine tests with arbitrary sets in $\mathcal B$, continuous approximation works in $L^1$ by the direct preimage bound, also for the varying sets by convergence in measure. On cosets all these approximations have small errors uniformly since each coordinate is Haar uniform there. Active indicators on the fast region tend to one almost everywhere. Hence the truncated fast passing probabilities, tested against any bounded nonnegative weight on this part, have lower limit at least $\beta_A$ times the integral of that weight.

Sum over the countable partition using Fatou's lemma. The discarded tails have uniformly vanishing area, so taking increasing truncations proves (3) by weak-* convergence. Now
$$
                   f F_lG_l/w\ \longrightarrow\ f
                     \quad\text{weak-*}.
$$
Indeed $F_l\to F$ in measure with uniformly bounded values, $1/w$ is bounded, and (2) holds. Normalizing to unit mass, these give passing densities bounded by $2D_A/\beta_A$ eventually. By continuity of $\mathcal J$ they have $\mathcal J<C_{|A|+1}$ eventually, a contradiction. This proves the inductive step.

Choose the subsequence successively. For any assignment of open forbidden sets after selection, take passing probabilities for the finite slope prefixes. A weak limit along a subsequence is supported on simultaneous passage since each prefix imposes a closed condition. Every open ball has limiting mass at most $(\sup_m C_m)g_*(r)$ by weak convergence, and the same bound for closed balls follows by continuity of $g_*$. Summing this over small ball covers gives dimension two and infinite $g$-measure by the gauge properties. This proves the selection claim.

## 6. One host for all rows

Suppose first the sum in (1) is at most $\kappa=q/4$. We construct a fixed compact family $\mathcal B$ and a list of provisional slopes $0<b_i\le2^{-i^4}$ drawn from the given sequence, with thresholds $M_i=i$. We start at a sufficiently large index. All observations below lie in $(0,1)$.

At slope zero use all the original tests. At slope $b_i$ apply the tests on $|f_{\theta_j}|>i$. Their charges have not increased. It remains to handle the pieces
$$
      L_{j,i}=H_j\cap\{|f_{\theta_j}|\le i\},
      \qquad \delta_j=|H_j|.
$$
Omit empty $H_j$ so that $\delta_j>0$. As in Section 4, each $L_{j,i}$ consists of at most $C(1+i)$ intervals and points.

If $\delta_j\ge\sqrt{b_i}$, exclude at slope zero the open $3b_i$-neighborhoods of the endpoints of these pieces, including isolated points. Use one arc of frequency one per endpoint. If $x+b_i t$ is in such a piece then either $x$ is already in $H_j$ or $x$ is in one of these neighborhoods since $|b_i t|\le2b_i$. Include these exclusions for all provisional $i$. There are at most $\kappa/\sqrt{b_i}$ applicable $j$ per $i$. Thus the extra base cost is at most
$$
          C'\kappa\sum_i (1+i)b_i^{-1/2}\chi(6b_i).
$$
This can be made less than $q/4$ uniformly by taking the initial index large.

For $\delta_j<\sqrt{b_i}$ slightly enlarge the pieces into open intervals in $(0,1)$ with total extra length at most $\delta_j$ for this $j$. Let $U_i$ be the union over these $j$ of the enlarged pieces. Put $B_i=\{iy\bmod1:y\in U_i\}$, an open circle set. Then
$$
         |B_i|\le i|U_i|\le\frac{2i\kappa}{\log(e/\sqrt{b_i})}\to0
$$
uniformly, since $\chi(\delta_j)\ge\delta_j\log(e/\sqrt{b_i})$ here. One affine test with frequency $i$ and forbidden set $B_i$ covers all these residual failures. Its physical forbidden length is $|B_i|$ as $i$ is integral, so its charge is less than $q/4$ for large $i$.

For each fixed $i$ all possible $U_i$ form a precompact family in measure. Dropping those $j$ with $\delta_j<s$ costs at most $2\kappa/\log(e/s)$ in length, and the remaining list has bounded size with boundedly many components per entry. The circle image map above increases symmetric differences by at most a factor $i$. Thus all the $B_i$ are precompact at each fixed $i$, and jointly by their uniformly vanishing lengths. Take the closure including all arcs and translates to obtain a compact $\mathcal B$ independent of the deletion assignment.

All charges stay below $q$ in each group and the imposed forbidden conditions are open. Section 2 now supplies the desired subsequence and conclusion on $D$ at small total charge.

## 7. Localization

For $0<L<1$ and $z\in E\cap[0,1-L]$, pull the holes back under $y\mapsto z+Ly$ to $(0,1)$. The derivatives stay in the enlarged family. Put
$$
 \delta_{j,z,L}=|H_j\cap(z,z+L)|/L .
$$
By Fubini over the available $z$ this has integral at most $|H_j|$. Extending by zero to all other $z\in[0,1]$ and applying concavity yields
$$
             \int\chi(\delta_{j,z,L})\,dz\le \chi(|H_j|).
$$
For each fixed $j$ that integral tends to zero by differentiation at almost every retained base. The sum therefore tends to zero.

Use the original arc $J_j$ unless the physical pullback is empty, in which case omit the test. For each fixed $j$, the boundary of $H_j$ is countable. Indeed the domain splits into finitely many intervals and points on which the phase is constant or strictly monotone. On a strictly monotone piece each lift of an arc endpoint has at most one preimage. Constant pieces contribute no interior boundary. Almost every retained $z$ thus eventually has an empty physical pullback. By dominated convergence using $\sum_j\chi(|J_j|)<\infty$, the integral of the sum of retained arc charges also tends to zero. The available base set has length tending to $|E|>0$. We may choose $z$ for every sufficiently small $L$ giving the required small budget.

The parameter map $(x,t)\mapsto (z+Lx,Lt)$ is a similarity of ratio $L$, and $2L<\eta$ gives the desired scale range. For the gauge assertion, before applying Section 6 use in place of $g$ a smaller gauge $g_0$ with $g_0(r)/r^2\to\infty$ and $g_0(r)\le g(r/n)$ eventually for every positive integer $n$. As in the localization of [Periodic hosts](PeriodicHosts.md), take $r_k\downarrow0$ with $r_{k+1}<r_k/2$ so that $g(r/k)\ge k r^2$ whenever $r\le r_k$. Interpolate the values $(k-1)r_k^2$ linearly in $r^2$ for $k\ge2$, with value zero at zero, extending increasingly at larger radii. Between $r_{k+1}$ and $r_k$ the ratio to $r^2$ is between $k-1$ and $k$, giving both desired bounds. For the chosen $L$, take $1/n\le L$ and pull back fine covers. Infinite $g_0$-measure implies infinite $g$-measure of the image. This completes the proof. $\square$
