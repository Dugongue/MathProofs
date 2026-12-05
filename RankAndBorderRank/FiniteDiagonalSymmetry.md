# Finite diagonal symmetry suffices for a torus-invariant replacement

Let $K$ be algebraically closed. For a fixed $n\ge2$ and $k\ge1$, keep the $nk$ row factors of the external power $P_n^{\otimes k}$ independent. Put $C=2^{n-1}$. Choose an integer $q\ge3$ prime to the characteristic, and set $G=(\mu_q(K))^{nk}$. One copy of $\mu_q(K)^n$ acts by simultaneous diagonal coordinate scaling in the rows of each permanent block, independently between blocks.

**Theorem.** Let $S\le G$. Every finite $S$-invariant apolar scheme $Z$ for $P_n^{\otimes k}$ has

$$
\operatorname{length}(Z)\ \ge\ C^k/[G:S].
$$

Consequently the canonical fully torus-invariant scheme of length $C^k$ replaces $Z$ at cost at most $[G:S]$. A sequence of schemes invariant under subgroups of subexponential index in $G$ admits a torus reduction with subexponential length cost. In particular invariance under $G$ itself gives the sharp unrestricted candidate bound within that class. In characteristic two one may use $q=3$.

## Why the finite characters suffice

Fix an anchor label $a_i$ in each row of a single permanent block. For a permutation word $\sigma$, the partial weights form the set

$$
D(a,\sigma)=
\left\{\sum_{i\in I}(e_{\sigma(i)}-e_{a_i}):I\subseteq [n]\right\}.
$$

Reduction modulo $q$ is injective on this set, even though it may identify subsets whose original weights already agreed. In fact the difference between two subsets assigns a coefficient in $\{-1,0,1\}$ to every edge $a_i\to\sigma(i)$. Each vertex has indegree one, so every connected component consists of one cycle and attached trees. A collision modulo $q$ is a circulation modulo $q$. Successive deletion of leaves gives zero coefficients on the trees. Around a cycle the coefficients agree modulo $q$. Since the three possible coefficients are distinct modulo $q$, they also agree as integers. Thus the difference is an integral circulation and the original two weights agree. The same reasoning includes loops.

Use the cycle-tail estimate proved in the torus-invariant argument. In the precise form needed here, for every anchor tuple and every integer $u\ge0$,

$$
\#\{\sigma: |D(a,\sigma)|\le u\}\ \le\ \frac{n!}{C}\,u.
$$

Order the permutation words by increasing size of their partial weight sets. Give each word one unit of mass, distributed among its partial weights modulo $q$, with each character having capacity $n!/C$. At step $i$, the word's character set has capacity at least $i$ by the estimate and injectivity modulo $q$. The earlier words have used at most $i-1$ units in total. Thus one can allocate the next unit. Tensoring the allocations for $k$ blocks allows one unit of mass for each permutation tuple, with at most $(n!/C)^k$ units landing at any character of $G$. This works for every fixed anchor tuple in the $nk$ rows.

## Local lengths on a support orbit

Split the finite support into $S$-orbits. For an orbit $O$, choose in every row a coordinate that is nonzero on the projection of one point, hence nonzero in that row over the whole orbit. These are unit anchors on its finite algebra $A_O$. An evaluation functional $\lambda_O$ gives the contribution of this orbit to the tensor in these coordinates. Every permutation tuple has the same character $\chi_O$ as an element of $A_O$. In fact it uses every label once in each block, and the contribution of the normalization denominators depends only on the chosen anchors. Replace $\lambda_O$ by

$$
f\longmapsto |S|^{-1}\sum_{s\in S}\chi_O(s)^{-1}\lambda_O(s\cdot f).
$$

The new functional has the same values on the products for permutation tuples. It satisfies $\lambda_O(s\cdot f)=\chi_O(s)\lambda_O(f)$, where $\lambda_O$ now denotes the new functional.

Let $x$ be one support point of $O$ with stabilizer $H\le S$. For a permutation tuple, its local evaluation is nonzero at all points of $O$ or at none: translating the corresponding word product multiplies it by $\chi_O(s)$, and applying the equivariant functional cancels that scalar. Denote by $M_O$ the number of such tuples with nonzero local contribution. For any one of them, the entire product of its normalized row functions is nonzero in $A_x$. Each partial product is therefore nonzero there. In the $H$-character grading of the algebra $A_x$, those partial products furnish nonzero spaces at the restrictions of all their $G$-characters.

Restrict the allocation to those $M_O$ tuples and count the characters of $H$ it uses. The restriction map of characters of finite abelian groups has fibers of size $[G:H]$. It follows that

$$
\dim_K A_x\ \ge\ \frac{M_O}{(n!/C)^k[G:H]}.
$$

All points in $O$ have equal local lengths, and $O$ has size $[S:H]$. Thus its contribution to the total length is at least $M_O/((n!/C)^k[G:S])$. The sum of the $M_O$ is at least $(n!)^k$: every permutation tuple has coefficient one in the given tensor, which requires a nonzero contribution on some support orbit. Summing proves the bound.

For the replacement use the algebra with one square-zero coordinate per non-anchor label and per copy, and use its common coordinate list in every row of that copy. Its coefficients are given by the functional extracting the product of all variables. Its relations are invariant under the full diagonal torus and its length is $C^k$.

## Symmetrizing only a short range of high degrees

Suppose a punctual scheme in the common $e_1$ chart has a homogeneous ideal $I$ in the affine row-coordinate polynomial ring $R$. Write $r=\dim_K R/I$ and $N=kn(n-1)$ for the number of non-anchor coordinate variables. Assume all degrees above $D$ belong to $I$, and every component $I_i$ for $i\le D-h$ is stable under $S\le G$, with $0\le h\le D$. Then there is a torus-invariant replacement of length at most

$$
[G:S]\,\binom{N+h}{h}\,r.
$$

Take the scheme-theoretic union of the $S$-translates, defined by $J=\bigcap_{s\in S}sI$. It contains the original scheme, so its Segre span still contains the tensor. In degrees at most $D-h$, its quotient has the same Hilbert function as $R/I$. In degree $D-h+i$, for $1\le i\le h$, multiplication gives a surjection

$$
(R/J)_{D-h}\otimes_K R_i\twoheadrightarrow (R/J)_{D-h+i}.
$$

The source has dimension at most $r\binom{N+i-1}{i}$. Higher degrees than $D$ vanish, so the union length is at most $\binom{N+h}{h}r$ by summing the dimension bounds. Apply the finite symmetry theorem to this union. The same degree argument works directly for a union over the full torus by intersecting all translates, since all ideals contain the common truncation in degrees exceeding $D$. At fixed $n$, the multiplier is subexponential when $h=o(k)$ and the group index is subexponential.

## Cycle-tail estimate used in the allocation

An integral circulation can only identify the full and empty choice on any cycle. Thus

$$
|D(a,\sigma)|/2^n=\prod_{\gamma}(1-2^{-|\gamma|})
$$

over the cycles of the anchor graph. Reverse the arrows so each vertex has out-degree one, writing $f(\sigma(i))=a_i$. A uniform random $\sigma$ produces a uniform random function with the prescribed image multiplicities, because every such function has the same number of preimages. Conditional on its set of cyclic vertices, the restriction of $f$ to them is a uniform random permutation. To see this, hold the non-cyclic edges fixed. Replacing the permutation of the cyclic vertices preserves the image multiplicities, and all other vertices still flow into the same cyclic set. It follows that the requisite estimate is $\Pr(X\le x)\le 2x$ for the cycle factor $X=\prod_\gamma(1-2^{-|\gamma|})$ of a uniform permutation of any size. An exact proof follows.
For a uniform permutation on $m$ letters let $C_\ell$ count its cycles of length $\ell$, and write

$$
h_\ell=-\log_2(1-2^{-\ell}),\qquad
Y=\sum_{\ell=1}^m h_\ell C_\ell .
$$

The claim is $\Pr(Y\ge y)\le 2^{1-y}$ for $y\ge1$. The other values of $y$ give a trivial bound. Sizes 0, 1 and 2 are immediate from the cycle types.

For $y\ge5$, the permutation cycle counting formula gives

$$
\mathbf E[4^Y]=[z^m]\frac{1}{1-z}
\exp\left(\sum_{\ell\ge1}\frac{(1-2^{-\ell})^{-2}-1}{\ell}z^\ell\right).
$$

By positivity the coefficient is at most the exponential factor evaluated at one. The contribution of $\ell=1$ to its exponent is 3. For $0\le u\le1/4$, $(1-u)^{-2}-1\le(28/9)u$, and $\sum_{\ell\ge2}2^{-\ell}/\ell\le1/4$. The exponential factor is therefore less than $e^4<64$. Markov's inequality gives $64\,4^{-y}\le 2^{1-y}$ for $y\ge5$. [Cycle counting for permutation characteristic polynomials](https://doi.org/10.1214/12-AAP862)

For $1\le y<5$, define the rounded integer costs $c_\ell=\lceil100h_\ell\rceil$ for $1\le\ell\le12$, and put $V=\sum_{\ell\le12}c_\ell C_\ell$. The checker uses the upper bounds

$$
(c_1,\ldots,c_{12})=(100,42,20,10,5,3,2,1,1,1,1,1).
$$

They are verified by the integer inequalities $(2^\ell-1)^{100}2^{c_\ell}\ge2^{100\ell}$. Also $h_\ell\le(5/3)2^{-\ell}$ for $\ell\ge2$, since $-\log_2(1-u)/u$ is increasing on $0<u<1$ and its value at $1/4$ is less than $5/3$, as witnessed by $4^{12}<2^5\,3^{12}$.

For $m\le300$ the contribution from cycles of length at least 13 is at most $(300/13)(5/3)2^{-13}<1/50$. For all $m$ its expectation is at most $(5/3)2^{-12}/13$, since a uniform permutation has expected cycle counts $1/\ell$ in every available length. Thus the probability that this contribution exceeds $1/50$ is less than $1/500$.

For $m>300$ the rounded cost distribution can be estimated against independent Poisson variables $N_\ell$ of means $1/\ell$, $1\le\ell\le12$. Write $H=\sum_{\ell\le12}1/\ell$, $Q=\sum_{\ell\le12}(5/4)^\ell/\ell<10$. For small-cycle counts $b_\ell$ with total occupied size $s=\sum_{\ell\le12}\ell b_\ell$, the exact probability is

$$
\frac{d_{m-s}}{\prod_{\ell\le12}\ell^{b_\ell}b_\ell!},\qquad
d_j=[z^j](1-z)^{-1}\exp\left(-\sum_{\ell\le12}z^\ell/\ell\right).
$$

The Poisson probability has the same denominator with numerator $e^{-H}$. For $s\le150$, the absolute difference in the numerators is at most $(4/5)^{150}e^Q$: bound the absolute coefficient tail of the last exponential by evaluating its positive majorant at $5/4$. The sum of the reciprocals of the denominators over all tuples is $e^H<81$. The Poisson probability of $s>150$ is at most $(4/5)^{150}e^{Q-H}$ by the exponential moment at $5/4$. Therefore the probability of any event in the small-cycle counts is at least its Poisson probability minus $82\cdot2^{16}(4/5)^{150}<1/1000$. Discarding the event $s>150$ for the permutation suffices for this one-sided bound. The two error allowances for the rounded cost and long cycles total less than $3/1000$.

Write $j=\lfloor4y\rfloor$. Outside the long-cycle error event, $Y\ge y$ implies $V\ge25j-2$. The checker verifies that this rounded-cost tail in sizes $3\le m\le300$ is at most $2^{1-(j+1)/4}$ for $4\le j\le19$. It uses the integer recurrence obtained by removing the cycle containing label 1. A removed cycle of length $\ell$ has $(m-1)!/(m-\ell)!$ choices, and contributes cost $c_\ell$ for $\ell\le12$ and zero otherwise. For $m>300$ the checker verifies the same tail bound for the Poisson rounded cost plus $3/1000$. Its mass generating function is

$$
e^{-H}\exp\left(\sum_{\ell\le12}z^{c_\ell}/\ell\right).
$$

The checker lower-bounds the mass below $25j-2$ by replacing $e^{-H}$ with $1/23$ and computing the coefficients of the exponential by differentiation. The rational estimates $H<25/8$, $e^{25/8}<23$, and $e^4<64$ are checked by bounded Taylor series with geometric remainder. All comparisons with $2^{1-(j+1)/4}$ are reduced to rational inequalities by taking fourth powers. Since $y<(j+1)/4$, this completes the estimate in every size.


## Exact checker

~~~python
"""Exact replay of the finite inequalities in the all-size cycle tail bound."""

from fractions import Fraction
from math import factorial


LIMIT = 300
COSTS = (100, 42, 20, 10, 5, 3, 2, 1, 1, 1, 1, 1)
QUARTERS = range(4, 20)
CUTOFF = max(25 * j - 2 for j in QUARTERS)


def exp_upper(x, degree=24):
    partial_sum = sum(x**j / factorial(j) for j in range(degree + 1))
    first_omitted = x ** (degree + 1) / factorial(degree + 1)
    return partial_sum + first_omitted / (1 - x / (degree + 2))


def check_constants():
    for length, cost in enumerate(COSTS, 1):
        assert ((1 << length) - 1) ** 100 * (1 << cost) >= 1 << (100 * length)
    assert 4**12 < 2**5 * 3**12
    assert Fraction(LIMIT, 13) * Fraction(5, 3) / 2**13 < Fraction(1, 50)
    assert Fraction(50 * 5, 3 * 13 * 2**12) < Fraction(1, 500)
    h = sum(Fraction(1, length) for length in range(1, 13))
    q = sum(Fraction(5, 4) ** length / length for length in range(1, 13))
    assert h < Fraction(25, 8) and q < 10
    assert exp_upper(Fraction(25, 8)) < 23
    assert exp_upper(Fraction(4)) < 64
    assert 82 * 2**16 * Fraction(4, 5)**150 < Fraction(1, 1000)


def tail_fits(probability, quarter):
    """Test p <= 2**(1-(quarter+1)/4) without using logarithms."""
    return probability**4 * (1 << (quarter - 3)) <= 1


def check_finite_permutations():
    factorials = [factorial(i) for i in range(LIMIT + 1)]
    coefficients = [[1] + [0] * (CUTOFF - 1)]
    weighted_prefixes = [coefficients[0][:]]
    for size in range(1, LIMIT + 1):
        high = factorials[size - 1]
        row = [0] * CUTOFF
        for length, cost in enumerate(COSTS[:size], 1):
            multiplicity = high // factorials[size - length]
            predecessor = coefficients[size - length]
            for degree in range(cost, CUTOFF):
                row[degree] += multiplicity * predecessor[degree - cost]
        if size >= 13:
            multiplicity = high // factorials[size - 13]
            for degree, count in enumerate(weighted_prefixes[size - 13]):
                row[degree] += multiplicity * count
        coefficients.append(row)
        weighted_prefixes.append([
            size * prior + current
            for prior, current in zip(weighted_prefixes[-1], row)
        ])
        if size >= 3:
            for quarter in QUARTERS:
                safe = sum(row[:25 * quarter - 2])
                probability = Fraction(factorials[size] - safe, factorials[size])
                assert tail_fits(probability, quarter), (size, quarter)


def check_poisson_limit():
    # This starts with 1/23, a strict lower bound on exp(-H_12).
    coefficients = [Fraction(1, 23)] + [Fraction(0)] * (CUTOFF - 1)
    for degree in range(1, CUTOFF):
        coefficients[degree] = sum(
            Fraction(cost, length * degree) * coefficients[degree - cost]
            for length, cost in enumerate(COSTS, 1) if degree >= cost
        )
    for quarter in QUARTERS:
        safe = sum(coefficients[:25 * quarter - 2])
        probability = 1 - safe + Fraction(3, 1000)
        assert tail_fits(probability, quarter), quarter


if __name__ == "__main__":
    check_constants()
    check_finite_permutations()
    check_poisson_limit()
    print("All finite inequalities in the all-size cycle tail proof verified.")
~~~
