# Parallel total UP queries for direct sums and marked graphs

All circuits and reductions below are uniform. An unambiguous partial calculation has at most one accepting transcript **on every input**, and exactly one on its domain. It can be queried nonadaptively through a total UP language. Query the success bit and each output bit separately, using fixed padding, with zero for every bit on failure. The verifier runs the whole calculation and checks the requested bit. Malformed requests reject. A constant number of such languages can be combined by tags. A disjunction of polynomially many total UP tests is in FewP by guessing one index with a unique encoding. These observations concern ordinary languages. A unique accepting transcript only on promised inputs does not justify such a query.

This distinction matters even for a single search step. An unrestricted promise oracle for a formula with zero or one solution can behave arbitrarily on larger populations. Smart reductions control the actual calls. A total UP predicate has to control all strings, including inputs never asked by the reduction. For smart reductions in graph isomorphism see [Crasmaru, Glaßer, Regan and Sengupta, Section 3](https://cse.buffalo.edu/~regan/papers/pdf/CGRS04.pdf#page=8).

## 1. A separate choice at each tensor summand

Use dense, concise three-tensors in $V_1\otimes V_2\otimes V_3$ over an explicitly given finite field $k=\mathbb F_q$, with positive dimensions and the ordinary covariant action, without mode permutations. Concise means the flattenings are injective on the dual spaces. Allow **rectangular** formats. The input length $N$ includes the pair and any determinant equations. Fix a polynomial $P(N)\ge 1$. For a summand $A$ and a mode $j$ of dimension $a$, let $H_j(A)$ be the projection of the ordinary stabilizer to that factor. Call the mode eligible if
$$
       q^{\binom a2}/|H_j(A)|_p\le P(N),\qquad p=\operatorname{char}k.
$$
The subscript means the $p$-part. Eligibility is invariant under comparison. The same index is obtained on a dual mode.

**Theorem 1.** Consider pairs for which each indecomposable direct summand on either side has at least one eligible mode. The mode need not be supplied, and the choices can vary independently even between inequivalent summands of the same format. Domain membership, the ordinary comparison count, the special-linear comparison count and the count with any simultaneous equations on products of determinant powers are computable in $\mathsf{FP}^{\mathsf{UP}}_{\parallel}$. Counts include zero. The function is total with a separate failure flag off the domain. Validate field encodings, sizes, formats and equation syntax before invoking any partial tests. There is no field-size bound.

In particular the conjunction of the domain with either comparison decision, and the conjunction with the negative decision, are total languages in $\mathsf P^{\mathsf{UP}}_{\parallel}$. No unique maximum hypothesis is required.

**Local calculation.** We use [the projected group theorem](../HiddenFlagsAndOrderDigits/Pencils.md) together with [the projective slice theorem, Theorem 1](../TensorComparisonBySliceRankAndSymmetry/Projective.md). For fixed $j$ eligibility has an unambiguous partial calculation. On a pair first require both eligibility transcripts. Then the exact local comparison count with determinant equations has a unique transcript. To see the scope of this last assertion, view the $j$th dual space as the labels of an injective pencil $S\to\operatorname{Hom}(U,V)$. In the convention $P X(s)=Y(fs)L$, the label and input maps are contragredients of the two corresponding covariant maps and the output map is covariant. Invert the appropriate determinants. No equality between $\dim U$ and $\dim V$ is used.

For clarity, the projected group theorem states general determinant conditions only over fixed fields. Its small-field branch in Section 3 enumerates all triples for $q\le P(N)^{4096}$, which still costs polynomial time here. In the larger-field branch in Sections 2 and 4 the only comparison counts needed with extra equations are between specified flags. The specified projective marks there span, so Theorem 1 of the projective slice result applies over arbitrary fields to every such system with signed binary exponents. Right translations in the unipotent group and changes of target flag within the invariant series lift with all determinants one, as proved there. Both multiplicity factors therefore preserve every imposed equation. Conciseness excludes the noninjective case in Section 5. This proves the claimed extension for these blocks. All subcalculations use the bound of the outer input, implemented with unary padding. The test for each mode is performed before invoking any promised count.

**Decomposition.** The centroid consists of triples of endomorphisms whose actions on the three separate modes give the same tensor. It is obtained by linear equations. Acting on two distinct modes commutes. Thus successive actions of two centroid elements on one mode can be transferred to the other two modes in either order, showing by conciseness that the endomorphisms commute. Transferring the actions also proves closure under products. For an idempotent triple the tensor splits along its images and kernels, since all mixed components vanish. Conversely every splitting gives such projections. The primitive idempotents therefore give exactly the indecomposable blocks and are permuted by all comparisons. Each block is concise, since a kernel on it would give a kernel on the original tensor.

In a finite commutative $k$-algebra the dimension of the subspace $z^q=z$ equals the number of local factors. Indeed on each local factor the residue is in $k$, and a nilpotent fixed by Frobenius vanishes. Compute this dimension by linear algebra, then guess that many nonzero orthogonal idempotents summing to one in sorted order. This forces exactly the primitive list. Deterministic bases for the images fix coordinates. Thus the decomposition has a unique transcript. The queries below can reconstruct it internally, referring to blocks by ordinal numbers up to the ambient dimension.

## 2. Recording determinant cosets in polynomial space and time

The issue with using local counts is that individual special-linear answers need not combine. A determinant in one summand may compensate another. We give an explicit method to combine them, including when $q-1$ is exponentially large. Put $C=k^\times$ and $s=q-1$. The map below uses only the first source block's ordered dimensions $a_1,a_2,a_3$.

Let $Z\le C^3$ consist of the triples
$$
              (u^{a_1},v^{a_2},(uv)^{-a_3}).
$$
This is a subgroup of the global stabilizer determinant image, by scalar actions on this block alone. Apply integral Smith reduction to the two columns $(a_1,0,-a_3)^t,(0,a_2,-a_3)^t$. In the resulting row coordinates $B$ on $C^3$ (integral matrices act by monomials), $Z$ becomes $C^{e_1}\times C^{e_2}\times\{1\}$ for positive diagonal entries $e_i$. Their product divides $a_1a_2$ by the minors formula. Put $c_i=\gcd(e_i,s)$ and $\mu_d=\{z\in C:z^d=1\}$ for $d\mid s$. Then
$$
 \pi(z)=\left((Bz)_1^{s/c_1},(Bz)_2^{s/c_2},(Bz)_3\right)
     \colon C^3\longrightarrow E\times C,\qquad E=\mu_{c_1}\times\mu_{c_2}
$$
is onto with kernel $Z$. The group $E$ has polynomial size. The sorted lists of its coordinate roots have unique transcripts by checking each list has exactly $c_i$ distinct roots. No generator of $C$ is needed.

For any two blocks of the same ordered format both eligible at a specified mode, take the images under $\pi$ of all determinant triples of their comparisons. The same projection is used for every block, even if the local dimensions differ from the first block's. Record the empty set or a coset of a subgroup of $E\times C$. Each occupied label $\xi\in E$ has a fiber $\gamma_\xi\mu_d$ with the **same** divisor $d$ throughout the table. Record $d$ and the field element $u_\xi=\gamma_\xi^d$ for each occupied label. This description is unique.

To produce the table, obtain the unrestricted local count and the counts with each prescribed label. For the self-comparison of the source block divide the number with identity label by the number with all of $\pi$ equal to the identity. The ratio is $d$, since a homomorphism has uniform nonempty fibers. For each occupied label guess a nonzero $u_\xi$ and verify a positive local count with that label and $(Bz)_3^d=u_\xi$. There is exactly one successful value. All queries to the local calculation are made **inside** the unique transcript for this pair and mode. Thus even a table whose internal counts depend adaptively on earlier counts can be retrieved in one parallel round of total UP queries.

**Multiplication rule.** For two nonempty tables with fiber sizes $d,e$, put $L=\operatorname{lcm}(d,e)$. Over a given product label, collect from each contributing pair of labels the field element
$$
                         u_\xi^{L/d}v_\eta^{L/e}.
$$
Deduplicate these values. If $r$ distinct values occur, the new fiber has size $rL$, and its recorded power is the $r$th power of any one value. Indeed each distinct value denotes one coset of $\mu_L$, and the union is a single subgroup coset because the product of two cosets in the ambient abelian group is a coset. Thus the size is independent of occupied label. Merely taking one contributing pair before deduplication could lose determinants. This argument applies repeatedly and also allows translation by any explicitly known triple.

## 3. Assembling the global count

Ask for the decomposition, the root lists, every block's eligibility in each of the three modes and every same-format pair table and count in each mode, including self and same-side pairs. In every request recompute the decomposition and any needed lists inside the verifier. Reject out-of-range indices and missing eligibility transcripts. The complete query set can be padded in advance to polynomial size. After reading the answers reject the domain if any block lacks an eligible mode. A pair with no common mode is inequivalent by invariance. Every other local comparison is decided by any available common-mode table.

Classify ordinary block types. Unequal multiplicities give count zero. Otherwise fix a type-preserving matching. The ordinary count is the product of the matched comparison counts times the product of the factorials of type multiplicities, since every comparison permutes the primitive blocks. Multiply the matched determinant tables. Translate by the determinants of the changes from ambient source to ordered source block bases and from the matched target bases to ambient target. The latter incorporates the fixed matching permutation. For each repeated type of dimensions $(b_1,b_2,b_3)$ also multiply by the projected subgroup generated by $((-1)^{b_i})_{i=1}^3$. To justify this factor, interchange two equal-type target blocks by a fixed isomorphism and its inverse. The determinant factors of the two maps cancel, leaving only the three block permutation signs. These interchanges generate all permutations of copies modulo blockwise automorphisms, and independent blockwise changes have already been counted. Thus this is exactly the projected global determinant coset.

Every nonempty global determinant coset is a union of $Z$-cosets. Consequently a final table with $t$ occupied labels and fiber size $d$ represents exactly $|Z|td$ attainable triples before projection. Every such triple occurs equally often. To count triples meeting additional equations, for each occupied label impose that label, its recorded power condition in the third coordinate $(Bz)_3^d=u_\xi$ and the extra equations. These are monomial equations in three variables over $C$. Smith reduction on the exponents, with the corresponding row operations on the targets, leaves independent equations $w^h=b$, zero rows and free variables. An equation with $h\ne0$ has $g=\gcd(h,s)$ solutions if $b^{s/g}=1$, and none otherwise. Zero rows require target one and free variables contribute $s$ each. All arithmetic has polynomial bit cost by polynomial-time Smith reduction with multipliers, or by handling three-variable rows successively. Sum over the disjoint labels and multiply by the ordinary count divided by $|Z|td$. This proves Theorem 1, including the case of the three determinant-one equations.


**Removing unused dimensions.** The same conclusions hold for arbitrary nonzero dense tensors if the hypotheses refer to their concise supports. The support in each mode is the span of all contractions in the other two modes. Any comparison maps supports onto supports, and after passage to the supports the tensor is concise. Reject unequal support dimensions with count zero on qualifying pairs, checking the domain on both sides as before. For matching dimensions take deterministic adapted bases. Write $r_i$ for the support dimensions and $m_i$ for the complementary dimensions. In these bases each support map extends in
$$
                      \prod_i q^{r_i m_i}|\mathrm{GL}_{m_i}(k)|
$$
ways by arbitrary shears and complement actions, with $|\mathrm{GL}_0|=1$. For each $m_i>0$ the complement determinant is an independent uniform variable in $C$. For each row of the final table count joint solutions in the support determinant triple and those additional variables by the very same monomial method, multiplying the support determinants in the extra equations by the complement determinants and the known change-of-basis constants. Multiply this joint count by the previous multiplicity per support triple and by the displayed extension factor divided by $s$ for each additional variable. For zero tensors comparison is immediate, using just the ambient determinant variables when both are zero and count zero when only one is zero. The zero support has no blocks.

## 4. Few accepting paths when the local choices are sparse

It is unnecessary to require a common eligible mode even within each format. For each block $i$ let $T_i\subseteq\{1,2,3\}$ denote its actual eligible set. Choose nonempty sets $S_i$ from a fixed polynomial list of candidate arrays. For a candidate require $S_i\subseteq T_i$ by positive eligibility transcripts, and require pairwise intersection of the $S_i$ within each format. All certificates use the same deterministic order of the decomposed blocks across both inputs. Call a pair covered if at least one candidate passes.

**Theorem 2.** For the covered domain, comparison with the stated determinant equations conjoined with coverage, and noncomparison conjoined with coverage, each reduce by polynomial disjunction to a total UP language and belong to FewP. This includes the ordinary and special-linear decisions. All successful array transcripts give the same exact count.

Indeed choose the least common member of the two certified sets in each required local calculation. A fixed candidate now gives one successful transcript precisely on its qualifying domain and computes the true count there. Guess only its index and use that transcript. If the list depends on the uniquely recovered decomposition, pad its length and compute the indexed entry inside the verifier. The polynomial ambiguity bound applies to all inputs, even those with many eligible modes.

Here is a concrete list. Fix $h=O(\log(N+2))$. It covers every pair on which one can choose, for each format, either

* a single common eligible mode for the format, or
* a requirement of at least two eligible modes at every block of this format,

provided that the number of formats having some $T_i\ne\{1,2,3\}$ plus the number of blocks with $|T_i|=2$ in formats using the second option is at most $h$. The locations need not be recognizable. In particular it covers all pairs with $O(\log N)$ blocks missing any mode and pairwise intersecting eligible sets in each format, with a sufficiently large constant in $h$. Indeed if there is a singleton, its member is common, and otherwise every set has size at least two, assuming nonempty sets also for singleton formats. The example of three sets $\{1,2\},\{2,3\},\{1,3\}$ explains the second option.

Use one four-valued symbol per format, indicating either a common mode or the second option. In the second option use a further symbol per block to select one of the three doubletons, repeating a choice at the fourth value. Every two doubletons intersect. Only the indicated at most $h$ symbols need specified values, since fully eligible blocks accept all choices. Other formats accept either option. This also permits arbitrarily many partially eligible blocks in a small number of formats with common modes.

For completeness use the finite-field small-bias construction of [Alon, Goldreich, Håstad and Peralta](https://www.cs.tau.ac.il/~nogaa/PDFS/aghp4.pdf). Encode the symbols as $m$ bits in total. Choose a binary field $F$ with size the least power of two greater than $(m+1)2^{2h}$ and at least two, found by exhaustive irreducible-polynomial selection in polynomial time in $N$. Use the strings
$$
            (\operatorname{Tr}_{F/\mathbb F_2}(u v^i))_{0\le i<m},
                       \qquad u,v\in F .
$$
Every nonempty parity has bias at most $m/|F|$, by conditioning on $v$ and counting the roots of the associated nonzero polynomial. Expanding the indicator of any pattern of $\ell\le 2h$ specified bits as a product of parity indicators gives probability at least $2^{-\ell}-m/|F|>0$. The list has polynomial size. This argument gives a total FewP language on the list-covered domain. The sparsity condition is a sufficient guarantee of coverage, not a condition that the verifier must certify.


## 5. Graphs with many possible markings

The following construction avoids listing all leaves of an individualization tree. The subgroup used for compression can be much smaller than the full group. It need not be invariant under isomorphism.

For every colored graph $X$ take a tree of ordered distinct vertex pins. Require a deterministic polynomial-time stopping rule and child list at any prefix, polynomial depth, and equivariance under isomorphisms. Every unfinished prefix has at least one child. Denote its leaves by $M_X$. Assume the following two partial calculations are unambiguous on all inputs.

1. On $X$, return generators of a subgroup $K_X\le\operatorname{Aut}(X)$. One may always use the identity group. A supplied subgroup can also be used as extra data by checking the generators.
2. On $(X,a)$ for a leaf $a$, recognize a qualification of the marked graph and on success return generators of the **full** group $A_a=\operatorname{Aut}(X,a)$. Require qualification to be invariant under marked isomorphisms.

A concrete choice for the second calculation is to individualize the pins, then run stable color refinement retaining the original colors and naming new cells by sorted refinement data. Require transitivity on unordered pairs of each nonsingleton cell by the group of the marked graph. The theorem of [Color growth](../UnambiguousIsomorphism/ColorGrowth.md) gives exactly this unambiguous calculation, since these extra colors preserve the full marked group. The application uses the group-theoretic inputs of that theorem.

**Theorem 3.** Let $D$ mean that both subgroup calculations succeed, both $|M_X/K_X|$ and $|M_Y/K_Y|$ are at most a fixed polynomial $P(N)$, and some source leaf qualifies. Then
$$
                D\ \wedge\ X\cong Y
$$
reduces by polynomial disjunction to a total UP language and belongs to FewP. In a single parallel round of total UP queries one can recognize $D$ and, on it, return the **entire** comparison coset, including an empty answer, and its exact cardinality. Outside $D$ return a failure flag. In particular any instantiation covering every isomorphic pair gives these decision and coset bounds on unrestricted GI, since a failed domain then implies nonisomorphism.

**Proof.** Compute representatives at each prefix by taking one smallest vertex in each orbit of the prefix stabilizer in $K_X$ on children. Continue with the stabilizer of the new prefix. Induction gives exactly one representative of each leaf orbit. Stop after $P(N)+1$ leaves. Depth-first traversal takes polynomial time even on failure, because every visited prefix has a descendant among the leaves reached up to this stopping point. Point stabilizers, orbits, orders and transporter minimization are standard [polynomial permutation group operations](https://doi.org/10.1109/SFCS.1980.34). Use the same procedure for $Y$.

For one source representative $a$ and one target representative $b$, require both list calculations, verify the source qualification, and guess a comparison $f_b$ sending $a$ to $b$. Require it to be least in $f_b A_a$ by minimizing successive point images through the stabilizer chain. This gives at most one transcript on **all** inputs because the source qualification supplies the full marked group. It uses no target qualification. A successful comparison taking $a$ to any leaf in $K_Y b$ can be adjusted on the left to take $a$ to $b$. Thus there is a successful indexed predicate precisely for the positive language stated, with at most $P(N)^2$ possible indices.

Ask in parallel for the subgroup and leaf lists, all source qualification records and all comparison records by padded indices. The verifier for each record reconstructs its prerequisites internally. Choose any qualifying source representative $a$. The full comparison set and count are
$$
 \bigcup_{b\ \mathrm{successful}} K_Y f_b A_a,
       \qquad |A_a|\sum_{b\ \mathrm{successful}}|K_Y b|.
$$
Indeed the image of $a$ is always a leaf, and each possible image supports exactly $|A_a|$ maps. If nonempty, fix one $f_0$ among the returned maps. Generators of the full source group are obtained by combining $A_a$, $f_0^{-1}K_Y f_0$ and the elements $f_0^{-1} f_b$. All belong to the group, and the union formula proves generation after left translation by $f_0^{-1}$. This finishes the proof.

For example take all ordered tuples of a fixed length bounded by the number of vertices, and trivial $K_X,K_Y$. A single tuple on the source giving the stated cell action now suffices for the positive FewP language. The orbit formulation allows unbounded depth and exponentially many leaves. For a concrete tree take $r$ differently colored pairs of twin vertices, pin one vertex of each pair in color order and use the group of the independent swaps. This part of the tree has $2^r$ leaves but only one representative. Additional choices elsewhere in the graph cost only their further orbit counts.

There is also a closure consequence for disconnected inputs. Require the hypotheses of Theorem 3 on every component as a source, meaning successful subgroup calculation, bounded leaf-orbit number and existence of a qualifying leaf. Run the self and cross queries for all components in the same parallel round, with common outer length bounds. On this domain the exact global comparison coset is obtained by matching component types and using independent internal automorphisms together with swaps of equal types, exactly as in the permutation part of Section 3. The count is the product of the internal counts for one matching times the factorials of the multiplicities. This parallel bound does not multiply the ambiguities from independent choices of qualifying leaves.


## 6. An adaptive reduction for unrestricted graphs

Here the issue is extending a promised **positive** test to a total language. Let $\mathcal A$ be any class of total languages closed under deterministic polynomial-time Turing reductions to a member. Examples are $\mathsf P^{\mathsf{UP}}$ and $\mathsf P^{\mathsf{FewP}}$. A total extension of a promise decision agrees on both promised sides and is arbitrary off promise.

**Theorem 4.** The following are equivalent.

1. $\mathrm{GI}\in\mathcal A$.
2. There is a total extension in $\mathcal A$ of isomorphism given both full automorphism groups by generators, promised **nilpotent**.
3. There is a total extension in $\mathcal A$ of the following single-graph test on the indicated family. Start with two graphs $X,Y$ of equal order $n\ge1$ with full nilpotent groups $A,B$. Add cliques $U,V$ of size $t=\max(n+1,3)$, a matching between them, and all edges from $U$ to $X$ and from $V$ to $Y$. Supply the decomposition, matched endpoints $u,v$, and generators of $H=A\times B\times S_t$, where $S_t$ acts simultaneously along the matching. Ask whether the full graph has an automorphism outside $H$.

In particular a single **total UP** extension in item 2 or 3 suffices for GI and computation of full graph automorphism groups in deterministic polynomial time with adaptive total UP queries. The equivalence for $\mathcal A$ does not assert that such an extension in UP is necessary.

**Proof.** Use the group descent of [Sylow descent](../UnambiguousIsomorphism/SylowDescent.md) and the enlargement argument of [Maximum orbits](../UnambiguousIsomorphism/MaximumOrbits.md). We detail the interaction with totality.

First, 1 implies 2 by forgetting the groups. In item 3 the clique vertices are distinguished by degree $t+n>t+n-1$, the bound for all other vertices. The induced graph on the cliques has precisely two cliques of size $t$, since the cross edges are a matching and $t\ge3$. Consequently the subgroup preserving the sides is exactly $H$, of index at most two, and an interchange exists exactly when $X\cong Y$. Such an interchange can be chosen involutory, swapping $u,v$. Hence 2 and 3 are interreducible on the promises. In particular $H_u=H_v$ equals the full point stabilizer at either endpoint. The nilpotence promise concerns $A,B$, not the extra symmetric factor.

Now suppose item 2 holds. A comparison with **arbitrary** full groups given reduces to the nilpotent version while preserving both answers. For each current full group $L$ choose the least prime with a nonnormal Sylow subgroup $P$ and adjoin a named relation of arity four expressing equality of $P$-orbits on ordered pairs. Its stabilizer inside $L$ is $N_L(P)$. Indeed the group preserving the individual pair orbits is the $2$-closure of $P$, a $p$-group by [Sylow descent, Section 1](../UnambiguousIsomorphism/SylowDescent.md), so its intersection with $L$ is precisely $P$. A permutation preserving the relation normalizes this closure. Conversely normalizing $P$ suffices. Sylow conjugacy lets a comparison be adjusted by a target automorphism to respect the new relation. Different selected primes or stopping times imply nonisomorphism. Normalizers and Sylow subgroups here are computable by the permutation group algorithms cited in that result. Each step at least halves the order until all Sylow subgroups are normal, giving nilpotence within $\log_2(n!)$ steps. Encode all named relations by colored incidence graphs using a tuple vertex and separate coordinate vertices for each tuple, with distinct colors by relation and coordinate, then encode colors by three pendant paths of distinct lengths $1,2,3+i$ for color $i\ge0$. This preserves comparisons and full groups by unique extension. Repeated coordinates are allowed. All reductions can be made total with syntactic checks and polynomial cutoffs.

To obtain an actual comparison on an isomorphic pair with full groups supplied, successively pin the image of the next vertex, asking the reduced decision question for each candidate. The supplied full groups for the next call are the corresponding point stabilizers. Every call in this search is promised when the initial full groups are correct. For arbitrary starting subgroups the procedure is bounded, and only an independently checked map will be used.

For a single graph with $G=\operatorname{Aut}(X)$ grow $H\le G$ starting at the identity. Freeze the current $H$ for a pass. Pin successively a vertex $x$ in a largest remaining orbit of the current pointwise stabilizer $H_i$, writing $G_i$ for the corresponding unknown full stabilizer. At each step attempt the rooted comparisons with $x$ sent to $y$ in each other remaining $H_i$-orbit of the same size, using the two supplied stabilizers in $H_i$. All choices of $y$ may be tried. When a genuine comparison is recovered, check it preserves every old pin and sends $x$ to the requested $y$. It then lies outside $H$ and enlarges it.

If $H<G$, consider the last stage with $H_i<G_i$ in the pin sequence of the frozen pass. Then $(H_i)_x=(G_i)_x$, so $H_i x$ is properly contained in $G_i x$. For $y$ in the difference,
$$
             |(H_i)_y|\le |(G_i)_y|=|(G_i)_x|=|(H_i)_x|.
$$
Maximality of the $H_i$-orbit of $x$ forces equality. Thus both supplied rooted groups are full and the comparison exists. Its search succeeds irrespective of answers at other stages. Each enlargement at least doubles $|H|$, so polynomially many passes recover $G$. A final pass without enlargement certifies completion for the deterministic algorithm with that oracle. Apply the same computation to the two-clique construction without supplied groups and inspect whether the distinguished endpoints share an orbit. This gives GI and completes the proof.

Under the full-group promise alone, positive comparisons already have a unique least transporter modulo the supplied group. With an incomplete group there may be many least representatives of distinct cosets. Theorem 4 uses total extensions and has adaptive calls. It gives no unrestricted FewP or parallel total UP placement from the promise verifier alone.
