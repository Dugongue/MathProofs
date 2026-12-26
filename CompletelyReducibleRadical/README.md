# Canonical group tables with a completely reducible abelian radical

Let $G$ be a group of order $n$ given by its multiplication table. Put $V=\operatorname{Rad}(G)$, the largest solvable normal subgroup. Suppose

- $V$ is abelian and each of its primary components $V_p$ is elementary abelian,
- $Q=G/V$ is a direct product of nonabelian finite simple groups,
- each $V_p$ is completely reducible as an $\mathbb F_p Q$-module under conjugation.

**Theorem 1.** There is a deterministic algorithm polynomial in $n$ producing a canonical group table, a witnessing isomorphism to it and generators of the full automorphism group. The hypotheses can also be tested in polynomial time. The radical may be noncentral, the extension need not split and the number of repeated quotient factors and all module multiplicities are unrestricted. The characteristic of a module may divide the order of the acting quotient.

The central case is closely related to [Grochow and Qiao, Algorithms for Group Isomorphism via Group Extensions and Cohomology](https://doi.org/10.1137/15M1009767) and [Parallel Algorithms for Group Isomorphism via Code Equivalence](https://drops.dagstuhl.de/storage/00lipics/lipics-vol370-swat2026/html/LIPIcs.SWAT.2026.30/LIPIcs.SWAT.2026.30.html). We use the coordinate-basis approach to code equivalence of [Babai, Codenotti, Grochow and Qiao, Code Equivalence and Group Isomorphism](https://doi.org/10.1137/1.9781611973082.107). The main additional issue here is to synchronize this code with all the noncentral coefficient modules and their extension classes under the **same** permutation of the simple factors.

The proof reduces the noncentral part to labels on small ordered supports. Across the whole instance the cost of ordering all supports is polynomial, even when none of their sizes is bounded in advance. We use graph canonization only on graphs with a number of vertices polynomial in $\log n$.

## 1. Initial reductions

Compute $V$ by testing solvability of the normal closure of each element using the derived series. This works since products of solvable normal subgroups are solvable. Test the stated additive conditions by group operations. To check the quotient, take the inclusion-minimal nontrivial normal closures of individual elements of $Q$. Check that they are nonabelian simple and generate the whole quotient, allowing the empty list for $Q=1$. Indeed in a product of nonabelian simple groups the minimal normal subgroups are the coordinate factors, by commuting a normal subgroup with a coordinate on which its projection is nontrivial. Conversely distinct minimal normal subgroups commute, and for the listed centerless simples this gives a direct product. Write
$$
 Q=\prod_{i\in I} T_i .
$$
Any quotient isomorphism permutes the factors with individual isomorphisms.

Use the two-generation theorem for finite nonabelian simple groups, for instance the stronger theorem of [Kantor, Lubotzky and Shalev](https://www.sciencedirect.com/science/article/pii/S002186931100545X). Try all ordered generating pairs of each $T_i$, ordering elements by first words in a fixed breadth-first traversal. The least table gives a canonical model. All identifications with that model are obtained by pairs since images of a generating pair determine a homomorphism. Mark one such identification on each factor, trying all possibilities. The total number of choices is at most
$$
 \prod_i|T_i|^2=|Q|^2 .
$$
Comparisons of marked data are now only permutations of equal model factors with identity coordinate changes in those models. No numbering of the factors has been chosen.

For each $p$ use cyclic additive coordinates for $V_p$ and the module action by conjugation. All group algebras and modules in the proof have dimensions polynomial in $n$. We use the polynomial radical and matrix-factor construction of [filtered arrows over residue fields, Lemma 2](../FilteredArrowSpecies/README.md), over $\mathbb F_p$ with $p\le n$. Complete reducibility holds precisely when the group algebra radical kills the module. The primitive central idempotents in its semisimple quotient give the canonical isotypic parts
$$
 V_p=V_{p,0}\oplus \bigoplus_{\lambda} V_{p,\lambda}.
$$
Here $V_{p,0}$ is the trivial part, and $\lambda$ runs over the occurring nontrivial simple types. Each isotypic part is the sum of all copies of its simple type. Identifying bases inside it is unnecessary. A module isomorphism respecting a quotient movement transports these parts to the corresponding parts.

A group extension with this abelian kernel is described by the action on $V$ and a normalized cocycle obtained from a section. Its multiplication is
$$
 (v,x)(w,y)=(v+xw+c(x,y),xy).
$$
A comparison inducing $\sigma$ on $Q$ and a compatible additive isomorphism $\beta$ on $V$ exists precisely when $\beta c(x,y)-c'(\sigma x,\sigma y)$ equals $b(x)+(\sigma x)b(y)-b(xy)$ for some $b$. This follows by testing $(v,x)\mapsto(\beta v+b(x),\sigma x)$ in the multiplication formula. The test and witness are linear equations once the inducing maps are known.

Projection to the isotypic parts splits both the cocycle equations and all comparison equations. Equivalently, quotient $G$ by all but one summand of $V$ at a time and take the fiber product over $Q$. This returns $G$ by the intersection of the kernels and the order. Thus these parts can be considered separately provided their quotient movements agree.

## 2. Nontrivial simple types have small support

Let $W$ be one nontrivial isotypic summand and let $S$ be its simple type over $\mathbb F_p$. Write $J\subseteq I$ for the factors acting nontrivially on $W$, the **support** of $W$. Put $L=\prod_{i\in J}T_i$, $K=\prod_{i\notin J}T_i$.

**Lemma 2.** The following hold.

1. If $h=|J|$ then $\dim_{\mathbb F_p} S\ge2^h$.
2. The extension by $W$ is the direct product over the quotient coordinates of its restriction to $L$ and a copy of $K$. In particular its class is completely determined by the restriction to $L$.

*Proof.* On the simple module $S$ the image of the group algebra is a simple algebra, since its radical kills $S$ and only one matrix factor can act faithfully and simply. Extend scalars to an algebraic closure and take any simple constituent. The original simple algebra acts faithfully there because the annihilator in it is a proper two-sided ideal. Every active factor therefore remains nontrivial. A simple module for a direct product over an algebraically closed field is a tensor product of simple modules for the factors, in any characteristic. Indeed one simple submodule for the first factor has translates by the others spanning the full space. These copies give an isotypic sum and evaluation identifies it with the tensor product of the simple submodule and its multiplicity space by Schur's lemma. That space is simple for the remaining factors, so induction applies. A nonabelian simple group is perfect, and therefore a nontrivial representation has dimension at least two. This proves the first assertion.

For the second let $X$ be the preimage of $L$ in the extension by $W$. A lift of $k\in K$ acts on $X$ by an automorphism inducing identity both on $L$ and on $W$. Such automorphisms form an abelian group. In fact each has the form $x\mapsto d(\bar x)x$ with $d:L\to W$ satisfying $d(st)=d(s)+s d(t)$, and composition corresponds to addition. Conjugation by $W$ gives a subgroup in this abelian group. Thus the conjugations of lifts, modulo this subgroup, give a homomorphism from $K$ to an abelian group. As $K$ is perfect this is zero. Every $k$ consequently has a lift centralizing $X$. That lift is unique since $W^L=0$ by nontrivial isotypy. These unique lifts form a subgroup isomorphic to $K$, commuting with $X$ and intersecting it trivially. The product is the whole extension. $\square$

Mark an order on the support of every nontrivial isotypic summand. All such choices together cost at most
$$
 \prod_{p,\lambda} h_{p,\lambda}!
 \le 2^{O(\sum_{p,\lambda}2^{h_{p,\lambda}})}
 \le 2^{O(\sum_p\dim_{\mathbb F_p}V_p)}
 \le n^{O(1)} .
$$
The first inequality uses $\log_2(h!)=O(2^h)$, the second Lemma 2. In particular there are only $O(\log n)$ nontrivial support incidences, counted with one support per isotypic summand.

## 3. An explicit label for an ordered support

With the support ordered and the simple quotient factors identified, $L$ is a fixed based product. We give a canonical label for its extension by $W$, allowing arbitrary module isomorphisms over the identity of $L$.

Take $A=\mathbb F_p L$ and a fixed projective cover $P$ of its augmentation ideal with kernel $R$. The relation module argument of [Frattini kernel orbits, Sections 2–3](../FrattiniKernelOrbits/README.md) represents extension classes by module maps $f:R\to W$ modulo restrictions of maps on $P$. This description applies without any Frattini hypothesis. Briefly, the free augmentation presentation has generators $e_x$ mapping to $x-1$, with $e_1=0$. Its kernel has a basis $x e_y-e_{xy}+e_x$ indexed by nonidentity pairs. Module maps on the kernel give normalized cocycles and restrictions correspond to section changes. A projective cover splits off from the free presentation above the augmentation ideal, and the complementary summand can be removed by a section change. Conversely precomposing $f$ with the kernel projection from that free presentation gives the cocycle. Use deterministic linear equations and the matrix-factor procedure on this fixed table to choose the cover and splitting.

Here $W$ is semisimple and $R\subseteq(\operatorname{rad}A)P$. Therefore all those restrictions vanish. For this fixed $L$ the class is exactly $f$, and compatible movement $\beta$ of coefficients takes it to $\beta f$. No change of representatives is needed in this module description.

Record the following data in the label.

- The prime, the ordered list of simple factor models, the simple type of $W$ over the fixed $A$ and its multiplicity.
- The subspace $\ker f$ in fixed coordinates of $R$.

The simple type is the index of a matrix factor in the deterministically decomposed semisimple quotient of $A$ in this based model. Each label is of polynomial written size. Equality of the labels is sufficient. The identified kernel forces an isomorphism on the images by $f(r)\mapsto f'(r)$. Extend it using arbitrary module isomorphisms of complements, possible by semisimplicity and the recorded multiplicities. Conversely a coefficient movement necessarily preserves this kernel. Complements and intertwiners follow by linear algebra on copies of the fixed simple module. In particular, over this based product the label also identifies the extension when $f$ vanishes or its image is proper.

A canonical representative is obtained by taking the coefficient module $(R/\ker f)\oplus W'$ with $W'$ the remaining number of standard simple copies, and using the quotient map into the first summand. Lemma 2 recovers the action and extension on the whole quotient by inflation from $L$.

## 4. The central part as a short list of columns

For each $p$ let $Z_p=V_{p,0}$. The projected extension by $Z_p$ is central. It is determined by its restrictions to the $T_i$ with the same coefficient identification throughout. Indeed in a central extension the lifts of distinct factors commute. Their commutators are central, independent of the chosen lifts and bilinear on the two abelianizations, which vanish by perfection. Choosing a section as a product of sections on the different factors gives the sum of their inflated cocycles.

On the model table of $T_i$ choose a fixed basis of $H^2(T_i,\mathbb F_p)$ by normalized cocycle equations and reduction modulo coboundaries. The class with coefficients in $Z_p$ is equivalently a list of vectors in $Z_p$, one per basis element, by expanding in additive coordinates. Changing a basis of $Z_p$ acts simultaneously on all these vectors. If $p$ does not divide $|T_i|$, the cohomology vanishes. In the trivial action cocycle identity average over the last variable to obtain a coboundary.

The total number of columns over all factors and primes is $O(\log n)$. Indeed the uniform bound of [Guralnick, Kantor, Kassabov and Lubotzky, Presentations of finite simple groups, a quantitative approach](https://arxiv.org/abs/math/0602508) gives $\dim H^2(T_i,\mathbb F_p)\le C$ for an absolute $C$, applying the bound for irreducible coefficients to the trivial module. Each $T_i$ has at most $\log_2|T_i|$ distinct prime divisors. Summing gives the claim, including when the radical uses many different primes.

For each $p$ choose a **subset** of its column positions forming a basis of their span. Mark which columns these are. No ordering of the basis subset is needed. Record the dimensions of the $Z_p$ and every nonbasis column's coefficients indexed by the marked basis columns of that prime. These coordinates completely determine the vector configuration up to a simultaneous invertible linear map of $Z_p$. A basis bijection respecting the coefficients defines an isomorphism of the spans, which extends to the whole space by equality of dimensions. This includes zero columns and zero span. Every such basis subset over all primes can be tried in $2^{O(\log n)}$ choices. Use all prime labels occurring in $V$ and keep even a zero central dimension in the dimension list.

## 5. One graph for the simultaneous action

We now combine the data. In a marked trial every simple quotient factor has a fixed identification with its model, every noncentral support has an order and every central column list has a selected basis subset. Form the following colored incidence graph.

1. Make a vertex for each factor of $Q$, colored by the simple model.
2. Make a vertex for every nontrivial isotypic summand, colored by the label in Section 3. Join it to its support factors by edges colored by their positions in the support order.
3. Make a vertex for each central column, colored by its prime, its index in the fixed cohomology basis for the corresponding simple model, and its basis-subset bit. Join it to the corresponding factor. Join each nonbasis column to each basis column of its prime by an edge colored by the coefficient, including zero.

Use separate colors for each kind of vertex and edge. Retain the list of central dimensions and the full ordered dictionary of color strings as part of the canonical data. Thus long labels are sorted for equality and are not expanded into graph gadgets of their own length. The number of vertices after subdividing colored edges is $O((\log n)^2)$ by Sections 2 and 4. One can encode ordered vertex colors in an ordinary graph of polynomially larger size, for example by giving each original vertex a distinct prescribed number of attached leaves according to its color, separated between colors by more than the original vertex count and using at least two leaves. The original vertices then have degree at least two and the color can be recovered from the added leaves. Use fixed color order and include the original vertex count.

Use [Babai, Canonical Form for Graphs in Quasipolynomial Time](https://par.nsf.gov/servlets/purl/10179675) on these graphs. A quasipolynomial bound on a graph with $(\log n)^{O(1)}$ vertices is $n^{O(1)}$. Isomorphisms and generators of the full colored graph group can also be obtained by successive vertex individualization and canonical comparison. For instance at each point stabilizer test all images of the next vertex by individualizing it, construct transporters by extending the individualization, and retain one per possible image. These transversals generate the full group. The auxiliary leaves are forgotten after projecting to the original vertices.

By construction the resulting graph comparisons are exactly the permitted factor permutations for which the marked extension data match. In one direction an isomorphism respects the quotient identifications and transports the isotypic parts, their supports and the cohomology column lists, hence gives the indicated comparison. In the other direction take the permutation of simple factors on the graph. On every noncentral part, the matched support positions put the restrictions in the same based model, so Section 3 supplies the required module isomorphism and class compatibility. Lemma 2 extends this to the whole quotient. On the central parts use the column span identifications and extend to complements. All these choices use the **same** permutation, so their direct sum is a compatible coefficient isomorphism. The section equations of Section 1 supply the group isomorphism.

The graph also specifies an actual representative. Read its factor vertices in canonical order. On each nontrivial support reconstruct the class with the module and quotient map of Section 3. On each central part assign successive standard coordinate vectors to the selected columns in canonical graph order, and the recorded combinations to all others. Use the fixed cocycle representatives on the corresponding factor tables and add the inflations. Assemble all parts by the direct sum of coefficient modules and their cocycles. The resulting group table uses canonical coefficient and quotient orders, and the preceding comparison argument gives a witness.

## 6. Automorphisms and removal of the marks

Lift generators of the graph automorphism group by the preceding comparison. It remains to include all automorphisms with quotient permutation fixed to the identity. The factor identifications force the quotient action itself to be identity in this kernel. Distinct noncentral isotypic parts cannot be interchanged over the identity, since an ordered supported type inflates to just that module type over $Q$.

On a noncentral summand the allowed coefficient maps fix $\operatorname{im} f$ pointwise by Section 3. Relative to the chosen complement, generate them by the full group on the complement and all shears from the complement to the fixed image. These are ordinary linear operations over the corresponding simple endomorphism field. Its order is at most the order of the simple module and thus at most $n$. On a central part use exactly the same operations fixing the span of the recorded columns pointwise, this time over $\mathbb F_p$. These generators all lift by the section comparison equations. The remaining kernel over the identity on both $Q,V$ is the additive group of crossed homomorphisms $b:Q\to V$, given by $b(xy)=b(x)+x b(y)$. Include its generators from linear equations in each primary component. This gives the full marked group.

Finally minimize the canonical marked data over the trials. The identifications, support orders and basis subsets cost $n^{O(1)}$ in total, and all other procedures are polynomial. Every comparison bijects the available markings. Every unmarked isomorphism to the selected target pulls the target marks back to some winning trial, so the winning cosets supplied by the witnesses and marked stabilizers exhaust the isomorphisms. Translating by one winner yields the full unmarked automorphism group. This proves Theorem 1. $\square$

### Scope

The trivial coefficient modules are precisely where a single class can obstruct independent treatment of the factor orbits. The graph carries their column data together with the supported nontrivial classes. Complete reducibility is used both to separate the isotypic summands and to reduce the ordered-support extension label to a single kernel. The theorem makes no assertion for arbitrary indecomposable radical modules.
