# One smooth cubic realizes projective relations by intersections of its largest planes

Let $k$ be infinite. Fix finitely many projective $k$-schemes as types and finitely many closed subschemes in finite products of these types as relations, of arbitrary positive arity and allowing repeated types.

**Theorem.** There is one smooth cubic hypersurface over $k$ and a finite set of its largest $k$-planes as constants with the following property. Every finite conjunction of the given relations on typed variables has an equivalent system on largest planes of that cubic using only the binary test
$$
                         \dim(U\cap V)>f ,
$$
where $f$ is the vector dimension of the intersection common to all the largest geometric planes. Equivalently, the two planes must meet beyond that common space. The test is imposed by determinantal equations. The solution schemes are naturally isomorphic, including nilpotents, and the extra variables are uniquely specified by a solution. The translation costs a constant number of tests per variable and per argument occurrence, for the fixed language.

The binary test uses no additional bilinear form or operator on the ambient space. It is intrinsic to the configuration of planes. The construction makes the full scheme of largest planes a disjoint union of the specified types, copies, relation schemes and finitely many singleton tags.

## 1. Reducing to a simple graph of types

For each relation $R\subseteq X_1\times\cdots\times X_l$ use one additional type equal to $R$ and one new copy of $X_i$ for each argument position. Join $R$ to the $i$th copy by the graph of the corresponding projection. Join the copy to its original type by the identity graph. This gives a finite simple graph with a closed binary relation on each edge between distinct types. The use of copies keeps repeated types separate.

For an occurrence of $R$ introduce a variable on $R$ and one on each copy and impose the indicated edges to its argument variables. The product projection of the $R$ variable is then the specified tuple. Over every coefficient scheme the original membership condition is precisely existence of this factorization, which is unique because a closed immersion is a monomorphism. The copies are uniquely determined too. Add to each of the types used so far two private singleton vertices with edges only to that type, given by the full product. These two vertices are not adjacent. One may add a spare pair of isolated singleton vertices as well.

Embed each type $X_i$ in $\mathbb P(M_i)$ so that every edge relation on $X_i\times X_j$ is cut out by a vector of bilinear forms, say a linear map
$$
                         B_{ij}:M_i\otimes M_j\to D_{ij}.
$$
Indeed in initial embeddings any closed relation has finitely many bihomogeneous defining equations. Increase degrees in each block by multiplying by all monomials needed to reach a common degree for that vertex. On standard charts this leaves the ideal sheaf unchanged. The corresponding Veronese embeddings turn the equations into bilinear forms. A further common increase allows each type to be defined by quadrics, by the monomial grouping argument in [Smooth cubic universality](SmoothCubicUniversality.md). The disjoint union $X$ embeds in $\mathbb P(M)$ for $M=\bigoplus M_i$ using the disjoint coordinate subspaces, with the mixed coordinate products added to its equations.

## 2. Encoding each edge by a common vector

Take a space $C$ with one direct summand
$$
                    (M_i\otimes M_j)\oplus D_{ij}
$$
for each edge, choosing an order $i,j$ on its ends. A point $[x]\in X_i$ is assigned the subspace with contribution
$$
                       (x\otimes v,\ B_{ij}(x\otimes v)),\qquad v\in M_j,
$$
on that edge. At the other endpoint $[y]\in X_j$ the contribution is
$$
                              (u\otimes y,0),\qquad u\in M_i .
$$
Vertices not on that edge contribute zero. Take the direct sum over all edges incident to a given vertex and add private fixed vector spaces in separate summands of $C$ to make the resulting dimension a common integer $s$. Denote the assigned subspace by $E_x$.

These subspaces form subbundles on the types. Each is the kernel in $C$ of linear equations $L(x)c=0$ with coefficients linear in $x\in M$. For instance a tensor belongs to $kx\otimes M_j$ if each column wedges to zero with $x$. To require the second component to be the prescribed linear image of the first, multiply their linear difference by each coordinate of $x$. Constant linear requirements on other blocks are treated likewise. Use the coordinates of each type only for its corresponding equations, so those equations vanish on the other components. The kernel description is valid on schemes by working where one coordinate is a unit.

On distinct vertices the assigned spaces intersect only in a common edge block, if there is one. On that block the possible common tensor is a multiple of $x\otimes y$ and the added coordinates require $B_{ij}(x\otimes y)=0$ for the intersection to be nonzero. This equivalence is determinantal, including on nonreduced bases. Normalize a coordinate of $x$ and of $y$ to one and complete them to bases locally. In the matrix of the difference map from the two subbundles to $C$ all columns except the two copies of $x\otimes y$ have separate tensor pivots. Keep one such common pivot and subtract its column from the other. The only remaining column below the pivots is the vector $B_{ij}(x\otimes y)$ up to sign. Hence the maximal minors generate exactly that edge ideal. Distinct nonadjacent types have disjoint spaces with full independent pivots.

## 3. Forcing the assigned subspaces to be exactly the largest ones

Choose $r>\dim C+3$ with $r\ge10$. In the notation of [the arithmetic plane spectrum](ArithmeticPlaneSpectrum.md), take the matrix space
$$
             V_0=k^r\otimes(M^{\otimes3})^{\mathfrak S_3}.
$$
Use the flattening minors and the quadratic slice equations of Section 2 there for $X$. Also include the ordinary minors on the $r$ rows, and separate row equations for the third Veronese embedding of $X$. On the rank-one row locus the last equations impose precisely $X$ scheme-theoretically. Write $v=x^{\otimes3}$ for a row on this locus. Express $L(x)c=0$ by equations linear in $v$ and linear in $c$ by multiplying by all degree-two monomials in $x$. Call the resulting bilinear map $J(v,c)$. The kernel is unchanged on every projective chart.

On $V=V_0\oplus C$ use all the preceding quadrics on $V_0$ and the additional equations
$$
                              J(z_i,c)=0
$$
on each row $z_i$ and the $C$ component. Denote the total list by $q_1,\ldots,q_m$. For each $[x]\in X$ the assigned space
$$
                       P_x=(kv)^r\oplus E_x
$$
has dimension $r+s$ and satisfies all equations.

For a subspace $P\subseteq V$ over an algebraic closure let $\rho(P)$ be the dimension of the span of all restricted quadrics. We claim that
$$
                \dim P-\rho(P)\le r+s,
$$
with equality only at $P_x$. Project $P$ to $P_0\subseteq V_0$. If $P_0$ contains a flattening of rank at least two, the restriction estimate of Sections 3–4 of [the arithmetic plane spectrum](ArithmeticPlaneSpectrum.md) bounds the difference by $1+\dim C<r$. If every flattening has rank at most one, a nonzero $P_0$ consists of row multiples of a single $x^{\otimes3}$. A direction outside $X$ gives difference at most $\dim C$ by the slice equations. The same bound holds for $P_0=0$.

For a valid direction, write $p=\dim P_0\le r$. If any scalar component of $J(v,c)$ is nonzero as a linear functional on $P$, the mixed quadrics include that linear functional times the row coordinates, which span $p$ independent linear forms on $P$. Their products remain independent. Hence the difference is again at most $\dim C$. Otherwise $P\subseteq P_x$, giving the claim.

On the Grassmannian the scheme of common $(r+s)$-planes is exactly $X$. To check this, work in a graph chart with the $r$ scalar row pivots and $s$ carrier pivots in $C$. The other columns of the row matrix are of the form $Gu+Hz$, where $u$ denotes the row pivots and $z$ the carrier pivots. The ordinary row minors with the pivot column force $H=0$ by the mixed coefficients and $G$ scalar by the square and mixed row coefficients. Thus all rows lie on one line, and their equations give exactly $X$ by the Veronese presentation. The mixed equations are now $u_i J(v,c(u,z))=0$. Polynomial coefficient comparison gives $J(v,c(u,z))=0$ identically, forcing the plane into $P_x$. Inclusion of subbundles of equal rank gives equality, so there are no remaining choices. This also proves the inverse construction on arbitrary base schemes.

## 4. Placing the construction on one smooth cubic

Use the cubic $\sum_{\nu=1}^m a_\nu q_\nu$ with $f\ge m$ coefficient variables and adjoin normal coordinates as in [Smooth cubic universality, Sections 2–4](SmoothCubicUniversality.md). The restriction estimate of Section 3 makes the largest old spaces exactly $k^f\oplus P_x$ by the kernel argument there. Choose $f$ sufficiently large with $d=f+r+s$ and $b=f+\dim V$ in that construction. The general extension is smooth and excludes all new $d$-planes by the identical dimension argument.

We check the first-order condition needed to preserve the plane scheme. Let $B_i$ be the polarizations of the quadrics on $V$ and suppose that vectors $w_j$ modulo $P_x$ satisfy
$$
                    \sum_{i,j} a_i a_j B_i(u,w_j)=0
                                   \qquad(u\in P_x).
$$
Every defining equation uses at most two row positions, possibly also $C$. For fixed $j$ and a row position $l$, take $t$ outside the row support of $q_j$ and different from $l$. Evaluate the coefficient of $a_i a_j$ at $u$ with only row $t$ nonzero and equal to $v$, with zero $C$ component. Taking $q_i$ to be any ordinary minor on rows $l,t$ shows that row $l$ of $w_j$ is proportional to $v$, since $B_j(u,w_i)=0$. Taking $q_i$ to be a component of $J(z_t,c)$ instead forces the $C$ component of $w_j$ into $E_x$. Thus $w_j$ is zero modulo $P_x$. The same single-row tests work for columns indexed by extra coefficient variables, for which only one term occurs. This is exactly the Jacobian condition used in the graph chart of the smooth cubic construction. Its matrix elimination therefore preserves the full scheme $X$.

## 5. Reading the relations on the cubic

All largest planes contain the common $k^f$. The two isolated singleton vertices show that this is precisely their common intersection. For planes from distinct types the private row spaces have separate pivots, so excess intersection beyond $k^f$ is exactly the determinantal test on the assigned subspaces of Section 2. It gives the original edge scheme, and is empty on nonedges between distinct types.

To require a variable to have a particular type, test it against both private tag constants of that type. The only component satisfying both tests is the prescribed component. A tag cannot satisfy the test against the other tag. On the required component both edge relations are full, so this imposes no additional scheme equations there. All remaining tests join distinct prescribed types. Section 1 then gives the claimed natural isomorphism and uniqueness of the auxiliary planes. $\square$
