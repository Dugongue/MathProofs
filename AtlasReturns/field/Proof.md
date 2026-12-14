# Rational sections from a single row dependency

## 1. Target and results

[ProofAtlas #258 in edition v36](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for decidability of polynomial solvability in $K=\mathbb C(t)$ with the transcendental $t$ named. We give an equivalent problem about finite matrices, and prove that imposing a further condition on **one specified row** makes the matrix problem computably enumerable complete. The unmarked question remains open here.

The input for the matrix problem is a finite list of integer polynomial equations
$$
 F_\nu(t,x)=0,\qquad \deg_x F_\nu\le2,\quad \deg_t F_\nu\le1,\qquad x\in\mathbb C^b .
$$
The same list is used at every size. Put $u_i=i-1$ and $v_i=-i$ for $1\le i\le N$. At each node choose any complex solution $x(s)$ in the corresponding fibre. Form one $N$ by $Nb$ matrix
$$
 L_{i,(j,a)}=\frac{x_a(u_i)-x_a(v_j)}{u_i-v_j},\qquad 1\le a\le b.
$$
Allow only inputs having nonempty fibres at the grid nodes. Below we arrange nonemptiness at **every** complex number by construction.

**Main conclusions.**

1. Solvability over $K$ is equivalent to a rank drop below $N$ for some size and some choices. More precisely, there is an exact formula for the minimum rank, including the cost of exceptional samples. Either every possible matrix has full row rank at every size, or the minimum ranks eventually become constant. Even a single row dependency returns a rational section.
2. Suppose the dependency must have nonzero coefficient at $u_1=0$. Equivalently, removing the first row must leave the rank unchanged. Existence at some size is then equivalent to solvability over the **local ring** of rational functions regular at zero. This is undecidable even with fixed numbers of coordinates and equations, and even with the promise that the unmarked minimum rank is exactly $\min(N,2)$ at every size.
3. There is no cutoff depending only on equation format over algebraic coefficients, even with all but one scalar parameter fixed. We give the obstruction by isogenies. This leaves open a bound depending on the actual input bits. We also give an integer-coefficient family with an exponential minimum dependency size in the number of gates.

The interpolation step belongs to the Loewner matrix tradition, see [Antoulas and Anderson](https://academic.oup.com/imamci/article-abstract/3/2-3/61/660754). The arithmetic distinction uses the elliptic curve method for local rings of [Moret-Bailly](https://arxiv.org/abs/math/0409103). We provide the particular reductions, including all quantifiers about data choices and sizes. The relation to finite tests for strategies is that the unknown choices are coupled across plays by one rank condition. Here the threshold itself grows with the size of the grid.

## 2. Exact interpolation with errors

Let the nodes be any $2N$ distinct complex numbers. For $y\in K^b$ use its primitive polynomial vector $(D,P_1,\ldots,P_b)$, meaning $D\ne0$, $y=P/D$, and common gcd one. Its height $h(y)$ is the maximum of the degrees. Let $e(y)$ count nodes where $D=0$ or the supplied data differ from $y$. Let $Z$ be the set of all rational solutions of the equations. Use $+\infty$ for the minimum over the empty set.

**Theorem.** For each particular set of admissible data,
$$
 \operatorname{rank} L=\min\{N,\min_{y\in Z}(h(y)+e(y))\}. \tag{1}
$$
If the rank is deficient, there is exactly one $y$ of cost below $N$. Every dependency is obtained from its primitive vector, the polynomial of exceptional nodes and an arbitrary multiplier of degree less than the nullity, as specified below.

**Proof.** Write $M(T)=\prod_i(T-u_i)$. For a row dependency $\lambda$ form
$$
 B(T)=\sum_i\lambda_i M(T)/(T-u_i),\qquad
 A(T)=\sum_i\lambda_i x(u_i) M(T)/(T-u_i).
$$
The polynomials have degree below $N$. At every left node $A=xB$ by construction, and at every right node this is exactly the dependency test. Conversely any such pair comes this way by interpolation, with $\lambda_i=B(u_i)/M'(u_i)$. The zero denominator polynomial forces the zero vector.

Homogenize each equation in the unknowns to degree two by $B$. Substituting $(B,A)$ gives a polynomial of degree at most $2(N-1)+1=2N-1$. It vanishes at every node, **even if the entire pair vanishes there**. Thus it vanishes identically. Every nonzero dependency gives $y=A/B\in Z$.

Any two pairs satisfy $A B'=A' B$ by the same root count, where primes here denote a second pair. Thus there is only one rational vector arising. Every pair for that vector is a polynomial multiple of its primitive vector, by the gcd condition. Its multiplier must vanish at every exceptional node and nowhere else is vanishing required. Indeed if $D=0$ some numerator is nonzero there. Conversely for any $y\in Z$ multiply its primitive vector by the product of $T-s$ over the $e(y)$ exceptional nodes. The pair satisfies all interpolation conditions, and any polynomial multiple of total degree below $N$ still does. For $h(y)+e(y)<N$ the dimension of the space of such pairs is exactly $N-h(y)-e(y)$. This proves (1) and uniqueness. $\square$

**Consequences.** Minimizing over data replaces $e(y)$ by $p_N(y)$, the number of poles among the nodes, since at all regular nodes the rational solution gives an admissible choice. With the indicated nested integer grids the minimum ranks are nondecreasing. When a solution exists, they are bounded by $2h(y)$ since $p_N(y)\le h(y)$, hence eventually constant. If the least height is $h$, the first possible dependency occurs between $h+1$ and $2h+1$, inclusive. If instead any $2N$ distinct nodes among $3N$ fixed nodes are allowed, avoiding the poles of a minimum-height solution when $N>h$ gives exact minimum $\min(N,h)$.

The marked condition means $B(0)\ne0$. It forces regularity of every coordinate. Conversely for any section regular at zero take its values at regular nodes and arbitrary admissible data at its poles. The multiplier vanishing only at those poles preserves $B(0)\ne0$ and suffices for every $N>2h(y)$.

## 3. The precise equivalence with #258

Write any polynomial as an arithmetic circuit with one new variable per gate, including a gate equal to $t$. Equations for multiplication and addition have total unknown degree at most two. All rational solutions lift, and regular solutions lift with regular gates. Clear integer constants as needed. To ensure nonempty fibres add the alternative $z^2=t$ by a selector $s^2=s$, multiplying the original and alternative equations by $s$ and $1-s$ respectively and reducing the resulting equations by gates again. This alternative has points in every complex fibre but none over $K$ by odd valuation at zero. Unused coordinates may be chosen zero.

Conversely, a system of equations over $K$ can be combined into one polynomial by successively combining $g,h$ as $g^2-th^2$. This vanishes precisely when both vanish since $t$ is nonsquare. This combination is used only to return a field instance. The matrix test itself uses the low-degree system. At a given $N$ the existence of suitable data and a nonzero dependency is decidable by algebraically closed field elimination. Consequently a computable bound on the first successful $N$ as a function of bit length would decide #258. Conversely a decider gives such a bound by examining every input string up to that length, deciding which are positive and searching for the first success on each positive instance after the reduction.


## 4. One distinguished row

Here is the integer argument specialized to the local ring $\mathcal O=\mathbb C[t]_{(t)}$. Let $f(z)=z^3+z^2+3z$. The smooth elliptic curve $E:Y^2=f(X)$ has $j=256(1-9)^3/(9(1-12))$, rational and nonintegral. Thus it has no complex multiplication by [integrality of CM invariants](https://math.vanderbilt.edu/rolenl/ModularFormsLecture28.pdf). The ramification point $T=(0,0)$ has order two.

For $U,W\in\mathcal O$ require
$$
 f(tU)=f(t)W^2.                                             \tag{2}
$$
The possible values $W(0)$ are exactly the integers. Indeed $(X,Y)\mapsto (XU(X),YW(X))$ extends to a self-map of the smooth complete curve. It fixes $T$ and has derivative $W(0)$ in the uniformizer $Y$ there. With $T$ as origin, every such self-map is multiplication by an integer. To see the endomorphism assertion, lift a holomorphic map fixing the origin to the complex plane fixing zero. Its periodic derivative is constant and its multiplier preserves the period lattice, so it is a group endomorphism. Conversely $P\mapsto T+[n] (P-T)$ commutes with negation, so its two affine coordinates for $n\ne0$ have the form $X'(X),YW(X)$ by the quadratic function field decomposition. At $T$ the vanishing orders of the two coordinates are at least two and one, respectively. Hence $U=X'/X$ and $W$ are regular at zero, and $W(0)=n$. For $n=0$ use $U=W=0$.

Take a fixed integer polynomial $P(a,z_1,\ldots,z_m)$ representing a computably enumerable complete set of natural inputs $a$ by existential integer witnesses, using the [DPRM theorem](https://isa-afp.org/entries/DPRM_Theorem.html) and four squares for any nonnegative unknown. Impose (2) for each pair $U_i,W_i$ and
$$
 P(a,W_1,\ldots,W_m)=tZ.
$$
Solvability in $\mathcal O$ is equivalent to membership of $a$, by reducing modulo $t$ in one direction and dividing a numerator vanishing at zero in the other. All coefficients are integers and the gate count is fixed.

To get the additional promise of easy unmarked solutions, take the union with the two alternatives $ty=1$ and $z^2=t$. Neither alternative works over $\mathcal O$. Here are gate details to avoid introducing high-degree inactive coordinates. Use three idempotent selectors summing to one. In the primary branch make $T_0=t$ the only input gate involving $t$, and impose it as $s_1T_0=s_1t$. Require also a primary coordinate $H=T_0^2$ on this branch. Write each remaining equation using only unknowns, constants and $T_0$, with unknown degree at most two. Multiply by $s_1$, introducing auxiliary variables only for quadratic monomials. For the alternatives impose $s_2(ty-1)=0$ and $s_3(V-t)=0,\ V=z^2$. Over the field choose the second branch with $y=1/t$, all primary variables zero including $T_0$, and $V=z=0$. This section has height one and one sampled pole. The third branch supplies data at zero. Every primary section has height at least two because it contains $t^2$. Every section of the second branch has height at least one and a pole at zero. The third branch has no rational section. Thus (1) gives unmarked minimum rank **exactly** $\min(N,2)$ for every size on every input, while a dependency involving the first row exists at some size exactly on the computably enumerable complete set. Membership in that complexity class follows by the bounded searches of Section 3.

This also rules out a reduction that simply asks for **more** unmarked dependencies on these same matrices. Even the entire sequence of maximum unmarked nullities over admissible tables, namely $\max(0,N-2)$, is independent of the input. A table attaining the maximum can have every dependency ignore the crucial row.

## 5. Why a format bound fails

Use the same fixed $E$ and the family
$$
 f(t) Y^2=X^3+A X+B,\qquad YV=1,                          \tag{3}
$$
where $A,B$ are algebraic constants and the right side is nonsingular. Denote the corresponding elliptic curve by $E'$. A rational solution gives the nonconstant odd morphism
$$
 (x,y)\longmapsto (X(x),yY(x))\quad E\longrightarrow E'.
$$
Indeed the nonzero odd second coordinate excludes every constant map. Conversely any isogeny gives a solution by the same quadratic function field decomposition. Translating a morphism by the negative of its value at the origin gives a homomorphism, so solvability is equivalent to isogeny.

For any prime $\ell$ let $E'$ be the quotient by a cyclic subgroup of order $\ell$. This quotient and isogeny are defined over the algebraic numbers since torsion points are algebraic. Compose any nonconstant homomorphism $E\to E'$ with the dual of the quotient. The result is a nonzero integer multiplication, so $\ell$ times the original degree is a nonzero square. Thus the original degree is at least $\ell$. The degree of $X(x)$ is the same as that of the morphism, by composing the two degree-two coordinate projections. Every solution therefore has height at least $\ell$, also after the gate reduction. We can use $A=1$ throughout since the isogenous curves have no CM and hence no zero $j$-invariant, and scaling is allowed over the algebraic numbers. Only $B$ varies. Every finite fibre of (3) is nonempty by taking $Y=V=1$ and a root of the cubic. The standard elliptic facts used here are the quotient, dual isogeny and uniformization theorems, see [Sutherland's elliptic curve notes](https://math.mit.edu/classes/18.783/2025/).

Even for input coefficients solely in the integers one obtains exponential growth in the number of gates by $x_0=t$, $x_{j+1}=x_j^2$ for $0\le j<m$. There is a unique solution, of height $2^m$ with no finite poles. The first dependency occurs exactly at $2^m+1$.

In the algebraic family the solvable parameters form a countably infinite subset of the complex parameter line. Indeed elliptic isogenies out of $E$ have finite kernels in the countable torsion group, and only finitely many $B$ give each $j$ when $A=1$. Distinct prime degrees in the construction cannot have isomorphic targets since composing with a dual would yield an integer square equal to a product of distinct primes. Consequently the solvability locus is not constructible. This also excludes any uniform translation of the whole parameter family by constructible coefficient maps into finitely many fixed formats of the closed projective strategy theorem, whose solvability loci are constructible. It does not exclude algorithms that inspect the actual algebraic input.

[Check.py](Check.py) tests the exact rank and error formula on finite grids over a prime field, a nonsquare example, and the omitted row in the easy unmarked branch. No experiment is used to infer a bound on rational sections.
