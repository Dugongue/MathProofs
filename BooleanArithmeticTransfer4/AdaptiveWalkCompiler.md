# Hamiltonian-cycle circuits with reusable walk markers

Let \(G=(V,E)\) be a directed host on \(n\ge1\) vertices, with one variable \(X_e\) per permitted arc. Fix a root \(s\). A schedule is an explicit deterministic layered directed acyclic graph with layers \(0,\ldots,n\). Each state has a host vertex. There is one initial state at \(s\), and all accepting states are in layer \(n\) at \(s\). A transition to the next layer is labeled by a permitted host arc between the two state vertices, with at most one transition per such label from a state. The sequence of tails on an accepting trace lists a length-\(n\) rooted closed walk.

Assume every Hamiltonian cycle rooted at \(s\) has an accepting schedule trace. This coverage condition says that the schedule may prune walks that are already known to be irrelevant.

## Adaptive marking and a deterministic soundness test

Assign to each state \(q\) a retained set \(B(q)\subseteq V\) of size at most \(w\). Keep a subset \(U\subseteq B(q)\) of vertices remembered as used. Starting with \(U=\varnothing\), a transition from \(q\) to \(q'\) with tail \(v\) rejects if \(v\in U\). Otherwise set

\[
U'=(U\cup\{v\})\cap B(q').
\]

**Theorem.** Suppose every accepting trace that survives this monitor has distinct tails. Then the monitor gives an exact division-free circuit for \(\operatorname{HC}_G\) over every field, using \(O((|Q|+|T|)2^w+1)\) arithmetic gates, where \(Q\) and \(T\) are the schedule states and transitions. The distinct-tail condition is deterministically checkable in \(O(n(|Q|+|T|)2^w)\) table operations with polynomial bit overhead.

The product of the schedule and the memory masks is layered. Propagate scalar sums along its transitions, multiplying each contribution by \(X_e\) for the emitted arc, and sum the accepting entries. Induction on the step shows that \(U\) contains only used vertices. Thus the monitor never drops a Hamiltonian trace. By hypothesis every retained accepting trace uses \(n\) distinct tails from \(V\), so it is Hamiltonian. Determinism and the fixed root give exactly one trace per Hamiltonian cycle.

To check the hypothesis, for each vertex \(v\) use Boolean reachability in the same product graph and add a three-state counter for zero, one or at least two occurrences of \(v\) as a tail. An accepting state with counter at least two witnesses failure. Run this test for every vertex. The monitor graph has at most \(|Q|2^w\) states and \(|T|2^w\) transitions.

For a supplied covering schedule and a fixed logarithmic bound on \(w\), existence of retained sets with a specified description prefix is an NP predicate by this deterministic test. Under \(P=NP\), find the sets by prefix queries. If the schedule is also unknown and its size is polynomially bounded, a covering schedule and valid monitor are searchable in \(\Sigma_2^P\). A missing Hamiltonian cycle is an NP witness against coverage, since a proposed rooted cycle can be replayed through the deterministic schedule. Under \(P=NP\) the joint search also takes polynomial time.

## A constructive frontier

Discard schedule states and transitions that are on no accepting path. For each remaining \(q\), let \(L(q)\) contain every tail that occurs on some initial prefix to \(q\), and let \(R(q)\) contain every tail on some accepting suffix from \(q\). Compute these sets by forward and backward unions in layer order. Then

\[
B(q)=L(q)\cap R(q)
\]

is a valid monitor. If a trace uses \(v\) twice, every state from just after the first use through just before the second has a prefix containing the first and a suffix containing the second. The monitor retains \(v\) throughout that interval and rejects the second use. This proof works when the live sets differ across branches and when several prefixes join at a common state.

Fixed short markers fit this model. Start with the schedule of all rooted length-\(n\) closed walks and require the fixed markers to appear exactly once, which is a standard subset-state condition. An adaptive monitor can release a vertex after its last possible use and reuse that bit later.

## Example with linear fixed-marker requirement

Take \(m\ge2\) gadgets, with vertices \(a_i,b_i,c_i,d_i,t_i\) in gadget \(i\). The permitted arcs within gadget \(i\) are

\[
a_i\to b_i,\quad a_i\to a_i,\quad a_i\to c_i,\quad
b_i\to c_i,\quad b_i\to d_i,\quad
c_i\leftrightarrow d_i,\quad c_i\to t_i,\quad d_i\to t_i.
\]

For \(i<m\) the only outgoing link between gadgets is \(t_i\to a_{i+1}\). Give the last gadget an exit \(t_m\to p_1\) into a padding room of \(m\) vertices \(p_1,\ldots,p_m\). Inside the room put the consecutive forward arcs and all backward arcs. Its only exit is \(p_m\to a_1\). The total number of vertices is \(n=6m\).

Root at \(a_1\). In a Hamiltonian cycle the unique incoming edge of \(b_i\) forces \(a_i\to b_i\). To visit both \(c_i\) and \(d_i\) before the unique exit, the path then uses one of their two orders. After entering the padding room at \(p_1\), its next unvisited vertex is forced to be \(p_2\). The same argument at each later vertex excludes every backward arc. Thus every Hamiltonian cycle visits the gadgets in order, with precisely two independent local orders in each, and then traverses the room increasingly. There are \(2^m\) distinct cycle monomials.

Use the layered schedule that allows arbitrary internal walks in the current gadget, advances a stage only on its exit arc, then requires forward room traversal and return to \(a_1\) at step \(n\). It is deterministic and covers all Hamiltonian cycles by the preceding argument. All live frontier vertices of a gadget state lie in the current gadget. The room has empty live frontier because its retained schedule path is forward only. Thus the maximum width is at most five. The circuit and its schedule are polynomial in \(n\).

For each \(i\), start with the Hamiltonian order \(c_j,d_j\) in every gadget and replace \(a_i\to b_i\to c_i\) by \(a_i\to a_i\to c_i\). This yields a permitted closed walk of length exactly \(n\), with \(a_i\) used twice, \(b_i\) omitted, and every other vertex used once. Therefore any fixed set of vertices whose exact-once visit counts force Hamiltonicity must meet every pair \(\{a_i,b_i\}\). Such a set has size at least \(m=n/6\). The loop at a marked root would itself be detected, but every fixed set still has to detect the disjoint pairs. The padding room gives an undirected clique of size \(m\), and its disjoint directed two-cycles give directed feedback vertex number at least \(\lfloor m/2\rfloor\).

## Synthesis from bounded continuation count

Let \(C(p)\subseteq E^{n-j}\) be the suffixes completing an arc word \(p\in E^j\) to a rooted Hamiltonian cycle in \(G\). Count the empty set if it occurs. Write \(b\) for the largest number of distinct \(C(p)\) at any one layer \(j\).

An algorithm with an NP oracle constructs the rooted Hamiltonian polynomial in time polynomial in \(|G|\) and \(b\), with \(O(n|E|b+1)\) arithmetic gates, without a supplied schedule or a bound on \(b\). To compare two length-\(j\) prefixes, ask whether some suffix completes exactly one of them. This is an NP test since a complete arc word can be checked directly for Hamiltonicity. Start with the empty prefix and keep one representative per discovered continuation set at each layer. Extend each representative by every arc and merge equivalent extensions using the oracle. Equal continuation sets stay equal after extending both prefixes by the same arc. It follows by induction that every continuation class is discovered and every complete arc word is accepted exactly when it is a rooted Hamiltonian cycle.

There are at most \(b\) representatives per layer, each of polynomial length, so even pairwise comparison of all extensions in a layer takes polynomial oracle time in the stated parameters. Weighted propagation through the resulting layered automaton counts all accepted arc words, giving the circuit bound. No prior bound on \(b\) is used: each layer has exhausted its possibilities once every extension of the preceding representatives has been considered. Under \(P=NP\) this compiler is deterministic polynomial time on families with polynomial \(b\). The continuation classes are exactly the state classes of the smallest deterministic layered arc-word recognizer. A sound covering schedule with monitored width \(w\) gives \(b\le 1+|Q|2^w\) by adding a rejecting state in each layer. [Nerode, Linear Automaton Transformations](https://doi.org/10.1090/S0002-9939-1958-0135681-9) [Angluin, automata learning](https://doi.org/10.1016/0890-5401(87)90052-6)

## Relation to earlier methods

Frontier-based graph enumeration stores information on vertices incident both to processed and unprocessed edges, often in a zero-suppressed decision diagram. Here the frontier depends on the possible tail labels before and after a particular state of a rooted-walk schedule. The soundness test also permits smaller retained sets when those suffice for this schedule. The written theorem supplies the stated conditional symbolic compiler and a strict separation from the fixed-marker premise. It uses an explicit structural certificate and makes no assertion about certificate sizes for unrestricted Hamiltonicity. [Nakahata–Kawahara–Kasahara, frontier-based enumeration](https://doi.org/10.4230/LIPIcs.SEA.2018.21)
