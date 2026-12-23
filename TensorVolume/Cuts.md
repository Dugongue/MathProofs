# Volume constraints with many distinct generator spaces

The [filtered volume construction](Volumes.md) uses a polynomial on all generator frames at once. Here are two ways to let the number of generators grow. The second uses exact tensor cuts. Entropy estimates or approximate rank would be insufficient for the polynomial identities in this reduction.

## 1. Separate the surviving words of a flag

Keep the notation $B=J/J^2$, $C=V/JV$, $W_k=J^kV/J^{k+1}V$. Use intrinsic increasing flags in $B,C$, with each successive factor a separate named space. An explicit choice in $B$ is the sequence

$$
F_s=(J^2+\{x\in J:xJ^s=0\})/J^2,\qquad s=0,\ldots,\dim V,
$$

where $J^0=E$. In $C$ use the images of $\{v:J^sv=0\}$. These flags are intrinsic by conjugation and the module action. Deleting repetitions, forming the flags, and tying the inclusions and quotient maps use only polynomial linear algebra. One may use the trivial flag in either space.

**Theorem.** Suppose every flag factor has dimension bounded by a fixed constant. For each $k$ order the types of words in $B^{\otimes k}\otimes C$ lexicographically by their successive flag indices, with smaller subspaces first. Filter $W_k$ by the cumulative images of these types under multiplication. Suppose every type giving a nonzero successive quotient involves only a bounded number of distinct factors of dimension greater than one. Then the determinant constraint on $V$ has a polynomial-size ordinary tensor encoding, uniformly in the number of types, depth, and layer dimensions. Using the condition on all constrained modes gives the many-one reduction of the volume theorem.

**Proof.** For a type use the product of its indicated flag subspaces. Replacing any one by its preceding subspace contributes only earlier types. Thus each successive quotient has a natural surjection from the tensor product of its indicated flag factors. With adapted bases one may equally well use only the complementary letters at each position, taking all earlier words into account. The flags and hence the quotient maps are equivariant.

To avoid listing all types, start with retained basis letters of $C$. Prefix each retained suffix with all basis letters of $B$ and thin greedily within the lexicographically ordered types, retaining actual words. A discarded suffix is a linear combination of retained suffixes of earlier or equal type. Prefixing the same letter preserves this comparison, so the retained candidates span every cumulative image. There are at most $\dim W_k$ retained words at a level. This proves polynomial recognition, including identification of all jumps. If two inputs disagree on jump types or dimensions they cannot be isomorphic.

Choose the same lists on the target as on the source. At each jump form its determinant polynomial on the frames of its distinct factors, in an arbitrary basis of the jump quotient. It is nonzero at the source base frames. The identity in [Section 1 of the volume proof](Volumes.md) holds for each jump with the determinant of its induced quotient map. A one-dimensional factor contributes just the power of its frame coordinate given by its occurrence count times the jump dimension. Represent that power by tensor products of lines, or successive bilinear multiplications of lines. The remaining polynomial has bounded variable count and polynomial degree. It is encodable by the symmetric power ladder.

To avoid imposing determinant one on individual jumps, add a private line for each jump with its map into the corresponding polynomial space taking the basis element to that jump polynomial. The polynomial space here includes the one-dimensional powers as dual factors. Every actual transporter forces the target polynomial to pull back to the source polynomial times the jump determinant. Therefore the map on the private line must have scalar the **inverse** jump determinant. This follows by applying the forced contragredient map on polynomials to the source mark. If a target polynomial vanishes identically while the source mark is nonzero, no extension is possible.

Let $\delta_T$ be the determinant of a concatenation of lifted quotient bases in the ambient basis of $V$, ordered consistently with the two filtrations. For any transporter $u$,

$$
\det u=(\delta_{T'}/\delta_T)\prod_{\rm jumps}\det u_{\rm jump}.
$$

Use bilinear maps between lines to multiply the private lines successively. Mark the vector $\delta_T$ in the final line in its chosen basis. Its transportation forces the product of the inverse jump determinants to equal $\delta_{T'}/\delta_T$, exactly the required equation. Conversely all line maps exist under that equation. This proves the theorem.

For an explicit family, take the unital algebra $K\oplus\bigoplus_{i=2}^s M_i$ where $M_i$ is the nonunital span of words of lengths $1$ through $i$ on two letters, products above length $i$ are zero, and products between summands are zero. Use its multiplication tensor over characteristic zero or a finite field with the radical method. As in the volume proof all three relevant actions are regular or opposite regular. The top has dimension one. On $B$, the displayed flag adds the two letters of $M_i$ at step $i$. Indeed a nonzero linear part survives multiplication by some word of length $s'$ exactly when its component has truncation length greater than $s'$, and higher terms cannot cancel that lowest degree. Products of positive-degree letters from distinct summands vanish. Thus only one two-dimensional factor occurs in each positive jump. Both the total generator count and the maximum layer width grow without bound.

## 2. A cut criterion for coupled frame variables

We give a second sufficient condition which can use a single determinant for a whole layer even when its column types differ. State it for a space $W$ of dimension $a$ with a forced transporter, distinguished from an arbitrary free space by the following data.

* There are ordered named spaces $B_1,\ldots,B_h$ of bounded dimension with forced transporter maps.
* A list of $a$ columns in $W$ is specified by equivariant multilinear maps applied to words in named basis letters of these spaces. Each letter occurrence receives the corresponding column of a variable frame $g_i$ on $B_i$. The same word specifications are used on the two inputs. The resulting source columns form a basis at the identity frames.
* Each column can be evaluated by successively applying matrices linear in its frame letters to a fixed vector, followed by a fixed linear map to $W$. The intermediate dimensions, number of occurrences, and number of spaces are polynomial in input size. Equivariance is required of the resulting multilinear maps. The intermediate coordinates are only a presentation for evaluating them.

For example, this includes products of ideal letters acting on module vectors when the generators are given by intrinsic named subspaces. Constant columns can use a rigid scalar letter. The determinant polynomial $P$ again satisfies the volume pullback identity. It is separately homogeneous in each group of frame variables because every occurrence is linear.

At a cut after group $i$, color all letter occurrences by whether their group is at most $i$. A column is finished if all its occurrences are on the processed side, untouched if none are, and open otherwise. Let $f$ count finished columns. Let $d$ be the dimension of the span of the coefficient vectors of the finished columns, allowing a separate variable for every letter occurrence before identifying equal frame entries. Equivalently take the span of all results of basis substitutions in these multilinear columns. Compute it by propagating subspaces along each matrix product and adding the output spaces.

**Cut theorem.** Suppose on both inputs at every cut the total number of color changes along all column words is bounded by a fixed constant, and $d\le f+c$ for a fixed constant $c$. Then the volume pullback equality is enforceable by a polynomial-size system of named linear and bilinear maps, hence by one ordinary tensor pair. All bounds are in field operations and equality tests. If the intrinsic maps and the ordering are supplied by a polynomial construction, this is a deterministic reduction on that class.

### Constructing a chain of coefficient tensors

Expand each column as a path of matrix indices. The determinant is the coefficient of an ordered top wedge of the resulting $a$ output vectors. Process one group of variables at a time. Across a cut retain indices of each matrix edge joining processed to unprocessed occurrences. Their number is bounded by the color changes. An open column ending on the processed side also retains its output coordinate in $W$ until completion. There are at most as many open columns as changes. Thus the number of index assignments is polynomial.

Instead of keeping the finished outputs separately, retain their wedge in increasing column order, in the $f$-th exterior power of the computed span at that cut. Its dimension is at most $\binom{f+c}{f}$. If $d<f$ the determinant vanishes and the corresponding zero polynomial can be represented directly. At a new group contract the runs of its letters with the old boundary indices, leaving the new ones free. When an output becomes finished, wedge its vector into the retained exterior space, including the sign of insertion in column order. Previously finished spans are nested. Use their basis inclusions into the new span. For newly finished outputs expressed through a sum over boundary indices, it suffices to apply a linear projection onto the new span which fixes that span, since the full contracted column belongs to it. Projections on separate columns commute with the multilinear contractions.

For clarity about the cost of a step with many completions, fix old and new boundary indices. Runs within the group are ordinary matrix products with boundedly many distinct variables. Entirely new finished columns can be evaluated separately. For each old exterior basis wedge, its new coordinates after appending all completed columns are signed minors in the new span basis. Compute them directly as determinants. The number of coordinate choices is polynomial by the bounds at the two cuts. No table of all intermediate exterior powers is needed. The order of concatenation and the insertions give a fixed permutation sign. Matrix products and minors have polynomial total degree in the bounded set of current variables, so their coefficient tables cost polynomial size. At the last cut identify the top wedge with the ambient determinant coordinate.

This gives a product of transition matrices, one per group, with entries homogeneous polynomials in just the current variables. Every monomial uses the same number of occurrences of that group. The boundary states index the matrix rows and columns, with scalar initial and final states. By multilinearity the product equals the full determinant polynomial formally over $K$.

### Removing presentation choices

Let $H_i$ be the homogeneous polynomial space in group $i$ at its prescribed degree. The coefficient tensor lies in $\bigotimes_i H_i$. The preceding chain might contain redundant states, so directly prescribing its internal bases could impose spurious conditions.

At each cut use the image of contraction by all prefix functionals, a subspace of the remaining tensor product. These spaces can be constructed abstractly without expanding the product. If $M_i(\alpha)$ is the transition matrix for the basis monomial $\alpha$, propagate the span of reachable rows from the initial scalar by right multiplication by all $M_i(\alpha)$. Propagate the span of suffix columns backwards from the final scalar by left multiplication. Divide each reachable row space by the subspace pairing to zero with its suffix span. The quotient is exactly the space of remaining coefficient tensors, by evaluation on monomial functionals. The transitions induce maps from the preceding quotient to $H_i$ tensored with the next quotient. The relations are respected because a row annihilating all suffixes also annihilates every suffix beginning with a specified monomial.

Encode these maps as bilinear contractions with $H_i^*$, forcing the $H_i$ maps by the symmetric power construction. For a nonzero polynomial identify the terminal quotient with the scalar space and mark the initial polynomial vector. The system is equivalent to polynomial transportation. Indeed composing its maps recovers the coefficient tensor, while any transportation of that tensor carries all its intrinsic prefix contraction images to the corresponding images, giving the required internal isomorphisms. Zero is detected by the initial quotient. As in the first theorem one may replace the initial mark by a private line when a product of volumes is required. The packing proof in [Volumes](Volumes.md) finishes the construction.

The rank used here is exact. It controls the number of coordinates retained at each cut. A small tail in a singular-value distribution would not justify dropping even one coefficient of the volume identity.
