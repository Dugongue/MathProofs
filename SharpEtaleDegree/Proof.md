# The sharp degree for finite étale rigidity in the stack ring and dimension completion

**Theorem.** Let $k$ be a field of characteristic zero. Finite étale $k$-schemes of degree at most $23$ are isomorphic if their classes agree in either the Grothendieck ring of stacks with affine stabilizers or the dimension completion of $K_0(\mathrm{Var}_k)[\mathbb L^{-1}]$. Here $\mathbb L$ denotes the affine line. The assertion holds also after rationalizing either target, after rationalizing before dimension completion, and after extending scalars from $\mathbb Z[\mathbb L]$ to $\mathbb Q(\mathbb L)$.

The bound is sharp in all these targets. Over $\mathbb Q$ there are two nonisomorphic degree-$24$ finite étale schemes with identical classes in all of them. They may be chosen locally isomorphic everywhere.

This also gives rigidity for $\mathbb L$-equivalence through degree $23$, extending the degree range in [Lin, Shinder and Zimmermann, Corollary 2.13](https://content.algebraicgeometry.nl/2023-6/2023-6-024.pdf#page=10). We do not deduce $\mathbb L$-equivalence of the examples at degree $24$. The examples are disconnected.

The finite group statement is independent of geometry. For arbitrary finite group actions, $24$ is the least common size of nonisomorphic finite sets with isomorphic integral permutation lattices. The same minimum holds if one merely requires an isomorphism of the permutation modules over $\mathbb F_p$ for every prime $p$. In degree $24$, every discrepancy between such sets has the same restriction to a minimal distinguishing subgroup of the faithful joint action, as made precise in Section 5.

## 1. Reduction to one differing mark

For a finite group $G$ let $m_H(X)=|X^H|$ be the mark at $H\le G$. All marks determine the set up to isomorphism by descending through stabilizer orders. Say a group is hypoelementary if for some prime $p$ it has a normal $p$-subgroup with cyclic quotient of order prime to $p$. Equivalently it has a normal Sylow subgroup with cyclic quotient. A normal $p$-subgroup with any cyclic quotient suffices, by taking the preimage of the Sylow $p$-subgroup of that quotient.

For a common finite Galois splitting extension, equality in any target of the theorem implies agreement of the marks on all hypoelementary subgroups. For the integral targets and their rationalizations use [Finite étale classes, Section 1](../EtaleNilradical/Proof.md). The same graded split cohomology map extends to rational coefficients before completion by the same degree bound. Each nonzero polynomial in the affine line maps to a unit in these rational Laurent series, since its leading coefficient is a nonzero rational times a Tate unit. The map therefore also applies after extension to $\mathbb Q(\mathbb L)$. The split module group is free abelian on indecomposables, so equality of the permutation classes over rational coefficients suffices. For permutation modules this criterion is [Conlon's theorem as stated by Bartel and Spencer, Theorem 2.4](https://doi.org/10.1112/blms.12230).

Suppose two nonisomorphic $G$-sets of common size at most $23$ agree on all those marks. Choose a subgroup $H$ of smallest order at which the marks differ. In particular $H$ is not hypoelementary. Choose a quotient $Q=H/N$ of smallest order that is not hypoelementary. Every proper quotient of $Q$ is hypoelementary. Take $N$-fixed points after restriction to $H$. The two resulting $Q$-sets have equal sizes since $N<H$, and equal marks on all proper subgroups by inflation of the subgroups to $H$. Their full marks still differ.

Cancel all common transitive summands. Call the remaining sets $X,Y$ of size $d\le23$ and let $m=|X^Q|-|Y^Q|>0$, interchanging sides if necessary. Thus $X$ contains $m$ singleton orbits and $Y$ contains none. Both sets have the same number of orbits by the orbit-counting formula, because all cyclic subgroups are proper.

For finite $B$ define
$$
T(B)=\sum_{U\le B}|\mu(U,B)|,
$$
where $\mu$ is the Möbius function of the subgroup lattice. The number of points with stabilizer exactly $U$ differs between $X$ and $Y$ by $m\mu(U,Q)$ by Möbius inversion. There is no cancellation at a fixed stabilizer after removing common orbits. Thus
$$
2d=mT(Q).
$$
For each maximal subgroup $M$ there are exactly $m$ points of $Y$ with stabilizer $M$. One orbit of type $Q/M$ accounts for $[N_Q(M):M]$ such points. Consequently
$$
d\ge m\cdot\#\{\text{maximal subgroups of }Q\},
\qquad [N_Q(M):M]\mid m .
$$
For any nontrivial group $B$, $T(B)$ is at least twice its number of maximal subgroups, since the positive and negative Möbius masses balance.

## 2. Solvable groups

Suppose $Q$ is solvable. It has a normal maximal subgroup, so $m\ge2$. In particular $d\ge T(Q)$. We will prove $T(Q)\ge24$.

The Frattini subgroup $\Phi(Q)$ is trivial. Indeed hypoelementarity lifts from $Q/\Phi(Q)$. Let $D$ be the preimage of a normal Sylow $p$-subgroup of this quotient with cyclic quotient, and take a Sylow $p$-subgroup $P$ of $D$. Then $D=P\Phi(Q)$, and the Frattini argument gives $Q=D N_Q(P)=\Phi(Q)N_Q(P)$, so $P$ is normal. A lift of a generator of $Q/D$, together with $P$, generates $Q$ by the defining property of $\Phi(Q)$. This proves the lifting claim and hence the assertion by minimality.

If $Q$ is nilpotent it has at least two noncyclic Sylow subgroups, since otherwise it would be hypoelementary. A noncyclic finite $p$-group has at least $p+1$ maximal subgroups by its elementary abelian Frattini quotient. The subgroup lattice of a product of groups of coprime orders is the product lattice, so $T$ multiplies. We obtain $T(Q)\ge6\cdot8$.

Now assume $Q$ is not nilpotent. Take a minimal nontrivial normal subgroup $A$, necessarily elementary abelian. It has a complement since a maximal subgroup missing $A$ multiplies with it to give $Q$ and intersects it in a normal subgroup of $Q$. Write $c$ for the number of complements. We claim
$$
T(Q)=(1+c)T(Q/A).
$$
On subgroups containing $A$ the Möbius values are those of the quotient. For $U$ not containing $A$ they are
$$
\mu(U,Q)=-\sum_{C\text{ complement of }A,\ U\le C}\mu(U,C).
$$
Indeed summing the proposed values over all overgroups of such $U$ gives $\mathbf1_{UA=Q}-\mathbf1_{U\text{ a complement}}=0$. Here $UA=Q$ for proper $U$ implies $U\cap A=1$ by minimality and commutativity of $A$. For a fixed $U$ the terms on the right all equal $\mu(UA/A,Q/A)$ under the complement isomorphisms. Taking absolute values and summing gives the claim.

If $A$ is noncentral, conjugating a complement by $A$ gives $|A|$ distinct complements. An element of $A$ normalizing the complement centralizes it since their intersection is trivial, and the central part of $A$ is trivial by minimality. Thus $c\ge |A|\ge3$. The quotient $Q/A$ is noncyclic, since a cyclic quotient would make $Q$ hypoelementary. A noncyclic finite group has at least three maximal subgroups since they cover the group and two proper subgroups cannot cover it. Hence $T(Q)\ge4\cdot6$.

If $A$ is central, write $Q=C_q\times B$ with $q$ prime. The nonnilpotent group $B$ is hypoelementary by minimality. For a normal Sylow $p$-subgroup $P$ with cyclic quotient, we must have $q\ne p$ and $q\mid |B/P|$, since otherwise $Q$ is hypoelementary. The graphs of the homomorphisms $B/P\to C_q$ give at least $q$ complements. The group $B$ has a normal maximal subgroup by solvability and a nonnormal maximal subgroup by nonnilpotence. The latter has at least three conjugates since it is self-normalizing and cannot have index two. Therefore $T(Q)\ge3\cdot8$. This finishes the solvable case.

## 3. Nonsolvable groups without classification

Suppose $Q$ is nonsolvable. Any minimal nontrivial normal subgroup $A$ is nonsolvable because $Q/A$ is solvable. There is only one such $A$, since two distinct ones would embed $Q$ into a product of solvable quotients.

Every maximal subgroup missing $A$ is core-free. Hence it has index at least five by the faithful coset action, and the number of its conjugates equals its index. There must be at least two such conjugacy classes. Indeed for each prime $p$ dividing $|A|$, a Sylow $p$-subgroup $P$ of $A$ is not normal in $Q$ by minimality. Its normalizer multiplies with $A$ to give $Q$ by the Frattini argument. Any maximal subgroup containing that normalizer misses $A$ and has index prime to $p$. But each index of a maximal subgroup missing $A$ divides $|A|$. Thus a single index cannot suffice, and two classes of index five alone cannot suffice either. These classes account for at least eleven maximal subgroups.

If $Q$ is not perfect, a normal maximal subgroup contributes one more and forces $m\ge2$. This gives $d\ge24$. Otherwise $Q$ is nonabelian simple, since its proper quotients are solvable.

Let $a\ge5$ be the smallest index of any proper subgroup. Every nonsingleton orbit of $X$ has size at least $3a$. To see this, its stabilizer $I$ has $\mu(I,Q)>0$, so is nonmaximal and is contained in at least two distinct maximal subgroups. Indeed if just one maximal subgroup contains $I$, downward induction shows every subgroup strictly below that maximal and containing $I$ has Möbius value zero. If $[Q:I]<3a$, then $I$ has index two in each of its maximal overgroups, so is normalized by two distinct maximal subgroups. They generate $Q$, contradicting simplicity unless $I=1$. If $I=1$, all maximal subgroups would have order two. Every cyclic subgroup is proper, so every element would have square one, making $Q$ abelian.

There are at least $2m$ orbits on $Y$ because each of at least two nonconjugate maximal subgroups contributes $m$ orbits. Thus $X$ has at least $m$ nonsingleton orbits. Two such orbits already require $1+6a>23$ points. Consequently $m=1$, $X$ consists of one fixed point and one further orbit, and $Y$ consists of precisely two maximal-subgroup orbits. Their sizes are $a\le b$, since a subgroup of minimum index is maximal. Write $z=a+b-1$ for the nonsingleton orbit size in $X$.

Every maximal overgroup of $I$ has index $a$ or $b$. Since $b<z<2b$, the index must be $a$. Thus $z=ka$ with $k\ge3$ and $ka\le22$. For $k=4$ one must have $a=5$ and $b=16$, impossible since $Q$ embeds in $S_5$ and $16$ does not divide $5!$. For $k=3$ we have $a\in\{5,6,7\}$ and $b=2a+1$. The first two possibilities give primes $11,13$ too large to divide $a!$. In the last case $b=15$. Two distinct maximal overgroups of $I$ of index seven intersect in $I$, since $I$ has index three in each. Thus one of them has an orbit of size three on the seven cosets of the other. They are conjugate since there is just one maximal-subgroup class of index seven. The acting subgroup has order divisible by five, since $15\mid |Q|$. An element of order five acts faithfully on those seven cosets and cannot preserve a three-element subset. This last contradiction proves the lower bound.

## 4. A pair of size twenty-four

We give an integral intertwiner, so the example works before any change of coefficients on permutation modules. Let
$$
G=C_3\rtimes P,\qquad P=\langle s\rangle\times\langle z\rangle\simeq C_2^2,
$$
where $s$ inverts $C_3$ and $z$ acts trivially. Write $U$ for the affine three-point set, with $s$ acting by inversion and $z$ trivially. Use the following six-point $P$-sets, inflated to $G$.
$$
S=P\sqcup 2*,\qquad
T=W_0\sqcup W_1\sqcup P/\langle z\rangle .
$$
Here $P$ by itself denotes its regular action, and $W_i$ is the regular $\langle z\rangle$-set on which $s$ acts by $z^i$. Take
$$
X=(U\times S)\sqcup T,\qquad Y=(U\times T)\sqcup S.
$$
The full marks are zero and two respectively. In fact the proper marks agree. The difference $S-T$ restricts to zero on every proper subgroup of $P$, by counting the two points fixed by any involution on each side. A proper subgroup of $G$ projecting onto $P$ is a Sylow two-subgroup and fixes just one point of $U$.

### 4.1. An isomorphism over the Eisenstein integers

Let $O=\mathbb Z[\zeta]$ for a primitive cube root of unity, with conjugation denoted by a bar. On $O[S]$ and $O[T]$ let $s$ act semilinearly by conjugating coefficients and permuting the basis. Let $z$ only permute the basis. We show these modules are $O$-linearly isomorphic in a way respecting those actions.

Put $\Lambda=O[\langle z\rangle]$, write $\epsilon : \Lambda\to O$ for augmentation and put $N=1+z$. Both modules have underlying form $\Lambda^2\oplus O^2$. In the source, $s$ swaps the two free coordinates and fixes the last two basis elements. In the target, it multiplies the two free coordinates by $1,z$ respectively and swaps the last two basis elements. In both descriptions $s$ also conjugates all coefficients.

Use the matrices
$$
B=\begin{pmatrix}1&1\\ \zeta&z\bar\zeta\end{pmatrix},
\quad C=\epsilon(B),\quad
F=\begin{pmatrix}\bar\zeta&-1\\ \zeta&-1\end{pmatrix},
\quad E=(FC-I)/2 .
$$
The diagonal entries of $FC$ are $\bar\zeta-\zeta$ and $\zeta-\bar\zeta$, with off-diagonal entries zero. Both diagonal entries are one modulo two, so $E$ is integral. Define
$$
\beta(x,y)=(Bx+Ny,\ E\epsilon(x)+Fy).
$$
Here augmentation is applied coordinatewise. For equivariance of $B$, applying the target action to its first column gives its second column and conversely. The two rows of $F$ are conjugate, giving the required swap. Thus $FC$ commutes with the conjugate swap, and so does $E$. The factor $N$ is fixed by $z$, which gives equivariance of the remaining term.

To prove invertibility compute the determinant over the fraction field using the two eigenspaces of $z$. The negative part is $B$ at $z=-1$, with determinant $-\bar\zeta-\zeta=1$. The positive part, identified by augmentation, has matrix
$$
\begin{pmatrix} C&2I\\ E&F\end{pmatrix}.
$$
Subtract $F/2$ times the top block row from the bottom one. The new bottom row is $(-I/2,0)$, giving determinant one. These coordinate changes are identical on the underlying free modules on both sides. Hence the original $O$-linear map has determinant one and is an integral isomorphism.

### 4.2. Gluing the trivial and cyclotomic parts

For a generator $a$ of $C_3$, evaluation at $1$ and $\zeta$ identifies $\mathbb Z[C_3]$ with
$$
\{(b,w)\in\mathbb Z\oplus O : \ b\bmod3=w\bmod(1-\zeta)\}.
$$
Indeed the second evaluation is surjective and its kernel is generated additively by $1+a+a^2$, which has augmentation three. Under the identification of $U$ with the translations, $a$ multiplies the second component by $\zeta$, and $s$ acts there by conjugation.

Write $S_{\mathbb Z}=\mathbb Z[S]$ and $T_{\mathbb Z}=\mathbb Z[T]$. In these coordinates $\mathbb Z[X]$ consists of triples
$$
(x,y,w)\in S_{\mathbb Z}\oplus T_{\mathbb Z}\oplus O[S],
\qquad x\bmod3=w\bmod(1-\zeta).
$$
For $\mathbb Z[Y]$ the first two summands can be ordered the same way, and the third is $O[T]$, with the congruence imposed on $y$ instead. Reduction of $\beta$ gives an invertible $\mathbb F_3[P]$-map $b : \mathbb F_3[S]\to\mathbb F_3[T]$ since conjugation on the residue field is trivial.

Choose integral $P$-maps lifting $b$ and $b^{-1}$ separately, possible by lifting the matrix entries constant on orbits of pairs. The product of the corresponding integral shears lifts the automorphism
$$
\begin{pmatrix}I&0\\b&I\end{pmatrix}
\begin{pmatrix}I&-b^{-1}\\0&I\end{pmatrix}
\begin{pmatrix}I&0\\b&I\end{pmatrix}
=\begin{pmatrix}0&-b^{-1}\\ b&0\end{pmatrix}
$$
on the first two summands modulo three. Each integral shear is invertible regardless of the lift. Apply their product to $(x,y)$ and apply $\beta$ to $w$. The new second coordinate reduces to $b(x\bmod3)$, exactly the required residue. The inverse respects the reverse congruence. This is a $G$-lattice isomorphism since the cyclotomic map is $O$-linear and all maps respect $P$.

## 5. The restriction at equality

Suppose two nonisomorphic sets of size $24$ agree on all hypoelementary marks. Divide the acting group by the kernel of the action on their disjoint union. For **every** subgroup $H$ minimal under inclusion with unequal marks, the group $H$ is isomorphic to $S_3\times C_2$, and the restrictions are the two sets of Section 4 up to exchange and isomorphism.

Indeed repeat Section 1 with this $H$. Sections 2 and 3 rule out $d<24$. Thus passing to $N$-fixed points and cancelling common summands lost no points. In particular $N$ acts trivially on both sets, so $H=Q$ by faithfulness of the joint action.

A perfect nonsolvable $Q$ is still impossible. The proof in Section 3 applies with $ka\le23$, which permits precisely the same cases. If $Q$ is nonsolvable and nonperfect, all bounds in $24\ge d\ge12m\ge24$ must be equalities. There is one normal maximal subgroup, of index two, and two classes of core-free maximal subgroups of indices five and six. The negative side $Y$ therefore consists of one orbit of size two and two orbits of each of sizes five and six. On the positive side $X$ there are two fixed points and three further orbits. Each of their stabilizers lies strictly inside at least two maximal subgroups as in Section 3. At least one of those overgroups is core-free of index at least five. Each of the three orbits must have size at least ten, which is impossible.

Thus $Q$ is solvable and nonnilpotent, and $m=2$. Take $A$ as in Section 2. If it is noncentral, equality forces $|A|=3$ and $T(Q/A)=6$. Write $Q=A\rtimes B$. The noncyclic solvable group $B$ has exactly three maximal subgroups. It is nilpotent since otherwise it has at least four. It must be a two-group with Frattini quotient $C_2^2$, since a noncyclic Sylow $p$-subgroup already contributes at least $p+1$ maximal subgroups. The nontrivial action on $A$ factors through this Frattini quotient. Thus $\Phi(B)$ centralizes $A$ and is normal in $Q$. The quotient by it is $S_3\times C_2$, which is not hypoelementary. Its Sylow two-subgroup is not normal and the quotient by its Sylow three-subgroup is noncyclic. Minimality gives $\Phi(B)=1$.

If $A$ is central, equality forces $Q=C_2\times B$ and $T(B)=8$. The nonnilpotent solvable group $B$ has exactly four maximal subgroups, one normal and three conjugate of index three. The action on the three cosets of a nonnormal maximal subgroup has image $S_3$. The kernel is contained in the three conjugates and also in the normal maximal subgroup, since the inverse image of the alternating subgroup is that unique normal maximal. Thus $B/\Phi(B)\simeq S_3$, and minimality again gives $\Phi(B)=1$.

Finally the difference in Section 4 has full mark of absolute value two and zero proper marks. This determines the virtual set up to sign. Its two sides have disjoint orbit sizes, respectively $12,3,3,2,2,2$ and $6,6,6,4,1,1$. Since both degrees are exhausted, the two restricted sets themselves are determined.

## 6. Sharpness in geometry

Realize $G$ over $\mathbb Q$ with cyclic decomposition groups using the [proof of Sonn's Theorem 2.2](https://arxiv.org/pdf/math/0612528#page=4), applicable since $G$ is solvable. Take the finite étale schemes corresponding to $X,Y$. Their geometric point sets are not isomorphic globally, but the restrictions to every decomposition group agree, giving isomorphisms at all places.

Their permutation lattices are isomorphic by Section 4. The associated restrictions of scalars of the multiplicative group are therefore isomorphic tori. Their class polynomials have coefficient one degree below the top equal to minus the corresponding finite étale class. By [coefficient extraction in Section 2 of Finite étale classes](../EtaleNilradical/Proof.md) the two schemes have equal classes in the stack ring. This equality passes to the dimension completion by geometric series and to each other target in the theorem. This proves sharpness.
