# Independent obstructions in order three

The following combines [pencil factorization](Pencils.md) with [bounded-generator localization](Bounded.md). It also explains the difference between finite and asymptotic subrank on the same arithmetic family.

**Theorem.** Prescribe any finite collection of partitions of a finite set of objects, and a prime threshold $X\ge2$. There is a fixed family $P_a$ of integral three-slot tensors and a countably infinite alphabet of integral pencils $L_i$ of format $4\times4\times2$. For any finite multiset $M$ of letters put
$$
U_{a,M}=P_a\otimes\bigotimes_{i\in M}L_i .
$$

* At each fixed length, distinct multisets give incomparable complex orbits under degeneration after every common positive power and every common nonzero complex catalyst, independently of the objects.
* At fixed multiset the minimum number of rational primes inverted for simultaneous equivalence of a nonempty subfamily equals the sum, over partitions, of the numbers of represented parts minus one per partition. This holds under GL and SL, for all common positive powers, even after adjoining any nonzero tensor built by sums and products of integral three-slot generators of leg sizes at most four. At least this many primes above $X$ are necessary.
* The pencils themselves have identical singular spectra across every cut after normalization. At equal lengths all their normalized products do as well.

For the construction, take rational unit vectors $(c,s)$ on the real circle with both coordinates nonzero. The four vectors
$$
(1,0),\quad (0,1),\quad (c,s),\quad (-s,c)
$$
give a projective configuration with cross-ratio $-s^2/c^2$ in one ordering. Rational parametrization gives infinitely many values and each projective type gives only finitely many. Select one per type and clear denominators by a common scalar per pencil. The vectors are two orthonormal bases before clearing denominators. Thus the normalized one-leg densities are $I_4/4,I_4/4,I_2/2$. This also proves the spectral assertion for products.

Use the bounded-generator theorem with $B=4$, $h=3$, $\ell=5$, $s=1$ rational padding and enough positions $2r$ to hold the partitions. Fill spare positions with constant partitions. The arithmetic conclusion follows because any product of the chosen pencils, repeated as often as desired, is an allowed catalyst. Over the complex numbers the trace tensors all split into diagonal tensors of size $5r+1$ up to independent changes of basis. They can therefore be absorbed into the common catalyst for the pencil theorem. Repetition multiplies the multiplicities by the power, proving the first assertion. The flat spectra claimed here concern the normalized pencil factors. The lattice bases of the trace factors need not be orthonormal.

## An exact cyclic comparison

Instead of the pencil alphabet take a triangle of three two-dimensional wires, that is, the ordinary two-by-two matrix multiplication tensor $W$ whose legs have size four. The same arithmetic conclusion holds for $P_a\otimes W$ at every power. Over the complex numbers the $N$th power is equivalent to the direct sum of $(5r+1)^N$ copies of matrix multiplication of side $2^N$. Its minimum flattening rank is $(5r+1)^N4^N$. Its border subrank is exactly
$$
(5r+1)^N\,3\cdot4^{N-1}
$$
by the additive geometric rank argument in [the cycle theorem](Cycles.md). The earlier equality for ordinary subrank is withdrawn. With $r'=2^N$, the ordinary proportion is at most $(r'+2)/(2(r'+1))$ by the recovery-time bound in that note. Thus the ordinary proportion has limsup at most one half, the border proportion is three quarters at every power, and the asymptotic subrank reaches the original minimum cut by taking independent restrictions of the copies and using the triangle min-cut theorem. This construction uses even-dimensional generators throughout the extra tensor, outside the odd-leg hypothesis of the earlier partition argument.
