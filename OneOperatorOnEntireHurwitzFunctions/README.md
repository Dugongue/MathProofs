# One operator makes Diophantine solvability on entire Hurwitz functions analytically complete

Let
$$
E=\{f\ \text{entire on }\mathbb C\mid f^{(n)}(0)\in\mathbb Z\text{ for all }n\ge0\},
\qquad \delta f(X)=f'(3X).
$$
This operator preserves $E$ since its $n$th derivative at zero is $3^n f^{(n+1)}(0)$.

**Unconditional written theorem.** Solvability of existential systems of equations in $(E,+,\cdot,0,1,\delta)$ is $\Sigma^1_1$-complete under computable many-one reductions. A fixed finite system with one nonnegative integer input suffices. There are no named functions. Without the operator the positive existential sentences agree with those of $\mathbb Z$ by constant inclusion and evaluation at zero.

The proof uses the [positive existential evaluation ideal](../EntireHurwitzEvaluationIdeal/README.md). Its other ingredients are integer Diophantine representation and interpolation. Values are checked on a discrete subset of a single complex line.

## Definable operations

Write $X$ for the coordinate function. It is uniquely specified by $\delta X=1$ and $\delta(X^2)=6X$, since the first forces $X$ to be the coordinate plus an integer constant and the second forces that constant to vanish. Now the dilation $\sigma f(X)=f(3X)$ is given by
$$
\sigma f=\delta(Xf)-3X\delta f.
$$
Ordinary differentiation $g=f'$ is specified by $\sigma g=\delta f$ since $\sigma$ is injective.

For $f(0)=0$ we can introduce $S=\sin f$, $C=\cos f$ by
$$
S'=C f',\qquad C'=-S f',\qquad S(0)=0,\qquad C(0)=1.
$$
These conditions are existential equations by the evaluation ideal. The solution is unique by the power series recursion and belongs to $E$ by composition of integral exponential generating functions at zero constant term. Thus we can use $M=\cos X$ and tests of the form $\sin f\in ME$. We require $f(0)=0$ whenever we use this composition.

## Interpolation without losing integrality

Let $D$ consist of the simple zeros of $M$, the real numbers $m\pi/2$ for odd integers $m$. Congruence modulo $ME$ is exactly equality on $D$. Indeed an entire quotient by $M$ has integral derivative coefficients at zero if its numerator does, since $M(0)=1$.

Every assignment of real values on $D$ has an interpolant in $E$ vanishing at the origin. First take an entire interpolant $g$ with real Taylor coefficients. Explicitly enumerate $D$ by increasing absolute value and use the series of the prescribed values times
$$
\frac{M(X)}{M'(\xi)(X-\xi)}(X/\xi)^{k_\xi}.
$$
At the $j$th point $\xi$ choose the positive exponent large enough that the summand is bounded by $2^{-j}$ on $|X|\le|\xi|/2$. This gives locally uniform convergence and correct interpolation. Expand $g/M$ formally at zero, subtract a nearest integer from each derivative coefficient, and call the resulting series $h$. It is entire since those coefficients are bounded. Then $g-Mh$ has integer derivative coefficients and the prescribed values on $D$. Subtract its integer constant coefficient times $M$ to arrange vanishing at zero.

## A unit of measurement along one infinite orbit

All the following congruences are modulo $ME$ and thus stand for existential equations using additional quotients. Require
$$
\sin H\equiv0,\qquad H R\equiv1,\qquad
\sigma H\equiv H,\qquad 4X^2-H^2\equiv T^2 .
$$
Such data exist. Prescribe $H=\pi$ and $R=1/\pi$ on $D$, and use either real square root for $T$. The smallest absolute value in $D$ is $\pi/2$, so all required square roots are real. Dilation by three preserves $D$.

In every solution consider $\xi_j=3^j\pi/2$ for $j\ge0$. The first two congruences give a nonzero integer multiple of $\pi$ at $\xi_0$. The last bounds its absolute value by $\pi$ since all functions in $E$ are real on the real axis. Hence $H(\xi_0)=\pm\pi$, and the third congruence makes this same value persist throughout the orbit. For every function $F$ with $\sin F\equiv0$, all numbers
$$
F(\xi_j)/H(\xi_j)
$$
are therefore integers. They may be chosen freely in constructing a solution.

## Encoding an infinite branch

Choose a fixed uniformly recursive family of trees on finite sequences of nonnegative integers for which the [existence of an infinite branch is $\Sigma^1_1$-complete](https://etheses.whiterose.ac.uk/id/eprint/26051/1/DRAFT-MC.pdf#page=58). For the input $e$ let $P(e,a,b,\mathbf y)$ be a fixed integer polynomial whose solvability in integer witnesses $\mathbf y$ says exactly that $a,b$ code two nodes of the $e$th tree and the latter is an immediate successor of the former. This uses [MRDP](https://www.logicmatters.net/resources/pdfs/MRDP.pdf) and the four-square description of nonnegative integers. The predicate includes validity of the node codes.

Introduce $F,\mathbf Y$ and require their sines to vanish modulo $ME$. With $d$ the degree in the arguments other than $e$, impose
$$
H^d P(e,F/H,\sigma F/H,\mathbf Y/H)\equiv0.
$$
This is a polynomial congruence after formal homogenization. No ring inversion is used. Along the orbit $\xi_j$ it forces an infinite chain of successive nodes, since $\sigma F(\xi_j)=F(\xi_{j+1})$ and the common denominator is constant. Such a chain is an infinite branch, even if the first node has positive length because the tree is closed under prefixes.

Conversely take an infinite branch, with node codes $a_j$ at levels $j$ and chosen witnesses $\mathbf y_j$ for the steps. Each point $m\pi/2$ of $D$ has a unique index $j=v_3(|m|)$, and dilation by three increases that index by one. Use the previously prescribed $H=\pi$ on $D$ and prescribe
$$
F(m\pi/2)=\pi a_j,\qquad \mathbf Y(m\pi/2)=\pi\mathbf y_j .
$$
The interpolation lemma realizes all these functions in $E$, with zero constant terms as required. Every congruence holds on $D$ and hence in the ring. This proves hardness.

All auxiliary operations can be flattened by giving each intermediate expression a new variable. In particular the operator need only be applied to individual unknowns. The finite conjunction of equations can be made one equation by summing squares of the differences, since vanishing on the real axis forces each difference to vanish identically. Finally any candidate function is coded by its sequence of integer derivatives at zero, with entire convergence an arithmetical condition. Ring operations and $\delta$ are arithmetical on these codes, proving the $\Sigma^1_1$ upper bound.
