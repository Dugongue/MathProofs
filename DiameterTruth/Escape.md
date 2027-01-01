# A probability hierarchy with an exact one-stage change of description

Use five equal planar Newtonian masses with gravitational constant and total mass one, standard independent Gaussian initial positions and velocities, diameter $D(t)$ and lower power

$$
u=\liminf_{t\to\infty}\frac{\log D(t)}{\log t}
$$

on forward complete motions. All probabilities below are **unconditional**. A fixed compact set $K$ of powers will be specified below. Every test includes forward completeness and $u\in K$.

At stage $\alpha$ allow a finite formula in membership on $H_{(\beth_\alpha)^+}$ with the power as input and no extra parameters. By [Frames](Frames.md) these may equivalently be read as first-order formulas in the diameter graph on the interpreted real codes, invariant under the coding choices. Integer constants are written as numerals. A list of sentences indexed by the observed interval is a distinct convention which we state explicitly when used.

**Theorem.** Write $D_\alpha^*$ for the truth set of that graph.

1. The inner probabilities of individual finite tests are exactly the numbers in $[0,m]$ with strict rational lower cut definable at that stage, where $m>0$ is the mass of $K$ on the specified domain. All occur already on relatively open subsets of $K$.
2. The least oracle degree uniformly approximating these probabilities from the formulas is $D_\alpha^*$. No individual finite test attains this degree.
3. One indexed test at stage $\alpha$ has probability of degree exactly $D_\alpha^*$. **One finite formula** at stage $\alpha+1$ defines that very same event. The next stage is the first among the stages up to and including $\alpha+1$ that suffices when $\alpha$ is finite. For general $\alpha$ we assert the adjacent-stage separation.

Consequently one raw probability defined by one finite formula at stage $\omega$ computes the jump of the combined truth of **all finite types**. An indexed test at that stage goes higher still. The dynamical law and compact set are the same throughout.

## Extracting a coordinate

The physical input is [OpenAI, Universal computation and algorithmic randomness in Newtonian gravity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf), abbreviated IV. This application inherits the computer-assisted inputs there. We give the transfer argument since arbitrary atoms of the power law could otherwise affect both the probabilities and their degrees.

Choose dyadic $l<r$ just below $9/8$ in the complete-motion range of IV, Lemma 16.3 and Section 17.4. For binary tapes define

$$
g(y)=l+(r-l)\sum_{i\ge1}y_i2^{-i^3}.
$$

Its positive gaps give an effective inverse on the image. Covers by $2^n$ intervals of length at most $2(r-l)2^{-(n+1)^3}$ give Hausdorff dimension zero. Let $\nu$ be the subprobability on tapes pulled back from the powers in the image on the complete domain. Lemma 16.3 applied to this one computable function gives $\nu(E)\ge c\ell(E)$ for all Borel tape sets, with $c>0$ and fair probability $\ell$. The dyadic ambiguity is fair-null, and the upper power prescribed in the lemma only narrows the contributing launches.

Images of cylinders are effectively closed. Their masses have uniform finite-jump descriptions by IV, Section 17.1 and Lemmas 17.2 and 9.1, using the bounded ranks of the pullbacks modulo null sets. Thus all the following choices use just arithmetic in the sense of a fixed finite number of number-quantifier alternations. At step $j\ge1$ remove cylinders of length $2j+3$ containing atoms of mass at least $2^{-j}$. Such an atom is a path through the tree of prefixes with mass at least that bound, by continuity from above. Existence through a prefix is an arithmetic test by finite branching and arbitrarily long extensions. At most $2^j$ cylinders are lost at this step, so total discarded fair mass is at most $1/8$.

Take $K$ to be the image of the remaining compact set. Its raw mass $m$ is at least $7c/8$. The restricted measure is atomless. Its cylinder masses are limits of the masses after finite removals, again arithmetic uniformly. The continuous cumulative function

$$
F(v)=\Pr(u\in K,\ u\le v,\ \text{forward complete})/m
$$

has uniform distribution conditional on the defining event of mass $m$. Indeed for $0<t<1$ the last point of $[l,r]$ with $F\le t$ has value $t$ by continuity. The function is arithmetically describable by cylinder sums. One can obtain uniform approximations by taking a depth with every normalized cylinder mass below the desired error, which exists by finite branching and absence of atoms, then interpolating across the ordered intervals.

## Finite tests

On the remaining tapes a compact set is coded by a binary subtree. Containment of its path set in a given test uses just an extra universal real quantifier. Its mass is the decreasing limit of the masses of finite-depth covers. Thus existence of a compact subset of mass above a rational is a formula of the very same structure. We use inner probability, the supremum over compact subsets of the **power** event under this law. It agrees with ordinary probability for completed-measurable events. Open sets on tapes are exhausted by finite cylinder unions. Simultaneous closed inner and open outer approximation is preserved by complements and countable unions, using summable outer errors and finite truncation for the inner side. This proves the assertion for Borel sets and then for their completion by removing a Borel null set. No universal measurability hypothesis on definable sets is needed.

Conversely for any such lower cut of $p\in[0,m]$ require $mF(u)<p$. A rational strictly in between suffices for this formula. Uniformity gives mass $p$, including both endpoints. Hence graph truth computes approximations uniformly by comparisons. In the other direction choose a dyadic $0<d<m$ once and for all and use the cut at $d$ or zero according to a given graph sentence. The two probabilities can be distinguished at fixed precision.

Each individual lower cut is definable and therefore strictly below the truth degree. Otherwise ordinary halting relative to that cut would also be definable by finite transcripts and so reducible to truth, contradicting the jump diagonal. This handles even cuts using formulas of arbitrarily high but fixed finite complexity.

## The indexed event

For any set $A$ of integer indices take consecutive disjoint open intervals in the $F$ coordinate with lengths

$$
\frac{d}{m}\,2\,4^{-e-1}\qquad(e=0,1,\ldots).
$$

On interval $e$ ask the question indexed by $e$ and keep just the affirmative intervals. Their endpoints are determined before any answers are known. The discarded boundaries have mass zero. The probability is

$$
d\sum_{e\in A}2\,4^{-e-1}.
$$

The tail after any digit is at most one third of that digit's possible weight. Approximation thus decides the bits successively across fixed gaps after subtraction of earlier terms. Conversely the geometric tail bound supplies approximations from the bits.

Take the questions to be the graph sentences in syntax order, rejecting malformed codes. This gives the claimed degree. The internal satisfaction construction of [Heights](Heights.md) evaluates the entire preceding graph theory by one formula at the next stage, including recovery of the preceding dimension. Quantifying the interval index there yields the same set of powers. For finite stages strict increase rules out all earlier stages as well.

At stage $\omega$ the jump of the finite-type join itself is a definable set of integers by [Heights](Heights.md). Use it for $A$ in the displayed construction. Its own ordinary jump is again definable there. The same transfer gives separate probabilities for the [least tower degrees](Towers.md) with a specified definable presentation and computable base, and for the [two game degrees](Games.md) by asking the corresponding questions. The latter are both expressible by stage two.

This is a statement about exact events. An observation of a finite piece of an orbit does not implement any of the truth quantifiers. The geometric input supplies the common continuous distribution, while the formulas and the interval rule supply the logical strength.
