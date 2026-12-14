# Exact conversion, repeated bases and arithmetic reachability

Four research directions from the December 12–14 Hexagon listings. These are proposed proofs with internal mathematical review and finite checks. They have not been formally verified or externally refereed. A preprint inspiring a construction and a preprint needed as a hypothesis play different roles here.

## Main results

### Recovering quantum states from classical labels

[Diao's §6](https://hexagonmath.org/pdf/2612.01744v1) asks whether the quadratic copy bound for preparing the initial stabilizer state can be improved. [The conversion proof](Wires.md) uses a triangular choice of representatives of a finite abelian subgroup and a change of registers. For $s\ge2$ parties and $k\ge\lfloor s/2\rfloor$ we obtain
$$
 C_T^{\otimes k}\succeq T^{\otimes(2k-s+2)} .
$$
Here $C_T$ is the phase-erased Pauli label code, with the two labels of each party kept together. This improves the preparation bound from $(s-1)\lceil(s-1)/2\rceil$ to $\lfloor s/2\rfloor$. The derivation includes the necessary normal form and is independent of any conjecture about tensor spectra. It concerns exact local linear restriction with no lower bound on success probability.

For unknown weighted graphs over a finite field of characteristic two, the latter number is also **necessary** to guarantee one output by a single converter even with global linear maps. For graphs provided to the converter the question changes. The note gives a sublinear upper bound at fixed field size. It also determines the optimal probability of unambiguous graph identification and the exact block cost in the local coordinate-selection model.

[The many-output fidelity formula](Rainbow/Averages.md) reduces optimal worst-case global fidelity to a finite Markov chain on alternating ranks. For one output and an unknown binary graph it is precisely the fraction of length-$s$ binary strings of weight at most $2k+1$. Thus near-perfect approximation with postselection and perfect recovery have different thresholds. The connection to the tensor work is the distinction between pointwise conversion, a uniform map and information lost by asymptotic comparisons.

### Repeated rainbow decompositions

[The conductor theorem](Rainbow/Proof.md) improves the asymptotic sufficient number of repeated copies for arbitrary matroids from [Lin's $2n^5$](https://hexagonmath.org/2612.01759v1) to $O(n^{5/2}\log(2n))$. The explicit constants are large. The same uniform addition works on every integral fractional demand on the minimal face containing the all-ones vector. We prove the required matroid steps and use classical polytope and flow results and the Lovett–Meka partial coloring theorem. The comparison is for arbitrary matroids. More specialized representable cases have stronger results.

There are graphic examples where the padding for nonuniform demands cannot be omitted. In [Lin's rectangular examples](https://hexagonmath.org/2612.01864v1) at widths two through $n-2$ exactly the even positive multiplicities work. The ordinary one-copy Rota conjecture remains open here.

### A rank gap undetectable over every completion

[The arithmetic construction](Global/Proof.md) gives a fixed integral tensor format with parameters varying in separate entries of one row. The maximum rational rank on a nine-dimensional affine family at a supplied index is one of two consecutive integers. Detecting the higher maximum is computably enumerable complete. The pointwise test on the family is polynomial time, and every completion sees only the lower rank. There is an integral synchronization with the same maxima. This uses classical Diophantine representation and Koenigsmann's nonintegrality definition.

[The catalyst theorem](Catalysts.md) carries the obstruction through every finite product, including mixed products, and classifies cost-two catalysts over the rationals for bad words. A single fixed integral auxiliary tensor of format $2\times2\times2$ always works. Deciding whether a scalar already works uniformly is undecidable. This extends the one-unit rank and minimum-catalyst constructions. The proof uses elementary slice spaces and includes the needed extraction.

**Conditional refinements.** [Sun–Xie](https://hexagonmath.org/2612.00568v1) would reduce the nine parameters to four. With [Sun's new three-unknown result](https://hexagonmath.org/2612.01987v1) we obtain a three-coordinate rational witness chart and geometric versions of undecidable rational surjectivity with local points everywhere. The smooth projective surface fibers have 31 components. The integral projective threefold fibers may be singular, and there is a smooth affine alternative. A separate [hypothesis on existential definability over the rationals](https://arxiv.org/abs/2611.16130v2) gives second-level arithmetical complexity even on affine tensor lines. These assumptions are separated in the proof.

### Exact orbits with simultaneous local approximations

[The orbit construction](Orbit/Proof.md) uses a specific local instruction hypothesis from [Quartz, Shevchenko, De Sterck and Liu](https://arxiv.org/abs/2611.06562v1) as formulated by [Peng](https://hexagonmath.org/2612.02002v1). Subject to it, a fixed finitely generated semigroup of determinant-one matrices over $\mathbf Z[1/p]$ is real dense, omits the identity and has undecidable exact membership on a sequence on one line. Every target can be approximated simultaneously at all finite places, or at all places except $p$, in the product topology. Keeping the real and $p$-adic places together forces exactness.

The same tests give reachability on an abelian surface and exact, weak and strict threshold problems for fixed probabilistic automata with respectively three, four and five states. The inputs to those automata vary the initial distribution. The comparison with a stable-bundle realization of diagrams uses an additional assumption only for that application.

## Scope and verification

The public index scan used the publication timestamps returned by Hexagon for December 12–14 through the morning of December 14 Pacific time. We screened metadata for relevance and examined selected full texts. This is a targeted search and no exhaustive priority claim is made. The cited older papers supply context or named dependencies. The fresh bound comparisons are against the stated versions.

Run the four Python 3 scripts with assertions enabled. [Recorded output](Results.txt) covers [finite register and Fourier calculations](Check.py), [matroid examples and routing](Rainbow/Check.py), [local arithmetic and tensor charts](Global/Check.py) and [matrix and stochastic tests](Orbit/Check.py). These checks cannot establish the external inputs, undecidability, or the general theorems by enumeration.
