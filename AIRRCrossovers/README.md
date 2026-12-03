# Crossovers with the AIRR archive

**The idea.** [AIRR](https://airr.science/) (Archive for Independent & Rigorous Research) is an open, AI-screened archive with about 800 records, most by one author. We read 49 records on algebraic complexity, tensor rank, arithmetic and CSP metaproblems. Each one was checked by hand where possible and crossed with recent results in those areas. Where a record held a usable ingredient, we derived new consequences.

**Status.** Written proofs and one sketch, **not independently audited**. Confidence ratings are the authors' own. Several results are conditional on recent preprints; each file states its dependencies. AIRR records are author-reported and not refereed; their "Lean-verified" labels often cover side conditions rather than headline theorems, so every AIRR ingredient used here was re-checked by hand.

## Files

| File | Contents |
|---|---|
| [TensorRankAndMatrixMultiplication.md](TensorRankAndMatrixMultiplication.md) | Asymptotic rank of small Coppersmith–Winograd tensors, the matrix-multiplication slice of Strassen's asymptotic spectrum, spin-factor Jordan algebras |
| [PolymorphismMetaproblems.md](PolymorphismMetaproblems.md) | Lazard transfer for group polymorphisms; NP-completeness of the abelian-heap metaproblem (a Bodirsky–Weiß question); promise metaproblems |
| [CircuitsAndPermanents.md](CircuitsAndPermanents.md) | 3-dimensional permanent, hyperdeterminant and mixed discriminant over every field; monotone counting circuits for Hamiltonian cycle; graph-class dichotomy for permanents |
| [ArithmeticAndGRH.md](ArithmeticAndGRH.md) | Shunia's abundant-number endpoint under RH; localized Weil positivity; where Dedekind GRH is needed in Koiran's AM argument (sketch) |

## Main results

| # | Statement | Status | Depends on |
|---|---|---|---|
| 1 | R̃(cw_q) ≥ (q+1)·q^{1/(4(q²−1))} > q+1 for every q ≥ 2, over every field | proof, 85% (90% for q ≤ 7) | the rectangular matrix-multiplication exponent (OpenAI, Nov 2026) |
| 2 | Meta(abelian heap) is NP-complete, even for unary structures. Abelian-heap CSPs are uniformly solvable in P, but finding the group is NP-hard | proof, 90% | AIRR record 24VHMM2MDH8JS80D, re-checked |
| 3 | Lazard transfer: group polymorphisms of class < p can be replaced by abelian ones; the metaproblems are NP-complete on unary structures for every prime | proof, 95% / 85% | none |
| 4 | Exact matrix-multiplication slice of the asymptotic spectrum; the asymptotic rank of any direct sum of ⟨a,b,c⟩ tensors | proof, 85–90% | the rectangular exponent |
| 5 | per3_N, Det3_N and the mixed discriminant need superpolynomial border circuits over every field, including characteristic 2 | proof, 90% | OpenAI Hamiltonian-cycle/permanent lower bound |
| 6 | The spin factor J_D is a cube term plus cw_{D−1}: border rank D+1 in two lines; R̃(J_D) > D | 97% / 85% | result 1 for the second part |
| 7 | Dedekind GRH is needed in Koiran's argument only for non-abelian Galois action on components; S₅ no-go | sketch, 65%; no-go proved | the formalized Dirichlet GRH |
| 8 | Monotone counting circuits for Hamiltonian cycle on degree-3 digraphs need 2^{Ω(N)} addition gates | proof, 85% | AIRR record 3ZFG265MHZ8E1RM5 (Jukna's Problem 3), re-checked |
| 9 | PMeta(abelian heap, heap) is NP-hard, so the linearity hypothesis of Bodirsky–Weiß Prop. 7 is necessary | proof, 85% | none |
| 10 | Shunia's c = 1 endpoint holds unconditionally, with a two-sided (log n)^{1/4} window | proof given RH, 85% | the formalized RH; novelty depends on Shunia's paper |

## Open questions
- Unary CosetGen(C_n) when n has three or more prime factors (conjectured NP-hard).
- The bad-prime bound needed to turn result 7 into a proof.
- Whether R̃(cw_q) > q+1 can be shown without the rectangular exponent; the reverse laser method alone stalls at exactly q+1.
- Planar degree-3 Hamiltonian-cycle polynomial hardness.

## Credits
The AIRR ingredients come from records by Lluis Eriksson; each is cited by ID in the files. Other sources are cited in each file:
- Bodirsky–Weiß (arXiv 2602.00778);
- Jukna (arXiv 1502.01865);
- Shchesnovich (2016);
- the OpenAI November 2026 preprints;
- the formalized GRH project.
