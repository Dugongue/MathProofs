# Sylow comparisons along one stabilizer chain

Let $G$ be the full automorphism group on the $n$ points of a colored graph or an explicitly given relation table of fixed arity. One may also take the image on tensor labels from [Sylow, Section 6](../CanonicalLabelCertificates/Sylow.md), under its background hypotheses on the field and algebras but without its projected-index hypothesis. In the latter case use the homogeneous determinant constraints to define $G$. An automorphism on labels always means one admitting an actual lift.

We prove two tests for recovering $G$ unambiguously. The first uses only **one path** of point stabilizers. At a step it can certify a whole orbit from Sylow information at a single point, with no assumption that its stabilizer in the proposed group is the full stabilizer. The second test raises a prime congruence for the index to a prime power. Both work with a proposed subgroup $H\le G$ and can also bound the ambiguity of the earlier [marker verifier](../CanonicalLabelCertificates/Markers.md).

## 1. Available tests

For an ordered tuple $w$, write $G_w$ for its pointwise stabilizer and put $H_w=H\cap G_w$. Allow the length of $w$ to grow to $n$. Mark its entries by distinct ordered colors on the original points. The tuple $x$ appended in one step has bounded positive length, with distinct entries outside $w$. In particular $x$ may be one point. Fix all length bounds in advance.

Use the following operations with a polynomial list of rules for auxiliary colored graphs, as in [Markers, Section 1](../CanonicalLabelCertificates/Markers.md).

* Given pointed data $(w,x)$ and a subgroup $P\le G_{w,x}$ of prime-power order by generators, form an auxiliary graph $D(w,x,P)$ equivariantly in the data, with the original points distinguished and the colors for $w,x$ retained. Require independence of the generating set. For example add the incidence of the $P$-orbits on ordered pairs, without giving the orbits individual names. One may include the original graph.
* A rule is available if individualizing some ordered tuple of at most a further fixed constant number of vertices gives a successful threshold-$d$ history on the whole auxiliary graph. This means that alternating stable color refinement and simultaneous splitting of all classes of size at most $d$ into singletons gives a discrete partition. Take $d\ge5$ with $\log^2(d+2)=O(\log(N+2))$ for explicit input length $N$. Test all such tuples. The long prefix $w$ is given, never enumerated.
* For available graphs compute all genuine comparisons on the original points compatible with an auxiliary graph isomorphism, in a polynomial list of cosets. Fix one successful individualization on the source and try all its images, using the rooted history algorithm of [Xuda Ye, Chapter 24](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). At each image the rooted group has composition factors embedding in $S_d$ by the history construction. Project its isomorphism coset to original points. Impose the original comparison inside that coset by the string or supplied-coset test in [Sylow, Sections 5–6](../CanonicalLabelCertificates/Sylow.md), with the manuscript dependencies there. The cosets after projection may overlap. We only require emptiness, representatives, generators, and tests that every member belongs to $H$.

In particular the group of compatible self-comparisons contains $N_{G_{w,x}}(P)$. It may be larger. Every actual comparison taking the pointed data and subgroup to the corresponding target data occurs among the compatible maps. These two inclusions suffice. We use the same operations without $x$ in Section 4. For graphs the tests are deterministic with the cited inputs. In the tensor application the arithmetic subroutines have unique polynomial verification transcripts, including for empty answers.

Use canonical permutation subgroup tables in the original coordinates as in [Sylow, Section 5](../CanonicalLabelCertificates/Sylow.md). Verify the table against its generators and verify generator membership in $G$. This gives at most one table for each $H\le G$. Standard permutation operations are polynomial by [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). Take Sylow subgroups of explicitly generated groups by [Kantor's algorithm](https://doi.org/10.1016/0022-0000(85)90052-2), using fixed choices. Use all primes up to $n$ or any prescribed polynomial list of primes of polynomial value. We never need generators of an unknown $G$ to make a test on $H$.

**Fixed thresholds.** For the graph decision and group computations with constant $d$, there is an alternative using published algorithms alone. Treat each trial of the root images as prescribed by unique colors. Reject if the target refinement fails, since every rooted isomorphism preserves all steps. The successful graphs are $d$-CR-bounded in the sense of [Grohe, Neuen and Wiebking, Section 3 and Theorem 3.8](https://arxiv.org/pdf/2004.07671#page=11). Indeed stable refinement before each split gives the same final partition as alternating individual refinement steps and splits. Both operations are monotone for refinement, so every intermediate partition is coarser than any common fixed refinement of the initial coloring. Apply their theorem with the empty initial set to obtain a containing coset with bounded composition factors in polynomial time. Equivalently one can prescribe the roots as the initial set with trivial group. For disconnected graphs one can always add a uniquely colored universal vertex without changing the refinement on the old ones.

Impose the auxiliary graph, its colors and all original relations simultaneously as a string on tagged tuples of the auxiliary domain, using a separate tag for every relation and a special value off the original vertices. The induced group has the same factor bound. The [bounded-factor string algorithm of Luks](https://doi.org/10.1016/0022-0000(82)90009-5) gives the exact coset inside the containing coset. If using just a decision procedure, pin images successively by restricting the coset to find one map. Repeating for each possible next point image at each prefix fixing the previous points on a self-comparison supplies transversals generating the stabilizer. Project to the original vertices. This proves the required operations for fixed thresholds independently of the newer canonization and running-time results.

## 2. Certifying one orbit

Put
$$
            e_p(x)=v_p(|H_{w,x}|).
$$
Say that $x$ passes a local test at $p$ if, for $P_x\in\operatorname{Syl}_p(H_{w,x})$, a rule is available and its compatible self-comparisons are contained in $H_{w,x}$. In that case
$$
                      P_x\in\operatorname{Syl}_p(G_{w,x}).
$$
Indeed $N_{G_{w,x}}(P_x)\le H_{w,x}$. If a larger $p$-subgroup contained $P_x$, its normalizer of $P_x$ would be strictly larger than $P_x$ by the normalizer condition in finite $p$-groups. This contradicts the choice of $P_x$ in $H_{w,x}$. For the true table $H=G$ the containment is automatic.

**Lemma 1.** Given competing tuples $x,y$, suppose $x$ passes the local test at a prime $p$ with $e_p(x)\le e_p(y)$. Then one can decide exactly if $y\in G_w x$. If the inequality is strict the answer is negative. In case of equality, a positive answer comes with an actual map taking $x$ to $y$ and fixing $w$.

**Proof.** If $g\in G_w$ takes $x$ to $y$, then
$$
        e_p(y)\le v_p(|G_{w,y}|)
                 =v_p(|G_{w,x}|)=e_p(x).
$$
Thus equality is necessary, and the Sylow subgroup $P_y$ computed in $H_{w,y}$ is then also Sylow in $G_{w,y}$. Postcompose $g$ by a member of $G_{w,y}$ conjugating $gP_xg^{-1}$ to $P_y$. This adjusted map carries the two auxiliary graphs together for the rule used at $x$, so in particular that rule is available at $y$. Test availability there and compare by Section 1. A successful comparison is genuine and respects both pointed tuples. This proves both directions even though in a negative case $P_y$ may be too small. $\square$

The roles of $x,y$ may be reversed. By orbit-stabilizer, minimizing $e_p(x)$ means maximizing the $p$-part of the orbit size in the proposed group. The direction matters. Testing just one Sylow of an arbitrary smaller target stabilizer without the inequality could miss a true comparison.

Let $C_w(x)$ be a polynomial-size candidate set known to contain $G_w x$. One may always use all tuples of the permitted length. Color refinement on the pointed structure or fixed invariant relations can narrow the set. For a point one may use its whole stable color class, and the candidate system may be chosen to give the same set at every point in that class.

**Orbit test.** For every $y\in C_w(x)\setminus H_w x$, try Lemma 1 in both directions over the prime list. An exact negative excludes $y$. An exact positive proves $H\ne G$. If every competitor is excluded, then
$$
                          H_w x=G_w x.
$$
In particular one prime at which $x$ has minimal $e_p$ on its candidate set and passes the local test suffices to decide the whole orbit. In the pairwise version the prime and the endpoint carrying the available rule can vary with the competitor.

## 3. Full verification and partial bounds

**Theorem 2.** Start with the empty prefix. For a proposed group $H$ take the first tuple in a fixed order passing the orbit test with equality, append it to the prefix and repeat. Accept on exhausting the points and reject on getting stuck. One may of course reject immediately on a proved strict containment. Thus the property that this procedure completes on the true table has a UP test, returning the full group with one successful transcript. No initial Sylow subgroup of $G$ or successful rule for the unpointed problem is required.

**Proof.** At each verified step orbit-stabilizer gives
$$
               [G_w:H_w]=[G_{w,x}:H_{w,x}].
$$
The final groups are trivial. Therefore an accepted table is the true table. Conversely the true table passes whenever the specified deterministic chain completes. There are at most $n$ steps and polynomially many trials per step. All guesses except the table are forced successful auxiliary transcripts. $\square$

For example, a sufficient condition on the true action is that at every nonterminal prefix some nonempty class of remaining points has a point of minimal stabilizer valuation in that class for some prime, with a successful auxiliary graph at that point for that prime. One need only require this at the visited prefixes. The criterion also accepts steps where the proposed orbit already fills its candidate set.

For a positive comparison, a certified source group suffices for UP. Take the lexicographically first feasible point bijection in its right coset by that group, checked by greedy minimization with point stabilizers. In the tensor case test feasibility by the singleton restriction. All feasible label bijections form one such coset by composition.

For both answers and exact counts assume successful full verification on both inputs and that at least one bounded-length tuple on the source has an available rule at a Sylow subgroup of its pointed stabilizer, with empty prefix. This last condition is automatic if the first step uses the local test at some endpoint. Try every target tuple of the same length, computing its pointed Sylow subgroup at the same prime in the now certified group. For a genuine comparison the image tuple permits the same Sylow adjustment as in Lemma 1. Thus the existence test is exact. On a positive input multiply the certified source order by the size of the fiber over the identity label action for homogeneous automorphisms, equal to one in the graph and table setting. All fibers have this size by the coset property. This gives promise $\mathrm{UP}\cap\mathrm{coUP}$ on this domain.

For graphs and relation tables a canonical image is also obtainable on this domain using an invariant prime list and auxiliary rules. For every available first tuple, prime and rule, take every successful auxiliary individualization, put the rooted auxiliary graph in its canonical coordinates, and canonize the transferred original relation table under the projected rooted group in these coordinates using [Ye, Chapter 22](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). Use fixed generator presentations. Take the least resulting original table in the order on the distinguished original points. Isomorphic inputs have matching tuple trials by Sylow adjustment, and in each adjusted trial the auxiliary individualizations correspond. The transferred tables differ by the projected rooted group. Thus the output is invariant and belongs to the required orbit.

**Partial bounds.** For any verified subgroup $H\le G$, including a proper one, one may instead take a full deterministic chain and retain unresolved competitors. Write $b_i$ for the size of $H_{w_i}x_i$ at step $i$. Let $u_i$ be the size of the candidate set after deleting all competitors excluded by exact negatives. Keep all competitors on which the local tests failed. Then
$$
                  [G:H]=\prod_i\frac{|G_{w_i}x_i|}{b_i}
                           \le\prod_i\frac{u_i}{b_i}.
$$
Here a step counts as unresolved whenever $u_i>b_i$, including a step finding a genuine extra orbit image. In particular if at most $h$ steps are unresolved and each tuple has length at most $k$, the bound is $n^{kh}$. Apply this after the marker verifier to its accepted subgroups. It is enough for **one** conjugate of the terminal group to admit such a chain, since the bound concerns their common index. There is no need to guess the chain in the ambiguity verifier. On the two-sided marker promise this gives polynomial ambiguity for bounded $h,k$, and quasipolynomial ambiguity for bounded $k$ and polylogarithmic $h$. These are sufficient conditions on the inputs.

## 4. A stronger congruence for the index

This test uses the same compatible maps as the orbit test. We give it at the empty prefix. At any fixed prefix one can substitute $G_w,H_w$ throughout.

Write $m=[G:H]$. Let $T$ be a Sylow $p$-subgroup of $H$. At a subgroup $C\le T$, use an available auxiliary graph for $C$ on the original unpointed object. Test all subgroups $C'\le T$ of the **same order**. For each $C'$ with that same rule available require all genuine comparisons compatible with the two auxiliary graphs to belong to $H$. Call $C$ verified when all these tests pass. A rule unavailable at $C'$ cannot conceal a true conjugation from $C$, by equivariance. Extra comparisons may cause the test to fail but cannot yield a false certification.

**Lemma 3.** A verified $C$ fixes precisely one coset in the left action of $G$ on $G/H$.

**Proof.** It fixes $H$. If it fixes $gH$, then $g^{-1}Cg\le H$. Choose $h\in H$ with $h^{-1}g^{-1}Cgh\le T$. This subgroup was among the tested targets. The element $(gh)^{-1}$ is a true conjugating comparison, hence belongs to $H$. Thus $gH=H$. $\square$

**Theorem 4.** Fix an integer $0\le a\le\log_p |T|$. Suppose every subgroup of $T$ of index $p^a$ is verified. Then
$$
                         m\equiv1\pmod{p^{a+1}}.
$$
If $p^a=|T|$ then $m=1$. In general it suffices that each subgroup at the specified index contain a verified subgroup, allowing different rules at different subgroups.

**Proof.** A stabilizer in $T$ of a coset other than $H$ contains no verified subgroup. Every subgroup of index at most $p^a$ contains one of index exactly $p^a$ by descending in steps of index $p$ in a finite $p$-group. Thus all $T$-orbits other than the singleton $H$ have size divisible by $p^{a+1}$. In the last-depth case even the trivial subgroup is verified. $\square$

The case $a=0$ recovers the first-power congruence by a different proof. The argument does not require a prior proof that $T$ is Sylow in $G$. For illustration take the ternary relation $z=2y-x$ over $\mathbb F_{17}$. Its group is the affine group, since any preserving bijection is determined by the images of $0,1$ using consecutive triples and every affine map with nonzero slope works. Take $H=T$ to be the multiplicative group of order $16$ fixing zero. Every nontrivial subgroup has zero as its unique fixed point. The rule coloring points by their subgroup orbit sizes is available at threshold $17$, and every compatible self-comparison fixes zero. Each order gives only one subgroup of $T$. At index $8$ the test yields $m\equiv1\pmod{16}$, attained by $m=17$. The next power would be false.

### Cost and composition

Enumerate subgroups by increasing index within $T$, stopping at a prescribed polynomial cap and retaining complete depths only. For a node $U$ enumerate the maximal subgroups as preimages of hyperplanes of
$$
                   U/([U,U]U^p).
$$
Indeed every maximal subgroup is normal of index $p$ by the normalizer condition, and every index-$p$ normal subgroup contains commutators and $p$th powers. Generate the denominator by the derived subgroup and the $p$th powers of generators, since modulo commutators the power map is a homomorphism. The derived subgroup is the normal closure of the generator commutators, obtained by adjoining missing generator conjugates. Compute vector coordinates in the elementary abelian quotient by choosing independent generators with membership tests modulo the denominator and evaluating straight-line products in that basis. List normalized nonzero linear functionals, taking inverse images of their kernels by lifting a basis and including the denominator. Deduplicate subgroups by their canonical tables.

Every subgroup occurs in this descent. With at most $B$ distinct subgroups allowed, if any node has more than $B$ maximal subgroups the new depth already exceeds the cap. This can be tested from the quotient dimension. Otherwise there are at most $B^2$ child occurrences from a completed depth. The number of depths is at most $\log_2(n!)$. Thus for polynomial $B$ the tests, including all pairs at each retained depth, take polynomial time. The criterion can use only the initial part of this enumeration even when a Sylow subgroup has many subgroups in total.

There are two ways to use the test.

* In the marker iteration, for each prime and each complete tested depth of a Sylow subgroup of the current group, adjoin all the compatible comparisons used in the verification tests, using all available rules. All changes are made simultaneously. Changing the Sylow subgroup only conjugates the collection by the current group, so the enlargement is independent of that choice. Use invariant caps, and keep the original updates as well. The iteration therefore has the same proof of self-normalization and exactly $[G:H]$ accepting words for its new terminal group $H$. At equality all the tested maps already lie in $H$.
* In direct verification of a proposed $H$, retain instead the congruences proved on this table. In particular along any initial segment of certified orbit equalities in Section 3 the true index is unchanged. Each prefix can supply congruences at different primes or greater depths. Let $M$ be the least common multiple of all certified prime powers. Then $m\equiv1\pmod M$. If the upper bound in Section 3 is at most $M$, the table is exact. One may also use any explicit overgroups $U_w\ge G_w$ along the certified segment, such as the product of the symmetric groups on the pointed stable colors. Then $m$ divides every $[U_w:H_w]$. The gcd of these indices being at most $M$ suffices too.

In the direct version all trials and the choice of chain are deterministic once the table is given. Acceptance by either numerical test forces the table to be $G$, so using these tests as additional ways to certify the same table does not create ambiguity. They can be evaluated before rejecting for a stalled chain. The resulting recognition statement concerns the domain on which the true table succeeds. The comparison consequences in Section 3 apply with the same hypotheses. These arguments do not give a bound on the number of unresolved steps for all graphs.
