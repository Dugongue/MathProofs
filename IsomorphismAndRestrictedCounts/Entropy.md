# Verifying adaptive comparison transcripts by one entropy test

Write $\mathsf P^{\mathrm{GI},\mathrm{TI}}$ for deterministic polynomial time with adaptive queries to graph isomorphism and dense finite-field tensor comparison. Allow the field to vary and simultaneous determinant conditions as in [the counting theorem](Targets.md).

**Theorem.** For either prescribed answer of such a computation, there is a polynomial-length existential certificate followed by one instance of Entropy Approximation. Every candidate string gives a promised instance. The prescribed answer is correct exactly when at least one candidate gives a high-entropy instance. For graph queries alone, exactly one candidate does so when the answer is correct. For tensors the successful strings may differ, but determine the same transcript, full stabilizers and comparison cosets.

Thus both polarities have an existential quantifier over a $\mathsf{NISZK}$ predicate, with an unambiguous existential quantifier in the graph case. Here the predicate is a total language of pairs (input, certificate). By [Goldreich, Sahai and Vadhan, Theorem 1.3](https://www.wisdom.weizmann.ac.il/~/oded/PSX/niszk.pdf), the promise problem with high case $H(Z)>k+1$ and low case $H(Z)<k-1$ is complete for noninteractive statistical zero knowledge. Entropies are in bits. The existential certificate remains outside that protocol.

## A finite action

Suppose an individual comparison asks if $X,Y$ are in the same orbit of a finite group $G$ of known order. For graphs use the symmetric group. For tensors use the product of general linear groups. A determinant equation $\chi(g)=\delta$ for a character is incorporated by adjoining a coordinate on which $g$ acts by multiplication by $\chi(g)$, with source one and target $\delta$. This handles special-linear comparison too. The group orders, canonical encodings, actions and generator checks have polynomial cost. Ill-formed or incompatible queries can be answered deterministically before this construction.

Guess generators for subgroups $U\le H_X$ and $V\le H_Y$ of the stabilizers, verifying every generator. At most $\lceil\log_2|G|\rceil$ generators per group suffice for existence, by successive strict enlargements. In the graph case use the canonical tables of [Section 3](Targets.md) instead. For a declared yes answer also supply a checked transporter. For graphs require it to be least in its right-multiplication orbit under $U$.

Consider independent uniform $g,g'$ in $G$ and $u,v$ in $U,V$. Output

$$
 (gX,g'Y,u,v).
$$

On a declared no answer first swap the first two output entries with probability one half, keeping the last two in their original order. The ideal law is uniform on a support of size

$$
 \frac{M}{[H_X:U][H_Y:V]\,d},\qquad
 M=\begin{cases}|G|^2&\text{declared yes},\\2|G|^2&\text{declared no},\end{cases}
$$

where $d=2$ for a false no and $d=1$ otherwise. Indeed the two orbit samples are uniform and independent. Swapping either creates a disjoint second rectangle of equal size or preserves the same distribution. The checked transporter rules out a false yes. Thus the support has size $M$ exactly for correct answers and full stabilizers. Otherwise it is at most $M/2$. This argument does not need the stabilizer orders as input.

## One circuit, including all randomness

Guess a deterministically consistent transcript leading to the prescribed final bit, with all the above records. Use fixed sizes, canonical padding and no redundant choices of unused data. Route any failed deterministic check to a low-entropy constant circuit with threshold 3. Take the independent product of the ideal distributions. Include a dummy independent uniform bit and its factor two in the product $M_0$ of nominal sizes, so $M_0\ge2$. With eight copies the ideal entropy is $8\log_2 M_0$ for a valid full transcript, and at most $8\log_2 M_0-8$ otherwise. The support bound for an incorrect transcript holds for **any** sampler confined to those sets.

Use [Babai's random generation theorem](https://people.cs.uchicago.edu/~laci/papers/markov91/markov2.pdf) for subgroups given by generators. These are groups with unique encodings and polynomial-time operations. Sample the ambient groups directly. For permutations use random ranks in factorial order. For each general linear group, try independent uniform square matrices until an invertible one is found. The success probability is bounded below by $\prod_{j\ge1}(1-2^{-j})>0$. Generate exact finite uniform choices by rejection and cap all trials, returning an identity on failure. Polynomially many trials suffice for exponentially small total error.

The subgroup sampler includes its preprocessing coins. In the version producing a good near-uniform generator with probability bounded below by a constant, take independent runs and multiply the outputs. Conditional on preprocessing, one good run suffices by contraction of total variation under convolution with independent group elements. The chance of no good run decreases exponentially. All outputs are group products, using the identity on a failed run. This gives polynomial-size sampling circuits to exponentially small total variation, with no assumed subgroup order. Error budgets can use the polynomial bound on encoding lengths fixed independently of the number of random bits.

If the entire repeated output uses $b$ bits, choose total variation at most $2^{-b-10}$ from the ideal distribution by dividing this error budget among samples. At a full correct transcript the entropy loss is less than one bit. Indeed a coupling with mismatch probability $\epsilon$ gives conditional entropy at most $h_2(\epsilon)+\epsilon b$ by revealing the mismatch indicator, where $h_2$ is binary entropy. On any deficient candidate the ideal support bound already suffices. Use the integer threshold

$$
 k=\lfloor\log_2(M_0^8)\rfloor-3,
$$

obtained from a polynomial-bit integer. Both cases satisfy the strict promise inequalities.

A truthful transcript with full groups and valid transporters exists for the correct output. Conversely every successful transcript is truthful step by step, even though future queries may depend on earlier replies. The deterministic machine therefore fixes it uniquely. In the graph case all the additional data are forced by the tables and least representatives, proving uniqueness.

The same construction allows queries over the [characteristic-power towers](Tower.md) by first making their deterministic reductions. It does not assert membership of the adaptive computation itself in $\mathsf{NISZK}$ or $\mathsf{UP}$.
