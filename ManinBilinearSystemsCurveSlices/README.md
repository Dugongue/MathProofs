# ManinBilinearSystemsCurveSlices

**Status: written proof, not independently audited. Results marked "using Alpöge's announced theorems" rely on statements announced in December 2026 whose full proof is not yet public; each such result names the exact Lean statement it uses.**

## Background

F. Manin introduced the following problem. Fix a bilinear map B: Z^m × Z^n → Z^p. A Q-BLIN(B) system is a finite set of equations

Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q,

with integer coefficients a and right-hand sides c_q ∈ Z^p. The unknowns are vectors u_i ∈ Z^m and v_j ∈ Z^n. Manin's conjecture 7.2 says: for every nonzero B, solvability of such systems is undecidable. It is now a theorem, proved by reducing Hilbert's tenth problem over a ring C_B to the problem and then applying Koymans–Pagano.

## What this package asks

At which **dimension** of the solution set does undecidability start? What do the announced effective Mordell and Siegel theorems decide below that dimension? We also consider rational solutions as well as integral ones.

**Key observation.** Every solution set has a free G_m-action, (u, v) ↦ (tu, t⁻¹v). So the right measure is the dimension of the quotient, written qdim (defined in Proof.md, §1). It is computable from the system.

## Results

Notation:
- BL_R(B): the set of systems solvable with unknowns in R.
- mult: the map Z × Z → Z, (u, v) ↦ uv. This is Manin's case m = n = p = 1, where C_B = Z.

| # | Statement | Status |
|---|---|---|
| 1 | Slice lemma. A system with some c_q ≠ 0 has a solution over a field k iff one of finitely many explicit affine slices Y_{ik} (u_{ik} = 1) has a k-point. Over Z: iff some Y_{ik} has a rational point y with v′(y) integral and den(u′(y)) dividing every entry of v′(y) | PROVED (elementary) |
| 2 | Rational curve slice. For every B, rational solvability of systems with qdim ≤ 1 is ≤_T RANK(Q), uniformly in B | PROVED using Alpöge's announced theorems (EffectiveMordell.lean `Plane`) |
| 3 | Universality for mult. BL_Q(mult) ≡_m H10(Q) and BL_Z(mult) ≡_m H10(Z), by a compilation that maps a variety V to a system with qdim = dim V | PROVED (elementary; over Z this is the DPRM case noted in the proof of 7.2) |
| 4 | Hence the qdim ≤ 1 slice of BL_Q(mult) is ≡_T RANK(Q). The least undecidable quotient dimension d*_Q(mult) satisfies: d*_Q(mult) ≥ 2 iff RANK(Q) is computable | ≥_T direction PROVED (unconditional). ≡_T and the iff PROVED using `Plane` |
| 5 | Integral curve slice. For every B, integral solvability of systems with qdim ≤ 1 is decidable **relative to one residual problem**, uniformly in B. The residual problem: given integer-valued Pell-type linear recurrences D_l(n) and F_{lj}(n) (all coming from one quadratic unit), decide whether some n satisfies D_l(n) \| F_{lj}(n) for all l, j. It is decidable outright when no slice has a component of genus 0 with two conjugate real-quadratic places at infinity | PROVED using Alpöge's announced theorems (EffectiveMordellSharp.lean `AllDegrees.Siegel`; `Plane` suffices via Chevalley–Weil) together with KNOWN genus-0 results |
| 6 | Thresholds for mult over Z: 1 ≤ d*_Z(mult) ≤ 10. Also d*_Z(mult) ≥ 2 if the residual problem of 5 is decidable on the instances that arise. The qdim ≤ 2 slice contains three-unknown equations over Z, including x³ + y³ + z³ = k, so d*_Z(mult) ≥ 3 would settle those | upper bound KNOWN input (Z.-W. Sun, 11 unknowns) + 3. The rest PROVED / OPEN as stated |

## Strongest statement

Using the announced effective Mordell theorem: for Manin's systems with B = mult, rational solvability restricted to solution sets of quotient dimension ≤ 1 is Turing-equivalent to computing Mordell–Weil ranks over Q. For every B it is at most that hard.

Over Z, the same slice is decidable for every B up to one explicit divisibility problem between Pell-type recurrences. Undecidability in Manin 7.2 therefore needs quotient dimension ≥ 2 over Q unless ranks are uncomputable, and ≥ 2 over Z apart from that residual problem.

## Known versus new

KNOWN and cited:
- the proof of Manin 7.2 via Hilbert's tenth problem over the ring C_B and Koymans–Pagano;
- Siegel;
- Baker, and Poulakis–Voskos and Alvanos–Bilu–Poulakis, for genus-0 integral points;
- DPRM;
- Z.-W. Sun's eleven unknowns.

New here, to our knowledge:
- the quotient-dimension stratification;
- the slice lemma;
- results 2, 4 and 5.

The compilation in 3 is routine.

## Weakest step

Result 5, the case analysis on genus-0 slices. The divisibility reformulation "den(A/D) | v iff D | Av" is elementary and was checked. The parametrisation of integral points on genus-0 curves with two real-quadratic places at infinity by finitely many Pell orbits is quoted (Alvanos–Bilu–Poulakis). We do not know whether the residual problem is actually reached by some system, nor whether it is decidable. The related one-index divisibility problem is analysed in the package DivisibilityBetweenRecurrenceTermsUnderAnnouncedSubspace, where its general form is open.

## Open questions

1. Is BL_Q(B) ≥_m H10(C_B ⊗ Q) for every nonzero B? That would be a rational form of 7.2. Equivalently, does the frame normalisation of the proof of 7.2 work over Q? If so, result 4 extends from mult to every B.
2. Is the residual Pell-divisibility problem of result 5 decidable? Is it reached?
3. What are the exact values of d*_Z(B) and d*_Q(B)? Is d*_Z(mult) = 2? That would make some quotient-dimension-2 family undecidable, which is strictly stronger than any known three-unknown result.

## Credits

L. Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public). Lean statements: alpo.ge/statements_only.tar.gz. Files used: EffectiveMordell.lean (`Plane`) and EffectiveMordellSharp.lean (`AllDegrees.Siegel`).

Also cited: F. Manin (Q-BLIN systems and Conjecture 7.2); P. Koymans and C. Pagano; C. L. Siegel; A. Baker; D. Poulakis and E. Voskos; P. Alvanos, Yu. Bilu and D. Poulakis; M. Davis, H. Putnam, J. Robinson and Yu. Matiyasevich; Z.-W. Sun.
