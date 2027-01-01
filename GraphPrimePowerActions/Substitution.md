# Unambiguous recovery after graph substitution

This result allows arbitrary vertex counts, unbounded depth and intransitive automorphism groups. It uses the exact domain tests in [Recognition](Recognition.md) and [Non-affine actions](NonAffine.md). We give the argument for ordinary simple graphs.

## 1. The graph class

Fix positive integers $b,c$. Write $\mathcal E_b$ for the disjoint union of the two classes $\mathcal D_b$ and $\mathcal N$ of those chapters. Use the canonical modular decomposition. Split a disconnected induced graph into components and a graph with disconnected complement into complement-components. Otherwise, above a single vertex, split into maximal proper modules. A module is a set whose outside vertices are each adjacent to all or none of it. At each node let $Q$ be the quotient graph on the children with an edge for a complete bipartite rectangle. Color its vertices by **isomorphism type of the child graph**, ignoring the names of the colors. In comparisons the names must correspond to the same types.

For completeness, the split in the connected and co-connected case exists and is computable in polynomial time. Two intersecting modules have modular union. Distinct overlapping maximal proper modules would therefore cover the whole vertex set. Their two differences and their intersection would then have all cross edges present or all absent, by the two module conditions, contradicting connectedness of one of the two graphs. Thus the maximal proper modules partition the vertices. To decide if two points lie together, start with them and adjoin any outside vertex distinguishing two members until no such vertex remains. Every module containing the pair must contain every added vertex. The final set is the smallest such module, and the pair lies together precisely when it is proper. This computes the partition. The component splits also have uniform cross rectangles. For background see Habib and Paul, [A survey on algorithmic aspects of modular decomposition](https://arxiv.org/abs/0912.1457).

Impose no condition at either kind of component split. At every other internal node with $m$ children impose both requirements below.

1. The **uncolored** $Q$ belongs to $\mathcal E_b$.
2. There is an ordering $C_1,\ldots,C_h$ of the color classes such that, with $L_0=\operatorname{Aut}(Q)$ and $L_i$ the setwise stabilizer of $C_i$ in $L_{i-1}$,
$$
                  [L_{i-1}:L_i]\le m^c\qquad(1\le i\le h).
$$

Call the resulting class $\mathcal F_{b,c}$. The index restriction is per step. The total index can be superpolynomial. In particular condition 2 holds for identical children, if every type occurs at most $c$ times with one possible exception placed last, or if $|\operatorname{Aut}(Q)|\le m^c$. These alternatives can vary across the decomposition.

**Theorem.** Membership in $\mathcal F_{b,c}$ and both comparison outcomes on pairs from $\mathcal F_{b,c}$ are three ordinary $\mathsf{UP}$ languages. On that domain there is unique polynomial-time recovery of the full automorphism group and on its square of the comparison coset, including the empty answer.

## 2. Finding the order and restricting a coset

At any step compute the orbit of each unused class under the current group on subsets, stopping on reaching $m^c+1$ distinct sets. Pick any class for which the bound holds, with deterministic tie breaking. Compute its setwise stabilizer by the Schreier generators from the orbit traversal, compressing by ordinary permutation group algorithms. If no such class exists before the end, reject.

There is no search over orderings. Moving any currently affordable class forward in a feasible order keeps it feasible. For intervening classes the acting group can only shrink, and after the old position of the moved class the group is unchanged. Induction proves that the greedy check tests exactly condition 2, independently of labels.

Given an uncolored transporter coset $fL_0$ and matching type names on the two sides, process this same source order. To carry $C_i$ to its target $C_i'$ search the computed orbit for $f^{-1}(C_i')$. If absent return emptiness. Otherwise for a representative $g$ with $gC_i=f^{-1}(C_i')$ the new coset is $fgL_i$. Replace $f$ by $fg$ and continue. This gives every color-preserving transporter and also the color-preserving automorphism group. Each stage uses polynomial space and time regardless of the product of indices.

## 3. Assembly

Build the decomposition deterministically. Guess exactly one certificate from the disjoint alternatives for each required uncolored quotient, in fixed traversal order, with no certificate at the other nodes. The quotient tests reject all failures of condition 1 and have one joint transcript when it holds. Comparisons between certified uncolored quotients are now deterministic. Different types of action give emptiness. Component splits use the full symmetric action.

Compute child isomorphism types by pairwise comparisons from the bottom up across the input or the pair of inputs, retaining one comparison on success and all node automorphism groups. Singletons start the induction. Distinct split kinds cannot match. At an internal node with known child types test condition 2 when required. At components or complement-components the colored quotient comparison simply matches the two multisets, allowing all permutations within a type. At other nodes compare by Section 2. Count mismatches of any type give emptiness. When a quotient map exists, substitute one already computed child comparison at each matched child. This is a graph isomorphism by the uniform rectangles. Conversely every graph isomorphism must arise this way since the split is invariant.

For a node group lift each generator of the colored quotient group in this way and adjoin independent child group generators. The lifts need not define a homomorphism. They generate modulo the kernel, which is exactly the direct product of the child groups. One comparison together with the source node group now represents all comparisons. There are linearly many nodes and at most quadratically many node pairs. Reuse results for smaller subgraphs and compress generators throughout.

Only the quotient certificates were guessed, and whenever they succeed the rest tests the exact domain and computes the claimed answers deterministically. This proves the theorem. $\square$

In particular, every graph whose noncomponent quotients are vertex-primitive of orders $2^\ell$ with prime $\ell$ and whose children there are pairwise isomorphic belongs to $\mathcal F_{1,1}$ by [Binary](Binary.md). The exponents, child sizes at different nodes and number of levels may all vary.
