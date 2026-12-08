# The two-source law for NP-hardness below the bilinear wall

Status: **informal, not independently audited.** Law 1 and Theorems 2–4 have complete proofs below; the classification in §4 is a theorem about the listed results (each checked against its own package); the predictions of §5 are proved where marked, and conjectural where marked.

## The question

Manin's Conjecture 7.2 (proved in BilinearDiophantineUndecidability) makes every fixed nonzero bilinear map B a Σ⁰₁-complete problem: integer systems Σ a_ij B(u_i, v_j) = c_q. A long series of results in this repository restricts the problem by some *bounding device* — a constant box, a polynomial box, a finite or idempotent coefficient semiring, a finite field, a height bound on an isomorphism, a Mal'cev box in a nilpotent group — and every time the answer is "NP-hard", usually "NP-complete". This package isolates why. The answer is that there are exactly two sources of hardness, and neither of them is the device.

## Definitions

A **coefficient structure** S is a commutative semiring (rings included). For a bilinear map B with coefficients in S, BIL_S(B) is the problem: given an S-system Σ a_ij B(u_i, v_j) = c_q (Manin's one-sided format, or the two-sided / affine formats of IdempotentSemiringBilinearSystems), decide whether it has a solution with u_i ∈ S^m, v_j ∈ S^n.

A **device** Δ assigns to every instance a subset Δ(Sys) ⊆ Sol_S(Sys); the Δ-problem asks whether Δ(Sys) ≠ ∅. Boxes, height bounds and bit-length bounds are devices; replacing S by a finite or idempotent S is a device on the coefficient side.

A **gadget carrier** is a pair (K, φ ↦ S_φ) where K is one of Z, F_q or the Boolean semiring 𝔹 = ({0,1}, ∨, ∧) and φ ↦ S_φ is a polynomial-time map from 3-CNF formulas to B-systems over K with

- (G1) φ satisfiable ⟺ S_φ has a solution over K;
- (G2) every solution of S_φ over K has all coordinates in a finite set W_B ⊂ K depending only on B (*self-bounding*).

Carriers exist for every nonzero B: over Z by Theorem 2.1(a) of FeasibleManinBilinearSystems (0eaa0f3), where a primitive idempotent e of the adjoint centre forces every Boolean ring variable into {0, e} through X² = X, Xe = X, and the frame lemma bounds the frame; over 𝔹 by Theorem 3 of IdempotentSemiringBilinearSystems (ff2d8ac), where W_B = {0, 1} trivially; over F_q by ManinBilinearProblemOverFieldsAndFunctionRings (b8b0dd9) and FiniteFieldBilinearSystemCounts (12f9b48e), where the domain is finite.

A **split retraction** of S onto K is a pair of homomorphisms σ : K → S, ρ : S → K with ρσ = id_K.

## Law 1 (gadget transfer)

**Theorem 1.** Let (K, S_φ) be a gadget carrier for B, let S retract onto K by (σ, ρ), and let Δ be any device on BIL_S(σB) with σ(W_B)-valued solutions of σ(S_φ) contained in Δ(σ(S_φ)). Then φ ↦ σ(S_φ) is a polynomial-time reduction from 3-SAT to the Δ-problem. In particular the Δ-problem is NP-hard, and the *unrestricted* problem BIL_S(σB) is NP-hard by the same reduction.

*Proof.* If φ is satisfiable, S_φ has a K-solution, all of whose coordinates lie in W_B by (G2). Applying σ coordinatewise gives an S-solution of σ(S_φ), since σ is a homomorphism and the coefficients of σ(S_φ) are σ-images; it is σ(W_B)-valued, hence lies in Δ. Conversely, any S-solution (u, v) of σ(S_φ), in Δ or not, maps under ρ to (ρu, ρv); since ρ is a homomorphism and ρσ = id, ρ(Σ σ(a_ij) σB(u_i, v_j)) = Σ a_ij B(ρu_i, ρv_j) and ρσ(c_q) = c_q, so (ρu, ρv) solves S_φ over K and φ is satisfiable by (G1). ∎

**Theorem 2 (the box source).** Let L ⊆ Z^n be a lattice coset given by a basis and an offset, and let the device be the ℓ∞ box [−N, N]^n with N ≥ 1 fixed. Deciding L ∩ [−N, N]^n ≠ ∅ is NP-complete, although L ≠ ∅ is decided in polynomial time by Smith normal form.

*Proof.* Membership is clear. For hardness take the zero-one equality knapsack Σ a_i x_i = b, x_i ∈ {0,1}: the solution set in Z^n is a lattice coset L, and with the substitution x_i = (y_i + 1)/2 one obtains the coset L' = {y : y_i odd, Σ a_i y_i = 2b − Σ a_i} whose points in [−1, 1]^n are exactly the ±1-vectors encoding knapsack solutions; parity is a lattice condition. For N > 1 use the box [−N, N] with y_i ≡ N (mod 2N), which again leaves only y_i = ±N. ∎

Theorem 2 is classical in substance (Karp's knapsack, van Emde Boas 1981 for ℓ∞-type lattice problems); it is stated here because it is the second, *device-created* source.

## Law 1 combined: the two-source law

**Two-source law.** Every NP-hardness theorem for a bounded Manin-family problem in this repository is an instance of exactly one of:

- **(G) gadget transfer** (Theorem 1): the unrestricted problem is already NP-hard by the same reduction, the device plays no role in the lower bound, and only the upper bound depends on the device; or
- **(L) box-created hardness** (Theorem 2): the unrestricted problem is a lattice-coset problem (linear Diophantine, gcd, Smith or Hermite normal form, abelian-group equations, automorphisms of a free abelian part) in P, and an ℓ∞ device on a coset of unbounded dimension creates NP-hardness.

**Diagnostic.** A bounded problem is of type (L) iff its unbounded version is in P (or at least not NP-hard); otherwise it is of type (G). The two never mix in the table below: each hardness proof uses one source.

## §4 Instance table

| # | Prior result (package, commit) | Device | Source | How it is the special case |
|---|---|---|---|---|
| 1 | FeasibleManinBilinearSystems, 0eaa0f3: every nonzero B NP-complete in a constant box [−N_B, N_B] | constant box | G | K = S = Z, σ = ρ = id, W_B ⊆ [−N_B, N_B]; its Thm 2.1(a) is exactly (G1)+(G2) |
| 2 | IdempotentSemiringBilinearSystems, ff2d8ac, Thms 3–4: 𝔹, finite bounded distributive lattices, finite chains NP-complete; B = 0 in P | finite idempotent S | G | K = 𝔹; ρ = indicator of the complement of a prime lattice ideal, σ = {0,1} ↪ S (Thm 3 below) |
| 3 | same, Thm 5: tropical T_N, T_Z, T_Q, T_R NP-complete | idempotence | G | support map t ↦ [t ≠ −∞], section {−∞, 0}; T has no zero divisors (Thm 3) |
| 4 | BooleanGroupSemiringsAndTheIdempotenceWall, c817a36: 𝔹[G] NP-complete for finite G | finite G | G | support map S ↦ [S ≠ ∅], section 1 ↦ {0}; extends to every G (§5) |
| 5 | FiniteFieldBilinearSystemCounts, 12f9b48e, and b8b0dd9: B-systems over F_q NP-complete, counts \|Aut\|·q^ρ·#SAT | finite field | G | K = F_q is itself the carrier; counts are the σ-image count times the fibre of ρ |
| 6 | BoundedGroupEquationsNilpotent, 053d102: coefficient-free systems with fixed central right sides NP-complete with constant-size witnesses in every non-virtually-abelian virtually nilpotent group | Mal'cev box | G | the compiler from feasible 7.2 transports W_B into a fixed finite set of group elements; "constant-size witnesses" is (G2) |
| 7 | ManinSolvabilityVersusTensorIsomorphism, 2d7c9ba: box Manin Karp-equivalent to bounded-height integral TI | height box | G | transport of row 1 through a witness-preserving compiler |
| 8 | TensorLexLeaderNPComplete, 7f1bff5: lex-leader NP-complete over every F_q | finite field | G | code minimum distance embedded diagonally: K = F_q, self-bounded by finiteness |
| 9 | FewLeftUnknownsFeasibilityTable, 89c5e5b: with a box, NP- and #P-completeness start at BLIN_1 and H_0, while unbounded BLIN_1 is in P | ℓ∞ box | L | BLIN_1 and H_0 are linear-plus-one-product; Theorem 2 on the linear coset |
| 10 | BoundedIntegralTensorIsomorphismIsNPComplete, 02ac9e5: box TI_Z NP-complete already for 1×1×c tensors, where the unbounded problem is a gcd test | ℓ∞ box | L | 1×1×c TI is a unimodular-row coset problem; Theorem 2 |
| 11 | BoundedHeightNilpotentIsomorphism, d4d14f1, and StemGroupShortIsomorphisms, e9e1150: height ≤ N isomorphism of class-2 groups NP-complete via ℓ∞ closest vectors | height box | L | the shear part of Aut is a lattice coset; Theorem 2 (the package's block-permutation lemma excludes the non-coset part) |
| 12 | BoundedGroupEquationsNilpotent, 053d102: bounded systems NP-complete for every infinite f.g. nilpotent G, including Z^r; P exactly for finite abelian G | Mal'cev box | L (abelian part) | for G = Z^r the unbounded problem is Smith normal form; the box creates hardness |
| 13 | MapsToTheComplexProjectivePlaneAndIntersectionFormComplexity, 9d6d22c: bounded definite 2-handlebodies NP-complete | definite form | L | positive definiteness is an internal ℓ2 box on a coset (see ArchimedeanCompactnessLaw) |
| 14 | MonoidSchemeShadowOfManinsTheorem, 9038dd0: binomial H10 over Z NP-complete (exact cover) | fragment (binomials) | G | not a retraction: the exact-cover image is self-bounded (solutions forced into {0, ±1} by the support pattern), so (G1)+(G2) hold with K = Z and the hardness needs no box; the support semilattice supplies the upper bound |

Fourteen prior results, two mechanisms. In rows 9–13 the unbounded problem is easy (P or decidable by lattice reduction); in rows 1–8 and 14 the unbounded problem is NP-hard or undecidable and the device is invisible to the lower bound.

## Theorem 3 (which idempotent semirings carry the gadget)

**Theorem 3.** Let S be additively idempotent with 0 ≠ 1. Then S retracts onto 𝔹 if and only if S has a proper ideal P with 1 ∉ P that is *strong* (s + t ∈ P ⇒ s, t ∈ P) and *prime* (st ∈ P ⇒ s ∈ P or t ∈ P). In particular every additively idempotent semiring without zero divisors retracts onto 𝔹 via the support map s ↦ [s ≠ 0].

*Proof.* Given such P, put ρ(s) = 0 if s ∈ P and 1 otherwise. Additivity: s + t ∈ P iff both are in P (strong, plus ideal closure), so ρ(s + t) = ρ(s) ∨ ρ(t). Multiplicativity: st ∉ P iff s ∉ P and t ∉ P (prime, plus ideal closure), so ρ(st) = ρ(s) ∧ ρ(t). ρ(0) = 0, ρ(1) = 1. The section σ(0) = 0, σ(1) = 1 is a homomorphism because 1 + 1 = 1 in S (idempotence). Conversely ker ρ = ρ^{-1}(0) is such an ideal. For the last sentence take P = {0}: in an idempotent semiring s + t = 0 forces s = s + (s + t) = s + t = 0, so {0} is strong, and it is prime iff there are no zero divisors. ∎

Every nontrivial bounded distributive lattice has a prime ideal (prime ideal theorem), and lattice prime ideals are strong, which recovers Theorem 4 of ff2d8ac for lattices; T_N and 𝔹[G] have no zero divisors.

## §5 Predictions (new cases)

**Theorem 4 (proved).** For every abelian group G, including G = Z, and every nonzero B to which Theorem 3 of ff2d8ac applies, BIL_{𝔹[G]}(B) is NP-hard. The same holds over (N, max, ·), over (N ∪ {−∞}, max, +) with any submonoid of exponents, and over every additively idempotent semiring without zero divisors.

*Proof.* Theorems 1 and 3: 𝔹[G] (finite subsets, union, Minkowski sum) has no zero divisors because the Minkowski sum of nonempty sets is nonempty; (N, max, ·) has none because max is idempotent and N has no zero divisors. ∎

This is new information at the two open decidability cases of the semilattice run: 𝔹[Z] and (N, max, ·) are open for decidability (c817a36) but now have an NP lower bound by the same reduction as the finite case. The law predicts that if either is decidable, its hardness is exactly NP-hard plus whatever the upper bound mechanism costs; nothing in the lower bound distinguishes rank 0, 1 or 2 of the unit group, so the rank law of c817a36 and CliffordGluingCreatesBilinearHardness (5840f41) is purely an upper-bound phenomenon.

**Conjecture 5 (box source, new instance).** Height-≤N isomorphism of finitely generated abelian groups given by integer relation matrices (find P ∈ GL_n(Z) with ‖P‖∞ ≤ N and P·M·Q = M' for some Q) is NP-complete for every fixed N ≥ 1. Evidence: the unbounded problem is Smith normal form (P), the shear part of Aut(Z^r ⊕ torsion) is a lattice coset of unbounded dimension, and row 11 is the class-2 analogue. The diagnostic of the law places it in source (L); what is missing is a block-permutation lemma excluding non-coset automorphisms, as in d4d14f1.

**Prediction 6 (diagnostic).** Any future bounded Manin-family result can be sorted in advance: if the unbounded problem is NP-hard by a self-bounding compiler, the bounded problem is NP-hard for every device containing the compiler's witness set, and work should go only into the upper bound; if the unbounded problem is in P, hardness, if any, must come from a lattice coset of unbounded dimension, and a device that fixes the coset dimension (for example bounded rank) gives P.

## Where the law stops

- It says nothing about upper bounds. Whether the Δ-problem is in NP is a separate question (CompactnessIsCertificateLength, companion package).
- A device that removes the gadget's witness set (genericity, fixed shapes, bounded concurrence) is outside Theorem 1; those drops are treated in ArchimedeanCompactnessLaw and in the concurrence packages (db9d776, 15fb9dd).
- Over semirings with zero divisors and no strong prime ideal (finite semirings in general) the law gives nothing; this is open question 2 of ff2d8ac.

## Open questions

1. Is every finite commutative semiring S with 0 ≠ 1 either retractable onto a carrier or of polynomial-time B-systems for all B? A finite-domain CSP dichotomy argument (Bulatov 2017, arXiv:1703.03021; Zhuk 2017, arXiv:1704.01914) applies to bounded-arity flattenings but the B-format has unbounded arity.
2. Is there a third source? No result in the repository needs one; a candidate would be a bounded problem whose unbounded version is in P and whose hardness does not come from a lattice coset.
3. Conjecture 5.

## Credits

F. Manin (Conjecture 7.2); B. Koymans and C. Pagano (Hilbert's tenth problem over finitely generated rings, used by the source compiler); R. M. Karp (knapsack); P. van Emde Boas (lattice problems in the ℓ∞ norm, 1981); A. A. Bulatov and D. Zhuk (finite-domain CSP dichotomy); the prior packages listed in §4.
