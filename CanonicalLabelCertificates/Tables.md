# Tensor comparison over large fields by transport of strings

We allow arbitrarily many simultaneous choices of field isomorphisms, even when the scalar groups have exponentially many elements. The key is to compare two strings modulo a subgroup of coordinatewise multipliers. For small primes we turn each successive comparison into an ordinary string problem for an extension by an elementary abelian group. For the other primes we use projections built by averaging over orbits of **pairs** of positions.

## 1. Results

Use concise dense trilinear forms over an explicit common finite field $k=\mathbb F_q$, with slot labels fixed and total input length $N$. A comparison satisfies $T'(f_1x,f_2y,f_3z)=T(x,y,z)$. Prescribe any subset of the three determinants, with nonzero values. Assume the three pair adjoint algebras are semisimple. A factor $M_a(E)$ is colored by the pair, $a$ and $[E:k]$. In each slot the two incident algebras act as a bimodule. A nonzero part for factors $M_a(E),M_b(F)$ and a field factor $L$ of $E\otimes_k F$ has the form of $ab$ natural coordinate positions with multiplicity space $L^m$. Section 3 gives details.

**Theorem 1.** The exact number of comparisons has a polynomial-time computation with a unique verified transcript under either of the following sets of bounds. In particular both ordinary and special-linear isomorphism on these families belong to promise $\mathrm{UP}\cap\mathrm{coUP}$.

1. The number of factors of each color and the sizes $|L|^m$ for parts of multiplicity $m>1$ are bounded by a fixed constant.
2. Those two bounds can both be $d\ge5$ with $\log d=O(\sqrt{\log(2+N)})$ if every prime divisor of every center degree is at most $d$. This assertion uses the recent string transporter bound specified below.

In both cases the field size and the matrix dimensions $a,b$ are unrestricted. In case 1 there is no condition on the degrees or their prime divisors. In particular when $m=1$ everywhere, case 1 needs just the bound on the color multiplicities in addition to semisimplicity and conciseness. The proof works with finer intrinsic factor colors whenever they are computable with unique transcripts and preserved by all comparisons.

For a weakening of the smoothness assumption in case 2, see [Large primes in center degrees](Rotations.md). The field-size difference from [Incidence, Section 5](../TensorWitnessOrbits/Incidence.md) is that here we never list the vectors of a multiplicity-one module. The difference from the fixed-record method of [Dimension](../TensorAmbiguityAndWidths/Dimension.md) is that we count many records together. Section 5 also gives a verifier for unrestricted factor color multiplicities, with an ambiguity bound that charges only selected permutations.

### Which string result is used

String transport asks for all $g\in H$ carrying one given coloring to another, represented by a witness and generators of the full source stabilizer, or an empty answer. The action and a faithful permutation representation of $H$ are explicit. We use left actions. Carry the faithful domain along as a separate constant-colored set when needed.

* In case 1, all **nonabelian** composition factors of $H$ have bounded order. The polynomial bound is classical. See [Luks, Isomorphism of graphs of bounded valence can be tested in polynomial time](https://doi.org/10.1016/0022-0000(82)90009-5) and [Luks and Miyazaki, Polynomial-time normalizers](https://dmtcs.episciences.org/articles/531) on set stabilizers in this class. For example, to obtain binary transport, stabilize the union of the first subset on one copy and the second on another under $H\wr S_2$. Test for a copy swap and read the map on the first copy. The copy-preserving subgroup projects onto the source stabilizer. Process successive color indicators retaining the full coset.
* In case 2 use $\widehat\Gamma_d$, where **every** composition factor embeds in $S_d$, including cyclic factors. Use [Xuda Ye, Chapter 2, proposition on intersection and transport](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf), also in [the accompanying group notes](https://github.com/xuda-ye-math/Graph-Canonical-Labeling/blob/14907b41b3dc860e0d51fdd0e9238afb298f6362/Pseudo-Proofs/2_groups/2_quotients.md). This invokes [Ye, Chu and Lin, Corollary 24.12](https://xuda-ye-math.github.io/Graph-Isomorphism/Paper/main.pdf). We rely on that manuscript result with bit cost $(2^{\lceil\log_2(d+2)\rceil^2} n)^{O(1)}$ for explicit input size $n$. Only prescribed-target transport is required. We do not need canonical labeling or an affine action algorithm with the field characteristic charged at value.

The two group classes are closed under subgroups, quotients and extensions, using the closure lemma of Ye's Chapter 2 for $\widehat\Gamma_d$. For the bounded nonabelian version, intersect a composition series with a subgroup and refine the resulting factors. Sections of bounded factors stay bounded and sections of cyclic factors are abelian. We use standard polynomial permutation group operations, including generator compression after every call, order and stabilizers, as in [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). No enumeration of $H$ is used.

## 2. Transport modulo a subgroup of multipliers

Let $\ell$ be a prime, $a\ge1$, $R=\mathbb Z/\ell^a\mathbb Z$, and $C$ a cyclic group of order $\ell^a$ written additively. In the application $C$ is given by roots of unity, so addition is multiplication and applying a ring coefficient means powering. Put $A=C^I$ for a finite row set $I$. Let $H$ be a permutation group acting on the rows, possibly with a kernel, and let $B\le A$ be invariant under $H$. Specify $B$ by a matrix over $R$ applied to unrestricted copies of $C$. Thus a column specifies a whole cyclic family, without specifying any generator of $C$.

**Lemma 2.** For $c,c'\in A$ we can compute the full coset
$$
                      \{h\in H:h c-c'\in B\}
$$
using polynomial work and ordinary string transport in the same group class as in Section 1. Size includes the faithful permutation domain, the matrices, $|I|$ and $\log |C|$. Assume efficient group arithmetic and equality. When $\ell$ divides $|H|$ we also use a specified nonidentity element of $C[\ell]$.

**Proof.** Set $A_j=B+\ell^j A$ for $0\le j\le a$. Start with every element, then impose successively $h c-c'\in A_{j+1}$. If the current answer is $gK$, pull the target back to $y=g^{-1}c'$. Thus $y-c\in A_j$ and $K$ fixes $c$ modulo $A_j$. A successful refinement has form $g t K'$ with $K'\le K$ the full source stabilizer for the next condition.

The layer $A_j/A_{j+1}$ is a quotient of a permutation module. Identify $A/\ell A$ with $C[\ell]^I$ by multiplication by $\ell^{a-1}$. Sending $x\bmod\ell A$ to $\ell^j x\bmod A_{j+1}$ is equivariant and onto the layer. Write $D_j$ for its kernel, represented by a subspace of $\mathbb F_\ell^I$ in any common order-$\ell$ coordinate. This subspace does not depend on the choice of generator.

To compute the kernel and representatives, diagonalize the matrix defining $B$ by invertible row and column operations over $R$. A minimum-valuation nonzero entry divides the active rectangle, so after normalizing its unit one can clear its row and column and continue. Write $U$ for the row transformation and $\ell^{b_i}C$ for the resulting coordinate subgroups, with $b_i=a$ for missing pivots. Then $D_j$ in transformed coordinates is spanned by the axes with $b_i\le j$. For $z\in A_j$, retain components of $U z$ with $b_i>j$, multiply them by $\ell^{a-j-1}$ and set the others to zero. Apply $U^{-1}$ to obtain $w(z)\in C[\ell]^I$. Its class modulo $D_j$ represents $z$ in the layer. Indeed the retained inputs are divisible by $\ell^j$, and the discarded coordinates already belong to $U B$. The operation needs no roots of the input entries.

### Primes dividing the current group order

Suppose $\ell\mid |K|$. It is at most the faithful permutation degree, and in case 2 it is also at most $d$. Identify $C[\ell]$ with $\mathbb F_\ell$ using the list of multiples of the specified element. On generators $h$ of $K$, set $v_h=w(hc-c)$. Modulo $D_j$ these values obey
$$
                         v_{h t}=v_h+h v_t .
$$
Form the group on $I\times\mathbb F_\ell$ and the faithful domain generated by $(v_h,h)$ and by translations from a basis of $D_j$. The action on row points is
$$
                  (i,u)\longmapsto (h i,u+v_h(h i)).
$$
Projection onto $K$ is onto. Its kernel is exactly $D_j$, since every word over $h$ gives the prescribed cocycle value modulo $D_j$ and all the kernel translations are included. This elementary abelian extension belongs to the required class, including the cyclic-factor restriction in case 2.

Transport the zero section to the graph of $w(y-c)$. Above $h$ the translation vectors range over exactly $v_h+D_j$, so success means $hc-y\in A_{j+1}$. Projecting the answer gives a witness and the full stabilizer for this refinement. The next step uses the projected subgroup on the original faithful domain.

### Primes coprime to the current group order

Suppose $\ell\nmid |K|$. Form the mean $m=|K|^{-1}\sum_{h\in K}h c$ in $A$ using the modular inverse in $R$. On each row orbit it is just the orbit mean. It is fixed by $K$ and $m-c\in A_j$. Both $c-m$ and $y-m$ therefore belong to $A_j$.

Choose a linear projection $P$ on $\mathbb F_\ell^I$ with kernel $D_j$ and inducing the identity modulo $D_j$. Form
$$
                 P_* = |K|^{-1}\sum_{h\in K} h P h^{-1}.
$$
Each entry is the mean over an orbit on $I^2$. This matrix commutes with $K$, kills $D_j$ and still induces the identity on the quotient. Hence $z\mapsto P_* w(z)$ is an equivariant injection of the layer into $C[\ell]^I$, with matrix operations interpreted by powers. In particular, the choice of a representative $w$ need not respect $K$. Transport the coloring $P_* w(c-m)$ to $P_* w(y-m)$ under $K$. This is exactly the requested refinement. Equality of row colors suffices even when $\ell$ is enormous.

There are $a$ refinements. The new permutation domains have polynomial size, and after each call projecting and compressing the generating set prevents growth of the next input. This proves the lemma. $\square$

## 3. The permutations supplied by a tensor

Here are the normalization and arithmetic details used in Theorem 1. For an oriented pair $i\to j$ in the triangle take the adjoint algebra
$$
 A_{ij}=\{(u,v)\in\operatorname{End}_k(V_i)\times\operatorname{End}_k(V_j)^{\rm op}
          \mid T(\ldots,u x_i,\ldots,x_j,\ldots)
             =T(\ldots,x_i,\ldots,v x_j,\ldots)\}.
$$
By conciseness both projections are faithful. Adjacent actions commute on their common slot, since either can be moved to its other slot in the form identity. A unit gives a stabilizer acting by $u$ at $i$ and $v^{-1}$ at $j$. Let $P$ be the external product of the three unit groups and $P_c$ the product of their centers.

For semisimple algebras the simple factors are full matrix algebras over finite fields. On each slot decompose the module for the two adjacent algebras by the simple factors of $M_a(E)\otimes_k M_b(F)^{\rm op}$. These are $M_{ab}(L)$ with $L$ as above. Fix matrix units and matching natural-coordinate orders. Any comparison induces algebra isomorphisms and therefore matches factors with field isomorphisms. By precomposing with a member of $P$ one can arrange that each algebra map applies the field isomorphism entrywise. Indeed after removing that map an automorphism fixing the center is inner, as one sees by constructing a basis for the images of the matrix units from a vector in the first diagonal image. The three adjustments respect one another by commutation. These **normalized** comparisons use a repeated semilinear map on $L^m$ at all $ab$ positions of a part, since commuting with the matrix units forces this form. The maps of $L$ are fixed by those on the centers because the images of $E,F$ generate $L$.

We use the finite-field and matrix coordinates of [Dimension, Section 5](../TensorAmbiguityAndWidths/Dimension.md). In particular all required decompositions have deterministic rules given unique sorted factorizations. Complete polynomial factorizations are verified by multiplication and the Frobenius irreducibility test. Factorizations of positive integers of polynomial bit length are checked by multiplication and deterministic primality testing. We use these unique certificates on both positive and negative branches.

### Compatible field coordinates

Use a common model $K_e$ for each degree $e$ occurring among the center fields, part fields and composita of at most three part fields, and include all divisors of these degrees. There are polynomially many models of polynomial degree. A compositum is obtained as a simple factor of a tensor product, and subfields by Frobenius fixed spaces. All models are over $k$. Isomorphisms or embeddings between two fields of compatible degrees can be listed by taking field factors of their tensor product and identifying the smaller image inside the larger one. This lists all embeddings by the product decomposition of a finite separable scalar extension.

For clarity, choose compatible inclusions $K_e\hookrightarrow K_f$ for $e\mid f$. In increasing order of $f$, embed its proper divisor models into it one by one, checking agreement on their common subfields. Such choices extend. In an algebraic closure, any coherent diagram on earlier degrees can be embedded compatibly by the same increasing-degree construction. Indeed, on the divisors of the next degree, relative to any provisional identification of that field, specified embeddings differ by Frobenius exponents agreeing modulo the pairwise gcds. The generalized Chinese remainder theorem supplies one exponent. Equivalently, to add the next proper divisor inside $K_f$, synchronize its embeddings on the intersections already prescribed by the previous divisors. All tests use polynomial lists and we take the first successful choice. This gives the effect of common algebraic closure coordinates without constructing a field of the total lcm degree.

### The initial permutation group

For each factor with degree $e$ include the $e$ embeddings of its center in $K_e$ as labeled points with a cyclic successor given by $q$-power Frobenius. Matching centers amounts precisely to matching cycles of the same color with shifts. The initial group is a product of wreath products of cyclic rotations by permutations of equal-color factors. It satisfies the bounds in Section 1, including the smoothness requirement in case 2. To compare two input domains first match the equal-color cycles arbitrarily if their counts agree. Throughout, a fixed identification transports the target back, and each successful comparison replaces the current group by a subgroup and updates the identification by its representative.

At a slot an ordered pair of embeddings of the incident centers determines an embedding of one part field $L$. In fact it determines the map from $E\otimes_k F$ into $K_{\operatorname{lcm}([E:k],[F:k])}$. Its kernel selects the factor and the induced embedding specifies the point over that factor. Color all such pairs by $m$, using zero for absence. Transport this string under the initial group. The resulting coset matches exactly the parts, including all twists, since a part is one simultaneous Frobenius orbit of the pairs.

For $m>1$, append the vector sets $L^m$ of the corresponding parts. Lift each remaining generator by the entrywise induced field maps from one part to the next, and include independent $\mathrm{GL}_m(L)$ on these vector sets. Do likewise for the current cross-input representative. This is the full group and coset of choices on these parts. The kernel embeds in a product of symmetric groups on the small vector sets, so the class bound still holds. Matrices generating these linear groups may be taken from elementary additions, coordinate swaps and nonzero single-coordinate scalings. All vector lists are of polynomial size. For $m=1$ use just the embeddings of $L$ furnished by the ordered pairs, with all scalars set to one for now. These rules lift permutations to actual linear maps, compatibly with composition.

### The entries to compare

On a multiplicity-one part extend scalars and take the geometric basis in which $L\otimes_k K_{[L:k]}$ is one copy of $K_{[L:k]}$ for each embedding, using the primitive coordinate idempotents. Repeat this basis at every natural position. Frobenius sends a basis point to the successor point. Normalized maps with scalar one send each such point to the corresponding point, since the embedding is transported by precomposition with the inverse field isomorphism. On a higher multiplicity part keep the actual listed vectors at each natural position. These two kinds of test vectors span over a common algebraic closure.

For each triple of test points, one per slot, use a single row containing the array of form values over **all** natural positions in the three parts. Compute it over the compositum of the at most three fields in the geometric basis choices. With the compatible models the group permutes rows with no operation on their entries. Colors consist of the zero marker for a zero array and otherwise the array divided by its first nonzero entry, with the field degree and shape retained. Transport these strings. On each remaining nonzero row $r$ let $c_r,c'_r$ denote the actual first entries in the respective arrays. Thus the only information yet to match is multiplicative. Empty cosets at any stage give count zero.

## 4. The scalar equations and the count

First partition the surviving coset by the determinants of the linear maps just constructed, with all multiplicity-one scalars set to one. The determinants of the self-maps give a homomorphism, and a fixed cross-input representative supplies the shift. If there is a part of multiplicity greater than one, $q$ is polynomial, so the image has at most $(q-1)^3$ elements. Otherwise the self-maps are permutation matrices over the geometric bases, and their determinant triples have at most eight values. Find representatives and kernel generators by orbit traversal and Schreier generators in this small image. Prescribed determinants are used only for the final comparisons, so no normalized map is prematurely rejected.

In one such coset let $f_0$ be its representative and let $H$ be the remaining self-group on the **target** side. Transport the source array entries by $f_0$ and reuse $c$ for that tuple. A candidate has underlying action $h f_0$ with $h\in H$. Apply unknown multiplicity-one scalars on the target side. At the geometric points $i$ these are variables $s_i$ satisfying
$$
                       s_{\mathrm{Frob}(i)}=s_i^q .
$$
One orbit of length $e$ gives precisely one scalar of $K_e^\times$. In each nonzero row $r$ the requirement is
$$
                  (h c)_r / c'_r = \prod_{i\ \mathrm{in}\ r} s_i ,
$$
where the product includes only the geometric points from multiplicity-one parts. This suffices for the full form identity by the spanning property and the normalized colors.

Finally postcompose by a target pair-unit tuple. For each matrix factor $v$ let $z_v\in E_v^\times$ denote the determinant of that unit **over its center**. Include one row fixed by $H$ for each prescribed slot $j$, with equation
$$
 \frac{\text{prescribed determinant at }j}{\det(f_{0,j})}
    =
 \prod_{i\ \mathrm{at}\ j}s_i^{a_i b_i}
 \prod_{v\ \mathrm{incident\ at}\ j}
        N_{E_v/k}(z_v)^{\epsilon_{v,j} n_{v,j}} .
$$
Here $a_i b_i$ counts natural positions, $n_{v,j}$ counts copies of the natural $E_v$-module for the single factor on that slot, and $\epsilon_{v,j}$ is positive one at the outgoing and negative one at the incoming end. These exponents follow by restriction of scalars, with the inverse action at the incoming end. In particular $n_{v,j}$ equals the $k$-dimension of the corresponding central summand divided by $[E_v:k]a_v$. One can use geometric points for $z_v$ too, with the same successor relations as for $s_i$, realizing the norm as a product. The determinant rows are included by putting the given ratios into $c$ and ones into $c'$ there.

The right sides define a homomorphism $\partial$ from the product of all scalar and determinant parameter groups to the product of row groups. Its image is $H$-invariant. Indeed $H$ permutes geometric points respecting successors and the row incidences, and the determinant products are preserved. Small vector choices simply permute rows with the same transported scalar dependence.

### Primary subgroups

Factor the orders of the occurring multiplicative groups using the unique certificates of Section 3. Extract primary components by powering with the Chinese remainder idempotents. For each prime $\ell$ use the largest primary order $\ell^a$ attained, say in $K_f^\times$. A primary subgroup in $K_e^\times$ lies in the subfield of degree $\gcd(e,f)$ because its order divides
$$
                 \gcd(q^e-1,q^f-1)=q^{\gcd(e,f)}-1.
$$
By the compatible inclusions, identify it with the same subgroup of $C=K_f^\times[\ell^a]$. This applies to every variable and entry. An order-$\ell$ element for Lemma 2, when needed, is obtained by the first nonidentity root in the sorted factorization of $X^\ell-1$ over $K_f$, of polynomial degree in that case.

In the additive convention of Lemma 2 use one unrestricted $C$-variable for each orbit of length $e$ of scalar or determinant points. Multiply by $\ell^a/m_e$, where $m_e$ is the $\ell$-part of $q^e-1$, and use successive powers of $q$ as coefficients for the successive points of the orbit. This parametrizes the actual primary choices with constant fiber $\ell^a/m_e$ per orbit. The exponents on the right sides now give the matrix of Lemma 2. Its image $B$ is exactly the primary image of $\partial$, embedded in $C^I$. Its size is $\prod_i\ell^{a-b_i}$ by the diagonalization in that lemma. Thus the kernel size on **actual** variables is $\prod_{\rm orbits}m_e/|B|$.

Apply Lemma 2 to impose this prime's equations and retain all matches. Before the next prime move the source by the current witness and retain the target stabilizer, obtained by conjugation from the source stabilizer. Images for every subsequent prime are invariant under that subgroup. Sylow decomposition of the abelian parameter groups makes these conditions independent for each fixed permutation. Thus, at the end, the order of the surviving subgroup, or zero for an empty answer, gives the number $M$ of successful underlying permutations. Every one has exactly $|\ker\partial|$ parameter choices, given by the product of the primary kernel sizes.

### Undoing normalization

For this coset count
$$
                  M\,|\ker\partial|\,
                   \prod_v \frac{|\mathrm{GL}_{a_v}(E_v)|}{|E_v|-1}.
$$
The product replaces each prescribed unit determinant by its equally many matrix lifts. Sum over the determinant cosets and divide the total by $|P_c|=\prod_v (|E_v|-1)$. Indeed each normalized comparison has a unique underlying permutation and tuple of multiplicity-one scalars. All choices on higher multiplicities are already recorded on the vector sets. For a given actual comparison the unit tuples undoing the required inner automorphisms are a coset of $P_c$ in the external product. Each fixes a unique normalized comparison by cancellation, including when the external product acts with a kernel. This proves the claimed division. A single coset's contribution need not be integral after that division.

All dimensions, field degrees used in any one operation, bit lengths of group orders and row counts are polynomially bounded. The algorithms and their iteration counts are polynomial under the bounds of Section 1. Taking fixed orderings, canonical encodings and fixed padding for every auxiliary factor list gives exactly one verified computation, including when the answer is zero. Testing positivity or zero proves the two decision inclusions. $\square$

## 5. Few witnesses after forgetting all field isomorphisms

Retain either set of bounds from Theorem 1 **except** the bound on the number of factors of a color. Let $\Lambda$ consist of the factors in classes exceeding that bound. For prescribed determinants let $G_0$ be the source stabilizer with determinant one in the prescribed slots. Write $J$ for its permutation image on $\Lambda$, forgetting all field isomorphisms.

**Theorem 3.** There is a polynomial-time verifier with zero accepting words for nonisomorphic pairs under the constraints and exactly $|J|$ accepting words on positive pairs. One can further replace $|J|$ by the order of its terminal induced group obtained by repeatedly merging points linked by transpositions, as in [Permutations, Section 2](../TensorWitnessOrbits/Permutations.md). Polynomial terminal order suffices for promise FewP.

**Proof.** Guess only the bijection on $\Lambda$. Match the corresponding cycles allowing all shifts but no further permutations of these factors. The initial group of Section 3 satisfies the same composition-factor bounds as before. Theorem 1's proof counts precisely the comparisons inducing this bijection, since pair units never change a factor permutation. Thus each feasible bijection has one verified positive computation. These bijections are a torsor for $J$, by comparing two actual solutions with the same determinant constraints.

For the refinement, membership tests in $J$ have unique computations for both answers by the same count on the source against itself. Join two points when their transposition lies in $J$. Each connected component supports its full symmetric group, by conjugating edge transpositions along paths. Therefore the kernel of the component action is exactly the product of these symmetric groups. Membership in the induced group is tested by lifting a proposed permutation by the ordered bijections of children within corresponding components, rejecting unequal sizes. All lifts differ by the kernel. Repeat until no edge remains. Each membership test calls just one test at the preceding level, and each nonterminal step strictly reduces the number of points. Lift the edge generators at each level by the same procedure. Together they generate the kernel of the terminal action by successive cancellation. Require that the guessed bijection be lexicographically least in its right coset by this kernel. This is a polynomial permutation-group operation by successively minimizing the next image and passing to its stabilizer. Exactly one word per terminal permutation survives. $\square$

In particular arbitrarily large cyclic rotation groups can be retained in the fixed-bound version, even on the factors in $\Lambda$. The remaining ambiguity is determined by permutations of factors alone. Neither theorem assumes a bound on the number of comparisons.


## 6. Removing the color-class bound by local propagation

A vertex here is a rational matrix factor, with its color from Section 1. Link two vertices when they occur together in a nonzero slot part.

**Theorem 4.** Retain either regime of Theorem 1 with the bound on the number of factors of each color deleted. Fix a constant $t$. Starting at a tuple of at most $t$ factors, suppose the following process on the source eventually marks all factors. At each round, for every marked vertex and every color, inspect the unmarked neighbors of that color. Mark the whole list if its length is at most $d$, where $d$ is constant in case 1. Take all these steps simultaneously. Then the exact-count and decision conclusions of Theorem 1 hold.

In particular it suffices to have a connected graph with at most $d$ neighbors of each color at any vertex. Total valence, color multiplicities and the number of vertices may all grow without bound. More generally one can use lists defined by any fixed family of isomorphism-invariant relations of bounded arity computable with unique transcripts. A list is indexed by the relation, a tuple of already marked arguments, and the color of the final unmarked argument. Empty tuples of marked arguments are allowed in this version.

**Proof.** Find a successful starting tuple by enumerating the polynomially many possibilities, fixing the first successful choice. Enumerate its possible images on the target. These cases partition actual comparisons. For each image tuple construct a coset of factor bijections that contains all those induced by comparisons with the specified images, and whose subgroup is in the required class. The construction extends the flag argument of [Ye, Chapter 3](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf).

Initially the marked tuples prescribe the entire marked bijection. Reject inconsistent repetitions or colors. At every step maintain a coset on the marked domains. Refine it by transporting the string of current list lengths, indexed by all tuples of the required arities with the relation and color tags fixed. A genuine correspondence always survives. The new coset matches list lengths, so it identifies the lists selected for enlargement by the threshold rule.

Make a temporary point for each occurrence in each selected list. Number the points within each list in any order. Lift the current representative and generators by preserving local numbers in corresponding lists, and adjoin independent symmetric groups on the points within each list. The enlarged subgroup is an extension by a product of symmetric groups on at most $d$ letters. Transport the binary string on pairs of temporary points recording whether their underlying new vertices are equal. This retains precisely the lifts consistent across all occurrences. They descend to a coset of bijections of the enlarged marked sets by projecting the representative and generators. Every genuine correspondence extends over every occurrence and survives the projection.

Each round uses polynomial domains and the groups stay in the required class by closure under extensions and sections. If growth stops before covering both domains reject that case. A surviving coset on all rational factors preserves colors and contains every relevant comparison. Lift it by the independent cyclic shifts of the embedding cycles and apply Sections 3 and 4. Extra factor bijections in the coset cannot cause overcounting since the equations test the complete tensor. Add the counts over the different image tuples. $\square$

**Coset version.** More generally Sections 3 and 4 count exactly the comparisons whose rational factor map belongs to any supplied coset of color-preserving bijections with subgroup in the indicated class, retaining the other hypotheses of Theorem 1. Use its representative and generators in place of arbitrary within-color permutations. One may also begin directly on the geometric center labels with any supplied coset respecting the colors and successor maps, provided its subgroup is in the class. In this latter formulation do not adjoin independent shifts. No extra prime-divisor assumption on the center degrees is then needed. The unit correction is unchanged since inner automorphisms fix the centers pointwise.

**Rooted refinement version.** An alternative sufficient condition in case 2 is a successful rooted color-refinement threshold at most $d$ on the **whole** colored rational factor graph. Mark one root, refine by neighbor counts to stability, split all classes of size at most the threshold into singletons simultaneously, and repeat the refinement and splitting until stationary. Success means discreteness. Find a successful root and threshold by polynomial trials. Compare with every possible target root at this same threshold, dropping unsuccessful targets. As in [Ye, Chapter 24, proposition on rooted histories](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf), use the rooted canonical copy and full rooted isomorphism coset. This application additionally relies on that chapter's algorithm for the refinement histories. Its group bound follows because a count refinement restricts the preceding history group, each split extends by symmetric groups on at most $d$ letters, and the final adjacency test takes a subgroup. The proof on the whole graph uses no connectivity condition once the chosen rooted threshold succeeds. Use the coset version and sum over target roots. A separate successful root in every component would leave permutations of components unaccounted for, so this argument is specifically for a single successful rooted history on all factors.

