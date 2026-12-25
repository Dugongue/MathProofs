# Entropy bounds from coupled unions, conditional choices and traces

For a finite union-closed family of $m\ge2$ distinct sets, the sharp entropy question asks whether every law with element frequencies bounded by $p\le1/2$ satisfies $H(X)\le h(p)\log_2 m$, with binary entropy and joint entropy in the same units. The uniform law would then have a point of frequency at least half. See [The residual entropy curve of union-closed families](https://hexagonmath.org/abs/2612.07043v1).

## Results

* [Coupled unions](Coupling.md) establishes the sharp law for **every family** at $p\le c/(\log_2 m)^{1/3}$ with an absolute, nonexplicit $c>0$. At positive caps in that interval equality requires independent choices of disjoint groups of elements. The key is a consistent change of the joint law of the copies. The number of copies is an integer, but their union is calibrated to be exactly fair on the independent-bit model.
* [Disjoint members](Structure.md) gives the frequent-element conclusion when $k\ge1$ disjoint nonempty members generate at least two fifths of the rows, counting the empty set. Extra rows can cut across several blocks. This result concerns uniform frequencies.
* [Posterior traces](Endpoint.md) strengthens an entropy deficit estimate at caps below the infimum of the maximum uniform frequency. It keeps intersection information from two traces, and gives an explicit finite-dimensional correction.
* [Conditional alphabets](Transport.md) proves the full sharp inequality under increasing menu sizes and a common weighting condition. The available choices can depend on history. A near-equality estimate controls disagreement between two full output sequences given the same inputs.
* [Zero-error channels](Codes.md) gives a sharp-law criterion when the rows with each fixed marker pattern admit a distinguishing code. The proof includes a rational price of $13/2$, a family with a two-position code, and a comparison of decoded rows.

The same zero-error and common-noise ideas play different roles. A missing marker can suppress distinctions in a union. A surviving distinction can certify that a code is injective. When copies share randomness, the proof must also control what one copy reveals about all the others, even on a rare history.

These are informal mathematical arguments. Neither the shrinking interval nor the structural hypotheses cover the unrestricted entropy question or settle Frankl's conjecture.
