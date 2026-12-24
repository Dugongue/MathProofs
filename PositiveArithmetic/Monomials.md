# Which upper monomials cause exponential complexity?

Fix a finite library of monomials with coefficient one and positive integer exponents on distinct formal arguments. Allow linear integer constraints and atoms

```math
x\le \prod_{j=1}^r y_j^{d_j}
```

over the naturals, with variables, repetitions and the constant one allowed as arguments. Constants can equivalently be pinned by linear equations.

**Theorem.** Satisfiability is NEXPTIME-complete if the library contains a monomial in at least two arguments with some exponent one. In every other case it is NP-complete. On the hard side, counting all solutions on the promise of finitely many solutions is #EXP-complete under parsimonious polynomial reductions.

Thus $`x\le yz^{2026}`$ suffices. An arbitrary mixture of $`x\le y^2z^3`$ and $`x\le u^7v^{11}w^2`$ remains on the polynomial-witness side. The point is the role of a linear factor in a mixed term. The construction below extends the prequadratic case of [Cantone](https://arxiv.org/html/2612.34346v2).

## Upper bounds

For the easy side absorb degree-one atoms into the linear system. Take a satisfying point and fix its zero pattern, requiring every other coordinate to be at least one. If a product vanishes require its output zero as well. Decompose the integral linear solution as

```math
u+\sum_{j=1}^a m_j r_j,\qquad a\le n ,
```

where $`u`$ is feasible integral and $`r_j`$ are nonnegative integral recession rays. The coordinates of $`u,r_j`$ are bounded by a common polynomial-bit $`H\ge1`$. Indeed homogenize the linear polyhedron, decompose the point at height one into at most $`n+1`$ independent primitive rays, and strip integer coefficients on the height-zero rays. The remaining coefficients are at most one. The primitive coordinates have polynomial bit length by the cofactor bound on tight rows.

Clip the multiplicities at $`T=(n+1)H`$. Every new coordinate is at most $`T^2`$. Every decreased factor stays at least $`T`$ and occurs to power at least two. All other factors of a nonzero product stay positive. Thus each changed product bound holds and unchanged products suffice by monotonicity. Linear integer feasibility gives NP-hardness.

For general monomials a chain of bounds on partial products reduces feasibility to PQ. Each partial variable is at most its intended product and can attain that value. On finite-solution instances the expanded set is finite too, since all auxiliary ranges over each original tuple are finite. To see the size bound directly for finite PQ sets with $`n`$ variables, let $`b_0`$ bound all absolute coefficients and constants and be at least two. Set $`b_{j+1}=1+(n+1)n!(2b_j)^n`$. If a solution exceeds $`b_{n+1}`$, find an interval $`(b_j,b_{j+1}]`$ containing no coordinate, $`0\le j\le n`$. Fix the smaller coordinates, linearize products with a fixed factor and drop the other products temporarily. Every larger coordinate exceeds the vertex bound $`n!(2b_j)^n`$, so it grows on some recession ray. Adding a sum of such integral rays eventually satisfies all dropped products by quadratic growth. This contradicts finiteness. The bound has singly exponential bit length. Guess the original variables only, in fixed-length padded binary, and test all atoms. This proves #EXP membership. General feasibility membership follows from Cantone's Theorem 2.

## Forcing doubly exponential constants

Pin all extra factors to one to obtain $`x\le yz^d`$. For $`d=1`$ the prequadratic construction applies directly. Suppose $`d\ge2`$. We force $`p_i=2^{d^i}`$ by a system of size linear in $`h`$ for fixed $`d`$.

Require $`p_0=2`$, $`2\le p_{i+1}\le p_i^d`$ and $`X_0\ge1`$. For $`0\le i<h`$ impose

```math
V_{i,0}=X_i,\qquad V_{i,j-1}\le V_{i,j}p_i^d\quad(1\le j<d),\qquad
X_{i+1}=\sum_{j=0}^{d-1}V_{i,j}.
```

At the end impose

```math
Z=1,\qquad X_h+Z\le Zp_h^d,\qquad
(2^d-1)\left(Z+\sum_{i<h}\sum_{j=1}^{d-1}V_{i,j}\right)\le X_0 .
```

All compound left sides are named by linear equations. For $`q>1`$ put $`A(q)=\sum_{j=0}^{d-1}q^{-j}`$. The key identity is

```math
A(q)-1+\frac{A(q)}{q^d-1}=\frac1{q-1}.
```

The tail cost starting at $`i`$, consisting of $`Z`$ and all later positive-index $`V`$ terms including stage $`i`$, is at least $`X_i/(p_i^d-1)`$. This holds at $`h`$ by the terminal bound. At stage $`i`$ put $`q=p_i^d`$. The immediate cost is at least $`X_i(A(q)-1)`$ and $`X_{i+1}\ge X_i A(q)`$. The next denominator is at most $`q^d-1`$, so the identity proves the induction. The budget at zero forces equality throughout. All $`X_i`$ are positive. Thus $`p_{i+1}=p_i^d`$, $`V_{i,j}=X_i/p_i^{dj}`$, and $`X_h=p_h^d-1`$.

Conversely, at these powers the unique values

```math
X_i=(p_i^d-1)\prod_{u=i}^{h-1}p_u^{d(d-1)}
```

make every indicated division integral and all equations tight. In particular with $`B=p_{h-1}`$ the three constants

```math
B^d=p_h,\qquad B^{d^2}=X_h+1,\qquad
B^{d^2-d}=X_h+1-X_{h-1}
```

are available linearly.

## Extracting a square without lower product bounds

Put $`t_j=j`$ for $`0\le j\le d`$. Choose rational $`c_j`$ from the nonsingular Vandermonde system

```math
\sum_j c_j t_j^{k-1}=
\frac{\binom d k}{\binom d{k-1}}\sum_j t_j^k
\qquad(1\le k\le d+1),
```

with zero numerator at $`k=d+1`$. Clear denominators with $`A>0`$, $`C_j=A c_j`$. Comparing coefficients of $`b^k`$ gives

```math
\sum_{j=0}^d (AB-C_j b)(B+t_j b)^d=A(d+1)B^{d+1}.
```

Fix a sufficiently large library-dependent integer $`K`$ so that $`Kb\le B`$ implies $`AB-C_j b\ge1`$ for every $`j`$. Split each first factor into one and its remainder. Introduce two upper outputs per term with these respective first factors, and one further output bounded by

```math
A(d+1)(B^{d^2-d}-B) B^d .
```

This last bound is a single allowed atom with second argument $`B`$ and first argument defined by the available linear constants. Require all outputs together to sum to $`A(d+1)B^{d^2}`$. The identity forces equality in every bound. In particular the unit outputs give all values $`(B+t_j b)^d`$ exactly.

By interpolation in $`t`$ their fixed rational linear combination gives the quadratic coefficient

```math
F(b)=\binom d2 B^{d-2} b^2 .
```

Clear scalar denominators in the linear equations. Now

```math
F(a+b)-F(a)-F(b)=F(c+1)-F(c)-F(1)
```

is equivalent to $`ab=c`$. Use the same $`B`$ for every gate. If the intended arithmetic is bounded by $`M`$, take $`B\ge K(2M+2)`$, and impose the buffer tests for every interpolation input. All new variables are uniquely determined by a legal arithmetic assignment.

## Transfer of hardness

For clarity, the decision lower bound can use the bounded arithmetic preceding compilation in Cantone's §§4–6. The constructed positive witnesses have at most $`2^{\mathrm{poly}(n)}`$ bits, so polynomial $`h`$ suffices for the buffer. Every solution of the simulation satisfies the exact underlying equations. For the counting lower bound one needs the additional uniqueness of the arithmetic representation. We supply that step next.

## Unique arithmetic names for accepting paths

We use the CRT summation of [Ganz, §3.4](https://hexagonmath.org/pdf/2612.01309v1) in the circuit formulation of Cantone, §§4–5. To avoid any choice of labels or prime set, use the table itself to list the candidate primes.

Let $`W=2^m`$ be a table width with $`m\ge1`$. Set $`\ell=m+\lceil\log_2(m+1)\rceil+5`$, $`R=2^\ell`$, $`w=4R`$, $`k=w^2`$. The estimate $`2^R/(R+1)\le\binom R{R/2}\le R^{\pi(R)}`$ gives at least $`W`$ odd primes below $`R`$. The upper estimate follows by summing the factorial valuations, with at most one contribution per prime power. The number of blocks $`R/W`$ is polynomial in $`m`$.

Use exact natural arithmetic with all residues canonical. Every congruence compares Euclidean remainders on nonnegative expressions, so the quotients and remainders are unique. Set $`Q=M^{2k}`$ for unknown $`M\ge2`$. Idempotents modulo $`Q`$ encode bits independently on each maximal prime-power component by CRT and coprimality of consecutive integers. Multiplication and complement modulo $`Q`$ implement AND and NOT. Take $`\ell`$ idempotent digit wires and test odd primality on them in every component by a polynomial-size deterministic Boolean circuit from the [AKS algorithm](https://doi.org/10.4007/annals.2004.160.781) with its [correction](https://doi.org/10.4007/annals.2019.189.1.6). Let $`P`$ be their binary weighted sum modulo $`Q`$ and impose $`M\mid P`$. If $`p^e`$ exactly divides $`M`$, the encoded prime there is divisible by $`p^e`$, hence equals $`p`$ and $`e=1`$. Conversely every nonempty set of such primes gives these data uniquely.

For a residue $`G`$ with local values $`0\le g_p\le2^R`$ use the congruences modulo $`Q`$

```math
2H+1\equiv P^w,\qquad C\equiv GH^w,\qquad YP^k\equiv CM^k,
```

with $`H,C`$ canonical, $`0\le Y<M^k`$ and $`2^wY\le \tau M^k<2^wY+M^k`$. The first residue is unique by oddness. Put $`c_p=g_p((p^w-1)/2)^w`$. Cancellation locally gives $`Y\equiv c_p(M/p)^k\bmod p^k`$. Thus $`Y`$ is uniquely the sum of $`c_p(M/p)^k`$ modulo $`M^k`$. There is no wraparound since the sum divided by $`M^k`$ is

```math
2^{-w}\sum_p g_p(1-p^{-w})^w<1.
```

After multiplication by $`2^w`$ the deficit from the integer $`\sum g_p`$ is at most $`wR2^{R-w}<1`$. Hence $`\tau=\sum g_p`$, denoted $`S(G)`$.

Take $`m`$ address idempotents $`\lambda_j`$ and form

```math
E\equiv\prod_{j<m}(1+\lambda_j(2^{2^j}-1))\pmod Q .
```

Its local values are $`2^{i_p}`$ for the encoded addresses. Require $`S(1)=W`$ and $`S(E)=2^W-1`$. A repeated address would allow a binary carry, giving fewer than $`W`$ powers for a word with $`W`$ one-bits. Thus the addresses are bijective. Each idempotent $`s`$ now has a bijective word readout $`S(sE\bmod Q)`$.

Read the prime digit wires as words and introduce the idempotents whose readouts are these words divided by two with downward rounding. They give the next prime's digits except at the last position. Test strict increase at every nonfinal address. The high bits of the original words give the last prime $`b`$. Evaluate odd primality locally on each block $`aW+i`$ by concatenating block number and address. Concatenate the $`R/W`$ resulting words by shifts to obtain $`T`$, with one-bits exactly at all odd primes below $`R`$. Form $`E'`$ by the same selector product as $`E`$ with the prime digits instead of address digits. Require

```math
S(E')=T\bmod 2^{b+1}.
```

The selected primes are distinct, so this equates their set with the entire prefix through $`b`$. It forces the first $`W`$ odd primes in order. Conversely this labeling works. The modulus $`2^{b+1}`$ uses the selector product with the ordinary digits of $`b`$ and an extra factor two. Thus all names of a given table are determined.

All these operations have descriptions polynomial in $`m`$. Powers have specified exponents of polynomial bit length in $`m`$ and use binary powering. The modulus $`Q`$ has $`O(kW\ell)`$ bits. The raw powers in the congruences have exponents at most $`2k`$, selector products have at most $`\ell`$ factors, and each gate resets to a canonical residue. Thus bit lengths are polynomial in $`W`$. Word shifts are Euclidean quotients or multiplication by powers of two with reduction modulo $`2^W`$.

For a fixed nondeterministic machine of time $`2^{p(n)}`$ take a square tableau of power-of-two side at least eight times the time and input length, with $`m`$ polynomial and $`W`$ its area. Record at the head the chosen transition index, distinguishing coincident moves. Pad halted paths uniquely by idle moves. Represent each letter by a bit plane. Check one letter per cell, the initial word and state, blank end columns, predecessor triples and a final accepting head. The initial head is centered far from either end. Tests compare shifted planes at offsets the side length and its two neighbors, masking by the row and column bits. Each triple determines the new symbol and head state, leaving just the next legal choice at the new head. Induction gives exactly the accepting paths, with all gates uniquely determined. The input and address masks require only polynomially many tests. A tape simulation can be deterministic between recorded choices.

Use the uniform buffer above for $`d\ge2`$. For $`d=1`$ use Cantone's Lemma 3 with terminal multiplier one, so its forced constants and division variables are unique. For $`a,b\le B`$ split each into itself and its complement to $`B`$. Bound four outputs by the four pairwise products of the two splits and prescribe total $`B^2`$, available from the next forced constant. All four bounds are tight and one output is $`ab`$. In either case no unbounded multiplier or nondeterministic choice remains beyond the accepting path. This proves the parsimonious assertion. $`\square`$
