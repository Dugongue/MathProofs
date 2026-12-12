# Identical congruence quotients and different Diophantine degrees in one period field

Let $A$ be the integral multiple zeta algebra in the reals and $M$ its fraction field. Use the hypotheses of the [parameter-free integer definition](../OracleJumpsInTheMultipleZetaField/), namely [OpenAI's numerical Hoffman basis](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156), [Hirose's confluence theorem](https://arxiv.org/pdf/2610.23719#page=2) and [Burungale–Bhargava over the rationals](https://arxiv.org/abs/2612.08971).

**Conditional written theorem.** For each oracle $S\subseteq\mathbb N$ there is a ring $A\subseteq R_S\subseteq M$ such that

* all the rings have the same fraction field, rationalization and unit group, even as subsets of $M$,
* the inverse systems of rings $(R_S/nR_S)_{n\ge1}$ with divisibility transition maps are mutually isomorphic, and the profinite completions using all finite-index ideals are mutually isomorphic,
* the integer-coefficient Diophantine subsets of $\mathbb Z^d$ are exactly the sets computably enumerable relative to $S$, with a fixed quartic equation representing the jump $S'$ throughout the family.

The rings are pairwise nonisomorphic. The construction uses a common nonconstant unit which is existentially definable without parameters in each ring. The congruence isomorphisms need not preserve that unit.

## A rational coordinate

In the [integral divided power presentation](../IntegralMultipleZetaAlgebra/) choose two distinct divided power generators $Y,Z$ and set $x=Z/Y$. Let $D$ be the algebra of the remaining factors, retaining $Y$ and omitting $Z$. Then
$$
A[x]=D[x],
$$
a polynomial ring in $x$ over $D$. Indeed $Z^n/n!=x^nY^n/n!$, and algebraic independence over the rational coefficient field follows from the presentation. Here $x$ is transcendental over the fraction field of $D$. That algebra $D$ has an augmentation to $\mathbb Z$ and rationalizes to a polynomial algebra.

List the primes greater than eleven in pairs $(p_{i,0},p_{i,1})$. For every prime $p\ge11$ put $a_{11}=3$, and for $p>11$ set $a_p=3$ if $p=p_{i,\mathbf1_S(i)}$, otherwise $a_p=2$. Put
$$
R_S=D[x,1/x,1/(1-x),(x-a_p)/p\ \mid\ p\ge11].
$$
These are subrings of the stated field containing $A$. Their rationalizations are exactly $D_{\mathbb Q}[x,1/x,1/(1-x)]$.

## All finite observations as abstract quotients

To compute modulo $p^e$, first invert all integers prime to $p$, which does not change this quotient. For $p<11$ the resulting ring is independent of $S$. For $p\ge11$ put $u=(x-a_p)/p$. The resulting ring is exactly
$$
D_{(p)}[u,1/(a_p+pu),1/(1-a_p-pu)].
$$
All other generators have denominators invertible in the base. Modulo $p^e$ both displayed denominators are automatically units, being units modulo a nilpotent ideal. Thus the quotient is $(D/p^eD)[u]$, compatibly in $e$. The Chinese remainder theorem gives compatible isomorphisms for every integer modulus. Any finite-index ideal contains $nR_S$ for some $n$, by the characteristic of the finite quotient. The isomorphisms therefore also identify the systems of all finite-index ideals and their quotients, by transporting ideals in the congruence quotients. This proves the assertion about completions even though the congruence quotients themselves need not be finite.

In particular every prime gives a nonzero quotient, by the augmentation of $D$ and the displayed descriptions. For small primes one can use the indeterminate $x$ over $\mathbb F_p$. Hence $R_S\cap\mathbb Q=\mathbb Z$ by Bézout. The units of the common rationalization have the form $c x^j(1-x)^k$ by unique factorization, with $c\in\mathbb Q^\times$ and integral exponents. Both variable factors are units in every $R_S$, so the common unit group is exactly given by $c=\pm1$.

## A uniform way to distinguish the global coordinate

Ask that $v$ and $1-v$ be units and $v-3$ be divisible by eleven. These are existential polynomial conditions. We claim they single out $x$.

Neither possible constant unit works. Otherwise $v$ is a nonconstant rational function of $x$, and every inverse image of $0,1,\infty$ is among those same three points, by the unit description. Each value must therefore have exactly one geometric preimage. A map of degree $d$ would have ramification at least $3(d-1)$, at most $2d-2$ by Riemann–Hurwitz. Thus it is one of the six fractional linear permutations of the three points. At $x=3$ modulo eleven their values are $3,9,4,5,7,8$ in the order
$$
x,\quad 1-x,\quad 1/x,\quad 1/(1-x),\quad x/(x-1),\quad (x-1)/x.
$$
The quotient modulo eleven is nonzero and $x$ reduces to three. This proves uniqueness.

Consequently divisibility of $x-3$ by $p>11$ detects exactly the selected primes, since at every other such prime $x-3$ reduces to $-1$. Since $x$ is specified intrinsically, different selections give nonisomorphic rings.

## The computational statement

Apply the [integer specialization argument](../OracleJumpsInTheMultipleZetaField/) to impose the ordinary computably enumerable relation on input and a positive integer $h$ recording a finite accepting computation with guessed oracle replies. Specifically $h$ is the product of the distinct primes $p_{i,b}$ for the queries $i$ and guesses $b$ in that transcript. With $v$ specified by the preceding three tests impose
$$
v-3=h y.
$$
This holds for some $y$ exactly when every guess is true, by pairwise comaximality and the prime test. The empty transcript uses $h=1$. This gives the lower bound and, for a fixed universal machine, one equation by introducing intermediate variables and summing squares of quadratic differences in the real field. Conversely the generators can be enumerated relative to $S$ and equality checked in the rational function field using the effective presentation. Searching witness tuples gives the upper bound.

In particular even knowing the whole compatible family of congruence quotients up to isomorphism cannot determine the Turing degree of the integer-coefficient Hilbert tenth problem in this class.
