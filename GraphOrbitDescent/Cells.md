# Transport under a kernel with small orbits on one faithful set

Use $\mathcal C_h(t)$ and $F_h(t,L)$ of [String](String.md), with fixed $h$ and $t\ge 5$. We work with right actions and permutation groups given by generators.

**Theorem 1.** Let $U$ act faithfully on $\Omega$, with a supplied $K\trianglelefteq U$ such that
$$
      U/K\in\mathcal C_h(t),\qquad
      |\Delta|\le t\quad(\Delta\in\Omega/K).
$$
The following complete transport problems have cost $F_h(t,L)$, allowing changes to its constants.

1. Strings on $\Omega$ or any fixed power of $\Omega$.
2. Intersection of two cosets of arbitrary subgroups of $U$.
3. Tables of arbitrary coset records in $U$ with row names fixed by $K$.

The orbit bound concerns the kernel. Its orbit names may move under large primes from the quotient, and $K$ may have many correlated simple factors. We extend this result to arbitrary additional actions in [Actions](Actions.md).

## 1. Small orbits on a faithful domain

We first prove part 1. We adapt [local descent](../GraphOrbitExtensions/Local.md) and the [nonabelian link argument](../GraphOrbitExtensions/Links.md), using compact actions from [Ye, last lemma of Chapter 2 and Chapters 18–19](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). In particular we must avoid enumerating groups of order $t!$.

At a restart the current group is $B\le U$ and $C=B\cap K$. The designated rows initially are the original $K$-orbits. Put $P_\Delta=C_{(\Delta)}$, the pointwise kernel in $C$. These subgroups are normal in $C$, are permuted by $B$, and have trivial intersection. We have
$$
          B_\Delta/P_\Delta
           \ \hookrightarrow\ B/C\times\operatorname{Sym}(\Delta)
           \quad\text{and hence}\quad B_\Delta/P_\Delta\in\mathcal C_h(t).
$$
Indeed $\mathcal C_h(t)$ is closed under subgroups and finite direct products. Move a row to its prescribed image and use $S_h$ in this displayed quotient for the string on that row. Thus every pairwise transporter of named contents for the initial encoding is available. On restarting one rebuilds from the strings in the current group, so arbitrary coset intersection is not assumed here.

For precision we specify each subsequent use of a group bound in the cited descent. Within a search write $G=B/R$, $H=C/R$ with $R\trianglelefteq B$ contained in $C$. A moving table in $G$ has names fixed by $H$. The comparison seeks a strict restriction containing every solution, or rejection. At the original root it may instead finish if the table is fixed and equal to the target. For $H=1$ use $T_h$ in $B/C$. Projections by independent normal corrections on each row increase the denominator whenever one descends on such a projection.

When $H$ has nontrivial solvable radical, use the elementary abelian layer and affine reduction of [Local, Sections 2–3](../GraphOrbitExtensions/Local.md). The separation proof now uses the kernels $P_\Delta$ just defined. In the successive kernels on an ordered list of original orbits, commutation with the next $P_\Delta$ immediately gives the next kernel inclusion, since $P_\Delta$ is trivial there. The offset argument uses only the linear socle and simplicity. For a moving simple affine quotient, after the possible translation correction, one uses $A_h$ in $B/C$ if the action descends there. Otherwise the separated affine coordinates for $\Delta$ are acted on through $B_\Delta/P_\Delta$, so use $A_h$ there. The permutation source is the independent copies of the elementary section indexed by current rows, followed by restriction and module subquotients as in Local. Linear kernels and normal intersections are polynomial operations on the cover by [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf).

## 2. Nonabelian layers without enumerating the vertex groups

Suppose now $H\ne1$ has trivial solvable radical. Retain the notation of [the link proof, Sections 2–5](../GraphOrbitExtensions/Links.md). The vertices are the minimal normal subgroups $D$ of $H$ maximizing $|H/C_D|$, where $C_D=C_H(D)$. Their product is $S$. For each vertex $H/C_D$ has a unique minimal normal subgroup, the image of $D$, which is perfect. The surjection $C\to H/C_D$ kills some $P_\Delta$, since otherwise iterated commutators of the $P_\Delta$ would still map onto at least this perfect subgroup despite their trivial intersection. In particular
$$
                  |D|\le |H/C_D|\le t!.
$$
This is a bound on the **logarithmic** size needed below. Also $K$ embeds in the product of the original symmetric groups, so $K$ and its sections, in particular $H$ and $S$, belong to $\widehat\Gamma_t$.

For $D=T^r$ we have $r\le\log_2(t!)$. Use Ye's compact action on each nonabelian simple factor $T$, using at most $3t\log_2 t$ letters for its automorphism group. These are explicitly given sections of a member of $\widehat\Gamma_t$, using the original subgroup $C$ as cover. Use common models for isomorphic copies as in that lemma. Factor permutations and isomorphisms on the factors therefore act compatibly with compositions and inverses on at most
$$
                w=\lceil 3t\log_2(t)\log_2(t!)\rceil
$$
letters per vertex. This representation of automorphisms is faithful. Thus
$$
            G_D/C_D\hookrightarrow B/C\times\operatorname{Aut}(D)
            \quad\Longrightarrow\quad G_D/C_D\in\mathcal C_h(w).
$$
The joint kernel before passing to the quotient is precisely $C_D$.

Here are the three uses of this replacement.

* The table at $D$ of independent $C_D$-orbits of row contents is compared in $G_D/C_D$ by $T_h$ with parameter $w$. As in the link proof, matching a vertex is a point constraint. Enlarging a raw transporter by $C_D$ after matching the vertex gives the transporter of the associated orbit contents. Thus one obtains the records at the vertices without any small-index enumeration.
* In the fixed vertex case, row stabilizers in $S$ give graph projections between vertex groups as in Section 4 of the link proof. Compute projections by constructive membership in generators of the direct factors, retaining just the desired factors in a membership word. For a proper two-vertex projection, lift generators of the first vertex through the projection and read the second coordinates. This gives the isomorphisms on generators, hence on compact letters. Rooted propagation in Section 5 now uses those letters as positions. Each outward edge forces a unique map at its head by composition of isomorphisms. Faithfulness makes equality on letters equivalent to equality of these maps. At each radius impose the binary relation of equality of incoming letters by $S_h$ in a subgroup of $G_D/C_D$ with parameter $w$. The induced action on known letters is genuine by uniqueness and composition. This gives the whole rooted transporter as before, including a last check of all edges.
* Make the final inner corrections by $T_0$ **in $S$**. For a moving vertex table with fixed independent projection, the product of independent corrections exists because only the corresponding factor acts at each vertex. In the fixed vertex case with matching fixed rooted projection, Section 5 proves existence of one common correction in $S$ for each proposed map. Indeed start with an inner correction at one root per component. Along each edge the two forced endpoint maps differ from the rowwise maps by automorphisms conjugate through the edge isomorphism. Innerness at one endpoint implies innerness at the other. The rowwise maps already differ from the proposed map by inner changes. The product of the correcting elements therefore satisfies every edge equation, which suffices by the self-normalizing diagonal argument. To find a correction in either case restrict the relevant table comparison to $S$, pulling the target back by the proposed map. Restrict each pairwise transporter by intersection with a normal subgroup. This is a table in $\widehat\Gamma_t$. Correct each generator for self-comparison likewise and include the stabilizer inside $S$. Surjectivity modulo $S$ gives the entire transporter. No inner group is enumerated.

All fixed projections are tested for equality before their use. Moving projections cause the same single descent as before. There are at most $\log_2|U|$ strict descents in one search and as many strict restarts. Row counts are bounded by the maximum of the original count, $|\Omega|$ and $\log_2|U|$, since a row set is retained or replaced by original orbits or vertices. Recompress group data on the original cover. The compact actions have size polynomial in $t$ and in the input size, and their construction has the bound in Ye's lemma. Each parameter-dependent call acts on data of polynomial size in $t+L$, with $\log w=O(\log t)$. This proves part 1 for points. For powers of fixed degree $j$ adjoin the original faithful domain with a constant string. Kernel orbits have size at most $t^j$, proving the claimed bound.

## 3. Cosets and tables

For part 2, act independently by the two subgroups on the two coordinates of $\Omega^2$. Transport the diagonal to itself in the product of the specified cosets. This says exactly that the two permutations agree. The product of the intersections with $K$ is normal, with orbits of size at most $t^2$ and quotient in $\mathcal C_h(t)$. Apply part 1 on the two copies and their ordered pairs and project. This also covers empty cases with the usual trivial action convention.

For part 3, use Sections 1 and 2 starting with the given table in place of the string restrictions. Its rows are fixed by $K$, precisely the name condition used in the descent. At a restart one must restrict the pairwise transporters of the original records to the current subgroup. Before restriction they are given by the type and coset representatives and a point constraint for the row. Part 2 performs the restriction. Within a search the previous proof applies unchanged, using the original faithful domain for the separation kernels and compact actions. This proves the theorem. $\square$

