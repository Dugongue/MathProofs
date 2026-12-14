# A weighted incidence bound for the replication conjecture

## 1. Question and results

A clutter is a family of incomparable subsets of a finite ground set. Denote the minimum cost of a cover (a set meeting every member) by $\tau(w)$ and the largest cardinality of a multiset of members using each element at most $w_i$ times by $\nu(w)$. We use nonnegative integer capacities with the option to omit some upper bounds by setting the corresponding costs to infinity. Such elements cannot enter the cover. All assertions concern finite optima. With no members the answer is zero, and the presence of an empty member gives no finite case.

The packing property asks for equality when $w_i\in\{0,1,\infty\}$, and max-flow min-cut (MFMC) asks for equality at all finite integer weights. Equality certifies both LP optima by weak duality. The [Conforti–Cornuéjols conjecture, ProofAtlas 282](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks whether packing implies MFMC. By [Lehman's theorem, see Cornuéjols, Theorem 1.8](https://www.sfu.ca/~mdevos/notes/pack-cover/Cornuejols.pdf#page=12), a clutter with the packing property is ideal, meaning the covering LP always admits an integral optimum in the finite cases.

Our starting point is [Abdi and Schwarcz, Testing the max-flow min-cut property and the replication conjecture, v2](https://arxiv.org/pdf/2606.16543v2), abbreviated AS. Their Theorem 14 uses minimum covers and a bound on each fractional packing coefficient. We use both, then charge each intersection to its **reciprocal capacity minus the reciprocal optimum**. This gives a joint constraint on the weighted optimum and total replication size.

**Theorem.** In any ideal clutter take an entrywise minimal integer weight with $\tau(w)>\nu(w)$. Let $n$ count its positive coordinates, $t=\tau(w)$ and $W=\sum_i w_i$. Then $t\ge2$ and
$$
 W\le t\left(n-t-\frac{\sqrt{4t+1}-1}{2}\right). \tag{1}
$$
The inequality is strict for $t>2$. A stronger test with an additional integer parameter is proved below.

Consequently a counterexample on at most $n$ elements to the replication conjecture implies an ideal minimally nonpacking clutter of covering number at least three on at most
$$
 n^2/4 - n^{3/2}/(2\sqrt2)+O(n)
$$
elements, improving the size upper bound $(n-1)^2/4$ in the transfer of AS Theorem 2 for large $n$. For cuboids of dimension $d$ the leading square-root saving in the finite test of AS Theorem 3 improves from $\sqrt{d/2}$ to $\sqrt d$. Neither conclusion eliminates all possible obstructions.

## 2. Fractional packing at a minimal failure

Delete the zero-weight elements, discarding all members that meet them. Cover costs are unchanged because deleted elements could be taken for free. The same argument for fractional covers gives idealness on the remaining elements. The weights are now positive. For any element $i$, decreasing $w_i$ by one must decrease the minimum cover cost, since the packing value cannot increase. Thus every element belongs to a minimum cover, $w_i\le t$, and $\nu(w)=t-1$. With a nonempty family and positive capacities this gives $t\ge2$.

By idealness and LP duality there is a fractional packing of value $t$. Complementary slackness against **each** minimum cover implies that every capacity is saturated and every member used meets each minimum cover exactly once. Use an optimum with linearly independent incidence rows on its support, of size $s$. Indeed a linear dependence would preserve all loads and hence the objective by pairing with one minimum cover. Moving to the first zero coefficient would shrink the support. Write $y_C>0$ for the supported coefficients.

For each supported member $C$ there is a cover $B_C$ with
$$
 w(B_C)\le t-2+k_C,\qquad k_C=|B_C\cap C|.
$$
Otherwise subtract the incidence vector of $C$ from $w$. The remaining cover cost is at least $t-1$, so by minimality there is an integer packing of at least $t-1$ members. Adding $C$ contradicts failure. Since every supported member meets $B_C$, saturation gives
$$
 t+y_C(k_C-1)\le w(B_C)\le t-2+k_C.
$$
Thus $k_C\ge3$, $y_C<1$, and $k_C\ge1+1/(1-y_C)$. In particular $D=s-t$ is a positive integer. These are the mate estimates of AS Theorem 14.

Let $p$ be the least number of minimum covers needed to cover the ground set. A family achieving this has linearly independent incidence rows by the existence of a private element in each cover. Its $p-1$ row differences from a fixed row are independent and annihilate the supported incidence rows. Hence $s\le n+1-p$. Each supported member has size at most $p$ by its exact intersections. Summing the packing loads gives $W\le tp$. We have proved
$$
 U:=n-W/t\ \ge\ s-1=t+D-1. \tag{2}
$$

## 3. The reciprocal estimate

For each supported $C$, put $I_C=C\cap B_C$. The charges $1/w_i-1/t$ are nonnegative. Cauchy–Schwarz and the mate inequality imply
$$
 \sum_{i\in C}\left(\frac1{w_i}-\frac1t\right)
 \ \ge\ \frac{k_C^2}{w(I_C)}-\frac{k_C}t
 \ \ge\ F(k_C),\qquad
 F(x)=\frac{x^2}{t-2+x}-\frac{x}t.
$$
On $x\ge2$ this function is convex and strictly increasing. Its derivative is $1-1/t-(t-2)^2/(t-2+x)^2$, positive already at $x=2$.

Use probabilities $y_C/t$ on members. The mean of $y_C$ under these probabilities is $\sum_C y_C^2/t\ge t/s$. Jensen's inequality for $1/(1-y)$ gives
$$
 \mathbb E k_C\ge1+\frac1{1-t/s}=2+t/D.
$$
Multiplying the charges by $y_C$ and summing counts exactly $U$ by saturation. Another application of Jensen's inequality now gives
$$
 U\ge t F(2+t/D)=\frac{(t+2D)(t+D-1)}{D(D+1)}. \tag{3}
$$

For fixed $t$ the right side of (3) strictly decreases in $D$ by the formula with $F$. The bound (2) increases. The two are equal at $D_0=(1+\sqrt{4t+1})/2$ since $D_0^2=t+D_0$. Thus $U\ge t+D_0-1$, giving (1). For a finite test one can strengthen this by taking the smaller of (3) at $\lfloor D_0\rfloor$ and (2) at $\lceil D_0\rceil$, since $D$ is integral.

Equality in (1) requires $D=D_0$ and equality in the second-moment estimate, so all coefficients are $(D-1)/D$ and $t=D(D-1)$. Each capacity is the sum of these coefficients over its incident supported members and is an integer. Thus every capacity is divisible by $D-1$. If $D>2$, dividing all weights by this factor gives an integer vector strictly smaller than $w$, with cover cost $t/(D-1)$. Replicate its integral optimal packing $D-1$ times, contradicting failure. This proves strictness for $t>2$. At $t=2$ the numerical bound is attained by the clutter of the four vertex stars of the complete graph on four vertices with unit capacities on its six edges, the classical ideal nonpacking $Q_6$ (see [Cornuéjols, Guenin and Margot on packing](https://www.andrew.cmu.edu/user/gc0v/webpub/packing.pdf#page=3)). Each two stars intersect, each cover needs at least two edges, and deleting any edge leaves two stars both hit by a single edge.

## 4. The cost of reducing to an unweighted conjecture

Suppose now the clutter has the packing property. Then $t\ge3$. Indeed if $t=2$, every weight is one or two and any weight-two element belongs to every member by its minimum cover. Set all twos to infinity. There must be some member avoiding all the remaining weight-one elements, or else the cover value is still at least two and a packing of two members exists by the packing property, also respecting the original twos. In the former case the member consists of universal elements only, so by incomparability there is a single member and equality holds anyway.

For integer $t\ge2$ let $L(t)$ be the stronger lower bound on $U$ from the two integer choices in §3. Define
$$
 R(n)=\max\big(\{0\}\cup\{\lfloor t(n-L(t))\rfloor:3\le t<n,\ t\text{ integral}\}\big).
$$
For example $R(11)=20$, $R(20)=72$, $R(100)=2184$. These are upper bounds from a necessary condition. No existence is asserted. By (1), $W\le R(n)$, and
$$
 R(n)\le \frac{n^2}4-\left(\frac n2\right)^{3/2}+O(n).
$$
Indeed $\frac12(\sqrt{4t+1}-1)\ge\sqrt t-1/2$. Write $t=n/2+h$. By convexity, $t^{3/2}\ge(n/2)^{3/2}+\frac32\sqrt{n/2}\,h$, and the maximum of $-h^2-\frac32\sqrt{n/2}\,h$ is $O(n)$.

For clarity, here is the transfer argument of AS Theorem 2 applied to this smaller size bound. Replace each element $i$ by $w_i$ copies, replacing each member by every choice of one copy for each of its elements. A disjoint packing in the resulting clutter is equivalent to a packing within the capacities. An integral cover must take all copies of some element in each member. The minimum integral cover size therefore equals $t$. The replicated clutter remains ideal. For arbitrary nonnegative costs, taking the minimum fractional cover coordinate in each group gives a fractional cover of the original clutter for the summed group costs. Conversely a cover lifts at the same cost by assigning each copy its original coordinate.

Take a minor minimal among nonpacking minors of this replicated ideal clutter. Here nonpacking means failure of equality with unit weights. Idealness passes to minors by the usual deletion and contraction rules. Concretely deletion gives the deleted element cost zero, and contraction forces its cover coordinate to zero, a face of the covering polyhedron. The minor has at most $R(n)$ elements. It has a pair of interchangeable copies of a single element, no member using both. To see this, deletion discards copies, and contracting any copy projects that element out of the surviving members. Other copies of it become irrelevant by inclusion minimality. Thus ignoring isolated elements the result is a replication of a minor of the original clutter. Without a repeated group it would pack by hypothesis. There are no isolated elements by minor minimality.

Its unweighted cover number is at least three. It cannot be one because some member exists. At cover number two each element lies in a minimum cover, since deleting an element outside all minimum covers preserves the cover value and cannot increase the packing. Any minimum cover containing one of the two interchangeable copies must contain both. Contract one of these copies. There was no singleton member consisting of that copy, since the other singleton would give two disjoint members. The contraction has cover number at least two and packs by minimality. Lift two disjoint members back, assigning distinct copies to those that require one, a contradiction. Thus the conjecture that every ideal minimally nonpacking clutter has cover number two would suffice through size $R(n)$ to establish replication for clutters through size $n$.

## 5. A smaller finite test for cuboids

A cuboid has $d$ pairs of elements, with each member choosing exactly one element of each pair. For an ideal cuboid failing MFMC, take a minimal failure as above, now retaining zero coordinates for this argument. Every element belongs to some minimum cover, since zeros may be added freely. The two weights in each pair sum to $t$. Indeed the pair is a cover. If the sum exceeds $t$, two minimum covers containing the respective elements each omit the other. Their union minus the pair is still a cover, since every member avoids one of the two elements. Its cost is less than $t$, a contradiction.

Thus $W=dt$, so $U=n-d\le d$ on the positive coordinates. From (1),
$$
 t\le d+1-\sqrt{d+1}.
$$
For example this follows by putting $u=d-t\ge0$, which satisfies $u(u+1)\ge t$. Equality is impossible when $t>2$. The stronger integer test is $L(t)\le d$. For a general cuboid one can include the nonideal case of AS Theorem 12 with $t\le\lceil(d+1)/2\rceil$, since the incidence rank is at most $d+1$ by the pair equations. Pass to a minimal smaller failure if needed, which only decreases the cover value. The same pair-sum argument applies. Therefore for **arbitrary cuboids** it suffices to check pair-balanced weights at integral values
$$
 2\le t\le\max\{\lceil(d+1)/2\rceil,\lfloor d+1-\sqrt{d+1}\rfloor\}.
$$
Here the exclusion of $t=1$ uses that an integer cover cost one implies some member avoids all zero coordinates, so one member can be packed. This criterion reduces the ceiling from nine to seven at dimension ten compared with AS Theorem 3, without running a new classification of all such cuboids.

The [finite checks](Check.py) test the estimates at rational coefficients, enumerate small weights on $Q_6$, and compute example integer bounds. The general implication in problem 282 would require excluding the remaining weighted obstructions or exhibiting one in a clutter with the packing property.
