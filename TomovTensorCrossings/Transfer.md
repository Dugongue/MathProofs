# One divisor record for sparse tensors and triangulations

The grouped lift in [Primes, Theorem B](Primes.md) recovers arbitrary arrays. To preserve restrictions both ways we seek a lift by three separate split injections. We obtain this at the larger scale of Theorem C with no incidence bound on one axis.

**Theorem 1.** Fix $0<\delta<1/6$ and $A>0$. For sufficiently large $X$ put $D=X^\delta$. There are three disjoint probe sets of primes in $(D^{1/3},2D^{1/3}]$, a baseline set $S_0$ of primes in $(X,2X]$, and bounds

$$
N\asymp D^{1/3}/\log X,\qquad H\asymp X/(D\log^2 X)
$$

with the following property. Take any integral three-tensor $Z$ with dimensions at most $N$ and entries of absolute value at most $H$. Each index on the second and third axes may occur in at most $(\log X)^A$ nonzero entries. There exists a set $S$ of primes in the same interval as $S_0$ with

$$
C_S(d)=C_{S_0}(d)\quad(1\le d\le D),\qquad
T_S-T_{S_0}=(J_1\otimes J_2\otimes J_3)Z
$$

for integral split injections $J_i$. Here $C_S(d)$ counts primes in $S$ with $d\mid p+2$ and $T_S(u,v,w)=C_S(uvw)$ on the probe sets.

**Proof.** Pair probes as in Theorem C there with $n$ pairs per axis. Put $\epsilon=(\log X)^{-A-2}$. By Theorem A with sufficiently large logarithmic saving and a union bound over eight corners, fix a pairing with at most $\epsilon^3 n^3$ unusable boxes. Call a first-second pair poor if more than $\epsilon n$ third labels give unusable boxes. There are at most $\epsilon^2 n^2$ poor pairs, so all but at most $\epsilon n$ first labels have at most $\epsilon n$ poor partners.

Take $N=\lfloor n/2\rfloor$. Inject all first indices into these good first labels. Assign second indices successively to distinct labels avoiding poor pairs with their first neighbors. At each step at most $(\log X)^A\epsilon n$ labels are forbidden in addition to those already used. Assign third indices successively, now avoiding unusable boxes with the assigned pairs at their nonzero entries. The same bound applies. Thus the support embeds entirely in usable boxes.

Take $H=\lfloor M/2\rfloor$ with $M$ from Theorem A. In every usable box take $H$ primes per corner for the baseline, leaving all other boxes empty. In the embedded boxes change the count by the assigned entry times the product of the three corner signs. All counts remain between zero and $M$ and can be realized independently. These changes have zero proper margins and give precisely the injections sending a basis vector to the difference of its assigned pair. Projection to the assigned positive coordinates splits each injection. The divisor description in Theorem A proves the count identities. ∎

**Theorem 2.** The same fixed baseline realizes as differences each of the following, allowing a separate $S$ for each object.

* The flag tensor of every closed simplicially triangulated surface with at most $N$ edges and at most $N$ vertices, with arbitrary signed edge weights of magnitude at most $H$.
* Every finite profile $(a_i,b_i)$ of positive integer pairs with $\sum_i a_i b_i\le N$ and $\max_i a_i\le(\log X)^A$, over every field at once.
* Every [weighted tetrahedron](Multipliers.md) within the same weight bound, with precisely its integral multiplier sets in all powers, including after adjoining any finite integral diagonal.

For the unweighted connected surfaces covered by [the reconstruction theorem](Surfaces.md), the difference determines the triangulation with the probe pairing fixed.

**Proof.** Write the surface flags as a sum over edges of the oriented edge boundary, edge basis vector and row of the triangle boundary matrix, placing the weight on the middle vector. Each edge occurs in four entries and each face in six. The face count is two thirds of the edge count. This applies also to the tetrahedron up to signs and complementary face labels. Its zero-sum outer lattices split off the ambient lattices by subtracting the coordinate sum times a fixed coordinate vector.

For the second assertion take the direct sum of the [rectangular probes](Profiles.md) with first dimensions $a_i$ and third dimensions $b_i$. Middle degree is one and third degree at most $\max_i a_i$. The direct sum has the desired profile by separability of the two rank functions, merging equal ratios. Split injections and their left inverses give restrictions in both directions, preserved under products and change of scalars. This proves the multiplier assertion and preservation of the profile by rectangular tests.

Finally retain the positive representative per probe pair, omitting pairs with zero slices. In the unweighted surface case every original index occurs, so the result differs from the original tensor only by permutations of indices. The reconstruction result applies. ∎
