# Removing a hidden matrix with few row types

The [approximation theorem](Sparse.md) can be used even when neither summand of a decomposition has a supplied description.

**Theorem.** Let the internal adjacency in a minimal linkage of order $k$ on a nonuniversal host have the form
$$
 A=E+F
$$
off the diagonal. Assume $E$ is symmetric with a diagonal completion having $p$ distinct rows, and $F$ is the adjacency of a graph of degeneracy at most a fixed $a$. The summands are external. After discarding at most $O_a(p)$ internal points the induced graph of $F$ on the remaining internal vertices is supplied by a fixed first-order test in the marked adjacency. Consequently one has an admissible approximate inverse with rank error $O_a(p)$ for a suitable diagonal. For $p=O(k)$ this gives unbounded terminal matchings as $k$ grows.

**Proof.** Work with the chosen completion of $E$ and a linear order in which each point has at most $a$ later neighbors in $F$. Neither the order nor the row classes will be parameters.

Choose a sample $S$ in $4a+1$ rounds. In each round restrict the rows of $E$ to the as yet unused columns. Select at most $p-1$ new coordinates distinguishing all distinct restricted rows. This is possible by repeatedly adding a coordinate that refines the partition until it stops changing. If two rows still differ anywhere outside the final $S$, they differ in at least $4a+1$ sample positions.

Discard $S$ and every later neighbor in $F$ of a sample point. Each remaining point has at most $a$ neighbors in $S$, since all such neighbors must be later. Discard all remaining classes of size less than $2a+1$. From each other class take $2a+1$ representatives. Pool them in a single unary mark $R$. Finally discard $R$ and every later neighbor of a representative. Denote the remaining set by $J$. There are at most
$$
 (a+1)(4a+1)(p-1)+2ap+(a+1)(2a+1)p
$$
discarded points when $p\ge1$. If the domain is empty the assertion is immediate.

For $x\in J$ call a representative eligible if its observed adjacency on $S$ differs from that of $x$ in at most $2a$ places. All representatives of its own class qualify. Every eligible representative has true $E$ row differing from that of $x$ on $S$ in at most $4a$ places. Therefore their true rows agree on $J$. For $y\in J$ at most $a$ representatives are $F$-neighbors of $y$, since those representatives must be later. Among **any** $2a+1$ distinct eligible representatives the majority of the observed bits toward $y$ therefore equals $E[x,y]$. The three marks $S,R,J$ suffice. Both the eligibility and majority tests use bounded tuples. Subtract the recovered bit from adjacency on distinct points to get $F[J,J]$.

This supplied graph excludes the biclique of side $a+1$, so it has bounded treewidth by the [sparse graph theorem](../SeeseOverlap/Foundations.md), and hence bounded rank-width. Pad it by isolates on the discarded points. The discrepancy from $A$ has a completion of rank at most $p+2|I\setminus J|$, since $E$ has rank at most $p$ and all other errors touch discarded rows or columns. Apply the bounded-width approximant argument, using diagonal freedom of the minimal linkage. $\square$

The matching statement uses nonuniversality only to deduce bounded width of the recovered sparse graph. Thus for arbitrarily large fully linked terminal sets, if every sufficiently large equal-size pair admits such a minimal witness with $p\le ck$ for fixed $a,c$, the host is universal. Otherwise the theorem gives the uniform matchings contradicting nonuniversality by [terminal synchronization](../SeeseTransfer/Terminals.md). The same reasoning admits sufficiently slow superlinear growth of $p$ by the growing-error bound.
