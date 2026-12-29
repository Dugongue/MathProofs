# Local words for permutation actions of bounded nilpotence class

We remove the class-two restriction in *Prescribed character sums by local words of nilpotence class two*. In particular, for fixed $c$ the same polynomial reductions apply with an arbitrary $p$-group $P$ of class at most $c$, without any bound on the exponent or any regularity assumption. We use ordered subwords over finite rings. All group-theoretic constructions in the proof are auxiliary to the correctness argument. The reduction needs no description of the hidden group.

## 1. Main local theorem

Let $P$ act on a finite label set $X$, and regard it as a permutation group. Suppose it has nilpotence class at most $c$, and let $M$ be a multiple of its exponent. We use cyclic fibers as in the class-two theorem. Above a set of sites there is a copy of a cyclic torsor over each site, the projection and translations are preserved, and one origin in each fiber has been chosen for reading values. Sites and fiber points are labels. A permutation $g$ respecting these data sends $(i,t)$ to $(g i,t+c_i(g))$. Write
$$
 \chi(g)=\sum_i c_i(g).
$$
This is additive on products. We can have several such families, each of cyclic order dividing $M$. Include enough label relations that preserving the projections and translations is required. Permutation signs are included by taking the two orderings above each unordered pair.

A letter $u$ consists of two arbitrary functions $X\to X$ called the forward and inverse tables. They need not be permutations or inverses. A query to a table specifies one input point. Call the letter genuine if the tables are those of $g,g^{-1}$ for some $g\in P$.

For a word $W=u_1\cdots u_n$, a subword of length $r$ uses any $r$ strictly increasing positions. We multiply permutations by composition with the rightmost acting first. For a positive bound $K$, impose the following **local condition**.

> Restrict the letters to any common list of at most $K$ queries. For $1\le r\le K$ count the occurrences of each ordered length-$r$ subword of the restricted word. If any of its letters cannot be realized on those queries by a genuine letter, its count must be zero modulo $M$.

A letter's contribution to the test value is computed from its forward table at the fiber origins, reading the shifts as for genuine letters. Use zero for a response outside the fiber family. Denote the sum of these contributions over the word by $\chi[W]$. No condition on the length of the word modulo $M$ is imposed.

**Theorem 1.** For any fixed $c$ and $h\ge2$ there exists a constant $K$ depending only on $c,h$ such that the local condition implies the following. There is a permutation $\tau$ of $X$ agreeing on every tuple of at most $h$ points with some element of $P$, and
$$
 \chi(\tau)=\chi[W]
 \tag{1}
$$
for every specified family at once. The permutation will be defined independently of the families.

The condition uses only vanishing of counts for impossible local letters. It allows the individual full tables to fail even bijectivity. Section 7 explains how to use such words without writing down the tables of a global witness.

## 2. Evaluating bounded tests

We give some details of the calculus used in the proof. Bounds called constant below depend only on fixed parameters, never on $|P|,M,|X|$ or word length. A function of $r$ letters is a bounded test if it can be evaluated by a constant number of queries to their tables. The query choices can be adaptive. There is no restriction on operations with fixed data such as $P$ itself, since these tests are used only in the proof.

Let $\mathcal E_r$ denote summation over all increasing $r$-subwords, with values in an abelian group killed by $M$. If a bounded test is zero on every genuine $r$-tuple then
$$
 \mathcal E_r f=0.
 \tag{2}
$$
Indeed partition by the complete query transcript. A transcript with nonzero result is impossible for at least one of the letters on the queries made to that letter, since the letters can be chosen independently. Use the union of the queries as common list and sum over unspecified answers. This proves (2) as long as both $r$ and the number of queries are at most $K$. The same argument applies to equality of tests. We may sum arbitrarily many such identities: the query bound is needed separately on the individual tests.

We use lists of factors indexed by subsets $S$ of word positions of size at most a constant $b$. There can be a bounded number for each $S$. Their values depend by bounded tests only on the letters at $S$, with no dependence on the gaps between positions. The lists and their order must be compatible with deleting positions, meaning that on any subword one simply keeps the factors whose supports survive and reindexes in order. This includes size followed by lexicographic order on subsets. It also includes nested lists indexed by boundedly many such subsets with bounded union: sort the union to identify a subset of positions and use the pattern inside the union to distinguish the bounded number of indices. We use only nonempty supports.

A useful consequence of the local condition is the following. If the factors obtained on genuine input tuples are letters of some new allowed kind, then the resulting list of letters satisfies the local condition for that kind, to any prescribed constant bound $K'$, provided the original $K$ is sufficiently large. Here each query of a new letter must be evaluable by a bounded test on its supporting letters. For a prohibited subword of length $r\le K'$ after at most $K'$ queries, separate occurrences according to the pattern of the index sets in their union. The union has at most $br$ positions. For each pattern the indicator of the given responses is a bounded test on those positions, zero on genuine tuples. Apply (2). We call this the change of lists argument.

**Collection fact.** Given a list of group elements as letters in a nilpotent group of class at most $c$ and exponent dividing $M$, their ordered product is determined by the ordered subword counts up to length $c$ modulo $M$. The alphabet and its letter values are fixed in this assertion.

Here are details avoiding any assumption that a dimension subgroup coincides with a lower central subgroup. Use the lower central series $\gamma_1=P$, $\gamma_{i+1}=[P,\gamma_i]$ in the group under consideration. We use $[\gamma_i,\gamma_j]\subseteq\gamma_{i+j}$, the standard lower central commutator identity. Give each letter type weight one, and every bracket of types the sum of their weights. Discard types of weight greater than $c$. Even equal elements may be distinguished by type.

Collect types successively in increasing weight and in a fixed order within each weight. At a given step extract all occurrences of type $A$ to the left of the uncollected list, leaving their power behind as a collected factor. Each remaining occurrence of type $B$ becomes a block obtained by conjugating $B$ by the trailing $A$'s, preserving the order of the original $B$'s. This follows directly by moving each $A$ left. One conjugation replaces $B$ by $B[B,A]$ with convention $[B,A]=B^{-1}A^{-1}BA$. All new types have higher weight than $A$.

The terms in this block are indexed by increasing sublists of the trailing $A$ occurrences, including the empty sublist. For a sublist of length $j$ the term is the result of successively bracketing $B$ with $A$ on the right $j$ times. Indeed at each conjugation insert after every current term its bracket with the new $A$. This also shows that the relative order of surviving terms is preserved if some trailing occurrences are deleted.

Track the original positions used for each term, taking unions for brackets, so that a term of weight $j$ uses at most $j$ positions. After every extraction, deleting original positions simply deletes all terms involving them, by the preceding block description applied inductively. Keep the full fixed schedule of types even for empty steps, and count multiplicities, including terms that may use overlapping supports. Consequently for each collected type the number extracted is a sum, over original supports of size at most $c$, of the number using that entire support in the collection of the corresponding subword alone. This is determined modulo $M$ by the indicated counts. In the resulting ordered product every collected power is thus determined, proving the fact.

It follows that in a bounded list construction as above, factors with a particular type of failure can be deleted without changing the product in such a nilpotent group, if failure is a bounded test of the supporting letters never true on genuine tuples. Indeed label each factor by its group element and failure bit. Counts through length $c$ of subwords containing a failed factor vanish modulo $M$ by change of lists. All other counts are unchanged by deletion. Apply the collection fact. The term “bounded” here refers to supports and tests, allowing a list of unbounded length.

## 3. Products on subset faces

We will compare ordered products of the indicated type even modulo a possibly nonnormal subgroup $H\le P$.

**Lemma.** Let $D(W)$ be a product of bounded-test factors indexed as in Section 2 with supports of size at most $b$, in a group $P$ of class at most $c$ and exponent dividing $M$. If $D(W)\in H$ for every word of genuine letters, then $D(W)\in H$ for every word satisfying the local condition with a sufficiently large constant $K$.

To see this, for $S$ a set of positions let $W_S$ be the corresponding subword. There is a unique expansion
$$
 D(W_S)=\prod_{\varnothing\ne I\subseteq S} D_I(W_I)
 \tag{3}
$$
with the subsets ordered first by size and then lexicographically. Solve for the last factor after the proper subsets are known.

Each $D_I$ lies in $\gamma_{\lceil |I|/b\rceil}$, so it is trivial for $|I|>bc$. Here is a direct proof. Regard products on all subsets $S$ simultaneously. A factor of value $g$ supported on $I$ means the function of $S$ taking value $g$ when $I\subseteq S$ and identity otherwise. Two such factors have a commutator supported on the union. If the factors have values of weights at least $\lceil |I|/b\rceil$ for their respective supports, the commutator satisfies the same rule by the lower central identity. Collect into the support order of (3) by extracting each support to the left in turn. Each swap introduces only union supports. In extracting a particular support, any newly introduced support is strictly later: the crossed support differs and is later in the size-lexicographic order. Products on the same support are combined. This gives (3) with the stated weights by uniqueness. This proof also gives $D_I\in\gamma_{|I|}$ when the original values on every support $I$ already belong to $\gamma_{|I|}$, regardless of $b$.

For every genuine $W_I$, $D_I(W_I)\in H$ by (3) and induction. When $|I|\le bc$, this factor and its membership in $H$ can be determined by bounded tests, by using (3) on the finitely many subsets of $I$. Delete from (3) all factors outside $H$. The deletion rule of Section 2 proves the lemma.

## 4. Local agreement

Fix a tuple $T$ of at most $h$ points and write $H_T$ for its pointwise stabilizer. We first explain a decomposition for genuine letters $g_i\in P$. For every ordered subword $S$ write $F_S$ for the product of its letters. We construct
$$
 F_S=A(S) B(S),\qquad
 A(S)=\prod_{\varnothing\ne I\subseteq S} a_I,\qquad
 B(S)=\prod_{\varnothing\ne I\subseteq S} b_I,
 \tag{4}
$$
in the order of (3), with $a_I\in\gamma_{|I|}$ and $b_I\in H_T\cap\gamma_{|I|}$. Each depends only on the subword $I$. Use the same choices whenever the ordered letters coincide.

Given the factors for proper subsets, write $A_0,B_0$ for their respective products on $S$. Then
$$
 A_0^{-1} F_S B_0^{-1}\in\gamma_{|S|}.
$$
Indeed the analogous product with these assigned factors on all subsets of $S$ is identity on every proper subset, so this follows from the last assertion about weights in Section 3. Choose $a_S$ in $\gamma_{|S|}$ carrying $T$ to $A_0^{-1}F_S T$, using a fixed representative for each possible image. This is possible since $B_0$ fixes $T$. Put
$$
 b_S=B_0^{-1} a_S^{-1} A_0^{-1} F_S.
 \tag{5}
$$
It fixes $T$ and lies in $\gamma_{|S|}$ by the previous containment and normality. This gives (4). No factors on sets of size greater than $c$ are needed.

For arbitrary tables compute $a_S$ by the same rule on sets of size at most $c$, evaluating $F_S T$ by following forward queries, and defaulting to identity if no representative exists. Thus $a_S$ is an actual element of $P$ given by a bounded test. Write $A_T(W)$ for the product of the $a$ factors. It acts as the product of the word on $T$ for genuine letters.

Now if $T\subseteq T'$ with $|T'|\le h$, the product $A_T(W)^{-1} A_{T'}(W)$ belongs to $H_T$ on genuine words. The lemma of Section 3 gives the same for words satisfying the local condition. Consequently
$$
 \tau(x)=A_{(x)}(W)x
$$
agrees with $A_T(W)$ on every $T$ of length at most $h$. Agreement on pairs gives injectivity, hence $\tau$ is a permutation. We can take tuples without repetitions in fixed order throughout.

## 5. A rule for shifts under bounded expressions

Fix one $P$-orbit $O$ of sites in a cyclic family. Call its total shift $\chi_O$. Restrict to the union of these sites and all the fiber points above them. For a bounded number of input letters we will use expressions made of a bounded number of products and inverses of the letters and of actual elements of $P$ selected by bounded tests. Keep forward and inverse tables for each expression by formal composition, reversing order for the inverse. If an intermediate response leaves the specified set or has the wrong sort, use an arbitrary fixed default of the right sort. All expression queries are bounded tests. For genuine letters these expressions are genuine group elements on the specified set.

For such an expression $U$ write $\chi_O[U]$ for the sum of shifts read at the origins using the forward table. For each fixed bounded $r$, in sums over all increasing $r$-subwords we have the product rule
$$
 \mathcal E_r \chi_O[UV]=
 \mathcal E_r \chi_O[U]+\mathcal E_r \chi_O[V].
 \tag{6}
$$
To prove it write $\delta_i(U)$ for the shift read at the origin of site $i$. On genuine tuples
$$
 \delta_i(UV)
 =\delta_i(V)+\sum_{j\in O}{\bf1}_{\{V(i)=j\}}\,\delta_j(U).
$$
The right-hand sum before evaluation can be read by the single queried site $V(i)$ and a shift there. Thus (2) gives the identity after applying $\mathcal E_r$. In each summand of the double sum one may replace $V(i)=j$ by $V^{-1}(j)=i$, again by (2). On summing over $i$ this contributes $\delta_j(U)$, because every inverse-table response is a single site by convention. This proves (6). Likewise inversion gives negation under $\mathcal E_r$, since each individual shift of $U U^{-1}$ vanishes on genuine tuples.

Apply this to (5), with a chosen anchor point $x$ above $O$ and $T=(x)$. For arbitrary tables keep $b_S$ as the two tables of the expression (5), using the recursive formulas for $B_0$. All these expressions have bounded length after expansion since $|S|\le c$. For $1\le r\le c$ and $S$ the list of $r$ positions, (6) and inversion give
$$
 \mathcal E_r\big(\chi_O(a_S)+\chi_O[b_S]\big)=
 \begin{cases}
 \mathcal E_1\chi_O[u_1] & r=1,\\
 0 & r>1 .
 \end{cases}
 \tag{7}
$$
Indeed the combined shift on $S$ is additively the sum of the individual input shifts minus the combined shifts for every proper nonempty subset. Induct on the subset size inside the same $\mathcal E_r$ evaluation. The singleton contributions cancel the input sum when $r>1$, and all nonsingleton proper subsets contribute zero. This reasoning does not assert (6) pointwise on nongenuine tables.

## 6. Reading the characters

We prove (1) by induction on $c$, using the permutation from Section 4. At class zero only identity is genuine and the result follows directly from (2) on individual shifts. Suppose $c\ge1$. Keep the choices $O,x$ of Section 5. Let $Y$ denote the sites of $O$ and their fibers. The action on $Y$ of the point stabilizer $P_x$ has class at most $c-1$. Indeed an element of $\gamma_c(P_x)$ is central in $P$ and fixes $x$. It fixes all of $Px$, which meets every fiber above $O$. Commutation with cyclic translations and preservation of the projections then force identity throughout $Y$. Write $J$ for the image group of $P_x$ there.

Form a new word $W'$ on $Y$ from the $b_S$ tables of Section 5 for $1\le |S|\le c$ in the order of (4). These are genuine $J$ letters on genuine input tuples. The change of lists argument therefore supplies the local condition for $W'$ to the bound needed by the induction hypothesis. We obtain a permutation $\eta$ of $Y$ by the recursion for $J$, with
$$
 \chi_O(\eta)=\chi_O[W'].
$$

The key identity on $Y$ is
$$
 \tau|_Y=A_{(x)}(W)|_Y\ \eta .
 \tag{8}
$$
For genuine words it follows from (4), since on such words $\eta$ acts by the product of the $b_S$. To pass to the local condition, fix $y\in Y$. In the action of $P$ on $Y$, consider the product
$$
 A_{(y)}(W)^{-1} A_{(x)}(W) A^J_{(y)}(W'),
$$
where the superscript denotes the construction for $J$. This is a product of the kind in Section 3. Indeed the last part uses factors from at most $c-1$ residual letters each. Each residual letter uses at most $c$ original positions and has both tables available by bounded tests. Their nested lists respect deletion of positions. The first two parts are already of the required form, reversing order in the inverse. On every genuine word the product fixes $y$. By Section 3 it fixes $y$ also on the given word, proving (8).

Since $\tau$ locally agrees with $P$ on pairs, it preserves the fiber structure and each orbit $O$. On summing (7) over $r$, additivity on actual permutations now gives
$$
 \chi_O(\tau)=\chi_O(A_{(x)}(W))+\chi_O(\eta)
             =\chi_O(A_{(x)}(W))+\chi_O[W']
             =\mathcal E_1\chi_O[u_1].
$$
Convention changes involving responses outside $Y$ do not affect the last evaluation by (2), separately at each origin. Summing over orbits gives (1). The same $\tau$ works for every family.

For clarity, the width $K$ here can be chosen uniformly and effectively. Bounds for the number of table queries are obtained by adding costs for successive evaluations, taking maxima at alternatives, and charging one per direct lookup. In the recursive expressions (4)–(5) use all proper subsets of at most $c$ positions and expand the products, with trajectories of at most $h$ points for the $a$ choices. In each application of Section 3 expand (3) on sets of at most $bc$ positions with $b\le\max(c,c(c-1))$. The deletion rule tests at most $c$ of these factors per subword. For change of lists to a required width $K'$ from the preceding induction step one uses at most $c K'$ original positions and at most $(K')^2$ residual table lookups before expansion. For (6) take the maximum cost of one displayed local summand, without multiplying by the number of sites. Taking the maximum of the resulting query and position counts suffices. All expansions depend only on the bounded subset patterns and the earlier bounds. Thus the induction gives a constant, without needing a small estimate for it.

## 7. Encoding the local condition

Here are full details for use in comparison reductions. We allow original labels with bounded-arity relations and linear codes over $K_0$ as in the class-two note. We write $K_0$ for the fixed comparison field to distinguish it from the width $K$.

Use a width $l$ fixed in advance, to be specified below, and let the common label count be $N>0$. Choose $M$ a prime power $p^a$ at least $N$ and all relevant cyclic $p$-orders, taking the smallest such with $a\ge1$. This is polynomial in $N$ for fixed orders. For an alphabet $S$ take the truncated noncommutative polynomial algebra in letters $X_s$ over $\mathbb Z/M$, setting all monomials of degree $>l$ equal to zero. Use the subgroup
$$
 U(S)=\langle 1+X_s:s\in S\rangle
$$
of its units. A word maps to the product of its letters $1+X_s$ in order, whose coefficients are exactly all ordered subword counts up to length $l$. Every group element comes from a positive word since the group is finite. Merging letters, or deleting some letters, gives homomorphisms by substitution, using $X_s\mapsto0$ for deletion.

Take query positions of two kinds, asking for the image of a source label or the inverse image of a target label. On any set $T$ of at most $l$ positions the alphabet $S_T$ consists of all assignments of answers, with **no** restriction. Introduce an element of $U(S_T)$ at each such $T$ subject to these constraints.

1. It belongs to the subgroup generated by the letters realized by a genuine comparison ignoring the character tests. Such a letter is tested by the ordinary comparison with the indicated pointed matches.
2. Restricting assignments to smaller sets of positions carries the group elements to the corresponding group elements there.
3. At the empty set of queries the coefficient of the unique letter in degree one is one.
4. Read the total shift at each fiber family from the degree-one counts at the individual origins, and impose the desired linear equations on these totals.

A true comparison gives these data by singleton words. We record why the encoding does not need exponentially large group tables or any preliminary isomorphism decisions.

For an alphabet of bounded size the full algebra and group have polynomial order. The tables can be formed by truncated multiplication and closing the given generators. For any alphabet, an element is determined by its deletions to subalphabets of size at most $l$, since these see every coefficient. Conversely any consistent family of such group elements comes from one element. Extend them by increasing subalphabet size. At a subalphabet multiply the current word on the right by a correction there, namely its current projection inverse times the desired value, using the inclusion of letters. This correction projects to identity on all proper subsets and thus does not disturb any earlier subalphabet. This proves the assertion.

Implement condition 1 on each small projection by requiring that, for each forbidden letter there, the projection lie in the subgroup generated by the other letters. This kills all coefficients involving that letter. The full word then equals its deletion to the allowed alphabet because every coefficient agrees. The subgroup requirement is guarded by the ordinary pointed comparison, as explained below.

For condition 2 project the smaller word to at most $l$ letters. The map from the larger word therefore merges at most $l$ disjoint classes of letters and drops the rest. Order each class and record the partial merges using at most $l$ disjoint groups, each a singleton or a suffix inside one class. Their number is polynomial. Starting from singleton groups, induct on the sum of (size minus one) over groups. Split any nonsingleton suffix into its first letter and the remaining suffix. This uses at most $l+1$ groups. The split projection is determined by all its deletions to at most $l$ groups, including itself if small enough, whose parameters have smaller inductive sum. Require these identifications and the final fold by the corresponding homomorphisms. Genuine projections meet all constraints and the induction forces their values. Conditions 3 and 4 use only additive residue tests on small projections.

As in the class-two construction, represent a listed group variable by a private copy of the group set on both sides with every right translation named. Its comparisons are the left translations. A subgroup constraint on a bounded list of variables is a relation with that subgroup on both sides, since the translations preserving it are precisely its members. A specified left coset uses that coset on the target. These include graphs of homomorphisms and addition constraints with partial sums. To guard a subgroup requirement on a projected word, decorate every group position in the subgroup by a copy of the pointed source and all other positions by copies of the pointed target, identically on both sides. Use disjoint copies with incidence to their positions. Translation staying in the subgroup always lifts, and any translation moving it lifts exactly when the pointed comparison succeeds. Codes copied at moving positions are their direct sums on tagged copies.

All constraints thus have polynomial explicit size. The coordinate-algebra construction of the class-two note, or the ordinary packing in *One three-tensor carrying three arbitrary determinant characters*, gives a single ordinary three-tensor comparison over $K_0$. This uses the torsor input as a comparison of colored relations and codes, and does not change the coefficient field to $\mathbb Z/M$. In the absence of codes one can use ordinary colored graph comparison by record and position vertices instead.

### Existence of a common word

Given a solution to conditions 1–4, there is a single word $W$ of arbitrary two-table letters realizing all its projections. This assertion uses a second extension, now on sets of **queries** instead of subalphabets. Fix default answers to each query. Start with the empty word in the group on all full table assignments. Process the sets of at most $l$ queries in increasing order of size. On reaching a set $T$ correct the current projection by multiplying by its inverse times the required value, extending letters by the fixed defaults outside $T$. On a previously treated set $T'$ the correction projects through the intersection $T\cap T'$, where it is identity. This works for the empty query set as well. Choose a positive representative of the resulting group element. It need never be constructed in the reduction.

Condition 1 now gives the local condition for the common word at width $l$, with genuine letters here meaning the two tables of an actual ordinary comparison. Its length is one modulo $M$ by condition 3. Its forward shift sums are the prescribed test values by condition 4.

## 8. From pointed comparison to a true witness

We spell out the direct-product application. Fix a prime $p\ne\operatorname{char}K_0$ and cyclic $p$-power values. Suppose the pointwise stabilizer in the source automorphism group of some tuple of at most $a_0$ labels has the form
$$
 G=P\times R,\qquad P\text{ a }p\text{-group of class at most }c,\qquad p\nmid |R|.
$$
Neither the tuple nor the groups are required as input. Take $h$ at least two and the maximum relation arity. Use $l$ at least the width of Theorem 1 plus $a_0+4$.

Choose the promised anchor tuple $A$ in the proof and group the letters of the common word by their response $B$ there. For each possible true image $B$ choose a comparison $\pi_B$ with that image. Impossible images contribute zero modulo $M$ to the lengths and to shift sums: apply (2) to the image test and one shift at a time. Hence at least one true image exists. At each true image retain the corresponding subword and identify the target with the source using $\pi_B$. Its new letters give words locally supported on $G$ to width $l-a_0$. Indeed all positions in a tested subword need only the same additional queries $A$ to recognize this branch, and the identification simply reindexes queries and responses. Write $s_B$ for its length modulo $M$.

Any word satisfying this local condition has singleton column sums equal to its length modulo $M$. For a fixed target point $y$ use (2) on the equality of the indicators for $g(x)=y$ and $g^{-1}(y)=x$, and sum over $x$. Consequently total shift is unchanged by making the same changes of origin in the source and target, since the adjustment at a site minus the adjustment at its image sums to zero. Each use of translation compatibility to read off this difference is valid under (2) separately at a site. Also the contribution of the branch to the original shift sum equals the shift sum in identified coordinates plus $s_B\chi(\pi_B)$, by the same column rule applied to the intermediate sites. These statements only require a bounded number of lookups at a time.

Project the identified letters to their $P$ components, forward and inverse. Each individual table response determines the corresponding projected response on genuine letters, since the stabilizer of a point in $G$ splits into its primary and complementary parts by taking powers. Use any fixed default for impossible responses. The projected word satisfies the local condition for $P$ at the needed width by change of lists, here using just one table lookup per projected answer.

Choose origins for every fiber family equivariantly for $R$. Indeed the stabilizer of a site in $R$ acts by translations on its fiber and therefore acts trivially, by the orders. Transport one origin per orbit. On genuine letters, removing $R$ now leaves each shift unchanged, as $R$ may act last. This equality holds in sums by (2). We may use the new origins on both the identified and projected words by their column rules.

Apply Theorem 1 to obtain a permutation $\tau_B$ realizing these values. It preserves all relations, colors and anchors by local agreement with $P$. It also preserves the codes. Average any linear projection onto a given code over $P$, possible since $p\ne\operatorname{char}K_0$. The resulting projection still has image equal to the code and has matrix entries constant on $P$-orbits of pairs. Agreement on pairs implies $\tau_B$ commutes with this projection. Thus $\tau_B$ is an actual automorphism.

The complete vector of test values is now
$$
 \sum_B s_B\chi(\pi_B)+\sum_B\chi(\tau_B),\qquad \sum_B s_B=1\bmod M .
$$
It belongs to the true comparison coset. Indeed subtract any one reference comparison vector and use the fact that all differences and automorphism vectors lie in the same subgroup killed by $M$. Thus a single true comparison has the required values. This proves the claimed polynomial many-one reduction.

As before, different primary tests can have different anchors. One can combine their ordinary outputs using disjoint names, since a nonempty coset in the joint abelian value group is exactly the product of its primary projections. Without codes there is no field restriction on $p$. This result concerns the specified character sums. It does not assert that every determinant problem admits such a description.
