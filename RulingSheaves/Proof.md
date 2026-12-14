# All Hilbert schemes and Simpson moduli of a projective scheme inside one smooth hypersurface

*Written research argument. Independent verification is pending. No priority claim is made.*

## Abstract

Let $W$ be an arbitrary complex projective scheme, possibly singular or nonreduced. We construct one smooth hypersurface $H$ with ample canonical bundle on which every Hilbert scheme, every Quot scheme of a trivial bundle and every moduli space of Gieseker-semistable sheaves of $W$ occurs as a union of connected components. The construction preserves scheme structure, full semistable stacks and exact sequences. The same equation works for all Hilbert polynomials. For points of any prescribed bounded length, the corresponding Hilbert and Quot schemes on the hypersurface have no additional components. The proof uses a family of disjoint lines and a linear independence condition on the equation along each line.

## 1. Statement

Fix a very ample bundle $B$ on $W$ and an integer $R\ge 1$. We work over $\mathbb C$. Use $B$ for the Hilbert polynomial on $W$ and the hyperplane bundle on a hypersurface. Write $\mathcal M_X(P)$ for the stack of pure Gieseker-semistable sheaves with Hilbert polynomial $P$ and $M_X(P)$ for its projective Simpson moduli scheme. Families of coherent sheaves in moduli problems are flat over the parameter scheme and of finite presentation. All stacks and spaces here are classical.

**Theorem.** Choose any $b>R$ and put
$$
S=W\times\mathbf P^1,\qquad p:S\to W,\qquad
P^\sharp(m)=(m+1)P(bm).
$$
Embed $S$ using $B^b\boxtimes\mathcal O(1)$ and enlarge the projective space linearly as needed. In every sufficiently large degree there exists a smooth geometrically integral hypersurface $H$ containing $S$, with $K_H$ ample, for which all the following hold. Write $i:S\hookrightarrow H$ and $\Phi(E)=i_*p^*E$.

1. The exact functor $\Phi:\operatorname{Coh}(W)\to\operatorname{Coh}(H)$ is fully faithful with extension-closed image. It identifies all classical infinitesimal deformations of any sheaf, including their automorphisms. On the stack of all coherent sheaves it induces an open immersion.
2. For every $P$ and every $q\ge 1$ there are open and closed immersions
$$
\begin{aligned}
\operatorname{Quot}_W(\mathcal O^q,P)&\longrightarrow
   \operatorname{Quot}_H(\mathcal O^q,P^\sharp),\\
\mathcal M_W(P)&\longrightarrow \mathcal M_H(P^\sharp),\\
M_W(P)&\longrightarrow M_H(P^\sharp).
\end{aligned}
$$
The first includes the Hilbert schemes at $q=1$. Stability is preserved and reflected. The maps also identify flags of quotients with the loci where all the terms belong to the indicated images.
3. For $P=r$ constant with $1\le r\le R$, all three immersions are isomorphisms onto the entire target. In particular
$$
\operatorname{Hilb}^{r}(W)\ \simeq\
\operatorname{Hilb}^{r(m+1)}(H).
$$
Here $\operatorname{Hilb}^{r}(W)$ parametrizes length-$r$ subschemes. This assertion allows embedded and isolated points in the definition of the Hilbert and Quot functors on the right.

Thus the hypersurface simultaneously carries the classical moduli of a singular scheme in every dimension. At $r=1$ the Hilbert identification recovers the realization of $W$ by lines [1]. The construction is inspired by the relation test for confinement of stable maps [2]. We give an independent argument using ordinary incidence estimates.

## 2. The hypersurface

Write $S\subset\mathbf P^u\subset\mathbf P^N$, with $N\ge5$ and $N-u>\dim S$. Choose homogeneous forms $G_1,\ldots,G_s$ of one degree $a\ge1$ generating the ideal sheaf of $S$ in $\mathbf P^N$ after the appropriate twist. Such forms exist by Serre's theorem. For $D$ sufficiently large we choose
$$
F=\sum_{j=1}^s G_j A_j,\qquad \deg A_j=D,\qquad H=V(F).
$$
The following three open conditions, or open subsets implying them, can be imposed simultaneously in the affine space of tuples $(A_j)$.

* **Smoothness.** Outside $S$ the first jets of $F$ at any fixed point are unrestricted since some $G_j$ is a unit there in a local trivialization. A singularity there imposes $N+1$ conditions. At a point of $S$ the possible differentials span a space of dimension at least $N-u$, since the ideal contains the equations of the linear subspace. The values of the $A_j$ are freely variable at the point. Both bad incidences have dimension smaller than the parameter space. Smoothness implies geometric integrality here, since two positive-degree factors would meet. Adjunction gives ampleness of $K_H$ for $D+a>N+1$.
* **Small curves.** Every integral curve of degree at most $R$ in $H$ lies in $S$. Indeed the integral curves of those degrees in $\mathbf P^N$ range through a finite-type parameter space. Their arithmetic genera are nonnegative and bounded above by the plane genus bound, by generic birational plane projection and finiteness of a nonconstant projective map of integral curves. Thus only finitely many Hilbert schemes are needed. On a fixed such curve outside $S$, pick $G_j$ nonzero at its generic point. Varying $A_j$ imposes at least $D+1$ independent conditions for vanishing of $F$ on the curve, by taking powers of two linear forms whose ratio is nonconstant. This exceeds the fixed parameter dimension for $D$ large. The incidences are constructible by the universal families, so the bad image has proper closure. Inside $S$, any curve projecting nontrivially to $W$ has degree at least $b$. Hence all integral curves of degree at most $R$ are ruling lines $L_w=\{w\}\times\mathbf P^1$.
* **Independence along the rulings.** For every geometric $w$ require injectivity of
$$
H^0(L_w,\mathcal O(a))^{\oplus s}
 \xrightarrow{(A_1,\ldots,A_s)}
H^0(L_w,\mathcal O(a+D)).
\tag{1}
$$
A fixed nonzero projective tuple in the source imposes at least $D+1$ independent conditions for a relation, since restriction to a line is surjective and multiplication by a nonzero section is injective. The choices of line and projective tuple have dimension at most $\dim W+s(a+1)-1$.

The incidence estimates prove simultaneous existence. In what follows only (1) and smoothness are used until the last section.

## 3. All extensions and infinitesimal deformations

On $W$, condition (1) says that the morphism of vector bundles
$$
(p_*\mathcal O_S(a))^{\oplus s}\longrightarrow p_*\mathcal O_S(a+D)
$$
has full column rank everywhere. It is locally split injective, also on nonreduced $W$, by invertibility of maximal minors. Here $\mathcal O_S(t)$ denotes the ambient twist. For every coherent $U,V$ on $W$, the map
$$
\operatorname{Hom}_H(\Phi U,(\Phi V)(a))^{\oplus s}
  \longrightarrow \operatorname{Hom}_H(\Phi U,(\Phi V)(a+D))
\tag{2}
$$
induced by the row $(A_j)$ is injective. Indeed, tensor the locally split injection with $V$ and apply $\operatorname{Hom}_W(U,-)$. Adjunction identifies the result with (2), using the projection formula on the product. The calculation is unchanged after any extension of the ground field.

Exactness and full faithfulness of $\Phi$ follow from flatness of $p$, the closed immersion $i$ and $p_*p^*=\mathrm{id}$. They hold also on families. Consider an extension on $H$
$$
0\longrightarrow\Phi V\longrightarrow T\longrightarrow\Phi U\longrightarrow0 .
$$
Since multiplication by each $G_j$ kills both ends, it induces a map $\Phi U\to(\Phi V)(a)$. The equation $F=0$ says these maps are in the kernel of (2). Thus they vanish and $T$ is a sheaf on $S$. On applying $p_*$ the sequence stays exact, since $R^1p_*p^*V=0$. Pulling back and using the counit gives $p^*p_*T\simeq T$ on $S$, by the isomorphism on the two ends. This proves extension closure. The same proof works over arbitrary parameter schemes for extensions of pulled-back families.

For clarity, the argument also proves openness on the entire stack of coherent sheaves. This stack is algebraic and locally of finite type for a projective scheme [3]. The morphism is a monomorphism by full faithfulness in families. To check formal étaleness locally, take a small extension of Artinian local base rings with residue field $K$ and a flat deformation on $H$ whose reduction lies in the image. One may check at closed points over $\mathbb C$, or more generally use compatible coefficient fields for the local Artinian $\mathbb C$-algebras in the test, by taking a coefficient field upstairs and its image downstairs. Viewed over $K$, the deformation has a finite filtration by copies of the closed fibre by flatness. Extension closure over $K$ makes it a pullback from $W_K$ followed by $i_*$. The Artinian ring action descends uniquely by full faithfulness. The resulting module on the base change of $W$ is flat over the Artinian ring, since this can be checked after faithfully flat pullback along $p$ and the closed immersion does not alter flatness over the base. Full faithfulness also gives the specified identification on reduction and uniqueness up to unique compatible isomorphism.

This is the infinitesimal criterion for an étale morphism in the locally finite type Noetherian setting. Equivalently one applies it on a scheme atlas of the target and étale charts of the representable base change of the monomorphism. An étale monomorphism is an open immersion. It follows in particular that all families with geometric fibres in the image descend, including families over nonreduced bases.

These comparisons give isomorphisms on $\operatorname{Hom}$ and $\operatorname{Ext}^1$. No identification of higher derived Hom complexes is implied. For example high self-Ext groups of the residue field of a singular point can persist arbitrarily far on $W$, whereas $H$ is smooth of finite dimension.

## 4. Quot schemes and stability

A quotient on $W$ gives a quotient on $H$ by composing with the restriction $\mathcal O_H^q\to i_*\mathcal O_S^q$. Conversely every map $\mathcal O_H^q\to\Phi E$ comes from a unique map $\mathcal O_W^q\to E$, and surjectivity is equivalent by faithful flatness. The same holds in families. Hence on Quot schemes the map is the inverse image of the open immersion of sheaf stacks. It is closed as well by projectivity of the source and separatedness of the target. Full faithfulness handles commuting diagrams of the quotients, so the description applies to flags with the specified terms.

For stability, first work on $S$ since pushforward by $i$ preserves the lattice of subsheaves and the Hilbert polynomial. A pure sheaf $E$ on $W$ pulls back to a pure sheaf with dimension increased by one. This follows on the affine charts from the description of associated primes under polynomial extension. The polynomial becomes $P^\sharp$ by the product formula. The transformation preserves and reflects order and equality of reduced Hilbert polynomials for sheaves of the same dimension, since it rescales the leading coefficient by a common positive factor and multiplies values at $bm$ by $m+1$. Consequently instability downstairs implies instability upstairs, and the analogous statement holds for failure of stability.

Suppose now that $E$ is semistable. If $p^*E$ were unstable, its first Harder–Narasimhan term would be invariant under the action on the second factor by $\operatorname{PGL}_2$. The polarization is preserved up to isomorphism. Every such invariant subsheaf of $p^*E$ is $p^*E'$ for a subsheaf $E'\subset E$. Indeed its translates define a morphism from the reduced group to the Quot scheme of $p^*E$, constant on all closed points and hence constant as a morphism. The resulting equality of subsheaves on the product with the group may be pulled back along local sections of $\operatorname{PGL}_2\to\mathbf P^1$ sending a fixed point to a varying point. This identifies the quotient with the pullback of its restriction at the fixed point, compatibly with the quotient map. Thus a destabilizing term would contradict semistability of $E$.

If $E$ is stable, apply the same argument to the socle of $p^*E$ in the finite-length category of semistable sheaves with its reduced polynomial. This is its canonical maximal polystable subsheaf of the same reduced polynomial. It must be the whole pullback by stability downstairs. A polystable object with endomorphism ring $\mathbb C$ is stable, and full faithfulness gives precisely that endomorphism ring. This proves both claims on stability.

The open immersion on semistable stacks has image saturated for S-equivalence. A Jordan–Hölder filtration downstairs pulls back to one upstairs. Any other object with the same graded object is obtained by extensions of these factors and so belongs to the image. The induced map between projective Simpson moduli schemes [4] has closed image. The inverse image of that closed set in the target stack equals the image of our open immersion by saturation, verified on closed points in finite-type atlases. Hence the substack is open and closed. Its image in the Simpson scheme is open and closed too, since the good quotient topology is the quotient topology. Restricting a good quotient to an open and closed component gives the good quotient there. By uniqueness this identifies the scheme downstairs with that whole open and closed subscheme, with its scheme structure.

In particular, for each fixed reduced polynomial the induced full exact subcategory is closed under subobjects and quotients **within the corresponding semistable category**. Indeed all its simple factors lie in the image, which is extension-closed. Consequently the classical stacks of short exact sequences and flags agree with the corresponding parts of the ambient stacks. This includes the extension correspondences used for ordinary Hall multiplication.

## 5. Why all components occur for bounded length

We prove that no other objects occur for the polynomials $r(m+1)$ with $1\le r\le R$. All one-dimensional components of a geometric support are then disjoint ruling lines, by the small-curves condition and positivity of multiplicities in the leading coefficient.

Fix such a line $L=L_w$. Its conormal bundle $N^*_{L/H}$ is globally generated. In fact a section of $N_{L/H}(-1)$ defines a map from the conormal sheaf of $L$ in $H$ to $\mathcal O_L(-1)$. Its values on the equations $G_j$ give a tuple of sections of $\mathcal O_L(a-1)$ with relation $(A_j)$. Multiplying by a nonzero linear form reduces to (1), so these values vanish. The map factors through the conormal of $L$ in $S$, which is a trivial bundle with fibre $\mathfrak m_w/\mathfrak m_w^2$. Such a map is zero. By splitting on $\mathbf P^1$, the vanishing $H^0(N_{L/H}(-1))=0$ proves global generation of the dual.

Split a sheaf $T$ with the prescribed polynomial according to its disjoint support components, separating any isolated points. For the part $T_L$ on $L$, let $J$ be its line ideal in $H$, and put $Q=T_L/JT_L$. The finite filtration by powers of $J$ has layers admitting surjections
$$
Q\otimes\operatorname{Sym}^k N^*_{L/H}
   \twoheadrightarrow J^kT_L/J^{k+1}T_L .
$$
If $T$ is a quotient of a trivial bundle then $Q$ is globally generated. If $T$ is instead pure semistable, each line-bundle summand of $Q$ modulo torsion is a quotient of $T$ and has reduced polynomial at least $m+1$. Thus it has nonnegative degree. A sheaf on $\mathbf P^1$ splits as its torsion plus a vector bundle, so again $Q$ is globally generated.

All layers are therefore globally generated. Each has Euler characteristic at least its rank, with equality precisely for a sum of copies of $\mathcal O_L$, allowing the zero sum. Isolated points contribute strictly positive Euler characteristic. Since $\chi(T)=r$ is the sum of the ranks, there are no isolated points and every layer is a sum of copies of $\mathcal O_L=\Phi(k(w))$. Extension closure gives $T=\Phi E$. The polynomial forces $E$ to have length $r$. This proves surjectivity on geometric points and therefore the asserted isomorphisms, since the immersions were already open and closed.

The proof also describes the image for arbitrary $r$ on sheaves of this polynomial whose support is a finite union of rulings. In the quotient problem it suffices that all positive-dimensional support components be rulings. The Euler characteristic argument eliminates the remaining zero-dimensional contributions.

## 6. Rank one and trivial determinant

The same Hilbert schemes occur in moduli of sheaves of full support. Take $\dim H\ge\dim W+4$, as one may in the construction. For each polynomial $P$ occurring on the Hilbert scheme of $W$, let $Q=P_{\mathcal O_H}-P^\sharp$. Then
$$
\operatorname{Hilb}^{P}(W)\ \hookrightarrow\
\operatorname{Hilb}^{P^\sharp}(H)\ \simeq\ M_H(Q)
$$
is open and closed, and is an isomorphism if $P=r$ with $1\le r\le R$. Every sheaf in the right-hand moduli space is rank-one torsion-free, stable, with trivial determinant. In particular, taking $r=1$ exhibits **any projective scheme as an entire moduli scheme of stable rank-one torsion-free sheaves on a smooth hypersurface**.

Indeed every subscheme with polynomial $P^\sharp$ has codimension at least three. Its ideal sheaf is torsion-free of rank one and stable, since a proper nonzero subsheaf has the same rank and a nonzero torsion quotient. Conversely a pure sheaf with polynomial $Q$ has full support and rank one by the leading coefficient, and is torsion-free by purity. Its reflexive hull is a line bundle because $H$ is smooth, and the cokernel of the hull map is supported in codimension at least two. By the Grothendieck–Lefschetz theorem $\operatorname{Pic}(H)=\mathbb Z[\mathcal O_H(1)]$. The coefficient one below the leading one in $Q$ equals that for $\mathcal O_H$ and determines the twist of the hull, which is therefore zero. This gives the ideal sheaf of a unique subscheme $Z$ with the required polynomial.

Here is the family argument. For every such $Z$ we have
$$
\operatorname{Hom}_H(I_Z,\mathcal O_H)=\mathbb C,\qquad
\operatorname{Ext}^1_H(I_Z,\mathcal O_H)=0.
$$
Indeed $\operatorname{Ext}^j_H(\mathcal O_Z,\mathcal O_H)=0$ for $j<3$ by Serre duality and the dimension of $Z$, and $H^1(H,\mathcal O_H)=0$ by the hypersurface sequence. For a flat family $E$ over $T$ the relative Hom to $\mathcal O_{H\times T}$, pushed to $T$, is therefore a line bundle $L$ commuting with base change. To see this on Noetherian charts, the derived relative Hom followed by proper pushforward is perfect and commutes with derived base change, since $H$ is smooth projective and $E$ is flat over $T$. Locally split off unit entries of the differentials of a finite free complex at the point in question. The remaining terms in degrees $-1$ and $1$ vanish and degree zero has rank one by the fibre calculation. These calculations on charts suffice by pullback from the stack of stable sheaves.

Evaluation $E\otimes L\to\mathcal O_{H\times T}$, with $L$ pulled back, is fibrewise the ideal inclusion up to scalar. The local criterion of flatness makes it injective with flat cokernel. This construction is inverse to forming the universal ideal, up to tensoring a family by a line bundle from the base. More precisely the stable stack is the product of the Hilbert scheme with the classifying stack of line bundles. Its moduli scheme is therefore the indicated Hilbert scheme, including any nilpotents.

## References

1. *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*, Hexagon 2612.00619v1.
2. *Stable maps of every degree and entire curves on a smooth hypersurface*, manuscript, December 2026.
3. The Stacks Project Authors, [Algebraicity of the stack of coherent sheaves](https://stacks.math.columbia.edu/tag/09DS).
4. C. T. Simpson, [Moduli of representations of the fundamental group of a smooth projective variety I](https://www.numdam.org/item/PMIHES_1994__79__47_0/), Publications Mathématiques de l'IHÉS **79** (1994), 47–129, §1.
