# Real exponentiation with computable period constants

## 1. A relative decision theorem

Let $F$ denote the algebraic closure in $\mathbb C$ of the field generated over the algebraic numbers by $2\pi i$, abelian periods and convergent multiple zeta values, as in [Long and Le Blanc, §1](https://hexagonmath.org/pdf/2612.01535v1). Put $B=F\cap\mathbb R$. All exponentials in the decision problems are real.

**Arithmetic input.** We assume the $F_{\rm ab}$ case of Theorem 1.1 of that preprint, with its external hypotheses. More precisely, we need only the following consequence. For any rationally independent list of real numbers $x_1,\ldots,x_s$, the forms

$$
dx_j-\frac{d\exp(x_j)}{\exp(x_j)}
$$

are linearly independent over $\mathbb C$ in $\Omega^1_{\mathbb C/F}$. Indeed the real span over $\mathbb Q$ has zero intersection with $2\pi i\mathbb Q$. The assertion involves algebraic differentials, not derivatives of analytic functions. All conclusions using it below are conditional.

**Theorem A.** Let $c=(c_j)$ be any uniformly computable sequence in $B$, presented by an algorithm for approximations with guaranteed errors. Write $Z(c)$ for the set of integer polynomials, with finitely many indexed arguments, that vanish on the corresponding entries of $c$. Then

$$
\operatorname{Th}(\mathbb R,<,+,\cdot,\exp,(c_j))\equiv_T Z(c).
$$

In fact the reduction from theory to equalities works by enumeration from **positive** answers, for both truth and falsity. In particular the theory is decidable precisely when the true polynomial identities are computably enumerable. For a fixed finite list of computable constants in $B$ it is always decidable, without a uniformity claim in the list.

**Theorem B.** With the additional arithmetic inputs of Long and Le Blanc, Proposition 9.1 and Theorem 9.2, the following expansion has decidable full first-order theory in one uniform language.

* The ordered real field with unrestricted real exponentiation.
* Constants for $\pi$, for $\Gamma(r)$ at every rational argument away from the poles, and for every $\zeta(2j+1)$ with $j\ge1$.

The last item here means named values, not function symbols for Gamma or zeta. Positive real powers and real logarithms are already definable. In particular sentences may have arbitrary quantifier alternations and nested exponentials involving the constants.

## 2. Definability inside the real part of the period field

Write $\operatorname{dcl}$ for definable closure in the real exponential field. We first show that for every $S\subseteq B$,

$$
B\cap\operatorname{dcl}(S)
=\{b\in B:b\text{ is algebraic over }\mathbb Q(S)\}.
$$

The inclusion from right to left follows by ordering the real roots. Conversely take $b$ transcendental over $\mathbb Q(S)$. There is a derivation of $B$ over $\mathbb Q(S)$ taking $b$ to $1$, by extending to a transcendence basis and using separability. Extend this arbitrarily to a derivation $\delta$ of $\mathbb R$.

For a rational basis of the additive group of $\mathbb R$, viewed as a vector space over $\mathbb Q$, the corresponding discrepancy forms of §1 are independent already in $\Omega^1_{\mathbb R/B}$, by mapping to $\Omega^1_{\mathbb C/F}$ and testing finite sublists. Define a real-linear functional on these basis-indexed forms by assigning to the form at $x$ the value

$$
-\delta(x)+\delta(\exp x)/\exp x.
$$

Extend linearly to the entire space of differentials. The corresponding derivation over $B$, added to $\delta$, gives a derivation $\partial$ with $\partial(\exp x)=\exp(x)\partial(x)$ for every real $x$. This holds first on the chosen basis and then everywhere by rational additivity of the discrepancy, using the product rule. We still have $\partial(S)=0$ and $\partial(b)=1$.

By [Jones and Wilkie, arXiv version, Definition 3.1 and Theorem 3.2](https://arxiv.org/pdf/math/0701523), any element of real exponential definable closure over $S$ occurs in a tuple solving a square nonsingular system over finitely many parameters from $S$, built from the basic functions by the indicated algebra operations and partial derivatives. This applies to the real exponential by model completeness and local restriction to the polynomially bounded restricted analytic structure. Here the partial derivatives remain exponential expressions. Applying $\partial$ to the equations gives the invertible Jacobian times the vector of derivatives of the solution equal to zero. Thus $b$ cannot belong to the closure.

In particular $\pi$ is not parameter-free definable in this real structure under the rank hypothesis. The role of reality is essential. The complex exponential kernel would contribute a period relation.

## 3. The algorithm

The arithmetic input implies real Schanuel by bounding the dimension of the span of the forms by the transcendence degree of the arguments and exponentials over $F$, hence also over $\mathbb Q$. The Macintyre–Wilkie theorem (*On the decidability of the real exponential field*, 1996) therefore supplies a decision algorithm for the language without the additional constants.

Replace the constants in a sentence by a tuple of variables, obtaining $\varphi(x)$, and write $a$ for the actual tuple. Enumerate finite systems of integer polynomial equalities $P(x)=0$ known to hold at $a$ and rational open boxes $U$ certified to contain $a$ by approximation. For each such pair use the base algorithm on both sentences

$$
\forall x\ ((x\in U\land P(x)=0)\ \Longrightarrow\ \psi(x)),
\qquad \psi=\varphi,\ \neg\varphi.
$$

The first affirmative test decides the original sentence. The checks can be dovetailed. The only equality data requested are positive instances of $Z(c)$.

For termination, permute the tuple as $(t,y)$ where $t$ is a transcendence basis for its coordinates over $\mathbb Q$. This choice is only for the proof. For each $y_i$ choose a polynomial equation over $\mathbb Z[t]$ having $y_i$ as a simple root, by clearing denominators of a separable minimal polynomial. On a sufficiently small rational box about $(t,y)$ their common zeros form the graph of a single semialgebraic branch over a neighbourhood of $t$. One can shrink the base box to ensure this by the implicit function theorem and separation from the other roots. The graph is definable over the rationals by those equations and box bounds.

On that branch the truth set of $\varphi$ pulls back to a parameter-free definable subset of the base box. Its relative boundary has smaller dimension by o-minimality. No such set of smaller dimension can contain $t$. Indeed a lower-dimensional cell expresses some coordinate as a definable function of preceding ones, contrary to §2 and independence. Thus a smaller rational box certifies a constant truth value. For an empty basis the chosen roots are isolated directly. This proves termination.

The reverse reduction just asks an atomic sentence. For finite $c$, the vanishing ideal over the rationals is finitely generated and membership is decidable given generators by Gröbner bases. This proves Theorem A.

## 4. Computing the equalities in Theorem B

All the constants are uniformly computable. For positive rational arguments one may use the defining Gamma integral with a power substitution at zero and an exponential tail estimate at infinity. The shift formula treats other arguments. The zeta series has the integral tail bound. Membership in $B$ for the Gamma values follows from the Fermat-curve computation in [Long and Le Blanc, §9.2](https://hexagonmath.org/pdf/2612.01535v1).

Reduce any finite query using the Gamma recurrence to rational coefficients and positive Gamma arguments $j/N$ strictly between zero and one, with common denominator $N\ge2$. Assign $\pi$ the constant column one on $(\mathbb Z/N)^\times$, and $\Gamma(j/N)$ the column with entries $\{uj/N\}$ indexed by units $u$, using fractional parts. Assign a monomial the sum of its columns with multiplicities, together with the vector of its odd-zeta exponents. By [Long and Le Blanc, Theorem 9.2](https://hexagonmath.org/pdf/2612.01535v1), vanishing is equivalent to cancellation within each equal-label class, after taking account of the algebraic ratios of its monomials.

Here the ratios can be **computed exactly**. In the proof of Proposition 9.1, the rational kernel of the column map is spanned by the formal reflection and multiplication relations (9.2). More explicitly the quotient by the symbol of $\pi$ retains only odd characters under the unit group. For an odd character of conductor $f$, each exact denominator divisible by $f$ supplies at most one copy. Summing the multiplication relation against that character expresses the copy at denominator $dp$ through the one at $d$ whenever $f\mid d$ and $dp\mid N$. Indeed the lifts of exact denominator $dp$ occur once each, and any remaining lifts have denominator $d$. Thus the multiplicity is at most one. The full column rank of Proposition 9.1 gives equality of the rational kernel with the listed relations, including the one-dimensional case $N=2$.

Solve the finite rational linear system for each exponent difference and clear denominators. The actual multiplicative factors come from

$$
\Gamma(x)\Gamma(1-x)=\pi/\sin(\pi x),\qquad
\prod_{j=0}^{p-1}\Gamma((x+j)/p)
=(2\pi)^{(p-1)/2}p^{1/2-x}\Gamma(x).
$$

The residual factors after separating powers of $\pi$ are computable positive algebraic numbers by roots of unity and real root extraction. Taking the unique positive root undoes denominator clearing. Dividing each class by one of its monomials thus leaves an exact real algebraic zero test. This proves Theorem B.

## 5. Multiple zeta values and the limit of the reduction

Let $c$ instead list all convergent multiple zeta values. They are uniformly computable by bounding the inner harmonic sums at outer index $n$ by $(1+\log n)^{d-1}$ in depth $d$ and the outer term by $1/n^2$ in the convention with outer exponent at least two. Under §1, the full theory with these names has precisely the Turing degree of rational **linear** zero testing on multiple zeta values including the empty value $1$. Indeed products expand effectively by partitioning the summation indices according to their relative orders and coincidences. This is the stuffle product.

Assuming also the numerical Hoffman basis statement across weights in [the OpenAI theorem inventory](https://github.com/openai/math/blob/main/lean/docs/382.md), this is exactly the degree of computing rational coordinates in that basis. A linear equality oracle finds each expansion by search, since existence is guaranteed. Conversely the expansions decide equality by independence. This equivalence makes no claim that numerical approximation alone recovers unbounded rational coefficients.

Even with only rational names, uniform computability of the reals by itself cannot replace the equality hypothesis. Given a computably enumerable set $W$, name $2^{-s}$ at index $j$ if $j$ first enters at stage $s\ge1$, and zero otherwise. These reals are uniformly computable by simulation at the requested precision. An oracle for $W$ recovers each rational exactly, and testing against zero recovers $W$. Thus all computably enumerable Turing degrees occur. There are no others, since nonvanishing is enumerable by approximation.
