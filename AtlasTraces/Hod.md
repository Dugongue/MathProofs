# A game for bounded heights of generic direct limits

## Scope

[Steel, *Mouse pairs and Suslin cardinals*, Conjecture 0.7.2](https://math.berkeley.edu/~steel/papers/mousepairs.suslina.pdf) asks whether $\mathrm{AD}^++\mathrm{NLE}$ implies hod pair capturing. Capturing means definability with parameters over $(HC,\in,\Sigma)$ for a least branch hod pair, for each Suslin and co-Suslin set of reals. We address one obstruction in [Sargsyan, *Generic Generators*, Definitions 2.1, 5.1 and 6.1](https://arxiv.org/pdf/2307.00109). We use the stronger setting of that approach where appropriate. We do not deduce capturing.

The result below replaces ordinal boundedness by a game in which the generator can change at every finite stage. Failure of boundedness gives a single strategy for producing apparent infinite descents against arbitrary real challenges, even while meeting dense sets and recording longer strategy fragments. The resulting plays occur on a club of countable sets of reals. This isolates a simultaneous realization problem.

## The forcing and the observations

Work in a ground universe $V$ satisfying $\mathrm{ZF}+\mathrm{DC}$, write $\mathbb R=\omega^\omega$, and let $\Theta$ be the least nonzero ordinal not surjected onto by $\mathbb R$. Take $Q=\operatorname{Coll}(\omega_1,\mathbb R)$ in the convention of Sargsyan, consisting of countable sequences of reals ordered by end extension. Conditions have real codes. Countable closure and dependent choice ensure that no reals are added. Indeed one may successively decide each digit and take the union.

Fix a name for a set $\mathcal D$ of objects $D$ equipped with ordinal heights $h(D)$. In the application take the generic generators of a fixed type for a fixed ground pointclass $\Delta$, with heights the ordinal heights of their well-founded direct limits. The target is

$$
 \exists\gamma<\Theta^V\quad
 1_Q\Vdash\forall D\in\mathcal D\quad h(D)\le\gamma. \tag{B}
$$

For the application the family is defined from ground parameters. Then the same bound in one generic extension suffices. Indeed two conditions can be made compatible by coordinatewise permutations of the reals in the common domain. These automorphisms preserve all ground parameters.

Fix any observation rule in the extension, given by a name. For an object $D$, a nonempty finite descending tuple $\vec\xi$ below $h(D)$ and a real challenge $x$, the rule specifies a nonempty set $O(D,\vec\xi,x)$ of allowable real reports. The rule may be multivalued. All forcing statements below use this one rule.

## A game in the ground universe

At round $n$, starting with $p_{-1}=1_Q$, the challenger plays a condition $q_n\le p_{n-1}$ and a real $x_n$. At the first round $q_0$ must be $1_Q$. The respondent plays $p_n\le q_n$ and a real $y_n$. A response is legal if

$$
 p_n\Vdash\exists D\in\mathcal D\ \exists(\xi_0,\ldots,\xi_n)\quad h(D)>\xi_0>\cdots>\xi_n\ \land
 \quad\bigwedge_{i\le n}
 y_i\in O(D,(\xi_0,\ldots,\xi_i),x_i).
$$

Here the notation for the ordinal quantifiers means that there exists a tuple satisfying the indicated inequalities. All the reports in a finite play must be justified together, but the next response may use completely different witnesses. The respondent wins by playing legally forever.

**Theorem.** Condition (B) holds if and only if there exists an observation rule for which the challenger has a winning strategy. More precisely, for any winning challenger strategy the rank of its tree of legal responses is a valid bound below $\Theta^V$. Assuming also $\mathrm{AD}_{\mathbb R}$, if (B) fails then for every rule the respondent has a winning strategy.

**Proof.** Fix a challenger strategy and let $T$ be the tree of finite legal responses to it, including the empty sequence. If the strategy wins, $T$ is well-founded by dependent choice. Let $r(s)$ be the usual rank, taking the supremum of child ranks plus one, with the addition inside the supremum. The nodes are real coded. Every ordinal at most the root rank occurs as a rank, by taking a node of least rank at least that ordinal. Hence $r(\varnothing)<\Theta^V$.

For each nonempty node $s$ ending in condition $p$, and any ordinal $\alpha$, consider the assertion that $p$ forces a witnessing tuple ending in $\check\alpha$. If true then $r(s)\ge\alpha$. To see this, induct on $\alpha$. After the prescribed challenger move the assertion still holds. For every $\beta<\alpha$ append $\beta$ to the tuple. An allowable report exists, and some stronger condition forces a particular ground real as a report for some such extended witness. This uses that no reals are added, and does not require choosing names for a family of generators. The corresponding child has rank at least $\beta$ by induction. This proves the assertion.

At the root the challenger chooses only the first real. Thus if some condition forces a height greater than $\alpha$, the respondent can strengthen it to report on the singleton tuple $(\alpha)$. The resulting child has rank at least $\alpha$. Thus the root rank bounds every possible height.

Conversely, given a bound $\gamma>0$, fix in $V$ a surjection $e : \mathbb R\to\gamma$. Require each report $y$ to satisfy $e(y)=\xi_n$ for the last ordinal. Then even with changing witnesses the reported ordinals would have to descend forever. Any legal challenger strategy wins. When $\gamma=0$ there is no legal first response.

In fact the least attainable winning root rank over all rules equals the least uniform bound when it exists. Use the rule above with the least bound. Every nonempty node reporting last ordinal $\alpha$ has rank at most $\alpha$ by induction, because all subsequent reports must decrease it. This gives the matching upper bound at the root, including the empty case.

Finally the game is open for the challenger. For games on reals the selection of winning moves needs care without choice. For the last assertion of the theorem we assume additionally $\mathrm{AD}_{\mathbb R}$, as in the generic generator setting. This gives the desired respondent strategy by determinacy. The rank implication and equivalence need only the stated ground assumptions. $\square$

## Simultaneous tests on a club

Assume $\mathrm{AD}_{\mathbb R}$ in addition, and suppose (B) fails. Fix any observation rule and any ground family $(U_x:x\in\mathbb R)$ of dense subsets of $Q$. For a club of countable $X\subseteq\mathbb R$ there is a play whose challenge reals enumerate $X$, whose response reals and condition codes lie in $X$, and whose union condition $p_*$ has range exactly $X$. The play visits every $U_x$ for $x\in X$. Below $p_*$ every finite list of reports is jointly realizable.

Indeed fix the winning respondent strategy. Include among closure functions on $X$ its responses on finite coded histories, coding and decoding finite tuples, extracting every coordinate of a coded condition, and a function sending $(p,x)$ to a coded extension in $U_x$ containing $x$ in its range. For the last function first append $x$, then use real uniformization, which follows from $\mathrm{AD}_{\mathbb R}$ by the one-challenge game. Include a code for the empty condition. Closure under these countably many finitary functions defines a club by iterating closure and taking increasing unions. Enumerate $X$ with repetitions after the first move, using the extension function at each subsequent move. The strategy stays inside $X$. Taking the union preserves all finite forcing assertions.

In particular one can include the dense sets requiring the domain to exceed the ordinal coded by $x$ when $x$ codes a countable ordinal. Including the function computing a code of a condition's length among the closure functions gives

$$
 \operatorname{dom}(p_*)=\sup\{\alpha : \exists x\in X\ (x\text{ codes }\alpha)\}.
$$

Here the set on the right consists of the countable ordinals coded in $X$. The club can be further restricted by any prescribed countable list of closure functions.

## Application to strategy fragments

Suppose $\Delta$ is Wadge downward closed and proper in $\mathcal P(\mathbb R)^V$. Choose $A\notin\Delta$. By the Wadge lemma every $B\in\Delta$ continuously reduces to the complement of $A$, since $A$ cannot reduce to $B$. Hence a single real can specify any such $B$ relative to the fixed parameter $A$. No simultaneous selection of reductions is required.

For a challenge coding $\alpha<\omega_1$ require as one field of the report a continuous reduction coding

$$
 \operatorname{Code}(\Sigma_{P|\alpha}\restriction HC^V)
$$

relative to that parameter for $D=(P,\Sigma)$. This field exists by Definition 2.1. Ignore invalid codes. The real code and parameter determine an actual ground set. Consequently if boundedness fails the club conclusion holds with the prescribed strategy fragments fixed simultaneously at every finite stage. One can ask for additional real-valued data in the same report, including countably many fields when jointly available. One must include information about the descending tuple to get a useful obstruction.

Here is one precise sufficient criterion. Suppose in the extension there are maps $\ell_D$ from subsets of $\mathbb R$ onto $h(D)$, specified together by a name. Require in addition a real $z_i$ with $\ell_D(z_i)=\xi_i$. If for club many $X$ every play as above has some extension of its union condition forcing the existence of a single well-founded strict relation on the reported labels realizing all comparisons $z_{i+1}<z_i$, then (B) holds. Indeed failure would give a play in the intersection of the two clubs and an infinite descent in that relation. It suffices to realize the comparisons in any well-founded system, even one unrelated to the original generators. Conversely under (B) one may take the common surjection $e$ restricted to values below each height, and the common relation is induced by $e$.

The hard direction for a natural labelling is to obtain this well-founded simultaneous realization from local comparison. Agreement of isolated fragments or separate finite realizations does not imply it. The game gives a necessary pattern for unboundedness and a test for excluding it. It does not establish that test for the actual iteration systems, direct limit independence, or the passage from the stronger generic generator hypotheses to $\mathrm{AD}^++\mathrm{NLE}$ alone.
