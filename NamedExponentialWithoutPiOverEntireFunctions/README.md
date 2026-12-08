# NamedExponentialWithoutPiOverEntireFunctions

**Status: written proof, not independently audited.** The integer definition is Laczkovich's (2003), re-verified here; everything else is elementary or uses earlier packages of this repository.

## Question

Over the ring O(C) of entire functions with the named function e^z (and z), but without the constant π: is the exponential family E = {(c, e^{cz})} Diophantine? Is there an explicit Diophantine definition of the integers? Does the two-variable Σ¹₁-completeness theorem hold for {z_1, z_2, e^{z_1}, e^{z_2}} without π?

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1.2 | Explicit Diophantine definition of Z in (O(C); z, e^z): x ∈ Z iff ∃t, y: e^t = 2, x ∈ Q, e^{xt} = y ∈ Q, where e^a = b for constants is (z − a) ∣ (e^z − b) and Q comes from the periods 2πiZ (Laczkovich's formula, transferred and re-verified) | PROVED |
| Thm 2.1 | H10 over O(C²) with z_1, z_2, e^{z_1}, e^{z_2} (no π) is Σ¹₁-complete | PROVED (from the zero-set criterion with the integer formula replaced) |
| 3.1 | With e^z named, e^{z/q} is rigid (v^q = e^z, v(0) = 1): rational exponents escape the earlier non-rigidity theorems, which work over C(z) | PROVED |
| Prop 3.2 | Witnesses of monomial type in e^z and further units never pin a coordinate that is transcendental over C(z, e^z); so they cannot define e^{cz} for any irrational c | PROVED |
| | Is E, or {(n, e^{nz}) : n ∈ N}, Diophantine over (O(C); z, e^z)? Is ±2πi Diophantine? One named exponential in two variables? Is Z Diophantine over (C; 2πiZ)? | OPEN |

## Why it matters

Undecidability of the named-exponential ring was known through Laczkovich's theorem used as a black box; here it gets an explicit four-line reduction. More important, the zero-set criterion for Σ¹₁-completeness only needs the integers to be Diophantine in the one-variable language, not in the field with the period predicate, so the missing constant π is not needed: {z_1, z_2, e^{z_1}, e^{z_2}} is already Σ¹₁-complete. The exponential family itself stays open even with e^z named; the only rigid witnesses gained are algebraic over C(z, e^z).

## Open questions

1. Is E, or the power family {(n, e^{nz})}, Diophantine over (O(C); z, e^z)?
2. Is {±2πi} Diophantine over (O(C); z, e^z)?
3. Is H10 over O(C²) with z_1, z_2 and only e^{z_2} Σ¹₁-complete?
4. Is Z Diophantine over (C; 2πiZ) (no exponential)?

## Credits

- M. Laczkovich, The removal of π from some undecidable problems involving elementary functions, Proc. Amer. Math. Soc. 131 (2003); formula as quoted by J. Kirby, A. Macintyre and A. Onshuus (arXiv 1101.4224); J. Kirby (arXiv 1407.1068).
- H. Pasten (arXiv 2406.12791); É. Borel; Davis, Putnam, Robinson, Matiyasevich; S. C. Kleene.
- Earlier packages of this repository: [ZeroSetCriterionForAnalyticCompleteness](../ZeroSetCriterionForAnalyticCompleteness/), [HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete](../HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete/), [ExponentialAndDoubleShiftRungsOverEntireFunctions](../ExponentialAndDoubleShiftRungsOverEntireFunctions/), [ExponentialsAndTorusFibresOverEntireFunctions](../ExponentialsAndTorusFibresOverEntireFunctions/).

See [Proof.md](Proof.md).
