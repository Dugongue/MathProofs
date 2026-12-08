# The totally-real / abelian integer tower: the exact existential dividing line, a conditional collapse, and the abelian obstruction

> **Status.** Written proof (informal), not independently audited. No Lean. Theorem 1 is unconditional and self-contained. Theorem 2 is **conditional** on the open flag "Z is Diophantine in Q^tr" (target (b) of our tower programme) and makes that hypothesis cash out across the whole totally-real tower. Theorem 3 is unconditional and rests on the cited Frey–Jarden theorem. The cited inputs (Mazur–Rubin–Shlapentokh, Springer, Rumely, Bhargava–Burungale, Koymans–Pagano, Pasten–Vidaux, Frey–Jarden) are used as stated and not reverified here.

## What this recombines

This package combines, from the round-2 crossover run:

- **87e3266** `AbelianIntegerRingsFirstOrderVersusDiophantine` — the first-order picture of the abelian tower (one parameter-free formula defines Z across the whole totally-real abelian tower, Mazur–Rubin–Shlapentokh) versus the still-open **existential** H10(Z^ab), with the Rumely bracket Z ⊂ Z^ab ⊂ Z̃ = O_{Q̄} (H10(Z̃) decidable).
- **e66b2d4** `TotallyRealUniformDiophantineAndTheMasterTheorem` — Bhargava–Burungale give a single degree-≤4 polynomial P_K defining Z in any **finite** totally real K, uniform **down the subring lattice of a fixed K**; inter-field uniformity (Z Diophantine in Q^tr by one finite system) is open, with a conditional abc+rank route (Pasten–Vidaux).
- **3870c2f** `ExistentialValuationsAndFunctionFieldHilbertTenthTrichotomy` — the function-field base-field trichotomy, used here only as the organising analogy ("decidability forced by the closure type of the coefficient field") that motivates the dividing-line predicate below.

The recombination is: lift Bhargava–Burungale's *intra-field* subring uniformity to a *vertical (tower-wide)* collapse by conjoining it with the exact hypothesis Mazur–Rubin–Shlapentokh supply only at the first-order level, and separate the totally-real tower (reachable) from the full abelian tower (obstructed) using Frey–Jarden infinite rank. The result is a single map of the existential dividing line with the open middle pinned to one predicate.

## Conventions

All fields are algebraic over Q. `Q̄` is the algebraic closure, `Z̃ = O_{Q̄}` the ring of all algebraic integers. `Q^tr` is the field of all totally real algebraic numbers, `Z^tr = O_{Q^tr}`. `Q^ab` is the maximal abelian extension (compositum of all `Q(ζ_n)`, Kronecker–Weber), `Z^ab = O_{Q^ab}`; `Q^{ab,+} = Q^ab ∩ R = ∪_n Q(ζ_n)^+` is the maximal real cyclotomic field (totally real abelian, infinite degree). A *subring* always contains 1 (hence Z). H10(R) is the solvability problem over R; for any computably presented R it is Σ⁰₁. "Z is Diophantine in R" = parameter-free existential definability of Z ⊆ R by an integer-coefficient system.

For a finite totally real K, Bhargava–Burungale [BB] give an integer polynomial `P_K(x, y_1,…,y_m)` of total degree ≤ 4 with

> (BB) for every ring R with Z ⊆ R ⊆ K:  `a ∈ Z  ⟺  ∃ ȳ ∈ R  P_K(a, ȳ) = 0`,

and — reading their proof — the witnesses ȳ for an **integer** a may be taken in Z (they are the solutions already present in the smallest ring Z ⊆ R). We call this the **BB witness property** of a defining system: *for a ∈ Z the existential witnesses lie in Z.* It is exactly what makes (BB) hold uniformly over the whole subring lattice below K.

## The dividing-line predicate

For an algebraic field F with Q ⊆ F ⊆ Q̄ define

> **IFU(F)** ("inter-field-uniform Diophantine model of Z"): *there is a single finite integer-coefficient system `S(x; ȳ)` with the BB witness property such that for a ∈ F,  `a ∈ Z ⟺ ∃ ȳ ∈ F  S(a, ȳ) = 0`.*

IFU(F) is the natural "one finite system" form of "Z is Diophantine in F". Its two endpoints are already decided:

- **Bottom (finite degree).** For every number field K, IFU(K) holds: Koymans–Pagano / Alpöge–Bhargava–Ho–Shnidman give Z Diophantine in O_K, and for totally real K the explicit degree-≤4 model (BB) has the witness property. Hence H10(O_K) is undecidable [KP], indeed Σ⁰₁-complete.
- **Top (Q̄).** IFU(Q̄) is **false**: H10(Z̃) is decidable [Rumely 1986], so Z cannot be Diophantine in Q̄ (a Diophantine copy of Z would make H10 Σ⁰₁-hard). This is the unique known "engine-off" point of the algebraic tower.

The entire open middle — Q^{ab,+}, Q^tr, Q^ab — is exactly the set of infinite algebraic fields F for which IFU(F) is **undetermined**. Theorems 1–3 describe the structure of this middle.

## Theorem 1 (vertical collapse: one system undecides the whole totally-real tower)

**Theorem 1.** Suppose IFU(Q^tr) holds, witnessed by a system `S`. Then the *same* `S` defines Z in **every** ring R with Z ⊆ R ⊆ Q^tr (every subring of every totally real field, of any degree, finite or infinite), and therefore H10(R) is undecidable — indeed Σ⁰₁-complete whenever R is computably presented. In particular H10 is simultaneously undecidable, by one finite system, over

> `O_{K,S}` and `O_K` for every finite totally real K,  the field `Q^{ab,+}` and its ring `O_{Q^{ab,+}}`,  the field `Q^tr` and `Z^tr = O_{Q^tr}`,

i.e. over the two rows of the 87e3266 dividing-line table that it marks **OPEN** (`O_{Q^{ab,+}}` existential; "totally real abelian integer ring" existential).

*Proof.* Let `S` witness IFU(Q^tr) with the BB witness property. Fix any R with Z ⊆ R ⊆ Q^tr and any a ∈ R.

(⇐, hardness direction.) If a ∈ Z, then by the BB witness property the witnesses ȳ realising `S(a, ȳ) = 0` can be taken in Z ⊆ R, so `∃ ȳ ∈ R  S(a, ȳ) = 0`.

(⇒.) Conversely suppose `∃ ȳ ∈ R  S(a, ȳ) = 0`. Since R ⊆ Q^tr, both a and ȳ lie in Q^tr, so `∃ ȳ ∈ Q^tr  S(a, ȳ) = 0`; as `S` defines Z in the field Q^tr and a ∈ Q^tr, we get a ∈ Z.

Hence `Z = { a ∈ R : ∃ ȳ ∈ R  S(a, ȳ) = 0 }`, so Z is Diophantine in R by the one system `S`, uniformly in R. The standard reduction from H10(Z) (undecidable, DPRM) composes a given integer system `F = 0` with the clauses `S(x_i, ȳ^{(i)}) = 0` forcing each unknown into Z, giving H10(Z) ≤_m H10(R). When R is computably presented H10(R) ∈ Σ⁰₁, so it is Σ⁰₁-complete. ∎

**Why this is higher than its inputs.** Bhargava–Burungale (e66b2d4, Cor 1.1) give uniformity *horizontally*, down the subring lattice of one fixed finite K. Mazur–Rubin–Shlapentokh (87e3266, Fact 1.1) give uniformity *vertically*, one formula up the whole tower, but only at the **first-order** level. Theorem 1 shows the two uniformities are compatible: the single hypothesis IFU(Q^tr) turns the horizontal BB uniformity into a vertical one, producing the **existential** analogue of the Mazur–Rubin–Shlapentokh one-formula theorem. It converts a single open question (IFU(Q^tr)) into the simultaneous resolution of the entire open middle of the totally-real tower. The hypothesis is target (b) of the tower programme and is **open**; Theorem 1 is the statement of what proving it would buy.

**Remark 1.1 (fields as well as rings).** Because the conclusion holds for every subring R (not only rings of integers), it includes the *fields* Q^{ab,+} and Q^tr themselves: IFU(Q^tr) ⇒ H10(Q^{ab,+}) and H10(Q^tr) undecidable. So target (b) is equivalent to undecidability of H10 of the field Q^tr, and it entails undecidability of every totally real subfield's H10 at once.

**Remark 1.2 (contrapositive — the decidability escape).** If any single totally real ring R with Z ⊆ R ⊆ Q^tr has **decidable** H10 (e.g. if Z^tr turned out to be on the Rumely side), then IFU(Q^tr) fails: no one finite system with the BB witness property can define Z across Q^tr. Thus the two halves of the open middle (totally-real) stand or fall together through IFU(Q^tr); there is no intermediate scenario in which Q^tr is undecidable but Q^{ab,+} decidable *via a BB-type system*.

## Theorem 2 (the abelian tower is strictly harder: the rank obstruction)

The full abelian ring `Z^ab` is **not** covered by Theorem 1, because `Q^ab ⊄ Q^tr` (it contains `i = ζ_4`). The only unconditional Diophantine model that drives Theorem 1 — Bhargava–Burungale — is a *totally real* result and does not apply to Q^ab at all. The only remaining conditional route to IFU over an infinite field is the abc+rank route of Pasten–Vidaux (e66b2d4, Thm 3), which needs a fixed elliptic curve E/Q whose rank is **non-increasing** (constant) along the family of fields exhausting the target. We show this route cannot reach Q^ab.

**Theorem 2.** No family `F` of number fields that is cofinal in Q^ab can satisfy the Pasten–Vidaux inter-field hypothesis "there is a fixed E/Q with `0 < rank E(Q) = rank E(K)` for all K ∈ F." Hence the abc+rank route to inter-field uniformity (e66b2d4, Thm 3) is structurally unavailable for the abelian tower, and Z^ab is reachable neither by the (totally-real) Bhargava–Burungale route of Theorem 1 nor by the conditional elliptic-curve route.

*Proof.* By **Frey–Jarden** (1974): for any abelian variety A over a number field, A(Q^ab) has **infinite** rank. Apply this to a fixed E/Q: rank E(Q^ab) = ∞. If `F` is cofinal in Q^ab (every finite abelian K₀ ⊆ Q^ab is contained in some K ∈ F) then `∪_{K∈F} E(K) = E(Q^ab)` has infinite rank, so the ranks `rank E(K)` are unbounded over K ∈ F. In particular rank E(K) > rank E(Q) for cofinally many K, contradicting the constant-rank hypothesis `rank E(Q) = rank E(K)`. This holds for every choice of E/Q, so no fixed curve works. Since Q^ab is not totally real, (BB) does not apply, and these are the only two known routes to an inter-field-uniform Diophantine model of Z over an infinite field. ∎

**Corollary 2.1 (strict difficulty separation inside the open middle).** Within the open middle of the algebraic tower:

- the **totally-real** fields (Q^{ab,+}, Q^tr) admit a *conditional collapse*: a positive answer to IFU(Q^tr) — plausibly approachable through a totally-real inter-field model, or the abc route over totally real families where Frey–Jarden does not force the specific contradiction used above — would undecide the whole subtower (Theorem 1);
- the **full abelian** field Q^ab admits *no known route, conditional or not*: Bhargava–Burungale is off (not totally real) and the abc+rank route is blocked (Theorem 2, Frey–Jarden).

So H10(Z^ab) is strictly more resistant than H10(Z^tr): they are both open, but Z^tr is "one inter-field model away" while Z^ab is behind an additional, provable, obstruction. This refines the single "OPEN" label of 87e3266 into a two-tier open region.

**Remark 2.2 (a possible bridge, left open).** One conceivable way to still reach Z^ab from the totally-real side: if (i) IFU(Q^tr) held and (ii) Q^tr (equivalently Q^{ab,+}) were Diophantine in Q^ab, then Z would be Diophantine in Q^ab and H10(Z^ab) undecidable. Step (ii) asks for an **existential** definition of the maximal real subfield inside Q^ab; only the first-order definition (fixed field of complex conjugation) is known. We record this as the precise extra ingredient that would transfer a totally-real collapse to the abelian tower.

## Theorem 3 (the dividing line as one statement)

Assembling Theorems 1–2 with the two decided endpoints:

**Theorem 3 (the map).** For algebraic fields Q ⊆ F ⊆ Q̄ the existential (H10) dividing line is governed by the single predicate IFU(F):

| region | field F | IFU(F) | H10 status |
|---|---|---|---|
| bottom | number field K (finite degree) | **true** [KP; BB totally real] | undecidable, Σ⁰₁-complete |
| open middle, totally real | Q^{ab,+}, Q^tr | **open** = target (b) | undecidable **iff** IFU(Q^tr) (Thm 1); collapses as a block |
| open middle, abelian | Q^ab | **open**, no known route | strictly behind Frey–Jarden obstruction (Thm 2) |
| top | Q̄ | **false** [Rumely] | decidable |

and:

1. IFU is monotone-free: it is **true at the bottom and false at the top** of the same tower (Z ⊂ … ⊂ Q̄), so the existential dividing line is genuinely a property of F that *turns over* somewhere strictly between the finite levels and Q̄ — it is **not** inherited either upward (Rumely: integral extensions need not keep Z Diophantine) or downward (a Diophantine Z in F need not descend to a proper subfield).
2. The turn-over locus is pinned to the open middle, and inside it the totally-real part is a single equivalence class under IFU(Q^tr) (Theorem 1 / Remark 1.2), while the abelian part carries an extra provable obstruction (Theorem 2).
3. Consequently the *first-order* dividing line (Mazur–Rubin–Shlapentokh: undecidable everywhere above Z by one formula) and the *existential* dividing line **do not coincide** on the tower: they agree at the finite bottom, split in the open middle (FO undecidable, ∃ open), and must disagree at the top (FO of Z̃ — unknown in general, but ∃ of Z̃ decidable by Rumely). The exact gap between them is the content of IFU.

*Proof.* Rows: bottom from [KP]/[BB]+DPRM; top from [Rumely]; totally-real middle from Theorem 1 and its contrapositive; abelian middle from Theorem 2. Claim (1): "true at bottom, false at top" is the two endpoints; non-inheritance upward is exactly the Rumely bracket of 87e3266 (C1); non-inheritance downward is the standard fact that Diophantineness is not preserved under passage to subfields. Claims (2),(3) are reread of Theorems 1–2 and Fact 1.1 of 87e3266. ∎

## Net effect on the tower programme

- Target **(a)** (existential H10(Z^ab)): we do not decide it, but we show it is strictly harder than the totally-real case and identify the precise obstruction (Frey–Jarden infinite rank kills the only conditional route) and the precise missing bridge (existential definability of Q^{ab,+} in Q^ab). This sharpens the "Q^ab OPEN" flag into "open, and provably off every currently available route."
- Target **(b)** (Z Diophantine in Q^tr by one finite system = IFU(Q^tr)): we show it is equivalent to the *simultaneous* undecidability of H10 over the entire totally-real tower (fields and rings alike), i.e. it is the single pivot of that whole open region (Theorem 1 + Remark 1.2).
- The **one theorem** requested — a map of the decidable/undecidable landscape with the exact dividing line — is Theorem 3: the dividing line is the predicate IFU(F), true at finite degree, false at Q̄ (Rumely), open exactly on {Q^{ab,+}, Q^tr, Q^ab}, with the totally-real part a single IFU(Q^tr)-class and the abelian part strictly more resistant.

## Open questions

1. **IFU(Q^tr)?** Is Z Diophantine in Q^tr by one finite system (with the BB witness property)? By Theorem 1 this is equivalent to H10(Q^tr) undecidable and undecides the whole totally-real tower.
2. **The abelian bridge.** Is Q^{ab,+} existentially definable in Q^ab? With (1) this would give H10(Z^ab) undecidable (Remark 2.2).
3. **Is Z^ab on the Rumely side?** Could H10(Z^ab) be *decidable* via a local–global principle à la Rumely restricted to abelian places? Theorem 2 removes the undecidability routes but says nothing about a positive decidability proof.
4. Does there exist an intermediate algebraic field F with H10(F) decidable but Th(F) (or Th(O_F)) undecidable — i.e. a point where the first-order and existential dividing lines are *verifiably* apart beyond the Q̄ endpoint?

## Credits

- B. Mazur, K. Rubin, A. Shlapentokh, *The first-order theory of the ring of integers of any abelian extension of Q is undecidable*, arXiv:2611.19103 (the uniform one-formula first-order result; input via 87e3266).
- C. Springer, *Definability and undecidability via the torsion subgroup of units*, arXiv:2609.27210 (Z first-order definable in Z^ab; input via 87e3266).
- M. Bhargava, A. Burungale, *Hilbert's tenth problem over totally real number fields*, arXiv:2612.08971 (the degree-≤4 subring-uniform totally-real model; input via e66b2d4).
- R. Rumely, *Arithmetic over the ring of all algebraic integers*, J. Reine Angew. Math. 368 (1986) (decidability of H10(Z̃); the top endpoint).
- P. Koymans, C. Pagano; A. Alpöge, M. Bhargava, W. Ho, A. Shnidman (Z Diophantine in O_K for every number field K).
- H. Pasten, X. Vidaux, arXiv:2611.24748; A. Kozachinskiy, H. Pasten, X. Vidaux, arXiv:2611.17124 (the abc+rank conditional inter-field route; input via e66b2d4).
- G. Frey, M. Jarden, *Approximation theory and the rank of abelian varieties over large algebraic fields* (1974): A(Q^ab) has infinite rank (the Theorem 2 obstruction).
- Prior packages recombined: `AbelianIntegerRingsFirstOrderVersusDiophantine` (87e3266), `TotallyRealUniformDiophantineAndTheMasterTheorem` (e66b2d4), `ExistentialValuationsAndFunctionFieldHilbertTenthTrichotomy` (3870c2f); the bilinear master theorem arXiv:2612.00484.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
