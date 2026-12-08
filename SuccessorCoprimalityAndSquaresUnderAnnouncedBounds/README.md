# SuccessorCoprimalityAndSquaresUnderAnnouncedBounds

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

Two weak arithmetic structures whose relation to full arithmetic was tied to Diophantine conjectures: successor with
coprimality, (N, S, ⊥), tied to the Erdős–Woods conjecture and hence to abc; and addition with the predicate "is a
square", tied to Büchi's problem and hence to Bombieri–Lang. This package records exactly what the announced abc and
Bombieri–Lang statements of L. Alpöge and coauthor (December 2026, Lean statements without proofs) change, and what
they do not.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Th(N, S, ⊥) is many-one equivalent to true arithmetic (degree 0^(ω)) | KNOWN, unconditional (Woods 1981; Richard 1982). The seed "abc ⇒ Erdős–Woods ⇒ undecidability of (N, S, ⊥)" gives nothing new at this level |
| 1.2 | The existential theory of (N, S, ⊥) is decidable | PROVED (reduction to the decidable existential theory of (N, +, \|)) |
| 2.1 | If 0 < n₁ < n₂ and n₁ + i, n₂ + i have the same prime divisors for i = 0, 1, 2, then n₂ < 2^(2^(2^102 + 1)) | CONDITIONAL on AbcInequalityRationals.lean (`Statement`, used at n = 1); argument of Shorey–Tijdeman |
| 2.2 | The Erdős–Woods conjecture holds with explicit window k₀ = 2^(2^(2^102 + 1) + 1): every x is determined by the prime divisors of x, x + 1, ..., x + k₀ | CONDITIONAL on the same statement |
| 2.3 | ≤, + and × are first-order definable in (N, S, ⊥); its definable sets are exactly the arithmetical sets | CONDITIONAL on the same statement and on Woods' implication "Erdős–Woods ⇒ definability" (cited, not re-derived) |
| 3.2 | Büchi's problem has a positive answer over Q, hence over Z | CONDITIONAL on BombieriLangConjecture.lean (conjunct `BombieriLang`, weak form, for the Büchi surfaces over Q), via Vojta's theorem |
| 3.3 | If Büchi's problem holds over R ∈ {Z, Q} then y = x² is defined in (R; 0, 1, +, Sq) by the quantifier-free positive formula ⋀_{n ≤ M} Sq(y + 2nx + n²); so positive existential (R; 0, 1, +, Sq) ≡_m H10(R) | PROVED (Büchi's observation, written out) |
| 3.4 | The positive existential theories of (Z; 0, 1, +, Sq) and (Q; 0, 1, +, Sq) are Σ₁-complete | CONDITIONAL on `BombieriLang`; for Q also assuming Bhargava–Burungale (arXiv 2611.16130) |

## Known versus new

Known: Theorem 1.1; the abc ⇒ Erdős–Woods implication (Langevin; Balasubramanian–Langevin–Shorey–Waldschmidt) and the
explicit-abc argument of Shorey–Tijdeman (they use Baker's explicit abc and get no exceptions); Vojta's Bombieri–Lang
⇒ Büchi theorem; Büchi's observation that a positive answer defines squaring. New here: the explicit window in 2.1–2.2
derived from the announced constant (the announced constant is far weaker than Baker's, so a finite explicit range of
exceptions remains rather than none), the observation that the announced inequality at a single n is a Π₁ sentence
yielding the Π₁ form EW(k₀), the decidability 1.2 (elementary; probably folklore), and the bookkeeping of which
announced conjunct each conclusion uses.

Reverse direction (what the project's and classical results say about the announcement): the two-term Erdős–Woods
counterexamples 2^h − 2, 2^h(2^h − 2) are abc triples of quality near 1 and are consistent with the announced
inequality; Th(N, S, ⊥) being of degree 0^(ω) unconditionally means no announced statement can change it; nothing
announced conflicts with the project's Σ₁ levels.

## Weakest step

Corollary 2.3 rests on Woods' implication, which we cite from the Cégielski–Richard survey and did not re-derive.
Corollary 3.2 rests on Vojta's classification of curves of genus 0 and 1 on the Büchi surfaces, cited through the
survey of Pasten, Pheidas and Vidaux.

## Open questions

1. Is ≤ definable in (N, S, ⊥) unconditionally? (Woods; still open.)
2. Erdős Problem 850 (three terms suffice): under the announced statement this is a finite check below
   2^(2^(2^102 + 1)); a sharper unconditional reduction is open.
3. An explicit Büchi constant M from the effective conjunct `BombieriLangWith` (Remark 3.6 of the proof).
4. Is the positive existential theory of (Q; 0, 1, +, Sq) undecidable without Bombieri–Lang?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityRationals,
BombieriLangConjecture). A. R. Woods; D. Richard; P. Cégielski; J. Robinson; P. Erdős; M. Langevin;
R. Balasubramanian, T. N. Shorey, M. Waldschmidt; T. N. Shorey and R. Tijdeman (arXiv 1612.05438); A. Baker;
L. Lipshitz; A. P. Bel'tyukov; J. R. Büchi; P. Vojta; H. Pasten, T. Pheidas, X. Vidaux; S. Y. Xiao (arXiv 2412.16740);
M. Bhargava and A. Burungale (arXiv 2611.16130); Y. Matiyasevich; K. Zsigmondy, G. D. Birkhoff, H. S. Vandiver.

Proofs: [Proof.md](Proof.md).
