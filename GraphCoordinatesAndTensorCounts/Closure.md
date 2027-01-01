# Permutation group closure and graph comparison in Cartesian coordinates

Informal proofs using the earlier primitive-group algorithms identified below. The number of coordinates is unbounded. Their actions may be coupled, their sizes may differ, and the output group may have unbounded alternating composition factors. No result for all solvable inputs or unrestricted graph isomorphism is claimed.

## 1. Criterion and results

Let $H$ be a transitive permutation group on $\Omega$, $|\Omega|=n$. Consider coordinates
$$
        \Omega=\Delta_1\times\cdots\times\Delta_r,\qquad m_i=|\Delta_i|\ge2
$$
preserved individually by $H$. This means that agreement in each coordinate is an invariant equivalence relation, or equivalently that $H$ acts by a subgroup of the product of the symmetric groups. Require some order of the coordinates in which
$$
                  (H_{<i})^{\Delta_i}\text{ is primitive for all }i. \tag{1}
$$
Here $H_{<i}$ is the subgroup acting trivially on all earlier coordinate sets, fixing **every value** there. Primitivity includes transitivity. The projection of $H$ itself to each coordinate is then primitive. Use the empty product for one point.

**Theorem 1.** Given generators, the existence of such coordinates with some order is decidable in deterministic polynomial time. On success one can construct them and compute the $k$-closure of $H$ for every fixed $k\ge2$ in deterministic polynomial time. This is the largest group having the same orbits on ordered $k$-tuples.

**Theorem 2.** Consider graphs or explicit tables of fixed arity and named colors with a supplied family of partitions exhibiting a Cartesian product. Let $G$ be the automorphism group preserving each partition separately. Use the domain where $G$ satisfies (1) for some ordering of the partitions. For comparison allow arbitrary permutations of the family. Domain membership, isomorphic pairs in the domain, and nonisomorphic pairs in the domain are three ordinary languages in $\mathsf{UP}$. On this promise one can recover the full family-preserving group, its order and the entire comparison coset including emptiness by a unique polynomial-time transcript. This also applies when the unordered family is computed by an isomorphism-invariant polynomial-time rule. With supplied generators of any subgroup of $G$ satisfying (1), group recovery is deterministic polynomial time, and with such generators on both sides so is comparison.

For context [Ponomarenko and Vasil'ev, page 3](https://arxiv.org/pdf/2612.38479#page=3) discuss the open 2-closure problem even for solvable inputs. Compare the [supersolvable case](https://arxiv.org/abs/1912.10217), [higher arities for solvable groups](https://arxiv.org/abs/2304.02817) and [an output-side criterion](../GraphOrbitLifting/Closure.md). Our criterion concerns the input action. The coordinates are transverse, a different hypothesis from [a primitive action on blocks and inside blocks](../GraphPrimitiveLifting/Hidden.md).

## 2. Inputs

Use standard polynomial-time permutation group operations including induced actions, kernels, lifting, socles, stabilizer chains and membership. See [Ponomarenko and Vasil'ev, Section 2.2](https://arxiv.org/pdf/2612.38479#page=3). The following are the additional algorithmic inputs.

1. [Maximal systems, Theorem 1](../GraphPrimitiveLifting/Maximal.md) lists all invariant partitions with primitive action on their parts in polynomial time for transitive groups. We need this only to find unknown coordinates.
2. [Primitive lifting, Theorem 1](../GraphPrimitiveLifting/Roots.md) completes a supplied primitive subgroup on a distinguished set of $m$ roots to the full induced group given restricted comparison on those roots. The trials are cosets of groups whose composition factors, including cyclic factors, embed in $S_{a(m)}$, with $a(m)=\max(5,\lceil\log_2 m\rceil+2)$. Returning all structure maps at each restricted test permits recovery of the full structure group. We use self-comparison.
3. [Primitive conjugators, Lemma 2](../GraphPrimitiveLifting/Rigid.md) gives a polynomial list of conjugating bijections of primitive permutation groups of degree $m$ modulo the target group in polynomial time. Reversing and inverting gives representatives modulo the source. For the order bound see [Guralnick, Maróti and Pyber, Theorem 1.1](https://www.renyi.hu/~maroti/pyber19.pdf).
4. We use [Ye's theorem on strings](https://github.com/xuda-ye-math/Graph-Canonical-Labeling/blob/13b412df6b15bd50392f821cad99ae72e9f80a0a/Paper/chapters/01-introduction.tex) for actions with all composition factors embedding in $S_{a(n)}$. Transport in a given coset follows by pulling back the target, comparing the two canonical strings, and composing the two maps and the common stabilizer. The extra $2^{O(\log^2(a(n)+2))}$ cost is polynomial in $n$. Use explicit actions on ordered tuples, retaining kernels.

Thus the bounds use the cited classification-dependent arguments and preprint inputs. We prove the reductions to those algorithms.

## 3. Completing an ordered action

Suppose the partitions and order are given and some $H\le G$ satisfies (1). Put $K_i=(G_{<i})^{\Delta_i}$. Each $K_i$ is primitive by (1) and normal in $G^{\Delta_i}$. Compute $G_{<i}$ for $i=r,r-1,\ldots,1$, starting with $G_{<r+1}=1$.

At step $i$ mark the values of earlier coordinates individually and distinguish the coordinate partitions. This gives structure group $G_{<i}$ with roots $\Delta_i$. The projection of $H_{<i}$ provides a primitive subgroup. For restricted comparison impose a coset $uP$ on $\Delta_i$ as in input 2 of Section 2.

For $j>i$ the groups $G_{<j}$ and $K_j$ are already known. List representatives of $N_{\mathrm{Sym}(\Delta_j)}(K_j)$ modulo $K_j$. Try one representative per later coordinate independently. There are at most
$$
                  \prod_{j>i}m_j^{O(1)}\le n^{O(1)}
$$
trials with absolute exponents. Fix these later permutations, the earlier identities and the coset $uP$ at position $i$. Test the original tables by string transport in the resulting coset, on a disjoint union of tuple sets if necessary.

Given any valid restricted map $g$, its $j$-th coordinate normalizes $K_j$. In increasing order $j=i+1,\ldots,r$ postcompose by an element of $G_{<j}$ making the current $j$-th permutation the selected representative for its coset. Such a lift exists by definition. No earlier choice or restriction is disturbed. Some trial thus contains the adjusted map. Every adjustment belongs to $G_{<i+1}$.

If any trial succeeds take one representative $f$ overall. Generate the right group by all returned right groups, the differences $f^{-1}f'$ for the other representatives, and $G_{<i+1}$. These generators all belong to the right group of the full restricted coset. Undoing the adjustments recovers every solution since $G_{<i+1}$ is normal. This is the strengthened restricted operation. Primitive lifting gives $G_{<i}$. Computations for later levels are reused, so the numbers of calls at different levels add. There are at most $\log_2 n$ levels.

For $k$-closure, name each ordered $k$-tuple by its $H$-orbit using generator traversal. Every coordinate partition is preserved by the resulting automorphism group since agreement on a coordinate is a union of pair orbits and pairs can be padded by repetitions. Thus ordered completion gives exactly $H^{(k)}$.

## 4. Comparing with movable coordinates

For a fixed family an admissible order can be found greedily from generators whenever one exists. Choose a last coordinate whose action by the kernel on **all other coordinates** is primitive. Pass to the projection on the remaining coordinates and repeat. A valid last coordinate exists in a successful ordering. Deleting any chosen coordinate from a successful ordering can only enlarge the groups available at the other steps, after projection. Conversely an ordering found on the projection followed by the chosen last coordinate works.

Recover the groups $G,G'$ preserving the coordinates individually, using possibly different successful orders. Set $A_i=G^{\Delta_i}$. A family-preserving comparison induces a bijection of coordinates and conjugates $G$ onto $G'$, hence matches the permutation representations $A_i$ with corresponding target groups. A product bijection carrying agreement partitions to agreement partitions acts by alphabet bijections followed by a coordinate permutation, since each target coordinate depends precisely on the corresponding source coordinate.

Group the coordinates on both sides by conjugacy of these projected groups, using input 3 of Section 2. Reject differing multiplicities. Identify each alphabet with one fixed alphabet for its type so that its projection is a fixed group $A$ there. Transport the tables accordingly. Now whenever a source position maps to a target of its type, its alphabet map belongs to $N(A)$. In source coordinates $K_i\triangleleft A$. List representatives for right multiplication by $K_i$ on $N(A)$ by composing representatives for $N(A)/A$ and $A/K_i$. Both lists are polynomial in $m_i$. Indeed $A/K_i$ lies in $N(K_i)/K_i$, so representatives can be enumerated by traversal and membership tests.

Choose one representative independently for each source position, again at most $n^{O(1)}$ lists. In each trial allow all permutations among same-type positions following the chosen letter maps. This is a coset of an action of a product of symmetric groups of degrees at most $r\le\log_2 n$, so one restricted string test suffices per trial. There is no enumeration of $r!$ possibilities.

Given an actual comparison, in increasing source order precompose by elements of $G_{<i}$ to put its current letter map into the selected representative set by right multiplication. The coordinate matching and earlier letter maps stay fixed. This proves coverage even when the two successful orders do not match. Unite nonempty trials as in Section 3, adjoining the full source $G$ as the adjustment group. This returns the entire family-preserving comparison coset. Self-comparison gives the full family-preserving automorphism group.

For the unambiguous version verify the Cartesian bijection from the supplied partitions. Guess the canonical prefix-stabilizer table for the group preserving each coordinate separately, as in [Primitive actions, Section 1](../GraphPrimitiveActions/README.md). The table records the least permutation for each attainable next image with a fixed earlier prefix. Regenerate the subgroup, recompute its table and require equality. Verify the generators on the structure and partitions, find an order by the greedy procedure and complete by Section 3. Require the completed group to equal the guess. A successful subgroup forces the full ordered group to satisfy (1) in the same order. The only possible passing table is that of the full ordered group. On two successful inputs all comparison steps are deterministic. This proves Theorem 2.

## 5. Discovering unknown coordinates

Return to transitive $H$ with no given partitions. List all maximal systems, meaning invariant partitions into at least two parts with primitive action on the parts. Include equality if $H$ is primitive. Every coordinate of a successful presentation belongs to this list.

For any maximal system $B$ write $\Delta_B$ for its parts and $H^B$ for the action there. We give two possible ways to find a normal subgroup $K$ whose orbits $\Lambda$ yield an equivariant bijection
$$
                    \Omega\longrightarrow\Lambda\times\Delta_B
$$
by taking the two containing classes. In both cases $K$ induces a primitive action on $\Delta_B$ and acts trivially on $\Lambda$. Hence a successful presentation on $\Lambda$ extends by appending $\Delta_B$ last. For a greedy algorithm the crucial converse is that **each allowed step** preserves existence of some successful presentation on the smaller action.

### 5.1. A coordinate visible in just one system

For each $B$ take $K$ to be the intersection of the kernels on every other maximal system. Use this step if $K^B$ is primitive and the displayed map is bijective. If there is a successful presentation it must use $B$, since otherwise the nontrivial $K$ would fix every coordinate value. Its remaining coordinates give exactly the quotient by $K$, which acts transitively on the omitted coordinate while fixing all others. Deleting the coordinate preserves (1) by the same argument as in Section 4.

Suppose a successful presentation has last coordinate $B$ on which $L=H_{<r}$ acts nonregularly. Then this step is available. Indeed for any other maximal system $C$, if $L$ acts nontrivially on $\Delta_C$, it acts transitively there by normality and primitivity. For each fixed earlier tuple, projection from the last fiber to $\Delta_C$ is then a surjective $L$-map. Its kernel equivalence is trivial by primitivity on the fiber, so it is bijective. All such maps from the common alphabet $\Delta_B$ coincide. In fact the centralizer of a nonregular primitive action is trivial. Its orbits form an invariant equivalence and if transitive it forces any point stabilizer in the original faithful action to fix every point. Thus projection to $\Delta_C$ is just a relabeling of the last coordinate, contradicting $C\ne B$. It follows that $K$ contains $L$, and fixing the other coordinates forces $K=L$. The step succeeds.

### 5.2. A normal subgroup of prime order

Take any maximal system $B$ such that a normal $K\cong C_p$ in $H$ acts nontrivially on its parts. It acts transitively by primitivity and therefore regularly, with $|\Delta_B|=p$. Each $K$-orbit on points maps bijectively to $\Delta_B$, giving the required product.

We explain how to find this step efficiently. For a candidate $B$ of prime degree $p$ the regular cyclic normal subgroup in $H^B$, if present, must be its socle. Indeed its centralizer in $S_p$ is itself, and another minimal normal subgroup would commute with it. Check this condition and use conjugation on the cyclic socle to compute
$$
                     \chi:H\longrightarrow\mathbf F_p^\times .
$$
Any generator $t$ of a possible $K$ obeys $hth^{-1}=t^{\chi(h)}$, because projection is faithful on $K$. Put $D=\ker\chi$, computable by the action on the cyclic group. Then $t\in D$ and $t$ centralizes $D$. On a fixed $D$-orbit the restriction of $t$ is determined by the image of one point. Try each such image and propagate under $D$, checking consistency. Each other orbit is a translate by some $h\in H$. On this translate the map is obtained by conjugating the original restriction raised to $\chi(h)^{-1}$ modulo $p$. Use one transporter per orbit. Test each assembled permutation for order $p$, membership in $H$, nontrivial action on $\Delta_B$ and the conjugation equations on generators. This exhausts all possibilities.

Now assume a successful presentation exists. The selected $K$ may move several of its coordinates. Let $i$ be the first one moved. On each moved coordinate $j$ it acts as a normal subgroup of a primitive group, hence regularly of degree $p$. Identify all these alphabets with $\mathbf F_p$ so that $t$ acts by adding one. Then $h\in H$ acts on every such coordinate by
$$
                     x_j\longmapsto\chi(h)x_j+b_j(h).
$$
Drop coordinate $i$ and replace every later moved coordinate by $x_j-x_i$, retaining unchanged coordinates on which $K$ was trivial. These values parametrize $\Omega/K$ bijectively and transform coordinatewise under $H$ because the multipliers agree.

For every retained position $j$ the old $H_{<j}$ still fixes all the new preceding coordinate sets pointwise. For a difference coordinate it fixes $x_i$, so $\chi$ is one on $H_{<j}$ and its action on $x_j-x_i$ is the same translation action as on $x_j$. Thus every new successive kernel contains on its coordinate the old primitive action. This proves preservation of (1) without assuming that $B$ was among the unknown coordinates.

If a successful presentation ends with a regular action of $H_{<r}$, that group is itself cyclic of prime order, since it acts faithfully and primitively on the last alphabet. It is normal in $H$, so the step is available.

### 5.3. Termination

Recursively choose any passing step, returning failure if neither exists on a domain of size at least two. Use the induced group on the smaller orbit set. Each step reduces the degree by at least a factor two and there is no backtracking. On the way back pull the recursively obtained partitions to the original points and append the selected $B$. The two converses and the product bijections prove the recognition assertion. Combined with Section 3 this proves Theorem 1.

## 6. Coupling and nonsolvable output

For odd $p$ put $q=p^2$ and take $r\ge2$ copies of $\mathbf F_q$. Use independent translations and independent nonzero multipliers subject to all having the same quadratic character. The successive kernels contain the translations and square multipliers on their current coordinate. This gives a primitive affine action. Indeed blocks through zero in a group containing all translations are additive subgroups invariant under the multipliers, and the squares have order $(q-1)/2>p-1$, so some square acts irreducibly on the two-dimensional space over $\mathbf F_p$. The input group is solvable. Agreement of the multiplier characters is detected on pairs whose coordinate differences are all nonzero, so the 2-closure is smaller than the product of the individual 2-closures. To obtain unbounded alternating factors simultaneously, adjoin an independent coordinate with the entire affine group of a finite field line of arbitrarily large size. That action is doubly transitive, so its full symmetric group acts on that coordinate in the 2-closure. Projection to the coordinate gives the symmetric quotient.

## 7. Graph comparison with no partitions supplied

Write $G$ for the entire automorphism group of a graph, acting on its vertices. Assume $G$ preserves some Cartesian coordinates **individually**, in some order satisfying (1), and that the successive projections in (1) are nonregular for $i\ge2$. The first projection may be regular. Let $r$ be the number of coordinates.

**Theorem 3.** With just $r$ supplied for each graph, full group and order recovery are in promise $\mathsf{FUP}$. On two promised inputs the entire comparison coset including emptiness is in promise $\mathsf{FUP}$, hence GI is in promise $\mathsf{UP}\cap\mathsf{coUP}$. In particular the graphs alone suffice if the coordinate sizes are all prime, with repetitions allowed, under the stated nonregularity condition. More generally the graphs alone suffice if $r$ is determined by any specified polynomial-time rule.

**Proof.** For any group satisfying these hypotheses all invariant equivalences are exactly agreement on subsets of the coordinates. We prove this by induction. For one point this is immediate. At $r=1$ this is primitivity, also for a regular action. At $r>1$ take the fibers obtained by fixing all except the last coordinate. Within each fiber the restriction of an invariant equivalence is universal or discrete by primitivity of the last kernel, and the choice is uniform by transitivity. In the universal case the equivalence descends to the earlier product. In the discrete case the relation between any two fibers is empty or a bijection. Indeed it is a partial matching by transitivity of the equivalence and discreteness, and a nonempty partial matching covers both sides by transitivity of the last kernel. The bijection commutes with that kernel on the common last alphabet, so is the identity by nonregular primitivity as in Section 5.1. Thus the equivalence is agreement in the last coordinate together with a lifted equivalence on the earlier product. The latter is invariant since the action is coordinatewise. Projection to the earlier product retains all its successive projections. This proves the assertion. In particular the maximal systems are precisely the $r$ individual coordinates.

Guess the canonical group table as in Section 4. Check that it gives a transitive subgroup $H\le G$. List all its maximal systems, require exactly $r$ and check that the corresponding map to the product is bijective. Check existence of the required order using Section 4 with one modification. At every stage with more than one remaining coordinate insist that the prospective last action be nonregular primitive. At the singleton stage require just primitivity. The greedy proof still works. Deleting a coordinate can only enlarge the other projected kernels. A primitive nonregular subgroup stays primitive and nonregular in every permutation overgroup, and the original first position if retained stays first. A regular first projection can therefore be left to the singleton test.

Suppose these checks pass. Each of the true $r$ coordinate equivalences of $G$ is $H$-invariant. By the proved description for $H$ it is agreement on a nonempty subset of the $r$ discovered coordinates. These subsets are disjoint, since a shared coordinate would prevent independent prescription of the two true coordinate values, contrary to the Cartesian bijection. Hence all are singletons and the two families coincide. In particular **every element of $G$ fixes each of the discovered partitions**. Complete the ordered action by Section 3 and require equality to the guessed group. This tests equality with the actual full group on the promise. Exactly the full group's canonical table succeeds.

For two graphs their maximal systems must be transported by every comparison. Section 4 handles all permutations among them. If the dimensions are prime, $r$ is the number of prime factors of $n$ with multiplicity, computable by trial division in polynomial time in the graph size. The same argument works if each coordinate size has exactly $c$ prime factors with multiplicity for a common specified $c$, by dividing that count for $n$ by $c$. This proves Theorem 3. $\square$

The full-group promise matters here. Outside it, an automorphism may fail to fix a candidate subgroup's coordinate partitions. The isomorphism and nonisomorphism verifiers in this section make no assertion about such pairs. The ordinary-language assertion of Theorem 2 concerns the separately specified coordinate family.
