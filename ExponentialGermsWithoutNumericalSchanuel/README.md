# Unconditional identity testing for nested exponential germs with algebraic constant relations

**Written theorem.** Consider arbitrary directed acyclic circuits over binary rationals and variables $x=(x_1,\ldots,x_m)$ with gates $+,-,\times,/,\exp$. Work on a nonempty connected open subset of $\mathbb C^m$ where every gate is holomorphic and each divisor is nowhere zero. List the exponential arguments $a_j$ in dependency order. Impose the following promise.

> Whenever a rational linear combination of the $a_j$ is a constant function, its value is algebraic.

Then **functional identity testing is in coRP unconditionally**, with no depth or sharing restriction. No domain description, point on the domain, algebraic constant values or basis of relations needs to be supplied. The same holds for real analytic circuits by complexification at any regular point.

In particular the result applies if all exponential arguments take algebraic values at one common point. This includes arbitrary nesting of gates $\exp(q+\sum_i x_i g_i)$ for rational $q$ and earlier circuits $g_i$ regular at the origin. Requiring the arguments to take algebraic values somewhere can be much stronger than the stated promise. For instance the arguments $x,\exp(x)$ have no nonzero constant combination, even on a disk avoiding $0$.

Under the [complex Schanuel statement in the December 12 OpenAI release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/build/main.tex#L155-L164), the constant-relation promise can be dropped. In both versions, assuming additionally [ERH for Dedekind zeta functions](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex), generic complex feasibility of polynomial systems with such functional coefficients is in AM. This includes generic rank-two matrix completion. Generic feasibility means existence of complex solutions at almost every parameter in the domain. Equivalently, the feasible parameter set has positive measure.

These results extend the [short-relation substitution method](../UnrestrictedExponentialCircuitIdentity/README.md) to functional inputs directly. The unconditional case uses [Ax's differential theorem](https://doi.org/10.2307/1970774) in place of numerical Schanuel. For related work at exponential depth one see [Li and Wu](https://doi.org/10.4230/LIPIcs.ITCS.2026.95).

## Separating constant and varying directions

Fix any prefix of $n$ exponential gates $y_j=\exp(a_j)$ and work in the field of meromorphic germs at an interior point, with its $m$ partial derivatives. Put
$$
G=\sum_{j\le n}\mathbb Z a_j,\qquad H=G\cap\mathbb C.
$$
The finitely generated group $G/H$ embeds in the additive group of germs modulo constants, hence is torsion-free. Lift a basis to $\beta_1,\ldots,\beta_r\in G$. Write
$$
a_j=c_j+\sum_k M_{kj}\beta_k,\qquad
y_j=e^{c_j}T^{M_j},\qquad c_j\in H,\quad T_k=e^{\beta_k}.
$$
Here all matrix entries are integers. These decompositions are for the proof alone.

We claim $T_1,\ldots,T_r$ are algebraically independent over $\mathbb C(x)$. Let $k$ be the rank of the Jacobian of $\beta$. Since the $\beta_i$ are rationally independent modulo constants, [Ax's inequality](https://web.stanford.edu/~dkim04/sags-2409/2024-12-11/) gives
$$
\operatorname{trdeg}_{\mathbb C}\mathbb C(\beta,T)\ge r+k.
$$
Complete $k$ independent rows of this Jacobian to a basis with the rows of $m-k$ coordinate functions $x_{j}$. The dual derivative operators for those added rows are meromorphic linear combinations of the partial derivatives. They kill every $\beta_i$ and every $T_i$ and act on the added coordinates by the identity matrix. These coordinates are therefore algebraically independent over $\mathbb C(\beta,T)$, since differentiating a nonzero polynomial relation of least total degree would give a relation of smaller degree. Hence
$$
\operatorname{trdeg}_{\mathbb C}\mathbb C(x,\beta,T)\ge r+m.
$$
Every $\beta_i$ is a rational function of $x$ and the $y_j$ by the circuit structure, so the last field equals $\mathbb C(x,T)$. This proves the claim.

## The exact cancellation criterion

For any polynomial $P(x,Y)$ over $\mathbb Q$, group its $Y$-monomials first by $Mu$. After substitution their contributions are $T^{Mu}$ times polynomials in $x$ weighted by $\exp(\sum_j u_j c_j)$. By the claim these groups cannot cancel across distinct $Mu$. Inside a group the weights with distinct arguments are linearly independent over $\mathbb Q$ by [Lindemann–Weierstrass](https://encyclopediaofmath.org/wiki/Lindemann%E2%80%93Weierstrass_theorem), since each such argument is algebraic by the promise. Apply this coefficient by coefficient in $x$.

It follows that $P(x,y)=0$ exactly when each class of $Y$-monomials with equal $\sum_j u_j a_j$ has zero total coefficient in $\mathbb Q[x]$. The same criterion holds for *every* prefix.

Here is why the promise can be removed under complex Schanuel. Set $F=\mathbb Q(\exp H)$. By the circuit structure, $H\subset\mathbb Q(x,y)\subset F(x,T)$. Since $x,T$ are algebraically independent over $\mathbb C$, the constants in $F(x,T)$ are exactly $F$ by coefficient comparison. Thus $H\subset F$. For an integral basis $h_1,\ldots,h_b$ of $H$, the field generated by the $h_i$ and $e^{h_i}$ is therefore just $\mathbb Q(e^{h_1},\ldots,e^{h_b})$. Schanuel forces its $b$ generators to be algebraically independent. Distinct exponential weights in the previous paragraph are distinct Laurent monomials in those generators, giving the identical criterion.

## The finite algorithm

We spell out the changes to the [degree-limited substitution theorem](../UnrestrictedExponentialCircuitIdentity/README.md). Keep $x$ as free variables in all numerator and denominator circuits. At prefix $i$ clear a common denominator of $a_1,\ldots,a_i$ to obtain $P_j(x,Y_{<i})$. Use a threshold $D$ of polynomial bit length covering their total degrees, the output numerator degree and any further required test degree. The fraction recurrences give degree at most $s2^{2s}$ for input length $s\ge2$ and logarithmic coefficient one-norm at most $2^{O(s^2)}$. Let
$$
L_i=\{u\in\mathbb Q^i\mid\sum_{j\le i}u_j a_j=0\}.
$$
As in the substitution theorem, compute a rational space $V_i$ containing all integral $L_i$ vectors in $[-2D,2D]^i$ on every completed run, and contained in $L_i$ with high probability. A Laurent monomial substitution of kernel $V_i$ preserves every degree-$D$ zero by the cancellation criterion, with its converse on success.

In detail, substitute the preceding monomials into the $P_j$, yielding $Q_j(x,Z)$ for auxiliary torus variables $Z$. All of $L_i$ annihilates this vector of polynomials, since the degree bound applies to every combination regardless of coefficient size. On successful preceding substitutions the kernel is exactly $L_i$. Sample the $x$ coordinates **as well as** the $Z$ coordinates independently in $\mathbb F_p^\times$ at a fresh random prime. There is no evaluation of exponential functions or analytic denominators at this point.

For the resulting row $U$, run LLL with parameter $3/4$ on $\{u\in\mathbb Z^i:Uu=0\bmod p\}$. Take the span of the basis prefix through the last Gram–Schmidt length at most $B=2sD$, or the zero space if there is none. The projection bound includes every lattice vector of length at most $B$, and the LLL inequalities bound retained basis lengths by $R=2^sB$. Hence one needs to exclude at most $(2R+1)^s$ short spurious vectors per step. The matrix of the next substitution has entries bounded by $s!R^s$ by minors. After a common Laurent shift, degrees are at most $(1+2s\,s!R^s)D$ including $x$. Coefficient one-norms cannot grow under the substitution. The same prime-divisor count and Schwartz–Zippel bound as in the substitution theorem therefore exclude all short spurious vectors with any desired inverse-exponential error in polynomial time.

Finally apply a fresh modular identity test to the substituted numerator, again retaining $x$. On sampling timeouts answer zero. A zero numerator always gives zero and a nonzero numerator survives with probability at least $2/3$ by choosing small constant total error. This proves the coRP assertion.

## A feasibility dichotomy

Flatten polynomial systems in unknowns $w$ with circuit coefficients in $x,y$ into quadratic systems by gate variables and inverse equations. Take $D$ large enough to cover the degrees in $x,Y$ of **all** minors of the augmented linear system testing existence of a weak Nullstellensatz certificate. As in the [polynomial systems argument](../UnrestrictedExponentialCircuitIdentity/README.md), an exponential certificate degree suffices for quadratics, giving minors of degree at most $2^{\operatorname{poly}(s)}$. No such matrix needs to be constructed.

Each minor gives a holomorphic function. Its zero set is either the whole domain or of measure zero. Outside a finite union of proper zero sets all ranks agree with the ranks over the meromorphic function field. The certificate criterion proves the asserted dichotomy and identifies the almost-everywhere answer with feasibility over an algebraic closure of that field.

A successful substitution simultaneously transfers every minor's zero status to $\mathbb Q(x,Z)$. Encode Laurent powers by repeated squaring and inverses. The resulting polynomial-size parametric Hilbert Nullstellensatz instance is in [AM under ERH](https://arxiv.org/abs/2408.13027). Public randomized preprocessing with sufficiently small error followed by an amplified protocol is again AM. For rank at most two impose that the specified entries equal the corresponding entries of a product with inner dimension two. The dichotomy concerns parameterwise solutions and requires no holomorphic choice of a completion.

