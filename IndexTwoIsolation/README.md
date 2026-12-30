# Isolation thresholds at subgroup index two

AI-assisted informal proofs. The question is how much ambiguity must be removed before an isomorphism verifier gives a substantially stronger algorithm. For context on isolation thresholds for satisfiability see [Dell, Kabanets, van Melkebeek and Watanabe](https://www2.cs.sfu.ca/~kabanets/papers/DKMW-ccc.pdf). Here we use a group-specific random relabeling argument.

## The experiment

Supply colored graphs $X,Y$ promised isomorphic, and generators of $H\le G=\operatorname{Aut}(X)$ promised to have index one or two. Candidates are the lexicographically least maps in the cosets $gH$ of isomorphisms $X\to Y$. There are exactly one or two candidates. A candidate can be checked and a given map normalized by successive minimization on the orbits of point stabilizers of $H$. A filter is a test of a candidate given the instance and a common random tape. Its success event is that exactly one candidate passes. The test has no access to any hidden relabeling used to prepare the input.

**Theorem 1.** A uniform randomized polynomial-time filter with success probability at least $2/3+1/\operatorname{poly}(N)$ on every promised input of length $N$ exists if and only if $\mathrm{GI}\in\mathsf{BPP}$. On the two-root subpromise used for hardness there is an elementary filter at $2/3$ up to arbitrarily small sampling error. If at least one candidate must always pass, even inverse-polynomial isolation probability suffices for the implication to BPP. See [the uniform proof](Uniform.md).

**Theorem 2.** Now allow an auxiliary polynomial-length proof with the candidate and dispense with randomness. Require exactly one accepting candidate-proof pair. In the polynomial-size circuit model such a selector exists if and only if both GI and its complement have polynomial-size nondeterministic circuits with exactly one accepting assignment on positive inputs and none on negative inputs. The selector only has to work on the promise. A uniform selector implies this circuit conclusion too. See [the advice proof](Advice.md).

The second theorem does not supply the selector. It also does not remove the nonuniform choice of relabelings in its forward implication. Even when an accepting computation has a unique output transcript, its auxiliary proofs may have multiplicity as in [the orbit hit construction](../OrbitHitTranscripts/README.md).

## Why this promise captures the general comparison

For two colored graphs with their exact groups given, adjoin one root to each graph, adjacent to all old vertices, using the same new color for both roots. Take the disjoint union $X$. The product $H$ of the two given groups fixes the two roots. It is their full pointwise stabilizer. Thus the index is two exactly when the original graphs are isomorphic. Computing $H$ requires no comparison.

To reduce unrestricted GI use the [two-pin reduction](../GraphIsomorphismAndOrderBits/Certificates.md). Build the groups fixing initial segments in decreasing order of segment length. When the group fixing through $i$ is known, test an image $y>i$ fixing the earlier points by also trying every possible preimage $z>i$ of $i$. Compare ordered pins $(i,z)$ with $(y,i)$ with the earlier points fixed on both sides. Each group is known by point stabilization. Additional matched pins recover maps by testing the first feasible next image. Representatives with the known stabilizer generate the preceding group. Compute both input groups and compare the inputs. Only polynomially many questions are needed, each on its promise after a correct prefix. Colors can be encoded with uniquely extending private paths.
## A uniform equivalence

[Theorem 3](Matchings.md) removes advice if a uniform auxiliary selector exists with a bounded number of nonzero sums of Walsh coefficients by level on one relevant cube of swaps per index-two input. Conversely GI in UP and coUP supplies a selector meeting this condition. The proof uses polynomial interpolation and never needs to find the hidden swapping map.
