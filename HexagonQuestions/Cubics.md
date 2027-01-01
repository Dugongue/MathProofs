# Limits of shortest decompositions and smooth affine families of cubics

Two questions in the final subsection, “Open questions suggested by the construction”, of [Universal Affine Sections and Unique Minimal Spanning Schemes for Cubic Border Rank](https://hexagonmath.org/abs/2612.06199v1) have opposite answers.

* **Every isolated basis point occurs**, with its prescribed limiting weight, even for unbounded pole orders. In fact the full embedded limit is forced. This works for independent slots and hence also for cubes.
* **Everywhere smooth families cannot realize arbitrary sections.** In the dimensions of that construction, an algebraic family of smooth cubic hypersurfaces over complex affine space has a single projective equivalence class. Its inverse image of a border-rank cone is either empty or the entire base as a scheme.

The first argument uses the exterior flattening of the cited construction. It determines the limit of the entire linear span before studying the flat limit of the points. The second argument applies the theorem of the fixed part and quasi-finite Torelli. We work over $\mathbb C$ throughout.

## 1. The degeneration theorem

Let $U$ have basis $e_1,\ldots,e_n$ and let $Z\in U^*$ satisfy $Z(e_h)=1$. Fix a surjection of vector spaces $U^*\to A$, written $\alpha\mapsto\bar\alpha$, onto a commutative unital algebra of dimension $r\ge 1$ with $\bar Z=1$. Suppose $\ell\in A^*$ makes $(x,y)\mapsto\ell(xy)$ a perfect pairing. Put

$$
T_k(\alpha,\beta,\gamma)=\ell(k\bar\alpha\bar\beta\bar\gamma),\qquad T=T_1.
$$

In a space $V$ with $N=4n$ basis vectors $p_{hi}$, $1\le i\le4$, embed $U$ by $e_h=\sum_i p_{hi}$. We write $p$ for a basis vector and call the four vectors with the same $h$ a group. Fix $d_p\ne0$ and set

$$
G=T+\sum_p d_p\,p^{\otimes3},\qquad s=N+r.
$$

The core of the cited cubic family has $A=\mathbb C1\oplus E\oplus\mathbb C\sigma$, where $E$ is the quotient by the radical of the symmetric matrix $Q$, with induced perfect form $q$. Products satisfy $uv=q(u,v)\sigma$ for $u,v\in E$, $E\sigma=0$, $\sigma^2=0$, and $\ell$ reads the coefficient of $\sigma$. Thus $r=2+\operatorname{rank}Q$. The proof below applies to all the Frobenius data just described.

Write $D=\mathbb C[[t]]$ and $K=\mathbb C((t))$. A marked expression is

$$
B(t)=\sum_{j=1}^s h_j(t)\,u_j(t)\otimes v_j(t)\otimes w_j(t)
\in V^{\otimes3}\otimes D,\qquad B(0)=G,
$$

with $h_j\in K$ and all vectors over $D$ with nonzero reduction. The factors specify sections of the three projective spaces.

**Theorem 1.** For every such expression, the special fibre of the flat closure of the marked triples in $\mathbb P(V)^3$ is the disjoint union of the $N$ diagonal basis points and the diagonal copy of $\operatorname{Spec} A$ in $\mathbb P(U)^3$. The embedding in each factor is defined in the chart $Z=1$ by $\alpha/Z\mapsto\bar\alpha$. Exactly one marked triple specializes to each basis point. After normalizing its three vectors to reduce to $p$, its coefficient is regular with value $d_p$. No restriction on the other coefficients is needed.

### 1.1. The limiting linear space

Choose a three-dimensional space $P$ with volume form $\omega$. Write $[b]x$ for the covector $y\mapsto\omega(b,x,y)$. For $\pi:V\to P$ define

$$
F_\pi(u\otimes v\otimes w)(x\otimes\gamma)
   =[\pi u]x\otimes v\,\gamma(w).
$$

This map from $P\otimes V^*$ to $P^*\otimes V$ has rank at most two on a product. Put $b_p=\pi p$ and assume that these vectors are nonzero and span $P$ in each group. The images $b_p^\perp\otimes p$ are independent even modulo $P^*\otimes U$. Indeed, a vector in their sum that belongs to $P^*\otimes U$ has one common covector in each group, annihilating every $b_p$ there. It is zero. Since the matrices for $T$ and the added powers are alternating, independence of their images implies that the rank of their sum is the sum of their ranks. To see this, take bases of these images, extend their union to a basis of the target and use the dual basis on the source. Each alternating matrix occupies just its own diagonal block.

Let $M_\lambda:U^*\to U$ denote $T(\lambda,-,-)$, with $M=M_Z$ and $W=\operatorname{im}M$. The perfect pairing gives $\dim W=r$ and $\operatorname{im} M_\lambda=W$ whenever $\bar\lambda$ is a unit. For $\pi|_U=a\lambda$, $a\ne0$, with this unit condition, the core matrix is $[a]\otimes M_\lambda$. Consequently

$$
\operatorname{im}F_\pi(G)=
\left(\bigoplus_p b_p^\perp\otimes p\right)\oplus(a^\perp\otimes W)
$$

has dimension $2s$. Such projections exist, for example with $\lambda=Z$ and each group mapped to $b,b,c,a-2b-c$ for a basis $a,b,c$ of $P$.

For any $\pi$ with $\operatorname{rank} F_\pi(G)=2s$, the matrix $F_\pi(B(t))$ has a unit minor of size $2s$ and rank at most $2s$ over $K$. Its image over $D$ is saturated, by elimination at that minor. Over $K$ the $s$ product matrices have independent two-dimensional images and all weights are nonzero. In particular the unweighted products are linearly independent.

Intersect their $K$-span with $V^{\otimes3}\otimes D$. This saturated lattice is a direct summand over the discrete valuation ring $D$. Denote its reduction by $H\subset V^{\otimes3}$, of dimension $s$. For any $X\in H$,

$$
\operatorname{im}F_\pi(X)\subseteq\operatorname{im}F_\pi(G)
\quad\text{whenever }\operatorname{rank} F_\pi(G)=2s. \tag{1}
$$

Indeed, for a lattice lift the columns lie over $K$ in the sum of the product images, hence over $D$ in the saturated image just found. Reduce modulo $t$. The argument works in all slot orders because $G$ is symmetric.

### 1.2. Separating the added cubes

Fix a contraction of $X$ in its third slot, with entries $D_{pq}$ in the basis of the first two slots. Fix distinct $i,j$ in one group, using the indices also for their basis labels. In the projections with $\pi|_U=a\lambda$ impose $b_i=b_j=b$. Evaluating at $b$ against the difference of the two dual basis covectors kills the entire special image displayed above. Applying this row to (1) for every $x\in P$ gives

$$
\sum_p(D_{pi}-D_{pj})\, b\wedge b_p=0. \tag{2}
$$

For fixed $a$, this polynomial identity holds on the whole linear space of arrays satisfying $b_i=b_j$ and group sums $\lambda(e_h)a$, with $\lambda$ variable. The spanning, nonzero and unit conditions hold on a nonempty open subset by the example above. For $p$ different from both $i,j$, vary $b_p$ alone by $a$, increasing the corresponding $\lambda(e_h)$ by one. Subtract the two identities and choose $b$ independent of $a$. We obtain

$$
D_{pi}=D_{pj}\qquad(p\ne i,j). \tag{3}
$$

Allowing the group sums to vary independently is essential to this argument.

By all slot orders of (3), a tensor entry is unchanged on replacing a label by another in its group whenever one of the other two labels differs from both the old and the new label. Thus in a block of three groups that are not all equal every entry is the same. In a block with all groups equal, the entries away from the full diagonal are the same. Indeed, a triple with exactly two equal labels can be changed to a triple of distinct labels by replacing one duplicate with an unused label. Ordered triples of distinct labels are connected by such single-coordinate changes, since the spare fourth label allows one to exchange any two labels in three moves. Consequently

$$
X=\sum_p x_p\,p^{\otimes3}+Y,\qquad Y\in U^{\otimes3}. \tag{4}
$$

### 1.3. Recovering all core products

Now let $\alpha\in U^*$ be arbitrary and take $\pi|_U=aZ+b\alpha$, where $a,b,c$ is a basis of volume one. Choose four nonzero spanning vectors in each group with the prescribed sum, which is possible by taking the first three generically. Define $L_\alpha:W\to W$ by $L_\alpha M\gamma=M_\alpha\gamma$. This is well-defined since $\ker M$ is the kernel of $U^*\to A$. Under $W=A^*\subset U$ the operator is dual to multiplication by $\bar\alpha$.

The core matrix $[a]\otimes M+[b]\otimes M_\alpha$ has image

$$
(c^*\otimes W)\ \oplus\
\{-b^*\otimes w+a^*\otimes L_\alpha w:w\in W\}.
$$

Testing $x=b,c$ gives the two spaces and $x=a$ contributes only to the first. The core rank is $2r$, so the full rank is again $2s$. By (1), (4), and independence modulo $P^*\otimes U$, the image of $F_\pi(Y)$ lies in the displayed core image. Testing $x=c$ gives

$$
Y(Z,-,\gamma)\in W,\qquad
Y(\alpha,-,\gamma)=L_\alpha Y(Z,-,\gamma).
$$

Here covectors on $U$ can be extended arbitrarily to $V$. The same identities hold in each slot order. Thus $Y$ factors through $A$ in each argument, and one may replace two arguments $x,y\in A$ by $1,xy$ without changing its value. Hence $Y$ is a functional of the product of its three arguments. Perfection gives $Y=T_k$ for some $k\in A$.

The space on the right below has dimension $N+r$, since the added cubes are independent modulo $U^{\otimes3}$ and $k\mapsto T_k$ is injective. Equality of dimensions now gives

$$
H=\bigoplus_p\mathbb C p^{\otimes3}\ \oplus\ \{T_k:k\in A\}. \tag{5}
$$

### 1.4. The scheme cut out by the limiting span

We claim that the inverse image of $\mathbb P(H)$ under the Segre embedding is exactly the union in Theorem 1, scheme-theoretically. The indicated union lies there by (5). Indeed, the trilinear evaluation on the diagonal core has values $\bar\alpha\bar\beta\bar\gamma$ in $A$, so its dual image consists of the $T_k$.

For the converse, work in any local ring of the inverse image, and choose representatives $u,v,w$ with a unit coordinate in each. From (3) we have

$$
u_p(v_i-v_j)=0\qquad (p\ne i,j)
$$

whenever $i,j$ are in the same group, and likewise in all slot orders. This follows by taking a unit coordinate in the third slot. Suppose first that some difference $v_i-v_j$ is a unit. Then $u,w$ are supported on $i,j$. Say $u_i$ is a unit, relabelling if necessary. For either of the other two labels $k$ of the group, $u_i-u_k$ is a unit, so $v,w$ are supported on $\{i,k\}$. Intersecting these two possibilities forces both onto $i$ alone. The same argument then forces $u$ onto $i$ alone.

Otherwise all within-group differences in all slots vanish in the residue field. For any pair $i,j$ in the same group one can find a unit coordinate of $u$ outside the pair, since a nonzero residue is repeated on all four labels of its group. The displayed equation forces $v_i=v_j$ in the local ring. Permuting slots places all three vectors in $U$. Their product lies in the core summand of (5).

In that summand the product tensor is symmetric. Primitive representatives of a symmetric product are projectively equal over a local ring. For example, symmetry in the first two slots gives $u_i v_j=u_j v_i$ after cancelling a unit coordinate in the third. A unit coordinate of $u$ then makes $v$ proportional to $u$ by a unit. Write $f:U^*\to R$ for the common representative over the local ring $R$. By (5) there is a linear functional $g:A\to R$ such that

$$
f(\alpha)f(\beta)f(\gamma)=g(\bar\alpha\bar\beta\bar\gamma).
$$

Take $\eta$ with $f(\eta)$ a unit. Using it twice shows that $f$ factors through $A$. Also $f(\eta)^3=g(\bar\eta^3)$ can be evaluated on $Z,Z$ and a lift of $\bar\eta^3$, so $f(Z)$ is a unit. Normalize it to one, rescaling $g$ accordingly. Setting two arguments to $Z$ identifies $f$ with $g$ on the quotient, and setting one to $Z$ gives multiplicativity. This is precisely the diagonal $\operatorname{Spec}A$ condition over $R$. The claim follows, including nilpotents. The intersection has length $s$.

### 1.5. Flat closure and weights

Choose one affine chart in each slot containing all reductions. After unit rescalings the coordinate lists generate a $D$-subalgebra $C\subseteq D^s$. It is finite free, with generic fibre $K^s$ by interpolation on the distinct marked triples. Its spectrum is the flat closure in this chart by the evaluation kernel, and also in the projective product by finiteness over $D$ and separatedness of the target.

Every linear equation of $H$ lifts to a linear equation of the saturated lattice because that lattice is a direct summand. These lifts vanish on the marked products and therefore on their closure under the Segre map. The special fibre lies in the intersection of Section 1.4. Since both have length $s$, they coincide. In particular a basis point has exactly one marked section over it. Indeed, grouping sections by their reductions gives a product decomposition of $C$ by the Chinese remainder theorem, since sections with different reductions have comaximal ideals. Each group has rank equal to its number of generic points.

Trilinear evaluation surjects onto the special algebra. Its dual image contains each added cube and all $T_k$ by the description of the disjoint union, so has dimension $s$ by (5). Using the chart trivializations, Nakayama's lemma now gives surjectivity onto $C$ over $D$. The functional on $K^s$ defined by the corresponding chart weights is regular on $C$, since its values on trilinear evaluations are entries or contractions of the regular tensor $B(t)$. Applying it to the idempotent of an isolated section gives its regular weight. In the reduction the coefficient of $p^{\otimes3}$ is forced by (5) to be $d_p$ when the vectors reduce to $p$. Changing chart normalizations only transfers units between the vectors and the weight. This proves Theorem 1. For cubes the marked sections lie on the closed diagonal, so the same proof gives the Veronese assertion.

## 2. Smooth cubics over affine space

**Theorem 2.** Let $F\colon\mathbb A^q_{\mathbb C}\to\operatorname{Sym}^3 V$ be an algebraic map whose values define smooth cubic hypersurfaces of dimension $m=\dim V-2\ge3$. All its values are projectively linearly equivalent. The scheme-theoretic inverse image of any closed cone invariant under change of variables is empty or all of $\mathbb A^q$.

**Proof.** The hypersurfaces form a smooth projective family, by the relative Jacobian criterion. Their primitive middle integral cohomology carries a polarized variation of Hodge structure, with primitivity defined using the relative hyperplane class. The complex base is contractible, so the integral local system is constant. By the theorem of the fixed part, the Hodge filtration is constant as well. See Schmid's theorem in the form given in [Milne, *Shimura varieties and motives*, Theorem 2.21](https://www.jmilne.org/math/xnotes/Seattle2.pdf#page=28). Applying it to the rational variation suffices since the integral lattice and polarization are fixed by parallel transport.

The quasi-finite Torelli theorem of [Javanpeykar and Loughran, *Complete intersections: Moduli, Torelli, and good reduction*, Theorem 2.8](https://arxiv.org/pdf/1505.02249#page=11) now gives finitely many linear isomorphism classes. Neither exception applies to a cubic of dimension $m\ge3$.

To see that only one class occurs, consider the corresponding projective orbits. All have the same dimension. Indeed, the partial derivatives of a smooth cubic $f$ have no common projective zero by Euler's identity. They form a homogeneous system of parameters in the polynomial ring and hence a regular sequence. Their syzygies are generated by the Koszul relations with quadratic coefficients, so there is no nonzero syzygy with linear coefficients. An infinitesimal projective stabilizer gives a linear vector field carrying $f$ to a scalar multiple of $f$. Subtracting a multiple of the Euler field produces just such a syzygy, so the projective stabilizer has zero Lie algebra. Each orbit thus has the full group dimension.

An algebraic group orbit is locally closed, and its boundary in its closure has strictly smaller dimension. Since the boundary is invariant, none of the finitely many equal-dimensional orbits can lie in the boundary of another, or even meet it. Thus each is closed in their union. The irreducible image of the base in projective space lies in a single orbit.

Membership in an invariant cone is consequently constant. If every point belongs, all pulled-back equations vanish on the reduced affine base and hence vanish identically. If no point belongs, the pulled-back ideal is the unit ideal by the Nullstellensatz. This proves the scheme assertion.

In the cited construction $\dim V=4n$ with $n\ge2$. Both the ordinary and symmetric border-rank cones are invariant under simultaneous changes of variables. Even allowing arbitrary algebraic dependence of the coefficients, smoothness at every parameter therefore rules out every nonempty proper section. This leaves intact the original construction's smoothness at prescribed finite sets of parameters.
