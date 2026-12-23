# Transport through arbitrarily many disjoint matrix blocks

We give an alternative to thinning at every step of a matrix product. Only the number of blocks through which an entire restricted system can pass together enters the obstruction. The total number of blocks and the length of individual routes may be unbounded.

## Networks and restrictions

A network has distinct wires and a finite set of gates. Each wire starts at a gate or an external input and ends at a gate or an external output. A direct input to output wire is allowed. There are $k$ inputs and $k$ outputs, each with one wire. There is no directed cycle of gates. Each gate $g$ has equally many incoming and outgoing wires and a nonsingular binary matrix $M_g$ with rows indexed by incoming wires and columns by outgoing wires. Omit empty gates.

Wire and gate sets, incidences, terminal identifications and matrix entries are supplied by fixed ordinary MSO formulas with bounded copying and unary advice. Gate names can also be representatives of a supplied equivalence. No topological ordering needs to be supplied. A partial matching always means some bijection between restrictions of the terminal sets. It need not use original nonzero entries at a gate.

A restriction keeps a subset of wires with square nonsingular remaining matrix at each gate. Empty restrictions at individual gates are permitted. Its size $q$ is the number of surviving inputs, also the number of surviving outputs. A gate is full in this restriction if it has $q$ incoming wires. For positive $q$ this means that all $q$ routes pass through the gate, in any routing by local bijections. Indeed a topological sweep starts with $q$ wires and always replaces incoming wires by equally many outgoing ones. Every wire is visited in the sweep. At a full gate all the current wires enter and all the new wires leave there. We call designated full gates checkpoints.

## Dichotomy

**Theorem.** There is one ordinary MSO matching procedure with advice, independent of positive integers $s,h$, with the following alternative. For every $s,h$ there is a finite $K(s,h)$ such that a network of size at least $K(s,h)$ either

* supplies a matching of size $s$ by this procedure, or
* has a restriction of size at least $s$ with at least $h$ full gates.

In the latter conclusion the required restriction size can be replaced by any prescribed function of $s,h$ by increasing the threshold. This result makes no nonuniversality assumption.

### One step of the proof

Start with a restriction of size $q$ and $m$ checkpoints. Sweep in an external topological order and use the current wires as coordinates. The transfer matrix at each step is the identity on bypassing wires and the gate matrix on the rest. At **every noncheckpoint gate** replace just its active block by the all-ones matrix of rank one. In all the following products insert independent diagonal indeterminates between steps, one per current wire per interface. Work over the rational function field. Let $p$ be the rank of the modified product. An empty sweep carries the identity.

First suppose $p\ge t$. Expand a nonzero minor of order $t$ by Cauchy–Binet. There is a system of $t$ selected wires at every interface with nonsingular consecutive transfer minors. The identity part forces the same bypassing wires on the two sides of each step, since otherwise a row or column is zero. Thus each physical wire has a single selection bit. Each noncheckpoint gate is used by at most one selected wire on each side, since its active matrix has rank one. All $t$ wires enter each checkpoint, where the selected minor of the actual gate matrix is nonsingular.

Mark the selected wires and the checkpoint names. Across the noncheckpoints the selected wires are paired by the unique incoming and outgoing selections. Reachability through just these local pairs supplies a relation linking successive boundaries. Stop upon entering any checkpoint. Include equality for a wire going directly between boundaries. This is a fixed MSO predicate. It gives bijections from the inputs to the first checkpoint entrances, from each checkpoint's exits to the next entrances, and from the last exits to the outputs. Without checkpoints it pairs the terminals directly.

The resulting lists of length $t$ are linked by at most $2m+1$ steps alternating these bijections with actual gate matrices. With terminal copies at the ends, terminal identifications can instead cost two extra steps. Crucially, the linking predicate and the single predicate for all gate matrices have one common assignment. Apply the [unnamed sequence theorem](../SeeseLinks/Anonymous.md) with $t\ge N(s,2m+3)$ to supply the terminal matching. That theorem allows overlaps of successive lists and its formula is independent of $m$. No mark for each separate checkpoint is used.

Now suppose $p<t$. The [forward rank formula](../SeeseTransfer/Forward.md) gives a sequence of subsets of the current wires, starting full and ending empty, with total crossing rank $p$. In row-to-column notation the crossing at each step uses the chosen incoming coordinates and the complement of the chosen outgoing coordinates. The formula is the same on transposing the transfer convention. For the original transfers the product has rank $q$ since all factors are invertible. Thus for these very subsets the original sum is at least $q$.

At any changed gate, crossing rank is the sum of the unchanged bypass contribution and the active crossing rank. If either side of the active rectangle is empty, there is no change. Otherwise the modified active crossing costs one. There are at most $p$ such gates. At each of them the original active crossing rank is at most the gate size. Consequently if $q>p$ there is a noncheckpoint gate of size at least $(q-p)/p$. Here $p\ge1$ for $q>0$, since a zero cut in the modified network would also have zero original cost.

Choose that gate. At its sweep step retain exactly its incoming and outgoing wires, losing all bypasses there. Extend this selection backwards and forwards in the **original** restriction. At each preceding step specified columns of an invertible matrix are independent, so choose as many rows giving an invertible minor. At a following step use the row version. Bypasses agree as before. This gives an actual restriction of size at least $q/t-1$, in which the chosen gate is full and all previous checkpoints are still full.

### Iteration

Take $t\ge2$ at least all $N(s,2m+3)$ for $0\le m<h$. Start with the entire network and no checkpoints. At each failure to extract the matching, the number of checkpoints rises by one and the size decreases to at least $q/t-1$. Starting with $q_h$ equal to the desired final size, set $q_m=t(q_{m+1}+1)$ backwards. Initial size $q_0$ suffices. All restricted networks are described simply by marking wires. The final application of the matching formula only uses the final selections, without any record of the earlier restrictions. This proves the theorem. $\square$

## Two useful forms

If some gates already have simultaneously supplied bijections, replace them by individual gates of size one using those bijections. They need not respect the matrices. No full gate of size at least two can be one of these replacements. This operation preserves acyclicity. In particular uniformly bounded-width nonsingular gates can be handled this way if the individual formulas can be used on their disjoint port copies. Use the [balance lemma](../SeeseBalance/Blocks.md) with advice pooled on the separate port copies and quantifiers relativized to a gate.

Thus a fixed bound on the number of remaining gates met by any one route suffices for growing matchings, however many other gates there are. More generally it suffices to exclude a fixed number of full gates together in every restriction above a fixed size. One may even allow arbitrarily long chains of full gates of small size.

There is also a useful strengthening of the second alternative. Fix a further integer $a$. If the matching fails and the initial size is sufficiently large, one obtains $h$ full gates on a restriction of size at least $a$ with the following property. In each group of $a$ input wires to a full gate the rows remain independent on its restricted exits. Moreover any $a$ wires present at a single sweep interface can be extended to a size-$a$ restriction passing through all these full gates. This is the same backward and forward minor selection. No prescribed correspondence between two independently chosen interface subsets is asserted.
