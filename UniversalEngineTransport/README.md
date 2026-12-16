# Universal Engine · Transferring existence proofs across fields

A successful change of domain needs a way back. For example, a
determinant may be easy to evaluate and still lose feasible choices
by cancellation. A robust allocation may exist at every valuation
without any one allocation working everywhere. The proofs here treat
the object preserved by the reduction as part of the theorem.

## Main results

* [Polynomial fillings](Filling.md) turn a continuum of linear
  span questions into one linear system over the original field.
  Only intersections of at most $d+1$ regions or boundary facets
  enter for a $d$-dimensional parameter. The proof uses a boundary
  cycle and polynomial labels on a nerve. Over a prime field,
  Frobenius lets one system describe **all** universally attainable
  targets at once.
* [Network interfaces](Interfaces.md) deal with many independent
  parameters by transmitting possible obstructions through small
  vector spaces. A separate rule handles commitments made before
  later parameters are revealed. The two rules preserve different
  orders of choice.
* [Algebraic signs](Signs.md) moves between affine constraints,
  quadratic phases, Fourier analysis and local Pfaffians. It gives
  exact ranks across cuts, a sharp count of character requests for
  arbitrary local functions, and a way to eliminate hidden variables
  before estimating those costs.
* [Gluing cost sets](Gluing.md) lets the multiplicity of a local
  solution change while preserving all feasible costs in every
  compatible exterior. This gives a planar determinant method for
  certain nonplanar interiors. Paired scans also determine the exact
  spectrum on a family of single-permutation instances.
* [Quota geometry](Geometry.md) turns failure of a fair assignment
  into packing rejected bundles. Prices, odd components or flow cuts
  settle different versions. An example shows exactly where a convex
  relaxation loses the answer.
* [Combined applications](Applications.md) compose those arguments.
  A family of changing graphs becomes one linear test. A second
  theorem allows every legal pairing of goods, exact quotas and
  affine parity conditions, with the fair assignment chosen after
  both the preparation and the values are known.

These are mathematical proofs. There is no software dependency or
experimental assumption. No priority claim is intended.

## What changed for exact matching

ProofAtlas 203 asks for deterministic polynomial time on arbitrary
red and blue bipartite graphs with a prescribed red count in a
perfect matching. A useful restricted representation has one blue
Hamiltonian cycle and a red perfect matching given by a permutation.
The following family frustrated three earlier bounds simultaneously.
Place the word

$$
 U\,V\,T_1\cdots T_m\,U\,V\,T_m\cdots T_1
$$

around the cycle, where $m\ge3$ is odd and each $T_i$ consists of
three distinct private letters in the same order both times. Match
equal letters in red. Write $N=3m+2$ for the side size.

**Exactly $N-4$ and $N-2$ are missing among the red counts from zero
through $N$.** Gluing proves this for every $m$ and extends it to a
family with arbitrarily large grid minors. Signs gives another route
on the ordered strings, with at most 32 local Pfaffian requests per
piece and 16 states per cut, even when the private odd lengths grow.
The analyses use the same pieces for different purposes. One needs
only the support. The other keeps exact multiplicities.

The unrestricted question remains unresolved here. For instance,
the general parametric transfer leaves a symbolic rank question.
The numerical results require an additional structure that prevents
or corrects cancellation. The fair-division theorems also leave
unrestricted additive EFX unresolved.

## Choosing a proof route

| Information available at the source | First transfer to try | What must survive |
| --- | --- | --- |
| Linear choices appearing on convex regions | Fill the boundary cycle with polynomial labels | One parameter point for every simultaneous test |
| Independent uncertain pieces coupled by linear equations | Send possible dual witnesses | The actual set of boundary values, including gaps |
| Early commitments and later recourse | Apply the all-target theorem backwards | One early contribution for all later revelations |
| Signed local enumerators and parity restrictions | Restrict the phase, eliminate hidden variables, factor across cuts | Corrected signs and the cost of local observations |
| Nonnegative local cost spectra | Replace representatives before gluing | Every attainable cost at every boundary setting |
| Arbitrary preparations followed by relabeling | Seek a coalition with too many rejected positions | A packing that extends to an entire preparation |

For a new problem, specify who chooses each variable and what is
known when it is chosen. Decide whether a response, the support of
all responses, or their full multiplicities are needed. Then prove
that a local replacement remains valid in every exterior that later
steps can supply. Finally bound the sizes of those interfaces in
the original input. The examples give both successful transfers
and counterexamples to omitting these steps.
