# Coupled actions beyond cyclic rotations

Here is a second positive verifier for common vertex orbit membership. It can tolerate different cycle supports at a forced point. It also allows some nonregular actions away from the marked vertex.

Let $K=\operatorname{Aut}(X)$, preserving vertex colors, with true vertex orbits $O_i$ and induced transitive groups $A_i$. For a finite group $A$ and $a\in A$, start with $A_0=A$ and put

$$
A_{j+1}=\langle hah^{-1}:h\in A_j\rangle,\qquad D_A(a)=\text{the stable value of this chain}.
$$

Each term contains $a$ and the chain descends. The construction commutes with surjections by induction, is monotone in the ambient group for fixed $a$, and satisfies $D_{D_A(a)}(a)=D_A(a)$. In particular on any orbit of $D_A(a)$ on which $a$ acts trivially, the entire group acts trivially. Indeed all its generators obtained by conjugating $a$ inside this group do.

For two different orbits the joint action is a fiber product

$$
A_i\longrightarrow Q_{ij}\longleftarrow A_j.
$$

Explicitly, factor each projection by the image of the kernel of the other. These are normal subgroups, and matching projected elements from the same group element identifies the quotients. Conversely two elements with matching images occur together, since one can correct one coordinate by the kernel of the other.

**Theorem 2.** Fix a constant $b$ and a polynomial-time rule $d(X,v,m)$ for positive integers $m>1$. The following promises suffice for unambiguous positive verification for $x,y$.

1. The action on the orbit of $x$ is regular. On each orbit no two nonidentity elements of $A_i$ have disjoint supports.
2. For each quotient map $\pi:A_i\to Q_{ij}$ and any two $p$-elements $a,a'$ of $A_i$ for the same prime,
   $$
   D_{Q_{ij}}(\pi a)=D_{Q_{ij}}(\pi a')\ne 1
   \quad\Longrightarrow\quad D_{A_i}(a)=D_{A_i}(a').
   $$
3. For each local $p$-element $a$ and each vertex $v$ it moves in $O_i$, the size of the $D_{A_i}(a)$-orbit of $v$ is $d(X,v,m)$, where $m$ is the cycle length at $v$ under $a$. Whenever such an orbit has size greater than $b$, the action of $A_i$ on $O_i$ is regular.

No orbit information, generators, quotient maps or choice of local coordinates accompanies the input.

## Propagating the groups

For an automorphism $g$ let $g_i$ denote its projections. On the indices with $g_i\ne 1$ join $i,j$ if the common image in $Q_{ij}$ is nonidentity. A restriction to a union of components is an automorphism. On a crossing pair the retained projection can occur jointly with the identity, so every adjacency between the two orbits is preserved. Conversely a disjoint factorization cannot split a local projection by condition 1. A factor retaining only one endpoint of an edge would violate the fiber product. Thus the components give exactly the disjoint factors that cannot split further.

Fix a prime $p$ and an attainable nonidentity source projection of $p$-power order. Consider indecomposable $p$-elements with this projection. At least one exists by taking a primary power of a lift and keeping the disjoint factor moving $x$. Indecomposability can be tested by the ordinary cycle graph in [the rotation proof](Rotations.md), without knowing the $O_i$.

For any two such elements the groups $D_{A_i}(g_i)$ coincide at the source. Equality at $i$ gives equality of their projected groups on every common quotient. An edge leaving $i$ is present exactly when that projected group is nontrivial, since $D$ contains its defining element. Condition 2 propagates equality across every such edge. Both index graphs are connected, so the sets of occupied indices coincide, as do the groups at every index. By surjectivity the orbit partition $\Pi$ of $D_K(g)$ is therefore independent of the chosen lift. In particular the union of the nonsingleton blocks may be larger than the support of a specific lift.

## Certifying the partition

Guess a partition into blocks, sorted in a fixed order. On blocks of size at most $b$ allow all permutations. On each larger block $B$ guess the sorted list of a regular permutation group of size $|B|$ and check the group axioms and regular action. Write $J$ for the intersection of this blockwise product with $K$. One obtains generators in deterministic polynomial time by restricting the product one internal or cross-block relation at a time. Each projection onto two factors has size at most $\max(b!,n)^2$. Use the kernel and lifts as in [the rotation proof](Rotations.md).

Guess an indecomposable $p$-element $g\in J$ with the prescribed image of $x$. This image determines the source action by regularity. Only that image is needed for this step. Require the orbits of $D_J(g)$ to be exactly the proposed blocks. Require each moved vertex to satisfy the size rule for its block. The orbit test can be performed separately in the explicit projection groups by surjectivity.

For a passing word, $D_J(g)\le D_K(g)$, so the proposed partition refines the true one. At each moved point the sizes force equality. Every nonsingleton true block contains a moved point by the normal generation property established above. Hence the whole partition is forced. On a large block the guessed list is also forced. The group induced there by the setwise stabilizer in the true local regular group acts freely and contains a transitive subgroup, the image of $D_J(g)$. This image thus has size $|B|$ and equals both the guessed group and that whole induced group.

Conversely the true partition with these lists gives $D_K(g)\le J\le K$. The lists exist because each nonsingleton true block contains a moved point, so condition 3 applies. Monotonicity and idempotence give $D_J(g)=D_K(g)$.

## Removing the last choices

For the fixed source action, let $z$ be the required image of $x$. Find the lexicographically first $s\in J$ taking $x$ to $z$ by successive point stabilizers. Require $g$ to be its primary $p$-power factor. This element still has the prescribed projection by source regularity. For the true partition it cannot occupy an additional index, since on every unoccupied orbit all blocks are singletons. Its indecomposable factor at $x$ already occupies all the required indices by the propagation proof. No other disjoint factor can act on those indices by condition 1. The primary factor is therefore itself indecomposable. This proves existence and uniqueness for the prescribed source projection.

For $x\ne y$ guess the directed source cycle starting with $x,y$ and use one such certificate for each prescribed primary restriction as in [the rotation proof](Rotations.md). Check the restrictions on the whole cycle. The product recovers the successor action there, and source regularity makes the cycle unique. For $x=y$ use just the empty word.

## Affine examples

Fix a prime power $q>2$. Allow regular copies of $\operatorname{AGL}(1,q)$ and copies in their natural action on the field, with the source regular. The action types may be indicated by a fixed vertex color convention. Take $b=q$. In the natural action each nonidentity element fixes at most one point, so disjoint nontrivial supports are impossible.

A nonidentity translation has order the field characteristic and its terminal group is its own cyclic subgroup. Indeed conjugation by multipliers generates all translations, after which conjugation is trivial. A nontranslation of prime-power order $m$ is conjugate to multiplication by a scalar of order $m$. Its terminal group consists of all translations extended by the unique multiplier subgroup of order $m$. Commuting the element with translations produces every translation because the multiplier differs from one, and this remains true inside the resulting subgroup. Every nontrivial normal subgroup of the affine group contains all translations, by the same calculation or by transitivity of multipliers on nonzero translations. Thus proper nontrivial quotients come from the cyclic multiplier group. A nontrivial projected primary subgroup determines the original multiplier subgroup by the cyclic argument of Theorem 1. This proves condition 2, including the immediate cases of isomorphic and trivial quotients.

At a moved point, translations give size $m$ in either action. Nontranslations give size $qm$ in the regular action and $q$ in the natural action. Their moved cycles all have length $m$ prime to the characteristic, distinguishing the two cases. These are explicit size rules. The all-regular case includes regular copies of $S_3$ at $q=3$. In particular, distinct lifts of the nontrivial sign element can have different cyclic subgroups while generating the same terminal group.
