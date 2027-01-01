# From a predicate to a probability of Newtonian escape

The physical input is [OpenAI, *Universal computation and algorithmic randomness in Newtonian gravity*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf), abbreviated IV. The subsequent arguments only use the measure constructed below. All logical descriptions are lightface, meaning no arbitrary real constants. We use ordinary classical mathematics with choice and full semantics for quantification over sets of integers.

## One law, fixed throughout

Take five equal masses in the plane or in space, with gravitational constant and total mass one and independent standard Gaussian initial positions and velocities. Use the lower power

$$
u=\liminf_{t\to\infty}\frac{\log D(t)}{\log t},
$$

where $D(t)$ is the diameter. Almost sure forward completeness follows from IV, Theorem 1.1(i) at the integer times. Everything below also works on the complete domain for more bodies, or for at least six bodies on the explosive domain using the lower limit of $\log D(t)/\log(1/(T-t))$ as $t$ increases to the finite lifetime $T$.

There is a fixed compact set $K$ of powers, of Hausdorff dimension zero, such that the probability $m$ of the indicated domain with $u\in K$ is positive. Conditional on this event, the law $\rho$ on $K$ is atomless. There is a continuous nondecreasing $F$ with $F(K)=[0,1]$ and $F(u)$ uniform there. The compact set, its probability, the conditional measure and $F$ are computable in a fixed finite jump.

Here is a proof. For complete motion choose a dyadic interval $[l,r]$ just below $9/8$ in the local range of IV, Lemma 16.3 and Section 17.4. For explosions use $[4,5]$. The finite choice of endpoints need not be uniform in the physical parameters. For binary tapes put

$$
g(y)=l+(r-l)\sum_{i\ge1} y_i2^{-i^3}.
$$

The positive gaps give a computable inverse on the image. The $2^n$ cylinders of depth $n$ have diameters at most $2(r-l)2^{-(n+1)^3}$, giving dimension zero. Write $\nu$ for the subprobability of tapes read from $u=g(y)$ on the stated domain. Apply IV, Lemma 16.3 to the single function $g$ on nondyadic inputs. The prescribed upper power in that lemma only restricts the launches used for the lower estimate. It gives one $c>0$ with $\nu(E)\ge c\ell(E)$ for every Borel set of tapes, where $\ell$ is fair coin measure.

Cylinder images are effectively closed. Their pullbacks on the domain have uniformly bounded finite ranks modulo null sets by IV, Section 17.1 and Lemma 17.2. Thus cylinder masses are uniformly computable in a finite jump by IV, Lemma 9.1. For each $j\ge1$ discard cylinders of length $2j+3$ meeting an atom of mass at least $2^{-j}$. Such atoms are the paths through the binary tree of prefixes with mass at least $2^{-j}$. One more jump decides prefix comparisons and a further jump decides whether a subtree has nodes of every depth. This last condition is equivalent to an infinite path by finite branching. At most $2^j$ cylinders are lost at step $j$. Their total fair mass over all steps is at most $1/8$.

The remaining compact tape set has $\nu$-mass at least $7c/8$. Take its image for $K$. Restricted cylinder masses are decreasing limits from finite truncations, so one more jump computes them. Another decides which cylinders meet the remaining set. These facts give both a dense sequence in $K$ and a description of $\rho$ in fixed finite jumps. The cumulative distribution $F(t)=\rho((-\infty,t])$ is continuous. For $0<v<1$ the last point of $[l,r]$ where $F\le v$ has value $v$, giving uniformity. Compactness then gives $F(K)=[0,1]$. To approximate $F$ uniformly, find a depth with each normalized cylinder mass below the tolerance and interpolate cumulative sums across cylinder intervals. Such depths exist by finite branching and absence of atoms.

## Lossless coding

For any set $A$ of nonnegative integers write

$$
p_A=\sum_{e\in A}2\,4^{-e-1}.
$$

Its Turing degree is exactly that of $A$. Geometric tails give one reduction. For the other, after earlier digits are known, the tail after a digit is at most one third of that digit's possible weight. Fixed rational gaps therefore allow successive decisions from any sufficiently accurate approximations.

The cut $F(u)<p_A$ realizes this probability on the conditional space. It is relatively open on $K$. To obtain an **unconditional** probability use once and for all an integer $k$ with $d=2^{-k}<m$. Require the domain, $u\in K$ and $F(u)<d p_A/m$. The resulting probability is $d p_A$ of exactly the same degree. Arithmetic comparisons with $m$ are allowed since its description uses a fixed finite jump. Thus a coding result about sets of integers gives an actual raw probability without adding an independent random input.

If membership in $A$ has a one-sided definition, the test uses only positive information about membership. A strict inequality below $p_A$ is witnessed by a finite list of distinct members whose weights already give strict excess. The empty list handles negative lower bounds.

## Conventions for formulas

An arithmetic predicate allows number quantifiers and the displayed input sets. A $\Sigma^1_n$ predicate has $n$ alternating blocks of real quantifiers starting existentially before an arithmetic matrix. A $\Pi^1_n$ predicate is its dual, and $\Delta^1_n$ means both descriptions exist. Analytic means $\Sigma^1_1$. We write $\Delta^1_1(X)$ when $X$ is an allowed parameter. Reals can be coded by subsets of the integers or by sequences of integers.

An analytic predicate is uniformly the existence of a path through a tree with recursive finite checks relative to its inputs. Indeed put the arithmetic part in prenex form, include functions giving each existential number witness from the preceding universal numbers, and check all remaining finite requirements. At depth $n$ use only violations seen within $n$ steps on the available prefixes. The resulting tree has clopen membership tests on input tapes and the same projection. Conversely a path is an existential witness. This convention gives a uniform list of trees without having to recognize total programs.

Let $H(X)$ be the set of indices of such trees relative to $X$ having a path. This choice of polarity for the hyperjump does not affect degrees. It decides all analytic questions relative to $X$. It is not $\Delta^1_1(X)$. Otherwise the universal analytic relation on index and integer would have an analytic complement, and negating its diagonal would produce a missing section. This argument works for each finite projective level by adding the preceding real quantifiers.
