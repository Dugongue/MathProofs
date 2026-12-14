# What the pair-sum Hilbert symbols alone can detect

The dyadic argument uses a product of quadratic Hilbert symbols with inputs built from the pair sums. This note gives a limitation for that particular strategy. It is useful to distinguish simultaneous local data from a single rational orbit.

**Proposition.** Fix any length $n\ge3$, any $k\ge3$, and any finite set $P$ of odd primes. Choose positive integers $a_p$ and let

$$
 D=2^k\prod_{p\in P}p^{a_p}.
$$

There are infinitely many rational parameters $c$ of reduced denominator $D^2$ with exact period-$n$ orbits over the reals, over $\mathbb Q_2$ and over each $\mathbb Q_p$ for $p\in P$, such that the following holds simultaneously. For **every** pair $M,N$ of signed Laurent monomials in the distinct-index sums $x_i+x_j$, the product of $(M,N)_v$ over these places is one. Any odd good prime would necessarily have symbol one on an actual rational cycle.

Thus, if at odd good primes one only uses the unit property of pair sums, these product tests admit consistent local data at every depth $k\ge3$. This includes ratios and arbitrary integer powers. The proposition does not assert local periodicity at every good prime, global rationality, or the existence of common rational values for the sums. Tests using actual residues at good primes, or comparing the same rational values across places, impose additional conditions.

## Proof

Choose $R=A/D\ge4$ with $A$ a positive integer congruent to 1 modulo every $p\in P$ and satisfying

$$
 A\equiv(-1)^h D_{\mathrm{odd}}\pmod8,\quad D_{\mathrm{odd}}=D/2^k,\quad
 h=\sum_{p\in P,\ p\equiv3\bmod4}a_p\bmod2 .
$$

Such $A$ exist arbitrarily large by the Chinese remainder theorem. Set $c=-R^2$. Choose any cyclic word of signs $\sigma_i$ with $n$ distinct rotations, for example one minus sign and $n-1$ plus signs.

Over the reals solve $x_i=\sigma_i\sqrt{R^2+x_{i+1}}$ by contraction on the box $[-2R,2R]^n$ with its sup norm. The radicand is at least $R^2-2R$ and the Lipschitz constant is at most $1/(2\sqrt{R^2-2R})$. The box is invariant and the signs are the chosen signs.

At each bad finite place put $x_i=R\sigma_i(1+2y_i)$. The equations become

$$
 y_i=\frac{\sigma_{i+1}}{4R}(1+2y_{i+1})-y_i^2 .
$$

The right side defines a contraction on the product of maximal ideals. Indeed $1/(4R)$ has positive valuation at each of the stated primes, and differences of squares acquire a factor in the maximal ideal. The signed classes are disjoint modulo $p$ after division by $R$ at odd primes, and modulo four at 2. The local orbits all have exact period $n$ by primitivity of the word.

At 2 we have $y_i\equiv 1/(4R)\pmod4$ for all $i$, since the $y_i$ are even and changing the sign of an even 2-adic integer preserves its residue modulo four. Thus $1+y_i+y_j\equiv1\pmod4$.

Write $T=1/(2R)$. For equal signs the sum has the form $\sigma_i T^{-1}(1+y_i+y_j)$ at finite bad places. For opposite signs the same formula holds for the difference. Put $V_{ij}=1+y_i+y_j$. Over the reals the corresponding formula holds with $V_{ij}=(|x_i|+|x_j|)/(2R)>0$. For opposite signs advance the pair until its next disagreement of signs, which occurs by periodicity. The ratio of the final and initial differences gives the product of the successive sums. Dividing by the intermediate equal-sign sums therefore expresses the remaining initial sum as

$$
 \eta T^e \prod V_{ij}^{m_{ij}}
$$

with sign $\eta$ and integer exponents depending only on the word and the chosen indices. This form now holds for all pairs, and hence for every signed Laurent monomial, with the same sign and exponents at every selected place.

Write the signs of $M,N$ as $(-1)^u,(-1)^v$ and their exponents of $T$ as $m,l$. At odd $p\in P$ all $V_{ij}$ are principal units and $v_p(T)=a_p$. The odd-prime formula, or bilinearity with $(T,T)_p=(-1,T)_p$, gives the following product over $P$.

$$
 \prod_{p\in P}(M,N)_p=(-1)^{h(ml+ul+vm)} .
$$

The real symbol is $(-1)^{uv}$. At 2 the unit part of $T$ is $(-1)^h$ modulo eight by construction. When $k=3$ both valuations are even, and every $V_{ij}$ is 1 modulo four. For $k\ge4$ all $y_i$ are divisible by four by the contraction equation, and $y_i\equiv1/(4R)\pmod8$, so every $V_{ij}$ is 1 modulo eight. In both cases the valuation terms of the dyadic symbol vanish. The odd unit parts of $M,N$ are $(-1)^{u+hm}$ and $(-1)^{v+hl}$ modulo four. Thus the dyadic exponent is

$$
 (u+hm)(v+hl)\equiv uv+h(ul+vm+ml)\pmod2 ,
$$

exactly canceling the other places. This proves the assertion.

The Hilbert formulas and the good-prime unit argument are recalled in the [dyadic note](Proof.md).

## Adding a finite set of good places

One may also prescribe any finite set of odd primes outside $P$ at which an integral local parameter is known with a simple exact period-$n$ point. Here simple means the multiplier is different from one in the local field. A periodic point for an integral parameter is integral, since a point of absolute value greater than one would escape. The local implicit function theorem applied to $f_c^n(x)-x$ shows that the parameter may vary in an open neighborhood. Exact period persists after shrinking the neighborhood, by the nonvanishing of the lower iterate differences.

Fix $A$ as above and use $c=(-A^2+L)/D^2$, where $L$ is an integer divisible by 32 and every prime in $P$. Impose congruences on $L$ at the specified good primes so that $c$ belongs to each required neighborhood. This is possible by the Chinese remainder theorem since $D$ is a unit there. Take $L$ arbitrarily negative. The numerator stays coprime to $D$. Use $\sqrt{-c}$ in place of $R$ for the real branch construction only. At the finite bad places the contraction acquires the additive term $-L/(4A^2)$, in the maximal ideal at each such place and divisible by eight at 2. The preceding unit computations therefore still hold. At the added good places the sums are units by telescoping. The selected good places impose no change on the product. This is a finite local compatibility statement, with no assertion of global rational points.
