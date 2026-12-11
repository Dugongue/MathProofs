# Erdős Problem 501: the countable case is exactly ¬CH, and P fails whenever non(𝒩) = 𝔠 or add(𝒩) = cov(𝒩)

**Status: written proof, not independently audited.**

## Summary

Erdős Problem 501 (first question) asks the following. Suppose every x ∈ ℝ is assigned a bounded set A_x of outer measure < 1. Must there be an infinite independent set X, meaning x ∉ A_y for all distinct x, y ∈ X? Call the positive answer P.

E. Glazer and Sol (2026) showed that P holds after adding ℵ₂ random reals to a model of CH. Hechler (1972) showed that CH refutes P. So P is independent of ZFC, and the Lean formalisation is in the erdos501 repository.

This package maps P against the cardinal invariants of the continuum and records its logical status.

## Main theorems

1. **Chain theorem (Thm 1).** Suppose ℝ is the union of a well-ordered increasing chain of sets, each of outer measure < 1 (H_{<1}), or each null (H_𝒩). Then P fails, and with the null chain even P for null sets fails. Hechler's CH counterexample is the special case of a chain of type ω₁.
2. **Sufficient conditions (Lemma 2, Cors 4–5).** non(𝒩) = 𝔠 implies H_𝒩, and so does add(𝒩) = cov(𝒩). Hence P implies non(𝒩) < 𝔠, add(𝒩) < cov(𝒩), cov(ℳ) < 𝔠, 𝔭 < 𝔠 and ¬MA. ¬P holds under MA, which covers any value of 𝔠. It also holds in the Cohen, Hechler, Sacks, Laver and Mathias models.
3. **Independence over 𝔠 = ℵ₂ (Cor 6).** P is independent of ZFC + 𝔠 = ℵ₂ (random model versus Cohen model), and therefore also of ZFC + ¬CH.
4. **Cardinality version (Thm 7).** For every infinite μ, "every family of bounded sets of size ≤ μ has an infinite independent set" holds iff μ⁺ < 𝔠. In particular **P for countable sets ⟺ ¬CH**. Under ¬CH the independent set can be taken of size ℵ₂ (size 𝔠 by Hajnal's free set theorem), even without boundedness.
5. **Shape of counterexamples (Cor 8).** Under ¬CH, every family with no infinite independent set has A_y countable for at most ℵ₁ many y.
6. **No arithmetical or projective content (Thm 9).** P is not ZFC-provably equivalent to any Σ¹₂ or Π¹₂ sentence. So there is no Turing machine, and no Diophantine equation over ℕ, ℤ or ℚ, whose behaviour is ZFC-provably equivalent to P.
7. **Large cardinals do not decide P (Thm 10).** This holds for any proper class of measurable, Woodin or supercompact cardinals, by Lévy–Solovay.
8. **Busy Beaver table (Rem 11).** ZFC + P and ZFC + ¬P are PRA-provably equiconsistent with ZF, so both share the ZF row.

## Comparison

| regime | previous best | here | status |
|---|---|---|---|
| ¬P from a hypothesis | CH (Hechler 1972) | non(𝒩) = 𝔠, or add(𝒩) = cov(𝒩), or any null/outer-measure-<1 chain covering ℝ; covers MA with large 𝔠 and the Cohen, Hechler, Sacks, Laver and Mathias models | written proof |
| P from a hypothesis | RVM (Lee 2026); ℵ₂ random reals over CH (Glazer–Sol 2026) | necessary conditions: non(𝒩) < 𝔠, add(𝒩) < cov(𝒩), ¬MA(σ-centred) | written proof |
| P restricted to countable sets | CH ⇒ ¬ (Hechler) | ⟺ ¬CH, with free sets of size ℵ₂ (𝔠 by Hajnal) | written proof (classical tools) |
| P with 𝔠 fixed | — | independent of ZFC + 𝔠 = ℵ₂ | written proof, uses Glazer–Sol |
| logical class | independent of ZFC, no extra consistency strength (Glazer–Sol) | not equivalent to any Σ¹₂/Π¹₂ sentence; not decided by large cardinals; the ZF Busy Beaver row serves ZFC ± P | written proof, uses Glazer–Sol |

Novelty caveat: Theorem 1 is a direct generalisation of Hechler's construction, and Theorem 7 combines Hechler with the Fodor/Hajnal free-set argument. Both may be folklore, and Hechler's 1972 note may contain the MA case. We did not find these statements in the sources consulted: the erdos501 repository and paper, the formal-conjectures file for #501, and the erdosproblems.com database entry.

## Open questions

- Does the failure of every chain hypothesis (¬H_{<1}) imply P? This would characterise P.
- Does P imply cov(𝒩) > non(𝒩)?
- Is P for null sets equivalent to P?
- Is P consistent with 𝔠 ≥ ℵ₃? Is it consistent with non(𝒩) > ℵ₁?

## Files

- `Proof.md`: definitions, statements and full proofs.

## Credits

- E. Glazer and Sol (GPT-5.6): the random-real theorem and the erdos501 Lean repository (github.com/elliotglazer/erdos501), including the formalised Hechler construction that Theorem 1 generalises.
- S. H. Hechler; P. Erdős and A. Hajnal; L. Newelski, J. Pawlikowski and W. Seredyński; S. Lee; A. Hajnal (free set theorem); T. Bartoszyński and H. Judah (Cichoń diagram facts).
- bbchallenge wiki, "Results by Theory" table; E. Glazer's busy-beaver repository for the ZF row.
