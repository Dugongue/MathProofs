# The same degree in a detector, an integer lattice and a smooth flow

Fix one uniform list $(D_i)_{i\ge0}$ of all computably enumerable subsets of the natural numbers. A selection $I$ is any nonempty decidable set of indices, finite or infinite. Let

$$
A_I=\{(i,e):i\in I,\ e\in D_i\}.
$$

**Simultaneous realization.** There exist one reversible detector for a single coordinate of the six-body Gaussian law, one finite-volume semialgebraic tube and one smooth forced incompressible shear, fixed before $I$ is chosen. For every selection, the following tasks all have least Turing degree $\deg_T(A_I)$.

1. Bound the tail of the detector output at every dyadic accuracy after erasing the accepted tag.
2. Give the limit of the normalized lattice counts with selected labels, or any modulus for their dyadic truncations.
3. Decide eventual strip visits from rational starts restricted to selected slabs of the shear.
4. Give the volume of such visits from all real starts in those slabs, or any modulus for the increasing finite-horizon volumes.

For a modulus task this means every solution computes $A_I$ and $A_I$ computes a solution. The full detector distribution still has the halting degree. There is even an exact affine identity between the lattice limit and the visit volume for **every** selection.

The physical application uses the output law in [OpenAI, Theorem 1.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf). The tube uses [OpenAI, single-fold representation, Theorem 1.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Single-fold-Diophantine-representations-September-24-2026/paper.pdf). The linked arguments below give all the constructions.

## One numerical invariant

Write

$$
b_i=2^{-i-1},\qquad
\alpha_i=\tfrac12+\sum_{e\in D_i}2^{-e-2},\qquad
h_I=\sum_{i\in I} b_i,\qquad
L_I=\sum_{i\in I} b_i\alpha_i .
$$

The number $h_I$ is computable. The join computes $L_I$ by geometric truncation of the two indices. Conversely, approximate $L_I$ from below by enumerating the selected baseline weights $b_i/2$ and each selected entry weight $b_i2^{-e-2}$ exactly once. Given $L_I$, wait until the unaccounted mass is strictly below the weight of the queried pair. Its absence at that point decides nonmembership. Thus even collisions among numerical weights lose no decision information. No decoding of a particular binary expansion is required.

## Three fixed realizations

Use [the reversible detector](Detectors.md) for this enumeration with computable base oracle. The accepted indices control which transitions reveal the stage. The theorem there gives precisely the degree of $A_I$.

Apply [the tube construction](Lattice.md) once to the uniformly left enumerable semimeasure $q_i=b_i\alpha_i$, using $\delta=1/2$. Selecting integer points by the output coordinate $i\in I$ gives normalized counts increasing along dyadic cubes to $L_I$. Each count is computable and the limit computes a modulus by strict comparison. Every modulus computes the limit. The ambient semialgebraic region is fixed. The label filter itself is only required to be decidable.

For the shear, partition the $y$ circle up to endpoints into rational open intervals

$$
B_i=(2^{-i-1},2^{-i}).
$$

Inside each interval place the affine copy of the open set from [Rational reachability and the volume of returns](Returns.md) for $(D_i,\alpha_i)$. The constructions are uniform, so the union is effectively open. Build **one** computably smooth bump sum on this union, using a single global enumeration of intervals and the derivative bounds there. This ensures smoothness even at the accumulation point zero. Use the same sine factor, strip and time map as in that proof.

Only starts with $y$ in the selected slabs are counted. For rational inputs the slab and its rescaled rational coordinate can be determined exactly, with endpoints excluded. The marker reduction and the hit test in each slab give precisely $A_I$. The unnormalized volume of eventual visits is

$$
V_I=\tfrac14 h_I+\tfrac34 L_I .
$$

Finite-horizon volumes are computable by integrating on finitely many slabs and bounding the remaining widths geometrically. They increase to $V_I$, so their moduli have the asserted degree. The same identity holds for the integral of first return over the selected part of the strip, because the slabs are invariant.

## A lifetime interpretation

For the same six-body Gaussian experiment let $X$ include the exact launch and let $T$ denote a finite forward lifetime. For each selection separately there is a positive-volume set of launches with both explosive powers infinite and

$$
X\oplus T\equiv_T X\oplus A_I.
$$

This follows from [OpenAI, Theorem 12.6(i)](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf) since $A_I$ is computably enumerable. The quantifier here is per selection. The three fixed realizations above work for all selections at once.
