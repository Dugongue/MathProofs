# Free generation of braids: decidable on three strands, undecidable on four

Status: informal, not independently audited. Full proofs in `Proof.md`. The inputs from other papers are used as stated there, with theorem numbers taken from the sources.

## Inputs combined

- J. Yang and X. Zhang, *Undecidability of free generation by two integral matrices*, arXiv:2612.10525 (Kourovka Problem 19.60, P. M. Neumann's question). Theorem 1.1: fixed P, Q_* ∈ SL_D(ℤ) such that freeness of ⟨P, S Q_* S^{−1}⟩ is co-c.e.-complete. Tools used here: Proposition 3.2, Lemmas 3.3, 3.4, 3.6.
- I. Kazachkov, *The membership problem for right-angled Artin groups and mapping class groups*, arXiv:2611.37215. Theorem 1.5 (a fixed finitely generated free subgroup of the pentagon group A(C_5) with undecidable membership) and Theorem 1.2 (A(C_5) ≤ Mod(S) when 3g − 3 + p ≥ 2).
- Our side: the fixed-object universality pattern and the sharp low-rank thresholds of the project (rank two decidable, rank three universal; SubgroupMembershipInSL3ZAndTheZariskiDenseCore). This note finds the same kind of threshold in the braid groups, at four strands.
- Also used: Kim–Koberda, arXiv:1105.5056 (Theorem 2, Lemma 25(5)), and Gray–Nyberg-Brodda, arXiv:2409.11335, who record that subgroup membership in B_4 was open.

## Results

**Theorem A (subgroup membership in B_4).** There is a fixed finitely generated free subgroup H_4 of the pure braid group PB_4 and a computable sequence of braids β_n with β_n ∈ H_4 iff the n-th Turing machine halts on input n. So subgroup membership is undecidable in B_4 and PB_4. Gray and Nyberg-Brodda (J. Lond. Math. Soc. 2025) list this as open; Makanina's theorem covers only n ≥ 5. Combined with the decidability for n ≤ 3, subgroup membership in B_n is decidable iff n ≤ 3.

**Theorem B (Neumann's question for tuples of braids).** Whether finitely many given braids freely generate a free group is
- decidable in B_n for n ≤ 3;
- co-c.e.-complete in B_n for every n ≥ 4, already for tuples of one fixed length m in which all entries but one are fixed and the last runs through a conjugacy class.
In the "no" instances the group is F_{m−2} * ℤ², so abstract freeness is co-c.e.-hard too. The same holds in Mod(S) whenever 3g − 3 + p ≥ 2, in Aut(F_n) for n ≥ 4, and in SL_10(ℤ), improving the SL_12(ℤ) of Yang–Zhang for tuples.

**Theorem C (two braids).** There are n_0, a fixed braid P ∈ B_{n_0}, a fixed braid Q_* and computable conjugators S_n such that (P, S_n Q_* S_n^{−1}) is a free basis of F_2 when n ∉ K, and generates a group containing ℤ² when n ∈ K. So deciding whether two braids freely generate F_2 is co-c.e.-complete in B_N for N ≥ n_0. The same holds for two automorphisms of F_N and for two mapping classes of the (N+1)-punctured sphere.

| Statement | Status |
|---|---|
| A(C_5) ≤ PB_4, meeting the centre trivially (Lemma 1.1) | proved, given Kazachkov Thm 1.2 |
| A(C_5 ⊔ point) ≤ A(C_5), so A(C_5) * ℤ² ≤ PB_4 (Lemmas 1.2, 1.3) | proved, given Kim–Koberda Thm 2 and Lemma 25(5) |
| Theorem A: undecidable subgroup membership in B_4, PB_4 | proved, given Kazachkov Thm 1.5 |
| Theorem B, n ≤ 3: free generation decidable | proved |
| Theorem B, n ≥ 4: co-c.e.-complete (marked), co-c.e.-hard (abstract) | proved |
| Theorem B for Mod(S), 3g − 3 + p ≥ 2; for SL_10(ℤ) | proved |
| Theorem B for Aut(F_n), n ≥ 4 | proved modulo Artin's faithfulness theorem (classical) |
| Lemma 4.1: two-generator lemma for Γ^k ⋊ ℤ with central ρ^k | proved |
| Lemma 4.2: Γ^k ⋊ ℤ embeds in B_{4k} by cabling and rotation | proved |
| Theorem C for B_N, N ≥ n_0 = 4(2r + 3) | proved |
| Theorem C for Aut(F_N), Mod(S_{0,N+1}), SL_{10(2r+3)}(ℤ) | proved modulo classical facts (Artin faithfulness; capping kernel) |
| Mod(S) with 3g − 3 + p ≤ 1: free generation decidable | sketched (virtually free) |

## Why it matters

Neumann asked (Kourovka 19.60) for an algorithm that decides free generation by matrices over a principal ideal domain. Yang–Zhang answered negatively over ℤ, using integer matrices of a large unspecified size. Free generation of subgroups of braid and mapping class groups is a central theme (ping-pong for Dehn twists and pseudo-Anosovs, Koberda's right-angled Artin subgroups). Theorem B shows that no general method can work, and it places the switch exactly between three and four strands: B_3 is virtually F_2 × ℤ, while B_4 already contains the pentagon group. The threshold has the same shape as the project's matrix and equation thresholds, where two is decidable and the next case up is universal. Theorem A settles the subgroup membership problem for B_4, which Gray–Nyberg-Brodda list as open. Neither Kazachkov nor Yang–Zhang mentions braid groups.

## Prior art

- Makanina (1981): subgroup membership undecidable in B_n, n ≥ 5 (via F_2 × F_2). F_2 × F_2 does not embed in B_4 (Akimenkov; recorded by Gray–Nyberg-Brodda).
- Gray–Nyberg-Brodda (arXiv:2409.11335): submonoid membership in B_n is decidable iff n ≤ 3. They state that subgroup membership, the group problem and the identity problem in B_4 are open. They also note A(C_5) ≤ B_4, following Almeida–Lima.
- Ko–Potapov (arXiv:1707.08389): *semigroup* freeness undecidable in B_n for n ≥ 5 and open for B_4. This is a different problem: it asks whether the generated semigroup is free, not the group.
- Free generation of the group by F_2 × F_2 tuples is decidable: a free subgroup of F × F projects injectively to a factor. So Makanina's route gives nothing for Neumann's question. The pentagon group is what makes Theorem B possible.
- Our repository: SubgroupMembershipInSL3ZAndTheZariskiDenseCore (SL_3(ℤ) contains neither F_2 × ℤ nor A(C_5), so this route stops above dimension 3). No earlier package on braids or free generation.

## Open questions

1. Two braids in B_n for 4 ≤ n < n_0. B_4 cannot contain the wreath-type group used here, because it has no ℤ^4.
2. Identity problem and group problem in B_4. Semigroup freeness in B_4.
3. Free generation in SL_3(ℤ) (open core: Zariski-dense thin tuples) and in SL_4(ℤ). (Correction 2026-12-12: Wang, arXiv math/0701493, Thm 13, already embeds A(C_5) in SL_5(ℤ), so the construction here gives co-c.e.-hard free generation in SL_n(ℤ) for every n ≥ 5; only n = 4 remains open here.) Does A(C_5) embed in SL_4(ℤ)?
4. Closed surfaces: pairs of mapping classes of a closed surface of large genus (this needs a free cyclic symmetry and control of boundary twists).
5. Is abstract freeness of a two-generated braid subgroup co-c.e.? (The commuting case needs an algorithm for relations between commuting braids.)

## Credits

New arXiv inputs: J. Yang and X. Zhang (arXiv:2612.10525) and I. Kazachkov (arXiv:2611.37215). Also used: S. Kim and T. Koberda (arXiv:1105.5056), T. Koberda (arXiv:1007.1118), R. D. Gray and C.-F. Nyberg-Brodda (arXiv:2409.11335). Combination, the B_3 algorithm, the cabling lemma and the central-extension version of the two-generator lemma are new here.
