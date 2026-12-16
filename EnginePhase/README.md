# Priced decisions with infinitely many oscillations

The hidden $t$ ranges over the whole real line outside the poles of a nonconstant rational phase $R(t)$. Two coordinates are fixed by
$$S=\sin R(t),\qquad C=\cos R(t).$$
Use arbitrary polynomial comparisons in $t,S,C$ and other hidden reals, with further alternating real quantifiers. The [solver](Source.md) computes the exact minimum worst-case price of choosing an admissible answer, or detects that the full observation menu is insufficient.

Near a pole the unrestricted circle is an exact substitute for the actual rotating phase **for simultaneous sign attainability on a sufficiently small punctured side**. This includes equality predicates with moving targets such as $\sin(1/t)=t$. Density alone would not establish these equalities. The [proof](Proof.md) explains how to certify the substitution and handle the bounded regions between such tails.

This is a mathematical proof with executable checks. For earlier work on the linear phase case see [Isolating all the real roots of a mixed trigonometric-polynomial](https://www.sciencedirect.com/science/article/pii/S0747717123000640). We do not claim priority for deciding mixed trigonometric signs.

## Example

A test of cosine sign costs one. A test of sine sign costs three. Decide whether the sine admits a real square root at phase $1/t$.

```json
{"kind":"rational_phase","phase":[[1],[0,1]],"free":["t","S","C"],"prefix":[["exists","x"]],"legal":true,"questions":{"s":[[">=","S",0],3],"c":[[">=","C",0],1]},"accept":{"up":["=",["pow","x",2],"S"],"down":["<","S",0]},"budget":3}
```

The exact price is three. Even with positive cosine both sine signs occur. Changing the legal region to $3<1/t<31/10$ would make the positive answer free. To express this region polynomially one can use $t>0$, $3t<1$ and $31t>10$.

## Interface

Use Python 3.11 or later. Place [the listings](Source.md) with bivariate.py and expsigns.py from [EngineExponential](../EngineExponential/Source.md), [real_charts.py](../RealObservationCharts/RealCharts.md), [markov.py](../EngineMarkov/Source.md) and the [Engine](../EngineArithmetic/Source.md). Save the example as case.json and run `python phase_adapter.py < case.json`. Run `python test_phase.py` for the checks. The call `phase_adapter.install()` enables a Boolean portfolio atom stating that the budget suffices.

The phase lists numerator and denominator coefficients in ascending order as integers or fraction strings. They must be coprime and define a nonconstant rational function. The first three free names represent $t,S,C$ in order. Further free variables are shared hidden coordinates. The quantifier prefix applies separately to each formula. The legal formula restricts admissible inputs. Named questions give a formula and positive integral cost. Named answers give acceptance formulas. Prices add along a branch and the budget is a nonnegative integer. Formula syntax follows [the real sign adapter](../RealObservationCharts/RealCharts.md). Integer multiples of the same phase can be expressed through sine and cosine addition formulas. Independent unrelated phases are outside this contract.

Tests exercise both infinite tails, an interior pole, changing targets, the missing stereographic point, high-order contact, interval restrictions and a hidden sign with a quantified query. A numerical cross-check compared 1,443 samples away from zero with the exact sign sets. The algorithm itself uses rational arithmetic. It may require many subdivisions or a large sign tower.
