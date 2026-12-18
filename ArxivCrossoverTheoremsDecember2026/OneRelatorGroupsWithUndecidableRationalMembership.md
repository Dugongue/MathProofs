# One-relator groups: decidable subgroup membership, undecidable double cosets

## Headline

For every $m\ge2$ the one-relator group
$$G_m=\langle a,t\mid \Pi_m(a,a^t)=\Pi_m(a^t,a)\rangle,\qquad a^t=t^{-1}at,$$
where $\Pi_m(x,y)=xyx\cdots$ ($m$ letters), has decidable subgroup membership and is effectively coherent. Its word, conjugacy and power-conjugacy problems are also decidable (Kharlampovich–Myasnikov). Nevertheless it contains $A(P_4)$, so membership in a fixed product of two finitely generated free subgroups is undecidable (Kazachkov), and so is submonoid membership (Theorem 3). This gives an explicit one-relator group, $G_2=\langle a,t\mid[a,t^{-1}at]\rangle$, where the boundary between decidable and undecidable lies exactly between subgroups and products of two subgroups. Alongside it we prove a classification: an Artin group that embeds in a one-relator group must be defined on a forest, and the converse holds for all right-angled ones. Hence every Artin subgroup of a one-relator group has decidable subgroup membership (Theorem 1). Honest ranking: roughly 35–45 in the top 50, not top 20. The proofs are short combinations of strong recent inputs, and the general question (subgroup membership in all one-relator groups) remains open.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | If an Artin group $A(\Gamma)$ embeds in a one-relator group, then $\Gamma$ is a forest. Conversely every right-angled $A(\Gamma)$ with $\Gamma$ a forest embeds in $G_2$, and every disjoint union of paths with one constant label $m$ embeds in $G_m*\mathbb Z$. | PROVED (classification complete for labels 2; for mixed labels the converse is OPEN, see Q1) |
| 1.1 | Every Artin subgroup of a one-relator group has decidable subgroup membership and is effectively coherent. | PROVED |
| 2 | Let $R(x,y)$ be a cyclically reduced word involving both letters with $H=\langle x,y\mid R\rangle$ having decidable rational subset membership. Then $G_R=\langle a,t\mid R(a,t^{-1}at)\rangle$ has decidable subgroup membership. If $H$ is in addition effectively coherent, so is $G_R$. This holds for all $G_m$. | PROVED |
| 3 | In $G_m$ ($m\ge2$) the word, conjugacy, power-conjugacy and subgroup membership problems are decidable. Membership in $VgL$ for fixed finitely generated free $V,L$, rational subset membership and submonoid membership are undecidable. | PROVED |
| 4 | Finitely generated multiplicatively saturated relations on $I\times\mathbb Z^*$, which include the conjugacy-of-powers relations of Kharlampovich–Myasnikov, have decidable connectivity. Adding residue-restricted identity moves $(s,z)\leftrightarrow(s',z)$ for $z\equiv d \pmod p$ makes connectivity c.e.-complete. | PROVED |
| 5 | Improvement of the logspace minimum-generation theorem via the Eberhard–Maini–Sabatini–Tracey diameter bounds. | OPEN (no improvement found; see Q4) |

Inputs used throughout:

- [KM] O. Kharlampovich, A. Myasnikov, *The conjugacy problem in one-relator groups*, arXiv 2612.27606, Theorem A and Corollary 1.1 (numbered `exponents` in the source), and Lemma 2.1.
- [Kaz] I. Kazachkov, *The membership problem for right-angled Artin groups and mapping class groups*, arXiv 2611.37215, the theorem stating that in $P=\langle a,b,c,d\mid[a,b]=[b,c]=[c,d]=1\rangle$ there is a fixed finitely generated free $V$ with $\{n: b^n\in V\langle a,d\rangle\}$ undecidable. The project uses this as a conditional input.
- [Art] The repository note ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups: its Theorem (the equivalence of (1)–(4)), the Lemma of its Section 3 (folding for graphs of groups with free abelian edge groups), and Section 4 (effective coherence of dihedral vertex groups).
- [JL] A. Jaikin-Zapirain, M. Linton, *On the coherence of one-relator groups and their group algebras*, arXiv 2303.05976, main theorem: every one-relator group is coherent.
- [KK] S. Kim, T. Koberda, *Embedability between right-angled Artin groups*, Geom. Topol. 17 (2013), arXiv 1105.5056v3, Theorem 7: $A(F)\le A(P_4)$ for every finite forest $F$.
- [JS] Jankiewicz–Schreve, arXiv 2010.06046, Theorem 1.1 with equation (1.1), as used in [Art], Section 2.
- [GNB] Gray, Nyberg-Brodda, arXiv 2409.11335, Theorem 4.4: dihedral Artin groups times free abelian groups have decidable rational subset membership.
- [LS] Lohrey, Steinberg, *The submonoid and rational subset membership problems for graph groups*, J. Algebra 320 (2008): $A(P_4)$ has undecidable submonoid membership.
- Classical: Magnus' Freiheitssatz, Lyndon's identity theorem, Fischer–Karrass–Solitar virtual torsion-freeness, Britton's lemma, van der Lek's parabolic embedding, Crisp–Paris (squares of standard generators of a dihedral Artin group with $m\ge3$ freely generate).

---

### Theorem 1 (Artin subgroups of one-relator groups)

**Definitions.** $\Gamma$ is a finite simple graph with edge labels $m_{uv}\ge2$, and $A(\Gamma)$ is the Artin group of [Art]. A one-relator group is $\langle X\mid r\rangle$ with $X$ finite. A *linear forest* is a disjoint union of paths.

**Statement.**
(a) If $A(\Gamma)$ is isomorphic to a subgroup of a one-relator group, then $\Gamma$ is a forest.
(b) If $\Gamma$ is a forest with all labels $2$, then $A(\Gamma)$ embeds in $G_2=\langle a,t\mid[a,t^{-1}at]\rangle$.
(c) If $\Gamma$ is a linear forest whose labels all equal one integer $m\ge2$, then $A(\Gamma)$ embeds in the one-relator group $G_m*\langle s\rangle=\langle a,t,s\mid \Pi_m(a,a^t)=\Pi_m(a^t,a)\rangle$.

**Proof of (a).** Let $Q$ be a one-relator group containing $A(\Gamma)$.

*Step 1: $\Gamma$ satisfies condition (4) of [Art].* By [JL] $Q$ is coherent, and subgroups of coherent groups are coherent. Condition (2) of [Art] therefore holds for $A(\Gamma)$, and [Art], (2)$\Rightarrow$(4) (its Section 2) gives (4): $\Gamma$ is chordal, each maximal clique has at most one edge of label $>2$, and each such edge lies in only one maximal clique.

*Step 2: $\Gamma$ has no triangle.* Suppose $\{x,y,z\}$ is a triangle. By Step 1 at most one of its edges is heavy, say $m_{xz}=m_{yz}=2$ and $m_{xy}=m$. By van der Lek the parabolic subgroup on $\{x,y,z\}$ is $D_m(x,y)\times\langle z\rangle$, where $D_m$ is the dihedral Artin group.

We claim $D_m$ contains $\mathbb Z^2$. For $m=2$, $D_2=\mathbb Z^2$. For $m\ge3$ let $\zeta\ne1$ be a central element ($\Delta^2$). Then $\langle x,\zeta\rangle$ is abelian, and Artin groups of finite type are torsion-free. If $x^p=\zeta^q$ with $(p,q)\ne(0,0)$, then $q\ne0$ forces $p\ne0$, so $x^p$ is central and $x^{2p}$ commutes with $y^2$. This is impossible because $x^2,y^2$ freely generate a free group (Crisp–Paris). If $q=0$ then $x^p=1$, so $p=0$. Hence $\langle x,\zeta\rangle\cong\mathbb Z^2$, and $\mathbb Z^3\le A(\Gamma)\le Q$.

Now we bound the dimension. If the relator of $Q$ is not a proper power, $Q$ has cohomological dimension at most 2 by Lyndon's identity theorem. Otherwise $Q$ has a torsion-free subgroup $K$ of finite index (Fischer–Karrass–Solitar) with $\operatorname{cd}K\le2$. In both cases a finite-index subgroup of $\mathbb Z^3$, which is again free abelian of rank 3 and has cohomological dimension 3, embeds in a group of cohomological dimension at most 2. Since cohomological dimension does not increase on passing to subgroups, this is a contradiction.

*Step 3.* A shortest cycle in a graph is an induced cycle. Chordality excludes induced cycles of length at least 4, and Step 2 excludes triangles, so $\Gamma$ is acyclic. $\square$

**Proof of (b) and (c): the chain inside $G_R$.** Let $R(x,y)$ be cyclically reduced and involve both letters, and put $H=\langle x,y\mid R\rangle$. By the Freiheitssatz, $\langle x\rangle$ and $\langle y\rangle$ are infinite cyclic in $H$. Hence the HNN extension
$$\langle H,t\mid t^{-1}xt=y\rangle$$
exists. Eliminating $y$ by a Tietze move shows that it is $G_R=\langle a,t\mid R(a,t^{-1}at)\rangle$ with $a=x$.

Put $a_i=t^{-i}at^i$ and $H_i=t^{-i}Ht^i=\langle a_i,a_{i+1}\rangle\cong H$. The natural map
$$H_0*_{\langle a_1\rangle}H_1*_{\langle a_2\rangle}\cdots*_{\langle a_{k-1}\rangle}H_{k-1}\longrightarrow G_R$$
is injective. This is the standard Magnus–Moldavanskii description of the kernel of $G_R\to\mathbb Z$, $t\mapsto1$ (Lyndon–Schupp, Chapter IV.5). Directly: the vertices $t^{-i}H$ of the Bass–Serre tree form a coherently oriented path. At each interior vertex the two path edges are one incoming edge (stabilizer $\langle a_i\rangle$) and one outgoing edge (stabilizer $\langle a_{i+1}\rangle$), so they lie in different stabilizer orbits. The induced map of trees is therefore locally injective, hence injective, and the morphism of graphs of groups is $\pi_1$-injective.

Take $R$ to be the Artin relator, so $H=D_m$. The amalgam is the Artin group on the path $a_0-a_1-\cdots-a_k$ with all labels $m$, because an Artin group on a tree is the tree of its edge dihedral groups amalgamated along the cyclic vertex groups. So $A(P^{(m)}_{k+1})\le G_m$ for every $k$.

(b) For $m=2$ we get $A(P_4)\le G_2$, and [KK, Theorem 7] gives $A(F)\le A(P_4)$ for each finite forest $F$.

(c) Let $\Gamma=P^{(1)}\sqcup\cdots\sqcup P^{(r)}$. Then $A(\Gamma)=A(P^{(1)})*\cdots*A(P^{(r)})$. In $G_m*\langle s\rangle$ the conjugates $s^iG_ms^{-i}$ ($0\le i<r$) generate their free product, by the normal form for free products. Embed the $i$th path group in the $i$th conjugate. $\square$

**Corollary 1.1.** If $A(\Gamma)$ embeds in a one-relator group, then $\Gamma$ is a forest, which satisfies condition (4) of [Art]. By [Art], (4)$\Rightarrow$(1) and (4)$\Rightarrow$(3), $A(\Gamma)$ has decidable subgroup membership and is effectively coherent. Thus the Artin dichotomy "membership decidable $\Leftrightarrow$ coherent" never produces an undecidable instance inside a one-relator group. This is consistent with the coherence theorem [JL]. PROVED. $\square$

---

### Theorem 2 (subgroup membership for depth-one one-relator groups)

**Statement.** Let $R(x,y)$ be cyclically reduced and involve both letters. Assume $H=\langle x,y\mid R\rangle$ has decidable rational subset membership. Then $G_R=\langle a,t\mid R(a,t^{-1}at)\rangle$ has decidable subgroup membership. If moreover $H$ is effectively coherent, then $G_R$ is effectively coherent: from finitely many words one computes a finite presentation of the subgroup they generate.

**Proof.** By the proof of Theorem 1, $G_R$ is the fundamental group of a finite graph of groups with one vertex group $H$ and one loop edge with edge group $\mathbb Z$. The two injections send the generator to $x$ and to $y$, which have infinite order. The vertex group is finitely generated and has decidable rational subset membership, and the edge group is free abelian of rank 1 with specified injections. The Lemma of [Art], Section 3, applies verbatim to any finite connected graph of groups, loops included, since it verifies the benign conditions of Kapovich–Weidmann–Myasnikov (Definition 5.6, Theorems 5.8 and 5.13). It gives both conclusions. $\square$

**Examples.**
- $H=D_m$ (all $m\ge2$): decidable rational subset membership by [GNB, Theorem 4.4]. Effective coherence holds for $m=2$ trivially and for $m\ge3$ by [Art], Section 4. So every $G_m$ has decidable subgroup membership and is effectively coherent.
- $H=\langle x,y\mid x^p=y^q\rangle$: this group is virtually (free $\times\ \mathbb Z$). Rational subset membership in free $\times\ \mathbb Z$, that is in $A(K_{1,n})$, is decidable by Lohrey–Steinberg's transitive-forest theorem, and it passes to finite-index overgroups by Grunschlag. So the same conclusion holds for subgroup membership.

---

### Theorem 3 (the boundary inside $G_m$)

**Statement.** Fix $m\ge2$.
(i) The word, conjugacy and power-conjugacy problems of $G_m$ are decidable. Power-conjugacy means: given $u,v$, decide whether $u^p\sim v^q$ for some $p,q\ne0$, and whether $u$ is conjugate into $\langle v\rangle$.
(ii) Subgroup membership in $G_m$ is decidable, and $G_m$ is effectively coherent.
(iii) There are fixed finitely generated free subgroups $V',L'\le G_m$ and a fixed $\beta\in G_m$ such that $\{n\in\mathbb Z:\beta^n\in V'L'\}$ is not decidable. In particular rational subset membership in $G_m$ is undecidable.
(iv) Submonoid membership in $G_m$ is undecidable.

**Proof.**
(i) $G_m$ is a one-relator group, so [KM, Theorem A] gives conjugacy. Its relator is not a proper power (its image in the free group on $a_0,a_1$ is the cyclically reduced Artin relator, which is not a proper power), so $G_m$ is torsion-free and [KM, Corollary 1.1] gives power-conjugacy. The word problem is Magnus'.

(ii) This is Theorem 2.

(iii) We first show that $A(P_4)\le G_m$. For $m=2$ this is Theorem 1. For $m\ge3$ Theorem 1 gives $A(P^{(m)}_4)\le G_m$. Its defining graph has no triangles, so it is locally reducible. By [JS, Theorem 1.1 and (1.1)], applied exactly as in [Art], Section 2, it contains the right-angled Artin group on the subdivided path $a_0-e_{01}-a_1-e_{12}-a_2-e_{23}-a_3$, that is on $P_7$. This contains the parabolic $A(P_4)$.

Now apply [Kaz]: there is a fixed finitely generated free $V\le P=A(P_4)$ such that $b^n\in V\langle a,d\rangle$ is undecidable in $n$. Under a fixed embedding $\iota:P\to G_m$ we have $b^n\in V\langle a,d\rangle$ if and only if $\iota(b)^n\in\iota(V)\iota(\langle a,d\rangle)$, because $\iota$ is injective. Put $V'=\iota(V)$, $L'=\iota\langle a,d\rangle$ and $\beta=\iota(b)$. The set $V'\beta^0L'$ is rational, which gives the second assertion.

(iv) Submonoid membership in $A(P_4)$ is undecidable [LS]. A fixed embedding carries a submonoid membership instance of $A(P_4)$ to one of $G_m$ with the same answer. $\square$

**Remark.** For $m=2$ statement (iv) and the embedding $A(P_4)\le G_2$ are R. Gray's (Invent. Math. 2020). What we add are (ii), which uses [Art] and is not in [KM], [Kaz] or Gray, and (iii), which uses Kazachkov's 2026 theorem. A one-relator group whose subgroup membership is decidable but whose double-coset membership is undecidable separates these two problems inside the class of one-relator groups. We know of no earlier example. We did not do a literature search on whether (ii) for $G_2$ was known; that group is a tubular group with abelian vertex group, so (ii) for $m=2$ may already follow from Kapovich–Weidmann–Myasnikov.

---

### Proposition 4 (saturated rules versus restricted rules)

**Definitions.** Fix a finite index set $I$. A relation $\sim$ on $I\times\mathbb Z^*$ is *saturated* if $(i,p)\sim(j,q)$ implies $(i,pk)\sim(j,qk)$ for all $k\in\mathbb Z^*$. A rule $(i,\alpha z)\leftrightarrow(j,\beta z)$ with $z\in\mathbb Z^*$ is a [KM] rule. A *restricted* rule is $(i,z)\leftrightarrow(j,z)$ applied only for $z\equiv d \pmod p$, for fixed $p$ and $d\not\equiv0$.

**Statement.**
(a) In any group $G$ with elements $u_1,\ldots,u_l$, the relation $u_i^p\sim_G u_j^q$ is a saturated equivalence relation. An equivalence relation is generated by finitely many [KM] rules exactly when it is the saturated equivalence relation generated by finitely many pairs, and then connectivity is decidable.
(b) There is a fixed finite system of [KM] rules together with restricted rules, and fixed vertices, for which deciding whether $(s_0,2^j)$ is connected to $(s_*,1)$ is c.e.-complete in $j$.

**Proof.**
(a) If $gu_i^pg^{-1}=u_j^q$, then $gu_i^{pk}g^{-1}=u_j^{qk}$, so the relation is saturated. A pair $(i,p)\sim(j,q)$ generates exactly the moves of the rule $(i,pz)\leftrightarrow(j,qz)$, and conversely. Decidability of connectivity is [KM, Lemma 2.1]. We checked its proof: the module over $\mathbb Q[X_p:p\in S]$ has a quotient with basis indexed by components, and its two auxiliary tests are correct as stated.

(b) Take a deterministic counter machine as in the repository note SemigroupFreenessIsUndecidableForPositivePureFourBraids, Section 1. It has states $0,\ldots,M-1$ and registers with distinct primes $p_l$ ($p_1=2$). It has a clock register incremented on every simulated step, it accepts exactly the c.e.-complete set $E$, and on acceptance it clears all registers and halts in the terminal state $s_*$. Let the states be the indices and encode registers as $N=\prod p_l^{r_l}$. The instructions become:
- an increment of register $l$ from state $s$ to $s'$ becomes the [KM] rule $(s,z)\leftrightarrow(s',p_lz)$;
- a decrement in the nonzero branch from $s$ to $s'$ becomes the [KM] rule $(s,p_lz)\leftrightarrow(s',z)$;
- the zero branch from $s$ to $s''$ becomes the restricted rules $(s,z)\leftrightarrow(s'',z)$ for $z\equiv d\pmod{p_l}$, $1\le d<p_l$.

At each non-terminal state exactly one instruction applies, and in a test state the two branches have disjoint domains that cover $\mathbb Z^*$. So every edge of the move graph joins a vertex $v$ to $f(v)$, where $f$ is a partial function on $I\times\mathbb Z^*$ defined everywhere except at the sinks $(s_*,\cdot)$.

In the graph of a partial function, two vertices are connected exactly when their forward orbits meet; this is the argument in the cited note, Section 1. The vertex $(s_*,1)$ is a sink. So $(s_0,2^j)$ is connected to it exactly when the run on input $j$ reaches it, that is exactly when $j\in E$. Nonaccepting runs never repeat a configuration, because of the clock, and never reach $s_*$. $\square$

Thus the decidability in [KM, Lemma 2.1] rests on saturation. The affine progression pairs of [Kaz] (and of our four-braid note) are exactly the minimal unsaturated enlargement, and that enlargement is already universal.

---

### Item 5 (diameter bounds and minimum generation)

We found no improvement. The repository note LogspaceMinimumGeneration computes a smallest generating set from a Cayley table in deterministic logspace by a quotient tower. No step uses word lengths, so upper bounds on $\operatorname{diam}(G)$ from Eberhard–Maini–Sabatini–Tracey (arXiv 2604.15303, Main Theorem and its soluble and transitive corollaries) enter no resource bound. For permutation-group input, membership is already polynomial by Schreier–Sims, and the obstacle to computing $d(G)$ is not diameter. OPEN.

## What is new relative to the sources

1. Theorem 1: combines [JL], [Art] and a cohomological dimension count for necessity, and [KK] with the chain inside $G_m$ for sufficiency. The right-angled case may be folklore once [JL] is known; the labelled necessity statement is not in any supplied source.
2. Theorem 2: applies the [Art] folding lemma to depth-one one-relator groups. It is not in [KM], which treats conjugacy only.
3. Theorem 3: the first combination of [KM], [Kaz] and Theorem 2 in one explicit one-relator family; (iii) is new because [Kaz] is new.
4. Proposition 4: explains [KM, Lemma 2.1] versus [Kaz] by saturation. It is essentially classical, in the spirit of Conway's FRACTRAN.
5. No new result from arXiv 2604.15303 or arXiv 2612.27599.

**Errors in the new preprints.** None found in what we checked: [KM] Lemma 2.1 and its proof, the Baumslag–Solitar example in the introduction, the outline, and the statement of the theorem numbered `class` in the source (Section 11). We did not check the long Sections 4–16 of [KM] or the proofs in arXiv 2604.15303.

## Enumeration-only data

None. No computation was run.

## Open questions

- **Q1.** Does every Artin group on a finite forest, with arbitrary labels, embed in a one-relator group? The first unknown case is the path $x-y-z$ with labels $3$ and $4$, that is $D_3*_{\langle y\rangle}D_4$. A positive answer would make Theorem 1 an exact classification ("forest") for all labels. A negative answer would need an obstruction beyond coherence and dimension.
- **Q2.** Is subgroup membership decidable in every one-relator group? Theorem 2 covers relators of Magnus depth one with a rational-subset-decidable base. The next case is depth one with base $H$ an arbitrary two-generator one-relator group, where the rational subset hypothesis is unknown, and then depth $d\ge2$, where the Magnus edge groups are free of rank $d$ and the Kapovich–Weidmann–Myasnikov benignity fails.
- **Q3.** Is semigroup freeness (given finitely many elements, do they freely generate a free semigroup) decidable in $G_2$? Our four-braid argument needs the pentagon group, which cannot embed in any one-relator group because it is incoherent. [Kaz] alone gives undecidable double cosets in $G_2$, but we found no substitute for the centralizer extension.
- **Q4.** Can the Eberhard–Maini–Sabatini–Tracey bounds give a logspace (or $\mathsf{FOLL}$) algorithm that outputs, along with a minimum generating set $S$, a word of length $\operatorname{poly}(\log|G|)\cdot\varepsilon(G)$ over $S$ for each element of $G$ given by its Cayley table?
