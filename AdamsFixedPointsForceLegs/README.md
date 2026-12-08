# AdamsFixedPointsForceLegs

**Status:** written argument, not independently audited; the main conjectures (abc, ERH, ...) remain OPEN. This
package proves none of them. It tests precise candidate constructions of the "absolute self-product" structure
(Frobenii F_m and a derivation N with N F_m = m F_m N) reconstructed from the announcement by L. Alpöge and
coauthor (announced December 2026, statements only, alpo.ge/statements_only.tar.gz), and decides which interface
axioms can hold on them.

Full arguments: [Proof.md](Proof.md).

## Results

| # | statement | status |
|---|---|---|
| 0.1 | Adams operations q -> q^m and theta = q d/dq extend continuously to the Habiro ring, theta F_m = m F_m theta | PROVED |
| A.1 | cocycle phi_mn = phi_m F_m^* phi_n + regularity at a point fixed by all F_m => the fibre Frobenii commute | PROVED |
| A | for an elliptic curve A/Q, commuting Q-linear maps on H^1_dR(A/Q) with the crystalline characteristic polynomials T^2 - a_p T + p exist only on sets of primes with one common Frobenius field: density 0 without CM, upper density <= 1/2 with CM | PROVED (inputs: Katz–Messing, Hasse, Serre open image, Chebotarev) |
| A.2 | converse: CM over the base field gives commuting Frobenii (Hecke character); the obstruction is the non-abelian image | KNOWN, assembled |
| A.3 | KILL: no global Habiro / q-de Rham Frobenius on H^1 of an elliptic curve that is regular at q = 1 for a positive-density set of p (no CM); "legs at q = 1" is forced | PROVED |
| B | the only (continuous) derivations of Z[q], Q[[q-1]], H satisfying D F_m = m F_m D for one m >= 2 are c.theta; theta is transversal to q = 1, so "residue of N along the diagonal" is undefined; the log-derivation (q-1)d/dq obeys the relation with the unit m q^(m-1)/[m]_q, equal to 1 on the diagonal | PROVED |
| C | first-order q-deformations along q = 1 fixed by an Adams operation F_m have Kodaira–Spencer class killed by m - 1 (zero for m = 2); torsion for genus >= 2 even up to automorphism | PROVED |
| D | trace axiom on the Habiro line: psi(x) = sum over Farey fractions a/n (2 <= n <= x) of log|2 sin(pi a/n)|; the full Arakelov intersection of the diagonal with each cyclotomic curve is 0; no RH content gained | PROVED (identity) |
| E | Cartier axiom on the Habiro line holds exactly; its vanishing content is p-adic at p dividing m only; archimedeanly the factor m^k is Bernstein's degree growth; integrality-plus-size use meets the integer Chebyshev barrier t_Z[0,1] > 1/e | PROVED / KNOWN barrier; reduction of all such arguments to this barrier is heuristic |
| F | the Tate curve over Z((q)) carries a global (phi_m, N) structure with cocycle, N phi_m = m phi_m N, legs at primes dividing m, and Kodaira–Spencer isomorphism; but every ring map Z[[q]] -> O_F kills q, so it has no non-degenerate global points; Szpiro becomes a statement on adelic Tate parameters (reformulation only) | KNOWN ingredients + PROVED lemma |
| — | torus G_m x G_m: genuine graphs of Frobenius, fixed-point count m - 1, genus 0, no prime information | KNOWN / KILLED as Stepanov surface |
| — | corrected candidate definition (legs on all of {q^m = 1}, Hodge filtration as the relative position of E and phi_m(F_m^* E), Kodaira–Spencer as its theta-derivative) and the precise open lemma it needs | OPEN |

## Known versus new

Known: Habiro's injectivity theorem, the Tate curve and its Kodaira–Spencer isomorphism, crystalline characteristic
polynomials, open image, the product formula, the integer Chebyshev constant bounds. New here (to our knowledge,
possibly folklore): Theorem A and Corollary A.3 as an obstruction to global Frobenius structures on the q-line with a
regular fixed point; Propositions B and C as constraints on any absolute Kodaira–Spencer map on the Habiro line;
the assembled verdict table.

## Weakest steps

1. The density-zero part of Theorem A (Haar measure estimate c_l <= 1/2 + O(1/l)) is written briefly.
2. Corollary A.3 normalises the p-adic compatibility at q = 1 as crystalline Frobenius.
3. The factor m in the Tate-curve Cartier relation relies on the standard Gauss–Manin normalisation.

## Open questions

- Does H^1 of a stable curve over O_F admit the corrected structure (Section 6 of Proof.md), with a non-zero
  Kodaira–Spencer map at the diagonal of the expected degree?
- The F-version of Theorem A for general number fields and abelian varieties (expected: commuting Frobenii iff the
  Galois image is abelian).

## Credits

L. Alpöge and coauthor, announcement and statements, December 2026 (statements only, cited as announced, not as
proved), alpo.ge/statements_only.tar.gz. Classical inputs: Habiro; Garoufalidis–Scholze–Wheeler–Zagier; Wagner;
Connes–Consani; Tate; Katz; Katz–Messing; Katz–Mazur; Serre; Berthelot–Ogus; Fontaine; Bombieri; Gillet–Soulé;
Gorshkov, Montgomery, Borwein–Erdélyi, Pritsker; Mochizuki; Scholze–Stix.
