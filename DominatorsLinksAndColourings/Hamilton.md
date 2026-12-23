# Second Hamilton cycles from local sparsity and chord degrees

[Fleischner's conjecture](https://www.openproblemgarden.org/op/4_connected_graphs_are_not_uniquely_hamiltonian) asks for a second Hamilton cycle in every 4-connected Hamiltonian graph. We give a sufficient condition allowing adversarial deletions of chords and derive a multiplicity bound. The unrestricted conjecture remains open here.

Let $G$ be a finite simple graph with a Hamilton cycle $C$. Call the edges of $C$ red and the other edges green. Choose a nonempty set $A$ independent on $C$, and put $B=N_C(A)$. Let $F$ consist of all edges between $A$ and $B$. For $b\in B$ let $d_b$ count green neighbours in $A$, and put
$$
D=\sum_{b\in B}(2-d_b)_+,\qquad x_+=\max(x,0).
$$

**Theorem.** Fix $0<\eta<1/3$ and an integer $1\le s\le |A|/2$. Suppose every set $X$ of at most $3s$ vertices spans at most $(1+\eta)|X|$ edges of $F$. If
$$
D<(1-3\eta)s,
$$
then for any set of $h<(1-3\eta)s-D$ forbidden green edges, there is a Hamilton cycle distinct from $C$ avoiding the forbidden edges. Every change can be confined to $F$.

For example, when $C$ has even length and $A$ is one alternating class, in a graph of minimum degree at least four, $D$ is at most twice the number of chords internal to the other class. This follows by counting their incidences there. In this case we can therefore tolerate linearly many internal chords in that class if the sparsity hypothesis holds up to a linear scale with enough slack. There is no restriction on chords internal to $A$.

## Deleting deficient neighbourhoods

Omit the forbidden green edges. The deficit for the remaining graph is at most $D+h$. Start with $S=A$. Whenever a vertex $b$ has a red neighbour in $S$ but no remaining green neighbour there, record $b$ and delete all its red neighbours from $S$. This vertex cannot be recorded twice.

Suppose there are at least $s$ steps. Let $W$ be the first $s$ recorded vertices and let $U$ be the vertices deleted in those steps. In the original graph, every red edge between $W$ and $A$ ends in $U$, and every remaining green edge between them ends in $U$ as well, since its endpoint was gone before the step that recorded its neighbour. At least $|U|$ red edges and at least $2s-D-h$ green edges are consequently present in $F[U\cup W]$. Thus
$$
e_F(U\cup W)-|U\cup W|\ge s-D-h>3\eta s .
$$
Since $|U|\le2s$, this contradicts the hypothesis. Also $S$ cannot be exhausted in fewer than $s$ steps, since each step removes at most two vertices and $|A|\ge 2s$.

## Parity at the surviving boundary

The nonempty final set $S$ is independent on $C$ and every red neighbour of $S$ has a remaining green neighbour in $S$. We apply the path version of [Thomassen's parity lemma, stated as Lemma 1 in *Few hamiltonian cycles in graphs*](https://backoffice.biblio.ugent.be/download/01J30GZBXP5CVXAG367GNBW05T/01J30H0YD3ESAC0E88SDK9M429#page=7). Here are the details for this setting.

Keep $C$ and just one remaining green edge from each vertex of $N_C(S)$ into $S$, obtaining $H$. The components of $H-S$ are exactly $|S|$ paths, possibly singletons, and each path endpoint has degree three in $H$. Fix $a\in S$ and a red edge $ab$. Every spanning path starting with $a,b$ traverses each component of $H-S$ in a single run and ends outside $S$. Indeed each component needs at least one run, and each run is preceded by a distinct vertex of $S$. In particular the final vertex is a path endpoint of $H-S$.

Form a graph on these spanning paths. For a path ending at $x$, take any neighbour $y$ of $x$ other than $a$ or the immediate predecessor of $x$, and reverse the suffix strictly after $y$, using the edge $yx$. This preserves the initial edge, and is reversible at the same pivot. Different pivots give different new endpoints. Thus the degree of this path in the rotation graph is
$$
3-1-\mathbf 1_{\{xa\in E(H)\}} .
$$
The odd-degree paths correspond bijectively by closing at $a$ to Hamilton cycles of $H$ containing $ab$. Their number is even and includes $C$, proving the theorem. All edges of $C-S$ survive since each component is traversed intact. In particular every changed edge lies in $F$.

## Counting different cycles

Let $g$ be the girth of $F$. Under the theorem's assumptions $F$ has a cycle, as follows also from the ensuing symmetric difference argument. Put
$$
h=\lceil (1-3\eta)s-D\rceil-1,\qquad m=2|B|.
$$
Then the number of Hamilton cycles other than $C$ is at least
$$
\max\left\{h+1,\ \exp\left(\frac{hg}{2m}\right)\right\}.
$$

Indeed for each $b\in B$ prune the green edges into $A$ down to at most two, retaining exactly $\min(d_b,2)$. This preserves the deficit and cannot violate sparsity. The graph consisting of $C$ and these chords has a second Hamilton cycle even after any $h$ of the retained chords are forbidden. Thus at least $h+1$ alternatives exist, since a choice of one green edge per alternative would otherwise hit all of them.

There are $M=2|B|-D\le m$ retained chords. Each alternative differs from $C$ on a nonempty even graph contained in $F$, which contains a cycle and so has at least $g$ edges. Exactly half the differing edges are green. Consequently forbidding $h$ uniformly chosen distinct retained chords leaves any particular alternative with probability at most
$$
(1-g/(2M))^h\le\exp(-hg/(2m)).
$$
At least one survives every choice, giving the second bound by expectation.

Finally, the local sparsity hypothesis itself follows whenever
$$
3s<(1+2\eta)^{\lfloor(g-1)/2\rfloor}.
$$
Indeed any violating set would induce a graph of average degree above $2+2\eta$ and girth at least $g$, contradicting the [irregular Moore bound of Alon, Hoory and Linial](https://web.math.princeton.edu/~nalon/PDFS/ahl1.pdf). This yields a sufficient condition solely in terms of the two colour classes, chord degrees and girth of the crossing graph.

