# Two actions on a prime number of equal cells

Let $P$ be an increasing isomorphism-invariant property of simple graphs on $n$ vertices. Assume $P$ is nonconstant. Write $aK_b$ for a disjoint union of $a$ copies of a clique. Write $D(P)$ for worst-case deterministic adjacency-query depth. The statements also apply to $P^\vee(G)=1-P(\overline G)$.

## 1. A forced asymmetry

**Theorem.** Let $n=qQ$ where $q$ is a prime and $Q\ge2$ a prime power. Suppose that $P$ accepts $C_n$. If $P$ is nonevasive then
$$
                      P(qK_Q)=0,\qquad P(QK_q)=1.                 \tag{1}
$$
It suffices to assume that $P$ accepts every connected circulant at this order when $\gcd(q,Q)=1$. For $q$ and $Q$ powers of the same prime, evasiveness holds unconditionally by the prime-power theorem.

**Consequences.**

* For $n=2Q$, every such $P$ accepting $C_n$ is evasive. More generally it suffices that $P$ accepts the crown graph $K_{Q,Q}$ minus a perfect matching and the graph consisting of two $Q$-cliques joined by a perfect matching, for $Q\ge3$.
* At $n=qQ$, every such $P$ accepting $C_n$ and rejecting $QK_q$ is evasive. This includes every property accepting $C_n$ for which acceptance requires some component of order greater than $q$. Acceptance of both $C_n$ and $qK_Q$ also suffices.
* When $Q$ is prime, interchanging the factors proves evasiveness with the cycle hypothesis alone, as in the [divisor proof](Divisors.md) and [spanning-cycle proof](Witnesses.md).

## 2. Fixed sets and an extra prime

We use the [signed fixed-set test](Divisors.md) from the [Kahn–Saks–Sturtevant argument](https://doi.org/10.1007/BF02579140). For a group with normal prime-power subgroup and cyclic quotient acting on a nonevasive property, the sum over rejected invariant inputs, with sign $(-1)$ to the number of chosen edge orbits, is zero.

If a cyclic group of prime order $q$ normalizes this action and preserves the property, the same conclusion holds modulo $q$ for the enlarged action. Group terms under the extra symmetry. Each nonfixed orbit has $q$ terms of equal sign. On fixed terms the new sign agrees with the old for odd $q$ because every fiber of the orbit merger has odd size. For $q=2$ the signs agree modulo two.

## 3. Independent translations

Use $q$ cells indexed by $\mathbb Z/q$, each labelled by $\mathbb F_Q$. Take all independent additive translations in the cells. Rotate the cells, multiplying by a primitive field element upon wrapping around. The quotient by the translations is cyclic. Taking the $q$th power of the rotation shows that the internal edges form one orbit $I=qK_Q$. Each nonzero cyclic distance between cells gives one complete cross orbit. Because $q$ is prime this orbit contains a spanning cycle. Traverse the cells repeatedly in distance order, using a fresh vertex at each visit and closing after $Q$ laps. At $q=2$ the orbit is $K_{Q,Q}$.

Every nonempty selection involving a cross orbit is accepted. The empty selection contributes one, so $I$ must be rejected. The same argument applies when all connected circulants are accepted, since each cross orbit admits a cyclic relabelling.

## 4. Diagonal translations

Use the **same** affine permutation $x\mapsto ax+b$, $a\ne0$, in all the cells. This affine group has a normal additive group with cyclic quotient. Include the commuting $q$-cycle of cells without a twist, taking the signed test modulo $q$. The orbits are $I$ and, for each nonzero distance up to sign $h$,
$$
 D_h=\{\text{links at distance }h\text{ with equal labels}\},
 \qquad
 O_h=\{\text{links at distance }h\text{ with distinct labels}\}.
$$
The affine group is transitive on ordered pairs of distinct labels. Each displayed graph is invariant under arbitrary simultaneous permutations of the labels. In particular all invariant graphs are circulants for coprime $q,Q$ by taking a $Q$-cycle of labels and a $q$-cycle of cells together.

Both $O_h$ and $I\cup D_h$ have spanning cycles, apart from the already settled order four for $O_h$.

* For $O_h$, number cells in steps of $h$ and temporarily label their vertices by $\mathbb Z/Q$. Visit cell $i$ in lap $j$ at label $j+t_i$, with $0\le j<Q$. For odd $q$, take offsets $0,1,0,1,\ldots,0$. For $q=2$ and $Q\ge3$ take $0,2$. Successive labels are different, also across laps and at the closing link. Every vertex occurs once.
* For $I\cup D_h$ with $Q\ge3$, give the successive links around the cell cycle labels with consecutive labels distinct, including at the closing junction. Three labels suffice. For two cells take two distinct labels for the outward and return links. In each cell traverse its clique by a spanning path between its incoming and outgoing labels. Join the paths by the equal-label links. When $Q=2$ and $q$ is odd, go through all the cells in one label and return in reverse order in the other, switching labels inside the two end cells.

Thus the only possible rejections are $I$ alone and selections of the $D_h$ alone, including the empty one. The $I$ and empty terms cancel. If $QK_q=\bigcup_hD_h$ were rejected, every nonempty selection of the $D_h$ would be rejected, contributing $-1$ modulo $q$. This proves (1).

At $q=2$, (1) contradicts the [perfect matching theorem](Witnesses.md). For the two-graph variant in Section 1, the crown is already a subgraph of the complete cross, and the only mixed graph needed in this argument is the union of $I$ with the vertical matching.

## 5. A constraint without any cycle hypothesis

Let $n=2Q$, $Q\ge3$, and write $M$ for the vertical matching, $O$ for the crown, $I=2K_Q$ and $B=K_{Q,Q}$. Nonevasiveness would require
$$
  P(M)=0,\quad P(\overline M)=1,\quad
  P(I)+P(B)=1,\quad P(O)+P(I\cup M)=1.                         \tag{2}
$$

Indeed the first two follow from the matching theorem and duality. The independent action has two orbits and gives the third equality. The diagonal action modulo two gives
$$
     -P(I)-P(O)+P(I\cup M)+P(B)+P(\overline M)-P(K_n)
        \equiv 0\pmod2 .
$$
Here one may sum accepted assignments since the sum on the whole cube vanishes. It follows that $P(O)$ and $P(I\cup M)$ are **opposite**. Monotonicity gives $P(O)\le P(B)$ and $P(I\cup M)\ge P(I)$. Consequently, on the entire three-orbit cube in Section 4 the answer must be one of just three functions. It can equal the bit for $I$, the bit for $O$, or the majority of the three bits. This follows by listing $(P(I),P(O))=(1,0),(0,1),(0,0)$ and using (2) on the complementary pairs.

There is a further restriction in the majority case. Keep the diagonal affine action but omit the swap of the cells. Its four orbits are the two individual cliques $I_1,I_2$, the matching and the crown. All singletons are rejected and all triples are accepted, since every triple contains a winning pair of the three-orbit cube or the union $I_1\cup I_2$ together with another orbit. Among pairs, $I_1\cup I_2$ is rejected and $M\cup O$ is accepted. Write $u=P(I_1\cup M)$ and $v=P(I_1\cup O)$. Cell exchange permits either subscript. The exact signed sum becomes
$$
            1-4+1+2(1-u)+2(1-v)=0,
            \qquad u+v=1.
$$
Both possibilities are retained. These necessary conditions on the test graphs do not imply that an extension to a nonevasive property exists.

## 6. An odd-order matching criterion allowing other witnesses

Here is a different use of the same fixed-set transfer. Let $n$ be odd, $n/3<k\le (n-1)/2$, $k\ge3$, and set
$$
                 m=2k-2,\qquad t=n-m .
$$
Then $3\le t\le k+1\le m$. Suppose $P$ accepts a $k$-edge matching and rejects $K_m$, both padded with isolates. Each of the following additional conditions suffices for evasiveness.

1. $t\ge k$.
2. $P$ rejects the join of $K_t$ with an independent $m$-set.
3. More generally, for every bipartite graph between the two sides that is regular on each side separately, adding all edges inside the $t$-side leaves the answer unchanged.

Condition 2 holds if every accepted graph has vertex cover number greater than $t$. Thus one may add arbitrary further minimal witnesses with at least $2k-1$ nonisolated vertices and vertex cover number greater than $t$ to the $k$-matching property. For $t=3$ the [three-point argument](Witnesses.md) dispenses with all three additional conditions.

**Proof.** Use $k-1$ pairs on the $m$-side and independent flips inside the pairs. Generate the cyclic quotient by simultaneous one-step rotations of the pairs and the $t$-side. Take any prime $\ell\mid t$ and impose the full $\ell$-part of the cyclic rotation group on the $t$-side alone, now working modulo $\ell$. The extra rotation group commutes with the original group. The argument of Section 2 applies to a prime power as well, since nontrivial orbit lengths are multiples of $\ell$ and all lengths are odd.

Let $A,B,C$ be the choices of orbits within the $m$-side, within the $t$-side, and across respectively. All three orbit families are nonempty. Every nonempty $A$ supplies a matching of size $k-1$ by the [pair construction](Witnesses.md). With any nonempty $B$ this supplies the required $k$ edges. The same is true with any nonempty $C$. Indeed, every vertex on the $m$-side then has at least $\ell$ neighbors across, by the extra rotation. Replace one matching edge by two disjoint cross edges at its endpoints.

An assignment with $A$ alone is rejected by the clique assumption. These nonempty choices contribute $-1$. For $A$ empty and $C$ fixed, summing over $B$ gives zero. Under condition 2 or 3 this follows by monotonicity, since each cross choice is regular separately on each side. Under condition 1, empty $C$ gives rejection for every $B$ since $t\le m$. For nonempty $C$ the bipartite graph matches all $t$ vertices into the $m$-side by Hall's theorem. Indeed the ratio of the degree on the $t$-side to that on the $m$-side is $m/t\ge1$, so counting edges at any subset gives Hall's inequality. This already supplies the required matching. Thus the total is $-1$ modulo $\ell$, impossible.

Together with the even-order criterion, this recovers evasiveness for the individual property of having matching number at least $k$ for all $1\le k\le\lfloor n/2\rfloor$. For odd $n$ with $k\le n/3$ every single cyclic difference supplies $k$ edges in a matching, since cycles of length at least three can match at least a third of their order in edges. The small remaining odd orders are prime. This individual result has a much stronger antecedent in the homotopy description by [Linusson, Shareshian and Welker](https://arxiv.org/abs/math/0410345). The use here is the freedom to change the property on graphs outside the specified tests.
