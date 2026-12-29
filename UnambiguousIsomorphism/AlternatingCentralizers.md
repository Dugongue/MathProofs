# Testing normality of large alternating factors by centralizing all but boundedly many letters

Fix positive integers $d,b$. Let $\Omega$ be a domain of $n$ points with named classes, and let $B$ be the product of the symmetric groups on the classes. Consider $G\le B$. The condition studied here is the existence of a nonempty normal product
$$
P=\prod_{i=1}^r A_{m_i}\ \triangleleft\ G,\qquad
m_i\ge7,\qquad n\le m_i^d,
$$
such that $P$ has at most $b$ orbits within each named class. The number of factors and the number of classes are unrestricted. There is no product-action hypothesis on the points. For instance a symmetric group acting on ordered injective tuples of fixed length satisfies this condition for large letter sets, as do simultaneous actions on many named classes of such tuples.

**Theorem** Suppose membership in $G$ and computation of $G\cap D$ by generators are polynomial time for subgroups $D\le B$ with bounded nonabelian composition factors, the bound depending only on $d,b$. The condition is in UP. On acceptance one obtains exact generators of $G$. For boundedly many classes, membership alone suffices.

Consequently, for graphs with named vertex classes both positive comparison with this condition on the source and negative comparison with the condition on both inputs belong to UP. The same holds for nested sets and tuples on the named classes. In applications to projected actions, the positive statement only requires the specified tests and polynomial-time realizability of a prescribed comparison on the points.

The key issue is testing that a correctly embedded product $P\le G$ is actually normal. A test restricted to the normalizer of the proposed product cannot by itself rule out further symmetries. We show that some such symmetry must centralize the alternating groups left after removing a bounded number of letters.

For the proof, write $\Lambda_i=[m_i]$ for separate letter sets and for $E\subseteq\bigsqcup_i\Lambda_i$ put
$$
P(E)=\prod_i\operatorname{Alt}(\Lambda_i\setminus E),
$$
regarding omitted letters as fixed. The letters need not themselves be points of $\Omega$.

## 1. Two support bounds

All estimates below hold for sufficiently large $n$ depending only on $d$, since the minimum letter count is at least $n^{1/d}$. Bounded $n$ can be included by increasing $c$, because $P$ acts faithfully and its order is at most $n!$.

**Small-index subgroups.** If $L\le P$ has index $n^{O(1)}$, then it contains $P(E)$ for some $|E|=O_d(1)$, allowing dependence on the fixed index exponent. The same conclusion holds for products with an already bounded number of letters removed.

For one factor $A_m$, let $J$ have index $u$ at most $n^e$. For $n$ large this is less than $2^{m/16}$. By the argument of [Section 2 of the nested-object construction](NestedMotion.md), the group contains the alternating group on a single orbit of size $m-h>3m/4$, acting trivially elsewhere, and $h\le\log_2 u$. Indeed failure of a large orbit incurs an exponential binomial index. On the large orbit a transitive imprimitive projection has exponential partition index and a primitive projection missing the alternating group has order $2^{o(m)}$ by [Maróti, Theorem 1.1](https://users.renyi.hu/~maroti/primitive.pdf). The kernel on the remaining letters contains the alternating group on the large orbit by normality and the bound $h!$. For the sharper estimate use
$$
u\ge\binom mh\ge(m/h)^h .
$$
Since $h=O(\log n)$ and $m\ge n^{1/d}$, or differs from such a quantity by a bounded amount, $m/h\ge n^{1/(2d)}$ when $h>0$ and $n$ is sufficiently large. Thus $h\le 2d\log_n u$.

For the product consider the projection to factor $i$ of $L$ intersected with the product of factors $j\ge i$. Also take the analogous projection from the prefix $j\le i$. Each list of projection indices has product $[P:L]$, by the successive kernels. In coordinate $i$ intersect the two large sets of letters just obtained. Lift even permutations on their intersection once through the prefix and once through the suffix. The commutator acts only in that coordinate. Perfectness puts the whole alternating group on the intersection inside $L$. The total number of omitted letters is at most $4d\log_n[P:L]$ before rounding constants. This proves the bound. In particular every point in a polynomial-size action has a bounded support, meaning that $P(E)$ fixes it for some bounded $E$.

**Simple groups containing large alternating groups.** Let $D$ be a nonabelian simple group with a faithful permutation representation of degree at most $n$. Suppose $D$ contains $A_m$ where $m\ge n^{1/d}-O_d(1)$. Then $D$ is alternating on at most $n$ letters.

Take a nontrivial orbit of $D$ and pass to a primitive quotient of this orbit. The resulting action is faithful by simplicity. On the resulting points each stabilizer in $A_m$ contains the alternating group on all but a bounded number of the letters, by the first bound. Thus a uniform three-cycle of $A_m$ fixes any one of these points with probability at least $1-O_d(1/m)$. Some three-cycle therefore fixes more than $5/14$ of this primitive domain. The [primitive fixed-point argument](AlternatingProducts.md), based on [Burness and Guralnick](https://arxiv.org/pdf/2112.03967#page=3), now gives a product of alternating groups as the socle. Simplicity forces a single alternating group $A_q$, acting on subsets, with $q$ at most the degree. Since $q\ge m$ we may use $\operatorname{Aut}(A_q)=S_q$.

## 2. The normality test

We prove a statement independent of the named classes. Let $P$ act faithfully on $\Omega$ with the letter size conditions above. Let $P\le G\le S_\Omega$ and put $H=N_G(P)$. Assume $H/P$ has all nonabelian composition factors of order at most a fixed constant. If $P$ is not normal in $G$, then for a bounded set $E$ of letters,
$$
C_G(P(E))\not\le H.
$$
The bound on $|E|$ is uniform in $n$, depending only on the fixed parameters.

### Removing normal subgroups centralizing the product

Let $R$ be the largest normal subgroup of $G$ centralizing $P$, namely the intersection of the conjugates of $C_G(P)$. It meets $P$ trivially. Pass to $\bar G=G/R$, identifying $P$ with its image. If a lift $g$ of a quotient element centralizes $P(E)$ modulo $R$, it centralizes $P(E)$ exactly, provided $P(E)$ is perfect. Indeed for $x\in P(E)$ the difference $gxg^{-1}x^{-1}$ lies in $R$ and centralizes $R$, by normality of $R$ and $[P,R]=1$. These differences give a homomorphism to $Z(R)$, hence are all trivial. Likewise normalizing $P$ modulo $R$ implies normalizing $P$. In this case use $gxg^{-1}\alpha(x)^{-1}$ with $\alpha$ the induced automorphism of $P$.

Thus $\bar H=H/R=N_{\bar G}(P)$, the group $P$ is still not normal, and $\bar G$ has no nontrivial normal subgroup centralizing $P$. For the last assertion apply the centralization observation to the preimage of any such subgroup, with $E=\varnothing$. All bounded deletions below leave perfect groups for sufficiently large $n$.

The core $P_0$ of $P$ in $\bar G$ is a proper subproduct, since every normal subgroup of $P$ is the product of some of its factors by commutation in individual coordinates. Its centralizer in $\bar G$ contains the nonempty complementary product. Choose a minimal nonidentity normal subgroup $N$ of $\bar G$ inside that centralizer. We have $N\not\le\bar H$. Otherwise $N\cap P$ would be nontrivial, since a trivial intersection would give $[N,P]=1$. It would be a nonempty product of alternating factors. By minimal normality $N$ is a direct power of a simple group, and $N\cap P$ is normal in $N$. Thus the simple type in $N$ would be one of these large alternating groups. No such factor can survive in $\bar H/P$, by the composition factor bound for $H/P$. Hence $N\le P$ and then $N\le P_0$, impossible in the centralizer of $P_0$.

### Nonabelian case

If $N$ is nonabelian take a simple factor $D$ not contained in $\bar H$. The normalizer of $D$ in $P$ has index at most the number of factors in $N$, bounded by $\log_2(n!)$. Thus it contains $P(E_0)$ for a bounded $E_0$ by Section 1. If $P(E_0)$ centralizes $D$ we can use any element of $D\setminus\bar H$.

Otherwise a simple alternating factor of $P(E_0)$ acts faithfully on $D$ by conjugation. As a composition factor of $G$, the group $D$ has a faithful permutation action of degree at most $n$ by [Kantor and Luks, P10(iii)](https://darkwing.uoregon.edu/~kantor/PAPERS/quotient.pdf#page=4). By [Guralnick, Maróti and Pyber, Lemma 7.7](https://www.renyi.hu/~maroti/pyber19.pdf#page=18), $|\operatorname{Out}(D)|\le 3\log_2 n$, so the alternating factor acts by inner automorphisms. In particular $D$ contains an alternating group on at least $n^{1/d}-O_d(1)$ letters. Section 1 gives $D\simeq A_q$ for $q\le n$.

The action of $P(E_0)$ by conjugation on $D$ is now an action on $q$ letters, since $\operatorname{Aut}(A_q)=S_q$ for these large $q$. Some three-cycle in $D$ lies outside $\bar H$, since the cycles generate $D$. Its three letters have bounded supports for $P(E_0)$ by Section 1. Adding those supports to $E_0$ gives the required $E$ in the quotient, and any lift works in $G$.

### Elementary abelian case

Let $N$ be elementary abelian of exponent $p$. Here
$$
N\cap\bar H=C_N(P).
$$
Indeed $N\cap P$ is trivial as an abelian normal subgroup of $P$. Hence elements of $N$ normalizing $P$ centralize it.

We need a nonfixed vector of $N$ fixed by $P(E)$ for a bounded $E$. To use the original action on $\Omega$, let $\widetilde N$ be the preimage of $N$ in $G$ and put $D=[\widetilde N,P]$. This subgroup centralizes $R$ since both $P$ and every conjugate of $P$ centralize $R$. Thus $D\cap R$ is central in $D$ and $D/(D\cap R)$ is abelian. In particular $D$ is nilpotent. Its unique Sylow $p$-subgroup $V$ is $P$-invariant and maps onto $[N,P]$.

The elementary abelian $P$-module
$$
Q=[N,P]/([N,P]\cap C_N(P))
$$
is nonzero. Otherwise for every $u\in N$ the commutators with $P$ are fixed by $P$, so $x\mapsto xux^{-1}u^{-1}$ defines a homomorphism from $P$ to $N$. Perfectness would make $N$ centralize $P$, which has been excluded. Thus we have a nonzero elementary abelian quotient $V\to Q$ respecting the $P$-action.

In the permutation matrices on $\Omega$ over $\mathbb F_p$ put
$$
I=\operatorname{span}\{v-1:v\in V\},\qquad
V_j=\{v\in V:v-1\in I^j\}\quad(j\ge1).
$$
The space $I$ is an algebra by multiplication of differences and is nilpotent by simultaneous unitriangularity of a finite $p$-group in characteristic $p$. Each $V_j$ is a $P$-invariant subgroup and $v\mapsto v-1$ embeds the additive quotient $V_j/V_{j+1}$ equivariantly in $I^j/I^{j+1}$. Let $j$ be last with nonzero image of $V_j$ in $Q$. This image is a nonzero subquotient of the matrix space as a $P$-module.

By Section 1, each matrix unit is fixed under conjugation by some $P(E)$ with $|E|\le a$ for a fixed $a$, using the supports of its two point indices. For any three-cycles $\tau_1,\ldots,\tau_{a+1}$ in individual factors with pairwise disjoint letter supports,
$$
(\tau_1-1)\cdots(\tau_{a+1}-1)=0
$$
as an operator on the matrix space. One cycle misses the support of each matrix unit and all the operators commute. This passes to the indicated subquotient.

Choose a longest list of disjoint three-cycles giving a nonzero vector $w$ by applying the product of differences to some vector of that subquotient, allowing the empty list. Its length is at most $a$. Every three-cycle disjoint from the union $E$ of its supports fixes $w$ by maximality. Hence $P(E)$ fixes $w$ and $|E|\le3a$.

Lift $w$ to $u\in[N,P]$. Its commutators with $P(E)$ are fixed by $P$, so define a homomorphism on $P(E)$ just as before. This is trivial by perfectness. Thus $u$ centralizes $P(E)$ but does not belong to $\bar H$, since $w\ne0$. The first lifting observation returns the required element in $G$. This proves the normality test.

## 3. Small centralizers and the normalizer in the named classes

Return to the named classes and a proposed $P\le G$ with at most $b$ orbits in each class. Assume its simple factors are given with identifications to their letter actions. All group constructions below use [standard permutation group algorithms](https://doi.org/10.1109/SFCS.1980.34).

On each $P$-orbit choose a point $x$ with stabilizer $L$. Let $F$ be a smallest set with $P(F)\le L$, of bounded size by Section 1. Every $g\in L$ preserves $F$ setwise. Indeed $P(F)$ and $P(gF)$ generate $P(F\cap gF)$, since in each coordinate the two large alternating supports overlap in all but boundedly many letters. Alternating groups on such overlapping sets generate the alternating group on their union, by their three-cycles. Minimality gives $F=gF$. The same reasoning proves uniqueness of the smallest support. It can be found by testing bounded sets.

Consequently the orbit is the set of tuples of injections
$$
F\cap\Lambda_i\ \longrightarrow\ \Lambda_i
$$
taken simultaneously over all factors, modulo precomposition by the finite permutation group induced by $L$ on $F$. Indeed every injection extends to an even permutation using two spare letters. Two extensions agreeing on $F$ differ on the right by $P(F)$, and the further identifications are exactly the action of $L$ on $F$. Only factors meeting $F$ act nontrivially on this orbit. This description extends the action to the full product of symmetric groups by postcomposition. All orbit identifications are computable by propagation from $x$ or by using orbit transporters.

For any bounded $E$, the number of $P(E)$-orbits on each named class is bounded in terms of the parameters. In each tuple model one need only record which of its boundedly many positions map to specified letters of $E$ and to which ones. On the remaining positions the alternating groups on the complements act transitively on injections. Passing to a quotient can only decrease the number of orbits.

The centralizer of $P(E)$ on each class has bounded order. An equivariant map is determined by the images of one point per orbit. If such a point has support $F_x$ for $P$, its image must be fixed by $P(E\cup F_x)$. There are boundedly many such points since they are singleton orbits for this last product. This proves the bound. Compute the class centralizer by trying the images of representatives and propagating the maps along generators. Hence $C_B(P(E))$ is an explicit product of groups of bounded order, also when $E$ is empty.

### The quotient of the normalizer

Each named class is acted on nontrivially by only boundedly many simple factors. Record for each factor its letter count and the set of named classes on which it acts nontrivially. No such set is empty by faithfulness, and at most boundedly many factors have the same record. A member of $N_B(P)$ can permute only factors with identical record. Its other action on the simple factors is by letter permutations. Therefore $N_B(P)/P$ has bounded nonabelian composition factors. Indeed the kernel on the factors modulo inner actions is accounted for by $C_B(P)$ and independent outer groups of order two. This supplies the hypothesis of Section 2 for $H=N_G(P)$, since the bounds also hold for subgroups. Here and below one may use the elementary fact that subgroups of products of groups of bounded order have bounded composition factors, by taking successive projection kernels. Extensions by solvable groups preserve a bound on the nonabelian factors.

We need an explicit group $D$ with bounded nonabelian composition factors such that $N_B(P)=PD$. Use the full symmetric extensions on the tuple models to realize one fixed transposition of letters $1,2$ in each factor. They realize independent sign choices. An allowed permutation of factors of equal type means the induced identification by identical letter numbers. Test which such permutations are realizable in $B$. Every permutation actually induced in the normalizer can be realized with these exact identifications, by correcting its internal automorphisms with the full symmetric extensions.

Start with the product of symmetric groups on identical records. For each class, enumerate the boundedly many permutations of its active factors allowed by the current action. For each test whether there is a bijection of that class intertwining the original generators with the specified factor relabeling. One can try images of one representative per orbit and propagate, retaining a realizing bijection on success. The allowed permutations form a subgroup. Restrict the current group by keeping the kernel of its action on those factors and lifts of the allowed elements. These tests are sufficient since class bijections can be chosen independently once the factor permutation is fixed. At the end lift generators by the resulting class tests.

Let $D$ be generated by the corrected lifts, the fixed letter transpositions and $C_B(P)$. Its image on $P$ lies in the signed permutations of factors with these fixed letter identifications. Thus $D$ has bounded nonabelian composition factors. The construction covers all normalizer maps modulo $P$. Since $P\le G$, we obtain
$$
N_G(P)=P(G\cap D).
$$
The bounds and procedures in this section require no enumeration of the large alternating groups.

## 4. The unambiguous computation

The qualifying product, if it exists, is unique for sufficiently large $n$. If $P,Q$ are two, then $P/(P\cap Q)$ embeds in $G/Q$, whose nonabelian composition factors are bounded by Section 3 using $Q$. A nontrivial quotient of $P$ contains a large alternating factor, impossible. Interchanging $P,Q$ proves equality.

Guess the individual simple factors in the unique stabilizer-table representation, sorting the tables in fixed order. In the pointwise stabilizer of each successive prefix in the input point order, the table lists the possible next images and the least permutation giving each one. These generate, and rebuilding the table from the generated group by greedy pointwise minimization in cosets verifies its unique encoding. Require pairwise commutation and the product order, checked by permutation group operations. There are polynomially many factors since their orders multiply to at most $n!$.

For each factor also guess its letter count $m$ and a map of the listed generators to permutations of $[m]$. Verify an isomorphism to $A_m$ by using the joint permutation group, checking both projection orders and the order of the joint group. Make the letter naming unique by pulling back all $m$ point stabilizers of the letter action, computing their canonical tables on $\Omega$, and requiring them to be in increasing order. They are distinct and every automorphism of $A_m$ is induced by a letter permutation in this range. Thus the sorted map is unique. The simple direct factors of the abstract product are themselves intrinsic as the minimal normal subgroups of that product. Use fixed encodings throughout.

Check $P\le G$ by generator membership, the letter bounds and the orbit bound in every class. For each bounded set $E$ of Section 2 compute $G\cap C_B(P(E))$ by the assumed procedure. Require that all its generators normalize $P$. These are polynomially many tests since $\sum_i m_i$ is polynomial, by the order bound and faithfulness. Sections 2–3 force normality, and every normal product passes. Recover $G$ by the last formula of Section 3. For the bounded initial degrees omitted in the estimates one can decide the condition and find $G$ by exhaustive enumeration without guesses.

When the number of named classes is bounded, all the centralizers used have bounded order. The number of factors is bounded as well by the bound on active factors in one class. Consequently $D$ itself has bounded order. In this case only membership is needed, by enumerating the tested groups.

For a positive comparison, impose the source condition and guess a realizable bijection of points, requiring that it be least under right composition by the recovered group. The possible bijections form one such coset, so there is a unique accepting word.

## 5. Comparison in both directions

For graphs and nested objects the bounded composition factor intersection procedures are available by [Luks](https://doi.org/10.1016/0022-0000(82)90009-5) and by the [nested hypergraph reduction](SylowIntersections.md) using [Neuen, Theorem 1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol168-icalp2020/LIPIcs.ICALP.2020.88/LIPIcs.ICALP.2020.88.pdf#page=3). These procedures also give transport in a prescribed coset. One can pull the target back by a representative, then stabilize the pair on two disjoint copies using the product group and a swapping generator. Use a set of two tagged copies for a nested object, with one marker per copy, interchanged by the swap. A swapping element of the stabilizer exists precisely for a successful comparison, and the bounded composition factor property is preserved.

Suppose now that the condition is imposed on both inputs, and recover $P$ and $Q$ respectively. Every comparison conjugates $P$ to $Q$ by uniqueness. We show how to find one class-preserving conjugator $u$ of the products, if any, without requiring preservation of the objects yet.

Match factor records from Section 3. For each record there are boundedly many factors. Start with all bijections respecting the records, a coset of the product of the within-record groups. Impose the class tests of Section 3 in order. At a class, the bounded list of induced factor bijections can be tested by propagation for an intertwining bijection between the two copies of the class. The successes, if any, form a coset since one successful intertwiner identifies the two actions. Keep a successful lift and restrict the homogeneous group by the corresponding kernel and lifts as before. The exact letter identifications suffice because any actual conjugator can be corrected by a full symmetric extension on the target. At the end one surviving factor bijection and independent class maps give $u$. If none exists there is no comparison.

The full set of class-preserving conjugators is $uN_B(P)=uDP$. Since $P$ fixes the source object, testing comparisons just in $uD$ suffices. This last transport is deterministic polynomial time by the cited procedures. This proves the two-sided assertion, using a direct deterministic comparison for bounded initial degrees.

The argument does not give a bounded support theorem for general small simple factors or a bounded centralizer when the number of orbits in a single class is unrestricted. In particular it does not settle unambiguous comparison on general graphs.
