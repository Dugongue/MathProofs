# The QS(4) genus-one core (Γ) is decidable by 2-descent alone when the 2-Selmer rank is zero

Status: written proof, not independently audited. Informal mathematics.

## 0. Statement

Core (Γ) of QS(4) (package **QuadraticSystemsInFourUnknownsThreeHardCores**, Dugongue/MathProofs, 3fac23e):

- **(Γ)** Given two quadratic forms in X_0,…,X_3 cutting a smooth genus-one curve E_0 ⊂ P^3, D ≥ 1 and p ∈ Z^4: is there a primitive w ∈ Z^4 with [w] ∈ E_0(Q) and p ∈ Z·w + D·Z^4?

The parent package decides (Γ) only conditional on Sha(J/Q)[2^∞] finite, J = Jac(E_0). We give a subfamily on which a **single 2-descent** settles (Γ) with **no hypothesis on Sha whatsoever** — not even finiteness, which is replaced by an outright vanishing that 2-descent verifies.

> **Theorem.** Let J = Jac(E_0) and suppose E_0 is everywhere locally soluble. Compute the 2-Selmer group Sel^2(J/Q) and J(Q)[2]. If the 2-Selmer rank s := dim_{F_2} Sel^2(J/Q) − dim_{F_2} J(Q)[2] equals 0, then **unconditionally**: Sha(J/Q)[2^∞] = 0, rank J(Q) = 0, E_0(Q) ≠ ∅, E_0(Q) is a computable finite group, and (Γ) is decided by a finite congruence check. If E_0 is not everywhere locally soluble, (Γ) is NO. The remaining case (ELS with s ≥ 1) is not covered.

The engine is the elementary fact that a nontrivial 2-group has nontrivial 2-torsion; so a 2-descent that proves Sha[2] = 0 proves Sha[2^∞] = 0 outright, and no finiteness conjecture is needed.

## 1. Inputs (used as cited)

- **(Desc)** The 2-descent exact sequence 0 → J(Q)/2J(Q) → Sel^2(J/Q) → Sha(J/Q)[2] → 0 (Silverman X; Cassels). Sel^2(J/Q) and J(Q)[2] are computable (Cremona's mwrank-type algorithms; roots of the 2-division polynomial). (Classical, cited.)
- **(Jac)** An–Kim–Marshall–Marshall–McCallum–Perlis, *Jacobians of genus one curves*: J = Jac(E_0) and the torsor structure are computable from the two quadrics. (Cited.)
- **(Per)** A smooth genus-one curve carrying a rational divisor class of degree n has period dividing n in H^1(Q,J); here the hyperplane class of E_0 ⊂ P^3 has degree 4, so period(E_0) | 4. (Classical, cited.)
- **(Tors)** J(Q)_tors is finite and computable (Nagell–Lutz / Mazur). (Cited.)
- **(Filter)** Package `qs4-gamma-filter-20261207`, Theorem B: given a rational point and generators of J(Q), (Γ) is an unconditional finite computation. (Cited.)
- **(LocSol)** Everywhere-local-solubility of E_0 is decidable: good reduction outside an explicit finite set of primes, Hensel at bad primes and ∞, point count at good primes. (Classical, cited.)

## 2. The vanishing lemma

**Lemma 1 (2-torsion controls the 2-primary part).** For any abelian group A, if A[2] = 0 then A[2^∞] = 0.

*Proof.* If a ∈ A has order 2^k with k ≥ 1, then 2^{k−1}a has order 2, so A[2] ≠ 0. Contrapositive. ∎

**Lemma 2 (2-Selmer rank 0 ⟹ unconditional rank 0 and Sha[2^∞] = 0).** If s := dim Sel^2(J/Q) − dim J(Q)[2] = 0, then rank J(Q) = 0 and Sha(J/Q)[2^∞] = 0, unconditionally.

*Proof.* From (Desc), dim Sel^2 = dim J(Q)/2J(Q) + dim Sha[2]. Now dim J(Q)/2J(Q) = rank J(Q) + dim J(Q)[2] (structure of finitely generated abelian groups: J(Q) = Z^r ⊕ T, so J(Q)/2 has F_2-dimension r + dim T[2] = r + dim J(Q)[2]). Hence dim Sel^2 = rank J(Q) + dim J(Q)[2] + dim Sha[2], i.e. s = rank J(Q) + dim Sha[2]. Both summands are ≥ 0, so s = 0 forces rank J(Q) = 0 and dim Sha(J)[2] = 0. By Lemma 1 with A = Sha(J/Q), Sha(J)[2] = 0 gives Sha(J)[2^∞] = 0. No finiteness of Sha is assumed; the computation of s is a finite 2-descent. ∎

## 3. Existence of a rational point is forced

**Proposition 3.** Under the hypotheses of the Theorem (E_0 everywhere locally soluble and s = 0), E_0(Q) ≠ ∅, and E_0(Q) = J(Q) = J(Q)_tors is a computable finite group.

*Proof.* E_0 ELS means [E_0] ∈ Sha(J/Q). By (Per), period(E_0) | 4, so 4·[E_0] = 0 and [E_0] ∈ Sha(J/Q)[4] ⊆ Sha(J/Q)[2^∞]. By Lemma 2, Sha(J/Q)[2^∞] = 0, hence [E_0] = 0: the torsor is trivial and E_0 ≅ J, so E_0(Q) ≅ J(Q) is nonempty. By Lemma 2 again, rank J(Q) = 0, so J(Q) = J(Q)_tors, finite and computable by (Tors). A rational point of E_0 is produced by trivialising the torsor (the degree-4 rational divisor class plus [E_0] = 0 yields an effective rational divisor; a short search bounded by the model's height finds the point, and existence is already guaranteed). ∎

**Remark (why no search is needed for the NO direction).** The parent package's difficulty was that an everywhere-locally-soluble pointless curve (nonzero Sha) cannot be certified pointless without Sha input. Here the 2-descent certificate s = 0 proves there is no such obstruction at all: Sha[2^∞] = 0 removes exactly the 2-primary classes a period-4 torsor could inhabit. So the dichotomy is clean and decidable: not-ELS ⟹ NO; ELS with s = 0 ⟹ point exists.

## 4. Deciding (Γ)

**Theorem (restated).** Given a (Γ)-instance with J = Jac(E_0):
1. Decide ELS of E_0 (LocSol). If not ELS: (Γ) is **NO**.
2. Compute Sel^2(J/Q) and J(Q)[2] (Desc), hence s. If s ≥ 1: **not covered** (report honestly).
3. If s = 0: by Prop 3, E_0(Q) = J(Q)_tors is a computable finite group; compute it and a base point. Run the unconditional finite congruence filter of `qs4-gamma-filter-20261207` (Theorem B) to decide (Γ): **YES** iff some point of the finite set E_0(Q) meets the residue-class condition mod D.
All of steps 1–3 are finite computations with no Sha hypothesis. ∎

**Corollary 4 (a fully unconditional sub-subfamily).** If moreover J(Q)[2] = 0 and s = 0 (equivalently Sel^2(J/Q) = 0 and E_0 ELS), then E_0(Q) = J(Q)_tors has odd order, and (Γ) reduces to testing finitely many points of odd order against the mod-D filter. This is the cleanest certificate: a single 2-descent returning Sel^2 = 0.

## 5. The s ≥ 1 cases, honestly

- **s = 1.** Then s = rank + dim Sha[2] = 1, so either (rank 1, Sha[2] = 0) or (rank 0, Sha[2] = 1 — a genuine nontrivial 2-torsion Sha class). A point search on J(Q): if a non-torsion point is found, rank = 1, Sha[2] = 0, hence (Lemma 1) Sha[2^∞] = 0, so [E_0] = 0 and E_0(Q) ≠ ∅, and the found point (after 2-saturation, which s = 1 makes effective: the point already generates J(Q)/2 modulo torsion) gives a generator; the filter then finishes. If no non-torsion point is found up to a height bound, the case is inconclusive unconditionally (it could be the nontrivial-Sha branch). So **s = 1 is semi-decided unconditionally and fully decided once a non-torsion point is found** — honest partial result.
- **General reframing.** Running descent through 2, 4, 8, … (Cassels–Tate pairing at each stage) together with a point search is an unconditional procedure that is always correct when it halts, and it halts precisely when Sha(J/Q)[2^∞] is finite. So the parent package's hypothesis is not needed for *correctness*, only for *guaranteed termination*; the s = 0 case is where termination is immediate and certified.

**Honest limits.** (a) Covers exactly ELS curves with 2-Selmer rank 0 (plus the semi-decided s = 1). (b) Does not decide ELS curves with a nontrivial 2-torsion Sha class and rank 0 — the classical hard case. (c) The reframing in §5 is a restatement of the standard descent semi-algorithm, included for context.

## 6. Prior art

We searched (2026-12-07) for 2-descent decidability of genus-one quartics with residue conditions. The 2-descent exact sequence, the identity s = rank + dim Sha[2], and Sha[2] = 0 ⟹ Sha[2^∞] = 0 are classical. Swanson (VT 2024) gives point-existence ≡ Mordell–Weil and the conditional termination. We found no statement that the QS(4) core (Γ) is decided by 2-descent alone on the 2-Selmer-rank-0 subfamily with no Sha hypothesis, exploiting period(E_0) | 4 to force [E_0] = 0. The novelty is that observation and its application to (Γ).
