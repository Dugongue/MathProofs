# Two exterior shells force a gap in mixed Lee packings

**ProofAtlas 492.** The Lee ball of radius $r$ about $c$ in $\mathbb Z^n$ consists of points at $\ell^1$ distance at most $r$ from $c$. The Atlas question requires one common radius and arbitrary centres. [Chen, Huang and Luo](https://arxiv.org/abs/2610.34291) claim the full result in a preprint. [Zhang and Zhou](https://arxiv.org/abs/2610.34805) obtain strong bounds from just the first exterior shell for common radii. The [survey by Horak](https://www.sav.sk/journals/uploads/0317155807horak.pdf) also discusses the harder question with different radii.

Here is an independent argument for a range of radii. It works with different radii, even without an upper bound. The full common-radius question is left to the cited claim outside the proved range.

**Theorem.** In dimension $n\ge3$, a tiling by Lee balls with all integer radii at least $n-1$ can have no ball of radius $r\ge2n-1$. More precisely, in any packing with that lower bound, start from such a ball. Either a point of its first two exterior shells is uncovered, or a ball touching it has an uncovered point in its own first two exterior shells. Touching means the centre distance is the sum of radii plus one.

For common radius $r\ge2n-1$, each open orthant about each centre contains a hole at distance $r+1$ or $r+2$. With $V=|B_n(r)|$, the upper Banach density of covered points is at most
$$
1-\frac{2^n}{2^n+2n(n+1)V}.
$$

## A local constraint

Put a root ball of radius $r$ at zero and work in the strictly positive orthant. Suppose both exterior shells in that orthant are covered. Take any positive integer vector $p$ of weight $r$, where weight is the sum of coordinates. Group the indices $i$ by which ball covers $p+e_i$.

For a group with centre $x$ and radius $t$, disjointness gives $\|x\|_1\ge r+t+1$. The triangle inequality gives equality and $x\ge p+e_i$ coordinatewise. Thus $x=p+A$ with $A\ge0$, of weight $t+1$, supported exactly on that group. Indeed every positive entry of $A$ gives another point covered by the same ball. This is the positive-facet form of boundary partitioning.

Suppose there are exactly two groups with increments $A,B$, and take $i$ in the first and $j$ in the second. The point $w=p+e_i+e_j$ is outside both balls by one step. Let its covering centre be $y$ with radius $s$. Its distance to $w$ must equal $s$, as otherwise a predecessor would be covered twice. By separation from zero the lower bound is $r+s+1$, and $\|y\|_1$ has the parity of $\|w\|_1+s=r+2+s$. Therefore only $r+s+2$ is possible, and $y=w+D$ with $D\ge0$ of weight $s$.

The sum of coordinatewise minima of $y$ and $p+A$ is at most $r+1$ by separation, since their norms sum to $2r+s+t+3$ and their distance is at least $s+t+1$. The vector $p+e_i$ already accounts for that whole sum. Thus $D$ vanishes on the first group except possibly at $i$, and even there it vanishes if $A_i\ge2$. The second group gives the same conclusion with $j$. This proves two rules.

* Two groups cannot both have an entry at least two. Choose those entries as $i,j$ and there is nowhere to place $D$.
* If the first group has only unit entries and $B_j\ge2$, then $y=p+(s+1)e_i+e_j$ for every choice of $i$ in the first group, with $s$ the corresponding covering radius.

## Propagation on a facet

Suppose a touching ball with centre $x$ in this orthant has every $x_i\ge2$ and radius $t\ge n$. There is a positive $p$ of weight $r$ with $p_i\le x_i-1$ provided $r\ge n$. Indeed the available upper capacities sum to $r+t+1-n\ge r$. At this $p$ there is just one group, belonging to $x$.

Move by one step $p'=p+e_i-e_j$ preserving positivity. The same ball still covers every $p'+e_k$ except possibly for $k=i$, by coordinatewise comparison. If it loses $i$, its remaining group of size $n-1$ has total increment $t+1>n-1$, and the other group is a singleton with increment at least two. The first rule forbids this. The positive vectors of weight $r$ are connected by such steps, by moving units from excess to deficient coordinates. Thus the same ball covers all successors at every such vector. Taking the largest possible value $r-n+1$ of each coordinate gives
$$
x_i\ge r-n+2\quad(1\le i\le n),\qquad
t\ge n(r-n+2)-r-1. \tag{1}
$$

## The exceptional radius

If $t=n-1$ and all $x_i\ge2$, put $q=x-\mathbf 1$, positive of weight $r-1$. For each $j$ take $p=q+e_j$. The group belonging to $x$ consists of all indices except $j$, each with increment one. The other group is a singleton. Fix $i$ and use two distinct choices $j,k$ different from $i$. By the second rule there are two centres
$$
q+2e_j+(s+1)e_i,\qquad q+2e_k+(s'+1)e_i
$$
of radii $s,s'\ge n-1\ge2$. These centres are distinct and at distance $4+|s-s'|<s+s'+1$, a contradiction. This argument is why the lower bound on the radii can include $n-1$.

## Closing the local argument

For $r\ge2n-1$, there is a point of weight $r+1$ with every coordinate at least two. Its covering ball has centre $x$ dominating that point and touches the root. The exceptional case is impossible, so (1) applies. The right side exceeds $r$ since $(n-2)(r-n)-1>0$. This already proves the common-radius assertion, by reflecting coordinates independently.

Otherwise $t>r$. If the first two exterior shells of this larger ball are covered, reflect through the change of coordinates $z\mapsto x-z$. The old root is now the touching ball with displacement $x$ and radius $r$. Propagation gives $r\ge n(t-n+2)-t-1>t$, impossible. Only these two local neighbourhoods were required. If every radius is at most $M$, a hole is therefore within $r+2M+3$ of the original centre.

For the density bound, each common-radius ball claims one hole in each of its $2^n$ open orthants. A hole can be claimed by at most $2n(n+1)$ balls. Each claimant contains a distinct point within distance one or two of the hole by taking a shortest path, and there are exactly that many possible points. Count the claims from centres in a large cube, enlarging by $r+2$ to include the holes. The boundary error divided by volume tends to zero uniformly over translates. Covered density is $V$ times centre density up to the same vanishing error. Solving the resulting linear inequality gives the displayed gap.

## Engine use

Call `lee.solve(dict(n=4,radius=7,minimum=3))` for the mixed case. The Boolean answer says whether the theorem excludes a tiling with a ball of that radius and the supplied bounds. False leaves the instance undecided. The engine uses exact integer projection to check (1) against the optional maximum and then against the reversed inequality. The field `one_step` means the first root already forces a hole in every orthant. The field `uniform_gap` gives the numerator and denominator for a packing using just the root radius, and `hole_distance` gives a distance bound when a maximum is supplied. For example `lee.solve(dict(n=3,radius=5,minimum=5,maximum=5))` gives distance seven and a gap of $1/694$ since $V=231$. Tests compare finite radius ranges, directly count that volume and check the exceptional pair distances.

