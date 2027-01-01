# Determinant comparison on unbounded tensor formats

These are informal mathematical proofs for independent review. They address [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135). The unrestricted reduction from special-linear to ordinary tensor isomorphism remains open here.

**Main finite-field theorem.** Fix a positive integer $b$. Over an explicitly represented finite field $K=\mathbb F_q$, consider two dense three-tensors of the same format, with the covariant action of three independent invertible matrices. One can decide existence of a comparison with any prescribed nonzero determinants in deterministic time polynomial in the dense input length and $\log q$ on the following class. The exponent may depend on $b$.

Pass to local supports. In the centroid of the source take the canonical product of finite fields and its decomposition into blocks as in [Blocks](Blocks.md). Regard each block over its own field. Each block must pass one of the following tests, possibly after [decreasing complementary-space steps](Reflections.md).

* One mode has dimension at most $b$.
* In some ordering of the sites, the block is concise and has an operator space $S$ of dimension at most $b$ satisfying
  $$
  \dim D-\dim(D\cap A)\le b,\qquad D=\operatorname{Cent}(S).
  $$
  Here $A$ is the algebra of operators on the first site transferable to the second. Take $S$ to be the first projection of the infinitesimal stabilizer, its intersection with $\operatorname{Cent}(A)$, or $\operatorname{Cent}(A)$ itself.

The input supplies no decomposition, field identifications, basis changes, stabilizer or matching. The number of blocks, their field degrees, the length of the decreasing chains, all mode dimensions and all individual pair commutant dimensions may grow. These tests give sufficient families and are checked on the input. Failure of all tests on a block leaves that case outside the theorem.

The finite-field result includes ordinary and special-linear decision. In particular it gives a same-field many-one reduction on the stated class by returning the scalar tensor pair $(1,1)$ on acceptance and $(1,0)$ on rejection. It does not claim to extract a witness.

**Characteristic zero.** [One ordinary comparison](CharacteristicZero.md) proves a direct reduction for an unbounded-format operator class with split semisimple quotients, in polynomially many field operations. It makes no general bit-complexity claim.

## Why the new cases matter

For polynomial multiplication on spaces of degrees at most $a,b$ in characteristic zero or greater than $\max(a,b)$, the dimensions are $a+1,b+1,a+b+1$. All pair transfers are scalar. Their commutants are full matrix algebras, and the tensor has no nontrivial direct-sum decomposition. Yet four operators suffice to recover the relevant action up to scalars. The proof works in unknown bases against arbitrary targets. There are also paired diagonal amplifications for which even the three projected infinitesimal stabilizers all have unbounded dimension. See [Operators](Operators.md).

## How the finite-field proofs fit together

1. [Operators](Operators.md) uses a small space on which conjugation is visible and corrects the residual freedom by actual paired stabilizers. [Reflections](Reflections.md) bounds the determinant exponents through arbitrarily long decreasing chains.
2. [Profiles](Profiles.md) recovers simultaneous power residues from Frobenius acting on components of covers. It also treats a determinant character whose full range may be too large to list.
3. [Blocks](Blocks.md) recovers the individual fields and represents all field identifications and feasible block matches by finite algebras.
4. [Assembly](Assembly.md) computes the combined determinant test. In particular it handles repeated isomorphic blocks, permutation signs, nontrivial field automorphisms and orders of large prime divisors of $q-1$ without factoring $q-1$.

The proofs use the earlier [intertwiner construction](../TensorIsomorphismBySmallCommutants/Sections.md), [component lemma](../TensorIsomorphismBySmallCommutants/Components.md) and [bounded-mode comparison](../TensorIsomorphismBySmallCommutants/FiniteFields.md). All chart arguments are over the algebraic closure until the indicated descent step. Existence is always tested over the original field.
