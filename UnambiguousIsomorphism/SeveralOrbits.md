# Minimal overgroups of permutation groups with several orbits

For $H\le S_n$ write $k$ for the number of point orbits. A minimal overgroup is a subgroup $K$ with $H<K\le S_n$ and no intermediate subgroup.

**Theorem.** Given generators for $H$, in deterministic time
$$
2^{O(n+k\log(k+1))}
$$
times a polynomial in the input length one can produce a list meeting $G\setminus H$ for every $G$ strictly containing $H$. In particular the same bound holds for the number of minimal overgroups of $H$.

For $k=O(n/\log(n+1))$ the cost is singly exponential even when the action is intransitive. The term involving $k$ is necessary in general. The issue left by the [transitive overgroup argument](TransitiveOvergroups.md) is to combine actions on distinct orbits. We prove a bound independent of the number of orbits once the required projections are specified.

## 1. The subdirect product problem

Let a domain be partitioned into sets of sizes $d_1,\ldots,d_s$ with $\sum_i d_i=n$. Let $B_i\le S_{d_i}$ be given, write $B=\prod B_i$, and suppose $H\le B$. No transitivity is required here. Write $\pi_i$ for coordinate projection and $H_i=\pi_i H$.

**Lemma.** At cost $2^{O(n)}$ times a polynomial in the input length one can produce a list meeting $K\setminus H$ for every minimal overgroup $K$ of $H$ inside $B$ with $\pi_i K=B_i$ for all $i$.

The proof uses three steps. Find candidates for the kernel of the action of $K$ on its $H$-cosets. In the primitive quotient, use elements in a minimal normal subgroup to limit the projections of a witness. Finally bound the number of lifts modulo the kernel by proving a nilpotence property.

We use [Kantor and Luks](https://darkwing.uoregon.edu/~kantor/PAPERS/quotient.pdf#page=4) for chief series, Sylow subgroups, socles and composition series of quotients of permutation groups, including a faithful permutation representation of degree at most the original degree for each composition factor. These are their operations P10, P11, P13 and P15. Quotient elements and subgroups can be kept by lifts. We also use two singly exponential operations on a permutation domain of size $d$.

* Intersection of two permutation cosets, giving one point and generators for the homogeneous intersection if nonempty. For example, canonize one coset as a labeling-coset atom under the group of the other by [Schweitzer and Wiebking, Theorem 17](https://arxiv.org/pdf/1806.07466#page=23). More explicitly, to intersect $aU$ and $bV$, seek $v\in V$ with $Uv^{-1}=Ua^{-1}b$. The prescribed group $V$ acts by precomposition with the inverse. The canonical labelings of these two atoms give the transporter and stabilizer, hence the intersection after translating back. Indeed $Uv^{-1}=Ua^{-1}b$ is equivalent to $bv\in aU$.
* Normalizing a subgroup or preserving a permutation coset by conjugation inside a prescribed group, by [Wiebking, Theorem 9](https://arxiv.org/pdf/1904.10454#page=7).

These cost $2^{O(d)}$ times a polynomial in the input size. We shorten generator lists after each operation by discarding redundant generators, using ordinary [permutation group operations](https://doi.org/10.1109/SFCS.1980.34).

## 2. Candidates for the core

Fix an unknown target $K$ as in the lemma. Write
$$
C=\bigcap_{g\in K} gHg^{-1},\qquad L=K/C,\qquad J=H/C .
$$
The action of $L$ on the cosets of $J$ is faithful and primitive by maximality of $H$ in $K$. In particular every nonidentity normal subgroup of $L$ is transitive.

Suppose first that some $H_i<B_i$. Then $\ker(\pi_i|_K)\le H$ because its product with $H$ is a subgroup projecting to $H_i$, hence is proper in $K$. Consequently $H$ is the full preimage in $K$ of $H_i$, and
$$
C=\{h\in H : \pi_i(h)\in\operatorname{core}_{B_i}(H_i)\}.
$$
This determines $C$ from the data. To find the core inside $B_i$, start with $H_i$ and intersect with a conjugate of the current subgroup by a generator of $B_i$ whenever this decreases the order. The core is never lost and the final subgroup is normal. The number of strict decreases is at most $\log_2 |B_i|$. Taking the preimage condition in $H$ is another intersection on the original domain.

Suppose instead $H_i=B_i$ for all $i$. We claim $C$ is the kernel of the conjugation action of $H$ on some chief factor of $H$. This will yield a short list independent of $K$.

For a set of indices $I$ put $N_I=\ker(\pi_I|_K)$, where $\pi_I$ retains all coordinates in $I$. Choose $I$ minimal by inclusion with $N_I\le H$. Each $N_{\{i\}}$ satisfies $HN_{\{i\}}=K$ by the equal projections, so $|I|\ge2$. For $i\in I$ put
$$
P=N_{I\setminus\{i\}},\qquad Q=N_{\{i\}} .
$$
Both are normal in $K$ and neither lies in $H$. Their intersection $N_I$ is contained in $C$, so their images $\bar P,\bar Q$ in $L$ commute. Both images are transitive and consequently regular, since an element fixing one point and commuting with a transitive group fixes all points.

On the normal subgroup $H\cap PQ$ of $H$ take the map
$$
xy\longmapsto xC\in\bar P\qquad(x\in P,\ y\in Q).
$$
It is well-defined since $P\cap Q\le C$, a homomorphism since the images commute and $[P,Q]\le P\cap Q$, and equivariant for conjugation by $H$. It is onto since $HQ=K$. Every $H$-invariant subgroup of $\bar P$ is normal in $L$, since $\bar Q$ centralizes $\bar P$ and $J\bar Q=L$. A proper subgroup of a regular group cannot be transitive. Hence $\bar P$ has no nonidentity proper $H$-invariant subgroup. The kernel of the $H$-action on it is precisely $C$, because an element of $J$ centralizing the transitive $\bar P$ fixes every coset.

This produces an $H$-chief factor with the required action kernel. The same action occurs on a factor of any fixed chief series of $H$. Indeed intersect the terms with $H\cap PQ$ and take the first whose image in $\bar P$ is nontrivial. The intersection maps onto $\bar P$ and its image in that series factor is nontrivial, hence the whole factor. The preceding intersection maps trivially. This induces an equivariant surjection from the series factor onto $\bar P$, necessarily an isomorphism by minimality.

Thus we try the action kernels for a single chief series. For a factor $F/E$, the kernel in $H$ is obtained by requiring conjugation to preserve $xE$ for every generator $x$ of $F$. This uses the coset normalizer operation above. The number of candidates is polynomial.

## 3. Finding a small set of possible quotient elements

For a candidate $C$ put $C_i=\pi_i C$. Require $C_i\triangleleft B_i$ since $C\triangleleft K$ and $\pi_iK=B_i$. Write $D_i=B_i/C_i$. For the correct $C$, there are surjections
$$
L\longrightarrow D_i,\qquad gC\longmapsto \pi_i(g)C_i.
$$

We claim that for each $i$ one can list $2^{O(d_i)}$ elements of $D_i$, given by representatives in $B_i$, so that some element of $L\setminus J$ has all its images on the lists. Always include the identity.

Take a minimal nonidentity normal subgroup $M$ of $L$. It is transitive. Under each surjection $L\to D_i$ it either dies or maps isomorphically onto a minimal normal subgroup, since its intersection with the kernel is normal in $L$. We distinguish the two types of $M$, without needing to know $M$ itself.

**Abelian case.** Here $M$ is elementary abelian of some prime characteristic $p$. In each $D_i$ list the elements of one Sylow subgroup for each prime dividing its order. Every normal $p$-subgroup lies in every Sylow $p$-subgroup. Also
$$
p^{\nu_p(|D_i|)}\le p^{\nu_p(d_i!)}\le p^{d_i/(p-1)}\le 2^{d_i}.
$$
Thus every element of $M$, in particular one outside $J$, has the required images.

**Nonabelian case.** Here $M$ is a direct product of isomorphic nonabelian simple groups. At least one of these simple factors is not contained in $J$. We give lists for individual factors.

In each $D_i$ compute the derived subgroup of the socle, the direct product of the simple factors in all nonabelian minimal normal subgroups. This description follows since distinct minimal normal subgroups commute, and a nonabelian minimal normal subgroup is centerless and a product of simple groups. The individual simple direct factors in this product are intrinsic as its minimal normal subgroups.

These factors can be obtained successively. In a composition series of the product, the first nonidentity term is a simple direct factor. Indeed every normal subgroup of a direct product of nonabelian simple groups is the product of some of its factors, by taking commutators in the separate coordinates, and one can descend the series from the top. Take the centralizer of the first factor within the product to continue on the other factors. The centralizer test in a quotient means preserving each generator coset by conjugation and so uses only the operation of Section 1 on $d_i$ points.

For each such simple factor $S$, obtain a faithful permutation action of degree at most $d_i$ by the composition factor algorithm cited in Section 1. Take a nontrivial orbit and then a primitive action on a quotient of that orbit, by a maximal proper invariant partition allowing the singleton partition. It is faithful by simplicity and nontriviality. Such a partition can be found by repeatedly coarsening the current partition by one pair and taking the invariant closure, while avoiding the indiscrete partition. The closure is computed by merging images of equivalent pairs under generators until stable.

If this primitive action does not contain the alternating group of its degree, then $|S|\le 2^{O(d_i)}$ by [Maróti, Theorem 1.1](https://users.renyi.hu/~maroti/primitive.pdf), as detailed in [the primitive list argument](TransitiveOvergroups.md). List the entire factor in this case, and also in bounded degrees up to six. Otherwise the simple image is $A_a$ for some $a\ge7$. List the preimages of all three-cycles in this action. To obtain lifts, retain words in the given generators during permutation group sifting.

These choices work simultaneously across all the quotients. Let $S_0$ be a simple factor of $M$ not contained in $J$. If every nontrivial image of this factor has been listed in full, take any element of $S_0\setminus J$. Otherwise use one identification with $A_a$ from a list of three-cycles. In every other such identification of $S_0$ the degree is the same by group order and the correspondence preserves three-cycles, since every automorphism of $A_a$ for $a\ge7$ is induced by a permutation of its letters. The three-cycles generate $A_a$, so one of these elements lies outside $J$. Whenever $M$ survives in a quotient, its factors map onto individual simple factors of the socle there. Thus the chosen element has all its images on the lists, proving the claim.

## 4. Lifting the projections

The product of the list sizes is at most $2^{O(n)}$. For each tuple of representatives $y=(y_i)$, we need only consider elements of
$$
N_B(C)\ \cap\ y\prod_i C_i .
$$
Indeed any lift to $K$ of the element found in Section 3 normalizes $C$ and has the prescribed projections modulo $C_i$. Compute this intersection by Section 1. If nonempty, it is a left coset of
$$
R=N_{\prod_i C_i}(C).
$$

**Nilpotence.** The quotient $R/C$ is nilpotent. For each $i$ write $R_i$ for the kernel on the $i$th coordinate of $R$. Then $R=CR_i$ since $\pi_i C=C_i$. Thus every element of $R/C$ admits a representative trivial on any one specified coordinate. In a left-nested commutator of $s$ elements choose the representative of the $i$th entry trivial on coordinate $i$. The commutator is trivial on every coordinate because in each one at least one entry is trivial. Hence all such commutators vanish in $R/C$, as claimed. For $s=1$ the quotient is itself trivial.

**Order bound.** For every permutation group of degree $d\ge1$, the product of the orders of its abelian composition factors, with multiplicities, is at most $2^{c(d-1)}$ for an absolute $c$. For primitive groups this follows from the same order bound of Maróti, since groups containing the alternating group have abelian contribution at most two in degrees at least five. For an intransitive group use the projection on one orbit and its kernel on the rest. For a transitive imprimitive group with $u$ blocks of size $v$, the projection contributes at most $2^{c(u-1)}$ and the block kernel at most $2^{cu(v-1)}$ by successive restrictions to the blocks. These bounds multiply to $2^{c(d-1)}$. The trivial degree-one case starts the induction.

Applying this to $R$ gives $[R:C]\le 2^{O(n)}$ since the quotient is solvable. Traverse these cosets by generators with equality tested by membership in $C$. Multiply the representatives on the left by one point of the intersection above and put the resulting permutations on the list. In the correct case some coset has a point of $K\setminus H$, hence lies entirely in $K\setminus H$ since $C\le H$. This proves the subdirect product lemma.

## 5. The full list

Every strict overgroup of $H$ contains a minimal one. Fix such a minimal $K$ and partition the $H$-orbits according to the $K$-orbits containing them. Try all partitions of the $k$ orbits, costing at most $k^k$ choices. Write $d_i$ for the sizes of the resulting sets and $k_i$ for the number of $H$-orbits in each.

On each set the image $B_i$ of $K$ is transitive. If it is larger than $H_i$, it is a minimal transitive overgroup of $H_i$, by taking preimages of intermediate groups in $K$. Hence we can list candidates by the [transitive overgroup theorem](TransitiveOvergroups.md), adjoining one list entry at a time to $H_i$. Include $H_i$ itself as a candidate when transitive. Keeping extra candidates is harmless. Forming the product of these choices costs at most
$$
2^{O\left(\sum_i (d_i+k_i\log d_i)\right)}
\le 2^{O(n+k\log n)}.
$$
For each choice apply the lemma. Some partition and choices give the actual projections, so the resulting list meets $K\setminus H$. This proves the theorem since $k\log(n/k)=O(n)$.

Each successful entry determines $K$ by adjoining it to $H$. Thus the same bound applies to the number of minimal overgroups. For the necessity of the orbit-count term, take a symmetric group on $n-k+1$ points and $k-1$ additional fixed points. Each involution on the latter gives an index-two extension, and distinct such extensions meet exactly in $H$. Pairings of the largest even subset of those points alone give $2^{\Omega(k\log k)}$ possibilities as $k$ grows. For the other term the transitive example in [Section 8 here](TransitiveOvergroups.md) already requires $2^{\Omega(n/\sqrt{\log n})}$ list entries.

## 6. Hidden actions with few orbits

Consider data of length $N$ determining a subgroup $G\le S_n$ by a polynomial-time membership test. Let $k_0$ be a specified polynomial-time computable orbit bound and suppose
$$
n+k_0\log(k_0+1)=O(\log(N+2)).
$$
The condition that $G$ have at most $k_0$ orbits is in UP. On acceptance the unique computation gives exact generators for $G$.

Guess a subgroup $H$ by its canonical stabilizer table as in [the transitive case](TransitiveOvergroups.md), check inclusion in $G$ and the orbit bound on $H$, and reject if any entry in the new list lies in $G\setminus H$. The theorem forces equality, and the true group passes whenever it satisfies the bound. A subgroup with at most $k_0$ orbits already known inside $G$ gives a deterministic version. Adjoin the first successful entry at each stage, at most $\log_2(n!)$ times.

For comparisons, assume the data have an invariant set of $n$ points and realizability of any specified induced point bijection can be tested in polynomial time. Then the positive comparison language with the orbit bound on the source action is in UP under the displayed size bound. Indeed, the realizable bijections on a positive pair are a single coset under the source projection. Guess its least member, check realizability, and verify minimality by pointwise minimization in the recovered group. There is no guess among maps inducing that member. The same reasoning applies to graph and tensor comparisons when this projected action and its membership test are available.

The degree and orbit bounds concern the projected sets, whose existence on arbitrary instances has not been shown.
