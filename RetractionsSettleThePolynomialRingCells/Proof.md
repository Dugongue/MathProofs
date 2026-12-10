# Retractions settle the polynomial-ring cells: proofs

Status: informal, not independently audited. Elementary.

## 1. The retraction principle

Let R be a commutative ring and k ⊆ R a subring with a ring homomorphism ρ : R → k such that ρ|_k = id (a *retraction*). A *bilinear system with data in k* is any finite system of equations

  Σ_l α_l B(u_{i_l}, v_{j_l}) = c

over a fixed bilinear map B : R^r × R^s → R whose structure constants lie in k, with α_l, c ∈ k, unknowns in R^r, R^s, and possibly pins with values in k. This covers one-term systems (completion of a partial matrix with entries in k, of width r), multi-term systems, tensor completion (trilinear maps with constants in k), and, more generally, any polynomial system with coefficients in k.

### Theorem 1.1
A polynomial system with coefficients in k is solvable in R iff it is solvable in k. In particular COMPL_r(R) ≡ COMPL_r(k) for every r, with data in k, and the same holds for every multi-term bilinear system and every tensor completion problem with data in k.

*Proof.* Solutions in k are solutions in R. Conversely, apply ρ to a solution in R: ρ is a ring homomorphism fixing the coefficients, so the image is a solution in k. ∎

This is the argument of Theorem 3.1 of ThreeMechanismsPhaseDiagram (retraction R → k), used there only for lower bounds. It also gives the upper bounds.

## 2. Consequences for the phase diagram (integer data)

The completion problems of the round have *integer* data: specified entries and coefficients in the image of ℤ.

### Corollary 2.1 (ℤ[t], ℤ[t_1, …, t_m])
ρ : t ↦ 0 retracts onto ℤ. So over ℤ[t_1, …, t_m] with integer data the phase diagram is exactly that of ℤ:
- one term, rank 1: polynomial time;
- one term, rank 2: decidable and NP-complete (ManinAIFrontiers/completion; Theorem A);
- one term, rank ≥ 3: universal, with one fixed pattern;
- two terms: universal;
- 3-tensors, rank 2: universal.

The cell "ℤ[t], rank 2, open (predicted decidable)" of ThreeMechanismsPhaseDiagram, RankTwoCompletionAndTheUnitsOfTheRing and SharpThresholdLawIndex is settled: decidable, NP-complete.

### Corollary 2.2 (F_q[t], F_q[t_1, …, t_m], with integer data)
ρ : t ↦ 0 retracts onto F_q. So every bilinear system and every completion problem over F_q[t_1, …, t_m] with integer data is equivalent to the same problem over the finite field F_q, and is in NP:
- rank 1: polynomial time;
- rank r ≥ 2, one term: NP-complete (the colouring reduction for finite fields; RankTwoCompletionAndTheUnitsOfTheRing, Cor 4);
- two or more terms, any rank: NP-complete (POLY(F_q) is NP-complete);
- tensor completion: NP.

**Correction.** Round-1 tables list F_q[t] as "undecidable (Shitov + Koymans–Pagano)" at rank 3 and "universal" for t ≥ 2: the phase table of RankTwoCompletionAndTheUnitsOfTheRing, row F_q[t], column rank 3; ThreeMechanismsPhaseDiagram §0, row "ℤ[i] and other rings with finite unit group (ℤ[t], F_q[t])", columns r ≥ 3 and t ≥ 2, read as undecidable; SharpThresholdLawIndex §2a, row F_q[t]. With integer data these cells are **NP-complete**, not universal. Shitov's theorem does give COMPL_3(F_q[t]) ≡ POLY(F_q[t]). But POLY with *integer* coefficients over F_q[t] is POLY(F_q), which is decidable by Theorem 1.1. Hilbert's tenth problem for F_q[t] is undecidable only in a language containing t, by Pheidas for odd q and Videla in characteristic 2 (both cited by name, not opened). The same correction applies to any reading of Koymans–Pagano with integer coefficients only: for an infinite finitely generated ring with a retraction onto a finite subring, integer-coefficient H10 is decidable. So the undecidability statement needs constants that generate the ring.

### Corollary 2.3 (data containing t)
If the specified entries may be elements of F_q[t] (equivalently, t is a named constant), Shitov's theorem (R = F_p[t] ⊂ S = F_q[t]) gives COMPL_3(F_q[t]) ≡ POLY_t(F_q[t]), which is undecidable by Pheidas–Videla. Rank 2 with data in F_q[t] is a genuine open cell. The same holds for ℤ[t] with t named: rank 3 is universal and rank 2 is open. Theorem 1.1 does not apply, since no retraction fixes t.

## 3. What this says about any unified law

**Proposition 3.1.** Decidability of a bilinear interface over a ring depends on the *constants* of the interface, not only on the ring and the bilinear map. F_q[t] with integer data is NP at every rank and number of terms. F_q[t] with t named is universal from rank 3 and with two terms. So "R has undecidable H10" is not a property of R alone, and every law of the form "universal iff the interface e-interprets (ℤ, +, ×) / a ring with undecidable ∃-theory" must say *with which parameters*. This is the D_C(A) caveat of Myasnikov–Sohrabi (opened: §1 of "The Diophantine problem in the classical matrix groups") applied to the threshold.

**Proposition 3.2 (retraction test for any candidate law).** If a candidate law assigns "universal" to an interface over R and R retracts onto a subring k containing all data with the interface over k decidable, then the candidate law is wrong. Applied to the round-1 conjectures:
- *Borel criterion* (ThreeMechanismsPhaseDiagram 5.2): it is stated for f.g. domains with H10(R) undecidable. With integer data F_q[t] is excluded, since its integer H10 is decidable, and ℤ[t] is decidable at rank 2 with finite units. Consistent.
- *Unit law* (units package, Conj. 7): F_q[t] has finite units and is decidable. Consistent.
- Any law phrased through SL_2(R) alone: SL_2(F_q[t]) is not finitely generated and SL_2(ℤ[t]) is not virtually free, yet both cells are NP-complete. A *virtually-free-type* law would have to treat these by the retraction, i.e. by SL_2(ℤ) and SL_2(F_q), which shows that the governing group is the one generated by the data, not SL_2(R).
