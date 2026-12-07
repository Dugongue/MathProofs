# Provable reductions between undecidable problems

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. See "Audit (2026-12-07)" in README.md.

Many undecidable problems in this repository are Σ1-complete, so as sets they are all computably isomorphic to the
halting set. This folder asks whether they differ in how much logic is needed to **prove** that they are complete:
P ≤_m^S Q means there is a reduction whose correctness the theory S proves. The tier of a problem is the family of
theories that prove its Σ1-completeness. The stock: Hilbert's tenth problem over Z, Q̄[z], C[z], Q (assuming
Bhargava–Burungale, arXiv 2611.16130), O_K, product-count fragments H_n, function rings, mapping degree sets.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 3 | The tier is a property of the defining formula, not of the set: σ_K ∨ ¬Con(T0) defines the halting set, and it is S-provably complete iff S-provably hard iff S ⊢ Con(T0) | PROVED |
| Cor 4 | One set has definitions in every tier { S : S ⊢ Con(EA_α) }, α < ε0; "the least theory proving Σ1-completeness" is not an invariant of sets | PROVED |
| Thm 5 | Natural separation: H10 ("F has an integer zero") and H10_T ("T proves F has an integer zero") are the same set; H10_T ≤ H10 provably in EA; any S proving H10 ≤ H10_T proves Con(T); the identity works exactly when S proves uniform Σ1-reflection for T | PROVED |
| Q 6 | Least S with H10 ≤_m^S H10_T by some reduction: between Con(T) and RFN_Σ1(T) | OPEN |
| Prop 7 | Witness-growth criterion: an IΔ0-provable (EA-provable) reduction distorts witnesses at most polynomially (elementarily) | PROVED (Parikh; EA analogue) |
| Prop 8 | Denef's Pell-torus reduction of H10(Z) to H10 over Q̄[z] is provable in EA and not in IΔ0; IΔ0 cannot even prove that all the systems S_{n−c} are solvable | PROVED (the EA upper bound argued, not formalised) |
| Thm 9 | Conservativity collapse: reductions provable in WKL0 or RCA0 are provable in PRA; in ACA0, in PA; Π¹₁ backward halves of function-ring reductions collapse from WKL0 to RCA0 | PROVED from quoted conservation theorems |
| §5 | Placement table for the stock (EA known for H10(Z); EA for the polynomial-ring encoding; conditional or open for the rest) | mixed, see table |
| Conj 11 | Every problem of the stock is EA-provably complete (a special case of Friedman's grand conjecture), falsifiable by Prop 7 | CONJECTURE |

## The strongest new statement

"Is F solvable?" and "Does T prove F solvable?" define the same undecidable set, but only a theory that proves Con(T)
can prove any many-one reduction from the first to the second (Theorem 5), and the identity needs exactly uniform
Σ1-reflection. Among the problems of the stock themselves we found no separation: the only obstruction we could make
rigorous is witness growth (Prop 7), and it separates only very weak theories (IΔ0 from EA, Prop 8).

## Known vs new

Known: MRDP in IΔ0 + exp (Gaifman–Dimitracopoulos 1982); Wilkie's remark on IΔ0; Parikh's theorem; conservativity
of WKL0 over PRA (Friedman, Sieg) and over RCA0 for Π¹₁ (Harrington), of ACA0 over PA, of IΣ1 over PRA for Π2
(Parsons, Mints, Takeuti); Pell equations in weak arithmetic (D'Aquino); Friedman's grand conjecture (1999). New
here, as far as our search went: the definitions of provable hardness and completeness tiers for these problems,
Theorem 3 in this form, the H10 versus H10_T separation, the witness-growth criterion as a tier test, and
Proposition 8.

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

| Statement | Verdict | Literature |
|---|---|---|
| Lemma 2 | VERIFIED | — |
| Thm 3, Cor 4 | VERIFIED-MODULO [Gödel II] | KNOWN in spirit (Feferman 1960: intensionality of consistency/provability statements); this form NOT-FOUND |
| Thm 5 (a), (b), (c), (e) | VERIFIED-MODULO [Gödel II; MRDP in EA, Gaifman–Dimitracopoulos] | KNOWN in spirit |
| Thm 5 (d) | VERIFIED-MODULO [uniform formalised MRDP for the Σ1 truth predicate; EA proves its partial-truth biconditionals] | KNOWN in spirit (Kreisel–Lévy on reflection) |
| Q 6 | OPEN (not settled in audit) | — |
| Prop 7 | GAP-REPAIRED: for S = IΔ0 the reduction must be Δ0-definable and polynomially bounded (Definition 1 assumed S ⊇ EA) | Parikh (CLASSICAL) |
| Prop 8 | VERIFIED (re-derived: leading coefficient of b_c is 2^{c−1}) | FOLKLORE-LIKELY (D'Aquino's Pell mechanism) |
| Thm 9 | VERIFIED-MODULO-UNREAD [Friedman/Sieg, Parsons–Mints–Takeuti, Harrington, ACA0/PA conservativity] | CLASSICAL inputs |
| §5 table | as labelled; open rows unchanged | — |
| Conj 11 | CONJECTURE | — |

## Open questions

1. Question 6 (gap between Con(T) and RFN_Σ1(T)).
2. Is the Bhargava–Burungale definition of Z in Q provable in EA? In PA? Same for Sun's system and for the uniform
   Koymans–Pagano theorem.
3. Is the backward half of the degree-set reductions (which uses Mostow rigidity) provable in ACA0, hence in PA?
4. Is there a natural problem in the stock that is not EA-provably complete? (Conjecture 11 says no.)

## Credits

H. Gaifman and C. Dimitracopoulos; A. Wilkie; R. Parikh; H. Friedman; W. Sieg; L. Harrington; C. Parsons; G. Mints;
G. Takeuti; P. D'Aquino; K. Gödel; J. Denef; Z.-W. Sun; M. Bhargava and A. Burungale; P. Koymans and C. Pagano;
L. Alpöge, M. Bhargava, W. Ho, A. Shnidman; B. Poonen; G. Cornelissen, T. Pheidas, K. Zahidi; A. Shlapentokh;
G. D. Mostow; M. Gromov; D. Sullivan; Y. Matiyasevich, J. Robinson, M. Davis, H. Putnam.
