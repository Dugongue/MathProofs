# Tensor rank, subrank and recovery from finite-field data

A single binary tensor can record the feasibility of polynomial equations in two directions. For an $N\times N\times r$ tensor produced by the construction, a solution gives ordinary rank $r$ and subrank $N$. Without a solution the values are $r+1$ and $N-1$. A rank decomposition of length at most $r+1$ is supplied in either case.

| Note | Main result |
|---|---|
| [Two adjacent ranks](Adjacent.md) | Simultaneous thresholds over every field, their persistence under grouped powers, and prescribed sets of extension degrees. |
| [Counting rank-one lines](Sections.md) | A sparse encoding of bounded multiplicative equations, with exact counts including the hyperplane outside the normalized chart. |
| [Cyclic subgroup roots](Roots.md) | Find all exponents giving roots of a dense polynomial. A common multiple of the order suffices for the search. |
| [Noisy readings](Readings.md) | A sharp adaptive threshold for coordinate readings under a unit-difference hypothesis, and exact list counts for restricted inputs. |
| [Hidden symmetric slices](Hidden.md) | Recognition over finite fields and a test for equality with the slice count at every extension degree and grouped power. |
| [Tensor trains and trees](Networks.md) | Deterministic fixed-parameter decisions for ordinary and Euclidean border rank over the real and complex fields on rational networks. |

## Dependencies and scope

The algebraic constructions and the explicit tree algorithm have independent proofs here. The finite-field time estimates use Kaiyi Zhang, [*Deterministic discrete logarithms in finite fields via lattice Gaussian sums*](https://hexagonmath.org/2612.01628v1), preprint v2.2, 13 December 2026. The bounded systems use Theorem 1.1 and Proposition 4.1. The subgroup argument also gives a route using Proposition 4.1 alone as the analytic input. The network note adapts the recursion from Section 7 for cores specified by face sums.

The full factorization corollary and the corresponding constructive recovery of hidden blocks use a supplied prime-field generator. The hidden-space decision procedure needs no generator. The simultaneous thresholds concern exact tensor rank and exact subrank. The network decision theorem treats Euclidean border rank separately.

These are informal mathematical proofs for review. The analytic estimates from the cited preprint are used as stated. No formal verification or priority claim is made.
