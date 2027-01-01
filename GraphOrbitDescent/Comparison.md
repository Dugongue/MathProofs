# Rational vectors, families of subsets and rigid comparison

Use $\mathcal C_h(t)$ and the bound $F_h(t,L)$ of [String](String.md), in particular fixed Fitting height $h$ for the specified solvable normal subgroup and quotient in $\widehat\Gamma_t$. We use the simultaneous induction on strings, affine points and tables completed in [Tables](Tables.md). The same preprint dependencies apply.

**Theorem 1.** For a permutation quotient $G\in\mathcal C_h(t)$ and any rational representation specified by generator matrices, complete transport of a vector takes time $F_h(t,L)$. So does complete transport of an explicit family of such vectors, allowing colors and binary multiplicities. In particular this holds for arbitrary explicit subset families on any supplied permutation domain, by using incidence vectors.

There is no bound on the exponents of the nilpotent factors and no permutation-source condition on the representation. The size includes all written data. A complete transporter gives emptiness or one representative and generators for the source stabilizer on the cover. We write matrices acting on the left in the linear arguments, using inversion to convert to right actions as needed.

## 1. Proof of Theorem 1

Use induction on $h$ for single vectors. At height zero apply [Sets, Section 1](../GraphOrbitExtensions/Sets.md). The modular step works for permutation quotients by [Ye, Proposition 23.3](https://hexagonmath.org/pdf/2701.00751v1), taking primes larger than the degree of the permutation cover that avoid generator and vector denominators. The matrices descend modulo these primes, including the relations killing the denominator. The height argument there applies also on an unfaithful representation. In particular all group matrices have polynomial bit lengths by the nondegenerate trace pairing on their span. This bound also applies to all intermediate words when evaluating actions on new generators.

Let $h\ge1$ and let $P$ be the bottom nilpotent normal term, so $G/P\in\mathcal C_{h-1}(t)$. Apply the decomposition of [AllSets, Lemma 3](../GraphOrbitExtensions/AllSets.md) to $P$ in the dimension $D$ of the rational representation. Dimension zero is trivial. Here one uses **all** of $P$, without a Hall hypothesis.

We recall the points of the lemma needed for this use. In each space $W$ take the image of its stabilizer $P_W$ in $P$. In class at least three split by the penultimate nontrivial lower central term, a nonscalar characteristic abelian subgroup. In smaller class split by the commutator subgroup if nonscalar, and otherwise by the center if nonscalar. Simultaneous eigenspaces are permuted by the acting group, and the terminal images have class at most two and scalar center. The central order is at most $2D^2$ by the degree of a primitive scalar eigenvalue. Noncentral matrices have trace zero since some conjugate is a distinct scalar multiple. The different central cosets therefore have linearly independent matrix representatives, so
$$
                          |P_W^W|\le 2D^4
$$
at every terminal $W$. Each path is specified by rational matrices and eigenvalues generating one cyclotomic field. Distinct field embeddings give disjoint simultaneous eigenvalue lists with solution spaces in direct sum, so this field has degree at most $D$. The field is unchanged on a transported path. The cited proof computes the spaces and projections along the direct sum in polynomial bit time. It uses nilpotence and normality alone and all the subgroup operations take place equally on a quotient presentation.

Use the terminal spaces as rows. For either input vector put its direct sum component in each row, including zeros. This assignment determines the vector and is equivariant. Each named component has at most $2D^5$ translates under $P$, by the image bound and the number of rows. Traverse these orbits.

For the pairwise comparisons needed in [Tables, Lemma 2](Tables.md), move one named space to the other if possible. After pulling back, the group on the source space $W$ to use is
$$
                  D_W=G_W/R_W,\qquad
                  R_W=\ker(P_W\longrightarrow\operatorname{GL}(W)).
$$
Here $R_W$ is normal in $G_W$, and can be computed by traversal of the polynomially many image matrices and lifting the identity stabilizer. The subgroup $P_W/R_W$ is nilpotent of polynomial order and the quotient by it embeds in $G/P$.

Use [Tables, Lemma 1](Tables.md) and handle its polynomially many cosets by the induction hypothesis. On $W$ restrict scalars from its cyclotomic field to $\mathbb Q$. This gives dimension at most $D^2$, with action matrices computed in a power basis from the original matrices and a basis for $W$. Unlike the entire ambient representation, this representation kills $R_W$. The bit bounds follow from polynomial-size rational linear algebra as in AllSets. Combine the successful cosets and lift the answer. We now have all pairwise maps, so [Tables, Lemma 2](Tables.md) returns the full transporter of the assignment by $S_h$ and $T_{h-1}$. This proves the induction with polynomially many calls on polynomial-size data per level.

For families use [AllSets, Lemma 2](../GraphOrbitExtensions/AllSets.md) with this vector algorithm. The current subgroups all inherit the series. In brief, one appends a constant coordinate to each vector and compares even tensor moments by doubling. Positive multiplicities let one recover the span of the previous powers from a flattening. Therefore each new comparison needs at most the fourth tensor power of a space of dimension the support size. Gram products are powers of the original rational dot products. The height bound controls the bit lengths, and interpolation at the union of the supports proves sufficiency. This proves Theorem 1. $\square$

## 2. Several possible retained sets and repeated small splits

Let $X$ be a graph on $n$ vertices. Named vertex and arc colors are allowed. Fix $h,k$ and a polynomial-time computable integer $t=t(n)\ge 5$ with $\log^2(t+2)=O(\log(n+2))$. Suppose an invariant polynomial-time rule supplies a nonempty polynomial-size **family** of retained sets $R\subseteq V(X)$. A comparison need only transport this family as a whole. For instance one may use all one-vertex deletions, or a set of vertex classes whose names are themselves interchangeable.

Assume that the full groups and complete comparisons of the induced structures on the listed sets are obtainable in unambiguous polynomial time on the class under discussion. Deterministic algorithms are included. Require all those groups to belong to $\mathcal C_h(t)$. We give a further test after choosing one listed set $R$ and an ordered tuple of at most $k$ additional vertices.

Distinguish the vertices of $R$ individually as seed names, allowing the full group of the retained structure on those names. Give each additional vertex its own fixed name. The remaining initial names are the original color classes outside the seeds. Retain original colors and sizes and distinguish all roles. Throughout the test keep the group $U$ of all maps on the names so far which satisfy the recorded conditions. The following two operations update the names.

1. Apply ordinary color refinement using the old name and the neighbor counts to old classes by arc colors and direction. Impose matching of the resulting descriptions and sizes, giving the induced action on new names. Continue until stable.
2. Form $F_h(U)$, the $h$-th term of the upper Fitting series, with $F_0(U)=1$. For each nonsingleton current class of size at most $t$ whose **name** is fixed by $F_h(U)$, split it into separate singleton names with all bijections allowed within matched classes. Keep the old names. Return to refinement if there was a split.

The test succeeds if the final classes are singletons. A choice of $R$ and additional vertices can be found by enumeration. Color refinement without any small splits is sufficient whenever it already reaches discreteness.

**Theorem 2.** If at least one trial succeeds on each input, recovery of the full graph group and the entire comparison coset, including emptiness, is unambiguous polynomial time. Thus comparison, including comparison of rigid graphs satisfying these conditions, belongs to promise $\mathsf{UP}\cap\mathsf{coUP}$.

**Proof.** Use the induced-graph procedures in a deterministic order. Choose one successful source trial by the first success in an enumeration. For a pair try all listed target sets and all matching ordered additional tuples, also in a fixed order. Start with the complete comparison coset on the retained graphs and with the given pin images. For self-comparison the target choices must likewise include all possible images of the selected source data.

In a refinement step describe a new name by its old name, counts and size. Encode old names as positions and count digits by positions indexed by old names, directions, colors and bit numbers. Use further fixed positions for sizes. The sets of marked positions distinguish all new classes. Impose matching of the family by Theorem 1, retaining previous actions and adjoining the uniquely implied actions on new names by lookup. The group becomes isomorphic to a subgroup of the old one.

In a split step the selected classes are invariant as a collection under the current group. Indeed $F_h(U)$ is characteristic. Their size and selection agree under any comparison of the preceding name data, since the full groups of those data are conjugated. To see this inductively, at the start we have all comparisons on the seeds and old colors. Each refinement required exactly that the recorded descriptions match. Each split takes all extensions inside matched classes. Thus each stage retains precisely the comparisons of the data constructed so far. Reject mismatched trials.

For a split, choose coordinates in each class and lift previous maps by preserving coordinates. Include independent permutations inside each split class. The new source group has normal subgroup given by the coordinate-preserving lift of $F_h(U)$, since this lift fixes every split class pointwise in the new coordinates and hence commutes with the independent permutations. Its quotient is an extension of $U/F_h(U)$ by the product of independent symmetric groups of degrees at most $t$. This quotient belongs to $\widehat\Gamma_t$, so the group remains in $\mathcal C_h(t)$ with no increase in $h$, even for repeated splits.

At discreteness use string transport on vertices and ordered pairs to impose all original relations. Project to the vertex maps. Every genuine graph comparison takes the chosen seed data to some trial and survives that trial. Conversely all returned maps preserve the graph. Thus the union over the trials is the entire comparison coset, computed from one successful representative, all constituent stabilizers and the differences of representatives in the nonempty case. The number of rounds, names, calls and trials is polynomial. The initial unambiguous recoveries and comparisons are the only nondeterministic steps. $\square$

**An ordinary language version.** In simple graphs require every listed induced graph to have at least two vertices and to be vertex-primitive. Strengthen the group test by requiring that each composition factor of its full group modulo its $h$-th Fitting term have order at most $t$. This test is deterministic after group recovery and implies the required top condition by regular actions. Use [primitive action recovery and recognition](../GraphPrimitiveActions/README.md) on every listed graph. Membership in the class, isomorphic pairs within it and nonisomorphic pairs within it now all have ordinary $\mathsf{UP}$ verifiers. Indeed a failed primitive requirement has no successful recognition transcript, and once all these requirements pass, all remaining tests use exact groups and deterministic computations or the unambiguous comparison procedure on recognized inputs. No recognition of nonprimitivity is required.

## 3. A rigid example requiring two layers on the retained set

Let $r>5$ be prime. Take $r$ blocks of size five. Inside each put a directed cycle of length five, with coordinates modulo five. Give a second arc color to every arc from a block to the next block in a directed cycle of the blocks. Call these vertices the retained set, with a distinct vertex color. Its full group is
$$
                         C_5^r\rtimes C_r .
$$
Indeed the first arc color identifies the blocks with their independent rotations, and the second fixes the cyclic order up to rotation. Its groups and comparisons are obtained by tracing cycles.

The displayed group has Fitting height two. No nilpotent normal subgroup projects onto $C_r$. If it did, one of its elements of order $r$ would permute the coordinates by a nonidentity shift. Its commutators with the base would include differences of distinct coordinate vectors lying in the normal subgroup. These elements of order five would have to commute with the shift by nilpotence, which they do not. Thus with $t<r$ a normal nilpotent subgroup cannot give a quotient in $\widehat\Gamma_t$.

In each block consider a second cycle, now undirected, with cyclic sequence $(0,1,2,4,3)$ except in one block where the sequence is $(0,2,4,3,1)$. Introduce one new vertex for every edge of these second cycles, joined to its two endpoints. Give all new vertices one common new color. The second cycles have respectively three and two edges whose endpoints are consecutive in the original directed cycle in either direction. Thus the exceptional block is fixed, forcing all blocks fixed. No nonidentity rotation within a block preserves its second cycle, since any invariant five-edge set under a nonidentity rotation consists entirely of edges of one cyclic distance. The graph is rigid because the added vertices then have distinct fixed neighborhoods.

Ordinary refinement from the two colors alone is stable. Distinct neighborhoods make the test of Theorem 2 succeed immediately after individualizing the retained set. Here $n=10r$, so every $t$ in the stated range satisfies $t<r$ for all sufficiently large $r$. This distinguishes the structural hypotheses for this retained set. It is not a claim of a lower bound for comparing the graphs.
