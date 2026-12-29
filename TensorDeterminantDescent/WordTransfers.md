# Prescribed character sums by local words of nilpotence class two

Let $K$ be a fixed finite field. We consider comparisons of finite label sets with colors, arbitrary bounded-arity relations and an explicit list of $K$-linear codes, each on a designated set of labels. A comparison is one bijection preserving the colors, relations and codes. Coordinate copies with specified projections to the original labels are allowed, for instance ordered tuples as new labels. Fix a bound $d\ge2$ for relation arities. Additional pointwise marks can always be imposed by colors.

On the labels we allow several cyclic actions of the following kind. There is a set $I$ of sites, with a fiber over each site that is a torsor for a specified cyclic group $C$. Thus after choosing origins its points are $(i,t)$ with $t\in C$. The projection and each named translation are preserved, so that any comparison acts on the fibers by
$$
 (i,t)\longmapsto(\sigma i,t+c_i).
$$
Use the sum $\sum_{i\in I} c_i$ as a character value. For a comparison between two objects both choices of origins are fixed as part of the value convention. All fibers and sites are labels. The origins need not be marked. We allow any polynomial list of these values and their simultaneous linear combinations into finite abelian groups, with prescribed answers. Assume their cyclic orders are bounded by a fixed constant.

This includes permutation signs. Take the two possible orderings over each unordered pair, with the displayed increasing order as origin. The sum of shifts is the inversion number modulo two. These tuple labels and their projections introduce no new choices in a comparison.

## 1. Result

Treat a primary part of the prescribed values at a time. Fix a prime $p\ne\operatorname{char}K$ and values in a fixed abelian $p$-group, or a direct power thereof. It is enough to treat cyclic fibers of $p$-power order, since a projection to that part is implemented by adding the quotient fibers with their maps. Keep the original data too.

**Theorem.** Suppose the source has a tuple of at most $a$ labels, for fixed $a$, whose pointwise stabilizer in its automorphism group has the form
$$
 G=P\times R,
 \qquad P\text{ a }p\text{-group with }[P,P]\le Z(P),
 \qquad p\nmid |R|.
 \tag{1}
$$
Then testing existence of a comparison with the prescribed values reduces deterministically in polynomial time to a single ordinary three-tensor comparison over $K$.

Neither the tuple nor the groups nor generators are given. There is no bound on the exponent of $P$, the order of $R$ or the sizes of orbits. Actions can be nonregular. For several primes the hypothesis may be imposed separately, with a different tuple at each prime. Indeed a nonempty transporter gives a coset of a subgroup for the joint character, which splits as the product of its primary projections. One can then combine the independent ordinary comparisons by using disjoint names. Empty profiles always fail.

The algorithm uses pointed comparisons as conditions inside an ordinary comparison. We use the same idea as *Signed graph comparison by sums of pointed matches* and *Prescribed signs with bounded central series*. The new witnesses are words, retaining the order of letter pairs in addition to single-letter counts. The proof applies even when the underlying linear codes cannot be described by bounded-support relations.

## 2. Compatible words

Let $n$ be the number of labels on either side, assuming equal positive sizes. Unequal sizes or an empty label set are elementary cases. Use
$$
 h=\max(d,2),\qquad w=a+2h,\qquad
 M=p^b\ge n
$$
where $M$ is the least positive power of $p$ at least $n$ and divisible by all the cyclic $p$-orders in use. This bounds the exponent of every $p$-subgroup of the permutation group, by cycle lengths.

For a finite alphabet $S$ use the free group $F(S)$ of class at most two with each generator killed by the power $2M$ and each commutator by $2M$. More explicitly take generators indexed by $S$, impose central commutators and these power relations. Its ordered normal form consists of generator exponents and one commutator exponent per distinct pair, all modulo $2M$. Indeed collection gives the form. Independence follows by projecting to single letters and to each pair, where the two generators can be sent to the elementary upper unitriangular matrices in positions $12,23$ over $\mathbb Z/(2M)$. Their commutator has order $2M$. In particular deletions to all subalphabets of size at most two determine a word as an element of this group. A map of alphabets allowing identifications and deletion of letters induces a homomorphism, since generators map to generators or identity.

We can evaluate words in groups of class at most two and exponent dividing $M$. We can also read ordered occurrence counts modulo $M$. Given functions $f,g$ on the alphabet with values in $\mathbb Z/M$, the expression
$$
 \sum_{i<j} f(u_i)g(u_j)
 \tag{2}
$$
for a positive representative $u_1\cdots u_l$ depends only on the group element. Send $u$ to an upper unitriangular matrix with entries $f(u),g(u),0$ in positions $12,23,13$ respectively. These generators have order dividing $2M$, also at $p=2$. The top right entry gives (2). Positive representatives suffice by finite generator orders. The same observation gives (2) with $f$ valued in any abelian group of exponent dividing $M$, by decomposing it into cyclic groups or by single-letter counts of ordered pairs.

For each set $T$ of at most $w$ distinct source labels, including the empty set, use a word variable
$$
 F_T\in F(\{u:T\to\text{target labels}\}).
$$
Impose the following demands.

1. $F_T$ belongs to the subgroup generated by the assignments on $T$ realized by actual comparisons, ignoring the prescribed values.
2. For $T\subseteq T'$ the homomorphism sending each letter to its restriction carries $F_{T'}$ to $F_T$.
3. The exponent at the empty assignment is one modulo $2M$.

Denote the letter counts of $F_T$ modulo $M$ by $\mu_T(u)$. They are zero off the allowed assignments. They satisfy row marginal consistency by restriction. Also impose column marginal consistency. For every assignment $u$ on $T$ with $|T|<w$ and every target label $y$ outside its image require
$$
 \sum_{x\notin T}\mu_{T\cup\{x\}}(u\cup\{x\mapsto y\})=\mu_T(u).
 \tag{3}
$$
This applies as stated to injective $u$, and noninjective assignments have zero entries. The extension sums over all remaining source labels.

For a fiber origin $o_i$ at site $i$, write $c_i(v)$ for the shift read off from the image $v$ of $o_i$, using zero on invalid images. Use the test value
$$
 \sum_{i,v}\mu_{\{o_i\}}(o_i\mapsto v)\,c_i(v).
 \tag{4}
$$
Impose the required equations on these values. A true comparison gives feasible words, namely its single restrictions. The reverse direction will occupy Sections 4–6.

## 3. Implementing words and guards in polynomial size

The groups on large alphabets serve to describe consistency. They need never be listed. We explain the reduction, including how to enforce a projection merging many letters.

Represent a variable in any listed finite group by a private copy of its underlying set on both sides, with all right translations named. Its comparison is left translation by one group element. A constraint requiring a tuple of such elements to lie in a specified subgroup of their product is a relation on those sets, the subgroup itself on both sides. Its preservation under left translation is exactly membership. To prescribe a coset use that coset on the target. We need only bounded numbers of factors of polynomial order in each relation. This implements homomorphism identities, linear congruences via intermediate sums, and membership in listed subgroups.

Represent $F_T$ by variables for its projections to every one- and two-letter subalphabet. Match the singleton projections of pair variables. This suffices because the normal form then fills in the full word uniquely. For condition 1 a forbidden letter must be absent. In all projections containing it require membership in the subgroup generated by the other letters of the projection. These conditions for all forbidden letters suffice by the same normal form.

Here is how such a requirement is guarded without deciding that a letter is forbidden. For the tested letter take the original source and target structures pointed by that assignment, marking each matched position. In the group variable where a subgroup $U$ must be enforced conditionally, decorate every coordinate in $U$ by a disjoint copy of the pointed source and every other coordinate by a copy of the pointed target. Use exactly the same decorations on both sides, with incidences to the coordinate. Thus a translation preserving $U$ always works. A translation moving $U$ works exactly when the pointed comparison is possible. Distinct guards use independent decorations. Copies of codes are enforced by the direct sum over their moving coordinate tags. Since the tags move by a bijection, equality of these direct sums is exactly equality on each matched copy.

For condition 2 it suffices to impose the desired projection of the larger word onto each one- or two-letter restriction of the smaller word. This is a map on the large alphabet merging letters in one or two disjoint classes and deleting all others. To implement it, fix an order in each of these classes. Record projections in which up to two nonempty groups of letters are each merged into one letter, deleting the rest. The groups retained are disjoint and each is a singleton or a suffix of one of the ordered classes. There are polynomially many choices.

When both groups are singletons, or the only group is a singleton, the variable is already available. Otherwise split a nonsingleton suffix into its first letter and the remaining suffix. This gives at most three groups. Introduce the variable for this projection and identify all of its one- and two-group deletions with the recorded variables, using the indicated renamings. Identify the merged variable with the result of folding back the split. This forces the correct value by induction on the sum over groups of size minus one. Indeed after splitting, every one- or two-group deletion has smaller such sum, and these determine the split word by normal form. The genuine projections fulfill all these constraints. Each local group has at most $(2M)^6$ elements, and its group law can be written by collection of exponents. This proves polynomial size. The remaining equations use only additive residues from singletons.

Finally the resulting comparison of colored relations and codes packs into ordinary three-tensor comparison. Use the coordinate algebra on each permutation set, indicators for colors, coordinate algebras on the record sets of relations and their position maps, and named subspaces for the codes, via linear injections. Algebra isomorphisms permute primitive idempotents, and conversely every permitted permutation gives the required linear maps. All tensors have bounded order and the ordinary packing follows for instance by the three-character construction with zero retained characters. All these steps are over $K$.

## 4. From coherent local words to a permutation

We first prove an abstract fact. Suppose $P$ acts on a finite set with class at most two and exponent dividing $M$. Use $Z=[P,P]$, contained in the center. Suppose that for all lists $T$ of distinct points of length at most $2h$ we have compatible words in the possible images of $T$ by $P$. Here lists just order the underlying subsets and reordering reindexes letters. Compatibility means condition 2, with no assumed count at the empty list. When taking unions of lists, common entries are included only once.

We construct a permutation $\tau$ whose action on **each** list $T$ of length at most $h$ agrees there with some $z_T\in P$. The agreement will carry additional information about the words.

Let $H_T$ be the pointwise stabilizer of $T$. For each possible image $u$ of $T$ choose a representative $s_T(u)$ carrying $T$ to $u$. Evaluate its word at these representatives to give $r_T$. We now correct $r_T$ by a central element. For intuition take an actual positive word of group elements $g_1\cdots g_l$, and write
$$
 u_i=g_i T,\qquad g_i=s_T(u_i)h_i,\qquad h_i\in H_T.
$$
Collection, with $[a,b]=aba^{-1}b^{-1}$, gives
$$
 g_1\cdots g_l=
 \left(\prod_i s_T(u_i)\right)
 \left(\prod_{i<j}[h_i,s_T(u_j)]\right)
 \left(\prod_i h_i\right).
 \tag{5}
$$
All products with a single running index retain the original order.

Without a global word, the middle product still has a meaning modulo $Z\cap H_T$. For each possible $v$ for $u_j$, use the word on $T\cup v$, where $v$ denotes the list of image points. The factor $[h_i,s_T(v)]$ modulo $Z\cap H_T$ is determined by the letter at $i$ on this union. Indeed changing a lift multiplies $h_i$ on the right by an element fixing both $T$ and $v$. Its commutator with $s_T(v)$ fixes $T$ and is central. Thus the product for this $v$ is an ordered-pair count (2), using the indicator of $u_j=v$ in its second argument. Multiply these contributions over $v$ and choose a lift $c_T\in Z$. Put $z_T=r_T c_T$.

Here is the compatibility assertion we need. Suppose $T\subseteq T'$ and both lists have length at most $h$. In a positive representative of the word on $T'$ put
$$
 a_i=s_{T'}(u'_i),\qquad
 k_i=s_T(u_i)^{-1}a_i\in H_T,
$$
where $u_i$ is the restriction of $u'_i$. Then
$$
 z_{T'}\equiv z_T \prod_i k_i\pmod{Z\cap H_T}.
 \tag{6}
$$

Indeed in computing $c_T$ group the second letters by their finer image $v'$ on $T'$ with restriction $v$ on $T$. Each resulting product may be read from the word on $T'\cup v'$ by compatibility. More explicitly, for fixed $v$ first use the common word on $T'\cup v$ to split the indicator of $v$ into those of $v'$ above it. Each resulting summand pulls back to its own $T'\cup v'$. These sets have size at most $2h$.

A lift of the earlier letter on $T'\cup v'$ has the form $a_i h'_i$, where $h'_i$ fixes $T'$. In the factor for $c_T$ we now have
$$
 [k_i h'_i,s_T(v)]
 \equiv [k_i,s_T(v)]\, [h'_i,s_{T'}(v')]
 \pmod{Z\cap H_T}.
$$
This follows from centrality of commutators and the fact that $s_T(v)^{-1}s_{T'}(v')$ fixes $T$, as does $h'_i$. The second factors give $c_{T'}$ modulo $Z\cap H_T$. All the first factors are read from the single word on $T'$ and give its collection term in (5) with $g_i=a_i$. Applying (5) to that word proves (6).

Thus the images under $z_{T'}$ restrict to those under $z_T$. On singletons define $\tau(x)=z_{\{x\}}x$. Agreement on pairs makes this injective, hence a permutation. It agrees with $z_T$ on every $T$ of length at most $h$ as claimed.

## 5. The value of a word action

Assume the label set contains the specified cyclic torsors and $P$ preserves the displayed structure on them. Then $\tau$ does too, by its agreement on pairs. We show that the value of $\tau$ on each torsor family is exactly the sum in (4) for the local $P$-words. In this section it suffices that singleton counts have constant column total equal to the common row mass, whatever that mass may be.

Work separately on each $P$-orbit $O$ of sites. The total shift on this orbit is a homomorphism $\chi_O$ on $P$, and hence kills $Z$. It is unchanged on $\tau$ by changing the fiber origins on source and target identically. The same holds in (4) provided the counts at the sites have the indicated row and column totals. Indeed the new shift is the old one plus a difference of origin adjustments, whose sums cancel. Counts at translated origins correspond by translation because pair words project to both singletons and every letter preserves translations. Likewise the counts of the destination sites read off from origins agree with those at the sites themselves.

Choose one point $x$ above a site of $O$, and choose all origins over $O$ inside $Px$. Write $T=(x)$ and $H=H_T$. For $u$ an image of $x$ let $s(u)=s_T(u)$. An element $h_0\in H$ acts at $y=t x$ by the central translation $[h_0,t]$, since $h_0x=x$. It has the same central action on all points of $Zy$, as well as on all their translates by the cyclic fiber group. These points fill the fibers over one $Z$-orbit $B$ in $O$. Thus $H$ preserves each such $B$, where the total shift defines a homomorphism $\chi_B$ on $H$. Choose $y_B$ above one site of $B$ in $Px$. The action on $y_B$ determines the whole action of an element of $H$ over $B$ by commutation.

Apply (6) with $T'=(x,y_B)$, using the singleton in case of coincidence. Any element of $Z\cap H$ fixes $Px$ and hence all the fibers over $O$ pointwise. Thus $z_T^{-1}\tau$ acts above $B$ just as $\prod_i k_i$ does. Indeed it acts so on $y_B$ by (6), and $\tau$ commutes with every element of $Z$ on these labels, since on any pair $(y,zy)$ it agrees with a single group element commuting with $z$. It also respects fiber translations. We obtain
$$
 \chi_O(\tau)
 = \sum_u \mu_{\{x\}}(u)\,\chi_O(s(u))
   +\sum_B\sum_{u,v}\mu_{\{x,y_B\}}(u,v)\,\chi_B(s(u)^{-1}a_{u,v}),
 \tag{7}
$$
where $a_{u,v}$ is any lift in $P$ of the indicated pair image. Here $\chi_O(\tau)$ denotes its total shift. The first term uses $\chi_O(c_T)=0$.

Formula (7) also gives (4) restricted to $O$. For a site in $B$ compute its shift with the pair $(x,y_B)$ adjoined to its origin, using the counts for this tuple and projecting by marginal consistency. All lifts of a given pair match $(u,v)$ agree on these origins, since after removing $s(u)$ they are elements of $H$ agreeing on $y_B$. Summing over sites of $B$, the shift is therefore that of $s(u)$ over $B$ plus $\chi_B(s(u)^{-1}a_{u,v})$, because the latter map permutes $B$. Summing first the $s(u)$ contributions over $v$ and then over $B$ gives the first term in (7). This proves the assertion. All tuples here have size at most three, within $2h$.

## 6. Anchors and the prime-to-$p$ factor

Take a solution to the constraints in Section 2. Fix a source anchor tuple $A$ witnessing (1), without repetitions. For each possible image $B$ of $A$ by a comparison, choose one such comparison $\pi_B$. Use the word on $A\cup T$ to make a word on $T$, for every $|T|\le 2h$. Delete the letters not giving $A\mapsto B$ and identify the target with the source by $\pi_B^{-1}$. We may represent words using only allowed letters by condition 1. Deletion and restriction agree as homomorphisms on these alphabets, so the resulting words are compatible. Their letters are images by $G$. Write $s_B$ for their common row mass modulo $M$, namely the count for $A\mapsto B$. These masses sum to one. In particular there is at least one true comparison.

The singleton counts of this branch have column sums $s_B$ by (3) at the anchor assignment, including anchor positions by injectivity. Thus this branch contributes to (4) the value of $\pi_B$ multiplied by $s_B$, plus its own shift sum after identification. This follows by adding shifts under composition and using the column sums on intermediate sites. The sum over branches gives the original expression (4), by restriction from the unions with $A$.

Now project each letter of the identified words to the $P$ component. This is well-defined even for tuple images. If an element of $G$ fixes the tuple, so do its two components, by taking powers separating the coprime orders. The projected words are compatible on all the lists needed in Sections 4 and 5.

Their singleton counts still have column sums $s_B$. To see this, each transitive $G$-orbit identifies with a product of a transitive $P$-set and a transitive $R$-set, since the stabilizer is the product of its intersections with the factors. For an input $(x,y)$ in this product, the total count with first image coordinate $x'$ is independent of $y$ by the pair marginals, since every pair letter acts by one element of $G$. Call it $c(x,x')$. Sum the original column totals over all columns with first coordinate $x'$. This gives
$$
 |Ry|\sum_x c(x,x')= |Ry|s_B .
$$
As $|Ry|$ is prime to $p$, cancellation modulo $M$ gives the claim for the projected action $(x,y)\mapsto(x',y)$.

The projection to $P$ leaves the shift sum unchanged. Choose fiber origins equivariantly for $R$ by transporting one above each site orbit. The site stabilizer in $R$ acts on that fiber by translations and its image is trivial by coprimality. With these origins $R$ contributes zero shift, and a letter and its $P$ projection give the same shift since $R$ can be applied last. The choice of origins is harmless on both sides by the column rule in Section 5.

Apply Sections 4 and 5 to obtain a permutation $\tau_B$ of the source labels whose shift sum realizes all the projected values at once. It agrees locally with $P$ on every tuple of length at most $h$. Hence it preserves all the given relations, colors, fiber actions and anchors. It also preserves every given code. Indeed on the ambient coordinate space of a code average any linear projection onto the code over $P$, possible since $\operatorname{char} K\ne p$. The resulting equivariant projection still has that code as image. Its entries are constant on $P$-orbits of ordered pairs. Local agreement on pairs implies that $\tau_B$ commutes with this projection and preserves its image. This step is why the field condition appears when codes are included. Thus $\tau_B$ is a true automorphism.

Finally the total test vector (4) is the sum of the comparison vectors of the $\pi_B$ with coefficients $s_B$, plus the sum of the automorphism vectors of the $\tau_B$. This lies in the actual comparison coset. Indeed subtract one reference comparison vector and use $\sum_B s_B=1$ modulo $M$ and the fact that all differences belong to the automorphism subgroup. The prescribed equations are therefore satisfied by a single true comparison. This proves the theorem.

## 7. Scope

When both inputs are relational structures without codes, the finite group constraint construction works directly as an ordinary relational comparison of bounded arity, hence as ordinary graph isomorphism by encoding records and positions with separate colors. For the latter reduction the field condition on $p$ is unnecessary. When codes are included, they may be on moving index sets by using the direct sum on tagged copies, with incidence to the moving indices. Such codes include relation spaces presenting vector spaces as quotients of permutation spaces.

The result does not require group recognition, an exponent bound independent of $n$, or regularity of the action on any orbit. It requires (1) for each prime under consideration and measures the specified transfers. Arbitrary determinant characters on arbitrary linear actions are outside these hypotheses.
