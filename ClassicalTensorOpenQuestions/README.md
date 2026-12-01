# Classical tensor isomorphism and code equivalence

This work studies Questions 1.8–1.11 of Chen, Grochow, Qiao, Tang and Zhang's paper on tensor isomorphism under classical groups. The new results below use worst-case input guarantees in the specified models. [The paper's open questions](https://arxiv.org/html/2306.03135v2#S1.SS5)

## Question 1.8

Real monomial code equivalence for rational generator matrices is graph-isomorphism complete. It allows arbitrary nonzero real coordinate scalars. The reduction uses a canonical positive diagonal scaling and a quantitative rational separation argument. Shared quantization of approximate projectors produces an exact graph comparison. The same method decides determinant-one real monomial code equivalence using a graph-isomorphism oracle. Over Gaussian-rational inputs, the normalized Hermitian projector gives a graph reduction when its threshold graph has bounded induced cycle length. [Real proof](Monomial.md) · [Complex extension](ComplexMonomial.md)

The general hardness direction for definite real orthogonal and complex unitary tensor isomorphism remains unresolved. The symplectic equality and the finite-field hyperbolic reductions were already established in earlier work.

## Question 1.9

The general special-linear containment remains open. The monomial result above also decides arbitrary prescribed rational determinants using a graph-isomorphism oracle. It computes a determinant coset by lifting signed permutations and using the sizes of the matroid components. The reverse inclusion for tensors uses one unused coordinate per mode to correct each ordinary transporter's determinant. [Monomial determinant algorithm](Monomial.md) · [Earlier ternary determinant results](https://github.com/Dugongue/MathProofs)

## Question 1.10

With a displayed quadratic finite-field extension, unitary isomorphism over the extension and ordinary TI over its fixed field are deterministically equivalent, uniformly in the characteristic and field degree. The construction gives zero-error expected polynomial time on variable finite-field inputs without a supplied quadratic presentation. In the same-field model the unrestricted uniform forward direction is equivalent to quadratic field ascent for ordinary TI. A separate deterministic one-query result settles the same-field direction when every self-adjoint centroid block has an odd rational component group. Exchanged blocks can have even component groups, as can the group of the full tensor. [Proofs](Unitary.md)

The fixed-characteristic same-field reduction and the complex case predate this work. [Lysikov and Walter, complex unitary reduction](https://arxiv.org/html/2411.04639v2)

## Question 1.11

An explicit hyperbolic multiplicity space gives ordinary TI completeness for formed tensor isomorphism, including nonsymmetric and degenerate atoms and mixed real signatures with sufficient Witt width. A separate deterministic transporter algorithm over fixed odd finite fields works for arbitrary ordered form tuples when the largest simple factor of the adjoint algebra has dimension \(O(\log L)\) for input length \(L\). Its time is \(q^{O(A)}\operatorname{poly}(L)\) for largest simple-factor dimension \(A\). It returns both a witness and stabilizer generators, giving the exact determinant profile. [Proofs](Forms.md)

## Verification

The reductions and algorithms have written proofs. An independent Lean kernel and axiom audit verified the integer scale identity for a four-cycle. The finite controls exercised 384 signed roundings, distinguished an exact chart relation from a \(2^{-92}\) perturbation, checked the norm construction over 14 prime base fields, and checked the adjoint identity for all 81 two-dimensional ternary forms. The full convex optimization and tensor-group algorithms are proved on paper. [Lean lemma](Core.lean) · [Rounding controls](check.py) · [Field controls](fields_check.py)
