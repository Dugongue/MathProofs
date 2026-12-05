# Separating marked Manin and Lens counts in dimension four

Fix a finite field $K$. Every nonempty finite simple graph $G$ can be encoded in a marked simply connected finite homotopy $3$-type $Y_G$. The homotopy groups and the prescribed marking coordinates depend only on the order of $G$. For every finite simple graph $F$ there is an explicit simply connected $4$-dimensional marked CW probe, independent of $G$ and its order, whose relative homotopy classes of extensions into $Y_G$ are in bijection with $\operatorname{Hom}(F,G)$.

All the targets of a common graph order have identical ordinary extension counts on **every simply connected marked probe of dimension at most three**. In dimension four, the regular-graph motif isolation construction gives pairs whose encoded counts differ at a prescribed motif and agree at every other motif through that order. The same transfer gives affine grids on any finite list of eligible motif coordinates.

## The target and its marking

Let $G$ have vertex set $[N]$, where $N\ge1$, and work over $K$. Write $A_0,L_0,R_0$ for three copies of $K^N$. Put
$$
V=A_0\oplus L_0\oplus R_0,\qquad
U=V\oplus\langle t_A,t_L,t_R,t_I,t_S,t_C\rangle .
$$
These six control coordinates are shared by every graph target of order $N$. Use a coefficient space $W$ with the following direct summands.

- Three separate copies of $K^{2N}$ for type tests, and one copy of $K^N$ for a coordinate equality test.
- A copy of $K^{N+\binom N2}$ with the diagonal positions and the unordered off-diagonal positions as its coordinates.
- One coordinate for the sum test and one for the adjacency test.
- One position for each unordered pair of distinct control coordinates.

In particular $\dim U=3N+6$ and $\dim W=8N+\binom N2+17$. Define a symmetric bilinear map $\beta_G:U\times U\to W$ by the following table. Write $v=(a,\ell,r)$ for a vector in $V$ and $M_G(i,j)=0$ on edges of $G$, $1$ otherwise, including on the diagonal.

| Entries | Output |
| --- | --- |
| $(v,t_A),(v,t_L),(v,t_R)$ | $(\ell,r),(a,r),(a,\ell)$ in their respective type summands |
| $(v,t_C)$ | $a+\ell+r$ in the coordinate equality summand |
| $(v,t_I)$ | $a_i$ at the diagonal position $i$ and zero at the off-diagonal positions |
| $(v,t_S)$ | $\sum_i a_i$ in the sum coordinate |
| $(a,\ell)$ for $a\in A_0,\ell\in L_0$ | $a_i\ell_i$ at the diagonal and $a_i\ell_j$ at the position $\{i,j\}$ for $i<j$ |
| $(\ell,r)$ for $\ell\in L_0,r\in R_0$ | $\ell^{\mathsf T}M_G r$ in the adjacency coordinate |
| $(t_j,t_{j'})$ for $j\ne j'$ | the basis vector at the position for the unordered pair $\{j,j'\}$ |

All other pairings of the displayed summands and coordinates are zero. In particular, each basis vector of $U$ has zero self-pairing. For a fixed control vector $t_j$, its pairings with the five other controls occupy five distinct positions in the final summand. The type tests $\beta_G(x,t_A)=0$, $\beta_G(x,t_L)=0$ and $\beta_G(x,t_R)=0$ therefore force $x$ into $A_0+Kt_A,L_0+Kt_L,R_0+Kt_R$, respectively.

Write $u_i$ for the ordered coordinate basis of $U$, and $x_i\in H^2(K(U,2);K)$ for the universal coordinate classes. Form
$$
\kappa_G=\sum_{i<j}\beta_G(u_i,u_j)(x_i\smile x_j)\in H^4(K(U,2);W).
$$
Take $Y_G$ to be the homotopy fibre of a pointed map representing $\kappa_G$ into $K(W,4)$. The fibre sequence gives $\pi_2Y_G=U$, $\pi_3Y_G=W$, and all other positive homotopy groups vanish. For two elements $u,v\in U$, their Whitehead product in $Y_G$ is $\beta_G(u,v)$ under the identification with $W$, up to the common orientation convention. Indeed, the two classes give a map $S^2\vee S^2\to Y_G$ over a class $u\alpha+v\gamma$ on $S^2\times S^2$, with $\alpha,\gamma$ the sphere generators. In coordinate $i$ the class pulls back to $u^{(i)}\alpha+v^{(i)}\gamma$, with $u^{(i)},v^{(i)}$ the coordinates of $u,v$. Its obstruction on the product cell is
$$
\left(\sum_{i<j}\beta_G(u_i,u_j)(u^{(i)}v^{(j)}+v^{(i)}u^{(j)})\right)\alpha\smile\gamma
  =\beta_G(u,v)\alpha\smile\gamma .
$$
The attaching map of the product cell is the universal Whitehead product. The computation holds in characteristic two because every basis self-pairing is zero. [Whitehead's certain exact sequence](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/jhcw10.pdf) · [Čadek–Krčál–Matoušek–Vokřínek–Wagner, Whitehead-product attachments](https://arxiv.org/abs/1302.2370)

The fixed source marking $P$ is a wedge of seven $2$-spheres. Six spheres map to the classes $t_A,t_L,t_R,t_I,t_S,t_C$. The seventh maps to the first coordinate vector $e_1\in A_0$. The prescribed map is denoted $s_G:P\to Y_G$. Its composite with $K(U,2)$ can be fixed independently of the graph. Given chosen representatives of these $2$-classes, a lift over $P$ exists since $P$ has dimension two, and its relative homotopy class is unique since $H^3(P;W)=0$.

## Uniform four-dimensional probes

For a finite graph $F$, start with $P$ and append three $2$-spheres for every vertex $f$, with variable classes denoted $a_f,\ell_f,r_f$. For each vertex attach seven $4$-cells to impose these seven equations:
$$
\begin{aligned}
\beta_G(a_f,t_A)&=\beta_G(\ell_f,t_L)=\beta_G(r_f,t_R)=0,\\
\beta_G(a_f,t_C)&=\beta_G(\ell_f,t_C),&
\beta_G(a_f,t_C)&=\beta_G(r_f,t_C),\\
\beta_G(a_f,\ell_f)&=\beta_G(a_f,t_I),&
\beta_G(a_f,t_S)&=\beta_G(e_1,t_S).
\end{aligned}
$$
For each edge $\{f,g\}$, choose an orientation and attach one $4$-cell for $\beta_G(\ell_f,r_g)=0$. An equality is imposed by attaching along the corresponding sum or difference of products of the named sphere inclusions. This definition of the probe $X_F$ uses only $F$ and the seven named marking spheres. It is independent of $G$, $N$ and $K$. All attachments use a bounded number of standard sphere templates. Simplicial mapping cylinders followed by attaching triangulated balls give polynomial-size simplicial representatives of the same marked homotopy type in dimension four. [Čadek–Krčál–Matoušek–Vokřínek–Wagner, simplicial attachments and fixed dimension](https://arxiv.org/abs/1302.2370)

The next two tests pair the three typed variables with $t_C$. Their possible residual control coefficients occur in the three distinct positions for $\{A,C\},\{L,C\},\{R,C\}$. Equality forces all three coefficients to vanish, leaving a common coordinate vector $a$ in the three clean summands. The sixth test is precisely
$$
a_i^2=a_i\quad\text{for all }i,\qquad a_i a_j=0\quad\text{for }i\ne j.
$$
The seventh says $\sum_i a_i=1$. Thus there is exactly one index $i$ with $a=e_i$. The vertex label is this unique index, and it determines all three sphere values. The edge equation reads $M_G(i_f,i_g)=0$, so the assignments meeting all equations are exactly the graph homomorphisms.

On the wedge, homotopy classes relative to $P$ are exactly the variable sphere values in $U$. For a representative of such a class, a $4$-cell fills exactly when the associated equation vanishes. Its fillings are unique up to homotopy relative to the boundary because $\pi_4(Y_G)=0$. The homotopy extension property transports fillings across homotopies on the wedge that fix $P$. Hence restriction to the wedge and the coordinate assignment give a bijection
$$
[X_F,Y_G]_{\,s_G}\ \cong\ \operatorname{Hom}(F,G).
$$
Here the left side consists of extensions of $s_G$ modulo homotopies fixed on $P$.

The whole mapping space has one component of type $K(W^{3|V(F)|},1)$ for each solution. To see this, the relative mapping space of the wedge is $(\Omega^2Y_G)^{3|V(F)|}$. Mapping all attaching spheres into $Y_G$ gives a map from this space to a product of copies of $\Omega^3 Y_G$, which is homotopically discrete with components $W$. The space of extensions is the homotopy fibre over the zero attaching classes. It is equivalent to the selected union of wedge mapping components. The weighted count is therefore
$$
h\operatorname{Map}_{s_G}(X_F,Y_G)
  =|W|^{-3|V(F)|}\operatorname{hom}(F,G).
$$
This is the weighted coordinate of the Lens counting class, with a normalization depending only on the graph orders. [Problem classes over a common domain](https://github.com/Dugongue/MathProofs/blob/main/ProblemClassesOverACommonDomain/Proof.md)

## All lower-dimensional tests agree

Let $(X,P)$ be any finite CW pair with the same marking and $\dim X\le3$. The induced prescription into $K(U,2)$ is independent of $G$. If it has an extension, its relative homotopy classes of extensions form a torsor for $H^2(X,P;U)$. For every such extension the obstruction to lifting to $Y_G$ while preserving $s_G$ lies in $H^4(X,P;W)=0$. For a fixed base extension the space of lifts is a torsor, up to equivalence, for $\operatorname{Map}_*(X/P,K(W,3))$. This follows by subtracting one chosen relative nullhomotopy in the Eilenberg–Mac Lane target.

When $X$ is simply connected, $H^1(X,P;U)=0$ because $P$ and $X$ are connected and $H^1(X;U)=0$. This is the fundamental group of each component of the relative base mapping space. It follows from the mapping-space fibration that no two components of a fibre over a fixed base extension become identified by varying the base extension within its component. The ordinary count is thus zero if no base extension exists and otherwise is
$$
|H^2(X,P;U)|\cdot |H^3(X,P;W)|.
$$
This depends only on $N$, $K$ and the probe and prescription in $K(U,2)$. In particular every simply connected marked probe of dimension at most three gives the same ordinary count for all $G$ of the same order. The weighted count has the same independence for arbitrary connected $X$ in these dimensions. Integrating the constant homotopy cardinality of the fibre over the common relative base mapping space proves this without the vanishing of $H^1(X,P;U)$.

For the ordinary assertions one can replace $Y_G$ by a finite simply connected CW target. The cochain models for $K(U,2)$ and $K(W,4)$ and the path-space model of the homotopy fibre have finitely many simplices in each fixed degree. Take the $5$-skeleton of this model, including the cellular marking. Cellular approximation for extensions and their relative homotopies shows that inclusion of this skeleton preserves all relative classes for source complexes of dimension at most four. A finite simplicial model can also be obtained by triangulating homotopy models for its finitely many cell attachments. The weighted assertions use the finite homotopy types $Y_G$ above.

## Exact separation and affine grids

Let $H$ be a connected simple graph with minimum degree at least two and choose $d\ge\Delta(H)$ so that some vertex of $H$ has degree strictly below $d$. The regular-graph isolation theorem gives connected simple $d$-regular graphs $G_+,G_-$ of equal order. Their counts agree on every $F\not\cong H$ of order at most $|V(H)|$ and on every $F$ with fewer than $|E(H)|$ edges. Their difference at $H$ is $|\operatorname{Aut}(H)|$. Applying the construction produces marked simply connected targets with equal ordinary counts on all simply connected probes of dimension at most three. On the four-dimensional graph probes they have the same isolated coordinate difference, including its sign and exact integer size. For bipartite $H$ one may take both graph inputs bipartite. [Regular-graph motif isolation](https://github.com/Dugongue/MathProofs/blob/main/CombinatorialProofTransfers/RegularGraphCountIsolation.md)

For distinct eligible motifs $H_1,\ldots,H_t$ with one common degree $d$, that theorem's grid construction gives exact extension-count vectors on the probes $X_{H_i}$ of the form $c+Mx$, with $x\in\{0,\ldots,k\}^t$, for each $k\ge0$. Every target in a grid has the same homotopy groups and the same lower-dimensional counts. The integral matrix $M$ is triangular in order of increasing motif size, with diagonal $|\operatorname{Aut}(H_i)|$. Thus no nonzero polynomial of degree at most $k$ over a characteristic-zero field vanishes on that grid. This also holds for the weighted coordinates since each grid has one common coefficient space $W$. If an integer modulus $m\ge2$ is relatively prime to every $|\operatorname{Aut}(H_i)|$, taking $k=m-1$ makes $M$ invertible modulo $m$ and realizes every residue vector on the selected probes while the lower-dimensional ordinary tests stay fixed.

The Whitehead attachment method is classical. The exact relative assignment encoding and the transfer of controlled count separation and grids are the written results here. An independent Lean audit checked the one-coordinate selector, the adjacency evaluation and the exact cardinality of the finite assignment equivalence with the standard axioms.
