# Unit equations, rank-two completion and the Skolem problem: no fit

Status: informal, not independently audited. Full proofs in `Proof.md`.

External inputs, all opened: Evertse–Schlickewei–Schmidt, *Linear equations in variables which lie in a multiplicative group*, Annals 155 (2002), arXiv math/0409604, Theorem 1.1; Bilu, *Skolem problem for linear recurrence sequences with 4 dominant roots*, arXiv 2501.16290, Propositions 1.3 and 2.1 (Kronecker), Theorems 1.4 (Mignotte–Shorey–Tijdeman, Vereshchagin) and 1.6 (Bacik); Bilu–Luca–Nieuwveld–Ouaknine–Purser–Worrell, *Skolem meets Schanuel*, arXiv 2204.13417, §1 and Appendix A; Bacik–Ouaknine–Worrell, arXiv 2507.11234, §1 (effective decomposition into non-degenerate sequences; order ≤ 4 in coRP; the MSTV class); Luca–Ouaknine–Worrell, arXiv 2607.15510, abstract. Our inputs (rechecked here): ExponentialUnitEquationsInsideRankTwoCompletion (Theorems A, B, C), OrderRelationsAndClosedRoutesForSIntegerCompletion, AnnouncedSkolemAndPositivityStatementsConsistency (Prop. 4.1). Cited by name only, not opened: the Dirichlet–Chevalley–Hasse S-unit theorem; Baker–Győry effectivity for two-unknown S-unit equations.

## The classical problem and its status

The Skolem problem asks whether an integer linear recurrence u_n = Σ c_iλ_i^n has a zero. It is decidable for order ≤ 4 (Mignotte–Shorey–Tijdeman and Vereshchagin for real sequences; Bacik for all algebraic sequences: Bilu 2501.16290 Thms 1.4, 1.6). More generally it is decidable when there are at most three dominant roots at an infinite place, or at most two at some place (the MSTV class). Order 5 is open; the remaining hard shape has two pairs of complex conjugate dominant roots of equal modulus and one smaller root (2204.13417 App. A). Decidability of simple sequences follows from the Skolem conjecture plus p-adic Schanuel (2204.13417), and of all sequences from a strengthened Cramér conjecture (2607.15510). Order ≤ 4 lies in coRP (2507.11234).

## The fit tested

An earlier brainstorm claimed that the open rank-two completion cells over ℤ[1/p] and real quadratic O_K are "blocked on effective three-term S-unit decidability, the same barrier as Skolem at order 5", and asked for a reduction in either direction.

## Results

| # | Statement | Status |
|---|---|---|
| 0 | **The premise is wrong for ℤ[1/p] and real quadratic O_K.** Their unit fragment ELE(O) is decidable (rank-one gap lemma, rechecked). The S-unit barrier sits at unit rank ≥ 2 (ℤ[1/6], ℤ[1/pq], totally real cubic O_K) | rechecked (earlier package, Thms B, C) |
| 1 | **Structure theorem.** For every ring of S-integers O, every subset of (O^×)^k definable by an ELE(O) system is a finite union of cosets of *column-uniform* subgroups. Modulo torsion, such a subgroup is {x : every column of the exponent matrix of x lies in M} for a fixed lattice M ⊆ ℤ^k | proved modulo ESS Thm 1.1 |
| 2 | **No common exponents.** If λ, μ ∈ O^× are multiplicatively independent, the graph {(λ^n, μ^n) : n ∈ ℕ} is not ELE(O)-definable. So the orbit (λ_1^n, …, λ_k^n) of a recurrence whose roots generate a group of rank ≥ 2 is never ELE-definable | proved (from 1) |
| 3 | If the roots of a non-degenerate recurrence generate a group of rank ≤ 1, it has a dominant root at some place, so its zeros are computable | proved (Kronecker + Bilu Prop 1.3) |
| 4 | If K has a real place, every recurrence with roots in K has, after effective splitting into non-degenerate pieces, a dominant root. So Skolem restricted to roots in O^× is decidable for every O inside a field with a real place | proved (Bilu Prop 1.3) |
| 5 | **Separation.** For O = ℤ[1/6], or any totally real O of unit rank ≥ 2, Skolem restricted to roots in O^× is decidable, while ELE(O), and hence rank-two completion over O, contains three-unknown S-unit equations, whose decidability is, to our knowledge, open. The two barriers are different problems | proved (4 + earlier Thm C) |
| 6 | ELE₃(O), the ELE systems in which every linear equation has at most three terms, is decidable for every O. So in the unit fragment the effective/ineffective threshold is exactly four terms at unit rank ≥ 2 | proved modulo Baker–Győry (by name) |
| 7 | **Common upper bound.** An effective form of the Evertse–Schlickewei–Schmidt theorem (computable height bound for non-degenerate solutions) would decide ELE(O) for every O, and would also decide Skolem (folklore). This is the only known link between them | proved for ELE; Skolem part is folklore |
| 8 | No reduction is known in either direction between COMPL₂(ℤ[1/p]) and Skolem or Positivity. Every proved fragment of COMPL₂(ℤ[1/p]) avoids Skolem-type linking: the unit part by 2–3, exponent divisibility and order constraints because they concern one multiplicative generator, and SL₂(ℤ) product gates because they have bounded length. Positivity does not apply, since completion carries no order data | negative |

## The map

Both problems ask whether a finitely generated subgroup Γ ≤ (K^×)^N meets a linear hyperplane. This is the effective form of Laurent's theorem.

| terms in the equation | rank of Γ = 1 (Skolem, one exponent) | rank of Γ ≥ 2 (unit equations, several exponents) |
|---|---|---|
| ≤ 3 | decidable (MSTV) | decidable (Baker–Győry; Thm 6) |
| 4 | decidable (Bacik) | **open**: three-unknown S-unit equations (Thm C of the earlier package) |
| 5 | **open**: Skolem at order 5 | open |

The open completion cells at unit rank ≥ 2 sit in the cell (4 terms, rank ≥ 2). Skolem at order 5 sits in the cell (5 terms, rank 1). Neither cell is known to reduce to the other. Theorem 2 rules out the definitional route from Skolem into unit equations. Theorem 5 shows that the multiplicative data unit equations can see is Skolem-trivial in totally real rings.

## Verdict on the fit: fails

There is no reduction. The precise boundary has three parts:
(i) at unit rank one, the barrier for COMPL₂ is neither S-units nor Skolem; what remains are mixed order constraints such as (p^m − 2) | (p^n − 1), of Artin type, together with product gates;
(ii) at unit rank ≥ 2, the barrier is three-unknown S-unit equations: the same subspace-theorem ineffectivity as Skolem at order 5, but a different corner of it;
(iii) a common sufficient condition (Thm 7) is the only link.

## Prior art

The implication "effective subspace / effective S-unit equations ⇒ Skolem decidable" is folklore (recorded in AnnouncedSkolemAndPositivityStatementsConsistency, Prop. 4.1). Dominant-root decidability is classical (Bilu, Prop. 1.3). The vanishing-subsum decomposition in Theorem 1 is the standard route from Evertse–Schlickewei–Schmidt to Laurent's theorem. The column-uniform description of definable sets, and the separation (Thm 5), appear to be new as stated.

## Open questions

1. Does COMPL₂(ℤ[1/p]) define three-variable addition between free scalars? (Open question 2 of OrderRelationsAndClosedRoutesForSIntegerCompletion.) This, not Skolem, is the missing piece.
2. Is the existential theory of (ℤ, +) with atoms "Σ c_k p^{m_k} divides Σ d_l p^{n_l}" decidable?
3. Is there any natural problem that is Skolem-hard and contains a unit-equation problem of rank ≥ 2 as a fragment, so that the two corners of the table meet?
4. For totally complex O of unit rank ≥ 2, ELE(O) sees recurrences with complex dominant roots only through non-definable orbits (Thm 2). Does COMPL₂(O) for such O define common exponents through its product gates?

## Credits

Skolem, Mahler, Lech; Mignotte, Shorey, Tijdeman, Vereshchagin; Bacik; Bilu; Luca, Nieuwveld, Ouaknine, Purser, Worrell; Evertse, Schlickewei, Schmidt; Laurent; Baker, Győry; Kronecker; Dirichlet, Chevalley, Hasse.
