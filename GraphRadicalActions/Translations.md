# Recovering translations from a transitive solvable radical

This is a sufficient condition for unambiguous comparison in the square-sum degree range. It allows nonsolvable automorphism groups and imprimitive radicals of unknown order. The additional bound concerns the number of generators of a local permutation group over a point stabilizer and the order of that stabilizer. Only imprimitive intervals are charged.

## 1. Statement

Write $G=\operatorname{Aut}(X)$ on the $n$ points of a graph or explicit fixed-arity relation table, and let $R$ be its solvable radical. Assume $R$ is transitive and, for a fixed positive integer $C$,
$$
              \sum_p v_p(n)^2\log_2 p\le C\log_2(n+1).
$$

Consider **all pairs** of strictly nested $G$-invariant partitions, with the finer one splitting each old part into $b=p^d$ new parts for some prime $p$. Write $L$ and $J$ for the actions on these $b$ children of the setwise stabilizer of one old part in $G$ and in $R$, respectively. Both are transitive, with $J$ normal in $L$. Ignore the interval if $|L|>p^{d^2+d}$ or $L$ is primitive.

In every remaining interval try as $P$ the following groups, using just one Sylow of each specified kind.

* A Sylow $p$-subgroup of $J$ or of $L$.
* The largest normal $p$-subgroup of $J$ or of $L$, if transitive.

For one child $x$ put
$$
        m(P)=\log_p[P : \Phi(P)P_x],\qquad
        c(P)=m(P)\log_p|P_x|.
$$
Here $\Phi(P)=[P,P]P^p$ is the Frattini subgroup. The Sylow options are transitive, since one containing a Sylow subgroup of a point stabilizer has orbit size $b$ by taking the $p$-part of the orbit-stabilizer formula. By conjugacy the numbers do not depend on choices.

**Theorem.** Suppose that for each remaining interval at least one option satisfies
$$
                       c(P)\le A d^2                         \tag{1}
$$
for a fixed positive integer $A$. Then the full automorphism group has a unique successful polynomial-time recovery transcript. On two such inputs the entire comparison coset, including emptiness, has a unique polynomial-time transcript. In particular comparison is in promise $\mathsf{UP}\cap\mathsf{coUP}$. The source promise alone suffices for positive comparison in promise UP.

Bounded $m(P)$ suffices even with $|P|=p^{\Theta(d^2)}$, since $\log_p|P_x|\le d^2$. A bound $|P|\le b^{O(1)}$ also suffices by $m(P)\le d$. These conditions can vary from interval to interval. The square-sum assumption bounds the total of these costs along each chain. If $R$ is abelian then $J$ is transitive abelian, hence regular, so the test costs zero in the exponent. The case of a known radical order is already handled by [Radical, Theorem 2](../GraphLocalActions/Radical.md).

## 2. A list from point images

Suppose $P$ is a transitive $p$-group of degree $p^d$, given explicitly. One can list every regular elementary abelian subgroup $V$ normal in $P$ in at most $|P_x|^{m(P)}$ trials, each polynomial in the explicit group order and degree.

Choose $s_1,\ldots,s_m$ representing a basis modulo $\Phi(P)P_x$. This is a vector space quotient since $P/\Phi(P)$ is elementary abelian. For each $i$ try as $v_i$ an element of $s_iP_x$, then take the normal closure of all the $v_i$ in $P$. Retain groups that are regular elementary abelian. The desired $V$ contains a unique element in each indicated coset because of regularity. For these choices the normal closure $W$ lies in $V$. We have $W P_x=P$, since this subgroup surjects onto $P/\Phi(P)$ and a proper subgroup would lie in a maximal subgroup containing $\Phi(P)$. Hence $W$ is transitive and equals $V$. All operations here can be done by closure and enumeration.

This argument uses a small number of prescribed point images even though the number of possible translation coordinate systems may be large. For example take $P$ to be translations of $\mathbb F_p^d$ extended by all upper unitriangular matrices fixing zero. Commutators with translations contain the translations by the first $d-1$ coordinate vectors, so $m(P)=1$ by transitivity and the last-coordinate quotient. Yet $\log_p|P_0|=d(d-1)/2$.

## 3. Forcing the unknown radical into the proposed group

Guess canonical tables of $H\le G$ and a transitive solvable subgroup $T\le H$ normal in $H$, checking all these statements on generators. Use the canonical table checks of [Verification, Section 1](../GraphLocalActions/Verification.md). Apply [Envelopes, Corollary 4](../GraphLocalActions/Envelopes.md) to $T$ and the given table $X$. This deterministically lists all maximal solvable subgroups of $G$ containing $T$ in polynomial time, by the square-sum bound.

Require their generated group to be $H$ and their intersection to be $T$. To test the latter, require conjugation by $H$ to permute the list and compute the order of the kernel of that action. A maximal solvable group is self-normalizing because adjoining one normalizing element gives a solvable extension. Thus the kernel is the intersection, since the listed groups all lie in $H$. It contains $T$, so equality is checked by order. These operations use only stabilizer chains, permutation orders and membership tests, as in [Radical, Section 5](../GraphLocalActions/Radical.md).

Every listed group contains $R$, since multiplying a solvable group by $R$ gives a solvable group by normality. Consequently every passing guess satisfies
$$
                            R\le T\le H\le G.                    \tag{2}
$$
Conversely $T=R$ and $H=G$ pass these preliminary checks. Indeed the list then includes every maximal solvable subgroup, their union is $G$ by extending cyclic subgroups, and their intersection is solvable normal and contains $R$. Once $H=G$ is proved, normality and solvability of $T$ force $T=R$ by (2).

## 4. Covering the full actions

List all $H$-invariant partitions and chains. Every such chain is $R$-invariant by (2), so their number is at most $n^4\prod_p p^{v_p(n)^2}$ by the [transitive solvable chain bound](../GraphActionsBeyondPrimitivity/Affine.md). Use the pair-closure enumeration and path procedure of [Verification, Section 3](../GraphLocalActions/Verification.md), rejecting overflow to guarantee polynomial cost. On the local intervals of $H$ use $H,T$ in place of $G,R$ in Section 1 and require (1) wherever applicable. Work only with chains with all widths prime powers and with local orders for $H$ at most $p^{d^2+d}$. For these orders explicit local enumeration is polynomial by the square-sum condition. In the explicit groups find the largest normal $p$-subgroup by collecting elements whose normal closure is a $p$-group, using closure under products of normal $p$-subgroups. Find Sylow subgroups by [Kantor's algorithm](https://doi.org/10.1016/0022-0000(85)90052-2). Primitivity is tested by closing each distinct pair under equivalence and the generators.

Take for the proof a maximal chain of $G$-invariant partitions. At each depth write $F$ for the full $G$-action on the children at one node. This action is primitive, since an intermediate partition could be transported to every node of that depth. The image $B$ of the $R$-stabilizer is transitive solvable and normal in $F$. Transitivity follows by mapping one leaf to another in the same node, which necessarily preserves the node. Take a minimal nontrivial normal subgroup $V$ of $F$ lying inside $B$. It is elementary abelian by solvability and regular by primitivity and commutativity. Its centralizer in the symmetric group is itself, since a commuting map is determined by one image. Distinct minimal normal subgroups commute, proving uniqueness. Thus the width is $p^d$, and $F$ is contained in the normalizer of $V$, the full affine group of order at most $p^{d^2+d}$. This chain survives the filters.

By (2) the local images of both $T$ and $H$ contain $V$ as a normal subgroup. In particular every option $P$ of Section 1 contains $V$ and normalizes it. If the local $H$ action is primitive, $V$ is its unique minimal normal subgroup by the same centralizer argument. Obtain it by taking a smallest nontrivial normal closure of one element in the explicit local group. If imprimitive, use the best option $P$ and Section 2. Retain only regular elementary abelian candidates normal in the local $H$ action. On every trial discard the chain if no such candidate survives at some depth, including primitive trials. On the true maximal chain the candidates include $V$.

For every retained chain use one candidate per depth at a representative node, transporting by fixed elements of $H$ across the depth. Allow independent full affine maps in the corresponding coordinates at all nodes. In detail, identify one child with zero, choose a basis for each candidate by successive enlargement, and label the children by its regular action. On the true chain using the true translations this tree group contains $G$, since composing any local map of a global symmetry on both sides with the chosen transports gives an element of $F$. The number of trials per chain is at most $\prod_i p_i^{A d_i^2}$, polynomial since $\sum_{i:p_i=p}d_i=v_p(n)$. The product of the local group orders on a path is polynomial by the same estimate with exponent $2$.

Apply the tuple procedure of [Verification, Section 1](../GraphLocalActions/Verification.md) to each tree group to compute its table-preserving subgroup. This procedure splits on child-tuple images and combines the surviving cosets, at polynomial cost when the product of local orders on a path is polynomial and the arity fixed. Require every resulting subgroup to lie in $H$. Some trial recovers all of $G$, forcing $H=G$. Conversely the true tables pass every test under the hypotheses. By Section 3 exactly one word passes.

## 5. Comparison and an aggregate version

On two inputs, recover the groups and choose one maximal invariant chain on the source. Try every maximal invariant chain of the target with the same width profile. The local actions are now primitive, with the unique regular minimal normal subgroups found above. Every comparison sends the source chain to one of these chains and conjugates each local translation group to the corresponding target translation group. Use the transported coordinates and allow all affine maps independently at every node. The same tuple procedure gives a comparison if one exists. A success and the recovered source group give the full coset, and exhaustive failure certifies emptiness. On the source-only promise use the least isomorphism in its coset modulo the recovered group.

One can weaken (1) by requiring only that on every chain under consideration the product of $p^{\min_P c(P)}$ over its imprimitive intervals be at most $(n+1)^A$. Test this on the surviving chains of the proposed $H$ using $T$ as in Section 4. The proof uses exactly this product. One can also test the product of the actual numbers of distinct retained translation groups, provided the individual lists themselves are produced within fixed polynomial caps. Testing on the true maximal chains alone would be insufficient for this argument, since the maximal chain of the unknown full group may be a nonmaximal chain of the guessed group.

No hypothesis is made about the order of the radical, the number of maximal solvable subgroups, or the availability of a group in advance. The bound on translation searches remains an extra condition beyond the square-sum degree assumption. Section 6 gives an alternative on primitive intervals alone.

## 6. Recovering the nonregular steps directly

**Theorem 2.** Keep transitivity of $R$ and the square-sum degree condition. Drop (1). Suppose there exists a maximal $G$-invariant chain for which
$$
    \sum_{i\ :\ \text{the local image of the radical stabilizer is regular}}
               d_i^3\log_2 p_i\le A\log_2(n+1),
        \qquad b_i=p_i^{d_i}.
$$
Then the same unambiguous recovery and comparison conclusions hold. No numerical condition on imprimitive intervals is required. In particular only the regular steps in **one** maximal chain have this extra charge. For a regular step with $d_i=1$ the unique translation subgroup can also be found directly.

**Proof.** Use the preliminary test of Section 3. For any passing word, consider one true primitive interval in the specified chain. Write $F$ for the true primitive local group and $V$ for its translations, as in Section 4. Take the origin $x$ and write the image of the radical stabilizer as $V\rtimes B$ where $B\triangleleft F_x$ is solvable. Let $S$ denote the local image of the proposed $T$-stabilizer. We know
$$
                    V\rtimes B\le S\le F
$$
even on an incorrect passing word, by (2). Set
$$
                 P=O_p(S),\qquad Q=P_x,\qquad
                 U=[P,C_{S_x}(Q)].
$$
Then $V\le P$ and $P=V\rtimes Q$. Since the centralizer acts trivially on $P/V$ we have $U\le V$.

If $B\ne1$ we claim **$U=V$**. The subgroup $O_p(B)$ is characteristic in $B$ and normal in $F_x$. As a $p$-group acting in characteristic $p$ it has a nonzero fixed vector, and irreducibility of $F_x$ makes it trivial. Both $B$ and $Q$ are normal in $S_x$, so $[B,Q]\le B\cap Q\le O_p(B)=1$. Therefore $B\le C_{S_x}(Q)$. But $[V,B]$ is a nonzero $F_x$-subspace of $V$ by faithfulness and normality, hence is all of $V$. This proves the claim.

Apply the formula deterministically on every candidate prime-power chain with local proposed orders within the affine bound. At each step offer $U$ when it is regular elementary abelian and normal in the proposed local $H$ action. As an alternative at any step with $P$ transitive, use the list in Section 2, filtered in the same way, charging $d_i^3\log_2 p_i$ for this alternative. Try all choices of alternatives within the budget, ignoring trials with missing candidates. A failed trial never rejects the entire word. There are at most $n$ sets of positions. Since $m(P)\le d_i$ and $\log_{p_i}|P_x|\le d_i^2$, the product of the list lengths is polynomial. All local calculations on the explicit groups and the affine tree intersections are polynomial by the square-sum condition. Require containment in $H$ as before.

On the specified true chain, at each nonregular step $B\ne1$ so the single computed group works. At a regular step $V$ occurs in the allowed list. Thus a trial forces $H=G$. Conversely all containment tests pass on the full group. This proves unique recovery, and Section 5 gives comparison using the recovered groups. $\square$

**A smaller search in the regular case.** Here is an optional improvement that also applies to the imprimitive interval test. When $P=O_p(S)$ is transitive, form $W$ as the normal closure in the local proposed $H$ action of $U$ and $Z(P)$. The local $S$ is normal there. In any desired candidate $V$ normal in that action and contained in $P$, both $U$ and $Z(P)$ lie in $V$. Indeed $P=VQ$ and $Z(P)$ centralizes the regular abelian group $V$. Thus $W\le V$. If $W$ fails to be elementary abelian and semiregular, this option needs no further search. Otherwise replace $m(P)$ by
$$
                     \log_p[P : \Phi(P)WQ]
$$
and include $W$ at the start of the normal-closure construction of Section 2. The same Frattini argument proves coverage, since the enlarged normal closure together with $Q$ surjects modulo $\Phi(P)$. The resulting trial bound is $|Q|$ to this smaller power. This search can be used with any fixed polynomial cap on the product of the trial bounds. A sufficient condition for the imprimitive interval version is the corresponding cap on **all** its tested chains for the true table. For Theorem 2 the original guaranteed regular-step budget needs no improvement of this kind.

