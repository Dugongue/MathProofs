# Hidden letter types in infinite tree behavior over residue rings

Let $R=\mathbb Z/p^a\mathbb Z$ for a prime $p$ and $a\ge1$. Consider a ranked tree alphabet with fixed nullary, unary and binary symbols and an additional set $I$ of movable nullary symbols, called letters. A weighted bottom-up automaton gives vectors for constants, linear and bilinear maps for unary and binary symbols and a linear observation. Thus it defines an $R$-valued function $A$ on all finite ground trees. State modules in presentations are finite free. Permute the letters simultaneously at every occurrence, optionally respecting colors.

**Theorem.** Suppose there is a function $L$ on trees such that

1. $L$ factors through a replacement of letters by at most $b$ types, independently at each leaf.
2. The graph joining distinct letters that occur together in any tree with $A(T)\ne L(T)$ excludes $K_h$ as a minor.

With common bounds, deterministic canonization of the observed behavior under alphabet permutations takes
$$ f(b,h) N^{O(1)} $$
bit time for explicit length $N$, including the modulus in binary. One obtains a witnessing order, generators for the full alphabet automorphism group of the behavior, and a canonical realizing automaton with minimum free state rank.

The number of states, tree height, ring size and number of fixed symbols are outside the parameter. There is no assumption that $L$ is recognizable. In particular the result applies to a low-type background with arbitrary recognizable corrections supported on trees over individual cliques of a planar graph on the letters. Unary chains coded by binary nodes with a letter child also allow words of unbounded length.

The proof combines [pair prediction on words](../SparseSeriesCanonization/README.md) with [canonical residue-ring realizations, Theorem 2](../ResidueRingTreeRealizations/README.md). The key change is to predict **identities of functions**, using no additive representation of the hidden types over the observation ring.

## 1. Finite tests for marked functions

For an ordered alphabet we use the cited residue-ring theorem for polynomial-time canonical realization and hence equality of behaviors. Its hypotheses apply to the displayed linear and bilinear arrays, with one state sort and a scalar observation. We use it also after the following elementary operations.

Replace selected letters by constants, restrict the available letters, or mark a bounded number of leaf positions with fresh nullary symbols. To evaluate a specified function only on trees with each named mark occurring exactly once, keep a direct sum of state copies indexed by subsets of marks already used. At a node combine components with disjoint sets into the component for their union, omitting overlapping pairs. Place each marked leaf's assigned vector in the corresponding singleton component. Evaluate only the full-set component. By induction this gives zero on every invalid tree and the intended value on valid ones. The same construction works with finitely many possible letter choices for each mark, requiring each mark kind exactly once. All uses have at most three kinds.

For $i,j\in I$ write $A_{ij}$ for the function on trees with two distinct named holes filled by $i$ and $j$, respectively. Ordinary letters remain unrestricted. The two holes can be anywhere in the tree. Equality of any two of the resulting functions is decidable as above. Keep one index for every distinct observed function, including the zero function if observed.

## 2. Predicting whole functions by binary coordinates

Use a binary vector space with one coordinate per distinct observed function and $|I|^2$ further coordinates. Replace each $A_{ij}$ by its unit vector. This array is defined up to a coordinate permutation, even when the argument letters in the functions are permuted. In the analysis only, assign different spare coordinates to all distinct unobserved $L_{ij}$, using the observed coordinates whenever possible.

Pair a distinguished scalar at site $i$ with a copy of the coordinate dual at site $j$ by this vector, reflect symmetrically and take zeros on the other parts. The hidden rectangle has at most $b$ different rows since replacing the first hole by a letter of the same type preserves the entire ideal function. Thus the hidden symmetric rank is at most $2b$. Disagreement at distinct sites implies a tree error containing them both. Apply [intrinsic block recovery](../IntrinsicBlockRecovery/README.md) with rank $2b$, no corruptions and degeneracy $2^h$ (increase $b,h$ to at least one and two respectively). The density argument for this bound is in [rational array canonization](../RationalSparseCanonization/README.md).

Read the predicted rectangle. Decode each unit vector of an observed coordinate as its function, every other vector as the zero function. In particular a spare coordinate never needs an interpretation. Denote the result by $M_{ij}$. This decoding commutes with permutations of observed coordinates. Equivariance of block recovery makes the whole prediction intrinsic.

There is one subtlety. A priori, agreement on the good square might involve a spare vector for an unobserved ideal function. In fact every predicted vector has zero spare part when $|I|\ge2$. Indeed the entire general linear group on the spare summand fixes the data and must fix each output vector, and the only common fixed vector there is zero by elementary shears. Therefore there exists $X$ of size at most the recovery bound $B=B(2b,0,2^h)$ such that
$$ M_{ij}=L_{ij}\quad (i,j\notin X) $$
as functions of all remaining leaves. For fewer than two letters use ordered canonization directly. Seven times the last scale in the recovery proof suffices for $B$.

## 3. Enforcing bounded types on all leaves

Treat the prediction as a function on trees with ordinary letters and two tagged copies of the letters, requiring exactly one occurrence of each tag. For tagged values $i,j$ use $M_{ij}$ on the remaining context, returning zero on malformed trees. For $Y\subseteq I$ define $M^Y$ by zeroing pairs for which $i$ or $j$ belongs to $Y$. Ordinary letters are unaffected.

Say two letters have the same profile if in every singly variable leaf of this function they can replace one another, using the same choice of ordinary or tagged status at that leaf. This is an equivalence relation, and changing letters within classes anywhere preserves the value by successive replacements. Compute it by the following tests.

- Compare entire rows and entire columns of the table of functions for tagged replacements.
- For ordinary replacements fix each pair of tagged values and compare the two evaluations with a third hole assigned the two proposed ordinary letters. Use Section 1.

Every failed test supplies a pair of distinct profiles together with at most three labels whose continued availability as tagged values preserves this distinction under further masking. For the first test these are the two alternatives and the opposite label. For the second they are just the two fixed tagged labels. This does not require producing any large witness tree.

At $Y=X$ there are at most $2b$ profiles, by ideal type together with membership in $X$. Search from the empty mask. When more than $2b$ profiles exist, take $2b+1$ representatives. For every pair retain the protecting labels of one failed test. Branch by adding one label from their union, of size at most
$$ c=3\binom{2b+1}{2}. $$
Any successful extension must meet the union. Stop at success or after $B$ additions, keeping only successes with no successful proper subset by testing all subsets. This finds every minimal successful mask within budget since a path can follow its labels until success. In particular the union $Y_*$ of the retained masks is intrinsic and has size at most $Bc^B$.

Put $Q=M^{Y_*}$. Compared with any one minimal success the extra masking splits each former profile into at most two by extra membership. Indeed for ordinary replacements each context either has both tags available or is killed. For tagged replacements two letters with the same additional membership are either both masked or tested as before. Thus $Q$ has at most $4b$ profiles and agrees with the ideal two-hole functions on the complement square of $X\cup Y_*$.

## 4. Exact canonization

Try all orders of the profiles of $Q$. Give each letter its profile number in addition to its initial color. Record the ordered table of predicted functions on profile pairs, restricted on ordinary leaves to the ordered profiles, by canonical ordered realizations with two holes. Representatives are immaterial by the definition of profiles. This determines $Q$ on all valid marked trees.

Join distinct $i,j$ if $A_{ij}$ differs from $Q_{ij}$ in either order. The resulting graph excludes $K_t$ as a minor for
$$ t=\max\{4,h+B+Bc^B\}, $$
since deleting $X\cup Y_*$ leaves a subgraph of the promised graph and each removal meets at most one disjoint branch set. A tree whose letters do not form a clique has two occurrences with labels forming a nonedge, and marking them recovers the value exactly by $Q$.

For each nonempty clique in every order store the ordered canonical realization of the original behavior restricted to its letters and the fixed symbols. Store the analogous empty-alphabet restriction globally. These records supply all other values. As in [the word construction](../SparseSeriesCanonization/README.md), enumerate cliques by later neighbors in a degeneracy order. Add a vertex for each ordered clique colored by the realization and size, joining it to the participating letters through private vertices colored by position. Keep the original edges and distinguish vertex kinds. This excludes $K_{t+1}$ as a minor by shortcutting across clique neighborhoods before subdivision. Use [excluded-minor canonization](https://arxiv.org/abs/2210.14638) with the exact sorted dictionary of colors, which may be represented by attaching distinct counts of at least two leaves.

Take the least full record over profile orders. All constructions transport under alphabet bijections, and equality reconstructs the entire behavior up to the induced letter bijection. Use the letter order in the canonical graph for ordered minimum realization of the original behavior. Tied records give the same ordered behavior. Individualization of matching prefixes yields witnesses for each possible next image under successive pointwise stabilizers, hence group generators. All ordered calls use polynomial-size presentations. Branching, profile orders, clique multiplicities and the excluded-minor parameter depend only on $b,h$. This proves the theorem. $\square$
