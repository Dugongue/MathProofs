# Interaction and cube: a master law for full interfaces

**Status:** informal, not independently audited. Theorems M, C and P are proved in `Proof.md`. Theorem M uses two cited dichotomy theorems, by name: Bulatov–Jeavons–Krokhin with the cyclic-term theorem of Barto–Kozik, and Bulatov–Dalmau. It also uses Baur–Monk stability of modules and round-one Theorems T and F of FullGateLawForExistentialUniversality. Theorem P is classical algebraic number theory, stated in the form needed here. The general master conjecture (§6) is a conjecture.

## 1. Question

Round one produced three laws, indexed in FundamentalLawsOfTheManinProgrammeIndex:
- I, the full gate (decidability);
- II, the feasible ladder (complexity);
- III, the linear shadow (geometry).

It also produced a frame, IV (rectangularity + IP), but no law above them. Is there one invariant whose value decides all three? And how does the one recorded failure of Law II fit? That failure is the Pell family x² − by² = a, which is NP-hard with no box.

**Answer, in one class.** For *full interfaces* (finitely generated abelian sorts with their additions, homomorphisms, constants and multi-additive maps), **one invariant decides everything**. It is the rational interaction μ_ℚ(M), the rational span of the values of all multi-additive maps of arity ≥ 2. One further invariant, the **cube**, accounts for every NP-hardness that μ_ℚ does not explain, including Pell.

## 2. Definitions

- **Full interface** M: sorts A_0, …, A_k, all finitely generated abelian groups, each with its addition. M has constants, group homomorphisms between sorts, and finitely many multi-additive maps F : A_{i_1} × ⋯ × A_{i_r} → A_{i_0} with r ≥ 2.
- **Rational interaction** μ_ℚ(M) = 0 iff every value of every such F is a torsion element.
- **Residue shadow** M_q, for a prime q: the sorts A_i/qA_i, with the induced homomorphisms, constants and maps. Its *pp-satisfiability* is CSP(M_q) with all constants. Its *counting problem* is #CSP(M_q).
- **Cube problem** over a class 𝒢 of finite abelian groups. The input is a group G ∈ 𝒢 (given by a presentation), pairs S_i = {g_i, h_i} ⊆ G and a target t. The question is whether there exist s_i ∈ S_i with Σ s_i = t. The *differences* are d_i = g_i − h_i. A **box** {0, 1} ⊆ ℤ is the cube with difference 1, of infinite order. A **Galois cube** is {𝔭, 𝔭̄}, the choice between a prime ideal and its conjugate.

## 3. Theorem M (one invariant, seven readings)

For a full interface M the following are equivalent:

1. μ_ℚ(M) = 0;
2. the pp-theory of M with parameters is decidable (Law I);
3. M is not programmable (no fixed pp-formula realises every c.e. set);
4. Th(M) is **stable**;
5. Th(M) is NIP;
6. every pp-definable set (with parameters) is a **finite union of cosets** of subgroups of products of sorts: a linear shadow in the sense of Law III;
7. for **infinitely many** primes q, CSP(M_q) is in P;
8. for **all but finitely many** primes q, CSP(M_q) is in P and #CSP(M_q) is in FP.

Items 1–6 are equivalent unconditionally, and 1 ⇒ 8 unconditionally. Items 7 and 8 are equivalent to the others assuming P ≠ NP. Unconditionally, if 1 fails then for all but finitely many q, CSP(M_q) is NP-complete and #CSP(M_q) is #P-complete. In that case M is programmable, Σ⁰₁-complete, unstable and IP, and some pp-definable set is not a finite union of cosets.

So on full interfaces, Laws I, II (residue rung), III (linear shadow) and IV (IP) are **the same statement**. The polymorphism clone alone cannot see this: (ℤ; +, ×) and (ℝ; +, ×) have the same clone. μ_ℚ does see it, because it reads the integral read-out.

## 4. Theorem C (the cube is the order rung) and Theorem P (Pell)

**Theorem C (cube criterion).**
- (a) If every difference d_i has order ≤ 2, the cube problem is an F₂-linear system over G[2]. It is in P, given G in Smith form.
- (b) For each m ≥ 3, the cube problem over {(ℤ/m)^r : r ≥ 1} with differences allowed of order m is NP-complete. The same holds over {ℤ/N : N given in binary}, and over ℤ itself (the box). Counting is #P-complete in all of these cases.

So *order* (Law II's third ingredient) is precisely a cube whose differences have order ≥ 3 in an unboundedly large cancellative read-out. A box over ℤ is one source. **Galois cubes in class groups are another.**

**Theorem P (Pell as a Galois cube).** Let b > 1 be a non-square, O = ℤ[√b], and a = p_1 ⋯ p_k with distinct odd primes p_i ∤ b, each split in O. Let 𝔭_i be a prime of O above p_i. Then

x² − b y² = a has an integer solution ⇔ there is ε ∈ {±1}^k with Σ ε_i [𝔭_i] = 0 in the narrow class group Cl⁺(O).

This is a cube problem with S_i = {[𝔭_i], −[𝔭_i]} and differences 2[𝔭_i]. Hence:

- (i) if Cl⁺(O) has exponent dividing 2, the cube degenerates to one point, and solvability is the single test Σ [𝔭_i] = 0;
- (ii) if the exponent divides 4, solvability is an F₂-linear condition, given the factorisation of a and discrete logarithms in Cl⁺(O). There is no order rung;
- (iii) the NP-hardness of PellTypeConicFamiliesAreNPHard (79fc30c, proved there modulo the announced ERH) lets the field move with the instance. It realises a Galois cube whose differences generate a cyclic 3-power group of unbounded order. That is the NP-complete side of Theorem C.

**Pell does not break Law II. It shows that Law II's "order" was misnamed.** The right ingredient is a cube with non-2-torsion differences, not an archimedean box. In a fixed real quadratic field the class group is a fixed finite group. Every cube problem over a fixed finite group is solvable in polynomial time by dynamic programming. What remains is factoring and class computation, and that is not an order rung. This is exactly the "unit absorbs every congruence" obstruction the source observed for fixed fields.

## 5. The master law (two invariants)

| shadow of a full interface M | μ_ℚ(M) = 0 | μ_ℚ(M) ≠ 0 |
|---|---|---|
| unboxed (ℤ-points) | decidable, stable, cosets | Σ⁰₁-complete, programmable, IP |
| residue mod q (almost all q) | P, FP | NP-complete, #P-complete |
| cube with non-2-torsion differences (integer box, Galois cube) | NP-complete, #P-complete | NP-complete, #P-complete |
| cube with 2-torsion differences | affine: P, FP | (residue row applies) |

*Interaction (μ_ℚ) decides decidability, stability, the coset geometry of definable sets, and residue complexity. Order is the cube, which is independent of μ_ℚ: it only ever adds NP-hardness, and only when its differences have order ≥ 3.*

## 6. Recovery and scope

| law | what follows from Theorems M, C and P | what does not |
|---|---|---|
| I (full gate) | the exact dichotomy for full interfaces, now with stability and NIP added as equivalent readings | partial interfaces (GateConjectureForSingleBilinearForms settles single forms) |
| II (ladder) | residue rung = μ_ℚ; order rung = cube (Theorem C); Pell placed (Theorem P); "box creates order" is the case of difference 1 in ℤ | absorption rung (semilattices do not occur in full interfaces); average case |
| III (linear shadow) | inside full interfaces, "linear shadow" is exactly μ_ℚ = 0 | twist universality and Murphy-type statements about varieties lie outside full interfaces |
| IV (rectangularity + IP) | IP ⇔ μ_ℚ ≠ 0 on full interfaces | rectangularity is *not* equivalent: torsion products (μ_ℚ = 0) break it (Proof §2.5) |

**Master conjecture (outside full interfaces).** Consider structures whose basic relations are fibres of integral polynomial maps. For these, conjecture that programmability ⇔ pp-interpreting a full integral gate, and that every NP-hardness of a bounded shadow comes from a definable cube with non-2-torsion differences. The first half is Conjecture G. The second is new and is tested only by Theorem P and the box.

**Adversarial tests (from the cross-notes).**
- ℤ vs ℝ: ℝ has no finitely generated gate (o-minimal), so it is not programmable, while ℤ is.
- Pseudofinite fields of characteristic 0: decidable, so no gate.
- ℚ_p: NIP, so no gate.
- ℚ: gate by Bhargava–Burungale.

All are consistent. The clone-only master invariant fails these tests; μ_ℚ, and in general the gate, passes them.

## 7. Not-a-renaming test

Theorem M proves equivalences stated in no source package: decidable ⇔ stable ⇔ NIP ⇔ coset geometry ⇔ residue P for full interfaces, and residue #P-completeness from rational interaction. Theorem C replaces Law II's "order" by a criterion that predicts tractability for 2-torsion cubes (Theorem P(ii)). Theorem P(i)–(ii) is a prediction about Pell families that the source does not state. The parts that are classical are listed in §8.

## 8. Prior art

- Stability of modules and abelian structures: W. Baur, A. Monk; M. Ziegler.
- The algebraic approach to CSP: A. Bulatov, P. Jeavons, A. Krokhin. Cyclic terms: L. Barto, M. Kozik. Counting dichotomy: A. Bulatov, V. Dalmau; A. Bulatov; M. Dyer, D. Richerby.
- Correspondence between ideals of quadratic orders, binary quadratic forms and narrow class groups; genus theory: C. F. Gauss, P. G. L. Dirichlet; exposition in D. Cox, *Primes of the form x² + ny²*.
- Subset sum NP-completeness: R. Karp. 1-in-3 SAT: T. Schaefer.
- The independence property for programmable structures: FullGateLawForExistentialUniversality (Theorem T) and UniversalityLadderAndTheIndependenceProperty (jointly).

## 9. Open questions

1. Master conjecture, second half: is every NP-hard bounded shadow of an integral polynomial structure explained by a definable cube with non-2-torsion differences? Test it on norm-form tori of degree ≥ 3 (open in 79fc30c).
2. Pell with Cl⁺ of exponent 8 but bounded rank: what is the exact complexity of the cube problem over ℤ/8 × ℤ/8 × … with rank O(log a)?
3. Partial interfaces: does Theorem M's residue reading fail there? Single forms of rank 2 are decidable over ℤ (α = 0), but residue shadows have many units (move 3). This would be the first place where Laws I and II genuinely diverge.

## Credits

Source packages: FullGateLawForExistentialUniversality, CancellationAbsorptionOrderLadderForFeasibleProblems, OneTermBilinearSystemsSeparateCountingFromDecision, LinearShadowLawForGeometricDecisionProblems, RectangularityObstructionAcrossDecidabilityCountingAndGeometry, UniversalityLadderAndTheIndependenceProperty, PellTypeConicFamiliesAreNPHard, GateConjectureForSingleBilinearForms. Cited authors as in §8. D. Ganz, Hexagon papers, for the bilinear programme.
