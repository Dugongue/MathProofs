# A census criterion for extending finite edge prescriptions

Let $d\ge2$. In a simple $d$-regular bipartite graph consider two problems on finite lists of edges.

* Decide whether prescribed colors extend to a proper edge coloring with $d$ colors.
* For fixed $1\le k<d$, decide whether prescribed inclusions and exclusions extend to a $k$-regular spanning subgraph.

These concern a fixed graph with decidable vertex set and computable neighbor lists. The ordinary existence questions follow from finite bipartite edge coloring and compactness. For the logical strength of edge coloring see [Mummert](https://arxiv.org/abs/2008.12694). For distinctions between computable and measurable solutions see [Bowen, Conley and Weilacher](https://arxiv.org/pdf/2408.09597#page=3) and [Berlow, Bernshteyn, Lyons and Weilacher](https://arxiv.org/pdf/2501.17445#page=9).

**Theorem.** Fix any computable $h\colon\mathbb N\to\mathbb N$, without a monotonicity assumption. Allow graphs as above on binary words, with at most $h(n)$ vertices of length $n$ and adjacent lengths differing by at most one.

1. If $\liminf_n h(n)<\infty$, all the extension problems are decidable on every such graph. Every extendible prescription has a computable extension.
2. If $h(n)\to\infty$, a single such graph has every extension problem of Turing degree $\mathbf 0'$, even on prescriptions of at most $d$ edges. Yet every extendible prescription has a computable extension. If $h$ is polynomial-time computable on unary inputs, vertex recognition, neighbor lists and the individual extensions can all be taken polynomial-time, including an explicit proper $d$-edge coloring.

The decisions in part 1 are graphwise. The efficient extensions in part 2 are individual solutions and do not give a uniform procedure to find them.

## 1. Decidability from recurrent small cuts

More generally, suppose a computable increasing exhaustion by finite vertex sets has at most $B$ crossing edges at infinitely many stages, for some fixed $B$. Enumerate just those stages. In the length exhaustion, at most $d h(n)$ edges cross the cut after length $n$.

A state at a selected cut labels its crossing edges by colors, or by inclusion bits in the factor problem. Call a state dead if no labeling on the outside satisfies all vertex constraints there with this boundary. Death can be enumerated uniformly. Search successively larger finite portions of the outside for impossibility, allowing free boundary labels at the far edge. If no finite obstruction exists, compactness of the product of the finite label sets gives a solution.

There are at most $d^B$ states. Let $r$ be the largest number of dead states occurring infinitely often as the exact count. Hardwire $r$ and a threshold beyond which no selected cut has more than $r$ dead states. Given a finite prescription, dovetail the death searches on all selected cuts past that threshold with both endpoints of each prescribed edge inside. Some cut eventually displays $r$ distinct dead states, and these are its entire dead list. This also works for $r=0$.

Check the finite inside with the prescription and each remaining state by exhaustive search. Success for some state is exactly global extendibility, since the common state is the only information needed for gluing. Repeatedly choose a feasible label for the next edge to obtain a computable solution. The same argument works for any computable vertex constraints over a fixed finite alphabet on the edges.

## 2. A graph whose finite prescriptions detect halting

Take $h(n)\to\infty$. Use an enumeration of programs with a fixed universal simulator, and let program $e$ run on its own index. Put $C=4d^2+2$. Say $e$ is active at length $n$ if
$$
 n\ge e+c,\qquad h(n)\ge C(e+1),\qquad
 \text{program }e\text{ has not halted within }n\text{ steps}.
$$
Here $c$ is a sufficiently large coding constant. For each $e$ make a separate graph for each maximal nonempty interval of consecutive active lengths, called a run.

Use blocks $K_{d,d}$ with the edge between the two distinguished vertices removed. On each of $d$ arms place two blocks at each length of the run. Chain them in the following order. Traverse the first copies in decreasing length and then the second copies in increasing length. Each link joins the distinguished left vertex of one block to the distinguished right vertex of the next. The **middle** link on each arm joins the two blocks at the least length.

For a finite run add two centers at its greatest length. Join a left center to all $d$ distinguished right vertices at the beginning of the chains, and a right center to all distinguished left vertices at their ends. An infinite run simply gives $d$ doubly infinite chains.

This is a simple regular graph of degree $d$. At a given length each active index uses at most $C$ vertices, so the budget holds. Names consist of a unary index, delimiter, constant-size location fields and zeroes to the specified length. The fields identify block copy, arm, side and local vertex, or a center. Only the current length and its immediate neighbors need active tests. All adjacency length changes are at most one. If $h$ is efficient on unary inputs, these operations take polynomial time in the word length.

There is a direct proper coloring. Give all links of each arm, including its center edges if present, the arm number as color. Inside each block use the difference modulo $d$ of the two local indices, with both distinguished vertices numbered zero, permuting colors to give the removed edge the arm color. Taking any $k$ colors gives a factor.

## 3. The extension test

At the first length of a run prescribe the same color on all $d$ middle links. In the factor problem prescribe exclusion of all of them. Either prescription extends exactly for an infinite run.

Indeed, at every block the entering and leaving links must have equal colors, or equal inclusion bits. Count incidences of one color, or of selected edges, on the two sides of the block. Their internal contributions coincide, so the link contributions coincide too. At a center all colors must occur, or exactly $k$ links must be selected. This excludes the prescriptions in a finite run. On doubly infinite chains one can independently permute the direct coloring on each arm, giving the desired common color or a color outside the chosen $k$.

With an extension oracle, simulate program $e$ and scan lengths for a halt or the start of a run. Query at each start. An affirmative answer proves nonhalting. A negative answer permits continued scanning. If the program never halts then $h(n)\to\infty$ ensures there is a final infinite run, even without a computable bound on its start. This decides halting. Conversely nonextension is computably enumerable by finite obstruction search, proving the exact degree.

Finally, fix any extendible finite prescription and one extension. Keep its restriction on each touched finite run, a finite table. On each touched infinite arm retain its constant link label and the finitely many internal block labelings touched by the prescription. Elsewhere on that arm fill blocks by the difference coloring with a suitable color permutation, taking $k$ colors for a factor. Use the direct solution on all remaining arms and runs. Each affected infinite arm is identified by an index, its starting length and its arm number. These finite parameters suffice to implement the extension, with polynomial running time when $h$ is efficient. This proves the theorem.

**Uniformity.** Even at the constant bound $C$, no single decision algorithm works from all graph programs. Use only one run starting at a fixed sufficiently large length $a$, with its block pairs at lengths $a+t$ for $t\ge0$ as long as a given machine has not halted before step $t$. Count steps starting at one, so the first pair is always present. The same middle prescription detects nonhalting.
