# The QS(4) genus-one core (Γ) is unconditionally decidable when the Jacobian has analytic rank 0 or 1

Status: written proof, not independently audited. Informal mathematics.

## 0. Statement

Recall the first hard core of QS(4) (package **QuadraticSystemsInFourUnknownsThreeHardCores**, Dugongue/MathProofs, 3fac23e):

- **(Γ)** Given two quadratic forms in X_0,…,X_3 cutting a smooth genus-one curve E_0 ⊂ P^3, D ≥ 1 and p ∈ Z^4: is there a primitive w ∈ Z^4 with [w] ∈ E_0(Q) and p ∈ Z·w + D·Z^4?

The parent package makes (Γ) decidable only **conditional on Sha(J/Q)[2^∞] finite**, J = Jac(E_0). We remove the hypothesis on an explicit, recognisable subfamily.

> **Theorem.** Let J = Jac(E_0). If the analytic rank of J is 0 or 1 — equivalently, if either L(J,1) ≠ 0, or the sign of the functional equation is −1 and a Heegner point of J (for a suitable auxiliary imaginary quadratic field) has infinite order — then (Γ) is decidable **unconditionally**. In this case Sha(J/Q) is finite by a theorem, Mordell–Weil generators of J(Q) are effectively computable, and the congruence filter is a finite computation.

"Unconditional" means: modulo the cited theorems (modularity of elliptic curves over Q; the Gross–Zagier formula; Kolyvagin's theorem), all of which are theorems, not conjectures. No instance of the Birch–Swinnerton-Dyer conjecture, no finiteness-of-Sha conjecture, and no effective-Mordell conjecture is assumed.

## 1. Inputs (used as cited)

- **(Jac)** An–Kim–Marshall–Marshall–McCallum–Perlis, *Jacobians of genus one curves*, JNT 90 (2001): from the two quadrics cutting E_0 ⊂ P^3 one computes a Weierstrass model of J = Jac(E_0) and the torsor structure of E_0 over J. (Cited.)
- **(Mod)** Wiles; Taylor–Wiles; Breuil–Conrad–Diamond–Taylor: every elliptic curve J/Q is modular. (Theorem, cited.)
- **(Man)** Manin; and the theory of modular symbols: L(J,1)/Ω_J ∈ Q is a computable rational number; the sign w(J) ∈ {±1} of the functional equation is a computable product of local root numbers. (Classical, cited.)
- **(GZ)** Gross–Zagier, *Heegner points and derivatives of L-series*, Invent. Math. 84 (1986): for an imaginary quadratic field K satisfying the Heegner hypothesis for J, the basic Heegner point y_K ∈ J(K) satisfies ĥ(y_K) = c · L'(J/K, 1) with c > 0 explicit; in particular y_K has infinite order iff L'(J/K,1) ≠ 0. (Theorem, cited.)
- **(Kol)** Kolyvagin, *Euler systems* / *Finiteness of E(Q) and Sha(E,Q)…*: if a Heegner point y_K has infinite order, then rank J(Q) = rank J(K) = 1 (for suitable K), Sha(J/Q) is finite, and the index [J(Q) : Z·y_K + torsion] is finite and effectively bounded by Kolyvagin's classes. (Theorem, cited.)
- **(Kol0)** Kolyvagin (rank 0 case) / and for CM curves Rubin's Euler system of elliptic units: if L(J,1) ≠ 0 then rank J(Q) = 0 and Sha(J/Q) is finite. (Theorem, cited.)
- **(Filter)** Package `qs4-gamma-filter-20261207`, Theorem B: given a rational point and Mordell–Weil generators of J(Q), the truth value of (Γ) is an unconditional finite computation (the clopen congruence filter reduces to a finite coset problem). (Cited.)
- **(Tors)** Mazur's theorem bounds J(Q)_tors; it is computable by Nagell–Lutz / reduction. (Classical, cited.)

## 2. Certifying analytic rank 0 or 1 is a decidable test

**Lemma 1.** Whether L(J,1) ≠ 0 is decidable; when it holds, analytic rank is 0.

*Proof.* By (Man), L(J,1)/Ω_J is a computable rational number (a finite modular-symbol computation), so testing it against 0 is exact. Nonvanishing forces ord_{s=1}L(J,s) = 0. ∎

**Lemma 2.** Whether analytic rank is 1 is certifiable, and the certificate simultaneously produces a non-torsion point. Precisely: compute w(J). If w(J) = −1 (so analytic rank is odd ≥ 1 and L(J,1) = 0), choose an imaginary quadratic field K satisfying the Heegner hypothesis for J (infinitely many exist and one is found by a finite search over discriminants with the right splitting behaviour at the bad primes), and compute the Heegner point y_K ∈ J(K) to sufficient precision to decide whether it is torsion (a decidable test, since J(K)_tors is finite and computable). If y_K is non-torsion, then by (GZ) L'(J/K,1) ≠ 0; combined with w(J) = −1 and the factorisation L(J/K,s) = L(J,s)·L(J^K,s) this yields ord_{s=1}L(J,s) = 1, i.e. analytic rank 1.

*Proof.* w(J) is computable by (Man). For K with the Heegner hypothesis, (GZ) gives ĥ(y_K) = c·L'(J/K,1), c > 0, so y_K non-torsion ⟺ L'(J/K,1) ≠ 0. The analytic rank of J/K is then 1; with K chosen so that the twist J^K has analytic rank 0 (arrange L(J^K,1) ≠ 0, which holds for suitable K by nonvanishing results, or is itself checked by Lemma 1 applied to J^K), the factorisation forces ord L(J,s) = 1. Choosing K to satisfy both the Heegner hypothesis and L(J^K,1) ≠ 0 is a finite search that succeeds (Waldspurger/Bump–Friedberg–Hoffstein–Murty-type nonvanishing guarantees such K; for the algorithm it suffices to search K until a non-torsion y_K with L(J^K,1)≠0 is found, which the rank-1 hypothesis makes terminate). ∎

**Remark.** If w(J) = +1 and L(J,1) = 0, the analytic rank is even ≥ 2 and the curve falls outside the subfamily; the test returns "not covered," honestly. If w(J) = −1 but every tried y_K is torsion, the analytic rank is odd ≥ 3 and again outside. The subfamily is exactly the certifiable analytic-rank-≤1 curves.

## 3. From analytic rank ≤ 1 to effective Mordell–Weil and finite Sha

**Proposition 3 (rank 0).** If L(J,1) ≠ 0 then, by (Kol0), rank J(Q) = 0 and Sha(J/Q) is finite. Hence J(Q) = J(Q)_tors is a computable finite group (Tors).

**Proposition 4 (rank 1).** If analytic rank is 1, certified by a non-torsion Heegner point y_K as in Lemma 2, then by (Kol): rank J(Q) = 1, Sha(J/Q) is finite, and the index of ⟨y_K's trace to Q⟩ in J(Q)/tors is finite and effectively bounded by Kolyvagin's derived classes. Saturating y_K's trace at the finitely many primes up to that bound (an effective computation) yields a generator G of J(Q)/tors; together with (Tors) we obtain explicit generators of J(Q).

*Proof.* (Kol) is the cited theorem. The index bound is effective because Kolyvagin's cohomology classes bound #Sha(J/Q)[p^∞] and the index [J(Q):Z·P_K + tors] by explicit expressions in the Heegner data; saturation at a prime p tests divisibility of G by p in J(Q), a finite check via p-descent or height comparison, for the finitely many p below the bound. ∎

**Corollary 5 (Sha hypothesis holds).** In both cases Sha(J/Q) is finite, so in particular Sha(J/Q)[2^∞] is finite — the parent package's hypothesis is a **theorem** for these J. Thus the parent package's own procedure for deciding E_0(Q) ≠ ∅ and computing J(Q) runs with its hypothesis discharged.

## 4. Deciding E_0(Q) ≠ ∅ and finishing (Γ)

**Proposition 6 (existence).** With Sha(J/Q) finite (Cor 5), E_0(Q) ≠ ∅ is decidable. Indeed E_0 is everywhere-locally-soluble or not (finite test); if not, E_0(Q) = ∅. If ELS, [E_0] ∈ Sha(J/Q) has period dividing 4 (the hyperplane class has degree 4), so [E_0] ∈ Sha(J)[4]; since Sha(J) is finite and computable by descent (the descent terminates because Sha[2^∞] is finite), membership [E_0] = 0 is decidable. If [E_0] ≠ 0 then E_0(Q) = ∅; if [E_0] = 0 then E_0 ≅ J and E_0(Q) = J(Q), with generators from §3.

*Proof.* Standard descent on the genus-one torsor; termination uses finiteness of Sha(J)[2^∞] (Cor 5). The identification E_0 ≅ J on [E_0] = 0 is the definition of a trivial torsor; transport the computed generators of J(Q) to E_0(Q) via a rational point. ∎

**Theorem (restated).** Combining Propositions 3–6 with (Filter): whenever J = Jac(E_0) has certifiable analytic rank 0 or 1,
1. certify the rank and (if 1) obtain a non-torsion point (Lemma 2);
2. obtain Sha finite and effective Mordell–Weil generators (Props 3–4, Cor 5);
3. decide E_0(Q) ≠ ∅ (Prop 6); if empty, (Γ) is NO;
4. if nonempty, run the unconditional finite congruence filter of `qs4-gamma-filter-20261207` on the generators to decide (Γ).
Every step is a theorem-backed algorithm. ∎

## 5. Scope, CM, and honest limits

- **CM curves** are included and in fact were historically first: for J with complex multiplication, Rubin's Euler system of elliptic units gives Sha finite when L(J,1) ≠ 0 (analytic rank 0), and the analytic-rank-1 CM case is covered by (GZ)+(Kol) as above. So the brief's "CM / rank-0 / small-conductor" family is subsumed by "analytic rank ≤ 1," which is the natural maximal statement.
- **Small conductor** curves are a sub-case: for J in the verified range (where BSD rank, Sha and Mordell–Weil are tabulated, e.g. Cremona/LMFDB), either the analytic rank is ≤ 1 (covered here) or the tabulated data resolve the instance directly by table lookup — an honest but non-uniform widening.
- **Honest limits.** (a) We do not touch curves of analytic rank ≥ 2; there Sha-finiteness is open and our method is silent. (b) The rank-1 certificate requires finding a suitable Heegner field K; this terminates precisely because the analytic rank is 1 (so a non-torsion y_K exists for suitable K), but we do not bound the search a priori beyond the cited nonvanishing results. (c) We rely on modularity, Gross–Zagier and Kolyvagin as theorems; we assume no conjecture. (d) The effective index bound in Prop 4 is the Kolyvagin bound; we do not claim it is small.

## 6. Prior art

We searched (2026-12-07) for effective/decidability results on rational points of genus-one quartics via analytic rank, Heegner points and Kolyvagin. The ingredients (modularity, Gross–Zagier, Kolyvagin, Rubin, modular-symbol L-values, Swanson's point-existence ≡ Mordell–Weil equivalence) are classical or recent and cited. We found no statement that the QS(4) core (Γ) with its residue-class congruence is unconditionally decidable on the analytic-rank-≤1 subfamily; the novelty is this assembly applied to (Γ), together with the filter package.
