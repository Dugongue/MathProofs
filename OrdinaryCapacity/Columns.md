# Eliminating functional dependencies in a fixed table

A conflict in a repeated game can require agreement on an entire question string and disagreement on at least one answer. Here we eliminate these constraints for nested inputs even with arbitrarily many unrelated injective projections. For crossing inputs we give a finite entropy test sufficient for exactness. The proof uses random choices of whole output columns, followed by a bound on colliding pairs.

## The model

On a nonempty finite alphabet $`A`$ take maps $`X_i,Y_i`$ for $`i\in[m]`$ and a nonempty finite list of maps $`Z_l`$, all with finite ranges. They act on words coordinatewise. A code in $`A^n`$ must satisfy two requirements.

1. Equal $`X_i`$ words imply equal $`Y_i`$ words for every $`i`$.
2. Each $`Z_l`$ must be injective on the code.

Call the second maps keys. We include the identity key, which changes nothing. Write $`M_n`$ for the maximum code size. The bit rate $`R=\lim_n n^{-1}\log_2 M_n`$ exists and equals the supremum by concatenation. The alphabet is fixed before repetition. This differs from optimizing over input database instances, as in [Gogacz and Toruńczyk](https://arxiv.org/abs/1512.01808).

Taking $`A`$ to be the winning question-answer tuples of a finite game, with one question and answer per player and just the identity key, gives the maximum winning count in parallel repetition. Each allowed family extends to a deterministic strategy by filling in unused inputs. Conversely its winning words obey the dependencies. This is the column formulation used in [Goel's preprint](https://hexagonmath.org/pdf/2612.03670v1#page=4).

## A finite formula for nested inputs

Assume each $`X_i`$ is a function of $`X_{i+1}`$ on $`A`$. Define $`D_0`$ to be constant and
```math
 D_j=(X_1,Y_1,\ldots,X_j,Y_j),\qquad
 B_j(p)=\sum_{i=1}^j H_p(X_i\mid D_{i-1})
```
for probability laws $`p`$ on $`A`$, using bit entropies. Then the following formula holds.

**Theorem 1.**
```math
 R=\max_p\min_{\substack{0\le j\le m\\ l}}
 \left\{B_j(p)+H_p(Z_l\mid D_j)\right\}.
 \tag{1}
```
No comparability between the keys or between keys and inputs is required. For a single dependency this reduces to
```math
 R=\max_p\min_l\min\{H_p(Z_l),\,H_p(X_1)+H_p(Z_l\mid X_1,Y_1)\}.
```
The right sides are finite concave maximization problems and uniformly computable to arbitrary precision. Indeed conditional entropies are concave and continuous, and so is the pointwise minimum. Every term is a finite sum or difference of entropies of grouped probabilities. For coordinate errors at most $`\delta\le 1/4`$, each term $`-x\log_2 x`$ varies by at most $`\delta\log_2(1/\delta)`$ by concavity and the endpoint increments. Rational meshes with sufficiently small total variation in the full list of probabilities therefore give effective two-sided approximations.

### Upper bound

Take a uniform codeword $`W`$ in an optimal code and let $`p`$ be the average law of its letters. For any two letter maps $`U,V`$,
```math
 H(U(W)\mid V(W))\le n H_p(U\mid V)
```
by the chain rule, discarding conditioning and concavity. The $`Y_i`$ word is determined by the $`X_i`$ word on the code. Expanding $`H(D_j(W))`$ in order thus costs at most $`nB_j(p)`$. Since each key recovers $`W`$, adding its conditional entropy gives $`\log_2 M_n\le n(B_j(p)+H_p(Z_l\mid D_j))`$. This upper bound holds for each order of the dependencies even without nesting.

### Lower bound

Fix a rational $`p`$ and take $`n`$ divisible by its denominator. Use only words of this type, meaning that letter $`a`$ occurs $`np(a)`$ times. For every $`i`$ and every input string of the prescribed type for
```math
 U_i=(D_{i-1},X_i)
```
independently choose a uniform output string of the prescribed conditional type of $`Y_i`$ given that input. Use one choice per input string, independently across levels. Keep a word if all its output strings match these tables. Every surviving family satisfies the original dependencies. Indeed equality of $`X_i`$ implies equality of all earlier inputs by nesting, then of all their outputs by induction, and finally of $`Y_i`$.

Put $`h_i=H_p(Y_i\mid U_i)`$ and let $`N`$ be the number of survivors. Use $`2^{n a+O(\log n)}`$ for exponential estimates with polynomial factors depending only on the fixed finite data. The size of any conditional type class in use has this form with exponent its conditional entropy. This follows by multiplying multinomial coefficients over the conditioning letters and applying Stirling's formula, omitting empty classes. Thus
```math
 \mathbb E N=2^{n(H_p(A)-\sum_i h_i)+O(\log n)},
```
where $`H_p(A)`$ denotes the entropy of the letter itself.

Let $`P`$ count ordered pairs of survivors colliding on at least one key, including the diagonal. Fix a surviving first word. For a second survivor let $`j`$ be the length of the common initial segment of equal table inputs. Once two inputs differ, all subsequent inputs differ because they include the earlier records. The first $`j`$ outputs agree. A collision on $`Z_l`$ therefore leaves at most
```math
 2^{n H_p(A\mid D_j,Z_l)+O(\log n)}
```
possible second words. For those with the prescribed first divergence the remaining tests use fresh entries, with conditional success probability $`2^{-n\sum_{i>j}h_i+O(\log n)}`$. This includes $`j=m`$ with no fresh tests. Summing over $`j,l`$ gives
```math
 \mathbb E P\le \mathbb E N\cdot
 2^{n\max_{j,l}(H_p(A\mid D_j,Z_l)-\sum_{i>j}h_i)+O(\log n)}.
```

For each realization at least $`N^2/P`$ survivors can be retained without any key collision, using zero for the empty case. In the graph of colliding distinct survivors choose vertices first in random order within their closed neighborhoods. The expected number is the sum of reciprocal closed degrees, at least $`N^2/P`$ by Cauchy–Schwarz. Applying Cauchy–Schwarz again yields $`M_n\ge(\mathbb E N)^2/\mathbb E P`$.

The resulting exponent is
```math
 \min_{j,l}\left(H_p(D_j,Z_l)-\sum_{i\le j}h_i\right)
 =\min_{j,l}\left(B_j(p)+H_p(Z_l\mid D_j)\right).
```
This proves the lower bound at rational laws, and continuity proves (1).

## Crossing inputs

There is an effective two-sided test with the same collision argument. Before applying it one may enlarge any input $`X_i`$ by appending any column determined by it on every valid code. This leaves the valid codes unchanged. For instance iterating letterwise determination and the given dependencies gives such enlargements. In what follows $`X_i`$ denotes the possibly enlarged input.

For $`S\subseteq[m]`$ write $`D_S=((X_i,Y_i))_{i\in S}`$. Define
```math
 \begin{aligned}
 L(p)&=\min_{S,l}\left(H_p(D_S,Z_l)-\sum_{i\in S} H_p(Y_i\mid X_i)\right),\\
 U(p)&=\min_{(i_1,\ldots,i_j),l}
 \left(\sum_{a=1}^j H_p(X_{i_a}\mid D_{\{i_1,\ldots,i_{a-1}\}})
       +H_p(Z_l\mid D_{\{i_1,\ldots,i_j\}})\right).
 \end{aligned}
```
The second minimum uses all ordered subsets including the empty one.

**Theorem 2.** One has $`\max_p L(p)\le R\le\max_p U(p)`$. For a fixed law $`p`$ the difference $`U(p)-L(p)`$ lies between zero and
```math
 \max_{S\subseteq[m]}\min_{\sigma}
 \sum_{a=1}^{|S|} I_p\left(Y_{\sigma(a)};D_{\{\sigma(1),\ldots,\sigma(a-1)\}}\mid X_{\sigma(a)}\right)
 \tag{2}
```
where $`\sigma`$ ranges over orderings of $`S`$ and $`I(Y;D\mid X)=H(Y\mid X)-H(Y\mid X,D)`$ denotes conditional mutual information.

Indeed use the upper argument in every order. For the lower bound choose the output tables directly on $`X_i`$ and repeat the survivor argument, partitioning pairs by the exact set $`S`$ of equal inputs. They agree on $`D_S`$ and the colliding key, while all tests outside $`S`$ use fresh entries. This gives precisely $`L`$. For any ordering of $`S`$ the corresponding upper expression equals the lower expression for $`S,l`$ plus the displayed sum of conditional mutual informations, by the chain rule. Taking minima gives (2).

Thus any maximizing law for $`U`$ with (2) zero proves exactness, for example if for each $`i`$ the output is conditionally independent of all other records given its input at that law. More generally a bound on (2) at just one maximizing law gives a certified error bound. These formulas require no game theorem. No vanishing of the error for a game of halting degree is asserted.

## Direct removal on a transitive family

Here is one case with an explicit ordinary graph and no numerical optimization. Under the nesting hypothesis suppose a group of permutations acts transitively on $`A`$ and preserves the fibers as partitions of each $`X_i,Y_i,Z_l`$. Then the maximum in (1) occurs at the uniform law by averaging and concavity. All projected variables in (1), including tuples, are uniform on their ranges. For $`U`$ a tuple of columns, write $`r(U)`$ for the cardinality of its range. It follows that
```math
 2^R=\min_{j,l}\frac{r(D_j,Z_l)}{r(D_j)}
               \prod_{i=1}^j\frac{r(D_{i-1},X_i)}{r(D_{i-1})}.
```
Each quotient is integral by transitivity on the coarser range. The edgeless graph of this order has exactly the desired ordinary capacity. Without the symmetry, the general entropy formula gives computability, with no claim that its optimizer is rational.
