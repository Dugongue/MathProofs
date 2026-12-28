# Frobenius multiplication and special orthogonal comparison

Research proofs for review. We work over $\mathbb F_3$. All equivalences are under deterministic polynomial-time Turing reductions unless specified otherwise. TI denotes ordinary three-tensor isomorphism. The special orthogonal version measures one mode with the other two general linear, and the special-linear version requires determinant one on all three modes.

## Main results

The [Frobenius theorem](algebra.md) identifies the entire special orthogonal problem with a restriction of the special-linear problem.
$$
 \boxed{\displaystyle
 \mathrm{TI}_{\mathrm{SO}}\ \equiv_T^p\
 \mathrm{TI}_{\mathrm{SL}}\big|_{\text{Frobenius multiplication tensors}} }
$$
The upper bound allows all associative unital Frobenius algebras. There is no bound on radical length, on the number of simple factors or on their matrix degrees. For hardness, standard graded split local commutative Gorenstein algebras of socle degree four suffice. One can even require every radical element to have cube zero. The fourth power of the radical ideal is still nonzero. Section 8 gives a common input family on which both group actions give the same decision, including under the associative metric from the top functional.

Here is a second characterization. For $d$ odd, put a variable symmetric metric on the algebra
$$
                         M_d(\mathbb F_3)\times\mathbb F_3 .
$$
[One matrix algebra and a line](matrix.md) proves that its multiplication tensor, with a special orthogonal first map, already captures the entire special orthogonal problem. The multiplication can be identical on both sides, with all instance data in the metric. Equivalently the two inputs can be different tables with identity metrics. The analogous problem on $M_d(\mathbb F_3)$ alone reduces to ordinary TI. Both results concern the independent three maps of a multiplication tensor.

These two characterizations use different restrictions. In the first the determinant is requested without an input metric. In the second the input metric is essential and is allowed to vary independently of multiplication. In particular the second construction does not imply that arbitrary special-linear comparison reduces to the first.

## Where the degree changes

For the whole-algebra determinant on split local commutative Gorenstein algebras, equivalently special-linear comparison on their multiplication tables, [Section 7](algebra.md) gives the following for each fixed socle degree.

| Socle degree | Standard graded | Grading not required |
|---|---|---|
| At most two | Polynomial time | Polynomial time |
| Three | Ordinary TI | Ordinary TI |
| Even, at least four | Special orthogonal TI | Special orthogonal TI |
| Odd, at least five | Ordinary TI | Special orthogonal TI |

A problem name in this table denotes equivalence. No strict separation is implied. The odd ungraded result uses a quartic part retained inside a longer local algebra. Degree in the table refers to the last nonzero radical power.

## Further results

* [Cubic polynomials and commutative local multiplication](circuits.md) realizes the special orthogonal problem by one ordinary homogeneous cubic under a single orthogonal change of determinant one. The proof treats the loss of pure cubes under polarization in characteristic three. It also gives an independent-mode formulation on commutative local multiplication tensors with radical cube zero and an additional first-mode metric.
* [Small local products and square-zero radicals](structure.md) gives witnesses and exact signed counts using ordinary TI decisions for split basic algebras with radical square zero. For radical cube zero, local slice rank and semisimple degree give a parameterized bound. A converse uses one large matrix block of even degree and square-zero radical modules. The result in [the matrix note](matrix.md) instead has an odd matrix degree, only one scalar factor and zero radical.
* [Dimension required by a fixed determinant construction](counting.md) gives matching leading terms for encoding special linearity by a single isometric multiplication tensor. For $j=\lceil n/3\rceil$ and $h=n-2j$ the minimum is
$$
          2\sum_{a\in\{j,h\}}\binom na
              +O\!\left(n^2\binom n{\lceil j/2\rceil}\right),
$$
where repeated degrees count once. The lower bound allows arbitrary lift kernels. It concerns a fixed auxiliary algebra acting on a designated free subquotient. It does not exclude reductions that use the entries of the actual input.

## Dependencies and scope

The [single-mode trilinear formulation](../FlagQuotientsAndOrthogonalTensorComparison/eighteen-orthogonal.md) preceded the [associative multiplication formulation](../CoupledClassicalActionsAndMovingAlternatingForms/structure.md). The results here use both. Following the [witness transfer framework](../UniversalEngineReductions/README.md), the proofs distinguish decision equivalence, sign preservation, lift multiplicities and parity. In particular an even factor can be divided out of an exact count but destroys a parity test.

Neither unrestricted reduction
$$
 \mathrm{TI}_{\mathrm{SO}}\ \le_T^p\ \mathrm{TI}
     \quad\text{or}\quad
 \mathrm{TI}_{\mathrm{SL}}\ \le_T^p\ \mathrm{TI}_{\mathrm{SO}}
$$
is established. The first would follow from an ordinary-TI algorithm for the variable metric on a matrix algebra and a line. The second would follow from reducing arbitrary special-linear tensors to special-linear multiplication tensors of Frobenius algebras. These are equivalent reformulations of the outstanding reductions.
