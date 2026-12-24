# The same variable threshold at every hereditary size bound

Assume ZFC for this section. For each infinite cardinal $`\kappa`$ there is a set-sized vertex-transitive triangle-free graph $`G_\kappa`$ of diameter two and chromatic number four such that
```math
\operatorname{Th}_5(G_\kappa)
\ \equiv_m\ \operatorname{Th}(G_\kappa)
\ \equiv_m\ \operatorname{Th}(H_\kappa,\in).
```
Here the equivalences mean effective sentence translations in both directions, and the subscript restricts the number of first-order variable names. The four-variable theory is the same decidable theory for all these graphs and the [class graph](Theorem.md). At the countable end $`G_\omega`$ is countable and the five-variable theory is equivalent to true first-order arithmetic.

## The support convention

Use $`\kappa`$ as the point supply in the [tree construction](Variables.md). A small set has cardinality strictly below $`\kappa`$. Allow small set and relation leaves and all finite trees and decorations built on them. For each displacement $`(S,F)`$ require $`S,F`$ to be small **and** all the point data underlying their labels together to be small. In detail, take all labels in $`S\cup\bigcup F`$, take the trees specifying them including those for decorations, and collect all point entries and all points in their set and relation leaves. Require this union to be small. At singular $`\kappa`$ the joint bound is significant. Addition preserves it because it takes at most a finite union of such supports.

Use this group in the four-coordinate matrix and the matching construction. Each finite list of supported objects leaves $`\kappa`$ fresh points. The constructions of individual fresh labels, diagrams, lines and the decompositions into two diagrams stay within the bound. In particular a fresh pendant tip on a fresh point can be used in a single-edge diagram or as an added isolated label. The proof of the [extension property](Theorem.md) uses only finitely many indices at once, so it gives the same variable elimination through four names. Its finite coloring obstruction applies unchanged.

## From sets to sentences with five names

The [matrix recovery](Switching.md) and the [local construction](Diagrams.md) still work. Each connected component and every singleton test used there is supported, and a two-point diagram needs only the point data of two labels. The local construction therefore recovers exactly the intended graph of trees and decorations on this point supply.

The three sorts now give points, all small point sets and all small binary relations. The rooted collapse test has all subsets of any one coded domain and all relations between any two such domains, since a product of two small sets is small. Thus it gives precisely $`H_\kappa`$, the sets $`a`$ for which the transitive closure of $`\{a\}`$ is small. In one direction transport the actual closure onto a subset of $`\kappa`$. In the other direction collapse the coded domain by well-founded recursion. Assignment trees for a finite formula use only finite unions of the point data of its assigned values. Hence the same five-variable translation works.

## From arbitrary graph sentences back to sets

The actual point labels of a small support may be unbounded in $`\kappa`$. Represent the entire point support of a finite tuple of graph vertices on an ordinal $`\beta<\kappa`$ by relabeling. Record the bits, coordinates, displacements, label decorations and tree data over those names. Each such description belongs to $`H_\kappa`$. Indeed there are fewer than $`\kappa`$ labels and their finite expansions together still have size below $`\kappa`$. For an infinite number of labels this follows by multiplication by $`\aleph_0`$, while a finite family of finite trees has only finitely many nodes. The set and relation leaves use subsets of the common point space and its square. The hereditary size bound follows, including when $`\kappa=\omega`$ by finiteness. Conversely any valid description in $`H_\kappa`$ respects the joint support bound. Validity, equality and adjacency are absolute on these data, using finite tree descriptions.

Quantify an additional vertex by extending the point space by an ordinal tail of length $`\gamma<\kappa`$ and keeping all old data unchanged. Require every fresh point to occur in the new support. Every actual extension has such a description, and every such extension is realizable over any actual tuple by assigning unused points to the tail. Both the ordinal sum and its cardinality stay below $`\kappa`$. This is a first-order test over $`H_\kappa`$ since the ordinals there are exactly those below $`\kappa`$, and the necessary finite tuples and order isomorphisms fit. Induction from the empty tuple proves the upper translation without a parameter naming $`\kappa`$.

## Examples

For $`\kappa=\omega`$ all descriptions are finite over a countable alphabet. Hereditarily finite sets interpret the natural numbers as finite ordinals with addition and multiplication by cardinalities of disjoint unions and products. Conversely in arithmetic code a finite set by the sum of the distinct powers of two indexed by its element codes, recursively from the empty set. Binary expansion and induction give a bijection, since every set bit of a positive integer has smaller index than that integer. Membership is the arithmetically definable bit test. This proves the countable assertion.

At $`\kappa=\lambda^+`$ for any infinite cardinal $`\lambda`$ the theory is also equivalent to full second-order truth on a pure set of size $`\lambda`$. All finite-arity relations on that set fit individually in $`H_{\lambda^+}`$ on using the largest cardinal there as the domain. Conversely second-order quantification supplies all the domains and relations for the collapse proof. At a beth fixed point $`\kappa`$ one has $`H_\kappa=V_\kappa`$. Every lower rank segment has cardinality below $`\kappa`$ by the beth recursion. Conversely ranks in a well-founded relation on an infinite set of size $`\mu<\kappa`$ are below $`\mu^+`$ by regularity, and $`\mu^+<\kappa`$ by the strong limit property. Finite domains pose no difficulty.

Thus the same four-variable theory persists from a countable graph up through these rank segments and the entire class construction. The changes in truth are already visible with one more name.
