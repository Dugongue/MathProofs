# One computable graph and the gap between existence and computability

**Theorem.** There is a specific computable countable graph of maximum degree four with computable neighbor lists which admits a proper three-coloring. It admits a **computable** proper three-coloring exactly if Seese's conjecture for finite graphs is false. The graph is given by the rules below, with any standard effective enumeration of programs.

The construction also gives a computable countable system of clauses of length at most three with the corresponding property for computable satisfying assignments. Only finite SAT tests enter its definition. A finite graph alone cannot separate existence of a coloring from existence of a computable one.

## A binary tree that prevents indefinite delay

Let $K$ be the tree of binary strings $\sigma$ for which, at each $i<|\sigma|$, if program $i$ on input $i$ halts within $|\sigma|$ steps with bit $v$, then $\sigma(i)\ne v$. Indices start at zero. This tree is decidable by the bounded test and closed under prefixes. It has strings of every length, and has a path by choosing opposite bits whenever the corresponding program eventually returns a bit. No path is computable because a program computing it would fail at its own index. This is the standard diagonal construction of a computable binary tree with no computable path.

Use a stream over three symbols $0,1,\#$, with the last symbol a delimiter. Between delimiters require that the bits, including any unfinished last run, form a string of $K$. Every completed run of length $l$ contributes the positive integer $l+1$. At every delimiter require the resulting sequence of completed lengths plus one to be nondecreasing and the finite test $\Phi$ of [the envelope theorem](Envelopes.md) on that sequence to be satisfiable. Finite string validity is decidable by definition and is prefix closed. For an initially empty run there is no preceding delimiter.

There is an infinite valid stream, for example any path in $K$ with no delimiters. A computable stream must have infinitely many delimiters, otherwise its tail would compute a path in $K$. Thus a computable stream yields a computable schedule on which every finite test succeeds. Conversely, given such a schedule, use the lexicographically first string of $K$ of each prescribed run length, followed by the delimiter. This is computable since only finite strings of specified lengths are required. By the envelope theorem a computable stream exists exactly in the counterexample case.

## Clauses with effective incidence lists

Use two bits per symbol, forbidding the unused code. At stage $n\ge1$ give each of the first $n$ symbols fresh variables, constrain the first $n-1$ codes to equal the preceding stage's corresponding codes and forbid each invalid string of length $n$ by a clause ruling out its bit pattern. Use binary gates as in the finite construction to obtain clauses of length at most three. Delete tautologies and pad shorter nonempty clauses by repetition as necessary. No empty clause is needed since every length has a valid string.

Variables and clauses have computable indices and local incidence lists. A variable of a stage can appear only at that stage and the next. Every solution reads off a unique stream of compatible prefixes. A stream supplies a solution by evaluating the finite gates. Both translations preserve computability. Gate truth-table constraints may always be used before padding, so there is no infinitary choice hidden in the reverse direction.

## A three-coloring with a bounded degree

Use colors denoted by $0,1,*$. Begin with the following presentation allowing unbounded degrees. Use a reference triangle for the three named colors. For each variable use two adjacent vertices, both adjacent to the reference $*$. They realize complementary bits. For each three-literal clause $(a\lor b\lor c)$ introduce a fresh bit $z$ and impose
$$
 \operatorname{NAE}(a,b,z),\qquad \operatorname{NAE}(\neg z,c,0),
$$
where NAE means the three bits are not all equal. If $a=b=0$ the first forces $z=1$ and the second requires $c=1$. If $a=b=1$ choose $z=0$. If they differ, $z=0$ works for either $c$. Implement NAE by three new mutually adjacent vertices, each additionally adjacent to its respective input. Equal inputs leave only two colors. For mixed inputs assign the minority position the opposite bit and the two majority positions the minority bit and $*$, in either order. This proves both implications including repeated literal positions. A computable solution extends by first valid local choices. Any computable coloring reads out an assignment using the reference triangle.

Finally index the vertices of this preliminary graph effectively by natural numbers, using the finite stage descriptions. Adjacency is decidable, even at the reference vertices. For each old vertex $v$ use a sequence of vertices $a_{v,0},a_{v,1},\ldots$ and separate ports $p_{v,i}$, $i\ge 0$. For each $i$ take two adjacent fresh vertices and join both to all three of
$$
 a_{v,i},\quad a_{v,i+1},\quad p_{v,i}.
$$
These three must have the same color, and for equal colors the remaining two colors complete the gadget. Thus all ports and sequence vertices for $v$ have one color. For each old edge $vw$ join $p_{v,w}$ to $p_{w,v}$. Each sequence vertex has at most four neighbors, each port has two gadget neighbors and at most one external neighbor determined by one old adjacency test, and each fresh vertex has four neighbors. The indexing and neighbor lists are computable by finite tuple coding. Using the old color on all ports and sequence vertices and completing each gadget, or reading off the initial sequence vertices, preserves computability. This proves the theorem.

There is also an exact description relative to an arbitrary oracle. The oracle computes a proper three-coloring if and only if it computes either a path through $K$ or a nondecreasing schedule satisfying every finite test. Indeed all coding and decoding steps are effective. If the decoded stream has only finitely many delimiters, the finite starting position of the final run can be hardwired into a program using that oracle. No uniform decision between the two alternatives is needed. Conversely a path alone gives a valid stream without any delimiters, and the schedule construction works relative to the oracle.

Noncomputable colorings obtained by ceasing to emit delimiters need not give a counterexample. The theorem locates the exact question in computable colorability of this particular graph. It makes no assertion that undecidability of a general coloring problem decides this instance.
