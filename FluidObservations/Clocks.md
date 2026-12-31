# The possible clock records of a vacuum singularity

Two freely falling observers broadcast timestamps. One falls into a singularity. The other crosses a distant event horizon. Match the broadcasts by first arrival in any one direction at future null infinity. How small can the second observer's elapsed time be between the first observer's readings of absolute Kretschmann curvature $Y$ and $Y^2$?

We characterize the **entire function** of $Y$ up to fixed factors in a family from OpenAI's *Vacuum gravitational collapse VI*. Even at a single limiting exponent, comparison of these functions realizes every countable union of closed sets that is a quasiorder on Cantor space. This holds at both endpoint exponents too.

The spacetime conclusions are conditional on the cited preprint. The orbit tracking and comparison theorems below are independent mathematical arguments. No claim about arbitrary vacuum solutions is intended.

## Geometry used

Write [VI](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-VI-Black-hole-formation-and-the-concealment-of-vacuum-singularities-December-30-2026/paper.pdf) for OpenAI, *Vacuum gravitational collapse VI. Black hole formation and the concealment of vacuum singularities*, December 30, 2026. We use the following inputs.

* Given any finite list of continuous linear measurements of incoming Schwartz news and sufficiently large extension order, take the second experiment of Theorem 19.41, with the choices in §§19.14.5.3 and 20.11. At complementary coordinate zero and pulse parameter equal to the concealment threshold $C$, take the two-dimensional disk on which $C$ is fixed. Smooth compact pulses share the singular core, the chosen linear readings, the integrated energy flux and memory in every direction, positive ADM energy and zero ADM momentum. The common values are chosen by the construction. The contact address $z$ on a section of the Cauchy horizon is locally a coordinate on this disk.
* Use a timelike emitter and an infalling clock as in Proposition 20.6, with fixed units and starting event on the emitter. Write $\Delta_y(Y)$ for the matched elapsed time on the clock at disk point $y$. For $t=\log Y$ put $R_y(t)=\log(1/\Delta_y(e^t))$. By (20.17), with $H=4L>0$ and $B_n$ the generator costs of §20.2.2,

$$
R_y(t)=B_{\lfloor t/H\rfloor}(z)+O(1).
\tag{1}
$$

The error is bounded as $t\to\infty$ for each pulse. The same formula holds for either signed reading in place of the absolute reading, in every sky direction and for each clock in the prescribed patch. By (20.18) it also applies to the negative log of the sharp increment above $C$ that hides the first emission. All conclusions about records below are insensitive to these choices.

* By Proposition 20.14 and Lemma 20.15, every open subdisk contains a product box with coordinates $(p,w)$ on an open local unstable arc of a mixing hyperbolic attractor $\Lambda$ and an interval. For its return diffeomorphism $F$ and a positive Hölder function $f=b_F$,

$$
B_n(z)=S_nf(p)+O(1),\qquad S_nf(p)=\sum_{i=0}^{n-1}f(F^ip).
\tag{2}
$$

Such charts cover the regular addresses. The exceptional addresses have costs equal up to bounded error to $n$ times a repeller cost strictly between two fixed point costs on $\Lambda$. Set

$$
[a,b]=\left\{\int f\,d\mu:\ \mu\text{ is an invariant probability on }\Lambda\right\}.
$$

Compactness and convexity give this interval, and $0<a<b$ by Proposition 20.14. The curvature exponent interval in (20.19) is $[H/b,H/a]$.

## Theorem 1. Exact range up to bounded error

Let $G$ be any real function on a tail of the positive half-line. In **every** nonempty open subdisk there is a pulse with $R_y(t)=G(t)+O(1)$ if and only if some finite $M$ satisfies

$$
\frac aH(t-s)-M\ \le G(t)-G(s)\le\ \frac bH(t-s)+M
\tag{3}
$$

for all sufficiently large $t\ge s$. Thus the entire range is determined by the two endpoint exponents. In particular one can prescribe arbitrarily many successive changes of slope, including between the exact endpoints, without any cumulative loss in the multiplicative accuracy of the times.

### A tracking lemma on a hyperbolic attractor

In the setting of (2), any sequence $u_0=0,u_1,\ldots$ with increments in $[a,b]$ admits $p$ on any given open local unstable arc with

$$
\sup_{n\ge0}|S_nf(p)-u_n|<\infty .
\tag{4}
$$

The bound can be uniform over the sequences for a fixed arc. For a family on Cantor space with each $u_n$ locally constant in the parameter, $p$ can be chosen continuously in the parameter.

**Proof.** We detail the hyperbolic input. For a sufficiently small accuracy $\rho$, sums of $f$ on two true orbit segments of length $k$ within $\rho$ of each other at each step differ by at most a constant $D$, independent of $k$. Indeed the distances are bounded by $C(\lambda^i+\lambda^{k-1-i})$ at step $i$ for some $0<\lambda<1$, by local product structure. Sum the Hölder bounds. Take shadowing accuracy less than $\rho/3$ and less than half the expansivity constant. By the hyperbolic shadowing lemma every sufficiently accurate bi-infinite pseudo-orbit in $\Lambda$ has a unique such tracing orbit there. We use these standard results in the form of VI §§20.9.1.1 and 20.10.4, also treated in R. Bowen, *Equilibrium States and the Ergodic Theory of Anosov Diffeomorphisms*, Lecture Notes in Mathematics 470, 1975.

A bridge of a fixed length $m$ can join any two segments with sufficiently small jumps. Cover $\Lambda$ by finitely many relatively open sets of diameter smaller than the jump tolerance. By mixing, for each ordered pair of sets there is a point of the first whose $m$th iterate belongs to the second, with a common $m$. Apply this to the desired successor of the first segment and the initial point of the next one. Use the $m$ intervening orbit entries starting at that point of the first set. Fix choices throughout.

Close any length-$k$ segment with one bridge and repeat periodically. Its tracing orbit is periodic by uniqueness. Its period sum lies between $(k+m)a$ and $(k+m)b$. Removing the bridge and allowing distortion gives a constant $A$ such that for every $q\in\Lambda$ and every $k$,

$$
ka-A\le S_kf(q)\le kb+A.
\tag{5}
$$

There are orbits whose **every** length-$k$ segment has sum within $A$ of $ka$, and others within $A$ of $kb$. To see this for $a$, set $v(q)=\sup_{k\ge0}(ka-S_kf(q))$. Then $0\le v\le A$ is Borel and $f-a\ge v\circ F-v$. Integration against a minimizing invariant probability gives equality almost everywhere, hence simultaneously at all forward iterates of some point. Telescoping gives the assertion. Apply the argument to $-f$ for $b$. Fix one orbit of each kind, called low and high.

Prescribe the entire negative orbit of an interior point of the requested arc at negative times. With shadowing accuracy small enough this places the tracing point at time zero on the arc. Construct the nonnegative pseudo-orbit one step at a time. For each already chosen prefix of length $n$, including the common past, fix a tentative infinite continuation by genuine forward iteration from its last entry. Use its tracing point to estimate the current error $S_nf-u_n$. For **any** final continuation the true error differs from this estimate by at most $D$, since the two tracing orbits stay within $\rho$ for these $n$ steps.

Start a high run if the estimate is nonpositive, a low run otherwise. Each run starts with one bridge to the corresponding fixed orbit and at least one step on it. Then, at every step, continue along that same orbit while the rule still asks for the same run. Otherwise start the other run, including its bridge. No further bridge is spent while continuing a run.

For the final tracing point put $e_n=S_nf(p)-u_n$. At the start $n$ of a high run one has $e_n\le D$. For every prefix of length $j$ of that run the sum on the tracing orbit is $jb+O(1)$ by the extremizing orbit estimate, bounded distortion and the one bridge. Hence $e_{n+j}\ge e_n-O(1)$. During a low run $e_n\ge-D$ at its start and $e_{n+j}\le e_n+O(1)$. To bound the other side during a high run, the error is at most $D$ each time a continuation step is chosen and can increase by only a bounded amount in one step or in the initial bridge plus one step. This gives a uniform upper bound throughout every high run, including its end. The same argument bounds the error below throughout every low run. Since runs alternate and $e_0=0$, their starting errors now have both bounds, proving (4) even for a final infinite run.

Each finite choice depends only on a finite prefix of the target sequence. For locally constant coordinates the constructed pseudo-orbit thus depends continuously on the parameter in the product topology. Tracing points vary continuously by compactness and uniqueness, using a closed shadowing tolerance below half the expansivity constant. This proves the lemma. $\square$

### Proof of Theorem 1

For necessity apply (5) to every segment, then use (1) and (2). Integer parts change the bounds only by a constant. The exceptional addresses satisfy the same bounds.

For sufficiency take $g_n=G(Hn)$ from some index $n_0$ onwards. Define

$$
v_n=\sup_{k\ge n_0}\left(g_k+
\begin{cases}
a(n-k)& n\ge k,\\
b(n-k)& n< k .
\end{cases}\right)
\qquad(n\ge0).
$$

For $n\ge n_0$ condition (3) gives $g_n\le v_n\le g_n+M$. The finitely many earlier terms are finite by the same upper growth bound. Every function in the supremum has increments in $[a,b]$, so the supremum does too. Apply (4) to $v_n-v_0$ in a box inside the desired subdisk. Equation (3) bounds the variation within each interval of length $H$, so (1) and (2) give the claim at every real time. $\square$

As a consequence a prescribed record also fixes the log peak of visible curvature in the two calibrated experiments of VI §20.1.1. Take the piecewise linear function $U$ with $U(Hn)=v_n$. At depth $d$ the peak $P_d$ there equals $U^{-1}(d)+O(1)$. Indeed Proposition 20.2 gives $P_d=H\max\{n:B_n(z)\le d\}+O(1)$. Here $B_n(z)=v_n+O(1)$ and $U$ has slope bounded below by $a/H>0$.

## Theorem 2. A universal comparison at each exponent

Write $y\preceq y'$ if $\Delta_{y'}(Y)\le K\Delta_y(Y)$ for some finite $K$ and all sufficiently large $Y$. Equivalently $R_y-R_{y'}$ is bounded above on a tail. The relation is a quasiorder, meaning it is reflexive and transitive. On the disk it is $F_\sigma$, meaning a countable union of closed sets. Indeed by (1) it is the union over positive integers $k$ of the closed conditions

$$
B_n(z(y))-B_n(z(y'))\le k\quad\text{for every }n.
$$

Finite costs are continuous by VI §20.2.2 and §20.11 with the common section of the fixed core.

Fix any $r\in[H/b,H/a]$ and any nondecreasing $\omega(t)\to\infty$ with $\omega(t)=o(t)$. In any open subdisk, for every $F_\sigma$ quasiorder $Q$ on Cantor space $X=\{0,1\}^{\mathbb N}$, there is a topological embedding $x\mapsto y_x$ satisfying

$$
x\,Q\,x'\quad\Longleftrightarrow\quad y_x\preceq y_{x'},
\qquad
\left|R_{y_x}(t)-t/r\right|\le\omega(t)\quad\text{eventually for each }x.
\tag{6}
$$

Thus all these pulses have the same limiting exponent $\lim_{Y\to\infty}\log Y/\log(1/\Delta_{y_x}(Y))=r$. The allowed deviation may grow arbitrarily slowly. Replacing it by a constant would make every pair comparable in both directions.

### Encoding a quasiorder by differences

We give the argument to keep the distinction between one-sided comparison and equivalence explicit. For context see C. Rosendal, [*Cofinal families of Borel equivalence relations and quasiorders*](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/cofinal-families-of-borel-equivalence-relations-and-quasiorders/C31D1445D8A6D7786A3B9AB2800DCF89).

Write $Q=\bigcup_{k\ge1}K_k$ with increasing closed sets containing the diagonal. At level $n\ge1$ take as vertices the binary words of length $n$. From $u$ to $v$ allow a directed edge of cost $k$ if $1\le k\le n$ and $K_k$ meets the product of their cylinders. Allow every directed edge at cost $n+1$ as well. Denote the least path cost by $d_n(u,v)$, including empty paths. With $x|n$ the prefix of $x$,

$$
x\,Q\,x'\quad\Longleftrightarrow\quad
\sup_n d_n(x|n,x'|n)<\infty .
\tag{7}
$$

Indeed a single $K_k$ witnessing the relation gives the bound at every sufficiently high level. Conversely suppose the costs are bounded by an integer $k$. At levels $n>k$ the paths use at most $k$ edges, each witnessed by a pair in $K_k$. Pad by diagonal edges to exactly $k$ steps. Along a subsequence all witnessing pairs converge by compactness. Successive endpoints agree in the limit because their first $n$ coordinates agree. The limit is a chain in $K_k$ from $x$ to $x'$, proving (7) by transitivity.

List the functions $g_j(x)=d_n(x|n,v)$ for every level $n$ and every terminal vertex $v$. They are locally constant with $0\le g_j\le M_j=n+1$. The triangle inequality gives

$$
\max_v\big(d_n(x|n,v)-d_n(x'|n,v)\big)=d_n(x|n,x'|n)
$$

by taking $v=x'|n$. Thus (7) is equivalent to $\sup_j(g_j(x)-g_j(x'))<\infty$.

### Encoding the differences at a common slope

Put $c=H/r$. Build sequences $u_n(x)$, starting at zero, with baseline increments $c$. To encode $g_j$ insert a block of two halves each of some integer length $m_j$.

* If $c<b$, add $g_j(x)/m_j$ to each baseline increment in the first half, and $(M_j-g_j(x))/m_j$ in the second. Take $M_j/m_j\le b-c$.
* If $c=b$, subtract $(M_j-g_j(x))/m_j$ in the first half, and $g_j(x)/m_j$ in the second. Take $M_j/m_j\le b-a$.

All increments belong to $[a,b]$. The block adds the same total displacement from baseline for every $x$, so each pairwise difference begins and ends at zero. Between those times it interpolates linearly up or down to $g_j(x)-g_j(x')$ and back. Consequently

$$
\sup_n(u_n(x)-u_n(x'))<\infty\quad\Longleftrightarrow\quad x\,Q\,x'.
$$

Separate the blocks by enough baseline steps that at the start index $N_j$ one has $\omega(HN_j)\ge 2\sum_{i\le j}M_i$. Hence $|u_n(x)-cn|\le\omega(Hn)/2$ for all sufficiently large $n$. The coordinates are locally constant in $x$.

Apply the continuous part of the tracking lemma in a product box. In its unused interval coordinate put any continuous injection of Cantor space, for instance an affine rescaling of the ternary Cantor embedding. This makes the assignment a topological embedding by compactness. By (1) and (2),

$$
R_{y_x}(t)=u_{\lfloor t/H\rfloor}(x)+O_x(1).
$$

The diverging half of the allowance absorbs this error and the bounded discretization error. This gives both conclusions of (6). $\square$

For example, take subsets of the positive integers ordered by inclusion modulo finitely many exceptions. This is an $F_\sigma$ quasiorder, since inclusion beyond any fixed index is closed. One thus obtains pulses whose clock gaps are comparable in the specified direction exactly when one set is almost contained in the other. Restricting to equivalence relations in (6) realizes every $F_\sigma$ equivalence relation on Cantor space by two-sided comparability, even among records with the same endpoint power law.

## Theorem 3. Full dimension for each prescribed record

Take $u_0=0$ with increments in $[a,b]$ tending to $c$, possibly an endpoint. In each nonempty open subdisk the set of pulses satisfying

$$
R_y(t)=u_{\lfloor t/H\rfloor}+O(1)
\tag{8}
$$

has both Hausdorff and packing dimensions equal to $s(H/c)$, the dimensions in VI for the entire stratum of exponent $H/c$. In particular this holds for a pure power law up to fixed factors. In Theorem 2 one can increase $m_j$ to ensure $M_j/m_j\to0$. Hence **every** record in the embedded family has a two-sided comparability class of these same dimensions in every open subdisk, at either endpoint as well as in the interior. The dimensions refer to the classes in the pulse disk.

**Proof.** Put $J=\log\|DF|_{E^u}\|>0$ on the attractor, using the long return in VI. The function $J$ is Hölder. By VI (20.19) and §20.9.1,

$$
s(H/c)=1+D_u(c),\qquad
D_u(c)=\max_{\int f\,d\mu=c}\frac{h_\mu(F)}{\int J\,d\mu},
$$

with the maximum over invariant probabilities. The function $D_u$ is continuous. The upper bounds follow from VI Theorem 20.18 and §20.11 since (8) forces the limiting exponent. For the lower bound it suffices to get Hausdorff dimension at least $D_u(c)$ on any open unstable arc for the condition $S_nf(p)=u_n+O(1)$. Indeed the interval coordinate in (2) contributes one dimension by taking the product with length, and the boxes are locally bi-Lipschitz.

We use two estimates. For a point $p$ of the arc, an arc ball of radius $\eta\exp(-S_nJ(p))$ lies in a Bowen ball of any fixed sufficiently small radius through $n$ steps, for a suitable $\eta>0$ independent of $p,n$ by VI §20.9.1.1. Here a Bowen ball $B_n^F(p,\rho)$ consists of points staying within $\rho$ of the indicated orbit for times $0,\ldots,n-1$. The arc radii for consecutive $n$ have ratios bounded away from zero. Thus to obtain dimension at least $d$ it suffices to construct a probability on the desired points for which the negative log mass of these arc balls is at least $d S_nJ(p)-o(n)$ almost everywhere. This is the lower local dimension bound, obtained by restricting to positive-mass subsets on which the ball estimates with any smaller exponent hold uniformly at small scales.

Second, for an ergodic probability $\mu$ of positive entropy $h$ and $\chi=\int J\,d\mu$, given $\epsilon>0$ there are a positive-mass Borel set $A_\mu$, a radius $\rho>0$ and $n_0$ such that for all $q\in A_\mu$, $n\ge n_0$,

$$
\mu(B_n^F(q,\rho))\le e^{-n(h-\epsilon)},\qquad
|S_nJ(q)-n\chi|\le n\epsilon.
\tag{9}
$$

We may also request $|S_nf(q)-n\int f\,d\mu|\le n\epsilon$. This follows from the ergodic theorem and the local entropy theorem of M. Brin and A. Katok, [*On local entropy*](https://akatok.s3.amazonaws.com/pub/OnLocalEntropy.pdf), by taking a sufficiently small fixed radius and then a sufficiently late starting index on a set of positive measure. Positive entropy excludes atoms for an ergodic measure.

If $D_u(c)=0$ the tracking lemma already suffices. In the remaining cases we use its bridges and prescribed past, with tracing accuracy less than $\rho/5$ and small enough for bounded distortion of both $f$ and $J$. All choices can be Borel. For bridges take the first usable pair in the finite cover, and tracing is continuous on the allowed pseudo-orbits. At each decision use the same tentative continuation as in that lemma. The discrepancy between estimated and actual error is bounded by $D$.

### Interior costs

Take any $0<d<D_u(c)$. Choose nearby $c_-<c<c_+$ and ergodic measures $\mu_\pm$ at these means with entropies $h_\pm$ and averages $\chi_\pm$ of $J$ satisfying $h_\pm>d\chi_\pm$. This follows by continuity and the interior equilibrium measures in VI §20.9.1. Choose $\epsilon$ small in (9) so that $h_\pm-2\epsilon>d(\chi_\pm+2\epsilon)$ and the means are more than $4\epsilon$ from $c$. Use a common $\rho$ and a common bridge length $m$.

For each sign and a sufficiently large fixed length $k$, a maximal $(k,\rho)$-separated subset of $A_{\mu_\pm}$ has at least $\exp(k(h_\pm-2\epsilon))$ points by covering and (9). Here separation requires distance at least $\rho$ at some step. At every block boundary choose the plus sign if the estimated discrepancy from $u$ is nonpositive and the minus sign otherwise. Choose uniformly from the corresponding separated set and append a bridge followed by that $k$-step orbit segment. The increases of the actual discrepancy on all sufficiently late plus blocks are positive and those on minus blocks negative. Indeed the target increments tend to $c$, and the bounded distortion and bridge errors are absorbed by the fixed choice of large $k$. Each change is bounded in magnitude by a constant depending on $k$. The sign decision with error at most $D$ therefore keeps the discrepancy bounded, including inside blocks.

Push this probability to the tracing points. A Bowen ball about such a point of radius less than $\rho/5$ forces agreement of all completed choices. At the first different choice the sign would still be the same, and separation would contradict tracing. Thus each completed block of sign $\pm$ contributes at least $k(h_\pm-2\epsilon)$ to the lower bound on negative log mass. Its contribution to $S_nJ$ is at most $k(\chi_\pm+2\epsilon)$ for large $k$, including the bridge. The unfinished block costs only a bounded amount. The local dimension estimate gives at least $d$, as required.

### Endpoint costs

First let $c=a$. Choose an ergodic maximizing measure in the definition of $D_u(a)$, of entropy $h>0$ and $J$-average $\chi$. Indeed almost every ergodic component of a maximizer has mean $a$ by minimality, and by the ergodic decomposition formula for entropy the ratio of entropy to expansion is an expansion-weighted average of the component ratios. Thus almost all components attain the maximum. In (9) restrict $A_\mu$ further to points for which every length-$k$ segment has sum within $A$ of $ka$ for every $k$. The subaction argument in the tracking lemma gives this on a full-measure set for any minimizing measure.

Write $w_n=u_n-an$. It is nondecreasing and its increments tend to zero. We use long pieces of independent orbits drawn from $\mu$ conditioned on $A_\mu$. The following placement of short corrections avoids any accumulation of the bridge errors, even if $w_n$ grows extremely slowly.

Each block consists of a bridge, a fixed length-$N$ head taken from the low or high orbit of the tracking lemma, another bridge, and a body drawn from a fresh conditioned orbit. For a full finite block, its cost on the tracing orbit minus $a$ times its length differs from

$$
0\quad\text{or}\quad N(b-a)
$$

respectively by at most a constant $K$ independent of $N$ and the body length. This follows from the segment estimates for both types of orbit, bounded distortion and the two fixed-length bridges. Choose $M>K+1$, then $N$ so large that $N(b-a)>M+(b-a)+K+1$.

Start sufficiently late, filling any finite initial portion by a genuine orbit from the prescribed past. End a block starting at $i$ at the first index $j>i$ with $w_j-w_i\ge M$, using the half-open time interval $[i,j)$. If there is no such $j$, let its body continue forever. These lengths are deterministic. Since $w$ has vanishing increments, the start can be taken late enough that every block has room for its head, two bridges and a nonempty body. If there are infinitely many blocks their lengths tend to infinity. Each completed block has target excess in $[M,M+b-a]$.

Use the high head when the estimated discrepancy is nonpositive and the low head otherwise. Completed high blocks increase the discrepancy and low blocks decrease it, in both cases by a bounded amount. As before, this bounds the discrepancy at block boundaries. Within a block every body prefix has bounded excess by the minimizing orbit estimate and distortion. The head and bridges have bounded length, and the target excess never exceeds $M+b-a$. This proves (8).

To estimate mass, a Bowen ball of radius less than $\rho/5$ around a tracing point forces each observed body prefix of length $\ell$ to lie within Bowen radius $\rho$ of the corresponding source prefix of that point, by two tracing errors and the ball radius. The positions and lengths of the bodies are independent of all choices. Thus by independence and (9) each observed prefix with $\ell\ge n_0$ gives a factor at most $\mu(A_\mu)^{-1}e^{-\ell(h-\epsilon)}$ in the mass bound. The number of blocks begun by time $n$ is $o(n)$, so the short prefixes, heads, bridges and normalization factors together cost only $o(n)$ in the logarithmic estimates. We get negative log mass at least $n(h-\epsilon)-o(n)$ and $S_nJ\le n(\chi+\epsilon)+o(n)$, the latter by bounded distortion on each body and (9). Letting $\epsilon$ decrease to zero gives the required $h/\chi$. For $c=b$ apply the same argument to $-f$ and $-u$, whose lower endpoint is $-b$. The orbit argument only needs boundedness of the observable in place of positivity. $\square$
