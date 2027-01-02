# Repeated Cantor summands without a summability assumption

## Statement

Enumerate the vertices of the rooted binary tree in any order putting parents before children. At the $j$th vertex a right turn contributes $r_j$ and a left turn contributes zero. Write $C_0$ for the set of all infinite path values. Suppose only that
$$
 r_j>0,\qquad r_{j+1}/r_j\longrightarrow 0.
$$

**Theorem.** For every finite list of real coefficients $a_1,\ldots,a_h$, every positive Lebesgue measure set $E\subset\mathbb R$ measurable for Lebesgue measure, and every $\varepsilon>0$, there is an increasing $C^1$ diffeomorphism $f$ of the line and a number $\lambda>0$ with
$$
 S=\sum_{\nu=1}^h a_\nu C_0,\qquad
 f(S)\subset E,\quad f'|_S=\lambda,\quad
 \sup_{\mathbb R}|f'/\lambda-1|<\varepsilon .
$$
All summands may use the very same tree. The same map works simultaneously for any **finite family** of such sums, by concatenating coefficient lists and using $0\in C_0$. The proof also works with a fixed finite forest in a single enumeration, taking $C_0$ to be the union of its path sets.

This answers the question in [Okechukwu, *Cantor sums in sets of positive measure*, §6.2](https://hexagonmath.org/pdf/2701.00776v1#page=19), including $C_0-C_0$ at ratios $1/(j+4)$. It concerns a map applied to the sum as a whole. Separate maps on the summands face the obstruction in [Ganz, *The two-summand case of the Erdős similarity conjecture with independent dilations*](https://hexagonmath.org/2612.05234v1).

We build on the prefix correction, integer labels and probabilistic placement arguments of Okechukwu §§2–5. The main point is an integral inequality with **zero loss at each split** for repeated summands with cancellations. The tests distinguish signs. At each budget we enlarge sets of failures at every demand threshold. The increase in mass pays for the ends of all runs on which a minimal demand is active, even if the representative failing state changes along the run.

## 1. Encoding and cancellation

We can take $0<\varepsilon<1$ and omit the trivial all-zero case. Choose $\beta\in\mathbb R^d$ with rationally independent coordinates and $c_\nu\in\mathbb Z^d$ with $a_\nu=\beta\cdot c_\nu$, by clearing denominators in a rational basis. Put $K=6\sum_\nu\|c_\nu\|_1$ and $H=K/2$. By a positive rescaling of the source assume the alphabet
$$
 D=\{\beta\cdot l:l\in\mathbb Z^d,\ \|l\|_1\le K\}
$$
lies in $[-1,1]$. Write $A=|D|$ and let $\omega>0$ be its minimum spacing. Positive affine changes of source and target preserve the conclusion by adjusting $\lambda$.

A cut after $J$ splits leaves finitely many frontier vertices. A state assigns integer vectors $m_u$ to them, summing to zero with $\sum_u\|m_u\|_1\le K$. Its budget is $b=(K-\sum_u\|m_u\|_1)/2$, an integer between zero and $H$. At a split of a vertex labeled $m$, replace it by $m-l,l$ on the left and right, allowing every $l$ preserving the constraints. The digit is $\beta\cdot l$, contributing $(\beta\cdot l)r_j$. It determines the transition uniquely. The budget cannot increase. Call the choice central when the budget stays constant, equivalently when each coordinate of $l$ is between zero and the corresponding coordinate of $m$. Every other allowed choice is outer. Zero is central.

For some $\sigma\in(0,1]$ and every sufficiently large $J$ there is a finite $\sigma r_J$-separated set $R_J$ of bounded prefixes such that every point of $S$ has a representation by a prefix in $R_J$ and subsequent digits from the zero state. Here are details. Let $Q_J$ be the ordinary prefixes through $J$ and $T_J$ the ordinary tails, with all $h$ paths allowed. Differences of two ordinary sums have digit sequences from a finite alphabet and form a compact family of sequences by continuity of the digit maps on path space. With $\mu$ the least separation of its possible digit values, choose $m_0$ so late that a first disagreement at $k>m_0$ gives a value difference at least $\mu r_k/2$ by the tail bound. Partition by the first $m_0$ digits. Each class has compact value set, so classes omitting zero are uniformly separated from zero. Thus a difference of prefixes of magnitude below $\sigma r_J$, with $\sigma=\min(1,\mu/2)$, lies for large $J$ in a class containing a representation of zero. Indeed extend the prefixes by all left turns. The representation of zero agrees through $J$, since lengths are eventually decreasing. Its negative tail gives that prefix difference in $T_J-T_J$. Taking a maximal separated subset yields
$$
 S\subset R_J+T_J+T_J-T_J.
$$
To implement the three tails, use paths of weights $c_\nu,c_\nu,-c_\nu$ and add an opposite weight following left turns forever from each corresponding starting vertex. The total norm is at most $K$. The labels formed by summing weights at each vertex start at zero and give exactly the desired digits.

## 2. A count on an interval

Fix integer step intervals $[d,D']$ between consecutive letters of $D$, with $1\le d<D'$ and sum of upper ends at most $B$, where $B\ge2$ is integral. Between nonconsecutive letters add the intervening intervals. Each step in the resulting interval can be subdivided into admissible steps.

Let ordered lists of available sites be subsets of a finite consecutive run $J\subset\mathbb Z$, one list for each letter of a subalphabet. Suppose there is no placement with consecutive differences in the prescribed intervals. Write $L_z$ for the number of lists omitting $z$, and $S_0=\#\{z\in J:L_z=0\}$. Then
$$
 \sum_{z\in J}(L_z-1)_+\ \ge (1+1/B)S_0-B.                 \tag{1}
$$
Indeed start with the first list, and at each step replace the reachable set $P$ by $P+[d,D']$ intersected with the next list. If the expanded set has $c$ runs, its gain in size before intersection is at least $c(D'-d)$ by counting the contributors to each run from their extreme positions. At most $D'$ sites spill past the right endpoint. At most $dc$ sites of $P$ lie outside the expansion, since $P$ lies in the expansion shifted by $-d$. Each site present in all lists disappears in this fashion at least once. Thus cumulative expansion is at least $S_0/B$. Since the final reachable set is empty, total omissions are at least $|J|+S_0/B-B$, proving (1).

## 3. Moving placements

At every step of a finite block choose a mesh $s>0$, possibly different at each step. A state at $x$ may assign each allowed digit one site $x+is$ with
$$
 -B\le i\le M+B
$$
in increasing order with the steps above. Each successor must succeed at its assigned position. At the end success means membership in a measurable target $G$. The integer $M$ will depend only on the alphabet, $K$ and $B$. Failure sets are measurable by finite recursion.

**Block lemma.** There are $M$ and $c>0$ independent of block length and mesh sizes such that if a specified initial state fails throughout a bounded interval $Q$, then
$$
 \left|\left(Q+[-B,M+B]\sum_j s_j\right)\setminus G\right|\ \ge c|Q| .       \tag{2}
$$
Interval multiplication here means dilation by the indicated positive number.

For the proof demand at a vertex the vector
$$
 w(m)=(m_1^+,m_1^-,\ldots,m_d^+,m_d^-),
$$
using nonnegative positive and negative parts. This demand determines the signed label. Take independent geometric random thresholds for all coordinates at all vertices, with $\Pr(Z\ge t)=p^t$ for nonnegative integers $t$, where $p=1/(2BA^2)$. A state passes if the thresholds dominate the demands. Its probability is at least $p^K$. At a central split the two new demands sum coordinatewise to the old one.

For a family $\mathcal F$ of failing states let $b$ be its minimum budget and define
$$
 W(\mathcal F)=\alpha^b\Pr(\text{some member of budget }b\text{ passes}),
 \qquad \alpha=p^K/(4B+4).
$$
An empty family has budget $\infty$ and weight zero. Positive weights lie in $[c,1]$ for $c=\alpha^H p^K$. The use of a minimum budget is important when insertions of outer digits are needed.

Consider one step on a lattice $x_0+s\mathbb Z$. Restrict the before-failure families $F_n$ to finitely many starting indices by setting them empty elsewhere. Denote the actual after-failure families by $G_z$ and set
$$
 U_z=\bigcup_{z-M\le n\le z} F_n,\quad
 \beta_z=\min b(U_z),\quad \gamma_z=\min b(G_z).
$$
Here $\min b$ means the minimum over the family. Let $I$ be the finite set of starting indices and $I'=I+[-B,M+B]_{\mathbb Z}$. We prove
$$
 \sum_{n\in I} W(F_n)\le \sum_{z\in I'} W(G_z).                        \tag{3}
$$

Condition on the thresholds at all unchanged vertices, using the same values throughout the lattice on both sides. A bar on $W$ denotes the conditional weight, keeping the minimum budget defined **before** conditioning. All expectations below are over the unchanged thresholds unless specified otherwise.

### Expansion pays for runs

For $0\le b\le H$, put $L_b=\{n : \min b(F_n)\le b\}$ and $L_{-1}=\varnothing$. For $w$ in the finite grid $\mathcal D=\{0,\ldots,K\}^{2d}$ put
$$
 T_{b,w}=L_{b-1}\ \cup\ \{n : \min b(F_n)=b,\ 
 \text{some budget-}b\text{ member passes unchanged tests and demands at most }w\}.
$$
Write $V^+=V+[0,M]_{\mathbb Z}$ and $r(V)$ for the number of nonempty runs. The analogous sets for $U$ are precisely $L_b^+$ and $T_{b,w}^+$. Indeed a strictly lower budget makes every threshold eligible, regardless of the tests.

Let $N=(H+1)(1+|\mathcal D|)$ and
$$
 R=\sum_b r(L_b^+)+\sum_{b,w} r(T_{b,w}^+).
$$
For a positive constant $\delta$ independent of $M$ we have
$$
 \sum_z [W(U_z)-W(F_z)]\ \ge\ \delta M\,\mathbb E R .                    \tag{4}
$$
To see this, count at each site the sets among the $N$ tests whose indicator increases on expansion. If the minimum budget drops, the unconditional weight gain is at least $\alpha^H(p^K-\alpha)$, and at most $N$ indicators can increase. If the minimum is unchanged and finite, only the threshold sets at that budget can increase. Each new threshold $w$ contributes at least $\alpha^H(1-p)^{2d}p^{2dK}$ to the conditional gain, by considering the disjoint outcomes where the splitting vertex has threshold exactly $w$. If both families are empty there is no increase. Thus one can take
$$
 \delta=\alpha^H\min\{(p^K-\alpha)/N,\ (1-p)^{2d}p^{2dK}\}.
$$
Sum and use $|V^+|-|V|\ge M r(V^+)$ for finite $V$, since each run extends $M$ sites beyond its last generator.

### Comparison with the child tests

Call $z$ active if $\beta_z<\infty$. Call an active $z$ dangerous if $\gamma_y<\beta_z$ for some $|y-z|\le B$. All such $y$ are in $I'$. At an active site, set $b=\beta_z$ and take the minimal $w$ in the coordinate order with $z\in T^+_{b,w}$. These are the minimal actual demands of eligible budget-$b$ states after the unchanged tests. There are at most $A$ of them. If none exist the conditional weight is zero. For each $b,w$ the sites where $w$ is minimal at budget $b$ form the set
$$
 J_{b,w}=T_{b,w}^+\setminus\Big(L_{b-1}^+\cup\bigcup_{u<w}T_{b,u}^+\Big),
$$
with $u<w$ meaning strictly smaller in the partial order. Each subtraction increases the number of runs by at most the number of runs removed, so $\sum_{b,w}r(J_{b,w})\le NR$.

At a site $z$ in this set, the signed label $m$ giving $w$ is fixed. For its central digits declare a digit missing if **any** eligible state of budget $b$ and label $m$ passing the unchanged tests has a failing successor for that digit at $z$. Here we range over all before-states with those labels and budget, whether or not failing at a particular starting position. At dangerous sites declare every central digit missing. Let $L_z(w)$ count the missing central digits.

On each run of $J_{b,w}$ these central lists admit no placement. In fact, suppose the first central digit could be placed at $z$ as part of a placement on the run. A state causing the demand $w$ fails at some $n\in[z-M,z]$ and passes the unchanged tests. All its central successors fit at their assigned positions, since their digits are present. Insert the outer digits by subdividing the steps between central digits and extending on both ends. They are within $B$ sites of $z$ and hence lie in $[n-B,n+M+B]$. As $z$ is not dangerous, no state of strictly smaller budget fails there or anywhere within $B$ sites. Thus all inserted successors fit too, a contradiction. This argument uses a common signed label on the run, without requiring a common state.

For fixed unchanged thresholds and each active $z$ take the union of the two-child demand events for all missing central digits of all minimal $w$ at that site. Denote its probability times $\alpha^{\beta_z}$ by $V_z$, zero at inactive sites. On nondangerous active sites $V_z\le\overline W(G_z)$. Indeed each event comes from a failing successor of budget $\beta_z$ passing the unchanged tests, and the child minimum cannot be lower.

We claim
$$
 \sum_z V_z\ \ge\ \sum_z\overline W(U_z)-BNR .                         \tag{5}
$$
At a site choose one missing central digit for each $w$ having one. The union of their two-child tests has probability at least that of the corresponding single-vertex tests. To prove this, replace each pair of independent coordinate tests by one geometric test on their sum. Conditional on all other coordinates, before replacement the union probability is at least the maximum individual probability among surviving pairs. After replacement it equals that maximum by nesting, since a central pair has total demand $w$.

Removing those $w$ with no missing digit costs at most $\sum_{L_z(w)=0}p^{\|w\|_1}$ in the parent comparison. For each extra missing digit the gain in union probability is at least $(1-A^2p)p^{\|w\|_1}$. Indeed all concatenated two-child demands are incomparable. A comparison would give a comparison after summing the two children, hence equal minimal parent demands and then equal child demands, which determine the digit. An intersection with a previous event therefore costs at most $p^{\|w\|_1+1}$, and there are at most $A^2$ events. By (1) the net loss per run for each $w$ is at most $B$ after weighting, since $(1-A^2p)(1+1/B)\ge1$. This proves (5).

### Paying for dangerous sites

Set $D_*=\{y\in I':\gamma_y<\beta_y\}$. A dangerous $z$ of budget $b$ has a witness $y$ within $B$ sites. If $\beta_y<b$, then $z$ lies outside but within $B$ sites of $L_{b-1}^+$. The number of these sites, summed over $b$, is at most $2B\sum_b r(L_b^+)$. Otherwise $y\in D_*$ and $b\ge\gamma_y+1$. Each such $y$ accounts for at most $2B+1$ sites with $V_z\le\alpha^{\gamma_y+1}$. Hence
$$
 \sum_{\text{dangerous }z}V_z
 \le 2BR+(2B+1)\alpha \sum_{y\in D_*}\alpha^{\gamma_y}.
$$
No $y\in D_*$ was used in the nondangerous comparison, since it is inactive or itself dangerous. Its unconditional child weight is at least $p^K\alpha^{\gamma_y}$. As $(2B+1)\alpha\le p^K$, averaging (5) and counting those sites separately gives
$$
 \sum_{z\in I'} W(G_z)\ \ge\ \sum_z W(U_z) - B(N+2)\mathbb E R.
$$
Choose $M$ an integer with $\delta M\ge B(N+2)$. Equation (4) gives (3).

Now take $I$ to be the lattice indices of a bounded interval. Integrating (3) over $0\le x_0<s$ bounds the integral of the before-weight on that interval by the after-integral on the interval enlarged by $s[-B,M+B]$. Iterate over the finite block. At the start a specified failure gives weight at least $c$ and at the end the weight is at most the indicator of the complement of $G$. This proves (2).

## 4. From finite placements to a smooth change of coordinates

We give the details of the limiting argument because $M$ may grow very rapidly as the required accuracy increases. Choose $L_1$ an integer larger than $100(A+1)/(\omega\varepsilon)$ and let $L_{i+1}=2L_i$. In stage $i$ the step interval for consecutive letters with gap $g$ is
$$
 [\lfloor L_i g\rfloor,\lfloor L_i g\rfloor+1]_{\mathbb Z}.
$$
Thus we may take $B_i=2L_i+A$. Let $M_i,c_i$ be supplied by the block lemma and set $\eta_i=c_i/8$. Choose a fixed $\lambda_0>0$ so small that $1/2+\lambda_0 q\in[1/4,3/4]$ for all prefixes $q$.

Stage $i$ will start at a cut $b$ so late that for every $k\ge b$
$$
 (M_i+2B_i)\sum_{j>k}r_j
   < \eta_i\sigma r_k/2 .                                               \tag{6}
$$
This is possible since the sum divided by $r_k$ tends to zero. It bounds **all** the later motion within this stage even if the stage must be arbitrarily long.

At the initial cut $J$ satisfying (6) for $i=1$ and the prefix lemma, place an interval of length $\lambda_0\sigma r_J/L_1$ starting at $1/2+\lambda_0 q$ for each $q\in R_J$. We take $J$ large enough that they lie in $[0,1]$. A compact portion of $E$, after a positive affine change, gives a compact $F\subset[0,1]$ with complement in $[0,1]$ smaller in measure than $\eta_1\lambda_0\sigma r_J/L_1$, by inner regularity and the Lebesgue density theorem.

At the start of stage $i$ we have finitely many states with assigned closed intervals $Q$ of length at least $\lambda_0\sigma r_b/L_i$ and $|Q\setminus F|<\eta_i|Q|$. At the initial cut use the zero state. For a trial end $l>b$ use meshes $s_j=\lambda_0r_j/L_i$ for $b<j\le l$ and terminal intervals of length $h=s_l$. In each starting interval require terminal positions to belong to
$$
 G_Q=\{y:[y,y+h]\subset Q,\quad |[y,y+h]\setminus F|<\eta_{i+1}h\}.
$$
As $l$ increases, almost every point of $F$ passes the density test eventually by one-sided differentiation, and the right boundary costs at most $h$. By dominated convergence we can choose $l$ so large that $|Q\setminus G_Q|<2\eta_i|Q|$ for all the finitely many $Q$, and (6) holds at $l$ for stage $i+1$. By (6) the total enlargement in (2) is less than $\eta_i|Q|/2$. Thus failure throughout $Q$ is impossible. In each $Q$ fix a successful start and moves for every continuation. Each reached state now has an assigned subinterval $[y,y+h]$ with the required density and length for the next stage. Repeat.

Nested intervals shrink to points of $F$. This defines an image for every representation by prefixes and digits. If two representations with the same prefix first differ at split $k$ in stage $i$ with a positive digit difference $g\ge\omega$, their signed source difference $D_0$ satisfies
$$
 |D_0/r_k-g|\le 2\sum_{j>k}r_j/r_k\le1/L_i.
$$
Here $B_i\ge2L_i$ in (6). The image difference $D_1$ immediately after separation differs from $\lambda_0 r_k g$ by at most $A s_k$, by addition of the step errors. The later moves within the stage add error at most $(M_i+2B_i)\sum_{j>k}s_j<s_k$ by (6), with the sum taken within that stage. Later stages stay in the terminal intervals of length at most $s_k$, using eventual decrease. Therefore
$$
 |D_1/(\lambda_0r_k)-g|\le(A+2)/L_i,\qquad
 |D_1/(\lambda_0D_0)-1|\le 2(A+3)/(\omega L_i).
$$
For distinct prefixes separated by $d\ge\sigma r_J$, the signed source difference differs from $d$ by at most $2\sum_{j>J}r_j\le d/L_1$, and the image difference divided by $\lambda_0$ differs from $d$ by at most $d/L_1$ from the initial intervals. This gives the same relative bound as in the first stage.

Consequently distinct prefix-digit strings have distinct source values and the assignment is well defined on $S$. First differences up through any fixed stage have a positive minimum separation, so secants tend uniformly to $\lambda_0$ at short distances. All relative secant errors are below $\varepsilon/2$.

Finally $S$ is compact by uniform convergence on path space. Extend its assigned map linearly with slope $\lambda_0$ on exterior rays. On a bounded gap $(u,v)$ with secant slope $a$ integrate from the assigned left value the derivative
$$
 \lambda_0+6(a-\lambda_0)t(1-t),\qquad t=(x-u)/(v-u).
$$
Its mean is $a$ and its relative error is below $3\varepsilon/4$. These derivatives tend to $\lambda_0$ at $S$, since only finitely many gaps have length above any fixed positive threshold. A secant from $S$ into a gap splits at the intervening endpoint into a weighted average of two slopes, proving differentiability on $S$ as well. The derivative is uniformly positive and the exterior rays give surjectivity. Undoing the normalizations proves the theorem.

*Status.* Informal mathematical proof. The conclusion allows arbitrarily slow decay of the consecutive ratios to zero. It does not assert universality under similarities or for ratios bounded away from zero.
