# NP-hardness of smoothability of finite algebras

**Status.** Proposed mathematical proof for independent review. The argument is informal and has no proof-assistant certification. All fields of geometric points are complex. The reduction uses rational input and output data.

**Theorem.** Given a multiplication table of a finite-dimensional commutative associative unital rational algebra, deciding whether its complexification is smoothable is NP-hard under deterministic polynomial-time many-one reductions. This holds already for local algebras with radical cube zero, with socle equal to the radical square and with a nondegenerate quadratic form among the linear combinations of the radical product forms on the first graded piece.

Here smoothable means lying in the closure of the split algebra orbit of the same length. The decision concerns the algebra alone. No ideal, family of subspaces, grading on a smoothing, or choice of specialization is required.

## Proof and dependencies

1. [A rational frame](Frame.md) gives a fixed signed relation among 160 squares in dimension 40. All matrices of rank at most two in their span have representations supported on at most two squares. This supplies isolated points with a tangent-space check.
2. [Symmetric circuits](Circuits.md) convert not-all-equal three-satisfiability into a rational tuple of self-adjoint square-zero operators. Satisfiability gives an orthogonal simultaneous diagonalization in the limit. Unsatisfiability excludes even unrestricted simultaneous diagonalization in the limit by a collision argument.
3. [Configurations](Configurations.md) translate arbitrary smoothings of an algebra with three graded pieces into limits of compressions of diagonal operators. The constant function supplies an isotropic vector. Keeping it and a dual vector allows a trace normalization.
4. [Recovery](Recovery.md) proves that at a specified maximal dimension of the common commutator image one can reconstruct the extension continuously, up to changes of basis. The crucial equations recover a metric from the rotation bracket and then reconstruct the other blocks by injective linear systems.
5. [Assembly](Assembly.md) adjoins a fixed auxiliary configuration depending only on the number of operators. Its quadratic interpolation forces that maximal dimension. Its spectrum separates the input tuple. A smoothing therefore forces the tuple to be a limit of simultaneously diagonalizable tuples. In the positive direction orthogonal approximations give a smoothing by perturbing the constant vector.

Compose steps 2 and 5. The positive and negative implications match exactly on the output of step 2. The resulting algebra has the stated socle since the first product form is nondegenerate, and its radical square is the whole last graded piece by independence of the forms. All auxiliary dimensions and coefficient bit lengths are polynomial as detailed in the proofs. This establishes the theorem.

The role of the auxiliary points is to make the operators lost in compression recoverable. The construction changes the algebra used in the reduction. It does not settle which individual idealizations of nonprincipal modules admit smoothings.

## Consequence for binding tensors

It is NP-hard to decide whether the ordinary complex border rank of a multiplication tensor of a commutative local unital algebra of dimension $L$ equals $L$, even for the tables above. These are binding tensors since contraction with the unit in either input gives an invertible map.

Indeed smoothability gives the upper bound by the split product and the unit gives the lower bound. Conversely, write the multiplication as a limit of length-$L$ sums of simple tensors. For a nearby sum let $T(x)$ be its matrix at first input $x$. The matrix $T(1)$ is invertible, so the $L$ output vectors and the $L$ second covectors are bases and all first covectors are nonzero at the unit. Consequently $D(x)=T(1)^{-1}T(x)$ acts diagonally in the coordinates of the second covectors. The maps $P(x)=D(x)1$ converge to the identity, so eventually each is invertible and the $D(x)$ span the full diagonal algebra. Transport its product by evaluation at the unit. The resulting split products $D(P^{-1}x)y$ converge to the original multiplication. This proves the equivalence.

The theorem makes no assertion of NP membership, hardness for Gorenstein algebras, or a classification for a fixed number of generators.

## Relation to prior work

David Ganz, [Minimal border rank of concise tensors is NP-hard in every characteristic](https://hexagonmath.org/pdf/2612.04058v1), develops the rank-one circuit and collision method, proves hardness for a nested smoothability problem, discusses binding tensors, and asks about ordinary smoothability. The present reduction uses symmetric circuits and an auxiliary interpolation construction in place of the marked ideal.

For geometric background on quadrics and smoothability see Daniel Erman and Mauricio Velasco, [A syzygetic approach to the smoothability of zero-dimensional schemes](https://www.sciencedirect.com/science/article/pii/S0001870810000216). For related reconstruction questions see Pascal Koiran, [On the uniqueness and computation of commuting extensions](https://arxiv.org/abs/2401.01302). The recovery equations used here are proved in the linked argument. No priority claim is intended.