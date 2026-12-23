# Stable sets, local orders and linear systems in Seese's conjecture

**Main result.** On a class that cannot MSO-transduce all finite graphs, bounded clique-width is equivalent to an implicit description of adjacency by linear equations generated from locally ordered lists of stable sets. The equations need not be individually named. The lists need not have bounded length, bounded overlap or a shared order. See [the precise equivalence](Equivalence.md) and [the span theorem](Span.md).

The implication giving bounded clique-width uses ordinary vertex-set MSO with unary parameters and bounded copying. It does not assume counting predicates. Even verifying the resulting space by an MSO formula is unnecessary. The role of linear algebra is to transfer bounds across cuts after the definable objects have been built.

This leaves an existence problem. We do not know whether every nonuniversal class admits the indicated description. We have neither a proof nor a counterexample for unrestricted Seese. These are informal proofs for review. Priority is unverified.

## Sufficient results

* [Naming and occurrences](Extension.md) extends bounded-intersection naming to every definable family with biclique-free incidence above a fixed size threshold. It also gives short descriptions for stable families of sets without individual names.
* [Neighborhoods from ordered lists](Cuts.md) allows a separate order for each vertex. Even an arbitrary definable decision on the membership pattern suffices, as shown in the final section.
* [Gluing pieces](Orders.md) handles bounded-width row pieces whose equal-trace classes on columns form a stable family. Those classes can overlap across pieces.
* [Differences along paths](Path.md) allows a definable graph on rows with stable differences along its edges and stable root rows. For instance, the prefixes of a linear order have arbitrarily long ladders while consecutive differences are singletons.
* [Spans and projection](Span.md) permits simultaneous equations on both sides, including auxiliary variables, arbitrary linear dependencies and two-sided transformations.
* [Partial systems](Reduction.md) allow arbitrary surviving coordinates with a bounded-width principal graph, including one representative per component of a graph of row differences.
* [Equivalence](Equivalence.md) constructs equations in the reverse direction from a clique expression using one upward and one downward pass.

The previous [edge-stable proof](../SeeseOverlap/Stable.md) supplies the dimension argument used here. The [operator theorem](../SeeseOneSided/Operators.md) provides the common tree for the linear maps. The separate gluing proof uses [joint interpretation](../SeeseOneSided/Covers.md).

## Literature and scope

[Courcelle and Oum](https://www.sciencedirect.com/science/article/pii/S0095895606000463) established the version allowing a parity predicate. [Dawar and Sankaran](https://arxiv.org/abs/2011.02894) study the ordinary conjecture for hereditary classes. The closest structural target here is the modelization conjecture of [Buffière and Ossona de Mendez](https://arxiv.org/abs/2505.00594). Their theorem for bounded linear clique-width does not provide the proposed modelization on arbitrary dependent classes. Our linear descriptions need no single global poset.

[Siebertz's definable decomposer](https://arxiv.org/abs/2611.36387) supplies the converse implication once clique-width is bounded. The [finite-field matroid grid theorem](https://www.math.uwaterloo.ca/~jfgeelen/Publications/grid.pdf) is central in the other direction. The use of code connectivity is related to [Kashyap's work on linear code realizations](https://ece.iisc.ac.in/~nkashyap/Papers/codes_on_graphs.pdf).

Related work on monadic dependence includes [Braunfeld and Laskowski on indiscernibles](https://arxiv.org/abs/2409.05223), [Dreier, Mählmann, Pilipczuk and Toruńczyk on merge-width](https://arxiv.org/abs/2611.06804), and [Duron, Mählmann and Toruńczyk on almost linear neighborhood complexity](https://arxiv.org/abs/2612.26832). We do not infer the required orders or equations from these bounds.
