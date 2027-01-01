# Conjugating solvable actions with movable tuple orbits

A single coset can allow exponentially many correspondences between tuple orbits. An application to nilpotent groups uses only ordered pairs and needs no group or order as input.

Fix $d\ge 5$. In this note $\Gamma_d$ means groups whose **nonabelian** composition factors embed in $S_d$. Cyclic factors are unrestricted, unlike in $\widehat\Gamma_d$ in [Roots](Roots.md). We keep $d$ constant. For a permutation group $A$ on $\Omega$ put
$$
        L_s(A)=\bigsqcup_{j=1}^s A\backslash\Omega^j ,
$$
tagged by length, allowing repetitions. A bijection $f$ conjugating $A$ onto $A'$ induces a bijection $\bar f$ on these labels.

**Theorem 1.** Given two solvable permutation groups by generators and a coset $uP$ of bijections between their $L_3$ sets, $P\in\Gamma_d$, one can compute in deterministic polynomial time the full coset
$$
          \{ f\colon\Omega\longrightarrow\Omega'\text{ bijective}:
               fAf^{-1}=A',\ \bar f\in uP\},
$$
or emptiness. One can simultaneously impose preservation of any explicitly given fixed-arity relations. For supersolvable groups $L_2$ suffices.

We adapt the local tests and lifts of [Kaled, Sections 3–4](https://hexagonmath.org/pdf/2612.12758v1#page=6). There a specified orbit matching allows noncanonical chains to be transferred to the target. Here we construct a hierarchy independently on each side that all conjugators respect. We keep the initial matching variable throughout, and impose group conjugacy at the end. We do not use a GI decision oracle.

## 1. An invariant hierarchy

For each transitive constituent use its faithful induced group $U$. We build a rooted tree with the points as leaves and the constituent as root. One-point constituents need no further work.

For a nonsingleton take the last nonidentity term of the derived series of $U$, an abelian characteristic subgroup. Choose the smallest prime $p$ dividing its order. Its subgroup $V$ killed by $p$ is nontrivial elementary abelian and characteristic in $U$. On each $V$-orbit $B$, the image $W$ of $V$ acts regularly, since a faithful transitive abelian action is regular. These orbits all have the same size greater than one. The setwise stabilizer $U_B$ acts by conjugation on $W$ and acts affinely on $B$ in coordinates with any chosen origin. Write $J$ for its linear image.

Form the sum $S$ of the minimal nonzero $J$-submodules of $W$. This is a nonzero completely reducible module. Indeed each minimal summand either meets an accumulated submodule trivially or is already contained in it. The group $W$ has size $|B|$, so all its vectors are available. Compute the invariant span of each nonzero vector and test whether each nonzero vector therein generates that same span. This lists the minimal submodules. The $S$-orbits in $B$ give the first blocks above the leaves. All choices of subgroups and partitions commute with conjugating bijections.

The stabilizer of such a block induces the affine group with translations $S$ and linear image $J|_S$. Indeed a member of $U_B$ can be followed by a translation to fix an origin in the block. Conversely a block stabilizer must preserve $B$. Repeat on the induced action on the blocks, placing its tree above them. The degree at least halves each time. All child actions are induced by the corresponding full node stabilizers, since the quotient group is an image. Thus the local action on the children of each internal node has the form
$$
                           R=E\rtimes M ,
$$
where $E$ is an elementary abelian translation group, $M$ is solvable and completely reducible, and every genuine conjugator transports the chosen translation groups. For supersolvable $U$ the irreducible summands are lines. Indeed the local affine group is supersolvable, and intersecting a normal series of prime cyclic factors with $E$ supplies an invariant flag with one-dimensional steps.

The forest has polynomial size. Use standard polynomial-time permutation group operations throughout. In particular the subgroup killed by $p$ in the abelian term can be computed as the kernel of its $p$th-power homomorphism, given on generators. Coordinates in each regular image are obtained by listing that image, extending a basis and identifying elements by their effect on an origin.

## 2. Local tests with variable images

We recall the version of [Kaled, Lemma 4](https://hexagonmath.org/pdf/2612.12758v1#page=6) needed here. Work in a coset of data maps with group in $\Gamma_d$. The data include indices $i$ with private finite sets. A map $t$ must have a local witness bijection at $i$ to the private set at $t(i)$. Suppose the witnesses respect identity, inverse and composition together with the data, and for a fixed index image the full coset of successful joint maps is computable in polynomial time. Then the data maps admitting witnesses at all indices are computable in polynomial time.

Indeed for a source subgroup-invariant domain of indices the successful maps are closed under $uv^{-1}w$ by composing witnesses. Split intransitive domains into orbits and process successively. In a transitive domain of size $m>1$ take a maximal proper invariant equivalence, allowing equality, by successively adjoining pair orbits and closing under equivalence while staying proper. Its primitive image on $h$ classes has order at most $h^{c_d}$ by the [Babai–Cameron–Pálfy bound](https://doi.org/10.1016/0021-8693(82)90323-4) for fixed $d$. Enumerate this image, processing the classes successively under the kernel for each trial. Merge successful cosets by taking one representative, the right groups and differences from the chosen representative. The number of singleton calls is bounded by $m^{c_d+1}$ since $h^{c_d}h(m/h)^{c_d+1}=m^{c_d+1}$ and the same power is superadditive on a disjoint split. All other costs are polynomial per node, with generators compressed.

For independent witnesses we can then lift the surviving maps jointly. Lift a representative and generators by using the local tests at prescribed data maps and taking differences. Adjoin the product of the local kernels. When these kernels belong to $\Gamma_d$, so does the new group. This class is closed under extensions and subquotients by the minimal surjecting subgroup argument of [Roots, Section 1](Roots.md), ignoring cyclic factors. We use polynomial string transport on explicit fixed-arity relations and conjugation of subgroups in a $\Gamma_d$ coset, as in [Luks and Miyazaki, Theorems 1.1, 1.2 and 3.7](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf).

## 3. Carrying the labels down the forest

Take $s=3$ or $2$ as appropriate. Keep the data on $L_s$ throughout. Match arities and identify the roots by their length-one labels. At each depth respect leaf status, stopping on finished branches. For $1\le j\le s$ form the $A$-orbits of ordered $j$-tuples of children of a common parent at this depth. They are a quotient of a subset of the original length-$j$ labels. Project tuples of leaves to their ancestors at the specified child depth, using just tuples for which the required children exist and have a common parent. Every child tuple is reached and projection is equivariant. Transport the subset and its equivalence of having the same projected label, then adjoin the induced maps on the quotient. These are unary and binary tests on the original labels.

Write $[v]$ for this projected label. Within a parent $B$ with child set $\Delta_B$, two child tuples have equal label exactly when they are equivalent under the local group $R_B$. An element carrying one tuple to the other must fix the parent of their first entries. For a current data map $t$ require an affine bijection $h\colon\Delta_B\to\Delta'_{tB}$ transporting the indicated translations, conjugating the local groups and satisfying
$$
                         t[v]=[h(v)]'\qquad(1\le |v|\le s).
$$
These requirements compose and invert. Every actual conjugator with its own label data satisfies them. For fixed parent image we give the algorithm below.

The local kernel over identity data lies in the $s$-closure of $R_B$, the permutations fixing every $s$-tuple orbit setwise. For $s=3$ this is solvable by [O'Brien, Ponomarenko, Vasil'ev and Vdovin](https://arxiv.org/abs/2012.14166). For $s=2$ we prove solvability directly below using the affine restriction. Thus Section 2 attaches the child maps at all parents. Iterate down the forest without enumerating global choices. Finally impose the actual tuple incidence relation between the labels and the leaves, the conjugation of $A$ onto $A'$ on the leaves, and the required extra relations. To test conjugation extend the two groups trivially outside the leaf sets. Project to the leaves. These last tests imply soundness, and every sought map induces data surviving every step. This argument seeks conjugators, since arbitrary tuple transporters need not respect the chosen hierarchies.

## 4. The fixed parent calculation

Fix the image parent. Require equal characteristic and degree. Choose a source origin, trying all target origins as its image. In these coordinates $h$ must be a linear map from $E$ to $E'$ conjugating $M$ onto $M'$. We first recover its action on the set of **all** irreducible submodules, not just a chosen decomposition.

A pair label in this parent specifies an $M$-orbit of differences, because translations are transitive. Restrict the data to transport the set of labels occurring in the parent at each length. For nonzero differences mark the pair labels whose orbit spans an irreducible submodule, and identify two marked labels if their spans agree. This is a subset and an equivalence on labels. Impose their transport. Every irreducible submodule occurs, and there are at most $|E|$ of them. Append the induced action on this index set to the data.

For each irreducible $D$ ask for a linear bijection to its indicated $D'$ conjugating the restricted linear groups and respecting the labels on tuples of length at most $s$ in $D$. These labels are precisely the orbits there of $D\rtimes M^D$, with $M^D$ the induced linear action. Indeed if an affine element takes even the first entry from $D$ into $D$, its translation lies in $D$. The restricted affine group is primitive by irreducibility.

For a fixed image $D'$ the required linear maps can be listed in polynomial time. In the supersolvable case they are maps of lines. Otherwise use [Rigid, Lemma 2](Rigid.md) for the two primitive affine groups. Expand the representatives by the target group, whose order is at most $|D'|^4$ by [Seress's theorem](https://doi.org/10.1112/jlms/53.2.243). Retain the linear conjugators. For each candidate prescribe the corresponding label images as point constraints on the data coset. Merge the successful joint cosets, valid because these conditions respect composition and inverse. Over identity data the kernel is contained in the solvable 3-closure in the triple case, and in the scalar group of a line in the pair case. Section 2 therefore adds the maps on all tagged submodules simultaneously.

Now identify occurrences of the same vector on different tagged copies, by imposing transport of an equivalence relation. Project to their union $F$ containing zero. To extend to $F+F$, impose the relation
$$
                         x+y=z+w\qquad(x,y,z,w\in F)
$$
and take the induced map on the quotient of $F^2$ by equality of sums. Keep consistency with the old points by $x=x+0$. Repeat until the entire space is reached, as the irreducibles span by complete reducibility. All sets have size at most $|E|$ after each projection. Each nonfinal round strictly enlarges the union unless it is already a subgroup and hence the whole space. Reject mismatched stages. Impose the addition table, the conjugation of the linear groups and every required tuple-label equation on the whole space. These are polynomial filters in $\Gamma_d$. A true map passes the sum tests, and the last filters certify every output.

Merge over the images of the origin after returning to the original affine coordinates and projecting away auxiliary choices. The result is exactly the joint local coset. For $s=2$ its kernel over the data has a point stabilizer acting on each irreducible line by scalars since the line labels are fixed. These lines span, so the stabilizer embeds in a product of abelian groups. All translations are in the kernel of the local label conditions and normalize the local group. Together with the point stabilizer they give a solvable group. This finishes Section 3. The two uses of Section 2, on parents and on irreducibles, have constant nesting depth. Forest levels are processed successively, retaining compressed generators. This proves Theorem 1. $\square$

## 5. Consequences for hidden graph groups

For $s=2$ or $3$ use any fixed polynomial-time isomorphism-invariant coloring of ordered $s$-tuples. Colors have common names across graphs. The condition below bounds the number of **orbits** of each color, allowing the orbits themselves to be arbitrarily large. It can also be used with any polynomial-time invariant subdivision of colors. A bound $d$ for length $s$ works for all positive shorter lengths by padding with repeats of the last entry.

**Theorem 2.** On pairs of graphs with nilpotent full groups, if each color of ordered pairs contains at most $d$ full-group orbits on each side, full group recovery and full comparison including emptiness are unambiguous polynomial time. In particular GI is in promise $\mathsf{UP}\cap\mathsf{coUP}$ on this domain. No orbit count, order or generator is supplied.

**Proof.** Guess the canonical subgroup table of [Primitive Actions, Section 1](../GraphPrimitiveActions/README.md) for $H$. Verify $H\le G=\operatorname{Aut}X$, nilpotence and the color bound for the actual orbits of $H$. Use Theorem 1 with the product of symmetric groups on labels of each length and color. This product belongs to $\Gamma_d$. Imposing the graph gives exactly $N_G(H)$, because every graph automorphism normalizing $H$ preserves the label colors. Require $N_G(H)=H$.

Every proper subgroup of a finite nilpotent group is strictly contained in its normalizer. In the upper central series take the first term outside the subgroup. Its commutators with the subgroup lie in the previous term and hence in the subgroup. Thus on the promise only the full group passes. Its table does pass, and that table is unique. On the two recovered groups use the analogous color-preserving coset between their labels, rejecting mismatched counts. All graph isomorphisms conjugate the full groups. Hence Theorem 1 yields exactly the full comparison coset. $\square$

This proof uses just the line case of Section 4. It is independent of [Rigid](Rigid.md) and of the refinement preprints. Nilpotence is a promise on **the full group**. A self-normalizing nilpotent subgroup need not be the full group in a general graph.

**Theorem 3.** The same comparison conclusion holds in the following two cases with one additional integer given as a promise.

* The groups are supersolvable, at most $d$ pair orbits occur per pair color, and the integer is the combined number of ordered-pair orbits on the two graphs.
* The groups are solvable, at most $d$ triple orbits occur per triple color, and the integer is the combined number of ordered-triple orbits.

**Proof.** For either arity $s$, guess two canonical subgroup tables and check containment in the graph groups, the respective group property, color bound and combined count. Solvability is tested by the derived series, supersolvability by prime orders of the chief factors. Each subgroup orbit partition refines the corresponding true one. Equality of combined counts forces both partitions to be exact.

For a subgroup $H$ whose $s$-orbits agree with the full group $G$, its $s$-closure equals $G$. It contains $G$ and preserves adjacency and vertex colors since $s\ge2$ and tuple entries can repeat. Compute the closure by Ponomarenko and Vasil'ev for [supersolvable groups at arity two](https://arxiv.org/abs/1912.10217) or [solvable groups at arity three](https://arxiv.org/abs/2304.02817). Require equality to $H$, forcing exactly one pair of passing tables. Apply Theorem 1 as in Theorem 2. $\square$

For solvable groups one may also compute **pure triple-orbit transport**, without requiring conjugation of the original groups. Replace each by its 3-closure. These groups are solvable, have exactly the same labels, and any bijection taking the entire triple-orbit partition onto the other conjugates the two closures. This follows directly by transporting the permutations fixing each triple orbit setwise. Apply Theorem 1 to the closures. There is no analogous use here of solvability of a general 2-closure.

**An application of the higher closure theorem.** Fix $a\ge 5$. For graphs with full groups having no section isomorphic to $\operatorname{Alt}(a)$, just the combined number of ordered quadruple orbits gives unambiguous full group and order recovery and promise $\mathsf{UP}$ for positive comparison. Apply the same refinement and closure proof with $s=4$ and [Ponomarenko and Vasil'ev, Theorem 1.1](https://arxiv.org/abs/2612.38479). Once subgroup containment has been checked, every guessed group meets their section restriction on the promise. Positive comparison uses the least-map test of [Descent](Descent.md). No per-color bound is needed for this last result. It does not supply a negative comparison certificate.

The counts here have logarithmic bit length and depend on the inputs. They are not length-only advice. In particular a wrong count is not excluded by the promised-count verifier. On rigid graphs the ordered-pair orbit bound in Theorem 2 would require each pair color to contain at most $d$ actual ordered pairs. The theorem does not provide such a coloring for arbitrary rigid graphs.

