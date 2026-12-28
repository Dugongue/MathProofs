# Oriented circuits and the permanent

These informal proofs develop the earlier notes *A chain of oriented gates in alternating-symmetric circuits*, *Alternating quotients force exponentially many vertices* and *Independent signs forced by alternating chief factors*. They separate the cost of encoding an orientation from the cost of computing a permutation invariant. All logarithms are natural unless a base is displayed.

## Results and assumptions

A circuit is a finite acyclic graph with one output. Its input symbols carry the indicated symmetric group action. A gate applies a fixed operation to a multiset of wire-label and child-value pairs. Labels can distinguish ordered ports. Operations, labels and constants are preserved. Values and fan-in are unrestricted. Each required permutation has some lift to a circuit automorphism preserving the output and transporting symbols. We require no compatible choice of lifts. Depth counts edges. A support of a symbol is a set of letters whose pointwise stabilizer fixes it. Unless otherwise stated the supports are bounded by an absolute constant.

Unfold recursively to formal expressions retaining labels and multiplicities. Equal expressions have equal values. Lifts imply that the set of expressions is closed under the required group and its root is fixed. Renaming by the entire ambient group still makes sense formally. An orbit here is an orbit of distinct expressions, so its size also lower bounds an orbit of gate occurrences under all lifts. A semantic distinction on any stable promise forces the same syntactic distinction at the root.

* [Group estimates](Groups.md) independently derive the central subgroup alternatives, including the unordered bisection exception, before the circuit argument uses them.
* [Depth and orbit size](Depth.md) give sharp separate bounds for determinant under even rows alone in characteristic different from two. The gate count is at least $(1-o(1))2^n$ and the largest orbit at least $(2-o(1))\binom n{\lfloor n/2\rfloor}$. At a polynomial multiple of the central orbit scale we obtain the leading depth constant. For larger subexponential overhead we obtain the order of growth including the iterated logarithm. Matching constructions use unrestricted gates.
* [Weaker symmetry](Symmetry.md) gives subgroup, independent-coordinate and partial coverage estimates. In particular even row subgroups of index $\exp(O(n))$ still force exponential size. Independent even rows and columns give at least $(2-o(1))2^n$ expressions.
* [Directed permanent witnesses](Permanent.md) give an exponential orbit under simultaneous even relabeling in characteristic zero and every odd characteristic. This is a different argument from the oriented chain.

## Where parity ends

If an $A_n$-fixed root expression moves under an odd permutation, the chain applies verbatim. Otherwise the root is $S_n$-fixed and its entire subexpression DAG admits full symmetric renaming. Trimming unused gates and identifying equal expressions thus gives a fully symmetric multiset circuit without increasing size or depth. Even in simple arithmetic DAGs one can take as many copies of each expression as its maximum multiplicity among the children of any one parent, with one root. This number is invariant under renaming and no larger than the original number of occurrences as gates. A parent needing $d$ copies takes the first $d$, transporting copy indices unchanged. This last version assumes unlabelled arithmetic wires.

Consequently for minimum gate counts in these models
$$
 L_A(f)\ge\min\{(1-o(1))2^n,L_S(f)\}.
$$
For formal orbits the corresponding threshold is $(2-o(1))B_n$, and a full symmetric orbit splits into at most two alternating orbits. Thus full-symmetry lower bounds transfer up to these thresholds even in the absence of a semantic sign. This applies, for example, to the hard immanant regimes in the complex square-symmetric model of [Symmetric Algebraic Circuits and Homomorphism Polynomials, Theorem 3.7](https://arxiv.org/pdf/2502.06740), preserving superpolynomial or exponential growth under the same family hypotheses.

Permanent is fixed by odd row permutations. With row action alone, collect row tuples by column ports and use one arbitrary multiset operation to compute permanent. The expression count is polynomial. The same obstruction holds for determinant in characteristic two. Under simultaneous relabeling, determinant is fixed because the two signs cancel. An equivariant substitution of individual input symbols with bounded supports cannot manufacture a sign distinction either. For any odd permutation correct it on the right by a transposition outside the supports of both a symbol and its image. Even equivariance then gives odd equivariance on that symbol. This argument requires two unused letters and does not extend automatically to substitutions by large expressions.

## Comparison and scope

[Dawar and Wilsenach, Lower Bounds for Symmetric Circuits for the Determinant, Theorem 5.1 and §§5.4–6](https://arxiv.org/html/2107.10986#S5) prove the independent alternating determinant lower bound in characteristic zero and discuss odd primes. They also treat permanent under independent alternating actions. The row argument here uses only one alternating action, works on permutation matrices in every characteristic other than two, and gives explicit asymptotics. Their [Symmetric Arithmetic Circuits, §§4 and 7](https://theoryofcomputing.org/articles/v021a014/v021a014.pdf) gives a polynomial square-symmetric determinant construction in characteristic zero and distinguishes the square and matrix permanent bounds. The directed reverse relation here avoids their §7.3 squaring problem for odd fields. We make no priority claim.

The homomorphism-polynomial approach above uses bounded treewidth for small symmetric circuits. [Lower Bounds in Algebraic Complexity via Symmetry and Homomorphism Polynomials, Theorem A](https://arxiv.org/pdf/2601.09343) separates symmetric formulas, branching programs and circuits using orbit complexity in characteristic zero. The orientation argument instead counts many distinct orbits along one path and controls their spacing. It makes no assertion about an unrestricted arithmetic circuit without the indicated symmetry.

**Conditional applications.** A hidden quotient or chief factor yields the orientation bound when its action descends to the specified symbol action with small supports and a missing odd extension at the root. The coverage results require quantitative orbit coverage and pointwise success of the translated answer. These hypotheses are explicit and are not inferred from semantic invariance.

**Remaining gaps.** We have no matching arithmetic constructions at the sharp constants, no sharp exponent for simultaneous permanent, no row-only arithmetic permanent lower bound from this method, and no characteristic-two permanent bound here. The independent row and column additive lower bound need not be tight. The results do not settle division-free simultaneous determinant in positive characteristic or stability under arbitrary edits to wires.
