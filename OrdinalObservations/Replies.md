# One smooth test of a function at two points

Let $C$ be the middle-thirds Cantor set, identified with binary tapes by using ternary digits zero and two. There is one computably smooth nonnegative scalar function $P$ of six variables on the unit cube, of every Gevrey order greater than one, giving the following rule. For $z\in C$ ask whether there is a **single** function $s:C\to C$ such that

$$
P\big(z,x,s(x),y,s(y),1/(n+1)\big)>0
\quad\text{for every }x,y\in C,\quad n\ge0.
$$

Here the same reply to a given input must work against every other input. The admissible regularity of $s$ determines the precise answer class.

| Allowed replies | Exact class |
|---|---|
| Continuous | Lightface analytic, $\Sigma^1_1$ |
| Pointwise limits of continuous functions | $\Sigma^1_2$ |
| Borel | $\Sigma^1_2$ |
| Arbitrary functions | Existential third-order arithmetic, $\Sigma^2_1$ |

The last notation means one existential block of predicates on sets of integers followed by a full second-order formula allowing the named predicates. All sets and functions have full set-theoretic semantics. Exact class means an upper bound as a predicate of $z$ and realization of every predicate of that class by replacing $z$ with a fixed finite prefix followed by the input tape. No real constants are used. Extra coordinates of a reply can always be packed by interleaving bits.

## Why a single smooth inequality suffices

Use a universal list of effective countable intersections of open conditions on the five tapes $z,x,s(x),y,s(y)$. A finite self-delimiting prefix of $z$ selects the entry, and the rest is the input to that entry. For each $n$ enumerate the rational open boxes representing the corresponding open condition on the five Cantor coordinates. Multiply each box by a rational open interval containing $1/(n+1)$ and no other sampling height. Allow boxes crossing the boundary of the unit cube. The union is effectively open.

A nonnegative computably smooth function positive precisely there is obtained by summing positive bumps over these six-dimensional boxes. Use the product of six rescaled copies of $H(1-H)$ from [SmoothGame](SmoothGame.md), multiplied at enumeration step $j$ by $2^{-j-1}\exp(-\exp(1/d))$ where $d$ is the shortest side. Use at most one box per step, with idle steps allowed. For a derivative of total order $k$, rescaling costs at most $d^{-k}$. The estimates in that proof give an effective bound $2^{-j-1}C_1^{k+1} k!\log(k+2)^{3k}$ after increasing the constant. This proves the claimed regularity. Thus we need only prove completeness for pair constraints that are effective countable intersections of open sets.

## Continuous replies

A continuous map on Cantor space has a real code giving, for each output prefix length, a finite table on input prefixes of some common length. Consistency of these tables is arithmetic. Given the tables, inclusion of the entire compact graph of pairs in one enumerated open condition is semidecidable relative to the tables and the input. Search for a finite cylinder cover, refining the input prefixes as needed. Compactness guarantees a finite witness if the inclusion holds. Existence of a code passing all conditions is analytic.

For the converse use the path representation in [Basis](Basis.md). Require a constant reply by pairwise equality. Its tape must have infinitely many zeros, coding a sequence of natural numbers by successive runs of ones, and the sequence must be a path. The first requirement is an effective countable intersection of open conditions. All witnessed path violations form an open set. This realizes every analytic predicate.

## Borel replies and pointwise limits

A Borel reply has a real code listing, for each output bit, a well-founded countable tree of union and complement operations on basic cylinders. Conversely such a code gives a Borel reply. This follows because the coded sets contain the basic open sets and are closed under the defining countable operations, and each well-founded tree evaluates by induction. Well-foundedness of the trees is coanalytic. For a valid code a violation of a pair constraint is analytic. Guess the inputs and consistent truth tables at every node for both inputs, and check a failed open requirement. Induction gives unique truth values. Existence of a valid code without violations is therefore $\Sigma^1_2$.

For pointwise limits, guess a sequence of continuous codes. Require at every input eventual constancy of each bit and at every pair the desired condition on the resulting bits. After the input tapes are given these requirements are arithmetic in the codes. This gives the same upper bound.

For the lower bound write the desired predicate as existence of a real $b$ with $T(z,b)$ well founded. Here $z$ denotes the input after stripping the program prefix. Use the bounded tree representation of [Basis](Basis.md) for the negated inner predicate. Require $b$ as a common component of every reply, imposed by equality.

For each challenge tape $x$, the other component must name a natural number giving one of two certificates.

* From a specified position onward $x$ consists only of ones.
* A specified finite prefix of $x$ decodes enough entries of a proposed path to exhibit a tree failure within a specified finite check.

For each fixed certificate the condition is closed, uniformly effectively, as a relation on $z,b,x$. Code the certificate index in unary with a terminating zero. Require termination, and prohibit every incompatible finite certificate by its open failure condition on the corresponding clopen index piece. This is an effective countable intersection of open conditions. Apply the requirement to both replies.

A path through the tree yields a challenge admitting no certificate. Conversely when the tree is well founded the closed certificate domains cover $C$. The least valid index gives a Borel reply. It is even a pointwise limit of continuous replies. For fixed $z,b$, approximate each closed domain from above by decreasing clopen neighborhoods. At step $k$ take the first of the first $k$ indices whose current neighborhood contains $x$, with a default if none does. This is continuous into the unary codes and stabilizes at each $x$, because each of the finitely many earlier wrong indices eventually fails. Keep the common component $b$ constant. This proves both lower bounds.

## Arbitrary replies

The upper bound follows by guessing a set of reals coding the graph of the function. Being total and single-valued and satisfying the displayed constraints are second-order conditions in this graph.

Conversely start with a formula $\exists Z\,\varphi(z,Z)$ where $Z$ is a set of reals. Several such predicates can be combined by tags. Use full second-order arithmetic for $\varphi$. Put its finitely many number and set quantifiers in prenex order. It is convenient to use a language with number arithmetic, number membership in set variables and $Z$ applied to set variables. Eliminate set equality by extensionality. If a derived set is used as an argument, first bind its graph and require its defining equivalence. Thus the final quantifier-free matrix needs only finite number operations, bit queries and the proposed truth values of finitely many $Z$-queries.

Use the position of the first zero of a tape to code an integer. Replace every number quantifier by a set quantifier over codes for numbers, with an implication for a universal quantifier and a conjunction for an existential one. Integer validity is open and its failure is closed. The extended matrix uses the obvious truth value at the first invalid move, true for an invalid universal move and false for an invalid existential move. Equivalently use a finite disjunction over the first invalid move and the case when all moves are valid. This finite Boolean combination of open and closed validity conditions and clopen computations on valid codes is effectively a countable intersection of open sets. Indeed the finite computations on valid codes give open sets of accepting and rejecting transcripts, and a closed condition on Cantor space is an effective intersection of open neighborhoods here.

Pack the finitely many universal move tapes into the challenge $x$. The reply supplies all existential move tapes and proposed bits for every occurrence of $Z$, including queries on parameters. Enforce the following tests on every pair of challenges.

1. Whenever their universal moves preceding an existential position agree, their existential tapes at that position agree.
2. Whenever any two arguments to $Z$ agree, the proposed answers agree, within one reply and across replies.
3. The matrix holds on each challenge with its own reply.

Tape equality is closed. An implication from equality to equality is a union of an open and a closed condition and hence an effective countable intersection of open sets. The same holds for matching proposed bits. One may impose consistency even after an invalid move, since total strategies and predicates can be extended to those histories. Dummy inputs handle a missing universal block.

If the sentence is true, fix $Z$ and choose existential strategies by ordinary choice along the finite prefix of quantifiers. Their answers and the actual predicate values supply $s$. Conversely the first test makes the existential moves functions of precisely the available universal history. The second gives one well-defined predicate on all queried arguments, extended arbitrarily elsewhere. The third says those strategies win the finite quantifier evaluation. This proves the original sentence.

These reductions explain the increase in strength. An unrestricted reply need not have a real code. No measurability or effective selection of such a reply is assumed. [Probability consequences](ThirdOrder.md) gives measurable examples at full strength.

## Exact tests and almost-everywhere tests

Use fair coin probability on $C$ and its completion. Keep the very same $P$. Two changes to the rules have quite different consequences.

1. With the requirement at **every pair**, the full $\Sigma^2_1$ result persists even if replies must vanish off a fixed effectively closed set $D$ of Hausdorff dimension zero and fair measure zero. In particular they are measurable for the completion, have the Baire property and are locally constant on a dense open set of full measure.
2. With the requirement at **almost every pair** for product probability, existence of a completed-measurable reply is exactly lightface analytic. The same class results if only continuous replies are allowed.

In the first assertion take $D$ to be the tapes zero off the positive cube positions. Its cover at depth $j^3$ consists of $2^j$ cylinders of diameter $3^{-j^3}$ and total probability $2^{j-j^3}$. It has empty interior. Projection onto the cube positions restricts to a homeomorphism $D\to C$. In the universal list of pair conditions impose the old constraint only when both arguments belong to $D$, projecting these two arguments and leaving the replies unchanged. The guard preserves the required form because its failure is effectively open. Restricting a solution to $D$ and extending one by zero give both implications. The upper bound writes the support restriction as a second-order condition on the graph. Every subset of $D$ is null for the completion and nowhere dense, proving the regularity assertions.

The reduction respects **every finite alternation** in [Alternation](Alternation.md). Restriction onto the embedded copy is surjective for each function separately, and the guarded test ignores all values off the copy, including when the test is negated. Thus the probability of full third-order truth is unchanged even if every quantified function must vanish everywhere on the same fixed open set of full measure. This statement concerns actual representatives. Passing to equivalence classes would discard the information used in the proof.

For the second assertion a completed-measurable map has an almost-everywhere representation by a sequence of finite clopen tables. Indeed every measurable set can be approximated in measure by finite unions of cylinders. The sets admitting such approximation contain the cylinders, are closed under complement and countable unions by truncation, and include null modifications. At step $j$ approximate the first $j$ bit sets with total error below $2^{-j}$ and pad by zeros. The union of the errors after stage $m$ has measure tending to zero. The tables therefore converge to the map almost everywhere. Conversely, given tables converging almost everywhere, take the limit there and zero at the remaining points. This is Borel. Changing a map on a null set affects pairs only on two null strips.

A single real codes the sequence of tables. For given tables and inputs, convergence of both replies and satisfaction of every open requirement by their limits is arithmetic. Each bit must stabilize and each required box must be witnessed by a finite stabilized prefix. The assertion that this arithmetic set of pairs has measure one is arithmetic in the tables and parameter. To see this, start with clopen tests, convert number quantifiers into countable unions and complements, and evaluate union masses by increasing limits of finite subunions. Finite Boolean combinations at the preceding depth can be handled together by distributing finite intersections over unions and taking complements, or by inclusion and exclusion. Each of the fixed finitely many depths costs only finitely many number quantifiers. Hence existence of such tables is analytic. For continuous replies use a single continuous code and the same measure argument.

Finally the constant-path constraint of the continuous case gives the lower bound in both versions. Almost-everywhere pairwise equality makes every bit constant almost surely, since a bit of frequency $p$ disagrees on a set of product mass $2p(1-p)$. The resulting constant tape must satisfy all the path requirements, and every valid path gives a continuous constant solution. Thus the distinction between the two tests persists even though every reply used for the first lower bound agrees almost everywhere with a continuous one.
