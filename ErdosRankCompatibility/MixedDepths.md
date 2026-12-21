# Different observation depths for different linear forms

A collection of patterns can have large costs at different resolutions. Adding their separate asymptotic upper rates can then lose the entire result. Here the rank and the costs are compared at a vector of depths. The comparison gives existence and exact covering profiles, including simultaneous incidence with several translation sets each of Hausdorff dimension zero.

Use the notation of [Linear configurations](RankConfigurations.md), including the independent uniform interval starts, the deterministic total length less than one, and the maps
$$
           z_i(y)=b_i+v_i\cdot y,\quad y\in\mathbb R^d,\quad
           v_i\ne0,\qquad 1\le i\le k .
$$
For $J\subseteq[k]$ let $r(J)$ be the dimension of the span of its vectors, and put $r=r([k])$. For compact nonempty $K_i\subset[-1,1]$ of upper box dimension zero set
$$
 L_i(n)=(\log2)^{-1}\sum_{\ell_j\ge2^{-n}} |K_i+[0,\ell_j]|,\qquad
 M(n)=\max_i N(K_i,2^{-n}),
$$
where $N$ counts covering intervals of the specified length. Use $L_i(0)=0$. For nonnegative integer depths $\mathbf n=(n_1,\ldots,n_k)$ define
$$
 \begin{aligned}
 S_l(\mathbf n)&=\{i:n_i\ge l\},\\
 R(\mathbf n)&=\sum_{l\ge1} r(S_l(\mathbf n)),\\
 H_K(\mathbf n)&=R(\mathbf n)-\sum_i L_i(n_i),\\
 h_K(D)&=(d-r)D+\inf_{n_i\ge D\ \forall i} H_K(\mathbf n).
 \end{aligned} \tag{1}
$$
Here $K$ denotes the tuple and $D$ is a positive integer. One also has $R(\mathbf n)=\max_B\sum_{i\in B}n_i$ over bases of the list. Indeed any basis contributes at most the rank at each level. Taking vectors in decreasing depth order, retaining each vector that increases the span, attains every bound simultaneously.

## 1. Statement

**Theorem.** Almost surely the following holds simultaneously, with all data allowed to depend on the random host $E$. Let a bounded closed cube $Q\subset\mathbb R^d$ contain a positive-volume set on which all $z_i(y)\in E$. Let $A_i$ be compact nonempty sets of upper box dimension zero in $[-1,1]$. Suppose for the tuple $K^*=(u_iA_i)_i$, with $0<u_i\le1$,
$$
 \min_{\max_i n_i=n}
       \frac{H_{K^*}(\mathbf n)}
        {\log n+\log M^*(n)}\longrightarrow+\infty ,
 \tag{2}
$$
where $M^*$ uses $K^*$. Zero depths are allowed. For all sufficiently small $|t_i|$ let $K_i=t_i A_i$. Then
$$
             Y=\{y\in Q:z_i(y)\in X(K_i)\text{ for all }i\},
 \qquad X(B)=\{x\in[0,1]:x+B\subset E\}
$$
contains a nonempty perfect subset. It supports a probability measure with
$$
             \sup_y\mu(B(y,2^{-D}))\le 2^{-(1-o(1))h_K(D)} .
             \tag{3}
$$
If the compact sets $z_i(y)+K_i$ are pairwise disjoint at every $y\in Y$, then
$$
 \begin{aligned}
 \log_2 N(Y,2^{-D})&=(1+o(1))h_K(D),\\
 \dim_H Y=\underline{\dim}_B Y&=\liminf_D h_K(D)/D,\\
 \dim_P Y=\overline{\dim}_B Y&=\limsup_D h_K(D)/D.
 \end{aligned} \tag{4}
$$
Here one may count radius-$2^{-D}$ balls. Existence and (3) persist for sufficiently small perturbations of the offsets and vectors preserving all sublist ranks, with a common contraction threshold. Formula (4) applies whenever the indicated disjointness holds.

Condition (2) follows from the weighted inequalities of [Linear configurations](RankConfigurations.md). Indeed summing the corresponding rank bounds gives $R(\mathbf n)\ge\sum_i\alpha_i n_i$, and at least one label has the largest depth. Bounded-depth deficits cost at most a constant. The example below satisfies (2) while violating even the full-list inequality for individual asymptotic rates.


## 2. A bound valid without the positivity of $H_K$

Use Sections 2–4 and 6 of [Linear configurations](RankConfigurations.md) for the joint normalization and uniform concentration estimate. We give the modified induction. We may also terminate any probe at any prescribed level, using it at all levels from the start through its termination. In concentration estimates this adds at most $(n+1)^k$ choices at level $n$, so their summability is unchanged. Probes may also be omitted altogether. Include both the lower tests with margins and the upper tests with no initial restrictions and trimmed holes.

Recall that the start is a level $N\ge10$, taken sufficiently large. At every level $l$ the finite grids have mesh $\delta_l=2^{-l}/l^2$ and at most $2^{l/4}$ points each. Write $m_l$ for the largest grid size through that level, including all recorded grids even when a probe has already terminated. Write $w_{i,j}$ for the length of the set of real starts causing failure for label $i$ at hole $j$, before intersection with $[0,1]$, and put
$$
 C_i(a)=\frac1{\log2}\sum_{N\le l\le a}
             \sum_{j\text{ in level }l}w_{i,j}.
$$
Use all the recorded grids in this cost, regardless of termination. Assume $C_i(n)\le n$ at the level under consideration. These costs are the $A_i(n)$ of the preceding note, renamed to avoid confusion with the original patterns.

For $D=0$ or $N\le D\le n$ define
$$
 \begin{aligned}
 P_i(a)&=C_i(a)+24\log_2(a m_a)\quad (N\le a\le n),
                  \qquad P_i(0)=0,\\
 U(n,D)&=2^{-dD+\displaystyle\max_{\mathbf a}
       \left\{\sum_i P_i(a_i)-\sum_{l>D} r(S_l(\mathbf a))\right\}},
 \end{aligned} \tag{5}
$$
with each $a_i$ chosen from $\{0,N,\dots,n\}$. This quantity is nondecreasing in $n$ at fixed $D$. On a sublist use the analogous definition, keeping the original grid counts for the moment.

**Claim.** Assume $C_i(l)\le l$ throughout $N\le l\le n$. On every depth-$D$ dyadic cube in a fixed bounded region, the integral $F$ of the normalized passing density through any partial step of level $n$ is at most
$$
                             C U(n,D).             \tag{6}
$$
For $D=0$ one can also take any fixed bounded rational cube. The change from the start of level $n$ is bounded by $n^{-2}U(n,D)$ for every partial sum there. Uniformity in the geometry is as in Section 4 of the preceding note. Implicit constants can depend on fixed dimensions, region and geometry bounds.

Indeed the concentrations (6)–(7) of that note hold on the enlarged family described above. Allow dyadic thresholds $B$ with integer log between $-(d+2)n$ and $12kn+1$, still only $O_{d,k}(n)$ choices. The mesh refinement in its Section 6 makes all net errors $o(2^{-(d+2)n}n^{-12}m_n^{-6})$. Take the least dyadic power $B\ge U(n,D)$, which is in the allowed range for large $n$ by the grid size bound.

Induct on the number of probes, the empty case being just volume. Slice at $z_i=s$ for a probe still active in the current step. Use the projected vectors of the remaining labels in dimension $d-1$, of ranks $r_i(J)=r(J\cup\{i\})-1$. Denote by $U_i(n,D)$ the expression (5) on this list, with the ambient factor $2^{-(d-1)D}$. The sliced integral after omitting $i$ is at most $C U_i(n,D)$ by induction. To check this, cover the slice by boundedly many depth-$D$ cubes in orthonormal coordinates as in the preceding note. Discard any projected zero vectors, paying at most $C_k2^{C_j(n)}$ per such vector by (4) there. Each such zero vector accounts for a factor $2^{P_j(n)}$ in $U_i$ since it costs no rank. Dropping labels can only decrease grid counts, so restoring $m_a$ in the induction bound is safe. In dimension zero just use the empty-list bound and these same factors.


The key inequality is
$$
                 U(n,D)\ \ge\ 2^{P_i(n)-n} U_i(n,D).
                 \tag{7}
$$
In the maximum in (5) set $a_i=n$ and take the maximizing choices for the projected list. Each level from $D+1$ through $n$ costs exactly one extra rank. The ambient prefactor supplies the remaining $2^{-D}$.

For every possible next start, the integral of the current density on failing parameters for label $i$ is at most
$$
        C m_n2^{-n+C_i(n)} U_i(n,D)
        \le C m_n(nm_n)^{-24} U(n,D).
$$
Indeed the values of $s$ causing failure have length at most $3m_n2^{-n}$, the coarea factor is fixed, and restoring the omitted label costs at most $C_k2^{C_i(n)}$. As in the preceding note this bounds the jump after allowing a constant for the new normalizer, the sum over probes, and centering.

For $D\ge N$, the mass at the beginning of level $D$ is bounded by $C 2^{-dD+\sum_i C_i(D)}\le C U(D,D)$ simply by setting all $a_i=D$. For $D=0$ the initial volume suffices. Monotonicity of $U$ in $n$ and summability of $n^{-2}$ now give the mass condition for the concentration estimate by the first-crossing argument. The jump bound just proved gives its second condition. Thus the partial changes are at most $n^{-2}U(n,D)$, proving (6). The argument proves the claim on the common probability-one event of the uniform estimates, without conditioning on any subsequently selected grids or parameters.

## 3. Existence and the lower estimate

As in Section 5 of the preceding note, round the actual $K_i$ at every level starting at $N$. We have $m_n\le C n^2 M^*(n)$. By taking only one nonzero depth in (2) we get $L_i^*(n)\le n$ eventually with slack tending to infinity. For the lower and upper tests respectively we have
$$
     C_i(a)\le L_i(a)+O(1)\le L_i^*(a)+O(1).
$$
The constants here are uniform over sufficiently large starting levels and all $|t_i|\le u_i$, by the neighborhood comparison and partial summation in the preceding note. Consequently $C_i(a)\le a$ and
$$
         \sum_i P_i(a_i)-R(\mathbf a)\le0
$$
for every choice in (5) as soon as $N$ is large enough. Indeed the errors are $O(\log a+\log M^*(a))$ for $a=\max_i a_i\ge N$, and the all-zero choice has value zero. Thus $U(n,0)=1$ for every $n\ge N$.

Take a rational cube inside $Q$ with positive initial volume on the prescribed simultaneous tests. Use the initial margins and lower tests of the preceding note. For sufficiently large $N$ the initial mass stays above a fixed positive number, even with the allowed small perturbations, and the total $n^{-2}$ tail loss is smaller. For $|t_i|\le\min_i(u_i,2^{-3N})$ a weak limit of the completed measures is supported on $Y$ and has positive mass by exactly the closed-set argument of that note.

For $D\ge N$ the maximizing cutoffs in (5) can all be taken at least $D$ since increasing smaller cutoffs to $D$ costs no rank above $D$. Consequently
$$
 -\log_2 U(n,D)
  =(d-r)D+\min_{D\le a_i\le n}
       \left(R(\mathbf a)-\sum_i P_i(a_i)\right).
$$
As $D\to\infty$ the expression in parentheses is at least $(1-o(1))H_K(\mathbf a)$ uniformly over these choices and $n\ge D$, by (2) and $H_K\ge H_{K^*}$. In particular $h_K(D)\to\infty$. Apply (6) on boundedly many neighboring cubes of depth $D$ covering an open neighborhood of each ball before taking the weak limit. This gives (3) upon normalizing. Its support is perfect since the bound excludes atoms.

## 4. Upper estimate via different stopping levels

By compactness, disjointness on $Y$ gives a uniform positive separation of all the sets in question when $k>1$. Use the upper tests with no initial restriction in a larger cube containing $Q$ in its interior. Take $N$ fixed sufficiently large depending also on this separation. For each label $i$ stop immediately after level $n_i\ge D\ge N$. By (6) with $D$ there set to zero, the resulting integral stays bounded independently of $\mathbf n$.


Fix $y\in Y$. Any nearby parameter $y+h$ with
$$
                 |v_i\cdot h|\le\delta_{n_i}\quad (1\le i\le k)
                 \tag{8}
$$
passes all the tested holes. At level $l\le n_i$ the rounded points of probe $i$ are within $2\delta_l$ of the genuine passing configuration, while the holes have been trimmed by $3\delta_l$ at each end. For the active labels at any step their real sets of failing starts are disjoint since $N$ is large. Intersecting them with $[0,1]$ loses at most $O_k(\ell_j)$ at either end. The joint density at $y+h$ is therefore at least
$$
                        c 2^{\sum_i L_i(n_i)},
$$
by $-\log(1-q)\ge q$, summability of the lengths, and $C_i(n_i)=L_i(n_i)+O_N(1)$ for these fixed grids. The reverse neighborhood comparison used for this last equality is as in Section 6 of [Linear configurations](RankConfigurations.md).

Use the greedy basis $B$ from (1). Complete its vectors by orthonormal directions in the perpendicular space. In these scalar-product coordinates require bounds $c_0\delta_{n_i}$ for $i\in B$ and $c_0 2^{-D}$ in the remaining $d-r$ directions. For sufficiently small fixed $c_0$ this implies (8), because every skipped vector is spanned by earlier selected vectors of at least its depth. There are only finitely many basis choices. The resulting box lies inside $|h|\le2^{-D}/3$, and its volume is at least
$$
                   c' 2^{-(d-r)D-R(\mathbf n)}
                         (\max_i n_i)^{-2r}.
$$
Thus the translates of these boxes at a maximal $2^{-D}$-separated set of points of $Y$ are disjoint. Integrating the density lower bound on those boxes gives
$$
 \log_2 N(Y,2^{-D})\le (d-r)D+H_K(\mathbf n)+O(\log\max_i n_i).
$$
By (2), the error is $o(H_K(\mathbf n))$ uniformly for all the allowed depths. Taking the infimum and using (3) gives the first part of (4).

The Hausdorff assertion follows by the mass distribution principle and the lower box bound. For packing, every subset of positive outer $\mu$-measure requires $2^{(1-o(1))h_K(D)}$ or more balls at these resolutions. At every exponent below the limsup in (4) this supplies packings of arbitrarily large total power of diameters by maximal separated sets. Thus such subsets have infinite packing premeasure at that exponent. In every countable cover at least one member has positive outer measure, which gives the lower packing bound for $Y$. The upper box dimension gives the reverse bound. $\square$

## 5. Perfect zero-dimensional translation sets carrying whole families of configurations

Fix integers $1\le d<k$. There are deterministic countable compact patterns $A_1,\ldots,A_k$ and a deterministic length schedule with total length arbitrarily small such that almost surely the following holds.

* For every sufficiently small nonzero contraction $t_i$, each $X(t_i A_i)$ contains a perfect set and has Hausdorff dimension zero and packing dimension one.
* Take **any** $k$ vectors in $\mathbb R^d$ with every $d$ independent. If the original finite incidence (1) of [Linear configurations](RankConfigurations.md) has positive volume, then for all sufficiently small nonzero $|t_i|$ the corresponding simultaneous incidence with the $X(t_i A_i)$ contains a perfect set. The threshold may depend on the geometry and initial volume. If the scalar outputs stay uniformly separated on the original cube, the set of parameters there has Hausdorff dimension zero and packing dimension $d$.
* For $d=1$, with all $v_i=1$, the set of differences $(x_i-x_1)_{i=2}^k$ with $x_i\in X(t_i A_i)$ contains a neighborhood of the origin. For $d=2$ take $v_i=(1,a_i)$ for distinct $a_i$. Every such prescribed shape has a perfect set of realizations $x+s a_i\in X(t_i A_i)$ with $s>0$ as soon as the contractions are sufficiently small for that shape. The contractions can be chosen uniformly over compact families of distinct shapes.

These assertions concern translations of different patterns into one common host. Even at arbitrarily small fixed nonzero $t_i$ the individual rates $\lambda(t_i A_i)$ are all one, so no weighting in the earlier rank criterion can give these conclusions.

**Construction.** Choose a large integer $n_1$ and put $n_{j+1}=n_j^4$. Cycle among the $d$-element subsets $B_j$ of $[k]$, using each infinitely often. Write $m_j=n_j^3$ (a cluster size, unrelated to the previous grid counts). For each $i$ use
$$
 A_i=\{0\}\cup\bigcup_{j: \,i\in B_j}
             \{a\,2^{-n_j/2}:1\le a\le m_j,\ a\in\mathbb Z\}.
$$
At level $n_j$ take
$$
       \left\lfloor(\log2)(n_j-\sqrt{n_j})2^{n_j}/m_j\right\rfloor
$$
holes of length $2^{-n_j}$, and no others. Their total length is $O(\sum_j n_j^{-2})$. Each $A_i$ is compact in $[0,1]$ and satisfies $N(A_i,2^{-n})=O(1+n^3)$, since clusters with $n_j>4n$ fit near zero in one covering interval for large $n$.


For every fixed $0<|t_i|\le1$, write $L_i$ for the cost of $t_iA_i$. At large $j$ the cluster at $j$, if present, consists of $m_j$ points separated by more than $2^{-n_j}$ even after contraction. Earlier clusters contribute only $O(n_j^{3/4})$ other points and later ones fit in length $2^{-n_j}$. The cost is constant between the indicated levels, and summing the earlier levels gives
$$
 L_i(n_j)=\mathbf1_{\{i\in B_j\}}(n_j-\sqrt{n_j})+O(n_j^{1/4}).
 \tag{9}
$$
In particular every individual upper rate is one.

Take a vector of depths with maximum $m\in[n_j,n_{j+1})$. Let $q$ count labels of $B_j$ whose depth is at least $n_j$. Their vectors are independent. For $q\ge1$ we have
$$
 R(\mathbf n)\ge q n_j+(m-n_j),\qquad
 H_K(\mathbf n)\ge q\sqrt{n_j}+(m-n_j)-O_k(n_j^{1/4}).
$$
For $q=0$ use $R(\mathbf n)\ge m$ and total cost $O_k(n_j^{1/4})$. These bounds prove (2) with all $u_i=1$. For every fixed tuple of nonzero contractions in range, they also give
$$
        h_K(n_j)\sim d\sqrt{n_j},
        \qquad h_K(\lfloor n_j^{3/2}\rfloor)
                        \sim d n_j^{3/2}.
$$
Indeed when all depths are at least $n_j$ we have $q=d$ if $m<n_{j+1}$. For the second estimate use also $R(\mathbf n)\ge d\lfloor n_j^{3/2}\rfloor$. Larger $m$ give at least $(1-o(1))\sqrt{n_{j+1}}$, and equal depths attain the displayed asymptotics. The single-label statement follows in the same manner for each separate translation problem with $d=1$, taking the levels with $i\in B_j$ for the zero-dimensional subsequence.

Formula (4) now gives the dimension statements. For the differences, start with all offsets zero and perturb them. For the shapes choose a cube with $s$ bounded below by a positive constant and positive initial volume as in Section 7 of [Linear configurations](RankConfigurations.md). The uniformity over compact families follows by a finite subcover. This proves the assertions.


## 6. Every linear projection

The same rank sum computes the profile of **every** linear projection of $Y$, including those selected after the host and the patterns. We use an arbitrary list of independent covectors with row span $P$, writing $\pi$ for the corresponding map to $\mathbb R^p$, $p=\dim P$. Identifying covectors with vectors, put $V(J)=\operatorname{span}\{v_i:i\in J\}$. Define
$$
 \begin{aligned}
 R_{P,D}(\mathbf n)
     &=\sum_{l=1}^D \dim(V(S_l(\mathbf n))+P)
         +\sum_{l>D} r(S_l(\mathbf n)),\\
 h_{K,P}(D)&=\inf_{\mathbf n\ge0}
        \{R_{P,D}(\mathbf n)-\sum_i L_i(n_i)\}.
 \end{aligned} \tag{10}
$$
This adds the $p$ observed covectors at depth $D$, each with zero cost. When $P=\mathbb R^d$ the cutoff choice $n_i\ge D$ loses nothing and (10) reduces to (1). For $p>0$ the infimum tends to infinity with $D$, since $R_{P,D}\ge R$ and $R_{P,D}\ge pD$. More quantitatively, for $a=\max n_i$ it dominates the cost by a margin much larger than $\log D+\log(2+a)+\log M^*(a)$ uniformly as $D\to\infty$. Indeed if $a\ge D/(2k)$ use (2), and otherwise use $\sum_i L_i(n_i)\le ka+O(1)$.

**Projection theorem.** Under the assumptions of Section 1, (3) holds on projecting the **same measure** by every nonzero $\pi$, with $h_{K,P}$ in place of $h_K$. Under the disjointness hypothesis, all the equalities in (4) hold for $\pi Y$ with that same replacement.

### Projected upper bound

Choose arbitrary cutoffs $\mathbf n\ge0$, allowing any probe with cutoff below $N$ to be absent. Repeat Section 4, using the additional constraints $|\pi h|\le c\,2^{-D}$ instead of requiring $|h|\le2^{-D}/3$. For (8) use $\delta_a=2^{-a}/(1+a)^2$ at all cutoffs, which is at most the grid tolerance when a test occurs.

The greedy basis argument, now on the combined list with the rows of $\pi$ at depth $D$, gives a box of bounded radius and volume at least
$$
             c'(1+D+\max n_i)^{-2d}2^{-R_{P,D}(\mathbf n)}.
$$
Use constant small widths in the perpendicular directions not spanned by either list. For any maximal $2^{-D}$-separated sample in $\pi Y$ choose one preimage of each point. Translating the box by those preimages gives disjoint sets for $c<1/3$. The same bounded-mass proof now gives
$$
 \log_2 N(\pi Y,2^{-D})
 \le R_{P,D}(\mathbf n)-\sum_i L_i(n_i)+O(\log(1+D+\max n_i)).
 \tag{11}
$$
At cutoffs below $N$ omitted costs are bounded by a constant. The error is negligible by the observation following (10).

### Projected lower bound

We detail the uniform mass estimate. Use test domains consisting of a fixed bounded rational cube intersected with the constraints
$$
                   |p_j\cdot y-c_j|\le 2^{-D}\qquad (1\le j\le p),
                   \tag{12}
$$
where $p_j$ are the independent rows of $\pi$. Include $p=0$ with an empty list of constraints. Uniform estimates use bounded data with all independent exterior products in the combined list bounded below, as in the earlier slicing proof. These restrictions exhaust all choices by countably many bounds, including bounded centers $c_j$. Domain changes on perturbing the data by $\eta$ affect only $O(p)$ slabs of volume $O(\eta)$ apiece, so exactly the same concentration argument as in Section 2 applies. The extra parameters are bounded in number at each fixed dimension, and we need only $N\le D\le n$ and the same dyadic threshold range.

In (5) replace $U(n,D)$ by
$$
      U_P(n,D)=2^{\displaystyle\max_{\mathbf a}
               \{\sum_i P_i(a_i)-R_{P,D}(\mathbf a)\}} .
$$
We claim the analogue of (6) on (12). It suffices to prove this for all sufficiently large $D\ge N$ for each fixed geometry and starting level $N$. Here one subtlety is that the starting level needed for (6) on projected geometries might depend on $\pi$, although $N$ for the original measure has been fixed.


First take $N$ sufficiently large in the bounded geometry including projections. The initial bound at the start of level $D$ is $C U_P(D,D)$. To prove this, integrate over the values of $\pi y$ satisfying (12), paying a bounded Jacobian and a factor $C 2^{-pD}$. On each fiber use (6) at depth zero on the projected forms in $P^\perp$, with the horizon set to level $D$ before testing it. The integration domain is contained in a fixed larger rational cube in orthonormal coordinates. Omit constant forms at cost at most $C_k 2^{C_j(D)}$ each by (4) of [Linear configurations](RankConfigurations.md). This gives the claimed initial estimate because for $\max a_i\le D$
$$
 R_{P,D}(\mathbf a)=pD+
 \sum_{l=1}^D\dim\operatorname{proj}_{P^\perp}V(S_l(\mathbf a)).
$$
Here and below the projected geometry remains uniformly bounded by the exterior product argument, using the wedge with a basis of the subspace removed. Zero-dimensional fibers use counting measure.

For all subsequent steps of levels $n\ge D$, induct on the number of probes as in Section 2. To omit an active probe $i$, slice first at $z_i=s$. Restrict the slab conditions (12) to this slice, retaining only a maximal independent list of projected covectors and dropping redundant conditions for an upper bound. The resulting row span is $P'=\operatorname{proj}_{v_i^\perp} P$, and offsets of the restricted conditions are bounded. The slice lies in a fixed bounded rational cube in orthonormal coordinates. As before remove projected zero probes using their full costs. With $U'_{P'}$ denoting the sliced expression on all remaining labels, we have
$$
              U_P(n,D)\ge 2^{P_i(n)-n} U'_{P'}(n,D).
$$
Indeed the choice $a_i=n$ adds one rank at each of the first $n$ levels, whether or not the rows from (12) occur there, since $D\le n$. The case of no remaining probes is just the volume bound $C2^{-\dim(P')D}$. Thus the jump, concentration and summation arguments of Section 2 prove the claimed estimate.

For an already fixed starting level, remove the initial indicator and all levels before a sufficiently large $N'$ for the projected geometry. The original density is at most a fixed multiple of the later process with no initial tests, by the finite inverse survival factors removed. The new $U_P(n,D)$ cannot exceed the old one, since it uses fewer levels, fewer choices of $\mathbf a$, smaller costs and possibly smaller grid counts. This proves the estimate with a constant depending on the fixed projection, for all large $D$.

Finally, by (2) and the error comparison after (10), $U_P(n,D)\le 2^{-(1-o(1))h_{K,P}(D)}$ uniformly in $n\ge D$ for the lower strings. Passing to the weak limit in open neighborhoods of projected balls gives the desired bound, using a bounded number of translated boxes (12) as needed. Together with (11), the argument at the end of Section 4 proves all the assertions. $\square$

### When the image has interior

There is also a direct sufficient condition. Assume (1) of [Linear configurations](RankConfigurations.md) has positive volume and (2) here holds after replacing $r(J)$ by $\dim\operatorname{proj}_{P^\perp}V(J)$ everywhere in that condition. Then $\pi Y$ has interior for all sufficiently small contractions, with the threshold allowed to depend on $\pi$. Indeed no probe is constant on the fibers by the singleton test. By Fubini some fiber meets the initial simultaneous incidence inside the interior of $Q$ in positive fiber volume. Choose a smaller closed cube there in fiber coordinates. Apply Section 1 on this cube and use the stability in offsets when moving to nearby parallel fibers, keeping the corresponding cubes inside $Q$.


## 7. Interior of a repeated sum

Fix an integer $m\ge2$, and let $mY$ denote the set of sums of $m$ elements of $Y$. In the model of Section 1 set
$$
                G_{m,K}(\mathbf n)=
                   (1-1/m)R(\mathbf n)-\sum_i L_i(n_i).
$$
If (2) holds with $G_{m,K^*}$ in place of $H_{K^*}$, then $mY$ has interior for all sufficiently small contractions. Indeed apply the interior criterion of Section 6 to $m$ copies of the system on the product cube, projecting by summation. The base incidence has positive volume by the product formula. At any level with active spans $V^1,\ldots,V^m$ in the copies, the residual rank after projecting orthogonally off the diagonal is
$$
            \sum_{j=1}^m \dim V^j-\dim\bigcap_{j=1}^m V^j
                    \ \ge\ (1-1/m)\sum_{j=1}^m\dim V^j .
$$
Thus the total residual surplus dominates the sum over the $m$ separate cutoff tuples of the displayed $G_{m,K^*}$. One tuple reaches the maximum depth and the others can contribute at worst a fixed finite negative term. Equality of the rank bound for identical cutoff tuples shows that this is exactly the residual surplus test for this projection.

Conversely, assuming (2) as originally stated and disjointness on $Y$, if for the actual tuple $K$ there are cutoff vectors with $n=\max_i n_i\to\infty$ and $G_{m,K}(\mathbf n)/\log n\to-\infty$, then $|mY|=0$.

To see this, use the upper process in Section 4 with arbitrary cutoffs as in Section 6. Around every point of $Y$ place a translate of the same symmetric parallelepiped $B$ with widths $c2^{-n_i}(1+n)^{-2}$ on the greedy basis of the list, and fixed small widths in the perpendicular space. Choose $c>0$ small enough for (8) on every active label. Its volume lies between $c' 2^{-R(\mathbf n)}(1+n)^{-2r}$ and $C 2^{-R(\mathbf n)}$. Every translate passes the trimmed tests and has density at least $c''2^{\sum_i L_i(n_i)}$ throughout, omitting tests of bounded depth at bounded cost. Thus a maximal disjoint collection of translates centered on $Y$ has cardinality at most $2^{H_K(\mathbf n)+O(\log n)}$ by the mass bound. The same centers with $2B$ cover $Y$. Adding $m$ such covers gives
$$
       |mY|\le 2^{mH_K(\mathbf n)+O(\log n)}|2mB|
              \le 2^{mG_{m,K}(\mathbf n)+O(\log n)}.
$$
This tends to zero on the stated sequence of cutoffs.

In particular the interval examples with the two signs in [Linear configurations, Section 7](RankConfigurations.md) at $\rho=1-1/m$ show both outcomes for one observed coordinate, at the same asymptotic upper rate. The present criterion permits many dependent forms and does not require limiting rates.
