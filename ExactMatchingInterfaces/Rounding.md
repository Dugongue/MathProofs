# Polynomial-time deterministic rounding of very short fractional cycles

We give a polynomial-time proof of the rounding conclusion in [Yu Cong, Section 4, Lemma 9](https://hexagonmath.org/pdf/2612.10078v1#page=10), which there has a quasipolynomial time bound for inverse-polylogarithmic accuracy. The method retains the slack and moment estimates of that argument but changes the order of rounding and splitting. First round the **whole** packing to a common small denominator. Restrict every subsequent assignment to this support. Weighted balls can then be grown for the current assignment, with no need to anticipate all assignments or enumerate a family of tests.

## 1. Statement

Let a finite directed multigraph, loops allowed, have rational vector labels $c_e$ and nonnegative rational prices $z_e$ with $\|c_e\|_2\le z_e$. Sum them additively along walks and linearly on arc vectors. Let $y=\sum_C y_C1_C$ be an explicit list of simple directed cycles with rational weights $y_C\ge0$, vertex loads at most one and $z(y)\le1$. For rational $0<\epsilon\le1$ let $N\ge2$ bound the input bit length including the graph, list and accuracy, and the number of vertices (unused vertices can be discarded). Set
$$
 L=10^6(\lceil\log_2(2N)\rceil+\lceil1/\epsilon\rceil),\qquad
 D=L^4,\qquad \beta=L^{-1000}.
$$

**Theorem.** Suppose $z(C)\le\beta$ whenever $y_C>0$. A deterministic algorithm in bit time polynomial in $N$ and $1/\epsilon$ finds a vertex-disjoint family $P$ of cycles with
$$
                   \|c(P)-c(y)\|_2\le\epsilon .
$$
The dependence on $1/\epsilon$ is numerical, so inverse-polylogarithmic accuracy is included. The output may use new cycles on the input support. The exponent $1000$ is chosen for slack. In particular this covers the smaller length threshold $L^{-14400}$ of the cited lemma. There is no claim of exact integral gains.

We may omit zero-weight cycles, and the case of zero vertices is immediate. Write $n$ for the original number of vertices.

## 2. Give each available arc a minimum load

Shrink all weights by $1-1/L$ to weights $p_C$, losing at most $1/L$ in label norm. Independently round $Dp_C$ to its adjacent integers $J_C$ preserving its mean. Put $Y=\sum_C(J_C/D)1_C$ and $a_e=(c_e,z_e)$. Use the nonnegative objective
$$
 \left\|a(Y)-\sum_C p_C a(C)\right\|_2^2+
 \sum_v (1+1/L)^{\sum_{C\ni v}J_C-D}.
$$
By independence the expected first term is at most
$$
           D^{-1}\sum_C p_C\|a(C)\|_2^2\le 2\beta/D,
$$
since $\operatorname{Var}J_C\le Dp_C$. Each load penalty has expectation at most
$$
  \exp\big(D(1-1/L)/L-D\log(1+1/L)\big)\le\exp(-L^2/2).
$$
Indeed $\mathbb E(1+s)^{J_C}\le\exp(sDp_C)$ for $s\ge0$ by separating the integer and Bernoulli parts. Thus the expectation of the objective is below $L^{-100}$. Fix the variables one by one to keep the conditional expectation no larger. These are rational computations using the remaining variances, mean and products of individual moments.

Every vertex now has integral load at most $D-1$ before dividing by $D$, and the label and price errors from rounding are at most $L^{-50}$ each. Complete $Y$ to a fractional assignment $x$ by adding separate free dummy loops, with zero labels, up to degree one at every position. A position indexes a row and a column. Every positive arc, **including every dummy**, has weight at least $1/D$. Also $z(x)\le 2$. In a recursive piece retain a sublist of whole rounded cycles on its positions and refill the dummies. All these properties persist.

Write
$$
           w_i=\sum_{e\ {\rm leaving}\ i}x_e z_e+L^{-300}/n,
       \qquad W=\sum_i w_i.
$$
At a piece $W\le3$, every $w_i\le\beta+L^{-300}/n$, and every supported arc from row $i$ costs at most $Dw_i$. Total $W$ over disjoint descendants never increases. The tiny positive summand will bound the number of radius doublings. Put
$$
   \tau=L^{-10},\quad e_0=L^{-14},\quad
   \theta=L^{-50},\quad s=L^{-100},\quad \sigma=L^{-160}.
$$
Leave pieces with $W\le\tau$ for Section 6.

## 3. The splitting test for a current matching

In a piece with $W>\tau$, take any supported assignment $P$, initially the dummies. Contract each edge of $P$, using row indices as names. Thus the physical edge from row $i$ to column $P(j)$ gives an arc $i\to j$ in the supporting digraph. The capacities $x$ give indegree and outdegree one in mass, so on every set the incoming and outgoing capacities coincide. Use length $w_i$ on each arc leaving $i$. When searching backwards use the weight of the departing vertex in the reversed graph.

**Claim.** In polynomial time one finds either

* a set $S$ with both it and its complement of mass at least $\sigma$, and outward capacity at most $L^{120}$, or
* a set $U$ with $w(\overline U)<2\sigma$ such that every ordered pair in $U$ has a directed path of length at most $3s$ in the supporting graph, possibly leaving $U$.

For each vertex grow an outward ball to radius at most $s$. Use
$$
            m=2+\lceil\log_2(3n L^{300})\rceil
$$
equal increments of radius, with $m\le L^2$. At some increment the mass at the end is at most twice the mass at the beginning, since the seed has mass at least $L^{-300}/n$. For a ball of radius $r$ write $b(r)$ for its outgoing capacity. Its integral over this increment is at most the mass at the final radius. Indeed an arc contributes at most its capacity times the weight of its tail, and its tail must be reached by the final radius. Thus some ball $B$ during the increment has outward capacity at most $(2m/s)w(B)$. One can select it by sorting shortest distances, ignoring intervals of zero length. Repeat for inward balls in the reversed graph. Balance gives the same outward capacity bound for them.

Use the following deletion rule to avoid any loss due to overlapping balls. In the current induced graph on the remaining positions, perform this ball search from every remaining vertex in the forward direction. If any selected ball has mass less than $\sigma$, peel it and repeat. The ball argument still holds since outgoing capacity per vertex is at most one. Stop and split on the union peeled as soon as its mass reaches $\sigma$. It is then below $2\sigma$. At any stage, if a ball has mass at least $\sigma$ and leaves mass at least $\sigma$ in the remaining graph, split on its union with the previously peeled balls. The outward capacity of any returned union is at most $(2m/s)W\le L^{120}$, by charging each crossing arc at the time its tail was peeled or selected. The peeled sets are disjoint.

If neither split occurs, fewer than $\sigma$ units were peeled and each remaining center reaches a ball missing less than $2\sigma$ of the original mass. Start over on the **whole piece** with reversed arcs and the same rule. A split then has the asserted capacity by balance in the whole graph. Otherwise let $U$ consist of centers surviving both searches. For $i,j\in U$ the forward ball of $i$ and the backward ball of $j$ meet since $W>4\sigma$. Reverse the second path, increasing its forward length by at most $\max_i w_i\le s$ since only the endpoints change their contributions. Concatenation proves the claim.

## 4. What a split costs

The cut found above has row set $S$ and column set $P(S)$, which need not agree. Split the **original positions** by $S$ alone. Since the dummy from row $i$ to column $i$ has weight at least $1/D$,
$$
                       |S\triangle P(S)|\le 2D L^{120}.
$$
The total $x$-mass crossing the cut with row and column sets both $S$ is therefore at most $2(1+D)L^{120}$, by changing the column set and using unit column sums. Discard rounded cycles crossing that cut, retaining all others on their respective sides. Each discarded cycle contributed at least its weight to crossing mass and has price at most $\beta$. Thus the lost price and the norm of the lost label are each at most $L^{130}\beta$. Each child has mass at least $\sigma/2$ after refilling its dummies, since the additive row floor is unchanged.

Recurse independently with fresh dummy initial assignments. There are at most $6/\sigma$ leaves after a split, by total mass and the child lower bound. With no split there is one leaf. Hence total split loss is at most $6L^{130}\beta/\sigma$. This analysis also applies to a split discovered well into the matching search. The search has never changed the fractional target or the rounded list in that piece.

## 5. Short improvements when no split is returned

In a large piece let $r=c(x)-c(P)$, with $\|r\|_2\le 6D$. Stop if $\|r\|_2\le e_0$. Otherwise run Section 3 and split if instructed. Given the second outcome, decompose $Dx$ into $D$ perfect matchings by successive ordinary bipartite matching in the regular multigraph. Choose one $R$ with
$$
             \langle r,c(R)-c(P)\rangle\ge\|r\|_2^2 .
$$
This is possible by averaging. In the contracted graph label an arc leaving $i$ by the difference between its physical label and the label of the chosen edge of $P$ at $i$. This gain has norm at most $2Dw_i$. The arcs of $R$ decompose into directed simple cycles, including loops for parallel alternatives. Their gains sum to $c(R)-c(P)$ and their lengths sum to $W$.

Keep cycles of length at most $2\theta$ intact. On a longer cycle mark its vertices in $U$. It has a mark since the total mass outside $U$ is below $2\sigma$. The distance along that cycle from a mark to the next mark, counting the initial weight but not the terminal weight, is at most $\max_i w_i+2\sigma<\theta$. Starting at a mark, accumulate consecutive such portions until the length first reaches $\theta$, close that group, and continue. Take any final nonempty portion as a last group. There are at most $2W/\theta$ groups over all long cycles since each such cycle costs more than $2\theta$. Each group costs at most $2\theta$ and has both ends in $U$.

Close each group by a path of length at most $3s$ from Section 3. Split each resulting closed walk into simple cycles. No disjointness between different proposed moves is required. Their summed gains, together with those of the retained short cycles, differ from $c(R)-c(P)$ in norm by at most
$$
                          12DWs/\theta .
$$
The total length is at most $W+6Ws/\theta\le4$ and every cycle has length at most $3\theta$. For the resulting gains $g_j$ we have
$$
 \sum_j\big(2\langle r,g_j\rangle-\|g_j\|_2^2\big)
 \ \ge\ 2\|r\|_2^2-432D^2s/\theta-48D^2\theta
 \ >\ e_0^2 .
$$
Here the square sum uses $\sum_j\|g_j\|_2\le8D$ and $\max_j\|g_j\|_2\le6D\theta$. The strict inequality follows from the chosen powers of $L$.

Every individual cycle switches $P$ to a supported matching and its displayed score is the actual decrease in squared residual. Simple return paths suffice, so at most $n(1+6/\theta)$ arcs occur before splitting the walks. Try the best individual cycle. The number of improvements before a stop or a split is at most
$$
                     1+36D^2 n(1+6/\theta)/e_0^2 .
$$
Recompute the balls after every change. No monotonicity of the balls is assumed. In finished large pieces the total norm error is at most $3e_0/\tau$ by disjointness and the lower bound on each such piece's mass.

## 6. Small pieces, witnesses and bit complexity

In each small piece factor $Dx$ as before and take a uniform factor, independently between pieces. The expected gain is the target there. A factor has price at most $DW$, and its expected price is at most $W$. Hence the total expected squared norm of the centered error is at most
$$
                    \sum_{\rm small} DW^2\le 3D\tau .
$$
Choose the factors in sequence to keep conditional expectation no larger, using the exact rational second moments. This is possible even if there is just one small piece. Take the chosen assignments on small pieces and the terminal assignments on large pieces. They live on disjoint position sets. Removing the dummy loops gives the required packet of cycles. The total error is at most
$$
        1/L+L^{-50}+6L^{130}\beta/\sigma+3e_0/\tau+\sqrt{3D\tau}
          <\epsilon .
$$

All bounds on the numbers of nodes, trials, factors and radius computations are polynomial in $N,L$. In any ball search at most $n$ nonempty disjoint balls are peeled, and shortest paths use rational sums of row weights. The factors and the current assignments use actual arcs. In particular the labels are always sums of input numbers, possibly multiplied by counts or divided by $D$, with polynomial bit length even after many improvements. For the first rounding the powers in the penalties have absolute exponents bounded by $(N+1)D$, and products of rational expectations and exact squared norms have polynomial bit size. The conditional choices use comparisons of rational numbers. No real-number approximation or random trial is necessary. This proves the theorem.

## 7. Preserving marginal upper bounds

Here is the consequence corresponding to the minimax step in Section 4.2 of the cited preprint. With a sufficiently small inverse polynomial cycle cutoff in $\log(2N),1/\epsilon$, there is a polynomial-time algorithm producing a rational law on polynomially many packets with
$$
        \|c(P)-c(y)\|_2\le\epsilon,\qquad
        z(P)\le z(y)+\epsilon,\qquad
        \Pr[e\in P]\le y_e .
$$
Here $y_e$ is the given fractional arc load. We give the numerical details since adding prices changes both the error budget and the input bit length.

First aim for marginal factor $1+\delta$ where $\delta=\epsilon/4$. Work on the positive arc support and assume it nonempty. For any nonnegative price vector $a$ with $a(y)=1$, discard cycles of $a$-cost exceeding $\gamma$ for a small inverse polynomial $\gamma$. The lost mass is at most $1/\gamma$, hence the original label and price losses are each at most $\beta_0/\gamma$, with $\beta_0$ the imposed cycle cutoff. Take $\beta_0\le\delta\gamma/4$. Apply the theorem to labels $(c_e,z_e,a_e)/3$ and lengths $(2z_e+a_e)/3$ at accuracy $\delta/12$. The new total cost is at most one, and every retained cycle has new cost at most $\gamma$. This gives both sure bounds with error below $\delta$ and a packet with $a(P)\le 1+\delta/4$.

For precision, the normalized price simplex is rational. Run rational ellipsoid feasibility for prices there satisfying $a(P)\ge1+\delta$ for every packet meeting the two sure bounds with error $\delta$ on the positive support. The oracle above always supplies a violated inequality on the simplex. The facet bit bound depends only on the simplex, $\delta$ and zero-one incidence vectors. The standard finite-inequality extraction in the rational ellipsoid method, as in the cited Section 4.2, gives infeasibility already for polynomially many returned inequalities. Equivalently one may use a separating oracle on the simplex with its equality eliminated. The quantitative oracle issue is harmless here. The query bit bound is a fixed polynomial in the original encoding and the facet bound, independently of the price oracle's internal cutoff, so $\gamma$ can be chosen using that larger input bound in Section 1. All rational subprograms then have polynomial bit cost. On zero support use the empty packet.

By finite minimax a mixture of the returned packets has expected price at most $1+\delta$ at every price in the simplex. Find such weights by a rational linear program with the single-arc prices as constraints. Finally apply this entire construction to $y/(1+\delta)$, whose change in label norm is at most $\delta$ and whose price cannot increase. The marginal factor cancels, and the resulting sure bounds meet the claimed accuracy. The support size and rational weights have polynomial encoding length.

## 8. Scope

The theorem supplies approximate rounding for a listed packing of very cheap cycles and an actual packet witnessing the approximation. It does not give a method to find that packing in an arbitrary matching instance. Rounding an integral quota to error less than one would require compatible scaling of both the cycle cutoff and the requested accuracy. For example scaling an integer gain of one by $1/n$ makes the required accuracy smaller than $1/n$, while the sufficient cycle cutoff decreases as a much higher power of that accuracy. The integer Exact Matching problem therefore needs additional steps.
