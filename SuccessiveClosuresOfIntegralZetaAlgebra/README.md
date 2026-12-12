# Two successive complete integral closures of the integral multiple zeta algebra

Write $A$ for the integral span of all convergent numerical multiple zeta values including $1$, and $K$ for its fraction field. For a domain $R\subset K$ with fraction field $K$, write
$$
R^*=\{x\in K :\ \exists\,0\ne b\in R,\quad bx^j\in R\ \text{for every }j\ge0\}.
$$
This is its complete integral closure, or ring of almost integral elements.

**Conditional written theorem.** The successive enlargements satisfy
$$
A\subsetneq A^*=\overline A\subsetneq (A^*)^*=( (A^*)^*)^*,
$$
where $\overline A$ denotes ordinary normalization. The first extension is subintegral with zero conductor. The second has conductor equal to the positive-weight ideal of $\overline A$. We describe both rings by coefficient inequalities and compute the second quotient prime by prime.

Assume the [numerical Hoffman basis theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156) of OpenAI's December 12 release and [Hirose's Theorem 4](https://arxiv.org/pdf/2610.23719#page=2), through the [integral multiple zeta basis](../IntegralMultipleZetaAlgebra/README.md). Thus $B=A\otimes\mathbb Q=\mathbb Q[t,z_1,z_2,\ldots]$, with $t=\zeta(2)$ and divided power generators $z_i$.

## Coefficient tests

For $X^\beta=t^n\prod_i z_i^{\alpha_i}$ and a prime $p$, set
$$
q=\lfloor 2n/(p-1)\rfloor,\qquad
d_p(\beta)=q+v_p(q!)-nv_p(24)+\sum_i v_p(\alpha_i!),
$$
$$
\lambda_p(\beta)=
\left(\frac{2p}{(p-1)^2}-v_p(24)\right)n+
\sum_i\frac{\alpha_i}{p-1}.
$$
All sums have finite support. For a polynomial in $B$ apply the following tests to every nonzero term $cX^\beta$ and every prime. All rings require an integer constant coefficient.

| Ring | Requirement for nonconstant terms |
|---|---|
| $A$ | $v_p(c)+d_p(\beta)\ge0$ |
| $C=\overline A=A^*$ | $v_p(c)+\lambda_p(\beta)>0$ |
| $W=C^*$ | $v_p(c)+\lambda_p(\beta)\ge0$ |

The first line is the integral basis formula. The other two lines define subrings by additivity of $\lambda_p$. For nonzero $\beta$ the difference $\lambda_p-d_p$ is strictly positive. More precisely, writing $s_p$ for base-$p$ digit sum, it equals
$$
\frac{p}{p-1}\left(\frac{2n}{p-1}-q\right)
+\frac{s_p(q)+\sum_i s_p(\alpha_i)}{p-1}.
$$
Thus on any fixed finite set of variables the difference is at most logarithmic in total degree for fixed $p$.

Each nonconstant monomial in $C$ has all sufficiently high powers in $A$. Only primes dividing its coefficient denominator need checking. At those primes the strictly positive margin grows linearly and eventually dominates the logarithmic difference. Adjoining any such monomial is a subintegral extension. Indeed the adjunction is integral and, in any residue field, the image of the monomial is determined by two consecutive high powers. It is zero if the first vanishes, and otherwise is their ratio. Thus there is exactly one prime above each prime and its residue field does not change. Finite compositions and directed unions retain this property. It follows that $C$ is integral and subintegral over $A$.

## Why a zero margin obstructs almost integrality

For each prime $p$ the minimum of $v_p(c)+\lambda_p(\beta)$ over nonzero terms gives a valuation $\nu_p$ on $K$. Indeed on the finite set of variables involved, scale each variable by an element of the specified valuation after adjoining a sufficiently divisible root of $p$. Multiplicativity then follows by reducing normalized polynomials modulo the maximal ideal and using the absence of zero divisors.

If $0\ne b\in A$ and $bf^j\in A$ for all $j$, then $f\in B$. This follows by clearing a reduced rational function in the unique factorization domain $B$, since a nonconstant denominator would have arbitrarily high powers dividing $b$. Also $\nu_p(f)\ge0$ for all $p$, by taking arbitrarily large $j$. Thus $f\in W$.

Suppose some nonconstant monomial of $f$ has zero margin at $p$. On the finite supports of the terms minimizing $\nu_p$ in $f$ and $b$, choose a common positive generic linear functional on exponents. Let $\alpha$ and $\gamma$ be its respective unique maximizers there. Since the functional is positive, $\alpha\ne0$. In $bf^j$ the coefficient of $X^{\gamma+j\alpha}$ has margin exactly $\nu_p(b)$ for every $j$. Indeed among products of minimum valuation only the selected extreme terms can contribute to that exponent, and all other contributions have strictly larger margin. In particular
$$
\lambda_p(\gamma+j\alpha)-d_p(\gamma+j\alpha)\le\nu_p(b)
$$
would hold for all $j$.

This is impossible. In any $z_i$ coordinate where $\alpha_i>0$ the digit sum of $\gamma_i+j\alpha_i$ is unbounded. In fact in $[0,M]$ there are only $O((1+\log M)^k)$ integers with digit sum at most a fixed $k$, by choosing the positions of at most $k$ powers of $p$, whereas the progression has positive density. If the positive coordinate is instead the $t$ coordinate, use the same counting argument on the integers $\lfloor 2(\gamma_t+j\alpha_t)/(p-1)\rfloor$. They grow linearly and have bounded repetition. Either case contradicts the digit formula. Thus $A^*\subset C$, proving equality with $C$ and the normalization since every integral element is almost integral.

## The second closure and the two conductors

The same denominator and valuation arguments give $C^*\subset W$ and $W^*\subset W$. Conversely, for every $f\in W$ and every $j\ge0$ one has $t f^j\in C$ since $t$ has strictly positive margin at every prime. Hence $C^*=W=W^*$.

The conductor $(A:C)$ is zero. Given nonzero $b\in A$ choose a fresh variable $z_i$ and let $k=2^j-1$. The element $z_i^k/2^{k-1}$ belongs to $C$ by the strict inequalities. Its allowance in $A$ at two is $v_2(k!)=k-j$. For any fixed nonzero coefficient of $b$, the added denominator exceeds the added allowance by $j-1$, unbounded as $j$ increases. No cancellation is possible because $z_i$ was fresh. This proves the claim and strictness of the first inclusion.

Every element of $C$ with zero constant term multiplies $W$ into $C$. If the constant term is a nonzero integer, choose a prime $p$ not dividing it and a fresh variable $z_i$. Then $z_i^{p-1}/p\in W\setminus C$, and multiplication by the given element retains a term with zero margin. Thus $(C:W)=C_+$, the positive-weight ideal of $C$, and the second inclusion is strict.

## The quotient at the second step

For each prime let $M_p$ be the monoid of exponents $\beta$ for which $\lambda_p(\beta)$ is an integer. Write $\mathbb F_p[M_p]_+$ for the span of its nonconstant monomials. Then additively
$$
W/C_+\simeq \mathbb Z\oplus\bigoplus_p\mathbb F_p[M_p]_+ .
$$
The integer summand acts by reduction at each prime. Products within a prime are the monoid ring products and products between distinct primes vanish.

Indeed at $p$ keep the coefficients of terms with $\beta\in M_p$ after multiplying by $p^{\lambda_p(\beta)}$ and reducing modulo $p$. This is multiplicative because a zero-margin product can only arise from two zero-margin factors, which necessarily have integral slopes. Alongside the integer constant term, these maps have joint kernel $C_+$. Every positive exponent has strictly positive slope, so a given polynomial has nonzero nonconstant reductions at only finitely many primes. Conversely $p^{-\lambda_p(\beta)}X^\beta$ for nonzero $\beta\in M_p$ realizes the corresponding basis vector at $p$ alone. This proves the quotient description.
