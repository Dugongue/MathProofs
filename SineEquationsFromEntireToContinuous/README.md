# One real variable and sine suffice for analytically complete equations from entire to continuous functions

Let $\mathcal E$ be the ring of restrictions to $\mathbb R$ of entire functions real on the real axis. Let $R$ be any ring with
$$
\mathcal E\subseteq R\subseteq C(\mathbb R,\mathbb R)
$$
closed under $f\mapsto\sin f$. Name just the coordinate $X(x)=x$ besides the ring operations and this unary operation.

**Unconditional written theorem.** There is one fixed equation, with integer input $e$, whose solvability in every such $R$ is equivalent to membership in the same $\Sigma^1_1$-complete set. In particular the existential equation problems for $\mathcal E$, real analytic functions, smooth functions and continuous functions on $\mathbb R$ are all $\Sigma^1_1$-complete. Sine need only be applied to individual unknowns, with no nesting. The coordinate is essential to this method. Without it, evaluation and constant inclusion identify solvability with solvability over the real numbers with sine.

The result combines the [one-variable sampling problem](../DifferentialEquationsOnEntireHurwitzFunctions/README.md) with the [function-ring sandwich question](https://hexagonmath.org/pdf/2612.00860v1#page=83). Here continuity alone enforces the constraints between samples, and every positive instance has entire witnesses.

## Sampling integers

A constant function $P=\pi$ is specified by
$$
\sin P=0,\qquad (P-3)(4-P)U^2=1.
$$
Indeed every real value lies strictly between three and four and is a zero of sine. The constant witnesses exist in $\mathcal E$.

Use congruences modulo $M=\sin X$, each meaning an equation with an auxiliary quotient. In any $R$ this enforces equality at every $t_n=n\pi$, $n\in\mathbb Z$. For functions in $\mathcal E$ equality at these points suffices for the congruence since the complex zeros of $M$ are precisely those simple zeros.

To represent an arbitrary integer sequence $a_n$, require $\sin A\equiv0$ and read $A(t_n)=\pi a_n$. Every sequence admits an entire interpolant real on the line. For example, enumerate the nonzero nodes by increasing absolute value and use the cardinal functions
$$
\frac{\sin X}{\cos(t_n)(X-t_n)}(X/t_n)^{m_n}.
$$
At the $j$th enumerated node choose $m_n>0$ large enough that after multiplication by the desired value the term is bounded by $2^{-j}$ on $|X|\le |t_n|/2$. Add the value at zero times $\sin X/X$. This gives a locally uniformly convergent interpolating series.

The index $n$ itself is represented by $X$. Every fixed computably enumerable relation on integer sequences can be imposed at each node by [MRDP](https://www.logicmatters.net/resources/pdfs/MRDP.pdf), representing integer witnesses in the same manner and clearing denominators $P$ in the representing polynomial. In constructing solutions every witness sequence is interpolated independently. Relations conditional on parity or nonnegative index are included because the tests on the integer index are recursive.

## Enforcing equality of alternate adjacent samples

For $s=0,1$ put
$$
u_s=(-1)^s\sin X,\qquad B_s=\frac12-\frac{u_s}{3}+\frac{u_s^2}{3}.
$$
On every interval $[t_n,t_{n+1}]$ with $n\equiv s\bmod 2$ we have $0\le u_s\le1$ and $B_s\le1/2$. On each intervening interval $B_s$ reaches $7/6$ at its center. Everywhere on the real axis $B_s\ge5/12$.

Suppose a sequence is represented by $F$. Impose
$$
B_s^2-(\sin F)^2=V^2+W^2.
$$
On the selected intervals $|\sin F|\le1/2$, so the two endpoint values of $F$ must be identical by continuity. Two distinct multiples of $\pi$ would force a point with $|\sin F|=1$.

Conversely suppose that the prescribed integer multiples of $\pi$ agree across all selected intervals. We show that an entire representative $F$ and entire witnesses $V,W$ can be chosen. Make a continuous real function $f$ equal to these values throughout the selected intervals. On each intervening interval keep it fixed near both ends and make the transition only on a closed central subinterval where $B_s>1$. Use a linear transition there. There is no restriction on the size of a jump.

Take an entire interpolant $G$ of the prescribed samples, real on the real axis. The function $(f-G)/\sin X$ extends continuously over the nodes because $f$ is locally constant there. By [Carleman's approximation theorem](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/3870E33D9C6C69A48E2CA3ED4632CDD0/S0008439500015319a.pdf#page=1) approximate this function uniformly on the whole real axis within $1/4$ by a real entire function $H$. Then
$$
F=G+H\sin X
$$
interpolates the samples exactly and satisfies $|F-f|<1/4$ everywhere. Off the transitions $|\sin F|<1/4$, while on the transitions $|\sin F|\le1<B_s$. Hence the entire function $J=B_s^2-(\sin F)^2$ is strictly positive on $\mathbb R$.

Any real entire function $J$ strictly positive on the real axis is a sum of two squares of real entire functions. Indeed choose a Weierstrass product $Q$ for its upper-half-plane zeros with multiplicities. Put $Q^*(z)=\overline{Q(\bar z)}$. The quotient $J/(QQ^*)$ is zero-free entire and positive on $\mathbb R$. Its entire logarithm $L$ may be chosen real at zero and hence real throughout the line. Set $D=Q\exp(L/2)$. Then $J=DD^*$ and the required two functions are $(D+D^*)/2$ and $(D-D^*)/(2i)$. This proves the converse for the imposed equation.

## Successive nodes and complexity

For integer sequences $a_n,b_n$, introduce two further representatives $F_s$. Prescribe pointwise by the integer relations above
$$
F_s(t_n)/\pi=
\begin{cases}
 b_n& n\equiv s\bmod 2,\\
 a_n& n\not\equiv s\bmod 2.
\end{cases}
$$
Apply the sum-of-squares equation with $B_s$ to $F_s$. The two offsets together impose $b_n=a_{n+1}$ for every integer $n$. Conversely for any sequences satisfying these equalities the preceding construction realizes both representatives and both pairs of squares in $\mathcal E$.

Choose a fixed uniformly recursive family of trees on finite sequences of natural numbers with [infinite-branch problem $\Sigma^1_1$-complete](https://etheses.whiterose.ac.uk/id/eprint/26051/1/DRAFT-MC.pdf#page=58). Require at every $n\ge0$ that $a_n,b_n$ be valid codes of nodes of the tree with index $e$ and that the second immediately succeed the first. This is a fixed recursive condition. Impose no node condition at negative indices.

Any solution in the continuous ring gives an infinite chain and hence a branch. Conversely a branch gives the two sequences on the nonnegative indices. Take $a_n$ equal to $a_0$ on negative indices and set $b_n=a_{n+1}$ there. All witnesses have been constructed in the entire ring. This proves the simultaneous reduction. Clearing fixed rational denominators, introducing variables for intermediate expressions and summing squares gives one fixed equation in the stated language.

For the upper bounds one can code continuous functions by locally uniform polynomial approximations with rational coefficients and prescribed errors on growing compact intervals. Smoothness is witnessed by a sequence of such codes for the derivatives, tested by integration on rational intervals. Real analyticity is witnessed by countably many local power series on rational open intervals covering each compact interval, with convergence on strictly larger intervals and agreement on rational points. Entire functions real on the line can be coded by real Taylor coefficients with infinite radius. These are existential real codes with arithmetical checks, and pointwise equations need only be checked at rational arguments by continuity. This gives the upper bound for the four named classes. For an arbitrary intermediate ring the simultaneous hardness conclusion requires no presentation of its elements.
