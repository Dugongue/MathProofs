# Extending rational Diophantine tuples: the decision problem has its threshold at three elements

**Status: written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.**

## Question

A rational D(q)-m-tuple is a set of m distinct non-zero rationals in which the product of any two, plus q, is a
square. Extending a set by one element is a Diophantine problem in one main unknown x:

  EXT_k: given q ∈ Q^×, distinct a_1, …, a_k ∈ Q^×, is there x ∈ Q \ {0, a_1, …, a_k} with
  a_i·x + q ∈ (Q^×)^2 for every i?

(EXT_k does not require the a_i themselves to form a D(q)-tuple; on inputs that do, it is the tuple-extension problem.)
The announced statements of L. Alpöge and coauthor (December 2026, alpo.ge/statements_only.tar.gz; full proof not yet
public) include effective Mordell with a height bound linear in the coefficient height (EffectiveMordell.lean) and the
uniform count #C(F) ≤ ack(11, g + [F:Q] + 5) (UniformMordellCountSharp.lean). What exactly do they decide here?

## Results

| # | Statement | Status |
|---|---|---|
| 1 | The extension curve C of (q; a_1, …, a_k) is smooth and geometrically irreducible of genus 1 + 2^(k−2)(k − 3): genus 0 for k ≤ 2, 1 for k = 3, 5 for k = 4, 17 for k = 5 | PROVED (Riemann–Hurwitz; classical) |
| 2 | EXT_1 is always YES; EXT_2 is YES iff one explicit ternary quadratic form is isotropic, so EXT_2 ∈ NP ∩ coNP, and YES instances have infinitely many extensions | PROVED (unconditional; Legendre, Hasse–Minkowski) |
| 3 | For q = 1: EXT_3(a_1,a_2,a_3) is YES iff the point T_0 = (0, 1) of E: Y^2 = ∏(a_iX + 1) has infinite order, or rank E(Q) ≥ 1, or T_0 has order 8 and X(3T_0) ∉ {a_1, a_2, a_3}. Hence EXT_3 (q = 1) is many-one equivalent to positivity of the rank for elliptic curves over Q whose torsion contains Z/2×Z/4 or Z/2×Z/6 | PROVED (unconditional reduction; 2-descent) |
| 3' | For general q, EXT_3 is Turing-reducible to computing E(Q) for curves with full rational 2-torsion, and decides whether a given 2-covering has a rational point | PROVED (reduction); decidability OPEN |
| 4 | **For every k ≥ 4 (k part of the input), EXT_k is decidable and in NP: every extension x satisfies h(x) ≤ A·(1 + 16·h_max + 6) + B with A = 240^(2·10^9), B = 240^(4·10^16), h_max the largest height among q, a_1, …, a_4** | PROVED, using EffectiveMordell.lean |
| 5 | Every set of k ≥ 4 distinct non-zero rationals has at most ack(11, 11)/16 extensions for every q; for k ≥ 5 at most ack(11, 8) | PROVED, using UniformMordellCountSharp.lean |
| 6 | Counting levels: "infinitely many extensions" is decidable for k ≤ 2, never happens for k ≥ 4, and for k = 3, q = 1 is equivalent to rank positivity as in 3; "exactly j extensions" is decidable for k ≥ 4 | PROVED (from 2–5) |
| 7 | Over a number field K the same holds with the bound of 4 multiplied through by log\|disc K\| terms; EXT_k over K is decidable for k ≥ 4 and every K | PROVED, using EffectiveMordell.lean |

## Known versus new

Known: the genus of these curves; that extending a rational Diophantine triple is an elliptic-curve problem and that
quadruples extend to quintuples in finitely many ways (Faltings; see M. Stoll, "Diagonal genus 5 curves, elliptic curves
over Q(t), and rational diophantine quintuples", Acta Arith. 190 (2019), arXiv:1711.00500, whose algorithm needs a
rank check that may fail); the regular extension of a D(1)-triple (Arkin–Hoggatt–Straus); the bound on the size of
rational Diophantine tuples from uniform Mordell (Dujella–Kazalicki–Mikić–Szikszai), listed in the catalogue
ConditionalLiteratureDischargedByAnnouncedStatements, Part III #13.

New here: the decision problem view with the exact threshold. Under the announcement every extension problem with
k ≥ 4 is decidable and in NP, uniformly in k, while k = 3 is exactly as hard as rank positivity on the
Z/2×Z/4 and Z/2×Z/6 families, which the announcement does not touch. The many-one reduction from rank positivity
(Theorem 3) is unconditional.

## Weakest step

The geometric irreducibility of the plane model G(x, w) = ∏(w − Σ ε_i·i·y_i) used to feed EffectiveMordell.lean
(Lemma 4.1), and the reading that the announced bound applies to every rational point of a singular plane model whose
normalisation has genus ≥ 2 (the Lean statement quantifies over all points of G = 0). The torsion bookkeeping in
Theorem 3 is elementary but case-by-case.

## Open questions

1. Is EXT_4 NP-hard? Is it in coNP? (Certificates of non-extendability would need a bound on all points, which the
   height bound gives only with exponential search.)
2. Is rank positivity on the Z/2×Z/4 family decidable? Under BSD plus finiteness of Sha this is a standard 2-descent;
   no announced statement reaches it.
3. Does a rational Diophantine 7-tuple exist? The announced count bounds the size by 5 + ack(11, 8) but does not decide
   the existence question for any size between 7 and that bound.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (EffectiveMordell,
UniformMordellCountSharp); full proof not yet public. Diophantus, Fermat, Euler; J. Arkin, V. E. Hoggatt, E. G. Straus;
A. Dujella, M. Kazalicki, M. Mikić, M. Szikszai; M. Stoll; G. Faltings; A.-M. Legendre; H. Hasse, H. Minkowski;
D. S. Kubert (torsion families); B. Mazur.

Proofs: [Proof.md](Proof.md).
