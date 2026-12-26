# Integral homology of simplicial Segre products from flag counts and homology of one factor

Let $Y$ be a finite balanced complex of rank $d\ge1$, so every facet contains one vertex of each color in $[d]$. Write $f_I(Y)$ for the number of faces with color set $I$, including $f_\varnothing=1$. Assume

$$
\widetilde H_i(\operatorname{lk}_Y F;\mathbb Z)=0
\qquad(F\ne\varnothing,\ i<d-|F|-1).
\tag{B}
$$

This is the integral homology version of the Buchsbaum condition. For example, the barycentric subdivision of a closed triangulated manifold satisfies it. No global homology vanishing or torsion restriction is imposed.

Let $X$ be **any** finite simplicial complex properly colored by $[d]$. The Segre product $X\circ Y$ has vertices $(x,y)$ of matching colors. Faces have distinct colors and project to faces in both factors.

**Theorem 1.** Among balanced complexes satisfying (B), the following data determine each other.

1. The flag face counts and the integral homology groups of $Y$.
2. The integral homology groups of $X\circ Y$ for every $X$ as above.
3. The integral homology groups for just the $2^d$ tests in which $X$ is the join of one or two isolated points in each color.

At each prime separately, equal data even give isomorphisms of the augmented chain complexes of the products over $\mathbb Z_{(p)}$, natural in all color-preserving maps of $X$, commuting with projection to $X$. In particular equal data preserve the abstract integral kernels and cokernels of the induced maps in homology for each such map of tests. The chain isomorphisms can depend on the prime. If the homology of $Y$ is torsion-free they can be taken over $\mathbb Z$ itself.

The restriction on the factor $Y$ is essential to the proof. The test $X$ may have singularities of arbitrary depth, and products in several factors can be treated by successively changing one factor at a time.

[Björner and Welker, Theorem 8](https://arxiv.org/abs/math/0312516) established Cohen–Macaulay preservation for simplicial Segre products. An algebraic precedent for decomposing a Buchsbaum module into standard summands is S. Goto, *Maximal Buchsbaum modules over regular local rings and a structure theorem for generalized Cohen–Macaulay modules*, in *Commutative Algebra and Combinatorics*, Advanced Studies in Pure Mathematics, 1987. For flag enumerators see [Juhnke-Kubitzke, Murai, Novik and Sawaske](https://sites.math.washington.edu/~novik/publications/BalancedGLBT.pdf). The proof below uses a local chain model that retains prime-power torsion. It also gives a formula for the extra homology caused by a single board with too few letters in a simultaneous packing problem.

## 1. The face diagram

Let $R$ be $\mathbb Z_{(p)}$ or a field. We also allow $\mathbb Z$ when the integral homology of $Y$ is torsion-free. Orient faces by increasing color. Set

$$
F_Y(J)=R\{\text{faces of }Y\text{ with color set }J\}.
$$

The restriction to $I\subset J$ sends each basis vector to its subface on $I$. For any such diagram $F$, let $C(F)$ have chain group $\bigoplus_{|J|=k+1} F(J)$ in degree $k$, starting at $-1$, with the alternating deletion differential. Then $C(F_Y)$ is the augmented chain complex, and

$$
F_{X\circ Y}=F_X\otimes F_Y
$$

with pointwise tensor product. A fixed facet of $Y$ splits off the constant diagram $R$ by the map sending every face to $1$.

Use the following two kinds of diagrams.

* $P_I(J)=R$ if $I\subseteq J$, zero otherwise, with identity maps between its nonzero values.
* For a nonnegative finite free chain complex $T$, let $D(T)(J)$ consist of chain maps from the **ordinary**, unaugmented chains of the simplex on $J$ to $T$, with restriction by precomposition. Its value at the empty set is zero. Every value is free over the principal ideal domain $R$.

Choose $T$ from the reduced homology of $Y$ over $R$. For a free generator in degree $i$, take one copy of $R$ there. For each cyclic summand $R/(p^a)$ in degree $i$ over the local ring, take $R\xrightarrow{p^a}R$ in degrees $i+1,i$. Form the direct sum. Thus $B_i(T)\subseteq pZ_i(T)$ locally, where $B$ denotes boundaries and $Z$ cycles. In the field and torsion-free integral cases $B_i(T)=0$.

**Theorem 2.** There is a diagram isomorphism, respecting the map to the constant diagram,

$$
F_Y \cong P_\varnothing\oplus D(T)\oplus
\bigoplus_{\varnothing\ne I\subseteq[d]} P_I^{\,m_I}.
\tag{1}
$$

The multiplicities are determined recursively by

$$
\sum_{\varnothing\ne I\subseteq J} m_I
=f_J(Y)-1-\operatorname{rank}_R D(T)(J).
$$

### Rank selection

For every nonempty $J$, the inclusion of the induced complex $Y[J]$ into $Y$ induces isomorphisms of reduced homology below degree $|J|-1$ and a surjection in that degree.

To prove this first strengthen (B) by including the empty face. The strengthened condition is preserved by deleting any one color, in the resulting rank. Indeed the original complex is recovered by coning off the vertex links at that color, with cones disjoint outside their bases. Reduced relative homology is thus zero below the original dimension. The long exact sequence gives the desired vanishing below the new dimension. The same argument in every surviving face link proves the strengthened condition, with purity given by extending to original facets. Iterating proves the assertion about the strengthened condition for any selection. Now each vertex link in $Y$ satisfies this stronger condition. Adding colors to $J$ one at a time therefore attaches cones on selected vertex links with vanishing below their dimension. At a step with $t$ colors already present the relative homology vanishes below $t$. The claimed comparison follows. These arguments work over $R$ by the universal coefficient theorem.

### Lifting restrictions

There is a chain map $g:C(F_Y)\to T$ inducing an isomorphism on homology. Indeed a finite free complex over a principal ideal domain splits into elementary one-term and two-term complexes by diagonalizing the inclusions of boundaries into cycles and choosing lifts of boundary bases. Discard contractible pairs, including the augmentation pair, and rescale by units. We can arrange that $g$ vanishes on the chosen facet by first subtracting the chain projection onto that simplex induced by the constant diagram splitting. The simplex has zero reduced homology.

For each $J$ define

$$
\Phi_J:F_Y(J)\longrightarrow R\oplus D(T)(J)
$$

on a face by sending it to $1$ and the chain map obtained by identifying the simplex on $J$ with that face and applying $g$ to all subfaces. These maps respect restrictions.

Suppose given compatible values on all proper subsets of $J$ in $F_Y$, together with a prescribed value $(r,u)$ in $R\oplus D(T)(J)$ extending their images under $\Phi$. **There exists a lift in $F_Y(J)$ having all these values.** For $J=\varnothing$ this is immediate. Otherwise put $n=|J|-1$. The alternating sum $b$ of the specified codimension-one values is an augmented $(n-1)$-cycle in $Y[J]$. Its image under $g$ is the boundary in $T$ of $u$ evaluated on the full simplex. Therefore $b$ bounds in $Y$ and, by rank selection, bounds in $Y[J]$, also for $n=0$ by nonemptiness. Choose a filling $v\in F_Y(J)$. Each codimension-one component of its boundary has the prescribed value with its orientation sign, so $v$ has all prescribed restrictions and scalar $r$.

The remaining difference $u([J])-g(v)$ lies in $Z_n(T)$, writing $[J]$ for the oriented simplex. The map $Z_n(Y[J])\to Z_n(T)$ is surjective. Its image plus $B_n(T)$ is all of $Z_n(T)$ by rank selection and the homology isomorphism. Locally this suffices by Nakayama's lemma applied to the cokernel, since $B_n(T)\subseteq p Z_n(T)$. In the other cases the boundary group is zero. Adding a preimage cycle to $v$ changes none of the restrictions and gives the desired lift.

### Splitting

Choose a diagram section of $\Phi$ by induction on $|J|$. For each basis element of the free target at $J$, the sections on proper subsets prescribe compatible restrictions. Use the lifting property and extend linearly. On the constant summand use the chosen facet. Write $N=\ker\Phi$.

The same property with target zero says that every compatible boundary in $N$ extends. At $I$ choose a basis of the free submodule of $N(I)$ whose proper restrictions are all zero. Extend each basis vector to a copy of $P_I$ mapping into $N$ by successively prescribing its values on larger subsets, using zero on subsets not containing $I$. These copies give an isomorphism onto $N$. In fact, inductively the compatible proper restrictions at $J$ have exactly one coordinate for every previously chosen vector indexed by $I\subsetneq J$. Its coordinate is already fixed on $I$, and compatibility forces the same coordinate on each intermediate subset. After subtracting these extensions, only the chosen basis at $J$ remains. This proves (1) and its multiplicity formula.

### Classification by tests

For two factors $Y,Y'$ with equal flag counts and integral homology, (1) gives isomorphic diagrams with their scalar projections at every prime. Tensoring with $F_X$ and applying $C$ gives the asserted natural chain isomorphisms. Localization is exact. Finitely generated abelian groups are determined by their localizations at the primes, proving the integral assertions including those on kernels and cokernels.

Conversely, among the stated tests, using one vertex per color gives $Y$ itself. For $a_i\in\{1,2\}$ vertices in the $i$-th color, the reduced Euler characteristic of the product is

$$
\sum_{I\subseteq[d]}(-1)^{|I|-1} f_I(Y)\prod_{i\in I}a_i .
$$

Successive interpolation of a linear polynomial in each variable recovers all the coefficients. This proves Theorem 1.

## 2. One degree below the top

Let $d\ge4$. Assume in addition that $\widetilde H_i(Y;\mathbb Z)=0$ for $i<d-2$. Suppose $X$ is balanced of rank $d$, its facets are connected by steps changing one vertex at a time, and

$$
\widetilde H_i(\operatorname{lk}_X F;\mathbb Z)=0
\qquad (|F|\ge2,\ i<d-|F|-1).
\tag{2}
$$

For the set $Y_i$ of vertices of color $i$ let $I(Y_i)$ denote the kernel of the summation map on their free module. Use reduced homology in the following formula.

**Theorem 3.** The projections of $Z=X\circ Y$ induce a split surjection

$$
\widetilde H_{d-2}(Z)\longrightarrow
\widetilde H_{d-2}(X)\oplus\widetilde H_{d-2}(Y).
$$

Its kernel is canonically isomorphic to

$$
\bigoplus_{i=1}^d\ \bigoplus_{x\in X_i}
\widetilde H_{d-3}(\operatorname{lk}_X x)\otimes I(Y_i).
\tag{3}
$$

This holds over $\mathbb Z$ and separately for chains over every field. At a cycle take the oriented link at each $(x,y)$, putting this vertex first, then project to $\operatorname{lk}_X x$ and record the result at the coordinate $y$. This is the map to (3).

**Proof.** The link operation on chains takes terms containing a specified vertex, puts it first with the corresponding sign, and deletes it. It anticommutes with the boundary. Summing the projected link over $y$ gives the link of the projection to $X$, hence the kernel indeed maps to (3). Fixing a facet of the other factor gives a section of either projection, with cross projection landing in a simplex. This proves splitting.

Use (1) over a field or at a prime. The constant part of $F_Y$ contributes the $X$ summand, projecting trivially on reduced homology to $Y$. For $I\ne\varnothing$, the chains $C(F_X\otimes P_I)$ have only terms whose support contains $I$, with deletion in $I$ set to zero. They split over faces $\sigma$ of $X$ on $I$ as augmented chains of $\operatorname{lk}_X\sigma$ shifted up by $|I|$. This follows by orienting $\sigma$ first. By (2), only singleton $I$ can contribute in degree $d-2$. All these $P_I$ summands project trivially to the homology of $Y$ in that degree, since $C(P_I)$ is the shifted augmented complex of the simplex on the complementary colors. For $I=[d]$ its only degree is $d-1$.

It remains to identify $C(F_X\otimes D(T))$ in degree $d-2$. Put $A=Z_{d-2}(T)$ and $B=B_{d-2}(T)$. Since $T$ is zero below $d-2$, the diagram $D(T)$ vanishes on sets of size less than $d-1$ and equals $A$ on each set of size $d-1$. At full size a chain map consists of values on the ridges and a value on the facet whose boundary is the alternating sum of the ridge values. Thus the incoming differential allows, on the ridges of each facet of $X$, exactly the tuples in $A$ whose **ordinary** sum belongs to $B$, the orientation signs already having entered the differential. In particular it identifies the copies of $A$ on any two ridges of one facet and kills $B$ on each. Purity and facet connectivity now give exactly one copy of $A/B$. Projection to $Y$ identifies it with the corresponding calculation for the single simplex, hence is an isomorphism on this part.

Finally $D(T)$ vanishes on singletons. The space of copies of $P_{\{i\}}$ in (1) thus identifies by evaluation at $\{i\}$ with $I(Y_i)$. The link map above on a chain over an $X$-face amounts in the $Y$ diagram to restriction to $\{i\}$, since it records just the vertex of color $i$. On the contributing singleton summands this is precisely the shifted-link identification tensored with the indicated evaluation. This proves the canonical isomorphism locally, hence over $\mathbb Z$ by exactness of localization. It proves the field assertion directly as well.

## 3. Simultaneous disjoint blocks

For each board $s$ with $N_s$ letters and each color $i\in[d]$ prescribe a positive demand $r_{si}$ and let $b_s=N_s-\sum_i r_{si}$. A vertex is a color with a subset of its prescribed size on **every** board. A face uses distinct colors and disjoint subsets within each board. Write $X_s$ for the separate board complexes. These simultaneous choices form their Segre product. For demands constant in the color this is a [packing complex in the sense of Raicu](https://arxiv.org/abs/1209.1183), using the color set as one further board of demand one.

**Corollary 4.** Take $d\ge4$ and at least two boards. Suppose $b_1=d-3$ and $b_s\ge d-2$ for $s>1$. The projections give a split surjection in reduced degree $d-2$ onto the direct sum of the individual board groups. Its kernel is (3) with $X=X_1$ and $Y_i$ the Cartesian product of the sets of $r_{si}$-subsets on all other boards. In particular each link group in (3) comes from a single board on the other $d-1$ colors with slack $d-3$.

Here are the homology facts needed to apply the theorem. A single board of rank $n$ and slack $b\ge0$ has vanishing below $\min(n-1,b)$ in reduced integral homology. To see this take the $(k-1)$-skeleton for $k\le n$ and $b\ge k-1$. It has vanishing below $k-1$. Induct on the sum of demands with $k=1$ immediate. Fix a letter $z$ and distinguish the last color. Delete one at a time all vertices containing $z$ outside the last color, then those in the last color missing $z$. When deleting a vertex of demand $r$, its current link is the $(k-2)$-skeleton on the remaining colors after removing its letters and possibly $z$ as well. Indeed previously removed vertices at the first stage all conflict on $z$, and in the second stage the remaining other colors avoid $z$. Slack is at least $k-2$, so induction gives link vanishing below $k-2$.

At the end, stripping $z$ from the last color reduces its demand and the number of letters by one. Apply induction if this demand remains positive. Otherwise the surviving complex is the $(k-1)$-skeleton of a cone, with vanishing below $k-1$. Restoring vertices cones off the indicated links and preserves this vanishing by the exact sequence. Passing to the full complex proves the single-board claim. Face links have the same slack and fewer colors. With at least one spare letter, full facets are connected by changes of one block. Label the positions inside each block and imagine the unused letters occupying spare positions. Swapping any occupied letter with a spare changes one block, and these swaps generate all permutations of positions.

For completeness, balanced complexes with vanishing below top dimension also in **every** link, including the empty face, retain this property under Segre products. In this case $D(T)$ in (1) is supported only at the full color set. The shifted-link computation above therefore gives the required global vanishing, and the same argument applies to links, which are themselves Segre products of the projected links. A rank-zero link requires no calculation. In particular (B) is preserved under Segre products. Moreover, if both factors satisfy (B) and vanish globally below $d-2$, their product also vanishes below $d-2$, by (1) and the same computation, since $D(T)$ vanishes below support size $d-1$. These integral conclusions follow by working at every prime.

Each board after the first thus satisfies (B) and the required global vanishing. Their successive products also have connected facet graphs, by changing one coordinate of one color at a time. Applying Theorem 3 to these boards gives no extra kernel, by the vertex link vanishing. Board 1 satisfies (2). One final application of Theorem 3 proves the corollary.
