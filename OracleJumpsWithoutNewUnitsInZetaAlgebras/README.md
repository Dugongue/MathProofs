# Oracle jumps with no new units inside the rational multiple zeta algebra

Let $A$ be the integral span of $1$ and all convergent numerical multiple zeta values, $A_{\mathbb Q}$ its rational span and $T=\zeta(2)$. We use [OpenAI's numerical Hoffman basis](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156), [Hirose's confluence theorem](https://arxiv.org/pdf/2610.23719#page=2) and the [Burungale–Bhargava integer definition over the rationals](https://arxiv.org/abs/2612.08971), as in the [prime inversion construction](../OracleJumpsInTheMultipleZetaField/).

**Conditional written theorem.** For every oracle $S\subseteq\mathbb N$ there is a ring
$$
A\subseteq B_S\subseteq A_{\mathbb Q},\qquad
B_S\cap\mathbb Q=\mathbb Z,\qquad B_S^\times=\{1,-1\},
$$
such that the integer-coefficient Diophantine subsets of $\mathbb Z^d$ in $B_S$ are exactly the sets computably enumerable relative to $S$. A single quartic polynomial with one integer input and a fixed number of unknowns represents $S'$ across the family. All rings have the same fraction field and rationalization. Only rational polynomials of degree at most two in $T$ are needed as additional generators. No period is named in the defining equations.

## The rings

List in increasing order the primes $p\ge7$ congruent to three modulo four, and group the list into consecutive pairs $(p_{i,0},p_{i,1})$. Select $p_{i,\mathbf1_S(i)}$ from each pair, forming a set $P$. Put
$$
B_S=A\left[\frac{T}{p},\frac{T^2+p^2}{p^3}\ \middle|\ p\in P\right].
$$
For every prime $p$ in the list,
$$
p\in P\quad\Longleftrightarrow\quad
\exists x,y\in B_S\qquad x^2+1=py.
$$
For a selected prime use the two displayed generators. At every unselected prime, including primes outside the list, setting the positive-weight generators to zero and reducing modulo $p$ gives a map to $\mathbb F_p$. Indeed $B_S$ is contained in $A$ localized at the selected primes, and the augmentation of $A$ takes values in $\mathbb Z$. For an unselected prime on the list the displayed equation would yield a square root of $-1$ in $\mathbb F_p$, which is impossible.

## Why even selected primes stay noninvertible

For each selected $p$ we construct a homomorphism to $\mathbb Z_p[i]$, where $i^2=-1$, inside the unramified quadratic extension of $\mathbb Q_p$. On the rational polynomial algebra use $T\mapsto pi$ (the product of $p$ with $i$) and set every other polynomial generator of the [integral basis theorem](../IntegralMultipleZetaAlgebra/) to zero.

This map is integral on $A$. The only basis elements needing a check are $T^n/H_n$. For $p\ge7$ their denominator satisfies, with $q=\lfloor 2n/(p-1)\rfloor$,
$$
v_p(H_n)=q+v_p(q!)\le\frac{2np}{(p-1)^2}\le n.
$$
The image of $T$ has valuation one. For the two extra generators at $p$ the images are $i,0$, and every other extra denominator is a unit in the target. Thus the map restricts as claimed. Reduction modulo $p$ gives a map to $\mathbb F_{p^2}$, and no map to $\mathbb F_p$ exists by the square-root test.

It follows that no rational prime has an inverse in $B_S$. A reduced rational fraction in $B_S$ would give the inverse of its denominator by Bézout, proving $B_S\cap\mathbb Q=\mathbb Z$. Since $A_{\mathbb Q}$ is a rational polynomial ring its only units are nonzero rational constants. This gives the asserted unit group. Both fraction field and rationalization are fixed by the inclusions.

## One congruence for the whole computation

Use the parameter-free integer definition from [the specialization proof](../OracleJumpsInTheMultipleZetaField/). Given an oracle machine, use the ordinary computably enumerable relation on $(a,u)$ saying there is a finite accepting computation on input $a$ with guessed oracle replies, where $u$ is the product of the **distinct** primes $p_{j,b}$ for all query and reply pairs $(j,b)$ occurring. Empty product is one. Repeated identical queries count only once. Inconsistent replies include both primes of a pair.

Impose the integer definition of this relation and add
$$
x^2+1=uy.
$$
Every prime dividing $u$ must be selected by the test above. Conversely if all are selected, the corresponding individual solutions combine by the Chinese remainder theorem in $B_S$ since distinct rational primes generate comaximal ideals. The squarefree convention ensures that no higher prime powers need to be handled. This checks exactly the true computations. The case $u=1$ is automatic.

For a universal machine this is a single fixed system giving the jump. Splitting polynomial evaluations into quadratic equations and summing their squares gives one quartic, since all these rings are real. Conversely finite expressions in the generators are enumerable relative to $S$, with decidable equality in the ambient rational algebra by the Hoffman reduction. Searching codes gives the claimed upper bound. In particular the degree of the integer-coefficient Hilbert tenth problem varies with $S'$ even though neither the group of units nor the ring of rational constants varies.
