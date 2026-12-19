# ProofAtlas closing attempts: Set Cover, H10 over C(t), Zilber quasiminimality, Evasiveness

Four problems from the ProofAtlas top 500 (edition v36, status-6-neon-1, https://www.proofatlas.ai/open-problems/) were chosen because recent 2026 results looked as if they might give new leverage: SETH is false (OpenAI, deterministic #k-SAT in 2^{O_k(n log log n/√log n)}, 2026-10-25), Schanuel's conjecture (OpenAI, 2026-12-11), ω = 9/4 (OpenAI release of 2026-11-24), and our earlier evasiveness work.

**Status: none of the four problems is solved here.** *Update (2026-12-18): #154 has since been resolved by others. Koana–Kumabe–Nederlof (arXiv:2612.05927) refute the Set Cover Conjecture.* Each note proves a new partial result or a sharp obstruction. All proofs are written by hand and have not been independently audited. The C++ programs (`*.cpp`) are sanity checks only.

| ProofAtlas | Problem | Main new result | Note |
|---|---|---|---|
| #154 | Set Cover Conjecture (SeCoCo) | **Superseded (2026-12-18): SeCoCo is false.** Koana–Kumabe–Nederlof (arXiv:2612.05927) compute minimum k-Set Cover in 2^{O(kn log log n/√log n)}, which refutes it; the "equivalent to uniformly dense instances" reduction below is no longer needed. Original content: using that SETH is false: every k-Set Cover instance with εn elements of degree ≤ c_k√(log n), or with at most c_k·n√(log n) sets, is solvable in O*(2^{(1−Ω(1))n}). So SeCoCo is equivalent to its restriction to uniformly dense instances. k-Hitting Set takes 2^{o(n)} time. ω = 9/4 refutes the asymptotic rank conjecture, which closes the Björklund–Kaski/Pratt route, and Pratt's tensor gives no usable bound at ω = 9/4 | [SetCoverConjectureAfterSETH.md](SetCoverConjectureAfterSETH.md) |
| #256 | Hilbert's Tenth Problem over C(t), t named | Degree-bounded Lefschetz transfer: C(t) ⊨ φ iff F̄_p(t) ⊨ φ with witnesses of degree bounded independently of p, for almost all p. An explicit sentence over Z[t] (from elliptic curves with and without CM) is false in C(t) but true in F̄_p(t) for every odd p. So characteristic-p undecidability proofs lift only if their witnesses have bounded degree. Schanuel and the number-field results cannot bear on the problem | [HilbertTenthOverComplexRationalFunctions.md](HilbertTenthOverComplexRationalFunctions.md) |
| #332 | Zilber's quasiminimality conjecture | Schanuel removes no hypothesis: Bays–Kirby (2018) already derived quasiminimality from exponential-algebraic closedness (#295) alone. With Schanuel, several earlier conditional results become unconditional. New and unconditional: every existentially definable set with one exponentiated quantified variable is countable or co-countable, and the same holds for two such variables except in one explicit open case | [ZilberQuasiminimalityExistentialFragments.md](ZilberQuasiminimalityExistentialFragments.md) |
| #365 | Evasiveness conjecture | For n = 2u with u odd and a prime factor p ≥ √u (excluding base-2 Wieferich primes ≡ 1 mod 4; only 1093 is known), every nontrivial monotone regular-uniform graph property is evasive. This removes the binomial hypothesis of the earlier package for these n; the first new case is n = 98. Proved with new 2-adic, Lucas and mod-p³ criteria | [EvasivenessRegularUniformTwiceOdd.md](EvasivenessRegularUniformTwiceOdd.md) |

## Open questions (selected)

- ~~SeCoCo on uniformly dense instances~~: settled, because SeCoCo is false (Koana–Kumabe–Nederlof, arXiv:2612.05927). Still open: weighted k-Set Cover with arbitrary binary weights at the same rate. The rate known for that is (log n)^{1/(8k)}, from `WhichProblemsBecomeSubexponentialAfterTSP`.
- An undecidability proof for C(t) with bounded-degree witnesses, or a proof that none exists.
- Exponential-algebraic closedness; the excluded two-variable case of the existential fragment.
- Evasiveness of regular-uniform properties for every n ≡ 2 mod 4 (484 odd u ≤ 20001 are still uncovered, the first being 343, 539, 637 and 1001); a conjectured valuation formula would settle n = 2p^a.

## Relation to earlier packages

The evasiveness note extends `UniversalEngineOnFourProofAtlasProblems` and the `ExactQueryComplexity` packages. The Zilber note uses `ExistentialTheoriesOfComplexAndPseudoExponentiation`. The C(t) note discusses `ArtinSchreierH10`, which covers characteristic p.

## Credits

Results used: OpenAI (2026; ETH/SETH false, Schanuel's conjecture, ω = 9/4), Bays–Kirby, Brownawell–Masser, Ax, Mantova, D'Aquino–Fornasiero–Terzo, Pratt, Björklund–Kaski, Cygan et al., Kahn–Saks–Sturtevant, Oliver, Denef, Kim–Roush, Pheidas, and Silverman (*The Arithmetic of Elliptic Curves*). These are cited in each note.
