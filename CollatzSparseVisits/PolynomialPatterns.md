# Prescribing Collatz components on an infinite polynomial family

Let $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ for odd $x$. Two positive integers are in the same component if their forward orbits meet, possibly at different times. Write $C(x)$ for this component. Membership in any component is unchanged by one step of $T$.

We use two results as inputs from Plasma AI, *Limit laws, the backward tree and orbit constraints for the Collatz map*. Its [invariant-set density result in Theorem B](https://github.com/plasma-ai/collatz/blob/356812b5f350b4c518d42897b2b8d17495ff7754/paper/parts/front_matter/introduction.tex) gives every component positive natural density. Its [polynomial sampling law](https://github.com/plasma-ai/collatz/blob/356812b5f350b4c518d42897b2b8d17495ff7754/paper/parts/p02_two_starts/polynomial_samples.tex) gives the limiting joint law of invariant indicators at fixed polynomials on any fixed arithmetic progression. We spell out the part of that law used below.

## 1. The construction

Fix any sequence of positive integer bounds $h_i$. Consider all nonconstant polynomials in countably many variables with coefficients in $\{0,1\}$, finite support and degree in $X_i$ at most $h_i$. For each polynomial let $j$ be its largest variable index and write it uniquely as

$$
P=U+V,\qquad U=\sum_{a=1}^{h_j}X_j^a U_a(X_1,\ldots,X_{j-1}),\qquad
V=P|_{X_j=0}.
$$

**Theorem.** Assign an arbitrary existing Collatz component $D_{j,U}$ to each pair $(j,U)$ with $U\ne0$. There are strictly increasing positive integers $x_1,x_2,\ldots$ such that, simultaneously for every polynomial above,

$$
 C(P(x_1,x_2,\ldots))=D_{j,U}.
$$

Each $x_j$ may be required to lie in any prescribed arithmetic progression of positive modulus and to exceed any finite bound depending on the previous choices. At each stage the construction has a set of choices of positive relative natural density in that progression.

Taking one component throughout puts **all finite sums of distinct monomials** on these generators in that component, provided the sum contains a nonconstant monomial and the individual degree bounds hold. With $h_i=1$ this includes every expression obtained by additions and multiplications using each generator at most once. Indeed disjoint sets of variables at a product prevent repeated monomials, and the summands at an addition have disjoint nonempty variable supports.

Taking separate choices for squarefree monomials gives another consequence. If any counterexample to Collatz exists, every assignment of two colors to the finite nonempty subsets of the positive integers can be realized by whether $\prod_{i\in F}x_i$ reaches 1. Choose the component of 1 for one color and a component missing 1 for the other. Conversely realizing even one failure gives a counterexample. The existence of the two components is the only additional hypothesis in this equivalence.

## 2. Two finite facts

Write $\Gamma=2^{\mathbb Z}3^{\mathbb Z}$.

**Support of the sampling law.** Consider finitely many nonconstant univariate integer polynomials with positive leading terms. Group those whose nonconstant parts agree up to a factor in $\Gamma$. Assign a component to each group. The probability that all values lie in their assigned components has a positive limit along any fixed progression.

To prove this consequence, use the indicators of the assigned components as marks in the polynomial law. In its first unit of time, each group starts together at zero and coalesces immediately, while different groups run independent Brownian motions. At each later integer threshold discard the lower degree terms and regroup by proportionality in $\Gamma$ of the retained parts. Within each group paths coalesce on contact. A polynomial ends at its degree. At the end each final block receives independent sampling from the natural joint law of the marks in that block, with the same draw within a block.

There is positive probability of no merger between different initial groups. Give each group a distinct bounded interval disjoint from the others. Require its position at time one to lie in the middle third of that interval, then require its free path to stay in the interval until its degree. The first event has positive Gaussian probability. The second has positive probability by Brownian survival in an interval over finite time. For instance, subdivide time into equal sufficiently short pieces. Uniformly over starting positions in the middle third, the probability of ending in that third is bounded below while the probability of exiting the interval is smaller, by reflection. Iterate the resulting positive bound. The finitely many independent free paths can meet all these requirements together. On this event the desired labels have probability equal to a finite product of positive component densities. This proves the support assertion.

**Separation after evaluation.** We maintain that any two distinct nonzero allowed polynomials in the chosen variables, now including the constant 1, have values with ratio outside $\Gamma$. Initially there is just 1. Assume the property through $j-1$ and regard two polynomials in the first $j$ variables as polynomials $A(t),B(t)$ after specializing the earlier variables.

If $A=\gamma B$ for $\gamma\in\Gamma$, their supports in $t$ agree by positivity. Comparing any nonzero coefficient and using the previous separation property gives equality of the corresponding formal coefficient polynomials and $\gamma=1$. Comparing the rest gives equality of the original polynomials. Thus for distinct originals a constant ratio is harmless. If the ratio varies, then for $1\le t\le X$ both values are positive integers of size $O((1+X)^{h_j})$, with a constant depending on the prefix. If the ratio is $2^a3^b$, the valuations of numerator and denominator give $|a|+|b|=O(\log(2X))$. Each possible ratio occurs at most $h_j$ times by the polynomial root bound. Hence at most $O(\log^2(2X))$ choices fail for this pair. There are only finitely many pairs at this stage, so the excluded set has relative density zero in every fixed progression.

## 3. Proof of the theorem

Fix a prefix satisfying separation. For each $P$ whose largest index is $j$, substitute this prefix and leave $X_j=t$. Two resulting nonconstant parts are proportional by a factor in $\Gamma$ exactly when their formal $U$ parts coincide, by the same coefficient comparison. Thus the assignments are constant on every group required by the support argument. That argument gives a positive relative density of successful choices. Removing the separation exceptions and any bounded initial interval preserves it.

Choose such a value of $x_j$ and continue. Each polynomial is settled once and for all at its largest index. No countable intersection of density-one sets is used. $\square$

The same proof works for any single finite mark whose requested colors have positive density under the sampling law. In particular the mark “passes through 5” has two positive masses by the cited Theorem B. That version permits arbitrary binary assignments to the pairs $(j,U)$ without assuming a counterexample.
