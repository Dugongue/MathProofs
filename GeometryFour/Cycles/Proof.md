# A common-support sieve for rational quadratic cycles

## Statement

Let $c\in\mathbb Q$ and $f(x)=x^2+c$.

**Theorem (computer-assisted).** If the reduced denominator of $c$ has at most **nine distinct prime divisors**, then all rational periodic points of $f$ have exact period at most three. Moreover, a rational point of exact period six requires **at least eleven** distinct prime divisors in the denominator of $c$.

This is an informal proof with a finite certificate. The full Flynn–Poonen–Schaefer conjecture remains open here. [Eliahou and Fares, Theorem 3.16](https://arxiv.org/pdf/1903.08865) treat at most two primes. [Stoll](https://arxiv.org/abs/0803.2836) treats period six conditionally. For recent work with consecutive sums see [arXiv:2610.39820](https://arxiv.org/abs/2610.39820). No priority claim is intended.

The two devices here are to retain the **same set of binary words across many reduction primes**, and to choose primes at which many mandatory denominator factors disappear in a power-residue quotient. This gives tests with small finite linear spaces even when direct products of local images are large.

## 1. Reducing the possible periods

Take a rational cycle $x_i$ of exact length $n>3$, with indices read modulo $n$. For $c=0$ the equation $x^{2^n}=x$ excludes such a cycle. By [Eliahou and Fares](https://arxiv.org/pdf/1903.08865), Theorems 1.3, 1.4, 2.12, Proposition 2.1 and Corollary 3.11, the denominator of $c$ is $D^2$ with $4\mid D$, all $x_i=a_i/D$ in lowest terms, and $6\le n\le 2^s+2$, where $s$ is the number of primes dividing $D$. Their sign convention replaces $c$ by $-c$. Write $S$ for these bad primes. For $s\le9$ we need only $n\le514$.

At an odd good prime $q$, enumerate every pair of residues of $c,x_0$. Keep periodic points of reduced period $m$ with cycle multiplier $\mu=\prod_{i<m}2x_i$ in the residue field. Allow $m$, and for nonzero multiplier of order $r$ also $mr$, and $3mr$ at $q=3$, by Theorem 2.11 of the same reference.

At good 3 the only possible length above three is six, requiring $(c,x_0,m,\mu)=(0,1,1,2)$ modulo 3. Put $h=f^2$ under composition and $x=x_0$. Then $\delta=h(x)-x=(f(x)-x)(f(x)+x+1)$ is nonzero and divisible by 9 in the 3-adics. For $\lambda=h'(x)\equiv1\bmod 3$, Taylor expansion gives $h^3(x)-x\equiv(1+\lambda+\lambda^2)\delta\bmod\delta^2$. The coefficient is 3 modulo 9, so the left side cannot vanish. Hence 3 is bad.

For odd primes through 59 the enumeration forces at least ten bad primes, including 2, for every length from 6 through 514 except these rows.

| n | Forced bad primes |
|---|---|
| 6 | 2, 3, 5 |
| 7 | 2, 3, 5, 7, 11, 13, 17, 23 |
| 8 | 2, 3, 7, 11, 19, 23 |
| 9 | 2, 3, 5, 7, 11, 13, 17, 23, 29 |

For the separate period-six assertion the row for six applies regardless of $s$.

## 2. A common dictionary of exponents

For $p\in S$ set $b_p=v_p(D)-v_p(2)>0$. The recurrence makes $a_i^2$ constant modulo every odd $p\mid D$. Give the $a_i$ binary labels according to their residues up to sign relative to $a_0$ at odd $p$, and according to the two odd residues modulo 4 at 2. For equal labels $v_p(a_i+a_j)=v_p(2)$. For opposite labels $v_p(a_i-a_j)=v_p(2)$.

For distinct indices, the identity

$$x_{i+1}-x_{j+1}=(x_i-x_j)(x_i+x_j)$$

ensures every pair sum is nonzero. At an agreement the difference valuation decreases by $b_p$ on shifting both indices forward. Eternal agreement is impossible by periodicity. Thus each binary word $w_p$ has $n$ distinct rotations. Let $L_w(i,j)$ count the common initial symbols of the rotations starting at $i,j$. At a disagreement the difference valuation is $-b_p$. Working backwards gives

$$v_p(x_i-x_j)=b_p(L_{w_p}(i,j)-1),\qquad v_p(x_i+x_j)=b_p E_{w_p}(i,j),$$

where $E_w(i,j)=L_w(i+1,j+1)-L_w(i,j)$. At every good prime all sums are integral, and their product over cyclic shifts of a fixed pair is 1 by telescoping. Thus they are units. Consequently each sum equals, up to sign, the product of $p^{b_p E_{w_p}(i,j)}$ over $p\in S$.

Choose an odd prime $\ell$ with $2\ell\mid q-1$ for a good prime $q$. Define $\chi_q$ on nonzero residues by raising to $(q-1)/\ell$ and taking the discrete logarithm in the resulting order-$\ell$ group. This kills signs. In the vector space over $\mathbb F_\ell$ the target vector must satisfy

$$z_q=(\chi_q(x_i+x_j))_{i,j}=\sum_{p\in S} b_p\chi_q(p) E_{w_p}.$$

Use unordered distinct pairs only. It suffices to project to all but the last pair on each orbit of simultaneous shifts, since the omitted coordinate is determined by zero sum. Each orbit has pairs $(i,i+d)$ with $0\le i<n$ for $1\le d<n/2$, and $0\le i<n/2$ for $d=n/2$ when even. Enumerate reduced cycles as in Section 1, repeat to length $n$ and form the targets from those residues. Complementing a word does not change its exponent vector, so take its first bit zero.

## 3. Periods seven through nine

Start each length with its mandatory set $S_0$ from Section 1. If $q$ is good, every $p\in S_0$ satisfying $p^{(q-1)/\ell}=1\bmod q$ contributes zero. With $s\le9$ this leaves at most $k$ summands, where $k$ is nine minus the number of such vanishing primes. Enlarge the image by allowing arbitrary scalar multiples of every dictionary vector independently, including zero.

| n | q | ℓ | k | Reduced pairs | Representatives tested | Hits |
|---|---|---|---|---|---|---|
| 7 | 9781 | 5 | 4 | 9562 | 1366 | 0 |
| 7 | 10111 | 5 | 4 | 10234 | 1462 | 0 |
| 8 | 2383 | 3 | 4 | 2520 | 315 | 0 |
| 8 | 2767 | 3 | 4 | 2728 | 341 | 0 |
| 8 | 1087 | 3 | 3 | 1224 | 153 | 0 |
| 8 | 727 | 3 | 4 | 664 | 83 | 0 |
| 9 | 3541 | 3 | 3 | 3696 | 412 | 0 |

For seven use the initial set for both rows. For eight adjoin each newly forced bad prime before the next row. For nine one row suffices. Rotating a reduced cycle to start at its smallest residue preserves membership because the full enlarged dictionary is rotation invariant. For $C$ the set of scalar multiples and $M=C+C$, test if $z_q+x\in M$ for any $x\in C$ when $k=3$ or $x\in M$ when $k=4$. Both sets are closed under negation. Each miss forces $q$ bad, yielding at least ten bad primes in all three cases.

## 4. Period six

Suppose $s\le10$. There are 27 normalized primitive binary words. The set of words used by all bad primes, after complement normalization, fits inside some ten-element subset $U$. At every good test prime at least one target belongs to the span of the ten corresponding exponent vectors. The same $U$ must work throughout, even though the field and coefficients change.

Use $\ell=(q-1)/2$ for the following primes, with primality of both numbers checked.

    47 59 83 107 167 179 227 263 347 359 383 467 479 503 563 587 719 839 863

For each $U$, row reduce the ten projected vectors in twelve coordinates. Test all reduced targets against the resulting basis at each prime. A miss forces that prime bad. Rotation of all words together permutes the full targets, so one representative of each orbit of subsets suffices. Unlike Section 3, one must keep **all** target rotations for a fixed subset.

Of 8,436,285 subsets, there are 1,406,427 representatives. Every representative gives at least eight misses. With 2, 3 and 5 this forces at least eleven bad primes, a contradiction.

## Reproduction and limits

The [checker](Check.cpp) uses C++17 with GCC, standard integer arithmetic and enabled assertions.

~~~sh
g++ -std=c++17 -O3 Check.cpp -o check
./check
~~~

The final histogram counts the index at which the eighth miss was obtained, starting with a dummy entry at zero. In the ternary test the two 32-bit planes encode digits one and two. The quinary test uses ordinary base-five packing. Hash tables compare whole keys. The proof requires only the published period inputs and the finite computations. For unrestricted supports the chosen test primes might all be bad and the enlarged spans might fill the ambient space. No unrestricted exclusion follows.
