# Proof: the genus-one layer over a number field is decidable unless infinitely many curves have infinite Ш at every prime

Notation as in TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField (cited as [HUB]): g_K is the common Turing degree of RANK(K), GO(K), CUR(K), D_2(K), HTP_2(K), BLIN_3(K), GT_2(K). For an elliptic curve E/K and a prime p, Ш(E/K)[p^∞] is the p-primary part of the Tate–Shafarevich group; it is finite or contains a copy of (ℚ_p/ℤ_p)^{s} with s ≥ 1, its corank s_p(E/K) (Cassels: Ш[p^∞] ≅ (ℚ_p/ℤ_p)^{s} ⊕ finite).

Define the **bad set**

B_K = {E/K up to K-isomorphism : Ш(E/K)[p^∞] is infinite for every prime p}.

## 1. A single algorithm with an exact failure set

**Theorem 1.1.** There is an algorithm 𝒜, uniform in K, which on input E/K halts with output rank E(K) if and only if E ∉ B_K. Consequently there is a uniform partial decision procedure for GO(K) that halts on every genus-one curve C with C(K) ≠ ∅ and on every C whose Jacobian is not in B_K.

*Proof.* For each prime p and each k ≥ 1 the p^k-Selmer group Sel^{p^k}(E/K) is finite and computable (classical descent over K(E[p^k]); Cassels, Schaefer–Stoll; the computability for all p and k is row 1 of TateShafarevichFinitenessIsSigmaTwo). The exact sequence

0 → E(K)/p^k E(K) → Sel^{p^k}(E/K) → Ш(E/K)[p^k] → 0

gives, with r = rank E(K) and T = E(K)_tors (computable),

log_p |Sel^{p^k}| = k·r + log_p |T/p^k T| + log_p |Ш[p^k]|.

Put u_{p,k} = log_p |Sel^{p^{k+1}}| − log_p |Sel^{p^k}| − (log_p |T/p^{k+1}T| − log_p |T/p^k T|). Then u_{p,k} = r + (log_p |Ш[p^{k+1}]| − log_p |Ш[p^k]|) ≥ r for every k, and u_{p,k} = r + s_p for all k beyond the exponent of the finite part of Ш[p^∞]. Lower bounds ℓ_j ↑ r come from searching for independent points (Lemma 1.1 of [HUB]).

𝒜 dovetails over (p, k, j) and halts when ℓ_j = u_{p,k}, outputting that value. If it halts, the output is r because ℓ_j ≤ r ≤ u_{p,k}. If E ∉ B_K, pick p with Ш[p^∞] finite: then s_p = 0, u_{p,k} = r for large k, and ℓ_j = r for large j, so 𝒜 halts. If E ∈ B_K, then s_p ≥ 1 for every p, so u_{p,k} ≥ r + 1 for all large k; and for small k, u_{p,k} ≥ r + (log_p |Ш[p^{k+1}]| − log_p |Ш[p^k]|) ≥ r + 1 as well, because Ш[p^∞] ⊇ ℚ_p/ℤ_p forces |Ш[p^{k+1}]| ≥ p·|Ш[p^k]| for every k. So no u_{p,k} equals r and 𝒜 never halts.

For GO: on input C, search for a point of C(K) and, in parallel, compute E = Jac C and run 𝒜; when 𝒜 halts, decide C(K) ≠ ∅ by the rank-based procedure of [HUB], Theorem 2.1(b). ∎

**Remark 1.2.** The failure set is exactly B_K, not "Ш infinite": a curve with Ш[2^∞] infinite but Ш[3^∞] finite is decided. Over ℚ, row 3(i) of GenusOneLayerTuringEquivalencesAndHypothesisLadder states the decidability direction; the exactness of the failure set and what follows below are new for general K.

## 2. Undecidability forces infinitely many bad curves, up to isogeny

**Theorem 2.1.** If GO(K) is undecidable (equivalently g_K ≠ 0), then B_K contains infinitely many K-isogeny classes. The same holds inside any family: if GO(K) restricted to a c.e. set 𝔉 of curves is undecidable, then infinitely many K-isogeny classes of Jacobians of members of 𝔉 lie in B_K.

*Proof.* Suppose B_K meets only finitely many isogeny classes, with representatives E_1, …, E_m and ranks r_1, …, r_m (finitely many integers, so they may be hard-wired). Isogenous curves have equal rank. Whether E is K-isogenous to E_i is decidable: by the effective isogeny theorem (Masser–Wüstholz, with explicit constants by Gaudron–Rémond) a K-isogeny, if one exists, exists of degree bounded explicitly in [K:ℚ] and h(E), h(E_i), and isogenies of bounded degree are found by computing kernels of bounded order. On input E: decide isogeny to each E_i; if isogenous, output r_i; otherwise run 𝒜, which halts because ranks are isogeny-invariant and Ш[p^∞] finiteness is isogeny-invariant (an isogeny of degree prime to p induces an isomorphism on p-primary parts of Ш, and finiteness of some Ш[p^∞] is an isogeny invariant because an isogeny and its dual compose to multiplication by the degree, so the coranks agree). So RANK(K) would be computable and g_K = 0. The family version is identical, restricted to inputs from 𝔉. ∎

## 3. Propagation through fields

**Theorem 3.1.** Let K ⊆ L. If GO(K) is undecidable, then infinitely many K-isogeny classes of curves E/K have base change E_L in B_L. In particular, if GO(ℚ) is undecidable, then for every number field L there are infinitely many ℚ-isogeny classes of curves E/ℚ with Ш(E_L/L)[p^∞] infinite for every prime p.

*Proof.* By [HUB], Theorem 3.1, rank E(K) is computable from rank E_L(L) (one query). If only finitely many isogeny classes of E/K had E_L ∈ B_L, run 𝒜 over L on E_L for all other E and hard-wire the rest; by Theorem 3.1 of [HUB] this computes RANK(K). ∎

Consistency check (not needed for the proof): for p ∤ [L:K], restriction–corestriction shows Ш(E/K)[p^∞] → Ш(E_L/L)[p^∞] has kernel killed by [L:K], hence injective, so infinite Ш[p^∞] over K stays infinite over L for those p.

## 4. The barrier

**Corollary 4.1.** For any number field K, a proof that any one of GO(K), CUR(K), D_2(K), HTP_2(K), BLIN_3(K), GT_2(K) is undecidable, or that d(K) = 1, produces, for every finite extension L of K and every prime p, infinitely many isogeny classes of elliptic curves over L with Ш[p^∞] infinite. In particular no such proof can exist if Ш(E/L)[p^∞] is finite for all but finitely many isogeny classes, for one L ⊇ K and one p per curve. A Σ⁰₁-hardness proof would in addition refute the finiteness of Ш for infinitely many curves at once, so any hardness route through the genus-one layer (dimension n_K + 1 via genus-one fibres, BLIN_3, general-type surfaces) must construct infinite Ш.

*Proof.* [HUB] Theorem 2.1 puts every listed problem in g_K; TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField gives d(K) = 1 iff g_K ≠ 0. Apply Theorems 2.1 and 3.1. ∎

## 5. Unconditional decided regions (quoted)

By Theorem 1.1, GO is decided, uniformly, on every curve whose Jacobian has some finite Ш[p^∞]. The membership of a curve in the following regions is semi-decidable, so 𝒜 together with a search for the certificate halts on them. These finiteness results are quoted from the literature and not re-proved here.

1. K = ℚ, analytic rank ≤ 1: L(E,1) ≠ 0 is certified numerically; root number −1 together with L'(E,1) ≠ 0 certifies analytic rank 1. Then Ш(E/ℚ) is finite (modularity: Wiles, Taylor–Wiles, Breuil–Conrad–Diamond–Taylor; Gross–Zagier; Kolyvagin).
2. K abelian over ℚ, E defined over ℚ, L(E, χ, 1) ≠ 0 for every character χ of Gal(K/ℚ): then E(K) is finite and Ш(E/K)[p^∞] is finite for all but finitely many p (Kato's Euler system). One finite p-part suffices for Theorem 1.1.
3. K totally real and E/K modular of analytic rank ≤ 1, under the parity hypotheses of Zhang (Heegner points on Shimura curves): Ш(E/K) finite. Modularity holds for all E over real quadratic fields (Freitas–Le Hung–Siksek) and totally real cubic fields (Derickx–Najman–Siksek).

None of these inputs is among the confirmed statements of Alpöge et al.; the confirmed statements contain nothing about Ш, Selmer groups beyond class-group bounds, or L-functions of elliptic curves (see the companion package on class-group torsion and ranks).

## 6. Atlas rows

- New row "genus-one hub g_K": decidable on every curve outside B_K (exact failure set); undecidability ⇒ B_L infinite modulo isogeny for every L ⊇ K; no hardness proof without infinite Ш at every prime.
- V13: d(K) = 1 ⇒ for every L ⊇ K and every p, infinitely many isogeny classes over L with infinite Ш[p^∞].

## References

- J. W. S. Cassels (structure of Ш[p^∞], descent); E. Schaefer and M. Stoll (explicit descent).
- D. Masser and G. Wüstholz; É. Gaudron and G. Rémond (effective isogeny theorem).
- A. Wiles; R. Taylor and A. Wiles; C. Breuil, B. Conrad, F. Diamond and R. Taylor; B. Gross and D. Zagier; V. Kolyvagin; K. Kato; S.-W. Zhang; N. Freitas, B. Le Hung and S. Siksek; M. Derickx, F. Najman and S. Siksek (quoted in §5 only).
- L. Alpöge et al. (Dec 2026, confirmed), through [HUB]; M. Bhargava, A. Burungale, arXiv:2612.08971.
- Repository packages: TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField; GenusOneLayerTuringEquivalencesAndHypothesisLadder; TateShafarevichFinitenessIsSigmaTwo; TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField.
