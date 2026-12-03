# Sixteen informal solutions to Left to Solve entries

The two constructions to read first are the spectral approximation theorem and the real subring with a countable affine orbit. All sixteen results below have written proofs. Some questions already had answers in source comments, some follow directly from published theorems, and others retain conjectural wording in their sources. Priority has not been established. The public catalogue proof tree at the revision checked contained no matching proof filename for these sixteen IDs. [Catalogue](https://lefttosolve.com/) · [Repository snapshot](https://github.com/lefttosolve2/open-math-agents/tree/9473b7474e5325dd9f20c074e81fca21f2db0e4d/proofs)

| Entry | Conclusion | Proof |
|---|---|---|
| MO 431810 | Periodic spectra converge in Hausdorff distance for tridiagonal Laurent operators with any fixed finite diagonal perturbation. The limiting eigenvalue distribution is also determined. | [Operators](Algebra.md) |
| MO 491022 | There exists a proper subring of the reals (pulled back from a p-adic unit ball) with exactly countably many images under all nondegenerate real affine maps. | [Topology](Topology.md) |
| MO 507195 | A single real three-dimensional unipotent representation of each closed oriented surface group of genus at least two detects every essential simple closed curve by nondiagonalizability. The source credits Will Sawin for the nilpotent approach. | [Topology](Topology.md) |
| A194558 | For Hanna's generating function the proposed factorial clears every denominator. An order-of-vanishing condition gives a generalization. | [Sequences](Sequences.md) |
| A398064 | The truncated binomial sum converges to Hadamard's gamma function at every complex argument. | [Sequences](Sequences.md) |
| A263789 | The fixed-valley asymptotic for cyclically read permutations holds with the conjectured leading constant. | [Sequences](Sequences.md) |
| MO 10449 | A proper finite total integral closure exists in every prime characteristic. | [Rings](Algebra.md) |
| MO 301691 | A rank-one projection disproves the proposed vanishing of the infimum of backward-shift range projections. | [Operators](Algebra.md) |
| A125607 | The decimal defined by consecutive quadratic residues is irrational, by Shiu's theorem on strings of primes. | [Discrete mathematics](Discrete.md) |
| A058853 | The relative prime density is $42/43$, and the general prime-exponent density is $1-1/\ell$. | [Discrete mathematics](Discrete.md) |
| A263135 | The honeycomb contact difference equals the extremal unimodal subsequence length for every positive index. | [Discrete mathematics](Discrete.md) |
| A355760 | The normalized Archimedean spiral meets the lattice exactly at the nonnegative integer points on the horizontal axis. | [Discrete mathematics](Discrete.md) |
| MSE 5042058 | A relative density one set of primes has the form $p+q+1$, by the Montgomery–Vaughan exceptional-set bound. | [Primes](Algebra.md) |
| A063337 | The weight-$k$ newform dimension at level 64 is $72k-83$ for $k\ge2$. The entry's linear formula has a one-weight shift. | [Sequences](Sequences.md) |
| MO 311111 | A smooth map of the sphere into three-space has a whole neighborhood in the $C^1$ topology containing no immersions. The source discussion already gives the negative answer. | [Topology](Topology.md) |
| MO 472302 | Every positive rational $q\ne1$ equals $a^b$ for uncountably many algebraically independent pairs of positive reals. The source already gives the curve argument for $q=2$. | [Topology](Topology.md) |

Each proof file links the source question or conjecture and gives the hypotheses used. The sixteen statements have been checked informally. A separate [Lean lemma](CycleCheck.lean) verifies $j^r r!\mid (jr)!$ for every $j>0$ and $r\ge0$, the individual cycle-length divisor in the integrality proof. Its independent audit reported only propositional extensionality.
