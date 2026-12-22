# Diffuse flows and the information in one quadratic supremum

A flow may divide indefinitely and still determine a path. More surprisingly, a single real measuring how concentrated many such flows can be determines which of their underlying trees have paths. The real need not be accompanied by a maximizing flow.

All equivalences below are over $\mathsf{RCA}_0$. We use the usual conventions for coded sequences, rapidly converging rational names for reals, and trees of finite strings, allowing the empty tree. All schemes allow set parameters. No measure extension theorem is used.

## The same constraint in five questions

For a tree $T$ on a finite or countable alphabet, pair each letter with a bit. A node of the resulting tree is $(s,t)$ with $s\in T$ and $t\in 2^{|s|}$. A flow assigns real masses $m(s,t)$, zero off the tree, with

$$
0\le m(s,t)\le 2^{-|s|},\qquad
m(s,t)=\sum_{a,b}m(s^\frown a,t^\frown b).
$$

Here $b$ ranges over the two bits. For a countable alphabet, all finite partial sums must be at most the parent mass and must approximate it from below arbitrarily closely. A unit flow has root mass one. The zero flow is always available. The bound at depth $h$ precludes a positive mass persisting along any one branch. We call this the diffuse bound.

**Path extraction.** A positive root mass is equivalent to the existence of a path in $T$. From a path $p$, put mass $2^{-h}$ on every $(p\upharpoonright h,t)$ of depth $h$, and zero elsewhere. This gives a unit flow. Conversely, starting at a positive node, some child has positive mass by conservation. Search through pairs of child indices and precisions for a rational approximation whose lower error bound is positive. Choosing the first certificate gives a definite child. Existence of finite runs follows by $\Sigma^0_1$ induction with certificates retained, and recursive comprehension gives the path by projection. This also works simultaneously on a supplied sequence of positive flows. Nothing requires deciding whether an arbitrary real is zero.

### 1. Finite height tests for binary trees give weak König's lemma

For binary $T$, suppose a unit flow is possible up to each finite depth, with conservation imposed only above the bottom level. Existence of a unit flow on the entire tree is equivalent, as a principle, to $\mathsf{WKL}_0$.

**Proof.** A finite flow of unit mass forces a node at the bottom by conservation, or by iterating the positive-child argument. Conversely any node there gives a finite flow by the equal division formula above applied to its prefixes. Thus weak König's lemma gives a path whenever every finite test passes, hence a unit flow. Starting with an arbitrary infinite binary tree supplies all the finite tests. The asserted flow yields a path. $\square$

### 2. Simultaneous normalization on countable alphabets gives analytic choice

Suppose every tree of a sequence on $\mathbb N$ individually admits a positive flow. The assertion that there is a sequence of unit flows is equivalent to $\Sigma^1_1\text{-}\mathsf{AC}_0$.

**Proof.** The properties of a flow code, including the convergence condition, are arithmetical. Apply analytic choice to the individual unit flows obtained by path extraction and equal division.

Conversely the assertion chooses paths simultaneously through any sequence of individually inhabited trees. First it gives arithmetical comprehension. For an injection $f$, use one tree per $n$. Allow $0^\infty$ as long as no $f(j)=n$ has been seen, testing $j<h$ at depth $h$. Also allow a positive first letter $j+1$ followed by zeros precisely when $f(j)=n$. Include the empty word. Each tree individually has a path by cases. The positive first letters of a simultaneous selection identify the range.

With arithmetical comprehension available, put any analytic witness condition $\exists X\,\varphi(n,X)$ into tree form retaining $X$ on a coordinate. In detail, absorb existential set witnesses into $X$, put the number quantifiers in prenex form and add functions for existential number moves depending on earlier universal moves. For a true instance the least successful moves exist by arithmetical comprehension relative to the witness, using the remaining quantified formula. Require the bounded matrix for every tuple of universal moves. At length $h$ check tuples of code below $h$ whose queries can be evaluated from the prefix, postponing any unfinished check. Require binary entries on the set tracks. This defines a tree, since a detected violation persists. Every fixed tuple is eventually checked on a full sequence. A simultaneous path selection therefore returns the required witnesses. $\square$

### 3. A single separating functional gives transfinite recursion

Consider two sequences $T_i^+,T_i^-$ on $\mathbb N$. At each index assume it is impossible for both trees to admit positive flows. Let $r_i$ denote the root mass of a chosen flow on one side. A separating functional consists of real coefficients $|a_i|\le1$ with the displayed inequalities for every finite selection of indices and flows on the indicated side.

$$
\sum_i a_i r_i^+ \ge \tfrac12\sum_i r_i^+,\qquad
\sum_i a_i r_i^- \le -\tfrac12\sum_i r_i^-.
$$

Existence of this functional is equivalent to $\mathsf{ATR}_0$.

**Proof.** The two predicates asserting positive flow are disjoint analytic predicates. By analytic separation, available in $\mathsf{ATR}_0$, separate them by a set $A$. Use coefficient $1$ on $A$ and $-1$ off it. Every nonzero term has the required sign.

Conversely, singleton selections force $a_i\ge1/2$ for any inhabited positive-side tree and $a_i\le-1/2$ for any inhabited negative-side tree. Use the sign of an approximation with error at most $1/4$, assigning a tie arbitrarily. This separates the two path predicates by a set. To obtain arithmetical comprehension first, split the preceding range construction into its positive-first-letter tree and its zero tree. The separator is exactly the range. Now the tree normal form in Theorem 2 applies to any two disjoint analytic predicates. The resulting analytic separation scheme is the standard separation characterization of $\mathsf{ATR}_0$. $\square$

The lower bound uses the margin only on nonzero directions. If the margin is replaced by zero, the identically zero functional works for all inputs.

## A quadratic observable with no root term

Fix $w_i=4^{-(i+1)}$. On a sequence of trees, a trial takes finitely many rows, a flow on each, and finitely many distinct nonroot nodes in each selected row. Its score is

$$
\sum_i w_i \sum_{(s,t)\ \mathrm{selected\ in\ row}\ i}
3\cdot 2^{-|s|}m_i(s,t)^2 .
$$

The empty trial scores zero. An **optimal value** is a real $V$ bounding all scores from above such that for every positive rational $\varepsilon$ some trial scores more than $V-\varepsilon$. Neither a maximizing family nor a sequence of approximating trials is part of the answer. Finite selections in a countably branching tree are important here. No tail bound on the distribution among siblings is supplied.

**One-row estimate.** At any depth $h$, a finite set of nodes has mass at most one. Sum over its finite ancestor tree, using the partial-sum inequality at each parent. Equivalently, any strict violation would propagate to a strict violation at the root by summing over the finite parent sets. These finite inequalities hold for coded reals by rational approximation with arbitrarily small total error. The diffuse bound gives

$$
3\cdot2^{-h}\sum m(s,t)^2\le 3\cdot4^{-h}.
$$

Hence the unweighted score is at most one. If a path exists, the equal division flow attains the level bound at every positive depth, using all $2^h$ bit strings above the chosen prefix. Through depth $H$ it gives $1-4^{-H}$. A positive score conversely forces a positive root and hence a path.

**Reading a single digit without making infinitely many choices.** Fix $n$, let $e=w_n/32$, and take just one trial within $e$ of $V$. Write $q_i$ for its unweighted score on row $i$, zero on omitted rows. For any $i\le n$ with a path,

$$
w_i(1-q_i)\le e.
$$

Otherwise improving that one row by a sufficiently long finite truncation of the equal division flow would exceed $V$. No joint selection of paths has been made.

For the finite list through $n$, take bits $b_i$ by comparing approximations to $q_i$ of accuracy $1/8$ with $1/2$. These bits indicate exactly the rows with paths, since each such $q_i$ is at least $31/32$ and the others vanish. The bits here are temporary, defined from the one trial. To bound the total rounding error we need a little more than the separate estimates. For every marked row the *trial itself* gives a positive flow. The finite list of these flows supplies paths uniformly by the certified extraction above. Replace all marked rows at once by their equal division flows through the same depth $H$. Thus

$$
\sum_{i\le n} w_i(b_i-q_i)\le e+4^{-H}\sum_{i\le n}w_i
$$

for every $H$, giving a bound of $e$. This argument avoids induction on the assertion that a tree has a path.

Put $P=\sum_{i\le n}w_i b_i$. Later rows contribute at most $w_n/3$, so

$$
P-e\le V\le P+w_n/3+e.
$$

Read a rational $v$ within $e$ of $V$. The nearest integer to $v/w_n$ is exactly $P/w_n$ because $1/3+2/32<1/2$. Its parity is $b_n$ since all earlier weights are multiples of $4w_n$. This rule uses only the name of $V$ and $n$. Recursive comprehension therefore gives the whole set of indices with paths. The proof needed one approximate trial at an arbitrary fixed precision, with no choice of trials as precision varies.

### 4. On binary trees the optimal value principle is arithmetical comprehension

**Proof.** In $\mathsf{ACA}_0$ mark the trees meeting every level. Above each marked root always take the first child whose subtree meets every further level. This is possible by arithmetical comprehension of the extension predicate. The resulting paths are simultaneous. Take $V$ to be the sum of the marked weights, with geometric tail bound. The one-row estimate bounds every trial by this value. Truncating the rows and then the depths gives trials arbitrarily near it.

Conversely, from an injection $f$ make row $i$ the zero chain containing a word of length $h$ exactly when $f(j)\ne i$ for all $j<h$. The digit argument gives the complement of the range. Thus even trees contained in a single fixed ray suffice. $\square$

### 5. On countable alphabets the optimal value principle is coanalytic comprehension

**Proof.** In $\Pi^1_1\text{-}\mathsf{CA}_0$ form the set of all pairs of row and prefix having a path extension, by complementing the well-foundedness predicate. Successively taking the least extendible child now works even with countably many children. The sum of marked root weights is the required real by the preceding estimates.

Conversely the digit argument gives the set of trees with paths for every input family. The binary restriction gives arithmetical comprehension. The tree normal form of Theorem 2 then gives comprehension for every analytic predicate, hence by complementation for every coanalytic predicate. $\square$

### 6. The same classification holds for every positive summable weight sequence with a given tail bound

Let $(u_i)$ be any sequence of strictly positive rational weights with a function $M$ such that every finite sum from index $M(k)$ onward is at most $2^{-k}$. Use $u_i$ in place of $w_i$ throughout the trial definition. Neither monotonicity nor a lower bound on successive ratios is assumed.

**Proof.** The upper bounds use $M$ to truncate the weight sum. For the reverse direction select increasing positions $j_0=0,j_1,\ldots$ with $v_i=u_{j_i}$ and $v_{i+1}\le v_i/8$. For example take $j_{i+1}$ at least $M(k)$ and strictly above $j_i$ for the first $k$ with $2^{-k}\le v_i/8$. Place the input trees at those positions, and empty trees elsewhere. Membership of a position in the selected list is bounded search since $j_i\ge i$.

Fix $n$. The same improvement argument with $e=v_n/32$ shows that $V$ lies within $v_n/7+e$ of a finite sum of the first $n+1$ selected weights with the correct path bits. Indeed the later selected weights sum to at most $v_n/7$. Any two different such subset sums differ by at least $6v_n/7$, by looking at the first position of disagreement and subtracting the entire possible tail. Therefore an approximation to $V$ of error $e$ has a unique nearest such subset sum, since $1/7+2/32<3/7$. Finite rational comparison recovers its last bit. This replaces the parity rule and completes both reversals. $\square$

The last proof explains why mere uniqueness of a formal digit expansion is unnecessary. The family of trees can be spaced out before the real is requested. The zero trees inserted between active rows contribute exactly zero to every trial.

## Background

The base theories, range characterization and analytic separation theorem are used in the conventions of Stephen G. Simpson, *Subsystems of Second Order Arithmetic*, second edition, Cambridge University Press, 2009. For the different question of Weihrauch degrees of measure construction and flows see Arno Pauly and Willem L. Fouché, [How constructive is constructing measures?](https://arxiv.org/abs/1409.3428). Here the score uses only nonroot masses and the requested output in the last three results is a single real.

