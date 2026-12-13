# The identity and group problems in four-strand braids

There exist a fixed finite set $D$ of pure four-strand braids, a fixed finitely generated free subgroup $H$, and fixed pure braids $b,e$ such that the nonempty products of

$$
D\cup\{b^k e b^{-k}\}
$$

either form exactly $H$ or exclude the identity. Deciding which happens is c.e.-complete for the first outcome, with $k$ restricted to an explicit computable sequence.

[Proof](Proof.md) · Written argument awaiting independent verification.

| Ambient group | Identity problem | Group problem |
|---|---|---|
| Braid and pure braid groups on at most three strands | Decidable | Decidable |
| Braid and pure braid groups on at least four strands | c.e.-complete | c.e.-complete |
| Right-angled Artin group of a cycle of length at least five | c.e.-complete | c.e.-complete |

The identity problem asks whether some **nonempty** product equals $1$. The group problem asks whether all nonempty products together form a subgroup. This addresses the four-strand questions in [Gray and Nyberg-Brodda](https://arxiv.org/abs/2409.11335) and [Ko and Potapov](https://arxiv.org/abs/1707.08389). Here the individual braids may use inverses of Artin generators.

The key step converts a positive conjugation witness in [Kazachkov's arithmetic construction](https://arxiv.org/abs/2611.37215) into an identity whose occurrence forces all generators to be units. It applies in particular to any of the fixed bilinear families in [Ganz, Theorem D(1)](https://hexagonmath.org/abs/2612.00484v2). Whether the same argument can be replaced by a construction within the right-angled Artin group of a four-vertex path is a separate question.
