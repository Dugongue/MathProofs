# Removing the normal p-core of bounded exponent-p class from graph comparisons

Fix a prime $p$ and a positive integer $c$. A graph may have vertex colors and labels on ordered pairs. Let $H$ be its **full** automorphism group supplied by permutation generators. Write $N=O_p(H)$ for the largest normal $p$-subgroup. Put
$$
         N_1=N,\qquad N_{i+1}=[N,N_i]N_i^p.
$$
Assume $N_{c+1}=1$. This includes all normal $p$-cores of bounded nilpotence class and bounded exponent, with $c$ chosen accordingly. Both the number of orbits of $N$ and the base sizes of its actions on individual orbits can be unbounded.

**Theorem.** In deterministic polynomial time one can replace the graph by a finite relational structure with one linear subspace on its coordinates over $\mathbb F_p$. A comparison must preserve the ordinary relations and carry the subspace by coordinate permutation. The new comparisons are precisely the original comparisons modulo $N$ on the source. In particular the new full group is $H/N$, and its generators are available. Comparisons lift in polynomial time.

When $H=N$, the output is rigid. Using [scalar tensor comparisons](ScalarTensors.md) yields ordinary three-tensors over $\mathbb F_p$ with only scalar symmetries, over every extension field. This includes *every* graph comparison with both full groups supplied and of the given bounded lower exponent-$p$ central length. For $p=2$ these outputs have trivial rational automorphism groups. An unambiguous negative test on this tensor promise would thus have consequences for groups of unknown completeness as well.

An additional [reduction for nonabelian simple layers](SimpleLayers.md) deals with groups without abelian composition factors. Here the method for $p$-groups uses polynomial coordinates on homogeneous spaces. Its ingredients are in [bounded-degree orbit equations](FilteredMoments.md), abbreviated below as the coordinate, orbit and filtered subspace lemmas. In particular no list of the elements of $N$ will be used.

## 1. The data retained on each orbit

Use nodes for the $N$-orbits $O$ of vertices, with their colors, and for the $N$-orbits $C$ of ordered pairs, with both endpoint orbit indices and the pair label. Preserve a separate indication of equality. For each $O$, choose $x\in O$ and write $K=N_x$.

For $1\le i\le c$ take the elementary abelian group
$$
              A_{O,i}= N_i/\bigl(N_{i+1}(K\cap N_i)\bigr).
$$
The denominator is unchanged if $x$ is replaced by any other vertex of $O$, since the stabilizers are conjugate under $N$ and conjugation is trivial on this grade. In particular the quotient is intrinsic and has size at most $|O|$. Use all of its elements as nodes linked to $O$ and $i$, with their addition tables.

For $y,z\in O$ with $z=g y$ for $g\in N_i$, record the class of $g$ in $A_{O,i}$ at the ordered pair orbit containing $(y,z)$. Record absence if $z\notin N_i y$. The class does not depend on the transporter, by the stabilizer formula, and simultaneous translation of the pair by $N$ preserves it. Each class occurs, using the pairs $(x,gx)$. These data include all layer differences and have no choices of origins as part of their output.

Use the abstract coordinate domain
$$
                          D_O=\prod_i A_{O,i}.
$$
It has size $|O|$ by multiplying the successive indices for $N_i K$. A comparison of the data acts on these domains by the separate linear maps on the $A_{O,i}$ and a permutation of the orbit indices. A domain point here is just a tuple of named elements. It will index coordinates of a linear space rather than specify an original vertex.

## 2. Choosing and changing charts

For use inside the construction choose on each level of $N_i/N_{i+1}$ a basis adapted to the image of $K\cap N_i$. The complementary basis vectors project to a basis of $A_{O,i}$. Choose lifts in $N_i$ and use lifts in $K\cap N_i$ for the stabilizer part. Put all complementary lifts first in the ordering, and use the group coordinates of the coordinate lemma. Send $v\in D_O$ to the point obtained by applying the product of complementary lifts with the specified exponents to $x$. This is a bijection $\gamma_O:D_O\to O$ by the coset description there.

Give the scalar coordinates of $A_{O,i}$ weight $w_i=(p+1)^{i-1}$. Consider the group $P_O$ of all triangular maps
$$
              v_i\longmapsto v_i+f_i(v_1,\ldots,v_{i-1}),
                          \qquad \deg_w f_i\le w_i.                     \tag{1}
$$
Here weighted degree bounds polynomial **functions** by existence of a representation of that degree. The maps form a group by substitution and triangular inversion. They form a $p$-group since the independent choices are vector spaces of functions, determining the maps uniquely. This group is intrinsic to the graded tuple of vector spaces, as linear changes within each layer preserve the degree bound. Write $P=\prod_O P_O$ acting independently on the domains.

Two properties justify this choice.

1. If two domain points first differ at layer $i$, their images are in the same $N_i$-orbit and the recorded difference there is precisely the difference of their $i$-coordinates, in target minus source order. This follows by dividing the representative products modulo $N_{i+1}$, where the layer is central. They are in different $N_{i+1}$-orbits, since the difference is nonzero modulo the stabilizer image. In particular all earlier coordinate agreement through layer $i-1$ is equivalent to being in the same $N_i$-orbit.
2. Every original graph comparison, in the chosen charts, has the form of the induced maps on orbit indices and layers followed by an element of the target $P$. Indeed conjugation transports $N$ and all its levels. Apply it to the ordered product defining a chart. At the end multiply by the fixed transporter taking the chosen new origin to the image of the old origin. The coordinate lemma bounds the output degree in each layer by $w_i$, since each input lift maps into the corresponding level. Project to the complementary coordinates in the new ordered basis. By property 1, variations in the $i$-coordinate are transported by the indicated linear map on $A_{O,i}$ and later coordinates have no effect there. The remaining term depends only on earlier coordinates and satisfies (1). This also shows that changing any chart choices alone is absorbed by $P$.

## 3. Turning the orbit tables into filtered linear data

Let $C$ run through the ordered pair orbit nodes with respective endpoints $O,O'$. In the charts, $C$ specifies a subset
$$
                        Z_C\subseteq D_O\times D_{O'} .
$$
By the orbit lemma with $R=B=N$ and two homogeneous spaces, this subset is the common zero set of polynomials of ordinary degree at most $w_c^c$. This uses the representative words of the two charts, allowing a fixed pair of starting points for the orbit. Hence it is also cut out in weighted degree at most $d=w_c^{c+1}$.

On this product domain let $E_C$ be the vector space of all polynomial functions of weighted degree at most $d$. Use the vanishing space
$$
                 W_C=\{f\in E_C:f(z)=0\ \text{for every }z\in Z_C\}.
$$
The common zero set of this space is exactly $Z_C$. Form $E=\bigoplus_C E_C$ and $W=\bigoplus_C W_C$. Let $P$ act simultaneously on all these copies by the corresponding maps on the two endpoints, acting on functions by inverse substitution. In particular two slots from a single orbit use the **same** change of chart. This action preserves $E$ by (1).

The following filtration is needed because substitutions may preserve weighted degree. Use reduced monomials in coordinates, with each exponent below $p$. These are a basis of all functions by interpolation, and reduction using $x^p=x$ only decreases exponents. In each monomial count the total number of variables with multiplicity from layer $i$ in both slots together, giving $a_i$. Order the vectors
$$
                           (a_c,a_{c-1},\ldots,a_1)
$$
lexicographically, restricting to the weighted degree bound. Filter by the spans of the successive initial segments in all copies simultaneously. This is a filtration of bounded length depending only on $c,p$. It is unchanged by layerwise linear changes, since they preserve the counts before monomial reduction and reduction can only lower them. A triangular change as in (1) is the identity on every grade. In the difference each remaining monomial has lost a variable at the highest layer where a change was made and has gained variables only at lower layers.

Apply the filtered subspace construction to the image of $P$ on $E$ and the single subspace $W$. Keep its two linear records in addition to the data of Section 1. The ordinary structure determines $E$, its filtration, the action group and the coordinates of the ambient permutation spaces up to transport. It need not determine $W$. Section 4 of the filtered subspace construction gives actual linear records on tuples of nodes. Use a distinct coordinate node for each tuple with position links to its entries, including any required type or summand tag. Record both spaces by their direct sum on disjoint sorts and extend by zero elsewhere. No coordinate node introduces a further choice of image. This gives the promised single linear subspace.

## 4. Exact comparisons

An original graph isomorphism necessarily transports the $N$-orbits and differences of Section 1. In the two chart systems it has the form of Section 2, so the induced map of coordinate data carries the subspace $W$ to a member of the target $P$-orbit of the corresponding subspace. It thus preserves the final records.

Conversely let $\theta$ match the ordinary data and the final linear space. It induces a bijection of the domains $D_O$ acting linearly in each layer. This transports the filtered function spaces and conjugates the two groups of chart changes. By recovery from the linear records the induced map carries $W$ to a member of the target subspace orbit. Correct it by one element of the target $P$ so the new map preserves the individual vanishing spaces according to $\theta$. The corrected bijection thus takes each $Z_C$ onto $Z_{\theta C}$. Returning through the charts gives a graph isomorphism, since the vertex colors and ordered pair labels are retained. Its action on pair orbit nodes is the one prescribed by $\theta$. Its action on the elements of the layers is also forced by the recorded differences, since every difference occurs. It therefore induces exactly $\theta$.

The kernel on self-comparisons contains $N$, since that group fixes its orbits and the recorded differences. Conversely every automorphism in the kernel acts trivially on the layers and orbit indices. By Section 2 its permutation in the charts lies in $P$. Thus the kernel is a normal $p$-subgroup of $H$ and is contained in $N=O_p(H)$. This proves equality and the comparison assertion.

## 5. Polynomial bounds and lifting

Use [permutation group algorithms of Kantor and Luks](https://darkwing.uoregon.edu/~kantor/PAPERS/quotient.pdf) for the normal $p$-core and standard stabilizer and membership operations. The levels are generated by normal closures of commutators of generators and $p$th powers of level generators. Indeed the resulting quotient makes the current level central of exponent dividing $p$. Normal closure is obtained by adjoining conjugates until the subgroup stops increasing, with each increase at least doubling its order.

For adapted bases use generators of $(N_i)_x$ and then of $N_i$, greedily retaining independent images by membership modulo $N_{i+1}$. The chosen lifts are actual permutations. There are at most $\log_p|N|$ basis entries altogether per orbit, polynomial in the degree. To list the coordinate domain only the complementary choices are enumerated, with exactly $|O|$ products. Group differences may equivalently be read from these charts by property 1. The pair orbits themselves are listed by traversal on ordered pairs.

For $P$ adjoin each permitted single monomial shift in one scalar coordinate of (1). These generate because each single layer of shifts is additive, and one can apply the layers from highest to lowest, leaving the input to each shift unchanged until use. The list is polynomial since the degree bound is fixed. Evaluate on domain points to obtain explicit permutations. Similarly the filtered function spaces are obtained by evaluating monomials and taking spans. Their vanishing subspaces use linear equations on the actual point pairs. All coordinates and all moments in Section 3 have polynomial total size. The exponents of these polynomial bounds depend on $p,c$ and may be very large.

To lift a comparison, start with its specified linear bijections on the domains. Color each pair in the source by the name of its required target pair orbit. Transport these labels to the target domains by the given bijections. Now match this coloring to the actual target orbit coloring by an element of $P$ on the target, as guaranteed in Section 4. This is a string transport problem under a $p$-group acting on ordered pairs, polynomial by the [bounded composition factor algorithm of Luks](https://doi.org/10.1016/0022-0000(82)90009-5). Generator words or ordinary preimage operations give the element on the domain itself. No lift of a linear moment vector has to be guessed.

## 6. Consequences for unambiguous comparison

Encode all ordinary bounded-arity relations by a colored simple graph with vertices for distinct records and links through position vertices. Extend the linear subspace by zero on these auxiliary vertices. The extensions of comparisons are unique. Thus [the scalar tensor construction](ScalarTensors.md) applies as stated.

In particular suppose the full groups on the two original graphs are $p$-groups satisfying $N_{c+1}=1$. There is no requirement to specify a system of bases, to bound the index of a translation group, or to supply a normal series with cyclic factors. The output linear structures are rigid, and the tensor comparisons modulo scalar triples are unique on positive instances.

Suppose additionally that tensor **nonisomorphism** has a promise-UP verifier on pairs of concise tensors over $\mathbb F_p$ each with only scalar symmetries even after extending the field. Then, without supplying any groups, the total language of positive graph comparisons with source group a $p$-group of the stated length belongs to UP. The same conclusion holds for nonisomorphism with this condition on both sides.

Indeed the length bound on a $p$-group is inherited by subgroups by induction in the defining series. Apply the [maximum-orbit test](MaximumOrbits.md) to a proposed automorphism subgroup, requiring a $p$-group with this length bound. All the proposed stabilizers qualify. For a true group each required marked comparison gives full groups on a negative pair, so the tensor reductions give one accepting word each. For any proper candidate the last strict stage has a tested positive comparison with both stabilizers full, as in that test. The resulting promised tensor pair forces rejection. Any behavior on comparisons with incorrect groups can be cut off at the polynomial bound. Guessing the canonical stabilizer-chain encoding now gives the true qualifying group uniquely. Use the least isomorphism modulo that group for positives. For negatives certify both groups and use the promised negative test once more.

The negative-verifier hypothesis remains an additional assumption. The unconditional result is the group quotient and comparison reduction.
