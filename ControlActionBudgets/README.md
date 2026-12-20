# Action sets and derivative budgets in Witsenhausen's problem

Two informal proofs give leading costs for scalar Gaussian decentralized control. The first controller chooses a state $f(X)$ at quadratic cost and the second estimates that state from a noisy observation.

* [Finite action sets](FiniteActions.md) gives joint leading loss $A/M^2+B/N^2$ minimized over unrestricted optimal pairs. Here $M,N$ count the distinct action values available to the two controllers. A separate version quantizes the intermediate state. Under a product budget $MN\le L$, the optimal loss to first order is $2\min\sqrt{AB}/L$.
* [Average derivative budgets](DerivativeBudget.md) replaces the first restriction by an $L^s$ derivative budget $L$ under the input law. For $1<s<\infty$, $q=s/(s-1)$, the first term becomes $I_s^q/L^q$, where $I_s$ integrates the $1/q$ power of the conditional excess over each jump with the input density. The decoder term is unchanged.

The results allow joint optimization and do not assume uniqueness. They give variational formulas in terms of the unrestricted optimal pairs. They do not evaluate the benchmark constants numerically.
