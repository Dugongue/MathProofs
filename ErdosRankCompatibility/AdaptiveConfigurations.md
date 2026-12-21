# Linear configurations with adaptive or discrete holes and additional arbitrary deletions

The rank criterion in [Different observation depths](MixedDepths.md) can use conditional concentration functions in place of neighborhood lengths. The hole process may have arbitrary dependence on earlier holes and need not have densities. One can also erase a controlled family of intervals **after** seeing the entire host. The relevant loss is governed separately by the projected profile at each observed coordinate.

## 1. The model

Let $0<\ell_j<1$ be deterministic lengths, summable, with holes $(Z_j,Z_j+\ell_j)$. The starts take real values. At level $l$ process all holes with $2^{-l}\le\ell_j<2^{1-l}$ in a fixed order. Suppose for each $j$ the conditional law of $Z_j$ given the preceding starts lies almost surely in a deterministic class $\mathcal P_j$ of probability measures. This includes deterministic rules with $\mathcal P_j$ the class of all point masses. The assumptions below bound how often highly concentrated conditional laws can occur.

Use the $k$ affine functions $z_i(y)=b_i+v_i\cdot y$ and cube $Q\subset\mathbb R^d$ of [Different observation depths](MixedDepths.md). Let $A_i\subset[-1,1]$ be nonempty compact sets of upper box dimension zero and $0<u_i\le1$. Put $\delta_l=2^{-l}/l^2$. For a hole at level $l$ define
$$
 w^*_{i,j}=
 \sup_{\nu\in\mathcal P_j,\ x\in\mathbb R,\ |t|\le u_i}
      \nu\big(x+tA_i+[-\ell_j-4\delta_l,4\delta_l]\big),
 \qquad
 L_i^*(n)=\frac{1}{\log 2}
          \sum_{j: \ell_j\ge2^{-n}} w^*_{i,j}.
 \tag{1}
$$
All active labels see one common hole. Write $M^*(n)=\max_i N(u_iA_i,2^{-n})$. For nonnegative integer cutoffs $\mathbf n$, let $V_l$ denote the span of those $v_i$ with $n_i\ge l$. Set
$$
 H^*(\mathbf n)=\sum_{l\ge1}\dim V_l-\sum_i L_i^*(n_i).
$$
Use $L_i^*(0)=0$. For any subspace $P$ define
$$
 h_P^*(D)=\inf_{\mathbf n\ge0}\left\{
 H^*(\mathbf n)+\sum_{l=1}^D(\dim(V_l+P)-\dim V_l)
 \right\}.
$$

**Theorem.** Almost surely the following holds for all these data with
$$
       \min_{\max_i n_i=n}
           \frac{H^*(\mathbf n)}{\log n+\log M^*(n)}
                    \ \longrightarrow+\infty. \tag{2}
$$
The conditional law classes and hole lengths are specified in advance. The patterns and affine functions may be selected afterwards. Let $E$ be the remainder of $[0,1]$ after these holes and an additional countable collection of arbitrary open intervals $J_e$ of lengths at most one. With $D_e=\lfloor\log_2(1/|J_e|)\rfloor$, assume for some $0<\varepsilon<1$ that
$$
       \sum_e 2^{-(1-\varepsilon)h^*_{\langle v_i\rangle}(D_e)}
                         <\infty\quad(1\le i\le k). \tag{3}
$$
These intervals too may be chosen after observing the starts. If the set of $y\in Q$ with all $z_i(y)\in E$ has positive volume, then for every sufficiently small choice of $|t_i|$ the set
$$
         \{y\in Q:z_i(y)\in[0,1],\
                       z_i(y)+t_i A_i\subset E\text{ for every }i\}
                       \tag{4}
$$
supports a probability $\mu$ satisfying for **every** nonzero linear map $\pi$ with row span $P$
$$
             \sup_x (\pi_\#\mu)(B(x,2^{-D}))
                  \le 2^{-(1-o(1))h_P^*(D)}. \tag{5}
$$
The error may depend on the projection. In particular the set in (4) contains a perfect subset, and its image under $\pi$ has Hausdorff dimension at least $\liminf_D h_P^*(D)/D$.

For the line $P=\langle v_i\rangle$ the projected profile is $\inf_{n_i\ge D} H^*(\mathbf n)$, as increasing that cutoff to $D$ costs no additional rank in its defining infimum. Thus (3) weighs an arbitrary deletion against the directional information available after all other constraints. Every $h_P^*$ for $P\ne0$ grows faster than $\log D+\log M^*(D)$. Indeed if the largest cutoff $a\ge D$ this follows from (2). For $a<D$, raise an index of largest cutoff to $D$. The increase of rank costs at most $D-a$, which the extra subspace already supplied on those levels, and loads cannot decrease. Now apply (2) at $D$.


## 2. Randomizing only the boundary tolerance

To make probability estimates continuous in all the affine parameters, attach independent $U_j$ uniform on $[-\delta_l,\delta_l]$ to the holes of level $l$. Take these independent of all starts. Test the rounded observations $z_i(y)+K_{i,l}$ against the open intervals
$$
              (Z_j+U_j-2\delta_l,\ Z_j+U_j+\ell_j+2\delta_l).
$$
If the finite grid has Hausdorff distance at most $\delta_l$ from $t_i A_i$, then passage implies actual avoidance because the displacement of a rounded point and the new random displacement total at most $2\delta_l$. The order uses the past original starts and random displacements, revealing the pair together at a step. The fresh displaced start has a conditional density bounded by $(2\delta_l)^{-1}$, regardless of the law of the original start. Fix versions of all conditional laws, modifying null histories if needed to take values in the prescribed nonempty classes.

Use a fixed finite string of the grids in [Different observation depths, Section 2](MixedDepths.md). For each label at this hole define
$$
 w_{i,j}=\sup_{\nu\in\mathcal P_j,\ x\in\mathbb R}
   \nu\big(x+K_{i,l}+[-\ell_j-3\delta_l,3\delta_l]\big).
$$
This deterministic number bounds its failure probability for every history and all affine data. For actual rounded patterns with $|t_i|\le u_i$ it satisfies $w_{i,j}\le w^*_{i,j}$. On the other hand, for a fixed proposed displaced start, the set of failing values in the scalar observation has **length** at most $C m_l 2^{-l}$, with $m_l$ the maximum grid size so far. These two bounds have different uses in the proof.

Skip the entire hole for every label if $\max_i w_{i,j}> l^{-2}$. This decision is fixed for the string and retained when removing labels in a slice. Skipped starts are still revealed. We will remove their actual holes at the end. At any non-skipped step of sufficiently large level, let $q_j(y)$ be the conditional probability of any failure. Then $q_j(y)\le\sum_i w_{i,j}\le k/l^2<1/2$. Starting with density one, use the multiplier equal to the passing indicator divided by $1-q_j(y)$. Include skipped holes with multiplier one.

## 3. Uniform mass estimates

Use the costs $C_i(a)$ of [Different observation depths, Section 2](MixedDepths.md) with the new $w_{i,j}$, including skipped holes for an upper bound. Restrict to strings with $C_i(l)\le l$ for every level $l$ of the string. We verify the adaptations of the mass estimate in detail.

* The accumulated sum of squares $\sum_j(\sum_i w_{i,j})^2$ over non-skipped holes is bounded by a constant depending only on $k$. Indeed one factor is at most $k/l^2$ at level $l$ and the sum of the other factors through level $l$ is $O_k(l)$, so use partial summation. Thus the pointwise comparison (4) of [Linear configurations](RankConfigurations.md) continues to hold at level $n$, with cost $C 2^{C_i(n)}$ when label $i$ is omitted. The other labels retain the same filtration and skip decisions. We may uniformly consider every sublist of the original recorded labels, keeping their full grid counts, at a cost of at most $2^k$ choices.

* The stopped concentration estimate (6)–(7) of [Linear configurations](RankConfigurations.md) still holds, with the dyadic thresholds and projected test domains of [Different observation depths, Sections 2 and 6](MixedDepths.md). Indeed before a step the expected absolute change of the integral is at most $2F\sum_i w_{i,j}$ for current mass $F$, by conditional expectation of the normalized Bernoulli change. The sum of the weights in a level is now at most $C_k n$. Under the doubled stopping bounds on mass and jumps from that proof, the variance sum is at most $C B^2 n^{-11}m_n^{-6}$. The exponential bound at threshold $n^{-2} B/4$ gives failure probability at most $2\exp(-c n^7 m_n^6)$ per partial sum. This is summable over the same nets and strings. There are $O(2^n)$ holes through level $n$ by summability of lengths.

* To check the nets, for fixed revealed starts the indicators change only on the same endpoint slabs as before. At each step the conditional failure probability changes by at most $C m_n \eta/\delta_l$ for an affine parameter change of magnitude $\eta$, by the density of the displaced start. This remains an exponential Lipschitz bound at the level of the integrals, since $(\delta_n)^{-1}=n^2 2^n$, there are $O(2^n)$ steps, and the inverse product is at most $C 2^{kn}$. Conditional laws need no regularity in the past. Both comparisons use exactly the same past for neighboring data. The skip decisions depend only on recorded grids. A sufficiently fine exponential mesh again controls the stopping inequalities.


In the slicing induction the only length estimate needed on a proposed next failure is $C m_n2^{-n}$. It holds by Section 2 above. Thus the proof of (6) of [Different observation depths](MixedDepths.md) applies with its same $U(n,D)$, and the projection version there uses the same $U_P(n,D)$, replacing only the costs. The decisive comparison follows by fixing depth $n$ for the removed label, which adds exactly one to the projected rank at each of the first $n$ levels when $D\le n$. This gives the same bound $C m_n(nm_n)^{-24} U_P(n,D)$ on the deleted integral. With $D=0$ use $U(n,0)$.

We need two details on starting levels. First include the initial indicator from [Linear configurations, Section 2](RankConfigurations.md), with margins $2^{-3N}$ around the actual holes of levels before $N$ and the endpoints. This depends only on the revealed past and adds $O(2^N)$ boundary tests, which the same nets allow. In a slice with labels removed one simply drops their initial indicators. Second, the projected bound holds uniformly over large $D$ **and** all sufficiently large $N$, even when $D<N$. In this case use initial volume at most $C 2^{-pD}$ on the projected constraints, where $p=\dim P$. It is bounded by $C U_P(n,D)$ since the all-zero cutoff vector is allowed. Now apply the same induction from level $N$ onwards with $n\ge N>D$. There is no need for an earlier estimate on the fibers at level $D$. For any individual $N$ below a projection's required starting level one can discard its finitely many earlier tests at bounded cost, as in [Different observation depths, Section 6](MixedDepths.md).

For the actual grids through any $n$ we have $C_i(n)\le L_i^*(n)$ and $m_n\le C n^2 M^*(n)$, uniformly for all contractions on offer. Consequently (2) implies $U(n,0)=1$ at large starting levels. Also
$$
                U_P(n,D)\le 2^{-(1-o(1))h_P^*(D)}
                     \qquad (n\ge D\to\infty).
$$
Indeed the excess grid costs $24\log_2(a_i m_{a_i})$ in the maximum at positive cutoffs $a_i$ are negligible compared with the rank surplus by (2). An all-zero cutoff has no excess. The error is uniform in starting level when the geometry is fixed.

## 4. Restoring the omitted tests

Work in a bounded rational cube containing $Q$ in its interior. Let $a>0$ be the volume of the initial incidence in the theorem. For large $N$ and $|t_i|\le\min_i(u_i,2^{-3N})$ take a weak limit $\nu$ of the unnormalized measures through complete levels. Its mass is bounded by (6) of [Different observation depths](MixedDepths.md). The initial conditions guarantee scalar observations in $[0,1]$ and avoidance of all earlier holes by the genuine shifted patterns. The limit passes every non-skipped later test by closedness. It satisfies (5) before normalization, with uniform estimates for the finitely many scalar maps $y\mapsto v_i\cdot y$ over all large $N$.

An arbitrary interval of length at most $2^{-D}$ forbids, at label $i$, parameters whose scalar observation belongs to a union of at most $M^*(D)$ intervals of length at most $2^{1-D}$. Each is a subset of a closed ball of radius $2^{-D}$ on the line. Thus its cost in $\nu$ is at most
$$
 M^*(D)\,2^{-(1-o(1))h_{\langle v_i\rangle}^*(D)}
           \le 2^{-(1-o(1))h_{\langle v_i\rangle}^*(D)} ,
$$
where each occurrence of $o(1)$ can differ, and we used the growth following (3). This estimate holds for arbitrary placement of the interval. Each level $l\ge N$ has at most $C_k l^3$ skipped holes by the bound on the total weights and the skipping rule. They have lengths at most $2^{1-l}$. Their combined exclusion cost can therefore be made below $a/16$ by increasing $N$, since the projected profiles grow faster than $\log l$. Similarly choose $D_0$ so the total cost for all additional $J_e$ of depths at least $D_0$ is below $a/16$ by (3), uniformly in large $N$. In these estimates sum over all labels.

Only finitely many additional intervals of smaller depth remain. In the interior of $Q$ take the open region where all $z_i(y)$ avoid their closures. This region contains the initial incidence except possibly on finitely many hyperplanes and the cube boundary. Take finitely many closed rational cubes with disjoint interiors inside the region, capturing at least $3a/4$ of the initial incidence. For all large $N$ the initial margin tests leave at least $2a/3$ in these cubes in total, since $O(2^N)$ margins of width $2^{-3N}$ lose volume tending to zero. The change in mass in each cube through all levels is at most $\sum_{n\ge N}n^{-2}$ by $U(n,0)=1$. Taking $N$ large ensures at least $a/2$ remains on their closed union in the weak limit. For small enough contractions the entire shifted patterns there avoid the finitely many extra intervals by compactness.


Restrict to this union and impose the skipped and remaining additional tests. The cost bounds leave positive mass supported on (4), and normalization preserves (5). Finally the common event used above is obtained from countably many nets and grids and has probability one in the joint space of original starts and auxiliary displacements. For almost every original history its section in the auxiliary variables has full probability by Fubini. Choosing one such auxiliary realization gives the assertions for all the data simultaneously. $\square$

## 5. Examples

**Discrete approximation without independence.** In a level $l$ suppose the conditional law is any distribution obtained by moving a uniform point of $[0,1]$ by at most $\delta_l$. For example one may round to a finite net depending on the past. The envelope (1) is bounded by
$$
             |u_i A_i+[0,\ell_j+10\delta_l]|
             \le (1+10/l^2)|u_i A_i+[0,\ell_j]|.
$$
Use the monotonicity in contraction and the gap estimate from [Linear configurations](RankConfigurations.md). Thus whenever the independent uniform costs satisfy (2), these upper envelopes also do, with at most a bounded increase of each cost by partial summation. In particular (5) retains the same lower dimension estimates at the prescribed reference scales $u_i$. No new independence of the chosen nets is needed.

**One common displacement for arbitrarily many sparse patterns.** Suppose the conditional probability of every interval of length $2\ell_j$ is at most $p_j$ with $\sum_j p_j<\infty$. For arbitrary finite $k$ take compact patterns satisfying $N(A_i,2^{-l})=O_i(l)$ as $l\to\infty$, for instance geometric sequences with their limits. At sufficiently large $l$ each set tested in (1) can be covered by $O_i(l)$ intervals of length $2\ell_j$, by covering the pattern first with intervals of length $2^{-l-1}$. Therefore $L_i^*(n)=o(n)$ by summability. Every nonempty list of the vectors has rank at least one, so $H^*(\mathbf n)\ge(1-o(1))\max n_i$. Likewise $h_P^*(D)=pD-o(D)$ for $p=\dim P>0$. For maximum cutoff at most $2pD$ subtract $o(D)$ from rank at least $pD$, and for larger maximum use the preceding lower bound for $H^*$. Thus any additional intervals with $\sum_e |J_e|^\gamma<\infty$ for some $0<\gamma<1$ are allowed by (3).

Take $d=1$, $z_i(y)=y+b_i$. In a positive-length remainder, all sufficiently small offsets give positive initial incidence. This follows from continuity of translation in $L^1$. For each such choice and all sufficiently small contractions we obtain a full-dimensional set of common translations of the union $\bigcup_i(b_i+t_i A_i)$ into the remainder. More generally every finite family of affine observations with positive-volume initial incidence has a full-dimensional parameter set after these insertions, including a measure projecting to full dimension under every linear map.

These are sufficient conditions on the distribution or concentration of holes. Arbitrary deterministic interval deletions of summable length need not obey them.
