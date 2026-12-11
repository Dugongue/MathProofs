# Realization rank is not functorial

**Status: informal, not independently audited.**

The ghost hierarchy has two ranks. The obstruction rank ρ (least level at which ghosts disappear) moves along ghost morphisms: a morphism $I\to I'$ with level shift h gives $\rho(I)\le h(\rho(I'))$. The realization rank r (least level at which every ghost, restricted to the base observables $A_0$, lies in the closed convex hull of true witnesses) was presented as the new half of the theory. This package asks whether r has the same reduction calculus. **It does not.** Realization rank moves along *retractions*, pairs of morphisms that compose to the identity on base observables. Along a single morphism it can jump in either direction, even with shift $h=\mathrm{id}$, by a factor that grows linearly in the size of the instance.

## Theorems

**Theorem C (transport along retractions).** Let $f: I\to I'$ and $g: I'\to I$ be ghost morphisms with transfers φ, ψ and shifts $h_f$, $h_g$. Assume $\varphi(A'_0)\subseteq A_0$, and that for every $a'\in A'_0$ the difference $\psi(\varphi(a'))-a'$ lies in $K'_\gamma\cap(-K'_\gamma)$ (the composite is provably the identity on base observables at level γ). Then
$$r(I')\le\max\big(h_g(r(I)),\gamma\big).$$
More generally (Theorem C0), $r(I')\le\alpha$ whenever every level-α ghost of $I'$ agrees on $A'_0$ with the pushforward of some ghost of $I$ of level at least $r(I)$.

**Theorem C′ (non-functoriality).** Let $Q_n=\{0,1\}^n\subseteq\mathbb R^n$ and $S_n=\{0,1,\dots,n\}\subseteq\mathbb R$, both in the polynomial realization frame 𝔙 (base: affine functions; level k: polynomials of degree ≤ 2k, cone = sums of squares of degree ≤ k plus polynomials of degree ≤ 2k vanishing on the set), and also in the theta frame 𝔗 (the same with the full vanishing ideal). The map $x\mapsto x_1+\dots+x_n$ is a ghost morphism $Q_n\to S_n$ with shift $h=\mathrm{id}$ and maps base observables to base observables. Yet
$$r(Q_n)=1,\qquad r(S_n)=\lfloor n/2\rfloor+1$$
in both frames. The section $i\mapsto(1^i0^{n-i})$ is a ghost morphism $S_n\to Q_n$ with shift $h(k)=kn$, which together with $f$ forms a retraction; Theorem C then gives $r(S_n)\le n$, correct up to a factor 2.

**Key lemma (positive interpolant).** For odd $N$, the polynomial $L_N(t)=\big(1+\prod_{i=1}^N(t-i)/N!\big)/t$ of degree $N-1$ interpolates $1/i$ at $i=1,\dots,N$, is strictly positive on all of ℝ, and is therefore a sum of two squares of polynomials of degree $(N-1)/2$.

## Results

| # | Statement | Status |
|---|---|---|
| C0 | Realization upper bound transfers from $I$ to $I'$ when ghosts of $I'$ lift on base observables | proved |
| C | Retraction transport $r(I')\le\max(h_g(r(I)),\gamma)$; corollary: r is invariant, up to the shifts, under ghost isomorphisms | proved |
| C1 | Realization *lower* bounds move forward only through ghosts whose image leaves the witness hull | proved (immediate) |
| C′ | $r(Q_n)=1$, $r(S_n)=\lfloor n/2\rfloor+1$, with a shift-id morphism $Q_n\to S_n$; both frames | proved |
| L | Positivity of the interpolant $L_N$ of $1/t$ on $\{1,\dots,N\}$, N odd | proved |
| C2 | One-way morphisms carry no information about r in either direction: the ratio $r(\text{target})/r(\text{source})$ is unbounded along shift-id morphisms, and $r(\text{source})/r(\text{target})$ along morphisms of linear shift | proved |

## Relation to the ghost hierarchy

* **Refutes a design expectation.** The draft (§6) says the realization rank "puts Hodge, BSD, regularity and Connes-type questions on the same scale as integrality gaps", and the scale's usefulness rests on a reduction calculus (T5). Obstruction rank has one; realization rank has a calculus only for retractions. A reformulation of an existence problem (a ghost morphism into a better frame) therefore says nothing about realization unless it comes with a way back.
* **Repairs.** The correct transport statement for r is Theorem C. Any claimed realization result obtained "by reduction" must exhibit both maps and the provable identity on base observables.
* **Reduces to known theory, consistently with RealizationRankIsObstructionRankOfCuts.** That package shows $r(I)=\sup$ over cuts of ρ of the cut instance. A morphism $I\to I'$ pulls cuts of $I'$ back to cuts of $I$ but not conversely, which is the abstract reason for C′.
* **Refines RealizationRankOfPolynomialFrames.** That package proves $r\le$ (maximal number of values of a facet functional) − 1 for finite sets in frame 𝔙, i.e. $r(S_n)\le n$. The exact value is $\lfloor n/2\rfloor+1$, so the bound is off by a factor 2 on this family. In frame 𝔗, r is the theta rank of Gouveia–Parrilo–Thomas. The value for $\{0,\dots,n\}$ may be known in the theta-body literature; we did not find it stated.

## Prior art

* J. Gouveia, P. Parrilo, R. Thomas, *Theta bodies for polynomial ideals* (arXiv 0809.3480): theta bodies, theta rank; 2-level polytopes have theta rank 1 (here: $r(Q_n)=1$).
* Classical: a non-negative univariate polynomial is a sum of two squares; Lagrange interpolation; the closedness of images of the PSD cone.
* Companion packages: GhostFramesFoundations (definitions, weak-* closed hull), RealizationRankIsObstructionRankOfCuts, RealizationRankOfPolynomialFrames, GhostTransportEqualsProvableSoundness (Theorem A).

## Open questions

1. Is there a weaker notion than retraction (for example a morphism that is surjective on ghosts up to a bounded shift) that is natural in some field and transports r? In the moment-problem setting this is the question of when Lasserre exactness passes to images of polynomial maps.
2. For which families do retractions with bounded shift exist between a hard existence problem and a frame with known finite r? This is the only route the calculus offers to a realization theorem.

## Credits

Definitions from the ghost hierarchy draft and GhostFramesFoundations. The frame 𝔙 and the upper bound $r\le n$ for $S_n$ are from RealizationRankOfPolynomialFrames. Theorems C0, C, C1, C′, C2 and Lemma L are proved here.
