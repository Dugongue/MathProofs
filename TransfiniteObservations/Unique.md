# A unique countable level and the second projective level

Use the computably smooth function $f$ of [One smooth function with zero-dimensional levels](Fibres.md). The calibration of the power uses [OpenAI, IV, Lemma 16.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf). Let $D=g(2^{\mathbb N})$ be the full compact Cantor image before the atom exclusion in [Calibration](Calibration.md).

**Theorem.** A predicate on $K$ is lightface $\Delta^1_2$ exactly when there are two computably smooth functions $s_0,s_1$ of two real variables with the following rule. For every $u\in K$ there is exactly one pair

$$
(i,t)\in\{0,1\}\times D
\quad\text{such that}\quad
f^{-1}(s_i(u,t))\text{ is countable}.
$$

The answer is that unique $i$. For the functions constructed in the proof the selected level is countably infinite and every competing level has packing dimension one. All levels have Hausdorff dimension zero.

In particular the [single probability above every computable iteration of the hyperjump](Hyperjump.md) occurs under this uniqueness rule. The classification is about predicates. Only measurable instances give probabilities, and the example just specified is Borel.

## Upper bound

Uncountability of a closed subset of the unit interval is witnessed by a binary system of nested rational closed intervals, with disjoint children, diameters tending to zero and every interval meeting the set. To see existence, in any relatively open region containing uncountably many points there are two distinct points all of whose neighborhoods contain uncountably many points. Indeed points failing this condition lie in a countable union of basic open sets each meeting the level in only countably many points. Choose disjoint small neighborhoods inside the region and repeat. Conversely each infinite binary sequence gives a distinct point by compactness.

For a level of $f$ the interval intersection conditions are arithmetic in the parameters, by compactness and uniform approximation. Thus uncountability is analytic, countability coanalytic. Existentially guessing $t$ for either bit gives a $\Sigma^1_2$ definition. Existence and uniqueness make the two answers complementary.

## A unique sequence witness

Here is the needed form of coanalytic uniformization, with its proof. Use $y=g^{-1}(u)$. A $\Delta^1_2$ test has for each answer a definition by existence of a sequence satisfying a coanalytic predicate. Put the bit first in the sequence $x$ and combine the two predicates. For the fixed input $y$ we must select a unique $x$ from a nonempty set of the form

$$
T(y,x)\text{ is well founded}.
$$

The trees have a root and membership of each finite node depends continuously and effectively on the inputs. This follows by applying the bounded-prefix tree representation in [Hyperjump](Hyperjump.md) to the negated predicate. Encode syntactically invalid witnesses by ill-founded trees.

For a well-founded tree give each node the supremum of its child ranks plus one, meaning $\sup_c(\operatorname{rank}(c)+1)$ with supremum of the empty set zero. Use zero for missing nodes. Fix an effective enumeration of the nonroot finite nodes. Compare good witnesses lexicographically by the list

$$
\text{root rank},\ x(0),\ \text{rank at node }0,\ x(1),\
\text{rank at node }1,\ \ldots
$$

A least list exists. Minimize one coordinate at a time among witnesses realizing the previously chosen finite segment. The chosen digits give a limit sequence $x_*$. For each finite node, membership stabilizes along these increasingly constrained witnesses by continuity. On every edge of $T(y,x_*)$ the selected ranks decrease strictly, since the two ranks and the membership facts hold together after finitely many choices. Thus the limit tree is well founded. Induction from below gives actual ranks no larger than the selected ones. A first strict decrease would contradict minimization at that coordinate. The chosen digits force uniqueness.

It remains essential that the selected relation is still coanalytic. For well-founded rooted trees $S,T$ the comparison $\operatorname{rank}(S)\le\operatorname{rank}(T)$ is witnessed by a root-preserving map sending children to children. Distinct children may have the same image. Given the inequality, each child of $S$ has rank strictly smaller than the root rank of $T$, so a child of $T$ of sufficient rank exists. Iterate this choice. Conversely any such map into well-founded $T$ implies well-foundedness of $S$ and the inequality by induction. Strict comparison is witnessed by mapping into a child subtree. For a missing node use a single leaf.

Given a good candidate, existence of a competitor with smaller list is therefore analytic. Guess the competitor and the first differing coordinate. Witness equality of preceding ranks by maps in both directions and any strict rank decrease by a map into a child. The initial root comparison already forces the competitor to be good. Digit comparisons are arithmetic. Requiring goodness and absence of such a witness is coanalytic, as claimed.

## Conversion to levels of the same function

Separate the selected bit from the remaining sequence. Code that sequence as a binary tape $w$ by successive unary blocks terminated by zeros. Validity requires infinitely many zeros. Define a pair of predicates on $(y,w)$ by requiring validity and the selected coanalytic relation with the indicated first bit. These are coanalytic. The complements are analytic and hence each has a tree index $e_i$ on the interleaving of $y,w$.

Use the value encoding $v$ from [Fibres](Fibres.md) and prescribe on $D\times D$

$$
s_i(g(y),g(w))=v(1^{e_i}0\,\operatorname{interleave}(y,w)).
$$

This is a constant plus one series in the bits of $y$ and one in the bits of $w$. Extend the series separately by the smooth step interpolation proved there. Their tails decrease at least as fast as for the single-tape parameter. Adding the two extensions gives a computably smooth function. By construction a level is uncountable exactly when the proposed pair fails the selected test. Thus one pair and only one has a countable level.

To ensure that each countable level is infinite, use a tree representation in which checks are delayed by the first witness digit. Specifically the first digit is a finite waiting length. Ignore the next that many digits and apply the original path condition to the remaining suffix. Existence of an infinite path is unchanged. There are now infinitely many legal finite records terminating before any substantive check, even for a false instance. Each gives a different point of the level.
