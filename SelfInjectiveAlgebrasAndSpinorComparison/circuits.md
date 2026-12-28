# Exact counting with simultaneous spinor conditions

## 1. The claim

Use the dense tensor model of [Exact signed counting for tensor isomorphism over finite fields](https://hexagonmath.org/pdf/2612.09926v1), over an explicitly presented finite field $k$ of **odd** characteristic $p$. Besides arbitrary products of determinants we allow nonsingular symmetric metrics on named spaces and arbitrary simultaneous binary linear equations on the spinor signs of the corresponding isometries. Use common metric coordinates on each measured space, or supply the two identifications with one common model. Additional forms on that space are ordinary tensor data. Include the distinguished metrics themselves in those data. A determinant can enter a binary equation through its square class.

**Theorem.** The resulting unrestricted comparison problem is in $\mathsf{SPP}\cap\mathsf{ListP}$. In the unsigned count one can use the same input-dependent scale and score construction as for ordinary tensors. This includes first-mode $\Omega$ comparisons in [the matrix construction](matrix.md).

This result uses the earlier [signed proof](../TensorIsomorphismSPPAudit/proof.md) and [positive count](../PowerCountsAndWitnessSeparation/structure.md). We give the extension of their section tests below. In particular a spinor condition on a graded projection cannot just be evaluated on its block diagonal lift. That lift may fail to be an isometry.

We use the reflection convention of [Section 1 of the matrix note](matrix.md), valid over every field in the stated range, identifying a square class with a bit by the quadratic character. The spinor sign is a homomorphism and vanishes in additive notation on groups of odd order. Values on explicit maps are computed by orthogonalization and reflections.

## 2. Isometries with a graded constraint

Choose a flag and a splitting on each named space. The flags need not be isotropic. Let $\pi$ take an invertible flag-preserving map to its maps on the graded pieces. Its kernel $U$ is a $p$-group. Suppose the allowed graded maps have the form
$$
                           r t,\qquad t\in A^\times,
$$
where $A$ is a unital commutative reduced algebra in the graded block endomorphisms and $r$ is graded invertible. We first ask for a map respecting **only the metrics** and this graded constraint. No sign or other tensor condition is imposed.

**Reference lemma.** In polynomial time with uniquely verified field transcripts one can produce such an isometry and its graded parameter, or certify there is none. The analogous problem with a specified exact graded map is solvable by linear algebra and powering.

Here and below use the [field conventions](../TensorIsomorphismSPPAudit/fields.md). In particular a factorization into sorted distinct monic irreducibles with multiplicities is uniquely verified by multiplication and irreducibility. This is sufficient on a counting branch. No assertion about deterministic polynomial time for general factoring is needed.

**Proof.** It suffices to use the measured vertices. Projecting $A$ onto them discards a subset of its field factors. Any unit in the image lifts by taking one on the discarded factors. Fill unmeasured vertices by the resulting graded maps. If there is no measured vertex the assertion is immediate. Omit zero spaces.

Pull the target forms back by the split lift of $r$. Denote the source and pulled-back target metrics by $B,B'$ in block diagonal notation over the vertices. Let $D$ be the algebra of vertex-preserving flag endomorphisms whose graded parts lie in the projected $A$. The graded kernel in $D$ is nilpotent. Write
$$
 x^*=B^{-1}x^tB,\qquad x^\dagger=B^{-1}x^tB',\qquad
 C=D\cap D^*,\qquad L=\{x\in D:x^\dagger\in D\}.
$$
Then $C$ is an algebra stable under $*$ and $L$ is a right $C$-module. Both are obtained by linear equations. An isometry belongs to $L$ since its adjoint is its inverse.

The image $\overline C=\pi(C)$ is a product of fields. Its kernel in $C$ is the radical, since that kernel is nilpotent and the quotient semisimple. Thus $*$ descends to $\overline C$. To get a unit $x_0$ in $L$, for each primitive idempotent $e$ of $\overline C$ choose a basis vector of $L$ whose graded part times $e$ is nonzero. Multiply it on the right by a linear lift of $e$ in $C$ and sum the results. Test that the sum is a unit, rejecting on failure or missing component. To see completeness, if $y\in L$ is a unit then $y^\dagger$ is a unit as well, with both inverses in $D$ by Cayley–Hamilton. For $x\in L$, $y^{-1}x$ and its $*$-adjoint $x^\dagger(y^\dagger)^{-1}$ lie in $D$. Thus $L=yC$. Each chosen nonzero component is then the component of $\pi(y)$ times a nonzero field element, hence invertible on that component. The sum is a unit as claimed.

Now $M=x_0^\dagger x_0$ is a self-adjoint unit of $C$. Solve $c^* M c=1$ first modulo the radical. On a pair of exchanged fields choose one coordinate to be one and solve for the other. Self-adjointness gives the remaining equation. On a fixed field with trivial involution this is a square-root test. On a fixed field with nontrivial involution this is a quadratic norm equation with right side in the fixed field. A square right side is the norm of a fixed-field square root. For a nonsquare, start at $-1$ in the larger field and repeatedly take the first root of the current element while a square root exists. The result generates the Sylow two-subgroup of its cyclic unit group, since each step doubles the order. Its norm generates the Sylow two-subgroup of the smaller field and is a nonsquare. Divide the right side by that norm, solve the square case and multiply back by the chosen element. The number of steps is bounded by the bit length of the field order. This procedure and the decomposition of $\overline C$ use the unique field transcripts above.

Lift the resulting unit linearly to $c\in C$ and set $N=c^* M c$. This is self-adjoint and differs from one by a nilpotent. For a power $p^a$ at least the total dimension, $N^{p^a}=1$. Consequently
$$
                       x_0 c N^{(p^a-1)/2}
$$
is an isometry. Restore $r$. Conversely an isometry would solve the quotient equations by $L=x_0C$, so all rejections are sound.

For an exact graded map pull back by its split lift. Solve the linear conditions $x\in L$, $\pi(x)=\pi(x^\dagger)=1$, taking the scalar graded algebra. Such a solution is a unit and the same powering with $N=x^\dagger x$ corrects it without changing its graded part. Two isometric lifts of the same graded map differ by an isometry in $U$, hence have identical spinor signs. This proves the lemma.

## 3. Complete sections and their two-parts

We explain the tests for a projection through a flag. The unflagged case uses one level per space. Temporarily omit the spinor equations. With all metrics retained, solve for the $t\in A^\times$ for which some flag-preserving lift of $rt$ meets all ordinary conditions. The [graded calculation](../TensorIsomorphismSPPAudit/defining.md) gives Laurent monomial equations in the field coordinates of $t$. Carry it through the last level before any spinor test. Intermediate projections only need ordinary character tests. Partial matches of a metric are never used as isometries. Use the [scalar arithmetic](../TensorIsomorphismSPPAudit/fields.md) to detect emptiness.

For a nonempty section the reference lemma gives an actual metric isometry $z$ with graded part $rt_0$. It need not respect any of the other data. Substitute $t=t_0 c$ into the equations. Every solution $c$ now has an isometric self lift on the measured source spaces, by composing an actual lift of $rt$ on the left with $z^{-1}$. The subgroup of such graded self maps carries a well-defined spinor homomorphism, because the kernel on isometries is a subgroup of $U$. Write $\chi$ for its vector of bits. If $c_2$ is the two-primary component of $c$, then
$$
      \text{spinor bits of any actual lift of }rt
                 =\text{bits of }z+\chi(c_2).                     \tag{1}
$$
Indeed $c_2$ is a power of $c$ and the complementary component has odd order.

Laurent equations split independently into primary parts, since each embedding and power respects the primary decomposition. All parts are nonempty by the first check. Each two-primary solution consequently extends to a full solution, and every ratio of two such solutions also lifts to a metric self map. This justifies evaluating $\chi$ on both a particular two-primary solution and generators of its homogeneous kernel, even though these individual graded maps need not lift to solutions of the original tensor system.

Use the common cyclic group of order $M=2^a$ in a field having maximal two-part among the fields in the equations and tests. Move components through intersection fields as in the scalar arithmetic cited above. A generator is obtained by the successive square roots starting at $-1$ used in Section 2. Recover exponents one bit at a time. After removing the previous low bits, raising to $2^{a-1-i}$ gives the sign of bit $i$. Use the substitution by the power $M/m$ for a variable of allowed order $m$, and diagonalize the resulting linear system modulo $M$ by least-valuation pivots. A diagonal congruence $2^j x=b$ yields a particular solution by division when possible and a kernel generated by $2^{a-j}$. Free columns give free generators. Undo the column operations and the powering substitutions, moving values back to the individual fields. This gives a point $u$ and a generating list $v_1,\ldots,v_l$ for its translation group. Redundancy is harmless. The original solution count uses the ordinary substitution fiber divisors.

Compute the bits of $u$ and all $v_i$ by the exact-grade part of the lemma and reflections. On elements $u\prod_i v_i^{e_i}$ the added conditions are now affine equations in $e_i\bmod 2$ by (1). Include the square classes of any determinant monomials in the same way, using their explicit values on $rt_0u$ and on the $v_i$. An inconsistent system gives the empty section. Otherwise divide the previously computed cardinality by $2^\rho$, where $\rho$ is the rank of the bit matrix. Indeed the matrix image is exactly the image of the actual kernel under the requested characters, even for a redundant generating list. Take one solution and generators for the new translation group by using binary null vectors and the squares $v_i^2$. Every integer vector in the preimage of the nullspace is a sum of such vectors and even vectors.

Monomial constancy and values on this section follow by testing the new two-primary generators and evaluating at the chosen point. Combine with the unchanged odd tests and restore all known factors. For a homogeneous stabilizer section use $r=t_0=1$ and the identity reference. In this case tests restricted to a single primary subgroup simply use that part. There is no discrete logarithm step at large odd primes.

## 4. Substituting the tests into both proofs

The comparison set is empty or a coset $gH$ with $H$ the stabilizer including the homogeneous character constraints. The following are the changes in the two proofs.

* Explicit element and generator tests use reflections in addition to the ordinary tests. For a projected stabilizer with fixed graded element, the ordinary unitriangular matching procedure supplies a lift if one exists. Its spinor bits decide membership by the odd kernel. For the defining prime, the intrinsic flag of a proposed subgroup is unchanged. In computing $H\cap U$ only genuine metric isometries in $U$ survive the ordinary constraints, and all their spinor bits vanish. Hence the [defining-prime argument](../TensorIsomorphismSPPAudit/defining.md) still gives the projected normalizer quotient after equality with that kernel has been checked.
* All abelian algebra section tests, both in the original group and in the projected group, use Section 3. In the [subgroup proof](../TensorIsomorphismSPPAudit/subgroups.md) the test that a primary subgroup spans its proposed algebra uses equality of characters on that part. The same holds with an already specified smaller algebra adjoined. Equivalently one can test the primary order after each maximal proper subalgebra restriction containing the smaller algebra. Flags and inclusion tests are unchanged. For translates by a representative normalizing the required algebras the normalizing condition holds throughout the translate, since the unit factor centralizes them. The inner projective action test on the commutant likewise requires only feasibility in such a translate. No section representative satisfying all tensor constraints is assumed available.
* All added computations have polynomial bit cost with single verified transcripts. Canonical encodings, first valid choices in polynomial lists, sorted factorizations and fixed padding apply on failed trials as well. The metrics have polynomial explicit size in the charged dimensions. No guess of a solution at an odd prime is charged to a count.

Consequently the integer weights in the [signed flag calculation and final correction](../TensorIsomorphismSPPAudit/proof.md) remain exactly those for $H$ and its comparison coset. That proof gives gap one on yes inputs and zero on no inputs.

For the unsigned conclusion use one coded prime-power subgroup $P$ per ambient prime, with the two independent decorations of [the positive count, Section 3](../PowerCountsAndWitnessSeparation/structure.md). Their counts are $|gH|/|P|$ on a nonempty comparison and $|N_H(P)|/|P|$ respectively, by the same element and section tests. An empty comparison gives no first decoration. At maximal score all chosen groups are Sylow. Summing the two decorations jointly over the conjugates gives $[H:P]^2$ at each prime. With $t$ primes (including two), the product is $|H|^{2(t-1)}$. The label of coded orders at the top recovers $|H|$. Thus the original integer tag and highest-score conversion give exactly a count $Q(x)2^{e(x)}$ on yes instances with $Q$ positive in FP and $e$ polynomially bounded. This proves the theorem. A trivial ambient group can be handled directly.

The proof also supplies the hypotheses of [the two restricted power-of-two criteria](counting.md) whenever their structural promises hold for the stabilizer with the new equations imposed. The general ListP conclusion alone does not remove the multiplier $Q(x)$.
