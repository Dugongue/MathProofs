# Solvability of Manin bilinear systems versus tensor isomorphism: the exact reduction map

Written proof, not independently audited.

## 0. Setting

B: Z^m × Z^n → Z^p is a fixed nonzero bilinear map; QBLIN(B) is solvability of B-systems over Z (Manin's Conjecture 7.2 language), and BQBLIN_N(B) is solvability in the box [−N, N]. From the feasible Manin package (FeasibleManinBilinearSystems): there is N_B such that for every N ≥ N_B, BQBLIN_N(B) is NP-complete under deterministic Karp reductions; QBLIN(B) is Σ⁰₁-complete.

Tensor-isomorphism problems compared:
- TI_{F_q}: 3-tensor isomorphism over F_q (q fixed or in binary), in NP ∩ coAM (Grochow–Qiao, arXiv:1907.00309, Remark 3.4, by the graph-isomorphism protocol: GL_n(F_q) is uniformly samplable and its order is known).
- TI_Z: 3-tensor isomorphism over Z, decidable (Grunewald–Segal; integral points of a rational representation of a reductive group).
- TI_Z^{≤N}: integral isomorphism with all transformation entries in [−N, N] (bounded-height integral TI).

## 1. The reduction map

**Theorem 1.1.** For every fixed nonzero B and every N ≥ N_B:

(a) (PROVED, from KNOWN facts) If BQBLIN_N(B) ≤_T^p TI_{F_q} (polynomial-time Turing), then PH = Σ₂ᵖ. If BQBLIN_N(B) reduces to TI_{F_q} by a randomized many-one reduction with two-sided bounded error, then coNP ⊆ AM and PH = Σ₂ᵖ = AM.

(b) (trivial) TI_{F_q} ≤_m^p BQBLIN_N(B), since TI_{F_q} ∈ NP.

(c) (conditional on a companion result) BQBLIN_N(B) ≡_m^p TI_Z^{≤N'} for every fixed N' ≥ 1, if bounded-height integral TI is NP-complete for each fixed box (claimed in the companion package BoundedIntegralTensorIsomorphismIsNPComplete, written proof, not independently audited).

(d) (PROVED) There is no computable many-one or Turing reduction from QBLIN(B) to TI_Z, nor to TI over C or over any finite field; conversely each of these decidable problems many-one reduces to QBLIN(B).

*Proof.* (a) Turing: every set in NP ∩ coAM is low for Σ₂ᵖ (Schöning 1988). If SAT ≤_T^p TI_{F_q} (equivalent to the hypothesis, as BQBLIN_N(B) is NP-complete), then Σ₃ᵖ = Σ₂ᵖ^{SAT} ⊆ Σ₂ᵖ^{TI} = Σ₂ᵖ. Randomized many-one: the complement of SAT reduces to the complement of TI_{F_q}, which is in AM; AM is closed under bounded-error randomized many-one reductions (BP·AM = AM), so coNP ⊆ AM, and then PH = Σ₂ᵖ = AM by Boppana–Håstad–Zachos.
(b) NP-completeness of BQBLIN_N(B).
(c) Both are NP-complete under Karp reductions, given the companion claim.
(d) QBLIN(B) is undecidable and the targets are decidable; a computable reduction would decide QBLIN(B). Conversely a decidable set reduces to any set that is neither empty nor everything. ∎

**Reading.** The barrier in (a) is exactly the finite-group feature of TI_{F_q}: the coAM protocol needs a uniformly samplable group of known order acting on the instances. Once the group is infinite and the witness height is bounded (TI_Z^{≤N}), that structure is gone and the problem can be NP-complete, which is what (c) records. Without bounds, the integral problem is decidable and Manin's problem is not, so (d) is a computability barrier rather than a complexity one.

## 2. Bilinear systems whose solution sets are torsors

The contrast in (a) can be phrased inside the bilinear language. Call a family of B-systems over F_q *torsorial* if there is a polynomial-time map S ↦ (𝒢_S, x_S, y_S), where 𝒢_S is a finite matrix group acting linearly on a space containing x_S, y_S, such that: S is solvable iff y_S ∈ 𝒢_S·x_S (the solutions are then the elements of a coset of Stab(x_S)); 𝒢_S is uniformly samplable in expected polynomial time and its order is computable in polynomial time; and membership in 𝒢_S is decidable in polynomial time.

**Proposition 2.1 (PROVED; standard).** Solvability for a torsorial family is in NP ∩ coAM.

*Proof.* It is an orbit-equality problem for a samplable group with polynomial-time membership, and the Goldwasser–Sipser set-lower-bound protocol for the set {(y, g) : y in the orbit of one of the two points, g in Stab(y)} distinguishes size |𝒢| from 2|𝒢|, exactly as for graph isomorphism. ∎

TI_{F_q} written as a bilinear system (unknowns P, P', Q, Q', R with P P' = I, Q Q' = I and P A_k Qᵀ = Σ_l R_{kl} A'_l, which is bilinear after introducing the inverse matrices as unknowns) is torsorial. The feasible Manin systems S_φ are not: their solution sets are disjoint unions of #SAT(φ) free Aut(β)-orbits (feasible Manin, Proposition 3.4), so one Aut(β)-orbit per satisfying assignment. Theorem 1.1(a) says that, unless PH = Σ₂ᵖ, no polynomial-time map turns the second kind into the first.

## 3. The orbit-count template and orbit closures (KILLED as stated)

The feasible Manin package has exact orbit counts (#SAT orbits) but no exact parsimony on symmetric boxes. We checked whether this template yields a reduction from tensor orbit-closure intersection (TOCI, Lysikov–Walter) to TI. It does not, for a structural reason:

- TOCI is a problem over C (or over algebraically closed fields) for the action of SL × SL × SL; orbits are infinite and there are no finite orbit counts to transport.
- Over a finite field every orbit is finite, hence Zariski-closed in the F_q-points, so "orbit closure intersection" over F_q collapses to orbit equality; the closure phenomena live only over F̄_q, where again counts are infinite.

So the template carries no information about TOCI ⊆ TI, which remains OPEN. 

## 4. Self-check

- (a) uses only TI_{F_q} ∈ NP ∩ coAM, which Grochow–Qiao state for all five 3-way-array actions over finite fields.
- The randomized clause needs two-sided bounded error; one-sided would also do.
- (c) is conditional on a companion claim and is marked so.
- Weakest step: none internal; the content is a composition of known theorems with the feasible Manin NP-completeness. Proposition 2.1's hypotheses (iii) are what one must check for a given family.

## References

J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions, arXiv:1907.00309. U. Schöning, Graph isomorphism is in the low hierarchy, J. Comput. System Sci. 37 (1988). R. Boppana, J. Håstad, S. Zachos, Does co-NP have short interactive proofs?, Inform. Process. Lett. 25 (1987). S. Goldwasser, M. Sipser, Private coins versus public coins in interactive proof systems, STOC 1986. F. Grunewald, D. Segal, Some general algorithms I, Ann. of Math. 112 (1980). V. Lysikov, M. Walter, work introducing the tensor orbit closure intersection problem (TOCI). F. Manin, arXiv:2007.10632. Repository packages: FeasibleManinBilinearSystems, BoundedIntegralTensorIsomorphismIsNPComplete.
