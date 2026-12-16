# Exact observations on a rational exponential curve

The hidden real coordinate $t$ may range over the entire real line. A second coordinate is tied to it by
$$Y=\exp(A(t)/B(t))$$
for a nonconstant rational function with rational coefficients. Poles are excluded. Additional hidden real coordinates, unbounded polynomial degrees and alternating ordinary real quantifiers are allowed. The Engine determines whether all inputs admit a uniform strategy, finds the least worst-case price and returns a decision tree.

This combines [real sign charts](../RealObservationCharts/RealCharts.md) with a sign algorithm on the exponential curve, including singularities, multiple zeros, shared zeros and both tails. The [proof](Proof.md) is mathematical. For related univariate Pfaffian and exponential decision procedures see Barbagallo, Jeronimo and Sabia, [Decision problem for a class of univariate Pfaffian functions](https://arxiv.org/abs/1905.10882). We make no claim to the first exponential decision procedure.

## A test around a pole

Put $Y=e^{1/t}$. For $t>0$, $Y-1$ has a real square root. For $t<0$ it is negative. Both alternatives occur, so price two is optimal with the single offered test.

```json
{"kind":"rational_exponential","exponent":[[1],[0,1]],"free":["t","Y"],"prefix":[["exists","x"]],"legal":true,"questions":{"right":[[">","t",0],2]},"accept":{"root":["=",["pow","x",2],["-","Y",1]],"negative":["<","Y",1]},"budget":2}
```

Use [the listings](Source.md) with [real_charts.py](../RealObservationCharts/RealCharts.md), [markov.py](../EngineMarkov/Source.md) and the [base Engine](../EngineArithmetic/Source.md). Save the example as case.json, run `python exp_adapter.py < case.json` and test with `python test_exponential.py`. Call `exp_adapter.install()` for the Boolean portfolio interface. A true answer means the budget suffices.

The numerator and denominator in exponent are coprime coefficient lists in ascending order, with integers or rational strings. The first two free variable names designate $t,Y$ in order. Any remaining free variables are shared unknown reals. The prefix binds further real variables in each formula separately. A required common witness within one formula must therefore be specified under the same quantifier in that formula.

Expressions use variable names, integers, prefix addition, subtraction, multiplication and pow with a nonnegative integral exponent. Formulas use comparisons $<,\le,=,\ne,\ge,>$ written with ordinary keyboard operators, Boolean constants and prefix and, or, not. See [the real syntax](../RealObservationCharts/RealCharts.md). Questions are named pairs of formula and positive integer price. Each named answer has an acceptance formula. An impossible prior region is vacuous.

Rational functions of $t,Y$ can be handled by clearing denominators with sign conditions. Commensurable exponential powers reduce to one generator by rescaling the exponent. This does not cover arbitrary independently nested exponentials or unrestricted real exponentiation.

Tests include high-order contact at zero, coincident factors, multiple poles, distinct algebraic exceptional points and a quantified game with a hidden sign. A separate decimal check compares 2,395 sampled sign vectors against the computed charts. Numerical samples are a regression check only. The sign algorithm and the decisions use exact rational arithmetic. Explicit sign sets, polynomial operations and adaptive refinement may be large.
