# Integral generation by small exchanges in dense multipartite hypergraphs

Take $k\ge2$ parts of size $n\ge2k$. Let $E$ be a set of transversal edges, written as tuples. Suppose each vertex is in at most $\Delta$ missing edges and

$$
k\Delta < (n-k-1)_{\underline{k-1}},
\qquad (3k-1)\Delta < (n-2)^{k-1},
$$

where the underline denotes a falling factorial. Let $A$ take edge weights to their vertex sums. Write $[e]$ for a unit vector and $[M]$ for a matching indicator. A switch is $[M]-[M']$ for perfect matchings with at most $k$ rows replaced.

**Theorem.** Every integral $z$ with $Az=0$ is a sum of at most $(2k+2)\|z\|_1$ switches, counting repetitions. Moreover

$$
\operatorname{span}_{\mathbb Z}\{[M]\}=\{z\in\mathbb Z^E:Az=c\mathbf1\text{ for some integer }c\}.
$$

Both generation statements hold over every field with scalar coefficients. The size $k$ cannot be reduced uniformly even if the fraction of missing edges through each vertex tends to zero. Generation is in the additive group. Intermediate sums need not be matching indicators.

## Completion

Every collection of at most $k$ disjoint allowed rows extends to a perfect matching. After fixing them, let $N\ge n-k$ vertices remain per part. Among all permutations aligning the remaining columns choose one minimizing the number of forbidden rows. If a row is bad, put it first and choose $k-1$ further rows in uniformly random order without replacement. On these $k$ rows cyclically shift the columns by $0,1,\ldots,k-1$ respectively. Each new row has one fixed vertex from the bad row. Its other entries are indexed by a uniformly ordered injection of $k-1$ positions into the other $N-1$ rows. Different injections give different tuples. Thus its chance of being forbidden is at most $\Delta/(N-1)_{\underline{k-1}}$. The union bound gives a choice with all rows allowed, contradicting minimality.

Consequently two allowed collections of at most $k$ disjoint rows using the same vertices can be compared by one switch using the same completion.

## A bounded identity for a single edge

Fix an allowed edge $o$. For column $j$ and vertex $a\ne o_j$, choose a background $X$ of the other coordinates allowing both $(a,X)$ and $(o_j,X)$, possible since at most $2\Delta$ backgrounds fail. Set

$$
U_j(a)=[(a,X)]-[(o_j,X)],\qquad U_j(o_j)=0.
$$

Changing the background to any other valid one changes this difference by at most two switches. Indeed at least $(n-2)^{k-1}$ backgrounds are coordinatewise disjoint from both, and at most $2\Delta$ fail. With a valid intermediate background each comparison swaps the two column entries on disjoint rows. Completion makes this a switch.

For every allowed edge $e$ we claim that

$$
R_e=[e]-[o]-\sum_j U_j(e_j)
$$

is a sum of at most $2k+2$ switches. Choose $k-1$ auxiliary rows by independently sampling in each column an ordered list of distinct vertices avoiding the entries of both $e$ and $o$. Consider these auxiliary rows and the two cyclic rearrangements from the completion proof, one with first row $e$, one with first row $o$. Each auxiliary row has probability at most $\Delta/(n-2)^{k-1}$ of being forbidden by conditioning on its first vertex. Each rearranged row has the same bound since one vertex is fixed and the others are independent across columns. There are $3k-1$ rows to check. The second inequality ensures a simultaneous allowed choice.

Each rearrangement costs one switch. Subtract their identities to cancel the auxiliary rows. Corresponding output rows differ only in the column supplied by the first row, with each column occurring once. Replacing these differences by the chosen $U_j$ costs at most two switches per column. This proves the claim.

For $Az=0$ we have $\sum_e z_e=0$ by summing any part. All unary terms cancel as well, so $z=\sum_e z_e R_e$. This proves the bound. For common marginal $c$, subtract $c[M]$ for one perfect matching and apply the identity. The converse follows by taking marginals. The argument uses no division.

## Sharpness and a consequence for measurements

Fix $o$ and delete all other edges meeting it in at least two vertices. At a vertex of $o$ at most $(k-1)n^{k-2}$ edges disappear. At any other vertex at most $\binom{k-1}{2}n^{k-3}$ disappear for $k\ge3$, and none for $k=2$. Thus the hypotheses hold for fixed $k$ and large $n$. Complete $o$ and cyclically rearrange it with $k-1$ other rows. Every new row meets $o$ once. A switch removing $o$ must use at least $k$ replacement edges to cover its vertices. Hence all smaller switches vanish in its coordinate while this difference does not.

Over any field, two weight tensors give identical sums on every perfect matching precisely when their difference on $E$ has the form

$$
h(e)=\sum_j u_j(e_j),\qquad \sum_{j,a}u_j(a)=0.
$$

Indeed annihilating all switches forces $h(e)=h(o)+\sum_j\langle h,U_j(e_j)\rangle$ by the bounded identity. Absorb the constant in the first column and evaluate on a matching. Conversely the displayed condition suffices by summation. The kernel of the unary parametrization consists of constants on each part summing to zero, by comparison on common backgrounds. The total constraint removes one further dimension, since a potential supported at one vertex has total one. Thus the matching span has dimension $|E|-k(n-1)$, including when the characteristic divides $n$.

For an arbitrary allowed family, even outside the density regime, let $B$ be its matching span over a finite field. A public program may accept a matching and return its sum against a private tensor, rejecting invalid inputs. Under circuit indistinguishability obfuscation, equal-size padded programs for weights differing by $B^\perp$ have indistinguishable releases. For the dense family the theorem gives the explicit unary description. In fact a basis of sums already suffices there without obfuscation. One can use one matching and all the matching pairs in the identities for $R_e$, at most $1+2(2k+2)|E|$ matchings before extracting a basis.

The conditional program statement also applies to a succinctly specified subfamily with an efficient membership circuit, where no basis is supplied. For a uniform weight vector $w$ and a linear query $b\notin B$, its answer is computationally hidden even given the program. Choose $h\in B^\perp$ with $\langle b,h\rangle=1$. Replace the obfuscation of $w$ by that of $w+rh$ for an independent uniform scalar $r$, keeping the original answer. The programs agree everywhere. The shifted input is uniform independent of $r$, and the original answer is its shifted answer minus $r$, hence independent uniform given the shifted input. This uses nonuniform security for polynomial-size encodings, allowing $h$ as advice and fixing the sampled pair and auxiliary answer if a distinguishing gap persists. No efficient basis finder is presumed.

[Sources and conditional assumptions](README.md)
