# Two independent obstructions on the same integral tensors

We give a countable family with two independently specified comparisons. One is a complex obstruction that survives every common nonzero catalyst. The other is an exact prime cost inside a single rational orbit. The integral family uses positive scalar weights. A separate complex version with algebraic phases preserves all singular spectra.

## The integral family

Fix order six and any finite collection of partitions as in [the partition theorem](Mixed.md), taking extra constant partitions to reach $5r$ if needed. Write $P_a$ for its integral forms. For every rational prime $p$ use the duplicated Latin table of $x+y=z$ on $\mathbb Z/3$, giving the origin weight $p$ and all other entries weight one. Call this integral order-six tensor $L_p$. Identify arrays with forms in their fixed bases. For a finite multiset $M$ of primes put $L_M=\bigotimes_{p\in M} L_p$, including scalar one for the empty product. Form

$$
U_{a,M}=P_a\otimes L_M .
$$

**Dichotomy.** For multisets of the same length, different multisets give complex tensors incomparable under degeneration after every common positive power and any common nonzero catalyst, regardless of $a$. For a fixed multiset the exact simultaneous GL and SL localization costs among the $a$ are those of the original partitions, at every common positive power. In particular the equivalence classes over the complex numbers at fixed length are precisely the multisets.

**Proof.** The positive primes are independent in $\mathbb C^\times/\mu_\infty$ by unique factorization. In the final Latin test of [weighted cancellation](Phases.md) the maximum exponent of each independent weight recovers its multiplicity up to the same fixed positive factor. The proof of equal orbit dimensions divides out nonzero weights and works without modulus restrictions. Over $\mathbb C$ each $P_a$ becomes the same diagonal tensor up to local equivalence, so its powers can be absorbed into the arbitrary catalyst. Different multisets remain different after repeating each the same positive number of times.

For the arithmetic assertion $L_p$ is concise with scalar rational centroid. A centroid action on one leg has no off-diagonal entries since its result must also be obtainable on a leg outside that pair, leaving the pair matched. Within a pair the other label and the other two pairs specify the original tuple, so mismatch entries cannot cancel. The diagonal coefficients must agree at all six positions of every tuple. Any two labels of different sorts occur together. This forces a single scalar. Products preserve scalar centroid and the leg dimensions are odd. The partition theorem now applies with the corresponding power of $L_M$. This proof does not invert the primes used as weights.

Thus the multiset labels and the partition costs may be chosen independently. The local rings in the second comparison are localizations of the integers. The first comparison concerns complex orbit closures and imposes no arithmetic condition on the extra catalyst.

## Algebraic flat-spectrum generators

For either continuous construction in [weighted cancellation](Phases.md) there is also an explicit countably infinite choice of independent algebraic phases in $\mathbb Q(i)$. For each rational prime $p\equiv1\bmod4$ choose one Gaussian prime $\pi_p$ above it and put $z_p=\pi_p/\overline{\pi_p}$. These have absolute value one. A finite multiplicative relation modulo roots of unity has zero valuation at every $\pi_p$, so all its exponents vanish. Dirichlet's theorem supplies infinitely many choices. In the four-party construction all normalized entries then lie in $\mathbb Q(i)$, as do the Latin entries in the six-party construction. This gives independent finite-product obstructions with identical spectra at each length. It does not turn the integral positive-weight example above into a flat-spectrum statement.
