# Pair-orbit transport for solvable groups

Use left actions. Fix $d\ge5$, and write $\Gamma_d$ for groups whose **nonabelian** composition factors embed in $\operatorname{Sym}(d)$. Cyclic factors may have arbitrary prime order. The class is closed under extensions and subquotients. Indeed to control simple quotients of subgroups of $\operatorname{Sym}(d)$, choose a minimal subgroup still surjecting. A stabilizer of a moved point has proper image, giving a faithful coset action of the simple quotient on at most $d$ points. Intersecting composition series with subgroups now suffices.

For a permutation group $A$ on $\Omega$ put
$$
  L_2(A)=(A\backslash\Omega)\ \sqcup\ (A\backslash\Omega^2).
$$
These are tagged orbit labels. A conjugating bijection $f$ induces a bijection $\bar f$ of labels. The 2-closure $A^{(2)}$ consists of the permutations preserving each ordered-pair orbit individually.

**Theorem 1.** Given solvable permutation groups $A,A'$ by generators and a coset $uP$ between their label sets with $P\in\Gamma_d$, there is a deterministic polynomial-time algorithm returning the full coset
$$
 \{f\colon\Omega\to\Omega'\text{ bijective}\mid fAf^{-1}=A',\ \bar f\in uP\}
$$
or reporting emptiness. One may impose additional fixed-arity relations with named colors. The group of a nonempty answer belongs to $\Gamma_{\max(d,c)}$ for an absolute constant $c$.

**Theorem 2.** For every solvable permutation group $A$,
$$
                 N_{\operatorname{Sym}(\Omega)}(A)\cap A^{(2)}
                    \in\Gamma_c .
$$
Generators of this intersection are computable in deterministic polynomial time. In particular one can compute the entire 2-closure when $A$ is normal in its 2-closure.

These results replace triples by pairs in the conjugacy theorem of [Transport](../GraphPrimitiveLifting/Transport.md). We retain the variable-label method adapted there from [Kaled, Sections 3–4](https://hexagonmath.org/pdf/2612.12758v1#page=6). The key point is to control an intersection with a normalizer. A solvable group can have a 2-closure of arbitrarily large composition width. For example the affine group of a field on a line is doubly transitive. Compare [O'Brien, Ponomarenko, Vasil'ev and Vdovin](https://arxiv.org/abs/2012.14166) for the solvability of 3-closures. We give elementary proofs of the local bounds and enumeration used below.

## 1. A field and commutator argument

Let $V$ be a nonzero vector space over $\mathbb F_p$ and $L\le\operatorname{GL}(V)$ solvable and irreducible. Write
$$
 M(L)=\{g\in N_{\operatorname{GL}(V)}(L)\mid gv\in Lv\ \text{for all }v\in V\}.
$$
First suppose $L$ is linearly primitive, meaning it permutes no direct sum decomposition into two or more nonzero summands. All logarithms below are binary.

**Lemma 3.** In this primitive case $M(L)$ belongs to $\Gamma_c$ for an absolute $c$. Furthermore, for two such primitive groups on spaces over the same prime field, **all** linear conjugators can be listed in time polynomial in the number of vectors and the input length.

**Proof.** Set $M=M(L)$, so $L\trianglelefteq M$. Choose by inclusion a maximal abelian subgroup $A\le L$ normal in $M$. This includes the possibility $A=1$. The $p$-part of $A$ is trivial. Otherwise the fixed space of that normal $p$-group is nonzero by counting its orbits on vectors modulo $p$, hence is all of $V$ by irreducibility. Thus the action of $A$ is semisimple. Its isotypic components are permuted by $L$, so there is just one by primitivity. The commutative algebra $E=\mathbb F_p[A]$ acting on $V$ is consequently a field. In fact all copies of one simple module for a commutative algebra have the same maximal annihilator. In particular $A\le E^\times$ is cyclic and each nonidentity member has zero fixed space. Put
$$
             a=[E\mathbin{:}\mathbb F_p],\qquad D=\dim_E V,\qquad r=aD .
$$
The normalizer of $A$ acts on $E$ by field automorphisms, so $K=C_L(A)$ has cyclic quotient $L/K$ of order at most $a$.

Construct an $M$-normal subgroup $F$ of $K$, starting at $F=A$. While $C_K(F)>A$, choose $U/A$ minimal nontrivial $M/A$-normal inside $C_K(F)/A$. This is elementary abelian since it is solvable and has no proper nontrivial characteristic subgroup. We have $Z(U)=A$ by maximality of $A$ and $U\le K$. The groups $U,F$ commute elementwise, and their intersection is $A$ since it contains $A$ and is central in $U$. Replace $F$ by $FU$. Thus at every step $Z(F)=A$ and $F/A$ is abelian. The process terminates with
$$
                           C_L(F)=C_K(F)=A .
$$

Write $b=|F:A|$. Representatives of the $b$ cosets in $F/A$ act in $\operatorname{End}_E(V)$. They are common eigenvectors for conjugation by $F$, with distinct eigencharacters. In fact $gfg^{-1}f^{-1}\in A$ is a scalar, and two representatives giving the same scalars for all $g$ differ by an element of $Z(F)=A$. Common eigenvectors with different characters are linearly independent, as follows by applying one operator and subtracting a scalar multiple from a shortest relation. Hence $b\le D^2$.

The group $K/A$ embeds by conjugation in the automorphisms of $F$ fixing $A$ pointwise. The kernel of the action of those automorphisms on $F/A$ embeds in $\operatorname{Hom}(F/A,A)$ by recording the multiplier of each element. There are at most $b$ such homomorphisms since the target is cyclic. A group of order $b$ is generated by at most $\log b$ elements. We obtain
$$
                   |K:A|\le b^{1+\log b},\qquad
                   |L|\le a p^a b^{1+\log b}.                 \tag{1}
$$

**Displacement.** Write $\rho(x)=\operatorname{rank}_{\mathbb F_p}(x-1)$. It is subadditive on products, invariant under conjugation and unchanged by inversion. Hence $\rho([x,y])\le2\rho(x)$. Suppose $x\in M$ and $\rho(x)<r/4$. For $f,h\in F$, the element $[[x,f],h]$ belongs to $A$ and has displacement less than $r$, so is the identity. Therefore $[x,f]$ is central in $F$ and again belongs to $A$, whence it too is the identity. Thus $x$ centralizes $F$. Since $L$ normalizes $F$ and $x$ normalizes $L$, every $[x,l]$ for $l\in L$ lies in $C_L(F)=A$, and the displacement bound forces $[x,l]=1$. The nonzero fixed space of $x$ is now $L$-invariant, so $x=1$.

For sufficiently large $D$, (1) gives $\log_p |L|<r/4$ uniformly in $a,p$. Indeed the left side is at most $2a+2\log D+4(\log D)^2$. If $g\in M\setminus L$, every vector is fixed by some $l^{-1}g$, $l\in L$. These are nonidentity members of $M$, so together their fixed spaces contain at most $|L|p^{3r/4}<p^r$ vectors, impossible. Thus $M=L$ in this range.

For bounded $D$, $M$ acts on $F/A$ of bounded order. Its kernel there is solvable. First remove the abelian image on $A$, then the abelian image in $\operatorname{Hom}(F/A,A)$ as above. What remains is $C_M(F)$. For $x$ in this centralizer all commutators $xlx^{-1}l^{-1}$, $l\in L$, lie in $A$. Recording them gives a homomorphism from $C_M(F)$ into the abelian group $A^L$ since $C_M(F)$ centralizes $A$. The kernel is $C_M(L)$, abelian by Schur's lemma and the finite division ring theorem. This proves the uniform composition bound.

**Listing all linear conjugators.** By (1) the whole group $L$ has order polynomial in $p^r$ and can be listed by traversal. There is a generating set of length at most $2+\log |K:A|$, by taking one generator for $A$, greedily extending to $K$ and adding a generator modulo $K$. No knowledge of $A$ is required. Try all cyclic subgroups, taking their centralizers in $L$ and testing for a cyclic quotient in the case of a normal cyclic subgroup. For each successful case form the generating set just described, then take a shortest resulting list. The minimum length $s$ so obtained satisfies
$$
 s=O(1+(\log D)^2),\qquad
 s\log_p |L|=O\big((1+(\log D)^2)(a+(\log D)^2)\big)=O(r).
$$
For equal dimensions and group orders, try every image of these generators in the target and every nonzero image of one fixed nonzero vector. Propagate through the orbit by the prescribed generator images and require consistency. The orbit spans by irreducibility, so at most one linear map results. Check invertibility and conjugation. This covers all required maps at polynomial cost. $\square$

## 2. Permutations of summands

**Lemma 4.** Let $P$ be a transitive solvable permutation group of degree $t$.
If $P\trianglelefteq Q$ and every member of $Q$ preserves each $P$-orbit on subsets, then $Q\in\Gamma_c$ for an absolute $c$. For two transitive solvable groups on $t$ points, all permutation conjugators can be listed in $2^{O(t)}$ times polynomial input cost.

**Proof.** The assertions at $t=1$ are immediate. For larger degrees take a maximal refinement chain of $P$-invariant partitions from the universal partition to points. At each parent the image of its stabilizer on the children is primitive, since an intermediate partition there transports consistently to all its translates. All parent actions in a given step are equivalent by transitivity. The group $Q$ preserves each partition in the chain because the pairs within parts form a union of $P$-orbits on two-element subsets. At a parent $B$ with $h$ children the two images satisfy $P_B^*\trianglelefteq Q_B^*$, and $Q_B^*$ preserves all $P_B^*$-orbits on subsets. For a nonempty set of children, take their union and use the hypothesis on that union. A member of $P$ sending it to the required image stabilizes $B$.

A primitive solvable group of degree $h>1$ has a regular elementary abelian normal subgroup. Indeed a minimal normal subgroup is elementary abelian and transitive, hence regular. Its centralizer in the symmetric group is itself, so there is no second minimal normal subgroup. Therefore this subgroup is characteristic, and its normalizer is the affine group in the translation coordinates. In our case both local images are affine. A nonidentity affine permutation has at most $h/2$ fixed points, hence at most $3h/4$ cycles, and fixes at most $2^{3h/4}$ subsets. If $g\in Q_B^*\setminus P_B^*$, every subset is fixed by one of the nonidentity elements $l^{-1}g$, $l\in P_B^*$. Thus
$$
                     2^h\le h^{1+\log h}2^{3h/4},
$$
using the elementary order bound for the affine group. This forces $h$ bounded. Consequently every local image of $Q$ is solvable or of bounded degree. The successive kernels of the level actions have sections embedding in products of these local groups, giving the first assertion.

For enumeration choose one such source chain and try every target chain of matching sizes. For clarity, there are at most $t^{O(\log t)}$ invariant partitions per group. They correspond to subgroups containing a point stabilizer, each generated over it by at most $\log t$ elements, chosen from a transversal of size $t$. Enumerate and check the resulting partitions. A chain has at most $\log t$ steps, so finding and listing chains costs at most $2^{O((1+\log t)^3)}$ times polynomial input cost, within the stated budget. For each paired parent enumerate all affine bijections of its child sets in translation coordinates, at most $h^{1+\log h}$. A conjugator carrying the two chains onto one another must use such maps by characteristicity. Coordinates can be obtained directly, for instance by taking the last nonidentity derived subgroup of a primitive solvable image. It is transitive abelian, hence regular, and contains the unique minimal normal subgroup so equals it. Identify the translations by their effect on an origin and take a basis by successive spanning.

At all parents combined the product bound is $2^{O(t)}$ since $(1+\log h)\log h=O(h)$ and the sum of child counts over all parents is at most $2t-2$. Test the leaf maps for actual conjugation. This proves the second assertion. $\square$

**Lemma 5.** Both conclusions of Lemma 3 hold for every irreducible solvable linear group.

**Proof.** Take a maximum-length system
$$
                          V=W_1\oplus\cdots\oplus W_t
$$
permuted by $L$. The position action is transitive by irreducibility. The induced group $L_i$ of a summand stabilizer on $W_i$ is irreducible, since otherwise transport of a proper invariant subspace gives a proper invariant direct sum. It is linearly primitive since any further system transports to a longer one.

The union of the summands is $L$-invariant and hence preserved by $M(L)$. Its maximal vector subspaces are exactly the summands, since the sum of two nonzero vectors in different summands belongs to neither and has support of size two. Thus $M(L)$ permutes these summands. On each summand the stabilizer image normalizes $L_i$ and preserves its vector orbits. Indeed taking a nonzero vector of $W_i$ to another vector there by $L$ requires preserving $W_i$. Lemma 3 applies. The induced position group of $M(L)$ normalizes the position group of $L$ and preserves each of its orbits on subsets by taking supports of vectors. Every support occurs. Lemma 4 now gives the bound for the position action, hence for $M(L)$ by considering its kernel on positions.

We include the enumeration argument for the systems needed here. It is the maximum-length case of the [orbit argument in SmallOrder](../GraphAffineSummands/SmallOrder.md). For each nonzero $v$ take a basis from the spanning orbit $Lv$. Join basis members if their coefficients are both nonzero in some orbit vector. The spans of connected components give a direct sum on which each orbit vector lies in a single summand. This is the finest such decomposition. In any other such decomposition the chosen basis separates into bases of its summands, so joined members must be together. The finest decomposition is unique and therefore $L$-invariant. For any maximum-length system choose $v$ in one of its summands. The finest decomposition for this orbit refines the system and therefore equals it by maximal length. Thus trying all vectors recovers every maximum-length system.

To list all linear conjugators use a fixed maximum system of the source and every maximum system of the target. The sizes and dimensions must agree. Apply Lemma 4 to list all possible position conjugators. For each one try independently all conjugators of the corresponding local groups by Lemma 3. Test the assembled maps against the actual groups. The number of local choices per position is polynomial in the local number of vectors by a uniform bound. Their product is polynomial in $|V|$, as is $2^{O(t)}$. Every true conjugator was included. $\square$

## 3. The lifting algorithm

We give details to specify how the local bounds interact with variable label maps. Use the standard polynomial-time operations for permutation groups and the fixed-$d$ subgroup and string transport results of [Luks and Miyazaki, Theorems 1.1, 1.2 and 3.7](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf), with the fixed parameter increased to $\max(d,c)$ when necessary. A coset is specified by a representative and generators of its right group. Keep old coordinates when adjoining induced actions. To discard auxiliary points project the representative and generators. When combining a union known to be a coset, choose one representative $v_0$ and generate the right group by the constituent right groups and the differences $v_0^{-1}v_i$ of representatives. These rules keep kernels intact.

We use the following local procedure from [Transport, Section 2](../GraphPrimitiveLifting/Transport.md), an adaptation of [Kaled, Lemma 4](https://hexagonmath.org/pdf/2612.12758v1#page=6). Suppose current maps include an action on indices, with one private set per index. For each fixed index image one can compute the full coset of successful joint maps on the existing data and that private set. The local conditions must be preserved by identity, composition and inverse of the joint maps. Then one can impose all the conditions on the data in polynomial time. For independent local witnesses the surviving coset can be lifted jointly to the private sets when needed. Its kernel is the product of the local kernels.

Indeed on an invariant family of indices the good maps form a coset if nonempty, by composing witnesses for $uv^{-1}w$. Split intransitive families into orbits and process successively. Otherwise use a maximal proper invariant equivalence, allowing equality. It can be found by successively adjoining orbits of pairs and taking equivalence closure while staying proper. The primitive action on $h$ classes has order at most $h^{C}$ for a fixed $C$ by [Babai, Cameron and Pálfy](https://doi.org/10.1016/0021-8693(82)90323-4). Try every image element with one lift, using the kernel to process the classes successively in each trial. The number of singleton calls on $m$ indices is at most $m^{C+1}$ since $h^{C}h(m/h)^{C+1}=m^{C+1}$ and the same power is superadditive for intransitive splits. To lift, obtain a witness on each private set for a surviving representative and for its products with the right generators. Take differences to lift the generators and adjoin the independent local kernels. Thus if all the kernels have bounded composition width, so does the whole lifted group.

**The forest and labels.** Construct the hierarchy in [Transport, Sections 1 and 3](../GraphPrimitiveLifting/Transport.md). For each transitive orbit, in its faithful action take the last nonidentity derived term. For a nonsingleton orbit this is abelian. Take its subgroup killed by the least prime dividing its order, a characteristic elementary abelian subgroup. On each of its orbits $B$ the induced group $W$ is regular elementary abelian, giving affine coordinates. The stabilizer of $B$ acts by affine maps with some linear image $J$. Let $S$ be the sum of the minimal nonzero $J$-submodules of $W$. It is nonzero and completely reducible, since each further minimal submodule either lies in the accumulated sum or intersects it trivially. Compute it by taking the invariant span of each nonzero vector and retaining spans minimal under inclusion. All vectors occur explicitly. The $S$-orbits in $B$ are the first blocks above the leaves. The action of a block stabilizer on its children here is $S\rtimes J|_S$, since translations can restore an origin in the block.

Repeat on the induced permutation action on blocks. This at least halves the degree at each step and ends with one root per transitive orbit. Singletons need no internal node. All the partitions and chosen translation subgroups are preserved by conjugating bijections, including when the two forests are constructed independently. The local group on the children of each parent has the form
$$
                         R=V\rtimes J
$$
with the chosen elementary abelian translations $V$ and solvable completely reducible linear part $J$ in coordinates about any origin. These assertions use images of full node stabilizers. All quotient actions above the first step are computed on explicit sets.

Keep the input coset on labels throughout, requiring equal lengths. The roots are the length-one labels. Work down by depth, matching leaf status. At each step tuples of one or two children of a common parent have projected labels, their $A$-orbits. Obtain these as a quotient of a subset of the original labels by projecting tuples of leaves to their ancestors at this step. Impose transport of the relevant subset and of its equal-projection equivalence by string transport, then adjoin the induced action on projected labels. Within a fixed parent these labels coincide with the orbits of its group $R$, since any element carrying a nonempty child tuple there to another in the same parent stabilizes the parent.

Use the local procedure on the parents. A local witness must conjugate the child groups, transport the selected translation groups, and respect the prescribed variable projected labels on their tuples. These conditions hold for all genuine conjugators and are closed under composition and inverse. We prove that the fixed-parent-image test is polynomial and has kernel in $\Gamma_c$.

**A fixed parent image.** For equal characteristic and equal size choose a source origin and try every target origin as its image. In those coordinates the witness must be a linear bijection conjugating $J$ to $J'$, since it conjugates translations. Require the label map to transport the set of projected labels occurring in this parent. Each pair label in the parent specifies a $J$-orbit of vector differences. Mark the labels of nonzero differences whose orbits span irreducible submodules. Identify marked labels with equal spans. Apply string transport to the marks and the equivalence relation on labels. Every irreducible submodule occurs, and the surviving data maps induce bijections of the sets of such submodules.

Apply the local procedure again to these submodule indices, temporarily treating the sets of vectors as disjoint tagged copies. At a prescribed image $U\mapsto U'$ require a linear conjugator of $J|_U$ to $J'|_{U'}$ compatible with all the variable projected labels on tuples in $U$. The groups are solvable irreducible. List **all** such linear conjugator candidates by Lemma 5. For each fixed candidate impose its label images as point conditions on the current data coset. Merge successful joint cosets by the composition rule. Over identity data this local kernel is contained in $M(J|_U)$, since pair labels record the vector orbits. In particular it belongs to $\Gamma_c$ by Lemma 5. The joint action on all tagged copies now has group in $\Gamma_{\max(d,c)}$.

Impose equality of occurrences of the same vector on distinct tagged copies by transporting that equivalence relation. Pass to the union $T$ of the represented vectors, containing zero. To reach $T+T$ impose transport of
$$
                         x+y=z+w\qquad(x,y,z,w\in T)
$$
and adjoin the induced action on pairs modulo equality of sums. This gives the new vector set. It extends the old action because $x=x+0$ and zero maps to zero. Repeat until the full space has been reached. A proper set containing zero which spans the space cannot be closed under addition, so each nonfinal round increases size. Spanning follows from complete reducibility. Check matched sizes and stages, the full addition relation, conjugation of the linear groups, and the label equations on the entire parent. These are polynomial filters using the group procedures above.

Every genuine local witness survives, and the final tests suffice. Project away the private auxiliary data and merge the cosets over target origins. This gives the exact desired joint coset for one prescribed parent image. Its kernel over the old data contains the translations, since they belong to $R$. Its origin stabilizer normalizes $J$, preserves every vector orbit, and preserves each irreducible submodule by the span test. Restriction embeds that stabilizer into the product of the $M(J|_U)$, because the $U$ span. Thus the kernel lies in $\Gamma_c$. This proves the required local bound even after merging over origins.

**Completion.** Lift the surviving family at each depth before continuing. The two local procedures have constant nesting depth, and the levels are processed successively with compressed generators. The total work is polynomial. On the final points impose the original pair and singleton label equations once more, together with conjugation of $A$ onto $A'$ and any extra fixed-arity constraints. In particular requiring global conjugation takes account of all dependencies between the local actions. Projecting to points gives Theorem 1. For identity label data the group throughout belongs to $\Gamma_c$ by the kernel bounds, enlarging $c$ to at least five if needed. This gives Theorem 2 by taking $A'=A$. $\square$

## 4. From bounded splitting to the exact group

For $r\ge1$ write $H^{(r)}$ for the permutations preserving every $H$-orbit on ordered $r$-tuples individually. Say $H$ is $r$-closed if $H=H^{(r)}$. The following result needs no hypothesis on composition factors.

**Lemma 6.** Let $H\le G$ be permutation groups on a nonempty finite set $\Omega$, with $r,b\ge1$. Assume every $G$-orbit on ordered $rb$-tuples is a union of at most $b$ orbits of $H$. Then
$$
                  [G:G\cap H^{(r)}]\le b .
$$
If $H$ is $r$-closed, there exists an ordered $rb$-tuple $\beta$ such that
$$
             G_\beta\ \le\ C=\bigcap_{g\in G}gHg^{-1},
             \qquad [G:C]\le b!.
$$
Here the stabilizer fixes every tuple entry.

**Proof.** Put $K=G\cap H^{(r)}$. For each $\alpha\in\Omega^r$ define the function on left cosets
$$
                \lambda_\alpha(gK)=H\cdot(g^{-1}\alpha).
$$
Right multiplication by $K$ preserves the indicated $H$-orbit. These functions separate cosets. Indeed equality for $gK,hK$ at all $\alpha$ means that $h^{-1}g$ preserves each $H$-orbit on $r$-tuples and hence belongs to $K$.

For any list of at most $b$ such tests the simultaneous values have at most $b$ possibilities. Concatenate the test tuples, padding to length $rb$ if necessary. The $H$-orbit of the inverse translate of the whole tuple determines every entry in the list of values. All inverse translates lie in a single $G$-orbit. If there were more than $b$ cosets, start with no tests and repeatedly separate two cosets currently agreeing. Each test raises the number of distinct lists of values by at least one. After at most $b$ steps there would be more than $b$ lists, a contradiction.

Now suppose $H=K$. The same refinement produces at most $b-1$ tests distinguishing every coset. Concatenate and pad as before to get $\beta$. For any $x\in G_\beta$ and every selected $\alpha$, the values at $xgH$ and $gH$ are identical. Thus $x$ fixes every coset. The kernel on $G/H$ is $C$, giving both assertions. $\square$

**Lemma 7.** Under the $r$-closed hypothesis of Lemma 6, for fixed $r,b$ a polynomial list of subgroups of $H$ containing $C$ **as one of its entries** can be computed from $H$ alone. All entries are normal in $H$ of index at most $b!$.

**Proof.** Try all $\beta\in\Omega^{rb}$ and form $H_\beta$. The desired $C$ is the kernel of the restriction to $H$ of the action on $G/H$, padded with fixed points to degree $b$. This homomorphism kills $H_\beta$ for the tuple of Lemma 6. For a trial tuple greedily generate $H$ over $H_\beta$ by adjoining generators whenever the subgroup strictly increases. At most
$$
                 \log[H:H_\beta]\le rb\log |\Omega|
$$
additions are needed. Assign the identity to generators of $H_\beta$ and try arbitrary elements of $\operatorname{Sym}(b)$ on the added generators. There are polynomially many choices for fixed $r,b$. Form the subgroup of $H\times\operatorname{Sym}(b)$ generated by the prescribed pairs, acting on disjoint domains. It projects onto $H$, so it is the graph of a homomorphism exactly when its order is $|H|$. In that case take the subgroup fixing the second domain pointwise and project to the first. This computes the required kernel. No operations in the unknown group $G$ have been used. $\square$

## 5. Count-free graph applications

Fix a positive integer $b$ and an arity $k$. Fix a polynomial-time isomorphism-invariant coloring of ordered $k$-tuples with common names on different graphs. The **color bound** for a subgroup of the automorphism group means that each color contains at most $b$ of its tuple orbits. The color bound transfers to any positive smaller arity by padding each tuple with repeats of its last entry. A color need not consist of a bounded number of tuples. We may treat empty graphs separately.

**Theorem 8.** Let $r\ge2$ be fixed and $k=rb$. Given a graph $X$ and generators of any solvable $r$-closed subgroup $H\le G=\operatorname{Aut}(X)$ satisfying the color bound, recover the full group $G$ and its order deterministically in polynomial time. For two such inputs one can recover the whole graph comparison coset, including emptiness, even when the supplied subgroups do not correspond. The full groups themselves need not be solvable.

**Proof.** The color bound implies the splitting hypothesis of Lemma 6 by invariance of the colors. Form the list in Lemma 7. For each entry $D$, the group $D$ is solvable and each $H$-orbit on tuples splits into at most $[H:D]\le b!$ of its orbits. This follows by taking coset representatives. Each pair color and each diagonal singleton color thus contains at most $b\cdot b!$ labels of $D$. Apply Theorem 1 to $D$ against itself, imposing adjacency and allowing all permutations of labels preserving color and length. This latter group is a direct product of symmetric groups of bounded degree. Every automorphism normalizing $D$ satisfies these constraints, so the result is exactly $N_G(D)$.

All returned groups lie in $G$ and one equals $G$, namely the answer for $C$. Their generated group is therefore $G$. For comparison one needs an intrinsic solvable subgroup. Find the solvable radical $R$ of $G$, its largest solvable normal subgroup. It contains $C$, whence $[G:R]\le b!$. Here one can use the same list to compute $R$. Take any entry normal in the recovered $G$ with index at most $b!$, which exists by Lemma 6. Form the quotient by coset traversal. Its order is bounded, so enumerate its normal solvable subgroups and take their product. The inverse image is $R$ because the kernel is solvable and solvability is preserved by extensions. This also proves uniqueness of the resulting subgroup.

Use Theorem 1 on the two radicals with adjacency and the color- and length-preserving label correspondences, rejecting different label counts of any color and length. Each color contains at most $b$ full-group orbits and hence at most $b\cdot b!$ radical orbits. The groups of allowed label maps again have bounded composition width. Every graph comparison transports the two radicals and induces one of these label maps. Therefore the result is the exact comparison coset. $\square$

**Theorem 9.** The following are ordinary $\mathsf{UP}$ languages for each of the classes below. They are recognition of the class, isomorphic pairs in the class, and nonisomorphic pairs in the class. On the class, full groups, orders and comparison cosets including empty answers have unambiguous polynomial-time transducers. In particular graph isomorphism on the promise belongs to $\mathsf{UP}\cap\mathsf{coUP}$.

* The full group is solvable and satisfies the color bound for $k=3b$.
* The full group is supersolvable and satisfies the color bound for $k=2b$.
* More generally fix $e\ge1$. The full group has solvable radical of index at most $e$ and satisfies the color bound for $k=3eb$.

The inputs supply no groups, partitions, orders or orbit counts.

**Proof.** First take the solvable and supersolvable cases with $r=3$ and $r=2$ respectively. Guess one canonical table of a subgroup $H$ as in [Primitive Actions, Section 1](../GraphPrimitiveActions/README.md). In brief the table lists the lexicographically least transversal elements for every prefix stabilizer and next-point image, with fixed missing markers. Generate the group, recompute the table exactly by point restrictions and require equality. Thus each group has only one candidate string.

Verify containment in the graph group, the required solvability condition and the color bound. Solvability is tested by the derived series and supersolvability by prime orders of the chief factors. Require $H^{(r)}=H$, checked by the closure algorithms of Ponomarenko and Vasil'ev for [solvable groups in arity three](https://arxiv.org/abs/2304.02817) and [supersolvable groups in arity two](https://arxiv.org/abs/1912.10217). Apply Theorem 8 and require the resulting full group to equal $H$. Any accepted string is thus the true full-group table and the stated class conditions hold. Conversely the full graph group is $r$-closed for every $r\ge2$, because its tuple orbits determine adjacency. Its canonical table passes on every member of the class.

In the last case guess the canonical table of the radical $R$ instead. Require containment, solvability, 3-closedness and at most $eb$ subgroup orbits per color on the specified $3eb$-tuples. Apply Theorem 8 with parameters $3,eb$. Calculate the radical of the recovered full group as in its proof and require equality with the guess. Check the claimed index and the original color bound $b$ for the full group. Again these tests certify soundness and uniqueness without a promise.

For completeness the true radical meets the inflated color bound by its index. Its 3-closure preserves adjacency and hence lies in $G$. It is normal in $G$ since $G$ normalizes $R$ and permutes its triple orbits, and it is solvable by the [3-closure theorem](https://arxiv.org/abs/2012.14166). Consequently $R^{(3)}=R$ by maximality. This proves that the unique true table passes. Perform deterministic comparisons after the two table tests, using Theorem 8. $\square$

The arities here are constants depending on the color and index bounds. There is no assertion that unrestricted graphs admit the requisite coloring with these parameters.

