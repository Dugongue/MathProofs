# Prescribed commutators are decidable exactly when the Dehn function is cubic

Take a finitely generated class-2 nilpotent group G whose commutator subgroup has Hirsch length 1. Systems of prescribed commutators [U, V] = c in G (CV-systems) are decidable exactly when the Dehn function of G is cubic. They are universal, with one fixed system realising every c.e. set, exactly when the Dehn function is quadratic. The link runs against intuition: H₅(ℤ) fills loops more cheaply than H₃(ℤ), yet its commutator equations are harder. The equivalence makes a prediction. The Dehn function is a quasi-isometry invariant and cannot see finite torsion, so the decidability law should not see torsion in γ₂ either. We prove this, which settles the torsion question left open in OneCommutatorSystemsInClassTwoGroups.

## The equivalence

Class 𝒞: finitely generated nilpotent groups of class 2 with h(γ₂(G)) = 1, i.e. γ₂ ≅ ℤ × (finite). Any torsion is allowed.

P(G): CV(G) is decidable. The law comes from the programme's commutator-equation results: "H₃ decidable, H₅ universal".
F: the identity on groups, read as a metric object through its Cayley graph, equivalently its Malcev completion N ≅ H_{2n+1}(ℝ) × ℝ^k.
Q(F(G)): the Dehn function δ_G is cubic, i.e. not quadratic.

**Theorem.** For G ∈ 𝒞 the following are equivalent:
- CV(G) is decidable;
- h(G/Z(G)) = 2;
- δ_G ≃ n³;
- δ_G is not ≼ n²;
- G is quasi-isometric to H₃(ℤ) × ℤ^k.

Otherwise CV(G) has a fixed universal system, δ_G ≃ n², and G is quasi-isometric to H_{2n+1}(ℤ) × ℤ^k with n ≥ 2. Corollary: on 𝒞, decidability of CV-systems is a quasi-isometry invariant.

Both sides are governed by the symplectic rank of the commutator form. On the metric side it decides whether horizontal (Legendrian) 2-discs exist. On the logic side it decides whether there is a three-term pairing that interprets multiplication. The tools on the two sides are disjoint: Diekert–Elder and DPRM on one, Malcev, Švarc–Milnor and Gromov–Allcock on the other. See Proof.md §5.

## Instance table (both sides known independently before this package)

| group | CV-systems | source | Dehn function | source |
|---|---|---|---|---|
| H₃(ℤ) | decidable | OneCommutatorSystemsInClassTwoGroups Thm 2 | n³ | Epstein et al.; Gersten |
| ⟨a, b \| [a,b] = z^d central⟩ | decidable | same, Thm 2 | n³ (commensurable with H₃) | classical |
| H₃(ℤ) × ℤ^k | decidable | same, Thm 2 | n³ | Brick; Gersten–Holt–Riley |
| H₅(ℤ) | universal | same, Thm 3 | n² | Gromov; Allcock; Olshanskii–Sapir |
| H_{2n+1}(ℤ), n ≥ 3 | universal | same, Cor 3.1 | n² | Allcock; Olshanskii–Sapir |
| H₅(ℤ) × ℤ^k | universal | same, Cor 3.1 (products) | n² | Brick |
| integral form with Frobenius data (d₁, d₂) = (1, 2) | universal | same, Thm 3 | n² | QI to H₅ (Malcev) |

## New case, predicted and proved

The Dehn side is blind to finite torsion, so the decidability law should be too. **Theorem 3.2** (Proof.md): if G ∈ 𝒞 has h(G/Z) ≥ 4, then CV(G) has a fixed universal system *even when γ₂ has torsion*. The proof runs the rank-4 encoding inside the subgroup of m-th powers, where m is the exponent of tors γ₂, and adds guard unknowns that force divisibility by m. An explicit new group is

G_tw = ⟨a₁, b₁, a₂, b₂, z, t | [a₁,b₁] = z, [a₂,b₂] = zt, t² = 1, z, t central⟩, with γ₂ ≅ ℤ × ℤ/2.

Neither the earlier universality theorem nor its product corollary covers G_tw (Proof.md §6). We prove that CV(G_tw) is universal and δ ≃ n².

## Results

| statement | status |
|---|---|
| Lemma 2.1: G ∈ 𝒞 is QI to H_{2n+1}(ℤ) × ℤ^k, 2n = h(G/Z) | PROVED (Malcev, Švarc–Milnor) |
| Prop 2.2: δ_G ≃ n³ if n = 1, ≃ n² if n ≥ 2 | PROVED (from cited Dehn-function theorems) |
| Thm 3.1: n = 1 ⇒ CV decidable | PROVED (earlier package, mod Diekert–Elder) |
| Thm 3.2: n ≥ 2 ⇒ fixed universal CV-system, any torsion in γ₂ | PROVED (new: torsion case) |
| Thm 4.1: the equivalence on 𝒞 | PROVED |
| Cor 4.2: CV-decidability is QI-invariant on 𝒞 | PROVED |
| Cor 6.1: G_tw universal, quadratic Dehn function | PROVED |
| Extension to h(γ₂) ≥ 2 (e.g. H₃ × H₃: decidable and cubic) | OPEN; consistent on that example |

Status: written proof, not independently audited.

**Score: 5.** It settles the torsion question of the earlier package and gives a sharp metric characterisation of the decidable side.
**Bizarreness: 3.** It links isoperimetry of Cayley graphs to Diophantine undecidability, with reversed monotonicity. The shared invariant (symplectic rank) is visible on both sides once found.

## Open questions

1. Does "CV decidable ⇔ δ cubic" hold beyond h(γ₂) = 1? H₃(ℤ) × H₃(ℤ) is decidable and cubic. The free class-2 groups N_{r,2} are decidable. Their Dehn functions for r ≥ 3 need to be pinned down from the literature. If they are quadratic, the law is sharp at h(γ₂) = 1.
2. Is CV-decidability a QI invariant among all finitely generated class-2 nilpotent groups? A test case is H₃(O_K) for real quadratic K, a lattice in H₃(ℝ)² that is QI to H₃(ℤ)². The prediction is decidable, which is equivalent to the open rank-two determinant problem over O_K.
3. Lipschitz homotopy groups: π₁^{Lip}(H^n) is nonzero for n = 1 and zero for n ≥ 2 (Dejarnette–Hajłasz–Lukyanenko–Tyson; Wenger–Young). Is "CV decidable ⇔ π₁^{Lip} of the asymptotic cone is nonzero" true on all finitely generated nilpotent groups of class 2?

## Credits

Malcev; Švarc, Milnor; Alonso (QI invariance of Dehn functions); Gromov, Allcock, Olshanskii–Sapir (quadratic Dehn function of H_{2n+1}, n ≥ 2); Epstein, Cannon, Holt, Levy, Paterson, Thurston, and Gersten (cubic for H₃); Gersten–Holt–Riley (polynomial upper bounds); Brick (products); Bridson (survey); Diekert–Elder (virtually free groups); Duchin–Liang–Shapiro, Levine, Roman'kov (equations in nilpotent groups); Davis, Putnam, Robinson, Matiyasevich. The decision-side input is from the packages OneCommutatorSystemsInClassTwoGroups and FixedObjectUniversalityForDecisionProblems.
