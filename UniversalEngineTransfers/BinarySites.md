# Binary sites admit quadratic certificates

In the simultaneous rounding problem of [Endpoint.md](Endpoint.md), suppose every site has just two labels, each test uses at most two distinct sites, and the tables and threshold are rational.

**Theorem.** Feasibility belongs to NP under either threshold convention. Whenever feasible, one can use a single threshold at each site, with either output allowed at a tie subject to the chosen certificate. Each threshold is rational or quadratic over $\mathbb Q$, with a defining polynomial of polynomial bit length. Different thresholds may lie in different quadratic fields. Some feasible inputs require irrational thresholds.

In contrast, [Complexity.md](Complexity.md) proves completeness for the existential theory of the reals as soon as three-letter sites are allowed. No separation of complexity classes is assumed here.

## A small-witness lemma

Consider any conjunction on a box $[0,1]^N$ of rational weak or strict inequalities on expressions

$$
Axy+Bx+Cy+D,
$$

with two distinct variables, allowing unary affine expressions as well. Every feasible system has a solution whose individual coordinates have algebraic degree at most two and polynomial bit length in the above sense.

### Weak inequalities

Clear denominators and take a lexicographically least feasible point, which exists by compactness. Form the equations given by all inequalities tight there, including box bounds. Ignore identically zero equations. A unary equation pins a rational value. A two-variable equation with $AD-BC=0$ factors into affine terms in the two variables by the rank-one factorization of its coefficient matrix. Keep one vanishing factor as a unary equation. All remaining binary equations determine each endpoint from the other by an invertible fractional linear transformation, for example

$$
y=-(Bx+D)/(Ax+C).
$$

At a finite solution the denominator cannot vanish because the determinant is nonzero.

Use these remaining edges to make a graph on the variables. In each connected component choose a spanning tree and express every variable as a fractional linear function of one root coordinate $z$. The expressions are valid near the given root value. A unary equation or a nontree edge now gives a polynomial equation in $z$ of degree at most two after clearing denominators. If every such equation vanishes identically, that component can be varied in both directions in a neighborhood while preserving all tight equations. The first variable of the component in lexicographic order is an invertible fractional linear function of $z$ and can be decreased. The finitely many slack inequalities remain true for a sufficiently small variation. This contradicts minimality. Thus at least one nonzero polynomial pins each root.

Products of at most $N$ rational two by two matrices, after clearing denominators, have polynomial bit length by the elementary product bound. Clearing the remaining equations and applying the inverse fractional linear transformation to a quadratic preserves polynomial bit length. This proves the lemma for weak inequalities.

### Strict inequalities

Write the strict inequalities as $F>0$. Replace them by $F\ge u$ and maximize $u\in[0,1]$ subject to all the resulting weak inequalities. The maximum $u_*$ is positive when the original system is feasible. We show it is at least $2^{-P(L)}$ for a polynomial $P$ of the input length $L$. This will reduce the problem to the weak case at a positive rational value.

At a maximizer take the tight equations, now with coefficients affine in $u$. Suppose $0<u_*<1$. We show that $u_*$ is a root of a nonzero integer polynomial of polynomial degree and polynomial coefficient bit length. Otherwise the tight system can be continued locally past $u_*$, contradicting maximality.

Here are the details of the continuation. Perform the preceding reductions with $u$ as parameter, using the graph and vanishing factors at the maximizer. Every coefficient or determinant that vanishes at $u_*$ either supplies the stated polynomial or vanishes identically. A rank-one factorization valid near $u_*$ is obtained by choosing a nonzero pivot and multiplying its column by its row divided by the pivot. Keep the factor vanishing at the maximizer, clearing the nonzero pivot. Invertible edges remain invertible locally. The spanning tree substitutions produce polynomials

$$
Q_j(z,u)=a_j(u)z^2+b_j(u)z+c_j(u)
$$

for each component. The denominators are nonzero at the maximizer. All coefficient polynomials have polynomial degree and polynomial coefficient bit length. Indeed they come from products of at most $N$ matrices with entries of bounded degree and polynomial bit length, followed by a bounded number of polynomial additions and multiplications. For the products one can bound the sum of absolute coefficients by multiplying the corresponding matrix row-sum bounds.

Use the following exhaustive cases, dropping any identically zero polynomial. As before, a nonzero coefficient polynomial vanishing at $u_*$ already supplies the desired bound.

* If there are no equations, keep $z$ fixed.
* If a linear equation is present, or if eliminating the quadratic terms in some pair by $a_iQ_j-a_jQ_i$ gives a nonzero linear equation, solve it for $z$ as a rational function of $u$. A nonzero constant equation in $z$ vanishing at the solution would itself give a polynomial for $u_*$. Otherwise the linear coefficient is nonzero near $u_*$. Substituting the rational function into every equation and clearing denominators either gives a nonzero polynomial vanishing at $u_*$ or gives identities.
* In the remaining case all nonzero equations are proportional over $\mathbb Q(u)$ to one quadratic with leading coefficient nonzero near $u_*$. Indeed the pair eliminations are identically zero, since any nonzero constant remainder would supply the required polynomial. Its discriminant at the solution is positive or zero. In the first case follow the chosen continuous real root locally. In the second, either the discriminant supplies a polynomial vanishing at $u_*$ or it vanishes identically and the repeated root continues rationally.

All extra expressions just listed use a bounded number of polynomial operations on the tree coefficients, so retain the same polynomial bounds. In the absence of a nonzero vanishing polynomial every component therefore continues near $u_*$, preserving the tight equations and all slack inequalities by continuity. This contradiction proves the assertion.

A positive nonzero root of such an integer polynomial is at least inverse exponential in a polynomial of $L$. Indeed remove factors of $u$ until the constant term is a nonzero integer. For a root in $(0,1)$ its magnitude times the sum of absolute nonconstant coefficients is then at least one. Fixing a sufficiently small positive dyadic $u$ of polynomial bit length now gives a nonempty weak system. The first part supplies the desired witnesses.

## Application to rounding

Guess the center labels of [Endpoint.md](Endpoint.md). Each binary site has just one unknown center probability, the probability $x$ of label one on the full face. The singleton centers are fixed. Positive probability of the selected label is a strict affine condition, and every cost comparison is of the form in the lemma. There are only constantly many center comparisons per test. The lemma gives polynomial-size certificates. Verification checks signs involving at most two quadratic numbers at once, hence in fields of degree at most four. Equivalently one can use the quadratic formula and compare expressions in two square roots by sign checks and squaring. The calculation has polynomial bit complexity.

The center decomposition used in [Endpoint.md](Endpoint.md) outputs zero below $x$ and one above $x$, using the given label at equality. Thus the witnesses describe actual rules on all input laws.

## An irrational threshold is sometimes necessary

Take two binary sites with full-center probabilities $x,y$. For each row of the following table use cost $1/2+G/8$ and threshold $1/2$.

| $G$ | Forbidden output pair |
|---|---|
| $x-y$ | $(1,0)$ |
| $y-x$ | $(0,1)$ |
| $(3-x)y-1$ | $(0,1)$ |
| $1-(3-x)y$ | $(1,0)$ |

The weak comparisons on the full faces force $x=y$ and $(3-x)y=1$. Hence both centers equal $(3-\sqrt5)/2$. At this point both center labels may be chosen one. For each row, moving either input to the indicated forbidden singleton strictly increases the expression from zero, and moving both does too. The finite criterion therefore holds even for the non-strict input convention.

Any feasible pair of threshold rules must use this value. For each rule its change point is approximable by both output colors, including the endpoint cases since singleton labels are prescribed. The weak comparisons there follow by continuity exactly as in [Endpoint.md](Endpoint.md). Thus rational thresholds cannot suffice.
