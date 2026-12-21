# One compact host with null scale projection and countably many simultaneous prescribed copies

Fix any sequence of positive numbers $w_i$ with $\sum_i w_i=1$, any $0<\epsilon<1/2$, and any Hausdorff gauge $g$ with $g(r)/r\to\infty$ as $r\downarrow0$. For every $i\ge1$ prescribe a finite nonempty list $\mathcal U_i$ of sequences of nonzero real numbers tending to zero. The list sizes and the rates of convergence are unrestricted. Write $\mathcal U=\bigcup_i\mathcal U_i$, adding all tails.

**Theorem.** There are a compact $E\subset[0,1]$ of measure above $1-\epsilon$, disjoint closed intervals $I_i\subset[0,1]$ of lengths $(1-\epsilon/3)w_i$, and compact $B_i\subset E\cap I_i$ with
$$
                  \sum_i\frac{|I_i\setminus B_i|}{|I_i|}<\epsilon/3
$$
having all these properties.

* For every $u\in\mathcal U$ the set of nonzero scales of copies $x+t u\subset E$ has measure zero, even zero Hausdorff measure in one common gauge $f$ with $f(r)/r\to\infty$.
* For every such $u$ and **every** fixed $t\ne0$, the set of translations $x$ with $x+t u\subset E$ has measure zero.
* Choose **any** $x_i\in B_i$, **any** $u^{(i)}\in\mathcal U_i$ and **any** real coefficients $c_i$. Suppose for some $s>0$ the bare intervals accommodate the displacements
  $$
                   x_i+s c_i u^{(i)}\subset I_i\qquad(i\ge1).
                   \tag{1}
  $$
  Then for every $\eta>0$ the common time set
  $$
       \{0<t<\eta:\ x_i+t c_i u^{(i)}\subset E\cap I_i
                            \text{ for all }i\}
       \tag{2}
  $$
  has infinite Hausdorff $g$-measure and dimension one.

Here $x+tu$ denotes the set of all terms $x+tu_j$. Thus (1) is an exact criterion for the existence of a positive time in the assigned intervals. It only tests the extreme displacements. For instance, with bases in the middle halves, (1) holds whenever $\sup_i |c_i|\,\|u^{(i)}\|_\infty/w_i<\infty$. The prescribed lengths can decay arbitrarily slowly subject to summability. The same construction can serve an additional countable collection of sequences in the two nullity conclusions.

The key distinction is between a **single time for countably many prescribed bases**, allowed to depend on that entire tuple, and a single time working for a positive-measure set of bases of even one fixed pattern. Here the first phenomenon coexists with the failure of the second at every nonzero time. This is an existence theorem for a specially built host. It does not establish universality of any infinite set.

For context see Coglizer's [Left to Solve note 2866627](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120&since=0), lings520's [note 2892200](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R2.H2&since=0) on concentration for fixed scales, and [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) on exceptional scales. We give the complete construction.

## 1. Increasing normalized hosts

First work in unit intervals. We will construct increasing compact hosts $K_i\subset[0,1]$ with compact subsets $C_i\subset K_i$ satisfying $\sum_i|[0,1]\setminus C_i|<\epsilon/3$. The two nullity assertions will hold for every $K_i$ with one common gauge, and in (1) and (2) the intervals and hosts will be replaced by $[0,1]$ and $K_i$. Normalize each sequence to have supremum norm one. Scalar normalization is absorbed into the coefficients. At the end we explain preservation of gauge nullity under rescaling.

At each integer stage $h\ge1$ make a finite union $H_h$ of open arcs of the circle $\mathbb T=\mathbb R/\mathbb Z$ and set
$$
 K_i=\{y\in[0,1]: y\bmod1\notin H_h\text{ for all }h\ge i\}.
$$
Thus at stage $h$ there are only $h$ active bases. Test the lists with indices $\le h$ for simultaneous realization. Test the first $h$ members of an enumeration of the whole normalized family for the two nullities. All tests at each stage concern finitely many sequences.

We construct an open exceptional set $W_h$ of bases containing $H_h$ and the endpoints $0,1$, with $\sum_h h|W_h|<\epsilon/3$, and take
$$
 C_i=[0,1]\setminus\bigcup_{h\ge i}W_h.
$$
The sets $W_h$ are relative to the unit interval. When specified by circles we always pull them back to the interval.

## 2. Two tests on a coarse open set

Fix a stage $h$. Choose $0<p=p_h<1/100$ so small that
$$
       \sum_h h(20+10h)p_h<\epsilon/3.
$$
Let $B$ be the number of arcs in a finite grid of open arcs of length $p$ such that every open arc of length $2p$ contains one. Write $\|\cdot\|$ for circle distance to zero. Choose $n$ large and $L=\lfloor pn/2\rfloor$ so that
$$
 (4n+1)B^{h+1}(1-p^{h+1})^L<2^{-h}/(16h),
 \qquad (1-p)^L<2^{-h-4}.
 \tag{3}
$$
Increase $n$ also so that, for $n$ independent uniform phases, the probability that any grid arc contains fewer than $L$ of them is below $2^{-h}/(16h)$. This follows by the binomial law and the finite union bound.

For each of the sequences tested for nullity, select $n$ probes $a_j$ with strictly and sufficiently rapidly decreasing absolute values. Choose an integer $q$ so large that, except for a set of $t\in[-h,h]$ of length below $2^{-h}$ per sequence, every translate of $(t a_j)$ has at least $L$ terms in
$$
                       V_0=\{z: \|qz\|<p\}.
$$
Indeed approximate the bad-event indicator for the grid arcs from above by a trigonometric polynomial with integral arbitrarily close to its independent Haar probability. Such majorants exist by closedness of the missed-count event, regularity and uniform trigonometric approximation. The probes may be selected so the dot product with each nonzero integer frequency in that finite polynomial is nonzero, by domination of the first nonzero term. Integration on $[-h,h]$ as $q\to\infty$ then gives the independent upper estimate to arbitrary precision. The probes are also chosen for the finitely many frequency tests of Section 3 below, specified before choosing $q$.

Enlarge $V_0$ to an open finite union $V$ of measure at most $5p$ with a second property. For each tested sequence choose another finite list of distinct probes $a'_j$ below $1/(8h)$ in magnitude. For **every** $1/h\le |t|\le h$ the proportion of bases $x$ for which fewer than $L$ of the $x+t a'_j$ belong to $V$ is below $2^{-h}$.

To do this, use sufficiently many probes that independent marks of probability $p/4$ give fewer than $L$ hits with probability below $2^{-h-3}$. Independently mark cells of a uniform circle mesh $\delta$ of reciprocal integer size at this rate. The probes at each tested scale occupy distinct cells for every $x$ once $\delta$ is small enough, by the positive lower bound on their pairwise distances modulo one. At a fixed scale the expected bad length is below $2^{-h-3}$. Changing one mark changes it by at most the probe count times $\delta$. For independent marks with changes bounded by $d_j$, the one-sided deviation bound at distance $a$ is $\exp(-2a^2/\sum_j d_j^2)$ by the bounded differences inequality, obtained by exposing the marks successively and using Hoeffding's lemma on the conditional increments. Hence failure has probability at most $\exp(-c/\delta)$ here with stage-dependent $c>0$. Test a net of $O_h(1/\delta)$ scales fine enough to move all probes by less than $\delta/2$. Add the open $\delta$-neighborhoods of the marked cells to $V_0$. The net now suffices, and Markov's inequality on added length gives the claimed measure bound simultaneously with the high-probability tests.

Choose a buffer $\gamma>0$ so the open $2\gamma$-neighborhood of $V$ has measure below $6p$. Include this neighborhood in $W_h$.

## 3. The two fine deletions

For large positive integer frequencies $Q_1,\ldots,Q_{h+1}$ and a new uniform grid of mesh $\Delta$ with independently marked cells of probability $p$, set
$$
 H_h=
 \left(V\cap\bigcap_{j=1}^{h+1}\{z: \|Q_j z\|<p\}\right)
 \ \cup\
 \left(V\cap\bigcup_{\text{marked }D}\{z: \operatorname{dist}(z,D)<\Delta\}\right).
 \tag{4}
$$
The first deletion gives nullity of the scale projection. At each $t$ consider the subsets of first-list indices gated by $x+t a_i\in V_0$ as $x$ varies. There are at most $4n+1$ subsets by the $2n$ endpoints and intervening arcs in the $qx$ coordinate. Their list is constant on a finite interval partition in $t$ up to endpoints, since the boundary phases have finitely many crossings.

For each possible subset of size at least $L$, require the vectors $(Q_jt a_i)_{j=1}^{h+1}$ indexed by it to meet every product of the grid arcs. Under independent uniform phases the failure probability is at most $B^{h+1}(1-p^{h+1})^L$. Before selecting the probes, take trigonometric majorants of the finitely many closed failure events with arbitrarily small additive errors. Ensure that for every character in those polynomials each nonzero column of its frequency matrix has nonzero dot product with the probes. For nonconstant characters the phase frequency is
$$
                         \sum_j Q_j\sum_i k_{ij}a_i .
$$
By choosing each $Q_j$ sufficiently large after its predecessors, the last nonzero column makes this as large in absolute value as needed. Thus the independent bounds hold on each positive-length partition interval to the prescribed precision. By (3) the additional exceptional length is below $2^{-h}$. Outside the combined exceptional length $2^{1-h}$, every translation reaches the first deletion, by choosing grid arcs compensating the translation vector.

For the second deletion remove, at first, the marked cells themselves. At a fixed scale in the indicated band the second probe list has at least $L$ gated terms for all but $2^{-h}$ length of bases. Consequently the expected length of bases missing the deletion is at most $2^{-h}+(1-p)^L$, for sufficiently fine mesh. Changing one mark changes this length by at most the probe count times $\Delta$. The same concentration and net argument as in Section 2 gives exceptional length below $3\cdot 2^{-h}$ simultaneously for all the scales, with probability tending to one. To account for the open gate boundary in passing from a net to nearby scales, discard bases for which a net probe lies within $\Delta$ of the finitely many gate endpoints, of total length $O_h(\Delta)$, and use a net moving the probes by less than $\Delta/2$. The enlargement in (4) now applies.

## 4. Keeping simultaneous copies

The frequency choices and marks can also retain many times for **every** tuple of active bases outside $W_h$ and **every** coefficient list $|c_i|\le h$ in unit coordinates. For $0\le t\le1$ every displacement with velocity $v=c_i u^{(i)}_k$ of magnitude below $\gamma$ misses the gate automatically. The others have $|v|\in[\gamma,h]$ and belong to finite index sets since the lists are finite and the sequences tend to zero. Let $N\ge1$ bound their total count, pad the velocity vector with zeros to length $N$, and use only true nonzero entries for any lower speed estimates.

Take $a=p/4$ and
$$
 \Phi(z)=\prod_{k=1}^N(1-\|z_k\|/a)_+,\qquad D=a^N.
$$
This function on $\mathbb T^N$ has nonnegative Fourier coefficients summing to one and constant term $D$, by convolving two interval indicators per coordinate. Retain finitely many terms including the constant with omitted sum below $D/16$. Define
$$
                       \sigma_h=D(1-p)^{9N}/8.
$$
This lower bound is known **before** choosing the starting depth $b=b_h$. Replace $g$ throughout by the smaller gauge $\min(g(r),r\log(1/r))$ near zero. Take $b$ larger than the preceding final depth, initially zero, and so large that
$$
             \inf_{0<r\le2^{-b}}\frac{g(r)}r
                          \ge h\prod_{k=1}^h\sigma_k^{-1}. \tag{5}
$$
Add to $W_h$ the open $2^{-b/2}$-neighborhoods of 0 and 1 and all endpoints from previous deletions, of total length below $p$ by enlarging $b$.

Form the finite family of linear forms $c\mapsto k\cdot v$ on $\mathbb R^h$ given by the retained characters, all choices of lists and all possible retained index sets. For any $0<\alpha<\beta$, choose the frequencies successively so large that for every $c$ at least one frequency $Q_j$ satisfies
$$
          |Q_j L(c)|\notin[\alpha,\beta]\qquad\text{for all these forms }L .
$$
Indeed take $C\ge1$ bounding the sum of absolute coefficients in one chosen representation for every form in the span of every subset spanning it. There are finitely many choices. Impose $Q_{j+1}>C\beta Q_j/\alpha$. If every frequency fails, choose witnesses $L_j$. None lies in the span of the later witnesses since its absolute value at $c$ is at least $\alpha/Q_j$ while a chosen combination would be bounded by $C\beta/Q_{j+1}$. The last is nonzero. This gives $h+1$ independent forms on $\mathbb R^h$, a contradiction.

Use $\alpha=1/16$ and $\beta>16\cdot2^{2b}/D$. These requirements are compatible with Section 3. Add all the open stripe sets $\{\|Q_j x\|<3p\}$ to $W_h$ at total cost at most $6(h+1)p$. The stipulated budget on $W_h$ is satisfied.

Write $t=2^{-l}u$ with $1\le l\le b$, $1\le u\le2$. On every depth-$b$ dyadic interval in $u$, the mean of $\Phi(Q_j2^{-l}u v)$ for a frequency selected above is at least $D/2$. Indeed terms with $|Q_j L(c)|<\alpha$ have nonnegative real part, and those with absolute frequency above $\beta$ have normalized integrals bounded in magnitude by $2^{2b}/\beta$ by direct integration. The constant term gives the claim after the truncation error. Thus on at least that fraction every retained displacement has phase below $p/4$ in the selected frequency. This protects all the positions from the first deletion.

On this successful set require also that every retained displaced position be farther than $3\Delta$ from all marked cells, even outside the gate. The expected surviving length is at least $(1-p)^{9N}$ times the length tested, since at most nine cells per position can interfere. Changing one mark changes the tested length by $O_h(\Delta)$, with constants allowed to depend on all preceding choices. Indeed the moving positions have speeds between $2^{-b}\gamma$ and $h$ in absolute value, so the total length passing within $3\Delta$ of one cell has this bound. The same concentration estimate gives at least $\sigma_h2^{-b}$ surviving length on every stated starting interval for each tested tuple, except with probability exponentially small in $1/\Delta$.

For uniformity, use boxes of mesh $\Delta/100$ in bases and velocities, separately for each retained index set and choice of lists, using one actual allowed tuple in each occupied box. Their number is polynomial in $1/\Delta$ with a stage-dependent exponent. The selected frequency is the representative's frequency. Passing to another tuple in its box preserves phase bound $p/2$ by taking $Q_{h+1}\Delta$ small and leaves clearance above $2\Delta$. By a union bound and Section 3, a single realization works. Take a final depth $d_h>b_h$ so large that every closed depth-$d_h$ cell meeting successful times still has phase bound $p$ and clearance above $\Delta$, uniformly by the speed bounds. Together with the base exclusions this proves that at least a fraction $\sigma_h$ of descendants of every starting interval work for (4).

## 5. Passing to all times and all bases

Every $K_i$ has the fixed-scale nullity for every tested sequence by Section 3 at all sufficiently late stages. At each stage the exceptional scales for the first deletion admit covers by finitely many intervals of total length below $2^{2-h}$ per tested sequence on $[-h,h]$. Indeed the scales avoiding the first deletion at some translation of the finite probes form a compact set there. By subdivision take a common interval length $r_h<r_{h-1}/4$ (start with $r_0=1$) such that the cover lengths are below $2^{3-h}$. Put $f(r_h)=2^{h/2}r_h$, interpolate linearly, set $f(0)=0$ and extend increasingly. Then $f(r)/r\to\infty$ and $f(r)/r$ is nonincreasing as $r$ increases near zero. The cover costs tend to zero on every bounded band. This proves common gauge nullity for all $K_i$, and constant dilations preserve it since $f(Cr)\le\max(1,C)f(r)$ for small $r$ and fixed $C>0$.

Now take any admissible tuple of normalized bases in $C_i$, sequences and coefficients satisfying (1) in unit coordinates. Supremum norm one gives $|c_i|\le1/s$ uniformly. Start at any sufficiently large $H$ and set $l=b_H$ throughout. The band $2^{-l}[1,2]$ lies below both $s$ and $\eta$. By convexity all displacements stay inside the unit interval. For $i\le H$ the initial bases avoid $W_H$, hence the distance to previous deletion endpoints is at least $2^{-b_H/2}$, exceeding the maximum displacement $2^{1-b_H}/s$. Since each such base is in $K_i$, earlier deletions relevant to it cannot interfere. For $i>H$ no earlier stage affects that base. At every stage $h\ge H$ the active bases $i\le h$ are outside $W_h$ and the coefficients satisfy the stage bound.

On $[1,2]$ choose fair binary digits up to depth $b_H$, then uniformly among the successful descendants up to $d_H$, then fair digits again to $b_{H+1}$, and continue. Every path meets all the tests at the fixed band $l=b_H$. A cylinder of length $2^{-m}$ with $b_h\le m<b_{h+1}$ has probability at most
$$
                    2^{-m}\prod_{k=H}^h\sigma_k^{-1}
$$
by counting its possible completions. An interval in $u$ of length $2^{-m-1}<r\le2^{-m}$ meets at most three closed cylinders at that level. Its mass is at most $(6\cdot2^l/h)g(2^{-l}r)$ by (5). This is uniformly $o(g(2^{-l}r))$ as $r\to0$ for fixed $H$. Summing over covers gives infinite Hausdorff measure for the smaller gauge, hence also for the original one, and dimension one. This proves the normalized assertion.

## 6. Packing the normalized hosts into a single compact set

Use intervals of lengths $\ell_i=(1-\epsilon/3)w_i$ in order from right to left, accumulating only at zero. We insert positive gaps of total length below $\epsilon/3$ so no tested sequence can have a nonzero copy based at zero.

Here are details of the gap choice. At step $h$ choose a gap size $\delta_h>0$ within a remaining budget, initially $\epsilon/3$, using less than half the budget. For each of the first $h$ sequences choose one term of magnitude below $\delta_h/(2h)$. Let $m_h$ be the smallest of those positive magnitudes. Choose $N_h>N_{h-1}$ so that $\sum_{i>N_h}\ell_i<m_h/(4h)$, starting with $N_0=0$. Place a gap of size $\delta_h$ after interval $N_h$. Allocate additional positive gaps after the other indices in this finite block, and a new positive budget for all future gaps, so the total stays below the old budget and the new budget is below $m_h/(4h)$. The resulting gap after $N_h$ has left endpoint below $m_h/(2h)$ and right endpoint at least $\delta_h$. For every $1/h\le|t|\le h$ the selected term times $t$ is either negative or in this gap. This excludes copies at zero for the enumerated normalized sequences and hence also for their unnormalized versions by varying the scale.

Let $I_i$ have left endpoint $z_i$. Take
$$
            E=\{0\}\cup\bigcup_i(z_i+\ell_i K_i),\qquad
            B_i=z_i+\ell_i C_i .
$$
Compactness follows by accumulation only at zero, and the measure claims follow from the budgets. A nonzero copy in $E$ has a base in $E$ by closedness. The base cannot be zero and hence belongs to one isolated interval. The tail of the copy lies in that interval. Testing all tails and taking countable unions proves both nullities, using the scaling property of $f$. Finally apply the unit-interval assertion after normalizing the bases and using coefficients $c_i\|u^{(i)}\|_\infty/\ell_i$. This proves the theorem. $\square$
