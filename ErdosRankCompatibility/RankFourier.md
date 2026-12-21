# Fourier dimension from the smallest rank surplus

Let independent uniform $Z_j\in[0,1]$ and deterministic lengths $0<\ell_j<1$ with $\sum_j\ell_j<1$ define
$$
 E=[0,1]\setminus\bigcup_j (Z_j,Z_j+\ell_j),\qquad
 X(K)=\{x\in[0,1]:x+K\subset E\}.
$$
In a closed cube $Q\subset\mathbb R^d$ of positive volume consider affine functions $z_i(y)=b_i+v_i\cdot y$ with $v_i\ne0$, $1\le i\le k$, and nonempty compact sets $A_i\subset[-1,1]$ of upper box dimension zero. Set
$$
 S(K_1,\ldots,K_k)=\{y\in Q:z_i(y)\in X(K_i)\ \text{for every }i\}.
$$
We determine how much Fourier decay one can expect on this configuration space. The exponent involves even low-rank projections that may not control the Hausdorff dimension of the whole space.

Use the quantities
$$
 \begin{aligned}
 r(J)&=\dim\operatorname{span}\{v_i:i\in J\},\qquad
 W(K,r)=|K+[0,r]|,\\
 L_K(n)&=\frac1{\log 2}\sum_{\ell_j\ge2^{-n}} W(K,\ell_j),
 \qquad \lambda(K)=\limsup_n L_K(n)/n .
 \end{aligned}
$$
All scale indices $n$ are integers. For $K_i=t_i A_i$ and $\mathbf t=(t_i)_i$ define
$$
 \begin{aligned}
 R(\mathbf n)&=\sum_{l=1}^{\max_i n_i} r(\{i:n_i\ge l\}),\qquad n_i\ge0,\\
 h_{\mathbf t}(D)&=\min_{\max_i n_i=D}
                    \left(R(\mathbf n)-\sum_i L_{K_i}(n_i)\right),\\
 H_{\mathbf t}(D)&=\inf_{n\ge D} h_{\mathbf t}(n),
 \qquad s(\mathbf t)=\liminf_{D\to\infty}h_{\mathbf t}(D)/D .
 \end{aligned}
$$
The cutoffs $n_i$ can be varied independently. In particular $L_K(0)=0$ and $h_{\mathbf t}(D)\le D$. Write $N(K,r)$ for the fewest intervals of length $r$ covering $K$, and $M_{\mathbf t}(n)=\max_i N(K_i,2^{-n})$.

**Theorem.** Almost surely the following hold simultaneously for all the data above. Assume that $S(\{0\},\ldots,\{0\})$ has positive volume and for some tuple $0<u_i\le1$
$$
       \frac{h_{\mathbf u}(n)}{\log n+\log M_{\mathbf u}(n)}
                 \longrightarrow+\infty. \tag{1}
$$
For every sufficiently small choice of $|t_i|$, there is a probability on $S(K_1,\ldots,K_k)$ with
$$
       \sup_{|\xi|\ge2^D}|\widehat\mu(\xi)|
       \le2^{-(1/2-o(1))H_{\mathbf t}(D)}
            \quad(\xi\in\mathbb R^d,\ D\to\infty). \tag{2}
$$
The data, including the entire patterns, may be chosen after seeing $E$. In particular the Fourier dimension is at least $s(\mathbf t)$.

If also $\inf_{y\in Q}|z_i(y)-z_j(y)|>0$ for all $i\ne j$, then
$$
 \min\{1,\dim_F S(K_1,\ldots,K_k)\}
   =\min_i\dim_F z_i(S(K_1,\ldots,K_k))
   =\min_i\dim_H z_i(S(K_1,\ldots,K_k))=s(\mathbf t).
$$
Thus even in dimensions above one, a single observed coordinate detects the exact Fourier dimension whenever $s(\mathbf t)<1$. Here the Fourier dimension is capped as usual at the dimension of the ambient space. If the individual normalized costs have limits then
$$
 s(\mathbf t)=\min_{\varnothing\ne J\subseteq[k]}
                \left(r(J)-\sum_{i\in J}\lambda(K_i)\right).
$$
Indeed substituting the limiting slopes in the costs makes an error $o(D)$ uniformly over the cutoffs. Every term of the resulting rank sum minus costs is at least the stated minimum, attained by using cutoff $D$ for the minimizing labels and zero for the others.

The multiscale rank principle is developed in [Mixed depths](MixedDepths.md). We give the version needed here, using the martingales of [Linear configurations among translations](RankConfigurations.md). The additional issue is to obtain cancellation on each step uniformly in frequency. A slightly trimmed version of the process controls mass in all the cells touching its support. Compare the single-row estimates in [Sharp Fourier decay](../ErdosConditionalObservations/SharpFourier.md).

## 1. The processes and their concentration

Use the finite rounded strings of Section 2 of [Linear configurations](RankConfigurations.md). Work on a closed axis-parallel cube with rational vertices, taking a smaller such cube of positive mass inside the given cube for lower bounds. Each level $l$ has holes with $2^{-l}\le\ell_j<2^{1-l}$ in fixed order. Start at any sufficiently large $N$ depending just on $k$, with the indicator of passage for all $z_i$ through the earlier holes and endpoints with margins $2^{-3N}$. The initial admissible set for each $z_i$ is denoted by $I_N$ there. For auxiliary estimates we also allow omitting all initial tests, starting with the constant one on the cube. At level $l$ the rounded pattern $K_{i,l}$ has between one and $2^{l/4}$ points on the grid of mesh $\delta_l=2^{-l}/l^2$ in $[-1,1]$. Put
$$
 m_n=\max_{i,\ N\le l\le n}\#K_{i,l}.
$$
For fixed $N$ there are at most $\exp(C_k n^2 m)$ strings through level $n$ with $m_n=m$. Each grid point costs $O(n)$ bits and each string has at most $knm$ grid points.

Test the observations $z_i(y)+K_{i,l}$ against $(Z_j-\gamma_l,Z_j+\ell_j+\gamma_l)$. Each probe may stop at its own specified level and is then omitted from further tests. A cutoff below $N$ means that only the initial conditions apply to that probe. At a fixed horizon $n$ this adds at most $(n+1)^k$ choices. For three uses below allow
$$
 \gamma_l=\delta_l,\qquad
 \gamma_l=\delta_l-\min(h,\delta_l)\ (0\le h\le1),
 \qquad\text{or}\qquad
 \gamma_l=-3\delta_l.
$$
In the middle case the same $h$ is used at all levels. Here and below the process with positive full margins is called the original process. Define
$$
 w_{i,j}=W(K_{i,l},\ell_j+2\delta_l),\qquad
 a_i(n)=\frac1{\log2}\sum_{j\text{ from levels }N,\ldots,n} w_{i,j}.
$$
Use only levels at which probe $i$ is tested in this sum. In particular $a_i(0)=0$ and these upper bounds do not change with the chosen margins.

At each step let $q_j(y)$ be the probability, with a fresh uniform start, that **at least one** probe fails. Multiply the density by the joint passing indicator divided by $1-q_j(y)$, obtaining a martingale against each bounded test function. Write $f$ for the current density and $F=\int f$ for its mass. As in the cited Section 2, $q_j\le\sum_i w_{i,j}\le3k m_l2^{-l}<1/2$, and the sum of squares of these upper bounds is bounded by a constant in $k$. In particular throughout level $n$
$$
            f\le C_k2^{a_i(n)} f_{-i}, \tag{3}
$$
where $f_{-i}$ is formed by omitting probe $i$. This uses the bound $w_{i,j}$ on the extra failure probability at each step. The density equals the product of the passing indicators times the inverse survival product formed by the normalizers. This latter product is bounded by $C_k 2^{\sum_i a_i(n)}$.

**Simultaneous estimates.** We use two forms of stopped concentration. Throughout restrict to strings with $a_i(n)\le n$ and let geometric data be bounded, with vector norms bounded away from zero, taking countably many integer bounds and rational cubes. All the following hold almost surely for every fixed set of bounds and cube at all sufficiently large $n$, simultaneously over the resulting parameter ranges, starting levels and strings.

* For any $B=2^a$, $0\le a\le 20(k+1)n$ integral, if before each step so far in the current level the mass is at most $4B$ and the maximum absolute jump over **all** possible next starts is at most $B n^{-12}m_n^{-6}$, the change of mass since the level began is at most $n^{-2} B$ in absolute value. This is estimate (7) in Section 3 of [Linear configurations](RankConfigurations.md), with relaxed conclusion. The same proof applies to the stated changes of margins since they introduce only one additional scalar parameter.

* Put $P=10(k+1)$. For the original process, each fixed positive integer $C_0$, every $|\xi|\le2^{Pn}$ and each dyadic $L\in[2^{-(P+2)n},1]$, suppose the mass before each step so far is at most $C_0$ and the absolute jump of the integral of $e^{-2\pi i\xi\cdot y}$ against $f$ is at most $L$ for every possible next start. Then the absolute change of this Fourier integral since the level began is at most
$$
                         C n^4 m_n^2\sqrt L. \tag{4}
$$

Here are details ensuring both forms are simultaneous. Stop before a step if a required bound fails, with doubled bounds to accommodate nets. For a test of modulus one, the conditional expected absolute change of its integral before stopping is at most $2F\sum_i w_{i,j}$ by the normalized Bernoulli multiplier at each point. As $\sum_{j\text{ at level }n}\sum_i w_{i,j}\le3km_n$, the sum of conditional variances in the first assertion is at most $C B^2 n^{-12}m_n^{-5}$ and in the second at most $C L m_n$. The exponential martingale inequality at threshold $a$ with summed variance bound $V$ and step bound $H$ gives a tail $2\exp(-c a^2/(V+Ha))$ per real component by the argument in [Exact dimensions, Section 2](../ErdosConditionalObservations/TranslationDimensions.md). At half the displayed thresholds the probabilities for each specified partial sum are thus at most $4\exp(-c n^4m_n^2)$ in both cases.

The integral at every partial history is Lipschitz in offsets, vectors, $h$ and Fourier frequency with constant $2^{O(n)}$, uniformly in starts. Indeed there are $O_k(2^n m_n)$ endpoints controlling the indicators. A parameter change of magnitude $v$ changes them only on slabs of thickness $O(v)$, and changes each failure probability by $O(m_n v)$ by the same endpoint argument in the start variable. Take logarithms of the inverse survival product and use its $C_k 2^{kn}$ bound to obtain the claim. The frequency estimate follows by bounded support. Likewise the supremum in each stopping test is measurable by continuity in a proposed next start. A mesh of spacing $2^{-C'n}$ with a sufficiently large fixed $C'$ makes all errors negligible compared with the smallest bounds for jumps and partial sums. Applying the doubled stopping bounds on this mesh implies the claimed estimates everywhere. The union bound over mesh choices, dyadic thresholds, $N$, at most $2^n$ partial sums and all strings grouped by $m_n$ is summable. This proves both estimates by Borel–Cantelli.

## 2. Uniform growth bounds for the sliced integrals

Throughout this section take $N$ sufficiently large and strings with $a_i(l)\le l$ at every level $N\le l\le n$. Put
$$
  \Delta(n)=\max_{0\le d_i\le n}
              \left(\sum_i a_i(d_i)-R(\mathbf d)\right).
$$
This number is nonnegative and nondecreasing in $n$. We claim that throughout level $n$
$$
                     F\le C (nm_n)^{20k}2^{\Delta(n)}. \tag{5}
$$
The bound holds uniformly over the margin parameter, all cutoffs and bounded geometries with nonzero exterior products of sublists bounded away from zero. Constants and sufficiently large starting levels can depend on the indicated bounds, on $k,d$ and on the rational cube. The latter levels also depend on the realization of the simultaneous concentration estimates.

Use induction on the number of probes, starting with constant density for no probes. Slice at $z_i=s$ in a bounded range, using orthonormal coordinates in $v_i^\perp$ and origin $(s-b_i)v_i/\|v_i\|^2$. The Jacobian in the slicing formula is $1/\|v_i\|$. The slice is contained in a fixed larger rational cube. All projected nonzero vectors have the same type of exterior product bounds by wedging with $v_i/\|v_i\|$, and their new offsets are bounded. Remove projected zero vectors by (3), paying $C_k2^{a_j(n)}$ for each. On the remaining probes apply induction using the larger cube, with the whole argument interpreted by counting measure in dimension zero.


With $r_i(J)=r(J\cup\{i\})-1$ the projected rank for $i\notin J$, write
$$
 \Delta_i(n)=\max_{0\le d_j\le n,\ j\ne i}
   \left(\sum_{j\ne i} a_j(d_j)-
       \sum_{l=1}^n r_i(\{j\ne i:d_j\ge l\})\right).
$$
The omitted projected zero vectors take maximizing cutoff $n$ and contribute exactly the costs just incurred. By (3) and the induction hypothesis, for any measurable $U\subset\mathbb R$,
$$
   \int_{\{z_i\in U\}} f
     \le C |U|(nm_n)^{20(k-1)}2^{a_i(n)+\Delta_i(n)}. \tag{6}
$$
Taking $d_i=n$ now shows
$$
 a_i(n)+\Delta_i(n)-n
 \le \max_{\max d_i=n}
        \left(\sum_i a_i(d_i)-R(\mathbf d)\right)\le\Delta(n). \tag{7}
$$
A prospective failure at probe $i$ has length at most $3m_n2^{-n}$ in its observed coordinate. Integrate by (6) and sum over probes. The new normalizer costs at most two. The negative of the resulting deleted integral, centered by subtracting its conditional expectation, is the martingale increment. Thus every possible mass jump is bounded by
$$
            C m_n(nm_n)^{20(k-1)} 2^{\Delta(n)} .
$$

Take $B$ the least dyadic number at least $(nm_n)^{20k}2^{\Delta(n)}$. This is within the stated range since $m_n\le2^{n/4}$ and $\Delta(n)\le kn$. For large $N$, all jumps are at most $B n^{-12}m_n^{-6}$ by the preceding estimate. As $B$ is nondecreasing, initial volume plus the past bounds $l^{-2} B(l)$ gives $F_{\rm start}<2B$ by increasing $N$. The first concentration assertion precludes a first crossing of $4B$ in the current level and gives $|F-F_{\rm start}|\le n^{-2} B$ throughout. Induction over levels proves (5), finishing the induction over probes.

## 3. The costs for actual patterns

Assume (1). For $|t_i|\le u_i$ approximate $K_i=t_i A_i$ by rounding at level $l$ with mesh $\delta_l$, one point per occupied cell. Then $m_n\le C n^2 M_{\mathbf u}(n)=2^{o(n)}$, uniformly. The neighborhood lengths are nondecreasing in the absolute scale and satisfy $W(K,r)/r$ nonincreasing in $r$. Indeed $W(K,r)$ equals $r$ plus the sum of the complementary gap lengths truncated at $r$ inside the convex hull, since $K$ has zero length. The rounding and enlargement change each tested neighborhood length by a relative $O(l^{-2})$, by including the $\delta_l$-neighborhood of each pattern in the corresponding $2\delta_l$-neighborhood of the other and using the ratio bound. The same holds for trimmed holes.

The singleton cutoffs in (1) give $L_{u_i A_i}(n)\le n-h_{\mathbf u}(n)=O(n)$. Thus summation by parts gives a bounded total correction from the relative errors, since
$$
 \sum_l l^{-2}\big(L_{u_i A_i}(l)-L_{u_i A_i}(l-1)\big)<\infty .
$$
Consequently
$$
 a_i(l)\le L_{K_i}(l)+C\le L_{u_i A_i}(l)+C
$$
uniformly in $N$, the cutoffs and the chosen scales. Without early stopping of a probe this is an equality up to a bounded additive error depending also on $N$. Use $N$ sufficiently large so that the restrictions on strings in Sections 1 and 2 hold and $\Delta(n)=0$. Indeed for every tuple with maximum $l\ge N$ the expression in the maximum in (7) is at most
$$
                       -h_{\mathbf t}(l)+O(1)
                       \le-h_{\mathbf u}(l)+O(1). \tag{8}
$$
At earlier cutoffs all costs vanish.

Use the lower construction on a smaller closed rational cube of positive initial volume as in Section 1. The actual initial mass tends to this volume of the single-point constraints as $N$ grows. This follows since the earlier holes exhaust the open deletions, the combined extra margin length is $O(2^{-2N})$ and all $z_i$ have bounded slice volumes. By (6)–(8), every jump in level $n$ has size at most $C(nm_n)^{20k}2^{-h_{\mathbf u}(n)}$, which is smaller than $n^{-12}m_n^{-6}$ for large $N$ by (1). The first concentration assertion with a fixed sufficiently large $B$ then bounds the change throughout each level by $n^{-2}B$. Thus choosing $N$ sufficiently large ensures a uniform positive mass lower bound and a finite upper bound.

For $|t_i|\le\min(u_i,2^{-3N})$ and full positive margins $\gamma_l=\delta_l$ without probe cutoffs, weak limit points are supported on $S(K_1,\ldots,K_k)$. Each completed test imposes a closed condition, and the enlargement ensures the true pattern passes. The initial margins take care of the early holes and the endpoints. We use this original process for the rest of the lower bound.

## 4. Fourier jumps at high frequency

Almost surely at all large $n$, any interval of length $10\cdot2^{-n}$ in a fixed bounded range contains at most $n^2$ starts through level $n$ and at most $n^2$ right endpoints. Indeed at most $2^n$ holes are involved. Use a grid of mesh $2^{-n}$, enlarging to length $12\cdot2^{-n}$. The exponential moment of either count at exponent one is $O(1)$ by independence and uniformity. The union bound is summable at threshold $n^2$. Intersect these events over integer bounds on the range. This controls the revealed past uniformly for any proposed next start in $[0,1]$.

Write $e(u)=e^{2\pi i u}$. For the original process, at a step in level $n$ consider
$$
 I=\int_{\text{prospective failures}} e(-\xi\cdot y)
                \frac{f(y)}{1-q_j(y)}\,dy ,
$$
where $f$ is the current density just before the step. We prove for an absolute exponent depending only on $k,d$, denoted by $C_1$, that
$$
       |I|\le C(nm_n)^{C_1}2^{-h_{\mathbf t}(n)}
               \min\{1,2^n/|\xi|\}. \tag{9}
$$
At zero use the first entry. The first bound was already established by (6)–(8). A direct global variation estimate would lose the gain in (7) from the other probes. We keep that gain by thickening small cells.

Put $\rho=2^{-n}/(n^4 m_n^2)$ and partition the cube into cubes $C'$ of side between $\rho$ and $2\rho$. Choose $h=C_2\rho$ with $C_2$ fixed large enough to bound the oscillation of each $z_i$ on any cell by $h$. For all large $n$, $h<\delta_n$. Call a cell relevant if it contains a point passing the earlier tests and failing the proposed test. At every point of a relevant cell the **auxiliary process** without initial tests and with margins $\delta_l-h$ through level $n$ passes all tests before this step. Indeed each observed coordinate moved by at most $h$. Write $f^-$ for this auxiliary density before the step.

The logarithms of the inverse survival products for the two processes at any two points of such a cell differ by $O_k(2^n m_n h)=O(1)$, allowing the final factor of the proposed step in the first product. This follows by comparing the endpoints in the start variable through at most $2^n$ tests, with $O_k(m_n)$ endpoints apiece, and using $q_j\le1/2$. Thus on a relevant cell the supremum of the original inverse product through this step is bounded by
$$
                        C |C'|^{-1}\int_{C'} f^- .
$$
Along every coordinate segment within the cell its variation is bounded by the same expression up to a constant. Indeed the logarithm of that product is Lipschitz with constant $O(2^n m_n)$ by the same endpoint argument.

Inside a cell, the original indicators can switch only on $O_k(n^3m_n)$ hyperplanes. In fact for one level, probe, rounded point and side, an endpoint hitting the cell requires the start or right endpoint to lie in a fixed interval of length at most $h$. Use the local counts and sum over levels, including the initial holes with their common margin and the proposed hole. Include endpoint margins also. Integrate first in a coordinate with $|\xi_a|\ge|\xi|/\sqrt d$. Each such line is cut into $O_k(n^3m_n)$ intervals of constant indicator value, ignoring individual endpoints on the line. A hyperplane containing the line does not subdivide it. Integration by parts on these intervals and integration over the transverse coordinates give the bound
$$
             C n^3m_n (|\xi|\rho)^{-1}\int_{C'} f^-
$$
on the cell contribution for $\xi\ne0$.

All relevant cells lie in the union over $i$ of regions where $z_i$ is within $h$ of a prospective failure for probe $i$. In that coordinate the length is at most $C m_n 2^{-n}$. Summing (6)–(8) for the auxiliary process bounds its total mass there by $C(nm_n)^{20k}2^{-h_{\mathbf t}(n)}$. This proves (9).

## 5. Obtaining the Fourier envelope

The Fourier increment is $-I$ centered by its conditional expectation. Apply (4) with an integer bound for the masses and the next larger dyadic jump bound in (9), including the centering factor. That bound is at most one for large $n$ by (1), and at least $2^{-(P+2)n}$ throughout $|\xi|\le2^{Pn}$ since $h_{\mathbf t}(n)\le n$. Writing $\mu_n$ for the measure after level $n$ gives
$$
 |\widehat\mu_n(\xi)-\widehat\mu_{n-1}(\xi)|
 \le C(nm_n)^{C_3}2^{-h_{\mathbf t}(n)/2}
             \min\{1,(2^n/|\xi|)^{1/2}\}. \tag{10}
$$

For $2^D\le|\xi|<2^{D+1}$ put $l=\lceil(D+1)/P\rceil$. At level $l$, global integration by parts in a coordinate of large frequency gives
$$
     |\widehat\mu_l(\xi)|
      \le C m_l 2^{(k+1)l}/|\xi|\le2^{-9D/10+o(D)} ,
$$
since there are $O_k(m_l2^l)$ boundaries in all and the logarithm of the inverse product has Lipschitz constant $O(m_l2^l)$ with product bounded by $C_k2^{kl}$.

For $l<n\le D$ we have $h_{\mathbf t}(D)\le h_{\mathbf t}(n)+D-n$. To see this take minimizing cutoffs at $n$ and extend just one maximal cutoff to $D$, adding rank one per further level while costs cannot decrease. Thus each right side of (10) in this range is at most $C(Dm_D)^{C_3}2^{-h_{\mathbf t}(D)/2}$. Even after summing over $D$ terms this is at most $2^{-(1/2-o(1))H_{\mathbf t}(D)}$ by (1). For $n>D$ reserve a factor $n^{-2}$ from the right side of (10). The remaining polynomial losses are again absorbed into $2^{o(h_{\mathbf t}(n))}$ by (1), so the same bound holds for the tail sum.

Since $H_{\mathbf t}$ is nondecreasing, passing to a weak limit point and normalizing gives (2). We have $\liminf_D H_{\mathbf t}(D)/D=s(\mathbf t)$ by the definition of the future infimum and eventual positivity. This proves the Fourier dimension lower bound.

## 6. The upper bound from a single observed coordinate

Assume the stated separation and shrink the scales so that the sets $z_i(y)+K_i$ have pairwise distances bounded below uniformly for $y\in Q$. Use the process with no initial restrictions, a larger rational cube containing the closed unit neighborhood of $Q$, and margins $-3\delta_l$. Increase its starting level $N$ as needed. Given $D\ge N$, choose a minimizing tuple $\mathbf n$ for $h_{\mathbf t}(D)$ and test probe $i$ through level $n_i$ only.

Consider
$$
    V=\{w: |w|\le1,\ |v_i\cdot w|\le D^{-2}2^{-n_i}
                                     \ (1\le i\le k)\}.
$$
Its volume is at least $c D^{-2d}2^{-R(\mathbf n)}$. Indeed sort the forms by descending cutoff and select a vector each time the rank increases. The chosen vectors of cutoff at least $l$ span all those with cutoff at least $l$, so the sum of the chosen cutoffs is $R(\mathbf n)$. Complete the chosen forms to coordinates in $\mathbb R^d$. Taking the chosen coordinate widths to be a sufficiently small constant times $D^{-2}2^{-n_i}$, and the added ones a small constant times $D^{-2}$, gives a box in $V$. Constants may be chosen uniformly over the finitely many possible orders.

Write $S=S(K_1,\ldots,K_k)$. Every $y+V$ with $y\in S$ passes all the trimmed tests of this process. Indeed at any tested level $l$ the change in each active observation is at most $\delta_l$ and rounding costs another $\delta_l$. The inverse survival product at these points is at least
$$
                     c_N\,2^{\sum_i L_{K_i}(n_i)}. \tag{11}
$$

To verify (11), at each tested hole the real start sets of failures of distinct active probes are disjoint by separation for large $N$. Each has length $W(K_{i,l},\ell_j-6\delta_l)$, differing from $W(K_i,\ell_j)$ by a relative $O(l^{-2})$ as above. Restricting the starts to $[0,1]$ loses at most $C\ell_j$ near the endpoints since all true observations of $y$ lie there. These errors have bounded sum by Section 3 and summability of lengths. Omitting the finitely many initial levels also costs a bounded amount. The inequality $-\log(1-q_j)\ge q_j$ proves (11).

Choose any $i$ with $n_i=D$. Points of $S$ whose $z_i$-values are separated by $3\cdot2^{-D}$ yield disjoint translates of $V$. The total mass is at most $C(Dm_D)^{20k}$ by (5), (8). Using (11) and the volume bound on a maximal separated set therefore gives
$$
        N(z_i(S),2^{-D})\le C_N(Dm_D)^{20k+2d}2^{h_{\mathbf t}(D)} .
$$
Along a subsequence realizing the lower limit for $s(\mathbf t)$ we can use the same index $i$. Thus $\dim_H z_i(S)\le s(\mathbf t)$. Every Fourier decay bound on $S$ projects to one on $z_i(S)$ by restricting frequencies to the corresponding line, up to a constant depending on $v_i$. The Fourier dimension is bounded by Hausdorff dimension by the Fourier energy formula. This proves all the equalities. $\square$
