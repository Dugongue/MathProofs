# What one quantifier over infinite witnesses buys

Work with the [fixed compact set of powers](Calibration.md) and its conditional law $\rho$ derived from [OpenAI, IV, Lemma 16.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf). The only properties used below are a finite-jump description of the measure on tapes and the uniform number $F(u)$.

A lightface analytic predicate has the form $\exists z\,R(x,z)$ with $z$ an infinite sequence of natural numbers and $R$ arithmetic, without arbitrary real parameters. Coanalytic means the complement is analytic. In the notation $\Sigma^1_2$ the prefix is $\exists z\,\forall y$ before an arithmetic condition. A predicate is $\Delta^1_2$ if it and its negation both have this form.

## Exact analytic spectrum

**Theorem.** The possible probabilities of lightface analytic power tests are exactly the numbers $p$ in the unit interval with lightface analytic strict lower rational cut. For coanalytic tests replace lower by upper. The ordinary Turing degrees of the probabilities in either class have a greatest element, the hyperjump, represented here by the set of indices of recursive trees with an infinite path. Every value in the scalar characterization is realizable by an ordinary relatively open cut on $K$ for the analytic case, or a relatively closed cut for the dual.

We use a uniform tree representation. Put the arithmetic part in prenex form and collect the existential number witnesses into functions of the preceding universal numbers. Include these functions in the existential sequence. Correctness now requires all finite checks to pass. A failed check is detected by finite data. Equivalently use a tree of finite paired prefixes, testing only boundedly many steps and entries at each level and retaining a prefix until a violation is detected. This gives the same projection and allows a fixed effective list of trees using bounded tests. Conversely a path is an infinite witness. This argument works with an input tape and relative to a specified oracle.

Pull back the analytic test to the binary tapes of the calibration. The closed restriction, the embedding and any finite jumps are arithmetic. Write the resulting analytic set as the projection $A$ of the paths of a tree $T$ on paired strings. Let $\mu$ be the normalized restricted measure on binary tapes. Its cylinder masses are computable in a finite jump. For $b\in\mathbb N^{\mathbb N}$ let $C_n(b)$ be the union of length-$n$ binary cylinders with a paired tree prefix whose witness entries through that level are bounded coordinatewise by $b$. For outer measure one has

$$
\mu^*(A)>q
\iff
\exists r\in\mathbb Q\ \exists b\quad r>q\ \land\
\forall n\ \mu(C_n(b))\ge r .
$$

For the forward implication choose a rational $r$ strictly between $q$ and the outer measure. Bound one witness coordinate at a time so the projection with the bounds fixed so far still has outer measure greater than $r$. This uses continuity from below even before measurability has been proved. Indeed for increasing $E_i$ take Borel supersets $H_i$ of their exact outer masses and replace them by $\bigcap_{j\ge i}H_j$. These sets are increasing, still contain $E_i$ and preserve those masses. Their union gives the required upper bound on the outer measure of the union.

Conversely the decreasing compact sets $C_n(b)$ have intersection of measure at least $r$. Every point in it has a witness by finite branching under the coordinate bounds. Thus compact subsets of $A$ approximate its outer measure arbitrarily closely, proving measurability in the completion as well. The right side of the equivalence is analytic because each finite cylinder union has arithmetically describable mass. For the converse spectrum assertion use

$$
F(u)<p\iff\exists q\in\mathbb Q\quad F(u)<q\ \land\ q<p.
$$

Complementing gives the coanalytic statement. This distinction between ordinary topology and effective description matters even for an interval with one unspecified endpoint.

Let $H$ be the path-existence set above. It decides all the lower-cut queries by the tree representation, and hence computes each analytic probability. It also computes the coanalytic probabilities. Conversely put

$$
p_H=\sum_{e\in H}2\,4^{-e-1}.
$$

Its strict lower cut has finite witnesses consisting of finitely many indices with paths whose weights exceed the bound in sum. Include the empty list for negative bounds. Successive digits decide $H$ because the remaining tail is at most one third of the current weight. Thus $p_H$ and $1-p_H$ attain the respective bounds. The hyperjump computes every effective well-order jump tower from [the spectrum theorem](Spectrum.md). For each bit, a real coding the entire tower can be required to satisfy its arithmetic recursion and that bit. Existence and uniqueness of the tower follow by well-founded induction. Both bit values therefore have analytic tests, uniformly on valid presentations.

## Beyond every computable iteration of the hyperjump

**Theorem.** One lightface $\Delta^1_2$ test on this same space has probability of degree strictly above the joins of the iterated hyperjumps along **every** computably presented well-order. Its underlying subset of $K$ can again be taken relatively open.

Take all indices $e$ for programs purporting to decide a domain and order. Let $G_e$ assert totality, a valid linear order and no infinite descending sequence. For each valid presentation define rows $H_{e,a}$ along it by taking at $a$ the path-existence problem for trees recursive relative to the join of the earlier rows. Use the bounded tree representation with oracle queries. Set all absent or invalid rows to zero. Package every validity bit and every row into one real $Z$.

The assertion that $Z$ is correct has the form $\exists W\,\forall Y$ with an arithmetic matrix. For negative validity bits record arithmetic failure or a descending sequence. Positive validity bits must pass arithmetic checks and every challenge by a descending sequence. For positive tree bits supply paths. For negative tree bits rule out every candidate path. All predecessor answers are read directly from $Z$. Countably many positive witnesses fit into $W$, and the universally quantified sequence can challenge any individual requirement. A correct $Z$ exists, and it is unique by the validity conditions and well-founded induction on each valid order.

Every arithmetic predicate in $Z$ and the input is therefore $\Delta^1_2$. For either answer existentially present the correct $Z$ and $W$, impose that answer and check all challenges. Apply this to the strict cut at

$$
p_{Z'}=\sum_{e\in Z'}2\,4^{-e-1},
$$

where $Z'$ is the ordinary halting set relative to $Z$. The event $F(u)<p_{Z'}$ has the asserted description, and has probability of degree exactly $Z'$ by digit separation and geometric tail control. Each individual tower is reducible to $Z$, whereas $Z'$ is not. Indeed a proposed $Z$-decision procedure for its own halting problem could be used on the diagonal to halt precisely when it predicts divergence.

## The scope of the second level

More generally for any $\Delta^1_2$ set of integers the same digit construction gives a relatively open test of exactly its degree. To see closure under arithmetic operations, present a real of proposed bits with the existential certificates of the corresponding answers, one for each bit. Require all the universal challenges to fail. The bit real is forced even if certificates are nonunique. Thus arithmetic statements about those bits are again $\Delta^1_2$. In particular taking an ordinary jump stays in this class, so there is no greatest degree among these coded examples.

These are explicit Borel events. No measurability principle for all projective sets is used. The theorem with the greatest degree concerns the first analytic and coanalytic classes only.
