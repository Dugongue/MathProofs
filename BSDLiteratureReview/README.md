# BSD over the rationals and the Manin/Lens project

Literature audit dated 5 December 2026. It covers the rank conjecture and the parts of the leading-term conjecture that could interact with the project. The companion notes give source-by-source arithmetic, analytic and geometric details. A theorem in an announced preprint is identified as such. A database label, an archive statement, and an independently checked proof carry different evidence.

- [Arithmetic and the leading formula](Arithmetic.md)
- [Complex zeros, central derivatives and nonvanishing](Complex.md)
- [Modular geometry, cycles and other settings](Geometry.md)
- [Families, density and the 2026 announcements](Families.md)
- [Crosswalk to the current work](Crosswalk.md)

## What the conjecture says

For an elliptic curve $E/\mathbb Q$, write $r=\operatorname{rank}E(\mathbb Q)$ and $m=\operatorname{ord}_{s=1}L(E,s)$. The rank clause is $m=r$. Multiplying by the usual archimedean and conductor factor does not alter $m$. The full statement includes finiteness of $\Sha(E/\mathbb Q)$ and, with the real Néron period taken over all real components, the identity
$$
\lim_{s\to1}\frac{L(E,s)}{(s-1)^r}
=\frac{\Omega_E\,\operatorname{Reg}(E)\,|\Sha(E/\mathbb Q)|\prod_v c_v}{|E(\mathbb Q)_{\rm tors}|^2},
$$
where the product is over finite places, and the left side uses the uncompleted $L$-function. The regulator is the determinant of the canonical-height pairing on a lattice basis modulo torsion, with empty determinant one. For each prime $p$, the $\mathbb Z_p$-corank of the $p^\infty$-Selmer group is $r+\operatorname{corank}\Sha(E/\mathbb Q)[p^\infty]$. A theorem about its parity or a single prime part of the formula has the stated scope. [Clay's problem page and Wiles's official description](https://www.claymath.org/millennium/birch-and-swinnerton-dyer-conjecture/) · [Kezuka and Zagier](https://people.mpim-bonn.mpg.de/zagier/files/preprints/BSD_Dichotomy.pdf)

## Status at a glance

| Input | Established output or status | Applies to the current work |
|---|---|---|
| Analytic rank 0 or 1 | Modularity, Gross–Zagier and Kolyvagin give rank equality and finite $\Sha$. The leading formula has its own results and hypotheses. | Gives exact lower-order vanishing by contraposition from independent points. |
| Ordinary cyclotomic divisibility and Selmer control at a suitable prime | The algebraic rank bounds the order of the **$p$-adic** series from below. Exact leading-unit tests can give much more in a tower. | Applies directly to the completed tower certificates. The higher complex order is still unknown. |
| Analytic sign or $p^\infty$-Selmer parity | The root number controls analytic parity, and over $\mathbb Q$ the corresponding $p^\infty$-Selmer parity is known. | The sign alone does not give Mordell–Weil parity if the divisible part of $\Sha$ is unknown. |
| Arbitrary curves over $\mathbb Q$ with large rank | Exact higher complex derivative vanishing and the reverse, nonvanishing at the algebraic rank, remain open in general. | This is precisely the primitive endpoint-to-Mellin problem. |
| Quadratic-twist statistics | Smith's distribution is a Selmer-corank theorem. Recent preprints announce the corresponding analytic and full-formula density conclusions with additional proof inputs. | Family density does not give a pointwise assertion for a prescribed curve. |
| Function-field methods and arithmetic surfaces | A single geometric Frobenius or higher shtuka intersection identities supply comparisons in their own setting. Arithmetic-surface formulations over $\mathbb Z$ recast the BSD comparison. | The stable-map division torsor and its Dedekind zeta poles are a different object from the elliptic weight-one $L$-function. |

For the unconditional higher-rank arguments used in the project, two independent rational points force $m\ge2$. The negative sign then forces $m\ge3$. A certified nonzero derivative of order 2 or 3 with the corresponding sign closes the **rank clause** once an independent algebraic rank upper bound matches it. With four rational points and positive sign the same argument gives only $m\ge2$. This explains why rigorous computations in ranks two and three coexist with the open rank-four second-derivative problem. [Gross–Zagier](https://doi.org/10.1007/BF01388809) · [Kolyvagin](https://www.mathnet.ru/eng/im1191) · [Kezuka–Zagier, §4](https://people.mpim-bonn.mpg.de/zagier/files/preprints/BSD_Dichotomy.pdf#page=10)

## What survives the comparison

The strongest proven arithmetic-to-complex connection in the project is the relative modular period theorem. It places the entire Mordell–Weil space on the same modular differential as the complex Mellin integral, by allowing rational divisor boundaries. The strongest exact formulation of the unproved step uses a degree-$r$ Mellin moment across modular degeneracy maps. That moment is a polynomial in the dilation index. Boundedness and a nonzero value would imply rank equality. Heights of the normalized endpoint classes are invariant under these same maps, but the known Hecke height pairing is their matrix times the unknown moment. A new comparison must use the distinguished primitive differential and preserve enough arithmetic information to yield both the bound and the surviving term. Ordinary partial results, large-rank examples and density results do not supply it. See [the project crosswalk](Crosswalk.md).

This is a curated audit of the main proof lines and the direct literature overlaps. It is neither an enumeration of every BSD publication nor a referee report for the long 2026 announcements. No new numerical experiments or Lean builds were run.

## Reading order

For the original conjectural Euler-product observation start with [Birch and Swinnerton-Dyer, *Notes on elliptic curves II*](https://doi.org/10.1515/crll.1965.218.79). For the modern statement and definitions use [Wiles's official problem description](https://www.claymath.org/millennium/birch-and-swinnerton-dyer-conjecture/) and the first two sections of [Kezuka–Zagier](https://people.mpim-bonn.mpg.de/zagier/files/preprints/BSD_Dichotomy.pdf). For a survey of established and recently announced low-rank results see [Skinner's IAS colloquium, April 2026](https://www.ias.edu/video/birch-and-swinnerton-dyer-conjecture-introduction-and-review), the [September 2026 Clay workshop](https://www.claymath.org/events/the-birch-and-swinnerton-dyer-conjecture-and-related-problems-recent-results/) and the October/December sources in the arithmetic and families notes. For the two closest connections to our work go directly to [Sheth on partial Euler products](https://arxiv.org/html/2312.05236v4) and [Huber–Wüstholz on periods](https://arxiv.org/abs/1805.10104), then use the crosswalk to see which hypotheses the local constructions actually supply.

Two late-2026 results deserve especially careful labels. Wan–Xiang–Xu announce the **full leading formula at analytic rank one for CM curves over $\mathbb Q$**. Calonge Fabregat obtains rank-two CM identities involving the cyclotomic quotient, a Katz measure and derived global classes under stated hypotheses. Equality with the normalized **complex** second derivative is explicitly conjectural. The second paper is directly on point for the Manin/Lens height comparison: a global arithmetic class and a controlled $p$-adic coefficient are already identified, while the corresponding complex identification is precisely the additional statement one would need. [Wan–Xiang–Xu](https://arxiv.org/abs/2611.29641) · [Calonge Fabregat, §1.2](https://arxiv.org/html/2611.09192v1)
