# An undecidable unit-disk test for the value of one logarithmic germ

Start at zero with $L_j(z)=\log(1-jz)$ and $L_j(0)=0$, for $1\le j\le s$. Allow any loop from zero back to zero avoiding the punctures $1/j$. Only the returned **value** of a single scalar function is inspected. The output precision stays fixed.

**Theorem.** For a fixed integer polynomial $P=P_4+P_1$, with homogeneous parts of degrees four and one, and a fixed integer $A$, this set is computably enumerable complete under many-one reductions:

$$\{b\in\mathbb N \mid \text{some returned value of }P(L)\text{ lies in the open unit disk about } A+ib\}.$$

The only varying data are the integer height of the disk. The polynomial, starting branches, punctures and radius stay fixed. With degree at most two and arbitrary integer coefficients, hitting an open unit disk centered at any Gaussian integer is uniformly decidable. For degrees one and three together, **exact** return to $2\pi i$ is equivalent to integer solvability of one general polynomial equation of degree at most three.

## Fixed precision

Write $c=2\pi$. Each return of $L$ has the form $icw$, and every $w\in\mathbb Z^s$ is realized by small circuits with either orientation. This is the same integer encoding as in the [Taylor coefficient problem](../TensorMethodsBranches/Branches.md).

Choose a computably enumerable complete subset $K$ of the natural numbers. By the [DPRM theorem](https://www.isa-afp.org/browser_info/current/AFP/DPRM_Theorem/outline.pdf) take a fixed polynomial computation for it. More explicitly, use integer variables $u$ with input $u_1$ and a fixed finite system $q_j(u)=0$ of degree at most two. A solution with $u_1=n$ exists exactly for $n\in K$. Enforce nonnegativity of all original natural variables **including the input** by sums of four integer squares. Introduce wires for all additions and multiplications, each giving a linear or quadratic equation.

Homogenize each equation to degree two as $Q_j(a,x)=a^2 q_j(x/a)$, expanded as a polynomial so it is defined also at $a=0$. Use the polynomial

$$P(a,x)=a^4+2\sum_j Q_j(a,x)^2+x_1.$$

Its returned value on integer windings $(a,x)$ is $c^4 H(a,x)+ic x_1$ where $H=a^4+2\sum Q_j^2$. The nonnegative integer $H$ equals one exactly when $a=\pm1$ and all gates are satisfied at $x/a$. In particular $a=0$ cannot create a false positive.

Let $A$ be the nearest integer to $c^4$, and map $n$ to $b$ nearest to $cn$. These roundings are computable by successive approximations, since there are no half-integer ties. The intended grid point is within $\sqrt{1/2}$ of the center. Every other grid point differs in some coordinate by at least $c-1/2>1$ from that center. Hence a hit means $H=1$ and $x_1=n$. Nonnegativity excludes the wrong sign when $n>0$, and both signs decode zero when $n=0$. Conversely use $a=1$ on any solution. This proves hardness even with a positive separation margin on the produced instances. For arbitrary centers, enumerate integer vectors and dovetail increasingly precise approximations to certify strict inclusion. This proves membership.

## Two lower degrees

For $P=P_0+P_1+P_2$, the value is $P_0-c^2P_2(w)+icP_1(w)$. A unit disk bounds the two integer outputs separately, giving a finite computable list. Exact distance comparisons reduce to the sign of a polynomial in $\pi$ over the rationals. Check first for the zero polynomial, then approximate using transcendence. Solve the linear constraint on $w$ by integer elimination, substitute a lattice parametrization into the other constraint, and apply [Grunewald and Segal's algorithm](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/how-to-solve-a-quadratic-equation-in-integers/8A32C96D9C99FD9389B240556129893C) for a single quadratic equation over the integers.

For $P=P_1+P_3$, exact return to $ic$ forces $P_1(w)=1$ and $P_3(w)=0$ by transcendence. If the linear constraint is inconsistent, return the equation $1=0$. Otherwise eliminating it leaves one equation of degree at most three. Conversely homogenize any cubic or lower degree polynomial to degree three with $a$ and use $P_1=a$. This is an equivalence for the exact query with varying polynomial. It does not classify approximate cubic queries.

## Context

[Commuting unipotent orbit constructions](https://hexagonmath.org/pdf/2612.00876v1#page=18) already realize Diophantine computation, and [recent cubic-equation work](https://arxiv.org/abs/2612.06358) discusses the degree-three decision problem. Here separation of the real and imaginary parts lets a single scalar observation simultaneously test the gate defects and read the input. Neither the proposed Schanuel proof nor a numerical equality oracle is required. Priority for this particular observation model is unverified.
