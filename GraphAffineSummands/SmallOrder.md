# Listing every permuted direct sum

Let $J\le\mathrm{GL}(V)$ be given on generators, where $V=\mathbb F_p^d$ and $n=p^d$. A system is an unordered direct sum decomposition into nonzero subspaces permuted by $J$, including the one-summand system. Below, polynomial time includes the generator input length and $n$ at value. In graph applications $n$ is the number of vertices.

**Theorem 1.** If $J$ is irreducible, all its systems can be listed deterministically in polynomial time. There are at most
$$
               \frac{p^d-1}{p-1}\,d^{\lfloor\log_2 d\rfloor}
$$
systems. No bound on the order of $J$, the orders of its simple sections, or the number of summands is required.

For related matrix group algorithms see Holt, Leedham-Green, O'Brien and Rees, *Testing matrix groups for primitivity*, and the discussion of the MinBlocks algorithm in [O'Brien's survey](https://www.math.auckland.ac.nz/~obrien/research/survey.pdf#page=10). We give the argument for exhaustive enumeration in the explicit vector domain.

## 1. The finest system for a vector

Choose one nonzero vector $v$ on each line in turn. Compute the orbit $Y=Jv$ by traversing generator edges. Its span is $V$ by irreducibility. Take a basis $B\subseteq Y$. Join two basis elements when both have nonzero coefficient in some member of $Y$. For each connected component take the span of its basis elements. These spaces are in direct sum, and each member of $Y$ belongs to one of them since its support is a clique.

This is the unique finest direct sum in which every member of $Y$ lies in one summand. Indeed in any such decomposition the basis vectors split among the summands. The vectors in each summand span that summand by directness and total span. Thus the support of each member of $Y$ is entirely in a single summand and no edge of the basis graph can cross the decomposition. This also proves independence from the choice of basis. Equivalently these spaces are the spans of the connected components of the vector matroid of the orbit.

Consequently $J$ permutes this finest system, since it preserves $Y$. It acts transitively on the summands, as the sum on any proper nonempty orbit would contradict irreducibility. If a desired system has $v$ in one of its summands then every member of $Y$ lies in a summand as well. Thus this system is obtained by grouping the finest summands according to an invariant partition. Conversely every such grouping gives a system. Each desired system occurs for at least one tried line.

One can test irreducibility itself by spanning the orbit of every nonzero vector. On a given system the induced stabilizer of each summand is irreducible, since a proper nonzero invariant subspace would transport to a proper invariant direct sum. A permuted decomposition for a summand stabilizer likewise transports to a refinement. In particular the induced groups for a maximum-length system are linearly primitive.

## 2. Counting and enumeration

For a transitive permutation group on $t$ letters, fix a letter $i$. Starting from equality, adjoin a pair $(i,j)$ and close under equivalence and the given generators, repeating this process at most $\lfloor\log_2 t\rfloor$ times. Every invariant partition is obtained. Until the target is reached, choose $j$ in the target class of $i$ outside the current class. The closure remains inside the target, and the common class size at least doubles. If the class at $i$ agrees with the target then so do all its translates. Pad with $j=i$ to reach the stated length.

The number of trials is at most $t^{\lfloor\log_2 t\rfloor}$. Apply this to the finest summands, with $t\le d$. This proves the bound of Theorem 1. The work is polynomial since $d^{O(\log(d+1))}=2^{O(d)}$ and all orbit, span and closure operations have polynomial cost per trial. Remove duplicates by ordinary reduced bases and sorting. In particular the maximum system length, all attained lengths and all individual summands are available by the same procedure. A proposed larger linear group containing $J$ can only have systems from this list, since each of its systems is also $J$-invariant. $\square$

## 3. A graph application using rank-one changes

**Theorem 2.** Consider finite simple graphs, allowing named vertex colors. Let $\mathcal R$ consist of graphs with primitive affine full group $V\rtimes K$ on $n=p^d$ vertices such that some $g\in K$ satisfies
$$
                       \operatorname{rank}_{\mathbb F_p}(g-I)=1.
$$
Then membership in $\mathcal R$ and both comparison languages on $\mathcal R\times\mathcal R$ are ordinary $\mathsf{UP}$ languages. The full group and the comparison coset, including emptiness, can be recovered on exactly these domains with unique successful transcripts. This result uses no string isomorphism manuscript. The number and dimensions of the summands are unrestricted.

Guess unique subgroup tables for a proposed primitive affine subgroup and its regular elementary abelian translations, testing primitivity, normality and preservation of the input as in [Large, Section 1](../GraphPrimePowerActions/Large.md). In the proposed coordinates the subgroup has irreducible point stabilizer $J$. Apply [Recognition, Section 2](../GraphPrimePowerActions/Recognition.md) to exclude non-affine full groups, using Theorem 1 to supply **every** $J$-system, including length one. More explicitly, reject if a transposition acting independently on any coordinate preserves the graph but lies outside the proposal, trying all coordinate permutations in size $27$ as well. The cited proof only needs completeness of the system list. The full group is then primitive affine. Its regular elementary abelian translations equal the proposed translations by the fixed-point and intersection argument of Large, Section 1. All remaining steps are deterministic.

With a fixed origin enumerate all nonidentity invertible maps $I+uv^{\mathsf T}$ in these coordinates and keep those preserving the graph. This takes at most $n^2$ trials and gives all rank-one changes in the **true** point stabilizer $K$. Require a nonempty answer. Let $N$ be the group they generate. It is normal in $K$ by invariance of rank under conjugation.

The $N$-module $V$ is completely reducible. Translates under $K$ of a simple $N$-submodule span the whole space by irreducibility of $K$. Therefore $K$ permutes the isotypic components transitively. Compute these components deterministically by the finite algebra decomposition of [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) on the matrix span of $N$, formed by linear closure under the generators. The dependence polynomial in $p$ is allowed. The radical of this algebra is zero by faithful semisimplicity. Its primitive central idempotents give the components.

A rank-one generator acts nontrivially on exactly one component, by addition of ranks. On a component of multiplicity $a$ its rank distance from the identity is divisible by $a$, since the copies are equivalent. Thus all multiplicities are one by transitivity. Write the components as $W_1,\ldots,W_t$ with common dimension $e=d/t$. We have
$$
              N=N_1\times\cdots\times N_t
$$
acting independently, each $N_i$ irreducible on $W_i$ and generated by rank-one changes. Independence follows from the individual supports of the generators. The groups are linearly conjugate by transitivity of $K$ on the components. The following lemma handles the local comparisons.

## 4. Comparing the local actions

**Lemma.** Given irreducible groups $L,L'\le\mathrm{GL}_e(p)$ generated by rank-one changes, a list covering every linear conjugator from $L$ to $L'$ modulo right multiplication by $L$ can be constructed in time $p^{O(e)}$ up to polynomial input costs. The list has length $p^{O(e)}$ and may be filtered to actual conjugators.

**Proof.** Use Theorem 1 to distinguish linearly primitive and imprimitive cases. Reject a mismatch. If both are primitive, compare their orders by stabilizer chains on the vector domains. For equal orders at most $(p^e)^C$ use [Small, Section 4](../GraphPrimePowerActions/Small.md), with the constant $C$ large enough for [Large, Sections 1–4](../GraphPrimePowerActions/Large.md). Above that threshold extract the distinguished normal quasisimple layers by Large, Section 2. A conjugator must match the unique layers, and Large, Sections 3–4 gives all the needed representatives modulo the source layer. Since that layer lies in $L$, testing the representatives for conjugation of the original groups suffices.

Otherwise choose a nontrivial system of $L$. Any generator moving a summand $W$ to a different one has $g-I$ injective on $W$, because $W\cap gW=0$. Some generator moves a summand by transitivity, so the system consists of lines. In a cycle of length $j$ on these lines the fixed space has dimension at most one, since one coordinate determines the others. Thus a rank-one change induces either the identity or a single transposition on the lines. A transitive permutation group generated by transpositions is the full symmetric group, as the graph of the generating transpositions is connected.

Try every target line system from Theorem 1. For each fix an arbitrary bijection of the two sets of lines. Any conjugator taking the source system to this target system realizes the fixed bijection after precomposition by a suitable member of $L$. With that bijection fixed, at most $(p-1)^e$ choices of line scalars remain. Verify each candidate by generator membership in both directions. This proves the lemma. $\square$

**Assembly.** For self-comparison and for two recovered graphs check matching degrees, constant vertex colors and component dimensions. A comparison can be adjusted by a translation to send the chosen origin to the chosen origin, and then is linear since it conjugates the regular translation groups. It must conjugate the respective groups $N$ and match their isotypic components. Identify each component on either side with its own first component by one successful conjugator from the lemma. These identifications need not come from graph automorphisms.

In the resulting coordinates the same list from the lemma suffices between every source and target component. Try one representative for each source component. The product of list lengths is $(p^{O(e)})^t=n^{O(1)}$. For each choice use the binary hypergraph comparison of [Monomial, Sections 1–2](Monomial.md) to find the entire set of successful component permutations. Explicitly, adjacency after translation is a Boolean function of a difference vector. After applying the chosen local maps, each entry of that vector is a letter on $p^e$ symbols. Encode the letters in $\lceil\log_2(p^e)\rceil$ bits and the accepted words as hyperedges on paired bit positions grouped by components. The cited construction enforces the grouping, retains the bit positions and uses $O(t\log(p^e))=O(\log n)$ vertices. [Luks's single-exponential hypergraph algorithm](https://doi.org/10.1145/301250.301427) and constrained comparisons recover a representative and stabilizer generators for the component permutations in polynomial time.

No actual comparison is lost. Every omitted right multiplier on a source component extends independently to an element of the true source group by the direct product assertion. Thus multiplying by these elements does not affect success. In self-comparison adjoin $N$ and the translations to the successful representatives and stabilizers, taking the generated group. This gives exactly the full group. Require equality with the proposed group. The genuine tables pass, and any passing tables are forced to be those tables. For two inputs any successful representative gives the entire coset by the recovered source group, while exhaustion proves emptiness. Using the unique member certificates in input order gives the two ordinary comparison languages. This proves Theorem 2. $\square$

