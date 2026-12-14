# Complementary obstructions to integral packing

Let $M$ be the member-by-element incidence matrix of a finite clutter $\mathcal C$, a family of incomparable sets. Write $\nu(w)$ for the largest number of members, with repetitions allowed, whose total incidence is at most the nonnegative integer vector $w$. Write $\tau(w)$ for the minimum cost $w(B)$ of a cover $B$, a set meeting every member. We discuss finite optima, omitting the trivial empty family and the case of an empty member. The **packing property** (PP) requires equality for capacities in $\{0,1,\infty\}$, where infinity removes a constraint and forbids that element in a finite cover. **MFMC** requires equality at every finite integer capacity. A clutter is **ideal** if its fractional covering polyhedron is integral. PP implies idealness by Lehman's theorem. See [Abdi and Schwarcz, §2](https://arxiv.org/pdf/2606.16543v2#page=6), hereafter AS.

The [Conforti–Cornuéjols conjecture](https://arxiv.org/abs/2606.16543) asks if PP implies MFMC. **The unrestricted implication remains open in this note.** We prove the following results.

* In an ideal clutter the first failing cover value $t$ satisfies $2t\le\operatorname{rank} M$. The proof constructs a second failure on the same face. This gives the constant-factor improvement asked for in [AS, §6](https://arxiv.org/pdf/2606.16543v2#page=28).
* A PP counterexample on at most $n$ elements yields an ideal minimally nonpacking clutter of covering number at least three on at most $\lfloor(n+1)^2/8\rfloor$ elements. For PP the first failure also requires at least $2t+3$ positive coordinates.
* A least integral multiple of a first failure obeys a congruence restriction even after erasing any two coordinates. At multiplier two it gives a binary code of dimension $2t-1$ and minimum distance at least three. We also exclude a two-element member of total weight $t$ and strengthen the exclusion for clutters of maximum member size three.
* For a **cuboid** with PP in dimension $d$, the first failure requires $d\ge 2t+2$. Thus checking balanced weights through $\lfloor(d-2)/2\rfloor$ suffices. The proof counts how a change in one pair forces simultaneous intersections across a packing.
* The least-multiple argument gives a sharp test through $\lfloor(d+1)/2\rfloor$ for integer decomposition of arbitrary $d$-dimensional lattice polytopes.

These are mathematical proofs with supplementary [finite checks](Check.py). No priority claim or formal verification is intended.

## 1. First failures and exact loads

Suppose an ideal clutter fails MFMC. Choose the least value $t$ of $\tau$ at a failure, then a failing vector $w$ at that value minimal in the coordinatewise order. Every strictly smaller vector packs at its own cover value. Delete zero coordinates, discarding members meeting them. This preserves all questions on the remaining coordinates by extending capacities with zeros. Idealness persists by the same free-coordinate argument for fractional covers. Write $n$ for the remaining size, and $a_C$ for a member's incidence vector.

Lowering any $w_i$ by one lowers the cover value by one, since otherwise failure persists. Thus every element belongs to a minimum cover, $w_i\le t$ and $\nu(w)=t-1$. We have $t\ge2$. By idealness and LP duality there is a fractional packing of value $t$. For every such packing $y$ and every minimum cover $B$,
$$
 t\ \le\ \sum_C y_C |C\cap B|\ \le\ w(B)=t.
$$
Consequently **every load is exact**, and every positively used member meets each minimum cover exactly once.

We use the mate argument of [AS, Lemma 8 and Theorem 14](https://arxiv.org/pdf/2606.16543v2#page=11). For each member $C$, some inclusion-minimal cover $B_C$ satisfies
$$
 w(B_C)-|B_C\cap C|\le t-2. \tag{1}
$$
Indeed, otherwise $w-a_C$ packs at least $t-1$ members, contradicting failure after adding $C$. Shrinking a witness to an inclusion-minimal cover preserves the inequality. For a positively used member put $k=|B_C\cap C|$. Then
$$
 t+y_C(k-1)\le w(B_C)\le t-2+k,
$$
so $k\ge3$ and $0<y_C<1$.

If PP holds then $t\ge3$. For $t=2$, relaxing the weight-two coordinates to infinity keeps every finite cover cost at least two. If there is a finite cover, PP provides two rows. Otherwise a member uses only relaxed coordinates and can be taken twice. In either case the original capacities suffice.

## 2. A second failure on the same face

Choose the least integer $q>0$ for which a multiset $P$ of $qt$ members has load $qw$. Such a $q$ exists by rational LP feasibility and exact loads, and $q\ge2$. Inside the distinct members of $P$ choose a fractional optimum $u$ with inclusion-minimal support $S$. Its $s=|S|$ incidence vectors are linearly independent. A dependence has coefficient sum zero by pairing with a minimum cover, so one can move along it, keeping all loads and the objective fixed, until a positive coefficient vanishes.

Define
$$
 z=\sum_{C\in S} a_C-w
   =\sum_{C\in S}(1-u_C)a_C,\qquad D=s-t.
$$
Every coefficient on the right is positive by (1). Thus $z$ is a positive integer vector on exactly the same ground set. It admits a fractional packing of value $D$, and every minimum cover for $w$ costs $D$ under $z$. The two families of minimum covers coincide, since both are precisely the covers meeting every member of $S$ once.

**Complement theorem.** The vector $z$ fails at $D$. In particular
$$
 2t\le s\le\operatorname{rank} M. \tag{2}
$$

If $z$ packed $D$ members, remove one copy of each member of $S$ from $P$ and insert that packing. The new size is $qt-s+D=(q-1)t$ and the load is at most
$$
 qw-\sum_{C\in S}a_C+z=(q-1)w.
$$
A minimum cover through every element again forces equality, contradicting the minimality of $q$. Thus $D\ge t$. The construction works for every optimum supported inside $P$, with independence needed only for the upper bound. It never assumes that a least-multiple representation is independent, or that thinning it preserves its denominator.

An ideal clutter of rank $r$ is consequently MFMC if it passes all weights in $\{0,\ldots,\lfloor r/2\rfloor\}^n$, since $w_i\le t$. Even without idealness, the ceiling $\lceil r/2\rceil$ suffices by combining (2) with [AS, Theorem 12](https://arxiv.org/pdf/2606.16543v2#page=10) in the nonideal case. Their witness likewise has a minimum cover through every element.

## 3. Erasing two coordinates

For any nonempty proper submultiset $U$ of $P$, let $L$ be its load. Then
$$
 \#\{i:L_i\not\equiv0\pmod q\}\ge3. \tag{3}
$$

Suppose there are at most two exceptional coordinates. Write $V=P\setminus U$ with multiplicities. Both parts have size at least $q$, since otherwise the at least three elements of a single member in the smaller part would have positive load less than $q$ there. The two parts have opposite residues.

Write $|U|=mq+r$, with $0\le r<q$. If $r=0$, round $L/q$ up on one exceptional coordinate and down on the other if both exist. With just one, round it down. Round the complementary load oppositely so the two integer vectors sum to $w$. On either side any cover loses less than one from its fractional cost, so costs at least the integer target $|U|/q$ or $|V|/q$.

If $r>0$, let $R$ be the sum of the least nonnegative residues of $L$. If $R<q+r$, round $L/q$ down and the other side up. Every cover on the first side costs at least $(mq+r-R)/q>m-1$, hence at least $m$. On the second side integrality gives at least $\lceil |V|/q\rceil$. If $R\ge q+r$, the opposite residue sum is at most $2q-R\le q-r$, so interchange the sides and apply the same argument with remainder $q-r$.

The two positive targets sum to $t$. Individual cover minima are at least the respective targets, and their sum is at most $t$ by evaluating a common minimum cover for $w$. Thus both minima equal their targets, both pack by minimality of $t$, and combining gives a contradiction.

For $q=2$ the $2t$ rows form a binary circuit. Their sum is zero over $\mathbb F_2$, and (3) excludes every proper nonempty dependence. Their binary span is therefore a code of dimension $2t-1$ and minimum distance at least three. Disjoint Hamming balls of radius one give
$$
 2^{2t-1}(n+1)\le 2^n. \tag{4}
$$
This applies whenever the first failure has any half-integral optimum.

Let $p$ be the least number of minimum covers needed to cover the ground set. Each chosen cover has a private element, so their $p-1$ differences from one fixed cover are independent over both $\mathbb R$ and $\mathbb F_2$. They annihilate all rows of $P$. Over $\mathbb R$, (2) gives $p\le n+1-2t$. Write $W=\sum_i w_i$. Summing the costs of the chosen covers gives
$$
 W\le tp\le t(n+1-2t)\le (n+1)^2/8. \tag{5}
$$
For $q=2$ there is also a bound on multiplicities. Elements having identical incidence in these $p$ covers form classes of size at most $2^{n+2-2t-p}$. Indeed, extend the $p-1$ binary differences to a basis of the orthogonal complement of the code, of dimension $n-2t+1$. The remaining $n+2-2t-p$ checks must distinguish every two elements of a class, since otherwise their difference is a weight-two word. In particular, at $p=n+1-2t$ there are at most two elements per class.

**Small ground sets.** Every supported member has size at most $p$ by its exact intersections, so $p\ge3$ and $n\ge2t+2$. If $n=2t+2$, we have $p=3$ and $s=2t$. Each supported member has size three. Thus (1) gives $u_C\le1/2$ for every $C\in S$, forcing equality throughout. Now $q=2$, contradicting (4) if $t\ge3$. Consequently PP requires $n\ge2t+3$.

The same half-integral conclusion holds if every member meets every minimal cover at most three times and $s\le2t+1$. Only $s=2t+1$ remains. The nonnegative deficits $1/2-u_C$ then sum to $1/2$. At each element the incident deficit sum is a half-integer by exact loads. Thus any element on a positive-deficit row lies on all such rows. At least two deficits are positive because $u_C>0$, forcing identical rows, a contradiction.

## 4. Two-element members

Suppose $\{h,x\}$ is a member, with $a=w_h$, $b=w_x$. Its mate in (1) must be a minimum cover containing both elements. Hence $a+b\le t$ and every supported row uses at most one of them. Fix any fractional optimum. Partition its rows into those through $h$, those through $x$, and the remaining rows, of masses $a,b,k=t-a-b$ respectively. Let $H$ and $X$ be the unions of the first and second families with $h,x$ removed.

The sets $H$ and $X$ are disjoint. A minimum cover through a common element must contain $h$ or $x$ to meet the two-element member, contradicting exact intersection. If $k=0$, split the capacity vector between the two disjoint supports. The fractional packings certify cover values at least $a,b$, which are exact by evaluating a minimum cover of $w$. Both sides pack by minimality. This proves $a+b\le t-1$.

**If $a+b=t-1$, each supported row avoiding the pair has size at least four.** Indeed $k=1$ and the minimum cover above has the form $\{h,x,z\}$ with $w_z=1$. All remaining rows contain $z$, which is outside $H\cup X$. Some remaining row meets $H$ and some meets $X$, since otherwise one of the two positive-mass families splits off on disjoint coordinates as before.

For a remaining row $F$, the capacities on $\{h\}\cup H$ suffice to pack $a$ rows even after lowering one coordinate in $F\cap H$ by one. To see this, the first fractional family certifies every cover cost at least $a$ on these coordinates alone, setting other capacities to zero. At the lowered coordinate it has strict slack because $F$ has positive mass. Every cover containing that coordinate therefore cost at least $a+1$ before the decrease. The resulting vector is strictly smaller than $w$, so packs at its cover value. The same applies to $\{x\}\cup X$.

If $|F|\le3$, we can therefore complete $F$ unless its other two elements both lie in $H$ or both in $X$. In the first case take a minimum cover through a point of $X$ on some remaining row. It excludes $z$ and $x$ by exact intersection, hence contains $h$ and avoids all of $H$. It misses $F$, impossible. The second case follows by interchanging the families. In particular, at maximum member size three every two-element member has weight at most $t-2$.


### 4.1. Simultaneous intersections after contraction

For a different restriction, take a minor-minimal counterexample to PP implying MFMC. This extra choice is used only in this subsection. Its first failure has positive coordinates, since a zero would give a failure on a deletion. Fix $i$ with $a=w_i<t$ and put $h=t-a$. Deleting $i$ admits a packing $D$ of size $h$. Indeed, setting its cost to zero lowers the optimum by exactly $a$ by a minimum cover through $i$. Contracting $i$ admits a packing of at least $t$ members by minor minimality, as every cover avoiding $i$ has cost at least $t$. There is no singleton member $\{i\}$, by saturation and the size bound for supported members. Lift any $t$ contracted rows to original members $P_1,\ldots,P_t$, respecting all capacities except possibly $i$. Write $F$ for the indices avoiding $i$ and $G$ for the rest. Necessarily $|F|<h$.

For each $v\ne i$ put its occurrences among the $P$ rows in distinct slots numbered from $1$ to $w_v$. Independently do the same for $D$. Join a $P$ row to a $D$ row when they use a common slot of the same element. For **every** such assignment and every nonempty set $J$ of lifted rows with $|J\cap G|\le a$, its neighborhood satisfies
$$
 |N(J)|\ge |J\cap F|+1.
$$

Indeed $|J|<t$. On subtracting the loads of $J$ from $w$, the residual cover value is at most $t-|J|-1$, since otherwise a smaller vector packs enough rows to complete $J$. Any witnessing cover contains $i$, by the unused rows of $P$. Removing $i$ from this cover leaves residual cost at most
$$
 t-|J|-1-(a-|J\cap G|)=h-|J\cap F|-1.
$$
Yet the remaining cover hits every row of $D$, and the $h-|N(J)|$ nonneighbors fit those residual capacities away from $i$. This proves the claim.

In particular if $w_i=t-1$, all $t$ lifted rows use $i$. Each contains a set of unit elements meeting **every** member avoiding $i$. Otherwise take such a missed member as $D$ and assign slots to avoid the given lifted row, violating the inequality for a singleton $J$. The $t$ sets of unit elements are pairwise disjoint.

## 5. Replication

For clarity we give the transfer behind (5). This is the replication argument of [Cornuéjols, Guenin and Margot, Propositions 1.12–1.13](https://www.andrew.cmu.edu/user/gc0v/webpub/packing.pdf#page=6) and [AS, Theorem 2](https://arxiv.org/pdf/2606.16543v2#page=16).

Replace each element $i$ by $w_i$ copies, lifting each member in all ways with one copy per element. Disjoint packings correspond to packings within $w$, and an integral cover must take all copies of at least one element of each member. The replicated clutter fails at unit weights. It remains ideal. With arbitrary nonnegative costs, taking the minimum fractional cover coordinate over each group gives a fractional cover of the original at no greater cost for the summed group costs. Conversely any integral cover lifts at the same cost.

Take a minor minimal among those failing at unit weights. Idealness passes to minors by assigning zero costs for deletion and restricting to a zero-coordinate face for contraction. Deleting copies reduces group sizes. Contracting a copy projects its element out of members and makes the other copies redundant after inclusion minimization. Thus, ignoring isolated elements, we still have a replication of a minor of the original clutter. There are no isolated elements by minimality. If the original had PP, some group has at least two copies, since otherwise this minor would pack.

The new covering number cannot be one. If it were two, each element would belong to a minimum cover by deletion minimality. A minimum cover through a repeated copy must take its entire group, so that group has size two. Contract one copy. There was no singleton consisting of it, since the other singleton would also occur and give a packing of two. The contraction has covering number at least two and packs by minor minimality. Two disjoint members lift back using separate copies when necessary, a contradiction.

Consequently the conjecture that every ideal minimally nonpacking clutter has covering number two, verified through $\lfloor(n+1)^2/8\rfloor$ elements, would imply replication through $n$ elements. The earlier estimate $n^2/4-n^{3/2}/(2\sqrt2)+O(n)$ used a coordinatewise minimal weight. The gain here comes from minimizing the failing **value** first and using both failures in §2.

## 6. Cuboids and the effect of changing one pair

A cuboid has $d$ pairs of elements, and each member chooses one element of every pair. Call a chosen element a literal. A balanced weight at level $t$ assigns total weight $t$ to every pair.

**Cuboid theorem.** If an ideal cuboid fails MFMC first at $t\ge3$, then $d\ge 2t+2$. In particular, for PP it suffices to check balanced weights for
$$
 3\le t\le \left\lfloor (d-2)/2\right\rfloor.
$$
Without the assumption $t\ge3$, the ideal ceiling $\lfloor(d+1)/2\rfloor$ already follows from (2), since the pair equations bound the row rank by $d+1$.

For the balancing assertion, retain the zero coordinates of an entrywise minimal first failure for a moment. The fractional optimum saturates all positive coordinates by §1, and zeros have zero load. Every pair therefore has weight $t$. Conversely a balanced failure with cover value $t$ is entrywise minimal since decreasing any coordinate decreases the cost of its pair and $t$ is the first failing value.

Choose among balanced first failures one with fewest pairs having both weights positive. Fix the choices forced by zero weights and remove these fixed pairs, leaving $d$ active pairs, reusing the letter $d$ for this possibly smaller dimension. The restriction remains ideal by deletion and contraction. At any positive target $r\le t$ on the active pairs, a test with cover value $r$ lifts by giving each fixed choice weight $t$ and its opposite zero. Indeed members violating the fixed choices are discarded by the zeros, and any cover using a fixed choice costs at least $t$. Packing $r$ members also lifts. Thus the first failing value persists. Among choices with fewest active pairs maximize the sum of squared weights. All active weights are strictly between zero and $t$.

### 6.1. Finding a pair outside the other minimum covers

Suppose $d\le2t+1$. Let $R$ be the real span of the supported incidence vectors $S$ from §2, of dimension at least $2t$. The $d-1$ differences of pair covers are independent in $R^\perp$. Enlarge them by differences of other minimum covers from a fixed pair until they span all minimum-cover differences. Let the added covers be $B_1,\ldots,B_r$. Then
$$
 r\le 2d-2t-(d-1)=d+1-2t\le2.
$$
A nonpair minimum cover uses at most one literal per pair and has at most $t$ literals. Call a pair free if absent from these $r$ covers. There is a free pair, since $d\ge2t-1+r>rt$ for $0\le r\le2$. No other nonpair minimum cover touches a free pair. On that pair the spanning differences have equal entries, whereas a cover using just one literal gives unequal entries.

Choose a free pair whose lighter weight $m$ is smallest among free pairs, breaking ties arbitrarily. Write $l,b$ for its two literals with weights $m,t-m$. Transfer one unit from $l$ to $b$, giving $w'$. Pair sums stay fixed and no cover drops below $t$, since only nonminimum covers can decrease, by at most one. The shifted vector packs $t$ rows. Otherwise $m=1$ reduces the number of active pairs, or $m>1$ increases the sum of squares. Each row of this packing uses exactly one literal per pair, so all loads equal $w'$. There are
$$
 g=t-m+1 \text{ rows using } b,\qquad h=m-1 \text{ rows using } l.
$$

### 6.2. Simultaneous constraints from mates

For each shifted row $C$ take its **original** mate $B_C$ from (1). The other $t-1$ rows show
$$
 t-1\le w'(B_C)-|B_C\cap C|\le t-1.
$$
Thus the mate contains $b$, omits $l$, and every other row meets it exactly once. It has at least three matches with $C$. Indeed two matches would make it an original minimum cover containing $b$ without $l$, contrary to freeness.

Call the matches outside the shifted pair extra matches. For a $b$-row there are at least two, with
$$
 \sum_{v\ \mathrm{extra}}(w_v-1)\le m-1.
$$
For an $l$-row there are at least three, and the right side becomes $m-2$. Both inequalities follow by charging $b$ in (1). An extra match of any row is used by no **other** $b$-row since that other row already meets the mate at $b$.

If $m=1$, the $t$ rows supply at least $2t$ distinct unit literals outside the shifted pair. Since $t\ge3$, they occupy distinct pairs. Thus $d=2t+1$ and all pairs have weights $1,t-1$. Each shifted mate consists of $b$ and its unit matches, since the budget in (1) is exhausted. Every original row avoiding $b$ must hit all $t$ disjoint groups of matches and also uses $l$, hence uses at least $t+1$ units. Every positively supported original row uses at least two units. Its mate has at least three matches, and two weight-$(t-1)$ matches would already contribute $2(t-2)>t-2$ to (1). The original fractional optimum has mass one avoiding $b$. Counting its unit loads gives
$$
 d\ge (t+1)+2(t-1)=3t-1>2t+1,
$$
a contradiction.

### 6.3. The case $m\ge2$

Call a literal small if its original weight is less than $m$. Its pair is present in at least one of the $B_j$ by choice of $m$. Each shifted row meets every $B_j$ once, since none of their costs changed. A row can therefore use at most one small literal from pairs of $B_j$ that appear there on their small side. It can additionally use the opposite of a literal of $B_j$ of weight greater than $t-m$. There is at most one such large literal in a cover of cost $t$.

Each $l$-row has at least three small extra matches by the budget $m-2$. Hence $r=2$ and at least one of the two covers contains a large literal. If a cover contains such a literal of weight $t-a$ with $a<m$, the other literals in it have total weight $a$. Any row using a small literal from the pairs of that cover must use the opposite of its large literal, since otherwise it already hits the cover on the large literal and can take none of the others.

If both covers have large literals, each $l$-row must draw small matches from both, since a single cover accounts for at most two. Thus all $h=m-1$ such rows use both opposites, exhausting their capacities as $a\le h$. No $b$-row can use a small literal. This violates its budget, since two matches of weights at least $m$ cost at least $2(m-1)>m-1$ after subtracting one at each.

Exactly one cover therefore has a large literal. Its opposite $z$ is used by every $l$-row, and is itself a match in each of their mates, since without it at most two small matches are possible. These rows exhaust $z$. Each has at least two further small matches private to that row. Other $l$-rows already meet its mate at $z$, and the $b$-rows at $b$. Thus these further matches have weight one.

Every $b$-row now has at most one small match, from the second cover. Its budget forces exactly one unit match and one weight-$m$ match. Its mate consists of these two and $b$, with no room for further literals. Each $l$-row must hit this mate via the weight-$m$ match because the unit is used up. The weight-$m$ matches occupy distinct pairs across $b$-rows. Repeating the same literal violates exact intersection for another $b$-row, and opposite literals cannot both occur in an $l$-row.

All small matches just counted occupy distinct pairs except for the common $z$ counted once, since a pair contains at most one small literal and the private matches are distinct. A weight-$m$ match lies in a pair with no small literal. Counting the shifted pair, $z$, the private matches of $l$-rows and the two matches per $b$-row yields
$$
 d\ge1+1+2h+2g=2t+2.
$$
This contradiction completes the theorem.

For example, in dimension ten the PP test stops at four, and for an ideal cuboid one need only add the level-two test if it has not already been checked. For an arbitrary cuboid the nonideal part of AS Theorem 12 gives the combined ceiling $\lceil(d+1)/2\rceil$, equal to six in dimension ten. Take a coordinatewise minimal smaller failure if necessary to obtain balance. Here is the balancing argument without idealness. Every literal belongs to some minimum cover, adding zeros freely. If a pair has total cost greater than $t$, choose minimum covers through its two literals. Each omits the other literal. Their union minus the pair is still a cover since each member avoids one of the two literals. Its cost is less than $t$, impossible.

### 6.4. Equality in the replication estimate

For any ideal first failure at $t\ge3$ with $q=2$, equality $W=t(n+1-2t)$ in (5) is impossible. Otherwise $p=n+1-2t$ and the chosen minimum covers partition the ground set, since each coordinate is positive. The binary multiplicity bound of §3 makes every block a singleton or a pair. There are exactly $n-p=2t-1$ pairs.

Keep all these blocks at cost $t$. Among positive failing weights with cover value $t$ subject to these constraints maximize the sum of squares. Every such weight is entrywise minimal. Every minimum cover is a block, because its difference from a fixed block annihilates a support of rank at least $2t$ by §2. The $p-1=n-2t$ block differences already span this annihilator, so the cover is constant on each block and costs exactly $t$.

Shift one unit on a pair with globally smallest lighter weight as in §6.1. The cover value stays $t$. If the light weight becomes zero, a failure would still have all blocks tight, now with one fewer positive element. Deleting that zero leaves $p$ disjoint nonempty tight blocks, contradicting (2) and (5). Otherwise maximality forces packing. Every shifted packing row hits each block exactly once by tightness, even if other members can hit a block twice. A mate cannot use a singleton, since that singleton alone is a cover and the mate contains the shifted heavy literal. Thus the argument of §6.2 gives at least $2t$ other unit pairs if $m=1$. If $m\ge2$, the two extra matches of a heavy row each weigh at least $m$, exceeding its budget. Both are impossible.

## 7. The underlying integer decomposition argument

A lattice polytope $K$ of affine dimension $d$ has the integer decomposition property if every lattice point of $jK$ is a sum of $j$ lattice points of $K$ for every positive integer $j$.

**Theorem.** Testing $1\le j\le\lfloor(d+1)/2\rfloor$ suffices.

If decomposition fails, let $t$ be the least failing degree and $x\in tK$ a failing lattice point. Put $H=(x,t)$ and take the least $q\ge2$ such that $qH$ is a sum of generators $(v,1)$ with $v$ a lattice point of $K$. Rational convex combinations ensure existence. Express $H$ as a positive real combination of an independent subfamily of these generators, of size $s\le d+1$. Every coefficient is less than one, since otherwise one could subtract the corresponding generator and decompose the remainder by minimality. The sum of those $s$ distinct generators minus $H$ is an integral cone point of degree $s-t>0$. If decomposable, it could replace one copy of each selected generator in the expression for $qH$, decomposing $(q-1)H$. Hence $s-t\ge t$.

For sharpness in odd dimension $d=2k-1\ge3$, take the simplex with vertices
$$
 0,\ e_1,\ldots,e_{d-1},\ (1,\ldots,1,2).
$$
Its homogenized vertex matrix has absolute determinant two. In the half-open fundamental parallelepiped the two lattice points are zero and the half-sum of all $2k$ generators, which is integral of degree $k$. Indeed the determinant gives the number of cosets, and each coset has one representative by taking fractional parts in the generator basis. Thus all smaller degrees decompose using vertices, so there are no other degree-one lattice points. The half-sum cannot decompose by uniqueness of its coefficients. Taking a lattice pyramid of height one preserves the first failing degree, since the new coordinate gives the integer coefficient of the apex.

## 8. What remains

The complement may equal the original failure. For the four vertex stars of $K_4$ on its six edges, the classical ideal nonpacking $Q_6$ (see [Cornuéjols, Guenin and Margot](https://www.andrew.cmu.edu/user/gc0v/webpub/packing.pdf#page=3)), unit capacities have $t=2$ and $\nu=1$. Each edge is in two stars, so using all four at coefficient $1/2$ gives $q=2$ and $z=w$. Every nonempty proper collection of stars has odd loads on a cut of size three or four, as required by (3). This example fails PP.

For PP, the proofs exclude some configurations of two failures on the same face. They still allow $t\ge3$, independent support of size at least $2t$, and a complementary failure of value at least $t$. Neither their impossibility nor an example satisfying PP is established here.
