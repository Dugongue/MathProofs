# Three-body prediction, encounter programs and control

A three-body prediction problem has a recognizable subfamily with a full hierarchy of complexity levels. On this family the initial physical data suffice to recover the program. A separate pair of geometric estimates applies to arbitrary collision-free trajectories. A third construction implements arithmetic through controlled closest approaches.

## Fixed-time prediction

[The classification](Classification.md) uses rational planar launches at time one, asks whether two labeled bodies end more than one unit apart, and rejects malformed launches. Allowing neither of two program features gives polynomial-time evaluation. Allowing the first gives NP-completeness, allowing the second gives universal-first two-block completeness, and allowing both gives PSPACE-completeness. Every finite polynomial hierarchy level also occurs.

[The inverse argument](Inverse.md) reads mass ratios and relative conic geometry, recovers the integer parameters of the encounter program, and extracts individual instructions. The number of encounters reveals the quantifier pattern for a fixed grammar. No formula is attached to the input. The features are intrinsic to the chosen encoding up to frame changes. They do not classify arbitrary orbits by two universal physical switches.

The forward construction and all estimates attributed to it are due to Ilan Doron-Arad and Elchanan Mossel, [The Three-Body Problem is Computationally Hard, arXiv:2612.22767v1](https://arxiv.org/abs/2612.22767v1). Their result establishes PSPACE-hardness. The upper bounds here do not place unrestricted three-body prediction in PSPACE.

## Other regimes

* [Geometric prediction bounds](Geometry.md) gives a polynomial-time bound in accumulated relative motion and a polynomial-space bound under a logarithmic sensitivity budget.
* [Controlled experiments](Controls.md) uses three equal masses, affine initial coordinates and a distance threshold to implement multiplication with a collision-free gap. Quantified controls reach the polynomial and arithmetic hierarchies.
* [Frontier extraction and tensor gates](Frontiers.md) gives the classification of finite menus, stock requirements, uniform reserves and a tensor realization of permissions.
* [Discrete algorithms and formal scope](Checks.md) includes Python routines and a Lean arithmetic lemma.

These are informal mathematical arguments except for the stated Lean lemma. The asymptotic launch construction does not supply a practical experimental scale. No claim of priority, separation of complexity classes or independent formal verification of the cited preprint is made.
