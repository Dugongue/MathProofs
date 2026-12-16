# Symbolic portfolios for the Universal Engine

The original portfolio planner represents a set of Boolean outcomes by one bit per complete assignment and limits inputs to twelve distinct questions. The [symbolic planner](Source.md) accepts the same decision and multi-answer tasks without a fixed question cutoff. It stores Boolean functions as reduced ordered decision diagrams and shares policy nodes between different sets of surviving questions.

For example, an exact parity decision on 240 distinct equally priced questions has $2^{240}$ possible outcomes. The solver returns an optimal policy with 481 nodes, including leaves. A threshold of 64 out of 128 uses 4,162 nodes. In both examples all questions can be forced in the worst case. Symmetric examples illustrate the compression, with no claim of polynomial complexity on general inputs.

## Semantics

Each distinct normalized JSON atom is an independent bit for planning purposes. Names for the same atom share a bit and must have the same nonnegative price. A registered adapter that recognizes the atom makes that bit purchasable. Other bits can occur in the goal but cannot be requested. For every allowed output give a Boolean condition on the bits. A decision task has the two complementary conditions for yes and no.

The minimum price is for a policy correct on every assignment to the distinct bits. No correlations between different mathematical statements are assumed. Thus a policy can be more expensive than one using additional mathematics. Execution evaluates only atoms encountered along the actual path and checks the evidence supplied by their adapters. Use adapters whose Boolean answers have the intended meaning. For example a numerical certificate reaching a tolerance does not by itself decide exact equality to a threshold.

## Quotient by remaining questions

We use the decision diagram operations of Randal E. Bryant, [Graph-Based Algorithms for Boolean Function Manipulation](https://people.eecs.berkeley.edu/~russell/classes/cs289/f04/readings/Bryant%3A1986.pdf). A nonterminal is a triple consisting of a variable index and its two child identifiers. Variable indices increase down each path. Merge identical triples and replace equal-child nodes by their child. This is canonical within the diagram manager. Inductively, the first relevant variable and the two functions obtained by fixing it determine a nonconstant function uniquely. The constructor for a conditional splits on the smallest index present in its arguments. A count threshold uses the recursion on the number of further successes needed.

A residual task consists of the ordered tuple of output functions and the ordered prices, with unavailable prices marked separately. Drop variables absent from every remaining function and renumber the survivors consecutively in order. The map back to actual questions is carried during execution. Neither operation changes the minimum price. For deletion, fixing an irrelevant query to a constant branch in any correct tree gives a correct tree on the remaining bits at no greater price. Conversely a tree ignoring such queries works for every extension. For renumbering, relabel every query of the tree by the inverse bijection.

A constant true output allows stopping at zero. Otherwise try each available index, restrict every output to the two values, and pack each resulting task. Minimize the query price plus the greater child value. A missing solution has infinite value. This recursion is exact by induction since each child has fewer relevant variables. It allows a different question order on each branch regardless of the variable order used to store functions.

Two additional savings are sound.

* Two actions at the same price with the same unordered pair of packed children have the same value. Keep just one.
* If interchanging adjacent variables preserves every output and both prices agree, the two actions have equal value by relabelling. To test a swap at positions $i,i+1$, descend through earlier variables. At a node starting with $i$, compare its restrictions to 01 and 10 by identifier. Equal-bit cases already agree. A node starting with $i+1$ depends on the second variable alone of the pair and fails the test. A node starting later passes. The code records failed swaps as a bit mask.

For the threshold task on $n$ equally priced distinct variables, every nonterminal needs $a$ further ones or $b$ further zeros to stop, where both are positive. Asking any variable reduces one of these numbers by one. With threshold $k$ the reachable nonterminal pairs number exactly $k(n-k+1)$. Every pair can be reached before either count hits zero. The two constant answers give the remaining nodes. For parity, after the first purchase either parity target is possible at every positive remaining length below $n$, so the compressed table has $1+2(n-1)+2$ nodes.

## Certificates and scope

A policy node stores a **local** index and the two child identifiers, or a single output label. Replay reconstructs the renumbering at every step from the child supports. A verifier checks leaves and transitions against the diagram, computes the actual maximum price and tests that one unit less cannot win using a budget recursion. For impossibility it tests the sum of all available prices, since each question need be used at most once along a branch. This verifier shares the diagram representation and action reductions with the solver. It independently replays the transcript with the registered atom verifiers.

The method can encounter exponentially many diagrams or residual tasks. The code uses recursive traversals subject to ordinary interpreter limits. The results are mathematical arguments with executable tests. The 800 seeded comparisons cover decisions, overlapping outputs, missing questions and different costs, comparing against the explicit planner on up to seven atoms. Further tests cover aliases, free questions, changed certificate prices, missing evidence and the two larger examples.

