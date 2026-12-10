# Exponential unit equations inside rank-two completion

Status: informal, not independently audited. Theorems A and B are proved in full (elementary). Theorem C is proved; its interpretation rests on the state of the art for S-unit equations, cited by name and not opened.

**Why a mathematician outside logic would care.** Take a partial matrix with entries in ℤ[1/p], or in the integers of a real quadratic field. Can it be completed to rank two? We show that this question contains, as a sub-problem, the classical problem of solving linear equations in S-units. That problem goes back to Siegel and Mahler, with effective results due to Baker and finiteness theorems due to Evertse, Schlickewei and Schmidt. Consequences:
- When the unit group has rank one, as for ℤ[1/p] and real quadratic fields, the embedded unit equations are decidable by a short product-formula argument.
- When the unit group has rank at least two, as for ℤ[1/6], a decision procedure for rank-two completion would solve S-unit equations in three unknowns. No such procedure is known.

## Setting

COMPL_2(O): a partial matrix over a commutative domain O containing a specified 2×2 identity block. Equivalently (Schur complement): find rows u_i ∈ O² and columns w_j ∈ O² with u_i·w_j = M_ij on the specified positions. A specified entry in an anchor column (or anchor row) pins one coordinate.

**ELE(O)**, exponential-linear unit equations: finite systems in unknowns ε_1, …, ε_N ranging over O^×, with constraints of three kinds:
- ε_iε_j = ε_k;
- ε_i = κ for a named unit κ;
- Σ_k c_kε_{i_k} = c_0 with c_k ∈ O, of any length.

ELE contains the label fragment's unit relations (LU of UnitCosetsAndRankTwoCompletion has only three-term linear unit relations). It also contains every S-unit equation b_1x_1 + ⋯ + b_rx_r = 1.

## Theorems

**Theorem A (embedding).** For every commutative domain O, ELE(O) ≤ COMPL_2(O) by a polynomial-time reduction, with entries in the constants of the system together with 0, ±1.

The gadgets: unit rows (0, ε), universe rows (1, a), and one column per step with a ⋅ b pattern 0, 1, c. They force b − a = cε. A product gadget uses one constant row (1,1).

**Theorem B (unit rank one).** Let O be a ring of S-integers of a number field with O^× of rank ≤ 1, i.e. |S| ≤ 2. This covers ℤ, ℤ[1/p], imaginary quadratic O_K, real quadratic O_K, and O_K[1/𝔭] for K imaginary quadratic. Then ELE(O) is decidable.

The key is a gap lemma. If Σ_{k∈J} b_kη^{n_k} = 0 and no proper nonempty subsum vanishes, then every gap between consecutive exponents is at most a computable B(b_1, …, b_r). The proof is two lines of the product formula. After this, each equation splits into finitely many guessed blocks with bounded exponent offsets, and the rest is a system of integer linear equations.

**Theorem C (unit rank at least two).** Let O be a ring of S-integers with unit rank ≥ 2 (for example ℤ[1/6], ℤ[1/pq], ℤ[√2, 1/p], rings of integers of totally real cubic fields). If COMPL_2(O) is decidable, then so is the following problem: given b_1, b_2, b_3 ∈ K^×, decide whether b_1x_1 + b_2x_2 + b_3x_3 = 1 has a solution in O^×.

For two unknowns this is decidable by Baker's method (effective, Győry). For three or more unknowns the known finiteness theorems for non-degenerate solutions (Evertse; van der Poorten–Schlickewei; Evertse–Schlickewei–Schmidt) are ineffective, and to our knowledge no decision procedure is known. All of this is cited by name, not opened.

**Corollary D (the S-integer cell splits by unit rank).**

| unit rank of O | examples | COMPL_2(O) |
|---|---|---|
| 0 | ℤ, imaginary quadratic O_K | decidable (earlier packages) |
| 1 | ℤ[1/p], real quadratic O_K | open; contains ELE(O), which is decidable (Thm B) |
| ≥ 2 | ℤ[1/6], ℤ[1/pq], most number rings | open; decidability would decide three-unknown S-unit equations (Thm C) |

**Consequence for the product read-out law.** The law predicts "decidable" for every ring of S-integers, because unit links do not encode the ring. At unit rank ≥ 2 that prediction contains an effectivity statement about S-unit equations that is currently out of reach. So necessity cannot be proved there by interface combinatorics alone. At unit rank one the embedded unit arithmetic is tame, so the open part is the interaction of units with SL_2-type product gates (see OrderRelationsAndClosedRoutesForSIntegerCompletion).

## Corollaries and relation to earlier results

| statement | source | relation |
|---|---|---|
| LU(O) ≤ COMPL_2(O) ≤ Exp(SL_2(O)) | ProductReadoutLawAndTheDecidableSide Thm 4.1 | Thm A raises the lower end from LU to ELE |
| LU(O) decidable for f.g. domains | UnitCosetsAndRankTwoCompletion Prop 4.1 | uses two-variable S-unit theorems; ELE needs many variables |
| ambient exponent equations over SL_2(ℤ[1/p]) undecidable | SIntegerBorelCell Thm 3(a) (Ganardi–Lohrey–Zetzsche) | ELE is the torus part of that ambient problem, and is decidable at rank 1 |
| vanishing subsums with bounded gaps | classical (vanishing-sum arguments in the style of van der Poorten and Evertse) | Thm B is the rank-one case, made effective by the product formula |

## Open questions

1. Is ELE(O) decidable for some O of unit rank 2 (e.g. ℤ[1/6])? This is equivalent to an effective theory of systems of {2,3}-unit equations with multiplicative relations.
2. Is COMPL_2(ℤ[1/p]) reducible to ELE plus SL_2(ℤ)-type rational constraints? The companion package shows that the constraint "X_21 is a power of p" is not rational in SL_2(ℤ).
3. Complexity of ELE(ℤ[1/p]): the gap bound is linear in the bit size, so NP membership is plausible.

## Credits

Siegel, Mahler, Baker, Győry, Evertse, van der Poorten, Schlickewei, Schmidt (S-unit equations); Dirichlet, Chevalley, Hasse (S-unit theorem); Presburger. Packages of this collection: ProductReadoutLawAndTheDecidableSide, UnitCosetsAndRankTwoCompletion, SIntegerBorelCell, RankTwoCompletionAndTheUnitsOfTheRing.
