# A one-vertex criterion for arbitrary nilpotent subgroups

Let $K$ be any finite permutation group acting faithfully on $\Omega$, and $1\ne H\le K$ a nilpotent subgroup. Write $\pi$ for the prime divisors of $|H|$. For $p\in\pi$ let $P$ be the Sylow $p$-subgroup of $H$ and put $H_{p'}=\prod_{s\in\pi,\ s\ne p} H_s$, where $H_s$ is the Sylow $s$-subgroup. For primes outside $\pi$ let $H_p=1$. All stabilizers refer to the given faithful action.

## Theorem

The following three conditions together are equivalent to $K=H$.

1. $N_K(H)=H$.
2. For each **nonabelian** $P$, if two of its elements are conjugate by $C_K(H_{p'})$, their images in $P/\Phi(P)$ are equal.
3. For one representative $x$ of each $H$-orbit, $C_K(H_x)\le H$.

This has no bound on the number of primes, the Sylow classes, orders, ranks or irreducible images. In particular the first condition tests the whole group once. The second specifies the extra fusion information used when a single nonabelian prime survives in a primitive quotient. Section 4 below permits enlarging the subgroups in the third condition.

These are conditions on finite groups. Checking them in the unknown full automorphism group of an arbitrary graph remains a separate problem. [Verification](Verification.md) gives sufficient polynomial conditions for total recognition languages.

## 1. Choose a minimal extension

At equality, conjugation in $H$ acts trivially on the abelianization of each Sylow factor, so all three conditions hold. Conversely suppose $H<K$ and choose a subgroup $M$ minimal strictly above $H$. Then $H$ is a nonnormal maximal subgroup of $M$ by condition 1. Set

$$
 L=\bigcap_{m\in M}mHm^{-1},\qquad
 \sigma=\{p\in\pi:H_p\not\le L\},\qquad
 A=\prod_{p\in\sigma}H_p,\qquad B=\prod_{p\in\pi-\sigma}H_p .
$$

Thus $H=A\times B$, $\sigma$ is nonempty, and $B$ is normal in $M$. Indeed $B$ is the product of the relevant Sylow factors of the normal nilpotent group $L$ and so characteristic there.

For $p\in\sigma$, $N_M(P)=H$ since this normalizer contains $H$ but $P$ is not normal in $M$. Thus $P$ is Sylow in $M$ by the normalizer property of $p$-groups.

If two or more primes survive, the [two-prime fusion argument](Fusion.md#normal-complements-for-two-or-more-primes) gives a normal $p$-complement in $M$ for every $p\in\sigma$. Indeed for each $p$ there is a second surviving prime with its Sylow normalizer equal to $H$. If just one prime survives and $P$ is abelian, apply Burnside's theorem.

Suppose just one prime survives and $P$ is nonabelian. Now $B=H_{p'}$, and $C_M(B)$ is normal in $M$ and contains $P$. It cannot be contained in $H$, for then it would lie in $L$. Hence $M=H C_M(B)$ by maximality. Conjugation within $H$ preserves $P$ and acts trivially on $P/\Phi(P)$. Therefore condition 2 implies that any two elements of $P$ conjugate in $M$ agree modulo $\Phi(P)$. The [transfer argument](Fusion.md#single-prime-alternatives) gives a normal $p$-complement in $M$.

In all cases intersect the complements just obtained to get

$$
                  M=N\rtimes A,\qquad (|N|,|A|)=1,\qquad N\cap H=B.
$$

Indeed the product of the quotient maps is surjective on $A$, and $B$ is killed by each. There is no assumption that the orders of $N$ and $H$ are coprime.

## 2. A section and its centralizing lifts

The group $V=N/B$ is nontrivial and elementary abelian of some characteristic $q\notin\sigma$. To see this, in $M/B$ the normalizer of $PB/B$ is $H/B$ for each $p\in\sigma$, since $PB$ cannot be normal in $M$. Apply [the invariant Sylow argument](Fusion.md#producing-the-translation) to $N/B$ and the acting group $H/B\simeq A$. It produces a nonzero elementary abelian subgroup invariant under $A$. Its product with $H/B$ must be all of $M/B$ by maximality. This proves the assertion and also irreducibility of $V$ under $A$.

Put $D=C_N(B)$. The normal subgroup $C_M(B)$ contains $A$ and thus is not contained in $H$. Again $M=H C_M(B)$. Writing elements in the decomposition $N\rtimes A$ gives

$$
            N=BD,\qquad D\cap B=Z(B),\qquad D/Z(B)\simeq V.
$$

Since the last quotient is abelian and $Z(B)$ is central in $D$, the group $D$ is nilpotent of class at most two. Its characteristic Sylow $q$-subgroup $Q$ maps onto $V$. Both $D$ and $Q$ are normalized by $H$. The group $B$ centralizes them, so $H_q$ acts trivially. This includes the case $q\mid |B|$, where it would be unjustified to treat $V$ as a subgroup disjoint from $H$.

For any $U\le H_{q'}$ and any nonzero vector fixed by $U$ in $V$, there is a lift in $C_Q(U)$ outside $H$. For clarity, when $q\notin\pi$ use $H_{q'}=H$. Let $Z_0=Q\cap Z(B)$, in the center of $Q$. The fibre of the vector is a torsor for this abelian $q$-group. If $y$ is a lift and $u y u^{-1}=y c_u$ for $u\in U$, write the $c_u$ additively in $Z_0$. The cocycle identity $c_{uv}=c_u+u c_v$ shows that $c=|U|^{-1}\sum_{v\in U}c_v$ satisfies $u c=c-c_u$, since multiplication by $|U|$ is invertible on $Z_0$. Thus $yc$ in multiplicative notation is fixed. The lift lies outside $H$ since $Q\cap H\le B$ and its image in $V$ is nonzero. It also centralizes $H_q$.

## 3. Finding one vertex

We claim that for some $x\in\Omega$,

$$
                       V^{(H_{q'})_x}\ne0 .                     \tag{1}
$$

The group $V$ acts on the set of $B$-orbits. If it acts nontrivially, apply the averaging proof of [the one-vertex lemma](OnePoint.md#the-one-vertex-lemma) on that set with acting group $H_{q'}$. More explicitly, take a nontrivial $V$-orbit of blocks. Its setwise stabilizer in $H_{q'}$ fixes an affine origin by averaging. Take a block $Y$ different from that origin and average a translation taking $Y$ to the origin over $(H_{q'})_Y$. This gives a nonzero vector fixed by the block stabilizer. For any $x\in Y$ the point stabilizer is inside it.

Suppose instead $V$ fixes every $B$-orbit. Then $Q$ preserves each of them. For each $B$-orbit $Y$ let $Q^Y$ denote the induced permutation group on $Y$. Restriction embeds $Q$ in $\prod_Y Q^Y$ by faithfulness. The group $A$ transports these factors by conjugation. On each factor use the series
$$
             F_1(T)=T,\qquad F_{j+1}(T)=F_j(T)^q[F_j(T),T]
$$
for $T=Q^Y$. It is characteristic with elementary abelian sections and ends at the identity for finite $q$-groups, as in [the central layer proof](../NilpotentGroupRecognition/Graded.md#2-central-layers-and-their-affine-actions). Intersect $Q$ with $\prod_Y F_j(Q^Y)$, obtaining an $A$-invariant filtration $Q_j$. Its images in $V$ start at $V$ and end at zero. Since $V$ is irreducible for $A$, some section $Q_j/Q_{j+1}$ surjects onto $V$. This section embeds equivariantly in

$$
                   \bigoplus_Y F_j(Q^Y)/F_{j+1}(Q^Y).
$$

By Maschke's theorem $V$ embeds as an $A$-module in this direct sum, since $q\nmid |A|$. Choose a nonzero coordinate projection of the embedding, at $Y=Bx$, and any $x\in Y$. The group $A_x$ fixes $Y$ pointwise because it commutes with $B$, so it acts trivially on this coordinate. Take a vector with nonzero projection and average over $A_x$. Its projection remains unchanged, giving a nonzero fixed vector. Finally $(H_{q'})_x=A_x\times(B\cap H_{q'})_x$ since each prime component of an element is a power of it. The second factor acts trivially on $V$. This proves (1) in the remaining case.

Use the lifting observation with $U=(H_{q'})_x$. The lift centralizes $H_x$ and lies outside $H$, contradicting condition 3. Conjugating by $H$ allows a prescribed orbit representative. This proves the theorem.

## 4. Enlargements with polynomial lists

For a proposed group $H$ of degree $n$, take each prime $q\le n$ in turn, whether or not it divides $|H|$. Write $J=H_{q'}$, so $J=H$ when $q\notin\pi$. For each $x$ form any of the [fixed-space lists](OnePoint.md) starting from $J_x$ inside $J$. For every resulting subgroup $U$ use the test

$$
                             C_K(U H_q)\le H .
$$

These tests may replace condition 3. In the proof, the actual $q$ is at most $n$ since it divides the order of a permutation group of degree $n$. The module $V$ is an irreducible $\mathbb F_q J$-module since $A\le J$ and $B$ acts trivially. By (1) and the fixed-space property of the lists, for some $U$ we have $V^U\ne0$. The centralizing lift above then witnesses failure. At equality every test passes. The lists have polynomial size by their construction. One may also take the single output $J_x$, giving $J_x H_q$, which contains $H_x$.

In the mixed-prime situation it is important to test containment in $H$ in this argument. If $V$ acts trivially on the set of $B$-orbits, the extra automorphism can preserve each $H$-orbit. For a single prime $|H|=p^a$, the proper-extension case after conditions 1 and 2 gives a normal $p$-complement in $M$, and the stronger orbit movement conclusion of [the one-vertex lemma](OnePoint.md) applies there.

For a graph the theorem reduces fullness to group tests. It does not assert a polynomial algorithm for any unrestricted normalizer, fusion or centralizer test in the unknown graph group. For example the raw centralizer at a point with trivial stabilizer is the entire unknown group.
