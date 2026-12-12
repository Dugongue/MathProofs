# Two-sided tensor comparisons with arbitrarily permuted copies

## 1. A polynomial cost for all matchings

Consider the following question about the [special-linear tensor isomorphism problem of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/pdf/2306.03135). What can ordinary tensor comparisons discover about a hidden transporter, if the oracle can compare many copies in either direction and match them in any order?

For ordered copies over finite fields, the earlier [structure-query theorem](../TensorStructureQueriesSeeOnlyDeterminants/Proof.md) gives a barrier. In [the height argument over the rationals, §6](../HeightBarrierForTensorSearchOverQ/Proof.md), the bound for permutable two-sided copies has a factor equal to the number of matchings. That factor could be factorial even when the question was short. Here we replace it by a fourth power of the number of slots. The proof also works for the finite-field decision problem.

Let $k=\mathbb Q$ or $\mathbb F_q$, $n\ge5$, $G=GL_n(k)$ and $S=SL_n(k)$. Let $T$ be an ordered tensor in $(k^n)^{\otimes3}$ whose stabilizer in $G^3$ consists precisely of scalar triples with product one. The algorithm knows $T$, and accesses $T'=gT$ through the comparisons below. The secret $g$ belongs to $G^3$. We count each individual mode occurrence in a copy as one position, so $r$ counts at most three times the number of copies. We take $r\ge1$ for the bounds.

**Rational result.** Write $g$ as a product of $m=O(n^2)$ fixed elementary one-parameter factors described below, with parameters independently uniform on $\{0,\ldots,H-1\}$. Each two-sided structure query is constant on $S^3$ or has yes probability at most
$$
                        2r^4 m/H .
$$
Consequently an adaptive randomized search procedure using at most $Q$ such questions with at most $r$ positions each has success probability at most $(2Qr^4+1)m/H$ for finding any ordinary transporter. This holds with no degree bound on the algebraic stabilizers of the auxiliary tensors.

**Finite-field result.** Fix $q>2$. For polynomial-size questions, or even size $2^{o(n)}$, put $b=q^{n-1}-1$. For all sufficiently large $n$, each question is identically true or has yes probability at most
$$
                          2r^4\sqrt{2/b}
$$
on **each** determinant fiber of $G^3$ with the uniform distribution. Hence even randomized adaptive procedures using polynomially many such questions cannot decide special-linear equivalence with bounded error. We allow arbitrary permutations of the copies on top of the ordered structure model.

Both results concern oracle access to copies of $T'$. They leave reductions using arbitrary computations on its entries open.

## 2. Comparison model

A question has a source and a target consisting of copies of $T$ or $T'$ on named vector spaces, together with arbitrary explicitly specified tensor data on those and auxiliary spaces. Copies may be transformed by specified invertible maps and spaces may be shared or dualized. The isomorphism may also permute compatible occurrences according to a specified permutation group. The explicit data are transported with the corresponding action, so the set of comparisons of just the explicit structures is empty or a coset. A copy is matched as a whole with its three modes in order. One may implement sharing and duals instead by separate occurrence spaces with identity and duality arrows. Permutations on auxiliary structures can accompany the occurrence permutations. The crucial requirement is that the explicit comparison constraints and permutations give the group action just stated, independently of the secret.

We spell out the resulting group description, which can also be used directly as the oracle model. Use $G^r$ with the permutation action on positions. A map with matching $\sigma$ is specified by matrices $y_i$ from position $i$ to position $\sigma(i)$, acting on the actual copy factors after any dualizations. Forgetting auxiliary maps gives a homomorphism to this wreath product. Include arbitrary scalar triples of product one on the output occurrences of each copy, since these are exactly the stabilizers of our tensor. These scalars form a normal subgroup under the allowed permutations and factor maps. The image coset multiplied by these scalars is still a coset, say $cL$ in the wreath product. In characteristic zero it is the image of a coset of rational points under a morphism of algebraic groups, since one may incorporate the scalars by a semidirect product before projecting.

Write $a_i,a'_j\in\{0,1\}$ for the source and target indicators of a hidden copy, and $u_i,v_j$ for the respective specified changes of coordinates. If $i$ is in mode $d$, the required entry at a proposed match $i\mapsto j$ is
$$
              y_{ij}(g)=v_j\,g_d^{\,a'_j-a_i}\,u_i^{-1}.
$$
The question is whether for some $\sigma$ the map $(y_{i,\sigma(i)}(g),\sigma)$ belongs to $cL$. This follows by writing the comparison of the two copies and moving the scalar ambiguity to the output. For the finite-field no-charge conclusion we retain the original explicit tensor realization of the coset. The probability estimates themselves need only this group description.

Put $K=L\cap G^r$. For one or two different source positions in a list $D$ and prescribed distinct target positions, call the corresponding test a **partial test**. It asks whether their specified entries occur in $cL$ with these matches, ignoring the entries and matches at all other positions. The possible entries form an empty set or a left coset of $H_D\le G^D$, the projection of the pointwise position stabilizer in $L$. In particular the answer is independent of how the remaining positions might be assigned. Write $K_D$ for the projection of $K$. It is normal in $H_D$, and $H_D/K_D$ is a quotient of a subgroup of the symmetric group on $r$ letters. Over $\mathbb Q$, $H_D$ is again a homomorphic image of rational points of an algebraic group, since fixing the positions is an algebraic subgroup condition on the original system.

There are at most $r^2+r^4$ partial tests. We will show that if one full matching works anywhere on a determinant fiber, and all its partial tests are universal there, that same matching works everywhere on the fiber. In particular this argument does not add a probability over all permutations.

## 3. Why two positions suffice

We give the group argument in detail. In the rational case in this section take closures over an algebraic closure, writing $\overline K$ for the Zariski closure of $K$. In the finite case use the actual groups. In the latter case assume $r<b$ and $b>(q-1)n$.

**Index and lifting facts.**

* Over the finite field every proper subgroup of $S$ has index at least $b$. Indeed a nontrivial coset permutation action gives a nontrivial complex representation. On the elementary abelian subgroup with arbitrary entries in the first row strictly above the diagonal it has some nontrivial character, since conjugates generate $S$. The embedded $SL_{n-1}(q)$ is transitive on these nontrivial characters, by the trace pairing, giving the bound. The same bound holds for $\operatorname{PSL}_n(q)$. No subgroup of the symmetric group on $r<b$ letters has a quotient isomorphic to $S$ or its projective simple quotient. Otherwise descend the pointwise stabilizer chain until the first drop of the image. Its index is at most $r$.
* Over $\mathbb Q$ a projected group of rational points as in §2 contains every rational unipotent in its Zariski closure. Indeed the image of the original algebraic group under the projection is closed over the algebraic closure and contains that closure. If $u$ is such a unipotent, $\log u$ lies in the Lie algebra of the image. The differential of an algebraic group surjection in characteristic zero is surjective. Solve the linear lifting equations over $\mathbb Q$, take the nilpotent part of the lift by rational Jordan decomposition in the algebraic Lie algebra, and exponentiate. Functoriality of Jordan decomposition and the polynomial exponential for nilpotents give a rational lift. This is the unipotent lifting argument of the earlier height paper. It applies equally to the kernel of the position permutation. Also, a connected subgroup of the closure of $H_D$ lies in the closure of $K_D$, since the latter has finite index.

Fix a matching $\sigma$ which works at one point $g_*$ of a fiber $g_*S^3$. Normalize the entries by taking the inverse of that successful map followed in the product on the right by the map at $g_*s$. The resulting map has trivial permutation. Its coordinates are
$$
       \theta_i(s)=y_{i,\sigma(i)}(g_*)^{-1}
                         y_{i,\sigma(i)}(g_*s).
$$
They are identities on inactive positions and conjugates of $s_d$ or $s_d^{-1}$ on active ones. Let $\Delta$ be the group generated by these tuples. It is a product of diagonal copies of $S$, one per appearing mode and direction, with the indicated conjugations. Indeed in a mode having both directions, comparing the tuple at $ss'$ with the product of those at $s,s'$ produces commutators supported in the backward positions alone. Perfectness of $S$ gives that entire diagonal group and then the forward group. The proof also works on any projection to a subset of positions.

If all the corresponding partial tests are universal then $\Delta_D\subseteq H_D$ for every singleton and pair. Over the finite field $\Delta_D\subseteq K_D$, since each factor $S$ has no nontrivial image in $H_D/K_D$ by the index fact and simplicity modulo center. Over $\mathbb Q$ the closure of $\Delta_D$ is a connected product of special-linear groups by elementary generation and density of the rational root groups. Thus it lies in the closure of $K_D$.

The following argument handles a subtlety with **inactive** positions. Even when no changes there are requested, they might a priori impose joint restrictions on the active ones.

### Finite field

Call a coordinate large if its projection of $K$ contains $S$. Every active coordinate is large. Put $J=[K,K]$. On every large coordinate its image is $S$. On a small coordinate the projection of $K$ has order at most
$$
                (q-1)|S|/b < |\operatorname{PSL}_n(q)|.
$$
Consequently no subgroup of the product of the small projections can have the projective simple group as a composition factor. Filter such a subgroup by the successive kernels on the coordinates.

The projection of $J$ to large coordinates is a subdirect product of copies of $S$. It is a product of diagonal blocks up to central ambiguity in the following precise sense. Modulo centers the image is a product of possibly twisted diagonals on a partition of the coordinates, by the subdirect product lemma for nonabelian simple groups. This lemma follows by induction. The final simple projection is either independent of the previous product or is a quotient thereof, and in the latter case exactly one of the previous simple factors maps onto it. In particular membership in this projective image is determined by all pairs.

To justify lifting, take a block and look at the subgroup of $J$ whose other large coordinates are central. It maps onto $S$ on a representative of that block, since it maps onto the projective quotient and $S$ is perfect. Its commutator kills the other large coordinates. Equivalently on the whole large projection $B$ of $J$, the perfect core $B^{(\infty)}$ (the eventual derived subgroup) still maps onto the projective image. Any subgroup of the full large product whose projective image lies there is contained in $B^{(\infty)}$ times the center of the ambient product. Thus if that subgroup is perfect it is contained in $B^{(\infty)}$ itself.

The pairwise hypotheses imply that the projection of $\Delta$ to large positions has projective image in that of $B$, since $\Delta_D$ is perfect and lies in $K_D$, hence lies in $J_D$. It therefore lies in $B^{(\infty)}$. Finally the projection of $J^{(\infty)}$ onto large positions is $B^{(\infty)}$. By the two-factor subdirect product lemma, its coupling to the small positions is given by a common quotient. Any nontrivial quotient of the perfect large group has the projective simple group as a composition factor, since its central kernel over the projective image is abelian. This cannot occur on the small side. Hence every member of $B^{(\infty)}$ lifts with identity on all small positions. This proves $\Delta\subseteq K$.

### Rational field

Use the Lie algebra of $\overline K$ over $\overline{\mathbb Q}$, with large coordinates those whose projected Lie algebras contain $\mathfrak{sl}_n$. Every active position is large. Its derived Lie algebra projects onto $\mathfrak{sl}_n$ at large positions. At small positions the derived projection has dimension strictly below $n^2-1$. Indeed projection along the scalar matrices to $\mathfrak{sl}_n$ must be proper, since surjectivity there would force the derived projection to contain $\mathfrak{sl}_n$ by perfectness.

The same subdirect product induction for simple Lie algebras gives a direct sum of twisted diagonal blocks on the large positions, determined by pairs. The projection onto small positions has no $\mathfrak{sl}_n$ composition factor, by the consecutive coordinate kernels and the dimension bound. The two-side common quotient is therefore zero. Since the pairwise Lie inclusions persist on taking derived algebras, $\operatorname{Lie}(\overline\Delta)$ lies in $\operatorname{Lie}(\overline K)$, with zero on all small positions. Here images of closures under projection equal closures of the corresponding images, since images of algebraic groups are closed. Connectedness and characteristic zero give $\overline\Delta\subseteq\overline K$. The rational diagonal groups generating $\Delta$ are generated by unipotents. By the lifting fact they lie in $K$.

Thus in either case every normalized tuple lies in $K$, so the chosen full matching works on the entire fiber.

## 4. Cost of one partial test

**Over $\mathbb Q$.** Choose a fixed word of elementary transvections whose image is Zariski dense in $S^3$, with $m=O(n^2)$ parameters. For each mode use a lower and an upper unitriangular matrix separated by a diagonal determinant-one matrix. The unitriangular matrices are fixed ordered products of their root groups. Any such diagonal is a product of $n-1$ embedded two-entry diagonal matrices with reciprocal entries. Each of these equals $w(a)w(-1)$ with $w(a)=e_{12}(a)e_{21}(-a^{-1})e_{12}(a)$ on those entries. Allow the six parameters to vary independently in the word. The image contains the open triangular decomposition set, proving density.

For a partial test take the geometric closure of the target coset. If its preimage contains the whole fiber then either the actual test never succeeds there, or, normalizing at one success, the resulting diagonal groups lie in the closed subgroup. They lift on rational points by the unipotent argument of §3. Thus the actual test is universal in the latter case.

Otherwise the preimage is a proper closed condition. With all but one elementary parameter fixed, the tuple tested lies on a translate of a one-parameter unipotent subgroup. This holds for inverses too, since $(a e_{ij}(t)b)^{-1}=b^{-1}e_{ij}(-t)a^{-1}$, and conjugating by constants preserves the subgroup law. Hence the line meets the coset everywhere, nowhere or at a single point, by the closed subgroups of the additive group in characteristic zero. For a given prefix of the word, call it successful if every completion over the algebraic closure satisfies the closed condition. The empty prefix fails by density. At the first step where the prefix becomes successful, the next parameter has at most one possible value. To see this, fix a suffix witnessing failure of the preceding prefix and apply the line observation. Its conditional probability is at most $1/H$. Summing over steps gives $m/H$.

**Over $\mathbb F_q$.** Normalize at one success in the fiber. For a singleton the normalized entries are either constant or uniform on $S$. Its nonuniversal probability is at most $1/b$. For two active entries involving different modes the pair is uniform on $S^2$, whose proper subgroups have index at least $b$ by restricting the coset action to a nontrivially acting factor. Two entries involving the same mode with the same direction give a uniform conjugated diagonal, with the same bound. An inactive position may just be fixed to identity.

In the remaining case the two directions are opposite for the same mode. After interchanging positions and undoing conjugations the test is
$$
                         (x,x^{-1})\in U\le S^2
$$
for uniform $x$. A proper projection gives the preceding index bound. Otherwise if $U\ne S^2$ its kernel on the second coordinate, viewed in the first, and the analogous other kernel are central, by simplicity modulo center and perfectness. Let $\delta$ be the probability of success. Sample $x,a$ independently uniformly in $S$. Success at both $x$ and $ax$ has probability $\delta^2$, and implies
$$
                      (a,x^{-1}a^{-1}x)\in U.
$$
For fixed noncentral $a$ the second coordinate is prescribed modulo center when this is possible. Its conjugacy class in the projective simple group has size at least $b$ by the same index bound. The probability of central $a$ is at most $1/b$. Thus $\delta^2\le2/b$. This proof uses no classification of automorphisms of the simple group.

By §3 a full query that is not universal on the fiber can only succeed if **some nonuniversal partial test succeeds**. Taking the union over at most $2r^4$ tests gives both stated estimates on that fiber.

## 5. Eliminating determinant sensitivity of a universal finite-field matching

If the sum of the nonuniversal probabilities is less than one and the full query is universal on one determinant fiber, there is a successful matching whose partial tests are all universal, by choosing a point outside the exceptional events. By §3 that very matching works on the whole fiber. Fix it. We give the argument for passage to every fiber, using the finite-group method of the earlier structure-query Theorem G. The matching estimate is needed before that theorem can apply.

In the notation of §3, $K$ contains a product $\Delta$ of conjugated diagonals of $S$ with identity on inactive positions. For one diagonal at a time take the preimage of this single subgroup in the explicit stabilizer with the occurrence permutations fixed to identity, including the scalar correction factors of §2. This is a finite group mapping onto $S$. Its order has logarithm $2^{o(n)}$, by bounding the orders of the general linear groups on all the explicit spaces, the scalar factors and any finite permutations of explicitly listed auxiliary objects. Take a subgroup $U$ minimal among those mapping onto $S$. Then $U$ is perfect, since its derived subgroup still maps onto $S$.

Write $P$ for the kernel. It lies in the Frattini subgroup of $U$, since a maximal subgroup missing it would surject. In particular $P$ is nilpotent. For each Sylow subgroup of $P$, the Frattini argument gives $U=P N_U(\text{Sylow})$, so the normalizer must be all of $U$. For a prime $\ell$ different from the characteristic, let $D$ be the quotient of the $\ell$-Sylow subgroup of $P$ by its Frattini subgroup. The action on $D$ factors through $S$. Its dimension over $\mathbb F_\ell$ is at most $\log_2 |U|<b$. The elementary first-row character proof of §3 applies over an algebraic closure of $\mathbb F_\ell$, since the first-row subgroup has order prime to $\ell$. Hence the action is trivial. If $D$ were nonzero, quotienting out the other Sylow subgroups and this Frattini subgroup would give a perfect central extension of $S$ by $D$. This contradicts [Steinberg's central closure theorem for finite fields, $n\ge5$](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf#page=102). Thus $P$ is a group of characteristic-prime power order.

By Schur–Zassenhaus the preimage of the determinant-one diagonal torus $T_0$ has a complement mapping isomorphically onto $T_0$. Moreover its complements are conjugate by $P$. Therefore all coordinate permutations of $T_0$ lift to normalizers of this chosen complement, by lifting signed permutation matrices of determinant one and correcting by $P$. On all vector-space sorts use the action of the complement. If auxiliary permutations were allowed in the fixed-matching kernel, restrict first to their kernel. The image of $U$ on a subexponential number of letters is trivial. Indeed an orbit stabilizer with proper image in $S$ has index at least $b$, and one with full image equals $U$ by minimality.

Each weight of $T_0$ is an exponent vector modulo $q-1$ up to adding a constant vector. A weight occurring in a sort of dimension $d$ has permutation orbit of size at most $d$. For fixed $q>2$ and $d=2^{o(n)}$ some value occurs more than $n/2$ times, since otherwise the permutation orbit before quotienting out constants has size at least $\binom n{\lfloor n/2\rfloor}$ by the multinomial formula, and the quotient loses a factor at most $q-1$. Choose the unique weight representative with a strict majority of zeros. If its support has size $s$, the orbit has at least $\binom n s\ge 2^s$ members. This applies to duals as well. Extend the action to the entire diagonal group by these representatives on each weight space.

In every tensor slot of the explicit constraints the sum of the support sizes is at most the logarithm to base two of the ambient dense slot dimension, hence less than $n$. Every nonzero weight component of an invariant tensor has sum of weights a constant vector, which must therefore be zero. The extended diagonal action preserves every slot. Scalar correction triples may be represented by three extra lines with an invariant product pairing. The projection onto a position is the tensor product of its sort action, possibly dualized, with its correcting line. Thus its extended action is the expected diagonal in the prescribed conjugate basis on active positions of this group, and identity on other positions. Indeed the original projected weights are respectively single-coordinate or trivial, and the two weight representatives being added have total support $o(n)$, so their sum is already the unique sparse representative. This argument also deals with several occurrences of a shared sort.

The entire diagonal group together with $S$ generates $G$. Repeating for the separate mode-direction groups shows that $K$ contains the corresponding diagonals of $G$. The fixed successful matching now works for every $g$ by the normalized formula of §3. This proves the finite-field result across all fibers.

## 6. Adaptive consequences

For rational search answer every universal question yes and all other questions no on a simulated transcript. For fixed coins the transcript is independent of $g$. Until the first discrepancy with the real answers the questions coincide, so §4 bounds the discrepancy probability by $2Qr^4m/H$. The eventual simulated output is fixed. To be a transporter, $g$ must lie in one fixed coset of the scalar stabilizer. The same line argument gives probability at most $m/H$ because this is a proper closed condition on $S^3$. Averaging over the coins proves the bound. For example $H=2^h$ gives inputs of bit length polynomial in $n,h$ and the bit length of $T$, since the elementary word has polynomial length.

For finite fields compare the uniform distributions on the identity determinant fiber and a fiber with determinant triple $(c,1,1)$, $c\ne1$. The first consists of special-linear yes instances, and the second of no instances because every scalar stabilizer has product of determinants one. By §5 the same simulated transcript serves both distributions. Each discrepancy probability is at most $2Qr^4\sqrt{2/b}$. Error at most $1/3$ requires an acceptance gap at least $1/3$, hence
$$
                         Q\ \ge\ \frac{\sqrt{b/2}}{12r^4}.
$$
This applies to any strongly rigid source as specified in §1, whose existence for large dimensions is treated in the earlier structure-query work. It permits arbitrary computation on the known source and arbitrary adaptation to the bits already returned. Direct inspection of the hidden tensor and general new functions of its entries remain outside this model.
