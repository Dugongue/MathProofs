# Breakthrough Campaign — Route Selection (B-series)

Status: PLAN. Everything below is a research programme, not a claimed result.

## Why this route

Over 69 reports, nearly every direct construction on the **generic** 9D non-split Weil sixfold family was closed off. The one structural opening that keeps coming back is on the **4D $\mathbb{B}^2\times\mathbb{B}^2$ subfamily** ($\mathrm{MT}^{\mathrm{der}}=\mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1)$, $E=F\cdot K$, e.g. $E=\mathbb{Q}(\zeta_{12})$):

- $V_+ = V_{1,+}\oplus V_{2,+}$ (dimensions $3+3$, signatures $(2,1)$ and $(1,2)$).
- $\Lambda^3V_{1,+}$ and $\Lambda^3V_{2,+}$ are **constant Hodge-level-1** pieces of $H^3(A_6)$ (types $(2,1)$ / $(1,2)$), so they look like $H^1$ of a fixed CM elliptic curve, Tate-twisted (r20_a2).
- $\Lambda^3V_{1,+}\wedge\Lambda^3V_{2,+}=\Lambda^6V_+\subset W_K(A_6)$.

So **the Weil class is a cup product of two constant level-1 classes.** If each level-1 piece has coniveau 1 (GHC), i.e. comes from a correspondence $\Gamma_i\in\mathrm{CH}^2(E_{K'}\times A_6)$, then $W_K$ is algebraic on the whole 4D family. That is the same mechanism behind Schoen's / van Geemen's results for $\mathrm{SU}(2,1)$ threefolds. The discriminant can be non-split (r13_a1, r14_a1). The family is dominated by explicit $G_{10}/G_6$ reflection covers (r14_a1).

## Four parallel slots (B1–B4)

| Slot | Line of attack | Ganz/Manin input |
|---|---|---|
| B1 | **Schoen-type construction**: generalize $W=C^3/H$ (Picard curves → $\mathrm{SU}(2,1)$ threefolds) to $\mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1)$ using the $G_{10}/G_6$ and $\mu_{12}$ covers; build $\Gamma_i$ or find the precise obstruction | Manin bilinear: $W_K$ as image of a bilinear (cup) map; first-relation degree |
| B2 | **Specialize and deform**: find special loci (CM points, Shimura curves, product loci) in the 4D/3D families where $W_K$ is *known* algebraic, then deform via Buchweitz–Flenner semiregularity / Markman-type sheaves using the larger $\mathrm{Hdg}^1,\mathrm{Hdg}^2$ of the subfamily | Ganz realization (Fano-scheme / universal realization) as a source of special cycles |
| B3 | **Arithmetic/effective route**: inert-prime algebraicity mod $p$ (r23_a4) + Bloch–Esnault–Kerz $p$-adic deformation + Manin/Ganz witness-bound architecture on the explicit $\mathbb{Q}$-models (r22, r23, r14) | Post–Hodge $\Pi^0_2$ dichotomy, effective single-prime lifting, Σ⁰₁ witness search |
| B4 | **Adversarial audit** of every load-bearing claim (r20 Double Rescue, r14 dominance and discriminant, r22/r23 MTC certificates, Round-1 discriminant compensation), checked against the literature | — |

The win condition is either an algebraic Weil class on a non-split family (a breakthrough), or a sharp, *verified* obstruction that says exactly why this route fails.
