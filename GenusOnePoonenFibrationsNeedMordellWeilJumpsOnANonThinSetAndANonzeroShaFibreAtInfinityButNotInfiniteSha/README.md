# Genus-one Poonen fibrations need Mordell–Weil jumps on a non-thin set and a nonzero Ш fibre at infinity, but not infinite Ш

**Status: written proof, not independently audited.** Unconditional. Proposition 4.1 is a reduction conditional on the existence of a fibration. It is not a claim that such a fibration exists.

## Summary

Over every number field K, K-points on nice varieties are many-one Σ⁰₁-complete in every dimension ≥ n_K + 2. The construction uses Poonen's method with Châtelet-surface fibres. Reaching n_K + 1 needs a Poonen fibration μ: W → ℙ^1 with one-dimensional fibres such that:
- (P1) every fibre over the affine values of the pencil has a K-point;
- (P2) the fibre at infinity has none.

Genus zero is impossible (GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField), so only genus one is left. This package determines exactly what a genus-one fibre must do.

**Theorem 1 (any fibre type).** (P1) forces W_∞ to be everywhere locally soluble. The proof is compactness: μ(W(K_v)) is closed and the pencil values accumulate at ∞ at every place. With (P2), W_∞ is a counterexample to the Hasse principle. For a smooth genus-one W_∞, that means a nonzero element of Ш(Jac W_∞). Such elements can be constructed unconditionally over every number field (Colliot-Thélène–Poonen families, and Clark).

**Theorem 2 (no algebraic witness, any fibre type).** A rational multisection of degree e of the pulled-back fibration over the pencil base gives W_∞ a K-rational 0-cycle of degree e. The proof specialises at the generic point of the hyperplane at infinity and then at a K-point of it. A rational section (e = 1) gives a K-point of W_∞. So under (P2):
- the generic fibre has no point over K(ℙ^n);
- every multisection has degree divisible by ind W_∞.

**Theorem 3 (genus one: Mordell–Weil must jump).** Let J be the Jacobian fibration and n_0 ≥ 2 the period of the generic torsor. Then (P1) and (P2) force, at every K-point t of a non-thin subset of the pencil base, the specialisation map J(K(B))/n_0 → J_t(K)/n_0 to be not surjective. Away from a further thin set this means one of:
- the rank of J_t(K) exceeds the generic rank;
- the specialised group has index divisible by a prime dividing n_0.

The proof works with the Kummer lift of the generic class. Its finitely many translates by J(K(B))/n_0 are all nonzero, and each vanishes only on a thin set by a finite-étale-torsor argument. Torsion jumps are confined to a thin set by Merel's bound (statement 32 of the confirmed list).

**Corollaries.**
- Generic rank 0 ⇒ rank J_t(K) ≥ 1 on a non-thin set.
- Fibrations whose Jacobian is a constant curve E_0 never work.
- Conditional reduction: a computable genus-one fibration with (G1) smooth fibres over 𝔸^1(K), (G2) points on all fibres over 𝔸^1(K) and (G3) no point at infinity would give many-one Σ⁰₁-completeness of K-points on nice (n_K + 1)-folds.

**Correction.** An earlier barrier said that genus-one routes to dimension n_K + 1 "must construct infinite Ш". That barrier applies to undecidability of the genus-one point problem itself, not to this route. The Poonen route is a many-one reduction from H10(K) through one fixed fibration. It needs:
- one constructible Ш element, at infinity;
- Mordell–Weil jumps on a non-thin set, which is a rank statement.

It does not need infinite Ш.

## What changed versus earlier packages

- **GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField**: Theorem 1 gives a two-line proof of the smooth-conic case. Theorems 2–3 cover genus one, which that package left open (its Remark 4.2).
- **SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount**, open question 1 (dimension n_K + 1): it said genus-one fibres "would need control of Ш". This package shows that the needed control is of Mordell–Weil ranks on a non-thin set, plus one constructible Ш element.
- **TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime** and its report: the "infinite Ш" barrier is restricted to its correct scope (hardness of GO(K), BLIN_3, curves, general-type surfaces). It does not cover the dimension n_K + 1 row.
- Atlas row "dimension n_K + 1": OPEN. The exact requirement is now (G1)–(G3), equivalently Theorem 3's non-thin Mordell–Weil jump for a non-constant genus-one fibration with a Hasse-principle-violating fibre at infinity.

## Open questions

1. Is there a non-isotrivial genus-one fibration over ℙ^1_K whose Mordell–Weil group provably jumps, modulo n_0, at every point of a non-thin set? Lower bounds obtained from sections over covers hold only on thin sets, so they do not suffice. Root-number variation predicts non-thin jumps under the parity conjecture.
2. Can (G2) be weakened to points over the norm-value set only, while one exploits that this set is a group-theoretic image (norms from L), for example through torsors whose class is a cup product with s?
3. Does any of the 41 confirmed statements give a lower bound for ranks in a family? None found. They bound torsion, heights and Selmer sizes from above.

## Credits

Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (arXiv 2611.16130, 2612.08971). B. Poonen (the fibration method for rational points on smooth projective varieties). J.-P. Serre (thin sets). S. Lang and A. Néron. L. Merel. J.-L. Colliot-Thélène and B. Poonen. P. L. Clark. J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer.

Files: [Proof.md](Proof.md).
