# Three coordinates, three readings

Take a single orthogonal matrix

$$
C=\frac{1}{2}
\begin{pmatrix}
\sqrt2&-\sqrt2&0&0\\
0&0&\sqrt2&-\sqrt2\\
1&1&1&1\\
1&1&-1&-1
\end{pmatrix}.
$$

On a finite set of axes, make bases by dividing the axes into groups of four and applying signed row and column permutations of $C$ in each group. Each vector has **exactly three nonzero coordinates**. Two quite different thresholds meet on this one family of preparations.

1. [Three coordinates suffice for projective rank hardness](Rank.md). With support at most two, even arbitrary complex amplitudes give fractional coloring. Using subsets of the bases above already gives $\Pi^0_2$-complete equality at **every** fixed rational complementary Lovász number $q>2$. On the same graphs finite attainment and equality of the infimum realize any nested enumerable and $\Pi^0_2$ predicates for both this rule and unrestricted projective rank. The proof uses the matrix tests of [Fu, Qin, Xu and Yao](https://arxiv.org/abs/2612.47651) and the [coloring construction of Harris](https://arxiv.org/pdf/2305.18116). The change to the multiplication checks is proved sound in §4. The final rotation in §6 gives the single matrix above.
2. [Three numbers at one unknown instant](Three.md). Use the columns as coefficients for one family of small horizontal initial velocities in three-dimensional Navier–Stokes. For all finite rational mixtures with independent uniform sign, any three distinct time derivatives of the mean vertical velocity at a single unknown positive time recover the second moment and the time. Even the derivative orders can be lost. Two smooth functions of any finite list of derivatives fail on this menu if the family retains full trace identification. Section 6 transfers the graph theorem to distances between the recovered moments.

## Three further results

* [A finite experiment for a random moving sensor](Moving.md) identifies a law on at most $s$ hidden combinations of state, position, three-dimensional velocity and clock speed. With a fixed randomized preparation on any compact state space of dimension at most $d$, any $2s(d+8)+1$ distinct derivative orders suffice at one unknown instant. Only the multiset of readings is needed.
* [Free motion in three dimensions from one mean velocity](Motion.md) treats arbitrary dependent laws, including diffuse distributions. A finite difference in wave lengths cancels the unwanted high frequencies while a pole preserves the desired coefficient. Under the clock support and velocity tail conditions in §1, the mean trace recovers exactly the joint laws of input, speed and current position away from zero input. With bounded velocities even the timestamps can be discarded for paired value and derivative readings. An unknown compact totally disconnected set of starting positions permits recovery of the full trajectory law.
* [Recovering counts and polynomial-space answers from unverified lists](Lists.md) tests a processor only on the two correct endpoints of each key. Lists may contain arbitrary errors. Inverse polynomial probability of any common correct entry characterizes $\mathsf{PP}\subseteq\mathsf{BPP}^B$ for count records and $\mathsf{PSPACE}\subseteq\mathsf{BPP}^B$ for the path problem, with $B$ available to the processor. The path result includes a sharp fidelity and agreement tradeoff.

These are informal proofs. The measurements are exact. The complexity statements concern finite descriptions, and the graph distances are on second moments. No numerical stability or efficient inversion of arbitrary real readings is assumed.
