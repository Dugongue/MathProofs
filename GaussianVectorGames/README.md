# Gaussian games for the real Grothendieck constant

The target is the unrestricted real Grothendieck constant $K$. These papers give partial results. They do not supply matching upper and lower bounds for $K$.

* [Exact vector games and a spectral gap criterion](RankExact.md). Normalized Gaussian projection optimizes a class of finite signed games at sufficiently large output rank. With a uniform spectral gap its error is exponentially small in rank. The paper relates existence of a gap at a scalar dual optimum to a linear bound on the nonlinear coefficients of rounding laws. For the noise operator it gives an exact vector-valued Borell inequality at every negative correlation in output ranks at least nine, and an explicit range starting at rank three.
* [Nonlinear graphs and noise mixtures](Primal.md). Opposite cubic graph thresholds cannot maximize games coming from finite signed sums of real noise operators, even with finitely many changes of coefficients. The result also treats certain continuous mixtures.
* [Necessary size of dual coefficients](UniversalDual.md). For a class of nonlinear best responses, the dual cannot decay arbitrarily fast, even if its coefficients have arbitrary signs and gaps.
* [A finite game with a cost in sign tests](GameValue.md). A finite game with at most $260d^{3/2}$ tests per side brackets $1/K$ within an interval of length $12/d$. The order of loss is sharp within the specified geometric construction.

The key distinction for the value problem is between evaluating a specified Gaussian operator at vector rank $d$ and minimizing over operators at scalar rank one. The first result leaves that minimization open. The threshold exclusions are conditional on the forms of the tests or multipliers, and the finite game gives a convergence rate.

[Exact arithmetic checks](checks.py) cover the radial identities and inequalities in the vector calculation and the cubic monotonicity calculation. Run with Python 3.10 or later with assertions enabled. The checks supplement the proofs and do not establish the unrestricted optimum.
