# A strict intermediate degree with an exact rank filtration

Fix **any** ordinal $\alpha$. Put $\kappa=\beth_\alpha$, $M=H_{\kappa^+}$ and $D_\alpha=\operatorname{Th}(M,\in)$ as in [Stages](Stages.md). The following games are set-sized. A round consists of I choosing $a$ and II answering $b$. Each move supplies a natural number and an element of $M$. Additional finite fields can be supplied in successive rounds with unused moves ignored. The referee tests the finite history at the beginning and after each round. Acceptance wins for I. An infinite play without acceptance wins for II.

Use integer syntax for primitive recursive finite-history tests with number fields, equality and membership on the finitely supplied objects, and the ability to use the integer fields also as finite ordinals. Malformed indices never accept. This convention gives a uniform first-order test for an accepting history in $M$ by a finite calculation record. No arbitrary constants from $M$ occur in the game index. Moves have the discrete topology. These are reachability games with unrestricted strategies.

Let $W$ be the set of winning indices for I. Write $r(e)$ for the winning rank and use $\infty$ for a loss. Define

$$
\Gamma=\sup_{e\in W}(r(e)+1),\qquad
A_\beta=\{e:r(e)\le\beta\}\quad(\beta<\Gamma).
$$

**Theorem.**

* $D_\alpha<_T W<_T D_{\alpha+1}$. In fact $W$ exceeds the uniform integer theory with all first-order truth recursions along parameter-definable well-founded relations on $M$ made available as described below.
* $\Gamma$ has cofinality $\omega$, is below $|M|^+$ and strictly exceeds the heights of all those relations.
* For every external ordinal $\beta<\Gamma$,
  $$
  A_\beta<_T W,\qquad W\setminus A_\beta\equiv_T W.
  $$
* The sets of integers with uniform open games for **both** answers are exactly $\bigcup_{\beta<\Gamma}\{B:B\le_T A_\beta\}$. This union is closed under the ordinary jump and has no greatest degree.

## Ranks and finite verification

Mark accepted positions at rank zero. At every subsequent ordinal mark positions from which some move forces every reply to a previously marked position. Use the least such stage as rank. This stabilizes by cardinality. Outside, II can stay outside. Inside, I can make ranks strictly decrease to acceptance. At an unaccepted winning position $p$ the precise formula is

$$
r(p)=\min_a\sup_b(r(pab)+1).
$$

Any losing reply contributes infinity. For each winning index follow a rank-minimizing strategy. Its well-founded tree has size at most $|M|$, so its height is below $|M|^+$ by induction and the cardinal bound on unions. This also bounds the supremum over the countably many indices. Prepending one ignored round adds exactly one to any winning rank. Thus no maximum occurs and the cofinality is $\omega$.

An integer predicate has games for both answers if two uniform games on input $n$ win respectively for the predicate and its negation. Uniformity can be given by a single finite-history rule with an additional integer input. It is equivalent for winning purposes to an effective assignment of indices. To simulate a varying index, keep the virtual history, insert ignored rounds while a syntax interpreter evaluates its test step by step, and then request the next virtual moves if necessary. Each actual finite-history test can reconstruct the bounded simulation so far by primitive recursion. Each pause is finite. This preserves winners. It need not preserve ranks. When a rank bound is needed below we use the actual game with its fixed test.

Questions with games for both answers are closed under Boolean operations and quantification over numbers and $M$. Choose at a disjunction and challenge at a conjunction. Quantifiers are moves by the respective player. Put negations at atoms and use the specified polarity game there. Thus finite formulas, including variable input formulas with assignments, have evaluation games. The treatment of a variable formula just reads its finite syntax. This gives both games for $D_\alpha$. It also gives both games for any integer predicate arithmetic in a two-sided question, by verifying finite transcripts and using ordinary number quantifiers. In particular if $B$ has both games then $B'\le_T W$ and $B<_T W$ by the ordinary jump diagonal.

For the upper bound $M$ has size $2^\kappa$. The next structure in [Stages](Stages.md) contains $M$, all individual strategies and all individual plays, and recognizes the preceding stage. It therefore defines $W$ by existence of a winning strategy. It also defines $W'$, proving the strict upper bound.

## Comparing two games

There is a uniform open game $L(p,q)$ won by I just if $p$ wins and $r(p)\le r(q)$, with a loss of $q$ treated as infinity. I attacks in $p$ and defends in $q$. The order of moves per simulated round is

$$
a_p\ \text{by I},\quad a_q\ \text{by II},\quad
b_p\ \text{by II},\quad b_q\ \text{by I}.
$$

Insert ignored moves to maintain alternation. Acceptance in $p$ wins, including a tie. Earlier acceptance in $q$ enters a permanently rejecting state. Infinite play loses for I.

If $p$ wins with rank at most that of $q$, I minimizes in $p$. Its new rank $\zeta$ is strictly below the old rank of $q$. Whatever attack was chosen there, the last response can keep the new rank of $q$ at least $\zeta$. Indeed if all reply ranks were below $\zeta$, the supremum of their successors would be at most $\zeta$. This argument handles limit ranks, and a losing $q$ can stay losing. The rank in $p$ strictly decreases. Conversely if $q$ wins with smaller rank, II minimizes there and can keep the new rank of $p$ at least the old rank of $q$ by the same reasoning. If both lose, II prevents acceptance in $p$.

Choose an integer $q$ of least **realized** winning rank strictly above $\beta$. Write $e^+$ for the game with one dummy round prepended. Then

$$
e\in A_\beta\iff L(e^+,q)\text{ wins},\qquad
e\notin A_\beta\iff L(q,e)\text{ wins}.
$$

The first comparison is strict on the original ranks because of the added round. This supplies both games and proves $A_\beta<_T W$. The remainder is decidable in $W$ by the second comparison and the winning bit. Conversely let II choose whether to play $q$ or $e$ after an ignored first move, resetting the history for the selected game. The result wins exactly when $e$ wins and then its rank exceeds $\beta$. This is a many-one reduction to the remainder. For this last reduction **any** $q$ in the nonempty remainder suffices, so a reader of the remainder can find one by search without knowing $\beta$. The least realized rank choice in the two comparisons may be fixed separately for each $\beta$. No uniform notation for external ordinals is assumed.

## Exact exhaustion

If $B$ has games for both answers, make a game in which II names an integer, I chooses which answer to defend, and the corresponding fixed uniform game starts. This is winning. For each input the winning branch is forced, and its rank is bounded by the rank $\beta<\Gamma$ of the combined game. Hardwiring the input in that same rule preserves the entire tree. Thus $B$ reduces to $A_\beta$ by querying the positive branch. The converse follows from the two comparisons and closure under arithmetic. This proves the union assertion and the jump claim. In particular above every bounded approximation there is another bounded approximation computing its jump.

## Descent beyond every definable relation

A single winning game lets II choose syntax for a first-order domain and binary relation on it, together with any finite tuple of parameters from $M$. Use a finite sequence of moves for the tuple, with malformed syntax immediately rejected as a challenge. I can either verify ill-foundedness or demand a descending sequence from II, winning upon successfully challenging an illegal entry or step. Ill-foundedness is a formula over $M$, since a countable sequence of elements of $M$ belongs to $M$ by the bound $\aleph_0\cdot\kappa=\kappa$ on hereditary size. Use the finite evaluation games above for verification. On a well-founded relation the ill-foundedness option loses and the descent demand wins. On an ill-founded relation the first option wins.

On a well-founded instance a winning strategy cannot challenge a legal move. Its tree therefore contains the tree of finite legal descents with at least one round for each additional entry. Induction on the relation shows that the initial rank dominates the height, defined as the supremum of point ranks plus one inside the supremum. The one winning index thus bounds all such heights simultaneously, strictly below $\Gamma$.

For the stronger truth assertion, on each valid relation assign at each point the satisfaction table of $M$ with a predicate for earlier rows of this same recursion. Queries give the predecessor, formula and assignment. Outside the predecessor domain or on an invalid relation use zero. Take the aggregate predicate on finite tuples including relation syntax and parameters. It is an external relation on $M$, since all tuples have codes in $M$. Existence and uniqueness follow by well-founded recursion and finite syntax induction.

The integer theory of $M$ with this one aggregate predicate has games for both answers. For a row query require validity and the indicated domain and predecessor conditions before positive evaluation. In the negative polarity allow their failure or negative evaluation. Check all guards by first-order evaluation. On valid rows a request to the named earlier predicate switches to a strictly preceding position. The recursive branch on invalid data need not be trusted, since a false guard can be challenged or its failure selected. One finite interpreter keeps the current indices, assignments and sign. Well-founded induction and syntax induction justify both games. The strict comparison with $W$ follows from the transcript argument. [Probabilities](Probabilities.md) realizes the entire rank filtration in a single physical law.
