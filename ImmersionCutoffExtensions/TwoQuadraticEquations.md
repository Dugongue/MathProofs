# Immersibility at m = 2c+1 with b_1 = 2, and pairs of integral quadratic equations

Let c be even, and let M be a closed orientable (2c+1)-manifold with b_1(M) = 2. The question is whether immersibility of such M in R^{3c+1} is decidable.

**Status.** Open. The question turns out to be equivalent to an open problem in arithmetic. The file proves five things:
- an exact sandwich between two arithmetic problems;
- that no immersion-theoretic mechanism adds extra equations;
- explicit bounds on the number of equations that already gives c.e.-completeness;
- a lower bound on the difficulty, via affine log K3 surfaces;
- five decidable subclasses.

## 0. Problems

- **PAIR-FORMS.** Given integral quadratic forms Q_1, Q_2 in k variables and integers n_1, n_2: is there x ∈ Z^k with Q_1(x) = n_1 and Q_2(x) = n_2?
- **PAIR-CONG.** The same question, with x restricted to a given coset x_0 + L·Z^k.
- **PAIR-POLY.** The same question for two arbitrary quadratic polynomials with rational coefficients.

The trivial reductions are PAIR-FORMS ≤ PAIR-CONG ≤ PAIR-POLY. For the second, substitute x = x_0 + Ly.

## 1. The sandwich (proved)

PAIR-FORMS ≤_m Imm(2c+1, b_1 = 2) ≤_T PAIR-CONG.

The Turing reduction on the right is a finite disjunction.

- **Left.** Apply [AnyFundamentalGroup.md](AnyFundamentalGroup.md), part 3, with s = 2. The construction realises every two-row system Σ a^j_{il} x_i x_l = b_j, with diagonal terms allowed, and has H_c(M) = Z^r equal to the unknowns.
- **Right.** Apply the algorithm of the base theorem, §5. Here H^{2c}(M; Q) ≅ H_1(M; Q) = Q². Each accepted coset u_0 + L·H^c contributes the two equations Q_z(u) = ⟨u ∪ u ∪ z, [M]⟩ = ⟨p_{c/2}(ν) ∪ z, [M]⟩, one for each basis element z of H^1(M; Z).

**Consequences.**
- If immersibility on b_1 = 2 is decidable, then PAIR-FORMS is decidable.
- If PAIR-CONG is decidable, then immersibility on b_1 = 2 is decidable.
- Immersibility on b_1 = 2 is NP-hard: pad the b_1 = 1 instances of [Complexity.md](Complexity.md) §5 with the empty row 0 = 0, realised by an S^{2c} slice.

## 2. No extra rows (proved)

At m = 2c+1 the conditions in the base algorithm are of three kinds.

**(a) Rational conditions.** H*(BSO(c); Q) = Q[p_1, …, p_{c/2−1}, e], and the only relation is p_{c/2} = e².
- In degrees ≤ 2c+1, the higher classes p_{c/2+j} impose nothing.
- The lower classes p_i(F) = p_i(ν) are stable. They give linear conditions on stable coordinates and do not involve u = e(F).
- Products e·p_i satisfy no relation.

So the only nonlinear rational conditions are u² = p_{c/2}(ν) in H^{2c}(M; Q) = Q^{b_1}. That is exactly b_1 equations.

**(b) Torsion conditions.**
- The finite Moore–Postnikov coset test depends only on u modulo L.
- The torsion part of u² is a quadratic map into a finite group, so it is periodic in u.

Both are congruence conditions.

**(c) Linking forms.** These enter only through (b).

So Imm(b_1 = s) is exactly s integral quadratic equations with congruences, up to finite disjunction. The question is purely arithmetic.

## 3. Literature status

**One equation.** Decidable. References:
- Grunewald–Segal, Math. Proc. Camb. Phil. Soc. 89 (1981), and J. reine angew. Math. 569 (2004) for the inhomogeneous case;
- W. Gasarch's survey of Hilbert's tenth problem for fixed degree and number of variables.

**Systems with unboundedly many rows.** Undecidable.
- General systems: introduce a variable for each monomial (folklore; see e.g. [arXiv:1302.2370](https://arxiv.org/abs/1302.2370), Lemma 2.1).
- Diagonal systems Σ_j a_ij x_j² = b_i: undecidable via Büchi's problem, made unconditional by Xiao, [arXiv:2412.16740](https://arxiv.org/abs/2412.16740), Theorem 1.1.

**A fixed number of rows.** We found no source that states a fixed undecidable row count s₀. The following bounds are derived here.

**s₀ ≤ 83, conditional on a 2026 preprint.**
1. Z.-W. Sun, [arXiv:2609.01594](https://arxiv.org/abs/2609.01594) (v3), §8, gives a universal quadratic system of 35 equations in 47 positive-integer unknowns.
2. Over Z, add 47 Lagrange rows z = 1 + a² + b² + c² + d².
3. Homogenise the linear terms with one frame row t² = 1.

This gives 83 rows. Together with [AnyFundamentalGroup.md](AnyFundamentalGroup.md), immersibility on b_1 = 83 at m = 2c+1 is c.e.-complete, provided Sun's construction is correct.

**s₀ ≤ 1771, from classical results.** Start from Jones's universal quartic pair (4, 58), J. Symbolic Logic 47 (1982). We checked this only via Gasarch's survey.
1. Introduce w_ij = z_i z_j: 1711 rows.
2. The quartic itself becomes one quadratic row.
3. Add 58 Lagrange rows.
4. Add 1 frame row.

**Pairs: rational points.** The Hasse principle holds for nonsingular intersections of two quadrics in n ≥ 8 variables (Heath-Brown, [arXiv:1304.3894](https://arxiv.org/abs/1304.3894)). These results concern rational, not integral, points.

**Pairs: integral representations.**
- **Fixed target, nonsingular pencil.** Birch's method gives an asymptotic count for any fixed (n_1, n_2) once k ≥ 14 (Pierce–Schindler–Wood, [arXiv:1509.04757](https://arxiv.org/abs/1509.04757)), and Munshi lowers this to k ≥ 11.
- **Singular pencils.** Birch's method works for k ≥ 13 + s, where s is the dimension of the singular locus (Heath-Brown–Pierce, [arXiv:1309.6767](https://arxiv.org/abs/1309.6767)).
- **Singular series.** Heath-Brown–Pierce, Theorem 1.2: for k ≥ 5 with det(n_2Q_1 − n_1Q_2) ≠ 0, local solubility gives a positive singular series.

**Four variables.** These are integral points on affine quartic del Pezzo surfaces.
- Jahnel–Schindler, [arXiv:1602.03118](https://arxiv.org/abs/1602.03118) and [arXiv:1801.09976](https://arxiv.org/abs/1801.09976), give explicit pairs of inhomogeneous quadratics in four variables. These are solvable over R and every Z_p, but not over Z, through Brauer–Manin obstructions. They call these surfaces affine log K3 surfaces.
- Harpaz, [arXiv:1511.04876](https://arxiv.org/abs/1511.04876), treats one family of log K3 surfaces.

No algorithm for integral points on log K3 surfaces is known.

**Conclusion.** The decidability of pairs is open in every form considered here, and we found no source that poses it as a named problem.

## 4. Lower bound on difficulty (proved)

Take r = 4 in the construction. Suppose immersibility is decidable on {b_1 = 2, b_c = 4}. Then there is an algorithm deciding the existence of integral points on every affine surface U = {Q_1 = n_1, Q_2 = n_2} ⊂ A⁴.

For generic forms:
- the projective closure is a quartic del Pezzo surface;
- the boundary {Q_1 = Q_2 = 0} ⊂ P³ is a smooth genus-1 curve in the anticanonical class.

So U is a log K3 surface. A decision procedure for immersion at b_1 = 2 would therefore settle integral points on this whole class, which is beyond current methods.

**Three variables (plausibly decidable).**
- Smooth fibres are affine genus-1 curves, handled by Baker–Coates.
- Degenerate fibres have genus 0 (Poulakis).
- Reducible cases have not been checked.

## 5. Decidable subclasses

Notation: Q_1 and Q_2 are integral forms on Z^k, with target (n_1, n_2) and coset C = x_0 + L·Z^k. Each subclass also decides immersibility of the manifolds whose pencil {Q_z} lies in it.

**(D1) Compact case (proved).** Suppose some real combination λQ_1 + μQ_2 is positive definite. For k ≥ 3 this is equivalent, by Finsler–Calabi, to Q_1 and Q_2 having no common nontrivial real zero.
- Then the solutions are explicitly bounded and can be enumerated.
- The hypothesis is decidable by Tarski.
- **Topologically:** some z ∈ H^1(M) makes u ↦ ⟨u²z, [M]⟩ definite. Equivalently, a hypersurface V^{2c} dual to z has intersection form definite on the image of H^c(M) → H^c(V).

**(D2) Rational semidefinite member (proved, modulo Grunewald–Segal).** Suppose R = λQ_1 + μQ_2 is positive semidefinite and rational.
- R descends to a positive definite form on Z^k / ker R.
- Only finitely many classes mod ker R can reach the target.
- On each class the system reduces to one inhomogeneous quadratic with congruences, which is decidable.
- The semidefinite cone of the pencil is computable, so the hypothesis is decidable.

**(D3) Rational member of rank ≤ 2 that splits over Q (proved).**
- If R = ℓ_1ℓ_2 with a nonzero target, there are finitely many divisor pairs (ℓ_1(x), ℓ_2(x)).
- If the target is zero, then ℓ_1 = 0 or ℓ_2 = 0.
- If R = aℓ², then ℓ takes finitely many values.

In each case the system becomes a linear restriction followed by one quadratic equation.

**(D4) Nonsingular pencils of large rank (proved, modulo cited circle-method statements).** Assume:
- V : Q_1 = Q_2 = 0 is nonsingular;
- k ≥ 14;
- det(n_2Q_1 − n_1Q_2) ≠ 0.

Then solvability on C is equivalent to solvability over R and over every Z_p:
- if V(R) is empty, D1 applies;
- otherwise the Birch asymptotic and the positivity of the singular series give solutions.

Local solubility is decidable, and it is automatic outside an explicit finite set of primes. **For review:** the circle method on a lattice coset.

**(D5) Fibred case (plausible).** Suppose some rational member R has a kernel on which Q_1 is nondegenerate and indefinite of rank ≥ 5. Strong approximation for the spin group reduces the existence of the kernel coordinate to finitely many congruence conditions. What remains is one quadratic equation. **For review:**
- strong approximation on lattice cosets;
- the case where the target vanishes along solutions.

**The open core** consists of pencils with all of the following:
- no real definite member;
- no rational semidefinite member;
- no split rational member of rank ≤ 2;
- Birch rank below 13, or V singular;
- no rational member whose kernel restriction is indefinite of rank ≥ 5.

Every four-variable pair with smooth boundary lies in this core, including the log K3 problem of §4.

## 6. Suggested next steps

1. Attack PAIR-CONG on log K3 slices through the integral Brauer–Manin literature, independently of immersion theory.
2. Conversely, look for an undecidable family of pairs in k → ∞ variables whose pencils all have Birch rank < 13, for example a bounded-rank core plus a degenerate kernel. Undecidability of pairs could only live there, because D1–D5 cover everything else.
