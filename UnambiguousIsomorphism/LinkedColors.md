# Comparing linked two-homogeneous actions on many named sets

Let the domain be split into arbitrarily many **named** sets $\Omega_i$ of total size $n$. Maps must respect names. Suppose objects on this domain have a group of automorphisms and that all comparisons, when nonempty, form the corresponding coset. Write $H$ for the full group on the source and $H_i$ for its projection on $\Omega_i$. We say the actions are two-homogeneous when each $H_i$ is transitive on unordered pairs in its set. Singletons are allowed.

Assume comparisons can be found inside a specified coset of a group of class $\Gamma_b$, returning the full intersection as a coset or reporting it empty. Here $\Gamma_b$ means all nonabelian composition factors are isomorphic to subgroups of $S_b$, with $b$ fixed but available as large as needed. For bounded-arity structures this is polynomial by set transport on tuples. We also use polynomial intersection with an arbitrary permutation group when one group is of this class, including the coset version. See [Luks and Miyazaki, Introduction and Section 2](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf) for the algorithms and background. Such groups are closed under subgroups, quotients and extensions.

**Theorem A.** Given both full groups with two-homogeneous actions, comparison can be decided in deterministic polynomial time, including recovery of an actual comparison when one exists. The number of named sets is unrestricted.

**Theorem B.** Suppose $H$ is a proposed subgroup of the actual full group $K$, and the actions of $H$ are two-homogeneous. There is a deterministic polynomial-time test for a proper extension, complete under the condition
$$
                     H_i^\infty=K_i^\infty\qquad\text{for all }i,
$$
where the superscript means the last term of the derived series. Without the condition, any reported proper extension is still genuine. In particular, if $H=K$ it never reports a proper extension. No generators for $K$ are needed.

The key point is that the comparisons of simple quotients must agree across linked sets. Listing one outer automorphism for every set independently would allow an exponential number of choices. Instead one uses a solvable subgroup at one representative set of each linked part. At the other sets, the remaining choices above a specified action on the common simple quotient are solvable too.

## 1. The local groups

We use [Two-homogeneous groups](TwoHomogeneous.md), including the classification input and its field and conjugator algorithms. Ignore sets of bounded size for the moment, using a fixed cutoff large enough for those results. On these omitted sets we will always allow arbitrary permutations as a direct product of symmetric groups of bounded degree in any final transport test.

On every remaining set either the group is solvable or the perfect residual $F_i=H_i^\infty$ has just one nonabelian simple section in a composition series. More precisely the nonsolvable possibilities for $F_i$ are

* a nonabelian simple doubly transitive group, or
* $V\rtimes M$ in an affine action, where $V$ is the translation group and $M$ is the perfect linear group $\mathrm{SL},\mathrm{Sp}$ or $G_2$ of the transitive linear list.

In the affine case, adding $-I$ to the linear group does not change the residual, because the enlargement has abelian quotient over the original group. The linear quotient by $M$ is solvable and $[V,M]=V$ by irreducibility, proving the description. In both cases $F_i$ itself is doubly transitive. Write $R_i$ for its solvable radical and $S_i=F_i/R_i$. In the first case $R_i=1$ and in the second $R_i=V\rtimes Z(M)$ of polynomial order. In either case any normal subgroup of $F_i$ mapping onto $S_i$ is the whole of $F_i$, by perfectness.

All this data can be used without constructing a table for $S_i$. Derived groups, socles and solvable radicals are available for permutation groups by [Kantor and Luks](https://darkwing.uoregon.edu/~kantor/PAPERS/quotient.pdf) and standard permutation group operations. For $F_i$ one can also obtain $R_i$ directly from the socle and the center of the origin stabilizer in the affine case. Use the affine coordinates coming from the regular elementary abelian socle. A quotient map onto a coordinate, including a lift of a specified element, is implemented by imposing the images of its points successively.

### Solvable locations

In large degree solvable actions here are affine with the enlarged stabilizer $J^+$ inside $\Gamma L_1(p^d)$, with $p^d=|\Omega_i|$. There is just one field of size $p^d$ in the endomorphism algebra normalized by $J^+$. Indeed in any one such description take the cyclic linear scalar intersection $C$ of index at most $d$. It has order at least $(p^d-1)/d$. The subgroup $C^d$ centralizes every candidate field because the field automorphism group has order $d$. Its order exceeds $p^{d/2}-1$ in large degree. Consequently it generates the first field as an algebra, and its commutant is just that field. Find this unique field by the scalar field lemma of [Two-homogeneous groups](TwoHomogeneous.md).

Any solvable two-homogeneous overgroup uses the same translations and the same field. Thus it lies in a known solvable affine semilinear group. Likewise every conjugator between two such actions is in one known solvable coset, obtained using a field isomorphism and choices of origins and one-dimensional bases.

### Prescribing the conjugation on one simple quotient

For a nonsolvable location put $N_i=N_{\operatorname{Sym}(\Omega_i)}(F_i)$. Section 6 of [Two-homogeneous groups](TwoHomogeneous.md) lists a polynomial set of conjugators modulo $F_i$ between two copies of the residual action, by applying the result to the doubly transitive groups $F_i$ themselves. Filter by actual conjugation of generators and equality of order. In particular we have $N_i$ by generators and representatives modulo $F_i$.

We will also need all conjugators between two residual actions inducing a **specified** isomorphism between their simple quotients. Suppose this specification is given by pairs of lifts generating the graph of the isomorphism modulo the radicals. The following procedure lists all solutions in polynomial time.

For two simple actions, fix the image of one point and propagate along the generators using the corresponding target generators. Transitivity leaves at most one choice for each first image. Mixed affine and simple types cannot be conjugate. For two affine actions identify translations and origins, using the socles. Factor off any target translation, so that a conjugator must be linear over the prime field. Pass from the paired lifts to their linear parts in $M,M'$ and adjoin the two centers independently, obtaining a group $L\le M\times M'$. It is the full preimage of the specified graph in the quotient by the two centers.

If the prescribed map lifts by conjugation, there is an actual isomorphism $M\to M'$ inducing it. Then $L$ is the product of the graph of that isomorphism and the central kernel. Since $M$ is perfect, $L'$ is exactly that graph. Test the graph condition by the projections and orders, rejecting on failure. Solve the linear intertwining equations for the paired generators of $L'$. The solution space has at most $|V|$ elements by evaluation at a nonzero vector and irreducibility. Take all invertible solutions and restore the target translations. This gives precisely the desired list.

In particular the kernel of $N_i\to\operatorname{Aut}(S_i)$ is solvable. In simple type it is the centralizer of a nonregular doubly transitive group, hence trivial. In affine type it consists of translations and the linear centralizer of $M$, by the graph argument for the identity specification. The latter is the multiplicative group of a finite field by irreducibility. Consequently $N_i/F_i$ is solvable by solvability of the outer automorphism group of a finite simple group.

## 2. Linked sets

Project $H$ to the product over the large sets and take the perfect residual $P$ there. This is also the projection of $H^\infty$. It acts trivially at the solvable locations and projects onto $F_i$ at every other location. Its image in $\prod S_i$ is a product of full diagonal groups on disjoint parts of the nonsolvable indices, with isomorphisms identifying the simple quotients in each part. Call the indices of one part **linked**.

For clarity, a subdirect product of nonabelian simple groups has this description by induction. Project away the last coordinate. The kernel on the other coordinates maps normally into the last simple factor. If it surjects, the factor splits off. If trivial, the last coordinate is given by an epimorphism from the previous product of diagonal factors. The factor images are commuting normal subgroups, so exactly one maps onto the last group, by an isomorphism.

Moreover $P$ itself splits into the product of its groups supported on the individual parts. For one part take the preimage in $P$ of its diagonal simple group with other entries trivial and take the perfect residual of this preimage. The result still maps onto that diagonal group, and vanishes on all outside factors since there its images lie in solvable radicals. The product of the resulting normal groups has solvable quotient in $P$ because together they map onto the whole simple image. Hence they generate $P$ by perfectness. In particular **truncating** any element of $P$ to a part, setting other coordinates to the identity, gives an element of $P$.

To detect the parts in polynomial time, test whether the kernel on one location projects solvably to another. Within a part it does, by the diagonal description. Between parts it projects onto the whole residual there, by the splitting. The quotient identifications need no tables. To transfer a class from one location to a linked one, lift a representative in $F_i$ through $P$, project to the other location and work modulo its radical.

## 3. A group and a coset respecting the links

On the large sets suppose we are given two such systems of residuals and simple identifications. If the nonsolvable locations or the partition differ, no comparison conjugating the full groups is possible. Require that a candidate family of bijections conjugate each nonsolvable residual action to the corresponding target residual action. Require also that the induced isomorphisms between the simple quotients respect every identification inside a part. On solvable locations use the affine semilinear cosets of Section 1. These requirements give an empty set or a coset of a group $E$ on the source, where $E$ is defined by the same requirements for self-maps.

Here is a polynomial construction. For each part choose a pivot $i$ and try one pivot conjugator from each coset modulo $F_i$ as in Section 1. For every other $j$ in the part, the required map between the simple quotients is forced by the map at $i$. To prescribe it on generating elements of $F_j$, lift each generator through the source $P$, project to $i$, conjugate by the pivot map, lift through the target counterpart of $P$, and project to $j$. These pairs give exactly the input for the prescribed conjugation procedure. Test all $j$ separately. If all succeed, one choice at each gives a map on the part.

Taking pivot representatives suffices because the source $P$ projects onto $F_i$ and is closed under truncation to the part. For the self-map group take $P$, one such simultaneous lift per successful pivot trial on each part, and the independent kernels of the actions on the simple quotients at the nonpivot locations. Include the stated solvable location groups. These generate $E$. Indeed after correcting a pivot by $P$ and then cancelling a listed lift, one has the identity on that pivot and only the independent kernels remain in its part.

**Solvable supplement.** Put $R=\prod_i R_i$ on the nonsolvable locations. Then $PR$ is the whole preimage within $\prod_i F_i$ of the product of diagonal simple groups, acting trivially on solvable locations. It is normal in $E$ by the link condition. Moreover $E/PR$ is solvable. Indeed an element of $E$ lying in $\prod_i F_i$ induces inner automorphisms matching throughout each part. Since the simple groups are centerless, its entries themselves match modulo the radicals. Thus $E\cap\prod_i F_i=PR$, and the conclusion follows from solvability of $N_i/F_i$ and of the additional solvable location groups.

Use the relative version of [Sylow descent](SylowDescent.md) on $PR\triangleleft E$. It gives $D\le E$ with $E=DPR$ and $D\cap PR$ nilpotent. Thus $D$ is solvable. Since $R$ is solvable and normal in $E$, we obtain a solvable group $U=DR$ satisfying
$$
                               E=U P .
$$
This argument avoids requiring $P$ itself to be normal in $E$.

## 4. The two algorithms

For Theorem A every actual comparison lies on the large sets in the coset $fE$ constructed in Section 3. If there is one, a source automorphism brings its large-set action into $fU$ by the last equality and the lifting of $P$ to $H$. On the small sets allow all name-preserving bijections. This gives one transport problem for a $\Gamma_b$ coset, with $b$ the size cutoff. A successful map is checked against the actual objects by the transport test, and this proves Theorem A.

For Theorem B suppose first that the residual condition holds. On the large sets the projected perfect residual of $K$ contains $P$. In the simple quotient product the new diagonal partition must refine the old one. Indeed two indices previously independent still see every pair of simple elements, and a surviving identification is forced by the original one.

Test for splitting as follows. For each generator $h$ of $P$, find the intersection of $K$ with the product of the cyclic groups $\langle h_i\rangle$ at the large locations and the unrestricted symmetric groups on the bounded sets. This is one $\Gamma_b$ test. Check if any returned generator lies outside $H$. If some part splits in the new partition there must be such a witness. Take a generator nontrivial on one simple quotient in the part. Truncate it to the new part containing this quotient. By Section 2 for $K$ it lifts into $K$, and the resulting element violates the original diagonal constraint. Its small-set action is allowed in the test.

In the absence of splitting, every member of $K$ acts on the large sets in $E$, since it respects the common simple quotient identifications, and the solvable overgroups are covered by Section 1. Intersect $K$ with $U$ times the unrestricted small-set groups, reporting a proper extension if any generator lies outside $H$. If $K>H$, an element of $K\setminus H$ can be corrected by a member of $H$ lifting a suitable member of $P$ to lie in this search group, so detection is assured. This proves Theorem B, including unconditional soundness since only actual generators outside $H$ are used.

The tests use supplied groups and restricted transport. In particular Theorem B by itself is silent about a newly appearing or enlarged perfect projection. That case requires another argument.
