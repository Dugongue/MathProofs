# Limits of log canonical thresholds in positive characteristic: closure, the two-dimensional case, and the generic-point lemma

**Status: written proof, not independently audited.** Revised version (December 2026). It supersedes the first version, keeping its results 1–3 and adding 4–8. Conditions are named per item: log principalization in characteristic p (supplied by Theorem B(iii) of the Resolution Lean project, as printed); lemmas of hexagon:2612.00684, which we read and found correct but did not audit line by line; and, for the explicit two-dimensional set, a published theorem of S. Ishii.

## Setting

T_{n,p} is the set of log canonical thresholds lct_x(X, a): X smooth of dimension n over an algebraically closed field of characteristic p, x a closed point, 0 ≠ a ⊆ m_x; together with 0. T^for_{n,p} is the same for ideals 0 ≠ a ⊆ (x) of K[[x₁, …, x_n]]. LP_{n,p} is log principalization on smooth n-dimensional varieties and on K[[x₁, …, x_n]].

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Theorem B(iii) of the Resolution project implies LP_{n,p}, including snc of Supp ∪ Exc. | PROVED (statement comparison) |
| 2 | Under LP_{n,p}: the threshold of a germ equals that of its completion; T_{n,p} ⊆ T^for_{n,p}. | PROVED from 2612.00684 |
| 3 | Under LP_{n,p}: closure(T_{n,p}) = T^for_{n,p} ⊆ Q. | PROVED from 2612.00684 Thm 1.3 |
| 4 | **Generic point = general closed point (characteristic-free).** On a smooth variety X with a log principalization of a, for every irreducible Z ⊆ X, the threshold at the generic point of Z equals the threshold at every closed point of a dense open subset of Z. Hence thresholds of ideals in regular local rings essentially of finite type over K, with residue field of transcendence degree e and dimension h, lie in T_{h+e,p}. | PROVED (needs LP only in dimension h + e) |
| 5 | Under LP_{n,p}: thresholds of ideals of algebraic power series K⟨x₁..x_n⟩ form exactly T_{n,p}. | PROVED |
| 6 | **Height reduction.** Under LP_{n,p}, a formal threshold computed by some divisor with centre of height 1 or n lies in T_{n,p}. So T_{n,p} can fail to be closed only through formal ideals whose threshold is computed exclusively at centres of height 2, …, n − 1. | PROVED |
| 7 | **n = 2.** T^for_{2,p} = T_{2,p} and T_{2,p} is closed (also T_{1,p}). | PROVED. Uses only classical two-dimensional principalization and 2612.00684 Thm 1.3; item 8 gives a second route that avoids 2612.00684. |
| 8 | **Explicit set.** T_{2,p} = M_2 ∪ {0}, the set of thresholds of monomial ideals in two variables (lct = 1/t, (t, t) the diagonal point of the Newton polyhedron). It is independent of p and closed, with an elementary closedness proof. | PROVED from Ishii, arXiv:1905.12792, Thm 1.5 (lct computed by exceptional divisors on smooth surfaces in characteristic p = lct of a monomial ideal) |
| 9 | Is T_{n,p} closed for n ≥ 3? | OPEN. Reduced to: are thresholds over K((z₁,…,z_e)) of ideals with transcendental coefficients (at separable points, dimension h, h + e = n) thresholds of polynomial ideals in n variables? Inseparable base change can change thresholds (example in Proof §7). This is why descending to a finitely generated field fails. |

## Notes on prior art

- ACC for T_{2,p} is Ishii's Corollary 1.7; we claim nothing new there. Item 8 is an immediate consequence of Ishii's Theorem 1.5 plus a short closedness argument; we found no statement of it in the literature, but it is close to his results.
- Item 4 is the characteristic-p replacement for the generic-smoothness step in the characteristic-0 closedness proof of de Fernex–Mustaţă. On finite-type schemes it needs no generic smoothness, only a principalization. The characteristic-p obstruction to closedness is therefore purely formal: transcendental power-series coefficients.

## Open questions

1. Item 9 (closedness for n ≥ 3), in particular n = 3, where the only bad centres have height 2 and the residue field has p-degree 1.
2. ACC for T_{n,p}, n ≥ 3. For pairs on threefolds with p > 5 there is literature on ACC for divisors; ideals do not reduce to divisors in characteristic p (Ishii's remark).
3. Is every threshold of an m-primary ideal in a two-dimensional regular local ring with *imperfect* residue field a monomial threshold (an extension of Ishii's theorem)? A yes answer would settle n = 3 through item 6 and §7 of the proofs.

## Credits

hexagon:2612.00684, *Rational limits of log canonical thresholds under principalization* (uniform truncation, completion lemma, generic limits in characteristic p). The Resolution Lean project (anonymous; hosted by B. Bhatt and J. Kollár, 6 December 2026), Theorem B(iii). S. Ishii, *The minimal log discrepancies on a smooth surface in positive characteristic*, arXiv:1905.12792. T. de Fernex, L. Ein and M. Mustaţă; Z. Zhu; J. Lipman; V. Cossart, U. Jannsen and S. Saito.

Full text: [Proof.md](Proof.md).
