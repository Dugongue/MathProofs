# Computing the valuation vectors of solutions over a Laurent-series field

Fix a finite field $k=\mathbb F_q$, put $K=k((t))$, and normalize $v(t)=1$. Problem 27 asks for a decision algorithm for arbitrary existential sentences over $K$ with $t$ named. The result below computes the entire set of coordinate valuations for a class of systems in arbitrarily many variables. No unbounded-variable decision theorem for all inputs is claimed. The general conditional algorithm and available unconditional quantifier bounds are due to Denef–Schoutens, Anscombe–Dittmann–Fehm, and Anscombe–Fehm. [Anscombe–Dittmann–Fehm](https://doi.org/10.2140/ant.2023.17.2013), [Anscombe–Fehm, Corollary 7.5](https://arxiv.org/abs/2601.17395)

## A sufficient condition on the faces at infinity

Take nonzero Laurent polynomials $f_i=\sum_{a\in A_i}c_{ia}X^a$ in $n$ variables over $k(t)$ for $1\le i\le r$. For an integer direction $u$, retain in each row the exponents minimizing $a\cdot u$. Call this a proper system of faces if at least one row loses a term. Impose the following finite, checkable condition. At every common torus zero over an algebraic closure of $k(t)$ of each proper system of faces, its Jacobian has row rank $r$. An empty zero set satisfies the test. The condition places no smoothness or dimension requirement on the zero set of the original equations. The face tuples come from the common refinement of the normal fans. For each tuple, Gröbner bases decide whether the face equations and all maximal minors have a common zero in the torus, using an extra variable to invert the product of the coordinates. This also handles $r>n$ by requiring empty boundary systems in that case.

**Theorem.** Under this condition one can compute finitely many rational polyhedra $P_j\subseteq\mathbb R^n$ such that
$$
 \{(v(x_1),\ldots,v(x_n)):x\in(K^\times)^n,\ f_i(x)=0\ \text{for every }i\}
       =\mathbb Z^n\cap\bigcup_j P_j .
$$
Consequently point existence, coordinate valuation constraints given in Presburger arithmetic, and a sufficient pole bound on a witness to any positive instance are decidable or computable as applicable. For affine systems with possible zero coordinates, use this theorem on each of the finitely many torus strata after dropping zero rows and treating nonzero constant rows as inconsistent. The hypothesis for the affine corollary is the corresponding test on every stratum. An empty list of equations accepts all valuations.

## Algorithm

Write $c_{ia}=t^{b_{ia}}e_{ia}$ with $e_{ia}\in k(t)$ a unit in $\mathcal O=k[[t]]$. At a weight $w\in\mathbb Z^n$ put
$$
 m_i(w)=\min_a(b_{ia}+a\cdot w),\quad
 g_{ia}(w)=b_{ia}+a\cdot w-m_i(w),\quad
 F_{i,w}(U)=\sum_a e_{ia}t^{g_{ia}(w)}U^a.
$$
The desired witnesses are precisely the solutions of these normalized equations in $(\mathcal O^\times)^n$, after $X_j=t^{w_j}U_j$. Negative exponents may be cleared using a fixed monomial per row.

For $N=1,2,\ldots$, partition the integer weights by the tuple $\min(g_{ia}(w),N)$ and a choice of minimizing index for each row. A nonempty cell is described by finitely many integral affine equalities and weak inequalities. Empty cells are decidable by integer linear arithmetic. Ties may simply give overlapping cells with identical labels. On a cell all normalized equations and Jacobians modulo $t^N$ agree. Try three tests.

1. If all gaps are strictly below $N$, the exact normalized system is constant on the cell. Decide its unit solutions over $\mathcal O$. This is an equality-only integral problem. Adjoin integral inverse variables for units and clear coefficient denominators. Effective Greenberg approximation over rational-function coefficients gives the decision unconditionally. [Denef–Schoutens, §3](https://www.academia.edu/48020217/On_the_Decidability_of_the_Existential_Theory_of), [Anscombe–Dittmann–Fehm, §3](https://arxiv.org/abs/2205.05438)
2. Reject the cell if there is no unit solution modulo $t^N$. This is a finite search.
3. Accept if some unit tuple modulo $t^N$ solves all rows there and an $r$-by-$r$ Jacobian minor at that tuple has order $d$ with $2d<N$. Freezing the other coordinates, multivariate Hensel lifting gives an exact solution in units for every weight in the cell. In detail, the inverse Jacobian over $K$ loses at most $d$ digits, the Newton correction lies in $t^{N-d}\mathcal O^r$, the determinant retains order $d$, and the next residual has order at least $2(N-d)>N$. Iteration converges to an exact solution. Clearing Laurent monomials leaves the zero set and rank at exact zeros unchanged.

Stop when all nonempty cells have a label. The union of accepted cells supplies the stated output. For a positive instance, integer linear feasibility supplies a weight from an accepted cell; the largest pole order allowed by its coordinates gives a witness bound. The procedure can also return sound answers on further inputs when all cells acquire labels.

## Why one precision suffices for every weight

Suppose there were unresolved weights $w_N$ for unbounded $N$. Pass to a subsequence on which each of the finitely many gap sequences is constant or tends to infinity. In each row at least one is constantly zero. Let $S_i$ consist of its constant gaps. If all terms survive, test 1 applies eventually. Otherwise the normalized equations converge coefficientwise to systems $G_i$ supported on the $S_i$, and converge uniformly on the compact unit torus, together with their derivatives.

These supports are a proper system of faces in the stated sense. Fix a first weight $w_*$ on this subsequence. Within $S_i$, differences of exponents pair to zero with $w_N-w_*$ because their gap differences are constant. For every discarded exponent, its gap relative to a surviving one eventually exceeds that relative gap at $w_*$. There are finitely many pairs, so one sufficiently late integer vector $u=w_N-w_*$ simultaneously exposes all $S_i$. Moreover
$$
 G_i(U)=t^{-m_i(w_*)}\, f_{i,S_i}(t^{w_{*,1}}U_1,\ldots,t^{w_{*,n}}U_n).
$$
Here $f_{i,S_i}$ denotes the original row restricted to the displayed support. Thus the finite check on faces ensures full Jacobian rank over $K$ at any common unit zero of the limit system.

If the limit system has no unit zero, some finite residue level $L$ has no solution: otherwise compactness of the unit torus would give an exact zero. Eventually the normalized systems agree modulo $t^L$, so test 2 would resolve the chosen cells. If a limit unit zero exists, take one with a nonzero minor of order $d$. For large $N$, the exact normalized systems agree with the limit modulo $t^{2d+1}$. Hensel lifting gives each such system a unit zero with the same minor order. Its reduction modulo $t^N$ passes test 3 once $N>2d$. This contradicts the choice of unresolved cells. The argument also proves the theorem under the weaker promise that each limit system with a unit zero has at least one full-rank unit zero; the finite geometric condition is the certificate supplied here.

## A family with a missing valuation

Over $\mathbb F_2((t))$, take any $h\ge 1$ and $n\ge 1$ and impose
$$
   (y-1)(y-1-t^h)=x_1\cdots x_n,\qquad x_i,y\ne0 .
$$
This passes the face test. Every face containing the product term has a nonzero partial derivative in an $x_i$ on the torus. Without that term, the face is a monomial or the entire quadratic in $y$, whose derivative is $t^h$. Put $b=v(y)$ and $r=\sum_i v(x_i)$. The exact possibilities are

| $b$ | Admissible $r$ |
|---|---|
| $b<0$ | $2b$ |
| $b>0$ | $0$ |
| $b=0$ | $2,4,\ldots,2h-2$ and every integer at least $2h+1$ |

For $b=0$, write $z=y-1$. If $0<v(z)<h$ both factors have order $v(z)$. If $v(z)>h$, the product has order $h+v(z)$. If $v(z)=h$, cancellation of the two leading binary coefficients in $z-t^h$ gives order strictly above $h$ or a zero product. Every listed value occurs, using $z=t^m$ for $1\le m<h$ or $m>h$ on the unit slice. For specified individual $v(x_i)$ with the required sum, fix the first $n-1$ coordinates as monomials and determine the last one by division. For $b\ne0$ one may take $y=t^b$. The missing value $r=2h$ survives every normalized congruence test through modulus $t^{2h}$, as seen by taking $y=1$ and $x_i=t^{w_i}$. It fails at modulus $t^{2h+1}$ by the same valuation comparison. The accompanying formal lemma concerns this exact middle-order exclusion.

## A smooth counterexample to extending the output to every input

In characteristic two consider the smooth torus curve $(y-1)^2=x$. Its $x$-derivative is a unit. On the slice $v(y)=0$, $v(x)>0$, its realized $x$-valuations are exactly the positive even integers. A finite union of rational polyhedra intersected with the integer lattice on this line cannot have that set of points. The face at $v(x)\to+\infty$ is $(y-1)^2$. Substituting $z=y-1$ resolves this example and exposes the congruence $v(x)=2v(z)$. This shows precisely why smoothness of the affine variety alone does not justify the theorem's output in the original coordinates. The unrestricted decision problem allows such substitutions but a terminating construction for every input remains open.

Newton-face nondegeneracy and uniform estimates for local-field integrals have substantial precedents. This argument computes exact valuations of rational solutions over the specified finite-residue field via finite congruence tests; it does not assert priority for that consequence. [Zúñiga-Galindo, Newton polyhedra over local fields](https://arxiv.org/abs/math/0204241), [Veys and Zúñiga-Galindo, nondegenerate complete intersections](https://arxiv.org/abs/0903.2289)

