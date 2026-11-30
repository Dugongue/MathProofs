# Exact epimorphism counts through non-elementary centers

## Theorem

Let $G,H$ be finite perfect groups given by full Cayley tables. Suppose their center quotients are direct products of nonabelian simple groups. Their centers may be arbitrary finite abelian groups. There is a deterministic algorithm that counts all epimorphisms $G\to H$ and returns one when the count is positive. It runs in polynomial table time whenever either group's factor-center arrangement has a binary tree whose cut intersections have bounded minimum generator number.

More generally, a fixed tree on the $k$ source factors gives a bound
$$
3^\ell M_G^2\,\operatorname{poly}(|G|+|H|),\qquad
M_G=\max_{S,T}|\operatorname{Hom}(C_S,C'_T)|,
$$
where $\ell$ is the number of target factors, $S$ ranges over the tree nodes, and $T$ ranges over all subsets of target factors. The cut groups $C_S,C'_T$ are defined below. A tree on the target gives the symmetric bound $3^kM_H^2\operatorname{poly}(|G|+|H|)$, where $M_H$ uses the target tree and all subsets of source factors. In either orientation the best tree for the bound can be found in polynomial table time.

## Matching factors

Write $G/Z(G)=\prod_{i=1}^k S_i$. Let $E_i$ be the derived group of the preimage of $S_i$ and put $D_i=E_i\cap Z(G)$. The preimage is $E_iZ(G)$ because $S_i$ is perfect. Taking the derived group of this equality shows that $E_i$ is perfect. Distinct preimages commute modulo $Z(G)$, so commuting a fixed element of one with elements of the other is a homomorphism into the center and vanishes on the derived group. Thus the $E_i$ commute pairwise. They generate $G$ by perfection, and the $D_i$ generate its center, since the quotient factors are independent. Define $F_j,B_j,T_j$ for $H$ in the same way.

An epimorphism induces an epimorphism of the center quotients. Each target simple factor receives exactly one source simple factor acting by an isomorphism. Indeed, its commuting factor images are normal and generate it. Two target factors cannot receive the same source factor, since the projection of the image on their product would then be diagonal. A retained source $E_i$ maps into $F_j Z(H)$, hence into $F_j$ by perfection. Its image generates $F_j$ together with $B_j$ and therefore equals $F_j$, again by perfection. Every omitted source factor maps trivially.

Conversely, choose such a matching and an epimorphism $E_i\to F_j$ inducing a simple-quotient isomorphism for each matched pair. The central restrictions, with zero on omitted factors, suffice to descend if they induce a single homomorphism $Z(G)\to Z(H)$. In fact the product map from $\prod_i E_i$ then kills the kernel of $\prod_i E_i\to G$, which consists of tuples in $\prod_i D_i$ with product the identity. The resulting map is onto because its image contains every $F_j$. Every global epimorphism fixes its matching and local maps uniquely.

The simple factors are the minimal nonidentity normal closures of individual elements of the center quotient. Taking derived groups and centers uses polynomially many table operations. Each nonabelian simple factor has a generating pair. Lifts of that pair generate $E_i$, since together with the center they generate and $E_i$ is perfect. Find such a pair by scanning and testing closure. Enumerate its two images in $F_j$, propagate along the corresponding source Cayley graph, and check multiplicativity, surjectivity and the induced simple-quotient isomorphism. This lists each local map once in polynomial table time. Distinct local maps that induce the same central restriction each contribute separately. [Finite simple two-generation](https://arxiv.org/abs/0711.2817).

## Counting across a tree

Write the centers additively. Put $A_S=\sum_{i\in S}D_i$, $C_S=A_S\cap A_{\bar S}$, $B_T=\sum_{j\in T}B_j$, and $C'_T=B_T\cap B_{\bar T}$. At a source node $S$, a state records a target subset $T$ and a boundary homomorphism $h:C_S\to C'_T$. It counts partial assignments covering exactly $T$ whose central restrictions induce a map $A_S\to B_T$ with boundary value $h$, and whose descendants passed their boundary tests. Every global map passes these tests because its image on the cut is also determined by the complementary factors.

A leaf chooses one actual local map or the single omission with target set empty. At a join use disjoint target subsets $T_1,T_2$. The child maps glue precisely when they agree on $A_{S_1}\cap A_{S_2}$, a subgroup of both child cuts. The parent boundary is also determined by the child states. For $a\in C_S$ choose $a=a_1+a_2$ with $a_i\in A_{S_i}$. Because $a\in A_{\bar S}$, each $a_i$ belongs to its own child cut. The parent image is the sum of the two child images. Agreement makes this independent of the decomposition. Retain the parent when this map has image in $C'_{T_1\cup T_2}$, adding the product of the two child counts.

The root requires all target factors and zero boundary. Each global map has a unique assignment to the prescribed tree, and each counted root assignment gives a global map. Backpointers recover one. For a tree on target factors, partition source subsets at joins and omit unused source factors at the root. Its target root cut is zero, which ensures agreement with zero on the omitted factors. If either group is trivial, direct inspection gives the count.

There are at most $3^\ell$ ordered disjoint target subset pairs per source join and at most $M_G^2$ pairs of states per subset pair. Map tests and decompositions can be implemented by scanning the groups. Counts have polynomial bit length because a map is determined by at most $\log_2|G|$ generating images. To optimize the tree, compute the Hom cardinalities from primary invariant factors for all cut pairs. Minimize the worst node cost by trying all nontrivial splits recursively with memoization. The subset scans and all $3^k$ split trials are polynomial since $k\le\log_2|G|$ and $\ell\le\log_2|H|$. If each source cut has at most $b$ generators then $M_G\le |H|^b$. Finite abelian duality gives $M_H\le |G|^b$ when each target cut has at most $b$ generators.

For example, take arbitrarily many pairs of copies of $\mathrm{SL}_4(\mathbb F_5)$ and in each pair identify their cyclic centers of order four. Join each pair before joining the different pairs in the factor tree. Every cut is cyclic or trivial, while the center is an arbitrarily large direct product of cyclic groups of order four. The count is polynomial even against an arbitrary target satisfying the theorem's hypotheses.

This is a written proof combining the existing factor-center decision method and subcode counting recurrence. The extension to arbitrary centers and exact counts has no new Lean audit. [Factor-center criterion](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/FactorCenterEpimorphisms/PROOF.md) · [Subcode counting recurrence](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/BinarySubcodeAlgorithms/Structure.md) · [Fixed simple-quotient lifts](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/GrochowCatalogueProofsX/CompactSimpleCentralEpimorphisms.md).
