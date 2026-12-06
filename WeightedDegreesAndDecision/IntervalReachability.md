# Exact reachability for rational interval maps with weighted transition graphs

## Decision problems and scope

A rational piecewise-affine map $f:I\to I$ is specified by a finite partition $I_1,\ldots,I_m$ of a bounded rational interval $I$ and rules $f_i(x)=a_i x+b_i$, with $a_i,b_i\in\mathbb Q$ and $a_i\ne0$. Each endpoint has exactly one assigned rule. Closed, open and half-open pieces and singleton endpoint pieces are allowed. Given $s,t\in I\cap\mathbb Q$, the question is whether $f^n(s)=t$ for some $n\ge0$. The results below give two decidable classes. Unrestricted rational one-dimensional affine reachability remains open.

The finite directed graph of the partition has an edge $i\to j$ exactly when $f_i(I_i)\cap I_j\ne\varnothing$. These intersections, with endpoint inclusions, are computed over $\mathbb Q$. Every true itinerary is a graph walk. The algorithms use the graph to constrain possible hits and test the actual real interval guards when making a decision.

## Theorem 1. A denominator bound from ordered signed cycles

Restrict the graph to vertices lying on some walk from the cell of $s$ to the cell of $t$. If there is no such walk, return no. Let $P$ consist of primes dividing the numerator or denominator of a nonzero slope, or the denominator of $s$, $t$, or a translation. For $p\in P$ give each edge $i\to j$ weight $w_p(i\to j)=-v_p(a_i)$.

Assume that for each prime in $P$, a positive-weight cycle cannot reach a negative-weight cycle in the restricted graph. Reachability is decidable under this effective hypothesis, even if opposite signs occur among the branch slopes and even if the full graph is strongly connected. The algorithm below gives an explicit bound on the first hitting time and uses polynomial space for the binary input.

**Proof.** Put $h_p(z)=-v_p(z)$ for a nonzero rational and $h_p(0)=-\infty$. Choose the integer
$$
H_p=\max\left(0,h_p(s),h_p(t),\max_i h_p(b_i),\max_i h_p(b_i/a_i)\right).
$$
For any actual step $x\mapsto y=a_i x+b_i$ along edge $e$, the ultrametric inequality applied in each direction gives
$$
h_p(y)\le\max(h_p(x)+w_p(e),H_p),\qquad
h_p(x)\le\max(h_p(y)-w_p(e),H_p).
$$
The reverse inequality uses $x=a_i^{-1}y-b_i/a_i$ and needs a nonzero slope. Both hold for zero input or output using the convention on $h_p(0)$.

Suppose $s=x_0,\ldots,x_n=t$ is an actual hit, and $x_k$ belongs to cell $v$. Iterating the forward inequality bounds $h_p(x_k)-H_p$ by the largest weight of any suffix of the path $s\leadsto x_k$, including the empty suffix. Iterating the reverse inequality bounds the same number by the largest negative of the weight of a prefix of the path $x_k\leadsto t$, including the empty prefix.

Define $U_p(v)$ to be the supremum of the weights of all walks in the restricted graph ending at $v$. Define $V_p(v)$ to be the supremum of the negatives of the weights of all walks starting at $v$. Both include the empty walk of weight zero. Then $U_p(v)=+\infty$ exactly when some positive-weight cycle can reach $v$. One implication repeats the cycle before going to $v$. For the other, remove closed subwalks from a walk ending at $v$. Without an accessible positive cycle, every removed subwalk has nonpositive weight, so a simple path has at least its weight. Applying this argument in the reversed graph with negated weights proves that $V_p(v)=+\infty$ exactly when $v$ can reach a negative-weight cycle. The hypothesis is precisely that at least one bound is finite at every vertex. Finite bounds can be computed by longest weighted simple paths, or by a shortest-path algorithm on negated weights with the sign of each cycle detected in its strongly connected component.

For each $p\in P$ set
$$
K_p=H_p+\max_v\min\{U_p(v),V_p(v)\},\qquad D=\prod_{p\in P}p^{K_p}.
$$
The forward and reverse inequalities show that the reduced denominator of every point along a successful path has $p$-exponent at most $K_p$. For $p\notin P$, $s$ and all translations are $p$-integral, and all slopes are $p$-units. Hence the entire orbit is $p$-integral. Every point on a successful path belongs to the grid $I\cap D^{-1}\mathbb Z$.

For real endpoints $L,R$ of $I$, the grid has at most $N=\lfloor DR\rfloor-\lceil DL\rceil+1$ points. A shortest hit cannot repeat a rational state, because the map is deterministic. Thus $n\le N-1$, and checking the first $N$ orbit points decides reachability. Stop early if the orbit leaves the restricted cells or the grid.

For the space claim, let $B$ be the total binary length of the input. Every finite walk supremum is at most $(m-1)\max_i|v_p(a_i)|$, so $\log_2 D=O(mB)$. This follows by summing the prime contributions and bounding $\sum_p\max_i|v_p(a_i)|\log p$ by the sum of the bit lengths of the slope numerators and denominators. The contributions from $H_p$ satisfy the same sum bound up to a constant, including denominators of $b_i/a_i$. Prime factors can be computed in polynomial space by trial division. Graph cycle tests, distance bounds and grid coordinates fit in polynomial space. During simulation a point in the grid has polynomial bit length, and the next exact rational computed from it has polynomial bit length even when it falls off the grid. The iteration counter up to $N$ also fits in polynomial space.

**Strict enlargement of the same-sign slope condition.** On $[0,1)$ take
$$
f(x)=
\begin{cases}
3x/2+2/5 & 0\le x<2/5,\\
2(x-2/5)/3+1/10 & 2/5\le x<1.
\end{cases}
$$
Call the cells $A,B$ in order. The two image intervals are $[2/5,1)$ and $[1/10,1/2)$. Thus the map is noninjective, its graph has $A\to B$, $B\to A$ and $B\to B$, and it is strongly connected. At $p=2$ the slope weights are $+1,-1$, but the only simple cycles have weights $0,-1$. At $p=3$ the branch weights are $-1,+1$, and the simple cycles have weights $0,+1$. All remaining primes have weight zero. In particular, the branchwise sign hypothesis of Bournez, Kurganskyy and Potapov, Theorem 9, fails at both 2 and 3, while Theorem 1 applies to every rational input pair. The first two-piece result of Ghahremani, Kelmendi and Ouaknine requires injectivity. [Bournez, Kurganskyy and Potapov, Theorem 9](https://livrepository.liverpool.ac.uk/3023232/), [Ghahremani, Kelmendi and Ouaknine](https://arxiv.org/abs/2301.09752).

**Finite partition certificates.** Theorem 1 applies to any finite rational interval refinement of the original partition with its inherited affine rules. A user may supply that partition, or an algorithm may enumerate such refinements and run the decision whenever the finite weighted cycle test succeeds. This provides a single algorithm on the class admitting some finite rational refinement with the stated property. A family of canonical refinements comes from forward itineraries of length $k$. Each cylinder is an interval, computed as the intersection of finitely many affine inverse images along the prescribed itinerary. The actual domain may be split at singleton endpoints as in the original partition. Checking a specific refinement is finite and entirely rational.

## Theorem 2. One-counter decision from exponent sets of dimension at most one

Assume there are rational numbers $c_i$, one for each cell, such that $a_i c_i+b_i=c_j$ whenever $i\to j$ is an edge. This is a finite rational linear feasibility condition. It includes affine rules with a common rational fixed point, wherever that point lies. These equalities send the displacement $x-c_i$ exactly to $a_i(x-c_i)$. They let one retain all signed prime exponents, including those of numerators, as additive coordinates.

A point $x\in I_i$ with $x=c_i$ stays on that finite set of cell centers, so its orbit is decidable by finite simulation. An orbit with nonzero displacement cannot hit a cell center. From now on assume both endpoints have nonzero displacement, and include in $S$ all primes appearing in the absolute slopes and the absolute displacements of $s$ and $t$. The state with cell $i$, sign $\epsilon\in\{1,-1\}$ and exponent vector $z\in\mathbb Z^S$ represents
$$
x=c_i+\epsilon\prod_{p\in S}p^{z_p}.
$$
Along $i\to j$ one adds $u_i=(v_p(a_i))_{p\in S}$ to $z$ and multiplies $\epsilon$ by $\operatorname{sgn}(a_i)$.

Double the cell graph by displacement sign. Let $v_s,v_t$ be the endpoint vertices and $z_s,z_t$ their exponent vectors. For each signed vertex $v$, compute the walk-weight sets
$$
P_v=\{u(\pi): \pi:v_s\leadsto v\},\qquad Q_v=\{u(\pi): \pi:v\leadsto v_t\},\qquad
M_v=(z_s+P_v)\cap(z_t-Q_v).
$$
The sets are effectively semilinear over $\mathbb Z^S$. A walk between two fixed vertices is recognized by a finite automaton on the edge alphabet. Take its effective semilinear Parikh image, then apply the integer linear map recording the edge weights. Take the displayed translations and intersection in Presburger arithmetic and convert back to semilinear form. For integer rather than natural coordinates this may be done on the finitely many sign orthants with their coordinates reflected as needed. The set $M_v$ contains the actual exponent vector of every successful path at $v$. It exactly records the endpoint-balanced *graph* walks through $v$ when intermediate real guards are dropped. [To, effective regular-language Parikh images](https://arxiv.org/abs/1002.1464), [Ginsburg and Spanier, effective semilinearity in Presburger arithmetic](https://doi.org/10.2140/pjm.1966.16.285).

Suppose each $M_v$ is contained in a finite union of rational affine lines and points. This condition is decidable from any semilinear decomposition. Every linear component
$$
b+\mathbb N d_1+\cdots+\mathbb N d_\ell
$$
must have period vectors spanning dimension at most one over $\mathbb Q$. A component with two independent period vectors contains arbitrarily large square grids in their affine plane, on which a finite union of lines covers only a number of points linear in the side length. A component of rank at most one lies in its affine line or point. Thus this test is independent of the chosen decomposition.

**Decision algorithm.** Cover each $M_v$ by the finitely many supporting lines and points of its linear components. It is safe to use entire supporting sets, because every transition in the algorithm still checks the real interval guards. Use a control state for each such chart, with its signed cell $v=(i,\epsilon)$. For a line select an integer base vector $b$ and the primitive integer direction vector $d$, oriented to have first nonzero coordinate positive. All its integer points have a unique expression $b+k d$, $k\in\mathbb Z$. The real point in the chart is
$$
x=c_i+\epsilon\,R_0 R_1^k,\qquad R_0=\prod_{p\in S}p^{b_p},\qquad R_1=\prod_{p\in S}p^{d_p}\ne1.
$$
In the point chart the control state uses coordinate $0$ only. The real cell guard on a line is an integer interval in $k$, possibly empty, a singleton or unbounded on one side. Its endpoints are effective. Compare rational powers with each rational endpoint after subtracting $c_i$ and orienting the ray according to $\epsilon$. The limits $0$ and $+\infty$, after inverting $R_1$ if needed, and strict monotonicity guarantee that any finite positive comparison threshold is bracketed after a finite exact search. Equality at a bracket endpoint is tested in $\mathbb Q$.

For an edge from signed cell $v$ to signed cell $w$, translate the source chart by $u_i$ and intersect it with the destination chart. If two line charts agree after translation, their oriented primitive directions coincide, and the overlap transitions have $k\mapsto k+\delta$ with a fixed integer $\delta$. Require the source guard at $k$ and the destination guard at $k+\delta$. Intersecting nonidentical lines yields at most one vector, found by exact rational linear algebra. For that vector, test integrality, both chart coordinate equalities and the two real guards. The resulting transition changes one prescribed integer to another prescribed integer. Point versus line and point versus point are decided by the same membership test. This finite list presents a signed one-counter system with fixed integer updates and integer interval guards.

For clarity, its reachability reduces to ordinary pushdown reachability. Store the sign of $k$ in finite control and use a unary stack of height $|k|$, above a bottom marker. A comparison with a fixed integer needs only the sign and inspection of a bounded initial segment of the stack, which can be popped and restored using finitely many control states. A fixed addition is executed by finitely many unit steps, changing sign via the bottom marker. Special edges with prescribed source and destination integers are fixed tests followed by a fixed addition. Private control states isolate the finite subroutines and expose their final states only upon success. The possible endpoint charts and integer coordinates are finite and effective. Reachability between these finite configuration sets is decidable by pushdown saturation. [Bouajjani, Esparza and Maler, *Reachability Analysis of Pushdown Automata*](https://archive.model.in.tum.de/um/bibdb/esparza/pda-mc.pdf).

Any actual hit lifts to the chart system because every intermediate exponent vector lies in its $M_v$ and therefore in at least one chart. Conversely, any accepting chart path projects to a real interval orbit with the given endpoints. Each transition preserves the exact displacement update and both points satisfy their declared cell guards. The larger chart covers only add paths if the original real dynamics actually permits them. This proves the decision theorem.

**Every two-piece map with a common rational fixed point is decidable.** For two nonzero slopes, if their absolute exponent vectors are linearly independent, any successful pair of branch counts is the unique rational solution of $n_1u_1+n_2u_2=z_t-z_s$, computable by linear algebra. Check that the counts are nonnegative integers, then check the orbit at time $n_1+n_2$. If the vectors are dependent, the exponent orbit lies on a single affine line or point, so the one-counter decision applies.

A zero slope sends its cell to the common center $c$, which then stays fixed. With both slopes zero this decides the problem after checking time zero. With one nonzero slope $a$, first check time zero and whether the starting cell already resets. If the start lies in the nonzero-slope cell, the hypothetical all-affine orbit is $x_k=c+a^k(s-c)$. Compute the least $k$ for which $x_k$ belongs to the zero-slope cell, or determine that there is none. Also compute whether $t$ occurs in this all-affine orbit at or before that index, allowing every index if there is no reset. For $a=1$ or $-1$ the all-affine orbit has at most two points. Otherwise split the indices by parity. Each subsequence is constant if $s=c$, and in every other case it has the strictly monotone form $c+a^\epsilon(s-c)(a^2)^j$, $j\ge0$, $\epsilon\in\{0,1\}$. The same exact rational-power comparisons used for line guards compute each interval of eligible indices, including singleton target guards and unbounded index intervals. The hypothetical orbit agrees with the actual orbit up to and including its first reset-cell visit, followed by the constant $c$ from the next time onward. This gives the decision also for zero slopes.

**Unbounded corridor support and arbitrarily many primes.** Fix distinct odd primes $q_1,\ldots,q_r$, $r\ge1$. Partition $[0,1)$ into $A=[0,1/4)$, $B=[1/4,3/4)$, and $r$ nonempty rational half-open cells partitioning $[3/4,1)$. Use multipliers $4$, $1/2$, and $q_j/2^{\lceil\log_2 q_j\rceil+1}$, respectively, with common center zero. The graph is strongly connected. The first cell maps onto $[0,1)$, and all other cells map into $[0,1/2)$ and can return to $A$ within at most two more steps. Both $A$ and $B$ have self-loops of opposite 2-height weights, so the test of Theorem 1 on this partition fails. Their weights in the exponent of 2 are $+2,-1$. The coordinate for $q_j$ increases by one on its own cell and stays fixed on the other cells. Each successful abstract walk has a fixed total visit count to each $q_j$ cell. Thus the $q_j$ coordinates at intermediate vertices have finitely many choices, while the exponent of 2 can remain unbounded in the abstract sets. The other coordinates are constant, and Theorem 2 applies uniformly in $r$.

For an explicit unbounded abstract intermediate set take $s=1/10$, $t=1/20$, both in $A$. The signed vertex is positive with no sign changes. For every $k\ge1$ the graph permits $k$ loops on $A$, a transition $A\to B$, $2k+2$ loops on $B$, then $B\to A$. Its weight on the exponent of 2 is $2k+2-(2k+2)-1=-1=v_2(t)-v_2(s)$, and all other exponent differences vanish. At the intermediate $B$ vertex after entering, the exponent is $v_2(s)+2k+2$, unbounded as $k$ varies. Equally, a walk can enter $B$, loop first, return to $A$ and take compensating $A$ loops. This shows why tracking the exact guards with a one-counter system can extend finite-grid search. For this pair the first few orbit points are $1/10\to2/5\to1/5\to4/5\to\cdots$. The construction of the unbounded abstract walks is independent of whether a particular guarded orbit reaches the chosen target.

**A fixed-map distinction under all uniform finite refinements.** Consider $I=[-1,1]$ and the rules $2x/3$ on $[-1,0)$, $3x/2$ on $[0,1/2)$, and $-x$ on $[1/2,1]$. Their absolute exponent vectors have rank one, so Theorem 2 decides every rational pair. For any odd integer $N>2$, put $s=1/N$, and let $j$ be the least number of positive multiplications by $3/2$ required to reach $[1/2,1]$. After the sign change, $j$ multiplications by $2/3$ yield $t=-s$. This is the first hit of $t$, since after the sign change the absolute values strictly decrease. At both endpoints the 2-height is zero, while it is $j$ before the sign change. Thus the excursion is unbounded as $N$ grows, even with both endpoint 2-heights fixed.

Fix any finite rational interval refinement with $m$ cells and take $N$ so large that $j>m$. The actual hitting itinerary repeats a refined cell in the initial $3/2$ phase and repeats one in the terminal $2/3$ phase. The respective closed subwalks have positive and negative 2-height weights. Decomposing them into simple cycles preserves one positive cycle in the first and one negative cycle in the second. The first can reach the second along the itinerary. Hence no single finite refinement passes the weighted-cycle test for all pairs for this fixed map. A refinement chosen separately for a particular pair is a different condition.

## What the unrestricted cases require

Two-dimensional piecewise-affine Turing simulations and one-dimensional piecewise-rational simulations use an extra real register or nonlinear rational branches, respectively. Neither construction provides a one-register interval-affine compilation. Conjugating two affine rules with distinct fixed points to share one fixed point is impossible under an affine change of coordinates. This is where the additive arithmetic description in Theorem 2 stops working. Arbitrary changes of branch translation can cancel in $p$-adic arithmetic. Theorem 1 avoids that issue using inequalities in both time directions, but a positive cycle followed by a negative cycle prevents its graph-only bound. Opposing cycles may already occur in strongly connected graphs. That failure does not tell whether the actual rational orbit can realize arbitrary excursions. [Kurganskyy, Potapov and Sancho Caparrini, *Computation in One-Dimensional Piecewise Maps*](https://idus.us.es/server/api/core/bitstreams/a8c2f38a-1721-468c-a251-1b0664f5a26a/content), [Varonka and Watanabe, MFCS 2025, §1](https://doi.org/10.4230/LIPIcs.MFCS.2025.92).

The weighted graph bound, the effective line cover and the guarded one-counter proof are informal mathematical proofs. The inputs have exact rational coefficients and endpoint rules throughout.
