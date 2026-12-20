# Tensor geometry of integral sections

## Main theorem

For any computably enumerable set $S$ there is a fixed binary three-tensor $T_*$, two coordinate tensors $E,E'$ at initially zero positions and an integer $r$ such that, with $T_e(t)=T_*+eE+tE'$,

$$
 \operatorname{rank}_{\mathbb Z[t]}\!\left(T_e(t)^{\otimes k}\right)
 = r^k+\mathbf 1_{e\notin S}\qquad(k\ge1).
$$

Powers group corresponding modes. Every integer specialization has integral rank $r^k$. Over $\mathbb Z[1/p][t]$ for each prime $p$ the polynomial rank is also $r^k$. Thus the existence of one polynomial minimum decomposition is undecidable in a fixed format, even with both promises. The difference of one persists through every positive power, while the asymptotic rate is independent of the answer.

[The universal rank proof](UniversalRank.md) is the main paper argument. It combines the following results.

* [Sparse construction and recovery](Core.md) gives the arithmetic and linear algebra behind the representation. It adapts the switch, paths and parity method of [Undecidable integral tensor rank with one variable entry](https://hexagonmath.org/pdf/2612.02756v1).
* [Specialization and height](Rank.md) explains how every integer input can admit a minimum decomposition while all such decompositions at nonzero inputs require arbitrarily prescribed computable growth. It gives polynomial bases after each prime inversion.
* [One extra term](OneExtra.md) proves the sharp upper bound over multivariate polynomial rings. The essential step makes the relevant minors invertible modulo the assigned primes by shearing product bases separately in each block. A nonzero residue polynomial by itself would not suffice.

## From individual solutions to simultaneous choices

| Problem | What varies | Guaranteed answers | Decision that remains |
|---|---|---|---|
| [Smooth open family](Open.md) | Natural input tuple | Sections after inverting any prime | Existence of an integral point |
| [Arbitrary nonzero bilinear map](Bilinear.md) | Affine right sides | Affine sections after each prime inversion, smooth schematic closure | Integral solubility |
| [Rank-three completion](Completion.md) | One prescribed entry | Localized completions varying in one row | Rank 3 versus 4 over the integers |
| [Polynomial selection](Selection.md) | A family index | All integer fibers soluble | Existence of a polynomial section |
| [Partial tensor observations](Powers.md) | One prescribed multiple of the input | Affine localized solutions | Integral realizability at every grouped power from two onward if a singleton cut is active |

The integral construction builds on [Koymans and Pagano](https://arxiv.org/pdf/2412.01768). The relevant earlier fixed-line and rank-three results are [Ganz, Theorem 3.29](https://hexagonmath.org/pdf/2612.00484v2) and [The decidability frontier of Diophantine problems, Corollary 12.9](https://hexagonmath.org/pdf/2612.00860v1). No assumption on integer definability over number fields themselves is used.

## Comparison under tensor products

A second question asks when one multiplication tensor can transfer every test of another. This part concerns homogeneous products and a nonzero test, a different observation language from ordinary tensor rank.

* [Noncommuting words](Words.md) realizes bounded-dimensional representations by finite tables of tensor products. The shift proof is related to the [Hankel realization theory of noncommutative series](https://reutenauer.math.uqam.ca/wp-content/uploads/2024/05/Fliess.pdf).
* [Comparison under composition](Contexts.md) identifies transfer for central simple rational algebras with corner embedding and with field inclusion after adjoining one specific auxiliary tensor. The proof separates this balanced simulation from general tensor degeneration.
* [Arithmetic capacity](Prices.md) gives an exact periodic power law and two multiplication tensors with identical field tests at every unassisted power that become distinguishable after composition.

These are informal mathematical proofs. The external references identify prior methods and theorem inputs. No priority claim or formal verification is asserted.