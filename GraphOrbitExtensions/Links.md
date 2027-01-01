# Removing the solvability condition from local transport

**Theorem 1.** [Local, Theorem 1](Local.md) holds for **any** normal subgroup $K$ of $U$. The parameter remains
$$
                   M=\max_{\Delta\in\Omega/K}
                         [K^\Delta:F(K^\Delta)] .
$$
Thus, provided $U/K\in\widehat\Gamma_t$, complete transport of strings on $\Omega$ takes time $2^{O(\log^2(t+2))}(L+M)^{O(1)}$. This applies also to any fixed power of the action. In particular the local groups can have arbitrarily large nonabelian composition factors while $M$ is polynomial. There is no bound on the number of original orbits.

We retain the notation and preprint inputs of Local. Our treatment of nonabelian layers adapts the maximal conjugation image, links and rooted propagation of [Xuda Ye, Chapters 18–19](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). We use the entire element sets of selected minimal normal subgroups as coordinates. Their polynomial sizes follow here from the local Fitting indices. The proof below is for pairwise transport. It does not invoke a string or table algorithm in a group of unrestricted composition width without reducing the action first.

## 1. Group operations and the abelian step

The small-index lemma of Local continues to hold without solvability of $D$. First pass to the normalizer of a Sylow 2-subgroup of $D$. It still surjects onto $J/D$ by Sylow conjugacy, and can be found by traversal since $|D|\le M$. Its intersection with $D$ is solvable, since the normal Sylow 2-subgroup has odd-order quotient there, to which the Feit–Thompson theorem applies. Apply the original lemma. The total index is at most the original order of $D$, since surjectivity is maintained.

Use [Kantor and Luks, P4, P9 and P15–16](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=4) for calculations in permutation quotients. For example $B\cap K$ is the kernel of $B\to U/K$. Intersecting a record coset with a normal subgroup uses membership and lifting in the quotient and the kernel of the restricted map. Intersections with point stabilizers for explicitly permuted names use orbit traversal. These observations replace the uses of solvability for computing intersections in Local. The subgroup $Z$ there is a linear kernel, covered by P9(iii). Alternatively, the separation filtration in Local gives a family of linear quotient actions for $C$, each factoring through $C/P_\Delta$ of order at most $M$. Intersect the kernels by using the regular permutations of those small images. This second method uses separation alone, before checking the offsets.

The initial local string comparisons are unchanged, since the subgroups $F_\Delta$ still act nilpotently on their respective domains. In the notation of the descent, put $G=B/R$ and $H=C/R$. When $H$ has a nontrivial solvable radical, take $S$ minimal normal in $G$ inside that characteristic radical. Then $S$ is elementary abelian and all the arguments of Local apply. In particular the separation argument uses the nilpotence of the **local Fitting groups**. It never needs nilpotence of $C$. The offset argument uses only normality, the socle and simplicity of the linear module. New table rows are always permuted through $G/H$, even if their names have changed during earlier descents.

It remains to handle a nontrivial $H$ with trivial solvable radical. The input to this step is a moving table $X$ and a target $Y$ in $G$, with the row names fixed by $H$. Denote the rows by $I$. The output needed is rejection or one strict restriction retaining all solutions. Right actions and right coset records are as in Local.

## 2. Small conjugation images

For each minimal nontrivial normal subgroup $D$ of $H$, put $C_D=C_H(D)$ and $Q_D=H/C_D$. Take all $D$ maximizing $|Q_D|$ and call them vertices. Let $S$ be their product. Each is a direct product of isomorphic nonabelian simple factors permuted transitively by $H$. Distinct ones commute, and their product is direct by centerlessness. Conjugation by $G$ acts on vertices through $G/H$, so $S$ is normal in $G$.

Every nontrivial normal subgroup of $Q_D$ contains the image of $D$. Otherwise it intersects that image trivially by minimality and centralizes it, impossible since an automorphism centralizing the inner automorphisms of a centerless group is trivial. Consequently, for a surjection onto $Q_D$, any finite nonempty family of normal subgroups of the source with nilpotent intersection has at least one member killed by the surjection. If all images contained the perfect image of $D$, successive commutators would still map onto at least that image, yet would lie in the nilpotent intersection.

Apply this to $C\to H\to Q_D$ with the subgroups $P_\Delta=C\cap F_\Delta$ from Local. Their intersection is nilpotent. This gives
$$
                          |D|\le |Q_D|\le M .
$$
Also $H/S$ cannot surject onto $Q_D$ for a vertex $D$. Indeed the centralizers in $H$ of **all** minimal normal subgroups have trivial intersection, since any nontrivial common intersection contains a minimal normal subgroup centralizing itself. Such a surjection would therefore factor through some $Q_E$ of at least the maximal order. Equality forces $E$ to be selected and the map $Q_E\to Q_D$ to be an isomorphism, impossible since $E$ is killed modulo $S$.

The minimal normal subgroups are available by the cited socle algorithms. Equivalently decompose the radical-free socle into its simple factors and take the products over their conjugation orbits. Their conjugation kernels are computable by P9(ii). We can list each selected $D$ in the quotient and evaluate its conjugations explicitly. There are at most $\log_2|H|$ selected vertices.

## 3. Testing the vertices separately

Project the tables onto independent $S$-orbits of the rows. If the source projection moves, descend in $G/S$ as in Local. If it is fixed, reject a projected mismatch. Thus each row admits correction by $S$ separately, for every proposed $g\in G$.

For each vertex $D$ form the named table $Y_D(X)$ of independent $C_D$-orbits of the row contents of $X$, and form the same object for the target. Here $C_D$ fixes all rows. These data are transported by $G$ since the centralizers follow the vertices. They admit a record encoding as a new table with one row per vertex:

* First move the indicated vertex to its required image by orbit traversal. For a fixed vertex the acting group is $G_D/C_D$. It has normal subgroup $H/C_D$ of order at most $M$, with quotient in $\widehat\Gamma_t$. Apply the strengthened small-index lemma and test the resulting cosets separately.
* To encode row contents for these tests, first restrict records to $G_D$. For a given pair of named contents their raw transporter is empty or a coset, computed by the type and the two record representatives. Include matching of row names, a point constraint. Restricting to $G_D$ is another point constraint. Then enlarge the transporter by $C_D$ on the right for independent $C_D$-orbits. This is exact since $C_D$ is normal in $G_D$ and fixes the row names. In the quotient restrict to a small-index subgroup by the explicit coset action, a further point constraint. Pull targets back through any prescribed coset representative before restriction. Thus the pairwise encoding of Local applies in the group in $\widehat\Gamma_t$, where Ye's table theorem gives the full answer. Combine the cosets.

If this new vertex table moves, project it by independent $S$-orbits and descend in $G/S$ if that projection moves. In the fixed projection case check equality as before. Now each correction is available in $S$ and only its $D$-component acts at vertex $D$. Hence a single correction in $S$ exists. Compute one by trying all $|D|$ choices at each vertex. Obtain the whole transporter by correcting the generators of $G$ to fix the source vertex table and including the stabilizer inside $S$, the product of the individual stabilizers. This is a strict restriction because the vertex table moves.

We are left with a fixed vertex table. Reject a mismatch before proceeding.

## 4. Links and their exact meaning

Let $H_i$ be the stabilizer of the content of source row $i$ in $H$, and $J_i=H_i\cap S$. The two fixedness tests give $H_i S=H_i C_D=H$ for each vertex $D$, since any change by $H$ can be corrected by either subgroup on this row. Thus $H_i$ maps onto $Q_D$, and $J_i$ has normal image there contained in the image of $D$. The image cannot be trivial, since otherwise $H_i/J_i\simeq H/S$ would surject onto $Q_D$. Hence $J_i$ projects onto $D$.

A subdirect product of nonabelian simple groups is a product of full diagonals on disjoint sets of factors. To see this, drop the last factor. The kernel in that factor is normal there. If it is full the factor splits off. In the remaining case the subgroup is the graph of a surjection from the shorter product of diagonals onto the last factor. The images of the diagonal groups commute and are normal, so just one maps isomorphically onto that factor. This proves the assertion by induction.

Apply this to $J_i$ on the simple factors of $S$. No diagonal joins two factors in one vertex. Between two vertices the resulting matching is empty or full, since it is preserved by $H_i$, which is transitive on the factors of each vertex. Thus the projection onto any two distinct vertices is their product or the graph of an isomorphism. The latter projections determine $J_i$ by the diagonal description. Each such graph is self-normalizing in the two-factor product by centerlessness. Consequently $N_S(J_i)=J_i$.

Make a directed edge $e=(i,D,E)$ for each graph projection, labeled by the isomorphism $\theta_e^X:D\to E$, and also take its reverse. The unlabeled incidence pattern with row and vertex indices is common to source and target and invariant under $G$, since the row stabilizers can change only by independent inner conjugations in $S$. Compute $J_i$ by normal intersection. Project its generators to $D$ by conjugation on $D$ and inversion of the inner identification using its element list. Thus the projections and isomorphisms are explicit.

Write $g_D:D\to D^g$ for conjugation. With composition in order of application the exact test for $X^g=Y$ is
$$
                       \theta_e^X g_E=g_D\theta_{e^g}^Y
                       \qquad\text{for every edge }e .
$$
Indeed these equations are equivalent to $(J_i)^g=J_{i^g}^Y$. There exists $s_i\in S$ with $s_i g$ correct on row $i$. The same stabilizer equality for $s_i g$ shows $s_i\in N_S(J_i)=J_i$, making $g$ correct there.

## 5. One coordinate per connected component

At a vertex $D_0$ use this rooted comparison test for a map $g$ taking it to a specified target root. In the underlying connected component allow arbitrary group isomorphisms $\phi_D:D\to D^g$ subject to the edge equations replacing $g_D$ by $\phi_D$. Only at the root require $\phi_{D_0}=g_{D_0}$. This is a comparison of named objects with arbitrary coordinate changes away from the root. The solutions for a prescribed $g$ are unique when they exist, by propagation along paths. Existence composes and inverts.

Here are explicit transporter details. Move the root first and work in $G_{D_0}/C_{D_0}$. All incidence permutations and the root action factor through this group. Split into at most $M$ cosets of a group in $\widehat\Gamma_t$ as in Section 3. On each coset grow the known maps in increasing graph distance from the root. At each radius the surviving maps form a coset, with the forced maps on known vertices computed on its representative and source generators. For any edge from a known vertex $D$ to a vertex $E$, use input positions $(e,x)$ for all $x\in D$, interpreted as the letter $\theta_e(x)$ at the head. For an already known head include its letters as additional positions interpreted by the identity. Require transport of equality of interpreted letters at the same head. Positions move by the known tail maps and the edge permutation, and the extra positions by the known head maps. These are actual permutation actions by uniqueness and composition on the preceding radius. Impose the binary relation by string transport in the current group in $\widehat\Gamma_t$.

Each new vertex has an incoming edge, and every incoming map is bijective. The equality test therefore produces exactly one new bijection at each head and enforces agreement with any old map. It is a group isomorphism because it is obtained by composing edge isomorphisms with the known tail isomorphism. Include one last test with all vertices known. This verifies every edge including parallel edges. Combining the cosets gives the full rooted transporter. These calculations are the pairwise version of Ye's rooted construction in Chapter 19.

Encode all rooted comparisons as a table with one record per vertex. Project by independent $S$-orbits. If this projection moves descend on it in $G/S$. Otherwise test equality with the target projection, rejecting a mismatch. Then every $g\in G$ admits a solution of the rooted equations on each component after an inner correction at its chosen root.

In a component take these maps $\phi_D$. They differ from $g_D$ by inner automorphisms throughout. To prove this along $e=(i,D,E)$, use the maps $b_D,b_E$ induced by $s_i g$ for the independent row correction. Both are inner changes from the corresponding $g$-maps. The two solutions of the edge equations give
$$
                 \theta_e^X(\phi_E b_E^{-1})
                          =(\phi_D b_D^{-1})\theta_e^X .
$$
Isomorphisms identify inner automorphism groups, so the assertion propagates. Choose one element of each $D$ implementing the inner change. Their product $s\in S$ gives $sg$ correct on all rows by Section 4.

For clarity the resulting complete transporter is constructive. For each component enumerate at most $M$ inner changes at its root and propagate, testing all edges and membership in the inner group at every vertex by enumeration there. A successful choice supplies one correction for this component. For the identity comparison of the source the same procedure gives all stabilizers within that component's product of vertex groups, since inner maps determine their inducing elements uniquely. Different components are independent by the exact edge test. Correct the generators of $G$ for the self-comparison and adjoin the stabilizers inside $S$. This gives the source stabilizer since its image is all of $G/S$. The source table moves, so the transporter supplies a strict restriction.

## 6. Cost and scope

Each step has at most one descendant, with strictly larger denominator. Each table passed down has at most the larger of the original row count and $\log_2|U|$ rows. Restricting to small-index subgroups involves polynomially many cosets, and all tests in those subgroups act on polynomial-size data in $L+M$. Explicit tables for selected vertex groups and edge bijections are of polynomial size in $M$. As in Local, compress generators on the fixed cover, restart after a strict restriction and keep the complete original string comparison as the top test. The only parameter-dependent routines are used sequentially on polynomially bounded inputs. This gives the claimed bound. The fixed-power extension follows from the same Fitting index estimate as in Local, valid without solvability. $\square$

For example take independent copies of $\operatorname{AGL}_r(p)$ on affine spaces of size $p^r$ for fixed $r\ge2$, allowing a group in $\widehat\Gamma_t$ to permute these copies. Translations lie in the local Fitting subgroups, so $M\le p^{r^2}$. Arbitrary strings on ordered pairs can be imposed, with no relation between $p$ and $t$. In particular one can use $t$ growing as $2^{O(\sqrt{\log L})}$ with polynomial total cost. The theorem assumes the group data. It does not supply a small-index decomposition for arbitrary graph automorphism groups.
