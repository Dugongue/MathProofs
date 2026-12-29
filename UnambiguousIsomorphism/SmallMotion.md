# Unambiguous recognition and canonization from primitive actions of small motion

Let $X$ be a finite relational structure with an explicitly listed nonempty domain of size $n$, given by explicit lists of tuples in named relations. This includes graphs and permits varying relation arities. A permutation group is primitive if it is transitive and has no nontrivial invariant partition. Its motion is the least number of points moved by a nonidentity element, taken as infinity for a trivial group. Define
$$
\mathcal C=\{X : \operatorname{Aut}(X)\text{ is primitive and has motion }< n/3\}.
$$

**Theorem.** Membership in $\mathcal C$ is in UP. The unique accepting computation supplies the full automorphism group by generators and a canonical form of $X$. No automorphism generators, product coordinates or group order are part of the input. In particular, both isomorphism and nonisomorphism restricted by membership of both inputs in $\mathcal C$ are total languages in UP. For isomorphism one can require just the source to belong to $\mathcal C$.

The key step is a test for extra symmetries outside a proposed product action. A larger group of the relevant type must either preserve the proposed geometry or contain a full alternating group on a coarsening of the coordinates. The coarsenings one needs to test are indexed by subsets of a logarithmic-size set.

We also give a version for groups presented by a membership test. Applied to a configuration of low-rank tensor slices, it yields a criterion for ordinary tensor isomorphism with an unrestricted kernel on the two other modes.

## 1. Product coordinates

We use the following consequence of the classification of finite simple groups, due to [Liebeck and Saxl](https://doi.org/10.1112/plms/s3-63.2.266), also stated as [Theorem 7.2 here](https://dms.umontreal.ca/~koukoulo/documents/publications/trans_perm_subgps.pdf#page=31). In suitable coordinates any primitive group $G$ of motion less than $n/3$ lies between
$$
T=A_m^r\ \le\ G\ \le\ W=S_m\wr S_r
\quad\text{on}\quad
\Omega=\Delta^r,\qquad \Delta=\binom{[m]}{k},\qquad \delta=|\Delta|.
$$
The wreath product has the product action. Complementation allows $k\le m/2$, with equality excluded by primitivity since complementary pairs would give a nontrivial partition in each coordinate. The parameters are positive with $m\ge5$.

A nontrivial permutation of coordinates has fixed fraction at most $1/\delta$, even with arbitrary internal permutations, by considering one of its nontrivial cycles. In one coordinate, a permutation sending $x$ to $y\ne x$ moves all $k$-subsets containing exactly one of $x,y$. Equality in this lower bound is attained by their transposition. Thus the least moved fraction in $W$ is
$$
\frac{2k(m-k)}{m(m-1)}.
$$
Being less than $1/3$ implies $m\ge7$ and $m>4k$. Indeed the fraction is at least $2/m$, and for $1/4\le k/m\le1/2$ it exceeds $3/8$.

We record three facts about this range.

**Invariant partitions.** The action of $A_m$ on $\Delta$ is primitive. Ordered pairs of $k$-subsets are classified by their distance $s$, the number of letters in the first but not the second. The symmetric-group orbit does not split since two letters outside the union can be interchanged. If an invariant equivalence identifies a pair at distance $s>0$, take two sets at distance $s$ from the same set that differ by one letter, by varying the chosen outside letters. The equivalence then identifies every pair at distance one and hence all points by connectivity.

In the product every $T$-invariant partition is agreement on a subset of coordinates. To see this, fix a point and let $L_i$ be its stabilizer in the $i$-th factor. The stabilizer of its partition block contains $\prod_i L_i$. In each factor the projection is $L_i$ or $A_m$, by maximality. In the second case the intersection with that factor is normal in $A_m$ and contains the nontrivial $L_i$, hence contains the whole factor. Thus the block stabilizer is exactly the indicated product. Its orbit of the fixed point is the block by transitivity. Consequently a group between $T$ and $W$ is primitive exactly when its coordinate action is transitive.

**Normalizer.** The normalizer of $T$ on $\Omega$ is exactly $W$. A normalizer permutes the simple factors, which are the minimal nontrivial normal subgroups of $T$. After cancelling this permutation it preserves each coordinate partition, obtained as the orbits of all the other factors. It acts independently in each coordinate. On $\Delta$ the unique smallest nontrivial suborbit has distance one. Indeed the size at distance $s$ is
$$
\binom{k}{s}\binom{m-k}{s},
$$
and for $s\ge2$ the second factor alone is at least $\binom{m-k}{2}>k(m-k)$. Thus a normalizer preserves the Johnson graph. For $k=1$ all permutations are already allowed. For $k\ge2$ the largest cliques consist of all sets through one fixed $(k-1)$-set. In fact two adjacent sets have intersection $I$ and union $J$, and every common neighbor contains $I$ or is contained in $J$. A neighbor of only the first kind and one of only the second kind cannot be adjacent. The two clique sizes are $m-k+1$ and $k+1$. Intersections of largest cliques recover Johnson adjacency on $(k-1)$-sets. Induction recovers the letters, and their permutation determines the map on $k$-sets by these incidences. This proves the normalizer assertion.

**Uniqueness.** If $T\le G\le W$ is primitive, then $T$ is the unique minimal nontrivial normal subgroup of $G$. Indeed the factors are transitively permuted, and the centralizer of $T$ on $\Omega$ is trivial. A point stabilizer in $T$ fixes just that point, since in each coordinate only the given $k$-subset is invariant under its set stabilizer. A commuting permutation must preserve this fixed point and then all points. Any other minimal normal subgroup would commute with $T$. Thus $T$ is intrinsic, $m,r$ are determined by its simple factors and $k$ by the degree and $k<m/2$. All coordinate identifications realizing this sandwich differ by $W$ by the normalizer assertion.

## 2. Detecting larger groups

Suppose that $G\le S_\Omega$ is unknown, we have proposed coordinates as above, and we know
$$
T\le H=G\cap W,\qquad H\text{ primitive},\qquad \operatorname{motion}(H)<n/3.
$$
For each nonempty $I\subseteq [r]$ let $D_I$ be the full alternating group of the alphabet $\Delta^I$, acting identically on all fibers with complementary coordinates fixed.

**Overgroup test.** Under these hypotheses $G=H$ if and only if
$$
D_I\not\le G\quad\text{whenever}\quad |I|\ge2\ \text{or}\ k\ge2.
$$
The entire list has at most $2^r\le n$ entries, and one can test each inclusion by the usual three-cycle generators.

First, none of the indicated $D_I$ is inside $W$. A three-cycle on its alphabet moves fraction $3/\delta^{|I|}$, strictly less than $2/m$ for these parameters. This proves necessity.

For the converse, $G$ is primitive and has motion less than $n/3$ by containment. Apply Liebeck–Saxl to $G$ in possibly different coordinates
$$
 A_b^s\le G\le S_b\wr S_s\quad\text{on}\quad
 \Gamma^s,\qquad \Gamma=\binom{[b]}{\ell}.
$$
Again $b\ge7$ and $b>4\ell$. The original $T$ acts trivially on the set of $s$ new coordinate partitions. Indeed the kernel of this action on $T$ is normal in $H$, hence trivial or all of $T$. A faithful action is impossible. The disjoint Klein four groups on blocks of four letters give $T$ an elementary abelian $2$-subgroup of rank $2r\lfloor m/4\rfloor$. A faithful permutation action of rank $a$ of such a group needs at least $2a$ points. Each orbit of size $2^j$ contributes a kernel of codimension $j$, so the sum of these codimensions is at least $a$ and $2^j\ge2j$. Yet
$$
s\le \log_7 n < rm/\log_2 7 <4r\lfloor m/4\rfloor.
$$

The new coordinate partitions are therefore $T$-invariant. By Section 1 they are agreement on subsets $I_1,\ldots,I_s$ of the original coordinates. These subsets are disjoint because any two new coordinate values can be chosen independently. They cover $[r]$ since all new values together determine a point. Each has the same size $t$, with $\delta^t=|\Gamma|$. Thus each new alphabet is a relabeling of $\Delta^{I_j}$.

If $\ell=1$, then $G$ contains $D_{I_j}$ for every $j$, since the full alternating group of an alphabet is unchanged by relabeling. Unless $t=k=1$ this fails one of the stated tests. When $t=k=1$ the two wreath products coincide.

Suppose now that $\ell\ge2$. Choose a nonidentity $h\in H$ moving fewer than $n/3$ points. It acts internally in the original coordinates, so it also fixes the new coordinate partitions and acts independently on their alphabets. Choose a new coordinate on which it acts nontrivially. The induced permutation moves fewer than a third of its $\ell$-sets since the fixed fraction in the product is the product of the fixed fractions. It arises from a permutation $\sigma$ of $[b]$. The original factors for this coordinate induce a faithful subgroup $P\simeq A_m^t$ of $S_b$, transitive on $\ell$-sets, and $\sigma$ normalizes $P$.

Here are two elementary checks on the letter action.

* Transitivity on $\ell$-sets implies transitivity on unordered pairs. For the indicator $f$ of a pair orbit, the sum over all pairs in an $\ell$-set is constant. For distinct letters $x,y$, compare $\ell$-sets formed by adjoining $x$ or $y$ to the same $(\ell-1)$-set avoiding both. All sums of $f(x,z)-f(y,z)$ on such sets vanish. Exchanging one letter at a time makes the differences constant and hence zero, since $1\le\ell-1<b-2$. Thus the indicator is constant. In particular the action is primitive, since a nontrivial block system distinguishes pairs.
* If $\sigma$ moved at least $b/3$ letters, the fraction of fixed $\ell$-sets would be at most
$$
(2/3)^\ell+\frac{\ell}{2(b-\ell+1)}.
$$
Indeed the first term covers sets of fixed letters. Every other invariant set contains at least two moved letters. Deleting any one of them gives a noninvariant $(\ell-1)$-set $R$ whose invariant extension is forced to be $R\cup\sigma R$. Thus there are at most $\binom b{\ell-1}/2$ such invariant sets. Since $\ell\ge2$ and $b>4\ell$, the displayed sum is less than $4/9+1/6<2/3$, a contradiction.

The primitive letter group $\langle P,\sigma\rangle$ therefore itself satisfies the Liebeck–Saxl hypothesis. It is transitive on unordered pairs, so its product presentation can only have one coordinate and subset size one. More than one coordinate distinguishes the number of unequal coordinates, and subset size at least two distinguishes pair distances. Thus it contains $A_b$. Its nontrivial perfect normal subgroup $P$ must be $A_b$ by simplicity and the sign homomorphism. It follows that $t=1$ and $b=m$, and the equality of alphabet sizes gives $\ell=k$. In every new coordinate the corresponding old simple factor now has index two in $S_m$, so equals its alternating group. The two base alternating products agree. Hence $G$ normalizes the original $T$ and lies in $W$. This proves the test.

## 3. Verifying the coordinates and recovering a canonical form

Guess $m,k,r$ and a bijection $\beta$ of the input domain with $\Delta^r$ in standard order. Check the parameter and degree conditions and require $\beta$ to be lexicographically first in $W\beta$. This can be checked by the [standard polynomial-time permutation group operations](https://doi.org/10.1109/SFCS.1980.34). Minimize the next image in the current point orbit, choose a realizing permutation and continue with the stabilizer of that image. Use fixed encodings with no unused fields. Transport $X$ to the guessed coordinates, and check $T\le G$ on generators.

We explain how to obtain $H=G\cap W$ and canonize within $W$ without listing the $r!$ permutations of the coordinates. Since $T$ preserves every relation, each relation is a union of $T$-orbits on tuples. The quotient
$$
W/T=C_2^r\rtimes S_r
$$
acts faithfully on $2r$ marks $(i,\epsilon)$ by permuting pairs and switching their members. For each tuple of the relation build a vector of strings on these marks. At coordinate $i$, form the binary matrix with one row per letter of $[m]$ and one column per tuple position, recording membership in the corresponding $k$-subset. At $(i,\epsilon)$ put the least matrix in row order obtainable by a permutation of parity $\epsilon$. Sort the rows. If two coincide, either parity gives the sorted matrix. Otherwise the other parity gives the sorted matrix with its final two rows exchanged.

These vectors classify tuples up to $T$, and a member of $W$ acts on them exactly by its signed coordinate permutation. For each relation keep the set of distinct vectors. This is an explicit combinatorial object on $2r$ marks. To spell out the encoding, retain the ordered list of distinct strings and represent each vector by the ordered tuple of subsets of marks carrying each string. Use an ordered tuple for the named relations. String lists are fixed under the allowed permutations.

Apply [Schweitzer and Wiebking, Theorem 17](https://arxiv.org/pdf/1806.07466#page=23) to this object with the group of signed coordinate permutations as the allowed labeling group in the standard order of the marks. The time is $2^{O(2r)}$ times a polynomial in the explicit input size, hence polynomial since $r\le\log_2 n$. The labeling coset gives generators of the object stabilizer in the quotient. Lift them and include $T$. This gives exactly $H$, because equality of the vector sets is equivalent to equality of the original relations under a lift. A labeling from the coset also gives a canonical representative of $X$ within its $W$-orbit by applying any lift. The choice of lift and of labeling inside the returned coset does not affect the relabeled structure.

Primitivity of $H$ is tested by transitivity on coordinates. To test motion below $n/3$ consider only permutations fixing the coordinates individually. For each nonzero parity vector with trivial coordinate permutation, test membership in the quotient stabilizer. There are at most $2^r$ such tests. In an allowed vector the least motion is obtained by one transposition in each odd coordinate and identity elsewhere, by the fixed-fraction argument of Section 1. For zero parity the least nonzero motion is attained by a three-cycle or a double transposition in one coordinate. Indeed a subset fixed by a permutation having a cycle of length at least three is fixed by a three-cycle within it. Otherwise a nonidentity even permutation contains two transpositions and every fixed subset is invariant under their product. These tests are therefore exact.

Finally apply the overgroup test of Section 2. Every acceptance establishes $G=H$ and the required property. Conversely the true product coordinates from Liebeck–Saxl pass. Every accepted tuple of parameters is intrinsic by Section 1 and all eligible bijections are in a single $W$-orbit, so the least-bijection rule leaves exactly one word. The deterministic canonical representative inside $W$ is now a canonical form under arbitrary isomorphism, since isomorphisms conjugate the unique minimal normal subgroups. This proves the theorem. On two certified inputs compare the canonical forms for either answer. For the source-only positive assertion one can instead guess the least isomorphism in the coset modulo the verified source automorphism group and check it by point stabilizers.

## 4. A group known only through membership

Suppose $G\le S_n$ has a deterministic polynomial-time membership test. The proof of Sections 1 and 2 applies verbatim. When the intrinsic parameters additionally satisfy
$$
2^r r!\le (n+2)^c
$$
for fixed $c$, replace the object algorithm by testing one representative of every coset in $W/T$ after checking $T\le G$. The group $H$, its motion test and the tests for the groups $D_I$ are therefore polynomial-time available. This gives unique certification and generators for $G$ under the conjunction of primitivity, small motion and this numerical bound. No unambiguity promise about how membership is tested is needed beyond a deterministic procedure.

There is a useful order consequence. On any polynomial-time family of subgroup membership tests, the condition
$$
G\text{ primitive},\qquad |G|>n^{1+\lceil\log_2 n\rceil}
$$
also has a UP verifier giving the full group. For sufficiently large $n$, [Maróti's Theorem 1.1](https://users.renyi.hu/~maroti/primitive.pdf) gives the product presentation. Put $L=\log_2 n$. If $k\ge m/10$, then $L\ge rk\ge rm/10$, since $\binom{m}{k}\ge2^k$ for $k\le m/2$. Thus $|G|\le (rm)!\le (10L)^{10L}< n^{1+L}$ for sufficiently large $n$. If $r>m$, then $\log_2 |G|\le r m\log_2 m+r\log_2 r\le r^2\log_2 m+r\log_2 r$, which is less than $L^2+L$ since $L\ge r\log_2 m$ and $m\ge5$. Both cases contradict the order hypothesis. Therefore $k<m/10$ and $r\le m$. A three-cycle in one factor moves fraction at most $3k/m<1/3$ by the union bound, and $2^r r!\le n^2$. Use the preceding verifier with $c=2$ and check the exact order of the recovered group. The finitely many small degrees can be handled deterministically by listing permutations.

## 5. Application to ordinary tensor isomorphism

Fix a finite field $F$ and a constant $c\ge1$. Use explicit bilinear maps $T:U\times V\to Z$ in ordered bases with dimensions in unary. In this section $T$ denotes a tensor. Suppose a deterministic polynomial-time source test, on success, lists a nonempty set $\mathcal L$ of one-dimensional subspaces of $U$ preserved by all tensor automorphisms on $U$. No group is supplied. Require the following two properties.

1. The lines span $U$. For fields of order greater than two require also that the only endomorphisms sending each line into itself are scalar. This is a linear test.
2. The permutation group $G$ induced on $\mathcal L$ by all tensor automorphisms is primitive of motion less than $|\mathcal L|/3$ and its parameters satisfy $2^r r!\le (|\mathcal L|+2)^c$.

**Tensor criterion.** The conjunction of these source conditions, including success of the list test, is in UP. The same holds with the additional requirement of ordinary tensor isomorphism to an arbitrary second tensor. The kernel of the action on $\mathcal L$ is unrestricted.

First, membership in $G$ is deterministic polynomial time. Over the binary field a proposed line permutation prescribes the images of a spanning list of nonzero vectors. Test directly for an invertible linear map realizing these prescriptions, necessarily unique if it exists. Over a larger field, for a proposed permutation $\pi$ solve linear equations for $a\in\operatorname{End}(U)$ sending each line into its prescribed image. If the solution space contains an invertible member $a$, then multiplying by $a^{-1}$ on the left sends that whole space into the scalars by property 1. Thus one can require dimension one and an invertible generator. Nonzero scalar choices do not affect liftability because multiplication of $a$ by a scalar can be balanced on the output.

For a prescribed invertible $a:U\to U'$ the test for a lift to an isomorphism from $T$ to $T'$ is simultaneous equivalence of the slices
$$
T'(ae_i,-)b=dT(e_i,-).
$$
Use $V\oplus Z$ with its two summand projections and the endomorphisms carrying the first summand into the second by the source slices and vanishing on the second. Use the corresponding target tuple. An invertible intertwiner has precisely the blocks $b,d$. The deterministic [module isomorphism theorem of Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) gives the test. For membership take the target equal to the source. Section 4 now gives a unique group certificate.

For a comparison, guess an invertible first-mode map normalized to have its first nonzero matrix entry one, and check liftability. In a fixed order of $\mathcal L$ form the list of its image lines in target coordinates. These lines are all distinct, and the possible lists form one orbit under $G$ permuting positions since all comparisons differ on the right by a source automorphism. Require the least list, computable by greedy point stabilization as its entries are distinct. Two realizing maps differ on the right by a scalar by property 1 (over the binary field they already agree), so normalization makes the map unique. No lift is guessed. This proves the criterion without any hypothesis on the target's list test.

### An explicit list test from low-rank slices

Fix $h\ge1$ and $D\ge h+1$ constant. Take all lines spanned by nonzero $x$ with $\operatorname{rank}T(x,-)\le h$. This set is invariant. Here is a sufficient polynomial-time test that recovers the entire set on success. For each coordinate chart $x_j=1$ take the minors of order $h+1$ and the chart equation. In polynomials of degree at most $D$, close their linear span under multiplication of elements of degree less than $D$ by each variable, taking linear combinations throughout. All resulting equations vanish at actual solutions. Require each degree-$D$ monomial to reduce modulo this space to a combination of lower-degree monomials, in every chart.

Use fixed such reductions. On the vector space of monomials of degree below $D$ define linear maps by multiplication by a variable followed by reduction. Evaluation at any actual solution is a nonzero simultaneous left eigenvector with eigenvalues its coordinates. Enumerate possible eigenvalue lists by starting with the whole dual space and successively intersecting with each left eigenspace of the next map, discarding zero intersections. The number of live branches is at most the dimension of the space, since their subspaces at each level form a direct sum. This requires no commutation of the chosen maps. Check every final list against the actual equations, convert to lines, and remove repetitions. All spaces have polynomial dimension for fixed $D$.

### A family with a large projective action

Take $U=\{x\in F^m : \sum_i x_i=0\}$ and $T(x,v)=\operatorname{diag}(x)v$ with $V=Z=F^m$ and $m\ge11$. Use the first $m-1$ coordinates on $U$. For $h=2$ the lines are precisely $\langle e_i-e_j\rangle$ for unordered pairs of letters. The test succeeds with $D=3$. Indeed the minors include every product of three distinct coordinate functions, including those involving $x_m=-\sum_{i<m} x_i$. In a chart $x_j=1$ all products $x_i x_l$ for distinct $i,l$ different from $j$ therefore vanish in the closure by subtracting a multiple of the chart equation. Multiplying the sum relation by $x_i$ gives $x_i^2=-x_i$ for $i\ne j$. These quadratic reductions and the chart equation reduce all cubic monomials by closure.

The lines through letter $m$ give a basis of representatives and the other lines are their pairwise differences, so property 1 holds. Any induced permutation preserves triples of dependent distinct lines. Those triples are exactly triangles, since edges of a forest give independent differences by removing a leaf. Two edges meet exactly when they belong to a triangle. The Johnson graph argument in Section 1 now bounds the action by $S_m$, and all letter permutations lift simultaneously. This group is primitive on pairs, and a transposition moves fraction $4(m-2)/(m(m-1))<1/3$. Here $r=1$. Adding unused summands in the second mode preserves the configuration and the projected group while allowing arbitrarily large kernels.

## 6. Bounding the index in an explicit group of local symmetries

The factorial condition of Section 5 can be replaced by a local test. Keep the source list and property 1. Form an explicit relational structure on $\mathcal L$ preserved by $G$. For example, for fixed $d$ color each ordered $d$-tuple of lines by
$$
\dim\bigcap_{i=1}^d\ker T(x_i,-),
$$
where $x_i$ is any nonzero vector on its line. The value is independent of scaling, and the common kernel is transported by the second-mode map. Write $E$ for the automorphism group of this structure.

**Variant.** In place of property 2 one may require that $E$ be primitive of motion less than $|\mathcal L|/3$ and $[E:G]$ be at most a fixed polynomial in the input size. No primitivity requirement on $G$ remains.

Indeed Section 3 unambiguously obtains generators of $E$. Traverse the cosets $uG$ inside $E$ by left generator moves, stopping on exceeding the cutoff. Equality of two cosets is a membership test in $G$. The Schreier differences from this traversal give generators of $G$ on success. All steps after the certificate for $E$ can be deterministic. This proves the same two UP conclusions as in Section 5.

### An example beyond the factorial condition

Fix $m\ge7$, let $r$ grow and let $\Omega=[m]^r$. Over $F=\mathbb F_2$ take $U=Z=F^\Omega$ and $V=F^{[r]\times[m]}$. Put
$$
\lambda_w(v)=\sum_{i=1}^r v_{i,w_i},\qquad
T(x,v)_w=x_w\lambda_w(v).
$$
Distinct $\lambda_w$ are nonzero and linearly independent in pairs. Thus the rank-at-most-one lines are exactly the coordinate lines. The list test succeeds with $h=1,D=2$, since the two-row minors contain a nonzero multiple of each product $x_w x_u$ for distinct words. In the chart $x_w=1$ this forces all other variables to zero by degree-two closure. Property 1 holds by spanning in the binary case.

Use the common-kernel color with $d=4$. It records the rank of each quadruple of functionals. For four distinct words this detects whether their functionals sum to zero. Indeed no three distinct functionals sum to zero since each has odd weight in the first block of coordinates. For repeated words the sum-zero question follows from equality of positions and pairwise independence. Thus $E$ preserves the number of ordered pairs $(u,v)$ solving
$$
\lambda_u+\lambda_v=\lambda_w+\lambda_z.
$$
At a position where $w,z$ differ there are two choices of the ordered letters, and at an equal position there are $m$. At Hamming distance $a$ the number is $2^a m^{r-a}$, which determines $a$.

The permutations preserving Hamming distance form $S_m\wr S_r$. To see this, in the distance-one graph the maximal cliques are exactly the coordinate lines of words varying in a single position. Edges in a common maximal clique, or opposite in an induced four-cycle, change the same position. The latter assertion follows because an induced square must change two positions alternately. These links connect all edges changing any given position, by varying the other fixed letters one at a time. Hence any automorphism permutes positions. After undoing that permutation it changes the letter in each position independently, since the sets of words with fixed letter there are the components after removing the edges of that position.

Every such permutation lifts to a tensor symmetry, by permuting word coordinates and the corresponding block and letter coordinates of $V$. Therefore $E=G=S_m\wr S_r$. This group is primitive and a transposition in one position moves fraction $2/m<1/3$. Its intrinsic coordinate count is $r$, but $2^r r!$ exceeds every fixed power of $m^r$ eventually. The local criterion thus covers examples outside the numerical condition of Section 5.

These criteria do not cover arbitrary graphs or tensors. In particular the primitive motion argument does not give a general test for high-motion groups or for rigid inputs.
