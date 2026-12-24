# Canonical arithmetic for exponentially long tables

**Theorem.** A polynomial-size system of linear constraints and upper product bounds $`x\le yz`$ over the naturals can represent a Boolean table of width $`W=2^m`$ with exactly one full solution for each possible table. Size is polynomial in $`m`$, including the description of the width. The construction works simultaneously for any explicitly listed tables, with size polynomial in their number and $`m`$. It admits pointwise Boolean circuits, address bits, constant shifts and tests, preserving unique extension. Consequently counting **all** solutions of finite-solution prequadratic systems is #EXP-complete under parsimonious reductions, as a promise problem. Here #EXP counts accepting paths in nondeterministic time $`2^{n^{O(1)}}`$.

The starting points are [Cantone, §§2–6 and Appendices A, C](https://arxiv.org/html/2612.34346v2) and the CRT sum and order-preserving labels of [Ganz, §§3.4 and the proof of Theorem 3.6](https://hexagonmath.org/pdf/2612.01309v1). Ganz uses primes in an interval and a factorial construction. Here the partially labeled table computes the entire short list of candidate primality blocks. A single prefix equality then selects exactly the first $`W`$ odd primes. We give the argument independently of fixed-polynomial representation claims.

## Reading a table before fixing its coordinates

Assume $`m\ge1`$. Set

```math
\ell=m+\lceil\log_2(m+1)\rceil+5,\quad R=2^\ell,\quad w=4R,\quad k=w^2 .
```

There are at least $`W`$ odd primes below $`R`$. Indeed $`2^R/(R+1)\le {R\choose R/2}\le R^{\pi(R)}`$, since each prime power contributes at most one to its prime's valuation in the factorial difference. Hence $`\pi(R)\ge R/(2\ell)\ge2W`$.

First use ordinary exact arithmetic, later compiled to PQ. Use canonical representatives for every residue. Congruences compare Euclidean remainders, introducing unique quotients and remainders on nonnegative sides. Move negative terms across before division.

Take $`M\ge2`$ and $`Q=M^{2k}`$. Idempotents modulo $`Q`$ are precisely independent bits on its maximal prime-power factors, by coprimality of consecutive integers and CRT. Use multiplication and complement modulo $`Q`$ for AND and NOT. Require $`\ell`$ idempotents $`b_j`$ with $`b_0=1`$ to pass an odd-prime test in every component. Use a deterministic polynomial-size circuit generated from the [Agrawal–Kayal–Saxena algorithm](https://doi.org/10.4007/annals.2004.160.781) with its [errata](https://doi.org/10.4007/annals.2019.189.1.6). Require

```math
P\equiv\sum_{j<\ell}2^j b_j\pmod Q,\qquad M\mid P .
```

If $`p^e`$ exactly divides $`M`$, the local prime encoded by these bits is divisible by $`p^e`$, hence equals $`p`$ and $`e=1`$. Conversely every nonempty choice of distinct odd primes below $`R`$ gives this data uniquely.

For a canonical $`G`$ whose local values are $`0\le g_p\le2^R`$, impose

```math
2H+1\equiv P^w,\quad C\equiv GH^w,\quad YP^k\equiv CM^k\pmod Q,
```

```math
0\le Y<M^k,\qquad 2^wY\le \tau M^k<2^wY+M^k .
```

Here $`H,C`$ are canonical and $`H`$ is unique since $`M`$ is odd. Write $`c_p=g_p((p^w-1)/2)^w`$. Cancelling $`p^k`$ locally gives $`Y\equiv c_p(M/p)^k\bmod p^k`$. Thus $`Y`$ is the unique residue modulo $`M^k`$ of $`\sum_p c_p(M/p)^k`$. Dividing the sum by $`M^k`$ yields

```math
2^{-w}\sum_p g_p(1-p^{-w})^w<1.
```

There is no wraparound. After multiplying by $`2^w`$, the deficit from $`\sum_p g_p`$ lies between zero and $`wR2^{R-w}<1`$, by Bernoulli's inequality. Thus $`\tau=\sum_p g_p`$ uniquely. Denote this operation by $`S(G)`$.

Choose $`m`$ idempotents as address bits, giving local integers $`i_p<W`$. Using these wires $`a_j`$ form the canonical residue

```math
E\equiv\prod_{j<m}\big(1+a_j(2^{2^j}-1)\big)\pmod Q.
```

Its local values are $`2^{i_p}`$. Impose $`S(1)=W`$ and $`S(E)=2^W-1`$. Any repeated exponent would permit a binary carry, leaving fewer than $`W`$ summands for a number with $`W`$ one-bits. Thus all labels occur once. For any idempotent $`s`$ its readout $`A(s)=S(sE\bmod Q)`$ is a bijection to the integers in $`[0,2^W)`$ for this labeling.

## Removing both choices

Write $`p_i`$ for the prime at position $`i`$. For each $`j<\ell`$ take the unique idempotent with readout $`\lfloor A(b_j)/2\rfloor`$. Its bit at $`i<W-1`$ is digit $`j`$ of $`p_{i+1}`$. Test pointwise that either the address is last or the current prime is strictly smaller than the shifted prime. Hence $`p_i`$ increase. The largest prime $`b`$ has digits $`\beta_j=\lfloor A(b_j)/2^{W-1}\rfloor`$. Form

```math
D=2\prod_{j<\ell}\big(1+\beta_j(2^{2^j}-1)\big)=2^{b+1}.
```

For each $`0\le a<R/W`$, run the odd-prime circuit locally on the concatenation of the high bits of block number $`a`$ and the $`m`$ address bits, representing $`aW+i`$. Let $`T_a`$ be its readout. Then

```math
T=\sum_{a<R/W}2^{aW}T_a=\sum_{p<R,\ p\ \mathrm{odd\ prime}}2^p .
```

The number of blocks is $`O(m+1)`$. Form $`E'`$ by the product for $`E`$ using all $`\ell`$ prime bits in place of address bits. Impose

```math
S(E')=T\bmod D .
```

The left side has precisely the chosen primes as one-bit positions, the right side all odd primes through $`b`$. Thus the prime set and its increasing labeling are forced. Conversely the first $`W`$ odd primes in order satisfy every test. All circuit wires, residues and divisions are determined. The initial arbitrary labeling has disappeared from the solution count.

## Size and exact compilation

Each raw arithmetic value has bit length $`W^{O(1)}`$. Indeed $`M`$ has at most $`W\ell+1`$ bits and $`Q`$ has $`O(kW\ell)`$ bits. Gates reduce to canonical residues at each step. The powers of these residues have exponents at most $`2k`$, and the selector products have at most $`\ell`$ factors of bit length $`O(R+\log Q)`$. The block concatenation uses $`O(R)`$ bits. Partial products in binary powering satisfy the same polynomial estimate, and Euclidean quotients and remainders fit the operand bounds. Powers with specified exponents use $`O(\log W)`$ operations each. All arithmetic descriptions are polynomial in $`m`$.

Pointwise gates have determined outputs. A right shift uses Euclidean division and a left shift uses multiplication followed by reduction modulo $`2^W`$. Reading the output back into an idempotent is unique. Arbitrary widths at most $`W`$ use upper zero padding. In particular bitwise inclusion of free words has exactly one extension on true inputs and zero on false inputs. The same holds for a DQBF matrix given its Skolem tuple. Represent each function by its full table and for every excluded bit $`j`$ equate the address-bit-zero part shifted left by $`2^j`$ to the address-bit-one part. These identities are exactly independence from those bits.

Apply the forcing and four signed products of [Growth, Theorem 2](Growth.md), bounding the original arithmetic variables by $`P_h`$ with $`h=O(m+1)`$ chosen from the preceding estimates. This uses only the arithmetic identities in that proof. Its forcing variables and all product auxiliaries are unique. The internal variables of the compilation need no further imposed bound.

## Counting paths

Fix a nondeterministic one-tape machine running for at most $`2^p`$ steps, with $`p\ge\lceil\log_2(n+2)\rceil`$. Standard tape simulations can be deterministic between original choices. Record the actual transition index at the head of each nonfinal row, even for transitions with identical effects. Use unique idle transitions after halting. Take a square of side $`2^{p+3}`$ in row-major order, with the initial head in the middle of the first row. It has width $`W=2^{2(p+3)}`$ as a flattened table.

Use one bit plane per symbol of the finite alphabet of ordinary cells and head cells carrying state, symbol and legal transition index. Require exactly one letter per position. Set the initial tape and state, including the input at specified offsets, allowing exactly the legal first choices. Require blank end columns. For each later interior cell test the triple immediately above it against its new letter. The triple determines its symbol and possible head and state by the recorded move. Only a new head has a choice of legal index. A nonhalting state with no legal move is treated as rejecting. The test uses shifts by the side and its two neighbors, with row and column masks given by address bits. Require acceptance at the final head. Induction from the unique initial head gives exactly one head on each row, which cannot reach the boundary before halting. Thus each accepting path gives one table tuple and conversely. Initialization uses polynomially many address tests in $`n+p`$ and the same bit bounds as above.

This gives the parsimonious lower bound, even with the exceptional matching of Growth. For membership, [Geometry](Geometry.md) bounds every coordinate of every finite solution set by a number of singly exponential bit length. Guess one fixed-length zero-padded string per coordinate and check the system. Exactly one branch represents each solution. No test of the finiteness promise is needed. $`\square`$
