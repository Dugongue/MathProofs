# Curved two-summand avoidance under nested depth windows

Status: written proof, audited once; not peer-reviewed.

## Summary

A set $A\subset\mathbb R$ is *universal* if every set of positive measure contains an affine copy $b+sA$; the Erdős similarity conjecture says no infinite set is universal. The preprint *The two-summand case of the Erdős similarity conjecture with independent dilations* (Hexagon 2612.05234) proves that for any two infinite sets $X,Y$ one compact set of positive measure avoids all sets $a+sX+tY$. Its proof builds a finite configuration lemma from masks, digit frequencies and one random phase test.

We extend the mechanism to curved images. Let $x_n\to x^*$ and $y_n\to y^*$, and look at the depths $\log(1/|x_n-x^*|)$ and $\log(1/|y_n-y^*|)$. If the second depth set contains, for every $K$, $K$ well-separated points inside a window narrower than $K$ well-separated depths of the first set, all of which are shallower than the window (the *nested-window condition* $W$), then one compact set of measure close to $1$ contains no image $G(X\times Y)$ for any map $G$ that is $C^2$ near $(x^*,y^*)$ with both first partial derivatives nonzero. The extra difficulty is the mixed second-order term of $G$, of size (row offset) times (column offset), which is multiplied by large frequencies; the window condition keeps it small.

Consequences: product sets such as $\{1+2^{-2^n}\}\cdot\{1+e^{-m^2}\}$ and $\{1+2^{-2^{2^n}}\}\cdot\{1+1/m!\}$ are not universal, although no factor is known to be non-universal; polynomial images $P(X+Y+Z)$ of every degree, with $Z$ arbitrary; complex product sets in $\mathbb R^2$. When one depth set is lacunary and log-syndetic (as for $2^{-2^n}$) we determine exactly when the window condition holds. The case $X=Y=\{1+2^{-2^n}\}$ is not reached: there the window condition provably fails in both orders.

Proof files:

* [The configuration lemma](ConfigurationLemma.md): digit lemmas, the affine and curved configuration lemma, stability of the window condition.
* [Smooth images of two sequences](CurvedImages.md): the radial theorem, the curved two-summand theorem and corollaries, criteria for the window condition, examples.
* [Two-summand and curved theorems in higher dimensions](HigherDimensions.md): projection to $\mathbb R^d$, complex products.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemmas 1.1, 1.2 | Greedy digit lemma with variable multipliers; row selection with slack (from Hexagon 2612.05234) | [Configuration lemma](ConfigurationLemma.md), §1 |
| Lemma 1.3(A) | Affine configuration lemma (from Hexagon 2612.05234, reproved) | [Configuration lemma](ConfigurationLemma.md), §2 |
| Lemma 1.3(B) (new) | Under nested windows, a set of measure $<4p$ meets every configuration with row-dependent curvature correction $\lvert\varepsilon\rvert\le L\,e\,d$ | [Configuration lemma](ConfigurationLemma.md), §2 |
| Lemma 1.4 | The window condition survives passing to tails and rescaling | [Configuration lemma](ConfigurationLemma.md), §3 |
| Theorem 2.1 | (1) radial two-summand theorem, tail form (from Hexagon 2612.05234); (2) new: the same with a correction $\lvert\varepsilon_{n,n'}\rvert\le Ku_nv_{n'}$ under $W$ | [Smooth images](CurvedImages.md), §1 |
| Corollary 2.1′ (new) | One set avoids $a+f(X)+g(Y)$ for all smooth $f,g$ with finite-order contact (derivatives at the limit may vanish) | [Smooth images](CurvedImages.md), §1 |
| Theorem 2.2 (new) | Under $W(U,V)$ or $W(V,U)$ one compact set avoids every nondegenerate $C^2$ image $G(X\times Y)$ | [Smooth images](CurvedImages.md), §2 |
| Corollaries 2.3, 2.4 (new) | Products $a+sXY$, images $\varphi(X+Y)$, mixed forms; $P(X+Y+Z)$ for every nonconstant polynomial $P$ and arbitrary infinite $Z$ | [Smooth images](CurvedImages.md), §2 |
| Proposition 3.1 (new) | $W(U,V)$ holds if $V$ is log-clustered ($U$ arbitrary), or $V$ log-thick and $U$ log-syndetic, or under a gap trade-off | [Smooth images](CurvedImages.md), §3 |
| Propositions 3.2–3.4 (new) | $W$ forces $K$ points of one depth set in some $[\Lambda,2\Lambda]$; if $\lambda(U)$ is lacunary and log-syndetic, $W$ holds in some order iff $\lambda(V)$ is weakly log-thick | [Smooth images](CurvedImages.md), §3 |
| Examples (new) | $\{1+2^{-2^n}\}\cdot\{1+e^{-m^2}\}$ and $\{1+2^{-2^{2^n}}\}\cdot\{1+1/m!\}$ are not universal | [Smooth images](CurvedImages.md), §4 |
| Theorem 4.1 (new, routine) | In $\mathbb R^d$ one compact set avoids $a+S(X)+T(Y)$ for all invertible linear $S,T$ and $C^1$ maps with invertible derivative | [Higher dimensions](HigherDimensions.md), §2 |
| Theorem 4.2 (new) | Curved theorem in $\mathbb R^d$; complex product sets $a+T(X\cdot Y)$ | [Higher dimensions](HigherDimensions.md), §3 |

## What is new and what is known

The architecture (masks giving labels, labels selecting frequencies built from reciprocal column offsets, one random phase test), Lemmas 1.1, 1.2, 1.3(A) and Theorem 2.1(1) are due to the preprint *The two-summand case of the Erdős similarity conjecture with independent dilations* (Hexagon 2612.05234: Lemmas 7.3, 7.5, Proposition 7.4, Theorem 7.1). They are reproved here so that the package does not depend on an unrefereed source. The new ingredients are the curvature term in Lemma 1.3(B) and the nested-window choice of scales, the curved theorems 2.1(2), 2.2 and 4.2 with their corollaries, the window criteria of §3 including the exact frontier, the finite-order contact corollary, and the projection argument of §4. We did not find these in the literature we checked. The classical background: Steinhaus's theorem that finite sets are universal; Falconer (1984) and Eigen (1985) for slowly decaying sequences; Bourgain (*Construction of sets of positive measure not containing an affine image of a given infinite structure*, Israel J. Math. 60 (1987) 333–344) for triple sums $S_1+S_2+S_3$; polynomial images of sums of many arbitrary sets are treated by Burgin, Gao and Yip (arXiv:2611.19824).

## Open questions

1. Is $X\cdot X$ universal for $X=\{1+2^{-2^n}\}$? Part (B) of the configuration lemma does not apply here: by Proposition 3.2 the window condition forces arbitrarily many depths in one interval $[\Lambda,2\Lambda]$, and the depths $2^n\log2$ have at most two there.
2. Can the curvature term be handled without linearising at the scale of the deepest column, so that the window condition can be weakened?
3. Does Theorem 4.2 hold for arbitrary directions, for instance for complex products $\{1+2^{-2^n}\omega_n\}\cdot\{1+e^{-n^2}\omega'_n\}$ with arbitrary unit numbers $\omega_n,\omega'_n$?

## References

- J. Bourgain, *Construction of sets of positive measure not containing an affine image of a given infinite structure*, Israel J. Math. 60 (1987) 333–344.
- Burgin, Gao and Yip, arXiv:2611.19824 (polynomial images of sums).
- J. Eigen, *Putting convergent sequences into measurable sets*, Studia Sci. Math. Hungar. 20 (1985) 411–412.
- K. J. Falconer, *On a problem of Erdős on sequences and measurable sets*, Proc. Amer. Math. Soc. 90 (1984) 77–78.
- *The two-summand case of the Erdős similarity conjecture with independent dilations*, Hexagon 2612.05234.
