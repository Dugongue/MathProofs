# Recurrence on the ladder and worst-case cover bounds for greedy walks

## Problems and results

We use the walk in [Orenshtein and Shinkar, *Greedy Random Walk*, §4.3, questions 5, 6, 7 and 9](https://arxiv.org/pdf/1101.5711v4#page=18), also [published in Combinatorics, Probability and Computing](https://doi.org/10.1017/S0963548313000552). An edge is fresh until its first traversal in either direction. If the current vertex has a fresh incident edge, take one uniformly at random. Otherwise take a simple random walk step, choosing uniformly among all neighbors. We call this a repeated step. The distinction depends only on the state just before the step.

**Theorem 1 (question 9).** On the infinite ladder $\mathbb Z\square K_2$, the walk is recurrent. Every vertex is visited infinitely often almost surely.

**Theorem 2 (questions 5 and 6, worst-case bounds).** On every finite connected simple graph with $n\ge2$ vertices and $m$ edges, from any starting point,
$$
       \mathbb E T_y\ \le\ \mathbb E C_V\ \le\ \mathbb E C_E
                      \ \le\ m+4m(n-1).
$$
Here $T_y$ is the first hitting time of vertex $y$, and $C_V,C_E$ are the first times all vertices, respectively all edges, have been visited. The bound is sharp in order on families ranging from sparse to dense. In particular the worst-case order in $n$ alone is $n^3$ even for hitting a single specified vertex. This answers the requests for bounds in the worst-case sense. It does not give sharp orders for every graph or every prescribed pair $(n,m)$.

**Theorem 3 (question 7, position mixing).** The greedy walk can mix asymptotically more slowly than ordinary walk, even on nonbipartite graphs of bounded degree. We specify the mixing convention in Section 6.

We also give a graph-dependent exponential tail, an $O(m\log n)$ edge cover bound on regular expanders regardless of parity, and sharp order $n^2$ for finite circular ladders. The upper bounds in Sections 3–4 allow **any** nonanticipating rule at fresh steps. The ladder recurrence uses the uniform rule.

For comparison, [Huang, Liu, Sidoravicius and Xiang, Theorem 1.1](https://doi.org/10.1214/21-ECP407) prove recurrence for the once-reinforced walk on the ladder with positive traversed-edge weight $\delta\in(0,1)$. They also use horizontal cut estimates. Here a traversed edge is assigned weight zero whenever a fresh option exists, with uniform fallback at exhausted vertices. The previous theorem does not include this endpoint and recurrence does not follow by taking limits of finite paths alone. Section 7 shows why the width and parity of a strip matter.

## 1. A local reversal on the ladder

Write a vertex as $(i,a)$ with $i\in\mathbb Z$, $a\in\{0,1\}$. Each level has a rung. A cut between successive levels contains two horizontal edges. Consider the first entrance to level $i+1$ from a walk started at level zero, where $i\ge0$. The cut has now been crossed on one rail, and everything strictly to its right is fresh. We count a success if within the **next 14 steps** the first return to level $i$ takes the other rail.

**Finite claim.** Conditional on the entire history at first entrance, the success probability is
$$
                 p_*=\frac{6000037}{11943936}>\frac{251}{500}.
$$
Only the inequality matters. To reproduce the exact count, translate the cut to $0,1$, and name the entering rail zero. No information left of level one can affect moves before the return, except the used crossing edge. Each decision among $j=1,2,3$ options can be sampled using one uniform letter of a six-letter alphabet.

Here is the full finite recurrence. The live state is the vertex $x$ and the set $U$ of used edges in the half ladder, including the initial edge. Initialize weight one at $x=(1,0)$ with $U=\{\{(0,0),(1,0)\}\}$ and success weight $S=0$. For each step form a new table, multiplying $S$ by six. For every old live state of weight $w$, let $A$ be the neighbors joined to $x$ by edges outside $U$, or all three neighbors if none. For each $z\in A$:

* Add $6w/|A|$ to $S$ if $z=(0,1)$.
* Discard the branch if $z=(0,0)$.
* Otherwise add $6w/|A|$ to the new live weight at $(z,U\cup\{\{x,z\}\})$.

This counts exactly the successful prefixes with arbitrary continuation through the indicated step. As checks on the enumeration, the cumulative probabilities $S/6^t$ are

| $t$ | 2 | 4 | 6 | 8 | 10 | 12 | 14 |
|---|---|---|---|---|---|---|---|
| Probability | $1/4$ | $5/16$ | $71/192$ | $319/768$ | $4165/9216$ | $159221/331776$ | $6000037/11943936$ |

In particular $S=39366242757$ at step fourteen. The exact integer enumeration is in [Check.py](Check.py). The claim concerns a bounded prefix and involves no simulated probabilities.

## 2. Why the local inequality forbids escape

Write $X_t$ for the level and start at $X_0=0$. Let $M_t=\max_{s\le t} X_s$. Write
$$
                   X_t=F_t+W_{J_t}
$$
where $F_t$ sums the signed horizontal displacements of all fresh steps and $J_t$ counts the repeated steps. To generate repeated steps, use a separate stream of independent choices with horizontal increments $-1,0,1$ each of probability $1/3$. Their unrestricted partial sums are $W_j$. This implementation has the desired conditional transition law. No independence of $J_t$ and $W$ is required.

For cuts to the left of the origin, the first crossing goes left and the second can contribute at most one to the right. Their fresh contributions are always nonpositive. For a cut to the right, the total fresh contribution at any time is at most two. After a successful reversal it is permanently zero.

Here is the concentration argument without conditioning on eventual escape. For each congruence class of $i$ modulo 15, consider first entrances to the levels $i+1$ in increasing order, whenever they occur. The first 14 steps following each such entrance finish before the next entrance in this class. At each entrance the success indicator has conditional mean $p_*$, regardless of previous indicators. To see precisely what this implies, the probability that the first $b$ entrances occur and give a specified binary sequence with $j$ successes is at most $p_*^j(1-p_*)^{b-j}$. Condition at the last entrance and induct, dropping the requirement that the next entrance occurs at each induction step. Therefore ordinary binomial lower tail bounds and Borel–Cantelli imply that on $\sup_t M_t=\infty$, in each class at least a fraction $251/500$ of the first $b$ tests succeed for all sufficiently large $b$, almost surely.

At time $t$, at most fourteen of the $M_t$ rightward first crossings can still be within their test windows. Hence, almost surely, there is a finite random constant $C\ge0$ such that
$$
               F_t\le c M_t+C\quad\text{for all }t,\qquad
               c=2(1-251/500)=249/250<1 .
$$
This also holds when the right maximum stays bounded, by enlarging $C$.

At a time realizing the running maximum, $W_{J_s}\ge(1-c)M_t-C$. Thus with $W_j^*=\max_{h\le j} W_h$,
$$
 M_t\le\frac{W^*_{J_t}+C}{1-c},\qquad
 X_t\le W_{J_t}+\frac{c}{1-c}W^*_{J_t}+\frac{C}{1-c}.              \tag{1}
$$
In particular unboundedness to the right forces infinitely many repeated steps.

For any fixed $A>0$, almost surely $\liminf_j(W_j+A W^*_j)=-\infty$. Here is an elementary verification. Start at the first hit of $2^h$. Before hitting $2^{h+1}$, the probability to hit $-K2^h$ is $1/(K+2)$ for an integer $K>2A$, by gambler's ruin. The trials between these successive record times are independent by the strong Markov property and all record times are finite almost surely. There are infinitely many successes, with $W_j^*\le 2^{h+1}$ at the corresponding negative hits. This proves the assertion.

Since $J_t$ runs through every nonnegative integer if unbounded, (1) shows that unboundedness to the right forces unboundedness to the left almost surely. Reflection gives the converse. The walk cannot remain bounded in both directions. Indeed, on any fixed finite visited set there are only finitely many fresh steps, after which $W$ alone gives unbounded displacement. Thus level zero is crossed infinitely often and at least one vertex is visited infinitely often. At each such vertex its incident edges are eventually exhausted and all neighbors are subsequently visited infinitely often almost surely, by independent uniform choices at successive repeated departures. Countability and connectivity prove Theorem 1.

The proof uses only a bounded first-return test exceeding one half. A lower bound on immediate reversals alone would miss the threshold. The finite calculation includes paths that use already traversed edges.

## 3. Paying for all fresh steps only once

Write $h(x,y)$ for the ordinary simple random walk mean hitting time, with $h(y,y)=0$. We use the usual first-step and triangle inequalities (see also [Aldous and Fill, chapters 2–3](https://www.stat.berkeley.edu/~aldous/RWG/book.pdf)). For any fixed destination $y$ a repeated step from $x\ne y$ gives conditional mean change $-1$ in $h(\cdot,y)$. A fresh step from $u$ to $v$, however selected, increases the same potential by at most $h(v,u)$, since a walk from $v$ can first go to $u$ and then proceed to $y$. The latter charge is independent of the destination.

For a fixed source $x$ and target $y$ this already gives
$$
 \mathbb E_x T_y \le m+h(x,y)+
           \sum_{\{u,v\}\in E}|h(u,y)-h(v,y)|.                     \tag{2}
$$
Sum the conditional changes up to hitting $y$ or a deterministic cutoff. The fresh increases are bounded pathwise by the absolute-gradient sum since each edge can be fresh only once. Drop the nonnegative final potential and let the cutoff grow. There are at most $m$ fresh steps.

For the full cover, prescribe a closed tour of an arbitrary spanning tree from $x$, traversing each tree edge once in each direction. The tour specifies a sequence of destinations, not steps of the greedy walk. Include the initial vertex as first destination. Hold a destination $y$ until the walker is there **and** no incident edge there is fresh. If it reaches $y$ earlier, its next step is necessarily fresh and its increase is already covered by the general fresh charge. Thus at every repeated step the current destination differs from the walker's vertex. Continue even beyond edge cover if necessary. When a destination is discharged the old potential is zero and switching to the next one adds exactly the corresponding ordinary hitting time between consecutive tour vertices. The initial potential is zero.

In total,
$$
 \mathbb E[\text{repeated steps through tour completion}]
 \le \sum_{\{u,v\}\in T}(h(u,v)+h(v,u))
     +\sum_{\{u,v\}\in E}\max(h(u,v),h(v,u)).
$$
Here $T$ denotes the spanning tree. The same deterministic cutoff argument applies before assuming that the tour finishes. The estimate and the finite fresh budget imply almost sure completion.

For any vertex $u$ one has $\sum_{v\sim u}h(v,u)=2m-\deg(u)$. Indeed the graph Laplacian applied to $h(\cdot,u)$ equals the degree vector away from $u$, and its entries sum to zero. The identity follows at $u$. Hence
$$
                  \sum_{\{u,v\}\in E}(h(u,v)+h(v,u))=2m(n-1).
$$
Both tour charges are bounded by this sum. At completion every vertex has been exhausted. This proves the upper bound of Theorem 2.

### A matching family, including vertex hitting

Fix a connected even-degree graph $B$ with $b$ edges and a vertex $u$. Add two paths from a **middle** starting vertex $s$, one of length $L$ to $u$ and the other of length $L$ to the target. The only intersection of the two paths is $s$, which has degree two. The walk initially takes the entire route to $u$ with probability $1/2$. Conditional on this event it must get back to $s$ before proceeding to the target. Up to that return, all remaining fresh excursions are inside $B$ and closed by parity, so erasing them gives ordinary simple random walk from $u$ to $s$. The expected time of the latter is
$$
                        \sum_{i=0}^{L-1}(2b+2i+1)=2bL+L^2.
$$
Indeed for the next path edge, the component behind it has $b+i$ edges. Summing the hitting equations over that component gives the stated mean $2(b+i)+1$ to cross the edge. Thus $\mathbb E T_y\ge bL+L^2/2$.

Take $L$ vertices in $B$, cyclically ordered, with edges at circular distances $1$ through $r$, $1\le r<L/2$. Then $b=Lr$, $m=Lr+2L$ and $n=3L$. This yields order $mn$ uniformly throughout this family. For arbitrary sufficiently large order use path lengths equal to the integer part of one third the order and put all remaining vertices in the even-degree graph, choosing its degree proportional to the order for the cubic example.

## 4. Exponential tails and regular expanders

For fixed $y$ put $M_y=\max_x h(x,y)$ and $V_y=\sum_{\{u,v\}\in E}|h(u,y)-h(v,y)|$. Write $M=\max_y M_y$, $V=\max_y V_y$. Then for every integer $a\ge0$,
$$
                   \Pr(C_E>m+a)\le 2n\exp((V-a/2)/M)
                   \quad\text{when }a\ge2V.                     \tag{3}
$$
For the proof, continue the walk forever and stop at the first visit to $y$ with no fresh incident edge. Before this stop, $f=1+h(\cdot,y)/M$ belongs to $[1,2]$. At a repeated step the conditional expectation of the new $f$ is at most the old $f$ times $\exp(-1/(2M))$. At a fresh step across $e$ its increase as a ratio is at most $\exp(|\nabla_e h(\cdot,y)|/M)$. Consequently $f$ times the exponential of (repeated count divided by $2M$ minus accumulated fresh absolute gradients divided by $M$), stopped as specified, is a nonnegative supermartingale starting at most two. At time $m+a$, on the event of no stop, its value is at least $\exp((a/2-V)/M)$. Apply Markov's inequality and sum over vertices, since some vertex has not yet been exhausted on failure of edge cover. In particular
$$
                       \mathbb E C_E \le m+2V+O(M\log n).
$$

For a regular graph of degree $d$ with lazy spectral gap $\lambda>0$, let $P$ be the lazy transition matrix and $\Pi$ the uniform averaging matrix. Put $G=\sum_{j\ge0}(P^j-\Pi)$. Then $h(x,y)=n(G(y,y)-G(x,y))/2$ by the hitting equations. The operator norm bound $\|G\|_{\rm op}\le1/\lambda$ gives $M\le n/\lambda$. Each column of $P^j-\Pi$ has sum of absolute values at most $\min(2,\sqrt n(1-\lambda)^j)$. Summing gives $O(\log n/\lambda)$, so $V=O(nd\log n/\lambda)$ by bounding each edge difference by the two absolute endpoint values of the column of $G$. Thus for regular expanders the expected edge cover is $O(m\log n)$ even for odd degree. This last order can also be bounded by escape estimates of the type in [Orenshtein and Shinkar, §2.2](https://arxiv.org/pdf/1101.5711v4#page=7). We include the argument for the gradient and tail formulation.

## 5. Circular ladders

For $C_L\square K_2$, both the expected vertex cover and the expected edge cover under the uniform rule are $\Theta(L^2)$. Theorem 2 gives the upper bound. Couple to the infinite ladder until first hitting absolute level $r=\lfloor L/4\rfloor$, which is necessary for cover. The finite neighborhood used before this hit embeds with no identifications for large $L$. For either side, the number of successful reversals among the first $r$ cuts if reached exceeds $251r/500$ with probability $1-o(1)$, by the binomial bound in Section 2 and its reflection (more precisely the event of reaching the cuts and failing the estimate has probability $o(1)$). Allowing for 14 unfinished tests, the displacement in repeated steps toward the side reached is then at least $r/250-28$. By the martingale maximal inequality,
$$
 \Pr\left(\max_{j\le b}|W_j|\ge r/500\right)\le 2b/(3(r/500)^2).
$$
Taking $b$ a sufficiently small positive constant times $r^2$ gives probability bounded away from one. Thus the expected time to reach either extreme is $\Omega(L^2)$.

## 6. Mixing can be slower on the original positions

[Question 7 of the same paper](https://arxiv.org/pdf/1101.5711v4#page=18) asks for a mixing definition and comparison with ordinary walk. Use the original discrete time walks on connected nonbipartite graphs and compare **position** distributions with the ordinary stationary law $\pi(v)=\deg(v)/(2m)$. Take the least $t$ such that from every starting vertex with every edge initially fresh, and at every time $s\ge t$, the total variation distance is at most $1/4$. This is finite since after edge cover the evolution is ordinary simple random walk. Indeed split according as cover occurs by time $\lfloor s/2\rfloor$ or later, and use uniform convergence of the ordinary walk on the first event.

**Theorem 3.** In this convention the proposed comparison fails. On some graphs of bounded degree and order $N$ the uniform greedy walk takes $\Omega(N)$ to mix while ordinary walk mixes in $O(\log N)$. In the examples the distance exceeds $1/4$ throughout an initial interval of linear length, even without requiring a bound at all subsequent times. These assertions concern the non-lazy walk, without time averaging.

A direct example if degrees may grow is the graph of $r$ triangles with just their central vertex in common. From the center the first $3r$ steps traverse whole triangles, three steps each. At each such time either the center or its complement has probability one, while their stationary probabilities are $1/3,2/3$. Ordinary walk has two-step probability at least $1/4$ of being at the center from any vertex, so a common atom coupling every two steps gives mixing in bounded time.

### Bounded degrees

Use a simple four-regular base graph on $b$ vertices and replace **every** edge by a path of length three. This gives $N=5b$ vertices. The stationary probability of the set of old vertices is $1/3$. From an old vertex, as long as the base walk is in its initial fresh trail, each base step takes exactly three greedy steps on the subdivided graph. The two interior vertices force forward motion. Thus if there is probability at least $19/20$ that the base walk stays in this trail for at least $\lfloor c b\rfloor$ steps, at every time through $3\lfloor c b\rfloor$ either the old set or its complement has probability at least $19/20$. This gives total variation at least $19/20-2/3>1/4$.

We need bases with this property from one starting point and with absolute spectral gap bounded below. Use the four-regular configuration model with a fixed start. Expose partners of half-edges only on taking fresh steps. Before the first return to the start there is always a free departure, by parity. Choose one unpaired incidence uniformly at the current vertex, then expose its partner uniformly among all remaining available incidences. This has the desired greedy law upon conditioning on the final graph being simple, since equivalently one samples the entire pairing independently of the local fresh choices first. After $j$ steps, the chance the next step returns to the start, conditional on survival and exposures, is at most $3/(4b-2j-1)$, including loops at the first step. The chance of return by $\lfloor cb\rfloor$ is at most $2c$ for large $b$ and $0<c<1/2$.

By [Bordenave, Theorem 1 and (7)](https://arxiv.org/pdf/1502.04482#page=5), simplicity has limiting probability $e^{-15/4}$ and conditional on simplicity the walk transition matrix of the base has, with probability tending to one, all eigenvalues except a single one bounded in absolute value by a fixed $\rho<1$ (choose $2\sqrt3/4<\rho<1$). Take $c$ so small that $2c<e^{-15/4}/100$. Averaging over simple bases with the spectral bound gives one with return probability by that time at most $1/20$. This suffices since ending the initial trail requires returning.

Finally the ordinary walk on the subdivision also has a constant absolute spectral gap. For an eigenvalue $\lambda\ne\pm1/2$, write $x$ for the eigenvector restricted to old vertices. On a subdivided edge $uv$, the value at the new neighbor of $u$ is $(2\lambda x_u+x_v)/(4\lambda^2-1)$ by the two interior equations. Hence $x\ne0$ and the base transition matrix has eigenvalue $4\lambda^3-3\lambda$ on $x$. The preimages of $[-\rho,\rho]$ in $[-1,1]$ stay away from both endpoints. The preimages of one are one and $-1/2$. Connectivity makes one simple. Thus the ordinary total variation bound follows by spectral contraction in stationary $L^2$, with initial density norm $O(\sqrt N)$.

## 7. A parity dichotomy for even-degree strips

For a finite connected simple graph $H$ all of whose degrees are even, the uniform greedy edge walk on $\mathbb Z\square H$ is recurrent if $|V(H)|$ is even and transient if it is odd. In particular the cylinders with cross-sections $C_j$, $j\ge3$, alternate between recurrence and transience. The ladder itself has odd degrees and needs the separate proof above.

Here are the details, extending the mirror coupling in §3 of the original paper. Independently at each vertex sample a uniform perfect matching of its incident edges. Following partners gives a partition into finite cyclic trails and doubly infinite trails, using each edge once. To initiate a fresh excursion, temporarily ignore pairings at its start, thereby cutting every incident trail at each visit to that start. Depart along a uniformly chosen unused edge and follow partners at other vertices. At each return choose a new unused departure until exhausted. This has the greedy law by deferred decisions, since an unexposed partner is uniform among all remaining choices. On completing such an excursion the remaining pairings are still conditionally uniform at unexhausted vertices, as one only exposed pairs actually traversed there. A finite excursion necessarily returns to its start by parity, consumes exactly the finite circuits meeting that vertex and cannot meet a doubly infinite trail there, since cutting one leaves at least one infinite ray incident to that vertex. These statements concern the sampled pairing components before cutting. A trail through the start may visit the start several times. An infinite excursion by itself allows only finitely many visits to each vertex.

If there is a doubly infinite trail, either an infinite excursion occurs or at least one edge stays untraversed forever, since finite excursions remove only finite components. Infinite visits to any vertex would force infinite visits everywhere and traversal of every edge by the argument of Section 2. Thus the walk is transient almost surely on this pairing event. If every component is finite, all excursions are finite. Deleting them leaves ordinary simple random walk because each returns to its start. This ordinary walk is recurrent, since the horizontal choices, when made, give simple symmetric increments and their probabilities are uniformly bounded below. It crosses the finite central level infinitely often, which suffices for recurrence of the greedy walk too.

A level cut has $|V(H)|$ edges. Every finite circuit crosses the cut an even number of times. An odd cut therefore forces a doubly infinite trail. For an even cut, at one level we can arrange pairings that connect every leftward incidence back to the left and every rightward incidence back to the right. Indeed take a spanning tree of $H$, root it and select each parent edge whose child subtree has odd order. This gives odd selected degree at every vertex by counting subtree sizes modulo two, including at the root because the total size is even. At each vertex pair the selected internal incidences together with the left incidence. Pair the others together with the right incidence. Each group has even size. The two systems cannot communicate by following partners within this level. The specified matching pattern occurs independently with fixed positive probability at each level. Almost surely there are such barriers arbitrarily far in both directions. Every pairing component is then confined to finitely many levels, proving recurrence.

## Audit scope

The accompanying [integer and rational checks](Check.py) include the exact finite calculation for Theorem 1, small hitting and edge cover comparisons, and mixing arithmetic. The probability and asymptotic arguments are given above. No result about recurrence of the square lattice or arbitrary odd-degree graphs is needed.
