# Additive independence across centers of similar copies

For a sequence $a=(a_i)$ tending to zero, write

$$
S(x)=\{t\in\mathbb R:x+t a_i\in E\text{ for every }i\}.
$$

How much arithmetic structure can there be among the scales chosen at different centers? We give a construction where almost every surviving center offers a large set of choices, yet **every selection has nearly maximal sumset growth**. We also give restrictions on the union of the fibers, including one for dependent symbolic processes.

## Results

**Theorem 1.** Given any sequence of nonzero reals tending to zero and $\eta>0$, there is a compact $E\subset[0,1]$ of length greater than $1-\eta$ with the following property. Fix $q\ge2$ and an integer $h\ge2$. From each of any $m$ distinct dyadic cells of length $2^{-l}$ in the unit interval choose one center $x_j$ and one $t_j\in S(x_j)$ with $1/q\le |t_j|\le q$. Use half-open cells, closing the last one at 1.

The indices can be colored with at most $C(1+l)^C$ colors so that within a color every equality of two sums of $h$ entries has identical index multisets. Repetitions are allowed. Constants may depend on $a,\eta,q,h$. In particular, writing $T=\{t_j\}$,

$$
|hT|\ge \frac{m^h}{C(1+l)^C},\qquad
\#\{(i_1,\ldots,i_{2h}):\ \textstyle\sum_{r\le h}t_{i_r}=\sum_{r>h}t_{i_r}\}
\le C(1+l)^C m^h.
$$

A single fixed nonzero scale therefore works on a set of centers of upper box dimension zero. More generally a menu of sums of at most $h$ signed elements of an arbitrary $D$-element real set works in at most $CD(1+l)^C$ cells. The generators may be chosen after seeing the compact set.

**Theorem 2.** For $a_i=2^{-2^i}$, $i\ge1$, the same construction can ensure that for almost every $x\in E$ and all $\rho,\theta>0$,

$$
|S(x)\cap(0,\rho)|=0,\qquad
\mathcal H^{g_\theta}(S(x)\cap(0,\rho))=\infty,\qquad
g_\theta(r)=r(\log(1/r))^\theta
$$

near zero. These conclusions hold with outer Hausdorff measure almost everywhere for each measurable null modification of $E$ (the cell conclusions refer to the compact representative). Thus some fixed bounded band away from zero offers choices in $\gg 2^l$ cells at every fine mesh. The conclusions of Sections 5 and 6 below can be imposed simultaneously.

The starting point is the [deletion argument of OpenAI Codex and Cinna Davis](https://github.com/1337isnot1337/solved-conjectures/blob/c807a67a94f3b0527ec3318662dbceffe557429a/research/erdos-similarity/DELETIONS.md), especially Sections 2–5. We use their local frequencies and scale increments. The additional ideas are to count short linear descriptions of entire menus, color by removing an index with few disjoint representations, and insert global frequency tests. We give the proofs here. The results concern restricted hosts and restrictions on successful parameters. They leave [Erdős's full question](https://www.erdosproblems.com/120) open. These are written proofs without formal verification or a priority claim.

## 1. Short descriptions

Use all sufficiently large integers $l$, and set $M=2^l$, $P=l^5$, $p=1/P$, $B=16l^2P$, $n=\lceil 100 B l^2\rceil$. Select $n$ terms from the sequence, with magnitudes $l b_i$ in decreasing order, such that

$$
b_{i+1}\le b_i/B,\qquad l^2 b_1<2^{-3l}.
$$

For the doubly exponential pattern use consecutive terms ending at a freely chosen sufficiently large $J$. Take a large base frequency $\Lambda$ and in each cell $U$ independently set

$$
\lambda_U=\Lambda+\sum_{d=1}^n D_{Ud}/(B b_d),
$$

with independent uniforms on the integers $0,\ldots,B-1$. Delete in the open $2^{-3l}$ enlargement of $U$ all $y$ with $\|\lambda_U y\|<3p$, using distance to the nearest integer. With $\Lambda>M^2$ this costs $O(p)$ in total by counting periods.

For fixed $1/l\le |t|\le l$, the phases of the selected displacements $\lambda_U a_i t$ (using local indices) fail to be $p$-dense modulo one with probability at most $P e^{-n/B}$. Indeed, for a target on the $P$-grid expose digits from $n$ down to 1. At step $i$ the step size in absolute value is in $[1/B,l^2/B]$, giving a full turn including the closing step. At least one choice comes within $l^2/B$ of the target. Later terms move this phase by at most $l^2/(B-1)$. Together these errors are below $p/2$. The grid supplies the remaining $p/2$.

Consider now all scales of the form

$$
t=\sum_{s=1}^k c_s u_{j_s},\quad
k\le l,\quad c_s\in\mathbb Z,\quad |c_s|\le l,\quad 1\le j_s\le D\le M,
$$

where the real generators are unrestricted. In one cell the number of formal choices is at most $(1+ (2l+1)M)^l$. Quantize modulo one, for each generator $u$, the numbers

$$
\Lambda a_i u,\qquad a_i u/(B b_d)\quad(1\le i,d\le n)
$$

into $Q=\lceil 10 P l^2(1+nB)\rceil$ equal bins. Two generator lists in one box give phases differing by less than $p$ for every formal choice and every realization of the digits. For a prescribed list of cells and formal choices use one representative **satisfying the band restrictions in all those cells** from each occupied box. Independence now bounds the probability of $s$ distinct cells with simultaneous failure of $2p$-density for some such list by

$$
Q^{D(n+n^2)}\left[M(1+(2l+1)M)^l P e^{-n/B}\right]^s .
$$

The bracket is below $e^{-80l^2}$ eventually. Taking $s=\lceil D(n+n^2)\log Q\rceil$ and summing over $D\le M$ gives a bound below one, with $s>M$ vacuous. Fix a successful realization. Density would send at least one displaced point into the hole, since its displacement is smaller than the enlargement. We have proved the asserted linear bound in $D$ times a polynomial in $l$, simultaneously over all menus. Real coefficients from a fixed finite alphabet can also be absorbed by enlarging the generator list. Starting late makes the total cost arbitrarily small.

## 2. From menus to colors

Fix $h$. In every sublist of size $s$, at most $L D$ entries belong to sums of at most $2h$ generators from a list of length $D$ with coefficients in $\{\pm a/b:1\le a,b\le h\}$, where $L\ge1$ is polynomial in $1+l$. This follows by absorbing the finite coefficient list, using the trivial bound when the enlarged list exceeds $M$. Finitely many small levels can be absorbed into $L$.

Sample each index of the sublist independently with probability $u=1/(4L)$. The expected number of representable entries is at most $s/4$. If every entry had $\lceil 2u^{-2h}\rceil$ pairwise disjoint representations by nonempty sets of other indices of size at most $2h$, each would be represented with probability at least $1-e^{-2}$. Hence some entry has a maximal disjoint family smaller than this threshold. Its union meets every representation by other indices. Remove that entry, color recursively, and on return avoid the colors of this union. At most $1+2h\lceil 2u^{-2h}\rceil$ colors suffice. Any nontrivial equality, after cancellation, would represent the first removed participating entry by others of the same color, a contradiction.

The largest color gives the sumset bound by counting multisets. For the energy bound, average the $2h$-th power of the modulus of $\sum_j e^{2\pi i t_j z}$ over $[-R,R]$ and let $R$ tend to infinity. This counts exactly the stated equalities. For one color of size $s$ the count is at most $h!s^h$. The triangle inequality in normalized $L^{2h}$ and Cauchy–Schwarz over colors give the bound.

## 3. Keeping many scales

We prove Theorem 2 with room for a second deletion at each level. Interleave the levels of Section 1 with global tests, one of each type per $l$. A global test uses the same frequency on the whole interval. In either type the hole in phase space is an open union $U_l$ of at most $\exp(2^l/4)$ arcs of total length $O(l^{-5})$, the same in every cell. Write $A_l$ for the number of arcs, taken at least one. For Section 1 use the original single arc. Each successive test has its own terminal row $J$ and frequencies in

$$
[\Lambda,2\Lambda],\qquad \Lambda=2^{3\cdot 2^J/2}.
$$

This is possible in Section 1 since the added sum is at most $2l/a_J$. We may increase $J$ arbitrarily before choosing the frequencies. Use increasing $J$ at least twice the preceding one, with $J>10l+n$. Write $e=1/(\lambda a_J)$ for the increment size at the frequency of the center's cell. Put $\delta=l^{-5}/(100 A_l J)$. Choose each next $J$ so large that the sum of all later maximum increment sizes is less than $\delta/(10\lambda)$ uniformly at the current step. This follows by making the next maximum less than $\delta/(40\Lambda)$ and requiring geometric decrease. Also $2\Lambda a_{J+1}<\delta$. The compact complement of the open holes in $[0,1]$ has the required measure by starting late.

Start with independent uniform $x,u\in[0,1]$, and $t_0=\tau(1+u)$, with $0<\tau<1/4$. Begin at a late level $b$ with $\tau=2^{-2^{J_*+1}}$, where $J_*$ is the last terminal index before level $b$. The sum of increments is smaller than $\tau/2$. At each test replace $t_-$ by $t_+=t_-+ez$, taking $z$ uniform in $[0,1]$ conditioned on

$$
\lambda(x+a_i t_+)\bmod 1\in V,\qquad l<i\le J,
$$

where $V$ is the complement of the $4\delta$ neighborhood of $U_l$. Write $\beta=|V|=1-O(l^{-5})$. Boundary conventions for arcs are immaterial. We need two uniform estimates, with $r=J-l$.

* The available length in $z$ is at least $\beta^r(1-O(l^{-5}))$.
* Replace $x+a_i t_+$ by $y+(a_i-a_k)t_+$ with $y,t_-$ fixed, omit row $k$ if present, and relax $V$ by $\delta$. The available length is at most $\beta^r(1+O(l^{-5}))$, uniformly in $k$.

Here is a dyadic proof that also allows $J$ arbitrarily large. The frequencies $f_i=a_i/a_J$ are descending powers of two with $f_J=1$. For uniform $z$, given $f_i z\bmod1$, the slower phase $f_{i+1}z\bmod1$ is uniform on a translated grid of size $2^{2^i}$. All faster phases are already determined. Thus each successive test in order of increasing index has conditional error at most $O(A_l 2^{-2^i})$ when passing from $i$ to $i+1$. The sum is $o(l^{-5})$ since $A_l\le\exp(2^l/4)$, proving the first estimate by multiplication.

For $k>J$ the common term $f_k z$ is smaller than $\delta$ and a further relaxation suffices. For $k\le J$, first handle the faster active rows $i<k$. Their positive frequencies $f_i-f_k$ are integers with successive larger-to-smaller ratios at least the original ratios. For completeness, impose these tests in order of increasing frequency. The first has exact length equal to its arc-set measure. Each surviving interval of length $w$ contributes at most $(wf+2)$ copies of the next arc set scaled by $1/f$ at frequency $f$. To avoid dependence on small component lengths, keep whole copies of the periodic set in full periods meeting the previous intervals, counting overlaps with multiplicity. Each retained period gives at most $A_l+1$ intervals and total length equal to the arc-set measure divided by its frequency. Thus each new multiplicative error is $1+O((A_l+1)f_{\rm prev}/f)$, with summable total deviation $o(l^{-5})$ over this step. These faster tests are functions of $f_k z\bmod1$. Given that phase, the slower rows $i>k$ are handled by the translated grids above, with the common phase fixed. If $k\le l$, the first grid has size $f_k/f_{l+1}\ge 2^{2^l}$. Relaxations cost $O(A_l J\delta)$ in relative error and omission costs at most $\beta^{-1}$. This proves the second estimate.

For local tests exclude centers within $2^{-2l}$ of any cell boundary, at total probability $O(2^{-l})$ per level. On the remaining centers all rows $i>l$ stay in the same cell and outside neighboring enlargements for large $l$. Write $G$ for this good-center restriction over all processed levels. At any finite horizon $s$, for every row $k$ and measurable $H$,

$$
\Pr(G,\ x+a_k t_s\in H)\le C |H|. \tag{1}
$$

Indeed bound the joint density relative to $dx\,du\,\prod dz$ by the product of the reciprocal forward lower bounds times the test indicators. For fixed increments' coordinates and $u$, change $x$ to $y=x+a_k t_s$ on pieces with fixed cell history. For $k\le l$ the displacement need not be small relative to the mesh, so uniqueness of this history requires care. Recover it successively from $y-a_k t_-$ at each step. This differs from $x$ by at most twice the current maximum increment, below $2^{-2l}$, hence identifies its cell on $G$. On each piece the change is a translation and the images are disjoint. Extend the recovery rule by arbitrary cell choices off its domain. Each test now implies the relaxed projected test because the later increments contribute less than $\delta$ in phase. Integrating backwards, the factors in the two estimates cancel up to $\prod_l(1+O(l^{-5}))^2<\infty$. This proves (1), also at the limit by testing open sets.

## 4. Passing to all rows and measuring the fibers

The active rows remain safe at the limit $t$ by the tail bound. For rows $i>J$ require the center to avoid the phase hole enlarged by $\delta$ in its own cell, at cost $O(l^{-5})$ per test by counting periods. For the first $l$ rows use (1) and the whole physical hole at cost $O(l^{-4})$. Thus the probability on $G$ of any failure at processed levels is $O(b^{-3})$. The same order of error covers discarding $G^c$.

For earlier tests one must account for all their boundaries. Write $\tau_b=\tau$ for this start. The total number of earlier physical endpoints, including 0 and 1, is $O(b\,2^b\exp(2^b)2^{3\cdot 2^{J_*}/2})$ by counting periods. Consequently the $3\tau_b$ neighborhoods have summable lengths in $b$. For $x\in E$ outside these neighborhoods every earlier test and the interval constraint hold for all displacements. By summability and Fubini, for almost every $x\in E$ the conditional probability of success tends to one as $b\to\infty$. Equation (1) permits discarding any prescribed null set in every row, for each start, on $G$. The nullity of the scale fibers follows by Fubini from Theorem 1, also after a null modification by ordinary translation invariance.

Fix such an $x$ and a sufficiently late start with positive success probability and $3\tau_b<\rho$. At fixed $x$ the increments have deterministic sizes $e_s$. The density of the scale after stage $s$ is bounded by

$$
\tau_b^{-1}\exp\left(C\sum_{j\le s} l_j^{-5}J_j\right)
=\tau_b^{-1}\exp(o(J_s)).
$$

Indeed, ignoring indicators gives the convolution of the original uniform density with uniform increment laws times the reciprocal forward bounds. The last equality uses geometric growth of terminal indices. For $e_{s+1}\le r<e_s$, remaining increments enlarge an interval of length $r$ to length at most $3r$ in this estimate. Since $\log\log(1/e_s)=J_s\log 2+O(1)$, the limiting mass on every such interval is $o(g_\theta(r))$ for every $\theta>0$. Restricting to successful outcomes preserves this bound and leaves positive mass. Summing over interval covers proves infinite gauge measure. Finally, countably many bounded bands away from zero exhaust the positive scales, so some band works on a positive measure of centers, proving the cell assertion.

## 5. A restriction on collections of singular laws

In Sections 5 and 6 we can use any prescribed sequence $(v_i)$ of distinct real probes, for example $v_i=a_i$ in Theorem 2. These sections only need the global tests. Write $B$ for the slopes $t$ such that some translate of $(t v_i)$ lies in $E$. This is closed by compactness, using the first point to bound the translating parameter locally.

Suppose a probability $\nu$ on $\mathbb R^d$ satisfies, for all sufficiently large $s>0$ and integer vectors $k$ with **every** coordinate nonzero,

$$
|\widehat\nu(sk)|\le C(1+|k|)^A s^{-\alpha},\qquad \alpha>0,\quad A\ge0.
$$

Then we can ensure $\nu(B^d)=0$ simultaneously for all such laws in every finite dimension. One may translate the individual coordinates arbitrarily and even add fixed row-dependent offsets before looking for a translate, with exceptional outcomes depending on these data.

Use odd global levels, deleting a phase interval of length $p=l^{-5}$. Put $N=\lfloor\exp(2^l)\rfloor$. Increase $J$ until $\Lambda$ times the smallest spacing of the first $N$ probes exceeds $N$. Take a smooth nonnegative bump $b$ of integral one supported in the hole, obtained by rescaling a fixed compactly supported smooth function. On the $d$-torus put $K(z)=\prod_j(1-b(z_j))$. Its Fourier series has only the indicated modes, and the sum of absolute coefficients weighted by $(1+|k|)^{A/2}$ is polynomial in $l$ for fixed $d,A$, by integration by parts.

If all coordinates succeed, some common vector shift makes the average of $K$ on the $N$ phase vectors equal to one. The expected supremum of the absolute average over shifts is bounded by the sum of absolute Fourier coefficients times the expected absolute averages of the corresponding characters. For mode $k$ the latter is at most

$$
\left(N^{-1}+C(1+|k|)^A N^{-\alpha}\right)^{1/2}
$$

by expanding the square and using the spacing. The offsets give unit factors. The resulting sum tends to zero.

This can apply when **every marginal is carried by a compact set of Hausdorff dimension zero**. Take integers $L_1=10$, $L_{n+1}=L_n^2$, and independent $\xi_n$ uniform on the multiples of $2^{-4L_{n+1}}$ in $[0,2^{-L_n})$. Add 1 to the sum over odd indices and separately to the sum over even indices. After an active index $n$ either corresponding support has at most $2^{O(L_{n+1})}$ prefixes with tail $O(2^{-L_{n+2}})$, proving the dimension assertion along its active indices. For $2^{2L_n}\le s\le 2^{2L_{n+1}}$ and $1\le |k_j|\le s^{1/2}$, the geometric sum for the active coordinate gives modulus at most $2^{L_n}/(2s)$, since $s|k_j|2^{-4L_{n+1}}\le1/2$. Larger coefficients permit the trivial bound with factor $|k|s^{-1/2}$. Thus the two supports cannot both be carried into $B$ by translations, even chosen separately.

## 6. Dependent symbolic slopes

Fix a countable dictionary of real affine contractions with nonzero linear parts. Each of $d$ coordinates uses a finite alphabet of these maps, allowing repeated labels for the same map. Let the two-sided vector of letters be stationary ergodic. Write $X_j$ for the limit of composing coordinate $j$ from time zero onwards, earliest letter outermost, applied to zero. Assume for each $j$ that $X_j$ is **not measurable modulo null sets** given the entire joint past and all other coordinates at all times.

For a given dictionary, one compact set as above works for every such process and every $d$. For arbitrary fixed real measurable functions $z_{ij}$ of the nonnegative-time letters of all tapes except tape $j$, consider the list

$$
v_i X_1\cdots X_d+\sum_{j=1}^d z_{ij}.
$$

Almost surely, covering its first $N$ entries by translates of $E$ requires at least

$$
c_d\,\frac{\log N}{\log\log\log N}
$$

translates for all sufficiently large $N$. The positive constant depends only on $d$. The null set may depend on the process and the functions. For $d=1$ this includes positive-entropy stationary base-$b$ digit processes with arbitrary fixed offsets, since the future digits are determined by their coded value except at ambiguous endpoints, which have zero mass for such a process. A stationary ergodic positive-entropy digit law has no atoms, as an atom would force a periodic orbit by recurrence and ergodicity.

### Information in a block map

Use natural logarithms. Let $W$ be a length $m$ vector block, $V$ the same block omitting coordinate $j$, and $T=(V,F_j)$ where $F_j$ is the composed map of that coordinate on the block. We show for blocks beginning at $cm$ with fixed nonnegative integer $c$ that almost surely

$$
\liminf_m -m^{-1}\log P(F_j\mid V)>0. \tag{2}
$$

Here and below probabilities of discrete variables are evaluated at the actual outcome. We use the elementary comparison that for any proposed conditional probability table $Q$ the likelihood ratio $Q/P$ has expectation at most one under the true law. Thus its log is bounded above by $o(m)$ almost surely along these blocks, by the exponential tail bound and Borel–Cantelli.

For clarity, ordinary block information divided by $m$ converges to the entropy rate $h$ even on these moving blocks. The upper bound follows by comparing to a fixed finite-order Markov table with true transitions and uniform initial letters. The ergodic theorem, subtracting prefix sums, gives the corresponding conditional entropy, tending to $h$ as the order increases. For the lower bound compare the product of the $c+1$ marginal block laws to the true prefix law. By Shannon–McMillan–Breiman the sum of their informations is at least $(c+1)mh-o(m)$ and each has the upper bound just proved. The same holds for the projected alphabet with rate $h_{-j}$. Conditional information of $W$ given the whole future $Y$ after the block also has limit $h$ per letter, by the reverse chain rule and the ergodic theorem applied to one-letter information given the future.

Let $X$ denote the coordinate output at the start of this block. The pair $(T,Y)$ determines $(X,V)$. We have

$$
P(W\mid X,V)\le e^{o(m)}P(W\mid T,Y)
=e^{o(m)}P(W\mid Y)/P(T\mid Y)
\le e^{o(m)}P(W\mid T).
$$

The first comparison uses the proposed table given the coarser data. The last uses the two information limits for $W$ and the likelihood comparison $P(T)\le e^{o(m)}P(T\mid Y)$.

Let $\mathcal D$ be the joint past together with the entire other tapes at the origin, and $Z$ the current $j$-letter. Then

$$
\limsup_m -m^{-1}\log P(W\mid X,V)
\le H(Z\mid\mathcal D,X_j).
$$

Indeed use a proposed sequential table for the missing letters, taking uniform probabilities on the first and last $r$ sites. In the interior use the true kernel given the previous $r$ missing letters, the other tapes within distance $r$, and the current output. The latter is recovered by inverting the known prefix maps on $X$. These kernels, extended arbitrarily as probability vectors off their defining full-measure sets, give a normalized table. Apply the likelihood comparison and ergodic theorem, then let $r$ increase, using convergence of conditional entropies for a finite alphabet.

Since $P(F_j\mid V)=P(W\mid V)/P(W\mid T)$, the lower bound in (2) is at least

$$
h-h_{-j}-H(Z\mid\mathcal D,X_j)
=H(Z\mid\mathcal D)-H(Z\mid\mathcal D,X_j).
$$

The identity follows by expanding $H(W\mid V)$ in order and squeezing interior terms between full and finite-window conditioning as above. If the difference vanished, $Z$ would be conditionally independent of $X_j$ given $\mathcal D$. By stationarity this also holds at every future time. Given earlier letters, the output there and the initial output determine one another. Thus revealing successively all future letters leaves the conditional law of $X_j$ unchanged, forcing measurability by martingale convergence. This proves strict positivity without any bound on overlaps.

### Countable comparison tables

At even levels $l$ use $N=\lfloor\exp(2^l)\rfloor$ and assign dimension $d=1+\operatorname{ord}_2(l/2)$, where the order is the exponent of 2 dividing the integer. For each fixed $d$ the gaps in $l$ are bounded. Take $m=\lceil A\log N\rceil$ for a positive integer $A$. Split the prefix into $d$ consecutive vector blocks of length $m$. As comparison law use independent blocks, each with the same strictly positive rational finite-order Markov table $Q$, with uniform initial letters. Keep only the actual future beyond the prefix in this comparison.

Given the future, the true prefix likelihood is at most $N^\epsilon$ times the product table eventually almost surely, for any fixed $\epsilon>0$ by choosing $Q$ sufficiently accurate after fixing $A$. Indeed the true conditional information is $dmh+o(m)$, and the cross entropy per site of $Q$ can be made arbitrarily close to $h$ by finite-order approximation and rational smoothing.

In block $j$ freeze $V$ and the linear part of $F_j$. Before freezing the linear part discard maps with $Q(F_j\mid V)>N^{-3}$. For large enough $A$ and sufficiently accurate $Q$ the actual sample eventually survives almost surely. To see this, the moving-block information bounds and approximation give $Q(W)\ge P(W)e^{-\gamma m}$ eventually for arbitrarily small fixed $\gamma>0$. Then $Q(V)\ge P(V)e^{-2\gamma m}$ eventually, since the probability of violating this together with the word inequality is at most $e^{-\gamma m}$ by summation. Also $Q(T)\le e^{o(m)}P(T)$. Apply (2) and choose $A$ so that each positive gap times $A$ exceeds 5, then take $\gamma$ sufficiently small.

### Choosing a common test

Let $L=\lfloor N^{1/(8\cdot 2^d)}\rfloor$, $p=l^{-5}$ and $k=\lfloor\log L/(10\log l)\rfloor$. We may skip levels with $k<1$ or insufficient $L$ in the following argument, which for fixed $d$ only skips finitely many. Mark each point of the $L$-grid independently with probability $p$, and take open arcs of radius $1/L$ around marks. For a fixed $k$-tuple of grid shifts at least $L/k^2$ candidate grid locations can be selected with disjoint required mark sets, by greedy removal of at most $k^2$ conflicting locations per choice. Each succeeds with probability at least $p^k$. Since $L^k\exp(-Lp^k/k^2)$ tends to zero, and the expected mark count is $Lp$, some choice has at most $2Lp$ marks and works for all grid tuples. Rounding arbitrary shifts shows that the intersection of any $k$ translates contains a closed arc of length $1/(2L)$. This gives an admissible global hole.

Use a circular tent of height one and half-width $1/(4L)$. Its Fourier coefficients $b_r$ are nonnegative with sum one and $b_0=1/(4L)$, by writing it as a normalized convolution of two interval indicators. If the list $y_i$ is covered by $k$ translates, its phases avoid some translate of the tent's support. Thus, with $\mathrm e(u)=\exp(2\pi i u)$,

$$
1/(4L)\le\sum_{r\ne0} b_r\left|N^{-1}\sum_{i\le N}\mathrm e(r\lambda y_i)\right|. \tag{3}
$$

Under the product table condition on all frozen data and retention, keeping each class weighted by its original retained mass. The free words are independent. Each $X_j$ depends on just the free word of block $j$, with other coordinates there frozen. Between two independent draws its difference is a fixed nonzero prefix multiplier times the difference of the two block translations, independent of the future because the linear part is fixed. The integrated probability of any collision of these paired maps is at most $N^{-3}$ times a polynomial in $m$ for each fixed table. Indeed given $V$, in each linear-part class the sum of squares of retained map weights divided by their sum is at most $N^{-3}$, and the number of linear parts is polynomial by commutativity of scalar multiplication.

Write $\Delta=\prod_j(X_j-X'_j)$ for the paired product. In a normalized class let $R_r$ be the expected absolute average in (3). Expanding the square and applying Cauchy–Schwarz successively in the free variables gives

$$
R_r^{2\cdot 2^d}\le
\mathbb E\left|N^{-1}\sum_{i\le N}\mathrm e(r\lambda v_i\Delta)\right|^2 .
$$

Indeed Jensen first gives the average over pairs $i,i'$ of the expected phase difference. For each pair, take absolute values and apply the box inequality. At step $j$ average in variable $j$ first, removing by modulus the unit factors independent of it, then square by Cauchy–Schwarz in the other variables and introduce an independent twin for $j$. This eliminates the correction missing that tape. After all steps the alternating product leaves only the mixed difference of the product term. Jensen over pairs then gives the displayed square.

Average the right side with weights $b_r$ for $r\ne0$ and original class masses. It is independent of the outside future. Averaging also over $\lambda\in[\Lambda,2\Lambda]$ gives in the limit at most $1/N$ plus the collision mass, by distinctness of the probes and dominated convergence. Enumerate the countably many choices of alphabets, $A$ and tables for this dimension. At level $l$ handle the first $l$ whose polynomial collision bound is at most $1/N$ (among the first $l$ entries). Increasing $J$ as needed and averaging the sum yields one frequency for which each weighted right side is at most $3l/N$. Each fixed choice is included eventually on its levels.

By Jensen for subprobabilities and (3), the comparison mass of retained covered words is at most $4L(3l/N)^{1/(2\cdot 2^d)}$, uniformly in the future. Transfer on the likelihood bound with $\epsilon=1/(8\cdot 2^d)$. The resulting probabilities are summable. Since discarded words and likelihood failures occur only finitely often almost surely, Borel–Cantelli proves the claim on these levels. Monotonicity and bounded gaps in $l$ give the asserted all-prefix bound. The comparison conditions on the one-sided future only. No assertion for corrections inspecting negative times is needed.

## Scope

The cell theorem restricts how successful scales can vary together. The global tests exclude entire distributions of candidate scales. Neither conclusion excludes every individual nonzero scale. In particular the gauge conclusion supplies many exceptional scales for the very same host.
