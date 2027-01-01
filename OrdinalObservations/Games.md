# One probability above iterated full second-order truth

Let $\operatorname{Tr}(X)$ be the set of true sentences of full second-order arithmetic with a named predicate $X$ on the integers. Set quantifiers range over **all** subsets of the integers. The degree of $\operatorname{Tr}(X)$ strictly exceeds $X$ since it recognizes halting relative to $X$ and contains each individual bit of $X$.

An open game here has alternating moves in Baire space $\mathbb N^{\mathbb N}$. A computable enumeration of finite open cylinders specifies a win for the first player as soon as one is met. Only finitely many moves and finitely many digits of them are tested in a cylinder. Failure to reach any cylinder gives the second player the win. Programs for enumerations are indexed by integers. Let $W$ consist of the indices where the first player has a winning strategy. Parameters, if present, are supplied as additional tapes. Strategies have no effectiveness restriction.

**Theorem.** A single raw probability of a test of the five-body lower power has degree exactly $W$. It strictly exceeds the uniform join of all iterations of $\operatorname{Tr}$ on computably presented well-orders, including the validity information. It even exceeds the result of repeating that entire operation along any given computable well-order. The test is Borel in the ordinary sense. Its description uses an open game. The [smooth realization](SmoothGame.md) implements this description with fixed maps on an interval.

## Rules for proving the bound

Say that a question admits games for both answers if there are uniform open games for the claim and for its negation, the first player winning precisely when the respective assertion is correct. This does not require that an arbitrary game has an open game for its negative answer.

In the arguments below we use the following direct constructions.

* Existence of a number or a real is a move by the first player followed by the game for the chosen instance. Universal quantification gives the move to the second player. Natural numbers use the first digit and binary sequences may use coordinatewise parity. Dummy moves maintain alternation.
* Finite Boolean operations on questions admitting both answers are obtained by choosing a disjunct or challenging a conjunct, with negation exchanging the two games. The same method handles a finite formula of variable input length. Terms and arithmetic predicates are evaluated by finite syntax, with the players handling quantifiers. A true universal assertion allows a winning continuation for each challenge, and a false one has a particular refuting challenge.
* If $X$ admits games for both answers, so does every predicate defined by a full second-order formula relative to $X$, uniformly from the formula. Put negations at atomic predicates and use the first two constructions. This works uniformly on additional real inputs. In particular $\operatorname{Tr}(X)$ admits games for both answers even though the lengths of the input formulas are unbounded.

These are effective transformations of descriptions. At any finite successful play only finite information is needed to verify success. If a number computation is not known total, its termination and its result are instead expressed by the arithmetic assertion that a finite correct computation record exists. Queries to a named predicate in that record are handled by the two games. This avoids waiting forever to certify a negative answer.

For any set $X$ admitting both games, one has $X<_T W$. A computable change of index gives the reduction to $W$. If $W\le_T X$, halting relative to $X$ would reduce to $W$ by the same game constructions, contradicting the halting diagonal for $X$. This also proves that $W$ cannot itself admit games for both answers.

## All order presentations at once

Define $V(X)$ by recording $X$, the validity bits for all $X$-computable well-order presentations, and the following rows on the valid ones, with zeros elsewhere.

$$
R_{e,a}=\operatorname{Tr}\left(X\oplus\bigoplus_{b<_e a} R_{e,b}\right).
$$

**Closure theorem.** If $X$ admits games for both answers, then so does $V(X)$.

Validity is a single second-order assertion relative to $X$. Require totality, the order rules and absence of a descending real sequence. On a row query the validity and domain conditions are checked by the preceding game constructions. More explicitly, use a conjunction for a positive row answer and a disjunction of the complementary alternatives for a negative one. A branch that proceeds to row evaluation is only required to give correct answers on valid positions. On an invalid instance the other conjunct can be challenged or the other disjunct chosen, as appropriate.

At a valid position evaluate the sentence in the indicated polarity. An atomic query to a preceding row continues with the corresponding game at that smaller position. The finite syntax routines also handle membership of a requested position in the initial segment. An out-of-range column has value zero. This describes a single interpreter, not an unrolling of the entire order into the game index. It enumerates winning finite prefixes by simulating finite pieces of the evaluation. No correctness assumption about invalid presentations is needed within the recursive branch. On valid presentations, induction on the position and then on formula complexity proves correctness of each polarity. The absence of infinite strict descent justifies the recursion.

For any fixed computable well-order $P$, repeat $V$ at each position on the join of all previous outputs. The full join again admits games for both answers. Use the preceding interpreter with one more index for the outer position. A query to the outer base moves strictly earlier in $P$. The same induction applies. In particular $W$ strictly exceeds that full join.

The table of [iterated hyperjumps](Towers.md) also admits these games directly, by replacing truth evaluation with the formula that a specified tree has a path. Every individual parameter-free projective integer question admits both games. Consequently $W$ lies above every such degree, including the degrees of the [measurable projective probabilities](Truth.md).

## A single event

Use $K,F,m,d$ from [Basis](Basis.md). In the interval $[0,1]$ choose consecutive disjoint open intervals $I_e$ of lengths

$$
|I_e|=\frac{d}{m}\,2\,4^{-e-1}.
$$

Take as left endpoints the partial sums of earlier lengths. Their union lies below one since $d<m$. Require the indicated domain and $u\in K$. On it accept exactly when

$$
\exists e\quad F(u)\in I_e\ \land\ e\in W.
$$

The raw probability is $d p_W$. Endpoints have zero conditional mass. The event is relatively open on $K$ as an ordinary set, even though its list of accepted intervals has high degree.

There is a single open game for the displayed acceptance rule, with no access to $W$ as an oracle. The first player proposes $e$. The second player can challenge the arithmetic interval condition or demand a win in the game indexed by $e$. The interval condition is arithmetic in the input tape by the finite-jump construction of the calibration. Membership in $K$ may be checked by another challenge on the full power tape. There is no assertion that arbitrary real-parameter game winning sets are measurable. Here the event is explicitly a countable union on a compact set.

## The fixed point and the length of the game

Put terminal winning positions in stage zero. Repeatedly retain the previous set and add a first-player position with some successor already present, or a second-player position with every successor already present. At limits take unions. The increasing sequence stabilizes since the positions form a set. Lowering the entry ordinal gives a winning strategy on the resulting set. Outside it the second player can keep the play outside forever. This proves the fixed point characterization and the strategy assertion directly.

Already one effectively described winning game requires an uncountable entry ordinal. Have the second player propose a code for a countable linear order. The first player may challenge validity by playing the game for invalidity, or proceed to a descent challenge. In the latter, the second player must successively name elements strictly decreasing in that order. The first player can claim a violation, checked by the finite order data, or pass. If the order is well founded the first player wins by waiting for a violation. Otherwise invalidity can be proved by a descending sequence and the arithmetic rules. For an order of type $\alpha$, after a legal element is played the remaining legal continuations contain the full tree of smaller elements. A false challenge cannot win. Induction on the elements therefore bounds the entry rank below by their order ranks. Taking all countable $\alpha$ gives a lower bound of $\omega_1$ at the root.

Every winning play ends after finitely many moves. There is no uniform finite horizon. Exact moves range over infinite sequences, and the observation is a winning-strategy question.
