# PrimitiveRootPredicateOverPrimeFieldsUnderAnnouncedERH

Status: written proof, not independently audited. Conditional results depend on the cited GRH statements.

## The question

Take the prime fields F_p with ring operations and a predicate G for "generates F_p^*". Look at the closed sentences: no
variables, only atoms t_1 = t_2 and G(t) with integer terms. Which of them hold for infinitely many p?

Even the atom G(2) is Artin's primitive root conjecture for 2. So the set of such sentences is a priori Π⁰₂, and we cannot
currently prove that it is computable without a hypothesis.

## Results

The hypotheses are the announced ERH ("ERH-ann", see Credits) and the Lean-verified GRH for Dirichlet L-functions
("Lean DGRH").

| # | Statement | Status |
|---|---|---|
| 2.2 | Type theorem. For p large, the set T(p) of the a_i that are not primitive roots lies in an explicit computable family 𝒜: a Frobenius-determined small-prime part, together with any union of multiplicative-dependence classes. | PROVED, unconditional |
| 2.3 | If a Boolean type is not in 𝒜, it occurs for only finitely many p, with an effective bound. Every "finitely many" verdict is therefore unconditional. | PROVED, unconditional |
| 3.1 | Every type in 𝒜 occurs for a positive density of primes. | CONDITIONAL on ERH-ann (Hooley–Matthews–Lenstra method; Artin holomorphy not needed) |
| 4.1 | The closed-sentence "infinitely many p" theory and the "almost all p" theory of (F_p, +, ·, G) are decidable. | CONDITIONAL on ERH-ann |
| 4.2 | Zero–one law: each closed sentence holds for finitely many p or for a positive density, and the density is computable. | CONDITIONAL on ERH-ann |
| 4.3 | Lean DGRH does not suffice for 3.1–4.2 by this method. The Kummer fields Q(ζ_ℓ, Γ^{1/ℓ}) are non-abelian, with group F_ℓ^r ⋊ F_ℓ^*. | PROVED (as a statement about the method) |
| 4.4 | Unconditional pieces. A fixed-ℓ power-residue language is decidable by Chebotarev. G(q) is in the set for all but at most two primes q (Heath-Brown). | KNOWN-IMPLICATION |
| 6 | ∃x (G(x) ∧ G(2x)) holds exactly when p ≡ ±1 mod 8: quantifiers can remove the Artin part. | PROVED, unconditional |
| 6 | Existential fragment and full theory. | OPEN |

## Known vs new

- Known: Artin's conjecture under GRH (Hooley 1967), simultaneous primitive roots (Matthews 1976), and primitive roots with
  Frobenius conditions (Lenstra 1977; Lenstra–Moree–Stevenhagen 2014). Also Ax's decidability of the theory of all finite
  fields, and Heath-Brown's unconditional theorem.
- New, as far as we found: the formulation as a decidability problem for (F_p, G); the exact type set 𝒜, with its
  unconditional "finite" half; the zero–one law for closed sentences; and the observation that the hypothesis needed is
  ERH for non-abelian Kummer fields, so not the Lean-verified Dirichlet statement.

## Weakest step

Theorem 3.1 cites the Hooley–Matthews–Lenstra density theorem in the combined generality used here: several elements, a
Frobenius condition in a fixed finite Galois field, and finitely many prescribed large-ℓ conditions. We have not seen it
written in exactly this form. The proof sketch explains why the extra conditions factor through by linear disjointness,
which is proved in the text.

## Open questions

1. Is the existential "infinitely many p" theory of (F_p, +, ·, G) decidable under ERH-ann?
2. Is the full first-order theory of almost all (F_p, G) decidable, or does G interpret exponent arithmetic uniformly?
3. Is there an unconditional proof that the closed-sentence set is computable, short of Artin's conjecture? The finite
   half is unconditional. The infinite half is equivalent to a multi-element Artin statement for every type in 𝒜.

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz
  (ExtendedRiemannHypothesis).
- L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026. Cited for scope only; it is
  not sufficient here.
- C. Hooley, On Artin's conjecture, J. reine angew. Math. 225 (1967).
- K. R. Matthews, A generalisation of Artin's conjecture for primitive roots, Acta Arith. 29 (1976).
- H. W. Lenstra, On Artin's conjecture and Euclid's algorithm in global fields, Invent. Math. 42 (1977).
- H. W. Lenstra, P. Moree, P. Stevenhagen, Character sums for primitive root densities, Math. Proc. Cambridge Philos.
  Soc. 157 (2014).
- D. R. Heath-Brown, Artin's conjecture for primitive roots, Quart. J. Math. Oxford 37 (1986).
- J. C. Lagarias, A. M. Odlyzko, Effective versions of the Chebotarev density theorem (1977).
- J. Ax, The elementary theory of finite fields, Ann. of Math. 88 (1968).
