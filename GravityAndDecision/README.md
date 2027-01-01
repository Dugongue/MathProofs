# Gravity, computation and decidability

A probability can be computable on every bounded window while the size of a window that captures its total mass has the degree of the halting problem. What happens if we change the question asked of the same law?

## Results proved here

| Question | Answer |
|---|---|
| How much information survives when the detector reports less? | [One reversible detector](Detectors.md) realizes every computably enumerable degree for choosing a cutoff. The whole distribution always retains the halting degree. |
| How many independent components reproduce two readings? | [Approximation by rank](Rank.md) identifies the error, up to fixed factors, with the probability of surviving outside the detector. The same order holds for ordinary matrix rank, product mixtures and local measurements on shared pure states. |
| Can one power test go beyond all finite jumps? | [Beyond finite jumps](Powers.md) obtains a universal word law relative to arithmetic truth from five-body growth and continues along any computable well-order. Each test has its stated Borel complexity even if arbitrary real parameters are allowed in competing descriptions. |
| Does identical real geometry determine integer counts? | [Lattice laws](Lattice.md) realizes every uniformly left enumerable semimeasure in one fixed dimension. Volume in every centered cube of radius at least one stays unchanged. |
| Does rational reachability determine hit volume? | [Returns](Returns.md) prescribes both independently in a computably smooth flow. The volume through a finite horizon equals an integral of truncated return time. |
| Can the same choices be made across these settings? | [Simultaneous realization](Simultaneous.md) matches all decidable selections of enumerable sets in one detector, one tube and one flow. The lattice limit and visit volume satisfy an exact affine identity. |

The proofs are mathematical arguments. Applications use the stated OpenAI results as inputs. In particular the gravity conclusions inherit the computer-assisted dependencies of the Newtonian manuscripts. These arguments do not independently verify those inputs or establish priority.

## The five Newtonian manuscripts

The sources below are the December 29, 2026 OpenAI manuscripts. The distinctions between a trajectory, an ensemble probability and an effective error bound matter for all six arguments.

**I. [Sharp phase-volume thresholds for Newtonian explosion and superhyperbolic escape](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Sharp-phase-volume-thresholds-for-Newtonian-explosion-and-superhyperbolic-escape-December-29-2026/paper.pdf).** For positive masses in two or three dimensions, complete superlinear escape has positive volume starting at five bodies. Finite-time noncollision escape has positive volume starting at six. These statements concern phase volume. A null set can still contain exceptional trajectories.

**II. [Symplectic approximation and scattering in the Newtonian three-body problem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Symplectic-approximation-and-scattering-in-the-Newtonian-three-body-problem-December-29-2026/paper.pdf).** Iterates of a regularized return map approximate prescribed symplectic embeddings on finitely many balls. This is a local mechanism for implementing finite instructions. It includes computer-assisted checks.

**III. [Tidal observation and steering in the Newtonian N-body problem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Tidal-observation-and-steering-in-the-Newtonian-N-body-problem-December-29-2026/paper.pdf).** Under geometric hypotheses, a triple uses tidal data to recover information about the other bodies and permute cells with controlled loss. Quantitative control of volume is what permits conclusions about random launches.

**IV. [Universal computation and algorithmic randomness in Newtonian gravity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf).** In the standard spatial Gaussian example take six equal masses, total mass and gravitational constant one. At time one take the absolute value $z$ of one position coordinate on survival. Below four return word zero. In band $2^{2^j}\le z<2^{2^{j+1}}$ return word number $\nu_2(j)$, the exponent of two dividing $j$, in length-lexicographic order starting at zero. The empty word is a successful output. Failure to survive returns nothing.

* Theorem 1.1 and Corollary 1.2 identify the **unconditional** word weights with those of a universal prefix-free machine and survival with its halting probability. There is no specified identification of an individual launch with a program, and the machine can depend on the experiment. Through five bodies the decoded fixed-time law is computable in this setting.
* Theorems 4.1, 6.1 and 8.1 treat simultaneous observations, conserved quantities and observations in opposite time directions under their respective hypotheses. Corollaries 4.10 and 4.11 distinguish the mass of an enumerable event from the normalized law after selection. Theorems 7.4 and 7.6 give shared information and common extreme tails.
* Theorems 10.1 and 11.2 distinguish positive-volume growth exponents from stronger quantitative growth bounds. Section 12 distinguishes what a lifetime adds to a known launch from what its distribution reveals. Theorem 13.1 and Proposition 14.1 supply measure comparison results for prescribed laws and input intervals.
* Sections 15–17 raise the oracle level with the complexity of a test on a single lower growth power. Corollary 17.4 distinguishes finite joint randomness from randomness of an entire sequence. Corollary 18.1 gives the detector-radius problem.

**V. [Newtonian explosions and superlinear escape in the semiclassical limit](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Newtonian-explosions-and-superlinear-escape-in-the-semiclassical-limit-December-29-2026/paper.pdf).** Under the launch hypotheses there, finite-time explosion appears as limiting mass at infinity in position and momentum. Theorems 1.1 and 1.2 distinguish fixed times from diverging times. Corollary 12.1 takes the semiclassical limit before enlarging the windows. Proposition 12.2 shows why a simultaneous limit can give different answers. Theorem 12.3 and Corollary 12.4 treat entanglement and Schmidt approximation. Theorem 13.1 identifies the degree of sufficient detector radii.

## Two other inputs

[OpenAI, *Single-fold Diophantine representations*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Single-fold-Diophantine-representations-September-24-2026/paper.pdf) gives exactly one witness tuple per accepted input. That uniqueness prevents extra multiplicities in the lattice argument. [OpenAI, *Finite Instructions and Solenoidal Shear Flows*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Finite-Instructions-and-Solenoidal-Shear-Flows-September-27-2026/manuscript.pdf) gives a dynamical setting for comparison with the independent shear construction.

The different degrees measure different tasks. In particular, a high-rank Borel test of an asymptotic exponent is itself a logically demanding observation. The distributional conclusions do not give a procedure for deciding a specified program's halting by waiting one second.
