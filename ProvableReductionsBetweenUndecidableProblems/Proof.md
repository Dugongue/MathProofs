# Provable reductions between undecidable problems: proofs

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. See "Audit (2026-12-07)" in README.md.

## 0. Conventions

As in the companion package InstanceProfilesOfUndecidableProblems: EA = IΔ0 + exp; theories are c.e., sound and
contain EA; a problem is (P, σ) with σ a defining formula; K is the halting problem with σ_K(e) = ∃s Halt(e, s).
N_S(P, σ) = { x : S ⊢ ¬σ(x̄) }.

**Definition 1.** For problems (P, σ), (Q, τ) and a theory S, P ≤_m^S Q if there is an elementary function f with

    S ⊢ ∀x ( σ(x) ↔ τ(f(x)) ).

(f elementary is a convenience: S ⊇ EA then proves f total and computes its values. Any S-provably total f would
do.) The two implications are the *forward* and *backward halves*. (P, σ) is *S-provably Σ1-hard* if
K ≤ P by a true reduction whose backward half is S-provable, *S-provably Σ1-complete* if K ≤_m^S P.
Tier(P, σ) := { S : (P, σ) is S-provably Σ1-complete }, an upward closed family of theories.

**Lemma 2.** If (P, σ) is S-provably Σ1-hard then N_S(P, σ) ≠ ∅; in fact N_S(K) ⊆ f^{-1}(N_S(P, σ)).

*Proof.* The backward half gives S ⊢ ¬σ_K(x) → ¬σ(f(x)). N_S(K) contains a program that enters a trivial loop
(EA proves it never halts, by Δ0 induction on the step count). ∎

## 1. The tier is a property of the definition, not of the set

**Theorem 3.** Let T0 be a theory and σ'(e) := σ_K(e) ∨ ¬Con(T0), a Σ1 formula. Then σ' defines K, and for every
theory S the following are equivalent:
(i) (K, σ') is S-provably Σ1-hard; (ii) (K, σ') is S-provably Σ1-complete; (iii) S ⊢ Con(T0).

*Proof.* T0 is consistent, so σ' defines K. (iii) ⇒ (ii): S ⊢ σ' ↔ σ_K, and the identity is a reduction.
(ii) ⇒ (i) is trivial. (i) ⇒ (iii): by Lemma 2 there is y with S ⊢ ¬σ'(y), and ¬σ'(y) implies Con(T0). ∎

**Corollary 4.** (a) For T0 = S, (K, σ') is not S-provably Σ1-hard, although it is the halting set and is
(S + Con(S))-provably complete. (b) Along the progression EA_α (α < ε0) of the companion package, the definitions
σ_α := σ_K ∨ ¬Con(EA_α) have Tier(K, σ_α) = { S : S ⊢ Con(EA_α) }, strictly decreasing in α. (c) The same works for
any problem (P, σ) in place of (K, σ_K) that is EA-provably complete (put σ ∨ ¬Con(T0)). So "the least theory proving
Σ1-completeness" is not an invariant of the set P: one set has definitions in every tier { S : S ⊢ Con(T0) }.

*Proof.* (a) Gödel's second theorem. (b) EA_β ⊢ Con(EA_α) iff α < β, for β ≤ α by Gödel's second theorem and
EA_β ⊆ EA_α. (c) Same proof, with Lemma 2 for the hard direction. ∎

These definitions are artificial. A natural instance of the same phenomenon follows.

## 2. A natural separation: "solvable" versus "provably solvable"

For a theory T let H10_T be the problem whose instances are integer polynomials F and whose definition is

    τ_T(F) := Pr_T( ⌜∃y F(y) = 0⌝ ),

"T proves that F has an integer zero". Let σ(F) := ∃y F(y) = 0 (ordinary H10).

**Theorem 5.** Let T be a theory (sound, ⊇ EA).
(a) H10 and H10_T are the same set of polynomials.
(b) H10_T ≤_m^EA H10.
(c) If S is a sound theory and H10 ≤_m^S H10_T by any f, then S ⊢ Con(T). In particular H10 is not T-provably
reducible to H10_T, and H10_T is not T-provably Σ1-hard.
(d) The identity is an S-provable reduction H10 → H10_T if and only if S proves uniform Σ1-reflection for T,
RFN_Σ1(T): ∀ Σ1 sentences φ (Pr_T(φ) → True_Σ1(φ)).
(e) N_T(H10_T) = ∅, while N_T(H10) is infinite.

*Proof.* (a) Σ1-completeness of T and soundness. (b) τ_T is Σ1; by the MRDP theorem in EA (Gaifman–Dimitracopoulos)
there is an elementary F ↦ G_F with EA ⊢ τ_T(F) ↔ ∃z G_F(z) = 0. (e) T ⊢ ¬τ_T(F) gives T ⊢ Con(T), since
EA ⊢ ¬Pr_T(φ) → Con(T) for every φ. N_T(H10) contains y² + 1 and infinitely many other trivially unsolvable
equations. (c) S ⊢ σ(y² + 1) ↔ τ_T(f(y² + 1)) and S ⊢ ¬σ(y² + 1) give S ⊢ ¬τ_T(f(y² + 1)), hence S ⊢ Con(T). For S = T this contradicts Gödel's second theorem; and
"H10_T not T-provably Σ1-hard" follows from (e) and Lemma 2. (d) The forward half σ(F) → Pr_T(⌜σ(F)⌝) is formalised
Σ1-completeness, provable in EA. The backward half for all F is, by MRDP in EA (every Σ1 sentence is EA-provably
equivalent to σ(F) for an elementary F), equivalent over EA to RFN_Σ1(T). ∎

So the true Σ1 set "equations with an integer zero" carries two natural definitions, and the reduction between them
is provable in EA in one direction and needs at least Con(T) in the other: the strength needed to *see* that two
natural presentations of one undecidable problem are the same is unbounded (take T = EA_α, α < ε0, or beyond).
The same holds for every problem in the stock: replace H10 by "systems over C[z] / over Q / product systems that T
proves solvable".

**Open question 6.** For which S does some f (not the identity) give H10 ≤_m^S H10_T? Necessary: S ⊢ Con(T)
(Theorem 5(c)). Sufficient: S ⊢ RFN_Σ1(T) (Theorem 5(d)). RFN_Σ1(T) is strictly stronger than Con(T); we do not
know whether a cleverer f closes the gap.

## 3. Witness distortion, and a reduction that needs exponentiation

**Proposition 7 (witness-growth criterion).** Write σ = ∃w θ_P(x, w), σ_K = ∃v θ_K(x, v) with Δ0 matrices. If
K ≤_m^S P via f with S = IΔ0, then there is a polynomial p with, for every x ∈ K,

    t(x) ≤ p(x, w_min(f(x))) and w_min(f(x)) ≤ p(x, t(x)),

where t(x) is the least halting witness and w_min(y) the least witness for y. With S = EA the same holds with an
elementary function in place of p.

*Corrected (hypothesis for S = IΔ0):* Definition 1 takes f elementary and S ⊇ EA, which excludes IΔ0 (it does not prove exponentiation total). For S = IΔ0 the reduction f must be given by a Δ0 formula and be IΔ0-provably total, hence polynomially bounded; with that reading the proof below applies, and Proposition 8's reduction P ↦ S_P (code of S_{n−c} polynomial in c) satisfies it.

*Proof.* The halves are Π2 sentences ∀x∀v (θ_K(x, v) → ∃w θ_P(f(x), w)) and the symmetric one. Parikh's theorem
(IΔ0 ⊢ ∀u∃w δ with δ Δ0 implies a polynomial bound on some w) and its analogue for EA (the provably total functions
of EA are the elementary functions, and EA-provable Π2 sentences have elementary witness bounds) give the bounds. ∎

The criterion turns "which theory proves the reduction" into a measurable property of witnesses: a reduction whose
yes-witnesses grow exponentially is not IΔ0-provable; one whose witnesses grow faster than every elementary
function is not EA-provable.

**Proposition 8 (Denef's reduction separates IΔ0 from EA).** Let S_P be the Pell-torus system over Q̄[z] attached to
P ∈ Z[n_1, …, n_r] (companion package, Lemma 4; also ProductsOfPellToriOverPolynomialRings), and let
σ_{Q̄[z]} := "S has a solution in Q̄[z]" written as ∃W θ(S, W) with θ Δ0 (W contains the solution and the whole
verification trace). Then:
(a) EA proves both halves of P ↦ S_P.
(b) IΔ0 does not prove the forward half. In fact IΔ0 ⊬ ∀c σ_{Q̄[z]}(S_{n−c}), although every S_{n−c} is solvable.

*Proof.* (a) is Lemma 4 of the companion package. (b) If IΔ0 proved the forward half it would prove
∀c σ_{Q̄[z]}(S_{n−c}) (the hypothesis "n = c is a zero of n − c" is Δ0 and true). By Parikh's theorem there would be
a polynomial q with a witness W ≤ q(code of S_{n−c}) ≤ q'(c) for all c. But in any solution, (a_1, b_1) is a
Q̄[z]-point of the Pell torus, hence ±(a_m, b_m) with b_m(1) = m (Denef's lemma), and the last equation at z = 1
forces b_1(1) = c. So b_1 = ±b_c up to the sign convention, a polynomial of degree |c| − 1 with leading coefficient
of absolute value 2^{|c|−1}. Its code, and hence W, is ≥ 2^{|c|−1}, which is not ≤ q'(c) for large c. ∎

So for the Pell-torus encoding of H10 into polynomial rings the exact base theory is EA, with a proof that the
weaker IΔ0 does not suffice **for this reduction**. Whether IΔ0 proves MRDP itself is open (Wilkie: a positive
answer gives NP = co-NP). The analogous statement for Pell equations over Z (minimal solutions are exponential, so
IΔ0 does not prove that x² − dy² = 1 is always non-trivially solvable) is known from the study of Pell equations in
weak arithmetic (P. D'Aquino, 1990s); Proposition 8 is the same mechanism one level up.

## 4. Collapse of second-order tiers by conservativity

**Theorem 9.** Let (P, σ) be an arithmetical Σ1 problem and f an elementary function.
(a) The statement "f is a reduction K → P" is a Π2 sentence. Hence: if WKL0 (or RCA0) proves it, then IΣ1 and PRA
prove it; if ACA0 proves it, then PA proves it.
(b) For a problem whose natural definition σ is Σ¹₁ (a function-ring problem: "there is a continuous / C^k / entire
solution"), the backward half ∀x (σ(f(x)) → σ_K(x)) is Π¹₁. If WKL0 proves it, RCA0 proves it.
(c) The forward half in (b) is Π¹₂ and does not collapse in general; it collapses to RCA0 whenever the witness is
given by an explicit (computable) construction from the source witness, as in the Pell-torus reduction (integer
polynomial witnesses) and, as far as its statement shows, the Nash-witness reduction for function rings (not
re-checked line by line).

*Proof.* (a) Both halves are ∀∀(Δ0 → ∃Δ0). WKL0 is Π⁰₂-conservative over PRA (Friedman; Sieg), RCA0 is conservative
over IΣ1 for arithmetical sentences, IΣ1 is Π2-conservative over PRA (Parsons, Mints, Takeuti); ACA0 is
conservative over PA. (b) WKL0 is Π¹₁-conservative over RCA0 (Harrington). (c) If the witness is computed by a
total computable functional, RCA0 proves its existence by Δ⁰₁ comprehension. ∎

So the available tiers for arithmetical problems are governed by Π2 strength only: EA, then PRA = IΣ1 = RCA0 = WKL0,
then IΣ_n, then PA = ACA0, and so on. Compactness arguments (weak König's lemma) never raise the tier of a
reduction, and arithmetical comprehension never raises it above PA.

## 5. Where our problems sit

"Base" is the least theory in the list EA ⊂ PRA ⊂ PA ⊂ ZFC for which we can show (or must assume) provable
completeness of the canonical definition.

| Problem (canonical definition) | Provably complete in | Status |
|---|---|---|
| H10(Z) | EA (Gaifman–Dimitracopoulos); IΔ0 open (Wilkie: would give NP = co-NP) | KNOWN |
| H10(Q̄[z]), H10(C[z]) via Pell tori, r unknowns | EA; not via this reduction in IΔ0 (Prop. 8) | PROVED (backward half: argued, not formalised) |
| same, generic fibre dimension 11 | EA + Sun's 11-unknown theorem as a Π2 sentence | CONDITIONAL on EA ⊢ Sun |
| H_n, n ≥ n_U (straight-line form of a universal polynomial) | EA (introduce one unknown per product) | PROVED |
| H_n, n ≥ 99 | EA + Sun's statement about system (S) (a Π2 sentence) | CONDITIONAL |
| H10(Q) | EA + the Bhargava–Burungale definition of Z in Q (Π2: "every integer is in the set" is the Π2 half, "every rational in the set is an integer" the Π1 half) | CONDITIONAL, assuming Bhargava–Burungale (arXiv 2611.16130); EA-provability open |
| H10(O_K) | EA + "φ_K defines Z in O_K" (Π2) | OPEN; see Remark 10 |
| rings of functions on X, dim X ≥ 2 (Nash definition Σ1; continuous definition Σ¹₁) | backward half Π¹₁, so the tier is ≤ RCA0 iff ≤ WKL0 (Thm 9(b)) | OPEN |
| mapping degree sets of 8-manifolds | forward half: explicit realisation; backward half uses Mostow rigidity, Gromov's inequality, Sullivan's realisation; Π2 | OPEN; any proof in ACA0 gives PA (Thm 9(a)) |

**Remark 10 (fixed K versus all K).** For one fixed number field K the classical route to "Z is Diophantine in O_K"
uses an elliptic curve E/Q with rank E(K) = rank E(Q) > 0 (Poonen; Cornelissen–Pheidas–Zahidi; Shlapentokh). Once a
specific E is written down, the rank equality is certified by finite computations (points for the lower bound, a
Selmer group for the upper bound), and the rest of the argument is elementary algebra. So for each fixed K with a
certified E we expect EA-provable completeness; the uniform statement over all K (Koymans–Pagano,
Alpöge–Bhargava–Ho–Shnidman) is a different Π2 sentence whose base theory we have not analysed.

**Conjecture 11 (provable completeness).** Each problem of the stock, with its canonical definition, is
EA-provably Σ1-complete (for the conditional ones: provided the cited theorem is true). This is a special case of
H. Friedman's grand conjecture (every theorem of mainstream number theory with a finitary statement is provable in
EA). It is falsifiable through Proposition 7: exhibit, for one of our reductions, yes-instances whose target
witnesses are not elementarily related to the source witnesses; that kills EA-provability of that reduction (another
reduction would still have to be excluded).

## 6. Honest summary

- Proved: Lemma 2, Theorem 3, Corollary 4, Theorem 5, Propositions 7 and 8, Theorem 9 (the conservativity inputs
  are quoted).
- Open: Question 6; the base theory of the Bhargava–Burungale, Koymans–Pagano, Sun and degree-set reductions;
  Conjecture 11.
- Weakest step: Proposition 8 uses Lemma 4(a) of the companion package for EA-provability (argued, not formalised)
  and Denef's lemma (true, used only in the metatheory) for the lower bound; the lower bound itself is robust.
