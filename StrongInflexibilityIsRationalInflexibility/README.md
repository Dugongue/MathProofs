# Strong inflexibility is rational inflexibility

**Status:** informal written proofs, for review. Not independently audited. No computer computation is used.

A closed oriented manifold T is *strongly inflexible* if for every closed oriented manifold M of the same dimension the set D(M,T) of degrees of maps M → T is finite. The paper *Simply connected strongly inflexible manifolds* (D. Ganz, December 2026; short version in the repository note [SimplyConnectedStronglyInflexibleManifolds](../SimplyConnectedStronglyInflexibleManifolds/)) proved that a simply connected closed manifold whose minimal model is rationally inflexible (every endomorphism of the model has degree −1, 0 or 1) is strongly inflexible, and left the converse open (its Question 12.6). This note proves the converse and identifies the mechanism: the free loop space.

## Main results

| # | Statement | Status |
|---|---|---|
| 1 | **Loop-space criterion.** For a simply connected space Y of finite rational type and u in H^m(Y;Q): u is infinitesimally rigid (the class of ∂u vanishes in the cohomology of the Kähler differentials of the minimal model) if and only if the circle transfer ∫_{S^1} ev^*u in H^{m−1}(LY;Q) vanishes, where ev: S^1 × LY → Y is evaluation on the free loop space. | Proved |
| 2 | **Rigid = infinitesimally rigid.** For such Y, a class u has finitely many pullbacks to every finite complex if and only if it is infinitesimally rigid, if and only if every map S^1 × N^{m−1} → Y from a closed manifold pairs u to zero with the fundamental class. If not, a single map F: S^1 × N → Y gives the values t·c, c ≠ 0, for all integers t. | Proved |
| 3 | **Converse theorem.** For a simply connected closed n-manifold T the following are equivalent: the minimal model is rationally inflexible; T is strongly inflexible; D(S^1 × N, T) = {0} for every closed (n−1)-manifold N; T is not dominated by any flexible manifold. If they fail, D(S^1 × N, T) contains d·Z for some N and some d ≥ 1. | Proved |
| 4 | The 729-dimensional manifolds of the paper (inflexible, with a model that is not rationally inflexible) are **not** strongly inflexible, and are dominated by flexible manifolds. So for simply connected manifolds "rationally inflexible ⇔ strongly inflexible ⇒ inflexible", and the last implication is strict. | Proved |
| 5 | Strong inflexibility of a simply connected closed manifold is a rational homotopy invariant, decided by linear algebra in the truncated minimal model. No simply connected closed manifold of dimension ≤ 7 is strongly inflexible; the smallest dimension lies in [8, 36]. | Proved |
| 6 | A formal simply connected space has no nonzero rigid class in positive degree; every simply connected closed formal manifold is dominated by some S^1 × N. | Proved |
| 7 | Halperin's conjecture (in Meier's form) is equivalent to the vanishing of the Kähler differentials of the cohomology algebra above the formal dimension, i.e. surjectivity of the Jacobian map there. | Proved given Meier's theorem; possibly folklore |
| 8 | Without simple connectivity the loop-space criterion fails: for the Heisenberg nilmanifold the circle transfer of the top class vanishes and every map S^1 × N^2 → Y has degree 0, although the top class is not rigid. | Proved |

Further items (power-map eigenvalues, spherical classes, coefficients) are in the file.

## File

- [LoopSpaceCriterion.md](LoopSpaceCriterion.md): definitions, statements and complete proofs.

## Open questions

1. For nilpotent spaces, does rigidity imply infinitesimal rigidity?
2. Is every simply connected manifold whose model is not rationally inflexible dominated by a *simply connected* flexible manifold?
3. Can a simply connected rationally inflexible manifold be dominated by a product of two positive-dimensional manifolds? (Both factors would have to be inflexible.)
4. Are the rigid classes closed under Massey products?

## Credits and prior work

The Sullivan model of the free loop space and its word-length splitting are due to Vigué-Poirrier and Sullivan (1976); the derivation modelling the circle action and the Hodge decomposition to Vigué-Poirrier and Burghelea (1985); the model of the evaluation map used here to Haefliger, Brown–Szczarba and Buijs–Murillo (Ann. Inst. Fourier 56, 2006, Theorem 1.1). Strong inflexibility and the question of its existence for simply connected manifolds are due to Crowley and Löh; the question whether inflexible manifolds can be dominated by flexible ones to Neofytidis; the relation to domination by products to Kotschick and Löh (arXiv 0806.4540). Prior art was checked only against the sources named in the file.
