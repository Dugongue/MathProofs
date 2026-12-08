# Does a polynomial take a squarefree value? Decidable exactly on squarefree polynomials

**Status: written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.**

## Question

SQF-VALUE_n: given f ∈ Z[x_1, …, x_n], is there x ∈ Z^n with f(x) squarefree? The predicate "f(x) is squarefree"
is decidable, so SQF-VALUE_n is recursively enumerable; NO instances are the hard part. Granville (abc ⇒ squarefree
values of one-variable polynomials have the expected density) and Poonen (the same for many variables) are now
proved, because the announced abc inequality over Q (AbcInequalityRationals.lean, L. Alpöge and coauthor, December
2026, alpo.ge/statements_only.tar.gz; full proof not yet public) discharges their hypothesis (catalogue
ConditionalLiteratureDischargedByAnnouncedStatements, Part I #21, #23, #24). What is the exact status of the decision
problem?

## Results

Write f = c·g with c ∈ Z the content and g primitive; d = total degree of f.

| # | Statement | Status |
|---|---|---|
| 1 | Local criterion: if f is squarefree as a polynomial (no repeated irreducible factor), then f takes a squarefree value iff (i) no prime p > d has p^2 \| c and (ii) for every prime p ≤ d some x ∈ (Z/p^2)^n has f(x) ≢ 0 mod p^2. In that case the squarefree values have positive density, so there are infinitely many | PROVED, using AbcInequalityRationals.lean via Granville (n = 1) and Poonen (n ≥ 1) |
| 2 | **SQF-VALUE_1 is decidable for all f, and is polynomial-time truth-table equivalent to SQUAREFREE (is a given integer squarefree?). Hence SQF-VALUE_1 ∈ NP ∩ coNP, and it is in P iff squarefreeness of integers is (a problem not known to be in P)** | PROVED, same (the reduction from SQUAREFREE is unconditional) |
| 3 | For each fixed n, SQF-VALUE_n restricted to squarefree polynomials is decidable, also ≡_tt SQUAREFREE in polynomial time | PROVED, same |
| 4 | **Unconditionally, SQF-VALUE_n for polynomials with a repeated factor is undecidable for n ≥ 11**: f = (1 + G^2)^2 takes a squarefree value iff G = 0 is solvable | PROVED (unconditional; Matiyasevich, Sun's 11-unknown theorem) |
| 5 | The same dichotomy for k-free values (k ≥ 2 fixed), with p^2 replaced by p^k, for f squarefree as a polynomial | PROVED, using the announced abc via the k-free versions (catalogue Part I #24); the repeated-factor side as in 4 |
| 6 | Counting levels: for squarefree f, "infinitely many squarefree values" coincides with "some squarefree value" (decidable); for f with a repeated factor in one variable there are only finitely many, all computable | PROVED, same |

So the decidability boundary for this family of Σ₁ problems is exactly the property "f is squarefree as a polynomial":
on one side the announced abc makes the problem decidable and as hard as integer squarefreeness; on the other side
Hilbert's tenth problem embeds.

## Known versus new

Known: the density theorems of A. Granville (IMRN 1998, "ABC allows us to count squarefrees") and B. Poonen (Duke Math.
J. 118 (2003), arXiv:math/0203292), both conditional on abc and now discharged; the local density product; unconditional
results for degree ≤ 3 in one variable (Erdős, Hooley); Matiyasevich's theorem and Sun's 11 unknowns over Z.

New here: the decision-problem statements. Under the announcement, the NO instances are exactly the local obstructions,
which are computable apart from one squarefreeness test of the content; this gives the exact complexity (equivalent to
SQUAREFREE). The undecidability for polynomials with a repeated factor is elementary but shows that the abc hypothesis
cannot be dropped from the squarefree side by any purely recursion-theoretic argument covering all f. We found no
statement of either in the literature (one search).

## Weakest step

Theorem 1 relies on the exact form of Poonen's theorem for several variables (density computed in boxes, f squarefree
as a polynomial), cited, not re-derived. Positive density of the local product needs convergence (Lemma 1.2), which is
standard for one variable and part of Poonen's statement for several.

## Open questions

1. SQF-VALUE_n with n in the input, f squarefree: the local check at p ≤ d is over (Z/p^2)^n. Is it in polynomial time?
2. SQF-VALUE_n with a repeated factor for 2 ≤ n ≤ 10: decidable or not? n = 2 reduces to integer points on g(x) = ±1
   with h squarefree on them.
3. Is SQF-VALUE_1 decidable for degree ≥ 4 without abc?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityRationals);
full proof not yet public. A. Granville; B. Poonen; P. Erdős; C. Hooley; Y. Matiyasevich; Z.-W. Sun; M. Agrawal,
N. Kayal and N. Saxena (primality certificates); A. K. Lenstra, H. W. Lenstra and L. Lovász (polynomial factorisation).

Proofs: [Proof.md](Proof.md).
