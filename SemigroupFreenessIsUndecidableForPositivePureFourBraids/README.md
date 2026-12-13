# Semigroup freeness is undecidable for positive pure four-strand braids

Even for a fixed number of distinct positive pure braids of equal length, deciding whether two different sequences of generators give the same braid is c.e.-complete. The complementary freeness question is co-c.e.-complete. Adding trivial strands extends the result to every strand number at least four.

[Read the proof](Proof.md). These are written arguments awaiting independent verification.

| Result | Scope |
|---|---|
| Semigroup freeness | Both free generation by the input and abstract freeness of its semigroup, for the equal-length instances |
| Before central padding | Only one tuple entry varies, by conjugation by a power of a fixed braid |
| Shortest ambiguity | Exact length from an accepting computation, with no recursive bound in the size of the braid input |
| Bilinear systems | For every nonzero integral bilinear map, the complete family of [Ganz, Theorem D(1)](https://hexagonmath.org/abs/2612.00484v2) admits a translation in which shortest ambiguities recover solutions |

[Ko and Potapov](https://arxiv.org/abs/1707.08389) proved semigroup freeness undecidable from five strands and decidable on three, leaving four open. [Gray and Nyberg-Brodda](https://arxiv.org/abs/2409.11335) established undecidability of submonoid membership on four strands. Here a choice of orientation in [Kazachkov's progression construction](https://arxiv.org/abs/2611.37215) makes each accepting trajectory spell a relation between **positive words**. An extra register ensures that nonaccepting inputs have no relation even in the group before central padding. [Koberda's embedding theorem](https://arxiv.org/abs/1007.1118) transfers the construction to braids.

The minimum number of generators needed for undecidability remains a separate question. The argument does not decide whether a semigroup of arbitrary four-strand braids contains the identity.
