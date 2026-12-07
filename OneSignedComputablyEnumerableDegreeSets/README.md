# OneSignedComputablyEnumerableDegreeSets

**Status: informal written proofs, checked by hand once, not independently audited.** The main theorem depends on the symmetric theorem of the folder SymmetricComputablyEnumerableDegreeSets, which carries the same status, and on a gluing lemma that we read only as it is stated in a survey. Mixed-sign asymmetric sets remain open.

## Results

| | Statement | Status |
|---|---|---|
| Intersection principle | D(#M_i, #N_i) = ∩ D(M_i,N_i) when π_{n−1}(N_i) = 0, the cross degree sets vanish, and all common degrees are realised by π_1-surjective maps. Infinite intersections are allowed. | Proved (informal), given the quoted gluing lemma |
| π_1-surjectivity | In the symmetric construction every nonzero degree comes from a π_1-surjective map. | Proved (informal) |
| **One-signed theorem** | **Every computably enumerable A ⊆ Z_{≥0} with 0 ∈ A (likewise A ⊆ Z_{≤0}) is a mapping degree set D(M,N) of closed oriented connected 8-manifolds.** Explicitly D(M_1 # (#_s CP⁴), N_1 # CP⁴) = {0} ∪ T. | Proved (informal), given the symmetric theorem |
| Geometric progressions | R·F is realisable for R one-signed c.e. and F finite ∋ 0. Hence every geometric progression of integers together with 0 is a mapping degree set (dimension 11; dimension 8 for positive ratio). | Proved (informal), given a quoted product theorem |
| Reduction | Every c.e. A ∋ 0 equals H(A_+) ∩ −H(A_−), with H(T) = {0} ∪ T ∪ Z_{<0}. Realising the sets H(T) (with side conditions) would settle the full conjecture. H({1}) = Z_{≤1} is a case already listed as open in the literature. | Reduction proved; H(T) open |
| No-go remarks | Parity, shear and one-direction-pin obstructions to making the trilinear construction chiral directly. | Proved (informal) for the stated designs |

With the Löh–Uschold theorem: **a set containing 0 that is symmetric, or lies in Z_{≥0}, or lies in Z_{≤0}, is a mapping degree set if and only if it is computably enumerable.**

## Method

The symmetric theorem realises {0} ∪ T ∪ (−T) with aspherical 8-manifolds. Sign symmetry there is forced: the target has a self-map of degree −1. Instead of removing that symmetry, we intersect. A connected sum of targets intersects degree sets (Costoya–Muñoz–Viruel). Their handle construction needs the intersection to be finite. For infinite sets we replace it by the π_1-surjective gluing lemma, and we check that every degree of the symmetric construction comes from a π_1-surjective bundle map: the frame block of the construction makes the three cohomology classes unimodular. The second summand is the pair (#_s CP⁴, CP⁴), whose degree set is Z_{≥0} by Hilbert–Waring. It is simply connected, so it cannot interact with the aspherical summand: maps go neither way with nonzero degree. The intersection is {0} ∪ T.

## What it rests on

* The folder SymmetricComputablyEnumerableDegreeSets (Cor H), and through it UnconditionalAndChiralDegreeSets (Theorem A\*), Sullivan's realisation theorem with torsion-free H_1 (cited from memory), Belolipetsky–Lubotzky, Mostow rigidity, Gromov's inequality, Davis–Putnam–Robinson–Matiyasevich.
* Costoya–Muñoz–Viruel, arXiv 2301.13719, Lemmas 3.1 and 3.2 (read).
* The gluing lemma of Rong–Wang (1992) and Sun–Wang–Wu–Zheng (2012), as stated in Neofytidis, arXiv 2607.26926, Lemma 3.11. The originals were not read.
* Hilbert–Waring for fourth powers.
* For geometric progressions only: Costoya–Muñoz–Valverde-Morales–Viruel, arXiv 2607.27993, Theorem 5.2 (read).

## Relation to the literature

We read arXiv 2301.13719, 2303.11922 (pages 1–4), 2505.16285 (only as summarised in the survey), 2607.26926 and 2607.27993 (introduction and §5). In the parts we read, every infinite realisable set is either a value set of a form or contains an infinite arithmetic progression. None of them realises infinite c.e. sets such as {0} ∪ {primes} or infinite geometric progressions, and none states an intersection principle for infinite sets. Our intersection principle is a direct adaptation of Costoya–Muñoz–Viruel, Proposition 3.7. We do not claim novelty beyond the comparison with these papers.

## Credits

The intersection idea, the connected-sum lemmas and the product theorem are due to Costoya, Muñoz, Valverde-Morales and Viruel. The gluing lemma is due to Rong–Wang and Sun–Wang–Wu–Zheng. The realisation problem and the geometric-progression question are due to Neofytidis–Wang–Wang. The computability bound is due to Löh–Uschold.

## Open questions

1. Mixed-sign asymmetric computably enumerable sets, for example {0, −1} ∪ {primes}. Equivalently (modulo the side conditions of the intersection principle), the half-cofinite sets {0} ∪ T ∪ Z_{<0}. The simplest of these, Z_{≤1}, is already open in the literature.
2. A union lemma for mapping degree sets.
3. Lower dimension: the one-signed theorem and the symmetric theorem are in dimension 8. Dimensions 1 and 2 only give symmetric sets.
4. Reading the original gluing lemma, to remove the dependence on the survey's statement.

Files: `Proof.md` (full arguments, status labels, weakest steps).
