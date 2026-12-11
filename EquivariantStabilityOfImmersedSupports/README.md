# Equivariant stability of immersed supports on even sextic fourfolds

**Status: informal, written proof, not independently audited. The generalized Hodge conjecture for even sextic fourfolds remains open; this package reduces it to an existence statement at one point.**

Setting: the problem of the hodge.computer `sextics` project. $X\subset\mathbb P^5$ is a smooth sextic fourfold invariant under $\tau:(X,Y)\mapsto(X,-Y)$, and $H=H^4(X,\mathbb Q)^\tau$ has Hodge coniveau 1 (Voisin). The conjecture asks for a divisor supporting $H$.

A *support datum* is an unramified map $\varphi:\tilde E\to X$ from a smooth projective threefold; $N=\varphi_*H^2(\tilde E,\mathbb Q)$ is its Gysin image.

## Results

| # | Statement | Status |
|---|---|---|
| A | If $N\subset H^4(X_0,\mathbb Q)^\tau$, then $(\tilde E,\varphi)$ deforms over a neighbourhood of $X_0$ in the space of all even sextics, unobstructed to all orders, in a smooth family of relative dimension $h^{3,0}(\tilde E)$. Proof: $N_\varphi\cong K_{\tilde E}$, the obstruction is $\varphi^*(\xi\lrcorner\Omega)$, it pairs an anti-invariant class with an invariant one over every Artinian base, and the $T^1$-lifting theorem applies. | PROVED (modulo the cited standard theorems) |
| A′ | General form: Calabi–Yau $n$-fold with a finite group $G$ acting on $H^{n,0}$ by $\chi$; an immersed $(n-1)$-fold whose Gysin image has no $\chi^{-1}$-component deforms over all $G$-equivariant deformations. Recovers the classical K3 statement. | PROVED (same proof) |
| B | Converse: an immersed threefold deforms with the general even sextic **iff** $N\subset H^\tau$. It lifts to first order in all even directions iff the anti-invariant part of $N$ consists of Hodge classes. | PROVED |
| C | **One point suffices.** If one smooth even sextic carries an immersed smooth threefold with $N\subset H^\tau$ and $\dim N\ge2$, then $H$ is supported on a divisor for every smooth even sextic. | PROVED modulo big monodromy (sibling package) and the specialization theorem (hodge.computer) |
| C1 | Then necessarily $N=H$, $h^{2,0}(\tilde E)\ge208$, $h^{1,1}(\tilde E)\ge867$, $K_{\tilde E}=\varphi^*\mathcal O(d)(-\Delta)$. | PROVED |
| C2 | Dichotomy: an immersed threefold that deforms with the general even sextic has Gysin image $\mathbb Qh^2$ or all of $H$. | PROVED modulo big monodromy |
| C3 | Explains why supports on the proved families do not propagate: they are ramified (cones), or carry anti-invariant classes. | PROVED |

Result C upgrades the single-point reduction of the package GeneralEvenSexticSupportReductions from conditional (on a semiregularity principle for maps) to proved, with a weaker hypothesis: no semiregularity is needed. Bloch's semiregularity map is identically zero here ($H^2(\mathcal O_X)=0$), and the symmetry replaces it.

## Open

- Find one immersed threefold with $N\subset H^\tau$, $\dim N\ge2$ on any smooth even sextic. The condition is topological and checkable at a rational point.
- Extend Theorem A to ramified $\varphi$ (resolutions of arbitrary divisors). Without this, C is sufficient but not known to be necessary.

## Credits

The problem, the Hodge numbers, and the specialization theorem: the hodge.computer `sextics` project; B. Diamond (arXiv 2603.29157); C. Voisin. Tools: Deligne (degeneration over Artinian bases; reflection lemma), Ran, Kawamata, Fantechi–Manetti ($T^1$-lifting), Horikawa (deformations of maps), Bloch (semiregularity). The stability theorem, its converse and the one-point criterion are ours.
