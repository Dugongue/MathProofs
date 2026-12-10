# Residue groups: when a derivation creates existential undecidability

**Status:** informal, not independently audited. Proofs are in `Proof.md`.

## The theorem

Let (F, ∂) be a differential field of characteristic 0 with constant field C_F. Let s be a coordinate, i.e. ∂s = 1. The **residue group**

 Res(F, s) = {n ∈ C_F : ∂y/y = n/s has a solution y ∈ F^×}

is a pe-definable additive subgroup of C_F containing Z.

- **Theorem A (transmission).** Th_∃+(C_F) ≤_m Th_∃+(F, ∂).
- **Theorem B (creation).** If the residue group is a ring R₀, then H10(R₀) ≤_m Th_∃+(F, ∂). So the existential theory is Σ⁰₁-hard when R₀ = Z or R₀ = Q (Q by Bhargava–Burungale, 2611.16130), and undecidable when R₀ = Z[1/S] (Koymans–Pagano, 2412.01768).
- **Boundary.** When the residue group is all of C_F, residues give nothing. This happens for differentially closed fields, transseries and Liouville-closed H-fields, and these are exactly the classical decidable differential fields.

So integrality of residues (monodromy integrality) is the differential form of the second key of ExistentialTransmissionTheorem (1b04a44).

## Residue groups computed

| (F, ∂) | constants | residue group | consequence |
|---|---|---|---|
| K(t), d/dt, any K of char 0 | K | Z (every coordinate) | Σ⁰₁-hard, no parameters |
| K((t)), d/dt | K | Z at s = t | Σ⁰₁-hard with t, although power-series ADE solvability is decidable (Denef–Lipshitz 1984) |
| Puiseux series over K | K | Q | Σ⁰₁-hard (needs Bhargava–Burungale) |
| K(t)^alg, d/dt | K^alg | Q (every coordinate) | Σ⁰₁-hard, no parameters, on an algebraically closed field |
| M(U), d/dz, U ⊆ C connected | C | Z at z − a, a ∈ U | Σ⁰₁-hard; for U = C, no parameters |
| germs C{t}[1/t] | C | Z at t | Σ⁰₁-hard |
| F_p(t), d/dt | F_p(t^p) | (not defined) | undecidable by transmission (Pheidas; Videla) |
| DCF₀ | C_F | C_F | decidable (Blum, Robinson) |
| transseries T | R | R | tame (Aschenbrenner–van den Dries–van der Hoeven, 1509.02588) |
| C^ω or C^∞ on an interval | R | {0} or R | residues give nothing; global ADE solvability on [0, 1] is still undecidable (Jaśkowski, Adler), by periodicity |
| (K(t), t ↦ qt) | K | q^Z (multiplicative) | pe-interprets (K, +, ×, q^Z): Σ⁰₁-hard over Q, decidable induced structure over R (van den Dries 1985); the difference field itself is open |

## Corollary table (prior results as special cases)

| Prior result | How it fits |
|---|---|
| Denef–Lipshitz, power series ADE solvability decidable (Math. Ann. 1984) | Proposition 2.2 contrast: residues need unbounded pole order, so K[[t]] has no integer residues and K((t)) does |
| Jaśkowski; Adler (global ADE solvability undecidable) | Proposition 3.1(d): a second creation mechanism, periodicity, so Theorem B is sufficient but not necessary |
| Blum / Robinson (DCF₀ decidable); van den Dries 1985 ((R, 2^Z) decidable); Aschenbrenner–van den Dries–van der Hoeven (transseries) | residue group equal to all constants, or rank-1 multiplicative: the boundary cases |
| Pheidas 1991 / Videla (H10 for F_q(t)) | Theorem A in characteristic p |
| Bhargava–Burungale (Z Diophantine in Q) | Theorem A when C_F = Q; Theorem B for Puiseux series and algebraic functions |
| ExistentialTransmissionTheorem (1b04a44), Theorems 1–2 and Proposition 3.1 | Theorem A is Theorem 1(a); Theorem B is creation with Key 2 supplied as Z itself; q-difference residues are the rank-1 regime |
| One-variable H10 decidability for C⁰, C^∞, C^ω function rings (HilbertTenthFunctionRingsAndProductSystemsIndex, deca3ea) | Proposition 3.1(d): in those rings the residue group is {0} or R, so the derivation route cannot create |

## New corollaries

- **(K(t)^alg, d/dt) has a Σ⁰₁-hard existential theory without parameters**, although the field is algebraically closed. The same holds for Puiseux series. Both use the residue group Q and Z Diophantine in Q (Bhargava–Burungale), so they are new.
- **(M(C), +, ×, d/dz) has a Σ⁰₁-hard existential theory without parameters.** Rubel's question without the derivative remains open.
- A uniform explanation of which differential fields are existentially decidable: integer or rational residues create undecidability; full residues are the decidable classical cases.

**Prior art (added 2026-12-10).** The C(t) row is a corollary of known work. Pheidas and Zahidi, *Undecidable existential theories of polynomial rings and function fields* (Comm. Algebra 27:10 (1999), 4993–5010), prove that the positive-existential theory of C(t) is undecidable in the ring language with a constant for t and a predicate for the set of derivatives. (We read only the abstract; the paper is paywalled.) That predicate is pe-definable from d/dt (x is a derivative ⇔ ∃y ∂y = x), and t is pe-definable up to an additive constant (∂s = 1) with t ↦ t + c an automorphism, so their result implies our C(t) row. For K(t) with other K, K((t)), K(t)^alg, Puiseux series and M(C) we found no statement in the literature, but the Pheidas–Zahidi method plausibly covers the K(t) and K((t)) cases. We claim novelty only for the residue-group formulation, the Q cases (algebraic closure of K(t), Puiseux series, which use Bhargava–Burungale) and the boundary analysis.

## Open questions

- Is Th_∃+(C(t), σ_q) decidable, for the q-difference field? Is Th_∃+(R(t), σ_q)? Here the residue group is rank-1 multiplicative.
- Is there a differential field with residue group equal to its constants whose existential theory is Σ⁰₁-hard by creation and not by transmission? Proposition 3.1(d) points to periodic solutions as the candidate mechanism.
- Does residue integrality explain the differential Rubel problem for holomorphic functions? In H(C) units have no zeros, so the residue route is closed.

## Credits

Denef and Lipshitz; Jaśkowski; Adler; Blum; A. Robinson; Aschenbrenner, van den Dries and van der Hoeven (1509.02588); van den Dries; Pheidas; Pheidas and Zahidi (Comm. Algebra 1999), prior art for the C(t) case; Videla; Rubel; Bhargava–Burungale (2611.16130); Koymans–Pagano (2412.01768); Matiyasevich–Robinson–Davis–Putnam.
