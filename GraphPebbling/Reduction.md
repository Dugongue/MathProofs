# Counting by reaching one vertex

For every instance with a bijective Universal Engine reduction to 3-SAT, we construct a connected undirected bipartite graph of maximum degree at most 15. Each initial pile is either zero or two. Reaching one pebble at a specified root is equivalent to feasibility. The number of winning directed move multisets equals the number of source solutions. For a merely feasibility-preserving front end the count refers to 3-SAT witnesses.

## Construction

A legal move consumes two pebbles at one vertex and creates one on a neighbor. Work with clauses of width at most three. An empty clause gives a single empty root. Otherwise make one group per clause and one group per literal occurrence. Join each clause to its occurrences by wires. Link consecutive occurrences of each variable by wires in a path, and give each unused variable one isolated group. Pad with deterministic groups to a positive power of two N, rounding up from at least one.

A clause group has one option for every satisfying tuple of its occurrence bits before negation. A variable group chooses a bit and puts it on all incident wires. A padding group has one option. Each wire has two sources labeled zero and one. For a local bit b use source b at the first end and source 1−b at the second. Thus equal bits consume both sources once. A group of degree d also has 4−d private sources common to its options. Every option therefore lists four distinct sources, and at least one is private. There are exactly 4N sources. Put two pebbles on each and none elsewhere.

For each option make a vertex h adjacent to its listed sources and a private gate adjacent to h. Pair groups, joining every gate of the pair to a shared collector. Pair those collectors into the next layer, connecting both to a common parent. Continue until the last collector, then add one edge to the root. For N = 1 connect the gates directly to the root. All edges join consecutive layers. Each group attaches to the collector structure and every source occurs, since each wire touches a variable group. A collector has at most 14 children and one parent. Private sources have degree at most seven, wire sources at most five, and h has degree five. The size is linear in the explicit 3-SAT description including unused variables.

## Rigidity and counting

Give sources weight one and double the weight at each subsequent layer. The root weighs 8N, the entire initial weight. A reverse move strictly loses weight. Every winning schedule therefore goes forward and leaves no residue. Each source sends once. A gate must receive an even number of pebbles, so its h receives a multiple of four. Its only possibilities are zero and four. A private source forces exactly one active option per group. Wire sources then force equality, giving a unique satisfying assignment. Conversely an assignment selects disjoint groups of four inputs. Send them to the chosen vertices, make two moves to each associated gate and one from each gate, then collect in pairs. These constructions invert each other on move multisets. All winning schedules have 8N−1 moves.

For one group the four distinct input moves can occur in any order. The first of the two identical moves from h follows exactly two, three or four inputs. The second follows all four, and the gate move ends the block. Hence there are 72 orders. Let S(1) = 72. For two subtrees of m groups interleave their orders and append the forced final move. Thus

    S(2m) = binomial(16m−2, 8m−1) S(m)^2.

Dividing the raw number of winning schedules by S(N) recovers the witness count. In particular the decision problem on these graphs is NP-complete by 3-SAT and the move-multiset count is #P-complete by counting 3-SAT. For membership, guess a canonical vector of arc counts bounded by initial mass. Check the final balances and acyclicity of the used arcs, which suffices by topological execution. For this membership statement on the constructed family, acyclicity follows from weight equality. More generally on arbitrary graphs one can test exact multiset execution by other means, which are unnecessary here. Functional OR gates give a unique extension when narrowing longer clauses.

## What the real relaxation forgets

Even an inconsistent pair of unit clauses on one variable passes the fractional move test. Every source can choose any incident h and repeatedly halve its mass along an inward path. Each contributes exactly its weight to the root. All these instances have the same real optimum one, whereas the integral optimum is zero or one. The obstruction survives every linear potential nonincreasing on individual moves, since each such potential is also nonincreasing under fractional moves. Gate divisibility and the distinct wire choices recover the information lost by these tests.

The ancestor forests in [Targets](targets.md) give a second interpretation. At equality every input pebble must be a leaf. The forced blocks above describe exactly how a full forest partitions these leaves. The [growth reduction](growth.md) strips no complete excess packets from these inputs because all initial piles are smaller than their root packet sizes. Adding arbitrary piles at the root translates the optimum by their total. More generally, in the saturated region of that reduction, increasing a coordinate by its packet size translates the delivery answer by one.
