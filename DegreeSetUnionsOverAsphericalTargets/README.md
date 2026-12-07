# DegreeSetUnionsOverAsphericalTargets

**Status: written proof, not independently audited.** Informal proofs, checked by hand once. The set Z_{≤1} remains open.

D(M,N) is the set of degrees of maps M → N between closed oriented connected manifolds of equal dimension.

## Results

| Result | Statement | Status |
|---|---|---|
| **Theorem U (union lemma)** | For n ≥ 4 and closed oriented n-manifolds M_1, M_2 there is one closed oriented n-manifold M (surgery on M_1 # M_2 turning the free product of fundamental groups into the direct product) with D(M,N) = D(M_1,N) ∪ D(M_2,N) for **every** closed aspherical n-manifold N whose fundamental group is not virtually abelian. | Proved (informal) |
| Corollary 3 | Over such a target, degree sets are closed under finite unions, finite sums and negation. | Proved (informal); sums are due to Costoya–Muñoz–Viruel |
| **Theorem 4** | Let X be the 5-dimensional torus mapping torus of Costoya–Muñoz–Valverde-Morales–Viruel (monodromy with characteristic polynomial x⁴ − x + 1) and Nm = D(X,X). Then **Z_{≤0} ∪ Nm** and **Z_{≥0} ∪ (−Nm)** are mapping degree sets. | Proved (informal), using the cited computation of D(X,X) |
| Lemma 7 | Nm ⊆ Z_{≥0} contains 1 and every fourth power, but no n with v_p(n) = 1 for a prime p modulo which x⁴ − x + 1 has no root (p = 2 is one). | Proved (informal) |
| Proposition 5 | The set H = Z_{≤0} ∪ Nm is half-cofinite with infinite, co-infinite positive part. It satisfies H ∪ (−H) = Z and H ≠ Z. It is not symmetric or one-signed, and not of the form R·F. It cannot be reached by intersecting with symmetric sets. It lies outside the sum/product closure of additive submonoids and finite sets (its positive part contains no infinite progression). | Proved (informal); uses Frobenius/Chebotarev density |
| Proposition 6 | If D(M,N) = Z_{≤1} then D(N,N) = {0,1}. Over an aspherical, non-flat target of dimension ≥ 4, Z_{≤1} is realisable iff the target is inflexible and chiral and finitely many sources with degrees ≤ 1 cover the negative integers. | Proved (reduction) |
| Z_{≤1} | | Open |

## Idea

Into an aspherical target N, a map is a homomorphism of fundamental groups and its degree is the pairing of the target's fundamental class with the image of the source's class. The connected sum M_1 # M_2 has fundamental group G_1 ∗ G_2, which gives independent homomorphisms and the **sum** of the degree sets. Surgery on the circles [a_i, b_j] turns this into G_1 × G_2 with the same homology class. Now the two homomorphisms must have **commuting** images. If one of them has nonzero degree, its image has finite index. The other image then lies in the centraliser of a finite-index subgroup, which has infinite index unless π₁N is virtually abelian, so it contributes degree 0. The result is the **union** of the degree sets.

Applied to the target X of arXiv 2607.27993, whose own self-degrees Nm are nonnegative and whose sources realise Z_{≥0}, this gives Z_{≤0} ∪ Nm. A finite-module argument (Cayley–Hamilton modulo p) shows that Nm misses every integer exactly divisible by a "no-root" prime. This makes the set provably different from all previously realised families.

## What it rests on

* Standard surgery and bordism (n ≥ 4); classifying spaces.
* C. Costoya, V. Muñoz, B. Valverde-Morales, A. Viruel, *Realizing additive monoids as mapping degree sets*, arXiv 2607.27993: Proposition 3.1 (description of D(X,X), nonnegativity, fourth powers) and Theorem 3.4 (D(X^{#s},X) = Z_{≥0}).
* C. Costoya, V. Muñoz, A. Viruel, arXiv 2301.13719, Lemma 3.1 (sums), for Corollary 3 only.
* Jordan's lemma, the Frobenius/Chebotarev density theorem and Dedekind's factorisation theorem, for Proposition 5 only.

## Relation to the literature

We checked arXiv 2109.13790 (Neofytidis–Wang–Wang), 2301.13719, 2607.26926 (Neofytidis, survey) and 2607.27993, and ran a web search (2026-12-07). We found no union lemma and no realised half-cofinite set {0} ∪ T ∪ Z_{<0} with T infinite and co-infinite. 2607.27993 lists progressions through 0 with finitely many positive terms, such as Z_{≤1}, as open; this remains so.

## Open questions

1. Z_{≤1}. By Proposition 6 it needs an inflexible chiral target. If the target is aspherical and non-flat, we also need finitely many sources whose degrees cover Z_{<0} without producing degrees ≥ 2. Candidates for the target are nilmanifolds with unipotent automorphism group (Dyer) and circle bundles over rigid bases. We know no suitable source.
2. A union lemma for non-aspherical targets, or for flat targets.
3. Half-cofinite sets H(T) for general computably enumerable T.

## Credits

The realisation problem is due to Neofytidis–Wang–Wang. The connected-sum lemma and the realisation of finite sets are due to Costoya–Muñoz–Viruel. The target X and the realisation of Z_{≥0} are due to Costoya–Muñoz–Valverde-Morales–Viruel, who adapted a construction of Müllner. Dyer constructed the nilpotent Lie algebra with unipotent automorphism group.

Files: [Proof.md](Proof.md).
