# Comparing both directions of a move along a stabilizer chain

We give a polynomial-time index test for any proposed subgroup of the automorphism group of a graph. At a vertex $x$ it keeps track of both $g x$ and $g^{-1}x$. This exposes two pointed groups that are already known at the next level of the chain. We compare their actions, with explicit allowances for an error in the group at that level.

The sufficient conditions below for unambiguity and polynomial ambiguity require neither a prime of small local loss nor a successful refinement history. We do not prove that all graphs meet them.

Use finite graphs with optional named vertex colors, or explicit relation tables of fixed arity. Write $G=\operatorname{Aut}(X)$ and let $H\le G$ be supplied by generators. Use the polynomial-time permutation operations of [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). All choices of paths and search budgets below are fixed deterministic algorithms and may use the proposed group. Use canonical subgroup tables whenever the choice could otherwise depend on a generating list.

## 1. A direct criterion for one word

Take an ordering of the vertices and write $w$ for a prefix and $x$ for the next vertex. Subscripts mean pointwise stabilizers. For each
$$
                         y,z\notin H_w x
$$
outside the prefix, compare the pointed objects with groups
$$
         (X,w,x,z\,;\ H_{w,x,z}), \qquad
         (X,w,y,x\,;\ H_{w,x,y}).                              \tag{1}
$$
Allow $y=z$. The pointing is ordered. Use any polynomial-time invariant of simultaneous relabeling of a pointed object and its permutation group. For example, use the following data for the given group $P$.

* Record its order, its orbit sizes on tuples of bounded arity, and the orders of its actions on the resulting orbits. Keep these as multisets with the induced relation type and equality pattern relative to the pointing.
* On any set defined equivariantly from the pointing, such as the neighbors of its first new point, record the order of the induced group and its orbit sizes.
* One can color tuples by these data for their stabilizers, appending the tuple to the pointing. Use these colors as extra relations in ordinary stable refinement on a polynomial-size incidence graph. Fixed nesting depth suffices for polynomial time.

**Theorem 1.** If at every prefix all pairs in (1) have unequal invariants then $H=G$. The property that this test passes on the true table is in UP, and the full group is recovered on the unique successful word.

**Proof.** Work backwards, starting with the trivial pointwise stabilizer of all vertices. Suppose $H_{w,x}=G_{w,x}$. If $g\in G_w\setminus H_w$ then $y=g x$ and $z=g^{-1}x$ both lie outside $H_w x$. Indeed an element of $H_w$ with the same image of $x$ as $g$ would agree with it modulo $G_{w,x}\le H_w$. Apply this also to the inverse. Now $g$ conjugates $G_{w,x,z}$ onto $G_{w,x,y}$. These are precisely the two displayed subgroups by the induction hypothesis. Hence (1) would have equal invariants. This proves $G_w=H_w$.

Guess a single canonical table for $H$. For a fixed vertex order use, at each prefix, the least permutation in the group realizing each possible next image while fixing the prefix, with a blank for impossibility. These entries generate by successive cancellation. Verify that each preserves the input and recompute the table of their generated group by stabilizer chains and greedy minimization in cosets. This gives one word per subgroup. The preceding argument leaves only the full group. The ordering used to select the tests may itself depend on this table. $\square$

Positive comparison with a passing source has one accepting word by requiring the least isomorphism in the set of maps obtained by precomposition with the certified group. For a two-sided version, form a disjoint union of the inputs and add two new vertices of a fresh common color, each adjacent precisely to the vertices of its corresponding input. The inputs are isomorphic exactly when the new vertices are in one orbit. On pairs for which this augmented graph passes the test on its true group, either decision is unambiguous. This last promise is on the union.

## 2. When the next group is only approximate

For a given prefix put
$$
      U=G_w,\quad B=H_w,\quad K=B_x,\quad
      \delta=[U_x:K].
$$
Suppose we have already proved $\delta\le D$ for an integer $D$. These quantities can be bounded by $n!$ throughout for $n$ vertices. We describe necessary tests for some $g\in U$ to realize $g x=y,\ g z=x$, where $y,z\ne x$. Here we will also use points in $B x$.

In (1) put $P=K_z$ and $Q=K_y$. Each has index at most $D$ in the corresponding true pointed group, by intersecting $K\le U_x$ with a stabilizer. If a partial bijection extending the pointing pairs a further tuple $a$ with $b$, the same holds for $P_a,Q_b$ inside the two true groups with the additional pointing. A genuine completion conjugates those true groups. This gives several tests.

1. For corresponding subgroups whose orders are measured, for instance $P_a$ and $Q_b$, their orders must have least common multiple at most $D$ times the smaller. The same holds for images on corresponding invariant sets defined from the graph and pointing alone. Indeed each measured order divides the same true order with cofactor at most $D$. Projection cannot increase the index.
2. For a group $J$ define $R_D(J)$ to be generated by its prime-power order elements for primes greater than $D$. If $J\le L$ has index at most $D$ then $R_D(J)=R_D(L)$, since each such element of $L$ acts trivially on $L/J$. Hence the invariants of Section 1 applied to $R_D(P_a)$ and $R_D(Q_b)$ must agree. Compute these residuals by normally closing one Sylow subgroup for each relevant prime at most $n$, using [Kantor's algorithm](https://doi.org/10.1016/0022-0000(85)90052-2). Normal closure follows by repeatedly adjoining conjugates by generators until stable. For $D=1$ the full groups are retained. This uses the residual observation of [Count, Section 2](../GraphSylowTransport/Count.md).
3. On corresponding tuple sets defined from the pointing and input, a tuple in an orbit of size $s$ for $P_a$ must go to one in an orbit of size $t$ for $Q_b$ with $1/D\le s/t\le D$. Indeed both orbit sizes are between the true orbit size divided by $D$ and the true size, by orbit-stabilizer. Within each invariant type, sort the two lists of sizes, with each orbit repeated once per member. The coordinatewise inequalities on the sorted lists are necessary by monotonicity of order statistics.

Use these tests in a bounded deterministic search for each pair. Process remaining source vertices in fixed order. At each partial map whose target tuple so far is $b$, try just one representative from each $Q_b$-orbit of unused images of the next vertex. If a completion exists it can be adjusted to that representative by a true target automorphism fixing the images already chosen. Reject partial maps failing a necessary test or failing to preserve any already bound relation. At full depth check the actual comparison. Exhaustion with no success excludes the pair. A timeout leaves the pair possible.

This is orbit pruning in the spirit of [McKay and Piperno](https://arxiv.org/abs/1301.1493), with the extra comparisons of groups at every node supplied by the child index. A useful bound on the number of surviving nodes at any depth is the number of target tuples passing the tests at that depth divided by the minimum $Q$-orbit size of such tuples, with bound zero for an empty set. Indeed the tests above are invariant under $Q$ and two search nodes at that depth cannot belong to the same $Q$-orbit, by the first step at which they differ. The number of children tried per survivor is at most $n$. In particular polynomial bounds on these ratios suffice for exhaustion with polynomial budgets, even if individual orbits are very large. These ratios need not be computed.

At $D=1$ the search may replace the invariant mismatches in Theorem 1 by any exhaustive exclusions so obtained. At any $D$ the short tests at the root alone also work as necessary tests.

## 3. A bound from paired suborbits

Let $\Delta_i$ be the orbits of $K$ outside $w$, with sizes $a_i$. For each pair take a fixed $y\in\Delta_i,\ z\in\Delta_j$ and allow an edge $ij$ unless the tests of Section 2 exclude the move. Test in either direction and remove the edge on either exclusion. Loops are allowed. The pair $x,x$ can be kept and pairs with just one occurrence of $x$ are impossible. Optionally remove edges for which the proposed image or inverse image is excluded by any genuine invariant of the graph pointed at $w$. The orbits inside $B x$ are mandatory.

For a set $I$ of retained rows, consider the following condition on a row $i$:
$$
        \delta\ \in\
        \left\langle \frac{a_j}{\gcd(a_i,a_j)}
                     : j\in I,\ ij\ \text{allowed}\right\rangle_
                     {\mathbb Z_{\ge0}} .                      \tag{2}
$$
The right side consists of all nonnegative integer combinations. In particular at $D=1$ a partner of equal size is necessary by inversion of the actual pairing, as proved below.

**Lemma 2.** For the true value $\delta$, each row in $U x$ satisfies (2) whenever $I$ contains all rows in $U x$.

**Proof.** All pairs in a rectangle $\Delta_i\times\Delta_j$ are equivalent for existence by multiplying on the left and right by elements of $K$ independently. Inversion interchanges the two coordinates. Count elements of $U$ in each rectangle by the pair $(g x,g^{-1}x)$, obtaining a symmetric matrix $m_{ij}$. Every nonzero entry lies on an allowed edge. It is a multiple of $a_i|K|$ because the first coordinate runs equally over its orbit and multiplying on the right by $K$ preserves that coordinate and the rectangle. By inversion it is also a multiple of $a_j|K|$. Thus
$$
          m_{ij}\in |K|\operatorname{lcm}(a_i,a_j)\,\mathbb Z_{\ge0}.
$$
Each occupied row has sum $a_i|U_x|=a_i|K|\delta$. Dividing gives (2). If $\delta=1$, any positive entry must equal both row sums by symmetry and divisibility. $\square$

Here is a polynomial procedure even for $D$ much larger than the vertex count. Write $h=|B x|$. If $D>n^2$, first use only the test for a remaining neighbor in each row, deleting a failing row together with its whole $B$-orbit until stable. Write $v$ for the total number of retained points. The true orbit is a union of $B$-orbits, so it survives by Lemma 2 and
$$
                     [U:B]=\delta\, |U x|/h
                           \le \lfloor D v/h\rfloor.           \tag{3}
$$

For $D\le n^2$ try each integer $e=1,\ldots,D$ deterministically as a candidate for $\delta$. One may recompute the allowed graph using $e$ for the bound. Start with all rows and repeatedly remove together with their whole $B$-orbits the rows failing (2) at $e$, or at $e=1$ lacking a remaining equal-size partner. At $e=1$ also disallow edges between the mandatory rows and outside rows, by the proof of Theorem 1. Discard a trial losing a mandatory row. Test (2) by marking zero and repeatedly marking sums with generators up to $e$. Let $v_e$ be the remaining point count. Use
$$
                      [U:B]\le
                      \max_{e\ {\rm retained}}\lfloor e v_e/h\rfloor .     \tag{4}
$$
Indeed the true trial is retained and no deletion removes any part of its true orbit, by induction using the lemma. There is no requirement that a wrong trial give a correct estimate. Any other fixed polynomial threshold can replace $n^2$.

Start with bound one for the full prefix and propagate backwards using (3) or (4), taking minima with any other valid upper bounds along the way. This gives a certified upper bound on $[G:H]$ in polynomial time. The pair searches are all capped by fixed polynomials and failure to finish a search gives no exclusion.

## 4. Paying only for exceptional steps

Here is a second use of the chain. It does not require that the group be exact. Fix the order of vertices independently of the guess. Choose a common ceiling $D\ge1$ for the final index with polynomial bit length. Require a certified upper bound $[G:H]\le D$ by Section 3 or any other valid deterministic test. Then at each step
$$
        [U:B]\le D,\qquad [U_x:K]\le D,\qquad
        [U:K]\le nD,\qquad [B:K]=|B x|\le n.                  \tag{5}
$$
The first two follow by injecting cosets into $G/H$. The third follows by orbit-stabilizer in $U$.

Fix a deterministic polynomial-time rule giving a subgroup $A=A(X,w,K)$ of $U$ containing $K$. The choice $A=K$ suffices. For a stronger rule, run the capped searches in Section 2 over all $y,z$ using just $K$, the graph, the prefix and $D$, adjoining actual maps found to $K$. Fix an order for all such calls. This uses no information about the candidate $B$ beyond its child $K$.

For each step construct $P_B\le U$ lying in **every** subgroup of $U$ of index at most $D$. It may depend on $B$. One choice is the subgroup generated by powers
$$
       a^{\operatorname{lcm}(1,\ldots,\min(n,D))}
$$
for a polynomial list of elements of $U$, for instance generators of $B$ and actual automorphisms fixing $w$ obtained by any searches guided by $B$. Each displayed power acts trivially on every coset space of degree at most $D$ if $D\le n$, and it is the identity for $D>n$. One can take the normal closure inside the generated group of the listed elements because the kernels of all these coset actions are normal in $U$. This is the common-kernel argument of [Count, Sections 1 and 5](../GraphSylowTransport/Count.md).

Call the step ordinary if
$$
                         B=\langle A,P_B\rangle .              \tag{6}
$$
For a fixed child $K$, at most one ordinary parent is possible among passing tables. Indeed both parents contain $A$, and by (5) each contains the other's selected powers. The same argument works with the output of any fixed deterministic subgroup enlargement applied to $\langle K,P_B\rangle$ if that enlargement is monotone under inclusion and preserves containment in every candidate under consideration. No such property is needed for (6).

At each other step require that $B$ be generated over $K$ by at most $r$ elements. Use a deterministic sufficient check. For example the representatives of $B/K$ can be taken by orbit traversal on $B x$. Scan them in fixed order adjoining each only if outside the subgroup generated so far, and count the adjunctions. This always takes at most $\lfloor\log_2 n\rfloor$ adjunctions by doubling. For constant $r$ all tuples of at most $r$ representatives may instead be tried. Do not guess which tuple works.

**Theorem 3.** Require at most $k$ steps other than (6), with the indicated generation test. For $n\ge1$ the number of positive comparison words is at most
$$
            D\sum_{i=0}^{\min(k,n)}\binom ni(nD)^{ri}.          \tag{7}
$$
In particular, with $D$ polynomial, constant $k,r$ give FewP and constant $k$ alone gives quasipolynomial ambiguity. These statements are for the total language of isomorphic pairs admitting the source certificate. They apply to GI on any family on which the certificate always exists.

**Proof.** Fix the exceptional positions in the counting argument only. Start at the trivial terminal subgroup. Each ordinary parent is unique given the child. For an exceptional parent, each extra generator can be replaced by its representative in a fixed transversal of $U/K$, since $K$ itself is present. This transversal is for counting only. By (5) there are at most $(nD)^r$ choices, padding by the identity coset if necessary. Multiplication and summation give the bound on tables before the factor $D$. Each table has one encoding and is checked deterministically. On an isomorphic pair exactly $[G:H]$ isomorphisms $f$ are least in their respective sets $fH$. This gives (7). $\square$

For instance, in the exact test of Section 1 there is no need to compare maps inside the proposed orbit. In the counting theorem one can recover a large orbit for free using known maps at a child, leave several entire intervening levels to the table, and resume the deterministic construction higher in the chain. Neither the number of generators used on ordinary levels nor the number of prime factors shared by $|H|$ and its index appears in (7).

