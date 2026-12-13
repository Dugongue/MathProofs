# Six-regular vertex-critical graphs in every order 60 + 40j

**Catalogue 592.** [Skottová and Steiner](https://arxiv.org/abs/2508.08703) ask for a six-regular four-chromatic graph all of whose vertices are critical and none of whose edges are critical. [Alex Chan's order-60 example](https://doi.org/10.7910/DVN/PULBFB) already answers existence. We extend its [explicit construction](https://github.com/alexgocardinal/dirac-critical-graph#explicit-graph) to infinitely many orders. We also rule out all abelian Cayley graphs.

## The family

For every $h=6,10,14,\ldots$, use pairs $(e,i)$ modulo $2h$ and 5 respectively. Multiply by
$$
(e,i)(f,j)=(e+f,i+2^e j).
$$
This is a semidirect product because $4\mid2h$ and $2$ has order four modulo five. Join each element to its right translates by
$$
 (1,0),\quad(-1,0),\quad(h-1,1),\quad(h+1,2),\quad(h,0),\quad(h,3).
$$
These are six distinct nonidentity elements. The first and second are inverses, as are the third and fourth since $2^{h-1}=2\bmod5$. Both remaining generators are involutions since $2^h=-1\bmod5$. The graph is simple, undirected and vertex-transitive by left multiplication. The first and third generators generate the group by canceling the first coordinate of the third with a power of the first.

It suffices to show that deleting the identity permits a three-coloring and that **every** such coloring gives its six neighbors two copies of each color. This excludes a three-coloring of the whole graph and even of the graph with any one edge at the identity deleted. Restoring the missing vertex with a fourth color proves the upper bound. A two-coloring of the punctured graph would violate balance. Transitivity gives all other deletions.

## Ten vertices per layer

At integer layer $a$ take two sides $s=0,1$, with position $i$ modulo five, representing
$$
 (a+sh,2^{a+sh}i).
$$
Adding $h$ to the layer exchanges the sides. Use layers $0,\ldots,h-1$ and close the strip with this exchange. By multiplication the neighbors within a layer of $(s,i)$ are
$$
 (1-s,-i),\quad(1-s,-i-3).
$$
The neighbors in the next layer are
$$
 (s,3i),\quad(1-s,-3(i+2)).
$$
The other two are incoming edges. These rules are independent of $h$. Number positions by $5s+i$.

Let $R$ be the Boolean adjacency matrix on all proper three-colorings of one full layer, testing the forward edges. List the proper colorings $w$ of layer zero with position 0 missing and position 1 colored zero by global color permutation. Write $\tau w$ for its exchange of sides. For each $w$, choose complete layer colorings $u,v$ with admissible steps $w\to u$ and $v\to\tau w$. Record the triple $(u,v,b)$, where $b$ states whether the neighbors of the hole are balanced. These comprise the two same-layer neighbors, the outgoing neighbors in $u$ and the incoming neighbors to position **5** of $\tau w$ from $v$. Remove duplicate triples. The triple occurs in an actual punctured coloring exactly when $(R^{h-2})_{uv}=1$ under Boolean multiplication.

## Finite verification

The [complete verifier](Check-Dirac.py) enumerates $3^{10}$ full assignments and $3^8$ normalized punctured assignments, obtaining 1,026 full states, 256 punctured states, 300 directed transitions and 612 triples. It starts with identity rows as bit sets and replaces each row by the union of the previous rows indexed by its successors. By induction the resulting rows give exactly $R^t$ after $t$ iterations.

| $t$ | Unbalanced triples present | Balanced triples present |
|---:|---:|---:|
| 4 | 0 | 2 |
| 8 | 0 | 2 |
| 12 | 0 | 2 |
| 15 | 24 | 8 |
| 16 | 0 | 4 |
| 17 | 24 | 8 |

The verifier compares every row and finds **$R^{17}=R^{15}$**. Equality of the counts alone would be insufficient. Multiplying this identity on the right gives period two for every exponent at least 15. Hence for every positive multiple of four the table gives a balanced witness and rules out every unbalanced witness. Since $h-2$ ranges over exactly these exponents, the result follows for every claimed order.

## An obstruction for abelian groups

Suppose instead that a finite abelian group with inverse-closed generating set $S$ of size six gives such a graph. Take a proper three-coloring after deleting zero, with colors modulo three. Every color must occur at least twice on $S$, since a missing or singleton color would extend after deleting at most one edge. Thus each occurs twice.

Join distinct directions $a,b\in S$ in an auxiliary graph unless $b=-a$. For each such pair take the two-step path $a,a+b,b$ in the punctured graph. Assign each step the unique sign $\pm1$ equal to its color increment modulo three and write $d(a,b)$ for the sum. This is antisymmetric and belongs to $\{-2,0,2\}$. A closed four-step walk has total zero, since its sum is even, divisible by three and at most four in absolute value.

Every triangle $a,b,c$ of directions has zero total. If $a+b+c\ne0$, join the three pair sums to $a+b+c$. The three resulting four-step walks prove the assertion by cancellation. If $a+b+c=0$ and all are involutions, the four elements $0,a,b,c$ form a clique of size four, contradicting criticality at any vertex outside it. Otherwise relabel to have $2a\ne0$. The walk
$$
 -c=a+b,\quad a-c,\quad 2a,\quad a-b,\quad a+c=-b
$$
uses nonzero neighbors of $a$, with consecutive vertices adjacent by the relation. They use just the two other colors, so the endpoints have equal color. Negating the entire walk gives equal colors at $b,c$. Their two-step increment is zero, and the triangle total is an even multiple of three of absolute value at most four.

The auxiliary graph is complete minus a matching. Every cycle splits along chords into triangles and chordless squares, since each vertex misses at most one other. For a chordless square the missing edges pair up its four vertices, so an outside direction joins all four, decomposing the sum into triangle sums. Consequently the increments integrate to even integer heights on $S$, with residues giving the colors after adding a constant. Nonopposite directions differ by at most two in height. The total range is at most four by diameter two. A range at most two uses at most two colors. A range of four forces every minimum to be opposite every maximum, making both extreme vertices unique. Their colors then occur only once each. Both cases contradict balance.

The abelian obstruction is a written proof. The infinite family uses the finite computation above, which was run independently of the order-60 certificates.
