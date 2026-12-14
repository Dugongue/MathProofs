# Denominator restrictions for rational quadratic cycles

Consider $f_c(x)=x^2+c$ over the rationals. Write $\operatorname{den}(c)$ for the positive reduced denominator of $c$ and $s$ for its number of distinct prime divisors.

**Combined statement.** Every rational periodic point has period at most three if **either** of the following holds.

- $64\nmid\operatorname{den}(c)$, with no bound on $s$.
- $s\le10$, with no bound on the exponents of the primes.

Both statements are unconditional in their mathematical inputs. The first has a proof by hand. The second uses finite calculations, with checkers below. These are informal research proofs with internal reviews by separate AI workers using the same model family. Correctness and priority await external review. The unrestricted [Flynn–Poonen–Schaefer question](https://arxiv.org/abs/math/9508211) remains open here.

## Proof of the combined statement

Assume a rational cycle has exact length $n>3$. By [Eliahou and Fares, Proposition 2.1 and Theorem 2.12](https://arxiv.org/pdf/1903.08865) the reduced denominator of $c$ has the form $D^2$ with $4\mid D$. The [dyadic argument, Section 1](Dyadic/Proof.md) and the [two parity rules](Dyadic/HandProof.md) exclude $v_2(D)=2$ for every such length. This gives the first conclusion. To obtain the second, apply the period-four and period-five exclusions recalled in [Eliahou and Fares, Theorems 1.3 and 1.4](https://arxiv.org/pdf/1903.08865#page=2), followed by the two support arguments.

| Exact period | Necessary condition | Proof |
|---|---|---|
| 4 or 5 | Already excluded | [Background](https://arxiv.org/pdf/1903.08865#page=2) |
| 6 | At least **13** distinct denominator primes | [Independent pair sums](Six/Proof.md) |
| 7 or 8 | At least **11** | [Compatible word supports](Higher/Proof.md) |
| 9 or greater | At least **12** | [Good reduction and support bounds](Higher/Proof.md) |

Thus the smallest support size left by these arguments is eleven, and only periods seven and eight remain possible at that size. Every remaining case must also satisfy $64\mid\operatorname{den}(c)$. These are necessary conditions. No example of a longer rational cycle is known from this work.

## What drives the proofs

**The prime 2.** For three consecutive points $a,b,d$, a Hilbert-symbol identity at the real and odd places forces $(1+b-a,-b-d)_2=1$. At depth $v_2(D)=2$, this restricts how the odd residues of $4x_i$ can change modulo four. Two parity rules force a period of at most three. A separate finite calculation confirms the same conclusion using seven-symbol windows.

- [Local lemma and finite proof](Dyadic/Proof.md) · [Review](Dyadic/Review.md) · [Python checker](Dyadic/Check.py) · [Output](Dyadic/Results.txt)
- [Proof by hand of the dyadic step](Dyadic/HandProof.md) · [Algebraic review](Dyadic/ReviewHand.md)

**Limits of this obstruction.** For any $8\mid D$ and any specified length at least three, the [local compatibility construction](Dyadic/Limit.md) supplies real and bad-prime cycles at a common rational parameter satisfying all quadratic Hilbert product tests on signed Laurent monomials in the pair sums. It also permits finitely many additional good places under a local simplicity hypothesis. [Review](Dyadic/ReviewLimit.md). This explains why stronger constraints must retain information beyond those products. Local compatibility does not produce a rational cycle.

**Period six.** The fifteen pair sums have three telescoping product relations up to sign. A hypothetical six-cycle must attain the full remaining multiplicative rank twelve. A second calculation shows that certain pairs of prime valuation rows cannot both be essential. This forces a thirteenth prime. No assumption on the number of primes is used for the independence statement.

- [Proof](Six/Proof.md) · [Review](Six/Review.md) · [C++ checker](Six/Check.cpp) · [Output](Six/Results.txt)

**Higher periods.** At different reduction primes the same denominator primes must supply consistent binary words. Comparing the union of required word sets rules out combinations that survive each separate test. The initial good-reduction screen also treats every length above its finite cutoff by an explicit bound.

- [Proof](Higher/Proof.md) · [Review](Higher/Review.md) · [C++ checker](Higher/Check.cpp) · [Output](Higher/Results.txt)

## Reproduction

From this directory use Python 3.10 or later and GCC with C++17 support. Keep assertions enabled. The C++ checkers use the standard library and GCC integer bit operations. The higher-period calculation needs several hundred megabytes of memory. The two C++ certificates were also run with signed integer overflow traps.

~~~sh
python -B Dyadic/Check.py
g++ -std=c++17 -O3 -Wall -Wextra -ftrapv Six/Check.cpp -o check-six
./check-six
g++ -std=c++17 -O3 -Wall -Wextra -ftrapv Higher/Check.cpp -o check-higher
./check-higher
~~~

The archived result files record standard output. The first line of the higher-period log is an auxiliary period-six diagnostic. It is not used for the assertions for periods at least seven. Reproducing the computations checks their enumerations and leaves the mathematical reductions to be assessed separately.
