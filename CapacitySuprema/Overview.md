# Attaining the stationary supremum for one graph

For a finite graph $`G`$, equal or adjacent letters are confusable. Write $`D_G(\mu)`$ for the minimum mutual information rate of two jointly stationary copies of $`\mu`$ required to be confusable at every site. In bits,

```math
\log\Theta(G)=\sup_\mu D_G(\mu).
```

We study when an individual source realizes this **unrestricted** supremum. The following results separate the value of the maximum from the difficulty of recognizing or representing an optimizer.

* [Effective attainment](Attainment.md) constructs computable sources with every upper semicomputable gap in $`[0,1]`$ from the maximum, uniformly including zero. They are finitarily isomorphic to the same independent process, have the same entropy and can have identical uniform product observations on all prescribed sparse sets. Optimality is $`\Pi^0_2`$-complete on this promise class.
* [Memory of maximizers](Memory.md) gives a graph with a computable mixing maximizer but no finite-state maximizer. The optimum deficit with $`m`$ hidden states is of order $`(1+\log m)^{-2}`$.
* [The local range](Spectrum.md) determines all limiting values along sources converging to any prescribed stationary law. Its upper endpoint has a spectral formula with a finite-block error bound. Positive rational window laws can be kept exact by separated mixing finite-state approximations.
* [Block substitutions](Entropy.md) gives a necessary and sufficient optimality criterion for a source with entropy strictly above its coupling value. One may restrict to deterministic substitutions with one random cyclic phase and arbitrarily small changes of empirical frequencies on every input.
* [Random codebooks](Codes.md) identifies the value at an ergodic source with a sharp threshold for deleting conflicts in independent samples. The three-vertex path realizes all lower semicomputable thresholds in the unit interval.

## One connected graph with both attainment phenomena

**Theorem.** There is a single connected graph $`X`$ of diameter two on 4033 vertices with ordinary capacity $`32\sqrt{63}`$. No finite power attains capacity. The least possible deficit with $`m`$ hidden states has order $`(1+\log m)^{-2}`$, yet a computable mixing source attains the supremum. On computable mixing inputs of entropy exactly $`\log\Theta(X)`$, deciding attainment is $`\Pi^0_2`$-complete as a promise problem. The hardness holds even for a family of finitary factors of independent finite-alphabet processes with common block laws through any prescribed finite length.

**Proof.** Use the strong product $`F\boxtimes H`$ of the 126-vertex graph of [Memory](Memory.md) and the 32-vertex graph of [Attainment](Attainment.md). Then add one universal vertex. Inclusion and projection as in the connected version of the memory theorem preserve the optimum among all state-bounded laws and all code sizes. On the product,

```math
\alpha((F\boxtimes H)^n)=16^n\alpha(F^n).
```

For the lower bound take product codes. For the upper bound partition the second words into $`16^n`$ cliques and project each part of a code injectively to a code of first words. This proves the capacity and finite nonattainment assertions.

For independent stationary inputs on two graph factors, their product has $`D`$ equal to the sum of the two values. Indeed any stationary joining projects to a joining on each factor and joint entropy rate is at most the sum of the two projected rates. Independent optimal joinings realize this bound. Take the exact matching maximizer on $`F`$ independently of the source on $`H`$ with parameter $`\rho`$. The resulting source is mixing, is a finitary factor of independent letters, and has

```math
h=\log(32\sqrt{63}),\qquad D_X=h-(1-\rho).
```

The first source is fixed and computable, and the second has an effective description from any increasing rational approximation to $`\rho`$. Its window agreement transfers to the product. Totality reduces to $`\rho=1`$ as in [Attainment](Attainment.md). Conversely the common entropy and the maximum are computable constants, so the block upper approximation to maximum joining entropy gives the $`\Pi^0_2`$ upper bound.

It remains to check the memory lower bound for arbitrary inputs, including dependent ones. At fixed signs in the first factor, the clique projection just used multiplies the largest code size by exactly $`16^n`$. Thus the proof of estimates (3) and (4) in [Memory](Memory.md) goes through with $`A`$ increased by four, leaving the imbalance penalty $`t`$ unchanged. The same lower bound on the deficit follows. For the matching upper bound take the finite stack process independently of uniform independent letters on a 16-code of $`H`$. This requires at most a constant factor more states. This proves the theorem.

## A consequence for small changes of an input

In the preceding family, for any fixed window length and any positive frequency tolerance, it is $`\Pi^0_2`$-complete on the family of program indices to decide that no deterministic block substitution of [the specified kind](Entropy.md) improves the coupling value. Indeed at a maximizer no improvement is possible. At every other input the entropy strictly exceeds its coupling value, so every sufficiently large block length permits improvement by the substitution theorem. The same argument shows that the supremum over all lengths of the possible gain is at least the product of the gap and the smaller of one and the tolerance.

All results here are mathematical proofs in prose. The displayed graph has a computable ordinary capacity. The construction encodes halting in individual values and in exact optimality, leaving open whether the unrestricted value itself can have halting degree.
