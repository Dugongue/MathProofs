# Bounding joint map depth by pairs along actual address paths

The defect of a fresh terminal relative to its own block can be much smaller than its defect in the entire passing group. We use the projections of actual bare addresses to keep the smaller parameter in a pairwise test for shortening maps. The test uses products of the two given subgroups. Neither has to be normal.

The setting is [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1), Chapters 58 and 61. We use [Recognition](Recognition.md), Corollary 1a, and the [comparison theorem](Comparison.md). The group estimate used below is [Relations](Relations.md), Lemma 13. All the transfer statements are conditional on the indicated results of the manuscript.

## 1. The pair criterion

Take the fresh keys of the actual comparison, with the initial slots, the bounded principal lists and all designated entering keys along their paths. Write $T$ for the passing group, $d$ for its initial displacement, and $K_y$ for the kernel of the whole reading at $y$. We use derived groups $T^{[i]}$, starting at $T$. For a block $\beta$ let $S_\beta$ be its physical path stabilizer in $T$. The labels are fixed under $T$. Let $h$ bound the original physical depth, let $w_0$ be an integer bound on the single rank increments of Lemma 58.6, and put

$$
 e=1+2w_0,\qquad r=3e^2-3e+1.
$$

At each key $y$ one may choose **one** reference $B_y$, a nonempty set of at most $a$ fresh keys on its path born no later than $y$, or no reference. A reference is located at the last block of its members. Use $K(B)=\bigcap_{u\in B}K_u$ and $K(\varnothing)=T$. Count a repeated reference only once. Denote by $m$ the maximum of one and the number of distinct nonempty references in any one list including its entrances.

Fix $b\ge1$, put $G=T^{[b]}$, and require the following conditions.

* For every key, $G\cap K(B_y)\le K_y$, using the empty set for no reference.
* For any two **different** nonempty references $B,C$ in the same list, $G\subseteq K(C)K(B)$.

The order of the two factors does not matter for this inclusion, by inversion. No requirement is imposed on two occurrences of the same reference. In particular the second condition is vacuous for a single shared reference.

**Theorem 1.** Write

$$
 c=b+6e^2h+r(1+\lceil\log_2 m\rceil) .
 \tag{1}
$$

One can retain all the indicated joint requirements for recognition, using at most $2w_0+c$ abelian steps per variable. In (1) the term $6e^2h$ can be omitted if $G$ already fixes the paths to the locations of the used references. The log of a sufficient block multiplier is

$$
 O_{A,a}\big((1+c+w\log(2+w))w^3z\big).
 \tag{2}
$$

This bound allows a choice of references without equivariance. It counts the extra joint variables in the point and locality estimates.

**Corollary 2.** With one different singleton $B_y=\{y\}$ for every key, the only hypothesis is $T^{[b]}\subseteq K_yK_z$ on the distinct pairs in a list. One can take

$$
 c=b+r(1+\lceil\log_2 m\rceil).
 \tag{3}
$$

Indeed, at a nonroot key $y$ let $u$ be the immediate entry of its birth block. The singleton test at $y$ contains $u$. Both $K_y$ and $K_u$ fix this physical path by Lemmas 61.9 and 61.11, so their product does too. At the root there is nothing to fix. This consequence of the address information removes the entire height charge. It also applies whenever the two reference kernels in this argument both fix the path and the references are distinct.

## 2. Defects measured from an earlier address

Suppose $\alpha$ is an ancestor of $\beta$ at distance $s\ge0$. If a reference $B$ is located at $\beta$, then

$$
 K(B)\le S_\beta,\qquad
 \operatorname{def}_{S_\alpha} K(B)\le 1+2(s+1)w_0\le (s+1)e .
 \tag{4}
$$

Here defect means the length of a subnormal chain. For the first claim take a member at the last block. Its kernel fixes its fresh point and thus the bare path by the projections of Definition 58.2 and Lemma 61.11. Labels are fixed.

For the second claim consider a member born at or below $\alpha$. The component map at its block of a tuple in $S_\alpha$ fixes the address of $\alpha$. Indeed, each intervening ratio group fixes its own entry and all its earlier bare projections. Thus the component map normalizes the terminal at the address of $\alpha$. The upper node is in the same original cover at all these components. The rank increase to the member's terminal is at most $(s+1)w_0$ by applying Lemma 58.6 to the successive bare entries and finally to the fresh point. Intersecting the component image with that upper terminal takes one normal step. The chart chain below it costs at most twice the rank increase by Lemmas 38.5 and 38.21. Pull back by component evaluation, which is a homomorphism by Lemma 61.6. For an earlier member use its own birth block, whose address is fixed by $S_\alpha$, and intersect its chain with $S_\alpha$. Intersect all the chains level by level, padding by repetitions. This proves (4).

We will also use the following form of Lemma 13 of [Relations](Relations.md). In an ambient group $S$, let $L,M$ have defect at most $e$ and $K$ defect at most $f$, with $e,f\ge1$. For $X$ normal in $S$,

$$
 X\subseteq LK\cap MK
 \quad\Longrightarrow\quad
 X^{[H(e,f)]}\subseteq (L\cap M)K,\qquad
 H(e,f)=2e-1+(f-1)(3e-2).
 \tag{5}
$$

In particular $H(e,e)=r$ and $H(e,f)\le 3ef$.

## 3. Locating the omitted subgroup

For every used reference $B$ located at depth $i$ in block $\beta$, we claim

$$
 T^{[b+6e^2 i]}\le S_\beta .
 \tag{6}
$$

Induct on $i$. The root is automatic. Let $u$ be the designated key entering $\beta$. If it has no reference then $G\le K_u\le S_\beta$. Otherwise write $C=B_u$ and let $\alpha$ be its location at depth $j<i$. The references are distinct by their latest blocks. They occur together on a test, since $B$ is used at some $y$ at or below $\beta$ and the singleton test there includes $u$.

Put $X=T^{[b+6e^2 j]}$. By induction $X\le S_\alpha$. Since $K(B)\le S_\alpha$, the pair condition gives, inside $S_\alpha$,

$$
 X\subseteq (K(C)\cap S_\alpha)K(B)
       \ \cap\ (G\cap S_\alpha)K(B).
$$

The first two left factors have defect at most $e$, by (4) and normality, respectively. The right factor has defect at most $(i-j+1)e$. By (5), after at most $3e^2(i-j+1)\le6e^2(i-j)$ more derived steps the term lies in

$$
 (K(C)\cap G\cap S_\alpha)K(B)
 \subseteq K_u K(B)\subseteq S_\beta .
$$

Here the first inclusion uses determination at $u$. This proves (6). In particular gaps between successive locations only incur their own length. There need not be any reference born at the intervening blocks.

## 4. Matching all the references in a list

Use $U=T^{[b+6e^2h]}$, or $U=G$ when the indicated paths are already fixed. Write $P_B=U\cap K(B)$. Each has defect at most $e$ in $U$ by (4) and (6).

First we put both factors of each pair inside **the same** $U$. For references $B,C$ on the list take the stabilizer $S$ at the later location, say that of $B$. Then $U\le S$ and $K(B)\le S$, so

$$
 U\subseteq (K(C)\cap S)K(B)\ \cap\ U K(B).
$$

Inside $S$, all three factors have defect at most $e$ by (4), intersection and normality. Applying (5) gives

$$
 U^{[r]}\subseteq P_C K(B)\cap U=P_C P_B.
 \tag{7}
$$

This first passage is important. A factorization of an element of $U$ in the whole group need not have either factor in $U$.

Put $N=T^{[c]}$. For a reference $B$ in the list combine the other $P_C$ by balanced pairwise intersections inside $U$ with $P_B$ as right factor in (5). An unpaired factor passes to the next round. At every round intersections still have defect at most $e$, and the current derived term is normal. Starting from (7) incurs at most $r$ for each of $\lceil\log_2 m\rceil$ additional rounds. Thus

$$
 N\subseteq\left(\bigcap_{C\ne B}P_C\right)P_B .
 \tag{8}
$$

The intersection is over the list and is $U$ when there is no other reference.

For arbitrary $x_B\in N$ on this list there is one $g\in U$ with $gK(B)=x_BK(B)$ for every $B$. Start with the identity, keeping $g$ in $P_B$ at each unfinished reference. To add $B$, use (8) on $g^{-1}x_Bg\in N$ and multiply $g$ on the right by the resulting factor in all the other $P_C$. The new coset at $B$ is $x_BK(B)$ since the old $g$ was in $P_B$. Every other coset is unchanged. This proves the assertion, without claiming $g\in N$.

## 5. Why the joint readings survive

Use $Q=T/N$ with quotient map $\pi$. At each reference use a helper value modulo $\pi(K(B))$ and at each key use the joint value modulo

$$
 \pi(K(B_y)\cap K_y).
$$

Require each original list to have a common representative in $Q$ and require consistency between a joint value and its helper, as in Section 2 of [Joint readings](Reference.md).

Choose one exact lift of each helper value for the entire assignment. For a list lift its representative to $t\in T$. For each used reference a right correction $x_B\in N$ takes $tK(B)$ to the chosen exact lift. Take $g$ of Section 4 for this list. The tuple $tg$ realizes all the chosen lifts and has the required initial values since $U\le G\le\ker d$. It also retains the joint reading at every $y$ in the list. In fact if $B=B_y$ is nonempty then

$$
 x_B^{-1}g\in U\cap K(B)\le K_y,
$$

so $g\in N(K(B)\cap K_y)$. With no reference $g\in G\le K_y$ by hypothesis. This step uses a single reference per key, which can itself have several members.

At two adjusted representatives containing $y$ the right difference lies in

$$
 K(B_y)\cap N(K(B_y)\cap K_y)
   =(N\cap K(B_y))(K(B_y)\cap K_y)\le K_y .
$$

All exact readings at each key therefore agree, including the entering readings. Corollary 1a of [Recognition](Recognition.md) gives the true initial output. Every genuine tuple gives the required projected assignment in the other direction.

For clarity, no surjectivity of $N$ onto a product of helper sets has been assumed. In applying the tree construction, use the strengthened subgroups directly. Let $H_\beta$ intersect $K(B_u)\cap K_u$ for all entries $u$ to $\beta$ in the chosen presentation. Use $\pi(H_\beta)$ at that copy and intersect $H_\beta$ with the exact joint kernel **before** projecting at a variable. Use the same rule with $K(B)$ at helpers. This only strengthens the tests just proved sufficient and gives precisely the required child subgroup at an entry. All genuine tuples still act. One need not identify the intersection of projected subgroups with the projection of their intersection.

The path and name tags of Section 4 of [Joint readings](Reference.md) allow all operating translates, using only the bounded new list at a variable. The operand bound in the comparison theorem is at most $a+1$. The chain from $H_\beta$ to the joint endpoint before projection has defect at most $1+2w_0$ by (4) on the new operands at their own or earlier blocks. Its image has the same bound and the group upstairs in $Q$ has derived length at most $c$. The abelian flag bound of Section 5 of that note gives $2w_0+c$ steps. Applying the comparison theorem proves (2). $\square$

## 6. Scale and limitation

Here $m$ is at most the principal length plus the physical height. In the field regime of Chapter 54, $e=O_A(w)$, $w=O_A(\sqrt{x/z})$ and $h=O_A(\sqrt x)$. Hence (1) has overhead $O_A(x^{3/2}/z)$ above $b$, and (3) only $O_A((x/z)\log(2+x))$. In particular $b=O_A(x^{3/2})$ suffices for log block multiplier $O_{A,a}(x^3/\sqrt z)$ in either case. One can use the smaller cost of [Joint readings](Reference.md) directly for a single shared reference.

This is a reduction of the uniform depth question to pair products and determination. It does not bound the least possible $b$ in all actual comparisons. For example, if identical kernels recur and their common action has high derived length, treating them as different singleton references makes the pair test expensive. Grouping them can help, but other overlapping actions need not have a bounded common reference. No uniform saving in the graph exponent follows from this calculation.
