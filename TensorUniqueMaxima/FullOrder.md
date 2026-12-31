# A unique record at the full order

**Theorem.** In the model of [Maximum](Maximum.md) there is a polynomial-time verifier of source records with these properties.

1. Every record reports a positive divisor of the stabilizer order $h$.
2. **Exactly one record reports $h$.** In particular the integer $\lfloor\log_2 m\rfloor$ for reported order $m$ is a sufficient score. It ranges from zero through the floor of the log of the ambient order.
3. For that record there is exactly one attached comparison certificate for each equivalent target. No record admits such a certificate for an inequivalent target.

This is stronger than uniqueness after auxiliary priorities. In particular a correct claimed order now allows a single unique verification without knowing the other structural parameters. We use the construction, notation and external inputs of Maximum, including its [frame theorem](Frames.md).

## 1. Make the choice of component encoding intrinsic

Use one name per isomorphism type of nonabelian simple group, as in the classification. Use the standard identifications in Conway, Curtis, Norton, Parker and Wilson, *Atlas of Finite Groups*, introductory material, and the simple group and automorphism theorems used in [PW Sections 12–13](https://hexagonmath.org/pdf/2612.11552v1#page=31). In particular use $C_r$ in place of $B_r$ in characteristic two, a single name in rank two for the common $B_2,C_2$ type, and the usual identifications in low ranks. Put sporadic types, the Tits group and the finite exceptional coincidences and multiplier exceptions on a fixed finite table. Give isomorphic types a single name also on this table. The $B_r,C_r$ families in odd characteristic and rank at least three must **not** be identified by order.

Use frames for every remaining Lie type in the tensor characteristic. For each other type use a single prescribed nonempty automorphism-invariant set $X$ in the standard simple group $S$, omitting the identity. We explain explicitly why the short procedure can require this particular set, with a polynomial verification and one certificate for an embedded component.

* On fixed types use all nonidentity elements. On the remaining alternating groups use all three-cycles with their usual permutation model. Their automorphisms are induced by the symmetric group. There are polynomially many letters by the disjoint odd-cycle subgroup bound of PW Section 12.
* In Lie type over a different characteristic, the estimates of PW Section 12 give $Q^r\le (n+1)^{O(1)}$ up to an absolute constant, for field parameter $Q$ and rank $r$. Impose these polynomial bounds on submitted names, and check the characteristic and prime power. In bounded rank the whole simple group has polynomial size. In higher classical ranks take the automorphism orbit of the image of a fixed noncentral elementary addition in the special linear block from PW Section 12. For example use the first off-diagonal addition on a maximal totally singular coordinate space and its inverse transpose on the partner, or a single addition in linear type. In unitary type one uses the conjugate inverse transpose. These blocks occur in the derived classical groups, since the special linear block is perfect in the ranks used. The difference from identity on the natural space has rank at most two, so its conjugacy class has size $Q^{O(r)}$ by factoring such differences through a space of dimension two over at most the quadratic extension. Passing to the quotient does not increase this. The outer index is polynomial by PW Section 13.5. Thus the whole automorphism orbit has polynomial size.

For the last construction one can equivalently use the commutator of the additions on indices $(1,2)$ and $(2,3)$ in the indicated block. This gives the $(1,3)$ addition. Use the standard split or hyperbolic coordinates and fixed field bases. To spell out access to the element, in high classical ranks one may specify it by its projective matrix. The natural projective action on the simple quotient is faithful as in [Classical](Classical.md), regardless of the characteristic of the tensor. Guess the unique simple group coordinates of PW Section 13 and check this projective matrix using the root word. In bounded rank use all nonidentity elements, obtained by a traversal with the standard generators. On either list multiplication, equality and action by standard generators and outer representatives are available from PW Sections 13.2–13.5 in the **model's** characteristic. Close the initial element under those permutations when using an orbit. All operations have fixed ordering and unique transcripts. These choices are part of the model, independent of the unknown identification with the embedded simple quotient. A polynomial cap on the list and on the work enforces the time bound on arbitrary strings.

Represent $S$ on $X$ by conjugation. This is faithful since $X$ generates by simplicity. The permutations from the automorphisms on $X$ are equally faithful, and we have their generators. In the short test of Maximum use the proposed sorted commutator set and its permutation image $\Sigma$. Supply an isomorphism from the indicated model $S$ to $\Sigma$ by the ordered images of all members of $X$. Check generation and membership. On disjoint sets form the group generated by the pairs of corresponding elements and require its order to equal both group orders. Both projections are onto, hence isomorphisms, so this tests exactly a marked isomorphism. All groups in this test are permutation groups of polynomial degree.

Require the tuple of images in $\Sigma$ to be the least reordering under $\operatorname{Aut}(S)$ on $X$. Entries are distinct, so this uses polynomial-time permutation sifting and point stabilizers. The possible isomorphisms differ exactly by precomposition by these automorphisms. Require the commutator set to be exactly the one from these images by the lift and recomputation test of Maximum. Its intrinsic value is independent of the isomorphism by invariance of $X$ and independence of central lifts. Thus both the set and the isomorphism certificate are unique. The marking is used only for verification. When testing transport we use the sets and the component, without imposing preservation of the least marking. Any automorphism transports the prescribed sets. This replaces the two final priorities of Maximum.

## 2. What equality of orders forces

Retain all the containment and order checks of Maximum. Write $P,Y,D,K,\rho,\Pi,\Lambda$ as there. Consider **any** record with $m=h$. The chain of divisibilities forces the flag stabilizer to contain $H$, the normalizer to be the entire graded group $G_0=H/P$, and
$$
 \Pi=\rho(G_0),\qquad \rho^{-1}(\Lambda)=KYD.
 \tag{1}
$$
Here $P$ is normal, $Y$ and $K$ are normal in $G_0$, and so is $D$, since it is defined by primes in the intersection with the normalized algebra. Write $F_0=YD$. We do not yet identify this group with the Fitting subgroup.

Every normal prime-power subgroup $R$ of $G_0$ centralizes $K$. Indeed $[R,K]\le R\cap K$ and the latter projects trivially into the product of nonabelian simple groups $K/Z(K)$ by normality. Thus $R$ acts trivially on that quotient and therefore on the perfect group $K$. Also
$$
 C_{G_0}(K)\cap KYD=YD
 \tag{2}
$$
by the center condition. These two observations will remove the remaining priorities.

Take first $R=O_p(G_0)$. It centralizes the normal $p'$-group $F_0$, hence fixes all labels including algebra embeddings. By (1) and (2) it lies in $F_0$ and is trivial. Thus $P=O_p(H)$ and $G_0=G$. For a prime $\ell>n$ different from $p$, take $R=O_\ell(G)$. This centralizes $Y$ and all parts of $D$ except possibly its $\ell$-part. That part lies in $R$, which is abelian by the large-prime degree bound of PW Section 9. Again $R$ fixes all labels, and (1)–(2) put it in $YD$. Thus $D$ already accounts for all large primes.

## 3. A permutation test for each small normal prime subgroup

For each prime $\ell\le n$ different from $p$ let $W_\ell$ be the pointwise stabilizer in $\Pi$ of **all labels except** those for $Q_\ell$. Even for a trivial slot keep the convention that the slots have separate types. The fixed set is invariant as a set, so $W_\ell$ is normal. Add the following verification to every record,
$$
 O_\ell(W_\ell)=\rho(Q_\ell).
 \tag{3}
$$
This is a polynomial-time test by [Kantor and Luks, Sections 8–9](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=7) on permutation groups. No matrix group normal core computation is assumed.

We prove that on any full-order record **before** this check,
$$
 O_\ell(W_\ell)=\rho(O_\ell(G)).
 \tag{4}
$$
One inclusion follows since $O_\ell(G)$ centralizes $K$, all other $Q_j$ and $D$. In particular it centralizes $A_0=k[D]$. Its image is normal in $\Pi$.

For the reverse inclusion put $W=O_\ell(W_\ell)$ and
$$
 L=C_G(K)\cap \rho^{-1}(W).
$$
This group is normal in $G$ since $W$ is characteristic in $W_\ell$. It maps onto $W$. Indeed any lift fixes the short generator labels and acts by inner automorphisms on the framed components. Remove those inner actions by their own component elements, which act trivially on every label. This uses precisely the inner-orbit labels of Maximum.

The kernel on $L$ lies in $YD$ by (1)–(2). Let $S$ be a Sylow $\ell$-subgroup of $L$. Its image is all of $W$. It centralizes $D$ by the fixed embeddings. On every $Q_j$ for $j\ne\ell$, the pointwise fixer of its labels acts through a $j$-group by Maximum Section 3, so $S$ centralizes $Q_j$ as well. Inside the nilpotent kernel take its characteristic Hall $\ell'$-subgroup $J$. It is contained in the product of these other groups and $D$. Hence $L=JS$ by counting orders and $[J,S]=1$. It follows that $S$ is the unique Sylow $\ell$-subgroup of $L$, normal in $G$. This proves (4).

Finally the kernel on $O_\ell(G)$ is contained in $Q_\ell$ by (1)–(2). Therefore (3) holds exactly when $Q_\ell=O_\ell(G)$. All the new tests pass on the intrinsic record, and every full-order record passing them has $YD=F(G)$.

## 4. No missing components

As in Maximum, the image of $K$ in $T=C_G(F)/Z(F)$ is a product of some factors of the socle. If a factor is missing, take the derived group of its inverse image in $C_G(F)$. This perfect group projects onto the missing factor. It centralizes $K$ since the images commute and the cross commutators are central. Hence it fixes all labels. By (1)–(2) it lies in $YD=F$, a contradiction. Thus the socle is full, and taking the derived group of its preimage forces $K=K_*$. The individual components are similarly determined.

The refinements are now forced by the radical test on the coarse action. Section 1 fixes the component encodings, so the full record is unique by the selection lemma of Maximum. Existence follows by taking the intrinsic data with the prescribed component encodings. On other records we have only restricted the proposals for the order-divisibility proof. For the modified short lists that proof uses just generation, centrality of the lifting kernel and the tests of the lists and commutators. The comparison argument of Maximum is unchanged. This proves the theorem. $\square$

**Consequence.** With an exact source order, even a source with arbitrary large nonsolvable stabilizer has a total unambiguous source construction and an unambiguous positive comparison. In fact it suffices to know the integer part of its binary log, or any interval containing the order whose positive upper to lower ratio is strictly less than two. Require the reported divisor to lie in that interval. There is no assumption that the order can be obtained unambiguously on unrestricted inputs.
