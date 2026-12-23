# Isomorphism witnesses when the isomorphism type is constant

The [permutation theorem of Claude](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/statements.tex) implies the following average-case bounds in the Boolean and quantum models of [the companion note](Canonization.md). Fix the theorem's parameters $t=1$, $n=2^w$, $L=nw$ and $d\ge w^\delta$. Let $a_j=\pi^{-1}(j)$ for uniform $\pi$, and let $Y_i$ be independent uniform $w$-bit words.

**Extraction lemma.** A circuit of size at most $(d^3-2)L$ given $(a,Y)$ outputs all $Y_{a_j}$ in order with probability less than $2^{-n/d}$. The same holds for outputting the inverse reordering $Y_{\pi(j)}$.

**Proof.** Pair the output with an independent uniform word array by a binary inner product, costing at most $2L$ gates. Conditional on a proposed output, averaging over the fresh mask gives signed correlation one on exact success and zero otherwise. For the inverse task use $\langle\pi^{-1}Y,Z\rangle=\langle\pi Z,Y\rangle$ and exchange the two input roles. The source's absolute conditional correlation bound dominates the resulting average. This argument includes arbitrary measurement randomness.

## 1. Rigid trees of maximum degree four

Use a path of $n$ spine vertices numbered in intrinsic order, one leaf per vertex and two extra pendant paths of lengths two and three at the first vertex. Its unique degree-four vertex has branches of sizes $1,2,3,2(n-1)$ for large $n$. They cannot be exchanged. Along the spine the forward branch is distinguished from the leaf by size up to the terminal vertex. Hence the tree is rigid.

Use explicit endpoint names in an edge list. Each name has a constant-size type tag and two $w$-bit fields. Spine and extra names are fixed. In the first tree leaf $(j,0)$ is attached at spine $a_j$, and in the second tree leaf $(i,Y_i)$ is attached at spine $i$. List leaf edges in name-index order. All fields are copied or fixed and the total length is $\Theta(L)$. Every input pair is isomorphic. Returning the image names in first-tree leaf order recovers $Y_{a_j}$. The extraction bound therefore applies even to just this portion of the unique witness.

For a single tree attach $(j,Y_j)$ at spine $a_j$. Fix any canonical labeling convention returning original names in canonical order, with the relabeled graph the same throughout this isomorphism class. Rigidity fixes the canonical positions of the intrinsic leaves. Reading their payloads in spine order returns $Y_{\pi(i)}$. The inverse extraction bound applies. This statement concerns inverse labeling with explicit names. The unlabeled canonical graph itself can be constant.

## 2. Associative algebras with radical square zero

Use a directed backbone $h_i\to h_{i+1}$ with leaves $e_i\to h_i$ and one loop per vertex. Let $A$ be the binary path algebra with all paths of length two killed. Its basis consists of vertex idempotents (denoted by their vertex names), loops $r_v$ and nonloop arrows. Vertex products are orthogonal, and each arrow, loops included, survives left multiplication by its source and right multiplication by its target only. The dimension is $6n-1$.

Present one copy $S$ by replacing each leaf vector by

$$
b_i=e_i+r_{h_{Y_i}},
$$

regarding words as indices. Present another copy $T$ in the ordinary basis with leaf $j$ attached at $h_{a_j}$. Give the arrow out of that leaf index $j$. Use lists of nonzero multiplication triples, ordered by the following product rules, with fixed type tags and $w$-bit indices. There are $2n$ vertex squares and two incidences per arrow or loop, giving $10n-2$ triples in $T$. In $S$ the square of $b_i$ has one extra output $r_{h_{Y_i}}$ in addition to $b_i$, and both products of $b_i$ with $h_{Y_i}$ yield that loop. All other rules persist. Thus $S$ has $13n-2$ triples. Input length is $\Theta(L)$ and no data-dependent routing is used to form either list.

**Theorem.** In the image of leaf $j$ under **every** algebra isomorphism $T\to S$, the backbone loop component is exactly one basis vector, of index $Y_{a_j}$. Recovering just these indices for all leaves has success less than $2^{-n/d}$ at the extraction budget.

**Proof.** The arrow span $J$ is intrinsic since it is square zero and the quotient is a product of fields, so it is precisely the set of nilpotent elements. The quotient primitive idempotents permute. Their left and right actions on $J$ are independent of lifts because $J^2=0$. Dimensions of the resulting source-target spaces recover the directed graph. Ignoring loops, the leaves are exactly the indegree-zero vertices and the directed backbone has fixed order. Thus leaf $j$ must go to the quotient class of $e_{a_j}$.

In the ordinary basis an idempotent lifting $e_i$ has form $e_i+r$ with $r=e_i r+r e_i$ in $J$. No loop survives on the right, since the loop at $i$ occurs twice. Reexpressing the lift in the displayed basis introduces just the claimed loop. Apply the extraction lemma. This is a lower bound for the specified index output, including a sparse witness with those indices in dedicated slots. No free conversion from an arbitrary dense change-of-basis matrix is assumed.
