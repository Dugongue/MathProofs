[Proof guide](README.md)

# Unbounded position sets and correlated local permutations

Let $`H\le\operatorname{Sym}(U)`$ have every composition factor embeddable in $`S_d`$. A record of a fixed type is an injection $`x:[b]\to U`$ up to the left action of the type's fixed group $`\Theta\le S_b`$. The right action of $`H`$ is postcomposition. We allow many types, varying supports, binary multiplicities and arbitrary overlaps. Let $`N`$ count the explicit data, including all permutation domains. Write $`Q_d=2^{O(\log^2(d+2))}`$ in upper bounds.

We use the [sharp string reduction](../SharpGraphCanonization/Audit.md) and [subset canonization](../FixedParameterCanonization/Subsets.md#thm-subset). The actions passed to them are images of subgroups of $`H`$, with one explicit extension by small-degree factors in part 3. We always lift answers with the whole kernel, apply one winning map to all the original data and continue under the target stabilizer. We order and process types successively. Nullary types require only their multiplicities.

**Theorem 1.** The following bounds hold for deterministic canonical images of multisets of records, including the full coset in $`H`$ taking the input to its image.

1. For arbitrary position groups, the time is $`Q_d(WN)^{O(1)}`$ for the prefix parameter $`W`$ defined below. In particular, if every record meets each point orbit of $`H`$ in at most $`m`$ points, the time is $`Q_d\,2^{O(m)}N^{O(1)}`$.
2. Fix a constant $`c`$. Suppose every nonabelian simple section $`T`$ of each position group satisfies $`|T|\le\mu(T)^c`$, where $`\mu(T)`$ is the smallest index of a proper subgroup. The time is $`Q_d N^{O_c(1)}`$. This includes arbitrary solvable position groups and imposes no bound on their primes, derived lengths, degrees or orders.
3. Suppose every orbit of each position group has size at most $`a`$. No independence between these actions is required. The time is $`Q_d\,2^{O(\log^2(a+2))}N^{O(1)}`$. In this assertion orbits carrying the full symmetric or alternating action can have unrestricted size.

Each bound allows unbounded total arity. The constant in $`O_c(1)`$ may depend only on the fixed class in part 2. In part 3 one may take $`a`$ polynomial in $`d+2`$ while retaining the sharp parameter bound. The three assertions can be used on separate types, since restricting the point group does not increase the relevant orbit sizes. They do not establish this time bound for simultaneously unrestricted prefix sizes and unrestricted position groups.

## Pointed restrictions

Fix a type. Canonize the multiset of supports first. Write $`P`$ for the current subgroup and $`\mathcal S`$ for the distinct occupied supports in the selected image. For each $`P`$-orbit in $`\mathcal S`$ choose one model $`S`$ and an ordering of its points. The ordering is chosen in the canonical support coordinates from the group and support data only. For $`0\le j\le b`$ let $`A_j`$ be its prefix of size $`j`$. Use

```math
 W=\max_{S,j}|A_j^{P_S}|,
```


with $`P_S`$ the setwise stabilizer in $`P`$, including $`W=1`$ for empty data. Use any fixed polynomial-time rule for choosing these orders. The bound also applies to externally fixed orders on the canonical support models. An order satisfying the first corollary in part 1 is obtained by listing the intersections with the original point orbits consecutively in fixed orders. Each prefix cuts at most one such intersection. Only a subset of that intersection can vary, giving $`W\le 2^m`$. More generally one may use orbits of $`P_S`$ on $`S`$ itself.

For another useful estimate take a tree of blocks on each transitive orbit of $`P_S`$, with primitive induced groups on children, and list the leaves in depth-first order. For a proper nonempty prefix in this orbit there is at most one partially read child at any node. If a child is partial, its possible images and the set of preceding children are specified by a permutation in the local group. Having specified these, the further image is given by a fixed transporter followed in the appropriate coordinates by an element of the child stabilizer. If no child is partial only the set of preceding children matters. Inductively $`W`$ is at most the maximum product of the local group orders on a root-to-leaf path, with the initial orbit split free. Thus a uniform bound $`r^C`$ for each primitive group of degree $`r`$ gives $`W\le b^C`$ by telescoping.

For each $`j`$ take all translates by $`P`$ of the flags $`(S,A_j)`$ from the models. For $`j>0`$ also take all translates of $`(S,A_{j-1},A_j)`$. There are at most $`|\mathcal S| W`$ flags of a given length at one level and at most $`b`$ times that many adjacent pairs. Traverse their orbits by generators. Keep these domains fixed throughout the refinements.

Write $`f=x^{-1}:S\to[b]`$. Its partial label on $`A\subseteq S`$ is the class of $`f|_A`$ under postcomposition by $`\Theta`$. A class is represented by its least tuple of values, in the fixed order of the arguments, using successive point stabilizers and orbit tests. Thus the label is independent of the representative of the record. A point map $`g`$ sends the partial map to the map taking $`u^g`$ to $`f(u)`$ for each $`u\in A`$. This gives an effective bijection on the labels.

At level $`j`$ the datum at $`(S,A)`$ is the histogram of partial labels on $`A`$, counting records of this support. Level zero is known. Suppose the histograms at level $`j-1`$ have been fixed. For every adjacent pair $`(S,A,B)`$, with $`B=A\cup\{u\}`$, and every occupied previous label $`\lambda`$ at $`(S,A)`$, take a representative $`f_0`$ of $`\lambda`$. Form the orbits of

```math
                  \Theta_{(f_0(A))}
```


on the unused positions, where parentheses denote pointwise stabilization. These orbits index precisely the extensions of $`\lambda`$ to $`B`$. Indeed transport the old partial map to $`f_0`$ and read the orbit of its value at $`u`$. The ambiguity is exactly the displayed pointwise stabilizer. Conversely any member of the orbit gives a representative of that extension. This constructs at most $`b`$ labels per old occupied label, even when $`\Theta`$ has very large order.

Use the count of each extension, including zero, as a string on the indicated adjacent pairs and extension labels. The current group permutes this domain. Transport a representative partial map and put the result in the target list by the same orbit test. This respects products since it acts on actual classes. The old labels that specify the domain are fixed as a family by the previous step. In particular the domain does not depend on which extensions are occupied. Apply sharp string canonization.

The string is equivalent to the new histograms in the fixed previous coordinates. Each new label determines its restriction on every preceding flag. Conversely every new flag has a predecessor and reading the counts on any one such adjacent pair recovers the histogram there. Ties between different predecessors require no choice of compatible position maps. Every count was obtained from the same transported multiset. At $`j=b`$ the full histograms are exactly the desired multiset. Every intermediate level is a function of this multiset in the fixed support coordinates, so every map to the final image attains all the earlier choices. There are at most $`N`$ occupied labels per flag. The numbers of stages, string lengths and other operations are polynomial in $`WN`$, proving part 1.

## A refinement rule

For parts 2 and 3 we use [the method of occupied parents](../FixedParameterCanonization/Graphs.md#eq-core-change). We recall the rule to specify the size that matters. Given $`\Theta\le R\le S_b`$, the $`R`$-parents of the records are the classes $`Rx`$, adding counts on equal classes. Suppose their multiset is already fixed. Let $`\Omega`$ be an explicit $`R`$-set and $`Z`$ an explicit set of tuples on it with $`\Theta\le J=\operatorname{Stab}_R(Z)`$. We require generators for $`J`$. In each occupied parent $`C`$ choose its least injection $`\rho_C`$ and encode a $`J`$-child by

```math
             Jx\longmapsto (C,Z^{x\rho_C^{-1}}).
```


The element $`\rho_C g\rho_{Cg}^{-1}\in R`$ acts between the corresponding copies of $`\Omega`$ for an allowed point map $`g`$. The middle factors cancel in a product of two such transitions, giving an action. Within a parent, equality of the encodings means $`xy^{-1}\in J`$, so this encoding is injective. The parent names move with their copies.

To canonize the multiset of encodings, first canonize the union of all tuples present by encoding a tuple as a subset of position-value pairs, adjoining its length. In the resulting fixed tuple list the residual group permutes tuple names by lookup. Use subsets of those names, with a moving parent marker and a fixed multiplicity marker after merging repetitions. This gives the full image by another subset call. Each union was a function of the data being canonized and the child multiset determines every earlier parent multiset. Hence no attaining maps are lost. No action on all possible tuples is used. With at most $`L`$ explicit letters, entries and generator data for a refinement, its cost is $`Q_d(LN)^{O(1)}`$, including the lifts. Restart each refinement from the transported original injections. In particular the lengths of the auxiliary domains do not multiply over refinements.

## Polynomial marks inside a restricted position group

We prove part 2. Say a group satisfies the section bound if $`|T|\le\mu(T)^c`$ for each of its nonabelian simple sections. This condition is inherited by sections, products and extensions. Indeed a subgroup surjecting onto a simple group sends its intersection with a normal kernel either onto the whole simple image or onto the identity.

We need two consequences. First, primitive permutation groups satisfying the bound have order polynomial in their degree with exponent depending only on $`c`$. Apply [Babai, Cameron and Palfy](https://doi.org/10.1016/0021-8693%2882%2990323-4). Alternating degrees are bounded because $`v!/2\le v^c`$ is necessary. Classical dimensions are bounded because in natural dimension $`h`$ over a field of order $`q`$, the projective point action gives $`\mu(T)\le q^h`$ while $`h^2\log q\le 64\log|T|`$ in the large classical families by [YCL, Lemma 5.6](../SharpGraphCanonization/Sources.md#ycl). The bounded-dimensional exceptions cause no issue. Second, a nonabelian simple section of a group on $`b`$ points has order at most $`b^c`$. Indeed take a smallest subgroup mapping onto the section. A moved point has a stabilizer whose image is proper by minimality and has index at most $`b`$.

### Building a first parent group

On each orbit of $`\Theta`$ choose a maximal hierarchy of blocks. For a node the induced action of its setwise stabilizer on children is primitive, since an intermediate partition could otherwise be transported to all translates. Choose a representative node per orbit and identify its children with those of each translate by fixed elements of $`\Theta`$. Take the group $`R`$ of all tree permutations preserving node types and allowing independently at each internal node the primitive group in these coordinates. The point orbits are kept distinct. The children of a node are transitively permuted by its stabilizer, and all their descendant trees can be identified by the same transport procedure. Hence all independent local choices do extend. Generators are obtained by lifting local generators with the other local choices trivial. This group contains $`\Theta`$ and satisfies the section bound by successive extensions. Every local order is polynomial in $`b`$ by the primitive bound.

The $`R`$-parents can be canonized directly. Give each leaf its assigned point. A node is named by its type and the orbit of the ordered list of its child names under its local group. List this orbit as a set of tuples. Two names agree exactly when their subtrees correspond under the allowed choices, by induction using independence. To avoid duplicating the lower lists, canonize level by level the union of the distinct names actually occurring over the input, starting from the leaves. At each level a name now uses only previously numbered children. Canonize these sets of tuples by the two subset operations above and use the resulting fixed ordering of names. Node types are retained as markers. For trees of different depths use the height above the leaves, which is the same on translates. Finally use the ordered list of root names per record, with counts. Each intermediate union is recovered from the final forest data by reading child names in the defining tuple sets recursively. Thus these choices are equivariant functions of the $`R`$-parents, and the answer retains the full coset. There are polynomially many occurrences across the original forests and each orbit list costs $`b^{O_c(1)}`$. The procedure works on the transported input at each stage.

### Descending from the envelope

Suppose $`\Theta<R`$. Choose a chief series $`1=R_0<\cdots<R_e=R`$ and the least $`j`$ with $`\Theta R_j=R`$. In $`K=R/R_{j-1}`$ set $`M=R_j/R_{j-1}`$ and $`P_0=\Theta R_{j-1}/R_{j-1}`$. Then $`P_0<K`$, $`P_0 M=K`$, and $`M`$ is minimal normal. The permutation quotient algorithms in [YCZ, Section 3.3](../SharpGraphCanonization/Sources.md#ycz) give these data in polynomial time. We construct a mark with known stabilizer between $`P_0`$ and $`K`$, strictly below $`K`$. Pull back to $`R`$ and apply the refinement rule. In computing $`P_0\cap M`$ one may intersect the preimage of $`P_0`$ with the series term by taking the kernel of its projection to $`R/R_j`$. Only normal-section operations are needed here.

**Nonabelian case.** Write $`M=\prod_i T_i`$ and list the elements of each $`T_i`$ separately, possible in polynomial time by the section bound. Conjugation by $`K`$ acts on the disjoint union $`\Omega`$ of these lists. Put $`L=P_0\cap M`$ and let $`L_i`$ be its projections. The factor names are transitive under $`P_0`$ by minimality and $`K=P_0 M`$. We use the three constructions of [YCZ, Section 8](../SharpGraphCanonization/Sources.md#ycz), with the following explicit stabilizers.

* If $`L=1`$, take a second copy of $`\Omega`$ acted on through $`K/M\simeq P_0`$. Mark the identity matching. Its stabilizer contains $`P_0`$ and intersects $`M`$ trivially since conjugation on the first copy is faithful on $`M`$. The stabilizer is $`P_0`$.
* If all $`L_i`$ are proper nontrivial, mark their union. The stabilizer is $`P_0\prod_i N_{T_i}(L_i)`$. These normalizers are proper by simplicity and are found on the individual element lists.
* If all $`L_i=T_i`$, mark the graphs on all ordered distinct pairs of factors on which the projection of $`L`$ is a graph of an isomorphism. The graphs are preserved as a family by $`P_0`$. Their simultaneous stabilizer in $`M`$ is $`L`$. Indeed write $`K_i`$ for the kernel of projection from $`L`$ to $`T_i`$. Distinct kernels give full two-factor projections by maximal normality, and identical ones give the indicated graph. Project to one representative from each equal-kernel class. To isolate a representative $`i`$, intersect the other representative kernels. Each projects onto $`T_i`$ and so does their intersection, since the commutator of two such normal subgroups is in both and projects onto the perfect group $`T_i`$. Hence the representatives vary independently. Within a class, preserving a graph by coordinate conjugations forces the conjugating elements to satisfy that same graph by triviality of the center. These are exactly the relations defining $`L`$. The stabilizer in $`K`$ is therefore $`P_0 L=P_0`$.

All projections and graphs can be computed on lists of at most two factors at a time using generators of $`L`$. No simultaneous enumeration is required.

**Abelian case.** Now $`L=P_0\cap M`$ is normalized by $`P_0`$ and $`M`$, so $`L=1`$. Identify $`M`$ with its simple conjugation module $`V`$ over $`\mathbb F_p`$. Write $`u=\dim V\le\log(b!)`$, $`p\le b`$. On $`P_0\backslash K`$ the resulting action is $`x\mapsto xD_g+a_g`$, with $`P_0`$ fixing zero. A spanning orbit $`\mathcal L`$ of nonzero dual forms gives a mark

```math
  Z=\{(\lambda,0):\lambda\in\mathcal L\},\qquad
  (\lambda,z)^g=(D_g^{-1}\lambda,z+a_gD_g^{-1}\lambda).
```


This is the equation action of [YCZ, Lemma 7.1](../SharpGraphCanonization/Sources.md#ycz). The mark stabilizer is exactly $`P_0`$ since vanishing of all these forms detects zero.

The improvement needed here is that the orbit can be constructed in polynomial time for the section bound. Apply YCZ, Lemmas 7.4 and 7.5, to the conjugation module on $`b`$ points. They give a subgroup $`Y\le R`$ of index at most $`u`$, a scalar extension $`E`$ and an equivariant surjection from $`E\otimes V`$ onto a homogeneous leaf $`X`$ of dimension $`\delta\le u`$. The computations of these lemmas use only polynomial-size field, algebra, series and permutation operations, as detailed in their proofs. In tensor coordinates the active elementary abelian chief layers $`M_\ell`$ of $`Y`$ contribute factors of dimension $`d_\ell`$ with $`|M_\ell|=d_\ell^2`$. The individual active nonabelian simple factors $`T_\nu`$ contribute dimensions $`e_\nu\ge2`$, with

```math
                  \prod_\ell d_\ell\prod_\nu e_\nu=\delta .
```


We bound the orbit of a pure tensor line in the dual under the actual action of $`Y`$.

For an elementary layer, the image of $`Y`$ on $`M_\ell`$ is irreducible by the chief property. Its semidirect product with the translations of $`M_\ell`$ is primitive, since a block through zero would be an invariant additive subgroup. This affine group satisfies the section bound by extension. Thus the conjugation image has order at most $`|M_\ell|^{O_c(1)}`$. The kernel in the projective action on the tensor factor over this conjugation image has order at most $`|M_\ell|`$. Indeed an operator centralizing the projective lifts scales the lift of each $`m\in M_\ell`$ by a scalar depending multiplicatively on $`m`$. The number of characters is at most $`|M_\ell|`$, and a trivial character forces a scalar operator since the lifts span the full matrix algebra. Consequently any line on this dual factor has orbit of size $`d_\ell^{O_c(1)}`$.

For a nonabelian factor the corresponding projective stabilizer image embeds in $`\operatorname{Aut}(T_\nu)`$ by the same argument, since perfect groups have trivial characters. Its order is at most $`|T_\nu|^2\le\mu(T_\nu)^{2c}`$ by two-generation. In each orbit of factor names choose one dual line and transport it to the other names by fixed elements of $`Y`$. At a given destination every translated choice then belongs to the orbit of that destination's chosen line under its name stabilizer. Indeed the transport from the representative to the source, the given move and the inverse of the fixed transport to the destination compose to a loop at the representative. Thus the number of possibilities for the whole tuple is bounded by the product of the individual bounds, without a factorial for permuting names. By YCZ, Lemma 7.7, the permutation source on $`b`$ points gives

```math
                    \sum_\nu\log\mu(T_\nu)=O(\log(b+2)).
```


It follows that the chosen tensor line has orbit of size $`(b+2)^{O_c(1)}`$. The choices require only the tensor coordinates and transports of names.

Pull a nonzero form on this line back to $`E\otimes V`$ and restrict it to $`1\otimes V`$. This is a nonzero $`E`$-valued form there, since the images span $`X`$ over $`E`$. Its line orbit under $`R`$ is at most $`u`$ times larger by the index bound. The scalar group of its line stabilizer has order at most $`b^2`$ by YCZ, Corollary 7.3, applied to the original conjugation section. Take a prime-field coordinate nonzero on its values. Its orbit is at most as large as the orbit of the actual form, since the coordinate projection commutes with the group. Traverse the resulting polynomial-size orbit under the dual generators. It spans by simplicity, proving the required assertion.

All resulting marks and their stabilizer generators are now available in $`(b+2)^{O_c(1)}`$ work on compressed presentations. There are at most $`\log(b!)`$ strict descents, each retaining the section bound. This proves part 2.

## Goursat relations across many position orbits

We prove part 3 by imposing one further projection at a time. Give the position orbits a fixed order and let $`B_i`$ be their individual images. First impose the direct product of these images. One can do this by canonizing, for each orbit, the union of the distinct projected records by [Theorem 7.2](../FixedParameterCanonization/Graphs.md#thm-records) with arity at most $`a`$. The actual group on the point set still comes from $`H`$. For a full symmetric image a projected record is its support. For a full alternating image first canonize supports, then use the two parity classes of each ordered support list under the transition permutations between fixed support orders. These classes are explicit letters with known action. For each orbit the distinct projected records now have fixed names, permuted by the remaining point group. Canonize the tuple of names per record as a multiset by the subset algorithm. All earlier unions were determined by the direct product parents. This yields the claimed first parent multiset with all maps.

Suppose the first $`j-1`$ coordinates now have their actual joint image $`A`$ and the next one has individual image $`B=B_j`$. In the current parent group the relevant factors are $`A\times B`$. Let $`D\le A\times B`$ be the joint image on these $`j`$ orbits. Write

```math
    N_B=\{z:(1,z)\in D\},\qquad
    \phi:A\longrightarrow B/N_B,\qquad
    \phi(x)=yN_B\quad\text{for }(x,y)\in D.
```


Both projections of $`D`$ are onto. Thus $`N_B`$ is normal, $`\phi`$ is a well-defined surjective homomorphism and $`D`$ is defined by $`\phi(x)=yN_B`$. Compute the kernel on the first projection and use generator lifts to evaluate $`\phi`$. Every remaining position factor is carried untouched in the refinements below.

For alternating or symmetric $`B`$ of degree at least five, $`B/N_B`$ is trivial, cyclic of order two or $`B`$ itself by the normal subgroup structure. On two copies of its faithful domain use the identity matching with actions through $`\phi`$ and through $`B\to B/N_B`$. The stabilizer is exactly $`D`$. This is one polynomial refinement, including when the quotient is trivial.

For $`\deg B\le a`$ we give a version which requires no small faithful permutation representation of $`B/N_B`$. In $`B\times B`$ set

```math
           D'=\{(y,z):yN_B=zN_B\}.
```


Use [Proposition 7.4](../FixedParameterCanonization/Graphs.md#prop-core-mark) successively on the $`2a`$ or fewer letters to construct a descending chain from $`B\times B`$ to $`D'`$ with explicit marks for consecutive stabilizers. The construction and computation of stabilizers cost $`2^{O(\log^2(a+2))}`$ times a polynomial. All terms contain $`N_B\times N_B`$. Transfer each term $`R'`$ to

```math
  R=\{(x,z)\in A\times B:
            (y,z)\in R'\text{ for a lift }y\text{ of }\phi(x)\}.
```


The condition is independent of the lift. The first and last terms are $`A\times B`$ and $`D`$. Generators are obtained by lifting generators of $`R'`$ through $`D\to B`$ in the first coordinate and adjoining the kernel on that coordinate. More explicitly, for $`(y,z)\in R'`$ choose $`(x,y)\in D`$ and output $`(x,z)`$, adjoining $`(x_0,1)`$ for all generators $`(x_0,1)`$ of the kernel of $`D\to B`$. These elements generate the specified image by the fiber product description.

There is a lift ambiguity in using an $`R'`$-mark on a copy of the domain for $`R`$. Here is how to keep the action honest. For each occupied parent $`C`$ and point move $`g`$ let $`(x_C(g),z_C(g))`$ denote the relevant coordinates of its transition $`\rho_C g\rho_{Cg}^{-1}`$. Allow every lift $`(y_C(g),z_C(g))`$ in $`R'`$ with $`y_C(g)N_B=\phi(x_C(g))`$. Over each generator choose one lift at each occupied parent. Adjoin independent copies of $`N_B\times 1`$ at every parent. Retain the original point action as well. The lifts compose by the transition rule, and these generators realize precisely all possible lifts, since any two over one element differ by the independent kernel choices. The kernel in the resulting permutation action is an image of a product of copies of $`N_B`$. Consequently the enlarged group has all composition factors embeddable in $`S_{\max(d,a)}`$.

The mark of the next term is fixed by $`N_B\times 1`$, which is normal in the current term. Hence every translate of the whole mark is fixed by this kernel. Encode a child exactly as in the refinement rule using any lift of its coordinates. Equality of encodings is membership of the relative lift in the next term, precisely the transferred child relation. The enlarged action gives an equivariant encoding, including on individual letters where the choice of lift can matter. Canonize the tuple sets under this enlarged group and project the full coset to the point group. Every allowed point map has lifts and all its lifts act identically on whole encodings. This proves fullness.

After each stage discard the auxiliary action. Every step has cost $`Q_d\,2^{O(\log^2(a+2))}N^{O(1)}`$ since the string parameter is at most $`\max(d,a)`$ and the auxiliary lists have size $`2^{O(\log^2(a+2))}N^{O(1)}`$. There are at most $`b`$ positions at which a new constituent is joined and at most $`\log((2a)!)`$ strict local descents per small constituent. The last joint image is $`\Theta`$, proving part 3.
