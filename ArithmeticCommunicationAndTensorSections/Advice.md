# How many messages reveal the global answer?

Take the universal family of [exchange problems](Exchange.md) with $S$ the halting set for a standard acceptable enumeration of programs. Call the positive answer **yes** when the minimum-width task has zero communication simultaneously for all integer labels, allowing local functions of each label. By the exchange theorem this is exactly halting. It is also equivalent to existence of a pair of separated polynomial lists working on every label pair. Each single pair is soluble regardless of the answer. The same yes predicate results at any fixed positive power using independent labels.

## An exact noisy-channel law

A decoder sees $k$ public program indices and a received symbol from a fixed finite channel. Each transmitted message $m$ can produce any symbol in a known nonempty set $N(m)$. The sender may know the answers without being computable. A truthful transmission must work for **every** allowed received symbol. Let $b$ be the maximum number of messages with pairwise disjoint neighborhoods.

* If the computable decoder need only halt on truthful transmissions, it can return the entire $k$-bit truth vector exactly when $b\ge k+1$.
* If required to halt on every symbol and every input, the exact threshold is $b\ge2^k$.

For the first upper bound transmit the number of yes instances and simulate the programs until that many halt. The second upper bound transmits the vector. Disjoint neighborhoods implement the codes. Compare the count trick in [bounded-query computability](https://www.cs.umd.edu/~gasarch/papers/bdqterse.pdf) and the disjointness condition in [Shannon's zero-error theory](https://homepages.cwi.nl/~schaffne/courses/infcom/2014/Shannon_zeroerror.pdf).

For the first lower bound use Kleene's recursion theorem to make $k$ programs controlled by a common procedure which knows their indices. One implementation takes a fixed point for a program enumerating the positions to activate. The $k$ wrapper programs halt when their position is listed, and their indices are computable from the enumerator index by parameter substitution. All simulations can be dovetailed.

Start at the all-zero vector. Wait for a message such that the decoder on these fixed indices has halted with the current vector on every symbol in its neighborhood. Unless the vector is already all ones, activate the next position and repeat. A permanent wait would make the current vector final, contradicting the decoder guarantee. Thus messages for $k+1$ distinct vectors must settle. They have disjoint neighborhoods since a halted computation cannot change its output.

For a total decoder use the same fixed-point setup but wait for all received-symbol computations before activating any position. If $b<2^k$ some vector is missing among the vectors constant on a whole neighborhood, since distinct such vectors require disjoint neighborhoods. Activate precisely its ones. This is the required contradiction.

## Which functions of the vector cost less?

Let $P$ be any finite set of subsets of the $k$ positions containing the empty set, promised to contain the actual yes set. For a single-valued function $f$ on $P$, the partial-decoder threshold is
$$
 \max_{\mathcal C\text{ a chain in }P}|f(\mathcal C)|.
$$
The total-decoder threshold is $|f(P)|$. The lower proofs above follow a maximizing chain, starting at the empty set, or choose a missing color and a state of that color. For the partial upper bound simulate the programs. Maintain an increasing sequence in $P$, starting at the empty set and moving to any strictly larger member contained in the observed successes. This reaches the final set because once all actual successes have appeared it is itself available. Assign the next unused disjoint message at the first occurrence of each color. Simulating this rule on each received symbol lets the truthful sender select the final color, even if it was first encountered earlier.

For multivalued search the exact finite criterion is an online game. Start at the empty set. At each state the decoder player chooses a message and assigns an allowed output for that state to each symbol of its neighborhood, respecting every assignment already made. The opponent may stop or strictly enlarge the state within $P$. A winning strategy is necessary and sufficient. For sufficiency simulate the strategy along the observed chain and return a symbol's value when first assigned. For necessity run the fixed-point construction against a winning opponent strategy, waiting at each state for a message fully settled with allowed outputs. A permanent wait violates the guarantee, and settled values never conflict. The game is finite so backward induction applies.

For example promise at least one failure and ask for any failed position. With a noiseless alphabet exactly $k$ messages are needed. The opponent can activate the position just returned until one position remains, consuming a fresh message each time. Sending the index suffices. Every individual chain, viewed in advance, would have a common failed position. This explains why an adaptive game is needed for search.

## Products

For $l$ independent channel uses the confusability graph becomes the strong power $G^{\boxtimes l}$, since two transmitted tuples can be confused precisely when all coordinates can. Thus the maximum batch size for partial decoding is $\alpha(G^{\boxtimes l})-1$ and for total decoding it is $\lfloor\log_2\alpha(G^{\boxtimes l})\rfloor$. The normalized logarithm of one plus the first batch size and the normalized second batch size both tend to $\log_2\Theta(G)$, by supermultiplicativity and the definition of Shannon capacity. This is an advice theorem, with an unrestricted informed sender. It does not give a computable way of generating truthful advice.