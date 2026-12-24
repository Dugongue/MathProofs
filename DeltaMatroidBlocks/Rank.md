# Matroid intersection with a choice of local witnesses

This is a reduction for Boolean edge constraints. The [block theorem](Blocks.md) constructs its auxiliary relations directly from a delta-matroid. The graph may be nonplanar with parallel edges. Each vertex tests the word on its ordered ports, and an edge carries the same bit at both ends.

We use symmetric exchange as in [Kazda, Kolmogorov and Rolínek](https://arxiv.org/abs/1602.03124), abbreviated KKR. From a feasible word toward another, a requested differing bit can be flipped alone or with a second differing bit, retaining feasibility. The boundary relation of a network of delta-matroids is empty or a delta-matroid by composition. Binary equality vertices can make exposed ends distinct. Pins and free ends are internal operations of the reduction.

## 1. Local data

At each distinguished site $i$ separate the ports into a core $x_i$ and controls $y_i$. There are no restrictions on the wiring between sites. Omit $i$ in local definitions.

Take a delta-matroid $H(x,M)$ with $M$ the support on a finite set of auxiliary marker bits. Fix $h\ge1$. For every admitted core $x$ the maximum size of a feasible $M$ must be $h$ or $h-1$. Call the former cores regular and the latter exceptional. Each size-$(h-1)$ set $B$ is a type with a specified test $P_B$ on the controls. The original site accepts if

* the core is regular, with arbitrary controls, or
* the core admits a type $B$ with $y\in P_B$.

Cores with no witness are excluded. All other vertices of the graph are delta-matroids.

The regularity bit $r$ can be attached by requiring some $M$ with $|M|=h-1+r$. This table is a delta-matroid by composition with the fixed-cardinality relation $|M|+(1-r)=h$. Imposing $r=1$ requires regularity. Leaving it free requires just admission.

For each union $A$ of tests actually used below, require that the following table be a delta-matroid. The output $s=0$ permits every control word and $s=1$ permits exactly $A$. Empty unions are allowed.

**Theorem.** For a fixed library, feasibility reduces to polynomially many queries on networks using the following relations and operations along with the undistinguished vertices.

1. Require core admission or regularity, or require some specified subset of markers of $H$ to be one, projecting out the rest.
2. Impose a union $A$ on the controls or leave them unrestricted.
3. Pin or project individual ports.

A polynomial-time witness algorithm for these networks gives witnesses in the original network. In particular no simultaneous guess of types at all sites is needed.

## 2. Boundary matroids

For a nonempty delta-matroid on exposed bits the downward closure of the supports is a matroid. From a maximum support toward any support one can exchange in any prescribed new element. Maximal size forces a swap dropping an element outside the target. Repetition embeds every support in a maximum support. On maximum supports the same rule is dual basis exchange. Independence queries thus ask only for simultaneous pins to one. See also the [disjoint clause argument](../MixedParityEdgeCSP/Four.md#2-freeing-one-end-of-an-edge).

Install the regularity outputs at all sites. Initially leave the controls free. At processed sites install the control test with output $s$ described above, using a union chosen by the algorithm. The ground set consists of the exposed bits $r$ and existing $s$. Reject if the initial boundary is empty. Adding a test preserves the matroid on old elements since the new output is unrestricted. In the proof we may alternatively expose previously free individual controls with either sign. These extensions preserve the old matroid too. No control bit is copied.

Say that an independent set $S$ forces $r_i$ off if $r_i\notin S$ and $S\cup\{r_i\}$ is dependent. Then every realization imposing $S$ at one has an exceptional core at $i$. A type is available there if it can occur with $S$ imposed.

**Invariance lemma.** The list of available types at $i$ is identical for all independent sets forcing $r_i$ off. The list persists on adding new control tests or exposing previously free controls.

Replace $r_i$ by the actual marker group $M_i$ of $H_i$ and take the resulting boundary matroid $N$. Deleting these markers gives the old matroid with $r_i$ deleted, since both unrestricted local choices mean admission. In $N$ contracted by $S$, the rank on $M_i$ is exactly $h_i-1$, and its bases there are precisely the available types. Indeed every realization can provide that many markers, and one more would give regularity.

Extend $S$ to a basis avoiding $r_i$. The rank on $M_i$ stays $h_i-1$ throughout. No subset of $M_i$ can lose rank in this process. For nested independent sets $S\subseteq T$ write $r_N$ for rank in $N$. Equality of the two contracted ranks on $M_i$ says that $T\setminus S$ adds its full size even over $S\cup M_i$. It therefore adds its full size over $S\cup B$ for every $B\subseteq M_i$ by submodularity.

Bases avoiding $r_i$ are connected by swaps in the deletion. For successive bases $J+a,J+b$, the elements $a,b$ are parallel in $N/J$. Both add one to $J$ and together they still add only one, by the common deletion and maximality of the bases. They therefore have identical effects on ranks of subsets of $M_i$. This proves invariance. Adding control markers keeps the previous forcing set and its possible types unchanged, because the new bits need not be imposed. Apply invariance in the enlarged matroid.

## 3. Simultaneous choices and minimum exceptions

We compare systems at successive stages. An unprocessed site has its original rule, and a processed one admits every regular core and every exceptional core whose controls pass the chosen union. This latter rule is the clause $r_i\lor s_i$ on the two marker tables.

Suppose such a system has a solution. Minimize the number of exceptional cores. Form an independent set $S$ in a boundary matroid by imposing regular markers at all regular sites, control tests at processed exceptional sites, and the exact control words at unprocessed exceptional sites by newly exposed signed ports.

Every exceptional $r_i$ is forced off. To prove this replace all exceptional regularity bits at once by their marker groups $M_i$ and contract $S$. At each exceptional site select one actual type, satisfying its test where required. Their union is independent of size
$$
                      k=\sum_{i\text{ exceptional}}(h_i-1).
$$
If a repair to regularity were possible at any of these sites with $S$ imposed, the rank of the union of the groups would be at least $k+1$, since each other admitted core supplies at least $h_j-1$ markers. By matroid augmentation, the particular independent union already selected extends by a marker in some group. That group now becomes regular. At each other group either the core becomes regular too or its selected type is still supported. The pinned controls still work, and all previously imposed control tests still hold. This contradicts minimality.

Conversely, once the exceptional sites are forced off under $S$, the ranks of their groups are individually $h_i-1$ and the total rank is $k$. The matroid restricted to their union after contraction is a direct sum on those groups. Indeed a union of individual bases spans all groups and has size $k$, hence is a basis. The individual rank calculations agree with those using one exposed group at a time by projecting the other groups. Thus arbitrary individually available types can be realized simultaneously.

## 4. Processing one site

Choose an unprocessed $r_i$ that is not a coloop, meaning some basis avoids it. Find such a basis by greedy extension in the deletion. For this basis list the available types at $i$ by imposing each candidate set of $h_i-1$ markers in turn. Put
$$
                         A_i=\bigcup_{B\text{ available}} P_B .
$$
Replace the original rule at $i$ by the processed rule with this test.

In **both** directions use the matroid from immediately **before** this step and take a minimum-exception witness on the given side of the comparison. If $i$ is regular the same witness works. Otherwise impose all requirements of Section 3, counting only previously processed sites as processed and pinning the entire actual control word at $i$. In particular the new test bit at $i$ is not simultaneously present. The minimum-exception argument applies on either side. On the after side an exceptional core at $i$ can change freely among exceptional cores under its fixed control word, since that word passes the union. A change to regularity is always permitted.

The old list at $i$ persists in this extension and $S$ forces $r_i$ off. From the before side the actual type therefore certifies the union. From the after side pick a type in the old list whose test accepts the pinned word. By Section 3 it can be combined with the previously chosen types at every other exceptional site. The resulting realization works on the before side. It is found by a single lower-level query with all selected marker sets imposed, earlier active tests retained and the specified control pins. This is why the test at one site may depend on the type, even if different types make incompatible demands on the same controls.

## 5. Termination and witnesses

At termination every unprocessed $r_i$ is a coloop. A solution supplies an independent selection hitting all processed clauses by taking true markers. All remaining regular markers can be added simultaneously because they are coloops. Conversely a selection also imposing these regular markers gives an actual solution of the last system. Intersect the boundary matroid with the partition matroid allowing at most one representative per processed clause and one per required singleton. Full size decides the question by polynomial-time matroid intersection.

For reconstruction we need minimum-exception witnesses at intervening steps. The two arguments in Section 4 prove equality of the minimum counts, since in each direction the same set of exceptional sites can be retained for a minimum witness. At the last step maximize the number of regular representatives subject to full size, by [weighted matroid intersection](https://homepages.cwi.nl/~lex/co/). This indeed minimizes exceptions. Whenever a processed site has a regular core the realizing assignment can select its regular marker instead of its test marker, since the control test may be dropped. At unprocessed sites choose all regular markers, which costs no regular representative elsewhere by the coloop property. Any realization of an optimal selection therefore has the desired minimum. Reverse Section 4 one site at a time.

There are at most as many steps as sites. Rank and availability tests, matroid intersection and back substitution use polynomially many lower-level queries for a fixed library. In particular the reduction need not enumerate solutions to a partially processed system.
