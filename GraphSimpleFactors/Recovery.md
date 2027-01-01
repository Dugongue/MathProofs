# Detecting the full nonabelian socle by centralizers

Let $G$ act faithfully on $n$ points and have trivial solvable radical. Write $N=\operatorname{Soc}G$, the product of its nonabelian simple factors in the socle. Consider **any** proposed internal direct product $H=\prod_{i\in I}U_i\le G$ of nonabelian simple groups. The empty product is allowed. We do not assume $H\le N$, nor that it preserves the individual factors of $N$.

For the sets $J$ covered at cost five in [Activity](Activity.md) put
$$
          L_J=\prod_{i\notin J}U_i,\qquad C_J=C_G(L_J).
$$
The family includes $J=\varnothing$, with $C_\varnothing=C_G(H)$.

**Theorem 3.** One has $H=N$ if and only if
$$
 C_\varnothing=1,\qquad C_J\le N_G(H)\quad\text{for every listed }J .
$$
Indeed the groups $C_J$ together generate a group containing $N$, for every proposal. The number of tests is polynomial. Computing a centralizer inside an unknown graph group is a separate issue treated [below](Centralizers.md).

## 1. Identifying one true factor up to a pair

Fix a true simple factor $T$ of $N$ and a point $x$ moved by it. There is $y\ne x$ in $Tx$ such that at most two factors conjugate to $T$ in $G$ can send $x$ to $y$.

Let $D=N_x$. If its projection to $T$ is proper, choose $t$ outside that projection and take $y=tx$. If an element $s$ of another factor sent $x$ to $y$, then $s^{-1}t$ would be in $D$, impossible.

If the projection is full, $T_x=D\cap T$ is normal in $T$, hence trivial. Choose any $y\ne x$ in $Tx$. For another conjugate factor $T'$ the subgroup $T\cap(DT')$ is normalized by $D$, hence by $T$ through projection. If $T'$ sends $x$ to $y$, this subgroup is nontrivial, thus all of $T$. Since $DT'=T'D$, this gives $Tx\subseteq T'x$. Both orbits must coincide and both actions there are regular by equality of orders. The image of $T'$ is then the whole centralizer of the regular $T$-action, as a commuting permutation is determined by the image of one point. Two different such mates would commute with one another while inducing the same nonabelian group there. This proves the bound, including diagonal actions.

Remove from the proposal all factors in $A(x)\cup A(y)$. The remaining product fixes $x,y$ and so permutes the at most two possibilities. It is perfect and therefore normalizes $T$. Its conjugation action on $T$ is inner by the Schreier theorem that [outer automorphism groups of finite nonabelian simple groups are solvable](https://homepages.math.uic.edu/~smiths/talkv.pdf#page=25). Denote the homomorphism giving these inner actions by $b$, using the trivial center of $T$.

## 2. Generating the factor within the remaining budget

It suffices to find generators of $T$ each commuting with the factors left after some further deletions of fractional cost at most three. Different generators can use different deletions.

When $T_x=1$, for any $t\in T$ also remove $A(tx)$. A remaining element $g$ fixes $x,tx$, so $(gtg^{-1})x=tx$. Regularity gives $gtg^{-1}=t$.

Now suppose $T_x\ne1$. Its normalizer in $T$ is proper by simplicity. Choose a maximal proper subgroup $M$ containing that normalizer. The action on $\Lambda=T/M$ is primitive and faithful. For any remaining element $g$ after the two initial deletions, if $g$ fixes $vx$ then $b(g)$ normalizes $T_{vx}=vT_xv^{-1}$, so fixes $vM$ by left multiplication. Thus a factor whose inner image moves $vM$ is active at $vx$.

Use the minimal degree theorem of [Liebeck and Saxl](https://doi.org/10.1112/plms/s3-63.2.266), in the form recorded [after Theorem 3.2 here](https://www.renyi.hu/~maroti/SelectedTopics.pdf#page=4). Either every nonidentity element moves at least a third of $\Lambda$, or the simple group acts as an alternating group on subsets. In the product-action exception the normal product of alternating groups must be the simple group itself, leaving one coordinate.

* In the first case place weight $3/|\Lambda|$ on one representative vertex $vx$ per $vM$. Every remaining factor acting nontrivially by conjugation has weight at least one on its activity set. Delete all of these. The surviving product centralizes $T$.
* In the second case use $k$-subsets of $m$ letters with $k\le m/2$ by complementation. For each triple $a,b,c$ choose $k-1$ other letters $Z$. Take the three subsets formed by adjoining one of $a,b,c$ to $Z$. Delete factors active at one representative vertex for each of these points of $\Lambda$. The remaining inner images stabilize the three subsets individually, hence fix $a,b,c$ and centralize their three-cycle. Such cycles generate the group.

Together with weight one on each of $x,y$ this costs at most five. Neither the true factors nor $M$ nor the witnesses to this argument need to be known when listing the subsets.

## 3. Uniqueness

This proves the generation assertion. Necessity of the tests for $H=N$ follows from normality and $C_G(N)=1$. Conversely the tests imply that $N$ normalizes $H$. The intersection is normal in both, so is a subproduct of $N$. Its complementary subproduct in $N$ is $H$-invariant since $H$ permutes the factors of $N$. Its commutators with $H$ lie both in that complement and in the intersection. Hence it centralizes $H$ and is trivial. Now $N\le H$, and a complementary subproduct in $H$ centralizes $N$, so is also trivial. This proves Theorem 3. $\square$

**Shorter special cases.** If each true factor has a free point, meaning a point with trivial stabilizer in that factor, unions of at most three vertex activity sets suffice by the regular case. If $G/N$ is solvable and the permitted simple types form an antichain under embeddings, only the empty set and individual factor deletions are needed. Indeed every proposal using these types lies in $N$ by perfection. At any true factor at most one proposed factor projects nontrivially, since a nontrivial projection is then onto and the images commute. Deleting that one factor puts the true factor into the centralizer. Both shortcuts use promises on the truth, with the type restriction also checked on proposals in the latter case.
