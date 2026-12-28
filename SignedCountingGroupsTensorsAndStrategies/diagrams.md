# Exact comparison of compressed tensors and infinite families of observations

How much of a partial tensor must one keep to decide every possible continuation? For finite additive data the answer is a *group* of residual functions. Its order gives a sharp budget at each cut, its defining relations can be recovered without expanding the tensor, and an external isomorphism forces every internal comparison on these groups.

## 1. Statements

A binary tree has one leaf for each **occurrence** of an input. At a leaf apply an additive map from its named input group to a state group. At a fork apply a biadditive map of the child groups to a state group. Apply an additive output map at the root. All groups are finite abelian in cyclic coordinates with binary orders, with maps given on generators. Alternatively use linear and bilinear maps on based spaces over an explicit finite field. The value is a multiadditive map $F$ to a named output $O$. Repeated names share a change of coordinates, with arguments still ranging independently. A sum means pointwise addition of outputs, and the trees in a sum can all be different.

**Theorem A (identity and reconstruction).** Fix any constant $b$.

1. Zero identity for a sum of at most $b$ trees is decidable in deterministic polynomial time. A failure has a deterministically recoverable tuple of input generators.
2. Given also any target binary tree on the occurrences, and a positive binary order budget at each node, one can either certify the impossibility of those budgets or represent the sum on the target tree with the smallest possible state orders simultaneously. This holds in the additive model. In the field model use dimensions with explicit size budgets. The comparison between two minimal realizations over a fixed tree, inducing the identity externally, is unique whenever their values agree.

Here and below tree size, all coordinate list lengths and all tables are charged. Total arity and the sizes of expanded tensors have no fixed bound. One may group any number of summands on each of $b$ topologies by direct sums.

**Theorem B (orbit comparison).** Take a polynomial list of pairs of maps with joint changes of the named external coordinates. In each pair one side has one tree and the other at most $b$ trees, in either orientation. The following conclusions use the signed comparison results specified in Section 4.

* Existence of an external isomorphism is in $\mathrm{SPP}$, over finite abelian groups and uniformly over finite fields of arbitrary binary characteristic. The field version allows simultaneous prescribed products of determinant powers, duals and Frobenius twists. In the additive version one can include finite ring and module structures and the determinant conditions on free $\mathbb Z/m$ vertices of the additive comparison theorem.
* The bound permits permutations of like-typed occurrences, even simultaneous restrictions by a supplied permutation group. Every bit of a preferred feasible permutation, its underlying subgroup code and the order of that projected group is available by exact signed sums on success, with a default on failure.
* If the characteristic is polynomially bounded in the input length, **both** sides may be sums of up to $b$ trees in the field case. This last assertion uses a separate argument.

For example, two tensor trains may order the sites differently, share a single unknown matrix at every site, and impose determinant one. Rank deficiencies and unused internal states cause no restriction. The permutations can move sites across the cuts used for evaluation. The comparison concerns the resulting tensors. No identification of the input trees or of their individual summands is requested.

**Theorem C (unbounded observations).** The exact signed bound also applies to simultaneous comparison of all outputs of finite typed linear tree representations, including cyclic systems with observations indexed by trees of unbounded depth. Section 5 specifies the model.

## 2. Residual groups and the sharp budget

For an occurrence subset $S$ write $D_S$ for the tensor product of its inputs over $\mathbb Z$ in the additive case and over $k$ in the field case. Use the base ring for the empty product. These potentially large objects are used only in the proof. Put

$$
 R_S(F)=\operatorname{im}\bigl(D_S\longrightarrow
       \operatorname{Hom}(D_{\bar S},O)\bigr),\qquad
       u\longmapsto (v\mapsto F(u,v)).
$$

For disjoint $S,T$ there is a well-defined biadditive map
$R_S\times R_T\to R_{S\cup T}$ induced by concatenation. A relation among rows at $S$ vanishes upon every completion, including every argument at $T$ followed by every remaining argument. The same holds at $T$. This proves descent in both variables without an exactness assumption on tensor products. Images of pairs of generators generate the parent. At a leaf use the defining map, and at the root include the resulting subgroup into $O$.

In any realization on a tree containing the cut $S$, the subgroup of the state generated by attainable values surjects onto $R_S$. Indeed each completion defines a homomorphism on the state, and collecting all these homomorphisms on the reachable subgroup gives exactly the residuals. Hence $|R_S|$ is a lower bound attained by the preceding realization at every cut at once. Equality forces the entire state to be reachable and its map to $R_S$ to be injective. This also proves the dimension statement.

Suppose external maps $g_i,h$ satisfy

$$
 G((g_i x_i)_i)=h F((x_i)_i).
$$

They transport $R_S(F)$ onto $R_S(G)$ by applying $h$ to outputs and precomposing on complementary arguments by the inverses of the corresponding $g_i$. This intertwines the leaf, fork and output maps. Every internal map is forced on generators by these identities. Conversely any such diagram isomorphism gives the displayed identity by composition. Thus on a common target tree the projection from diagram comparisons to external comparisons is a **bijection**, including on stabilizers. These statements continue to hold after a fixed relabelling.

## 3. Recovering the defining relations without expansion

For this section a leaf may read a symbol from a finite listed alphabet by an arbitrary table. Take input generators as symbols for the original problems. Identity testing on them suffices by multiadditivity. In this auxiliary model define rows by partial assignments of symbols and take their additive or linear span. The same descent and budget proofs work, by first using free inputs on the symbols. In the original model the resulting leaf maps respect all original relations by multiadditivity.

Write $Z_j$ for zero testing of a sum on at most $j$ tree shapes. For $Z_1$ propagate spans of attainable states upwards. At a fork use all pairs from generating lists, by biadditivity. Test the final span under the output homomorphism. Direct sums use the same symbol at a leaf in all components, and componentwise maps at each fork. Thus dependencies between summands are retained. For any $Z_j$ with a decision procedure one can find a nonzero assignment by fixing one symbol at a time and retesting, keeping the same tree shapes.

**Reconstruction using $Z_j$.** Let the source be a sum on $j$ shapes. Work up the *target* tree. Keep for each child a short list of actual assignments whose rows generate the child's full residual group. At a leaf the candidates are all symbols. At a fork take all concatenations of the two retained lists. The preceding descent proves that the candidate rows $r_1,\dots,r_s$ generate the required parent.

In the additive model put $m=\exp O$, obtainable by least common multiples. Work in $L=(\mathbb Z/m)^s$ and let $K$ be the kernel of the map sending the coordinate generators to the rows. For a trivial output all residuals vanish. Start with $L'=L$. For every generator $c$ of $L'$ test whether

$$
                 \sum_{i=1}^s c_i r_i=0
$$

as a function of all remaining symbols. This is a $Z_j$ test. Within each original shape take $s$ copies, fix the symbols of the partial assignments separately in those copies, leave the complementary symbols shared, and sum the scaled outputs. Fixed leaves may retain a singleton alphabet. No new shape is needed. When a test fails, find a complementary assignment $z$ witnessing failure. Intersect $L'$ with the kernel of the explicit homomorphism $c\mapsto\sum_i c_i r_i(z)$ into $O$. Restart the generator tests. The true kernel stays inside $L'$ and each failure at least halves its order. After at most $s\log_2 m$ failures the tests must certify $L'=K$.

Use the resulting quotient $L/K$ as the parent state, checking its order budget. Retain a generating sublist of candidate assignments by keeping a row exactly when it enlarges the generated subgroup. Its length is bounded by the binary length of the accepted order. Record the images of generators at leaves, the images of pairs of retained child generators at forks, and the actual outputs on root generators. These specify all maps by the descent proof. The order bound is checked before the list is used at the next fork. In the field case use $k^s$ and strict drops in dimension, with the same proof.

All additive calculations use integer linear equations and Smith coordinates with transformations, as in [Kannan and Bachem](https://doi.org/10.1137/0208040). In particular one can store the list of separating evaluations and recompute the kernel from their joint map, keeping coefficients of generators reduced modulo $m$. Quotient coordinates and expressions in selected generators follow from the same linear equations. Express each state afresh from its evaluated rows, reducing all table entries in its cyclic coordinates. This avoids iterating bounds on sizes of arbitrary change-of-basis matrices. Each assignment is a string with at most one symbol per original leaf.

**Induction to $Z_{j+1}$.** Separate one shape and call its negative $T$. Use its tree and its state orders as the target and budgets for reconstructing the other $j$ shapes. If a budget fails, equality with $T$ is impossible. Otherwise the reconstructed sum and $T$ are on the very same tree, so $Z_1$ decides equality. This gives $Z_{j+1}$ using polynomially many calls of polynomial size to $Z_j$. The recursion parameter is the number of shapes, independent of the number of leaves. For fixed $b$ this proves Theorem A, including reconstruction for $b$ shapes.

## 4. Passing from identities to orbits

First fix all occurrence labels. For each pair reconstruct both maps on the tree of its single-tree side, using the state budgets of that realization. A budget failure excludes comparison since the residual orders are invariant under external isomorphisms. Give each cut a fresh internal vertex and keep all external names shared as prescribed. Section 2 now reduces comparison to a single polynomial-size diagram with arrows of arity at most two. In particular, the reduction introduces no multiplicity of witnesses for an external map.

The signed inputs used here are the following results of *Exact signed counting for tensor and solvable group isomorphism*.

1. *Exact signed counting for tensor isomorphism* and *Form constraints, polynomial data and moving labels* cover the field diagrams. Each arrow is a tensor, with dual slots for arguments. Apply determinant constraints only where intended. A slot with a prescribed twisted or dual action keeps that action in its leaf map.
2. Theorem 1 of *Exact signed counts for tensors over finite rings and for groups of class two* covers the additive diagrams. Ring multiplication, unit and module actions can be kept as additional arrows. This handles comparisons of multilinear **maps** of modules. For a tensor on free finite modules one may equivalently take the associated multilinear map on the dual bases, forcing the dual changes by evaluation pairings. No identification of a general torsion module tensor with a multilinear form on duals is needed.
3. The permutation argument in *Group-structured witnesses and canonical coset representatives* applies after fixing a permissible labelling. For precision, allow a group on occurrence positions preserving the external names and their slot actions. Positions in different equations may be permuted in linked ways within their own equations. The projected set of successful permutations is empty or a coset by composition and inversion of genuine external comparisons. This holds even though the selected evaluation trees depend on the permutation. Apply the permutation selector to the fixed-permutation bit. Its chain sum selects the subgroup and a reduced representative. Each call to a signed bit uses a private witness, multiplying by that bit or its complement according to a guessed transcript. The first wrong guess contributes zero after summation. This uses a fixed number of nested verifier constructions.

For both sides given by bounded sums in polynomially bounded characteristic, membership of a proposed external comparison is deterministic by Theorem A. Absorb the proposed external maps in leaf and output tables, and test the difference. The accepted tuples form an empty set or a coset in the external matrix product. Theorem 1 of *Matrix cosets from tests on products of fields* supplies the bit, followed if needed by the same permutation step. This proves Theorem B. For two arbitrary bounded sums in unrestricted binary characteristic this argument gives the supplementary-generator and nonuniform versions of that matrix theorem. The single-tree hypothesis in the uniform unrestricted-characteristic conclusion matters.

**Actual comparisons and canonical outputs.** For the field reduction to a common tree, *Signed distributions for canonization and search* gives actual external comparisons in $\mathrm{FP}^{\mathrm{Mod}_\ell\mathrm P}$ for each fixed prime $\ell$. First obtain a feasible labelling by its exact bits, then project a diagram comparison. An exact bit is read modulo $\ell$ by replacing negative contributions with $\ell-1$ positive copies. For fixed occurrence labels, homogeneous determinant conditions and a common prescribed target tree with polynomial size budgets, one also obtains a compressed canonical form by canonizing the minimal diagram. Use a fixed coordinate order and the actual residual dimensions. Isomorphic inputs have identical formats and isomorphic diagrams, and evaluating the canonical diagram gives a tensor in the original orbit. This conclusion requires a common tree convention for the whole family. The pairwise choice of a comparison tree alone does not supply that convention.

## 5. A finite diagram for infinitely many tensor tests

Fix a finite typed signature of nullary, unary and binary operations. States $V_i$ at sorts $i$ are finite abelian groups or finite-dimensional spaces over the chosen field. Nullary symbols are constants or independent inputs from named external groups by additive maps. Unary operations are additive and binary operations biadditive. At any sort allow a list of additive readouts to named external groups. Recursion among sorts is unrestricted. Observations are the readouts of all finite well-typed terms, as functions of their independent external arguments. Compare two representations by common external changes on all these observations. State sizes of the two given realizations may differ.

First form the reachable subgroups $U_i$ generated by attainable values. Start with constants and images of input generators and close under all operations on generators until stable. Biadditivity proves correctness. Strict changes increase the sum of binary logarithms of subgroup orders by at least one. In the field case use the sum of dimensions. Next let $N_i$ be the intersection in $U_i$ of the kernels of all readouts at $i$. Refine the family simultaneously, retaining in each $N_i$ just the elements whose image under every unary continuation and every one-argument binary continuation with the other argument a reachable generator belongs to the corresponding current $N_j$. Intersect with the current subgroup at each step. Again there are only polynomially many strict changes.

The limit consists exactly of elements annihilated by every one-hole context ending in a readout. This follows by induction on context depth, since a sibling ranges over attainable terms spanning the reachable subgroup. Thus all arrows descend to $U_i/N_i$. A proposed external comparison preserving every observation induces a unique isomorphism of these quotients. Send each attainable term to its counterpart with the external inputs transformed, extending additively. A linear combination zero modulo $N_i$ vanishes in every context. Every target context with attainable siblings comes from a source context by invertibility of the external maps. Preservation of observations therefore sends the relation to zero modulo the target kernel. The inverse comparison proves invertibility. The induced maps intertwine every operation on generators and hence everywhere. Conversely, diagram isomorphisms preserve every observation by induction on terms. The same signed inputs of Section 4 prove Theorem C.

For instance a binary symbol may take a letter vector and a current state to a new state. With an initial constant and a final readout this compares the coefficient tensors of a noncommutative recognizable series at **every word length**, under one unknown alphabet change. Branching terms also allow two recursively generated states at a binary operation. A relation lost at the level of individual factors is retained whenever some context can detect it.

## 6. Boolean function isomorphism with input and output negations

**Corollary.** For Boolean functions given by exclusive-or sums on a fixed number of binary tree shapes over $\mathbb F_2$, equivalence under input negations, input permutations and output negation (NPN equivalence) is in $\mathrm{SPP}$. On success, every bit of a preferred comparison, a generating list for the full symmetry group and its order has an exact signed sum. Even the one-tree restriction is graph-isomorphism hard under polynomial-time many-one reductions.

Use the symbol-table convention of Section 3 at each variable, with symbols zero and one. Swapping two symbols effects an input negation, tree relabelling effects a variable permutation, and toggling a constant summand effects output negation. Hence membership of a proposed comparison is deterministic by Theorem A. The comparison transformations form a permutation group on $2n+2$ letters, with one pair per variable and a distinguished output pair. Apply the permutation coset selector of Section 4. This argument uses no general matrix-coset theorem.

For the lower bound send a simple graph on $n$ vertices to

$$
                      f(x)=\sum_{\{i,j\}\in E} x_i x_j
                      \quad\text{over }\mathbb F_2.
$$

Each summand is a product of one-variable tables, using constant one on unused variables. Direct sum puts them all on any single chosen tree with polynomial size. Input and output negations leave the quadratic part unchanged. The multilinear representative of a Boolean function is unique, by separating the restrictions at zero and one in each variable. Thus equivalence forces the permutation to preserve the edge set between graphs. The converse uses the permutation alone.

This also applies to an exclusive-or sum of a fixed number of structured deterministic decomposable negation normal forms with supplied binary variable trees. In each circuit every conjunction splits its two arguments onto opposite sides of a tree node and every disjunction has disjoint accepting sets. Over $\mathbb F_2$ use multiplication and addition respectively. Position each nonconstant gate at the lowest tree node covering its syntactic variables, simplifying variable-free subcircuits and gates with constant children first. Pass values up through unused siblings by multiplication with one. At each tree node keep a constant coordinate and all required gate and passed values. Products from opposite children are bilinear, and disjunctions at the node are linear combinations of these products and values passed up, so a topological traversal gives a single bilinear table. Leaves use literal tables. This proves the polynomial size assertion under the stated structural conditions.

## 7. Prior work and boundaries

The identity argument is related to [Gurjar, Korwar, Saxena and Thierauf on sums of read-once oblivious branching programs](https://doi.org/10.4230/LIPIcs.CCC.2015.323). For cut matrices and tree representations see [de Colnet and Szeider on factor rank](https://arxiv.org/abs/2611.10842) and [Quist and coauthors on structured circuits](https://arxiv.org/abs/2605.00106). Reachability and context quotients have close predecessors in [Kiefer, Marušić and Worrell on multiplicity tree automata](https://lmcs.episciences.org/3224). Here the finite additive relation test replaces dependence tests in vector spaces, and the external transporter is recovered by a unique lift to a small diagram. The signed consequences rely on the earlier proposed counting theorems. The deterministic reconstruction and the unique-lift arguments are independent of them. No priority claim is intended.

Nothing here bounds the recursion for an unrestricted number of unrelated tree shapes by a fixed polynomial. The independent occurrence convention is essential. Identifying arguments before evaluating a polynomial can erase multilinear coefficients. General cyclic tensor-network contractions also lie outside the stated tree and finite-term models.
