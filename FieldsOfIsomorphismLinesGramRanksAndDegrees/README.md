# Mapping degrees, integral lines, fields of isomorphism and Gram ranks

Research proofs for independent review. The statements below distinguish the results of the constructions from their external inputs. No claim of historical priority is intended.

## Mapping degree sets

For any computably enumerable set of integers containing zero, a single fixed aspherical target in dimension six permits a smooth closed connected source whose possible mapping degrees are exactly that set. The target can be fixed in each dimension at least six. A symmetric version works from dimension seven onward.

| Note | What is proved |
|---|---|
| [Degrees](Degrees.md) | A class-three nilmanifold fiber, a polynomial family of maps and a cycle with linear evaluation give the dimension-six construction. Triple commutators enforce the Diophantine conditions. |
| [Bases](Bases.md) | A nonreversible surface monodromy and a hyperbolic four-manifold give dimensions seven and eight. An argument using the source fundamental class proves the higher-dimensional product step. |
| [Joint realization](Joint.md) | Prime multiples of a central extension class separate targets. In each dimension at least six a single source realizes any prescribed finite list of degree sets against a fixed list of targets. In dimensions six through eight a comparison on three marked loops per target realizes arbitrary c.e. relations of degrees. |
| [Central sweep obstruction](Sweep.md) | A finiteness theorem for Lie homomorphisms explains why the same linear variation fails for a three-dimensional Heisenberg fiber. |

These results address [Ganz, Questions 11.1 and 11.6](https://hexagonmath.org/pdf/2612.04005v1#page=47). That work provides the nine-dimensional universal target, the seven-dimensional symmetric result and the earlier arithmetic strategy. The marked relation theorem specifies one interpretation of compatibility. With independent maps the degree tuples always form a product. The minimum possible dimensions and the existence of a single universal source are separate questions.

## Arithmetic and geometry

* [Integral lines](Pencil.md). The same c.e. predicate can govern the existence of an integral projective line avoiding a member of a fixed smooth pencil of divisors. One fixed smooth projective ambient scheme over the integers gives a c.e.-complete problem even though lines exist over every field and every ring of $p$-adic integers. Only the pencil parameter varies.
* [Curves](Curves.md). Every finite antichain of separable extensions occurs as the precise minimal isomorphism fields of two smooth curves. This answers [Goldstein, Guralnick, Howe and Zieve, Question 1.14](https://arxiv.org/pdf/0801.4614#page=4) affirmatively for nontrivial separable pairs and negatively in unrestricted generality. The same condition over every extension governs the polarized Jacobians, lines and a tangent stratum. The key realization input is [Bragg](https://arxiv.org/abs/2304.02778).
* [Families](Families.md). Every projective scheme in $\mathbf P^n$ over the integers is the full line scheme of a smooth projective bundle of relative dimension $n+2$. Higher planes, stable maps and a birational contraction use the same equations. A separate construction realizes affine schemes as Hilbert opens of smooth curves in varying smooth projective threefolds in characteristic different from two, or fourfolds in all characteristics over algebraically closed fields. This leaves the fixed ambient $\mathbf P^3$ problem open.
* [Finite-field sieve](Sieve.md). A smooth hypersurface over the same finite field can preserve every prescribed finite list of Hilbert functors in arbitrary positive dimensions, excluding zero-dimensional associated points, under the stated embedding condition. The map comparison has a stronger predecessor in [Ganz, Chapter 8](https://hexagonmath.org/pdf/2612.01836v1#page=44). The extension of the Chapter 7 Hilbert statement uses finite quotient algebras to retain infinitesimal sections.

## Nonnegative factorization

[Incidence anchors](Gram.md) transfer nonnegative rank to completely positive rank with an exact additive shift simultaneously over the rationals and reals. [Five-cycle constraints](Positive.md) preserve the rank comparison even with strictly positive entries and positive definiteness. The constructions imply completeness for existential feasibility over the respective field at every fixed positive rational squared Frobenius tolerance. This is an exact threshold theorem. It gives no promise gap for approximate optimization.

The unrestricted real CP-rank result already appears in [Shitov, Theorem 24 and its consequence](https://vixra.org/pdf/2101.0167v1.pdf#page=11). The refinements address [Majumdar, Section 6](https://arxiv.org/pdf/2603.19976#page=25). The rational comparison uses Shitov's extended universality construction. No undecidability assumption about rational polynomial equations is used.

## How to check the proofs

The most sensitive steps are the coefficient 2 and vanishing sweep in Degrees, the integral central multiplier in Joint, preservation over nonreduced bases in Families and Sieve, and recovery of individual five-cycle masses in Positive. Each is proved in its respective note. The matrix reductions and the geometric constructions are independent of the mapping degree theorems.