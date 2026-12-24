# Whole-word choices in products of graphs

Two results concern replacing requirements on entire words by ordinary Shannon capacity of a fixed graph. The first allows a tree with arbitrary graph leaves, disjoint unions, joins and strong products. There is a finite-length comparison of entire graphs after adjoining an explicit common factor. The second asks when separate observers may be replaced by one observer. For two observers we obtain an exact criterion in terms of one-letter local response distributions.

All graphs are finite, simple and nonempty. Write $`G^n`$ for strong power, with $`G^0=K_1`$. Two vertices are distinguished if distinct and nonadjacent. A product distinguishes a pair exactly when some factor does. A code is a set of pairwise distinguished vertices. Write $`U\preceq V`$ when there is a map from $`U`$ to $`V`$ preserving distinctions. This relation preserves inequalities of independence numbers, is compatible with products, and implies $`\Theta(U)\le\Theta(V)`$ for ordinary Shannon capacity

```math
\Theta(G)=\lim_n\alpha(G^n)^{1/n}=\sup_{n\ge1}\alpha(G^n)^{1/n}.
```

The limit follows from concatenation. Use logarithms to base two.

## A finite comparison for expression trees

Form a graph $`T`$ by a finite rooted expression tree. Its leaves are arbitrary graphs $`G_l`$, with distinct indices for separate occurrences. At an internal node take a strong product, a disjoint union, or a join of the children. A join puts all edges between different children. Each vertex of $`T`$ selects one child at each reached union or join, all children at a reached product, and a vertex at each reached leaf.

Given a word of length $`n`$, write $`S_v\subseteq[n]`$ for the positions reaching node $`v`$. Call a code consistent if at every join node $`v`$, any two codewords with the same $`S_v`$ make identical child choices throughout $`S_v`$. Thus a choice at a join may depend on its entire set of active positions. Separate joins in a product may have incomparable sets of active positions.

The count vector $`c`$ records $`c_v=|S_v|`$ for all nodes. It has root count $`n`$. At products each child inherits the parent count, and at unions and joins child counts sum to the parent count. These rules suffice for feasibility by assigning sets from the root down. Let $`T(c)`$ be the subgraph induced by all words of count vector $`c`$. Set

```math
P(c)=\boxtimes_l G_l^{c_l},\qquad
s(c)=\prod_{v\ {\rm union}}\binom{c_v}{(c_w)_{w\ {\rm child\ of}\ v}},\qquad
H(c)=E_{s(c)}\boxtimes P(c),
```

where $`E_b`$ denotes the edgeless graph on $`b`$ vertices. A zero count gives multinomial factor one.

**Theorem 1.** For $`n\ge1`$ and integer $`k\ge n`$,

```math
H(c)\preceq T(c),\qquad
T(c)[H(kc)]\preceq H((k+1)c).
\tag{1}
```

Here $`X[Y]`$ denotes the lexicographic product, replacing each vertex of $`X`$ by a copy of $`Y`$ and putting all edges between copies corresponding to adjacent vertices. The first map identifies an induced copy in which all codes are consistent. The largest consistent code of count vector $`c`$ has size exactly $`s(c)\alpha(P(c))`$. With a further arbitrary side graph $`B`$ used once for the whole word, this size becomes $`s(c)\alpha(P(c)\boxtimes B)`$ and both maps in (1) continue to hold after taking the product with $`B`$ on each side.

**Proof.** Given the active sets, use their natural increasing orders to assign prescribed child counts at joins by consecutive intervals. At unions allow all assignments of those counts. Thus there are $`s(c)`$ patterns, independently indexed by the respective assignments in local order. Two different patterns have a first different union in an order listing parents before children. The active positions there coincide, so some position selects different union branches. This distinguishes the words in $`T^n`$ regardless of the leaf choices. Within one pattern the distinctions are exactly those of $`P(c)`$. This proves the first claim. In any consistent code, recording the union assignments in local order fixes the whole pattern by induction. Each fixed pattern supplies at most the stated product independence number, proving optimality also with the side graph.

For the second map route a word of $`T(c)`$ to one partial array at each union and each leaf. The array has the original positions, with blanks outside $`S_v`$. At unions record child names and at leaves record graph vertices. Omit nodes of count zero. A distinction in $`T(c)`$ survives at some common occupied position in one array. Indeed descend at a distinguishing coordinate through a distinguishing product factor or through a common chosen child until reaching different union branches or a leaf. Different branches of a join cannot give a distinction.

Pad each retained array with blanks to $`(k+1)c_v`$ slots, possible since $`k\ge n`$. There are $`kc_v`$ blanks. Identify a vertex of $`H(kc)`$ with one ordinary full assignment of the child counts $`kc_w`$ at each union and a list of $`kc_l`$ graph letters at each leaf. Fill the blanks of each array in order using precisely this data. The full arrays identify a vertex of $`H((k+1)c)`$. A distinction in the first factor survives the filling. If the first words coincide then all blank positions agree, so any distinction in the second factor survives too. These are exactly the two cases required by the lexicographic product. We do not assert the same map for a strong product of the two factors, where the first words can be different and confusable. This proves (1). The filling method is related to [Ganz, Section 8.1](https://hexagonmath.org/pdf/2612.03090v1#page=29).

In particular for arbitrary $`B`$ and $`k\ge n`$ we have the finite comparison

```math
\alpha(T(c)\boxtimes B)\,s(kc)\alpha(P(c)^k)
\le s((k+1)c)\alpha(P(c)^{k+1}\boxtimes B).
\tag{2}
```

Indeed use a code in $`T(c)\boxtimes B`$ as outer words and the same code from $`H(kc)`$ in each fiber of the lexicographic product. Distinct outer codewords have a distinction already, either in $`T(c)`$ or in $`B`$.

### Exact removal at the level of the rate

For a nonnegative real leaf vector $`p`$ denote by $`\Phi(p)`$ the continuous homogeneous extension of

```math
\Phi(c)=\log\Theta(P(c))
```

from integer leaf counts. To justify the extension, taking a power scales log capacity by the exponent. Adding one factor increases log capacity by at most the log of its order, by grouping a code in each power according to its word in that factor. Monotonicity follows by fixing the added factor. Comparing two count vectors through their coordinatewise minimum gives a Lipschitz bound. Clear denominators and extend by continuity. If integer leaf counts $`c(n)`$ satisfy $`c(n)/n\to p`$, then

```math
\lim_n n^{-1}\log\alpha(P(c(n)))=\Phi(p).
\tag{3}
```

Indeed log independence obeys the same Lipschitz bound. Compare with counts $`\lfloor n/d\rfloor a`$ for a rational approximation $`a/d`$ of $`p`$, use the definition of capacity for $`P(a)`$, and let the approximation error tend to zero.

For a real node vector $`p`$ satisfying the tree count rules define

```math
J(p)=\sum_{v\ {\rm union},\ p_v>0} p_v H((p_w/p_v)_{w\ {\rm child\ of}\ v}),
```

with $`H`$ the entropy of a probability distribution. In (2) take $`B=K_1`$. For each fixed integer vector $`c`$, the infimum over $`k\ge n`$ of the right side divided by $`s(kc)\alpha(P(c)^k)`$ is at most $`2^{J(c)}\Theta(P(c))`$. Indeed take geometric means over consecutive $`k`$ starting at $`n`$. The products telescope and the asserted bound follows from the definition of capacity and the multinomial estimate $`\lim_h h^{-1}\log s(hc)=J(c)`$. We have proved

```math
s(c)\alpha(P(c))\le\alpha(T(c))\le 2^{J(c)}\Theta(P(c)).
\tag{4}
```

Let $`D_n`$ be the largest consistent code in $`T^n`$. Then

```math
\lim_n n^{-1}\log D_n=\log\Theta(T)
=\max_{p : \,p_{\rm root}=1}\{J(p)+\Phi(p)\},
\tag{5}
```

where the maximum is over real nonnegative node frequencies satisfying the count rules, and $`\Phi`$ uses their leaf entries. For the upper bound partition by the polynomially many count vectors and apply (4). For the lower bound approach any feasible frequencies by integer counts divided by $`n`$, rounding child counts successively at each split. Use the lower bound in (4), which is attained by consistent codes, together with (3) and $`\log s(c)=J(c)+O(\log(n+1))`$ by the multinomial formula. Compactness and continuity give the maximum. An arbitrary fixed graph used once per coordinate can be included by a product at the root.

The argument also compares the two maxima uniformly for some varying auxiliary graphs. Write $`\kappa_f(B)`$ for minimum total weight of a nonnegative cover by cliques giving every vertex weight at least one. Since a code restricted to any clique of the side graph projects injectively to a code in the other factor, $`\alpha(U\boxtimes B)\le\alpha(U)\kappa_f(B)`$. Therefore for any sequence with $`\log(\kappa_f(B_n)/\alpha(B_n))=o(n)`$ the log ratio of unrestricted to consistent maxima on $`T^n\boxtimes B_n`$ is $`o(n)`$. Indeed use this clique bound above and the product of a consistent code and a maximum side code below, then apply (5).

## When separate observers attain the ordinary capacity

Take a finite set $`X`$ of joint questions $`x=(x_1,\ldots,x_m)`$. Each has a nonempty set $`A_x`$ of accepted joint answers $`a=(a_1,\ldots,a_m)`$, from fixed finite answer alphabets. Give each accepted record $`(x,a)`$ an arbitrary nonempty graph $`G_{x,a}`$. Form the ordinary graph

```math
T=\bigsqcup_{x\in X}\ \bigvee_{a\in A_x} G_{x,a}.
```

A decentralized code in $`T^n`$ requires for each observer $`i`$ that the entire answer word $`a_i^n`$ be a function of the entire question word $`x_i^n`$ on the code. Write $`R`$ for its optimal limiting bit rate. Concatenation gives existence. By (5) the unrestricted bit rate is

```math
C=\max_p\{H(p_X)+\Phi(p)\},
\tag{6}
```

where $`p`$ ranges over probability distributions on accepted records and $`\Phi`$ is the mixed log capacity of their graphs.

A distribution is local if it is obtained by drawing $`x`$ from $`p_X`$ and independently drawing a tuple of response functions $`f_i`$ from some joint distribution, then using $`a_i=f_i(x_i)`$. For a bipartition of observers, locality across that cut allows each of the two groups to pool questions within the group and give all its answers jointly.

**Theorem 2.**

* A local maximizer in (6) implies $`R=C`$ for any number of observers.
* If $`R=C`$, some single maximizer is local across every bipartition. For two observers this gives a necessary and sufficient condition.
* If $`G_{x,a}`$ depends only on $`x`$, equality holds for any number of observers exactly when there are deterministic one-letter responses satisfying every question in $`X`$.

### Sufficiency

Fix a local maximizer. Assign the tuples of response functions to positions in proportions approaching their probabilities. In each group of positions assigned the same tuple use every question word of a specified type approaching $`p_X`$, supported on its support. Every positive-weight tuple accepts every question in that support since $`p`$ is supported on accepted records. We obtain $`2^{nH(p_X)+o(n)}`$ different joint question words and a common record type approaching $`p`$. Different joint question words are distinguished automatically and each can carry an independent payload code of rate approaching $`\Phi(p)`$ by (3). The scheduled functions satisfy the decentralized requirements, proving sufficiency.

### What equality forces

Suppose $`R=C`$. From an optimal decentralized code retain a largest class of one record type $`p_n`$. This loses at most a polynomial factor. Take a subsequence on which $`p_n\to p`$. Each joint question word fixes all answers, and hence supports at most $`2^{n\Phi(p_n)}`$ codewords. The number of possible joint question words of that type is at most $`2^{nH((p_n)_X)}`$. By (6), equality of the limiting rates forces $`p`$ to maximize (6), and the retained class has at least $`2^{nH((p_n)_X)-o(n)}`$ distinct joint question words.

Every maximizer has strictly positive joint question marginal on $`X`$. Otherwise mix a mass $`\epsilon`$ at one record of a missing question. The entropy gain is $`\epsilon\log(1/\epsilon)+O(\epsilon)`$ and the change of $`\Phi`$ is $`O(\epsilon)`$ by the Lipschitz bound.

Set $`\mu=p_X`$. Extend the deterministic responses of the code arbitrarily on unused inputs. Under independent draws from $`\mu`$ across positions these responses therefore realize exact joint record type $`p_n`$ with probability at least

```math
2^{-nD((p_n)_X\Vert\mu)-o(n)}=2^{-o(n)}
\tag{7}
```

along the subsequence. Here $`D`$ denotes relative entropy, and the bound follows by multiplying the number of retained question words by the probability of one such word.

Fix any bipartition. If $`p`$ is outside the convex hull of deterministic two-group response laws at $`\mu`$, strict separation in a finite-dimensional real vector space supplies a payoff in $`[0,1]`$ on question-answer records whose expectation under $`p`$ exceeds the best one-round two-group expected payoff by a positive constant. Use the whole answer alphabet in the separation, assigning mass zero to rejected records under $`p`$. For large $`n`$ the same strict gap, reduced by half, holds at $`p_n`$. This contradicts (7) by the two-player concentration result below. The argument works for the same $`p`$ on every cut.

Finally suppose the graph depends only on $`x`$. A deterministic one-letter strategy accepting all questions gives a local maximizer since $`\Phi`$ only sees the question marginal. Conversely (7) gives a subexponentially likely all-win event for the fixed game with question law $`\mu`$. For $`m\ge2`$ the [exponential parallel repetition theorem for finite multiplayer games](https://arxiv.org/abs/2612.19512) implies one-round value one. Full support gives deterministic responses accepting every question. With one observer this already follows from nonempty answer sets.

### Concentration for real payoffs

We justify the payoff version used above from [Rao, Theorem 7](https://homes.cs.washington.edu/~anuprao/pubs/parrep.pdf#page=6), which bounds exponentially the probability of exceeding the one-round value of a finite two-player predicate game by any fixed positive margin in the fraction of wins. The two players' questions may be correlated within each round.

Let $`u(x,a)\in[0,1]`$ be a fixed payoff, $`v`$ its optimal one-round expected value and $`\delta>0`$ a feasible excess. For each record choose a binary $`N`$ by $`N`$ matrix whose sum on every rectangle $`I\times J`$ differs from $`u(x,a)|I||J|`$ by at most $`\eta N^2`$. Such matrices exist for sufficiently large $`N`$. Independent Bernoulli entries of that mean have probability at most $`2\exp(-2\eta^2 N^2)`$ of violating the bound on any fixed nonempty rectangle by the bounded-sum tail inequality, and there are at most $`4^N`$ rectangles per matrix.

Augment the two questions by independent uniform private indices from $`[N]`$. The predicate is the indicated matrix entry. For fixed questions, every pair of deterministic local responses partitions the index square into at most $`b`$ rectangles, where $`b`$ is the joint answer alphabet size. Its mean score differs by at most $`b\eta`$ from the corresponding payoff with those private random indices. The latter randomization cannot increase the one-round optimum, so the augmented predicate value is at most $`v+b\eta`$.

In repeated play let the players ignore the new indices. Conditional on the original questions and responses the new win indicators are independent and their means differ from the respective payoffs by at most $`\eta`$. Take $`(b+1)\eta<\delta/4`$. Wherever the old mean payoff is at least $`v+\delta`$, the new win fraction exceeds the new optimum by $`\delta/2`$ with conditional probability at least one half for all sufficiently large lengths, by the variance bound. Rao's theorem thus gives an exponential upper bound on the probability of the original payoff event. This proves the required concentration.

The criteria apply to unrestricted powers of a fixed graph once their hypotheses hold. They do not eliminate arbitrary distributed response constraints. In particular when all payloads are singletons, (6) equals $`\log |X|`$, so this particular replacement cannot realize a noncomputable game rate.

## Any number of observers on a Cartesian question set

If $`X=\prod_i X_i`$ then the local-maximizer condition of Theorem 2 is necessary and sufficient for every number of observers and arbitrary graph payloads. This case has a direct proof. The optimizing question law need not be a product distribution.

By the separation argument after (7), it suffices to prove the following concentration assertion. For any law $`\mu`$ positive on this Cartesian set, any payoff $`u(x,a)\in[0,1]`$ with classical one-round value $`v`$, and any fixed $`\delta>0`$, the probability of mean payoff at least $`v+\delta`$ in $`n`$ independent rounds is exponentially small for all deterministic local strategies on words.

Choose a positive product law $`\nu=\prod_i\nu_i`$ and a fixed $`\beta\in(0,1)`$ small enough to write $`\mu=\beta\nu+(1-\beta)\sigma`$ with $`\sigma`$ a probability law. Independently at each coordinate declare it active with probability $`\beta`$. Give active positions independent questions of law $`\nu`$, and draw the remaining joint questions independently from $`\sigma`$. Write $`w(x,a)=(u(x,a)-v-\delta/2)\mu(x)/\nu(x)+v+\delta/2`$, which is bounded in absolute value by a constant $`L\ge1`$.

Fix all the original questions, so the answers are fixed as well. The active indicators are conditionally independent with probabilities $`\beta\nu(x)/\mu(x)`$ at their respective questions. Thus the conditional expectation of the sum over active positions of $`w-v-\delta/2`$ is

```math
\beta\sum_{j=1}^n (u(x_j,a_j)-v-\delta/2),
```

where $`x_j,a_j`$ here denote the joint record in round $`j`$. On the event in question this is at least $`\beta n\delta/2`$. The conditional variance is $`O(n)`$, so for all sufficiently large $`n`$ the sum is positive with conditional probability at least one half. It suffices to bound the unconditional probability $`p`$ of positivity exponentially.

Condition on the common data consisting of the active set and all inactive questions. For each player draw $`K`$ independent copies of the active questions of that player, independently across players, and insert the frozen inactive coordinates in their original positions. Here $`K`$ is a fixed integer to be chosen. Every tuple of one copy per player gives a joint play. The probability that **all** $`K^m`$ tuples satisfy positivity is at least $`p^{K^m}`$. Indeed, with common data fixed, start with a single tuple. Replacing one player's word by $`K`$ copies and demanding success on all new tuples raises the conditional success probability to at least its $`K`$th power by conditioning on the other words and using Jensen's inequality. Repeat for each player and then average over the common data by Jensen again.

At an active position let $`\widehat\nu_i`$ be the empirical distribution of player $`i`$'s $`K`$ questions there. The uniform average of $`w`$ at that position over the tuples is the payoff of randomized local responses at input law $`\prod_i\widehat\nu_i`$. Indeed, for each question in its support the player chooses uniformly among its indices carrying that question and uses the corresponding answer. All answers are already fixed on each sampled word. Extend the responses arbitrarily at missing questions. Thus this average is at most

```math
v+L\sum_i\|\widehat\nu_i-\nu_i\|_1.
```

This follows by telescoping the product laws, since under $`\nu`$ the optimal expected payoff for $`w`$ equals $`v`$. The expected error term is at most $`L\sum_i |X_i|/\sqrt K`$ by the variance bound for empirical frequencies. Choose $`K`$ making this less than $`\delta/4`$.

The errors depend only on the sampled questions at the given position. Conditional on the common data they are independent across active positions and uniformly bounded. The probability their average exceeds $`\delta/2`$ is exponentially small in the number of active positions by the bounded-sum tail inequality. Except with probability exponentially small in $`n`$ there are at least $`\beta n/2`$ active positions. Success of all tuples would require their mean active payoff averaged over all tuples to exceed $`v+\delta/2`$, forcing the stated error event. Hence $`p^{K^m}`$ is exponentially small in $`n`$ and the same holds for $`p`$. This proves concentration and the criterion.
