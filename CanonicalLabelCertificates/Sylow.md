# Recovering permutation groups with nearly full projected Sylow subgroups

Let $B=\prod_i\operatorname{Sym}(X_i)$ act on disjoint named sets of total size $n$. Suppose $G\le B$, with projections $G_i$. For a prime $p$ put
$$
              t=\max_i v_p([\operatorname{Sym}(X_i):G_i]).
$$
Here $v_p$ is the exponent of $p$. All logarithms without a subscript are binary. Let $N\ge n$ be the input size, $L=\log(N+2)$. Fix a constant $C$. The range of the theorem is
$$
           \log^2(2p)\le CL,\qquad (1+t)^2\log(2p)\le CL.       \tag{1}
$$
There is no bound on the number of projections, their coupling or the sum of the losses. The same prime is used on all sets. It can vary with the input. For a precise machine test take a positive integer $C$ and replace the logarithms in (1) by their ceilings before the arithmetic. This changes only constants in the asymptotic range.

**Recovery theorem.** From any Sylow $p$-subgroup $S$ of $G$ given by generators, one can construct in deterministic polynomial time a polynomial list of explicit subgroups $D_j\le B$ such that
$$
               G=\langle G\cap D_j : j\rangle .
$$
Each $D_j$ belongs to $\widehat\Gamma_d$, meaning that all composition factors, including cyclic ones, embed in the symmetric group of degree $d$, for $d\le 2^{O_C(\sqrt L)}$. The list uses just the action of $S$. The proof of this group theorem is independent of any graph isomorphism algorithm.

**Applications.** Using the string and canonization results in Xuda Ye's [Graph Canonical Labeling at Bounded Maximum Degree is FPT](https://github.com/xuda-ye-math/Graph-Canonical-Labeling/tree/14907b41b3dc860e0d51fdd0e9238afb298f6362/Paper), one gets the following for colored graphs or explicit tables of any fixed arity. Take the named sets to be the color classes or any coherently named invariant partition.

* The projected-index condition for a specified prime in (1) is recognizable in UP, with a unique transcript giving the entire automorphism group.
* There is an unambiguous polynomial-time canonical labeling on this class. In particular the exact isomorphism count, including zero, has one transcript on the two-sided promise, giving promise UP and coUP. The source condition alone suffices for the positive UP verifier.
* The same conclusions hold for the union over primes in a prescribed polynomial list with the indicated numerical budgets.

This extends the [binary argument](../UnambiguousIsomorphism/SylowIntersections.md) and the [fixed odd prime argument](../UnambiguousIsomorphism/OddSylow.md). Those arguments use zero projected loss. Here we allow, for instance, loss of order $\sqrt{\log N}$ at a fixed prime **on each set**. We replace the full Sylow tree by characteristic partitions of possibly deficient actions, and replace the long cycle restrictions by triples and kernels on small primitive actions.


## 1. Two facts about permutation p-groups

Set $f(m)=v_p(m!)=(m-s_p(m))/(p-1)$, where $s_p$ is the digit sum in base $p$. Call $f(m)-\log_p |T|$ the loss of a $p$-group $T$ acting faithfully on $m$ points. With loss at most $u$, it has at most
$$
                       (p-1)u+s_p(m)
$$
orbits. Indeed on an orbit of size $b$ the order of its image is at most $p^{(b-1)/(p-1)}$. Each such image has loss at most $u$, by comparison with the product of symmetric groups on the orbits.

Consider a transitive action of degree $b>1$ and loss at most $u$. Let $Z$ be the subgroup of elements of order dividing $p$ in its center. This is a nontrivial elementary abelian group acting freely, since a central permutation fixing a point fixes all points. Write $z=|Z|$. In the kernel on the $b/z$ orbits of $Z$ each action on a fiber centralizes the regular $Z$ and so is itself a translation. Thus
$$
              (b/z)\big(f(z)-\log_p z\big)\le u .
$$
This follows from $f(b)=(b/z)f(z)+f(b/z)$ for powers of $p$. It also shows that the action on the orbit set has loss at most $u$. In particular $z=O(p(u+1))$. For $z=p^a$ one has $f(z)=1+p+\cdots+p^{a-1}$, which exceeds $2a$ once $a\ge5$.

**Normalizer cover.** Take the orbits and, on each transitive orbit, the $Z$-fibers just defined. Continue on the transitive quotient until a singleton remains. Every isomorphism of permutation actions respects this hierarchy. Thus the normalizer is contained in the group allowing arbitrary permutations among matching orbit trees and arbitrary tree isomorphisms respecting levels. For $m\le n$ all branch counts, including the number of trees, are $O(p(u+1+\log(n+2)))$. Independent child swaps in fixed ordered models give explicit generators. The group lies in $\widehat\Gamma_d$ at this branch bound, by successive symmetric products and extensions and by subgroup closure. To see the latter, a simple section of $S_d$ has a subgroup of least order surjecting onto it. A moved point stabilizer must have proper image by minimality, giving a faithful coset action of the simple group in degree at most $d$.

The construction uses polynomial permutation-group operations. In particular one may use the standard polynomial-time center algorithm, then compute the order-dividing-$p$ part in the abelian center. Equivalently for a transitive $p$-group enumerate the centralizer in the symmetric group directly. A commuting map is determined by the image of one point, propagated by the generators and checked. Keep members of the given group of order dividing $p$. The induced orbits and quotient generators use only the resulting lists.

**Block enumeration.** On a transitive orbit of size $b$, all invariant partitions can be listed in
$$
          N^{O(1)}\,p^{O((1+\log_p(u+2))^2)}
                                                        \tag{2}
$$
time, with at most $(1+\log_p b)+p^{O((1+\log_p(u+2))^2)}$ different partitions. We will use the bound on the number as well as on the time.

Take a central subgroup of order $p$ with fibers of size $p$. If $b>2pu$, every invariant partition other than the singleton partition coarsens these fibers. To prove this, in the contrary case a class meets each fiber in at most one point. Indeed the restriction to a fiber is invariant under the cyclic translations and all fibers are equivalent. The kernel of the action on fibers embeds in the elementary abelian group of independent translations. If points in two fibers belong to a common class, an element of the kernel trivial on one fiber is trivial on the other, since the class has at most one point in the second fiber. The graph linking the fibers this way has no isolated vertices. One translation coordinate per component determines the kernel element, so its order is at most $p^{b/(2p)}$. The full symmetric Sylow order would permit $b/p$ independent translations in addition to the Sylow order on fibers, contradicting the loss bound.

Pass to the quotient, whose loss again does not increase. The recursion has at most $\log_p b$ steps. At size $v\le 2pu$ enumerate intermediate groups between one point stabilizer and the transitive group by adjoining at most $\log_p v$ representatives from a fixed coset transversal, since each enlargement multiplies order by at least $p$. Such a list generates each intermediate group over the point stabilizer, and its orbit partition into translates of the block of the point describes every invariant partition. This costs at most a polynomial overhead on $(v+1)^{1+\log_p v}$ choices. Remove duplicates. This proves (2), including the case of loss zero by stopping at a singleton.


## 2. A primitive estimate

We need the following dichotomy concerning a primitive group $D$ of degree $c\ge2$ with $a=v_p(|D|)$ and $f(c)-a\le t$. Separate out groups containing $A_c$ for $c\ge5$. For all remaining groups there is an absolute constant $K$ such that either
$$
  a\le K(t+1),
$$
or
$$
  a\le K\log(2p),\qquad
  \text{some minimal normal subgroup of }D\text{ contains a Sylow }p\text{-subgroup of }D.
                                                        \tag{3}
$$
In the second case choose a chief series starting with that subgroup.

**Proof.** Use [Maróti, On the orders of primitive groups, Theorem 1](https://doi.org/10.1016/S0021-8693(02)00646-4). Bounded exceptions are absorbed in $K$. In the product case on $l$ copies of the $k$-subsets of an $m$-set the group lies in $S_m\wr S_l$, with the natural alternating action excluded. Taking complements as needed, $c=\binom mk^l$, and $l(m+1)=O(\sqrt c)$. Indeed for $l=1$ we have $k\ge2$, and for $l\ge2$ use $c\ge m^l$ and boundedness of $l/m^{l/2-1}$ for $m\ge2$. Thus $a=O(\sqrt c/(p-1))$. As $c<p(t+a+1)$ by counting the first power of $p$, this gives $a=O(t+1)$.

In the other case $\log |D|=O(\log^2(2c))$. Consequently
$$
 a\le O\left(\log(2p)+\frac{\log^2(t+a+2)}{\log(2p)}\right).
$$
If $a>t+1$, absorb a constant multiple of $\log^2(2a)$ into $a/2$ for large $a$, obtaining $a=O(\log(2p))$ and $c=O(p\log(2p))$. For sufficiently large $p$ we have $c<p^2$ and $p>2\log |D|$. Smaller $p$ here give bounded $a$.

Take a minimal normal subgroup $M$. It is transitive. If abelian, it is regular elementary abelian of order $c=r^e$, and $D$ embeds into the affine group of that degree. For $p=r$ we have $e=1$. Otherwise at most one factor $r^j-1$, $1\le j\le e$, is divisible by $p$, since the order of $r$ modulo $p$ must exceed $e/2$ when $r^e<p^2$. This factor is less than $p^2$. Hence $a\le1$.

If $M=T^h$ for a nonabelian simple $T$, the primes of its outer automorphism group are at most $\max(h,2\log |T|)$ by [Kohl's bound](https://stefan-kohl.github.io/preprints/outbound.pdf) and permutation of simple factors. They are less than $p$. Thus the $p$-part of $D$ is accounted for by $M C_D(M)$. A nontrivial centralizer would be transitive by primitivity and then $M$ and the centralizer would both be regular. This gives $a\le2$. Otherwise $M$ accounts for the entire $p$-part, proving (3). $\square$


## 3. Constructing the list from S

Use as loss budget $t$ the value computed from the projections of $S$. These are Sylow subgroups of the projections of $G$, by surjectivity. For any $R\le S$ of index $p^h$, the loss of its image on every named set is at most $t+h$. This follows by mapping the cosets onto projected cosets. The same budget holds on each orbit of the projected group by Section 1.

We build a list of subgroups $R$ of $S$. For each $R$ take $D_R$ to be the product, over the named sets, of the normalizer covers from Section 1 for the projections of $R$. In particular
$$
                        N_G(R)\ \le\ G\cap D_R .
$$

1. Include $S$. Within each named set, for every orbit of $S$ list the parts of all invariant partitions by (2). Include the stabilizers in $S$ of individual parts, and all intersections of up to three such stabilizers. Each stabilizer is computed on the orbit of that part, of size at most $n$.
2. In each named set, for each single stabilizer $A$ from step 1 in that set, also allowing $A=S$, run (2) on every orbit of $A$ there. For each partition keep **one** subgroup, the kernel of $A$ on the set of parts. Keep every intersection $I$ in $A$ of at most $b_1=\lceil K(t+1+\log(2p))\rceil$ such kernels for this $A$ and set, provided $[A:I]\le p^{b_1}$. Include the empty intersection $A$.
3. With $b_0=\lceil K(t+1)\rceil$, for each such $I$ of index at most $p^{b_0}$ in $A$, also list **all** intermediate groups between $I$ and $A$. As in Section 1 it suffices to adjoin at most $b_0$ coset representatives from one transversal.

Step 1 is polynomial by (1) and (2). In step 2 the loss budget is at most $u=t+\log_p n$ for $n\ge1$. There are at most $(p-1)u+s_p(|X_i|)$ orbits to process. Hence the logarithm of the number of available kernels for one choice of $A$ and named set is
$$
                   O_C(\log(2p)+\log^2(L+2)).
$$
Indeed the logarithm of the partition bound is at most this much by (2). Multiplication by $b_1$ gives $O_C(L)$ by (1), using $\sqrt L\log^2(L+2)=O(L)$. Here it matters that we take kernels once per partition, without an extra choice of an individual point or part per kernel. Step 3 costs a polynomial overhead on $p^{O((t+1)^2)}$ choices per intersection. The subgroup operations, including kernels of actions on explicitly listed sets of parts, use standard polynomial-time permutation algorithms. Use successive point stabilizations in the actions on parts for step 1 and the kernel on a disjoint union of part domains for step 2. This avoids arbitrary subgroup intersection. Every listed $R$ has index at most $n^3 p^{b_1}$ in $S$. Section 1 therefore gives the required degree bound on all covers. Empty domains can be treated directly.

**What the list captures.** Suppose $C$ is any block in a $G$-invariant hierarchy in a named set, so that its translates are equal or disjoint. For an $S$-orbit meeting it, the intersection is a part in step 1, whose stabilizer is exactly $S_C$ by disjointness of translates. Thus $A=S_C$ is available. If $C$ has children forming a system preserved by $G_C$, then on any $A$-orbit inside $C$ the intersections with children give an invariant partition. The parts are equivariantly bijective with an orbit on children. Thus the kernel on **all** children is the intersection of some of the kernels in step 2. If its index in $A$ is $p^h$ with $h\le b_1$, at most $h$ successive strict decreases suffice, so the kernel is listed. For $h\le b_0$ all groups above this kernel in $A$ are listed as well. No hierarchy for $G$ needs to be known.


## 4. Generation

Write $J=\langle N_G(R):R\text{ listed}\rangle$. In particular $S\le J$. We prove $J=G$.

In each named set take as roots the orbits of $G$. At each nonsingleton node $C$ use a maximal proper invariant equivalence relation for the transitive action of $G_C$ on $C$, using equality if primitive. Its classes are the children and the action $D_C$ on them is primitive. Transport choices across each orbit of nodes by $G$. Child stabilizers are again transitive on their own points. This conceptual forest need never be constructed by the algorithm.

Write $c_C$ for the number of children. Summing over nonsingleton nodes in a named set, we have
$$
         v_p(|G_i|)\le\sum_C v_p(|D_C|)\le\sum_C f(c_C)\le f(|X_i|).
$$
Indeed the successive kernels on levels embed layer by layer in the corresponding products of child actions. For the last bound allow all child permutations in the trees, keeping the roots fixed. At each node all child subtrees are isomorphic. This gives a group inside the symmetric group with order the product of the local factorials. Hence each primitive action has loss at most $t$.

Use levels from the leaves up, padding short branches by trivial one-child steps to give equal root depths. Kernels of $G$ on the levels form an ascending series from $1$ to $G$. In a layer embedded in the product of child actions take a chief series for each $D_C$, transported across its orbit of nodes, with the choice in (3) when needed. The transported terms are well defined by normality. Enlarge the product of the terms from the identity to the full product one orbit and one chief step at a time, intersect with the layer and take preimages in $G$. This refines the series by normal subgroups of $G$.

In a nontrivial step $E<F$ the quotient
$$
               Q=F/E\hookrightarrow\prod_C L_C,\qquad L_C=A_C/B_C,
$$
is subdirect, where the product runs over the current orbit and $B_C<A_C$ is the chief step. Indeed the displayed map has kernel trivial by construction. Each projection is normal under $D_C$ by normality of $F$ in $G$. Chief minimality and transport force every projection to be onto. All $L_C$ have the same type, elementary abelian or powers of one nonabelian simple group. Let $M$ be the image of $J\cap F$ in $Q$. It contains a Sylow $p$-subgroup of $Q$ by using $S\cap F$.

**Lifting rule.** Let $E'\triangleleft F$ be normalized by a listed $R$, with $S\cap E'\le R$. If $x\in F$ and $xRx^{-1}\le E'R$, then $ex\in J\cap F$ for some $e\in E'$. Indeed $S\cap E'$ is Sylow in $E'$ by taking normal intersections twice. Hence $R$ is Sylow in $E'R$. Conjugate $xRx^{-1}$ to $R$ there and discard the left $R$-factor of the conjugator. The resulting $ex$ normalizes $R$.

**Choice of local subgroups.** For a step requiring a choice, except for $L_C=A_{c_C}$ with $c_C\ge5$ in the natural alternating or symmetric case, take
$$
        R=\{s\in S_C : \text{ the action of }s\text{ on children lies in }B_C\}.
$$
This centralizes $L_C$ and is listed. In the small valuation case the index of the child kernel in $S_C$ is at most $p^{b_0}$, so step 3 applies. In (3) we need just the child kernel at the first step and $S_C$ thereafter. For the sign quotient the choice is $S_C$ at odd $p$. At $p=2$ the sign layer is already covered by $S$ and needs no such choice. For a natural alternating step of order prime to $p$, $p>c_C$, so take $R=S_C$, acting trivially on all children.


**Order prime to $p$.** At each coordinate the choice above contains $S\cap E$. By the lifting rule with $E'=E$, $M$ contains $Q^R$ for every such choice. These fixed groups together generate $Q$.

Indeed, in the elementary abelian case over $\mathbb F_\ell$ with $\ell\ne p$, average a linear projection from the product to $Q$ over $S$. This gives an equivariant projection because $S$ preserves $Q$ and its order is invertible. Vectors supported at $C$ are fixed by that coordinate's choice of $R$. Their images, over all $C$, span $Q$.

In the nonabelian case every subdirect product of nonabelian simple groups is a direct product of diagonal simple groups, allowing twists by isomorphisms. Project away the last simple factor and induct. The kernel is normal in that last factor by surjectivity. A full kernel splits off the factor. A trivial kernel gives a surjection to the last factor from the previous product, using exactly one simple factor by commutation and simplicity. Now each diagonal factor of $Q$ projects injectively onto a simple summand at some $C$. It is the unique minimal normal subgroup of $Q$ projecting nontrivially to that summand. The $R$ for $C$ centralizes that coordinate, hence preserves this diagonal factor and centralizes it by injectivity. This proves the assertion.

**Order divisible by $p$.** An elementary abelian layer is covered by $S$. In a nonabelian layer, fix $C$ and let $E'$ be the kernel in $F$ of its projection to $L_C$. The local choice above, when applicable, normalizes $E'$, contains $S\cap E'$ and centralizes $L_C$. By the lifting rule the projection of $M$ contains every element of $L_C$.

In the remaining natural alternating step $B_C=1$. For any three-cycle use $R$ fixing its three children individually as sets. This intersection was included in step 1. It fixes $C$ setwise, normalizes $E'$, contains $S\cap E'$ and centralizes the chosen cycle on children. Apply the lifting rule to a lift of that cycle. The three-cycles generate the alternating group, giving surjectivity again.

Thus $M$ and $Q$ are subdirect products of the same nonabelian simple factors. Their orders are powers of the same simple group order by the diagonal description. Strict containment would force $p\mid[Q:M]$, impossible since $M$ contains a Sylow subgroup. So $M=Q$ in every layer. Induction gives $G=J$ and hence the recovery theorem. $\square$


## 5. Unambiguous verification and comparison

Suppose one can recover $G\cap D$ on request for explicitly supplied $D$ in the stated class. We allow polynomial-time subroutines with a unique successful transcript giving the correct output, including for empty transporters. All calls below are on groups constructed within the class even for incorrect guesses that reach the call. For graphs and explicit relation tables these calls are just string transport on tuples, using [Ye, Chu and Lin](https://xuda-ye-math.github.io/Graph-Isomorphism/Paper/main.pdf) as specified in [Tables, Section 1](Tables.md). Graph canonical images below use the stronger conclusion of [Ye, Chapter 22](https://github.com/xuda-ye-math/Graph-Canonical-Labeling/blob/14907b41b3dc860e0d51fdd0e9238afb298f6362/Paper/chapters/22-degree.tex). The cost parameter $2^{O(\log^2(d+2))}$ is polynomial here.

Guess the canonical stabilizer table of $H\le B$. For a fixed order of the points record, for each next point and each possible image in the stabilizer of the preceding points, the lexicographically least element realizing it, or an absence symbol. Recompute this table from the group generated by its entries and compare literally. The entries generate by successive cancellation, and the least elements are obtained by minimizing successive images in a coset. These are polynomial-time operations by [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). This gives one encoding per subgroup. Check $H\le G$ on generators, by direct tests or singleton transporter queries.

Take the first prime in the specified list satisfying (1) for $H$, rejecting if none exists. Use [Kantor's algorithm](https://doi.org/10.1016/0022-0000(85)90052-2) to take a Sylow $p$-subgroup $S$ of $H$, with deterministic choices. Require $G\cap D_S\le H$. Then $N_G(S)\le H$, so $S$ is Sylow in $G$. Otherwise a strictly larger $p$-group in $G$ containing $S$ would enlarge its normalizer inside that $p$-group, contradicting the choice in $H$. The normalizer condition follows for instance by letting $S$ act on the cosets of $S$ in the larger $p$-group and counting fixed cosets modulo $p$.

The projected losses for $H$ and $G$ now coincide at this prime. Check $G\cap D_R\le H$ for every group in Section 3. By Section 4 this forces $H=G$. Conversely the true table passes for the first qualifying prime. Thus the existential condition over primes has a UP test, even if several primes work.

**Canonical labeling.** For a single object use the same prime and Sylow selection on the certified table. Construct the characteristic orbit trees of Section 1 on all named sets. Transport them to standard ordered models by sorting child tree types recursively, using arbitrary deterministic tie resolutions. Record types, coordinates and generators using just these standard trees. Canonize the transported string under the group of all tree isomorphisms of this model preserving names. This is exactly the cover used for $S$, in standard coordinates. An isomorphism can be adjusted by a target automorphism to carry the two chosen Sylow subgroups to one another, so induces a tree isomorphism. The orbit of strings under the standard tree group is therefore independent of the input labeling. The output is a relabeling and comes with a witness.

For isomorphic objects the count is $|G|$ and otherwise it is zero. The two-sided promise gives a total unique computation of this number. For a positive verifier on the source condition alone, guess just the least isomorphism modulo right composition by the certified $G$, checking minimality by the same coset procedure. Throughout, size budgets and the prime list for canonical labeling are taken invariantly, for example using the length of a fixed dense encoding.


## 6. Tensor isomorphism with large factor colors

Use the semisimple setting of [Tables](Tables.md) with the same convention on prescribed determinants. Retain the case 2 bound $|L_a|^{m_a}\le d$ for multiplicities $m_a>1$, writing $L_a$ for the part field. **Delete the bound on the number of factors of a color.** There are two options for the permutation domain.

* Use rational factors, assuming all prime divisors of center degrees are at most $d$.
* Use the geometric labels, that is, the embeddings of the centers with their successor permutations. In this option impose no smoothness assumption.

Use the indicated colors on the chosen labels or a finer intrinsic coloring. Write $G$ for the image on them of the **actual** automorphism group with the homogeneous determinant restrictions. The condition is (1) for the projections of this $G$ on the color classes, using $\log d=O(\sqrt{\log(N+2)})$. Under these conditions we obtain a unique polynomial-time transcript for recognition of (1) on each input and for **exact counts** on the two-sided promise, hence promise $\mathrm{UP}\cap\mathrm{coUP}$ for both tensor comparisons. Positive instances need only the source condition for a UP verifier. No hypothesis on the complexity of computing $G$ is made.

Indeed the supplied-coset version of Tables counts comparisons in each required label coset. In the geometric version first transport the successor relation as a binary string, accounting for all shifts inside the supplied coset. Enlarge the common degree budget to the maximum of the cover bound and $d$. For $G\cap D$ recover generators by pinning successive images. For each possible image of the next point under the current stabilizer, test positivity with that image also prescribed, and complete a successful prefix one point at a time. The restrictions are cosets of point stabilizers in $D$, so the same algorithm applies. The resulting representatives generate by cancellation. This implements all tests of Section 5. The positive verifier guesses just the least feasible label bijection modulo the certified group, testing it by the singleton count. All feasible bijections form one coset because the determinant ratios of two comparisons are one on constrained slots.

For the exact count on two inputs use the two certified groups. Take budget data common to the pair. Different sets of qualifying primes or different tree types preclude comparison. Otherwise use the full coset of forest isomorphisms from Section 5. An actual comparison, if one exists, can be adjusted to induce such an isomorphism by Sylow conjugacy **in the target label image**. Every such adjustment lifts to an actual homogeneous automorphism by definition. If the restricted count is $w$ and the forest group on the source is $D$, the full count is
$$
                              w[G:G\cap D].
$$
Indeed in a nonempty answer all allowable label maps have equal fiber size, and exactly $|G\cap D|$ of the $|G|$ feasible maps carry one forest onto the other. This proves the claim without selecting a scalar solution or enumerating the label group. These conclusions about tensors concern comparison and counting. They do not require a canonical choice of the field or scalar witnesses.

A useful third option mixes the two domains. Use whole colors of rational factors on the smooth side and geometric labels elsewhere. On the geometric side transport successor first. On the rational side lift generators to the cycles with independent rotations as in Tables. The kernel is a product of cyclic groups with prime divisors at most $d$, so the same proof applies.

