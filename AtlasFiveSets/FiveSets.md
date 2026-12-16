# The maximum number of planar five-sets at every size

A five-set of $n$ distinct points in the plane is a subset of size five strictly separated from the other points by a straight line. Write $K_5(n)$ for the maximum number of different such subsets, allowing all directions.

**Theorem.** For $n\ge14$,

$$
K_5(n)=\left\lfloor \frac{7n}{3}\right\rfloor-
\mathbf 1\{3\mid n\ \text{and}\ 18\nmid n\}.
$$

For $n=5,6,\ldots,13$ the answers in order are $1,6,10,14,18,26,24,27,30$. For $n<5$ the answer is zero. Complementation also gives the answer at level $n-5$.

The loss of one at some multiples of three is a full-turn effect. For example the answers at 15, 18 and 21 are 34, 42 and 48. This is a computer-assisted proof for review. The [certificate](FiveChecks.md) includes integer configurations and the data and programs for the infinite families.

We use the circular lift from [*Straight lines and pseudolines give different maxima for planar ten-sets*, Lemma 2](https://hexagonmath.org/pdf/2612.00237v1), and the finite transfer of [A. Whatley, *Straight lines and pseudolines at levels four through twelve*, Sections 2–3](https://hexagonmath.org/pdf/2612.00710). The latter gives the one-sided answer at level five, limiting density $7/3$, and a full-turn formula at level four. We compute exact closed-walk rewards and give matching circular drawings at level five. This settles one fixed level of [the planar k-set problem](https://topp.openproblem.net/p7). The dependence on arbitrary $k$ remains open.

## 1. Sweeping the points

Assume $n>5$. Perturb generically to remove collinear triples and parallel segments. Every existing five-set survives by retaining the positive margins of finitely many strict separating functionals. As the unit normal rotates, record the five highest projections. Each particular five-set appears in one connected open arc since its inequalities are homogeneous strict half-plane conditions on the normal. Hence the number of sets equals the number of changes during a full turn. Equivalently count oriented segments with exactly four other points strictly to their right. Each such segment with no third point on its line gives an exchange. A collection of distinct oriented segments of this kind suffices for a lower bound even before perturbation, since all required side tests persist.

In a half-turn the projection order changes from a permutation to its reverse, swapping each pair once. Relabel by initial position. The full count is the reward of this sorting sequence when a swap at positions $i,i+1$ scores

$$
\mathbf 1\{i=5\}+\mathbf 1\{i=n-5\}.
$$

Indeed the second half-turn sees reversed orders. This also handles the double reward at ten sites.

For $6\le n\le13$ the first verifier takes the maximum over all reduced reversals. Store the maximum accumulated reward at every permutation in lexicographic order, beginning at zero for the identity. All predecessors are obtained by swapping a descent, since an increasing pair becomes inverted at each forward step. In Lehmer code at adjacent positions with $t$ and $t-1$ places remaining, a descent has digits $u>w$. Interchanging its entries gives digits $w,u-1$ and leaves the other digits unchanged. The lexicographic index decreases by

$$
(u-w)(t-1)!-(u-w-1)(t-2)!.
$$

The implementation processes blocks of $6!$ permutations with common prefix. It propagates all steps involving the prefix first, then the internal steps in index order. This is valid since every predecessor involving the prefix lies in an earlier block. The largest reward is at most $2\binom{13}{2}$, so one unsigned byte suffices. The outputs give the eight asserted upper bounds.

## 2. The circular transfer

For $n\ge14=3\cdot5-1$, the circular lift lemma gives a bi-infinite sequence of five-element subsets of the integers. Each change exchanges a smaller integer for a larger one. One turn translates the labels by $n$. For any earlier and later states every earlier-only label is smaller than every later-only label. We recall the transfer explicitly to specify the upper certificate.

At the cut after label $j$, let $L$ be the active labels at most $j$. Five events decrease $|L|$ from five to zero. They divide time into gaps $0,\ldots,5$. For $i\le l$ put a bit $G_{il}=1$ when some label of $L$ is absent at an earlier time in gap $i$ and present at a later time in gap $l$. A diagonal bit records an internal change because the sum of the labels in $L$ strictly increases at each internal change within a gap.

When processing label $j+1$, its status starts and ends at zero. Choose which old crossing events end at it, raising its status to one. The other old crossing events remain. Choose the gaps where it departs for a larger label, lowering its status to zero. There is at most one departure per gap. A departure requires a zero diagonal bit there. Otherwise times spanning both the internal changes and the departure would witness an earlier-only new label and a later-only smaller one, contradicting the separation property.

Split each departure gap into two cells and keep the other gaps whole. Each cell has old gap $i$, status $r$ and new gap $p$ after removing completed boundaries and inserting departures. For ordered cells $(i,r,p),(l,s,q)$, including a cell paired with itself, reject the transition if $G_{il}=1,r=1,s=0$. The gain test is still exact on split gaps by constancy of their old left sets. The new bit at $(p,q)$ is the OR over such pairs of the old bit and the condition $r=0,s=1$. This just records gains of an old or the new label. Score the number of completed crossing events. The first row of bits can be omitted since the initial gap has status zero and stays in new gap zero. All tests involving an old gain in that row are therefore immaterial.

Start with all bits zero and enumerate reachable projected tables. To see why this suffices even for a bi-infinite path, replay its periodic sequence of actions from zero. Removing bits only relaxes rejections and preserves inclusion of successor tables. Hence the replay stays below the true tables. Sampling after each period gives an increasing sequence under inclusion, by monotonicity of that same period map and minimality of zero. It stabilizes in finitely many steps. The resulting closed walk of length $n$ has exactly the required reward, since every event is scored at its arriving label once per translation period.

There are 103 tables and 1,928 transitions including parallel choices. Write $A_r(i,j)$ for the greatest reward from $i$ to $j$ in $r$ steps, with missing entries assigned minus infinity. Start with zero on the diagonal at $r=0$ and extend by one transition using maximum and addition. The verifier checks the target formula on the maximum diagonal for $14\le r\le48$ and the entrywise identity

$$
A_{48}=A_{30}+42.
$$

Unreachable entries stay unreachable in this identity. The recurrence propagates it to every $r\ge30$ with shift 18. The asserted formula has exactly this increment. This gives the upper bound for all sizes.

## 3. Circular drawings

For $6\le n\le67$ count the marked oriented segments directly in the supplied integer configurations. The second verifier discards a segment if any other site lies on its line. The remaining counts reach all the upper bounds.

For $n\ge68$ write $n=18t+q$ with $14\le q\le31$ and $t\ge3$. Each residue table gives arrays $X,H$ of length $18+q$ in units of $10^{-5}$. Divide by $10^5$ throughout. Repeat the first 18 entries $t$ times, adding $18j$ to the abscissae in copy $j=0,\ldots,t-1$. Append the remaining $q$ entries with $18(t-1)$ added to their abscissae. Denote the resulting pairs by $(x_i,h_i)$ from index zero. Extend by $x_{i+n}=x_i+n$, $h_{i+n}=h_i$. The sites are

$$
\frac{(\cos(2\theta x_i),\sin(2\theta x_i))}{1+2\theta^2 h_i},\qquad \theta=\pi/n.
$$

The checks give increasing abscissae, $|h_i|\le28$ and $x_{i+23}-x_i\ge20$. Checking these on the drawing with $t=3$ suffices since a 24-entry window fits inside the repeated portion in every phase or meets the appended part in the same way after insertion. The radii are positive and the sites distinct.

Write $U(z)=\sin(\theta z)/\theta$ and $V(z)=\sin(2\theta z)/(2\theta)$ with continuous values at zero parameter. For a forward chord $i\to j$ and test index $l$, put $d=x_j-x_i$, $e=x_l-x_j$, $f=d+e$. The orientation has the sign of

$$
U(d)U(e)U(f)+h_i V(e)-h_j V(f)+h_l V(d).
$$

Indeed multiply the three rows in the orientation determinant by their positive denominators and use the sine addition identity, dividing by $4\theta^3$.

Test only chords with $1\le j-i\le5$, $d\le8$, and $|h_i-h_j|\le12.65d$. Test indices from $i-22$ through $j+22$ except the endpoints. All omitted sites are strictly on the left. To see this, lift each omitted index between $j$ and $i+n$. Then $e,f\in[20,n-20]$, so $U(e),U(f)\ge U(20)>17$ using $\pi^2<10$ and $\sin z\ge z-z^3/6$ for positive $z$. Similarly $U(d)\ge .976d$. We have $|V(e)-V(f)|\le U(d)$ by the difference of sines and $|V(z)|\le |U(z)|$. Group the two endpoint terms using the smaller of $U(e),U(f)$ for the coefficient difference. After division by $U(d)$ the orientation expression is at least

$$
U(e)U(f)-13\min(U(e),U(f))-56>0,
$$

since $12.65/.976<13$ and $17^2-13\cdot17-56>0$.

## 4. Exact verification for the infinite tail

For each $q$, certify the signs simultaneously for the whole interval $0\le\theta^2\le10/(54+q)^2$. Count a chord only when every local sign has been proved strict throughout the interval and exactly four are negative. An inconclusive test contributes nothing.

The code uses integer interval arithmetic with scale $10^{13}$ for the squared parameter and for the sinc function. In terms of the squared argument $y$ the latter has series $\sum_{m\ge0}(-y)^m/(2m+1)!$. The verifier checks $0\le y<9$ throughout. The function decreases there by differentiation since the argument is below $\pi$. For each endpoint use Horner evaluation through $m=13$ with outward rounding. The omitted alternating tail lies between zero and $9^{14}/29!<10^{-13}$. One extra upper unit covers it. The products of three lengths in the orientation have scale $(10^5\cdot10^{13})^3$. The other terms are converted to the same scale. The program subdivides the squared parameter when necessary and counts only signs that agree on both children.

For the base $t=3$ the 18 certified lower counts in increasing $q$ are

$$
158,160,163,165,168,170,172,174,177,179,181,184,186,188,191,193,196,198.
$$

To see the increment, group all five possible chords by final index $j$. Each test uses only the window $[j-27,j+22]$, up to a common translation of abscissae. The first 27 and last 22 sites of the repeated run keep their windows relative to the outside block. The outside block also keeps its windows. The remaining end indices inside the run are $27$ through $18t-23$. Their windows are purely periodic. Each insertion adds one full set of 18 phases, checked at $t=4$ using $j=27,\ldots,44$. The gain is 42 for every residue. This reaches the upper bound for every $n$ and completes the proof.

[Overview and companion proofs](README.md)
