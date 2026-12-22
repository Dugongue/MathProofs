# Three exact thresholds and recovery bounds

These are informal proofs. The first uses the split-quadratic method for inner dimension two. The second uses the dimensions of border-subrank loci. The third concerns moment tensors on an orthogonal family of Gaussian mixtures.

## 1. Exact cost and direct sums for exterior products

Let $n_i\ge2$ for $1\le i\le b$. For independent input pairs $(x^{(i)},y^{(i)})$ of vectors of length $n_i$, compute all coordinates of all $x^{(i)}\wedge y^{(i)}$. Put $n=\sum_i n_i$ and $D=\sum_i\binom{n_i}{2}$.

**Theorem.** Over every field of characteristic different from two the exact number of nonscalar multiplications and divisions with free affine operations is $D+n-b$. The same value is the ordinary tensor rank of this simultaneous bilinear map. The lower bound holds in every characteristic. The division-free equality holds over any nonzero commutative ring with two invertible.

Formal identities are required, including over finite fields. The argument adapts §§1–2 of [Inner two matrix products](../HexagonCrossoverTheoremsDec2026/InnerTwoMatrixProducts.md). Here no restriction is imposed on sharing gates across blocks.

**Upper bound.** In each block put $d_i=x_i y_i$ as notation only. On the edges of a spanning tree compute both products

$$
(x_i-x_j)(y_i+y_j),\qquad (x_i+x_j)(y_i-y_j).
$$

Their half-sum gives $d_i-d_j$ and their half-difference gives $x_i y_j-x_j y_i$. Tree paths now supply every diagonal difference for free. On each remaining pair compute just the first product and subtract the diagonal difference. This costs one product per output and one extra per tree edge. All products separate the two input vectors.

**Lower bound.** Extend the field to an algebraic closure and translate to a point where all divisors are defined and nonzero. The homogeneous quadratic outputs are unchanged. Each paid gate adds at most one split quadratic to the span of quadratic parts. For multiplication the new term is the product of the linear parts. For $W=U/V$ the quadratic term is $(U_2-V_2W_0-V_1W_1)/V_0$, using subscripts for homogeneous degrees.

Let $W$ now denote the span of the resulting split quadratics, containing the $D$-dimensional output space $Y$. Write $k=\dim(W/Y)$. Choose $k$ products giving a quotient basis. For each choice of one linear factor from every product in the full list, its common kernel $K$ lies in the zero set of all outputs. In each block its projection is therefore a linear space of matrices with columns $x,y$ of rank at most one. Such a nonzero space has either a common column line or a common row line. Indeed two rank-one matrices with both pairs of lines distinct sum to rank two, and two distinct column lines force the same row line for every nonzero member.

In each block choose a row line avoiding all fixed row lines of the finitely many projections of the latter type. Let $S$ impose these chosen row lines on all matrices, so $\dim S=n$. Every $K$ meets $S$ in dimension at most $b$, since in each block either the projection vanishes there or the common column line leaves at most one dimension.

Inside $S$ kill one factor of each of the $k$ quotient basis products. The resulting linear space has dimension at least $n-k$. Every output vanishes on $S$, so every product vanishes on this space. It lies in the finite union of the $K$ and therefore in a single one over the infinite field. Hence $n-k\le b$, giving the lower bound. Tensor decompositions yield scalar algorithms, proving the tensor rank assertion as well. Reduction modulo a maximal ideal gives the division-free ring lower bound.

## 2. A Hall criterion for simultaneous border-subrank thresholds

Work over $\mathbb C$. For each tensor space $V_i$ fix a positive feasible threshold $r_i$ at most its smallest mode size. Let $c_i$ be the codimension of the closure of the locus of tensors of border subrank at least $r_i$. These integers are given by the dimension formula in [Exact generic border subrank, §1](../ExactGenericBorderSubrank/Proof.md).

Take shared parameter blocks $\mathbb P^{a_j}$ for $1\le j\le h$. Tensor $i$ has entries that are independently generic multihomogeneous forms of a common multidegree for that tensor, positive precisely in the blocks $N_i$. Thus whether an entry array attains a positive border-subrank threshold is well-defined on projective parameters by scalar invariance. A zero array fails the test.

**Theorem.** Generic coefficients admit a common parameter attaining every threshold exactly when every subset $I$ of tests satisfies

$$
\sum_{i\in I} c_i \ \le\ \sum_{j\in\bigcup_{i\in I} N_i} a_j.
$$

When feasible, the common solution set has dimension $\sum_j a_j-\sum_i c_i$. For three equal modes of size $r_i$ at maximal threshold one can substitute $c_i=2\binom{r_i}{3}$ by the cited formula. In particular the condition detects competition for a shared subset of variables even if total dimension is sufficient.

**Proof.** The threshold sets are constructible. For instance the relation that a fixed diagonal tensor belongs to an orbit closure is constructible by the family description in the cited proof, or by stratifying the orbit-map family by fibrewise closure. For the latter argument, on each irreducible parameter base take the closure of the image of the group times the base in the relative tensor space. This closure is irreducible and the image contains a dense open by Chevalley. Over a dense open of the base its complement has smaller fibre dimension than every component of a closure fibre, by the fibre dimension theorem and the lower bound for component dimensions over a smooth base. Hence the image is fibrewise dense there. Continue on the remaining closed base by Noetherian induction.

At a fixed parameter, evaluation of coefficients onto all requested tensor spaces is surjective and linear after local trivialization. The incidence for a subset of tests therefore has codimension the sum of its costs over its relevant parameter blocks. If the inequality fails its projection misses generic coefficients. The same count gives the claimed upper dimension bound for generic fibres of the full incidence.

Conversely allocate $c_i$ distinct scalar coordinates to each test from its permitted blocks without reusing any coordinate. This is Hall's marriage theorem with $c_i$ copies of test $i$ and $a_j$ copies of block $j$. For each test choose a smooth locally closed piece of the actual threshold set of codimension $c_i$ and a point in that piece. Such a piece exists by constructibility. Work at the origins of standard affine charts of the parameter blocks. Choose coefficient values giving these target points and prescribe the first derivatives in the allocated coordinates to project to a basis of each normal space, setting the other derivatives to zero. This is possible because every permitted multidegree includes the constant and each permitted linear monomial after dehomogenization.

The derivative in the parameters now surjects onto the direct sum of the normal spaces. The implicit function theorem gives solutions in those pieces for a Euclidean-open set of coefficients, with local dimension equal to the asserted difference. Equivalently this smooth incidence projects dominantly and has that generic fibre dimension. Its image contains a Zariski open by Chevalley. This argument uses actual threshold points, avoiding false witnesses on the boundary of a threshold closure.

## 3. Fifth moments separate the entire fourth-moment symmetry orbit

Consider complex Gaussian moment parameters with fixed nonzero weights $w_i$ summing to one and fixed means $\mu_i\in\mathbb C^n$, for $1\le i\le k$. Define the bilinear pairing $\langle a,b\rangle=\sum_i w_i a_i b_i$. Let $L$ be spanned by the all-ones vector and the columns of the mean matrix. Assume $L$ is nondegenerate and put $m=k-\dim L$, $d=\binom m2$. Write $G$ for the orthogonal group fixing $L$ pointwise, of dimension $d$.

For a direction $v$ put $a_i=\mu_i^t v$ and $S_i(v)=v^t\Sigma_i v+a_i^2$. Act on the vector of quadrics $S$ by $G$, subtracting the original $a_i^2$ to recover the new covariances. This is the symmetry from [Fourth moments, Theorem 1 and Remark (iii)](../FourthMomentsNeverIdentifyNPlusTwoGaussians/README.md). Indeed the first four directional moments depend on $S$ only through $\langle1,S\rangle,\langle a,S\rangle,\langle S,S\rangle$ when means and weights are fixed, by the univariate Gaussian formulas.

**Theorem.** Suppose the means are pairwise distinct and $2d+1\le\binom{n+1}{2}$. For generic covariances, measuring the fifth directional moments in $2d+1$ generic directions distinguishes **all** members of this orbit simultaneously. To distinguish the original member from every other orbit member, $d+1$ directions suffice under the weaker bound $d+1\le\binom{n+1}{2}$. In particular at $k=n+2$ with affinely spanning means, one generic fifth moment breaks the reflection ambiguity. This is an orbit-separation result. Other potential components of a fourth-moment fibre are outside its scope.

**Proof.** With $a$ fixed, the fifth moment as a function of the raw second moments $z$ is

$$
P_a(z)=\sum_i w_i(15a_i z_i^2-20a_i^3z_i+6a_i^5),
$$

by substituting the variances $z_i-a_i^2$ in the Gaussian formula. Choose $s$ directions as in the relevant assertion. Generically each gives distinct entries of $a$, and evaluations of quadrics at the directions are independent. For the latter, coordinate vectors and their pairwise sums give a full independent list. Therefore the $s$ values of $S$ range independently over $s$ copies of $\mathbb C^k$ as covariances vary.

For $g\ne h$ in $G$, the difference $P_a(gz)-P_a(hz)$ is a nonzero polynomial. Otherwise equality of quadratic parts and orthogonality imply that $gh^{-1}$ commutes with the diagonal matrix with entries $a_i$. Its spectrum is simple, so this commuting element is diagonal, and fixing the all-ones vector makes it the identity.

Thus each fixed distinct pair costs at least one independent equation per direction in the space of covariance tuples. Allowing the pair to vary adds at most $2d$ dimensions. For $s>2d$ the collision incidence therefore projects into a proper closed subset after taking closure. With $h$ fixed to the identity the same argument costs only $d$ parameters. This proves both assertions.
