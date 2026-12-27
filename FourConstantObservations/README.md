# What finite observations determine about four constants

[ProofAtlas, release 36](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) asks for four exact values. The results below concern the information retained by different approaches to those values. All four scalar evaluations remain unresolved here.

| Problem | Result | Remaining question |
|---|---|---|
| 203, real Grothendieck constant | [Rank of spherical smoothing](Rank.md) determines the log rank through its linear term, even with odd scalar tests. | Does composition with a nearly extremal game eliminate the costly harmonic degrees? |
| 284, square site threshold | [Positive analytic integrals](Integral.md) gives a one-variable integral and a converse characterizing the entire class covered. | Can one evaluate the threshold independently of the general encoding of approximants? |
| 366, square walks | [Two loop shapes](Flux.md) force cancellation of crossing weights under specified winding and memory assumptions. | Can a different observable yield a critical identity? |
| 499, cubic walks | [Two inverse problems](Spectral.md) realizes both walk constants as spectral areas divided by $\pi$ and connects support projections to site percolation. | Can one compute those areas independently? |

The common question, drawn from the Universal Engine approach, is what can be recovered after a prescribed observation. A rank constraint limits what survives a linear map. Matching terminal data impose incompatible signs around an odd cycle. For the same group-ring element, finite-dimensional unitary observations erase everything, while two infinite-dimensional inverse tests recover different disks. The integral construction works so generally that existence of an integral by itself gives little information about special structure.

The proofs build on *Four constants from finite observations*. For related work see [the Gaussian primal and dual method](https://arxiv.org/abs/2610.10477), [the animal expansion for site percolation](https://hexagonmath.org/2612.02114v1), [finite boxes and locality](https://itsdavis.com/solved-conjectures/results/square-lattice-saw/locality/) and [counting and displacement for square walks](https://arxiv.org/abs/2612.12470). The [square-root lower bound on mean end-to-end distance](https://hexagonmath.org/2612.07705v1) concerns a different statistic from the exponential growth rate.

The [loop checks](flux_checks.py) test the two turns, the odd cycle and 1,137 crossing closures. The [operator checks](spectral_checks.py) test the lamp algebra, word counts and short matching paths. The [integral checks](IntegralChecks.py) test packed histories, bit counting and smoothed quotients. Run each file with Python 3.10 or later. These are finite regression tests. No formal proof verification or claim of priority is intended.

## Direct formulas

The [rational game](Game.md), [site crossing](SiteFormula.md) and [bridge](Bridge.md) supplements give fixed arithmetic expressions for all four inputs to the analytic integral. They can be used directly in place of the general computation-history construction. The accompanying [array](game_checks.py), [crossing](SiteChecks.py) and [bridge](bridge_formula.py) programs check small instances of their operations.

## A compact interval version

With $F$ from the [integral proof](Integral.md), each of the four numbers also has the form
$$
 \int_0^1 \frac{2}{u\log 2}\, F\left(\frac{-2\log u}{\log 2}\right)\,du .
$$
The integrand extends continuously by zero at the left endpoint. In fact it is bounded above and below by positive constant multiples of $u$ on $(0,1]$. The upper bound follows from $F(t)=O(2^{-t})$. For the lower bound use the explicit positive margin in the first difference of $B$ in that proof, with the same rescaling as the target. The substitution $u=2^{-t/2}$ proves the identity. No regularity of derivatives at zero is asserted.
