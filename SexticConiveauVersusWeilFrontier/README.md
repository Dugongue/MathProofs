# SexticConiveauVersusWeilFrontier

**This package compares the hodge.computer even-sextic coniveau programme with the abelian, Weil and Kuga–Satake side of the Hodge conjecture. The main finding is that the general even sextic lies outside the abelian-type world entirely. On the even-sextic family the τ-invariant monodromy is Zariski dense in an orthogonal group of rank 1282, so the very general invariant Hodge structure is not of abelian type. Therefore no Weil-type abelian variety, Kuga–Satake construction, or result of Markman type can touch the frontier. Every proved family that uses abelian-type companions lies in a proper abelian-type locus. The polarized K3 family is the one corner where the Weil-frontier machinery (Kuga–Satake, Shimura density, a uniform-bound reduction) transfers.**

Status: informal, not independently audited. GHC for the general smooth even sextic remains open; this package does not claim it.

## Results

| # | Statement | Status |
|---|---|---|
| L1.1 | A node of an even sextic at a point of a fixed plane has a τ-anti-invariant vanishing cycle and acts trivially on $H=H^4(X)^\tau$ | PROVED |
| L1.2 | Free double nodes give an irreducible discriminant divisor; on $H$ the monodromy around it is the reflection in $e=\delta+\tau\delta$, with $e^2=4$ | PROVED |
| Thm 1 | The monodromy of $H_{\rm prim}$ (rank 1282, signature (866,416)) has Zariski closure the full orthogonal group | PROVED modulo standard inputs (Lefschetz theory on $\mathbb P^5/\tau$ with ℚ-coefficients, Deligne's reflection lemma) |
| Thm 2 | Very general $X$: $\mathrm{MT}^{\rm der}=SO(H_{\rm prim})$, $\operatorname{End}_{\rm HS}=\mathbb Q$, no Hodge classes in $H_{\rm prim}$, and $H_{\rm prim}$ is **not of abelian type** ($\mathfrak{so}$ has a (2,−2) part of dimension 21528) | PROVED given Thm 1 and André's normality theorem |
| Cor 3 | Abelian-type no-go: no nonzero morphism from any abelian-type Hodge structure (abelian varieties, Weil type, Kuga–Satake, curves, level-one/Fano threefolds) to $H_{\rm prim}$ at very general $X$ | PROVED |
| Prop 4 | A single support component $\tilde Z$ already surjects onto $H_{\rm prim}$: $h^{2,0}(\tilde Z)\ge208$, $h^{1,1}(\tilde Z)\ge866$, and $H^2(\tilde Z)$ is not of abelian type (sharpens hodge.computer's $\sum h^{2,0}\ge208$) | PROVED |
| Prop 5–6 | Split sextics $f(X)+g(Y)$ and polarized sextics $f(X+Y)+f(X-Y)$ have $H$ of abelian type (e.g. $V_f(-1)\subset U_f\otimes H^1(E)$) | PROVED (Prop 6 uses Kuga–Satake at the Hodge-theoretic level only) |
| Table §3 | Classification of every hodge.computer mechanism by abelian-type filter and symmetry filter; none reaches the very general point | PROVED where marked; quadratic-net row undecided |
| Thm 7 | Symmetry confinement: at very general $X$ every automorphism acts on $H_{\rm prim}$ by ±1 | PROVED |
| Prop 8 | The charge calculus collapses to τ-parity. There is no continuous charge, unlike the norm-one torus for Weil classes | PROVED |
| §5 | The obstructions in hodge.computer §4.6 are typed against our barrier inventory (charge / host / dimension). New: the abelian-type no-go, and the absence of any Hecke transport escape | audit |
| Prop 9 | Curves on $X$: $\chi(N_{C/X})=1-g$, so 2-dimensional curve families in a fixed $X$ are super-abundant | PROVED |
| Thm 10(a)(b) | The polarized family is fully supported whenever $S_f$ has algebraic Kuga–Satake, in particular for $\rho(S_f)\ge19$ (beyond the order-three family) | PROVED modulo cited Kuga–Satake algebraicity (Morrison, Bolognesi–Laterveer) |
| Thm 10(c) | GHC on the whole polarized family ⟺ a uniform certificate-degree bound on the dense locus $\rho\ge19$ | REDUCED |
| Prop 11 | $\mathrm{CH}_0(X/\tau)$ supported on a divisor ⟹ $H$ has geometric coniveau 1 (Bloch–Srinivas) | PROVED (elementary direction) |
| §6.3 | H10(ℂ(t))/Picard crossover beyond the polarized family; $K_0(\mathrm{Var})$ route | KILLED |
| Non-density of Mumford–Tate special points for the sextic variation | | CONJECTURAL |

## Ranked surviving routes

1. A dominating, super-abundant curve or surface family of non-abelian type (the hodge.computer §4.4 corollary, with the constraints of Prop 4 and Prop 9).
2. Excess-dimensional Hodge loci of surfaces in $X$ that are not complete intersections.
3. Generalized Bloch for $X/\tau$ (equivalent in strength).
4. A uniform witness bound on a new Zariski-dense supported set (no Hecke density is available).
5. Completing the polarized family through Kuga–Satake/Weil (tractable, but does not reach the frontier).

Killed for the general case: every abelian-type host, every method needing an extra symmetry, degeneration from the proved families, and the Picard/H10/$K_0$ crossovers.

## Credits

- **hodge.computer** (sextics project): the problem set-up, every proved family, the generic support criterion and sector alternative (§4.4), the §4.6 obstructions, the split theorem and the Kuga–Satake exterior-power criterion (Ch. 3A). Everything attributed to "hodge.computer" above is theirs.
- **R. Diamond** (arXiv 2603.29157): the certificate reformulation.
- **C. Voisin**: Hodge coniveau of $H$; the GHC/Bloch philosophy; the conjecture on K3 surfaces.
- **E. Markman** (arXiv 2509.23403, 2502.03415).
- **M. Bolognesi and R. Laterveer** (arXiv 2310.11981).
- **D. Morrison**: Shioda–Inose structures.
- **S. Floccari**, **B. van Geemen**: Kuga–Satake.
- **P. Deligne**: Weil I/II, Hodge II.
- **Y. André**: normality of monodromy.
- **S. Bloch and V. Srinivas**.
- **E. Cattani, P. Deligne and A. Kaplan**.
- **G. Baldi, B. Klingler and E. Ullmo**.
- **F. Charles**: computability of Picard numbers.

Ours: Theorems 1, 2, 7, 10(c), Corollary 3, Propositions 4–6, 8, 9, 11, the classification tables and the ranked routes. Companion packages cited: HodgeNoGoBarrierCalculus, HodgeSandwichAndUniformWitnessReductions, WeilFrontierObstacleErasure, HilbertTenthForCurvesOverCtAndPicardNumbers.

## Open questions

1. Is $H$ of abelian type on the 127-dimensional quadratic-net family? If not, the quadratic-net mechanism is the first non-abelian-type support theorem in the programme.
2. Is there a super-abundant 2-dimensional curve family on the general even sextic, with $\tau$-odd normal pairing, whose parameter surface has $p_g\ge208$?
3. Are the Mumford–Tate special points of the invariant variation Zariski dense? Non-Hermitian type suggests not (Baldi–Klingler–Ullmo-type atypicality).
4. Is the Kuga–Satake correspondence algebraic for $S_f$ with $\rho=17,18$ and a Shioda–Inose structure? Does Markman's discriminant-1 Weil fourfold theorem give it at $\rho=16$?
5. Check the citations behind Theorem 10(b) against the sources.
