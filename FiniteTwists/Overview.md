# Isomorphism, counting width and integral tensors in triangle-free graphs

There are two distinct questions about recovering a matrix from a graph. Can one define the incidence relation without first choosing coordinates? Can one identify the resulting incidence structure up to permutation? Here the first task admits a fixed five-variable definition. The second can retain the full input isomorphism problem.

## Main statements

**A finite reduction.** Every nonempty simple graph $`X`$ on $`n`$ vertices has a [lift](Lift.md) on $`580n`$ vertices of degree $`145n+1`$. The lift is triangle-free, has diameter two and chromatic number four, and realizes every triangle-free extension by one vertex over at most three vertices. Every input isomorphism lifts in exactly two ways, related by one global involution. All output isomorphisms arise this way. In particular isomorphism on this image is polynomial-time equivalent to general graph isomorphism. The same holds separately for canonization.

**Width.** All outputs have the same ordinary four-variable theory. For every $`k\ge5`$ the lift preserves and reflects both ordinary $`k`$-variable equivalence and $`k`$-variable equivalence with counting. With counting this is the usual comparison with $`(k-1)`$-dimensional Weisfeiler–Leman refinement in the convention of [Cai, Fürer and Immerman](https://people.cs.umass.edu/~immerman/pub/opt.pdf). The [finite satisfiability theorem](FiniteTruth.md) gives a separate sharp threshold. Existence of a finite model in the image is decidable for four variables and computably enumerable complete for five.

**An integral invariant.** For connected bases and a fixed nontrivial finite abelian group $`A`$, a [twist construction](Smith.md) gives uncolored graphs with a canonically specified zero-one tensor. If $`\delta`$ is the total twist, the torsion subgroup of the cokernel of a transposed flattening is exactly
```math
A/\langle\delta\rangle.
```
Together with the recovered base, this invariant is complete on this family. For a common base, graph isomorphism coincides with mutual integral tensor restriction. The statement transfers through the lift.

**Simultaneous separation.** For each prime $`p`$ and $`a\ge2`$, the [separation theorem](Separation.md) gives families at arbitrarily large orders. For arbitrarily large common orders $`N`$ there are $`a`$ nonisomorphic lifts from one base with the properties in the table, for some $`c=c(p,a)>0`$.

| Test | Result across the $`a`$ graphs |
| --- | --- |
| Counting logic with up to $`\lfloor cN\rfloor`$ names | Agreement |
| Adjacency spectrum | Agreement |
| All mode flattening ranks of the specified tensor over every field | Agreement |
| All real singular values of those flattenings | Agreement |
| Closed tensor contractions of index treewidth below $`\lfloor cN\rfloor`$ | Agreement |
| Torsion orders of the transposed incidence flattening | $`p,p^2,\ldots,p^a`$ |

For instance take $`A=\mathbb Z/4`$. Twists zero and two have quotient groups of orders four and two. Reduction modulo two loses that difference, and passing to any other field does not restore it in the flattening ranks. Integral minors retain it. For fixed $`p,a`$ the least index treewidth of a distinguishing contraction is $`\Theta(N)`$, also true of the least treewidth of a distinguishing graph homomorphism count. The examples therefore give a complete invariant on a specified class together with a precise limit on substituting particular field and spectral tests.

## What the lifted adjacency spectrum sees

There is also a direct spectral calculation for the reduction. Put $`r=145n`$, let $`M`$ be its square incidence matrix and let $`J`$ denote an all-ones matrix of the indicated size. Split vectors into those constant on matched pairs and those alternating on matched pairs. The adjacency operators on these subspaces are respectively
```math
\begin{pmatrix} I&J\\ J&I\end{pmatrix},
\qquad
\begin{pmatrix}-I&J-2M\\(J-2M)^{\mathsf T}&-I\end{pmatrix}.
```
Indeed a matching edge preserves the constant vector and negates the alternating one. A cross matching interchanges the two bits precisely at a matrix one. Thus the eigenvalues are $`1+r,1-r`$, another $`2r-2`$ copies of $`1`$, and $`-1\pm s_i`$ for the singular values $`s_i`$ of $`J-2M`$.

Write $`H`$ for the fixed within-block incidence matrix with root entry zero, and $`e`$ for the root position in both orderings. Then
```math
M=I_n\otimes H+A_X\otimes ee^{\mathsf T}.
```
Consequently orthogonal similarity of input adjacency matrices by a matrix fixing the all-ones vector implies cospectrality of lifts, by tensoring that matrix with $`I_{145}`$. This includes cospectral regular inputs of the same degree, since orthonormal eigenbases can start with the normalized all-ones vector. The full incidence matrix can thus retain isomorphism information lost by this spectral reduction.

## Scope

The lift uses the finite matching construction described by [Even-Zohar and Linial](https://arxiv.org/abs/1306.5637), with a fixed asymmetric arrangement of markers to recover the input. The twist argument uses the classical parity construction and finite abelian group theory. Background and the precise dependencies are given next to the proofs. No priority claim is intended.

These results do not give a polynomial-time isomorphism test for arbitrary graphs. The reduction allows a direct way to check any proposed complete invariant on the restricted class. Composing such an invariant with the lift must distinguish every input pair. Neither bounded counting width nor the collection of specific contraction and spectral data above meets this requirement. The separation concerns the tensors and tests defined here, and makes no assertion about an unspecified family of tensor functionals.
