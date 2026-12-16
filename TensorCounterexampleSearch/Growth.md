# Reading a first failure from growth in tensor powers

This note uses the integral tensor construction in the [main proof](README.md). The rank gap applies to a search for one violation. For assertions with infinitely many required successes, we give an equivalent test using **finite counts of one entry** at each tensor power. The bounds concern the number of distinct values, even when many decompositions realize the same value.

## A growth theorem

Let a program enumerate an initial segment of the natural numbers starting at zero. Let $K$ be its largest output, or $\infty$ for an unbounded segment. We may discard repetitions. On seeing $k$, request the tuple

$$
(k,k+1,p_k,2^{2^k}),\qquad p_0=1,\quad p_k=\text{the }k\text{th prime for }k\ge1.
$$

Auxiliary outputs may be appended. Use a program index as input to the construction, allowing zero unconditionally and requiring all outputs from 1 through $k$ to have appeared before admitting positive $k$. Thus one fixed format works uniformly. Write $T$ for the resulting tensor and $r$ for its split flattening rank. The minimum rank is always $r$. The first two coordinates in its normalized pivot column give the score $k/(k+1)$ after cancellation of their common factor 3. The supremum is 1 exactly when $K=\infty$.

The height of a decomposition is the largest absolute entry in its three lists of factors. Search in increasing height for a length-$r$ decomposition reading $k=0$. Let its height be $H_0$ and fix $C=2H_0$. For the grouped power $T^{[a]}$, $a\ge1$, enumerate **all** length-$r^a$ integral decompositions of height at most $C^a$. Normalize the unique nonzero pivot to $+1$. In its matrix column at the all-zero index, read just the row whose index in each slot designates the prime output. Divide by $3^a$. Let $N(a)$ count distinct readings. The search is finite and includes the product of $a$ zero witnesses.

**Theorem.** With natural logarithms,

$$
\lim_{a\to\infty}\frac{\log N(a)}{\log a}=K,\qquad
\log N(a)=O_C((\log(a+1))^2).
$$

For finite $K$, even $N(a)/a^K$ converges to a strictly positive finite limit. For $K=\infty$, the counts exceed every fixed polynomial eventually. This gives a tensor criterion with an explicit upper bound on growth in both cases.

**Proof.** By factorization of the normalized pivot, every reading is a product of $a$ labels $p_{k_i}$. Its prime exponents count occurrences of positive labels. Meanwhile the row for the fourth output has entry

$$
3^a 2^{\sum_i 2^{k_i}}\le C^{2a},
$$

since a matrix entry is the product of two factor entries. Thus $2^{k_i}\le 2a\log_2 C$. There are at most $\lfloor\log_2(2a\log_2 C)\rfloor$ positive labels, each with multiplicity at most $a$, giving the asserted upper bound. If $K$ is finite, stars and bars gives $N(a)\le\binom{a+K}{K}$.

For each available positive label $i$, choose one single-copy witness of height $H_i$. Pad it with $b_i-1$ zero witnesses until $H_i H_0^{b_i-1}\le C^{b_i}$. This is possible because $C/H_0=2$. For every fixed $d\le K$ we can concatenate these blocks with multiplicities $m_i\ge0$ whenever $\sum_{i=1}^d b_i m_i\le a$, filling remaining slots with zero witnesses. Heights multiply and the readings are distinct by prime factorization. Taking $0\le m_i\le\lfloor a/(d b_i)\rfloor$ gives a positive constant times $a^d$ for $d\ge1$. This proves the logarithmic limit, including $K=0$ where the count is one.

For the stronger limit suppose $0<K<\infty$. Write $S_a$ for the exponent vectors counted at level $a$. Tensoring gives $S_a+S_b\subseteq S_{a+b}$. Let $D$ be the closed convex hull of $\bigcup_{a\ge1} S_a/a$. It lies in the unit simplex and contains zero and all $e_i/b_i$ by padding. We claim

$$
\lim_{a\to\infty} N(a)/a^K=\operatorname{vol}_K(D).
$$

The upper bound follows by counting lattice points of $aD$ with a Riemann sum, since the boundary of a convex body has zero volume. For the lower bound take a polytope $P$ spanned by zero and finitely many $x_j/a_j$ from the union, including the axis points. Fix $0<\epsilon<1$. Every integer point $y$ of $(1-\epsilon)aP$ is $\sum_j t_j x_j$ with $t_j\ge0$ and $\sum_j t_j a_j\le(1-\epsilon)a$. Replacing $t_j$ by its floor leaves a nonnegative integral remainder bounded coordinatewise by $\sum_j x_j$. The axis blocks realize that remainder in a bounded number of slots, eventually at most $\epsilon a$. Fill the rest with zeros. Therefore $y\in S_a$. Riemann sums give the lower bound $(1-\epsilon)^K\operatorname{vol}_K(P)$. Increasing such polytopes exhausts the interior of $D$ since every interior point lies inside a simplex with vertices in the dense convex hull. Let $\epsilon$ tend to zero. This proves the claim.

**Uniform consequence.** Having no polynomial upper bound is $\Pi^0_2$-complete on this computable family. Indeed the condition is $\forall d\ge1\ \exists a\ge2,\ N(a)>a^d$ since every count is finite and computable. Conversely for a decidable predicate $B(i,j)$, admit $k$ as soon as every $1\le i\le k$ has a witness $j$ with $B(i,j)$. The theorem gives the required reduction from any $\forall i\ge1\,\exists j\,B(i,j)$. The height budget is computed solely from the zero witness. No bounds on later witnesses enter its choice.

## Two instances

* **Twin primes.** Print zero and then the running count of pairs $(p,p+2)$ in increasing order of prime $p$. Append $p$ as an auxiliary output on each success and zero initially. The exponent is the total number of pairs if finite, and infinite exactly in the conjectured case.
* **Collatz.** Print zero. For each successive $n\ge1$ iterate $x\mapsto x/2$ for even $x$ and $x\mapsto 3x+1$ for odd $x$, starting at $n$ and stopping at 1. Print $n$ with its step count before proceeding. An orbit that never reaches 1 prevents subsequent outputs. Thus a finite growth exponent plus one is the least failing start. Infinite exponent is equivalent to universal termination.

## A single rank comparison for the Riemann hypothesis

Here a different program suffices. We give an exact rational test with a predetermined truncation for each $n$. Let $h=H_n=\sum_{i=1}^n1/i$, $\sigma(n)=\sum_{d\mid n}d$, $b=1+\operatorname{bitlength}(n)$, $m=8b^2$ and $z=(h-1)/(h+1)$. For $n\ge2$ set

$$
E=\sum_{j=0}^{m-1}\frac{h^j}{j!}+
\frac{h^m}{m!(1-h/(m+1))},\qquad
L=2\sum_{j=0}^{m-1}\frac{z^{2j+1}}{2j+1}
+\frac{2z^{2m+1}}{(2m+1)(1-z^2)}.
$$

Print $n$ if $\sigma(n)>h+EL$. The two geometric tails majorize the remainders of $\exp(h)$ and $\log(h)$, respectively. By [Lagarias, Theorem 1.1, Propositions 3.1–3.2 and Lemma 3.1](https://arxiv.org/pdf/math/0008177), RH excludes all outputs. Conversely, if RH fails then for some $c>0$ and $0<\beta<1/2$ infinitely many $n$ satisfy

$$
\sigma(n)\ge e^\gamma n\log\log n+
c n\log\log n/(\log n)^\beta.
$$

Since $h\le b$, the exponential tail bound is at most $2(eb/m)^m$ by $m!\ge(m/e)^m$. Since $z\le1-1/b$, the logarithmic tail bound is at most $2b e^{-2m/b}$. Both are $O(n^{-3})$. Using $h=\log n+\gamma+O(1/n)$ gives

$$
h+EL=e^\gamma n\log\log n+O(n/\log n).
$$

The excess above dominates this error. Infinitely many outputs follow. This argument avoids deciding equality between real numbers. Using the output relation without an unconditional zero gives rank $r+1$ exactly under RH and rank $r$ otherwise. Every length-$r$ decomposition then supplies an independently checkable $n$.

The executable programs below include finite checks for rational evaluation, prefix enumeration and the product count on small alphabets. They do not construct the Diophantine polynomial or enumerate the compiled tensors. The equivalences alone settle none of the three assertions.

Save as `prefixes.py` and run with Python 3.9 or later.

~~~python
"""Exact input programs and finite checks for Growth.md. Standard Python 3.9+."""
from fractions import Fraction as Q
from itertools import count, product, islice
from math import comb, isqrt, prod


def sigma(n):
    return sum(d + (n // d if d * d != n else 0)
               for d in range(1, isqrt(n) + 1) if n % d == 0)


def upper(n, h):
    """Rational majorant of h + exp(h) log(h) for h = H_n."""
    b = n.bit_length() + 1
    m = 8 * b * b
    term, e = Q(1), Q(0)
    for j in range(m):
        e += term
        term *= h / (j + 1)
    e += term / (1 - h / (m + 1))
    z = (h - 1) / (h + 1)
    # Evaluate the polynomial in z^2 by Horner's rule.
    s = Q(1, 2 * m + 1) / (1 - z*z)
    for j in reversed(range(m)):
        s = Q(1, 2*j + 1) + z*z*s
    return h + e * 2 * z * s


def rh_violations():
    h = Q(1)
    for n in count(2):
        h += Q(1, n)
        if sigma(n) > upper(n, h):
            yield n


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def twins():
    yield 0, 0
    k = 0
    for p in count(2):
        if prime(p) and prime(p + 2):
            k += 1
            yield k, p


def collatz():
    yield 0, 0
    t = 0
    for n in count(1):
        x = n
        start = t
        while x != 1:
            x = 3*x + 1 if x % 2 else x // 2
            t += 1
        yield n, t - start


def outputs(prefixes):
    """Generate (k, k+1, prime label, growth control, auxiliary witness)."""
    primes = (n for n in count(2) if prime(n))
    for k, w in prefixes:
        yield k, k+1, next(primes) if k else 1, 2**(2**k), w


def check():
    h = Q(0)
    for n in range(1, 17):
        h += Q(1, n)
        assert sigma(n) == sum(d for d in range(1, n+1) if n % d == 0)
        assert sigma(n) <= upper(n, h)
    assert upper(1, Q(1)) == 1
    assert Q(33, 10) < upper(2, Q(3, 2)) < Q(34, 10)
    assert list(islice(twins(), 6)) == list(enumerate([0, 3, 5, 11, 17, 29]))
    assert dict(islice(collatz(), 28))[27] == 111
    labels = list(islice(outputs(twins()), 4))
    assert labels[-1] == (3, 4, 5, 256, 11)
    # Check the product-coordinate counting argument on a finite alphabet.
    for d in range(4):
        for a in range(1, 8):
            words = product(labels[:d+1], repeat=a)
            values = {prod(3 * row[2] for row in word) for word in words}
            assert len(values) == comb(a+d, d)
    print("Passed rational, prefix, and product-count checks.")


if __name__ == "__main__":
    check()
~~~
