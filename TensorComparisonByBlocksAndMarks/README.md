# Tensor comparison by label algebras, invariant translations and marked orbits

These are informal proofs for ordinary and special-linear comparison of dense three-tensors over explicitly given finite fields. The three modes are named. Write $N$ for bit length. A bound on ambiguity counts polynomial-time accepting words on a positive input. Negative inputs have none. The results below have different hypotheses.

## A bound from the dimension of a projected stabilizer

View a tensor as a matrix pencil with an $r$-dimensional label space. Over the algebraic closure let $P$ be the projection of the ordinary connected reduced stabilizer to that space. Use a label algebra $R$ computed from the pair, or simply all $r$ by $r$ matrices. Set
$$
                     h=\dim R-\dim P .
$$
The [dimension estimate](Geometry.md) computes an integer $z$ with $z\le h\le2z$. It uses jets only through polynomial order, including in small characteristic. The [triangular transversal proof](Bruhat.md) gives, for each **fixed finite field** of size $q$,
$$
       \text{deterministic time }q^{2h}\operatorname{poly}(N),
       \qquad\text{ambiguity at most }q^{2h}.
$$
This gives polynomial time at logarithmic $z$ and quasipolynomial ambiguity at polylogarithmic $z$, without smoothness or restrictions on matrix sizes. The proof uses two successive unipotent transversals. The second is for a conjugate subgroup determined by the first choice. The only restricted tensor decision subroutine is the earlier [basic label theorem](../TensorDeterminantsBeyondTriangularLabels/Basic.md) over its stated fixed field. The exterior product and diagonal examples show why the dimension matters and why the estimate does not solve all inputs.

At $z=0$ the [exact count](Zero.md) extends to arbitrary explicit fields using a rational maximal torus. For arbitrary fields the [dimension estimate](Geometry.md) gives polylogarithmic smart Unique-SAT queries at polylogarithmic $z$ using the earlier full-order and descent constructions. A separate component-verifier consequence applies with certified dimension. These two deductions depend on the cited structural results, unlike the fixed-field triangular argument.

## A bound from visible blocks

* [Translation quotients](Quotients.md) treats permutation comparison modulo an arbitrary invariant translation subgroup. The subgroup may couple unboundedly many interchangeable pieces. A coprime part becomes ordinary colors by a module homomorphism calculation.
* [Three adjoints](Blocks.md) gives exact counts in total unambiguous polynomial time on a small-cell domain, allowing arbitrary radicals and large multiplicity spaces resolved by covectors. It also gives quasipolynomial ambiguity with polylogarithmically many prescribed-image bits. Both decisions on the small-cell domain belong to UP and coUP.
* [Short lists](Pins.md) gives $O_a(1+n\,2^{-a(\log_2(n+1))^{1/3}})$ bits of choice besides unique arithmetic at multiplicity one, with $n$ total concise dimension. Neither smoothness nor a small orbit of the coefficient class is required. The bound extends to certain higher multiplicities. It is sublinear in dimension and can exceed every polylogarithm.
* [Several lists](Sampling.md) gives an index formula for the number of accepting words and a smart-query bound independent of a general unique-maximum theorem. A random generation condition gives UP/poly and, with randomized order recovery on both sides, coNISZK.

## Noninteractive tests

The [signed-bit test](Signs.md) gives NISZK for **marked isomorphism** on equivalent bases with known orbit size if either mark orbit is polynomial. A polynomial mark alphabet with a known number of orbits gives both NISZK and coNISZK. The [hierarchy test](Hierarchy.md) gives coNISZK with source prefix orders, small successive losses and a controlled initial ratio. It allows a superpolynomial final ratio and applies to ordered projective marks recoverable from ordinary tensor inputs.

The work uses no computation as mathematical evidence. The cited research lemmas are dependencies, not independent certifications of all their proofs. No priority claim is made. The arguments do not establish unrestricted quasipolynomial ambiguity, FewP, UP/poly, coNISZK, polylogarithmic smart queries, or a general reduction between the two determinant conventions.
