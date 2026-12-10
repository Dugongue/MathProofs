# Exponent equations in virtually special groups, and rank-two completion over imaginary quadratic rings

Status: informal, not independently audited. Proved modulo Lohrey–Zetzsche (arXiv 1509.05957, Theorem 14 and Lemma 19, opened), Wise's virtual specialness of cusped hyperbolic 3-manifold groups and Haglund–Wise (cited by name), and Selberg's lemma.

**Why a mathematician outside logic would care.** Is a partial matrix over the Gaussian integers (or any imaginary quadratic ring) completable to rank two? Which prescribed commutators are realisable in the Heisenberg group over such a ring? Both questions turn out to be decidable for every imaginary quadratic field, of any class number. The proof goes through the hyperbolic geometry of Bianchi groups (virtual specialness). The Heisenberg case also refutes a conjectured combinatorial criterion for class-two nilpotent groups: in H_3(ℤ[i]) every scalar shadow of the commutator form looks like that of the universal group H_5(ℤ), yet the problem is decidable.

## Results

| # | Statement | Status |
|---|---|---|
| 1.2 | **Finite-extension transfer with repeated variables.** If systems of exponent equations over G have effectively semilinear solution sets (resp. compressed exponent equations are in NP), the same holds for every finite extension H of G, **repeated variables allowed**. | proved (elementary) |
| 1.3 | In every finitely generated virtually special group, finite systems of exponent equations (repeated variables) have effectively semilinear solution sets; one compressed exponent equation is in NP. | proved modulo Lohrey–Zetzsche Thm 14 |
| 2.6 | **For every imaginary quadratic field K, rank-≤2 completion over O_K with a pinned 2×2 identity block, and more generally all rank-two determinant systems det(x_i, x_j) = c, det(x_i, g) = c over O_K², are decidable**, for every class number. | proved modulo Thm 1.3, Wise, Haglund–Wise, Selberg |
| 3.1 | Commutator-value systems in H_3(O_K) are decidable for every imaginary quadratic K. | proved (Thm 2.6 + round-1 Prop. 6) |
| 3.2–3.3 | H_3(O_K) is not "coordinate": every nonzero scalar functional of its commutator form has rank 4. So the Plücker conjecture of SharpThresholdLawIndex (decidable iff coordinate, universal otherwise) is **false**. | proved |

## Corrects

- **Lohrey–Zetzsche, Theorem 17 (as written).** The theorem is stated for compressed exponent equations, which allow repeated variables. Its proof rewrites each occurrence x_i = m + k_iy_i + r_i with occurrence-dependent k_i, r_i, and says explicitly that it preserves "each variable occurs only once". Repeated variables are therefore not covered. Repair (Lemma 1.1): the coset map is a permutation, so the common period m! works for all occurrences, and x = m!·y + r is substituted per variable. Theorems 17 and 18 then hold as stated. We have not checked whether later versions of that paper contain the same repair.
- **RankTwoCompletionAndTheUnitsOfTheRing, Theorem 5** (imaginary quadratic PIDs decidable, round 1). The cited Theorem 18 lacked a proof for repeated variables; Theorem 1.3 supplies it. The result now covers every imaginary quadratic O_K: for class number > 1, orbits are indexed by content ideals and the stabilisers are P_v ≅ 𝔞^{−2}.
- **ThreeMechanismsPhaseDiagram**: the ℤ[i] cell, listed there as open, is decidable.
- **SharpThresholdLawIndex §7.3** (Plücker conjecture): refuted by H_3(O_K).

## How it fits the law

- The rank-two decidable side needs two things: (i) the transfer sets {g : det(v, gw) = c} are finite unions of double cosets of finitely generated stabilisers, and (ii) the group SL_2(R) has decidable exponent systems. Virtually free is not needed; virtually special suffices.
- The method uses finite units twice: for the c = 0 transfer set, and through virtual specialness, which fails for infinite units (Margulis). Among number rings, O^× is finite only for ℤ and the imaginary quadratic rings. So this theorem and Theorem A cover every number ring the method can reach.
- Corollary 3.3 says the class-two invariant must be computed over the *ring of scalars* of the commutator map (Myasnikov; Garreta–Miasnikov–Ovchinnikov arXiv 1805.02573 Def. 3.1–3.2). H_3(O_K) has ℤ-form rank 4 but O_K-rank 2.

## Prior art and credits

- Lohrey–Zetzsche, "Knapsack in graph groups, HNN-extensions and amalgamated products", arXiv 1509.05957: Theorems 14, 15, 17, 18 and Lemma 19. All the substance of §1 is theirs; we only repair the repeated-variable case of the transfer.
- Wise (virtual specialness of cusped hyperbolic 3-manifold groups), Haglund–Wise (special cube complexes), Selberg (torsion-free finite-index subgroups), Ginsburg–Spanier (semilinear = Presburger).
- Rank-two integer completion decidable and NP-complete: public package ManinAIFrontiers/completion. Heisenberg-over-rings reduction: round-1 package OneCommutatorSystemsInClassTwoGroups, Prop. 6. Earlier internal notes of this project reported the five norm-Euclidean imaginary quadratic rings.

## Open

- Complexity for class number > 1 (NP is plausible, not checked).
- Real quadratic O_K and ℤ[1/p]: SL_2 is not virtually special, so the method does not reach them (see UnitCosetsAndRankTwoCompletion, Prop. 4.1, for why the unit-gadget lower bound also gives nothing there).
- Non-maximal imaginary quadratic orders (SL_2 is still virtually special, but contents need not be invertible ideals).
