# Joint structural costs and clock-free query gaps

The [joint theorem](Joint.md) constructs one PSPACE language complete under two parallel parity queries. For each fixed uniform sound implementation, every sufficiently long input escapes three ways of explaining its answer cheaply through checkpoints, low algebraic degree and bounded branching proofs. The tests permit combinations of the last two methods. The thresholds depend on the implementation.

* [Every input](EveryInput.md) proves the underlying finite injury theorem. One extra parallel query suffices for exact recovery where a sound adaptive procedure with the smaller query budget and a fixed work cap can answer only finitely often.
* [Mixed proofs](Branch.md) gives the algebraic and branching tests and an advised many-one complete variant with exceptional sets.
* [Local reconstruction](Local.md) compares sparse checkpoints with access to arbitrary bits of a computation.
* [Query transfer](Transfer.md) gives a separate quantitative bound with advice and no independent clock or query length bound.
* [Sparse tests](Sparse.md) derives sufficient simulation criteria for separating P from PSPACE, allowing even the choice of accuracy requirement to depend on the language.

These are informal mathematical proofs. The constructions with advice and without advice have different guarantees. The existence of the requisite simulations for arbitrary polynomial-time languages remains unresolved.
