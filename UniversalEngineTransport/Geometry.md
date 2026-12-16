# Quota polytopes, coalition prices and robust fair division

Suppose bundles must be prepared before the agents announce their
preferences. Once preferences are known we may permute whole bundles.
When can **every** preparation respecting the quotas serve every
allowed profile?

The useful change of domain is from simultaneous objections to the
intersection of two convex sets. One records bundles a coalition
rejects. The other records how much of the stock a prescribed number
of bundles can occupy while the remainder is still divisible. A
separating price proves existence. Under a common matrix condition
the converse holds as well, because a fractional intersection produces
an actual partition with a Hall obstruction.

For nonnegative additive valuations $v_i$, a complete allocation
$(B_i)$ is envy-free up to any good (EFX) if
$v_i(B_i)\ge v_i(B_j\setminus\{g\})$ for every $i,j$ and every
$g\in B_j$, even a good worth zero to $i$.
We obtain a cut criterion for EFX on bipartite multigraphs.
It allows an arbitrary number of
agents, crossing quotas, different rankings, and bonuses of unbounded
size. The criterion becomes necessary as well as sufficient for
robust relabeling under a gap hypothesis. The unrestricted EFX
conjecture remains outside this result.

## From coalitions to two polytopes

Let $n\ge1$ be the number of agents and $M$ a finite stock of goods.
Identify a bundle with its incidence vector in $\{0,1\}^M$, and
write $\mathbf1$ for the whole stock. A legal bundle belongs to

$$
P=\{x\in[0,1]^M\mid l\le Ax\le u\}.
$$

The bounds are integral and $A$ is totally unimodular, meaning that
every square subdeterminant is $0,1$ or $-1$. Assume
$\mathbf1/n\in P$. A preparation is a decomposition of $\mathbf1$
into $n$ integral members of $P$.

Each agent $i$ has a set of acceptable legal bundles. These sets can
depend on the profile but must be defined before selecting a
preparation. They can encode sufficient conditions for a more
complicated comparison between bundles.

For each nonempty coalition $S$ put $t=n-|S|+1$. Let $Q_S$ be the
convex hull of the legal bundles rejected by **every** member of $S$.
Use the empty set if there are none. Define

$$
K_t=tP\cap\bigl(\mathbf1-(n-t)P\bigr),
\qquad 0P=\{0\}.
$$

**Transfer theorem.** If
$$
                tQ_S\cap K_t=\varnothing
                \qquad\text{for every nonempty }S,
$$
every preparation can be assigned bijectively to the agents using
acceptable bundles only. For a nonempty $Q_S$ the condition is
equivalent to existence of a real price vector $c_S$ with
$$
 t\min_{x\in Q_S} c_S\cdot x
       > \max_{z\in K_t} c_S\cdot z .
$$
If every nonempty $Q_S$ is obtained by tightening integral bounds
on the same rows of $A$ and on individual coordinates, the condition
is also necessary for every preparation to admit such an assignment.

**Proof.** First, any polytope of the displayed quota form is integral.
Stacking the rows of $A,-A,I,-I$ preserves total unimodularity by
expansion along unit rows and removal of signs. At a vertex an
independent tight subsystem therefore has determinant $\pm1$, giving
integral coordinates. The same argument applies to intersections
of integral dilates, reflections and integral translates of such
systems with common rows.

Second, an integral $z\in kP$ for a positive integer $k$ splits into
$k$ integral members of $P$. For $k>1$ the intersection
$P\cap(z-(k-1)P)$ contains $z/k$ and hence has an integral vertex.
Take it as the first member and continue with the remainder.
This proves existence of a preparation and shows that $K_t$ is
exactly the convex hull of sums of $t$ bundles from preparations.
Indeed its integral vertices split on both sides, with the empty sum
used for a zero remainder.

In a given preparation, Hall's condition fails precisely when some
$S$ sees at most $|S|-1$ acceptable bundle positions in total.
Equivalently, $t$ positions are simultaneously rejected by $S$.
Their sum belongs to $tQ_S\cap K_t$, proving sufficiency. Here the
positions are distinct even if two bundles are empty. The price
criterion follows by strict separation of disjoint compact convex
sets. For instance, the vector from a nearest point of $K_t$ to a
nearest point of $tQ_S$ separates them, by minimizing squared
distance along segments in either set.

Under the tightening hypothesis, a nonempty intersection has an
integral vertex $z$. Split $z$ into $t$ integral members of $Q_S$
and $\mathbf1-z$ into $n-t$ integral members of $P$. Each integral
member of $Q_S$ is a rejected bundle, since a zero-one vector is
never a nontrivial convex combination of other zero-one vectors.
This preparation violates Hall's condition, proving necessity. $\square$

One may use an outer bound on $Q_S$ for sufficiency. In particular,
if every rejected bundle costs at least one at nonnegative prices
and the entire stock costs less than $t$, the coalition is settled.
The full criterion keeps the complement constraint and permits signed
prices. It also separates the order of choices. A common $P$ works
for any collection of profiles for which the certificates exist
individually, even when the profiles form an infinite family.

## When an odd component replaces a price

The common matrix in the converse matters. Take three agents, six
goods, and only the quota of two goods per bundle. Two agents accept
every pair. The third accepts the pairs that cross a fixed partition
of the goods into two triples. Every preparation has a crossing pair
by parity. Yet for the singleton coalition of this third agent the
six internal pairs have mean $\mathbf1/3$, so $3Q_S$ contains
$\mathbf1\in K_3$. The intersection even has an integral point.
What fails is its decomposition into rejected pairs.

For arbitrary pair preferences this gap can be closed exactly.
With $2n$ goods and the same size quota, form the graph $F_S$ on
goods whose edges are pairs rejected by all members of $S$. Every
preparation can be relabeled acceptably if and only if for every
nonempty $S$ some set $U$ of goods satisfies
$$
      \operatorname{odd}(F_S-U)-|U|\ \ge\ 2|S|,
$$
where $\operatorname{odd}$ counts components of odd order.
Indeed, a matching of size $t$ in $F_S$ extends to a preparation
by pairing remaining goods arbitrarily. This witnesses failure
of Hall's condition, and every failure arises this way. Thus the
maximum matching size must be at most $n-|S|$. The displayed test
follows from the [Tutte–Berge formula](https://homepages.cwi.nl/~lex/files/tutteb.pdf).

For nonnegative additive EFX this is a criterion directly on the
valuation rows. Put $M_i=\max_g v_i(g)$. Use the edge $gh$ in
$F_S$ exactly when
$$
               v_i(g)+v_i(h)<M_i\quad\text{for every }i\in S.
$$
A pair reaching $M_i$ weakly beats every remaining singleton after a
deletion. A pair below $M_i$ leaves a favorite good outside, where
it survives deletion of its partner. No conjecture on the existence
of an EFX preparation enters this equivalence.

For instance, mark in each row all goods worth at least
$M_i-\min_g v_i(g)$. If each nonempty $S$ collectively marks at
least $2|S|-1$ distinct goods, the odd-component test holds.
Those goods are isolated in $F_S$, and the total number of odd
components is even because there are $2n$ vertices.

## A cut criterion for EFX

Let the goods be the edges of an $n$-regular bipartite multigraph
$G=(L,R,E)$ with $|L|=|R|=q\ge2$. Parallel edges are distinct goods.
Each bundle must be a perfect matching. Thus every bundle takes one
good from each class on the left and one from each class on the
right. Use the vertex-edge incidence matrix and unit quotas. This
matrix is totally unimodular. Negate the rows on the right, then
expand any square minor along a column with at most one nonzero
entry, or use the zero sum of its rows if all columns have two
nonzero entries.
The uniform point is feasible by regularity.

For each agent $i$ mark a nonempty set $D_i$ of edges incident with
a single vertex of her choice. Different agents can use either side
and can share vertices or marks. Write her nonnegative additive values
in the form
$$
 v_i(e)=a_i(l)+b_i(r)+d_i(e)+h_i(e),
 \qquad e=lr ,
$$
where $h_i$ vanishes off $D_i$ and is nonnegative on $D_i$.
The other summands may have either sign. Write
$$
 \ell_i=\min_{e\in E}v_i(e),\qquad
 W_i=\max_B\sum_{e\in B}d_i(e)-\min_B\sum_{e\in B}d_i(e),
$$
with extrema over perfect matchings. Assume
$$
 W_i+\max_{e\in D_i}h_i(e)-\min_{e\in D_i}h_i(e)\le\ell_i .
 \tag{1}
$$
For example, $W_i$ is bounded by the sum over the left vertices of
the ranges of $d_i$ on their incident edges. The functions $a_i,b_i$
and the common level of the bonuses on $D_i$ have no upper bound.

Given $S\ne\varnothing$ let $H_S$ be the graph after removing
$\bigcup_{i\in S}D_i$. For edge counts in this graph write $e_{H_S}$.

**Cut theorem.** Suppose for each such $S$ there exist $X\subseteq L$
and $Y\subseteq R$ satisfying
$$
 e_{H_S}(X,R\setminus Y)
       < (n-|S|+1)(|X|-|Y|).
 \tag{2}
$$
Then every decomposition into perfect matchings admits a relabeling
that gives complete EFX. One relabeling works simultaneously for all
profiles satisfying (1) with the same marks. If in addition
$$
 \min_{e\in D_i} h_i(e)
      > W_i+\max_{e\notin D_i}v_i(e)
      \quad\text{for each }i ,
 \tag{3}
$$
condition (2) is necessary for every decomposition to admit an
EFX relabeling.

**Proof.** Declare a matching acceptable to $i$ if it meets $D_i$.
A matching contains at most one of her marks. The sum of the vertex
terms is the same in every matching. Consequently if she gets an
acceptable matching, any other matching exceeds her value by at most
the left side of (1). Deleting any good reduces that other matching's
value by at least $\ell_i$, including the possible case $\ell_i=0$.
This proves EFX.

Under (3), if she misses her marks, some other bundle contains a mark.
It also contains an unmarked edge since $q\ge2$. Even after deleting
that edge the bonus exceeds the possible loss from the residual
terms and the deletion. She violates EFX. Thus acceptability is exact
under (3).

For coalition $S$ the rejected hull is the perfect matching polytope
with all removed edges fixed to zero, by integrality. A simultaneous
obstruction in the transfer theorem is equivalent to a spanning
$t$-regular subgraph of $H_S$. Its complement in $G$ is automatically
$(n-t)$-regular. Equivalently send $t$ units into each left vertex,
use the remaining edges with unit capacity from left to right, and
send $t$ units out of each right vertex. For a cut with left and
right source-side vertex sets $X,Y$, the capacity is
$$
 t(q-|X|)+e_{H_S}(X,R\setminus Y)+t|Y|.
$$
By integral max-flow min-cut the subgraph fails to exist exactly
when some cut has capacity below $tq$, which is (2). This proves
both implications. The assignment depends only on the marks and
the preparation. $\square$

The cut also gives the price certificate directly. Put unit price
on the remaining edges from $X$ to $R\setminus Y$ and zero elsewhere.
A rejected matching must pay at least $|X|-|Y|$ since at most
$|Y|$ of the vertices of $X$ can use $Y$. Inequality (2) says the
whole stock costs less than $t$ times this minimum charge.

## An obstruction visible only across several classes

For every $n\ge3$ take the complete bipartite graph with $n$ vertices
on each side. Number the agents and the vertices on each side from
$1$ to $n$. Agents $1,2$ mark the first $n-1$ edges in their own
rows. Each remaining agent marks only the last edge in her own row.

For any proper coalition containing agent $1$ or $2$, the corresponding
row has residual degree one, strictly below $t$. For a coalition
containing neither, the last column has degree $n-|S|<t$. Either
deficient degree rules out a $t$-regular subgraph.

For the full coalition $t=1$ and every vertex still has positive
degree. Yet the first two rows can only use the last column. Taking
these rows as $X$ and that column as $Y$ proves (2). The obstruction
to having too many rejected bundles is invisible to individual
degree tests.

Thus a single preparation and relabeling works, for instance, for
all choices of agent-specific vertex terms at least one, residuals
in $[0,1/n]$, and bonuses on each agent's marks in $[H_i,H_i+1]$
for arbitrary $H_i\ge0$. Indeed $\ell_i\ge2$ and $W_i\le1$.
The example permits unbounded value ratios, strict and different
rankings, and crossing class constraints. Making each $H_i$ large
enough relative to the other terms also puts it in the regime
of the converse.

Failure of a cut certificate under (3) supplies a particular
preparation that cannot be repaired by permuting bundles. Whether
another preparation works is a separate existence question.
