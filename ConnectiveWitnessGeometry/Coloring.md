# Graph coloring as a symmetric rank locus

Let $G=(V,E)$ be a finite simple graph on $n$ vertices, with $c$ connected components including isolated vertices. Write $P_G(k)$ for the number of proper colorings with $k$ labeled colors. In a symmetric matrix $M=(m_{uv})$ impose
$$
 m_{vv}=1,\qquad m_{uv}=-\frac1{k-1}\quad(uv\in E),
 \qquad \operatorname{rank} M\le k-1. \tag{1}
$$
The rank equations are all $k$-rowed minors. Write $X_k(G)$ for this affine scheme. Over the complex numbers the pairing is symmetric bilinear, with no complex conjugation. No positivity constraint is imposed.

We prove two equivalences.

* For $k=3$ the system on $G$ itself detects colorability. When $G$ is connected and has an edge, its solutions are simple and indexed by colorings modulo global permutation. For disconnected graphs there is an exact description of the continuous freedom.
* For every $k\ge3$ an explicit enlarged graph $\widehat G$ gives one simple point of $X_k(\widehat G)$ per **labeled** proper coloring of $G$, with no further points. The construction uses only the same diagonal, edge and minor equations.

These statements hold over any field of characteristic prime to $2k(k-1)$, including characteristic zero. The split descriptions are valid already over the ring obtained by inverting these integers. We also determine what breaks in characteristic three for the first equivalence.

## 1. Anchored coordinates

Suppose a principal block $B$ of size $k-1$ is invertible. Using this block first, write
$$
 M=\begin{pmatrix}B&D\\ D^{\mathsf T}&C\end{pmatrix}.
$$
The minor equations are equivalent as ideals to
$C=D^{\mathsf T}B^{-1}D$.
Indeed bordering $B$ by one row and one column gives $\det B$ times the corresponding Schur complement entry. Conversely block elimination leaves a zero lower block modulo these entries. Thus every vertex has a coordinate vector $x_v$ in the anchored module, given by the corresponding column of $B^{-1}D$ off the anchor. The anchor vertices themselves have the standard basis vectors. All matrix entries are
$m_{uv}=\langle x_u,x_v\rangle=x_u^{\mathsf T}Bx_v$.

The argument uses polynomial identities and inverted units. In particular it gives the full coordinate ring, retaining possible infinitesimal solutions.

## 2. Three colors and the cycle test

Work over $\mathbb Z[1/6]$ or any field in which six is invertible. If $G$ has an edge, choose an oriented edge $ab$ to anchor the plane. Its matrix is
$$
 B=\begin{pmatrix}1&-1/2\\-1/2&1\end{pmatrix},
 \qquad \det B=3/4.
$$
The norm-one conic and a distinguished rotation are
$$
 T=\{(s,t):s^2-st+t^2=1\},\qquad
 R=\begin{pmatrix}0&-1\\1&-1\end{pmatrix}.
$$
We have $R^{\mathsf T}BR=B$, $R^2+R+I=0$, and $\det[x,Rx]=1$ for $x\in T$. Thus $x,Rx$ are a basis even over the coordinate ring of $T$.

A neighbor $y$ of $x$ must satisfy $\langle x,y\rangle=-1/2$ and $\langle y,y\rangle=1$. In the basis $x,Rx$ write $y=\alpha x+\beta Rx$. Since $\langle x,Rx\rangle=-1/2$, the equations become
$$
 \alpha=(\beta-1)/2,\qquad 3(\beta^2-1)=0.
$$
The two branches are disjoint, given by $y=Rx$ and $y=R^{-1}x$. Their coordinate algebra splits because the two linear factors of $\beta^2-1$ are comaximal.

Orient every edge once. Assign a sign $\sigma_e\in\{1,-1\}$ indicating $x_v=R^{\sigma_e}x_u$ on $e:u\to v$. Reverse the sign when traversing an edge backward. The anchor forces $\sigma_{ab}=1$. The exact consistency test is
$$
 \sum_{e\text{ traversed by }W}\sigma_e=0\pmod 3
 \qquad\text{for every closed walk }W. \tag{2}
$$
Indeed a nonzero residue would force a root vector fixed by $R$ or $R^{-1}$, impossible since $R-I$ is invertible and the vector has norm one. Conversely integrate the signs modulo three from a root in each component. Equation (2) gives path independence. It suffices to test the cycles obtained by adding each off-tree edge to a spanning forest. The integrated residues are a proper coloring because each edge has nonzero increment.

**Theorem 1.** For a graph with at least one edge there is a scheme isomorphism
$$
 X_3(G)\ \simeq\
 \coprod_{1\le i\le P_G(3)/(2\cdot3^c)} T^{\,c-1}. \tag{3}
$$

*Proof.* Split successively along a spanning forest containing the anchor edge, rooted at $a$ in its component. The vector at $a$ is fixed, and each other component has an arbitrary root vector in $T$. Edge branches determine all remaining vectors. On a given branch the inner product of any two vectors in one component is $1$ for equal residues and $-1/2$ otherwise. Each extra edge therefore gives either an identity or an impossible condition with difference $3/2$, a unit. All surviving branches give the whole stated product.

Without imposing the orientation at $ab$, edge signs satisfying (2) correspond to colorings modulo independent additive shifts in each component, accounting for the factor $3^c$. Negating all signs reverses the anchor sign and pairs the two possibilities, giving the remaining factor two. $\square$

For connected $G$ with an edge each surviving matrix has rank exactly two and every entry is either $1$ or $-1/2$. Its entries record precisely the color classes. The six color permutations are the maps $x\mapsto\pm x+b$ on $\mathbb Z/3$, explaining the quotient by all permutations. In particular a graph with $n\ge2$ connected vertices has at most $2^{n-2}$ points, attained by every tree, from its independent non-anchor tree signs.

Over a field every nonempty summand has rational points since $(1,0)\in T$. Every summand is smooth of dimension $c-1$, so this is also the dimension of the tangent space at any geometric solution. Over $\mathbb C$, if $\omega$ is a primitive cube root of unity, the coordinate $s+t\omega$ identifies $T$ with the multiplicative group because its product with $s+t\omega^2$ is one. Over the reals the anchor metric is positive definite, so every solution is automatically positive semidefinite.

## 3. Exact fibers of additional measurements

Fix one branch in (3) over $\mathbb C$. Give each original component a root coordinate $z_i\in\mathbb C^*$, fixing the anchored one at $1$. Write $a_v$ for the integrated residue with zero at its root. The vector of a vertex $v$ in component $i$ has multiplicative coordinate $\omega^{a_v}z_i$. Within one component all entries are already fixed. Additional measurements there must agree with their fixed values.

For a cross-component query $u\in i$, $v\in j$ with prescribed entry $t$, polarization of the norm gives
$$
 y^2-2ty+1=0,\qquad y=\omega^{a_v-a_u}z_j/z_i. \tag{4}
$$
Create a graph $L$ on the $c$ original components with these queries as edges. Let $f$ be its number of connected components and $b$ the number using only the edges with $t\ne\pm1$, counting isolated vertices in both graphs.

On each edge choose a root of (4), taking just one choice at a double root. Convert these choices to ratios $z_j/z_i$ by removing the indicated powers of $\omega$. Keep precisely those choices whose ratios multiply to one around every cycle, inverting the ratios on backward steps.

Contract the edges with $t\ne\pm1$, giving a graph $J$ on $b$ vertices with $f$ components. Choose one root per component. Define the finite algebra
$$
 A_J=\mathbb C[x_v:v\in V(J)]/
 \big(x_{\rm roots},\ (x_u-x_v)^2:uv\in E(J)\big).
$$
Here $x_{\rm roots}$ means all chosen root variables.

**Fiber law.** Each surviving choice gives a disjoint summand of the measurement fiber isomorphic to
$$
 (\mathbb C^*)^{f-1}\times\operatorname{Spec} A_J .
$$
In particular its dimension is $f-1$ and its tangent dimension is $b-1$. Its finite factor has length at most $2^{b-f}$ and is reduced exactly when $b=f$.

*Proof.* The distinct roots on each noncritical edge split its equation into disjoint components. Critical edges have a unique ratio on points. Cycle inconsistency leaves no points and hence gives the empty scheme, by the Nullstellensatz. Otherwise divide the $z_i$ by a fixed compatible tuple. The noncritical equations now identify coordinates, and the critical equations become squared differences since all coordinates are units. Scale by the root coordinate of each component of $J$, using the anchored vertex as root in its component. This leaves $f-1$ free scales. Subtracting one from the scaled coordinates gives the displayed algebra.

The differences along a spanning forest form linear coordinates after fixing the roots. Each squares to zero. Thus the algebra is a quotient of the algebra on $b-f$ variables with each square zero. All variables are nilpotent, so adding one yields a unit as required. There are no further linear relations, giving tangent dimension $b-f$ in the finite factor. This proves the assertions. $\square$

For a forest of $m$ cross-component measurements the generic fiber on this branch has $2^m$ copies of $(\mathbb C^*)^{c-1-m}$. If some measurements become critical, the finite choices coalesce, retaining total length $2^m$ transverse to the free scales since $J$ is still a forest.

For a connected original graph, observed entries instead read equality of colors. Distinguishing all completions despite $s$ erasures and $t$ substitutions is equivalent to requiring that each two distinct color partitions disagree on at least $s+2t+1$ measured pairs. Otherwise erase up to $s$ disagreements and split the remainder between the two substitution allowances to produce a common transcript. Conversely each disagreement in a common transcript must be an erasure or cost a substitution on at least one side.

## 4. A uniform construction for every number of colors

Fix $k\ge3$, and work over $S=\mathbb Z[1/(2k(k-1))]$. Begin with the original graph $G$ and construct $\widehat G$ as follows.

1. Add an anchor clique on $k-1$ vertices $a_1,\ldots,a_{k-1}$.
2. For each original vertex $v$, add a private clique of $k-1$ vertices $h_{v1},\ldots,h_{v,k-1}$. Join $h_{vi}$ to every anchor except $a_i$.
3. Join $v$ to every member of its private clique. Keep the original edges.

The enlarged graph has $kn+k-1$ vertices. Only two entry prescriptions are used in (1), one on the diagonal and one on edges.

**Theorem 2.** The coordinate algebra of $X_k(\widehat G)$ over $S$ is
$$
 \prod_{\gamma:V\to[k]\ \mathrm{proper}} S .
$$
The empty product denotes the zero ring. Thus the number of complex completions is exactly $P_G(k)$, every point is simple, and whenever a solution exists there is one over the original field. For every solution the rank is exactly $k-1$. The same equivalence holds over the reals with a positive semidefinite constraint.

*Proof.* Write $\lambda=-1/(k-1)$. The prescribed matrix on a clique of $j$ vertices has determinant
$$
 (1-\lambda)^{j-1}(1+(j-1)\lambda)
 =\frac{k^{j-1}(k-j)}{(k-1)^j}.
$$
This follows by expanding the scalar matrix plus the rank-one all-ones term. For $j=k-1,k-2$ the determinants are units. Anchor as in Section 1 and write $p_i$ for the standard basis vector of $a_i$. Put $p_k=-\sum_{i<k}p_i$. All $k$ vectors have norm one and all distinct pairs have inner product $\lambda$. Any $k-1$ are a basis, by replacing one standard vector with that negative sum.

The constraints on $h_{vi}$ from the $k-2$ other anchors place its vector on the affine line
$$
 p_i+t(p_k-p_i).
$$
Indeed the common orthogonal complement of these anchors is generated by $p_k-p_i$. This vector has invertible squared length $2(1-\lambda)$, and together with the anchors in question forms a basis, since its coordinate in the $i$th position is $-2$. The norm constraint is precisely
$$
 2(1-\lambda)t(t-1)=0.
$$
Thus each helper independently splits into two simple choices, $p_i$ or $p_k$.

The private clique permits at most one helper with value $p_k$, since a repeated vector gives inner product one and $1-\lambda$ is invertible. The helpers now form a basis. The equations on $v$ pairing it to every helper force its vector to be the unique missing simplex vector. In particular $v$ has color $k$ exactly when every helper kept its anchor color, and has color $i<k$ exactly when helper $i$ took color $k$. There is one private choice per desired color.

These are successive splittings by comaximal factors and eliminations by invertible systems. The original edge equations finally discard precisely the assignments having an equal-color edge, again by the unit $1-\lambda$. This proves the coordinate algebra assertion including its multiplicities. The real anchor form is positive definite since its eigenvalues are $k/(k-1)$ and $1/(k-1)$. $\square$

**Recovering the actual answers.** Inside this algebra the indicators of the colors of $v$ are
$$
 e_{vi}=\frac{m_{v,a_i}-\lambda}{1-\lambda}\quad (i<k),
 \qquad e_{vk}=1-\sum_{i<k}e_{vi}.
$$
For an arbitrary assignment $\gamma$, the product $\prod_v e_{v,\gamma(v)}$ is the idempotent selecting that coloring, zero if it is improper. Thus additional list constraints, preassigned colors or forbidden local combinations can be imposed by setting the corresponding indicator products equal to zero. On the split algebra these equations remove exactly the undesired points and introduce no nilpotents.

## 5. Why a limiting completion gives no extra colorings

Work over $\mathbb C$. For any graph $H$ let $\pi_H$ record the diagonal and edge entries of a symmetric matrix. Let $Y_r$ be the variety of symmetric matrices of rank at most $r$, and $b_k(H)$ the observed vector specified in (1). Projection of a closed variety need not have closed image. Entries outside the observation set might escape to infinity as the prescribed entries converge.

**Theorem 3.** For $H=\widehat G$ and $r=k-1$, the following are equivalent.

1. $G$ is $k$-colorable.
2. $b_k(H)\in\pi_H(Y_r)$.
3. $b_k(H)$ belongs to the Euclidean closure of $\pi_H(Y_r)$.
4. $b_k(H)$ belongs to the Zariski closure of $\pi_H(Y_r)$.

They are also equivalent for the unmodified graph $H=G$ when $k=3$.

*Proof for the enlarged graph.* Let every observed entry vary independently, working on the Zariski open set where the determinants of the anchor clique, its one-vertex deletions and every private clique are nonzero. Section 4 shows that this open set contains the prescribed vector. Denote the variable anchor matrix by $B$.

For a helper let $D$ be its column of pairings with the anchor. Exactly one entry $D_i$ has not been observed. Its diagonal equation is
$$
 D^{\mathsf T}B^{-1}D=m_{hh}.
$$
The coefficient of $D_i^2$ is $(B^{-1})_{ii}$, the determinant of the corresponding one-vertex deletion divided by $\det B$. Thus the missing entry satisfies a monic quadratic over the localized observation ring. Adjoining all the missing helper entries gives a finite module, spanned by products using each adjoined entry at most once.

Let $W$ have the helper vectors for a vertex $v$ as columns. Their observed Gram matrix $C=W^{\mathsf T}BW$ is invertible, so $W$ is invertible. If $p$ records the observed pairings of $v$ with those helpers, its vector is $WC^{-1}p$. Hence every matrix entry belongs to the finite algebra just described or its quotient by the remaining equations. The projection is finite on this open set and consequently has closed image there. One can also see closedness from the finite module because a fiber is empty exactly when the module tensored with the residue field is zero. By Nakayama's lemma this is the complement of the module's closed support.

*Proof for three colors without enlargement.* In a connected component with an edge, invert its anchor determinant and all diagonal entries. Starting at the anchor, propagate along a spanning tree containing it. For a known parent vector $x$ of norm squared $\alpha$, put
$$
 J=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad w=JBx.
$$
Then $\det[x,w]=\alpha$, $\langle x,w\rangle=0$, and $\langle w,w\rangle=\alpha\det B$. A child with observed pairing $p$ and diagonal $q$ must be $(p/\alpha)x+t w$, with
$$
 t^2=\frac{\alpha q-p^2}{\alpha^2\det B}.
$$
This again gives a finite algebra, so the image is closed near the specified entries. For a disconnected graph, restriction to each component preserves membership in the closure of the projected rank locus. Each component must therefore be colorable, and the component colorings give a single global completion using one common simplex. Isolated vertices impose no difficulty.

In both cases condition 4 therefore implies 2. The other implications follow from the exact coloring equivalence and the inclusions of the two closures. $\square$

Over the complex numbers every symmetric matrix of rank at most $r$ is a sum of $r$ symmetric squares, allowing zeros, by diagonalizing the bilinear form by congruence. Thus the Zariski closure in this theorem is exactly the closure of sums of $r$ observed symmetric squares. The assertion concerns this projected quadratic model. It does not assert closedness of arbitrary projections of rank loci.

## 6. Empty edge sets and the characteristic-three degeneration

First work over any field of characteristic different from two, with $n\ge1$. If only the unit diagonals are specified, the symmetric rank-at-most-two scheme is the quotient of $n-1$ unit circles
$$
 s_i^2+t_i^2=1,\qquad i\ne o,
$$
by simultaneous negation of all $t_i$, with a distinguished vertex $o$ fixed at $(1,0)$. The entries are $m_{ij}=s_i s_j+t_i t_j$.

To verify this as an identity of coordinate rings, eliminate the single pivot $m_{oo}=1$, so $s_i=m_{oi}$. The residual symmetric matrix has entries $h_{ij}=m_{ij}-s_i s_j$, rank at most one and diagonal $1-s_i^2$. The even monomials in the $t_i$ are generated by $h_{ij}=t_i t_j$. Their relations before imposing the diagonal are the two-rowed minors. Indeed two products with the same image give pairings of the same multiset of indices. Switching partners of two pairs at a time converts one pairing to any other, and each switch is a minor relation. Distinct monomials in the $t_i$ are linearly independent. Finally the circle equations and any additional prescribed pairings are invariant. Taking the invariant subring commutes with imposing them by averaging over the two signs.

With no edges the scheme is geometrically irreducible of dimension $n-1$, since the circles are geometrically irreducible and the quotient is finite. Its rank-one points are the $2^{n-1}$ sign choices $s_i=\pm1,t_i=0$. At each, the rank minors have zero differential because all two-rowed minors vanish. The tangent dimension is $\binom n2$. Elsewhere some $t_i$ is nonzero and the quotient is smooth. Indeed adjoining that $t_i$ is an étale square-root extension where $t_i^2\ne0$, and the other $t_j$ are recovered from $h_{ij}/t_i$. The rank-one points are singular precisely for $n\ge3$. For $n=0$ the empty matrix gives one point.

**Characteristic three.** Now take a connected graph with $n\ge1$ over a field $K$ of characteristic three. The edge prescription becomes $m_{ij}=1$. Two unit vectors in the plane with pairing one must coincide over the algebraic closure. Their difference is isotropic and lies on the nondegenerate line perpendicular to the first vector. Thus the anchored circle scheme has just one geometric point, and the only completion on points is the all-ones matrix, regardless of colorability.

Nevertheless its nilpotents retain graph information. At the sole point all $1+s_i$ are units. Put
$$
 u_i=\frac{t_i}{1+s_i},\quad u_o=0,\qquad
 s_i=\frac{1-u_i^2}{1+u_i^2},\qquad t_i=\frac{2u_i}{1+u_i^2}.
$$
Then
$$
 m_{ij}-1=-\frac{2(u_i-u_j)^2}{(1+u_i^2)(1+u_j^2)} .
$$
Consequently the completion algebra is the even part, under $u\mapsto-u$, of
$$
 K[u_i:i\in V]\big/\big(u_o,\ (u_i-u_j)^2:ij\in E\big). \tag{5}
$$
No localization remains necessary. Tree differences square to zero and generate the ideal of all the $u_i$, making that ideal nilpotent.

For $n\ge2$ the length of the completion algebra is at most $2^{n-2}$, attained precisely on trees. Indeed a tree gives independent square-zero differences, with even squarefree monomials as a basis. Any extra edge imposes the square of a signed sum of at least two different tree differences. Its mixed coefficients are $\pm2$, which are nonzero, so it removes a nonzero even element. At the all-ones matrix the tangent dimension is the number of nonedges, by the same vanishing of minor differentials. The scheme is therefore reduced exactly for a complete connected graph. In characteristic two the original prescription $-1/2$ itself is undefined.
