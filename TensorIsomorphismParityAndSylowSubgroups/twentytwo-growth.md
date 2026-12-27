# Growing a visible two-subgroup to a Sylow subgroup by ordinary tensor decisions

Work with based diagrams over $k=\mathbb F_3$. Select any tuple of vertices. Use $V$ for their direct sum, $G$ for the product of their general linear groups, and $H\le G$ for the **joint image** of the automorphism group. Unselected vertices and the kernel of the projection are unrestricted. Work on $H$ throughout. Ordinary TI can test feasibility with extra named pins, projections, and operator sets on the selected vertices, as in [binary decompositions](twentytwo-algebra.md). It need never return a witness.

**Theorem.** Suppose generators of any two-subgroup $D\le H$ are available. Let
$$
R=\{T\in\textstyle\prod_i\operatorname{End}_k(V_i):Td=dT\text{ for all }d\in D\}.
$$
Suppose that on each selected vertex there is a known basis of vectors $v$ with $\dim_k Rv\le w$. Then ordinary TI decisions and $2^{O(w)}\operatorname{poly}(N)$ work suffice to find generators for a Sylow two-subgroup of $H$ containing $D$. Here $N$ is input size. One can also compute the entire determinant image immediately from those generators.

With such data separately on two inputs the same bound gives the entire affine space of comparison signs and, for each attainable sign vector upon request, the matrices on all selected vertices of a single comparison realizing it. The two supplied groups need no correspondence and may be of different orders. In particular for $w=O(\log N)$ the reduction is deterministic polynomial time. If all vertices are selected it gives full search. No Sylow groups of the input automorphism groups are supplied.

For diagonal signs in given frames the hypothesis is simply a bound on repeated weights. There is **no restriction on four-term relations** or on how a weight on one vertex correlates with another. Compute the whole projected subgroup of diagonal signs using ordinary TI. Require preservation of each selected coordinate line, then fix preceding signs and test the next for a negative value, completing each success greedily. The resulting generators span by successive kernels. The coordinate vectors satisfy the bound with $w$ the largest weight multiplicity within any selected vertex. In a three-slot tensor selecting all vertices, one can equivalently compute these signs by summing the three bits at each nonzero entry and setting the sum to zero. All these tests are in the given bases.

The method combines selective matching with the polynomial-time permutation group algorithms of [Kantor, Sylow's theorem in polynomial time](https://www.sciencedirect.com/science/article/pii/0022000085900522). We use finding Sylow subgroups and conjugating two given Sylow subgroups **only on explicit polynomial-size permutation domains**. A permutation computed in an image group can be lifted to a matrix word from its generators by the usual point stabilizer tables. Carry matrix lifts through orbit traversal, sifting and stabilizer generation, and read a lift by sifting the output permutation. All products can be stored as matrices.

## Available operations

For $D\le K\le H$ a known two-group, retain the same $R$ and bases. Every element of $C_H(K)$ acts inside $R$, so the union of the sets $Rv$ on the specified basis vectors is invariant under the centralizer. It is a faithful permutation domain of size at most $(\dim V)3^w$. One can use tagged copies of the sets. The same holds for every subgroup of this centralizer. Its generators can be recovered for any marked stabilizer defined by ordinary constraints and contained in the centralizer. Go through the basis, fixing earlier vectors and asking every possible image for the next vector. On a successful branch complete just one matrix by successive image tests on the remaining basis vectors. The completed matrices generate by the point stabilizer chain. These are actual projected elements because every branch retains all comparison conditions.

For cross-comparisons in a known coset $rR^\times$ the same search uses lists $rRv$ and yields one projected matrix if feasible. Here $r$ may be an arbitrary invertible reference. These procedures have the stated time bound. They apply also if the centralizer is further restricted by added markings.

## A sequence of markings fixed by $K$

Use the splitting field, operator sets, and binary trees of the [alignment proof](twentytwo-algebra.md) on $K$. We record exactly the needed properties.

1. On each selected space mark each absolute isotypic projector individually. These are fixed by $K$. For a normalizer of $K$ there are at most the number of projectors many possible images of any one projector.
2. Within a root mark the entire unordered family at each successive level of a chosen binary split. The parent level is transitive under $K$. A nontrivial split is determined by a split conjugation eigenline in the image algebra of the stabilizer of **one** chosen parent, acting on that parent. Its two spectral projectors are transported to every other parent by $K$. Every family is $K$-invariant. After previous markings have been matched, a map normalizing $K$ has only polynomially many possible images of the next family. Try all target parents and all their split eigenlines, transport the children, and remove duplicates. Each target family is itself $K$-invariant. These lists follow from the matrix algebra and eigenline argument of the alignment proof, with no Sylow assumption.
3. On each root the leaves $e_i$ give a set of nonzero corners $e_j h e_i$ for $h\in K$. It has polynomial size because stabilizers act as scalars on leaves, with two-power orders bounded by four times the maximum dimension. Mark the **unordered** corner set. Its image under a normalizer is determined by the previous levels. The union of all corner sets spans the respective image algebras. The pointwise stabilizer of the corners in $H$ is $C_H(K)$, since every element of $K$ is a sum of corners on each vertex and each corner belongs to its image algebra.

All unordered sets are encoded without repetitions. Their permutations are forced by the action on the selected spaces. If a proposed target prefix was obtained from the source prefix by a normalizer, it has these same properties. In particular the construction of the next trial list uses only the current target prefix and $K$, even when the normalizing map realizing the prefix has yet to be found.

Write $H_0=H$, and let $H_i$ be the stabilizer in $H$ of the first $i$ markings, ending at $H_t$. All contain $K$. At a completed target sequence obtained by the same rules on $K$, the pointwise corner stabilizer is again $C_H(K)$.

### The last stabilizer

Set $J=H_t$, and let $\pi$ be its permutation action on the corner sets. The kernel $C=C_H(K)$ is known by the small-domain procedure. We can also find generators of $\pi(J)$ with lifts in $J$. Use successive point stabilizers on the union of the corner sets with ordinary decisions. Complete a feasible branch by matching all remaining corners individually. To obtain an actual lift, solve the corner intertwining equations on each vertex for an invertible rational reference $r$. The semisimple rank-increase proof in the alignment note applies since a genuine matching exists. More explicitly, the source and target coefficient algebras of the corners are semisimple, and are identified by a genuine invertible solution. For a partial solution its kernel and a complement to its image are isomorphic by semisimple cancellation. Project equivariantly onto these two spaces by linear equations, and test the basis solutions between the projections to increase rank until full. Every actual solution lies in $rR^\times$, so finish by the small-domain procedure. The same construction works between any two completed feasible sequences on $K$.

We now either prove $K$ is Sylow in $J$ or find a strictly larger two-subgroup containing $K$ in $J$.

* Find a Sylow two-subgroup $T$ of $C$ on its faithful permutation domain. The central group $Z(K)=K\cap C$ is contained in $T$. If $|T|>|Z(K)|$, use $KT$, a strictly larger two-group since $T$ centralizes $K$.
* Otherwise $Z(K)$ is Sylow in $C$. Hence $K$ is the **unique** Sylow subgroup of $CK$. Indeed $K$ is normal there and the index is odd. The order of $Z(K)$ for these tests is $|K|/|\pi(K)|$. Compute $|K|$ on a faithful small domain for $K$ itself. Take a basis in each leaf over the splitting field and the union of the orbits of these vectors. Each orbit has size at most the number of leaves times the bound on scalar orders, since each leaf stabilizer acts by scalars. The union contains a basis.
* If $\pi(K)$ is Sylow in $\pi(J)$, the order formula shows $K$ is Sylow in $J$. Otherwise obtain a Sylow subgroup of $\pi(J)$ containing $\pi(K)$ as explained below, and inside it take an element outside $\pi(K)$ normalizing $\pi(K)$. Lift to $g\in J$. It normalizes $CK=\pi^{-1}(\pi(K))$, hence also its unique Sylow subgroup $K$. Raise $g$ to the odd part of $|G|$. The resulting two-element still has image outside $\pi(K)$, because raising to an odd exponent generates the same cyclic subgroup of a two-group. Adjoin it to $K$.

For the last operation use [Kantor's Sylow embedding algorithm, Section 7](https://darkwing.uoregon.edu/~kantor/PAPERS/ptimeSylow.pdf) on the permutation group $\pi(J)$. In the resulting two-group $Q$ use the lower central series $\gamma_1=Q$, $\gamma_{s+1}=[\gamma_s,Q]$. Choose the last term not contained in $\pi(K)$. Any generator of this term outside $\pi(K)$ normalizes $\pi(K)$ because its commutators with $Q$ lie in the next term. The series reaches one by nilpotence and has length bounded by the logarithm of the order plus one. Each step uses normal closure of pairwise generator commutators in $Q$, which suffices by commutation in the quotient. Add conjugates by generators while the subgroup grows, using point stabilizer tables for membership and compression. This is polynomial on the given domain.

## Ascending through the markings

Suppose we now know $K$ is Sylow in $H_i$. Let $F_i$ denote the $i$th mark. Generate the trial list of images of $F_i$ with all preceding marks held fixed, as above. Keep distinct trials and use ordinary TI for feasibility within $H_{i-1}$.

**The successful trials are precisely the orbit of $F_i$ under $N_{H_{i-1}}(K)$.** Inclusion of that orbit was part of the list construction. Conversely a feasible target mark has stabilizer conjugate to $H_i$ and contains $K$ by construction. Therefore $K$ is Sylow in both stabilizers. Adjust any realizing element by Sylow conjugacy in the target stabilizer. This gives a normalizing element realizing the same trial.

If the number of successful trials is odd, $K$ is Sylow in $H_{i-1}$. In fact the stabilizer in the normalizer is $N_{H_i}(K)$, with Sylow subgroup $K$. Odd orbit size makes $K$ Sylow in $N_{H_{i-1}}(K)$. If it were properly contained in a two-subgroup of $H_{i-1}$, its normalizer inside that two-subgroup would strictly contain it by the lower central series argument. This is a contradiction.

If the number is even, we need **actual normalizing matrices**. For each successful trial continue the matching along the rest of the source sequence, using the target families from $K$ and retaining the previous matches. At every step a normalizing map exists before the step, so some trial succeeds. Every success preserves $K$ on both sides. In all later source stabilizers $K$ remains Sylow by containment in $H_i$. Thus the adjustment argument applies after each choice. At the last stage obtain some actual $h$ matching the two complete sequences, by corner matching and the small-domain procedure. This $h$ may fail to normalize $K$.

Both $K$ and $h^{-1}Kh$ are Sylow in the original terminal stabilizer $J$. The images in $\pi(J)$ are Sylow, so use permutation Sylow conjugacy to find and lift $j\in J$ with
$$
\pi(j)^{-1}\pi(h^{-1}Kh)\pi(j)=\pi(K).
$$
The group $(hj)^{-1}K(hj)$ is now inside $CK$, where $K$ is the unique Sylow subgroup as proved above. Hence $hj$ normalizes $K$ and retains the desired trial. This step is why matching just the lines of a decomposition would have been insufficient.

Take the group generated by one such lift per successful image. It acts transitively on the successful list, hence its permutation image there has even order. On this list take a nonidentity element of a Sylow two-subgroup of that image and lift it. Raise the lift to the odd part of $|G|$ to obtain a two-element still acting nontrivially. It normalizes $K$ and lies outside $K$, since every trial is fixed by $K$. Adjoining it gives a strictly larger two-subgroup of $H$.

## Iteration and sign recovery

Start at $K=D$. Each strict enlargement retains $D$. Rebuild the entire marking sequence for the new group. There are at most $\log_2 |G|$ strict enlargements, and the list lengths stay polynomial by compression on the faithful leaf-vector domain of the new group. For one construction there are polynomially many marks and trials, and the even-orbit step needs only one completion per successful trial. All group operations take polynomial time on domains of size at most $3^w\operatorname{poly}(N)$. The odd part of $|G|$ is obtained from the general linear order formula and used by binary powering. If ascent reaches $H_0$ without enlargement we have found the required Sylow subgroup.

For two inputs apply the procedure separately, then use the [Sylow alignment argument](twentytwo-algebra.md) to obtain one feasible correspondence of the individual corners, or reject by ordinary comparison. Its reference and the lists $rRv$ give one actual projected comparison. Every binary determinant product on the projected automorphisms has its entire image on a Sylow two-subgroup by odd index. Thus the generators already found supply the direction space of the signs by binary linear algebra. Multiplying the comparison by products of the generators realizes any requested sign vector.

## A useful way to get the starting group

One can also start from any visible decomposition on the selected spaces into blocks of at most $b$ ternary dimensions with $b=O(\log N)$. Require preservation of the unordered set of the associated projections on each selected vertex in a self-comparison. The projected stabilizer of this mark acts faithfully on the union of all nonzero vectors in the blocks. Compute its generators with ordinary TI by the point stabilizer procedure, then take any Sylow two-subgroup of that permutation group and use its lifted matrices as $D$. No claim is made that $D$ is already Sylow in $H$. The search above applies if the test on $Rv$ succeeds on supplied bases. One may check the individual coordinate and block vectors for this test and use any spanning subset that passes.

The groups used to start the two sides can arise from entirely different markings, which are **discarded** before growth. For example if both sides have diagonal weights of multiplicity at most two on all selected vertices, growth works even when the weights form a large binary affine space and no matching of the input signs is supplied.

## Limit

For a trivial projected automorphism group the only possible $D$ is trivial. Then $Rv$ is the full vertex for every nonzero vector there. The same happens for scalar actions. The proof supplies no polynomial bound in these cases with large selected vertices. A means of handling these remaining multiplicity spaces is needed for the unrestricted reduction.
