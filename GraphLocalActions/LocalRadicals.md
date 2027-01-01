# Unambiguous comparison with primitive local radicals

Let $X$ be a graph or an explicit fixed-arity relation table on the leaves of a rooted tree. Use the tree convention of [Verification](Verification.md). For each internal node $v$, let $L_v$ be the permutation group on the children induced by the **full** node stabilizer in $\operatorname{Aut}(X)$, and let $R_v$ be the solvable radical of $L_v$, its largest solvable normal subgroup.

**Theorem 1.** Suppose $R_v$ acts primitively at every internal node. Then full group recovery has exactly one successful polynomial-time transcript, and comparison is in promise $\mathsf{UP}\cap\mathsf{coUP}$ with the entire comparison coset available unambiguously. No group orders are supplied. There is no bound on local Sylow loss, depth, width, dimension or the number of summands in a permuted direct sum.

The star gives the case of a primitive solvable radical of the full automorphism group. The local groups may be nonsolvable. In a deeper tree the hypothesis concerns the radical of each induced action, which need not be the image of the global radical.

## 1. A cyclic normal subgroup in the linearly primitive case

All logarithms are binary. For $v\ge 1$ put $f(v)=v^{\lceil\log v\rceil}$, an upper bound on the order of the automorphism group of a group of order $v$ by the generator bound. Put
$$
 w=e^2 f(e^2),\qquad q_*(e)=e^2 w f(w).
$$

**Lemma 2.** Let $K\le\mathrm{GL}_e(p)$ be linearly primitive and let $B\triangleleft K$ be solvable and irreducible. There is a solvable normal subgroup $D$ of $K$ containing $B$ and a cyclic $K$-normal subgroup $U\le D$ of order at most $p^e-1$ such that
$$
                  [K:U]\le q_*(e)=2^{O(\log^4(e+2))}.
$$
The action on $U$ is by field automorphisms of a field of degree at most $e$ over $\mathbb F_p$.

**Proof.** Set $D=B C_K(B)$. The centralizer of $B$ in the full linear group is cyclic by Schur's lemma and the finite division ring theorem. Thus $D$ is solvable and normal in $K$, and $C_K(D)\le D$. Take $U$ maximal by inclusion among abelian subgroups of $D$ normal in $K$. Restriction to $U$ is homogeneous by linear primitivity, as in [Envelopes, Section 3](Envelopes.md). Hence $\mathbb F_p[U]$ in the endomorphism algebra is a field of degree at most $e$, and $K$ acts on this field by Frobenius powers. Write
$$
                 L=C_K(U),\qquad X=D\cap L.
$$
Then $K/L$ is cyclic of order at most $e$, $U\le Z(X)$, and $Z(X)=U$ by maximality.

**Bounding $X/U$.** Start with $F=U$. While $C_X(F)>U$, take a minimal nontrivial normal subgroup of $K/U$ contained in $C_X(F)/U$ and denote its preimage by $E$. The quotient $E/U$ is elementary abelian since it is solvable and minimal normal. Also $Z(E)=U$ since it contains $U$, is abelian normal in $K$ and lies in $D$. Replace $F$ by $FE$. Inductively $F$ is normal in $K$, $[F,F]\le U$, and $Z(F)=U$. Indeed the factors commute and the center is abelian normal in $K$ containing $U$. At each step $E\cap F=U$ by the center condition. The process stops with $C_X(F)=U$.

View $F$ as matrices over the field $\mathbb F_p[U]$ since $F$ centralizes this field. Representatives of distinct cosets in $F/U$ are simultaneous eigenvectors for conjugation by $F$ on the matrix space. Their eigenvalues are the scalar commutators. Two representatives have identical eigenvalues for all conjugations only if their quotient lies in $Z(F)=U$. Simultaneous eigenvectors with distinct eigenvalue functions are independent, as one sees by applying an operator minus one of its eigenvalues to a shortest dependence. Therefore
$$
                        |F/U|\le e^2.
$$
The image of $X$ on $F/U$ has order at most $f(e^2)$. The kernel fixes $U$ pointwise, and its action on $F$ is specified by homomorphisms $F/U\to U$ measuring the central offsets. Indeed an automorphism trivial on the quotient and on $U$ sends each $h$ to $z(h)h$ for such a homomorphism $z$. There are at most $|F/U|$ choices by cyclicity of $U$ and abelianization. As $C_X(F)=U$, this proves $|X/U|\le w$.

**Bounding the remaining centralizer.** The same argument on $X/U$ gives
$$
              [L:C_L(X)]\le f(w)w.
$$
Here $X/U$ need not be abelian, but the offset homomorphisms still factor through its abelianization.

Put $Y=C_L(X)$. The quotient $D/X$ is cyclic of order $m\le e$, as it embeds in $K/L$. Choose $y\in D$ lifting a generator, taking $y=1$ for the trivial quotient. For $c\in Y$ set
$$
                  \delta(c)=cyc^{-1}y^{-1}.
$$
It lies in $X$ since $D$ is normal and $K/L$ abelian. It centralizes $X$ since $c$ centralizes $X$ and $y$ normalizes $X$. Thus $\delta(c)\in U$. The map is a homomorphism because $Y$ fixes $U$ pointwise. Its kernel centralizes $D=\langle X,y\rangle$, hence lies in $D$ and therefore in $Z(D)\le U$. The last inclusion follows since $U Z(D)$ is abelian normal in $K$ inside $D$.

Write $U$ additively and let $\sigma$ be conjugation by $y$ on $U$. Then $\delta(U)=(1-\sigma)U$. Since $y^m\in X$, each $u=\delta(c)$ satisfies
$$
                 (1+\sigma+\cdots+\sigma^{m-1})u=0
$$
by conjugating $y^m$ with $c$. Modulo $(1-\sigma)U$ this gives $mu=0$. Therefore $\delta(Y)/\delta(U)$ is cyclic of order at most $m$. As $U\le Y$ and the kernel lies in $U$, this proves $[Y:U]\le e$. Multiplication of the three indices gives the claimed bound. $\square$

## 2. A cover given only a soluble irreducible subgroup

**Lemma 3.** Given an irreducible solvable $A\le\mathrm{GL}_d(p)$ one can produce in $p^{O(d)}$ time a list of groups of order $p^{O(d)}$ such that any $K\ge A$ with an irreducible solvable normal subgroup $B$ lies in one listed group. The group $K$ need not be solvable.

**Primitive linear case.** First assume $K$ linearly primitive. In Lemma 2 the group $D A$ is solvable since $D$ is solvable normal. It contains $U$, is irreducible and has quotient by $U$ of order at most $q_*(d)$. Use the model enumeration in [Envelopes, Section 3](Envelopes.md) with the bound on the quotient replaced by $q_*(d)$. Keep all faithful irreducible models of dimension $d$. That enumeration only needs the cyclic kernel, the Frobenius action and a solvable quotient of the stated size. All factors $2^{\operatorname{polylog}(d+2)}$ are still $p^{O(d)}$. Use the placements of Section 4 there with input $A$. One placed model equals $DA$ in the input coordinates.

List all subgroups of each placed model $M$. Here are details of the time bound. For a subgroup try its intersection $I$ with the cyclic kernel and its image $P$ in the small quotient. There are at most $p^d$ cyclic subgroup choices and $2^{O(\log^2(q_*(d)+2))}$ image choices by generator enumeration. In the preimage of $P$ modulo $I$, the subgroup modulo $I$ is the image of a homomorphic section over $P$ with cyclic kernel of the ambient projection $U/I$. Conversely each such section gives a subgroup by taking the preimage of its image. Solve the offset congruences of Envelopes, Section 4. The action on $U/I$ is cyclic, so differences of solutions restrict to ordinary homomorphisms on the action kernel, and one additional value suffices. Hence at most $|P|\,|U/I|$ solutions occur. This enumerates all subgroups in $p^{O(d)}$ time.

Retain irreducible solvable subgroups and take their full linear normalizers by [Envelopes, Section 6](Envelopes.md). Irreducibility can be tested by taking the span of the orbit of each nonzero vector. The lists include the normalizer of $B\le DA$, which contains $K$. Both this case and the subsequent one are run without prior knowledge of which applies.

**A permutation action on $t$ summands.** We record a strengthening of [Envelopes, Section 2](Envelopes.md). Given a transitive solvable group $T$ on $t$ points, the same $2^{O(t)}$ affine tree cover there works for **every** overgroup $S$ having a transitive solvable normal subgroup $P$. Take a maximal $S$-invariant chain. At each node the local $S$ action is primitive. The image of the node stabilizer in $P$ is normal in it and transitive on the children by transitivity of $P$ on points. A minimal nontrivial normal subgroup of the local $S$ action contained in this image is elementary abelian by solvability, and regular by primitivity. Hence the local $S$ action is affine. This is precisely the property used for the cover by full affine tree groups. All chains and coordinate choices are still enumerated using $T$, which lies in $S$ even though it need not lie in $P$.

**General linear case.** Take a finest $K$-permuted direct sum. It occurs in the enumeration of $A$ systems in [Envelopes, Section 5](Envelopes.md). All three groups $A,B,K$ act transitively on its $t$ summands by irreducibility. Their respective stabilizers induce irreducible actions $A_1,B_1,K_1$ on one summand of dimension $e=d/t$, with $B_1$ solvable normal in $K_1$. Fineness makes $K_1$ linearly primitive. Apply the first part of this proof to $A_1$. On the summand set apply the preceding permutation cover to the image of $A$, since the image of $B$ is transitive solvable normal in the image of $K$.

Use transports in $A$ to identify the summands. Extend independent copies of one local trial by a single top trial permuting them. Some selection contains $K$. The order of each group so obtained is at most $(p^{O(e)})^t 2^{O(t)}=p^{O(d)}$, and the number of choices and running time are also $p^{O(d)}$. This proves Lemma 3.

## 3. Verification and comparison

Remove unary levels. Transitivity of every full local action implies transitivity at each depth by induction from the root. All leaves have the same depth and the branching numbers $b_i$ along a path multiply to $n$.

Guess the canonical table of $H\le G=\operatorname{Aut}(X)$ as in [Verification, Section 1](Verification.md), require transitivity on leaves, and choose one representative node per depth deterministically. At each representative guess one canonical table of a **primitive solvable** subgroup $J_i$ of the induced $H$-stabilizer. No maximality witness or decomposition is guessed.

Write $L_i$ for the full local action and $R_i$ for its radical. Since $J_i\le L_i$, the group $R_i J_i$ is solvable by normality. Both primitive subgroups have the same translations by [Envelopes, Section 1](Envelopes.md). Their common translation group is normalized by $L_i$ since it is characteristic in $R_i$. Choose affine coordinates from $J_i$. The linear point stabilizer $K$ of $L_i$ contains the irreducible solvable point stabilizer $A$ of $J_i$ and has the irreducible solvable point stabilizer $B$ of $R_i$ as a normal subgroup. Thus Lemma 3 applied to $A$ gives a cover containing $K$ in one group. Extend each group by all translations to cover $L_i$.

Choose one such group per depth and copy it via fixed $H$ transports. Intersect each resulting tree group with the given relations by [Verification, Section 1](Verification.md). The number of selections and the product of the local orders along a path are each at most $\prod_i b_i^{O(1)}=n^{O(1)}$. Require every returned group to lie in $H$. One trial contains $G$ before intersection, so $H=G$.

For uniqueness explicitly enumerate the now recovered local groups and require each guessed $J_i$ to be the radical of its local group. Cap the enumeration by the largest order of a returned local group, rejecting an empty list or overflow. The radical consists exactly of elements whose normal closure is solvable. Thus this test is deterministic and polynomial. Conversely the full table and the actual radicals pass. The order and generators of $G$ follow from the table.

For two inputs recover both tables and the representative radicals. Every comparison conjugates full local groups and hence their radicals. At each depth list all conjugating bijections of the two representative radicals by [Envelopes, Theorem 1](Envelopes.md). This list, when nonempty, is one coset of the source radical's normalizer. Use that coset independently at every node of this depth in transported coordinates. It includes every actual comparison because the transports are full group elements. Its local source group has polynomial order. The tuple procedure of [Verification, Section 1](Verification.md) now returns the full comparison coset without further guesses. This proves Theorem 1. $\square$

## 4. Transitive radicals of restricted degree

**Corollary 4.** Suppose the full automorphism group has transitive solvable radical, and $\sum_p v_p(n)^3\log_2 p\le C\log_2(n+1)$. Without a supplied tree or order we have the same unambiguous recovery and comparison conclusions. The full group need not be solvable.

**Proof.** For the true group $G$ every maximal chain of invariant partitions has affine local actions by the permutation argument of Lemma 3. Its number of invariant chains is polynomial, since these are also chains for the transitive solvable radical and [the chain count](../GraphActionsBeyondPrimitivity/Affine.md) gives $n^4\prod_p p^{v_p(n)^2}$. Guess just the transitive subgroup table $H\le G$. Enumerate all its invariant chains by pair closure and inclusion, rejecting above this cap on chains or partitions. For each prime-power-width chain run the coordinate trials of [Envelopes, Section 2](Envelopes.md) with the induced $H$ actions. In this application use [Kantor's algorithm](https://www.sciencedirect.com/science/article/pii/0022000085900522) to get Sylow subgroups on generators, without enumerating $H$. Only transitivity is required for the propagation. Even if $H$ is nonsolvable, a maximal true chain is $H$-invariant and some affine tree trial on it contains $G$.

The trial count is at most $\prod_i p_i^{O(d_i^3)}$ for widths $p_i^{d_i}$, and the product of local orders at most $\prod_i p_i^{O(d_i^2)}$. Both are polynomial by the degree hypothesis. Require containment in $H$ of the table-preserving group of every trial, computed by the tuple procedure. This forces $H=G$ and the true table passes. For comparison try matched chains and coordinates on both sides with all local affine maps. On a true maximal chain the regular elementary abelian normal subgroup at each primitive node is unique, since its centralizer is itself, and so is carried to its counterpart by any comparison. Thus the affine trials suffice for both answers. $\square$

This gives unambiguous comparison in a smaller arithmetic range than the [square-sum promise FewP theorem](Radical.md) for transitive radicals. For **primitive** radicals Theorem 1 above improves that chapter's FewP conclusion to unambiguous comparison with no numerical condition.

## 5. Example with a nonsolvable quotient

Take $a\ge3$, $d=2^a$, and an odd prime $p\ge5$. Use points of $\mathbb F_p^d$, with coordinate positions indexed by $\mathbb F_2^a$. Give two named symmetric binary relations. The first joins points differing by $1$ or $-1$ in a single coordinate and equal elsewhere. The second joins points whose set of differing coordinates is an affine two-dimensional plane in $\mathbb F_2^a$.

The automorphisms of the first relation are independent dihedral actions on the $p$-cycles extended by permutations of positions. Indeed every simple four-cycle uses exactly two directions with opposite edges parallel, by summing the four signed unit steps and using $p\ge5$. At a vertex the only pairs of distinct incident edges not in a square are opposite directions of the same coordinate. The equivalence on edges generated by such pairs and opposite sides of squares gives precisely the coordinate directions, since one can move an edge along its own line and across all other directions. After undoing the coordinate permutation, each output coordinate therefore depends only on its own input coordinate and preserves the cycle.

The second relation restricts the coordinate permutations to the affine group on $\mathbb F_2^a$. Indeed every triple of distinct positions completes uniquely to a plane by adjoining its sum. Preserving planes and fixing zero therefore forces additivity, and translations preserve planes. Thus the full group is
$$
          D_{2p}^{\,d}\rtimes\operatorname{AGL}_a(2)
$$
where $D_{2p}$ has order $2p$. Its quotient by the independent dihedral groups and the coordinate translations is $\mathrm{GL}_a(2)$, nonabelian simple for $a\ge3$ by simplicity of the projective special linear groups (over this field all determinants are one and the scalar center is trivial). The kernel is solvable, hence is exactly the radical.

This radical acts primitively on the original points. It contains translations of $\mathbb F_p^d$ and its point stabilizer contains all independent sign changes and a transitive group of coordinate permutations. An invariant subspace is a sum of coordinate lines by subtracting sign changes, and transitivity gives irreducibility. The coordinate lines are permuted by its linear stabilizer, giving $d$ summands with $d$ unbounded. Theorem 1 applies to the star on this table. For fixed $p$ and increasing $a$ even the square-sum condition fails, since $v_p(n)=d$. This illustrates the structural hypothesis, without a claim that comparison of these examples is difficult.

## 6. Named classes in simple graphs

**Corollary 5.** For simple graphs with arbitrarily many named vertex classes, suppose the radical of the group induced by the full automorphism group on each nonsingleton class acts primitively there. The conclusions of Theorem 1 still hold.

**Proof.** Require the proposed table to be transitive on each named class and guess the primitive solvable local subgroups there as in Section 3. That section provides, separately on each class, a polynomial list of groups of polynomial order covering the full induced group. Retain the identity alone on singleton classes.

Use the auxiliary graph of nonconstant adjacency matrices between classes from [Verification, Section 2](Verification.md). Each class action is primitive since it contains a primitive subgroup. Therefore every link has distinct rows and distinct columns. For one class per component, propagate every listed permutation uniquely across all links, keeping only genuine component automorphisms. Extend by the identity on the other components and require membership in the proposed table. This forces equality with the full group since the components are independent. Check uniqueness of the local guesses by recovering each class radical as in Section 3, using the same order caps there.

For comparison match class sizes, links and constant matrices. Use the radical conjugator lists on one class per component, propagating and checking as before. This obtains the answer on every component and therefore on the full graph without multiplying the list lengths. $\square$
