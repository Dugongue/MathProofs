# No fixed square of unweighted site influences gives the sharp comparison path

Consider a rectangular grid with all square-lattice edges retained and a center joined to the four corners of each unit face. Ordinary sites are independently open with probability $p$ and centers with probability $q$. Write $I_v$ and $J_f$ for the pivotal probabilities of an ordinary vertex and a face center for a two-terminal connection. The exterior may include fixed wiring and terminals.

The application is to the ordinary square-lattice site threshold $p_c$ at $q=0$. The point $(p,q)=(1/2,1/2)$ is self-dual. One can start there, decrease $q$ and increase $p$ fast enough to keep crossings likely. Can an optimal comparison inside a single fixed window reach $(p_c,0)$ exactly?

For the following class the answer is no, at every finite size. The proof constructs a larger window with a strictly stronger coefficient and then shows the improvement survives all the way to $q=0$. We use the averaging argument of [Xu, sections 4–5](https://hexagonmath.org/pdf/2611.01212v4) with a boundary estimate integrable at zero. The obstruction concerns centered faces and a specified class of influence inequalities. It does not cover the full range of signed auxiliary prices in parity interpolation.

## The observation allowed in a window

Let $V_m=[0,m]^2\cap\mathbb Z^2$ and let $F_m$ be its $m^2$ unit faces, $m\ge1$. Put $A_m=(m+1)^2$. Allow arbitrary fixed graph connections among the boundary vertices and two external terminals. A closed ordinary vertex is deleted, including all its incident connections. This finite family suffices to describe conditioning on the exterior of an interior square. Keep an edge between marked vertices whenever a path through fixed open exterior vertices joins them without other marked vertices internally.

Define
$$
 \beta_m(p,q)=\frac1{A_m}\max\left\{\sum_{f\in F_m} b_f:
 b_f\ge0,\quad \sum_{v\in V_m} I_v\ \ge\ \sum_{f\in F_m} b_f J_f
 \quad\text{for every exterior wiring}\right\}.
$$
Weights can be chosen separately at every parameter pair. They are shared by all exterior wirings there. The site side is unweighted. The factor $A_m$ accounts for the multiplicity of an ordinary site under translation.

This is a bounded finite linear program on $1/2\le p\le3/4$, $0\le q\le1$. For each $f$ with lower left corner $(i,j)$ attach the left terminal at $(0,j)$ and the right one at $(m,j+1)$. Open just the ordinary sites on row $j$ through column $i$ from the left, and row $j+1$ from column $i+1$ to the right. The only pair on these two segments sharing a unit face across the gap consists of the opposite corners of $f$. Thus $J_f\ge4^{-A_m}$ regardless of other centers, giving an upper bound on each weight. Zero weights are feasible.

**Theorem 1.** Set $R=20(m+1)$, $r=R+1$, $L=r+1$, and
$$
 d=\min(p,1-p,q,1-q),\qquad
 \eta=d^{(2r+1)^2+(2r)^2},\qquad
 \Delta=\frac{\eta}{A_m(2r+1)^2}.
$$
For every $k>2L$,
$$
 \boxed{\beta_k(p,q)\ \ge\
 \frac{(k-2L)^2}{(k+1)^2}\big(\beta_m(p,q)+\Delta\big).}
$$
In particular, on every compact subrectangle with $0<q<1$ some fixed larger window strictly improves the optimum throughout, with a uniform positive margin.

**Theorem 2.** Suppose $p(q)\in[1/2,3/4]$ is continuous and piecewise continuously differentiable on $[0,1/2]$, with $p(1/2)=1/2$ and
$$
 -p'(q)\,\beta_m(p(q),q)\ge1
$$
almost everywhere for some fixed $m$. Then $p(0)>p_c$.

## Forcing a single corner to decide

We first give the surgery underlying the strict gain. Take any center $j$ deep inside a larger window and use its lower left corner as the origin. Let $S_t$ be the ordinary sites at sup distance $t$. Condition on everything except the ordinary sites of $[-r,r]^2$ and the centers of faces inside it. Suppose some completion makes $j$ pivotal. In the completion with $j$ open take a simple terminal path. It passes through $j$. Keep the path up to its first hit $a$ of $S_r$ and from its last hit $b$ of $S_r$ onward. The ordinary perimeter separates the interior even in the centered graph. Since the chosen center is strictly interior, the two ports are distinct and cannot be adjacent, since an ordinary edge between them would bypass $j$. The exterior with only $a,b$ open on the perimeter cannot already join the terminals, by comparison with the completion with $j$ closed and its other bits unchanged.

We construct a translate $B$ of $V_m$ strictly inside the square and prescribe the remaining variables outside $B$ so that connection is exactly the event that one corner of $B$ is open. The prescription leaves all ordinary sites and internal centers of $B$ free.

**Entering the inner perimeter.** Bring $a,b$ to $x,y\in S_R$ respectively with perimeter distance at least two. Each step is axial or a diagonal through one opened face center. Use the following choices, up to square symmetries.

* For ports on opposite sides clamp their transverse coordinates to $[-R,R]$.
* For ports on the top side at coordinates $i<j'$, take inner top coordinates $\max(-R,i-1)$ and $\min(R,j'+1)$. The old gap was at least two.
* For ports on adjacent sides take their distances $i,j'$ from the common corner. Place the new ports on the corresponding sides at distances $\min(i,2R)$ and $\min(j',2R)$ from the new common corner. The old distances summed to at least two.

Choose any incident side for a corner port. In each case the moves have sup length one. A diagonal center touches no opposite outer port because its other outer corners are adjacent along the perimeter to its own port. In the corner-to-corner case the two other outer points are the two perimeter neighbors. The opened center and its outer port together can touch only the designated inner port and possibly an immediate perimeter neighbor of it. This follows by inspecting the unit square between the two perimeters. In particular neither touches the other inner port. All other centers in the region outside $B$ are closed.

**Turning the path.** The longer arc of $S_R$ between $x,y$ has length at least $4R$ and contains an entire side of length $2R$. Orient this side as the top, traversed from left to right. Open the part of the arc from $x$ to $(-2,R)$ and the part from $(0,R)$ to $y$. The gap between the two open portions has length two on top and at least two on the unused arc. Along each portion all sites are open. The perimeter is an induced cycle and the extra possible contacts from the outer ports cannot reach the opposite portion.

From $(-2,R)$ descend to $(-2,0)$ and then step to $(-1,0)$. From $(0,R)$ descend to $(0,1)$. Open these paths and take $B=[0,m]\times[-m,0]$ in the chosen coordinates. Close all other unprescribed ordinary sites in the region outside $B$, retaining $a,b$. The paths do not touch each other and their only ordinary contacts with $B$ are both at $(0,0)$. The two diagonal entry centers are far from $B$. Thus the desired response is exactly the single corner bit. Rotating or reflecting back gives an axis-aligned translated square.

## Counting the forced responses

Fix optimal weights in size $m$. In a size-$k$ test with any exterior wiring, let $D_z$ be the expected slack of the translated inequality on $z+V_m$, conditional slack being computed with the outside fixed and then averaged. The same weights apply to every translate. A window meeting the large boundary may have fixed wiring on that boundary, which still attaches only to the small window boundary. Each $D_z\ge0$. For the corner response the conditional slack is exactly one.

For any face $j$ with lower left coordinates in $[L,k-L-1]^2$, the surgery gives
$$
 \sum_{z \mid z+V_m\subseteq [-r,r]^2+\operatorname{ll}(j)} D_z
 \ \ge\ \eta J_j ,
$$
where $\operatorname{ll}(j)$ is its lower left corner. Indeed, condition on the exterior of that region. If pivotality is possible, one choice of $z$ and a prescription outside its small square have conditional probability at least $\eta$. This uses at most the displayed number of interior variables. If pivotality is impossible the required lower bound is zero. Average and use that the probability of possibility dominates the pivotal probability.

Each translate occurs for at most $(2r+1)^2$ choices of $j$. On the other hand summing the slacks over all translates counts each ordinary site at most $A_m$ times, and each deep face with weight $\sum b_f=A_m\beta_m$. Other center terms have nonpositive sign. Hence
$$
 \sum_{v\in V_k} I_v\ \ge\
 (\beta_m+\Delta)\sum_{j\ {\rm deep}}J_j .
$$
This is a feasible size-$k$ comparison for every wiring, with the same coefficient on all $(k-2L)^2$ deep faces. This proves Theorem 1.

## Passing a comparison to large crossings

We record a version allowing finitely many window sizes. Let $P(q)$ be a path as in Theorem 2 with the slope inequality valid at almost every point for some size from a fixed finite list, possibly depending on the point. We show $p_c\le P(0)$.

Write $H(p,q)$ for the probability of an open left-to-right crossing of a rectangle. The sources and targets are its left and right ordinary side vertices wired to separate terminals. The partial derivatives $H_p,H_q$ are the sums of the respective pivotal probabilities, by differentiating in separate parameters. A translated window touching a wired side sees the wire only at its boundary. Summing the size-$m$ inequalities over translates gives
$$
 H_p\ge\beta_m\sum_{j\ {\rm interior}}J_j
$$
for faces farther than the largest listed size from all sides. Along the path,
$$
 \frac{d}{dq} H(P(q),q)\le\sum_{j\ {\rm boundary}}J_j .
$$

Choose an integer $h$ larger than every listed size plus two. Average over centered rectangles with horizontal and vertical half-lengths $h(n+i),h(n+j)$ for $1\le i,j\le n$. Cover the boundary faces by two strips, one near the vertical sides and one near the horizontal sides, each of width at most $h-1$ and containing $O_h(n)$ centers. For a strip let $F$ be the crossing indicator and $G$ the indicator after decreasing its corresponding index by one. Use the same site variables in both. The new rectangle misses the strip's centers. Shrinking width helps horizontal crossing by path restriction, while shrinking height hinders it.

Let $Z$ be the sum of the centered occupation bits of these strip centers. By conditioning one bit at a time, independence and Hölder,
$$
 q(1-q)\sum_{f\ {\rm in\ strip}}J_f
 =\mathbb E[(F-G)Z]
 \le(\mathbb E|F-G|)^{3/4}(\mathbb E Z^4)^{1/4}.
$$
Independence gives $\mathbb E Z^4\le C_h(nq+n^2q^2)\le 2C_h n^2q$ for $n\ge1$. For either strip, averaging $\mathbb E|F-G|$ over the indices gives at most $1/n$ by monotonicity and telescoping. Concavity then bounds the average of the boundary sum by $O_h(n^{-1/4}q^{-3/4})$ for $0<q\le1/2$. Keeping the factor $q$ in the fourth moment makes this integrable to the endpoint.

At $p=q=1/2$ the averaged crossing probability is exactly $1/2$. Indeed a triangulated rectangle has either an open horizontal crossing or a closed vertical crossing, exclusively, and the average is invariant under rotation. The alternative follows by tracing the frontier of the open cluster attached to the left side, since consecutive closed neighbors on its frontier are adjacent in triangular faces. Integrating the averaged derivative bound shows that at $(P(0),0)$ the averaged probability is at least $1/2-O_h(n^{-1/4})$. If $P(0)<p_c$, finite subcritical susceptibility gives a contradiction. An ordinary crossing needs a cluster of size at least $2hn$ from one of $O_h(n)$ starting sites, and for an integrable nonnegative variable $X$, $n\Pr(X\ge n)\to0$. We use the classical site sharpness theorem as in [Xu, section 5](https://hexagonmath.org/pdf/2611.01212v4).

## Preserving a strict improvement to the endpoint

For fixed $q$ and $p,p'\in[1/2,3/4]$,
$$
 \beta_m(p',q)\ge e^{-8A_m|p'-p|}\beta_m(p,q).
$$
Indeed any pivotal probability is a sum of nonnegative terms involving at most $A_m$ factors $p$ or $1-p$. Every nonzero term changes by a factor between $e^{-4A_m|p'-p|}$ and $e^{4A_m|p'-p|}$, by the logarithmic derivative. This comparison also handles zero probabilities. Thus multiplying feasible weights by the displayed smaller factor preserves feasibility.

Choose $0<a<b<1/2$. By Theorem 1 and the uniform upper bound on $\beta_m$, some $k$ and $\rho>0$ satisfy $\beta_k\ge(1+\rho)\beta_m$ throughout $[1/2,3/4]\times[a,b]$. Let $f(q)$ be one on $[0,a]$, linear from one to zero on $[a,b]$, and zero beyond. Put
$$
 C=16A_m,\qquad e(q)=\varepsilon f(q)\exp(-Cp(q)),\qquad P(q)=p(q)-e(q).
$$
For sufficiently small positive $\varepsilon$ this stays in the required range. Indeed the uniform bound $\beta_m\le M$ with $M>0$ gives $-p'\ge1/M$, so $p(q)-1/2\ge(1/2-b)/M$ through $b$.

Below $a$, $-P'=(-p')(1+Ce)$. Since $1+x\ge\exp(x/2)$ for $0\le x\le1$, the change compensates for the possible loss of coefficient at size $m$. On $[a,b]$,
$$
 -P'\ge(-p')(1+Ce)-\varepsilon/(b-a)
 \ge(-p')\big(1-M\varepsilon/(b-a)\big).
$$
Thus $-P'\beta_k(P(q),q)\ge1$ there for small enough $\varepsilon$, since the lower factor $(1-M\varepsilon/(b-a))e^{-8A_k\varepsilon}(1+\rho)$ tends to $1+\rho$. Beyond $b$ nothing changes. Applying the large crossing result with sizes $m,k$ yields
$$
 p_c\le P(0)=p(0)-\varepsilon e^{-Cp(0)}<p(0).
$$
This proves Theorem 2.

The same perturbation works for any fixed finite menu by choosing one common $k$ giving a uniform gain on $[a,b]$ over every member, and taking $M$ and $C$ large enough for the entire menu. The theorem does not exclude an exact differential law obtained by controlling arbitrarily large neighborhoods. It leaves open the evaluation of the limiting coefficient, whether it equals the slope needed at criticality, and the value of $p_c$.

[Routing checks](window_checks.py) exhaust all 380,620 pairs of nonadjacent ports on the three shells for $m=1,2,3$. They check the induced connections to the corner and the absence of a bypass. The general proof is geometric.
