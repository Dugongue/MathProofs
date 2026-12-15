# When can a finite code attain Shannon capacity?

Some channels need exactly three uses to reach their best possible rate. Others need four or seven, but cannot reach it at five, six or even seventeen. Which lists of block lengths are possible?

**Concatenation is the only restriction.** If a set of nonnegative integers contains zero and is closed under addition, it occurs as the full set of attaining lengths of a connected diameter-two graph with integer Shannon capacity. For any chosen $\epsilon>0$ the graph can be made to satisfy $\alpha(G^n)\le\epsilon\Theta(G)^n$ at every missing length, simultaneously.

For a first example take two complementary graphs $G,H$ on the 63 nonzero even-weight binary vectors of length seven. Distinct vectors are adjacent in $G$ when their dot product is zero over the binary field. Join the strong square of $G$ to eight disjoint copies of $H$. The resulting 4,473-letter channel sends **254,016 messages in three uses**, exactly reaching its capacity $504^{2/3}$. It attains precisely at multiples of three. This answers [question 3 in Sason's concluding discussion](https://arxiv.org/pdf/2509.24600#page=44).

## Five proofs

| Question | Answer |
|---|---|
| [Which lengths work?](Attainment.md) | Assign two upper bounds to each part of a join. Averaging the weighted inequalities forces every word in an attaining code to balance its choices exactly. |
| [What if several channels are used together?](Schedules.md) | Prescribe any finitely generated additive submonoid of schedules. The capacity of each product still equals the product of the capacities. |
| [How many exact values occur on a small alphabet?](Values.md) | Every rational of reduced denominator $k$ above $k+9216$ is realized with order linear in the value. On $N$ vertices at least $\exp(\Omega(\sqrt{N\log N}))$ rational values share an independence number and a denominator. |
| [Does uniform local structure simplify estimation?](Approximation.md) | A coarse estimate even on a restricted class of alternating-group Cayley graphs suffices for arbitrary precision on general graphs. Graphs of the same degree and order passing strong local tests can still have nearly maximal capacity ratios. |
| [What if the channel changes during transmission?](Channels.md) | For deterministic observations and subexponentially many possible state sequences, an entropy optimization gives the rate up to vanishing error. For a tagged erasure model we identify when the payload loses all positive rate and how many messages then remain. |

The first four notes concern ordinary graph capacity. The last specifies different uncertainty models. The approximation result is a reduction. A general algorithm for capacity, a transcendental ordinary graph example and the full intermediate-rate tradeoff for the erasure model remain open in these arguments.

## Verification

These are written mathematical proofs for independent review. The [construction checks](Checks.md) cover the three-use code, balance rules, basis counts and rounding. The approximation and changing-channel notes include separate executable examples. Python 3.11 or later suffices for all embedded checks with assertions enabled. The finite computations illustrate the constructions and do not certify the theorems for arbitrary parameters.
