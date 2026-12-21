# Agreement below twice the independence number

The agreement-and-order question in [Ganz, The arithmetic of Shannon capacity and the delay of zero-error gains, Chapter 24](https://hexagonmath.org/pdf/2612.02558v1) asks about retaining a linear loss for outside words while the ratio of order to independence number stays below two. We give a construction with ratio arbitrarily close to one. Both graph and complement can have linear vertex connectivity. We then give a universal order bound in the reverse direction.

## The construction

Fix a real algebraic $\Delta>0$ and $\epsilon>0$. For every sufficiently large integer $R$ there is a graph $F$ on at most $(1+\epsilon)R$ vertices with an independent alphabet $I$ of size $R$, and constants $c,\eta,\kappa>0$ independent of $R$, with these properties.

* $\Theta(F)=R+\Delta$.
* For $1\le j\le cR/\Delta$ every independent set in the strong power $F^j$ using even one word outside $I^j$ has size at most $R^j-\eta R$.
* The graph has diameter two. Both $F$ and its complement remain connected after deleting fewer than $\kappa R$ vertices.

The constants may depend on $\Delta$ and $\epsilon$. In particular this does not keep the same loss fraction as $\epsilon$ tends to zero.

Use the construction of [Sharp edge counts](sharp-edge-counts.md) for the constant table $\Delta$, so no editing pairs are needed. Stop at its graph $J=E_p\vee X$ before padding. Here $p=a q+B_0$ with $q=q_0 L$ for a fixed sufficiently large integer $q_0$. It has capacity $p+\Delta$, and for every length up to $L$ an outside word incurs deficit at least $bL$ for a fixed $b>0$. Also $p$ and $|X|$ are bounded above by a fixed multiple of $L$ and below by positive multiples of $L$. In one branch there are linearly many disjoint copies of the same nonempty graph, mutually nonadjacent across copies, by the positive leading multiplicities in (4) there. Choose in one copy a vertex $x_0$, and from other copies two disjoint sets $B_1,B_2$, each of size at least a fixed positive multiple of $L$, with no neighbor of $x_0$ in them.

Take $L=\lfloor\lambda R\rfloor$ with $\lambda>0$ so small that $p\le R/2$ and $|X|+2L\le\epsilon R$ for all sufficiently large $R$. Add $R-p$ isolated vertices by disjoint union, calling them $U$ and the full independent alphabet $I$. The capacity increases by $R-p$. Indeed split any power according to the positions and values of isolated letters. The independence numbers add across these parts and taking root limits gives the binomial formula. For the lower bound use $\alpha(J^i)\ge c_x x^i$ for every $i\ge0$ and fixed $0<x<\Theta(J)$, then let $x$ increase to capacity. In the same decomposition, up to length $L$ the pure maxima add to $R^j$ and an outside word still loses at least $bL$ in its own part.

Add two sets $C_1,C_2$ of $L$ vertices each, making their union a clique. Make each vertex of $C_i$ adjacent to every old vertex except those of $B_i$. Mapping all new vertices to $x_0$ preserves distinct nonadjacent pairs, and fixes the old graph. Thus it carries every code injectively to an old code of the same size, with outside occurrences still outside. The old graph remains induced, so capacity and the claimed deficit persist. Take for example $c=\lambda\Delta/2$ and $\eta=b\lambda/2$.

Every old vertex is adjacent to one of the whole new sets. Two old vertices missing different sets are in $X$ and have a common neighbor in $E_p$. This gives diameter two, and after deleting fewer than $L$ vertices the surviving new clique still connects the graph. In the complement the set $I$ is a clique, every vertex in $X$ connects to every vertex in $U$, and each new vertex in $C_i$ connects to every vertex of $B_i$. The linear lower bounds on all these sizes prove the last claim. In particular the graph is not a nontrivial complete join.

## A necessary price in vertices, and a sufficient capacity test

Let $I$ be an independent set of size $R$ in any finite graph $F$. Let $b$ denote the number of other vertices. Suppose every independent set using an outside vertex has size at most $R-d$, for an integer $d\ge0$. Then

$$
 \Theta(F)\le \alpha^*(F)\le R+\tfrac12\max(0,b-2d-2),              \tag{1}
$$

where $\alpha^*$ is the maximum nonnegative vertex weight with weight at most one on each clique, summed over the graph. In particular **$b\le2d+2$ suffices for exact capacity $R$ at every power**, meaning $\alpha(F^j)=R^j$ for all $j$. A positive gain $\Delta$ requires $b\ge 2d+2+\lceil 2\Delta\rceil$. Only the one-letter loss assumption is needed.

The fractional upper bound follows by linear programming duality. A fractional cover by cliques of total mass $\alpha^*$ gives a fractional cover in each power by products of cliques of total mass $(\alpha^*)^j$. An independent set meets each product clique at most once.

Take any feasible weights. Write $y_i$ for the outside weights and $1-r_a$ for weights on $a\in I$. Thus $0\le y_i,r_a\le1$. Every nonempty independent set $S$ of outside vertices has at least $|S|+d$ neighbors in $I$, by adjoining the nonneighbors in $I$. In particular each outside vertex has at least $d+1$ neighbors there. A neighbor $a$ of $i$ satisfies $r_a\ge y_i$, and a common neighbor of adjacent $i,j$ satisfies $r_a\ge y_i+y_j$ by the triangle constraint.

For $t>0$ put

$$
 U_t=\{i:y_i\ge t\},\quad M(t)=|U_t|,\qquad
 D_t=\{a:r_a\ge t\},\quad N(t)=|D_t|.
$$

The amount above $R$ is the integral of $M-N$ over positive $t$. Whenever $U_t$ is independent, $N(t)\ge M(t)$, with surplus at least $d$ if $U_t$ is nonempty.

Let $h$ be the largest positive threshold at which $U_h$ contains an edge. If none exists we are done. We have $h\le1/2$ by that edge constraint. Write $u=N(h)\ge d+1$.

If $u=d+1$, every vertex of $U_h$ has the identical neighborhood $D_h$ in $I$. No two can be independent, by the neighbor bound. Thus $U_h$ is a clique of size $v\ge2$, and each $r_a$ on $D_h$ is at least the sum of its weights. This gives

$$
 \sum_i y_i-\sum_a r_a
 \le (b-v)h-d\sum_{i\in U_h} y_i
 \le (b-2d-2)h .
$$

Otherwise $u\ge d+2$. The two endpoints of an edge in $U_h$ share at least $w=\max(0,2d+2-u)$ neighbors in $D_h$, each with $r_a\ge2h$. For $h<t\le2h$ the outside set is independent. If nonempty the surplus $N(t)-M(t)$ is at least $d\ge w$, and if empty it is at least $w$ by the shared neighbors. For $0<t\le h$ we have $M(t)-N(t)\le b-u$. For $t>2h$ the difference is nonpositive. Integration gives an excess at most

$$
 (b-u)h-wh\le (b-2d-2)h.
$$

This proves (1). As a consequence a single fixed linear deficit fraction cannot persist for positive gains along graphs whose order ratio tends to one.
