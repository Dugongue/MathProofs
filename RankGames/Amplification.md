# A strict increase from any finite list or uniformly defined sequence

Fix a stage $\alpha$ and keep **one** next-stage structure $N=M_{\alpha+1}$ throughout. The underlying games still use moves from $M=M_\alpha$. The five-body law, the compact set and the rational observation windows are those of [Probabilities](Probabilities.md).

**Theorem.** From a single parameter-free finite formula in $N$ defining a sequence of tests, with the index and power as inputs, one can produce a single parameter-free finite formula in the same $N$ for a relatively open event whose mass strictly exceeds in Turing degree the combined strict lower cuts of all the input masses. Inner masses are allowed. The new degree is already present in every nonzero rank remainder in every rational window meeting the chosen Cantor set. It remains strictly below $D_{\alpha+1}$.

More intrinsically, on degrees of parameter-free definable sets of integers in $N$ there is an order-preserving operation $j$ with

$$
\mathbf a' \le j(\mathbf a),\qquad \mathbf a<j(\mathbf a)<\deg_T D_{\alpha+1}.
$$

It is given by the same game rule at every stage. The corresponding probabilities are cofinal among individually definable degrees, yet no uniformly definable sequence is cofinal.

## The operation

Let $X$ be the set of pairs of an input index and a rational strictly below the corresponding inner probability. This is definable in $N$ by the compact containment argument of [Probabilities](Probabilities.md), uniformly by substitution of the one test formula. For the intrinsic statement take any definable integer predicate $X$.

Allow the finite tests of [OpenGames](OpenGames.md) also to read bits of $X$ at integer addresses. Write $W(X)$ for the winning set. Testing whether a strategy wins is first-order in $N$, using the fixed formula for $X$ at any oracle entries in the finite records. Indeed every individual strategy and play on $M$ belongs to $N$. The index set is thus definable there. This is a transformation of syntax, requiring no truth oracle for $N$.

The rank comparison, prefix and remainder arguments go through for this list. Adding a dummy round and playing two games against each other use the same oracle in both components. For the strictness argument the answers to individual oracle questions are finite tests in either polarity. Thus halting relative to $X$ reduces to $W(X)$, and the ordinary jump of $W(X)$ reduces to $D_{\alpha+1}$ by finite transcripts in $N$. The resulting strict bounds follow. More strongly the whole theory of $M$ with $X$ named has games for both answers, by syntax evaluation with those atomic tests.

If $X\le_T Y$, replace each $X$ query by its terminating oracle calculation in $Y$. When extra time is needed insert ignored rounds, verifying only bounded steps at a time as in the finite-history simulation. The calculation is total on actual queries, so no play stalls. This is a syntactic map of game indices preserving winners in both directions, without any claim about preserving ranks. Thus $\deg_T W(X)$ depends only on the degree of $X$ and is monotone. Taking a constant sequence of tests covers a single input. Any definable integer set can itself be realized by the separated interval construction, so its degree occurs among individual masses.

Use $W(X)$ in the square-position repetition and Cantor-gap construction of [Probabilities](Probabilities.md). It gives the required single event by a finite formula in $N$. The full degree in each positive remainder follows from the same argument with oracle questions retained in the rules. Only the output event and its full probability are asserted to have a parameter-free definition in $N$. The external cut ordinal for a particular remainder need not have one.

## Iteration along every definable countable order

Take any particular parameter-free definition in $N$ of a well-order $L$ on integers. At position $a$ put

$$
X_a=X\oplus\bigoplus_{b<_L a}Y_b,\qquad Y_a=W(X_a).
$$

The whole table is parameter-free definable in $N$. Quantify a single set of integer pairs, require zero for missing rows and impose the uniform winning predicate with oracle bits read from the proposed earlier columns. This is one first-order assertion in $N$. Existence in the ambient universe follows by recursion on the order. The resulting countable table belongs to $N$, and the strategy test on any proposed earlier columns is absolute because all strategies and plays are present. Induction proves uniqueness. This does not require a single evaluator of all formulas defining orders in $N$.

For $b<_L a$ the row at $a$ strictly exceeds the degree of row $b$ since it exceeds its entire input. One more application to the join of the table and $X$ strictly exceeds every row, still below $D_{\alpha+1}$. This realizes whole transfinite increasing chains between successive graph theories by taking $X$ empty, starting with the strict intermediate degree of [OpenGames](OpenGames.md). All rows have the localized probability realization.

The uniformity hypothesis cannot be dropped from the first theorem. From outside there are only countably many formulas, so one external sequence can list all individual tests. An internally uniformly definable cofinal list would be defeated by its own transformed event.
