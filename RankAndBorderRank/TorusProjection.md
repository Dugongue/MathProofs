# Torus-invariant apolar schemes for external permanent powers

Let $P_n^{\otimes k}$ denote the external product with all $nk$ row slots retained. In each copy let $(K^\times)^n$ act simultaneously on its $n$ row factors by coordinate scaling, with independent tori for distinct copies. Work over an algebraically closed field.

**Theorem.** A finite apolar scheme for $P_n^{\otimes k}$ which is invariant under this torus has length at least $2^{(n-1)k}$ for all $n,k$. The one-point case has an elementary tree argument. The arbitrary-support case uses an all-size permutation estimate with a finite rational certificate.

## Partial permutation weights

The connected torus acts trivially on the finite support as a set. Each support point is therefore a tuple of coordinate points in the row spaces. The local coordinate algebra $A$ of a component has a weight-space decomposition for the torus. Write $a_i$ for the coordinate at its support in row $i$ of one copy, and choose the chart whose coordinate $a_i$ is one. The variable for label $j$ in row $i$ has weight $e_j-e_{a_i}$, up to a uniform change of sign according to the convention for the torus action on functions.

Given a permutation word $\sigma$, let

$$
D(a,\sigma)=
\left\{\sum_{i\in I}(e_{\sigma(i)}-e_{a_i}): I\subseteq[n]\right\}.
$$

Whenever the local functional contributes a nonzero coefficient to a permutation word in the external product, the product of its chart variables is nonzero. Consequently every partial product in these variables is nonzero. Each distinct weight in the product of the sets $D(a,\sigma)$ for the $k$ copies then gives a nonzero weight space of $A$.

Form the directed graph with edges $a_i\longrightarrow\sigma(i)$. Every vertex has indegree one and each component consists of a directed cycle and attached trees. Equality of two partial weights means that the difference of their selected edge sets is an integral circulation. A circulation vanishes on tree edges by successively removing leaves. On a directed cycle it has a constant coefficient, so two different edge subsets on that cycle have equal weight exactly when they are the entire cycle and the empty set. Thus

$$
|D(a,\sigma)|=2^{n-\sum_\gamma|\gamma|}
\prod_\gamma(2^{|\gamma|}-1),
$$

with the product over the directed cycles, including loops.

## One support point

Every permutation word contributes on the only local component. For each copy there is a permutation whose graph gives at least $2^{n-1}$ partial weights. If all $a_i$ are distinct, use a single $n$-cycle, giving $2^n-1$ weights. Otherwise choose a root label $j$ with multiplicity $m_j\ge 2$ among the anchors, and give it a loop. The remaining graph is a rooted tree with outgoing degree $m_j-1$ at the root and $m_l$ at each other vertex $l$. Such a tree exists by the Prüfer degree formula: take undirected degree $m_j-1$ at the root and $m_l+1$ at the other vertices, then orient away from the root. The outgoing edges can be assigned to the rows having the respective anchors; the endpoints give a permutation. The $n-1$ tree edges have independent incidence vectors. The case $n=1$ is immediate. Independence of the tori across blocks yields at least $2^{(n-1)k}$ distinct weights.

## Arbitrary support

Put $c=2^{n-1}$. For any anchor tuple $a$, consider the inequality

$$
\#\{\sigma\in S_n:|D(a,\sigma)|\le u\}\ \le\ n!\,u/c
\qquad \text{for every nonnegative integer }u.
\tag{1}
$$

If (1) holds, give each permutation one unit of mass and each possible weight capacity $n!/c$. Process permutations in increasing order of $|D(a,\sigma)|$, and assign each unit of mass among the corresponding weights. At the $i$-th permutation, those weights have total capacity at least $i$ by (1). Earlier permutations have used at most $i-1$ units, so there is room for the next unit. Tensoring the assignments across blocks gives one unit of mass per permutation tuple and capacity at most $(n!/c)^k$ per weight tuple.

Apply this argument separately at each local component of $Z$, retaining just the permutation tuples to which that component contributes nonzero coefficients. If there are $M$ such tuples, its algebra has at least $M/(n!/c)^k$ distinct nonzero weight spaces. Every permutation tuple contributes at some component because its coefficient in the given tensor is one. Summing the local dimensions proves the bound $c^k$.

To verify (1), write $f(\sigma(i))=a_i$. Uniform $\sigma$ induces a uniform random function $f:[n]\to[n]$ with the prescribed image multiplicities, since the fibers of the map $\sigma\mapsto f$ all have cardinality $\prod_j m_j!$. Conditional on the set $C$ of cyclic vertices, the restriction $f|_C$ is a uniform permutation of $C$. Indeed, any permutation of $C$ uses one preimage at each vertex of $C$, and the allowed remaining edges are precisely those which eventually reach $C$, irrespective of which permutation was placed on $C$. The cycle formula gives

$$
\frac{|D(a,\sigma)|}{2^n}=
\prod_{\gamma\text{ a cycle of }f|_C}(1-2^{-|\gamma|}).
$$

The probability estimate in the next section says that the proportion of permutations on any $m$ letters whose product on the right is at most $x$ is at most $2x$ for every $x\ge0$. Conditioning on $C$ proves (1) in all sizes.

## The permutation estimate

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

These results assume an actual invariant apolar scheme. In characteristic two the simultaneous linear stabilizer contains a Borel subgroup in each copy, and an actual fixed scheme for these Borels would be supported at the common fixed coordinate in every row. Passing to a projective limit of schemes can change the span in the Segre degree. The invariant lower bounds do not supply an invariant representative for unrestricted cactus rank.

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
