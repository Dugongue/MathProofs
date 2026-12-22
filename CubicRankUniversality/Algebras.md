# Short algebras, finite groups and smoothable covers

See the [guide](README.md) for the rectangular input. Write $R$ for asymptotic rank and $\mathrm{rk}$ for ordinary tensor rank. Put

$$
B(\beta)=
\begin{cases}
2/\sqrt{4-\beta^2}&0<\beta\le\sqrt2,\\
\beta&\sqrt2\le\beta\le2 .
\end{cases}
$$

This is the rectangular exponent for logarithmic sides $1,1,\beta$. The circumdiameter applies until the apex angle becomes right. Thereafter the longest side is the diameter.

## 5. The full rectangular frontier inside elementary abelian group algebras

**Theorem.** Fix a prime $p$ and $0<\beta\le2$. Among local quotients of $\mathbb F_p[(C_p)^d]$ with radical $J$ satisfying $J^3=0$ and $\dim J^2\le d^\beta$, the maximum asymptotic rank of multiplication is $d^{B(\beta)+o(1)}$.

**Proof.** The group algebra is the truncated polynomial algebra with generators $g_i-1$ of $p$th power zero, by the binomial theorem and dimension. Hence the residue field is $\mathbb F_p$ and $\dim J/J^2\le d$. Split the quotient as scalars plus $V$ plus $W=J^2$, with $V$ lifting $J/J^2$. The only multiplication beyond scalar action is $V\times V\to W$. The former costs ordinary rank at most twice the dimension of the algebra, the latter is bounded by the rectangular theorem. Since $B(\beta)\ge\max(1,\beta)$ the upper bound follows.

Conversely take a bilinear map $T:X\times Y\to Z$ with both input dimensions at most $\lfloor d/2\rfloor$ and output dimension at most $\lfloor(d/2)^\beta\rfloor$. Replace $Z$ by the span of the values. On $V=X\oplus Y$ put

$$
(x,y)(x',y')=T(x,y')+T(x',y).
$$

Let $Z$ annihilate the radical and adjoin a unit. Call the resulting algebra $A_T$. Associativity follows from the vanishing triple products. Every pure input basis vector squares to zero. Thus the commuting elements one plus those vectors have $p$th power one and generate the algebra, including in characteristic two. Send unused group generators to one. Multiplication restricts to $T$, and the rectangular lower bound at scale $\lfloor d/2\rfloor$ proves the result. $\square$

## 6. Special finite groups with extremal commutator complexity

**Theorem.** With the same parameters, the maximum asymptotic rank of the commutator pairing among finite class-two $p$-groups with elementary abelian central quotient of dimension at most $d$ and elementary abelian derived subgroup of dimension at most $d^\beta$ is $d^{B(\beta)+o(1)}$. One may impose $Z(G)=[G,G]=\Phi(G)$, with exponent $p$ for odd primes and four for $p=2$.

**Proof.** Central commutators make the pairing bilinear on the central quotient, giving the upper bound. Use the same extremizer $T$ as above, deleting both input radicals and replacing the output by the span of the values. These compressions preserve rank by inclusion and projection. On $X\oplus Y\oplus Z$ put

$$
(x,y,z)(x',y',z')=(x+x',y+y',z+z'+T(x,y')).
$$

The cocycle identity is bilinearity. The commutator is $T(x,y')-T(x',y)$, which recovers $T$ by restriction. Its radical is zero on $X\oplus Y$ and its values span $Z$. Thus center and derived group agree with $Z$. The quotient is elementary abelian, so all $p$th powers are central and the Frattini formula gives the third equality. The $j$th power has last coordinate $jz+\binom j2 T(x,y)$. This gives both exponent assertions for nonzero $T$. $\square$

## 7. Asymptotic rank as the exponential cost of smoothable covers

**Theorem.** Work over an algebraically closed field of any characteristic. Let $T:X\times Y\to Z$ be nonzero and concise. Let $s(A)$ be the least dimension of a finite commutative smoothable algebra admitting a unital surjection onto $A$. Then

$$
R(T)\le s(A_T)\le 1+\dim X+\dim Y+3\,\mathrm{rk}(T),
\qquad
\lim_{k\to\infty}s(A_{T^{\boxtimes k}})^{1/k}=R(T).
$$

The cover realizing the upper estimate can be chosen local with radical cube zero. The upper coefficient three improves to two outside characteristic two. The algebras in the limit are built **after** powering the bilinear map.

**Lower bound.** Multiplication in a smoothable algebra of dimension $s$ has border rank at most $s$ by degeneration from $s$ reduced points. A quotient multiplication is a restriction using a linear section on the two inputs and the quotient on the output. The map $T$ is a further restriction. Use the standard asymptotic-rank bound by border rank. To recall the interpolation argument, a one-parameter degeneration with $s$ terms can be truncated after clearing poles to give a polynomial sum with first nonzero coefficient $T$ at degree $a$. The $k$th power has that power of $T$ as its coefficient at $ka$ and degree $O(k)$. Interpolation over the infinite field uses $O(k)$ evaluations, each of rank at most $s^k$. A smoothing supplies this parameter by taking a curve through the special point meeting the reduced locus, normalizing and passing to a finite extension splitting the generic algebra, then completing at a point above the special point.

**Upper bound.** In an ordinary decomposition $T=\sum_{i=1}^r a_i\otimes b_i\otimes c_i$ extend the two covectors by zero on the opposite summands of $V=X\oplus Y$. Each cross form $a_i\otimes b_i+b_i\otimes a_i$ is the difference of $(a_i+b_i)^{\otimes2}$ and the two individual tensor squares. Outside characteristic two it is half the difference of the squares of $a_i+b_i$ and $a_i-b_i$. Select a basis $\ell_j^{\otimes2}$ from the resulting square tensors, of size $q\le3r$. The algebra on $K\oplus V\oplus K^q$ with radical product

$$
uv=(\ell_j(u)\ell_j(v))_{j=1}^q
$$

and radical cube zero maps onto $A_T$ by the identity on $V$ and the coefficient map on $K^q$. Surjectivity follows since the products span $Z$.

**Smoothing.** Regard $\ell_j$ as points of $V^*$. For a basis $e_i$ of $V^*$ take the points

$$
0,\quad t^2 e_i,\quad t\ell_j .
$$

These are distinct over $K((t))$. Independence of the tensor squares is precisely independence of evaluations on homogeneous quadratic polynomials, since the matrix entries test every monomial, also in characteristic two. Choose quadrics $Q_j$ with $Q_j(\ell_l)=\delta_{jl}$. Use as basis the evaluations of one, the linear coordinates and these quadrics. To invert evaluation, subtract the constant and then the linear interpolant through $0,t^2 e_i$. The residual quadratic matrix at $t\ell_j$ is $t^2(I+O(t))$. Thus the listed evaluations are a basis. A homogeneous polynomial of degree $b\ge2$ has initial linear interpolant of order $t^{2b-2}$ and residual values at the other points of order $t^b$. Its quadratic coordinates have order at least $t^{b-2}$, with constant terms precisely its evaluations at $\ell_j$ if $b=2$. Subtracting these quadrics still leaves linear coefficients divisible by $t$. Hence all multiplication constants are regular and specialize to the specified radical product, with all products of total degree above two zero. This free lattice is a flat smoothing.

Finally apply both bounds to powers. Conciseness gives $\dim X,\dim Y\le R(T)$ by flattenings. Taking roots and using the defining limit proves the formula. $\square$

## 8. A single integral multiplication table extremal over every fixed field

**Theorem.** There is a sequence of finite free commutative integral algebras with zero-one structure constants, each with a distinguished augmentation ideal of cube zero, such that for every fixed field $K$ their multiplication tensors have asymptotic rank $(\operatorname{rank}_{\mathbb Z} A)^{2/\sqrt3+o(1)}$ after base change. The sequence is independent of $K$. Over algebraically closed fields any smoothable cover has at least this order of dimension. Convergence need not be uniform in the field.

**Proof.** Take word length $q$ on three alphabets of common size $d$, and label a triple of words by its histogram $h$ of letter triples. Use the integral tensor

$$
U((h,x),y,z)=\mathbf1_{\{h=h(x,y,z)\}}.
$$

The first leg has at most $d^q(q+1)^{d^3}$ entries in its basis, the others $d^q$. For any cubic tensor $S$ of side $d$ over any field send $(h,x)$ to the basis vector $x$ weighted by the product of the corresponding entries of $S$ to their histogram multiplicities, ignoring zero multiplicities. This recovers $S^{\boxtimes q}$. Take $q=d^5$ and let $d$ increase. The overhead is $d^{o(q)}$, while rectangular sharpness in each fixed field gives a lower bound $d^{q(2/\sqrt3-o(1))}$.

Use $U$ as the bilinear table of Theorem 5 over $\mathbb Z$, retaining the whole output module. A pair of basis vectors uses at most one of the two cross terms, so the multiplication table stays binary. Its rank as a free module is $d^{q+o(q)}$. Restriction to $U$ and the cubic upper bound finish the proof. The cover lower bound is the first argument of Theorem 7. $\square$
