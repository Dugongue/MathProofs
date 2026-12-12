# Simultaneous tensor determinants beyond triangular labels

**Status.** Informal proofs of restricted results on [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135). The unrestricted reduction of special-linear tensor isomorphism to ordinary tensor isomorphism remains open.

Write a tensor as $A:V\to\operatorname{Hom}_k(X,Y)$. A transporter to $B$ satisfies
$$
 hA(v)=B(fv)g\quad\text{for every }v\in V .
$$
The simultaneous determinant set consists of $(\det f,\det g,\det h)$ on these same transporters. The triple $(1,1,1)$ decides special-linear equivalence. Dualizing a mode inverts its determinant. We call $V$ the label space since its coordinates index matrices.

## Results

Except where indicated, $k$ is a fixed finite field. Bounds in the hypotheses are fixed constants. The other two maps are unrestricted apart from the tensor equation and the determinant request.

| Hypothesis | Deterministic conclusion |
|---|---|
| The label maps form a translate of the units of a given algebra. Modulo the radical each simple factor is a field of arbitrary degree or a matrix algebra of bounded dimension over $k$. | [Polynomial-time determinant decision](Mixed.md). The radical may be noncommutative and of unbounded nilpotence class. |
| The label maps form a translate of any given subgroup of block upper triangular matrices with bounded block sizes. | [Polynomial-time determinant decision and witnesses](Blocks.md). |
| A permutation group given by generators acts linearly on the labels. Its nonabelian composition factors have bounded order. | [Polynomial-time determinant decision and witnesses](Reduction.md) for a translate of its image. The permutation degree counts in the input. |
| A recoverable unordered family of subspaces in one mode has a pointwise stabilizer algebra satisfying the first row. | [Polynomial-time Turing reduction to ordinary TI](Unordered.md) with arbitrary permutations, including full symmetric groups. |
| Additional factors $\operatorname{Mat}_2(E)$ of unbounded field degree have a natural submodule with a detectable rank drop in a single pencil or a pair related by Frobenius. | [Polynomial-time Turing reduction to ordinary TI](GL2.md). No oracle is needed for boundedly many such factors, or for the specified small rank-drop sets. |
| A cube of even side $n$ passes a test using a cubic relation, three distinguished directions and a cyclic basis. Assume odd $q\ge7$ and $\operatorname{char} k\nmid n$. | [Polynomial-time decision and witnesses](Rigid.md) over fixed fields. [Uniform decision and one ordinary witness](PrimeFields.md) in polynomial time in $n+\log q$ for varying fields. |

The first three rows concern specified label restrictions. They apply to raw tensors if constructible restrictions cover all possible transporters. [Repeated summands](Application.md), the examples in [Unordered](Unordered.md) and [Frobenius-related pencils](GL2.md) give intrinsic instances. On any class with polynomial-time decision, outputting a fixed yes or no pair gives a same-field many-one reduction. The Turing reductions in the table use several ordinary TI queries.

## Why high minimum rank is compatible with recovery

The [rigid cube construction](Rigid.md) has only scalar automorphisms of product one even as a group scheme over the algebraic closure. For every sufficiently large admissible $n$ over each fixed field in its range there are examples whose smallest contraction rank across all three modes and all nonzero geometric directions is
$$
 n-(\sqrt 2+o(1))\sqrt n.
$$
The leading constant is optimal for the symmetrizable inputs in the construction. The recovery uses a plane defined by linear syzygies of a quadratic map. The rank drops occur in a quotient pencil on this plane. A separate probability argument in Section 6 locates the minimum geometric contraction rank of a uniform random cube over any fixed finite field within one of the projective dimension bound, with probability tending to one. That assertion concerns ranks only.

For varying finite fields, [the uniform argument](PrimeFields.md) reconstructs a unique normalized transporter by simultaneous linear algebra on rational directions. The special-linear witness problem on this class reduces to extracting two scalar roots. The converse uses a supplied accepted cube. Assuming the extended Riemann hypothesis for Dedekind zeta functions announced by Alpöge, deterministic polynomial-time witnesses follow in bounded extension degree, including all prime fields in the stated range. The note also states a separate sufficient factoring hypothesis for arbitrary degrees. Neither assumption is needed for decision.

## Guide to the proofs

* [Basic algebras](Basic.md) treat arbitrary field factors and radical extensions. The smooth part of a parameter group is handled explicitly, while the remaining multiplicative cosets can be retained symbolically. Two endpoint stabilizers account for changes by an unknown parameter.
* [Block groups](Blocks.md) and [mixed multiplicity spaces](MixedBlocks.md) justify the recursive splittings used in [the mixed theorem](Mixed.md). [Affine comparisons](Affine.md) handle a field multiplier together with central translations. The [permutation group argument](Reduction.md) also uses these comparisons.
* The supporting proofs for [split actions](Torus.md), [descent](Descent.md), [one extension field](Smooth.md), [simple bimodules](Vertex.md), [several fields](Arbitrary.md), [commutative radicals](Radical.md), [triangular actions](Triangular.md), [subgroup operations](Subgroups.md) and [intrinsic label subspaces](Application.md) are included for completeness.

The easy reduction from ordinary TI to special-linear TI pads each mode by one unused coordinate. A transporter extends on each added coordinate by the inverse determinant. Conversely a padded isomorphism identifies the contraction kernels and the tensors on the quotients by those kernels. The original kernels have equal dimensions and can be matched freely. For the hard direction, none of these arguments produces suitable subspaces, a label restriction or a cyclic basis on every input.
