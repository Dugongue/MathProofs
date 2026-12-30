# Winner words determine periods in multiplayer War

In descending War each player exposes the front card of a queue. The player with the highest card appends all exposed cards, in decreasing order, at the back. All ranks are distinct. We consider cycles with every player active, starting **on** the cycle. A standard deal has pile sizes differing by at most one, ordered with longer piles first after a possible naming of seats.

[Spivey, Question 5](https://math.colgate.edu/~integers/kg2/kg2.pdf#page=17) asked whether a standard deal could produce a cycle with the number of players not a power of two. [Cinna Davis, Standard three-player War deals that cycle](https://itsdavis.com/solved-conjectures/results/spivey-multiplayer-war/proof/) gave a descending example with piles of sizes $8,8,7$, a six-turn class pattern and exact period 90. We combine the repeated class method with finite permutation orbits and integer period arithmetic. We first give a characterization for **every** prescribed periodic word of winners. For Davis's word we obtain a complete description including the following sharp disparity.

**Theorem.** For the repeated winner word $A,C,B,B,C,A$ the only standard starting sizes in the order $A,B,C$ are
$$
            (6k+2,6k+2,6k+1),\qquad k\ge1 .
$$
Every such triple occurs, and every cycle starting there with that word has least period
$$
                    6k(2k+1)(4k+1).
$$
For arbitrary starting sizes totaling $n$ the period with this word is $O(n^8)$. It reaches order $n^8$ along an infinite family with largest and smallest sizes differing by just 53. Thus even a bounded change in balance allows a different exponent for the same six winners.

## 1. Rigidity and a general criterion

Let the number of players be $p\ge2$, the initial lengths $L_i$ and the infinite sequence of winners have least period $P$. In a cycle the lengths return after some multiple of $P$, so each player wins $P/p$ times in a period. Conversely require this balance and positivity of all queue lengths throughout the prescribed period. These conditions depend only on the lengths and winners. Number turns $t=1,\ldots,P$ and let $w_t$ be the winner and $h_i(t)$ the number of earlier wins of $i$ in this period.

**Rigidity.** In any two cyclic games with these lengths and winners, the complete ordering of the exposed cards agrees at every turn. In particular all comparisons repeat every $P$ turns in each game.

Indeed compare the two vectors of ranks in corresponding queue positions, using squared Euclidean distance. Removing the front ranks and appending them to the same queue after sorting can only decrease the distance. The inner product between the two lists of exposed ranks increases strictly on sorting both unless their orders already agree, by swapping inversions in the second list after arranging the first. Squared norms are unchanged. The distance returns after a common multiple of the game periods, so every step is equality. Apply this also to the same orbit shifted by $P$ turns.

For each proposed ordering of the players at each turn, winner first, make a permutation on the $pP$ events $(i,t)$. If player $i$ is in position $j$ in the order at $t$, with $j$ starting at zero, the next exposure of that card is in queue $w_t$ at time
$$
           t'=1+L_{w_t}+p h_{w_t}(t)+j .
$$
This follows by indexing the stream of cards exposed by that player from the start. The first $L_{w_t}$ are already in the queue and all previous winnings precede the new packet. In particular $t'>t$. Reduce $t'$ to a turn in $1,\ldots,P$ to obtain the image event. This is a permutation, since the output packets for each winner fill a consecutive interval of length $P$.

For each orbit $O$ put
$$
             d_O=\frac1P\sum_{(i,t)\in O}(t'-t).
$$
This is a positive integer by telescoping modulo $P$. Give the orbits strict inequalities according to the proposed comparisons at each turn, with a self-comparison considered a contradiction.

**Criterion.** A cyclic game exists exactly when some proposal has acyclic inequalities. The successful proposal is unique, and the exact period is
$$
                         P\operatorname{lcm}_{O}d_O .
$$

For necessity average the exposed rank at each event over a whole game cycle, sampling that phase every $P$ turns. Its average is unchanged on moving to the next event because the paired exposures involve the very same cards, up to a cyclic shift in the samples. Strict comparisons remain strict after averaging.

For sufficiency linearly order the orbits respecting the inequalities. Extend the event pattern periodically in both time directions and color each exposure by its orbit. At time zero fill each queue $i$ with the colors of its first $L_i$ exposures in order. Subsequent packets reproduce exactly the prescribed colors, by the formula for $t'$. The same holds with distinct ranks assigned in consecutive intervals respecting the colors. Every queue position then follows the prescribed routing for all time. After $P$ turns the colors return since the queue sizes and future exposure colors return. Hence the block permutes ranks within colors and the original position lies on a cycle.

To see the exact order, fix an event on $O$ and follow a card around that orbit. Its first return to this event phase occurs after $P d_O$ turns. At the chosen phase every card of that color eventually passes through the chosen event, since it will be exposed and thereafter follows the orbit. Thus the block permutation on this color is a single cycle of size $d_O$ when viewed at that phase. Changing the time origin conjugates the block permutation by the intervening bijection of queue slots, since the one-turn routings repeat. This argument applies to arbitrary realizing games as well, by rigidity, taking the color of each card from its next exposure. The least game period must be a multiple of the least winner period. This proves the formula and rigidity gives uniqueness.

**Corollary.** Fix the word and a vector of starting lengths, and add $qP$ to every length for $q=0,1,\ldots$. For all sufficiently large $q$, either none of the sizes admit a cycle with this word or all do. In the latter case the least period is eventually a quasipolynomial in $q$, with degree the number of distinct values $d_O/|O|$ at any one admissible size.

Indeed positivity eventually holds and the event permutation and order constraints do not change. Each orbit length in blocks increases by $q|O|$ relative to the initial affine formula. For clarity, in a least common multiple of finitely many positive integral affine functions, first combine proportional functions into one by factoring out a primitive integral affine function and taking the least common multiple of its constant multipliers. For two remaining functions $a q+b,c q+d$, the gcd divides the nonzero integer $ad-bc$. Thus all pairwise gcds are periodic, and so are gcds of any two or more functions taken together. By inclusion-exclusion on the prime valuations, the least common multiple is the product of the remaining functions times a positive periodic rational factor. This proves the degree assertion.

## 2. Which pile sizes support Davis's word?

Use the notation $A_i,B_i,C_i$ for events at turn $i$, also writing these symbols for their mean ranks. The largest card ever held by each player cannot be lost. If lost, its first subsequent return would have to be as a losing card accompanying a higher winning card, contradicting maximality. Such a return is required by periodicity. Thus each player has an exposure orbit consisting entirely of wins. Those cards always reappear in the first position of an appended packet, so their turns are all congruent to $1+L_i$ modulo three for player $i$.

For $A$ the two winning turns are 1 and 6, incongruent modulo three. Thus one must map to itself, giving $L_A\equiv0$ or $2$ modulo six by the next-exposure formula. Similarly the winning turns 3 and 4 give $L_B\equiv2$ or $0$. The turns 2 and 5 give $L_C\equiv1$ or $4$ modulo six.

If $L_A\equiv0$ and $L_B\equiv2$, then $A_6$ feeds $A_4$ while $B_4$ feeds $B_6$, forcing the contradictory comparisons $A_6=A_4<B_4=B_6<A_6$. If $L_A\equiv2$ and $L_B\equiv0$, then $A_1$ feeds $A_3$ while $B_3$ feeds $B_1$, giving $A_1=A_3<B_3=B_1<A_1$.

If both residues are zero then $A_4=A_6$ and $B_1=B_3$. The second card of the turn 1 packet gives $A_2\ge B_3$, and the second card of the turn 4 packet gives $B_5\ge A_6$. If $L_C\equiv1$ then $C_3\ge A_2$, contradicting $B_3>C_3$. If $L_C\equiv4$ then $C_6\ge A_2$ and $C_3\ge B_5$, contradicting $A_6>C_6$ and $B_3>C_3$ together.

Consequently the only possibilities are
$$
       L_A=6a+2,\qquad L_B=6b+2,\qquad L_C=6c+e,
       \qquad e\in\{1,4\}.
$$
Positivity throughout requires and suffices for $a,b\ge1$, with $c\ge1$ for $e=1$ and $c\ge0$ for $e=4$. Indeed just before their respective second, first and first wins the queue sizes for $A,B,C$ are $6a,6b,6c+e-1$, and the other turns have positive starting sizes under these bounds.

Davis's comparisons work for **both** residues of $C$. The rows below are the classes of successive exposures, with higher class winning.
$$
\begin{array}{c|rrrrrr}
 &1&2&3&4&5&6\\ \hline
 A&2&1&2&1&0&4\\
 B&1&0&4&2&1&2\\
 C&0&3&1&0&3&1
\end{array}
$$
The first $A$ packet goes to phases $3,4,5$, the next to $6,1,2$. The same holds for $B$. Both $C$ packets have classes $3,1,0$ so interchanging their destinations makes no difference. The table therefore obeys the event permutation and all comparisons are strict. It proves existence by the criterion.

## 3. Exact periods

Here are the event orbits, listed cyclically, and their numbers of blocks. Each entry follows by adding the delays in §1. For both residues the common rows are

| Orbit | Blocks |
|---|---|
| $A_6$ | $a$ |
| $B_3$ | $b$ |
| $A_1,A_3,B_4,B_6$ | $2a+2b+1$ |
| $B_1,A_4$ | $a+b+1$ |

For $e=1$ add

| Orbit | Blocks |
|---|---|
| $C_2$ | $c$ |
| $C_5$ | $c$ |
| $A_2,C_3,B_5,C_6$ | $a+b+2c+1$ |
| $C_1,A_5$ | $a+c+1$ |
| $B_2,C_4$ | $b+c+1$ |

For $e=4$ add

| Orbit | Blocks |
|---|---|
| $C_2,C_5$ | $2c+1$ |
| $A_2,C_6$ | $a+c+1$ |
| $B_5,C_3$ | $b+c+1$ |
| $C_1,A_5,C_4,B_2$ | $a+b+2c+3$ |

For example the final orbit has delays $6a+4,6c+5,6b+4,6c+5$. In each case take six times the least common multiple of the common and additional columns, since the winner word has least period six.

For standard sizes only $e=1$ and $a=b=c=k$ work. The distinct lengths reduce to $k,2k+1,4k+1$, which are pairwise coprime. For arbitrary sizes at most eight distinct lengths occur and each is at most the deck size. Finally set $a=m,b=m+3,c=m+9,e=1$ for positive integers $m$. The smallest size is $6m+2$ and the largest $6m+55$. The eight different affine lengths, divided by their leading coefficients, have constant terms
$$
                  0,\ 3,\ 9,\ 7/4,\ 2,\ 11/2,\ 5,\ 13/2 .
$$
They are distinct. The least common multiple therefore grows as $\Theta(m^8)$ by the corollary. Since the total size is linear in $m$, this proves the sharp exponent for the prescribed word.

The cited collection credits [Cinna Davis](https://itsdavis.com/) and [OpenAI Codex](https://itsdavis.com/solved-conjectures/).
