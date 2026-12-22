# Unbounded gonality gaps in simple cubic graphs

For a finite connected simple graph let $\gamma$ denote divisorial gonality and $\mu$ multiplicity-free gonality. We prove the following two statements.

1. For every $n\ge3$ there are simple cubic graphs with $\gamma=4n$ and $\mu\ge 4n+\lceil n/6\rceil$.
2. For each integer $g\ge5$ there are infinitely many pairwise nonisomorphic connected simple cubic graphs with $\gamma=g<\mu$.

These answer questions (1) and (3) in §6 of [Tyler B. Hughes, Simple Cubic Graphs with Divisorial Gonality 4 and Multiplicity-Free Gonality 5](https://hexagonmath.org/pdf/2612.03192v1#page=12). The key is to link many graphs at widely spaced heights. In each copy a drop of integral slope forces a repeated chip unless the copy receives extra chips.

## Chip-firing

Write $Lf(v)=\sum_{u\sim v}(f(v)-f(u))$. Divisors are integer chip counts, equivalent modulo $L$ of integer functions. An effective (nonnegative) divisor has positive rank if its effective equivalents collectively cover all vertices. Gonality minimizes its degree (total chips), and the multiplicity-free version requires the initial counts to be at most one.

Firing a set subtracts $L$ of its indicator. It is legal if each member can pay one chip per edge leaving the set. Any two effective equivalents $D,E=D-Lf$ are connected by legal firings. Normalize $\min f=0$ and fire the maximum set when $f$ is nonconstant. This is legal since at a maximum $Lf$ is at least the number of outgoing edges. Subtract that indicator from $f$ and repeat.

## A strip of width $b$

Take $b=4$ or $b\ge6$, and a large $T\equiv3\pmod4$. Heights run from 0 to $T$. Orient edges between different heights upwards for description only. There are $b-4$ ordinary vertical paths with one vertex per height. Add two systems.

* At height zero start a vertex $a$ of system A. Its edge jumps to a split at 2. Each split sends edges to two ordinary vertices one level higher, which both send edges to a merge one further level up. Each merge jumps two levels to the next split. Thus A splits at heights congruent to 2 and merges at 0 modulo 4, counting $a$ as an initial merge.
* Start system B with two vertices $p,q$ at zero leading to a merge at 1. Continue by the same rule, so B splits at 3 and merges at 1 modulo 4.

Stop at height $T$, where B has a final split and A has two ordinary endpoints. Join the $b-1$ vertices at each end by a cycle in any fixed order.

Between each interior height $i\equiv3\pmod4$ and $i+1$, swap the heads of one A edge and one B edge between these levels. Thus one A ordinary vertex feeds a B ordinary vertex and the B split feeds the A merge as well as the other B ordinary vertex. Incoming and outgoing counts are unchanged. Label ordinary pairs consistently and make the same choice each time.

At each interior height the ordinary vertices need one more incident edge each. Pair them horizontally. When their number is odd, take three of them to a new common center at that height and pair the rest. This is possible since there are either $b-4$ or $b-2$ ordinary vertices. Use a periodic choice connecting every vertical path to A or B within a period. At successive heights congruent to 3 cycle through the vertical paths, pairing the selected path with an A ordinary vertex when the count is even, or grouping it with both A ordinary vertices when odd. Complete remaining pairs in fixed order. At other heights use any fixed choice for that residue. With no vertical paths simply pair the two ordinary vertices whenever present.

This gives simple connected cubic graphs. The infinite periodic interior is connected even without the ends. Indeed at least one branch of each split continues through to its intended merge. The exchanges join the systems, and the horizontal connections join every path. In particular vertices in any fixed number of consecutive periods can be connected by paths of bounded length within a bounded enlargement, uniformly under translation by periods.

For width four we also use variants subdividing selected interior horizontal edges between ordinary pairs by vertices of degree two at the same height. We also allow subdivision of the bottom edge $pq$. We retain the original edges elsewhere. The uniform path bounds persist even for irregular choices since each edge is replaced by at most two edges.

## The moving divisors

Write $h$ for height. Give each nonhorizontal edge weight equal to its height increase, one or two. Entering and leaving weights balance at every interior vertex, and the weight crossing any cut between successive heights is $b$. In particular $Lh=0$ in the interior.

Let $D_0$ give two chips to $a$, one to every other original bottom vertex and zero elsewhere. For $0\le t\le T$ put

$$
D_t=D_0-L(t-h)_+ .
$$

At level $t$ this gives two chips to the unique split or merge, one per ordinary vertex, and none to any horizontal center or subdivision vertex. If a jump skips $t$, each endpoint also gets one chip. These formulas follow edge by edge from the weight balance, including the reversed rule at the top. The divisors cover all original vertices. Firing the complement of a horizontal center or subdivision vertex sends three or two chips respectively to it. Hence the class has positive rank.

**Every effective representative has a double at a split or merge.** To prove this, delete the support of an interior $D_t$. There is a connected lower part and a connected upper part, and possibly an isolated center or subdivision vertex at $t$, called the hub. Indeed each remaining vertex below can descend to the bottom cycle and each above can ascend to the top cycle, with horizontal centers using a neighbor first. When a jump skips $t$, its lower endpoint is a merge with no other upward edge and its upper endpoint a split with no other downward edge. Deleting them does not interrupt these paths. At an end this may delete one cycle vertex, leaving a connected path.

A legal firing containing a zero vertex must include all its neighbors. Thus either empty part, if included, forces its adjacent support vertices. With just the lower part included, the level vertices are forced, as is the lower endpoint of any skipping jump. The upper endpoint cannot be included since it would have to pay two chips upwards. The ordinary vertices must include their hub when present since they already pay upwards. This is exactly the move to $D_{t+1}$. The reverse choice gives $D_{t-1}$. With neither part included no support vertex can pay its exterior edges. With both included the only proper possibility is to omit the hub. The resulting state retains the level double.

In this last state the neighbors of the hub now have zero chips and connect both sides. In width four this leaves just the hub and the double occupied. In larger widths other ordinary singles may remain, but each has both a lower and an upper neighbor in the connected empty part. A hub occurs only when there is at least one ordinary group at the level. If there is also a skipping jump, its two occupied endpoints still have two neighbors each in the joined empty part. Thus firing that part forces all original support vertices that remain occupied, and forces the hub as well. Without it no occupied vertex except the hub can fire, even jointly, since the double has three neighbors in the empty part, and each remaining single has at least two. Firing the hub returns to $D_t$.

At an end, if the interior is excluded, any firing single must include both cycle neighbors, propagating around the cycle. The double alone cannot fire. If the interior is included it forces all original cycle vertices. Thus the only extra possibility at a subdivided bottom is the move to $2a+2w$, where $w$ subdivides $pq$. There the empty vertices are connected and force both occupied vertices. Since $a,w$ are nonadjacent and $a$ has degree three, only $w$ can fire properly, returning to $D_0$. This proves the assertion by legal connectivity.

## Integral slopes on long intervals

We give the argument also for strips joined periodically by horizontal edges and auxiliary vertices, provided the infinite periodic interior is connected, height is harmonic there and the total weight of a cut is a constant $B$. For a single strip $B=b$. All periods and widths are fixed while the number of periods grows.

Suppose $Lf=D-E$ for effective divisors of degree at most a fixed $d$, with $f$ integral. Every edge difference has absolute value at most $d$. Indeed sum $Lf$ over a superlevel set separating the two endpoint values. All crossing terms have the same sign and their sum is at most $d$. Write $J_i$ for the sum of $f(u)-f(v)$ over edges crossing upwards through the cut above height $i$. It equals the total of $D-E$ through height $i$.

On a long interior interval with no charges from either divisor, $J_i=J$ is constant. Then $u=f+(J/B)h$ is harmonic with zero flux there, with edge differences bounded by $d+2d/B$ and in $\frac1B\mathbb Z$. On a slightly shorter interval of vertices $S$ the internal energy satisfies

$$
\sum_{\{v,z\}\subset S,\ v\sim z}(u(v)-u(z))^2
=-\sum_{v\in S,\ z\notin S,\ v\sim z} u(v)(u(v)-u(z)).
$$

This follows by summing $u(v)Lu(v)=0$. At each end separately the boundary differences sum to zero, so we may subtract one common value from the factors $u(v)$ there. Their oscillation is bounded independently of length by the bounded connecting paths in the periodic interior and the edge bound. Thus energy is bounded independently of length. Each nonzero edge costs at least $1/B^2$, so a sufficiently long interval has a run of any prescribed fixed length with all internal differences zero for $u$. By periodic connectivity, after trimming the run we obtain a band of at least ten consecutive levels with $f=C-(J/B)h$. A unit edge forces $J/B$ integral.

This local argument needs only harmonicity, the edge bound and a long interval modeled on the specified periodic graph. In particular it applies inside one copy between widely spaced connections, regardless of conditions outside. In this local use the bound $|J|\le Bd$ from counting crossing edges suffices in place of $|J|\le d$.

**Consequence for rank.** For sufficiently long graphs and $d<2B$, every effective positive-rank $D$ of degree at most $d$ is equivalent to $D_t+R$ for some effective $R$ of degree $\deg D-B$. Here $D_t$ denotes the sum of the moving divisors in the joined case.

Indeed choose a long interval of interior heights free of $D$, possible since at most $d$ heights are occupied. Reach a vertex at its middle by $E=D-Lf\ge0$. The flux is nonincreasing on this interval and drops strictly at the middle. Consequently it is nonzero throughout at least one half (positive before the drop or negative after it). Removing the at most $d$ heights occupied by $E$ leaves a long subinterval with constant nonzero flux $J$. Interchange $D,E$ and negate $f$ if necessary so $J>0$. The integral slope result forces $J=B$.

Take $t$ well inside the resulting affine band. Define $s=f-(C-t)$ through level $t$, and zero above. Then $D-Ls$ equals $E$ well below the cut, $D$ well above, and $D_t$ near the cut since $s=(t-h)_+$ there. This proves the consequence.

Taking $d=B=b$ proves the claim for all $g=b\ge6$ and also proves uniqueness of the degree-four positive-rank class on the long width-four variants.

## Degree five

Use a long width-four strip with just the subdivision $w$ of $pq$. Connect $w$ by a bridge to the following graph at $z$. Start with a triangle $x,y,u$ and subdivide $xy$ by $z$. Give $x,y,u$ respective new neighbors $x',y',u'$, join these three new vertices to one common center, and connect them by a matching to a fresh terminal triangle. This completes a connected simple cubic graph.

On the attached graph alone $2z+u$ has positive rank. Firing $z$ gives $x+y+u$, and firing the initial subdivided triangle moves these three chips to the primed vertices. Firing the complement of the center reaches it, or firing all except the terminal triangle reaches that triangle. In contrast $5z$ fails to reach a terminal vertex. Fire $z$ twice and then $\{z,x,y\}$ to get $z+2u+x'+y'$. Burn from a terminal vertex, marking a vertex when it has more marked neighbors than chips. The terminal triangle burns, then $u'$, the center, $x',y'$, then $x,y$, and finally $u,z$. This excludes any equivalent effective divisor reaching the starting vertex. Indeed a nonconstant firing script normalized to vanish at the start and increasing its chip count must have a positive maximum. Its maximum set could fire legally without the start, contradicting the first vertex of that set to burn.

Across the bridge a chip can move freely between $w,z$ by firing one side. Internal equivalences lift by extending a script constantly across the opposite side. Thus $D_0+u$ has positive rank since $D_0\sim2a+2w$ on the strip.

Conversely, collapsing either side to the attachment vertex on the other preserves equivalence and positive rank on the retained side (sum the Laplacian over the collapsed part). For a positive-rank divisor of degree at most five, take an effective representative minimizing the number $m$ of chips on the attachment, counting $z$ there. Then $m\ge1$, since otherwise projection to the attachment would give at most five chips all at $z$. Furthermore the remaining strip divisor has positive rank on the strip. In any equivalent effective representative reaching a strip vertex the attachment contains at least $m$ chips, and subtracting $mw$ from both projections proves the assertion. Hence the degree is five and $m=1$. For any multiplicity-free representative, projection to the strip and subtraction of $w$ leaves an effective divisor in that degree-four class, multiplicity-free away from $w$. This contradicts the compulsory double at a split or merge and proves the degree-five claim.

## Unbounded gaps

Fix $n\ge3$. Take $n$ copies of the width-four strip. At heights $H,2H,\ldots,mH$, where $H$ is a sufficiently large multiple of four and $T=(m+1)H+3$, subdivide the ordinary horizontal pair in each copy by a vertex $w_i$ (index $i$ denotes the copy). At each such height add a new cycle of length $n$ with vertices $c_i$ and edges $w_i c_i$. All the added vertices are at that height. The graph is simple, connected and cubic, and its infinite periodic interior is connected. The total width is $B=4n$.

The sum of the moving divisors has positive rank. At a connection height fire the complement of all $w_i,c_i$ at that height. Each $w_i$ now has two chips. Firing the complement of the cycle sends one chip to every $c_i$. This covers the added vertices. The rank consequence above, with $H$ fixed and $m$ sufficiently large, gives $\gamma=4n$.

Suppose a multiplicity-free positive-rank $F$ has degree $4n+k$ with $0\le k<n/6$. By the rank consequence with $d=5n$ we have

$$
Lf=D_0+R-F,\qquad R\ge0,\qquad \deg R=k,
$$

where $D_0$ now sums all bottom divisors. At most $k$ copies contain a chip of $R$ (cycle vertices are outside the copies). We show that **each copy free of $R$ contains at least five chips of $F$**, counting its subdivision vertices but excluding the cycles.

Suppose such a copy contains at most four. In every gap between connection heights, including the end gaps, choose an interior band on this copy where $f=C-jh$ with $j$ an integer. This is possible by the local slope argument for the ordinary width-four strip. There are at most four occupied heights to avoid, and the edge bound is $5n$. We can choose $H$ in advance large enough for this, independently of $m$. The bands avoid $F$ and are away from both ends and all connections.

Read the slopes $j$ in order from bottom to top, adjoining an initial value 1 and a final value 0. Some consecutive values $j_-,j_+$ satisfy $s=j_- -j_+\ge1$. The region between those bands contains just one connection, or is an end region with no connection. Write $P$ for the restriction of $F$ to the region, cutting in the middle of the bands. At a connection put $\lambda=f(w_i)-f(c_i)$, and at an end put $\lambda=0$.

On the isolated copy with its degree-two subdivisions, we have

$$
sD_0^{(i)}\sim P+\lambda w_i,\qquad 4s=\deg P+\lambda,
$$

omitting the vertex term at an end. To see this, extend the script from the region to the rest of the copy by continuing the affine formulas on the two bands. Below, the extension contributes $j_-D_0^{(i)}$ at the bottom to its Laplacian, and above it contributes $-j_+D_T^{(i)}$ at the top. If the region contains the bottom, the original source already gives $D_0^{(i)}$, and if it contains the top there is no top term. The remaining Laplacian is $-P-\lambda w_i$ because removing the external edge subtracts its outgoing difference. Now use $D_T^{(i)}\sim D_0^{(i)}$ and sum degrees.

We verify below that all chosen slopes are 0 or 1. Consequently $s=1$ and $\lambda=4-\deg P\ge0$. This is impossible. The effective representative $P+\lambda w_i$ is multiplicity-free away from the subdivision, whereas every representative of the moving class has a double at a split or merge.

**Verification of the slope bound.** First, two charge-free affine bands within the same gap of the chosen copy must have the same slope. Indeed the flux is nonincreasing there since the copy has no $R$. A strict drop would be a positive integer slope drop. Extending the script as above, now without a connection, gives an effective multiplicity-free representative between the bands of degree four times the drop. Since there are at most four chips, the drop is one, which contradicts the repeated chip property. The identical argument at the bottom and top, with the adjoined slopes, shows that the first gap has slope 1 and the last slope 0. In these end comparisons the slope cannot increase, by the degree equality without a connection.

It remains to treat a gap between two connections at heights $l$ and $r=l+H$. Write $J_i^{(a)}$ for the upward flux of copy $a$ through the cut above level $i$. For the chosen copy, $J_i^{(a)}=4j$ except on a bounded number of cuts, uniformly in $H,m$. Indeed each interval between the at most four occupied heights has constant flux, and if sufficiently long contains an affine band by the local argument. All such bands have the same slope. Short intervals and the cuts next to connections account for only boundedly many exceptions.

For every copy $a$ we have

$$
\sum_{i=l}^{r-1}J_i^{(a)}
=4(f(w_a(l))-f(w_a(r)))+O_n(1).
$$

Here $w_a(l),w_a(r)$ are its two subdivision vertices. To verify the formula, sum the edge differences with multiplicity equal to the number of cuts crossed. Equivalently this is $-\sum_v f(v)Lh_*(v)$ on that copy, where $h_*=\min(r,\max(l,h))$. Its negative Laplacian is the moving divisor at $l$ minus that at $r$, by the formula for $D_t$. Each has mass four within bounded graph distance of its subdivision vertex by periodic connectivity. The uniform edge bound proves the estimate. At each connection all subdivision vertices are at bounded distance from each other via the cycle. Thus the average flux over the gap in every copy is $4j+O_n(1/H)$, by comparison with the chosen copy.

The total flux at any interior cut lies between $-k$ and $4n+k$ by summing $D_0+R-F$ below it. Averaging and summing over copies gives

$$
-k\le 4nj+O_n(1/H)\le4n+k.
$$

All constants here use only the fixed width-four interior, the edge bound $5n$ and the cycle size. Choose $H$ sufficiently large before choosing $m$. Since $k<n/6$ and $j$ is integral, $j\in\{0,1\}$ as required.

Finally $4n+k=\deg F\ge5(n-k)$ gives $6k\ge n$, a contradiction. This proves the unbounded gap.
