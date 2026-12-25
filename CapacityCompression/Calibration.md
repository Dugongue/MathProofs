# Calibration using graphs with unique maximum codes

All graphs are nonempty, finite and simple. Use the spectrum $`X`$, notation and duality of [the local theorem](Local.md). Let $`M`$ be its pointwise minimal evaluations. All logarithms are binary. Call a graph $`Z`$ a test here if it has diameter two and an independent set of size $`D`$ whose powers are the **unique** maximum codes in all positive lengths. Necessarily $`\Theta(Z)=D`$. We can further insist that every word outside the designated alphabet incurs a quantitative penalty as below.

## The sharp comparison needs only these tests

Let $`P,Q`$ be continuous nondecreasing real functions on $`X`$, and put

```math
v_Z(P)=\min_f\{P(f)+\log f(Z)\}.
```

Then

```math
\sup_{Z\ {\rm test}}[v_Z(P)-v_Z(Q)]
=\sup_{f\in M}[P(f)-Q(f)] .
\tag{1}
```

The upper bound holds even for unrestricted auxiliary graphs. Indeed compactness applied to descending chains gives a minimal point below any minimizer of $`Q+\log f(Z)`$. This minimal point still minimizes, so one can test $`P`$ there.

For the reverse, take the countable list of all nonempty finite graphs, and fix $`f_*\in M`$. We construct a sequence of tests $`Z_j`$ with $`f_*(Z_j)=D_j`$ such that for **every** continuous cost $`L`$,

```math
v_{Z_j}(L)-\log D_j\longrightarrow L(f_*).
\tag{2}
```

Fix a finite list of graphs $`T`$ and a positive integer $`k`$. Choose an integer $`D\ge 8`$ at least $`4f_*(T)^k`$ for all listed graphs. Take the join of $`E_D`$ with the graphs consisting of $`m_T=\lfloor D/(2f_*(T)^k)\rfloor`$ disjoint copies of $`T^k`$, joining the different listed parts completely as well. Then

```math
f_*(Z)=D,\qquad
g(Z)/D\ge\max\left(1,\tfrac14\max_T (g(T)/f_*(T))^k\right)
\quad(g\in X).
\tag{3}
```

The join of the nonbaseline parts has $`f_*`$-price at most $`D/2`$. Replace that whole part by two disjoint copies of itself still joined to the baseline. The enlarged graph still has price $`D`$ at $`f_*`$. Lift each code in $`Z^n`$ by all copy choices independently at the $`b(w)`$ positions of each word $`w`$ outside the baseline. Old distinctions survive and different lifts of one word distinguish. Thus

```math
\sum_{w\in C}2^{b(w)}\le D^n .
\tag{4}
```

This proves uniqueness and the asserted penalty. The join has diameter two.

Use the first $`j`$ graphs with $`k=j`$. Any minimizing sequence for the left of (2) has $`g_j(Z_j)/D_j`$ bounded by testing $`f_*`$. By (3) every cluster point lies below $`f_*`$ and hence equals it. This gives (2) since the normalized penalty is nonnegative and zero at $`f_*`$. Subtraction proves (1).

For example (1) gives a sufficient and necessary test for replacing the optimized limit of a sequence of graphs $`H_n`$ by one fixed graph $`B`$ in all product contexts. Suppose $`n^{-1}\log f(H_n)`$ tends uniformly to $`P(f)`$. Then the worst absolute error over all auxiliary graphs $`Z`$, between $`n^{-1}\log\Theta(H_n\boxtimes Z)`$ and $`n^{-1}\log\Theta(B^n\boxtimes Z)`$, tends to $`\sup_M|P-\log f(B)|`$. Apply (1) in both directions before dividing by $`n`$. The same answer holds testing only graphs satisfying (4).

## Explicit tests at the Lovász number

Write $`\vartheta`$ for the [Lovász number](https://people.orie.cornell.edu/miketodd/orie6327/lovshannon.pdf). It is a spectral point and satisfies $`\vartheta(T)\vartheta(\overline T)=|V(T)|`$ on vertex-transitive graphs. Use (3) centered at $`\vartheta`$, with any finite list of transitive graphs and their complements. Then $`\alpha(Z)=\Theta(Z)=\vartheta(Z)=D`$. For any $`g`$ with $`g(Z)\le 2^L D`$ we have

```math
|\log g(T)-\log\vartheta(T)|\le (L+2)/k
```

on the list, using the diagonal code in $`T\boxtimes\overline T`$ for the lower bound.

For an arbitrary graph $`H`$ on $`h`$ vertices list the subgraphs of $`H^m`$ induced by each empirical type and also their complements. A type prescribes the multiplicities of each vertex. The induced subgraphs are transitive by permutations. For every spectral point its value on $`H^m`$ lies between the largest type price and the sum of type prices, by inclusion and deletion of edges between types. There are at most $`(m+1)^h`$ types. Consequently

```math
|\log g(H)-\log\vartheta(H)|
\le \frac{h\log(m+1)+(L+2)/k}{m}.
\tag{5}
```

The same argument proves $`\vartheta`$ minimal, since a point below it agrees on every transitive graph by complementation and then on every graph by taking $`m`$ large. These tests are effective for any specified finite list and tolerances. The Lovász values are algebraic by their semidefinite description over the rationals and real closed field quantifier elimination. In particular a candidate graph's response to tests centered here is effectively calibrated without knowing its capacity. For its log price use $`L=\log h`$, since a minimizer pays at most that much normalized penalty.

## Application to a two-line halting program

Consider the convex objective $`x\mapsto\max(x/2,(r-x)/2)`$ on $`[0,1]`$, where $`r=\sum_{e\in K}4^{-e-1}`$ and $`K`$ is the halting set. A price construction uses a transitive complementary pair $`A,B`$ of order $`N`$, with $`U=f(B)/b`$ and $`V=\max(b f(A)/N,1/2)`$ for a positive integer $`b`$. Suppose $`U\ge1`$, and $`U=2^x,V=2^{-x}`$ occur jointly for every $`x\in[0,1]`$. The resulting log cost, with a rational offset $`c`$ and positive rational scale $`s`$, is

```math
P(f)=c+s\max(\log U,\ r+\log V).
```

The two affine terms correspond to reading either of the opposing prices. Taking a supremum over increasing rational lower approximations to $`r`$ gives this same formula. The diagonal code gives $`UV\ge1`$, so the minimum is $`c+sr/2`$.

For clarity, a pair with these properties is furnished by the construction of [Chen, Chen, Liang, Mao and Zuoning](https://arxiv.org/pdf/2612.24294#page=33). Take a sufficiently large odd prime $`p`$, $`q=p^4`$, $`b=4q`$, $`m=4q-1`$, $`N=2^{m-1}`$. On even words of length $`m`$ let $`A`$ join words at Hamming distance $`2q`$, with $`B`$ its complement. Both are transitive by translations. A Hadamard matrix of order $`4q`$ exists by [Chen's difference set theorem](https://www.sciencedirect.com/science/article/pii/S1071579797901842) with parameter $`p^2`$. Normalize its first row and column positive and delete that column. Its sign rows converted to bits form a $`b`$-clique in $`A`$, proving $`U\ge1`$.

Append a positive sign to each sign word and normalize to unit length. Distinct nonneighbors in $`B`$ are orthogonal and the common squared overlap with the first coordinate, putting the extra sign first, is $`1/b`$. Thus $`\vartheta(B)=b`$ by the orthonormal representation bound. Transitive complementation gives $`\vartheta(A)=N/b`$. Over characteristic $`p`$ the matrix with entry $`\binom{D+q-1}{q-1}`$ at distance $`D`$ fits $`A`$. Indeed the coefficient of $`X^{q-1}`$ in $`(1+X)^{D+q-1}`$ is one at multiples of $`q`$ and zero otherwise by $`(1+X)^q=1+X^q`$, and only $`0,2q`$ occur as even multiples. For fixed row the coefficient has degree at most $`q-1`$ in column bits by expanding one factor $`1+X\mathbf1_{\rm mismatch}`$ per site. Its rank is at most $`a=\sum_{i<q}\binom mi\le 3^{q-1}(4/3)^m`$. The even words of weight below $`q`$ together with complements of odd words of weight below $`q`$ form an $`a`$-clique in $`B`$ by their distances. The clique covering argument of [the local theorem](Local.md) gives $`f(B)\le N/a`$. Hence at the fractional Haemers point in characteristic $`p`$ equality holds in both bounds by the diagonal. Since $`N/(ab)>2`$ for large $`p`$, interpolation with $`\vartheta`$ gives the required interval.

At $`\vartheta`$ the price is $`c+sr`$, of halting degree. By (1) every proposed replacement with price $`a_0+a_1\log f(H)`$, for computable real constants $`a_0,a_1`$ and a fixed finite graph $`H`$, has worst absolute context error at least

```math
|c+sr-a_0-a_1\log\vartheta(H)|>0.
```

Even the tests with unique maximum codes in every length detect the failure. This rules out full product-context preservation for this cost. It **does not** rule out equality of the unperturbed scalar minima. The [local construction](Local.md) keeps a halting-degree minimum while achieving exact finite representation at every computable evaluation, including $`\vartheta`$.
