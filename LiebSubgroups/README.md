# Permanent dominance for large primitive actions and large blocks

These are research proofs with internal checks. Independent verification and priority review are pending. The general subgroup conjecture in [ProofAtlas 205](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) remains unresolved here.

For a complex Hermitian positive semidefinite matrix $A$ of order $n$, a subgroup $H\le S_n$ and a character $\chi$ of positive degree, write
$$
 L(H,\chi;A)=\frac1{\chi(1)}
       \sum_{\sigma\in H}\chi(\sigma)\prod_i a_{i,\sigma(i)},\quad
 P=\operatorname{per}A,\quad D=\prod_i a_{ii}.
$$
Lieb's conjecture asks for $L(H,\chi;A)\le P$. It suffices to consider irreducibles by the degree-weighted decomposition. Using the inverse character interchanges dual representations and gives the same family of tests.

## Two main conclusions

**Arbitrarily many large blocks.** Write $A$ in $m$ by $m$ blocks $A_{ij}$ of size $d$ by $d$. For every $d\ge10^6$ and every $m$,
$$
 \operatorname{per}\left(\left[
     \max\{|\operatorname{per} A_{ij}|,|\det A_{ij}|\}
                         \right]_{i,j=1}^m\right)\le P.
$$
This proves a strong modulus version of Marcus's block-permanent inequality in that range. It allows indefinite matrices of entrywise maxima on the left and makes no additional assumptions on the principal blocks. The sufficient block size is deliberately coarse. The proof covers the trivial character of the full wreath product, characters coming from arbitrary actions on the blocks, and characters factoring through the signs of the internal permutations and the block action when the subgroup contains all independent alternating groups. An additional asymptotic theorem includes representations near the sign character. See [Strong](Strong.md), especially Sections 4 and 5.

**All sufficiently large primitive groups.** For every sufficiently large $n$ and every irreducible character of the alternating group,
$$
                P-L(A_n,\chi;A)\ge (P-D)/(1600n).
$$
The symmetric-group bound for nontrivial irreducibles has $800n$ in the denominator. Together with [the earlier small-base theorem](../AtlasBridges/Primitive.md) this proves Lieb's inequality for all primitive permutation groups in sufficiently large degree. It extends to arbitrary couplings of such actions on disjoint orbits. The cutoff in this assertion is unspecified.

## Proof guide

| Note | Contribution |
|---|---|
| [Strong](Strong.md) | Combines the block arguments, with the absolute and mixed bounds, character consequences and explicit cutoff |
| [Density](Density.md) | Introduces the weighted graphs, Gaussian covariance estimates and control of long permutation cycles in a preliminary case |
| [Amplification](Amplification.md) | Controls the sum of many weak pair interactions by interpolating between linear forms and full symmetric tensors |
| [Blocks](Blocks.md) | Transfers the kernel comparison to specified block actions, including every action when $d\ge\alpha_m(2m-1)/3$, with $\alpha_m=m$ for odd $m$ and $m-1$ for even $m$ |
| [Wreath](Wreath.md) | Reduces wreath products to homogeneous extension tests under the stated outer hypothesis and develops the estimates for determinants and tall diagrams |
| [Gaussian](Gaussian.md) | Bounds the twisted correction for every self-conjugate diagram by $e^{-0.07n}(P-D)$ in sufficiently large degree |
| [Characters](Characters.md) | Proves the ordinary gap and absorbs the correction for the two alternating constituents |
| [Gluing](Gluing.md) | Separates diagonal copies of simple groups from coupled signs, allowing arbitrary numbers of large primitive orbits |
| [Quadratic](Quadratic.md) | Reduces a coupled two-part comparison to quadratic bounds on the two kernels, even when the restrictions split |

## Dependencies and limits

The explicit bound in [Strong](Strong.md) uses the elementary local comparisons for the trivial and sign characters. The alternating-group result uses analytic projection and skew-dimension estimates of [Sra](https://arxiv.org/pdf/2612.21528) and the split character formula recorded in [Itoh](https://arxiv.org/pdf/1504.04689). Its argument avoids the finite certificates for ordinary immanants by bounding a recurrence with unknown initial values. The coupling theorem uses the self-product inequality of [Zhang](https://arxiv.org/pdf/2612.07595). The optional small-order consequence in [Quadratic](Quadratic.md) cites [Lavi](https://hexagonmath.org/pdf/2612.01158v1) separately.

For comparison, see [Tubbenhauer](https://arxiv.org/abs/2611.22058) for a block-size condition growing with the number of blocks, and the results for [diagonal principal blocks](https://hexagonmath.org/pdf/2612.01991v1) and [rank-one principal blocks](https://hexagonmath.org/pdf/2612.01706v1). The explicit theorem here replaces those structural restrictions at the cost of a large lower bound on block size.

Small blocks with unbounded block count remain a central difficulty, even for the scalar Marcus problem. At large block sizes, the estimates do not control arbitrary internal irreducible types or arbitrary subgroups of the base group. An ambient group satisfying the character inequality need not give the inequality for its subgroups by restriction alone. Adding fixed points also explains why asymptotic results for primitive groups do not settle the unrestricted problem.
