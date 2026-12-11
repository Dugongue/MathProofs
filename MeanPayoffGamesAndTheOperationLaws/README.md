# Mean-payoff games as a falsifier for the operation laws

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

## The classical problem and its status

**Mean-payoff games (MPG).** Decide whether a given initial state of a finite two-player mean-payoff game is winning. The problem is in NP ∩ coNP (positional strategies; Condon; Zwick–Paterson) and is solvable in pseudo-polynomial time by value iteration (Zwick–Paterson). Whether it is in P has been open since Gurvich–Karzanov–Khachiyan (1988); see Akian–Gaubert–Guterman, arXiv 0912.2462, §1.3. It is polynomially equivalent to:
- emptiness of affine tropical polyhedra {x : max(Ax, c) ≤ max(Bx, d)} (AGG, Corollary 3.7, with integer data and integer points by Corollary 3.10);
- two-sided min-plus or max-plus linear systems (Bezem–Nieuwenhuis–Rodríguez-Carbonell, as recorded in Grigoriev–Podolskii, arXiv 1204.4578, §1);
- tropical prevarieties (Grigoriev–Podolskii, Corollaries 8 and 9);
- the max-atom problem, constraints x ≤ max(y, z) + c (Möhring–Skutella–Stork; Bezem–Nieuwenhuis–Rodríguez-Carbonell).

Tropically convex semilinear CSPs are in NP ∩ coNP (Bodirsky–Mamino, arXiv 1506.04184, Theorem 5.1). A 2021 preprint claiming a polynomial algorithm for max-atom (arXiv 2106.08854) was followed in 2024 by "absolutely necessary corrections" from the same author (arXiv 2408.14256). That sequel says the positive case requires enumerating all elementary circuits. We treat MPG ∈ P as open.

**Why this is a falsifier.** Our operation laws say: union of groups ⇒ P (Clifford law); affine interface ⇒ P, degree 2 ⇒ Σ⁰₁ (interface degree law); bounded hidden rank ⇒ P for boxes (feasible shadow). Tropical linear systems are built from a semilattice operation (max) and a group of translations, both tractable on their own, glued by distributivity, which is "degree 1". If any law, read literally, put them in P, that law would be suspect.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Clifford law with operators.** Let M be a finitely generated commutative Clifford monoid. Linear systems over M in which every unknown may be transformed by an automorphism of M (given in the input) are in P | proved (adapts Theorem 1 of CliffordLawForLinearMonoidEquations) |
| 2 | **The smallest infinite shadow is MPG-complete.** M_trop = (ℤ ∪ {−∞}, max) is a commutative Clifford monoid (a semilattice) that is not finitely generated. With translations x ↦ x + c as operators, its linear systems are exactly affine two-sided max-plus systems, and they are polynomial-time equivalent to MPG | proved mod AGG Cor. 3.7 and 3.10 |
| 3 | **Positivity makes semilinear interfaces NP-complete.** The Diophantine problem of (ℤ; +, max, constants) is NP-complete. Within semilinear interfaces on ℤ: (ℤ; +) is in P, (ℤ; max, x ↦ x + c) is MPG-complete, and (ℤ; +, max) is NP-complete. A polynomial interface of degree ≥ 2 gives Σ⁰₁-complete | proved (elementary) |
| 4 | **No monoid hides MPG.** If M is a finitely generated commutative monoid that is Clifford or has a weight-one element (this covers every finitely generated cancellative monoid), then LIN(M) ≡_p MPG implies MPG ∈ P or NP = coNP. Under the Clifford dichotomy conjecture, this holds for every finitely generated commutative M | proved (conditional clause marked) |
| 5 | **Feasible shadow.** Box constraints are expressible inside max-atom, so the box problem stays in NP ∩ coNP while the hidden rank is unbounded. So "unbounded hidden rank ⇒ box NP-hardness" fails unless NP = coNP. The package's conjecture runs only in the other direction, so it is consistent | proved |

## Verdict on the fit

**No law is falsified; each law excludes MPG by a precise hypothesis.**
- *Clifford law.* It needs finite generation, and it uses that hypothesis exactly through finiteness of the semilattice of idempotents. Finite shadow means finite descent, which means P, even with arbitrary automorphism operators (Theorem 1). MPG lives at the first infinite shadow, the chain ℤ ∪ {−∞} with its translations (Theorem 2). Tropical "linear" is semimodule-linear, not ℕ-linear. The two notions coincide only when the scalars act through a finite quotient of the shadow.
- *Interface degree law.* Its P clause is a statement about polynomial (affine) interfaces between linear sorts. max is piecewise affine, not affine. Once it is present together with +, NP-completeness appears (Theorem 3), a third complexity value that the polynomial dichotomy (P versus Σ⁰₁) never shows. Max-atom has no linear sort at all (no addition of unknowns), so the law does not apply to it. Its decidability half is consistent: every semilinear interface is decidable.
- *Feasible shadow.* The downward criterion needs polynomially many semilinear pieces of bounded rank. Max-atom solution sets have exponentially many pieces of full rank. MPG shows that unbounded hidden rank is compatible with NP ∩ coNP (Theorem 5).

The brainstorm's description "max-atom has interface degree 1" was a category error: the degree there is tropical degree, and the law measures algebraic degree over a linear sort.

## Prior art

Akian–Gaubert–Guterman; Grigoriev–Podolskii; Bezem–Nieuwenhuis–Rodríguez-Carbonell; Möhring–Skutella–Stork; Dhingra–Gaubert; Atserias–Maneva; Bodirsky–Mamino; Zwick–Paterson; Condon; Gurvich–Karzanov–Khachiyan; Klíma–Tesson–Thérien (finite Clifford dichotomy); Jeavons–Cohen–Gyssens (semilattice polymorphisms); Kannan–Bachem; Scarpellini and Papadimitriou (existential Presburger in NP). The idempotence law of this repository (IdempotenceCapsOnlyThroughClosure, rows 6–7) already placed MPG in the "long descent" regime. Theorems 1–2 identify that regime with an infinite idempotent shadow.

## Open questions

1. Clifford monoids with an infinite but "finitely generated as an operator monoid" shadow, other than M_trop. For example, (ℤ^k ∪ {−∞}, componentwise max) with translations by ℤ^k: is it still MPG-equivalent, or harder?
2. Infinite shadow with tame operators: if the operator group acts on an infinite semilattice of idempotents with all orbits finite (or with no operators at all), does the problem stay in P? Theorem 2 needs the infinite translation orbit.
3. Is there a natural operation law whose hypotheses carve out exactly NP ∩ coNP problems of MPG type, the way positional determinacy does for games?

## Credits

M. Akian, S. Gaubert, A. Guterman; D. Grigoriev, V. Podolskii; M. Bezem, R. Nieuwenhuis, E. Rodríguez-Carbonell; R. Möhring, M. Skutella, F. Stork; M. Bodirsky, M. Mamino; U. Zwick, M. Paterson; A. Condon; V. Gurvich, A. Karzanov, L. Khachiyan; O. Klíma, P. Tesson, D. Thérien; P. Jeavons, D. Cohen, M. Gyssens; A. H. Clifford. The operation laws tested are CliffordLawForLinearMonoidEquations, InterfaceDegreeLawForCombinedOperationTheories and FeasibleShadowOfUndecidabilityThresholds in this repository.
