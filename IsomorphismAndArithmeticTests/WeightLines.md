# Few guesses after choosing weight lines

## The result

Let $X,Y$ be dense three-tensors on three distinct named spaces over an explicitly presented finite field $k=\mathbb F_q$. Put $n=n_1+n_2+n_3$ and let $N$ denote the bit length of the input. Use the ordinary product of general linear groups, or require determinant one on each space. Assume on both sides that the ordinary geometric stabilizer scheme is smooth and a maximal torus of its identity component has weight spaces of dimension one on each named space.

**Theorem.** For some absolute rational $\delta>0$ let
$$
       m(n)=1+n/2^{(\log_2(n+1))^\delta}.
$$
Then on the stated domain, for both actions,

* a uniform polynomial-time verifier has at most $2^{O(m(n))}$ accepting words, and none on false comparisons,
* comparison and noncomparison take $O(m(n))$ smart Unique-SAT calls,
* the exact comparison count including zero has a polynomial-time computation with one accepting transcript using $O(m(n))$ smart calls, with all the calls before the final unambiguous computation of the count.

For polynomially bounded characteristic the first verifier needs only $O(m(n))$ guessed bits and the last computation can be deterministic after the calls. In arbitrary characteristic the additional arithmetic transcripts are unique. A smart call tests satisfiability of a formula that has at most one satisfying assignment on the actual path. There is no bound on support incidence, corrected Frobenius cycle lengths, field size or Smith factors. Zero dimensions are immediate. Use $n\ge 2$ below, absorbing finitely many small dimensions into the constants.

The result uses two ideas from the [graph argument](Graphs.md), pinning and removing small invariant balls. In the tensor problem even components with no mutual edges can interact via scalars. We give a separate argument for those components.

## 1. The comparison data

We use [geometric descent, Sections 7–8](../TensorStabilizersByFlagsAndWeights/Descent.md) and [coefficient compression, Sections 2–5](../TensorComparisonBeyondBoundedIncidence/Compression.md). We spell out the interfaces that are needed. All uses are before any restriction on incidence or on the torsion exponent.

1. There are named geometric weight lines, nonzero coefficient triples on these lines, and a permutation $\tau$ on the lines, the corrected Frobenius. Line maps preserve names, ordered triples and $\tau$. This is a **linear** three-partite hypergraph. In fact for every nonzero coefficient its three torus weights sum to zero. Any two lines in distinct modes therefore determine the weight in the remaining mode, which specifies at most one line.
2. Each triple has a nonzero scalar label with scaling monomial $t_i t_j t_l$, and each directed arrow of $\tau$ has a label with monomial $t_{\tau i}t_i^{-q}$. Variables range over the algebraic closure. One can use inverse monomials with the corresponding convention for taking ratios. A match lifts if its ratios lie in the image of this monomial map. Labels are products in individual fields of polynomial degree with compatible embeddings. We call the set of feasible line maps the **projected coset**. It is empty or a coset because label changes compose by permutation and multiplication of scalars. This description uses all line maps, without fixing a chamber.
3. Given this ordinary coset by a representative and generators, simultaneous determinant equations can be imposed by polynomial-time group calculations, and the rational count can be recovered from the resulting **full** projected coset. This includes the basis determinants and the signs of the line permutations. Equivalently, an individual permutation can be checked by the augmented monomial equations. We use the count formula only on the full coset. A pin on the geometric line data need not be a pin on a rational tensor space.

These preliminary operations use deterministic linear and finite-field arithmetic with complete sorted polynomial factorizations, which have unique transcripts. For polynomially bounded characteristic the cited constructions are deterministic. Use fixed encodings, padding and pivot rules throughout. An incorrect arithmetic certificate invalidates the entire branch, including in a test whose correct answer is negative.

## 2. Small color classes suffice even for very large scalars

Suppose line cells are named on each side, maps must preserve these names, and every cell has size at most $W$. This paragraph also applies to partial lists of triple and arrow equations with unique rows per ordered tuple and row type. For $W$ polynomial in $2^{(\log_2 n)^\alpha}$ with a sufficiently small fixed $\alpha>0$, we can recover the projected coset in polynomial time with the arithmetic convention above.

Indeed, colors of rows include the ordered list of their line colors. Unweighted comparison and generators are obtained by the string isomorphism theorem of [Babai, Theorem 1.1.3](https://arxiv.org/pdf/1512.03547#page=5), including the [correction](https://people.cs.uchicago.edu/~laci/update.html). Use strings on ordered pairs and triples and the product of the symmetric groups within cells, after matching the color sizes. All orbits have size at most $W^3$. The theorem is polynomial in domain length times quasipolynomial in largest orbit size. Transversals are obtained by successive point stabilizers, which only decrease orbit sizes.

Let $A$ be the integer exponent matrix on all included rows, and $K$ the saturation of its column image. In Lemma 3 of coefficient compression start the coherent configuration with the row colors just specified. Every cell on ordered pairs of rows has size at most $4W^6$ across both inputs. Thus the equivariant integral map annihilating $K$ and inducing multiplication by $D$ on the free quotient has
$$
                      s^{v_s(D)}\le4W^6
$$
for every prime $s$, by the cell-size least common multiple in that lemma. No sizes of the field multiplicative groups appear here.

By the precision reduction and string construction of Sections 4–5 there, it suffices to add ordinary colors and fibers of length at most $4W^6$ over rows, translated by the corresponding reductions of $K$. These operations require no special form of $A$. Fibers for different primes are separately named, and the translation group moves nothing between fibers. The largest orbit of the lifted action is therefore at most $4W^9$, even when there are many independent translations. This is the point that allows one more use of the same string theorem. The empty row case is immediate.

## 3. Forcing the high incidence lines

Take $t=2^{\lfloor(\lfloor\log_2 n\rfloor)^\alpha\rfloor}$, increasing it to two if necessary. Each vertex of triple degree at least $t^3$ has a matching of at least $t^3$ pairs in its link by linearity. We can select $O(n/t)$ vertices meeting at least one such pair **in both endpoints** for every such vertex.

Indeed independently mark with probability $1/t$. The sum of the expected number marked and the expected number of missed high-degree vertices is at most $n/t+n\exp(-t)$. Fix the bits successively to avoid increasing this conditional expectation. The disjoint pairs in each link make the conditional products exact rationals of polynomial bit length. Finally add the two endpoints of one pair per still missed vertex. The resulting ordered selection is made just on the source.

Prescribe images of these selected vertices. Close the pinned set $P$ under $\tau$ and under completing a triple from two known members. Each addition has forced image, including when a rule can be used in several ways. Reject inconsistent partial matches and require the resulting sets to correspond under the closures in both directions. In particular every high-degree source vertex belongs to $P$. Require the residual degree bound also on the target, rejecting a violation since any successful map preserves triple degree.


On the remaining vertices join two when they occur together in a triple or are neighbors in the undirected version of $\tau$. The maximum degree is $\Delta\le 2t^3+2$. All rows now lie on $P$ or involve only one residual component besides $P$. Set aside the residual components of fewer than $t$ vertices, called small components.

In the union of the others, repeatedly take a vertex in a current connected component of size at least $t$, prescribe its image, and remove the ball of least radius about that vertex with at least $t$ vertices in the current induced graph. At most $n/t$ such prescriptions are used. The balls have size at most $(1+\Delta)t$ and get separate colors in order of removal. Every remaining component has fewer than $t$ vertices and touches a removed ball, since its original component was large. Color it by the first such ball. Each resulting cell has size at most $t^2\Delta(1+\Delta)$, since each touching component uses an edge of the ball boundary. Refine by singleton colors for the prescribed centers. On the target repeat the removals with the prescribed images, requiring corresponding sizes. This preserves every map respecting the prescriptions.

## 4. Repeated small components with shared variables

The possible permutations of the small components must still be dealt with. For this step work before imposing any determinant conditions. Index the lines of $P$ identically on both sides via their prescribed matching. On a small component retain all rows involving it and omit all rows supported entirely on $P$. Include $P$ as individually named vertices. There are two equivalence relations on these labeled objects from both sides.

* A coarse equivalence allows a local line match with arbitrary nonzero scalars on $P$ and on the component, satisfying the retained rows.
* A fine equivalence requires in addition that all scalars on $P$ be one.

Both are tested by Section 2. For the fine test simply delete the columns belonging to $P$ in the scaling matrix. The rows still have their full ordered incidence colors. In these tests each component has size below $t$ and every other vertex is individually named.

Require the same multiplicities of coarse classes on both sides. A class of at most $t$ copies can be colored as a whole, contributing a cell of size at most $t^2$. In each larger coarse class select just one source component as anchor, prescribing its target component setwise. This makes at most $n/t$ further prescriptions.

To justify this rule, allow arbitrary labels over the algebraic closure on a local object. The abelian group
$$
                  B=(\bar k^\times)^P
$$
acts on the fine classes by multiplying the labels by the shared-variable monomials. Local line matches fix $P$ pointwise, so this action is well defined. Each coarse class belongs to one transitive orbit of this action, even though only some of the fine classes in that orbit may occur in the input. In a transitive abelian action any element fixing one point fixes every point. Thus all shared shifts that take the anchor to its prescribed fine class induce exactly the same correspondence of fine classes throughout the coarse class.

Test this correspondence by comparing the two anchors first, and then comparing the anchor and a second component together to their proposed partners, with the pieces separately named and the shared variables common. These are again tests of Section 2. Exclude both anchors from the second positions. For nonanchor copies the resulting bipartite graph is a disjoint union of complete bipartite graphs between corresponding fine classes, possibly with isolated vertices. Reject absence of a perfect matching and otherwise take an ordered matching, giving each matched pair a separate component color. Assign the anchor pair its own color. All these decisions are made without imposing the omitted equations or breaking ties by guessed choices.

To see why independent local matchings do not cause a gluing error, take any feasible **global** match satisfying the prescriptions. Its common choice of the $P$-scalars has the correspondence detected above in every anchored class. The desired reordering within matched fine classes on the target can be performed by transpositions of nonanchor copies. Each such transposition uses a fine equivalence and its inverse, with all external lines fixed and all external scalars one. Hence it is a genuine ordinary symmetry even in the presence of the omitted equations. It follows that every global match can be corrected to one preserving the new colors.


Now use Section 2 on **all** rows at once with these colors, so that feasibility requires a single common scalar solution. If nonempty, enlarge the target projected group by the transpositions just described, using the projected maps from the fine tests. The reordering proof shows that this recovers exactly the ordinary coset under the prescribed pins and anchor images. The source group follows by conjugation. Only now impose determinants by Section 1. In particular a transposition need not itself have determinant one. Imposing the determinant conditions on the ordered matching alone could give an incorrect answer.

## 5. Ambiguity, smart queries and counts

Fix the selection rules on the source. In a self-test prescribe all selected points to themselves and all anchors to themselves setwise. Write $\Gamma$ for the full feasible permutation group on lines, including the chosen determinant regime, and $\Gamma_0$ for the subgroup respecting these prescriptions. Sections 2–4 compute $\Gamma_0$ by generators. For some constant $C$ we have
$$
          [\Gamma:\Gamma_0]\le n^{Cn/t}.
$$
Indeed the first pins determine the closed set and its pointwise images. The remaining centers and anchors are then specified on that fixed source. The anchors depend only on the local coarse relations on the source, which use no target data. Each elementary choice has at most $n$ possible images. There is no guess of the order of a list of copies within a fine class.

On comparisons, guess just these images and use the prescribed comparison test, with canonical arithmetic transcripts. Every positive has an accepting word, and every accepting word gives an actual positive by the descent theorem. More precisely the number of feasible image records on a positive is exactly the index above. Two comparisons give the same record just when their ratio on the source belongs to $\Gamma_0$. This proves the first assertion with any sufficiently small $\delta<\alpha$, absorbing the factor $\log n$ into the exponent saving.

For the query bound, use the subgroup table of [the graph proof](Graphs.md). Guess a canonical generator table for $\Gamma_0\le J\le\Gamma$, verifying the inclusion on generators by the prescribed permutation test and by permutation group membership. Require a feasible line match least in its right $J$-class. Use the integer score
$$
                         \left\lfloor\log_2[J : \Gamma_0]\right\rfloor .
$$
Every strict inclusion increases it. Ask in descending order from the index bound, stopping at the first hit. At the true maximum there is just one table, and the entire projected coset has just one least member. Negative comparisons give no hits. Deterministic checks with unambiguous arithmetic become parsimonious formulas by requiring all gates to be correct. This proves smartness and the query bound. On success the known highest score forces the full table and least match in a final unambiguous computation. Section 1 then gives the exact count. Zero is immediate if there was no hit.

For deterministic postprocessing in small characteristic one need not read all bits of a permutation table from the oracle. At the winning score query the bits of $[\Gamma:\Gamma_0]$, which fit in $O(m(n))$ bits, and the bits of the elementary prescription images of the unique least match, also $O(m(n))$ bits. Recover the coset for this prescription by Sections 2–4. Its size times the index is the full projected size. In the descent formula the rational count is the projected size times an object-dependent factor. Indeed the scalar kernel of the corrected monomial equations has the same size in every nonempty fiber, and the passage from aligned fixed comparisons to all rational comparisons has the same ratio in each stable component by [geometric descent, Sections 4 and 7](../TensorStabilizersByFlagsAndWeights/Descent.md). This ratio and the scalar kernel use only the object data and the homogeneous determinant equations. Equivalently one may use the full projected size directly in that formula. This proves the last assertion.

The proof relies on the earlier geometric reduction. Arbitrary tensors can have large weight spaces, for which the linearity of the support on individual coordinates has no such justification.
