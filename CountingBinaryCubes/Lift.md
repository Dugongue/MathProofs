# Preserving the count through cubic moments and cube decompositions

## Raising the degree by one

Let $H$ be a finite simple graph without a four-clique. Include the empty set among its cliques. For each clique $C$ let $v_s(C)$ be its vector of containment bits $[A\subseteq C]$, indexed by all cliques $A$ of size at most $s$. All linear algebra is over the binary field. These vectors span the coordinate space, since restricting to columns of size at most $s$ gives a triangular matrix with unit diagonal. A basis at degree two means a set of cliques whose $v_2$ columns are a basis.

Suppose a degree-two basis $B_0$ is supplied. We wish to count degree-two bases $B$ with the same sum of $v_2$ columns as $B_0$. Construct $H'$ by adding a private vertex $z_T$ for each triangle $T$ of $H$, adjacent exactly to the three vertices of $T$. Extend $B_0$ to $B'_0$ by adjoining, for every $T$, the singleton $\{z_T\}$ and the three edges from $z_T$ to $T$.

**Claim.** The desired count equals the number of degree-two bases of $H'$ with the same sum of $v_3$ columns as $B'_0$.

For a graph of clique number at most $s+1$, the kernel of the matrix with columns $v_s(C)$ has a basis indexed by the cliques of size $s+1$. The vector belonging to such a clique toggles all its subcliques. Indeed each containment test of size at most $s$ sees an even number of those subcliques. The toggles have distinct private top coordinates and the dimension follows from triangularity.

Apply this twice, first to $H$ with $s=2$, then to $H'$ with $s=3$. The four-cliques of $H'$ are exactly $T\cup\{z_T\}$. Thus the two sets of choices with prescribed sums are in bijection by using the same toggle bits. Deleting the cliques containing new vertices recovers the original choice.

In the four new degree-two rows belonging to $z_T$, the selected columns containing it project to $(1,y)$ for $y$ either in $\{0,e_1,e_2,e_3\}$ or in its complement in $\mathbb F_2^3$. The latter is its translate by $(1,1,1)$. Both choices give bases in these rows. All other columns project to zero there. Block elimination therefore preserves and reflects the basis condition. In particular $B'_0$ is a degree-two basis, proving the claim.

## The alternating slice space

Let $J$ be any graph, here $H'$. Write $I=\{0\}\sqcup V(J)$ with $0$ a fresh index. Set $x(C)=(1,\mathbf 1_C)$ and $M_C=x(C)x(C)^t$. The space $W$ spanned by the $M_C$ consists of the symmetric matrices satisfying

$$
 M_{ii}=M_{0i}\quad(i\ne0),\qquad M_{ij}=0\quad(i,j\text{ distinct nonadjacent vertices}).
$$

Indeed the free entries at $00$, $0i$ and edges are exactly the degree-two coordinates. Write $d=\dim W$. On two copies $R,D$ of the index space form the alternating matrices

$$
 P(M)=\begin{pmatrix}0&M\\ M^t&0\end{pmatrix},\qquad U=P(W).
$$

Over any extension field the projective rank-two locus of $U$ consists exactly of the lines through $P(M_C)$. In fact $P(M)$ has rank twice the rank of $M$. A nonzero symmetric rank-one matrix is a scalar times $xx^t$. If $x_0=0$, all squares vanish, an impossibility. Normalize $x_0=1$. The equations give $x_i^2=x_i$ and the nonedges force clique support. This also verifies finiteness over the algebraic closure.

Choose the basis of $W$ dual to the free entries, and use its images as $d$ marker slices. Entries with at least two markers vanish. Write $r_C=(x(C),0)$, $s_C=(0,x(C))$ in the data space $X=R\oplus D$ and $P_C=P(M_C)=r_C\wedge s_C$, with $r\wedge s=rs^t+sr^t$. For the supplied degree-two basis $B'_0$ prescribe the data-only part to be

$$
 \sum_{C\in B'_0} \sum_{\alpha,\beta\in\mathbb F_2}
 (\alpha r_C+\beta s_C)^{\otimes3}.
$$

This gives a decomposition of length $4d$. Indeed, for each basis clique attach the same marker vector to its four data columns, using as component $\mu$ the coefficient of $P_C$ in the expansion of marker slice $\mu$ in the clique basis. The coefficient matrix is invertible. Summing the four cubes realizes the marker slices and gives zero on multiple markers. The marker lower bound of [Obozov et al., Theorem 6.1](https://hexagonmath.org/2612.02107v1) proves optimality.

## The exact number of completions

Use the [rigidity result for finite rank-two loci](Rigidity.md) to conclude that every optimum is a union of four-column blocks with independent marker vectors and a basis of alternating planes. Here the preceding classification identifies these bases with degree-two clique bases $B$. The coefficient rule above uniquely specifies the marker vectors for each basis. For each $C$ its data columns are precisely a coset of $\langle r_C,s_C\rangle$, translated by some $t_C\in X$. Distinct cosets give distinct column sets, and the groups of columns are recoverable by their common marker vectors. Their data differences recover the plane and hence $C$.

The unshifted data contribution of a block vanishes on triples in one copy and equals $x_i x_j x_k$ on any mixed triple with indices $i,j,k$, where $x=x(C)$. Expanding the four cubes shows that translation by $t$ adds

$$
 \Delta(P_C,t)_{ijk}=(P_C)_{ij}t_k+(P_C)_{ik}t_j+(P_C)_{jk}t_i
$$

in data indices. In particular for any three indices $i,j,k$ in $I$ the sum of entries at

$$
 (R_i,R_j,D_k),\qquad (R_i,R_k,D_j),\qquad (R_j,R_k,D_i)
$$

is unchanged under translation. Each correction term occurs twice by symmetry of $M_C$. This sum equals $x_i x_j x_k$ on the unshifted block. Allowing zeros among the indices recovers all containment moments through degree three, including the constant. Hence a basis can occur only if its $v_3$ sum is the prescribed one. Conversely these moments determine the whole unshifted data contribution, so every such basis works with all translations zero.

Let $m=\dim X$ and let $\rho$ be the rank of the linear map $U\otimes X\to X^{\otimes3}$ sending $P\otimes t$ to $\Delta(P,t)$. It is computable by binary elimination. For any admissible basis the sum of the translation corrections gives this same map in basis coordinates. Each two-dimensional plane of shifts within its own block lies in the kernel. Quotienting by these independent plane shifts counts distinct cosets exactly once. Consequently the number of **unordered optimal decompositions** is

$$
 2^{d(m-2)-\rho}\,
 \#\left\{ B\text{ a degree-two basis of }H:
 \sum_{C\in B}v_2(C)=\sum_{C\in B_0}v_2(C)\right\}.
$$

Ordered lists introduce exactly the additional factor $(4d)!$ since duplicates would cancel. All constructions and the integer factors have polynomial description length.

## A closed form for the factor

In fact the factor equals $2^{8q}$ where $q$ is the number of triangles of $H$. To see this, split the translation into its $R$ and $D$ components. The two images have disjoint types of triples, with two indices in $R$ or two in $D$, respectively. In the first summand write a domain element as $A_{ijk}$ symmetric in $i,j$ with each matrix $A_{\ast\ast k}$ in $W$. Its value after applying the map at $(R_i,R_k,D_j)$ is $A_{ijk}+A_{kji}$. Thus the kernel consists exactly of fully symmetric arrays with each slice in $W$. The same holds for the second summand.

Such an array has one free bit for each clique of $H'$ of size at most three. A nonedge kills the entry, and $A_{iik}=A_{0ik}$ together with symmetry reduces every repeated vertex to one occurrence and zero padding. Conversely assigning bits by the set of nonzero indices, with zero for noncliques, obeys all the equations. There are $d+4q$ bits since each old triangle remains and creates three more. Therefore $dm-\rho=2(d+4q)$, giving the stated factor after removal of the within-plane shifts.
