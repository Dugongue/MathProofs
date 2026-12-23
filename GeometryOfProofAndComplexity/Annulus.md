# Polynomial space in a single annulus

Here all homology is ordinary homology. A flag complex is one in which each clique spans a simplex. Give a finite flag complex by circuits deciding valid vertex names and adjacency. Names have a prescribed length, using padding if needed. The input is succinct, so the number of actual vertices can be exponential in the circuit description.

## Theorem

A language $L$ is in PSPACE if and only if there is a polynomial-time uniform family of succinct triangulated annuli $A_n$ and a polynomial-time choice of an interior embedded four-cycle $C_x\subset A_{|x|}$ such that

$$
x\in L\quad\Longleftrightarrow\quad
H_1(C_x;\mathbb Z)\longrightarrow H_1(A_{|x|};\mathbb Z)
\text{ is an isomorphism}.
$$

The annuli are flag, have vertex degree at most six, and use polynomial-length names and polynomial-size circuits. At each length the same annulus serves all inputs. In the construction all the marked squares have isomorphic rooted neighborhoods out to a constant fraction of the diameter. A different square, fixed for the entire length and always null-homologous, has a unique mod-two filling whose triangle coefficients encode all the answers at that length.

Thus the question is PSPACE-complete under the promise of a valid succinct flag annulus with an interior square. The input description includes the name length in unary or as the explicit input wires of the circuits.

## 1. A long reversible sequence with short addresses

Fix a polynomial-space decider, with its halting configurations held fixed. With a polynomial number of configuration bits, some $2^{p(n)}$ steps always suffice by the configuration count. We need a sequence $U$ of $T=2^{\mathrm{poly}(n)}$ reversible elementary gates on polynomially many bits taking
$$
(x,0,b)\longmapsto(x,0,b\mathbin{\oplus}\mathbf1_L(x)).
$$
Each gate at a specified binary position must be accessible in polynomial time.

To construct it, let $B_i(a,b)$ XOR the configuration after $2^i$ steps from $a$ into a register $b$ of configuration width, with clean scratch restored. For $i=0$, evaluate the transition circuit reversibly into fresh bits, copy the output by XOR and undo the evaluation. A Boolean circuit can be evaluated this way by retaining all gate values and XORing each gate result into an initially zero bit. At the next level use a clean configuration register $c$ and perform
$$
B_i(a,c),\quad B_i(c,b),\quad B_i(a,c)^{-1}.
$$
Only one extra register per depth is needed in addition to reusable scratch. Prepare the initial configuration from $x$, compute the held final one, XOR its acceptance bit into the single output bit, and uncompute all work.

Pad the base block to a power of two and each recursive block to four equal subblocks with the fourth idle. A gate address is decoded by descending the recursion, updating the register roles and reversing indices and inverting gates in inverse blocks. There are polynomially many levels and the binary indices have polynomial length. The initial and final short operations and the outer sequence can also be padded. This yields polynomial-time gate access uniformly in $n$. Every gate is a permutation even on dirty scratch states. For the general connection between iterated reversible computation and polynomial space see [Eppstein](https://arxiv.org/abs/2112.11607).

## 2. Exactly two paths

Include two untouched leading bits in the register $w$ of all bits other than the output bit $b$. Make vertices
$$
(t,w,b),\qquad 0\le t\le 2T.
$$
Between successive layers apply the gates of $U$ and then of $U^{-1}$, connecting a register state to its image. At the last layer link $(2T,w,b)$ to $(0,w+1,b)$ except at the largest unsigned $w$. Call the initial end of either path its left end.

There are exactly two paths, indexed by the bit at their left ends. Each complete pass returns every register unchanged. All intermediate layers are bijective images of the initial layer, so every vertex is accounted for. The path order is oriented by the construction and recognizing a directed edge uses only local gate access or one increment.

Let $w_x$ have leading bits $01$, data $x$ and clean work bits. The midpoint vertex
$$
q_x=(T,w_x,0)
$$
belongs to path $\mathbf1_L(x)$, since that is the starting bit sent to zero. The leading bits place its pass between the first quarter and halfway through the ordered register words. Thus its distance to either end is a fixed positive fraction of the common path length. Padding can ensure this also at the smallest input lengths.

## 3. Two strips and a bridge

Replace each path vertex by a copy of the square with cyclic indices $0,1,2,3$. Between successive copies connect each index $i$ to $i$ and $i+1$ modulo four in the next copy. Fill the resulting eight triangles of this annular strip. Any clique uses at most two consecutive layers. Two consecutive vertices of one rim have exactly one common neighbor on the other rim, giving exactly the listed mixed triangles. There is no four-clique.

At the right end of path zero cone the square to a new vertex. Join the two left ends by a rectangle whose opposite sides are one chosen rim edge from each cylinder. Fill the rectangle along one diagonal. These additions introduce only the prescribed triangles as new cliques of size three or more. The rim degrees at a free end start at four, with at most two additional neighbors at a bridge and one at a cap. Interior strip vertices have degree six. In particular the bound of six holds.

The capped cylinder is a disk. Joining a disk and an annulus by a band along boundary arcs gives an annulus. The bridge with disk attached retracts onto the attaching arc of the uncapped cylinder. Therefore squares on path zero bound disks, while those on path one are primitive generators. Take $C_x$ at $q_x$. All marking and adjacency rules use only gates at specified positions and explicitly known endpoints. They give the required uniform circuits by unrolling polynomial-time access. There is no need to decide path membership to present the graph.

Each graph edge inside a cylinder changes position on the path by at most one. The two ends are the only places where the construction differs from an unbroken strip. The diameter is at most twice the common path length plus a constant, by paths along fixed rim indices and the bridge. Consequently the claimed neighborhoods agree, even with the cyclic order on the marked squares.

## 4. Upper bound

In any promised annulus an embedded interior circle is either null-homologous or represents a primitive generator. For example, cap the inner boundary to obtain a disk and apply the Jordan curve theorem. The bounded region either avoids the cap or contains it, in which case the curve and inner boundary cobound an annulus. Thus mod-two homology suffices.

Over $\mathbb F_2$ a triangle filling has one bit for each triangle. Across an interior edge, the two triangle bits differ exactly when the queried cycle uses that edge. On a boundary edge, its sole incident bit equals the prescribed boundary coefficient. Use one exterior vertex of bit zero in the dual graph, joined across every boundary edge. The dual graph is connected since the annulus is a connected triangulated surface. Starting from the exterior, follow the edge labels by adding them modulo two. The equations are consistent exactly when the exterior with bit one is unreachable from the exterior with bit zero in this doubled graph. In the consistent case each triangle has exactly one reachable bit.

Triangles and dual adjacencies can be recognized in polynomial space by enumerating names and testing cliques and incidences. The doubled graph has exponentially many nodes with polynomial-length names. To test a path of length at most $2^k$, enumerate a middle node and recursively test the two halves, using polynomial space when $k$ is polynomial. Taking $2^k$ above the node count suffices. This proves the upper bound and gives a polynomial-space coefficient test whenever a filling exists.

## 5. A fixed boundary with a hard unique filling

Fix the square one step from the left end of path zero. Its filling consists exactly of the triangles to its right on that cylinder and the cap. It is unique, since the second homology of an annulus is zero and there are no three-simplices. Choose a specified triangle in the strip immediately following $q_x$ using the local successor rule. It occurs in the filling precisely for $x\notin L$. This proves the coefficient assertion, including PSPACE-hardness for a suitable fixed family, by closure under complement.

For a family built from a PSPACE-complete language, polynomial-size circuits for the unique filling coefficients at every length exist exactly if $\mathrm{PSPACE}\subseteq\mathrm P/\mathrm{poly}$. In one direction apply the coefficient upper bound, with invalid triangle names assigned zero. In the other, compose the assumed circuits with the polynomial-time map selecting a triangle and negate the output. Nonuniform circuits remain polynomial under polynomial-time reductions, using one circuit per possible output length if necessary. The polynomial-time uniform version is equivalent to $\mathrm P=\mathrm{PSPACE}$. These are equivalences, with neither collapse assumed.

In dimension one an embedded cycle cannot bound, since there are no two-chains. A triangle always bounds in a flag complex. Thus dimension two and a four-cycle are the first possibilities for this variation of the inclusion map in flag complexes.
