# Graph comparisons on smooth hypersurfaces and the character of the volume form

## 1. Statement

Graphs are finite, simple and undirected. Order their vertices to define the sign of a comparison. Write $I(G,H)$ for the set of graph isomorphisms, viewed when necessary as a constant scheme. All form identities are polynomial identities, including over finite fields.

**Theorem.** Over every field there is an explicit assignment of smooth geometrically integral hypersurfaces $X_G=(F_G=0)\subset\mathbb P^{m-1}$, of dimension at least three, with the following properties.

* Over every field extension the abstract isomorphisms $X_G\to X_H$ are precisely the permutations induced by $I(G,H)$. The correspondence respects composition.
* In coordinates, write $P_\pi$ for the indicated permutation matrix. The full linear comparison scheme $F_H(Mz)=F_G(z)$ is
$$
 \coprod_{\pi\in I(G,H)}\{\lambda P_\pi: \lambda\in\mu_d\},
 \qquad d=\deg F_G.
$$
The projective comparison scheme is constant. The degree is odd and invertible in the field. For every displayed comparison,
$$
 (\det M)^d=\operatorname{sgn}\pi
$$
in the field. Outside characteristic two the determinant-one comparison problem therefore encodes exactly even graph isomorphism.
* The construction offers the following choices.

| Regime | Degree | Number of coordinates |
|---|---|---|
| Fixed degree in characteristic zero | $5$ or $11$ | $3n+O(1)$ or $n+O(1)$ respectively |
| Fixed degree in characteristic $p>0$ | $p+2$ for odd $p$, $7$ for $p=2$ | $3n+O(1)$ or $2n+O(1)$ respectively |
| Trivial canonical bundle | $m$ | $n+O(1)$ in characteristic zero, at most $3n+O(p+1)$ in characteristic $p$ |
| Canonical embedding | $m+1$ | Same bounds as for trivial canonical bundle |

In the last two rows **all birational comparisons** are the same graph comparisons. In the trivial canonical bundle row, the canonical residue generators satisfy
$$
 \pi^*\omega_H=(\operatorname{sgn}\pi)\omega_G .
$$
Thus in characteristic different from two, asking for a birational comparison preserving the specified volume form detects even graph isomorphism. In characteristic two this character is trivial.

Each equation has $O(m+|E(G)|)$ nonzero monomials. The fixed positive characteristic degree row also works uniformly for binary $p$ with binary exponents. The variable degree rows have linear size in the vertex count for each fixed characteristic. Their additive dependence on $p$ is numerical. We make no uniform polynomial bound in $\log p$ for those rows.

The point of using hypersurfaces is that neither a coordinate marking nor a chosen ambient linear action is needed to recover the comparison set. For example, the automorphism group in the trivial canonical bundle row, together with its action on the top form, recovers both the graph automorphism group and its vertex sign character.

## 2. Rigid padding

Use a connected graph $B$ on $N$ vertices. Adjoin to $G$ a root adjacent to every original vertex and attach two disjoint paths of lengths $2$ and $L\ge3$ at the root, counting new vertices. For $n\ge1$ the root uniquely has maximum degree. Upon its deletion the two path components are precisely the components containing a nonneighbor of the root. Their lengths distinguish them, and the attachment points fix them pointwise. This proves unique extension and restriction even when comparing different padding lengths. Put new vertices last in a fixed order, so signs are unchanged. For $n=0$ use a root with three paths of distinct lengths $2,3,L$ with $L\ge4$. The root is again distinguished and the number of path components containing a nonneighbor now separates this case.

Increasing $L$ makes every sufficiently large $N$ available. For each construction choose the least admissible padding length depending only on the input order and the characteristic. Write $i\sim j$ for adjacency in $B$.

## 3. A sparse one-block equation in characteristic zero

Choose any odd $d\ge11$ and put
$$
 F_B=\sum_i z_i^d+\frac1{2N}\sum_{i\sim j}z_i^{d-2}z_j^2,
$$
with both orders of each edge. Over $\mathbb C$, at a nonzero vector choose $i$ with $|z_i|$ maximal. In the $i$th partial derivative the perturbation has absolute value at most
$$
 \frac{\deg_B(i)}{2N}\,d|z_i|^{d-1}<d|z_i|^{d-1}.
$$
The gradient cannot vanish. The equation is rational, so geometric smoothness follows over every characteristic zero field.

The span of the fifth partial derivatives is intrinsic under linear substitutions. It contains every $z_i^{d-5}$ by differentiating three times at $i$ and twice at a neighbor $j$. The opposite term is killed. Every monomial in the span has at most one exponent greater than two. If a linear form involves two variables, its $(d-5)$th power has a nonzero monomial of exponents $3,d-8$ on them. Both exponents exceed two. Hence the lines of linear forms whose powers lie in this span are precisely the coordinate lines.

Over an algebraic closure normalize a projective comparison to an exact form comparison by scaling. It is monomial, with permutation preserving adjacency and diagonal scalars $\lambda_i^d=1$. Every edge forces $(\lambda_i/\lambda_j)^2=1$, hence equality by oddness. Connectedness gives one scalar. This proves the geometric point assertion for this construction. Use $d=11$ for fixed degree. For the last two regimes choose $N$ respectively odd or even and $d=N$ or $N+1$.

**An exact dimension variant.** If quadratic support is acceptable, take $N=n\ge2$ with no padding. Sum over all ordered distinct pairs, with coefficient $1/(2n)$ at edges and $-1/(2n)$ at nonedges. The same bound and differentiation argument apply. A change of sign on any pair is impossible since a ratio of $d$th roots of unity cannot have square $-1$ for odd $d$. The support now connects every pair. In particular every odd $n\ge11$ gives a degree $n$ hypersurface in $\mathbb P^{n-1}$ with precisely the required birational comparisons. The tangent argument in Section 6 applies to every ordered pair in this variant.

## 4. Triangular equations in positive characteristic

Use coordinates $y_j$ for all vertices. There are also rows of variables $x_i$ indexed by the vertices, together with additional rows specified below. Set
$$
 F_B=\sum_u x_u^d+\sum_j y_j^d+
 \sum_{(u,j,a)}c_{uja}x_u^a y_j^{d-a}.
$$
All $a$ are positive multiples of $p$, with $2\le a\le d-2$. In particular the $x$ partials are exactly $d x_u^{d-1}$. Their common zero set forces every $x_u=0$, where the remaining partials are $d y_j^{d-1}$. This gives smoothness over the algebraic closure.

**Odd characteristic.** Use only $a=p$. On the vertex rows use coefficient $-1$ at $(i,i)$ and $1$ at $(i,j)$ for $i\sim j$. Give every $j$ a private row with just coefficient $1$ at $j$. Use $c$ additional rows as follows. For $c\ge1$ one row is positive at every column. For $c=2$ the next is positive at every column except the root. Unspecified entries vanish. Then $m=3N+c$.

For fixed degree use $c=0$ and $d=p+2$. For $d=m$ take $c=2$ and $N$ even. For $d=m+1$ take $c=1$ and $N$ odd. In both variable cases $d=3N+2$. Choose $N$ large enough that $d\ge p+2$ and $p\nmid d(d-1)$. For $p=3$ this is automatic once the size bound holds. For larger $p$ at most two of three consecutive choices in steps of two are excluded, since the step in $d$ is six.

**Characteristic two.** Use coefficient $1$ throughout. Put exponent $a=4$ on $(i,i)$ and $a=2$ on $(i,j)$ with $i\sim j$. Use no private rows. Optionally include one extra row with $a=2$ at every column. For fixed degree use $d=7$ and no extra row. For $d=m$ use the extra row, and for $d=m+1$ omit it. In both variable cases $d=2N+1$, where we take $N$ odd and at least seven.

**Recovery of the two blocks.** Work over an algebraic closure and put $r=d-1$. The gradient span is generated by
$$
 x_u^r,\qquad
 y_j^r+\sum_{u,a} c_{uja} x_u^a y_j^{r-a}.
$$
We claim that the only nonzero linear forms with $r$th power in this span are multiples of individual $x_u$.

In odd characteristic the mixed exponent $1$ on $x$ and $r-1$ on $y$ is forbidden and has nonzero binomial coefficient $r$. The same binomial coefficient rules out two different $x$ variables or two different $y$ variables. A pure $y_j^r$ is impossible because its unique generator has a nonzero mixed term uncancellable by other generators.

In characteristic two with variable degree, $\binom r2$ is odd since $r=2N$ with $N$ odd. The split with $r-2$ on $x$ and $2$ on $y$ is forbidden since $r-2>4$. The same argument works. For $d=7$ one has $r=6$ and $\binom62$ odd, so at most one variable from each block can occur. A nonzero $y_j$ coefficient requires both the matching term and a neighbor term in the generator of $y_j^6$. They use distinct $x$ variables, again impossible.

Consequently any comparison permutes the $x$ lines. Modulo their span the induced form is Fermat in the $y$ variables. Its gradient span consists of pure powers, and the same nonzero binomial coefficients force the induced $y$ substitution to be monomial. There is no shear of a $y$ variable by an $x$ linear form. Indeed degree one in the $x$ variables would come only from the $y$ Fermat terms, with coefficient $d$ times that linear form times the corresponding scaled $y$ power of degree $r$. The distinct powers are independent.

**Reading the graph.** Normalize to an exact comparison. All diagonal scalars have $d$th power one. In odd characteristic a matching coefficient cannot become a positive one since $-1\notin\mu_d$. In characteristic two the matching is distinguished by the exponent. Thus the vertex rows and columns move by the same permutation and the remaining vertex entries recover the edges. Private rows are determined by their columns and the extra rows by their distinct sizes among nonvertex rows. On each incidence the scalar ratio has $a$th power one, hence is one since $a$ is a power of $p$. The bipartite support is connected by the matching, the connected graph and the attachment of every additional row. This proves the asserted scalar description. In odd characteristic there are three copies of the graph permutation, with every extra row fixed, giving exactly its sign.

## 5. Quintics in characteristic zero

Take precisely the integral quintic of the odd construction with $p=3$ and $c=0$. Reduction modulo three is smooth by Section 4. The singular locus of the projective family is closed and proper over the base, so a singular geometric generic fiber would force a singular fiber at three.

In characteristic zero the span of the third derivatives is exactly the space generated by all coordinate squares and the products $x_u y_j$ at incidences. Indeed three $y_j$ derivatives give $y_j^2$ up to scale. Three $x_u$ derivatives then recover $x_u^2$ after subtracting the known squares. Two $x_u$ derivatives and one $y_j$ derivative give the indicated mixed products. No other monomials occur.

The projective locus of linear forms whose squares belong to this span is the union of the coordinate lines joining incident points. This follows by expanding the square, since the support must be a clique in the bipartite incidence graph. The intersection points of distinct component lines are exactly the coordinate points of degree at least two. Every vertex row and column has degree at least two and the remaining points of degree one are the private rows. Thus a comparison permutes the core points and the private lines. On a private line the private variable can initially map to a multiple of another private variable plus a multiple of its core endpoint. The latter multiple vanishes by comparing the monomial of degree four in that private variable and degree one at its endpoint. Only the fifth power of the private substitution contributes. The comparison is therefore monomial. The exponents $3,2$ orient every incidence, and each incidence scalar ratio lies in $\mu_5$ with cube one after matching the coefficient signs as in Section 4. This finishes the quintic case.

## 6. Schemes and abstract comparisons

All these smooth hypersurfaces are geometrically integral. Over an algebraic closure two positive degree factors would meet in the given ambient dimension and give singular points, and a repeated factor would also violate smoothness.

There are no hidden infinitesimal linear comparisons. It suffices by translation to treat the stabilizer of the equation at the identity. In Section 3 put $\delta z_i=\sum_j b_{ij}z_j$. On each directed edge $(i,j)$ the monomial $z_i^{d-3}z_j^3$ in $\delta F$ forces $b_{ij}=0$, since its only source is varying the high power in that edge term. Now the coefficients of $z_i^{d-1}z_j$ for nonneighbors and of $z_i^d$ force all remaining entries to vanish. In Sections 4 and 5 the terms $y_j^{d-1}\delta y_j$ from the pure powers have no competition among mixed terms in the variation. In Section 4 the $x$ derivatives of the mixed terms vanish and every remaining such variation has $x$ degree at least two. In Section 5 the initial $x$ degree is three. Thus $\delta y_j=0$ for all $j$. In Section 4 the pure $x$ powers now force $\delta x_u=0$. In Section 5 the remaining mixed variations have $y$ degree at least two and the same conclusion follows.

These finite type comparison schemes have finitely many geometric points and zero tangent spaces there, so are finite étale. The displayed scalar copies exhaust them by geometric base change. Projective comparisons locally lift to linear ones preserving the equation up to a unit, and adjoining a $d$th root of that unit permits exact normalization. Quotienting by $\mu_d$ thus gives the stated constant projective scheme. The determinant formula follows from $\lambda^d=1$, oddness and the permutation counts. For an even permutation the unscaled matrix already has determinant one.

For abstract comparisons pass first to an algebraic closure. By the Picard restriction theorem [SGA 2, Exposé XII, Corollaire 3.6](https://arxiv.org/abs/math/0511279), the Picard group is generated freely by the hyperplane class. An isomorphism preserves the ample generator. The ambient linear forms give the complete space of hyperplane sections by the hypersurface exact sequence and projective space cohomology. Thus every isomorphism comes from a unique projective comparison. All the permutations obtained above are defined over the base field, giving the assertion over every extension.

## 7. Birational comparisons and signs

Adjunction gives $K_X=\mathcal O_X(d-m)$. For $d=m+1$ this is the original very ample embedding. A birational map between the smooth proper hypersurfaces pulls regular top forms back to regular top forms. Indeed properness gives definition at every codimension one point of the smooth source by the valuative criterion, and regular sections of a line bundle extend over codimension at least two on a normal variety. Applying this to both directions yields inverse maps on global forms. The complete canonical embeddings therefore turn the rational comparison into an isomorphism.

For $d=m$ the top bundle is trivial. Also $H^i(X,\mathcal O_X)=0$ for $0<i<\dim X$ by the hypersurface sequence. A birational map pulls a nowhere zero top form back to a nowhere zero top form, since the pullback is generically nonzero and every global regular function is constant over the algebraic closure. Consequently the map is étale wherever defined, by the differential criterion between smooth equidimensional varieties. The same holds for its inverse. Removing the indeterminacy sets and their inverse images on the two domains gives isomorphic opens with complements of codimension at least two, since étale maps preserve this codimension bound.

On these opens the Picard groups remain the original ones by regularity and the divisor description. The induced identification sends the hyperplane generator to the positive generator, since sections extend and the negative generator has no nonzero sections. The complete hyperplane systems now extend the comparison to an isomorphism, unique by density. The geometric classification again descends to any extension field.

Finally the residue of
$$
 \frac{\sum_{i=1}^m(-1)^{i-1}z_i\,dz_1\wedge\cdots\wedge
 \widehat{dz_i}\wedge\cdots\wedge dz_m}{F_G}
$$
is the specified generator $\omega_G$ by adjunction. The numerator transforms by the determinant and the permutation preserves the equation exactly. An overall scalar cancels because $d=m$. This is the claimed vertex sign on the volume form.
