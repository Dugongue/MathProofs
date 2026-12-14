# Compatible word supports for rational cycles of length at least seven

**Theorem (computer-assisted).** Let $x\mapsto x^2+c$, with rational $c$, have a rational cycle of exact period $n$. Write $s$ for the number of distinct primes dividing the reduced denominator of $c$.

- If $n=7$ or $8$, then $s\ge 11$.
- If $n\ge 9$, then $s\ge 12$.

The new test compares the **union** of supports of representations at two different reduction primes. Some individual tests admit representations, but having both primes good would require more available words than the denominator can supply. No unrestricted period exclusion is claimed.

## Reduction and words

Assume $n\ge7$. The case $c=0$ is impossible by $x^{2^n}=x$. By [Eliahou and Fares, Proposition 2.1 and Theorems 2.11–2.12](https://arxiv.org/pdf/1903.08865), the denominator is $D^2$, $4\mid D$, and every cycle point is $x_i=a_i/D$ in lowest terms. Their parameter convention has the opposite sign. Let $S$ consist of the primes dividing $D$. These are called bad primes.

At a good odd prime $q$, enumerate all ordered residue pairs $(c,x_0)$ and their reduced cycles of exact length $m$. Put $\mu=\prod_{i<m}2x_i$ modulo $q$. The possible lengths are $m$ and, for $\mu\ne0$ of order $r$, also $mr$, with the additional option $3mr$ at $q=3$. In particular 3 must be bad for $n\ge7$. At $q>3$ every allowed period is at most $q(q-1)$.

Enumerating the odd primes through 113, and including 2 among the bad primes, gives at least twelve mandatory bad primes for every $n\ge7$ except the following rows. It suffices to check through $113\cdot112=12656$, since above that threshold all the primes in this initial screen are mandatory.

| $n$ | Mandatory set $S_0$ |
|---|---|
| 7 | 2, 3, 5, 7, 11, 13, 17, 23 |
| 8 | 2, 3, 7, 11, 19, 23 |
| 9 | 2, 3, 5, 7, 11, 13, 17, 23, 29 |
| 12 | 2, 3, 5, 7, 11, 17, 23, 29, 31, 41, 43 |

For each $p\in S$, put $b_p=v_p(D)-v_p(2)>0$. At odd $p$ the recurrence fixes the square of $a_i$ modulo $p$. Label $a_i$ by which of the two possible residues occurs. At 2 use the two odd classes modulo 4. These labels define a binary word $w_p$ indexed cyclically, normalized by complementing to start with zero. Distinct indices have nonzero sums and differences, and

$$
 x_{i+1}-x_{j+1}=(x_i-x_j)(x_i+x_j).
$$

Equal labels give sum valuation $-b_p$, whereas differing labels give difference valuation $-b_p$. If two rotations agreed forever, difference valuations would strictly decrease on every shift, contradicting periodicity. Thus all rotations are distinct. Write $L_w(i,j)$ for their common prefix length. Working backwards from the first disagreement gives difference valuation $b_p(L_{w_p}(i,j)-1)$ and sum valuation $b_pE_{w_p}(i,j)$, where

$$
 E_w(i,j)=L_w(i+1,j+1)-L_w(i,j).
$$

At good primes the sums are units, since they are integral and their product over $n$ shifts is 1. Factorization in the rationals now determines each sum up to sign.

## Compatible representations

For a good test prime $q$ and $\ell=3$ or $5$ with $2\ell\mid q-1$, raise units modulo $q$ to $(q-1)/\ell$ and take their discrete logarithms in the order-$\ell$ image. Denote the result by $\chi_q$. Signs disappear. The projected pair-sum target must satisfy

$$
 z_q=(\chi_q(x_i+x_j))_{i,j}
     =\sum_{p\in S} b_p\chi_q(p)E_{w_p}
     \quad \text{over } \mathbb F_\ell .
$$

Use coordinates $(i,i+d\bmod n)$ in increasing order of $d=1,\ldots,\lfloor n/2\rfloor$, then increasing $i$ from zero, taking $n-1$ positions for $2d<n$ and $n/2-1$ for $2d=n$. Retain only the first 32 coordinates if necessary. Projection preserves necessity. A reduced orbit is repeated to length $n$. One can rotate to start at its smallest residue, because the full equations hold for all cyclic reindexings. For support comparisons rotate the recovered words back by every possible shift, normalizing by complement again. This inclusion of all orientations matters.

Suppose $S_0\subseteq S$ and $s\le B$. Write $A_q=\{p\in S_0:\chi_q(p)\ne0\}$. At most

$$
 k_q=B-|S_0|+|A_q|
$$

terms can contribute. Allow an independent scalar for each term and every normalized word with distinct rotations. Let $\mathcal U_q$ collect, over all targets, the sets of words used by representations with at most $k_q$ terms, discarding zero terms and restoring rotations. The actual contributions give one such set, even if words coincide. Thus if $q,q'$ are both good,

$$
 \min_{U\in\mathcal U_q,V\in\mathcal U_{q'}} |U\cup V|
 \le B-|S_0|+|A_q\cup A_{q'}|.
$$

Indeed only primes outside $S_0$ and members of that active union can supply words. Moreover if all representations at $q$ need $k_q$ distinct words, no additional bad prime outside $S_0$ can have zero character at $q$.

For $n=7,8$ take $B=10$. All the following tests have $k_q=5$.

| $n$ | $q$ | $\ell$ | $A_q$ | Smallest support | Number of supports |
|---|---|---|---|---|---|
| 7 | 9781 | 5 | 3, 5, 11 | 5 | 21 |
| 7 | 10111 | 5 | 2, 5, 13 | 5 | 21 |
| 7 | 16901 | 5 | 2, 5, 7 | 5 | 35 |
| 8 | 2767 | 3 | 3 | 5 | 72 |
| 8 | 12391 | 3 | 19 | 4 | 280 |

For seven, in the order of pairs of rows $(1,2),(1,3),(2,3)$ the minimum unions have sizes $8,8,7$, exceeding the respective caps $7,7,6$. At least two of the three primes are bad. Furthermore $16901^{1956}\equiv1\bmod9781$. If 9781 were good, 16901 would have to be bad and its contribution would vanish, contradicting the minimum support five. Hence 9781 and at least one of 10111 and 16901 are bad.

For eight the minimum union is 7, exceeding the cap 6. Also $12391^{922}\equiv1\bmod2767$. If 2767 were good then 12391 would be bad with vanishing contribution, again impossible. Thus 2767 is bad.


## Finishing the exclusions

Take $\ell=3$ throughout this last table. Start with the mandatory set for the row, adjoin the indicated initial additions, and check the listed primes **in order**. Each test has no target representable with at most the specified number of summands, so adjoin that prime to the mandatory set before proceeding. The two rows for seven are separate cases.

| $n$ | $B$ | Initial additions | Successive test primes | $k_q$ | Reduced starts tested after rotation |
|---|---|---|---|---|---|
| 7 | 10 | 9781, 10111 | 2767 | 3 | 390 |
| 7 | 10 | 9781, 16901 | 5659 | 3 | 752 |
| 8 | 10 | 2767 | 2383, 1087, 2671, 271 | 4 each | 315, 153, 305, 33 |
| 9 | 11 | none | 11821, 3541, 1087 | 4 each | 1301, 412, 118 |
| 12 | 11 | none | 24571 | 3 | 2529 |

Each row forces more than $B$ bad primes, proving the theorem.

## Finite verification

Compile the [checker](Check.cpp) using C++17 with assertions enabled.

~~~sh
g++ -std=c++17 -O3 Check.cpp -o check
./check
~~~

The checker uses a dictionary $C$ consisting of zero and all nonzero scalar multiples of every permitted word vector. For $k=3,4$ it stores $M=C+C$ and checks whether $z_q+x\in M$ for some $x\in C$ or $x\in M$, respectively. For $k=5$ it stores **all** unordered triples with repetition by their sums, and matches $z_q+x+y$ against those sums for all unordered pairs with repetition. Negating the two terms does not change their words. The zero sentinel is unambiguous because a constant word is never primitive. The printed raw counts include different ways to divide a representation into two parts.

Hash collisions are resolved by equality of the complete packed vectors. Ternary entries use two bit masks for digits one and two. Quinary entries use three bits per coordinate. In quinary addition a raw sum of eight occurs only for two fours. Subtracting five at each such position before testing the remaining digits removes carries even into the following position, by linearity of the packed integer value. The remaining digits five through seven are precisely those with the high bit and at least one low bit set. A second subtraction reduces these. At most 18 quinary coordinates occur. For period twelve the largest double-sum set has 7,979,423 entries. The computations certify only the stated finite exclusions.
