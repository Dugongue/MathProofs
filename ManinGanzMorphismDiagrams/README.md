# Which patterns of morphisms can occur?

Five research drafts extending [the projective morphism construction](https://github.com/Dugongue/MathProofs/tree/e966aae6c6ef8e4544cdd0d1228aedc8d04b01b2/ManinGanzProjectiveMorphisms). The varieties are defined over $\mathbb Q$. The main existence tests give the same answers over every field of characteristic zero.

## A family that contains every countable directed graph

There is one smooth projective family in which, on selected rational parameters, the existence of a nonconstant morphism between **distinct** fibres realizes any countable directed graph. Even the absence of an arrow is preserved. All fibres have irregularity zero, are mutually birational over a common field, and have the same underlying smooth manifold over $\mathbb C$.

Why can the graph fail transitivity? Each fibre is a product $X_s\times Y_s$. Any nonconstant map to a distinct fibre has the form
$$
 (x,y)\longmapsto (x_*,i(x)),
$$
with $i$ a closed immersion into the second factor of the target. The next map reads only its first input, which is now constant. This permits arrows in both directions without forcing an isomorphism or any further arrow between distinct fibres.

The parameter selection is effective for computably enumerable graphs. For an arbitrary countable graph it is an existence statement about a subset of the parameter orbit. Identity maps give automatic loops. To prescribe loops as well, use the existence of a map whose image is not a retract.

## Reading guide

| Draft | Main conclusion |
| --- | --- |
| [Directed graphs and partially ordered sets](Patterns.md) | The projective graph theorem above. A second construction realizes bounded-height orders by closed immersions and recovers finite orders from abstract endomorphism monoids. It prescribes when an iterate can first become constant. |
| [Dominance on a punctured projective model](Dominant.md) | On smooth quasi-projective varieties of equal dimension, deciding whether **any dominant morphism** exists can be computably enumerable complete. Every dominant map in the construction is an open immersion. One can fix the source and vary only a single point deleted from the target. |
| [The exact complexity of finite diagrams](Changes.md) | Count the maximum number of times a property switches truth as arrows are added. This number gives its precise complexity in terms of changes of tentative answer, in both geometric settings. |
| [Retractions onto a fixed surface](Rigidity.md) | A product of two explicit genus-two curves suffices for undecidability of abstract retraction. Equivalent holomorphic tests ask for injectivity on fundamental groups or surjectivity of pullback on first cohomology modulo two. |
| [True arithmetic and infinite towers](Towers.md) | One fixed relation on sections, defined by lifting a pair through a smooth projective map, interprets arithmetic. In a family every finite path variety admits a regular section. Existence of compatible sections for all lengths is effective analytic complete. |

## One choice of projective family suffices

The projective results on finite diagram tests, countable graphs, first-order arithmetic and infinite paths from a specified fibre can hold in one family. Use the universal program relation in §2 of [the diagram paper](Changes.md), allowing coded loops for the separate loop test. Then perform the additions in §9 of [the graph paper](Patterns.md), reserving disjoint computable sets of indices for each part. This preserves all induced subgraphs on original codes. For the infinite-path construction at the end of the diagram paper, each added private neighbor can only lead back to the preceding vertex. It cannot extend a path through pairwise distinct vertices to an infinite such path. The disjoint arithmetic part is unreachable from those starting fibres.

## Scope and review priorities

The projective family uses high dimensions. Between distinct fibres its nonconstant maps have smaller-dimensional images. The unrestricted dominance result requires open varieties. The projective comparison theorem in the same draft uses one additional endomorphism. Unrestricted dominance between smooth projective varieties of equal dimension and general projective isomorphism remain open in this work.

The tower theorem distinguishes finite from infinite compatibility. Its analytic completeness concerns an infinite sequence of sections. The result for one fixed pair of projections concerns the logical theory of the relation they induce on sections.

These are proof drafts for independent review. Particularly important steps to check are the line-class comparison at torsion parameters in Patterns §4, the extension of arbitrary dominant maps in Dominant §2, and the exclusion of sections meeting a blowup centre in Rigidity §3. No unannounced arithmetic conjecture is assumed.
