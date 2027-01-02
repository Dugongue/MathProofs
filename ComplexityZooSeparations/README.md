# Communication complexity and quantum automata

These are informal mathematical proofs for review. The communication lower bounds below use partial Boolean functions, except where a result explicitly concerns total functions. The automata results concern group co-word problems. The cited papers give the definitions, prior results and questions addressed here. No claim of bibliographic priority is intended.

## Communication

**Can unambiguous proofs be made more reliable?** [The exact amplification tradeoff](Amplification.md) shows that a universal change of completeness and soundness is possible precisely up to the curve obtained by mixing consecutive numbers of independent AND repetitions. For any two distinct fixed symmetric errors below one half, the classes differ. A single family with vanishing completeness error and zero soundness error needs polynomial communication for perfect completeness even with soundness error one half. This addresses the question in [Göös, Pitassi and Watson, Remark 1](https://www.cs.toronto.edu/~toni/Papers/arthur-merlin.pdf#page=9).

**Does the public/private conversion lose error?** For every fixed $0<\varepsilon<1/2$, [the two simulations](FixedError.md) give

$$
\mathrm{WAPP}^{cc}_\varepsilon=\mathrm{UWAPP}^{cc}_\varepsilon.
$$

They use the precise thresholds in [Göös et al., Definitions 23 and 26](https://www.cs.utexas.edu/~diz/Sub%20Websites/Research/rectangles_are_nonnegative_juntas.pdf#page=16). The corresponding two-sided equality also holds. At zero error the one-sided private class is strictly smaller. [Length-dependent errors](ErrorSchedules.md) give a complete classification of the one-sided inclusions, including incomparable classes at error $2^{-2n}$.

**Can separate tests share a single bound on answering?** [Combining label tests](JointLabels.md) gives the sharp error for a joint protocol. At every fixed $0<\varepsilon<1/2$,

$$
\mathrm{2WAPP}^{cc}_\varepsilon
\subsetneq\mathrm{WAPP}^{cc}_\varepsilon\cap\mathrm{coWAPP}^{cc}_\varepsilon.
$$

The last section of [the amplification proof](Amplification.md#a-single-family-in-every-fixed-positive-error-wapp-class-outside-perfect-uam) also separates the intersection of all fixed positive-error WAPP classes from perfect-completeness UAM in one direction. The opposite noncontainment follows from [Göös et al., Corollary 5](https://www.cs.utexas.edu/~diz/Sub%20Websites/Research/rectangles_are_nonnegative_juntas.pdf#page=6), since each such WAPP class is contained in SBP.

## Quantum automata

**Which groups can be recognized?** The [two characterizations](CoWordProblems.md) identify QRL on co-word problems with faithful finite-dimensional unitary representability, and exclusive stochastic recognition with faithful finite-dimensional complex linear representability. The integral Heisenberg group separates them within this restricted family. The general separation between the automata models was already known.

**How many basis states are needed?** [Dimension criteria](DimensionCriteria.md) give two minima, and explain why finite-index subgroups enter the single-line criterion. [A quadratic gap](SingleDirection.md) exhibits, for each odd prime $p$, a finite group whose co-word problem needs exactly $2p$ states in the unrestricted measure-once model and exactly $p^2$ with one rejecting direction. Swapping the outcomes answers the dimension question in [the original version of Remscrim's 2019 report, Section 4.4.2](https://eccc.weizmann.ac.il/report/2019/182/download/#page=33).
