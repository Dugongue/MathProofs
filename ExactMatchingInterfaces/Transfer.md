# From a fractional assignment to a reference matching with short return paths

This is an application of [short-cycle rounding](Rounding.md). It avoids the checkpoint search of [Yu Cong, Section 2.4](https://hexagonmath.org/pdf/2612.10078v1#page=5) for constructing the reference matching under a strengthened version of the small-cut promise (2) there. All changes to the powers in that promise are polynomial. We include the short-return estimate needed in Section 2.5. It would be insufficient just to approximate the vector target.

## 1. Statement

Let $x$ be a rational fractional perfect matching in a bipartite multigraph with $n\ge1$ rows and $n$ columns. Rational edge prices $z_e\ge0$ dominate the Euclidean norms of rational labels $a_e$ in dimension at most $U$. Here $U$ is a sufficiently large integer at least $10^6+\lceil\log_2(2N)\rceil$, with $N$ bounding the explicit input bit length. For a bipartite vertex set $S$, write $x(\partial S)$ for total crossing mass and $z(x;S)$ for total $x$-price on edges touching $S$. Assume
$$
 z(x)\le1,\quad \max_e z_e\le\eta=U^{-8000},\qquad
 |S|\le n,\ x(\partial S)\le U^{5000}
       \ \Longrightarrow\ |S|/(2n)+z(x;S)\le\eta .             \tag{1}
$$

**Theorem.** In deterministic bit time polynomial in $N,U$ one can construct a perfect matching $P$ with
$$
             z(P)\le 2,\qquad \|a(P)-a(x)\|_2\le1/U .          \tag{2}
$$
It has the following further property. Contract $P$, indexing positions by row. Give the physical edge from row $i$ to the column matched to row $j$ length
$$
                 m_e=z_e+z_{P(j)}+u_j,\qquad
                 u\ge0,\quad\sum_j u_j\le U^2 ,
$$
where $P(j)$ denotes the matched edge. For **every** such toll vector there is a retained set of positions with directed distances between them at most $2U^{-60}$. Its complement $I$, viewed as the union $S$ of the corresponding matched pairs, satisfies
$$
 x(\partial S)\le U^{90},\qquad z(x;S)\le\eta,\qquad
                      \sum_{i\in I}z_{P(i)}\le U^{-20}.         \tag{3}
$$
Paths can use any physical edges. The retained set can be found in polynomial time for each rational toll vector, including its encoding length. No enumeration of toll vectors is used.

The small-cut assumption is a promise. Establishing it, or handling every possible split when it fails, is a separate task. If the earlier peeling test in the preprint is used, its scale can be increased polynomially relative to $U$. For example the scale $U^{42}$ suffices since $120\cdot42>5000$ and $410\cdot42>8000$. This also enlarges the crossing budgets of that earlier test. We do not claim a polynomial bound on those branches.

## 2. A large set of mutually close positions

For any matching, contraction as above turns $x$ into a balanced circulation with unit outgoing and incoming masses. We will use the following elementary version of the directed ball argument. If nonnegative arc lengths $b$ on the support satisfy $b(x)\le B$, $B\ge1$, one can peel at most $2\eta n$ positions so that every ordered pair of remaining positions is joined in the original digraph by a path of length at most $s$, provided
$$
                    1000 B\log_2(2n)/s\le U^{5000}.           \tag{4}
$$

Here are details. Search outward from any center in the induced graph of positions not peeled. At distance $t$ let
$$
 V(t)=B/n+\sum_{ij} x_{ij}\min\{b_{ij},(t-d_i)_+\},
$$
where $d_i$ are the distances from the center and the sum uses only remaining arcs. Away from breakpoints its derivative dominates the mass leaving the ball. Since $V$ grows by a factor of at most $n+1$, some radius below $s/2$ has outgoing mass at most $4\log_2(2n)V(t)/s$. The same estimate with an integral ceiling on the logarithm is effective by trying intervals of constant outgoing cut and using the upper endpoint limit for $V$. One may double the constant and use an interior rational point. If the ball at radius $s/2$ has at most half the **original** positions, peel the selected smaller ball. Repeat until all remaining centers have balls larger than half. The sum of the $V$ values on peeled balls is at most $2B$, since their tails are disjoint. Balance in the whole digraph bounds the two-way boundary of every peeled prefix by twice the accumulated outgoing cuts. Thus by (1) each prefix of at most half the positions has size at most $\eta n$. A first prefix exceeding half is impossible. Its size would be at most $(1/2+\eta)n$ and its complement would violate (1). Apply the same procedure afresh with reversed arcs and intersect the survivors. Forward and reverse balls meet by size. This proves the assertion with non-strict bounds on the number omitted. For $n=1$ the sole vertex suffices directly.

## 3. A reference assignment of small local price

Let $B_0$ minimize $z$. Then $z(B_0)\le1$. We use the potential clipping argument of Cong's Section 2.4. Take optimal assignment potentials $\phi_i-\phi_j\le z_{ij}$, with row and column indices here denoting different vertices. The signed sum under $x$ is $z(B_0)\ge0$, so the absolute variation under $x$ is at most two. Center at a median of all $2n$ values and clip at $\pm r$, $r=U^{-4500}$. Between $r/2$ and $r$ on each side there is a level of crossing mass at most $4/r$, by integrating. Both outer tails therefore have incident $x$-price at most $\eta$ each. The removed residual is monotone in the potential, with slope between zero and one. Its row-minus-column differences are nonnegative on $B_0$ by tightness. Their sum equals the sum under $x$, at most $2\eta$ since positive differences are bounded by $z_e$ and meet an outer tail.

For a union $S$ of $B_0$ pairs it follows that
$$
            z(B_0;S)\le 2\eta+z(x;S)+r x(\partial S).         \tag{5}
$$
Indeed evaluate the clipped row sum minus column sum on $S$ using $x$. Internal differences are at most $z_e$, and crossing terms cost at most $r$ each.

In $B_0$ coordinates let $\ell_e=z_e+z_{B_0(j)}$ for an arc $i\to j$. Write
$$
 b_e=(a_e-a_{B_0(j)},\,z_e-z_{B_0(j)}) .
$$
Then $\|b_e\|_2\le2\ell_e$, $\ell(x)\le2$. Whenever a toll $v_e\ge0$ satisfies $v(x)\le1$, apply Section 2 with length $\ell+v$, $B=3$, $s=U^{-4000}$. The exceptional union of the two peeled sets has boundary at most $U^{4100}$ by the proof, and incident $x$-price at most $\eta$ by (1). Its total $B_0$-price is at most $4U^{-400}$ by (5).

## 4. Approximating by short cycles with arc capacities

There is a polynomially constructible fractional packing $y$ in the $B_0$ coordinates with
$$
 y_e\le x_e,\qquad \ell(C)\le 6\Delta,\quad
 \Delta=U^{-3000},\qquad
 \|b(y)-b(x)\|_\infty\le U^{-350}.                              \tag{6}
$$
We prove existence first. Fix any nonnegative arc toll $v$ normalized by $v(x)=1$ on the support. Use the close positions from Section 3 and decompose $x$ into weighted simple cycles. Discard cycles wholly outside those positions. On other cycles consider the excursions between consecutive close positions. Discard excursions of length $\ell$ greater than $\Delta$. Every physical arc in a discarded excursion touches the exceptional set, since a single arc between close positions costs at most $2\eta$. The weighted discarded length including the cycles wholly outside is at most
$$
                  \eta+4U^{-400}+\eta U^{4100}.
$$
The last term covers charges at the retained heads of crossing arcs.

Leave unaffected cycles of length at most $\Delta$ intact. On each other intact cycle and each remaining run of excursions, bundle consecutive excursions up to first reaching $\Delta$, retaining any final nonempty group. Each group costs at most $2\Delta$. On a broken cycle charge a final short group to a discarded excursion. On an intact long cycle there is at most one such extra group. The total weighted group count is at most $2\ell(x)/\Delta\le4/\Delta$. Close each group by a return path of $(\ell+v)$-length at most $U^{-4000}$ and split the walks into simple cycles. The added length and toll are together at most $4U^{-1000}$. Thus the resulting weighted list has cost in $v$ at most $1+4U^{-1000}$, each cycle has length at most $3\Delta$, and the vector error in Euclidean norm is at most $20U^{-400}$.

By finite minimax, mixing such lists yields simultaneous arc bounds $(1+4U^{-1000})x_e$ and the same error. Indeed the price simplex has extreme points supported on single arcs. The possible lists may be taken finite by fixing the initial decomposition and considering only simple returns and all discrete cut and grouping choices. Scaling down gives (6). To find a list solve the rational flow program on closed walks rooted at each position with at most $n$ steps and at most $n$ summed units $\lfloor n\ell_e/(3\Delta)\rfloor$. All requisite simple cycles are included and all accepted walks have length at most $6\Delta$. Impose the arc and coordinate bounds in (6). The program has polynomial size. Flow decomposition and splitting preserve all the sums. In particular one obtains polynomial support and polynomial bit length.

## 5. Routing to uniform destinations

Put $d_i=z_{B_0(i)}+\sum_{e\ {\rm from}\ i}z_e x_e$, so $\sum d_i\le2$. For each direction of the graph in $B_0$ coordinates make demand $d_i/n$ from $i$ to each position. It can be fractionally routed, with permission to drop demand, with each of the following quantities at most $U^{-300}$ per direction.

* Total dropped mass.
* Total physical $z$-cost of routed paths.
* At every vertex, the total mass of path visits including endpoints.

Paths are simple and a zero-step path counts as one visit. To prove this, put nonnegative vertex tolls of sum at most one on visits. Use Section 3 with these tolls on departures in the chosen direction. In the reversed case this means tolls on heads in the original graph, which also normalize under $x$. Use the same original $\ell$ on each reversed arc. Drop demands with an exceptional endpoint, and also with terminal toll above $U^{-2000}$. The first drop costs at most $4U^{-400}+5\eta$ by (1), (5) and the size bound. For the second drop there are at most $U^{2000}$ possible destinations. Here $n\ge U^{8000}/2$ follows from (1) applied to one bipartite vertex, so this costs at most $4U^{-6000}$. Route remaining demands by the close paths. The total physical price and the summed visit toll together are at most $2(U^{-4000}+U^{-2000})$.

Minimax over the vertex toll simplex gives the simultaneous bound, retaining both other bounds. Equivalently solve a polynomial multicommodity flow program with allowed dropped demands, visit caps and total physical price cap. Visits are charged on departures and once at the terminal. After deleting cycles, decompose into polynomially many paths. Drop paths of physical price exceeding one, increasing total dropped demand to at most $2U^{-300}$. Both directions are computed separately.

For each start split its demand in the same proportions at **every destination**, including the dropped portion. Assign one share to the original matched edge of price $z_{B_0(i)}$, one to each edge of $y$ of mass $z_e y_e$, and leave any excess unused. This is possible by (6). Split the latter shares among the individual cycles of $y$ in proportion to their weights. For each cycle, its routed data per unit of cycle weight has nonnegative contributions to the resources just listed, each at most its length $6\Delta$. This uses simplicity and the last path truncation. These contributions are linear functions of its weight.

## 6. Rounding while keeping the routing

Apply [the rounding theorem](Rounding.md) to $y$ with labels $b_e/6$, prices $\ell_e/3$ and accuracy $1/(100U)$. The new input, including the routes, has bit size polynomial in $N,U$. Thus the rounding parameter $L$ is $O(U)$ with a fixed constant. In what follows take $U$ sufficiently large to have $L\le U^2$, $D=L^4\le U^8$ and $2\Delta\le L^{-1000}$. An absolute increase of the initial lower bound for $U$ suffices.

In the first integer rounding of that proof impose also the following bounds on the rounded fractional list $Y$. For each of the at most $2(n+2)$ routing resources in Section 5, let $b_C'$ denote its contribution per unit of cycle weight. Impose
$$
                  \sum_C (J_C/D)b_C'\le U^{-200}.
$$
These conditions are simultaneously achievable by adding to the conditional expectation objective, per resource, the penalty
$$
        2^{-m}\prod_C(1+b_C'/(6\Delta))^{J_C},
              \qquad m=\lfloor D U^{-200}/(6\Delta)\rfloor .
$$
It is at least one on violation since $1+t\ge2^t$ on $[0,1]$. Its expectation is at most $2^{-m}\exp(2D U^{-300}/(6\Delta))$ by the initial moment bound. The sum of all these expectations remains smaller than $L^{-110}$ for sufficiently large $U$, leaving the rounding proof unchanged. The exponent $m$ is polynomial in $U$. The product expectations and all conditional comparisons use rational arithmetic of polynomial bit size.

Every arc of the final integral packet, except its free dummies, is in the support of $Y$ and hence has $Y$-weight at least $1/D$. Switch this packet in $B_0$ to obtain $P$. The estimates (6) and the label accuracy give (2), since the coordinate error in (6) contributes at most $\sqrt{U+1}\,U^{-350}$. In particular the price coordinate ensures $z(P)\le2$.

**Consequently**, in either orientation the mass $z_{P(i)}$ at every row $i$ can be routed to uniform destinations, still in $B_0$ coordinates, with dropped mass, total physical price and maximum vertex load at most $U^{-180}$ each. For a retained reference edge use its old share. For any other assigned edge use copies of its rounded share, multiplying by at most $D$ to give exactly its price. The rounded resource bounds and $D\le U^8$ give the result. A zero-price edge needs no share. This argument uses the minimum positive weight of the **rounded** list. Individual rounded arcs need not be dominated by a polynomial times their old weights.

## 7. Transport to the new matching

Fix $u$ as in the theorem. At $P$ the length $m$ has $m(x)\le 3+U^2$. Apply Section 2 with $s=U^{-60}/8$. This gives a core missing at most $2\eta n$ positions. For the distance to the core and separately for distance from it, let $f_i$ be the minimum of one and that distance in the full digraph on all physical arcs at $P$. It vanishes on the core. In the relevant orientation the decrease of $f$ along an arc is bounded by its length.

Write $T$ for the permutation defined by the rule that the column held at $j$ in $B_0$ is held at $T(j)$ in $P$. The $B_0$ edges are physical arcs $j\to T(j)$ in the new coordinates. Since signed differences sum to zero on this permutation,
$$
      \sum_j|f_j-f_{T(j)}|
                 \le 2\big(z(B_0)+z(P)+\sum_j u_j\big) .
$$
For a physical arc $i\to j$ in **old** coordinates, its new head is $T(j)$. Hence the decrease along this old arc, in the chosen orientation, is at most
$$
            z_e+z_{P(T(j))}+u_{T(j)}+|f_j-f_{T(j)}| .
$$
In the reverse orientation $j$ is the starting vertex of the step, so the same additional charges are covered by visits.

Sum this bound on the routes from Section 6. Dropped mass costs at most one per unit, and the untruncated demands have mean terminal value at most $2\eta$ per unit. Thus
$$
         \sum_i z_{P(i)} f_i
                \le 4\eta+(12+3U^2)U^{-180}.                  \tag{7}
$$
For each orientation select a level between $U^{-60}/4$ and $U^{-60}/2$ cutting $x$-mass at most $8U^{60}(3+U^2)$. Indeed the integral of crossing mass is bounded by the total absolute variation under $x$, at most twice $m(x)$ by balance. Take the union $I$ of the two upper sets. Its size is at most $2\eta n$, and its boundary fits (3). Now (1) gives the incident $x$-price bound, and (7) divided by the lower level and summed over both orientations gives the required $P$-price bound. The other positions connect through the core with length at most $2U^{-60}$. This proves (3).

## 8. Scope of the replacement

For labels $a_e=R_e/C_0$ in Cong's notation, take $U\ge1000K C_0$ and large enough for all other numerical requirements. The output then has the required real error and price. The return argument of Section 2.5 needs to discard excursions through omitted positions. For a simple excursion with internal positions in $I$ its price on removed assignments is at most $U^{-20}+\eta$ by (3), including a possible retained terminal. Thus at cutoff $U^{-10}/100$ an overly long such excursion pays more than $U^{-10}/200$ on physical additions meeting $I$, for large $U$. This is the key local guarantee beyond (2). The proof avoids search over the original checkpoint families and guesses of short path pieces at this stage. It does not establish generic Lemma 5 for an arbitrary target different from the fractional mean, or guarantee the small-cut promise for arbitrary input. Nor does (2) imply exact integer equality.
