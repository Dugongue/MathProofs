# Realization rank of non-local games

Status: informal, not independently audited.

The ghost hierarchy assigns to an existence problem a **realization rank** r: the least level of an observer frame at which every ghost (unital functional non-negative on the level's sound cone), restricted to a base space, lies in the hull of true witnesses. Its calibration table reads the negative solution of Connes' embedding problem as "r = ∞". This package makes that precise in the Navascués–Pironio–Acín (NPA) frame, gives an explicit phantom for perfect play, and proves a frame-independent realization-necessity theorem (the realization form of the hierarchy's T2).

Conventions (base, the two hulls conv / closed conv, per-objective rank r_b) as in RealizationRankOfPolynomialFrames.

## Theorems

**Lemmas N1–N3.** Commuting-operator strategies give compatible ghosts at every NPA level; each level has an explicit order unit, so ghost sets are compact; on correlations the two hulls are C_q and C_qa.

**Theorem G1.** For the game G_SEP of Ji–Natarajan–Vidick–Wright–Yuen (MIP\* = RE, Theorem 12.10: val ≤ 1/2, val_co = 1), the realization rank in the NPA frame is ∞ even on the two-dimensional base span{1, value}, for both hulls.

**Corollary G1′.** In any scenario, finite r on the correlation base forces C_qa = C_qc = a projected spectrahedron at level r; so r = ∞ wherever C_qa ≠ C_qc.

**Theorem G2.** The perfect-play instance of G_SEP has no witnesses but obstruction rank ρ = ∞ in the NPA frame with perfect-play constraints; a phantom (compatible ghosts at all levels) exists, by compactness of the level ghost sets.

**Theorem R (realization necessity).** In any effectively Archimedean sound frame family (c.e. dense generators, explicit order-unit constants), if a base observable has an uncomputable but lower-semicomputable witness value, then no computable function bounds its realization rank.

**Corollary G3.** For the halting family M ↦ G_M (JNVWY, Theorem 12.6), no effective sound calculus has computably bounded realization rank for the game value; in the NPA frame halting instances have r_ω ≤ 2, so for every computable B some non-halting instance has r_ω > B(M).

## Results table

| Statement | Status |
|---|---|
| Lemma N1, N2, N3 | proved |
| Theorem G1 | proved modulo JNVWY Theorem 12.10 (opened) |
| Corollary G1′ | proved |
| Theorem G2 (phantom for perfect play) | proved modulo JNVWY Theorem 12.10 (opened) |
| Theorem R | proved |
| Corollary G3 | proved modulo JNVWY Theorem 12.6 and the lower semicomputability of the entangled value stated in their Section 1 (opened) |

## Relation to the ghost hierarchy

- **Confirms** the calibration row "Connes embedding: r = ∞", now with a two-dimensional base and an explicit game, and shows the same commuting-operator objects give ρ = ∞ for the perfect-play instance: realization rank and obstruction rank are one invariant here.
- **Repairs T2** for existence problems: Theorem R is the realization analogue and applies to every effective sound calculus simultaneously, which is the one place where r yields a frame-independent statement.
- **Reduces to known theory.** Within the NPA frame, r on the correlation base is the finite-convergence question of the NPA hierarchy onto C_qa; pointwise realization is the flat-extension (rank-loop) criterion; r = ∞ carries no information beyond C_qa ≠ C_qc. Theorem R is the realization-rank reading of the JNVWY remark that no algorithm interleaving outer and inner approximations always halts. In the language of non-commutative Choquet theory (Davidson–Kennedy), ghosts are states of truncated operator systems and witnesses are finite-dimensional representations; r measures at which truncation the states become finite-dimensional mixtures, a question Choquet boundary theory does not address and which here has answer "never".

## Prior art and credits

Navascués–Pironio–Acín (2008) and Doherty–Liang–Toner–Wehner (2008): the SDP hierarchy. Tsirelson: the problem. Fritz; Junge–Navascués–Palazuelos–Pérez-García–Scholz–Werner; Ozawa: Connes ⇔ Tsirelson. Ji–Natarajan–Vidick–Wright–Yuen, *MIP\* = RE*, arXiv 2001.04383: Theorems 12.6 and 12.10, used as stated. Slofstra; Dykema–Paulsen–Prakash: non-closure of quantum correlation sets. Gao–Yu–Zhi (arXiv 2610.10248): explicit Tsirelson counterexample via a linear system game (cited by JNVWY; not opened). Curto–Fialkow: flat extensions. Davidson–Kennedy: non-commutative Choquet boundary.

## Open questions

1. In the NPA frame, is r_ω(I_M) = ∞ for some non-halting M of the JNVWY family, or only non-computably large?
2. Is there a scenario with C_qa = C_qc (e.g. the CHSH scenario) where r on the correlation base is finite? Corollary G1′ would then give an exact SDP description of C_qa.
3. Is the set {G : r_ω(G) ≤ 2} decidable?
