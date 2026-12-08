# Hilbert's tenth problem over Q^ab: a local–global transfer law

**Status: written proof, not independently audited.**

Q^ab = Q(μ_∞) is the maximal abelian extension of Q. Whether Hilbert's tenth problem H10(Q^ab) (parameter-free
existential sentences of the ring language) is decidable is open, and so is whether Q^ab is large. Q^ab is not PAC
(Frey), so the PAC decision procedure does not apply. This package identifies the local fields of Q^ab, isolates one
local–global hypothesis LGP_ab under which H10(Q^ab) reduces to local data, and shows that LGP_ab already implies two
recognised open problems (largeness of Q^ab, the smooth case of Lang's C_1 question for Q^ab).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | The henselizations of Q^ab at p are all isomorphic to A_p = Q̄ ∩ Q_p(μ_∞): residue field F̄_p, value group (1/(p−1))Z[1/p]; archimedean completions C | Proved (standard) |
| 2 | For primes p, ℓ with ℓ ∤ p(p−1), x^ℓ + p y^ℓ + p² z^ℓ = 0 has no Q^ab-point (e.g. x³ + 2y³ + 4z³ = 0) | Proved; same phenomenon as Frey and Clark, likely folklore |
| 3 | A geometrically integral variety over an abelian number field has smooth A_p-points for all p outside a computable finite set | Proved |
| 4 | The local theories H10(A_p) are uniformly computably enumerable; H10(Q^ab) is computably enumerable | Proved |
| 5 | Under LGP_ab (geometrically integral Q^ab-varieties with smooth points over every henselization have Q^ab-points): H10(Q^ab) ≤_T ⊕_p H10(A_p) by an explicit recursion | Conditional on LGP_ab |
| 6 | Under LGP_ab plus uniform existential decidability of the A_p (Kartas: Q_p^ab existentially decidable relative to the perfect hull of F_p((t)), used as cited): H10(Q^ab) decidable. Equivalently, an undecidability proof must refute LGP_ab or break local decidability | Conditional |
| 7 | LGP_ab implies: Q^ab is large; every smooth hypersurface of degree d in P^n, n ≥ d, has a Q^ab-point; Z is not Diophantine in Q^ab | Proved implications |

Main question (H10(Q^ab) decidable?): OPEN. Delivered: a reduction to one local–global hypothesis plus local data, and
the reverse information that this hypothesis is at least as strong as two known open problems.

## Open questions

1. Is LGP_ab true? A counterexample is a geometrically integral variety with points over every A_p but none over Q^ab.
   Genus-one curves over Q are the first test case (cd(Q^ab) = 1 removes genus zero and quadrics).
2. Are the existential theories of the A_p decidable uniformly in p, unconditionally?
3. Is H10(A_p) ≤_T H10(Q^ab), i.e. does the global field see its local fields existentially?
4. Does LGP_ab hold for all varieties defined over Q (as opposed to over Q^ab)?

## Credits

G. Frey (Q^ab is not PAC); P. L. Clark (abelian points on curves, arXiv math/0604263); K. Kartas (existential
decidability of Q_p^ab via tilting; Z^ab modulo primes, arXiv 2104.06741); J. Koenigsmann (conjectural axiomatisation
of Q_p^ab); F. Pop (large fields, totally S-adic numbers); A. Fehm (subfields of ample fields); L. Bary-Soroker and
A. Fehm (open problems on ample fields); S. Lang (C_1 fields); A. Prestel and P. Roquette (p-adically closed fields);
J.-P. Serre (cohomological dimension of Q^ab); M. Fried and M. Jarden (PAC decision procedure); K. Ribet (torsion over
Q^ab).

Full statements and proofs: [Proof.md](Proof.md).
