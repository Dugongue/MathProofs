# Alternating quotients force exponentially many vertices

## The lower bound

Let $G$ act faithfully on a finite set $\Omega$ of size $M$, and let $G^{(r)}$ be the permutations preserving every $G$-orbit on ordered $r$-tuples, allowing repetitions. Take $n\ge20$, $r\ge2$ and $d\ge0$ with $rd\le n-5$. Write $A_n$ and $S_n$ for the alternating and symmetric groups on $L=[n]$.

**Theorem 1.** Suppose $G$ admits a surjection $\pi:G\to A_n$ with arbitrary kernel $K$. If
$$
       M<\min\left\{\binom n{d+1},\ \tfrac12\binom n{\lfloor n/2\rfloor},
                                    \ 2^{n-2}\right\},
       \tag{1}
$$
then $G^{(r)}$ contains a subgroup containing $G$ whose action on the $K$-orbits extends the given alternating action to a faithful symmetric action on those orbits. More precisely the induced group of this subgroup on the orbit set is a copy of $S_n$, with $G$ inducing its alternating subgroup. In particular $G^{(r)}\ne G$.

For a structure given by relations of arity at most $r$, including colors, its full automorphism group equals its $r$-closure, since the relations are unions of orbits and lower arities can be padded by repeated entries. It follows that a graph whose full automorphism group has **any quotient** isomorphic to $A_n$ requires
$$
                         \Omega\left(\binom n{\lfloor n/2\rfloor}\right)
$$
vertices, by taking $d=\lfloor(n-5)/2\rfloor$. The symbol $\Omega$ in this asymptotic bound denotes a lower bound up to a positive constant. For fixed $r\ge3$ the corresponding lower bound is of order $\binom n{\lfloor n/r\rfloor}$. The [constructions](orientations.md) attain these orders of growth. Section 3 sharpens the binary bound to the central binomial coefficient itself and proves Babai's Conjecture 16.2.

The distinction between a quotient and a subgroup is essential. The full symmetric group on the vertices of an empty graph contains $A_n$. A small permutation representation of an abstract extension need not be the full automorphism group of a graph. For examples of small nonsplit permutation extensions see [Guralnick and Liebeck](https://www.ma.imperial.ac.uk/~mwl/babai10.pdf#page=1). Our proof does not assume that the quotient splits or that its kernel is solvable.

## 1. Small supports and simultaneous lifts

Write $\Omega_i$ for the orbits of $K$ on $\Omega$, indexed by $i\in I$. The quotient acts on $I$. The action is nontrivial. Otherwise the stabilizer of each point of $\Omega$ would map onto $A_n$, by correcting a lift within its $K$-orbit. [Babai's Unaffected Stabilizer Theorem, Theorem 8.3.5](https://arxiv.org/pdf/1512.03547#page=62) would then give a surjection onto $A_n$ even from the pointwise stabilizer of all of $\Omega$, impossible. The numerical hypothesis is $n>\max(8,2+\log_2 m_0)$ with $m_0$ the largest orbit length, which follows from (1). By simplicity the action on $I$ is faithful.

The stabilizer of each $i$ in $A_n$ has index at most $M$. By Dixon and Mortimer, [*Permutation Groups*, Theorem 5.2A](https://doi.org/10.1007/978-1-4612-0731-3), with parameter $d+1$, it contains the pointwise stabilizer of a set $S_i$ of size $s_i\le d$ and preserves that set. The two-equal-block case is excluded by (1), and the other exceptions have $n\le9$. Choose one such set on each orbit and transport it equivariantly, which is well-defined by the setwise condition. The orbit of $i$ thus has at least $\binom n{s_i}$ members, all with the same fibre size. Consequently
$$
           |\Omega_i|\le M/\binom n{s_i}<2^{n-s_i-2}.
$$
Here $\binom n{s_i}\ge2^{s_i}$ by $2s_i\le n$.

Let $H_i$ denote the permutation group induced by $K$ on $\Omega_i$. The full inverse image in $G$ of $A_{(S_i)}=\operatorname{Alt}(L\setminus S_i)$ induces exactly $H_i$ on this fibre. To see this, let $D$ be that inverse image and $D_0$ the kernel of its fibre action. Its image $\pi(D_0)$ is normal in $A_{(S_i)}$. If trivial, the faithful permutation image $D/D_0$ on $\Omega_i$ surjects onto the alternating group on $n-s_i$ letters with transitive kernel $K/D_0$. All points would be unaffected, contradicting the same theorem by the displayed bound and $n-s_i>8$. Thus $\pi(D_0)=A_{(S_i)}$, proving the assertion by correction with $D_0$.

**Simultaneous correction.** Let $T\subseteq L$ have size at most $rd$ and put $D=\pi^{-1}(A_{(T)})$. Every element of $A_{(T)}$ has a lift fixing pointwise all the fibres with $S_i\subseteq T$, simultaneously.

Indeed on those fibres let $P$ be the joint image of $D$ and $N$ the image of $K$. Then $N\trianglelefteq P$ and both have the same projection to each coordinate by the preceding paragraph. Thus $P/N$ is nilpotent. For a direct proof, if there are $t>0$ coordinates, the kernel of each coordinate in $P$ maps onto $P/N$. Take an arbitrary left-nested commutator of length $t$ downstairs, choosing the $j$-th lift in the kernel of coordinate $j$. Its value lies in the intersection of those kernels by normality, hence is the identity. For one coordinate the assertion is immediate, as it is for an empty family. But $P/N$ is a quotient of the perfect group $A_{(T)}$ since $n-|T|\ge5$. Hence $P=N$, which proves simultaneous correction. This step is why the size requirement on an individual fibre suffices even for large $T$.

## 2. The extended action and its cosets

For $\sigma\in S_n$ define $\sigma i$ using any even permutation agreeing with $\sigma$ on $S_i$. Such a permutation exists and the result is independent of it since $A_{(S_i)}$ fixes $i$. The new support is $\sigma S_i$, so the choices compose correctly. This defines an $S_n$-action on $I$, faithful since the restriction to $A_n$ is faithful and no nontrivial normal subgroup of $S_n$ is disjoint from $A_n$ for $n\ge5$.

Fix $\sigma$, possibly odd. For each $i$ choose a bijection $f_i: \Omega_i\to\Omega_{\sigma i}$ by lifting an even permutation agreeing on $S_i$. All such restrictions are precisely $f_i H_i$ by Section 1. Use a variable $h_i\in H_i$ and propose the maps $f_i h_i$.

For every $J\subseteq I$ of size at most $r$, require that the maps on the indicated fibres be the restrictions of **one** element of $G$ projecting to an even permutation agreeing with $\sigma$ on $T_J=\bigcup_{i\in J}S_i$. The allowed $h$-tuples form one left coset of
$$
                       C_J=\operatorname{im}\big(K\to\prod_{i\in J} H_i\big).
$$
Indeed an even completion exists by $|T_J|\le rd$. Two completions lifted to $G$ differ on the right by an element above $A_{(T_J)}$, whose action on these fibres agrees with one member of $K$ by simultaneous correction. Conversely every such right adjustment works.

These subgroups satisfy the symmetry hypothesis of the [local consistency theorem](local.md). For any even permutation fixing $T$ of size at most $rd$, lift it by simultaneous correction. It acts on the variables by transport of the fibres and on their groups by conjugation. Normality of $K$ transports precisely the subgroups $C_J$. All variables supported in $T$ and their values are fixed. These are symmetries of the homogeneous system, irrespective of the arbitrary choices $f_i$.

Every restriction to at most $rd+2$ labels is soluble, since one even permutation can agree with $\sigma$ on that entire set and any lift provides all the maps there. The local consistency theorem therefore supplies a global solution. Assemble the maps $f_i h_i$ into a permutation of $\Omega$. On every ordered $r$-tuple it agrees with some member of $G$, since the tuple uses at most $r$ fibres. Thus it belongs to $G^{(r)}$.

Taking one odd $\sigma$, the group generated by this permutation and $G$ has exactly the asserted induced symmetric action. The odd element cannot belong to $G$. This proves Theorem 1.

## 3. A stronger binary bound and Babai's conjecture

In [Conjecture 16.2, page 33](https://arxiv.org/pdf/2110.08492#page=33), Babai asks for a universal $C>1$ such that every graph whose full automorphism group surjects onto $A_n$ has at least $C^n$ vertices for $n\ge3$. The earlier result of [Liebeck](https://doi.org/10.1112/plms/s3-47.2.337) treats full automorphism group isomorphic to $A_n$. Its lower bound in that setting, $2^n-n-2$ for $n\ge13$, cannot carry over to unrestricted kernels, by the [upper construction](orientations.md).

**Theorem 2.** Put $s=\lfloor n/2\rfloor$ and $B=\binom ns$. For $n\ge20$, any $2$-closed permutation group with a quotient $A_n$ has degree at least $B$. This applies to the full automorphism group of every graph and every binary relational structure.

**Proof.** Suppose $M<B$. We have $B<2^{n-2}$ since the central binomial coefficient divided by $2^n$ is nonincreasing by the consecutive ratios, and already at $n=10$ is $252/1024<1/4$. As in Section 1 the action on all the kernel orbits is faithful for the quotient.

Use Dixon and Mortimer, Theorem 5.2A, now with parameter $s$. There are two possibilities for an index $i$ of a kernel orbit.

* In the ordinary case the same support construction gives $s_i\le s-1$.
* For even $n$ there can also be an orbit on unordered partitions into two equal blocks. The stabilizer is the full stabilizer of such a partition in $A_n$, since the latter has index $B/2$ and a proper subgroup would have index at least $B$. This action extends naturally to $S_n$. Each fibre on such an orbit is a singleton by $M<B$.

Put $d=\lfloor(n-5)/2\rfloor$. Among the ordinary fibres, those with support size greater than $d$ are also singletons. Indeed the ratio $\binom n{d+1}/B$ is $s(s-1)/((s+1)(s+2))$ for $n=2s$ and $s/(s+2)$ for $n=2s+1$. Both exceed $1/2$ for $s\ge10$. The number of fibres in the orbit is at least $\binom n{s_i}$.

Extend the action on ordinary indices by even completions on their supports as in Section 2. Together with the partition actions this gives a faithful symmetric action on all indices. Fix an odd $\sigma$. Apply Sections 1 and 2 with $r=2$ just to the ordinary fibres of support size at most $d$. More explicitly the individual fibre estimate uses $M<2^{n-2}$, simultaneous correction uses $2d\le n-5$, and the constraint system uses only the retained indices. These steps need no faithfulness on that subfamily. They give maps on all retained fibres agreeing on every pair of them with a common element of $G$. On every omitted fibre use the unique map to the singleton prescribed by $\sigma$.

Consider a pair involving an omitted fibre. There is an even permutation agreeing with $\sigma$ on all the ordinary supports in the pair and sending every partition in it to its prescribed image. To construct it, compose $\sigma$ on the right with a transposition as follows.

1. For two ordinary indices choose its letters outside the union of the supports, of size at most $2(s-1)\le n-2$.
2. For an ordinary index and a partition choose two letters outside the support in the same block. There are more than two letters outside the support.
3. For two partitions choose two letters in one cell of their common refinement, which has at most four cells.

These choices include repeated indices. Lift the even permutation to $G$. The induced maps on omitted fibres are forced. If there is a retained fibre, multiply the lift on the right by a single element of $K$ to achieve its chosen map there, using the individual fibre assertion of Section 1. This leaves the singleton maps unchanged.

Thus the assembled permutation is in $G^{(2)}$. Its action on the indices is odd in the faithful extended action, so it is outside $G$, a contradiction to $2$-closure. $\square$

**Corollary.** Babai's Conjecture 16.2 holds with, for example, $C=2^{1/10}$. For $n\ge20$ use $B\ge 2^n/(n+1)\ge 2^{n/2}$, the latter inequality following at $20$ and then by induction. For $3\le n<20$, a group surjecting onto $A_n$ has order at least $n!/2>(n-1)!$, hence needs at least $n$ points. This suffices since $2^{n/10}<4$ in that range and $2^{3/10}<3$.

## 4. Consequences

A fixed graph with a distinguished $n$-point orbit on which exactly the even permutations are induced has an alternating quotient. The bound therefore excludes polynomial-size graph gadgets of this kind even if each permissible permutation has many extensions. It applies also to colored directed graphs, to any number of binary relations and to the full automorphism group of a graph with named vertices. Adding names just introduces colors.

A second consequence concerns large alternating quotients of an arbitrary permutation group, even when it is not closed. At sizes satisfying (1), the $r$-closure adds an odd permutation on the system of kernel orbits. The assertion is about the subgroup generated with that permutation. It does not require all of the closure to preserve the system.

The result gives a structural limitation on a particular approach to even graph isomorphism. It does not exclude reductions using the input graphs in an essential way or prove a complexity separation between ordinary and even isomorphism.
