# Signed ray values at all embeddings

Let $K$ be a number field of degree $d$. Include all real signs and take the identity-class mark $\alpha_m$ in the ray field $L_m$ from Will Howe, Grant Huffman, Jensen Kohlmeyer and Liam Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1). Divide it by its fixed nonzero normalized trace to obtain $a_m$. Use the **same algebraic numbers** at every embedding.

## Main theorem

For any $r\ge1$ there is a fixed matrix over $K$ with $r$ rows and exactly $rd+1$ columns. Apply it to successive blocks of $rd+1$ marks $a_m$ along a cofinal divisibility chain. The chain can be chosen with all the following properties at once.

1. Each of the $r$ outputs generates the top field over $\mathbf Q$ and generates a normal basis over $K$. On the space of embeddings of $K^{\rm ab}$, the uniform subsequential limits are exactly the continuous tuples respecting complex conjugation and having mean one in each coordinate above each embedding of $K$. **Fewer columns cannot suffice** for this conclusion with any fixed coefficient matrix, even allowing translates and unrelated levels.
2. Every compatible Baire-one tuple is a subsequential limit everywhere. Every compatible measurable tuple is a subsequential limit almost everywhere, with simultaneous convergence in each $L^p$ to which it belongs for $0<p<1$.
3. One may prescribe a compatible stationary process in time, equivariant under countably many spatial translations, with continuous dependence on the starting point. The empirical laws converge to it uniformly in that point. Along subsequences the joint distributions under Haar sampling admit a separate exact classification, including the concentration of moments.
4. The joint root sets of the outputs and their uniform measures can approximate any conjugation-invariant compact set and any conjugation-invariant probability supported on it with barycenter $\mathbf1$. This holds separately over each base embedding.
5. For every fixed finite abelian $E/K$, at every sufficiently late stage the normalized traces down to $E$ extend to infinite systems coherent under ordinary trace. On every subfield of $E$, every nonzero power of the corresponding vector or its normal-basis dual is completely normal, and its dual over **each intermediate base** is again completely normal.
6. Inside $E$ take any nonempty collection of subfields and their compositum $W$. In the character group of $W/K$ let $A$ be the union of the inflated character groups of the chosen fields. The sum of the corresponding trace vectors has normal positive powers exactly from $\min\{s\ge1:sA=\widehat{\operatorname{Gal}(W/K)}\}$ onwards. All negative powers are normal. The same holds for the sum of the dual vectors. Every asserted normal power has the stronger property in 5. [Exact ranks](Profiles.md) gives the dimension at every earlier exponent, including after trace and change of base.
7. Across the whole abelian closure, each nonconstant normalized sum of traces can be assigned a cofinite set of signed exponents. All finite products of independently translated, independently powered distinct such forms are completely normal with the same dual conclusion. The assignment permits products across different rows, using the primal family throughout or the dual family throughout. For two distinct single fields only finitely many signed pairs with nonzero exponents can fail, even for nested fields.

The infinite systems in 5–7 extend the exact traces at a given stage. The approximating sequence itself need not be trace coherent. The sharp cutoff in 6 is simultaneous inside the prescribed finite region. For sums beyond it the proof allows finitely many additional positive exceptions per sum.

**Proof.** Use the construction in [What one sequence can realize](Simultaneity.md), §2, taking the prescribed finite regions to exhaust $K^{\rm ab}$. Apply [The exact number of marks](Optimal.md) to the inserted dense subsequence for 1 and 2. The time averages in 3 use the entire chain. [Joint limits](Processes.md) and [Prescribing the roots](Roots.md) use only the universal subsequence and the exact means. For 5–7 apply [Simultaneous archimedean and arithmetic conditions](Coupling.md) to each block. Normalization at a lower field $T$ is the ordinary trace from the top divided by the degree of the top over $K$, so the normalized vectors are related by ordinary traces. The distinctness convention for sums is given in [Simultaneous Laurent products](Infinite.md), §1. $\square$

## What one original mark can do

A single unscaled mark interpolates compatible values at any countable set of embeddings and even continuous data on countably many cosets of one infinite closed null subgroup. For $k$ base embeddings closed under conjugation the time-average theorem attains weight $1/k$ on the prescribed process and weight $1-1/k$ on the constant infinite configuration. The exact rank bound in [Interpolation](Single.md) concerns the specified finite Fourier restriction problem. It does not assert an optimal bound for arbitrary empirical laws.

Starting from one mark above a fixed field of degree $n>1$ over $K$, appending $2(n-1)$ prime factors suffices for the sharp primal thresholds and the infinite extension, with arbitrarily small displacement at every embedding. For sharp thresholds on both sides $3(n-1)$ suffice. For cyclic groups the respective bounds are $n$ and $n+1$. These count the prime factors appended for arithmetic conditions, excluding primes used to create the initial approximation.

## Proofs

* [Deforming every embedding](Absolute.md) proves a uniform house estimate, successive deformations and absolute primitivity.
* [The exact number of marks](Optimal.md) gives the matrix and the obstruction.
* [Interpolation](Single.md) gives exact restriction ranks and the single-mark process theorem.
* [Linear bounds](Short.md) treats split places, including an exact criterion at fixed places and a lower bound of $n-1$ for interpolation on open sets.
* [Trace coherence](Towers.md) supplies the lifting argument for all powers.
* [Simultaneous Laurent products](Infinite.md) proves the structure of exceptional exponents.
* [Simultaneous archimedean and arithmetic conditions](Coupling.md) imposes independent local requirements during approximation.
* [Exact ranks and prescribed splitting](Profiles.md) realizes arbitrary finite set covers as normality thresholds.
* [Joint limits](Processes.md) classifies concentrated moments and proves a sharp first-moment inequality for all seminorms at once.
* [What one sequence can realize](Simultaneity.md) combines the constructions.
* [Prescribing the roots](Roots.md) gives the root and height consequences.

The marked-value conclusions use the Fourier and normal-basis assertions of the cited preprint. The algebraic lifting, local interpolation and exceptional-set arguments specify their own inputs. No independent verification of the full analytic preprint or claim of priority is intended.
