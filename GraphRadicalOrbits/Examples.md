# Three uncolored families

## One kernel moving all cells and exponentially many quotient symmetries

Take a path on $m\ge3$ vertices. At one endpoint attach six pendant leaves and at every other path vertex attach five. Call the resulting tree $T$. Its nonleaves recover the path and the leaf counts orient it. Its group is $S_6\times S_5^{m-1}$, with trivial solvable radical by simplicity of the alternating groups and their trivial centralizers in the corresponding symmetric groups.

Take the Cartesian product of $T$ with a cycle of length seven. Thus each tree vertex carries a cycle, and each tree edge carries a perfect matching of equal indices. The cycles of length seven are exactly these cells. Indeed a closed walk in the tree uses an even number of steps. An odd closed walk on the cycle requires at least seven cycle steps. Hence a seven-cycle uses no tree steps.

A comparison induces a tree map. The matchings force the same cycle map everywhere, and conversely these choices suffice. Thus
$$
 G=\operatorname{Dih}(7)\times S_6\times S_5^{m-1},
 \qquad R=K_\Delta=\operatorname{Dih}(7),
$$
where the dihedral group has order fourteen. Its action on each cell is primitive, and each nonidentity radical element touches all the cells. Theorem 4 applies with $E$ given by lying on a common seven-cycle, made reflexive, and $m$ in the clique test set to one. The link tree has maximum degree seven. Two consecutive pins in the marked cell distinguish its vertices by propagation around the cycle. Thus neither the number of cells in a link component nor the order of the induced group needs to be small for the two-sided result.

## Edge counts can admit false comparisons

Take a triangle with five, six and seven pendant leaves at its three vertices respectively. Again replace the vertices with seven-cycles, with matchings along the edges. Use equal indices except on one oriented triangle edge, where the matching sends $x$ to $x+s$ modulo seven. Compare $s=1$ and $s=2$.

The three core cells have distinct degrees $9,10,11$ and leaf vertices have degree three. The components induced by leaf vertices give the leaf cells. The edge-count quotients agree. But any comparison on a cell has the form $x\mapsto\epsilon_i x+t_i$, with sign $\epsilon_i=\pm1$. The matchings force the signs to agree. Summing the three matching equations around the oriented triangle cancels all offsets $t_i$ and gives $s'=\epsilon s$, impossible here. On either graph separately only the positive sign works, with a common translation. Thus the group is $C_7\times S_5\times S_6\times S_7$, and these cells are indeed the radical orbits.

## Small movers can recover orbits without generating the radical

Fix $q=13$. Use $m\ge5$ cyclically indexed cells $B_i$ with coordinates $(x,y)$ modulo $q$. Join $(x,y)_i$ to every $(y,z)_{i+1}$. Within $B_i$ use differences $(h,h)$ with $1\le |h|\le r_i$, where $r_1=2$, $r_2=3$ and every other $r_i=1$.

Two distinct vertices have at least $q$ common neighbors precisely when they belong to the same cell and agree in one coordinate. One shared coordinate supplies $q$ neighbors in an adjacent cell. Without such agreement two vertices in one cell have at most six common neighbors. Consecutive cells give at most twelve via the two internal neighborhoods, cells at distance two give just one, and all other pairs in different cells give none. This relation recovers the cells by connected components. Their cycle is fixed pointwise since the two adjacent exceptional cells have distinct degrees.

The cross rectangles force every automorphism to act as
$$
                (x,y)_i\longmapsto(\pi_{i-1}(x),\pi_i(y))_i .
$$
Indeed equality of cross neighborhoods recovers each coordinate partition, and each matching of coordinate classes identifies the two corresponding permutations. At every ordinary cell the step $(1,1)$ forces
$$
 \pi_{i-1}(x+1)-\pi_{i-1}(x)=\pi_i(y+1)-\pi_i(y)\in\{1,-1\}
$$
for all $x,y$. Thus all permutations except possibly $\pi_1$ have the same constant sign of increment. At cell 1 the first coordinate already has this increment, forcing the second to agree also. Conversely common sign and arbitrary coordinate translations work. Therefore $G=R=C_q^m\rtimes C_2$, with simultaneous inversion.

Single-coordinate translations touch two cells and together are transitive within each cell. Every element with negative sign touches all $m$ cells. Thus $R[2,\Delta]$ gives exactly the orbits and is proper. Theorem 1 applies with constant width $q^2$ and $c=1$, since all tested unions have bounded size. The local row test also holds with constant $d=q^2$. The link cycle has bounded degree, so Theorem 6 applies.
