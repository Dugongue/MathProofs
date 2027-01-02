# Determinants from local tests on permuted lines

Work over $F=\mathbb F_3$. The conclusions below are polynomial-time many-one reductions to one ordinary three-tensor comparison on the indicated families. Inputs to a reduction may be used together.

## Linear feasibility

We recall the [binary construction](../TensorSignPacking/SpanParity.md) and give the version used here. For $p=2$ or $3$ take linear equations over $\mathbb F_p$ in which each variable must be zero unless its own ordinary comparison is positive. These comparisons are instances, never oracle answers. Feasibility reduces to one ordinary TI.

Represent each variable by a translation on its own cyclic $p$-set. Its split coordinate algebra with successor marked forces precisely these translations. A unary pin from zero to a prescribed value forces a constant. The relation of triples $(x,y,x+y)$ is preserved exactly when the offsets obey addition. Impose this by its indicator trilinear form on the coordinate bases. Fresh variables for partial sums suffice. For a permission test with trilinear forms $A,B$ put fibers $A,B$ or $A,B,B$ over the cyclic set, identically at both ends. Take the three direct sums as coordinate modules and the tensor as the direct sum of the fiber tensors. Every nonidentity translation requires $A\simeq B$, and then every translation lifts. Zero always lifts. Separate occurrences have independent fibers. Constant tests and unequal formats can be treated in advance. Compile by the [ordinary named-space construction](../TensorDeterminantsOnCubes/Cycles.md). Equations over polynomial-degree extensions of $F$ can be expanded over $F$, using the same permission separately for every coordinate.

Polynomial conjunction uses independent names. For disjunction require the sum of permission variables to be one. We use only boundedly many nested compilations. Repeated linear operations within one system cost only their total description length.

## Signed permutations

Suppose an ordinary comparison transports a finite list of labels by a color-preserving permutation $\pi$. Some colors have a based line at each label, with map bit $s_i$ measured in the two bases. Bit one means scalar $-1$. Maps compose by permuting and adding the bits. The induced signed permutations on self-comparisons can be projections of a much larger group.

Test linear conditions on the following vector in a fixed $\mathbb F_2^a$:

$$
 b+\sum_i w_i s_i+\sum_C v_C\,\operatorname{par}(\pi_C).
$$

The $w_i$ are constant on each color, $C$ ranges over colors and $b$ includes known frame changes. Give each color an order on each side. Reject unequal color sizes. Use systems with the labels, lines and their actions encoded by ordinary tensor data. For example take a split coordinate algebra on the labels, a module consisting of the lines, and marked vectors to pin fibers and line maps when required. Arbitrary other tensor equations can use the same maps.

**Theorem 1.** It suffices that the projected signed permutation group at the source have odd order after fixing some bounded number of oriented labels. Neither these labels nor the order need be given. For colors used only for permutation parity omit the line action. More generally allow a polynomial list of source markings, each with a polynomial list covering all possible images and with ordinary comparisons for these pins. It suffices that one marking have odd residual projected group. This is a promise if not recognized separately.

Fix a marking and one image. Require ordinary comparison with these pins. For each source and target label of the same color introduce an optional edge for each bit, enabled by the ordinary comparison additionally prescribing that match and bit. For permutation-only colors ignore the bit. For each color requiring permutation parity introduce further vertices for all unordered pairs within that color on both sides. Their optional edges are tested by **simultaneously** prescribing two images. Give each edge bit zero for increasing order and one for decreasing order. Keep pair vertices separate from singletons.

Require degree one modulo two at each vertex. Replace each sum of line bits by the sum on selected label edges and each permutation parity by the sum on selected pair edges. These are linear constraints over $\mathbb F_2$. Every actual comparison gives such a selection with the correct expression because inversions compute parity. This implication needs no oddness.

Now assume odd order for this marking. Each vertex with sign data carries a two-element fiber of orientations, either the two nonzero vectors on a line or the two orders on a pair. A vertex stabilizer in the projection has odd order and cannot swap the fiber. Choose one orientation per source orbit and transport it across the orbit. Use any one marked comparison to carry these orientations to the target. Every marked comparison respects these choices because any two differ by a marked automorphism. Thus every available edge bit is the sum of two fixed endpoint bits. Summing on any mod-two degree-one selection gives the same sum as the actual comparison. No orientations need be computed.

Take OR over images of each marking, then AND over source markings. Every witness passes all conjuncts using its own images. One good marking suffices for soundness. For bounded pins take all tuples up to the specified constant length, including the empty tuple.

### Consequences

* For pure permutation parity a bounded base on the label action suffices. An example is any subgroup of an affine group on all points of fixed affine dimension over varying fields. No affine chart is needed. The residual group can also have exponential odd order, as with independently rotating disjoint triples.
* If the ordinary permutation projection has odd order and the kernel on signed labels has binary dimension at most a fixed $c$, choose $c$ or fewer coordinates injecting the kernel. The subgroup fixing their oriented labels injects into the odd projection. This applies also after preliminary pins.
* Apply the theorem to transported direct sums of blocks of dimension $O(\log N)$ by attaching top exterior lines through successive wedge products, with zero mixed terms between fibers. The permutation weight is the common block dimension modulo two. The blocks can be coupled by arbitrary tensor constraints. Larger blocks are possible by [adjoint descent](Corners.md).

## The opposite range of the line kernel

**Theorem 2.** Suppose the kernel on line bits at identity label permutation has codimension at most $c=O(\log N)$ in $\mathbb F_2^m$ on the contributing lines. If no permutation signs are required, the permutation group is unrestricted. If they are required, it suffices that the ordinary permutation projection have odd order after bounded point pins. In either case the determinant test reduces to one ordinary TI.

At each attainable fixed permutation the line bits form a translate of the kernel by precomposition. Intersect with the desired equations holding that permutation fixed. A nonempty intersection has codimension at most $c+a$.

For $m>0$ take a binary field $K$ of order greater than $m2^{c+a}$ and at most twice that threshold. List for every $x,y\in K$ the word
$$
 (\operatorname{Tr}_{K/\mathbb F_2}(x y^i))_{0\le i<m}.
$$
For a flat of codimension $r\le c+a$ choose $r$ independent check rows. Each nonzero combination defines a nonzero polynomial of degree below $m$. Some $y$ avoids their combined root sets. The $r$ values are then binary linearly independent, so trace duality realizes every syndrome by varying $x$. The field can be constructed by exhaustive irreducibility tests at logarithmic degree. For zero lines use the empty word.

Prescribe each word on source labels **without fixing any label images**. Mark on the source the sum of the corresponding signed basis vectors and on the target the sum of the positive basis vectors. The coordinate module forces the intended signs. Test remaining permutation requirements by Theorem 1 on the unsigned action, or just use ordinary comparison if none remain, checking the prescribed word's contribution throughout. A subgroup retains good point pins. Take the disjunction over the list. Every witnessing permutation admits a successful word and every passing word gives a witness. Neither the kernel nor a transporter is required as input.
