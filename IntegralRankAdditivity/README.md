# Exact integral rank additivity and exceptional Goldbach signs

**Integral rank is additive for any number of integer three-tensors whose individual ranks are at most one above their third flattening ranks.** In particular, the exceptional rank gap in an arithmetic search tensor survives direct sums in full. We also narrow the possible exceptions to a sufficient sign condition for Goldbach. The argument still allows isolated failures and does not prove Goldbach.

## The tensor theorem

For arbitrary integer three-tensors $T_i$, let $r_i$ be their rational third flattening ranks and let $b$ count those with integral rank greater than $r_i$. Then

$$
R_{\mathbb Z}\left(\bigoplus_i T_i\right)\ge\sum_i r_i+b .
$$

Equality holds if each individual gap is zero or one. A decomposition with $h$ extra terms yields optimal length-$r_i$ integral decompositions for all but at most $h$ blocks. This replaces a two-thirds coefficient by one, without a format restriction. The theorem does not assert general additivity when individual gaps exceed one.

The [proof](Exact.md) uses [separation by symbolic compression](Components.md) and a [weighted dimension lemma](Weighted.md). A split after compression preserves the original integral slice coefficients. When there is no split and too few extra terms, equality of dimensions forces the coefficient map to be injective. This allows integral recovery from the remaining slices.

## What rank says about Goldbach

For one fixed [search tensor](Construction.md) $T$ let the program try every even $n\ge4$ in increasing order. For each $2\le p\le n/2$, test both $p$ and $n-p$ for primality by trial division. Output the first $n$ with no pair and halt. If the flattening rank is $r$, for every $m\ge1$ we obtain

$$
R_{\mathbb Z}(T^{\oplus m})=
\begin{cases}
mr&\text{if Goldbach is false},\\
m(r+1)&\text{if Goldbach is true}.
\end{cases}
$$

Every integral decomposition shorter than the upper value now yields an actual counterexample. Establishing which value occurs still requires arithmetic input.

For a second application take individual even targets and a program printing its input exactly when that input has a prime pair. Let $T_n$ be its input tensors, of common flattening rank $s$. For any finite set $E$ of even targets,

$$
R_{\mathbb Z}\left(\bigoplus_{n\in E}T_n\right)-s|E|=
\#\{n\in E:R(n)=0\},
$$

where $R(n)$ counts ordered prime pairs of sum $n$. Another family, built by printing $n$ exactly when the phase $C_n$ is positive, has excess equal to the number of nonpositive phases. Both families attain the flattening bound over every nonzero commutative local ring. These are effective constructions without an explicit small array or a rank decision algorithm.

## What an isolated sign failure would mean

The [elementary criterion](Criterion.md) gives $C_n\le0\Rightarrow R(n)>0$. It uses an exact rational sum over shifted primes. The reverse implication is not assumed.

* The [hybrid upper sieve](Hybrid.md) improves the sufficient ordered representation threshold for strict negativity from $0.185 B_n$ to $0.174 B_n$ for all sufficiently large even targets, where $B_n$ is the Hardy–Littlewood prediction. This improves the upper bound for the composite contribution. It supplies no uniform lower bound for $R(n)$.
* The [exceptional set estimate](SparseSign.md) gives $C_n\le-0.01 B_n$ outside $O(X^{1-\delta})$ targets in $(X/2,X]$ and at most one specified progression associated to a possible real zero. For infinitely many cutoffs the power saving holds up to the cutoff without removing a progression. Thus for those cutoffs the phase-counting construction has excess at least the number of targets minus $O(X^{1-\delta})$.
* The [conditional converse for real zeros](Zeros.md) shows why a sign exception need not signal the absence of a prime pair. A sufficiently close real zero of one of the specified character types would force **many positive phases at represented integers**. The zero hypothesis is unproved. This also gives a necessary zero-free region for the proposed uniform sign method.

The [pointwise estimates](Pointwise.md) and [almost-all asymptotic](TypicalSign.md) supply background and details used in the analytic arguments. The main proofs are written mathematics. A Lean audit covers the rational coefficient recovery step in the tensor theorem. [Finite checks](Checks.md) test mathematical identities, and the sieve note includes its integer enclosure program. None of the checks establishes the missing pointwise sign or solves the conjecture.
