# Essential questions and exact recovery

The number of available questions, the size of the answer alphabet and the dimension of an observation constrain different parts of a solution.

* [Every question can be essential](Essential.md) gives the minimum adaptive depth, up to a bounded additive term, that forces every fixed strategy to ask all $n$ questions. The proof uses the same coordinates to choose a later question and to carry decisive information on other branches.
* [How many answers are needed?](Alphabet.md) determines the least alphabet reaching the full leading constant of the adaptive advantage under flips and erasures. Two, three or four answers suffice according to the error allowances. The address construction used here is from *Boolean observation budgets and Turán density*.
* [Intermediate dimensions](Intermediate.md) gives the least number of equal-sized isometric frames needed to recover a Hermitian matrix up to scalars from differences of compressions. The single-frame fiber estimate is in *Sharp simultaneous compression with any number of frames*.
* [Two copies in dimension two](TwoByTwo.md) gives a witness proving that the exact operator error can require three simultaneous directions, even for the same two-dimensional correction used twice.

These are mathematical arguments for review. The first result fixes the size of the question set. The second fixes the adaptive budget and allows the question set to vary. Their extremal constructions need not coincide.
