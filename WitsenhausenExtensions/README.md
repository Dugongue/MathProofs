# Witsenhausen control beyond Gaussian sources

**Research manuscripts · 15 December 2026.** The central question in [Witsenhausen's counterexample](https://doi.org/10.1137/0306011) is to find two globally optimal control laws with different information at each stage. Write $X$ for the source and $V$ for independent standard Gaussian noise. The first controller moves the state to $f(X)$. The second observes $f(X)+V$ and subtracts $g(f(X)+V)$. We minimize

$$
 J(f,g)=\mathbb E\left[k(f(X)-X)^2+(f(X)-g(f(X)+V))^2\right].
$$

The notation uses $k$ for the effort coefficient. In the convention with $k_0^2$ multiplying squared effort the benchmark $k_0=0.2$ means $k=1/25$. The two controls in the subtraction convention are $f(x)-x$ and $g(y)$.

## Finding and selecting policies

* [Arbitrary source laws](WPriors.md) gives a value computation, a convergent selection and finite lists covering all optima. The source can have atoms or infinite variance. The exact value has a sharp uniform continuity estimate in bounded Lipschitz distance. The proof also gives a two-point source transition.
* [Certification and smooth mixtures](WCertification.md) uses two scalar value evaluations to test whether a ball contains every optimizer. It proves a quantitative form of generic uniqueness and constructs a smooth Gaussian mixture where the optimal action changes discontinuously.
* [Random perturbations](WRandom.md) gives almost sure uniqueness and a finite procedure that succeeds with prescribed high probability for a family of analytic, strongly log-concave perturbations of Gaussian sources. The probability describes the choice of source law.
* [Changing the effort weight](WWeight.md) studies what happens when the source law is held fixed.

## Formulas and computation

* [Analytic obstructions](WRepresentation.md) studies the full region below the linear threshold in [Lu and Li, version 2](https://arxiv.org/abs/2610.25853v2). The results concern both controllers, including local exclusions for solutions of linear differential equations with polynomial coefficients and the number of complex poles of the posterior estimate counted by residue.
* [Effective separation](WSeparation.md) develops finite tests for restricted policy classes.
* [Gaussian benchmark](WBenchmark.md) gives a rational upper certificate of **0.166922310114** for standard deviation 5 and weight $1/25$. It evaluates one explicit pair with both tails included.
* [Finite observations](WDiscrete.md) proves a complexity bound in terms of the overlap graph, derives an exact family of values and counts, and checks the result with the Universal Engine.

## What remains unresolved

A prescribed limiting pair answers the optimization question in the sense of a convergent representation. The construction controls cost to prescribed precision. It also controls the action error along each true optimal path, but a finite list can contain additional entries. For the unperturbed nonlinear Gaussian family, these results do not establish uniqueness or a general stopping rule for action error to a selected optimizer. The discontinuities proved for other source laws do not decide this case.

The exclusions for specific formula classes leave room for more general analytic representations. There is no matching benchmark lower certificate here. The finite example concerns a restricted model. General discrete hardness and network variants with external communication are separate issues.

The mathematical arguments are supplied for independent review. The executable checks in the notes cover specified computations and examples. They do not formally verify the general theorems.
