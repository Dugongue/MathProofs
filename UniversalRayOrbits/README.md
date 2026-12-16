# Universal Galois orbits and powers of signed ray values

Fix a number field $K$ embedded in $\mathbf C$ and put $G=\operatorname{Gal}(K^{\mathrm{ab}}/K)$. For an integral ideal $m$, take the identity ray class, all real signs, and the marked value $\alpha_m$ of Will Howe, Grant Huffman, Jensen Kohlmeyer and Liam Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1), equations (27), (37), (41) and Proposition 5.1.

**At a real embedding, one increasing chain of ray fields gives a sequence of unscaled marked values with all the properties below.** The chain is cofinal, meaning every integral ideal eventually divides its moduli. Write $x_j=\alpha_{m_j}$ and $X_j(g)=g(x_j)$. A compatible function satisfies $f(cg)=\overline{f(g)}$, where $c$ is complex conjugation.

**At a nonreal embedding the same conclusions hold with no symmetry restriction**, using a fixed linear combination of three nested marks for $x_j$. The coefficients depend only on the embedded base field. In both cases the conjugates form a normal basis at the top level.

## Main theorem

1. **Pointwise limits.** The limits of subsequences converging at every $g$ are exactly the compatible Baire-one functions, that is, pointwise limits of continuous functions. Every compatible measurable complex function is a subsequential limit almost everywhere. At a real embedding, one can have $X_j(g)\to0$ at every $g$ along a subsequence even though the mean of $|X_j|$ tends to infinity along the whole chain.
2. **Joint laws.** For every countable subgroup of $G$, sample the translated values at one Haar-random $g$. Every stationary probability law on the resulting tuple, subject to conjugation symmetry when applicable, occurs as a weak subsequential limit. Even the joint law with $g$ itself can be prescribed subject to the precise invariance and marginal conditions in [All stationary laws](Laws.md).
3. **All integer powers.** For every fixed finite abelian extension $E/K$, from some stage on, take the ordinary trace of $x_j$ to any $T$ between $K$ and $E$. Every nonzero integer power of that trace or its normal-basis dual is completely normal, as is the dual of that power. Completely normal means normal over every intermediate field. The stage depends on $E$, independently of the powers.
4. **Sharp thresholds at the same stages.** Choose any nonempty collection of those $T$ and write $W$ for their compositum. In the character group of $\operatorname{Gal}(W/K)$ let $X$ be the union of the character groups coming from the chosen fields. Let $s$ be the least positive integer such that every character is a sum of $s$ members of $X$. The sum of the traces to those fields has normal positive powers exactly from $s$ onwards. Every negative power is normal. All the normal powers and their duals are completely normal. Products of the traces allow independent positive exponents. For an irredundant family they allow arbitrary nonzero signed exponents.

**Proof of simultaneous attainment.** Use the repeated dense list and the pairwise disjoint exceptional sets of [Pointwise approximation](Pointwise.md). At stage $j$ take the compositum $E_j$ of the first $j$ fields in an enumeration of the finite abelian extensions. Require the initial modulus to contain a ray modulus for $E_j$, the preceding top level and $(j!)$. Perform pointwise approximation with half the desired error. Then apply [One division value attains every subfield threshold](Simultaneous.md) to $E_j$ with the other half. It changes the entire orbit by less than this amount and preserves the form of the generator. Its trace-one normalization multiplies all lower traces by the same nonzero base scalar, which has no effect on any stated test. This gives 3 and 4 at once for all subfields of $E_j$. The proof of 1 is unchanged, and 2 follows by the finite packing and approximation argument in [All stationary laws](Laws.md). $\square$

The extension of an individual trace-one vector to an infinite trace-coherent family is a separate assertion. The analytic sequence itself need not be trace coherent.

## Proofs and further results

### Approximation

* [Successive deformations](Deformation.md) gives the analytic inputs and the simultaneous prime construction.
* [Uniform approximation without rescaling](Pencil.md) identifies the uniform and finite $L^p$ closures for fixed combinations of two or three marks.
* [Pointwise approximation](Pointwise.md) constructs the exceptional sets. Each point misses at most one requested estimate.
* [All stationary laws](Laws.md) derives the exact distributional limits.
* [Closed sets and the entire orbit](Fusion.md) treats a **single** mark for every embedding, including nonreal embeddings. It combines absolute control on infinite closed sets with control of the rescaled full orbit.

### Arithmetic

* [Prescribed splitting and free ramification](Relative.md) classifies the full extension missed by pairs of variable places, including the rank-one torsion case.
* [Many splitting conditions](Wild.md) gives exact degree profiles, sharp opposite costs for overlapping sets of primes, and examples in which one wild prime replaces arbitrarily many tame primes.
* [Trace coherence](Towers.md) treats every nonzero integer power at every finite level and links the resulting bases to two Brumer–Stark towers.
* [Every power threshold](Synthesis.md) constructs one vector meeting all subfield tests by weak approximation.
* [All integer powers of actual traces](PowerTraces.md) transfers split local conditions to original marked values with arbitrarily small change of their complex orbits.
* [Simultaneous attainment](Simultaneous.md) combines the local constructions. At most $4n(n-1)$ additional prime factors suffice for a single mark and a fixed lower degree $n$, independently of the number of subfield collections and exponents.

## Scope

The marked-value theorems use the stated Fourier and normal-basis results of the December 2026 preprint. The abstract field, local and group-theoretic results have their own proofs here. The Brumer–Stark comparison uses the integral Brumer–Stark theorem. These are written proofs, with no independent verification claimed for the entire analytic preprint and no claim of priority.
