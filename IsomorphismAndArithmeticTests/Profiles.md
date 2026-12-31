# Stable response tables on one ray

This is a conditional use of [OpenAI, Robust blowup in unforced 3D Navier–Stokes V, “Prescribed profiles on one ray”](https://raw.githubusercontent.com/openai/math/main/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/build/main.tex#L300-L315). We use its asserted prescription of the first singular times for finitely many multiples of one velocity and the stability of these times on an open ball. Fix a permitted stable returning class and viscosity one. The combinatorial comparison below is unconditional for tables with the stated entries.

## Graphs with a separation guarantee

For each $n$ there are $n$ disjoint intervals $I_i$ of the same positive length on the positive real axis, independent of the graph, with the following property. On their union $S$ use normalized length measure. Each simple graph $G$ on $n$ vertices has a smooth compactly supported generator $f_G$ and an open neighborhood of generators on which the following symmetric three-valued observation is constant as a function of the generator. For $a,b\in S$ observe the first singular time of $ab f$ in windows of radius $1/4$ around $1,2,3$.

* The first window occurs exactly on the diagonal blocks $I_i\times I_i$.
* The second occurs on the off-diagonal blocks corresponding to edges.
* The third occurs on all remaining blocks.

In particular graph comparison is equivalent to equivalence of these observations by measure-preserving relabeling of $S$, even modulo null sets. Modulo relabelings within intervals, the comparison bijections are exactly the original graph isomorphisms. For nonisomorphic graphs the disagreement probability is at least $1/(2n^2)$ even under arbitrary couplings, drawing two independent pairs from the same coupling.

**Proof.** Choose the first $n$ primes as centers $p_i$. Products $p_i p_j$ are distinct for unordered pairs with repetition. Apply the prescription at these products with the indicated integer times and tolerance less than $1/4$. When $a,b$ are close to the respective centers, $ab f$ equals $p_i p_j$ times a small rescaling of $f$. Continuity of scalar multiplication and openness give the claim for small intervals and a smaller neighborhood of the generator. Take a minimum radius over the finitely many graphs and pairs for each $n$.

Let $P_{ij}$ be $n$ times the mass a coupling puts on block $i$ of the first domain and block $j$ of the second. The matrix is doubly stochastic. Disagreement just on whether the first window occurs has probability
$$
              2\left(n-\sum_{ij} P_{ij}^2\right)/n^2.
$$
If total disagreement is less than $1/(2n^2)$ then each row has sum of squares greater than $3/4$, hence a largest entry greater than $3/4$. Their positions form a permutation by the column sums. A mismatched edge or nonedge for this permutation contributes more than $(3/4)^2/n^2$ even in just one orientation. Thus it is an isomorphism. Zero disagreement forces a permutation matrix by the displayed identity. Conversely any isomorphism gives an exact match by translations between the indicated intervals.

## Three factors

For any three dimensions use three disjoint lists of prime centers. Values of $abc$ at triples of centers now distinguish ordered triples since the three lists have separate roles. Fix a numbering of a finite field by the integers from one through $q$ and use windows of radius $1/4$ about these times. The same argument realizes **every** three-tensor over that field as a stable table on three interval lists of equal radii, again choosing one radius for a fixed format and field. The GL and SL comparisons of the extracted arrays are exactly the ordinary and special-linear tensor problems, including their witness counts. The basis changes here act on the extracted arrays.

These conclusions concern finite observations. They give neither a polynomial-time representation of the generator nor a decision procedure for predicting a singularity from a velocity field.
