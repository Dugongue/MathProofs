# Graph comparison through mixed solvable radical layers

**Status.** Informal mathematical proofs. Building on [the earlier hidden chains](../GraphImprimitiveRadicals/README.md) and [local actions](../GraphLocalActions/README.md), the results give sufficient conditions for unambiguous isomorphism and nonisomorphism. They do not settle the unrestricted transitive solvable radical case.

Consider finite simple graphs $X$ on at least two vertices with imprimitive full group $G=\operatorname{Aut}(X)$ and transitive solvable radical. The input is just the graph. The radical, its generators, all actions on parts and all translations are unknown. The layer theorem imposes no numerical restriction on the vertex count, its prime divisors or valuations, the valency, the generator ranks of the normal prime cores, or the length of the tower. The hypotheses below concern how the true action can be separated into layers and what local maps those layers allow.

**Theorem.** For each fixed choice of rules below, on graphs satisfying the corresponding hypotheses the full automorphism group and its order have an unambiguous polynomial-time transducer. On pairs in the same promised domain one can output the whole isomorphism coset, including an empty answer, with exactly one successful path. Thus for the two answer verifiers the numbers of accepting paths are

| Pair in the domain | Isomorphism | Nonisomorphism |
| --- | ---: | ---: |
| Isomorphic | 1 | 0 |
| Nonisomorphic | 0 | 1 |

This gives promise $\mathsf{UP}\cap\mathsf{coUP}$, in particular promise $\mathsf{FewP}$. The comparison proof uses the original graph throughout, even when different blocks have dependent actions.

A separate [prime quotient theorem](Quotients.md) gives the same conclusions when invariant partitions into prime numbers of parts, retained by an intrinsic test, jointly separate the vertices and have polynomially many simultaneous independent subsets in their affine coordinates. In particular $O(\log n)$ such partitions suffice. The coordinates are recovered and compared without listing their possible orderings.

## 1. Hypotheses on a single true trajectory

Start with singleton parts. At any stage let $\Omega$ be the current parts, $L=G^\Omega$ the faithful image and $F=\operatorname{Fitt}(L)$ the product of its normal prime cores. Finish at one part. Otherwise require the following, evaluated on the **true group**. The optional terminal rule in Section 4 can stop before these requirements.

1. For every prime dividing $|\Omega|$ the procedure of [Inclusion, Section 1](Inclusion.md) can finish with proposal $J=L$. In detail, temporarily take elementary centers of successive normal cores for that prime, using the local tests below. Stop at a coprime degree or where the [patch tests](Patches.md) pass on all maximal invariant partitions of prime-power width for that prime. Zero temporary steps are allowed. Only the availability of the constructions matters on the true group.
2. Use an ordered list of relation families as in [Selection](Selection.md), for example the empty family for each prime in increasing order. For the first successful true pair require one of the hypotheses of its Theorem 3, and take the orbits and local translations of the selected elementary abelian subgroup. Alternatively prescribe one of the rules in [Criteria](Criteria.md) with its own hypotheses and output, or the initial-color construction of Selection, Section 4. This gives one permanent layer.
3. Require the [local comparison tests](Frames.md) for this permanent layer. Replace $\Omega$ by its new cells and repeat with the actual induced group. In particular no claim is made that the automorphism group of a quotient graph is the induced group.

The local tests admit full affine actions in bounded dimension, invariant flags with small actions on sections, and solvable comparisons of unrestricted order via the spanning set test. One simple sufficient condition is a complete flag on each local translation space obtained by successively spanning invariant color classes. Then every child action is contained in an affine line group. The temporary layers need only meet the stated local tests, with no selection requirement. The patch alternatives include direct tests using pair colors and a test using one Sylow subgroup of the whole partition kernel. There are at most $m/p^{v_p(m)}$ maximal systems at degree $m$ for prime $p$.

All rules, constants and orders of testing are fixed in advance. Use only equivariant data as specified in the lemmas. The choice of a selection rule can depend on previously recovered intrinsic data and the common first successful pair, never on a secret choice of case. Require the availability hypotheses for all input numberings and the stated deterministic implementations. Coordinate choices used just to represent a coset need no invariance. All examples use fixed rules.

**Transitive Fitting variant.** If the initial Fitting subgroup is transitive, one may replace requirement 1 throughout by the complete temporary tower of [Inclusion, Section 2](Inclusion.md) passing the local tests at each true stage. This avoids every patch test.

**Single tower corollary.** Suppose the transitive initial Fitting subgroup is regular or is a Hall subgroup. Require only that its complete temporary tower passes the local tests. In either of these two separate promises no permanent selection or patch hypothesis is needed. The Hall case is [Inclusion, Section 3](Inclusion.md). In the regular case require the proposed transitive Fitting subgroup to be regular as well. The same normalizer test forces it to contain the true one. Both have order the vertex count, so they agree. Every graph automorphism now respects the temporary tower and the containment test proves fullness. In particular the corollary applies if all the elementary centers encountered in that tower have prime order.

See [Examples](Examples.md) for arbitrary mixed depths with linear generator rank, shared rotations on many cells, and an irreducible section of unbounded dimension inside an imprimitive action.

## 2. Fullness from a proposed subgroup

Guess a single fixed-format word for a subgroup $H$ of the symmetric group. For each successive pointwise prefix stabilizer and each possible image of the next vertex store the lexicographically first permutation in that stabilizer realizing the image, or a unique missing marker. Use fixed-width fields, requiring all unused bits to be zero. These permutations generate by successive cancellation. Recover the generated group, recompute the word and require equality. To minimize in a coset, prescribe images in order using stabilizers and orbit traversal to retain the first feasible choice. Thus each subgroup has exactly one word, of $O(n^3\log n)$ bits for $n$ vertices.

Check $H\le G$ on generators, and transitivity of $\operatorname{Rad}(H)$ by permutation group algorithms. Use [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282) and [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) as detailed in the lemmas. At each stage take $J=H^\Omega$ and $T=\operatorname{Fitt}(J)$. Run the designated inclusion procedure. Perform the designated selection with $T$, including any required proposal tests. Check that the layer is nontrivial, is preserved with its translation groups by $J$ and passes the local tests. Store its comparison data and proceed. Reject any failure.

Inductively each retained permanent layer is the true one. Indeed on a true prefix $J\le L$, and the inclusion argument forces $F\le J$, using graph lifts through all previous layers. Then
$$
              F\le T,\qquad
              E_T(p)=C_{E_F(p)}(T_p)
$$
for the elementary centers of the Sylow subgroups of $T$ and $F$. Hence the first successful relation test agrees. The prescribed selection lemma proves equality of cells and local translations, even if the selected global subgroups differ. The true construction is transported by every graph comparison, so the [lifting lemma](Lifting.md) covers all graph automorphisms on this longer prefix. This proves the induction without assuming that a partition intrinsic to the proposal alone is true.

At a singleton perform a **final containment test**. Compute the full subgroup of tree maps preserving adjacency by lifting with the top point fixed. Require its generators to lie in $H$. By the induction this group is $G$, proving $H=G$. Conversely the true group passes by hypothesis. This proves uniqueness. In the single tower corollary use the complete temporary test instead as explained above.

## 3. Comparison

Recover both groups and towers separately, even for graphs of different orders. Return emptiness for unequal orders or incompatible intrinsic layer data. In comparing data check only quantities preserved by every graph comparison, such as widths and selected prime labels. For matching towers prescribe the singleton correspondence and apply the lifting lemma to the two original graphs. Every graph isomorphism is covered by transport of the true data and every returned permutation is a graph isomorphism by the adjacency test. Output emptiness or one deterministic representative with the full source group. A nonempty answer has exactly $|\operatorname{Aut}(X)|$ maps but still just one successful computation. Selecting the appropriate output bit gives the table above.

## 4. Optional terminal interface

A fixed equivariant stopping rule using the original graph and the current intrinsic parts can specify a simple graph $Y$ on those parts when there are at least two of them. For example take a graph defined by a prescribed set of cross-edge counts. Require on a true stop that $K=\operatorname{Aut}(Y)$ be primitive and $[K:L]\le n^c$ for the order $n$ of the original graph. Here use the separate [primitive comparison theorem](../GraphPrimitiveActions/README.md) as an interface, including its exact UP domain check and unique full group and comparison outputs. The other results here are independent of this interface.

Require this domain check and $J\le K$ with $[K:J]\le n^c$. Enumerate cosets $sJ$ by left multiplication by generators of $K$, testing equality by membership in $J$. For each $s$ lift the fixed permutation through the previous layers. For every nonempty answer require its representative **and** its source difference generators to lie in $H$. Every actual top action is $sj$ for $j\in J$. Cancelling $j$ by a lift in $H$ reduces a true automorphism to one of the tested lifts. Thus success still forces equality and the true group still passes.

For comparison, incompatible stopping decisions exclude isomorphism by equivariance. If both stop, use the unique primitive comparison output. For a nonempty top comparison $fK$ try every $fs$ for the source cosets above and lift. Since the recovered source group is full, cancellation again proves completeness up to right multiplication by this source group. Return any successful representative with that group or emptiness if there is none. Only prescribed interface calls are made. No terminal alternative is guessed.

## 5. Time and logical scope

Use $n\ge2$ for the maximum input order. For explicit polynomial accounting fix $c\ge2$ as in the lemmas. Let $u$ bound the absolute list exponents of the optional solvable overgroup construction in Patches. Take a fixed integer $d\ge 4+2c+u+cu$ large enough that $O(n^d)$ bounds each of the following.

* All deterministic preprocessing and local tests for a single stage or temporary step, including the generation of all patch lists there, before calling the lifting lemma.
* The local work at one recursion node of lifting, including group operations and merging, and the preliminary construction of local data. This excludes recursive calls.
* The word checks and each optional primitive call on a path, including its witness length.

These are polynomial bounds by the explicit list and recursion proofs and the cited permutation group algorithms. They allow the choice of arities and color rules to be fixed separately. For example the total patch list at one prime and step has at most $n(1+n^{c+u+cu})n^c$ entries. There are at most $\log_2 n$ permanent layers, as many distinct primes per stage and at most $1+\log_2 n$ temporary positions per prime. All these loops are successive. There are $O(n^{d+4})$ lifting calls even allowing the terminal interface. With $O(n^{4c+14})$ recursion nodes per lift a bound per computation path, including both inputs and comparison, is
$$
                          O(n^{4c+2d+20}).
$$
The exponent is stated in terms of the polynomial costs of the chosen subroutines. Enforce the list limits and a fixed polynomial clock on all words, rejecting malformed inputs and failed checks. The only nondeterminism is the one word per graph and any required unique interface outputs. The numbers of internal trials at different layers do not multiply the accepting count.

The general statements are **promise results**. Outside the stated hypotheses a passing proposed group has no general uniqueness guarantee. No ordinary recognition theorem for this structural domain follows. On any separately polynomial-time recognizable subclass, intersecting the two verifiers with the domain check gives ordinary UP languages for both in-domain outcomes. The ordinary language of isomorphic pairs in such a subclass is also in coUP by accepting out-of-domain inputs deterministically in its complement. The first family in Examples has such a domain check.
