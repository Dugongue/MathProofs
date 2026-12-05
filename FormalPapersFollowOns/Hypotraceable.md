# Bipartite hypotraceable graphs at every even order from 154

There is a bipartite hypotraceable graph on $150$ vertices, and one on every even order $n\ge154$. For $n=152+2r$ with $r\ge1$, every edge count from $3n/2+24$ through $254+r^2$ is attained. A hypotraceable graph has a Hamiltonian path after deletion of any single vertex and has no Hamiltonian path itself. Jooken proved the every-order statement from $200$ and described the $150$-vertex construction without a proof. The finite checks below supply that proof, and the new intermediate construction lowers the every-order threshold. [Jooken, Lemma 4, Theorems 6–7 and Section 3](https://arxiv.org/html/2611.23018v1) · [Formal Papers scope](https://github.com/google-deepmind/formal-papers-2026/blob/18792c65c1a00793f457747d168fb4eef3dd5513/arxiv/2611.23018/README.md)

**The finite blocks.** The $16$-vertex block $K$ from Jooken's Section 3 has the following undirected edges. Its terminals are $a,b,c,d$, with $a,c$ in its first part and $b,d$ in its second.

    a-u3  a-v1  b-u4  b-w5
    c-d   c-u3  c-v3  c-w0  d-u2  d-u4  d-v4
    u2-w0 u2-w2 u3-u4
    v0-v1 v0-v5 v0-w0 v1-v2 v2-v3 v2-w2
    v3-v4 v4-v5 v5-w5 w2-w5

The first part is $\{a,c,u_2,u_4,v_0,v_2,v_4,w_5\}$ and the other vertices form the second. From $K$ form $F$ by identifying the two copies of $a$ and the two copies of $b$ in the disjoint union of two copies of $K$. The four terminals of $F$ are $c_L,d_L,c_R,d_R$. The blocks have $(16,24)$ and $(30,48)$ vertices and edges respectively.

**Exact local checks.** For a graph $J$, let $H(u,T,v)$ be true if a path starting at $u$ and ending at $v$ uses exactly the additional vertices $T$. At $u=v$ it is true exactly when $T=\varnothing$. Otherwise the recurrence is
$$
 H(u,T,v)=\bigvee_{w\in N_J(u)\cap T} H(w,T\setminus\{w\},v).
$$
This is exhaustive by the first edge of a path and terminates because $|T|$ drops at each step. To test a two-path cover with endpoints $u,v$ and $w,x$, enumerate first paths from $u$ to $v$ by the same recursion, with $w,x$ excluded, but allow arrival at $v$ with unused vertices. For each unused set $R$, test $H(w,R\cup\{x\},x)$. The test is exhaustive by taking the first path from a putative cover.

For $K$, the recurrence gives a Hamiltonian $ad$-path and a Hamiltonian $bc$-path. For all $8$ deletions in its first part it gives a Hamiltonian $bd$-path and for all $8$ deletions in the other part a Hamiltonian $ac$-path. It rejects both spanning two-path pairings $ac+bd$ and $ad+bc$, in each case after $15$ first-path candidates. A spanning $ab+cd$ pairing is allowed in the assembly argument.

For $F$, the only possible terminal pairs of a Hamiltonian path are $c_Ld_R$ and $d_Lc_R$, and both occur. For all $30$ single-vertex deletions the recurrence gives the required Hamiltonian path between the two terminals from the opposite bipartition class. The first-path candidate counts for pairings $c_Ld_L+c_Rd_R$, $c_Lc_R+d_Ld_R$, and $c_Ld_R+d_Lc_R$ are respectively $805,1770,1770$, and none completes to a two-path cover. Thus $F$ satisfies the three conclusions of Jooken's Lemma 4. Five copies of $F$ in Jooken's Petersen graph assembly give the graph of order $150$ with $250$ edges.

**A variable-size block from two disjoint copies of $K$.** For $r\ge1$ start with the ladder $L_r$ from Jooken, with parts $x_1,\dots,x_r$ and $y_1,\dots,y_r$ and edges $x_iy_j$ for $|i-j|\le1$. Let $S$ be any bipartite graph between this ladder and $K_{r,r}$. Use the end terminals $x_L=x_1,x_R=x_r,y_L=y_1,y_R=y_r$. For $r=1$ the terminal labels in each part denote its sole vertex. As in Jooken's proof, the alternating paths along the ladder show that $S$ has spanning $x_Ly_R$- and $y_Lx_R$-paths. After deleting any $x_j$, a spanning $y_Ly_R$-path uses the order
$$
 y_1,x_1,\dots,y_{j-1},x_{j-1},y_j,x_{j+1},y_{j+1},\dots,x_r,y_r ,
$$
omitting any empty portions. Exchanging $x$ and $y$ gives the other deletion paths. Adding edges to the ladder preserves these witnesses.

Join $K_L,S,K_R$ with the four edges $a_Ly_L,b_Lx_L,a_Ry_R,b_Rx_R$. The terminals are $c_L,d_L,c_R,d_R$ and the two parts have equal size. The spanning $c_Ld_R$-path concatenates the $c_Lb_L$-path, an $x_Ly_R$-path and the $a_Rd_R$-path, using the joining edges. The other cross-terminal path follows by reflection. A terminal path with same-part endpoints is ruled out by bipartite alternation.

For a proposed spanning path whose endpoints are $c_L,d_L$, the left copy has either zero or two joining edges in the path, by the degree sum on $K_L$. With zero, its terminal path stays wholly inside $K_L$. With two, the restriction to $K_L$ is a two-path cover with endpoints $a_L,b_L,c_L,d_L$, and the checked signature forces the pairing $a_Lb_L+c_Ld_L$. In either case the $c_Ld_L$ component stays wholly inside $K_L$, contradicting spanning. The right-side case is symmetric. For a proposed spanning two-path cover with all four terminals as endpoints, apply the same degree-sum argument to each copy. In either case for each side, the two external terminals of that side lie on a path wholly inside it, leaving $S$ uncovered. This is where the condition $S\ne\varnothing$ is used.

For deletion of a first-part vertex of $K_L$, concatenate its surviving $d_Lb_L$-path, the $x_Ly_R$-path in $S$ and the $a_Rd_R$-path. For deletion of a first-part vertex of $S$, concatenate the $d_La_L$-path, the surviving $y_Ly_R$-path and the $a_Rd_R$-path. Reflection handles deletion in $K_R$. The second-part deletion routes are obtained by exchanging the labels $a$ and $b$, $c$ and $d$, and $x$ and $y$ in these concatenations, using the corresponding checked paths. Thus the variable-size block also satisfies all three conclusions of Jooken's Lemma 4.

Use four copies of $F$ and this block of order $32+2r$ in Jooken's Petersen graph assembly, which only requires the three verified properties of the constituent blocks. The order is $152+2r$. There are $4\cdot48+2\cdot24+4+10=254$ edges apart from $S$. Since the ladder has $3r-2$ edges, choosing any number of the $r^2-(3r-2)$ missing edges gives each claimed total.
