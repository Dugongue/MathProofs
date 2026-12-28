# Special orthogonal comparison and alternating forms

Research notes for review. We study deterministic polynomial-time Turing reductions over $\mathbb F_3$. Ordinary tensor isomorphism (TI) uses independent general linear maps in three ordered slots. Special-linear tensor isomorphism requires determinant one in each slot. The motivating problem is [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).

## Four questions

A comparison of named spaces, linear and bilinear maps and pins marks one based space for a determinant test. The [original intermediate problems](../IntermediateProblemsInTensorOrientation/fourteen-middle.md) include the following.

* $O_0$ asks for positive sign when the space has a named nonsingular symmetric form. We also use $O_r$ for a symmetric form with radical of dimension at most $r$.
* $A$ asks if a source automorphism has negative sign.
* $C$ asks if there is a positive comparison, promised that every source automorphism is positive. An empty comparison is allowed.
* $L_r$ bounds the dimension of the measured space by $r$. Our main unresolved example here is $r=\lceil(\log_2 N)^2\rceil$ for input size $N$.

If the ordinary comparison succeeds and $A$ holds, precomposition realizes both signs. Otherwise the promise of $C$ holds. Together $A$ and $C$ recover the full special-linear problem by testing the seven nonempty products of three signs. Separately their general positions are unresolved. In particular this work proves neither endpoint identification for any of the four unrestricted candidates, and no strict separation.

## Results and how to read the proofs

**1. [Orthogonal recovery and exact width](algebra.md).** On the designated $n$-space let $G$ be the image of the actual source automorphisms in the orthogonal group $O$. For a promised upper bound $d_0$ on $\nu_3([O:G])$, the full projected comparison coset is recoverable using ordinary TI decisions at cost
$$
               3^{O(\sqrt{d_0+1})}\operatorname{poly}(N).
$$
Logarithmic-squared loss suffices for polynomial time. This index is taken inside the orthogonal group. The method does not need a known subgroup or a flag. It uses the quadratic equations of the orbits of subgroups of isotropic shears. Passing to a perpendicular quotient preserves the local flag bound. Sections 2–5 also treat the symplectic projection.

Sections 6–10 answer a different, exact question. How wide must a **fixed system** of ordinary tensors of order at most three be to impose special orthogonality on a free orthogonal vertex? Width means largest vertex dimension, before ordinary decision packing. For sufficiently large dimensions the answer is as follows.

| Space | Least width | Lifts in the construction |
|---|---:|---:|
| Dimension $2m+1$ | $2^m$ | 2 |
| Dimension $2m$, split | $2^{m-1}$ | 2 |
| Dimension $2m$, nonsplit | $2^m$ | 2 |

Requiring an odd number of lifts raises the width to order $(3/2^{2/3})^n/\sqrt n$. The same order suffices for a unique lift. With a homogeneous orthogonal basis both odd and unique minima are exactly $\binom n{\lceil n/3\rceil}$. This distinction is important in [transfers that count and convert witnesses](../UniversalEngineReductions/README.md). The narrow construction has an even kernel and loses the comparison bit if its extensions are counted modulo two.

**2. [Two alternating forms versus three](circuits.md).** Put $A_{j,r}$ for the sign problem on a designated space with $j$ individually named alternating forms of noncommutative corank at most $r$. This corank is the least normalized rank deficit allowing matrix coefficients, with the precise infimum in the proof. Other diagram data remain unrestricted. Then
$$
             A_{2,r}\equiv L_r,\qquad A_{3,r}\equiv O_r .
$$
At full noncommutative rank two forms reduce to ordinary TI, while three give precisely the special orthogonal problem. This holds even for triples all of whose scalar combinations are singular over every extension. It also holds in the corresponding reversal and fixed-sign versions. The construction explains why an invertible scalar combination is too strong a hypothesis to describe the three-form case. The proof does not assert that the two complexities differ.

**3. [Dual simple factors and local index bounds](structure.md).** The determinant reduces to signs on certain unpaired general linear factors and orthogonal factors. If every contributing general linear degree over its own center is logarithmic, one special orthogonal test suffices. Fixed signs stay fixed. For large degrees a small two-part loss on an isolated factor forces an actual reversal. Section 3 combines this criterion with the orthogonal and general linear three-part algorithms along one stabilizer chain.

**4. [Reversal and exchanges of rigid objects](counting.md).** Detecting one hidden orthogonal reflection has query rate $3^{n/2+o(n)}$ for polynomial width and polynomial numbers of copies. A second theorem treats attempts to read a fixed sign by permuting and exchanging copies of rigid objects. Even all statistics invariant under conjugation of the compatible subgroup yield an exponential obstruction there. In both models only designated hidden maps can be accessed. Neither bound applies to arbitrary reductions reading the input tables.

## Remaining gap

The final sections of [the alternating-form proof](circuits.md) show that allowing arbitrarily many special orthogonal constraints still cannot impose unrestricted special linearity in a fixed system below the general linear width threshold. In the related hidden-reflection model with designated dimension $d=\lceil(\log_2 N)^2\rceil$, reducing the allowed radical to $R$ with $d-R=\omega(\log N)$ requires superpolynomially many auxiliary tests for polynomial width and copies. These are restrictions on particular strategies.

For actual inputs a large rigid section may have an unknown comparison sign and large index losses at both primes. Nor does the dimension bound $d$ imply the numerical loss bound in Section 1. A complete endpoint reduction still needs a way to exploit the given tables in cases like these. The notes make no historical priority claim.
