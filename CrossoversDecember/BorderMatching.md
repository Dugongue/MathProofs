# A border subrank bound from the odd components in a matching certificate

Work over any field, taking Zariski closures over its algebraic closure. In a finite simple graph $G$ with a proper three-colouring, form $T_G$ as in David Ganz, [Computing Geometric Rank and Partition Rank is NP-Hard, and Fixed-Field Analytic Rank is #P-Complete](https://hexagonmath.org/2612.04195), §7. The basis in each colour consists of its vertices and one private symbol for each edge missing that colour. Each edge contributes the elementary tensor of its endpoints and its private symbol in colour order.

Write $\underline Q$ for geometric border subrank, the largest diagonal size obtainable in the closure of the images under linear maps in each mode. For a vertex set $U$, let $K$ range over the components of $G-U$ of size at least two. Define

$$
m(U)=\sum_K\lfloor |K|/2\rfloor,\qquad
c(U)=\#\{K: |K|\text{ odd}\}.
$$

**Theorem.** For every $U$,

$$
\nu(G)\le\underline Q(T_G)
\le |U|+m(U)+\lfloor c(U)/4\rfloor.
$$

Consequently, if some minimizer of the Tutte–Berge expression $|U|+m(U)$ leaves at most three nontrivial odd components, then $\underline Q(T_G)=\nu(G)$ in every characteristic. This includes every proper three-colouring of any graph having a perfect or near-perfect matching and arbitrary disjoint unions of up to three odd cycles with perfectly matched graphs. For $k$ disjoint triangles the upper bound is $\lfloor 5k/4\rfloor$.

The lower bound retains the endpoints and private symbols of a maximum matching. The upper bound uses a space of covectors and a second space chosen after one covector has been specified.

## Removing exterior slices

Let $W$ be a direct sum of $r$ three-dimensional spaces and $D_r\in\bigwedge^3 W$ a sum of one nonzero volume element in each block. A slice means $x\wedge C$ with $x\in W$, $C\in\bigwedge^2 W$. A subspace $H$ covers a trivector $T$ if $T\in H\wedge\bigwedge^2 W$.

For $0\le s\le r$, any space $L\subset W$ of dimension at most $s$ can be killed by a linear map taking $D_r$ to $D_{r-s}$. Indeed for $x\ne 0$ in $L$ select a block on which it has nonzero component $v$. Keep all other blocks unchanged, send $v$ to the negative of the other components of $x$, and send two complementary basis vectors in its block to zero. This kills $x$ and deletes exactly one volume. Repeat, dropping spare blocks if needed. In particular, any cover of $D_r$ has dimension at least $r$.

The removal also works in closure. Suppose $D_r$ is in the closure of sums of $s$ slices and trivectors from a class $\mathcal C$ preserved under linear images. Take the closure of the pairs of such sums and $s$-planes containing the slice vectors. The Grassmannian is projective, so some pair $(D_r,L)$ lies in this closure. Choose a map $p$ as above killing $L$. For planes $L'$ in a chart about $L$ let $p_{L'}$ be projection along $L'$ onto a fixed complement of $L$, followed by $p$. This depends regularly on the plane, agrees with $p$ at $L$, and kills the slices of each original pair in the chart. Thus $D_{r-s}$ is in the closure of $\mathcal C$ in the smaller ambient space.

## A closed incidence bound

Fix numbers $n_i\ge 2$, and put

$$
n=\sum_i n_i,\qquad m=\sum_i\lfloor n_i/2\rfloor.
$$

Consider sums $T=\sum_i T_i$ with $T_i\in(\bigwedge^2 S_i)\wedge W$ for subspaces of dimensions at most $n_i$. If $D_r$ is in their closure, then

$$
4r\le n+2m.
$$

To prove this, set $h=\max(0,3r-n)$. For each original sum choose an $h$-plane $A$ of covectors killing all the $S_i$. Contraction by any two members of $A$ gives zero on $T$. Moreover, for any $u\in A$ there is a cover $H$ of $T$ of dimension at most $2m$ containing the support of $\iota_u T$, where support means the image of the contraction map of a bivector from $W^*$ to $W$.

Indeed $\iota_u T_i\in\bigwedge^2 S_i$ has even rank. Its support fits inside a subspace $H_i\subseteq S_i$ of dimension at most $2\lfloor n_i/2\rfloor$ and codimension at most one in $S_i$. Such $H_i$ covers $T_i$ since the quotient has at most one remaining direction from $S_i$. Take the sum of these spaces.

Pass to a limiting pair $(D_r,A)$ as in the Grassmannian argument above. Double contraction still vanishes. For any specified $u\in A$, choose a regular section $u(A')\in A'$ on a chart with value $u$ at $A$, using graph coordinates. The cover property for this section persists at the limit. In fact, extending $H$ to dimension $\min(2m,3r)$, the two requirements that the tensor project to zero modulo $H$ and that the contracted bivector belong to $\bigwedge^2 H$ are closed incidence conditions. Projecting away the Grassmannian of $H$ preserves closedness.

Double contraction vanishing on $D_r$ forces the projection of $A$ to the dual of each block to have dimension at most one, by nondegeneracy of a three-dimensional volume. Choose $u\in A$ nonzero in every block where this projection is nonzero, possible over an algebraically closed field. The number $a$ of such blocks satisfies $a\ge h$. The support of $\iota_u D_r$ has dimension $2a$ and lies in those blocks. Projecting the cover $H$ to the other blocks therefore gives a cover of $D_{r-a}$ of dimension at most $2m-2a$. By slice removal,

$$
r-a\le 2m-2a,\qquad r+3r-n\le r+a\le 2m.
$$

This proves the incidence bound.

## Applying the bound

For a diagonal of size $r$ in the closure of images of $T_G$, take the exterior product in the direct sum of the three target spaces. The diagonal maps to $D_r$, grouping together the three copies of each index. Assign each edge meeting $U$ to one of its endpoints there. All terms assigned to a vertex form one slice. The rest are sums of the class above, with $S_i$ spanned by the vertex images from the corresponding component $K$ and $n_i=|K|$. These classes are preserved under linear maps.

If $r>|U|$, remove $|U|$ slices in closure and apply the incidence bound to obtain $4(r-|U|)\le n+2m=4m(U)+c(U)$. For $r\le |U|$ the desired inequality is automatic. Finally the Tutte–Berge formula gives $\min_U(|U|+m(U))=\nu(G)$, proving the equality criterion. $\square$
