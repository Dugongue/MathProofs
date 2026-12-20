# Inner dimension two is decidable

[David Ganz, The decidability frontier of Diophantine problems, Question 12.12(1)](https://hexagonmath.org/pdf/2612.00860v1#page=173) asks about prescribing individual pairings of integer vectors in dimension two. The same question is listed as item 9 in Section 13.4. We give the rank-two argument explicitly.

**Theorem.** Given finitely many prescriptions $u_i^\top v_j=c_{ij}$ with unknown $u_i,v_j\in\mathbb Z^2$, simultaneous solvability is decidable. More generally this holds for any fixed integral scalar pairing of rational rank two.

This is also the rank-at-most-two integral completion question. Indeed a full integer matrix of rational rank at most two factors integrally through two coordinates by taking a basis for its column lattice and padding if necessary. The converse follows by rank. For comparison [Ganz, Theorem 12.2](https://hexagonmath.org/pdf/2612.00860v1#page=165) gives computably enumerable completeness for every fixed inner dimension at least three.

## Reduction to a virtually free group

Reject contradictory prescriptions. For the dot product replace a right vector $(a,b)$ by $(-b,a)$, making the pairing the determinant. More generally use Smith form, discarding radicals and rotating the right vector after applying the nonsingular diagonal block. The right vectors now lie in a fixed finite-index lattice.

Set every vertex incident only to zero prescriptions to zero and remove it. This loses no solutions and leaves each remaining vertex incident to a nonzero edge. The positive content $h$ of its vector divides the absolute value of every incident nonzero label. Enumerate all choices. Reject a branch when a label fails to be divisible by the product of its endpoint contents.

Write each vector $h g e_1$ with $g\in\mathrm{SL}_2(\mathbb Z)$. Bézout supplies exactly these primitive directions with signs included. Membership in a finite-index lattice is a congruence on $h g e_1$ modulo the lattice index. This is a rational constraint on $g$, recognized by tracking the matrix in a finite quotient.

For an edge from $g$ to $g'$ the divided label $d$ is the lower left entry of $g^{-1}g'$. Let $S$ be the unit upper triangular shear with off-diagonal entry one. Matrices of lower left entry zero form $\pm\langle S\rangle$. For $d\ne0$ the allowable set is

$$
\bigcup_{\substack{0\le a<|d|\\\gcd(a,d)=1}}
\langle S\rangle M_a\langle S\rangle,
$$

where $M_a$ is any determinant-one completion of $(a,d)^\top$. Indeed a left shear adds any multiple of $d$ to the top entry, and right shears exhaust all completions of the same primitive first column. This is a finite union of products of rational sets, effectively given by regular expressions over group generators. Integer matrix constants can be expressed in the standard generators by the Euclidean algorithm.

Introduce a group variable for each relative product with the indicated constraint, imposing its defining group equation. The group is finitely generated and virtually free. Its quotient by the central signs is $C_2*C_3$ with a finite-index free subgroup. The inverse image of that free subgroup splits over the finite kernel by lifting free generators, so contains a free subgroup of finite index. Apply [Diekert and Elder, Solutions to twisted word equations and equations in virtually free groups](https://arxiv.org/abs/1701.03297) to decide the finite constrained system. Accept if any branch succeeds.

## The boundary

Rank zero is immediate. In rank one Smith form gives scalar products times a fixed integer, so the same removal and signed divisor enumeration suffice. For the standard pairings the first undecidable dimension is therefore exactly three. At dimension two, allowing two terms changes the answer by [Ganz's two-term theorem](https://hexagonmath.org/pdf/2612.00484v2#page=2). No efficient bound in the binary input length follows from this divisor enumeration.