# TotalDiophantineSearchProblems

**Status: written proof, not independently audited.**

At the computability level the cost of Diophantine problems lies in deciding, and translating one Diophantine representation of a c.e. set into another is free (search). At the NP level, with NP = D (Yu, hexagon 2612.00279), translation has a cost, and it is exactly TFNP.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Every TFNP problem is equivalent, with a bijection of solutions, to "given x, find a box zero of a fixed polynomial U(x, ·)"; so PPAD, PPA, PPA_p, PPP, PWPP, PLS, CLS each have a complete problem given by one fixed polynomial | PROVED (from the parsimonious NP = D) |
| 2 | Translating witnesses between two polynomial-height representations of the same set is always in TFNP, and every TFNP problem arises, already for two representations of the set of all inputs | PROVED |
| 3 | For every NP set and every representation of it there is another representation of the same set with translation as hard as any given TFNP problem | PROVED |
| 4 | Two squares for primes: FP. Four squares: zero-error randomized polynomial time, FP not known. Thue/Dirichlet: FP | KNOWN |
| 5 | Chevalley–Warning: PPA_p-complete; constrained short integer solutions: PPP-complete; factoring: PPA ∩ PPP (randomized reductions) | KNOWN |
| 6 | Seed "Pell's equation sits in a TFNP class": false as stated (least solutions can need exponentially many bits); in compact representation it is in TFNP, class unknown | KILLED / OPEN |
| 7 | A fixed-shape (boundedly many unknowns) total Diophantine problem hard for PPP, PPA or PLS? | OPEN |

## Known versus new

Known and cited: Schoof (square roots of fixed numbers modulo p); Cornacchia; Rabin–Shallit; Pollack–Treviño; Papadimitriou (PPA, PPP); Göös–Kamath–Sotiraki–Zampetakis (Chevalley–Warning, PPA_p); Sotiraki–Zampetakis–Zirdelis (constrained SIS, PPP and PWPP); Jeřábek (factoring); Hallgren (Pell, quantum); Lagarias (exponentially long Pell solutions). Not found in the literature: items 1–3 in this form. They are short consequences of NP = D and may be regarded as folklore-level once NP = D is available.

## Weakest step

Item 1 with a bijection uses ParsimoniousDiophantineRepresentationsOfNP (unaudited; its uniqueness gadgets are re-derived in ParsimoniousDiophantineNPInBoundedArithmetic). Without the bijection, items 1–3 need only the witness-preserving form of NP = D.

## Open questions

- The TFNP class of Pell's equation in compact representation.
- A natural total Diophantine search problem with boundedly many unknowns that is hard for a standard TFNP class.
- Deterministic polynomial time for four squares (a proof of Lagrange's theorem in S¹₂ would give it, by Buss's witnessing theorem).

## Credits

R. Schoof; G. Cornacchia; M. O. Rabin, J. O. Shallit; P. Pollack, E. Treviño; C. Papadimitriou; M. Göös, P. Kamath, K. Sotiraki, M. Zampetakis; G. Zirdelis; E. Jeřábek; S. Hallgren; J. C. Lagarias; S. Buss; Yu (NP = D).

Files: Proof.md.
