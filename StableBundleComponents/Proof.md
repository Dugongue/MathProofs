# Every projective scheme as a union of components of a moduli space of slope-stable vector bundles

*Research argument. The stability input is stated explicitly below. Independent verification of the argument and the input is pending.*

## 1. Statement

All varieties and schemes in this note are over $\mathbb C$. Let $M_X(P)$ denote the projective moduli scheme of Gieseker-semistable sheaves of Hilbert polynomial $P$ on a smooth polarized projective variety $X$. A slope-stable vector bundle is Gieseker stable. We use the following result of the companion argument [1].

**Stability input.** For a bounded family of slope-stable torsion-free sheaves $F$ on a fixed smooth polarized projective variety $(X,A)$ of dimension at least two, the kernel of the complete evaluation
$$
H^0(X,F\otimes A^m)\otimes\mathcal O_X\longrightarrow F\otimes A^m
$$
is slope-stable for all sufficiently large integers $m$, uniformly for the members of the family.

Only the case of a smooth hypersurface with its hyperplane polarization is needed for the main application. The implication from this input is the subject of the note.

**Theorem.** Given any nonempty projective scheme $W$ with a very ample bundle, there is a smooth simply connected hypersurface $H$ with ample canonical bundle and $\operatorname{Pic}(H)=\mathbb Z[\mathcal O_H(1)]$ with the following property. For **every** nonempty Hilbert scheme $\operatorname{Hilb}^{P}(W)$ there is a polynomial $Q$ and an open and closed immersion
$$
\operatorname{Hilb}^{P}(W)\ \hookrightarrow\ M_H(Q)
$$
whose image consists entirely of slope-stable vector bundles. This is an isomorphism onto a union of connected components with their full scheme structures. The bundles in this image have the same determinant, and the image has a universal family. For fixed $W$ the same hypersurface serves all $P$. The polynomial and bundle rank may vary with $P$.

In particular $\operatorname{Hilb}^{1}(W)=W$. If $W$ is connected, it occurs as a whole connected component of the projective semistable moduli scheme, consisting exclusively of slope-stable bundles. Every prescribed finite collection of connected projective schemes can occur as different components of one such moduli scheme, by taking their disjoint union for $W$ and using $P=1$. The assertion permits nilpotents of arbitrary order.

The method of [3] using partial spaces of sections gives control of singularities up to smooth parameters. Here the use of all sections removes the Grassmannian parameters. A related construction of moduli of generalized syzygies for locally free sheaves is due to Fantechi and Miró-Roig [4]. We give the deformation comparison for the torsion-free intermediate terms, including its inverse on families.

## 2. An open immersion by complete evaluation

Let $X$ be smooth connected projective of dimension $n\ge3$, with $H^1(X,\mathcal O_X)=0$ and very ample $A$. Write $F(m)=F\otimes A^m$. Let $\mathcal U$ be an open substack in the stack of slope-stable torsion-free sheaves with one fixed Hilbert polynomial $P_0$. Choose $m$ such that for every geometric member $F$ of $\mathcal U$ the following hold, writing $G=F(m)$.

* $G$ is globally generated with $H^i(G)=0$ for $i>0$.
* $\operatorname{Ext}^i_X(G,\mathcal O_X)=0$ for $i=0,1,2$.
* The complete evaluation kernel $K$ is slope-stable of positive rank.

In a bounded family, the first two properties follow for high twists by uniform Serre vanishing and generation, and duality in the form
$$
\operatorname{Ext}^i_X(G,\mathcal O_X)
   \simeq H^{n-i}(X,G\otimes\omega_X)^\vee .
$$
The third follows from the stability input. Put $v=P_0(m)$.

**Lemma.** The construction
$$
0\to K\longrightarrow H^0(X,G)\otimes\mathcal O_X
  \longrightarrow G\to0
\tag{1}
$$
identifies $\mathcal U$ with an open substack of slope-stable torsion-free sheaves of polynomial
$$
P_1(t)=v P_{\mathcal O_X}(t)-P_0(t+m).
$$
It induces an open immersion on the corresponding stable moduli schemes whenever $\mathcal U$ is the inverse image of an open of stable moduli.

**Proof.** In families the space of global sections is a vector bundle on the base commuting with base change. Evaluation is surjective by Nakayama, and the kernel is flat over the base. It is torsion-free on fibres as a subsheaf of a bundle. By (1) and the stated vanishings,
$$
\operatorname{Hom}_X(K,\mathcal O_X)=H^0(X,G)^\vee,\qquad
\operatorname{Ext}^1_X(K,\mathcal O_X)=0 .
\tag{2}
$$
The first identification is by restriction from the middle term of (1). In particular the canonical evaluation of $K$ against its maps to $\mathcal O_X$ recovers exactly the inclusion in (1).

For a flat family $K'$ near any point of this image, the relative space of maps to $\mathcal O_X$ is locally free of rank $v$ and compatible with base change. Indeed the derived relative Hom followed by proper pushforward is perfect on Noetherian charts, with derived base change, by smoothness and projectivity of $X$ and flatness over the base. At the point it has zero cohomology in degrees $-1$ and $1$ by (2) and the absence of negative Ext. Split off invertible matrix entries in a finite free complex at the point. The remaining complex has zero terms in those two degrees locally, so the degree-zero term gives the assertion.

Call the dual of this bundle $V'$. The natural map
$$
K'\longrightarrow V'\otimes\mathcal O_X
$$
is fibrewise injective as a map of sheaves on $X$ at the indicated point. After shrinking the base it is injective with flat cokernel $G'$ by the fibrewise flatness criterion and properness. The condition $G'(-m)\in\mathcal U$ is open, since torsion freeness and slope stability are open and the polynomial is forced by the sequence. The map $V'\to H^0(X,G')$, in relative notation, is an isomorphism near the point. Both sides are vector bundles of rank $v$ and the map is an isomorphism there by (1). Consequently these open conditions give an inverse on families. All calculations on charts are natural and commute with pullback, and the inverse identities hold on families by (2) and the isomorphism of section bundles. The identification respects scalar automorphisms. Stable stacks are scalar gerbes over the stable moduli schemes, so the open identification descends, equivalently by working étale locally with universal families. This proves the lemma.

If the open of stable moduli on the source is proper, the resulting open immersion into $M_X(P_1)$ has closed image as well, since $M_X(P_1)$ is separated. Slope stability is open in the Gieseker-stable torsion-free locus. In particular an initially proper union of components can be iterated through the lemma with a new high twist each time. A universal family, when present, is carried through (1) on the given base itself.

## 3. From arbitrary Hilbert schemes to bundles

By the construction of [2, §§1–4], choose a single smooth hypersurface $H$ containing $W\times\mathbf P^1$ such that
$$
\operatorname{Hilb}^{P}(W)\longrightarrow
\operatorname{Hilb}^{P^\sharp}(H),\qquad
Z\longmapsto Z\times\mathbf P^1,\qquad
P^\sharp(t)=(t+1)P(bt)
$$
is open and closed for every $P$, for a fixed $b\ge2$. Choose $n=\dim H\ge\dim W+4$ and $n\ge5$. We may take the hypersurface degree arbitrarily large. Adjunction and Lefschetz give the stated canonical, fundamental group and Picard properties. Also $H^1(\mathcal O_H)=0$ by the hypersurface sequence.

Every subscheme in the target Hilbert scheme has codimension at least three by the degree of its polynomial. Passing to its ideal identifies that Hilbert scheme with $M_H(P_{\mathcal O_H}-P^\sharp)$ by [2, §6]. Briefly, rank and determinant of a torsion-free sheaf of this polynomial are fixed by the top two coefficients and $\operatorname{Pic}(H)=\mathbb Z$. Its reflexive hull is $\mathcal O_H$, and the ideal inclusion is recovered in families by evaluation since $\operatorname{Hom}(I,\mathcal O_H)=\mathbb C$ and $\operatorname{Ext}^1(I,\mathcal O_H)=0$ for each such ideal $I$. The universal ideal restricts to the required family on $\operatorname{Hilb}^{P}(W)$. It has slope-stable fibres of rank one.

Starting with this proper open and closed image, iterate (1) $n$ times. Each family remains bounded since its base stays the original projective Hilbert scheme. At every step we choose one twist valid on the entire family, increasing it further to ensure positive kernel rank. The local projective dimension at any stalk of any geometric fibre drops by one if positive, and remains zero if already zero. This follows from (1) since twisting does not change the local module up to isomorphism and the middle term is free. Every stalk on the smooth $n$-fold has projective dimension at most $n$. Hence after the stated steps the kernels are vector bundles. The family is also locally free on the product, by flatness and local freeness of its fibres. Fixed determinant follows from the common polynomial on a variety whose Picard group is generated by the hyperplane class.

The lemma gives the desired open and closed immersion at every step and identifies the original scheme including its nilpotents. This proves the theorem, subject to the stability input.

## 4. Additional structure

These components preserve more than tangent spaces during passage from ideals to bundles. For two sheaves $F_1,F_2$ at the same stage, with corresponding kernels $K_1,K_2$, the construction identifies
$$
\operatorname{Ext}^i_H(K_1,K_2)\simeq
\operatorname{Ext}^i_H(F_1,F_2),\qquad 0\le i\le n-2.
$$
Indeed increase each twist to give $\operatorname{Ext}^i_H(G_j,\mathcal O_H)=0$ for $0\le i<n$ by the same duality argument. Since $H^i(\mathcal O_H)=0$ for $0<i<n$, (1) gives $\operatorname{Ext}^i(K_1,\mathcal O_H)=0$ for $1\le i\le n-2$. Applying the two long exact Ext sequences yields
$$
\operatorname{Ext}^i(K_1,K_2)
 \simeq\operatorname{Ext}^{i-1}(K_1,G_2)
 \simeq\operatorname{Ext}^i(G_1,G_2)
$$
for $2\le i\le n-2$. In degrees zero and one, both pairs of groups are the kernel and cokernel of the same map
$$
\operatorname{Hom}(H^0(G_1),H^0(G_2))
 \longrightarrow\operatorname{Hom}(K_1,G_2),
$$
by (2) and the complete evaluation property. Untwisting gives the assertion. This compares the sheaves on $H$ during iteration. It makes no assertion about identifying all derived deformation theories on $W$ and $H$.

One topological consequence is that **every finitely presented group** is the topological fundamental group of a connected projective component made entirely of slope-stable vector bundles on a smooth simply connected hypersurface. Indeed realize the group by a connected finite two-dimensional simplicial complex. Use the normal crossing construction of Kollár [5], starting with one plane in $\mathbf P^3$ per vertex in linear general position. Blow up nonface triple points and then the strict transforms of nonedge pair lines, which are now disjoint. Take the union of the final strict transforms of the planes. Each component is simply connected, being a plane blown up at finitely many points. All nonempty pair and triple intersections are connected, with exactly the prescribed nerve. Van Kampen on a compatible triangulation gives the group of the nerve. Apply the theorem with this projective union as $W$ and $P=1$.

## References

1. *Asymptotic slope stability of complete evaluation kernels in arbitrary rank*, companion manuscript.
2. *All Hilbert schemes and Simpson moduli of a projective scheme inside one smooth hypersurface*, companion manuscript.
3. *Murphy's Law for slope-stable vector bundles on varieties of irregularity zero*, companion manuscript.
4. B. Fantechi and R. M. Miró-Roig, [Moduli of generalized syzygy bundles](https://arxiv.org/abs/2306.04317), Pure and Applied Mathematics Quarterly **20** (2024).
5. J. Kollár, [Simple normal crossing varieties with prescribed dual complex](https://arxiv.org/abs/1301.1089).
