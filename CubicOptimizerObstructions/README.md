# Cubic optimization and obstructions for real Grothendieck games

These six research notes address [Atlas problem 203](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They leave the exact real Grothendieck constant $K$ open.

By [Gaussian duality](https://arxiv.org/pdf/2610.10477), $I=1/K$ is the minimum scalar game value over odd Hermite multipliers $q_1=1$, $|q_j|\le1$. An exact linear mixture has averaged rounding correlation $H(t)=It$. Its existence is known, but this representation alone does not give the slope.

## The cubic calculation and its limitation

[The transverse cubic game](Opt11.md) evaluates a constrained game for every $0\le a\le1$. For a pair of tests $f,g$, let $X$ be the linear axis of their average. Write $R$ for the squared norm of the grade-three terms of $(f-g)/2$ involving $X$. Under $R=0$ the score $c_1-a c_3$ has a sharp transition at $2/3$, with $c_j$ the correlation coefficient at degree $j$. The maximum of $c_1$ at $c_3=0$ is approximately $0.563233524$ under this restriction.

[Strict endpoint separation](Separation11.md) shows that even near equality at the relevant supporting slope forces an endpoint correlation below $0.559$ in the limit. Every exact linear mixture needs more than $0.56$. Consequently there is an absolute $\delta>0$ such that any minimizing profile paired with any exact linear mixture must satisfy
$$
 \sup_{j\ge5,\ j\ {\rm odd}} |q_j| + a_*\,\mathbb E R\ge\delta .
$$
The proof gives no numerical value of $\delta$. The unrestricted optimization still allows the missing cubic terms, higher multipliers or both.

## Other restrictions on candidate optimizers

* [Endpoint atoms](Atom11.md) excludes a nonzero effective endpoint mass in a finite signed real noise representation, even with arbitrarily slow decay of the interior moments.
* [Positive noise tests](Dual11.md) gives regularity estimates for exact mixtures when combinations of shifted coefficients produce positive noise. It covers finite signed mixtures of interior real noise operators, including a linear rate under a noncancellation hypothesis.
* [Periodic profiles](Period11.md) proves a simultaneous sign-change bound and a winding constraint for periods with nonzero mean. For power-of-two periods with nonzero mean it excludes finite dependence on the odd inputs and gives a necessary approximation rate.
* [Rotational games](Slabs11.md) rules out equality on a fixed sphere for the identity vector assignment under polynomial moment assumptions at all orders. The proof uses the endpoint result and a tail argument for projections of sign boundaries.

## Checks

Run the [rational endpoint inequalities](separation11.py) and [numerical illustration of the cubic root](opt11.py) with Python 3.10 or later, with assertions enabled.

~~~sh
python separation11.py
python opt11.py
~~~

Both scripts use the standard library. The root calculation is illustrative. The analytic proofs have not been formally verified.
