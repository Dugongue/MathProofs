# Order relations and closed routes for rank-two completion over S-integers

Status: informal, not independently audited. Theorems 1, 2 and 4 are proved. Theorem 3 is proved modulo Lipshitz's decidability of the existential theory of (ℤ, +, |), cited by name and not opened. Theorem 4 uses standard facts on rational subsets, cited by name. The ℤ[1/p] and real quadratic cells remain **open**.

**Why a mathematician outside logic would care.** Over ℤ[1/p], completing a partial matrix to rank two can force a unit to be congruent to a prescribed residue modulo an unknown entry. This is a constraint on the multiplicative order of p modulo that entry. Through this, the problem expresses divisibility between exponents ((p^{2m} − 1) | (p^{2n} − 1) ⟺ m | n). It also expresses Artin-type order conditions, whose decidability is unclear. We also show that the two group-theoretic routes that settle the integer case cannot settle this one.

## Setting
COMPL_2(O) in vector form, as in ExponentialUnitEquationsInsideRankTwoCompletion §0: rows and columns in O², specified dot products, and anchor entries that pin coordinates. A *universe scalar* is the free coordinate a of a row (1, a). A *unit variable* is an unknown unit of ELE(O), carried by a unit row (0, ε).

## Theorems

**Theorem 1 (order gadget).** Let O be any commutative domain and κ, μ ∈ O constants. There is a fixed pattern of two rows and four columns, attached to a universe row R_a and to a unit row, whose solutions are exactly those with

  a·s = κν − μ for some s ∈ O,

where ν ranges over O^× and is the unit variable of the attached unit row (up to the constant sign −1). So "a divides κν − μ", i.e. "ν ≡ μ/κ modulo a" when a is prime to κ, is positive-primitive in COMPL_2(O). The unit ν can be reused in any number of the step and product gadgets of ExponentialUnitEquationsInsideRankTwoCompletion.

**Theorem 2 (divisibility of exponents).** Put θ = p² for O = ℤ[1/p], and θ = η² for O = O_K real quadratic with fundamental unit η. Then:
- for all m, n ∈ ℤ, m | n ⟺ (θ^m − 1) | (θ^n − 1) in O;
- consequently COMPL_2(O) pp-interprets (ℤ; +, |, 0, 1), with m ↦ θ^m and θ^ℤ = {δ² : δ ∈ O^×}.

**Theorem 3 (what the units give is still decidable at rank one).** For O as in Theorem 2:
- ∃Th(ℤ, +, |) ≤ COMPL_2(O);
- the combined fragment, ELE(O) together with divisibility constraints between exponents, is decidable (Lipshitz, by name).

So neither the unit equations nor the exponent arithmetic that COMPL_2(O) provably contains can produce undecidability.

**Theorem 4 (both group routes are closed).**
- (a) For every integer c ≠ 0 and every integer q ≥ 2, the set {X ∈ SL_2(ℤ) : X_21 ∈ ±c·q^ℕ} is not a rational subset of SL_2(ℤ). In the integral model of COMPL_2(ℤ[1/p]) (integer completion up to p-power rescaling of rows and columns, SIntegerBorelCell Thm 2), the transfer constraints are of exactly this form, with linked exponents. So Diekert–Elder's rational-constraint method, which decides the integer case, does not apply.
- (b) The S-arithmetic model reduces COMPL_2(ℤ[1/p]) to exponent equations over SL_2(ℤ[1/p]), and these are undecidable already over the subgroup BS(1, p²) (Ganardi–Lohrey–Zetzsche, as opened in SIntegerBorelCell Thm 3(a)).

A decision procedure must therefore use the specific shape of completion systems.

## What a decision procedure for COMPL_2(ℤ[1/p]) must handle (proved lower bounds)

| ingredient | pp in COMPL_2(ℤ[1/p]) | decidable alone |
|---|---|---|
| ELE: linear equations of any length in units, multiplicative relations | yes (companion package Thm A) | yes (companion package Thm B) |
| divisibility of exponents, ∃(ℤ, +, \|) | yes (Thm 2) | yes (Lipshitz) |
| order constraints a \| κν − μ with a a free scalar | yes (Thm 1) | trivially satisfiable alone; open in combination |
| mixed order constraints: a a sum of units, e.g. (p^m − 2) \| (p^n − 1) | yes (Thms 1 + A) | **unknown** (Artin-type orders) |
| SL_2(ℤ)-type product gates (free–free chains) | yes (as over ℤ) | yes over ℤ |

The Martínez-Ranero mechanism, which makes (O, +, |) undecidable at exactly these rings, needs units ≡ 1 modulo a free scalar (available here by Thm 1). It also needs addition and divisibility between free scalars, and we did not find these in COMPL_2. That is where a refutation of the law would have to come from.

## Prior art
- gcd(x^m − 1, x^n − 1) = x^{gcd(m,n)} − 1: classical.
- ∃Th(ℤ, +, |) decidable: Lipshitz (1978), Bel'tyukov (1976), by name.
- Rational subsets of free and virtually free groups: Benois (intersection), Anisimov–Seifert (f.g. subgroups are rational), restriction to finite-index subgroups (standard; see Bartholdi–Silva's survey), semilinearity in ℤ (Ginsburg–Spanier, Eilenberg–Schützenberger). Sanov's theorem (⟨T(2), L(2)⟩ is free). All by name.
- Exponent equations over BS(1, q) undecidable: Ganardi–Lohrey–Zetzsche arXiv 2002.03837 Thm 5.1, opened in SIntegerBorelCell.
- (O, +, |) undecidable iff O^× infinite: Martínez-Ranero arXiv 2611.05687, opened in HeisenbergFragmentLaw.

## Open
1. Decidability of mixed order constraints: existential sentences over (ℤ, +) with atoms "Σ_k c_kp^{m_k} divides Σ_l d_lp^{n_l}".
2. Can COMPL_2(ℤ[1/p]) pp-define three-variable addition between free scalars? Together with Thm 1 this is the missing piece for a Martínez-Ranero-type proof of undecidability.
3. A decision procedure for the full cell at unit rank one. It would combine Theorem B of the companion package with SL_2(ℤ) rational constraints, and with one non-rational constraint family, "X_21 ∈ d·p^ℕ with linked exponents".

## Credits
Lipshitz, Bel'tyukov; Benois, Anisimov, Seifert, Ginsburg, Spanier, Eilenberg, Schützenberger, Sanov; Diekert, Elder; Ganardi, Lohrey, Zetzsche; Martínez-Ranero. Packages of this collection: ExponentialUnitEquationsInsideRankTwoCompletion, SIntegerBorelCell, ProductReadoutLawAndTheDecidableSide, HeisenbergFragmentLaw.
