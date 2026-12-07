# Counting multiplications: uncomputable over Z and Q(t), decidable for single quadratic forms

**Status.** These are informal proofs that have not been independently audited. The main problem stays open: an unconditional proof that the least number of multiplications over Q is uncomputable. Over Q every result here is either equivalent to Hilbert's tenth problem over Q or conditional on the named hypothesis (BB), "Z is Diophantine in Q". (BB) has been claimed recently; it is used only as a hypothesis. Much of the surrounding territory is prior art, and the table says which parts.

[Full proofs](Proof.md)

## Results

| # | Statement | Status |
|---|---|---|
| 0 | Over Q, tensor rank, symmetric (Waring) rank and the multi-output least number of multiplications for bilinear forms are each equivalent to H10(Q). So all three are uncomputable under (BB), which also confirms Hillar–Lim Conjecture 13.3 under (BB). | PRIOR ART (Shitov 2016; earlier notes in this collection); the (BB) corollary is one line |
| 1 | There is a single number r_0 such that "rank over Z of an r_0 x r_0 x r_0 integer tensor is at most r_0" is undecidable. The same holds, in a fixed format, over every ring of integers O_K. | PROVED, unconditional over Z. The O_K case uses Koymans–Pagano. The value of r_0 is not identified; 2 <= r_0 |
| 2 | For one quadratic form over a field of characteristic not 2, the least number of multiplications is rank minus Witt index. It is computable over Q, satisfies a local-global principle, and is also computable and local-global over Z. | PROVED over fields and Q; over Z CONDITIONAL on quoted lattice theory (genus representation, class number one, local decision) |
| 3 | Rational tensors: border rank over Q, taken in the Zariski, Euclidean or p-adic topology, equals the complex, real or p-adic border rank and is computable. Border rank via approximations over Q[eps] is different and its decidability is open. | PROVED / OPEN |
| 4 | Over Q(t), R(t), F_q(t) and C(t_1, t_2) the following are undecidable unconditionally: tensor rank, symmetric rank, and the least number of multiplications for a set of bilinear forms, with all constants of the field free. | CONDITIONAL only on the quoted H10 theorems of Denef, Pheidas, Videla and Kim–Roush (from memory) |
| — | Counting additions too; commutative products over Z for sets of forms; single cubic outputs | OPEN, exact obstacles in Proof.md Sect. 6 |

## Method

- **Theorem 1.** Shitov's reduction from polynomial systems to tensor rank puts the coefficients into tensor entries, not into the format. Pinning one variable of a universal Diophantine equation to the parameter, by adding z - a, therefore produces instances of bounded format and bounded threshold. If every threshold up to that bound were decidable, the halting problem would be decidable. Saturated sublattices over Z then compress any fixed format to an r_0-cube.
- **Theorem 2.** A computation of f with l products shows that f is a subform of l hyperbolic planes. Witt's theory turns this into rank minus Witt index. Over Z the same statement becomes a lattice representation by an even unimodular lattice of signature (l, l), whose genus has one class.
- **Theorem 4.** Slice substitution: the least number of commutative multiplications for {x^T A_0 y} together with the monomials at the blank positions of A_0 equals the number of blanks plus the minimum completion rank. Combining this with Shitov's rank-three completion theorem and the known undecidability of H10 over these function fields gives the result.

## What this rests on

- Y. Shitov, *How hard is the tensor rank?* (arXiv 1611.01559): Theorems 2 and 7, Section 6. These were read in full.
- The DPRM theorem; Koymans–Pagano (2024) for O_K.
- Hasse–Minkowski; for Z, standard results on representations of lattices (O'Meara; Milnor–Husemoller), recalled from memory.
- Strassen's elimination of divisions (from memory), used only to compare models with and without division.

## Credits

The core equivalences are due to Shitov, and to Schaefer and Stefankovic for fields. The question over Q was posed by Hillar and Lim. The integer case answers a question of Gonzalez and Ja'Ja' (Shitov's Corollary 4). The slice-substitution method is due to Ja'Ja', Derksen and Shitov. The exact multi-output formula over fields and the conditional fixed-format results over Q appear in earlier notes of this collection: the note on problem 10 of a list of thirty, and TensorHaltingThresholds. Theorems 1–4 are the additions of this note. Their publication priority has not been certified.

## Open questions

1. Is the full gate count (additions included) over Q uncomputable under (BB)? This needs either an additive lower bound of linear size with free constants, or a matrix-completion problem with a gap that grows with the instance.
2. Is the commutative multiplicative complexity of sets of integer bilinear forms undecidable over Z?
3. What is the least r_0 in Theorem 1? Is a 3 x 3 x 3 or 4 x 4 x 4 format already undecidable over Z?
4. Does L_Z(f) > L_Q(f) ever happen for a single quadratic form?
5. Is border rank over Q, defined by approximations over Q[eps], decidable?
