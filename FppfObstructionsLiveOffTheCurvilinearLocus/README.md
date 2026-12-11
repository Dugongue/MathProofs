# fppf obstructions live off the curvilinear locus

**Status: written proof, not independently audited.**

## Summary

Low (Hexagon 2612.01253) built an absolutely integrally closed (AIC) local ring with a free rank-3 algebra that has no section. This answers Schröer's question and refutes Wraith's conjecture on Blechschmidt's reading. We locate where such obstructions can live. Over an AIC local ring, a finite free algebra fails to have a section only if **every local factor of its closed fibre has embedding dimension at least 2**, i.e. lies off the curvilinear locus of the Hilbert scheme of points. This one statement recovers four known facts: AIC is equivalent to sections for monogenic covers; Hensel splitting of finite étale covers; Low's rank ≤ 2 remark; and the shape of Low's rank-3 fibre. It also predicts two new things, both proved here. First, **syntomic (indeed Gorenstein-fibred) covers of rank ≤ 3 always have sections over AIC local rings**, so a syntomic obstruction, if it exists, has rank ≥ 4 and fibre of type k[x,y]/(x², y²). Second, obstructions occur in **every rank n ≥ 3**: the binary n-ic rings of Nakagawa and Wood have no section over Low-type rings built on N ≥ n+1 parameters, and one ring A_N obstructs every rank 3, …, N−1 at once. The proof of the second point simplifies Low's Krull-height step: the linear factor comes from a point of ℙ¹, so its coefficient ideal is automatically primary or trivial.

## The law

**Curvilinear law.** Let A be an AIC local ring and B a nonzero finite free A-algebra. Then B = ∏ Bⱼ with Bⱼ local, and if some closed fibre B̄ⱼ ≅ k[t]/(tᵉ) (curvilinear), then B → A has a retraction. Equivalently: fppf obstructions over AIC local rings are supported entirely on fibres of embedding dimension ≥ 2.

Complement (**rank-n obstruction theorem**). For every n ≥ 3 and every N ≥ n + 1, the generic binary n-ic ring has no section over the AIC local ring A_N obtained from F[x₁, …, x_N]_{(x)} by adjoining roots of all monic polynomials.

## Instance table (recovered results)

| # | Known result | How it is recovered | Source |
|---|---|---|---|
| 1 | Local AIC ⇔ every cover A → A[T]/(g), g monic, has a section | monogenic = curvilinear-fibred (Theorem 1.3 and its proof) | Schröer, Points in the fppf topology (2017), Prop. 4.2 (first part) |
| 2 | Finite étale covers of a strictly henselian ring have sections | fibre kⁿ, factor k is curvilinear (Cor. 1.4(2)) | EGA IV 18.8 (classical) |
| 3 | Over AIC local rings, free algebras of rank ≤ 2 have sections | non-curvilinear needs length ≥ 3 (Cor. 1.4(1)) | Low, Hexagon 2612.01253, Remark 3.2 |
| 4 | Low's rank-3 counterexample has fibre k[x,y]/(x,y)², not monogenic | forced: it is the *only* possible rank-3 obstruction fibre (Cor. 1.4(4)) | Low, Hexagon 2612.01253, Thm 1.1, Remark 3.2 |
| 5 | Low's Theorem 1.1 itself | case n = 3, N = 4 of Theorem 2.2 | Low, Hexagon 2612.01253 |

## New predicted cases (proved)

1. **Syntomic threshold.** Every finite free algebra of rank ≤ 3 with Gorenstein closed fibre (in particular every syntomic or lci one) over an AIC local ring has a section. A rank-4 syntomic obstruction must be local with fibre of Hilbert function (1, 2, 1): two conics with all coefficients in 𝔪 and no common A-point. This sharpens the setting of Low's syntomic-local conjecture (2612.01253, Remark 3.3).
2. **Obstruction fibres classified in ranks 3 and 4.** Rank 3: the fibre is k[x,y]/(x,y)², uniquely. Rank 4: B is local and the fibre has Hilbert function (1, 3) or (1, 2, 1).
3. **Every rank n ≥ 3 obstructs.** Theorem 2.2: the generic binary n-ic ring has no section over A_N for N ≥ n + 1. A single A_N obstructs ranks 3, …, N−1 simultaneously.
4. **Obstruction ⟂ smoothability.** The obstruction fibres in (3) are smoothable (the generic binary n-ic ring is generically étale). So fppf obstructions are not a non-smoothability phenomenon, in contrast with the smoothability thresholds of Hexagon 2612.01258.

## Results

| Statement | Status |
|---|---|
| Theorem 1.3 (curvilinear law) | PROVED |
| Corollary 1.4 (1)–(5): rank ≤ 2; reduced point / étale; Gorenstein rank ≤ 3; rank-3 and rank-4 fibre shapes | PROVED |
| Theorem 2.2: binary n-ic obstruction over A_N, 3 ≤ n ≤ N−1 | PROVED, using Wood's identification Spec R_f ≅ S_f for primitive f and Grothendieck's parafactoriality theorem as cited theorems |
| Remark 2.4: obstruction fibres are smoothable | PROVED (uses disc R_f = disc f, Nakagawa–Wood) |
| Converse of the curvilinear law | KILLED (A[x,y]/(x²,y²) retracts) |
| "Integral AIC local ⇒ fppf-local" as new | KILLED as prior art (Schröer 2017, Prop. 4.2); different mechanism, not implied by the law |
| Syntomic-local but not fppf-local AIC ring (Low's conjecture) | OPEN; first possible case is rank 4, fibre (1,2,1) |

Score: **5**. Breadth: it ties a topos-theoretic question (points of the fppf topos, Wraith's conjecture) to the curvilinear/smoothable stratification of Hilbert schemes of points and to the invariant theory of binary forms. Commutative algebraists working on fppf/syntomic points would cite it; it does not settle a named open question.

## Not-a-renaming check

Neither Low's theorem nor Hensel's lemma implies the rank ≤ 3 syntomic statement, the uniqueness of the rank-3 obstruction fibre, or obstructions in ranks n ≠ 3. The law implies all three.

## Open questions

1. Does some AIC local ring have a rank-4 syntomic obstruction (two conics, fibre k[x,y]/(x²,y²))? The Segre-cone argument of Low has no direct analogue, because the generic two-conic cover is not determinantal.
2. Is there one AIC local ring with obstructions in every rank n ≥ 3? This needs infinitely many parameters; the Noetherian finite stages of Lemma 2.1 do not directly apply.
3. Which non-curvilinear local algebras C are *obstruction types*, i.e. are the fibre of some free algebra without a section over some AIC local ring? Known: (1,2) and every C ⊗ k[t]/(tᵐ) with C an obstruction type (tensor with a monogenic algebra preserves non-existence of sections). Is every non-curvilinear C an obstruction type?
4. Do non-smoothable fibres (e.g. Hilbert function (1, d, 3), d ≥ 14, Hexagon 2612.01258) obstruct?
5. Is the "rank ≤ n fppf-local" hierarchy strict for every n ≥ 3? Is fppf-locality finitely axiomatizable over AIC local rings?

## Credits

- Hexagon 2612.01253, Zhen Lin Low, *An absolutely integrally closed local ring which is not fppf-local* (the rank-3 counterexample, its stage construction and its cubic-ring argument).
- Hexagon 2612.01258, Robert Barritz, *A sharp smoothability threshold in a two-parameter Cauchy family* (local algebras by Hilbert function, smoothability).
- S. Schröer, *Points in the fppf topology*, Ann. Sc. Norm. Super. Pisa (2017). G. C. Wraith, *Generic Galois theory of local rings* (1979). I. Blechschmidt, thesis (2017).
- M. M. Wood, *Rings and ideals parametrized by binary n-ic forms*, J. London Math. Soc. (2011); J. Nakagawa (1989), binary forms and orders of algebraic number fields.
- A. Grothendieck, SGA 2, Exp. XI (parafactoriality).
