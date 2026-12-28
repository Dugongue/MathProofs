# Which whole maps can be shortened?

A large group may have small images on the data needed in a graph comparison. We give a sufficient condition for dropping part of a whole map, allowing dependent choices at several keys. The condition is a family of inclusions between subgroups of the original passing group. It can be checked without knowing an assignment or choosing an origin for any map. Only the uncut recognition implication needs the inclusions.

We use the setting of [the transfer theorem](Transfer.md), with numbered chapter references to [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1). We keep the stated dependencies of that theorem.

## 1. A lifting criterion

Let $U\le T$ be stable under the operating transports, with $d(U)=d(T)$, where $d(t)$ abbreviates $d(t_0)$. Taking $U=T$ is always allowed. Work inside $U$ and set $K_y=\{t\in U:t_v\in D\}$ for $y=(\beta,v,D)$. Choose subgroups

$$
 K_y\le B_y\le U
$$

transported with the occurrences. Keep $B_e=K_e$ at designated entering keys. Read the left coset modulo $B_y$ at the other occurrences. A test $A$ means an entire augmented list, with key set $Y_A$ and listed initial slots $I_A$. Put

$$
 P_A=\ker(d_{I_A}|_U),\qquad
 K(S)=\bigcap_{y\in S}K_y,\qquad B(S)=\bigcap_{y\in S}B_y .
$$

Empty intersections mean $U$. Repetitions can be omitted in each intersection.

Partition the keys to be shortened into nonempty sets $C_1,\dots,C_m$ and order these sets. At step $i$, let $E$ be all exact keys, including those restored in earlier steps. Let $F$ be all keys still to be restored after this step. Choose a test $A_i$ containing $C_i$ and a set $G_i\subseteq Y_{A_i}\cap E$. For each test $A$ meeting $C_i$ in $D_A=Y_A\cap C_i\ne\varnothing$, require $G_i\subseteq Y_A$ and

$$
 K(G_i)\cap B(D_A)
 \ \subseteq\
 \bigl(P_A\cap K(Y_A\cap E)\cap B(Y_A\cap F)\bigr) K(D_A).
 \tag{1}
$$

The product on the right is a set product. The order and the tests $A_i$ need no equivariance. They appear only in the proof of recognition. The singleton case can always use the singleton augmentation as $A_i$, taking earlier prerequisites as $G_i$.

**Proposition 1.** Suppose (1) holds. An uncut assignment of the shortened readings and initial outputs with a representative in $U$ on every test lifts to an original uncut witness with the same initial outputs.

**Proof.** Maintain one representative for each test, agreeing with all exact and all remaining coarse readings there and giving the requested initial values. At step $i$ take the current representative $b$ of $A_i$ and choose $bK_y$ at all $y\in C_i$. This fixes a *joint* choice. For any test meeting $C_i$ take its current representative $g$. The element $g^{-1}b$ is in $K(G_i)\cap B(D_A)$ by agreement on the common operands. By (1) write $g^{-1}b=uv$ with $u$ in the parenthesized intersection and $v\in K(D_A)$. Replace $g$ by $gu$. It gives exactly $bK_y$ at the required new keys, preserves every earlier reading there, and leaves both the future coarse readings and the listed initial values unchanged. Tests disjoint from $C_i$ retain their representatives. This proves the invariant.

Finally all designated keys on each entering path have common exact values across tests, so they determine the physical targets consistently, using the unchanged labels. Every augmentation includes these keys. Thus the restored readings with those targets are an original witness. $\square$

The criterion also allows a whole class of occurrences with identical pairs $(K_y,B_y)$ to be treated as a single key. In that case impose equal coarse readings in the uncut problem, or deduce them from common tests connecting all those occurrences by pairs. Then take any test meeting the class as $A_i$, with $G_i$ present there and in every test meeting the class. A common choice $bK_y$ works for the entire class, by the same proof. Below we use only equality deduced from pair tests.

## 2. Cost after lifting

**Theorem 2.** Under the conditions of Proposition 1 the logarithmic block estimate (1) of the transfer theorem holds with

$$
 L_\beta^{\rm new}=\max_{y\text{ born at }\beta}
 \lambda(U_\beta,U_\beta\cap B_y),\qquad U_\beta=U\cap H_\beta,
$$

where $H_\beta$ is the exact entering subgroup in $T$. In particular one can minimize the uniform bound over these choices.

**Proof.** Use $U$ as the acting group of tuples throughout the construction of [coset trees](Trees.md) and $B_y$ at the leaves. The diagonal diagrams are still transitive under their defining group. At the identity diagrams Proposition 1 restores exact maps. Conversely each element of $U$ acts simultaneously and every true initial output occurs this way. This proves recognition. No lifting from an inherited cut is required.

The unmodified entering keys give the same physical attachments, with copy subgroups $U_\beta$. The point estimates of Lemma 2 in the transfer theorem apply by restriction and enlargement of the lower endpoint. In particular all the coefficient filtrations are compared on intervals ending above $U_\beta\cap K_y$. At a completed test choose its common indexing element $a\in U$. For the frame estimate at a shortened principal leaf use the auxiliary exact point

$$
 (y,a(U_\beta\cap K_y)).
$$

Its short point estimate holds in the same copy. The perfect lift there fixes the shortened point and all the compatible prerequisite leaves of this particular diagram by the argument of Lemma 4 in the tree construction. A different diagram may use a different frame. At an entering leaf the point is already exact, so the same lift still works for *all* compatible diagrams there. Thus both the end test and the child transition have the same costs. The rank estimates and the rest of the proof are unchanged. $\square$

## 3. Removing arbitrarily long derived series

Here is a nonzero output for which even changing the passing subgroup alone cannot give a short exact series. The inclusions (1) give at most one step. We include details to distinguish the loss of map information from a claim of independent correction of all the sites.

Start with the notation of Section 5 of [Abelian steps](Depth.md). Thus $I=V\setminus\{0\}$ for $V=\mathbb F_2^n$, $S=\mathrm{SL}(V)$, $R$ is a nontrivial finite $2$-group, $M=V^{I\times R}$, and $L$ is the kernel of the total sum to $R_{\rm ab}$ on $R^I$. Enlarge the passing group and cover to

$$
 T=M\rtimes R^I,\qquad G_0=T\rtimes S.
$$

Use $C=K_0=T$ with one component and a dummy root address in a single physical block. Use the same high cover and the operating lift $S$. The stable derived subgroup remains $B=(M\rtimes L)\rtimes S$, since it is perfect and the quotient is abelian. For $f\in I$ let

$$
 L_f=\{r\in L:r_f=1\},\qquad
 M_{f,h}=\{m\in M:m(f,h)=0\}.
$$

Use the fresh records of the coset action at the perfect subgroup $(M_{f,1}\rtimes L_f)\rtimes S_f$, where $S_f$ fixes $f$. The interval computation in [Abelian steps](Depth.md) still applies. Indeed the new top group of the chart is the same $B$, and the extra static quotient adds no moving factor. Every perfect subgroup is inside $B$. The only proper intermediate node for this record is $(M\rtimes L_f)\rtimes S_f$. Its translates at a fixed $f$ give the same intermediate kernel. The log orbit size is at most $2n+2\log_2|R|$, so use $n$ large compared with $\log_2|R|$ and the chart room. The entire key list has the following types of exact kernels.

| Key | Exact kernel in $T$ |
| --- | --- |
| Top | $M\rtimes L$ |
| Intermediate at $f$ | $M\rtimes L_f$ |
| Bottom at $(f,h)$ | $M_{f,h}\rtimes L_f$ |

For the last row, conjugation by the base $R^I$ changes the slot in the fibre at $f$. Conjugation by a function in $M$ does not change the kernel, since $L_f$ fixes that whole fibre. Several bottom names can have the same kernel. All the indicated slots occur.

Fix the principal list length $\ell\ge 2$. Specialize to $R=P^b$ with $P$ any nontrivial finite $2$-group and $b\ge\ell$. For $t=(m,r)\in T$ write $\bar r_i=(a_{i,1},\dots,a_{i,b})$ over $P_{\rm ab}$. For every $i\in I$ take the following $b+1$ separate initial slots.

$$
 a_{i,1},\quad a_{i,2}-a_{i,1},\quad\ldots,\quad
 a_{i,b}-a_{i,b-1},\quad -a_{i,b}.
$$

The scalar permutes the indices and acts trivially on each value. These positions are high points through the scalar with log orbit at most $n$. The joint output is exactly the subgroup with sum zero at each $i$. Every projection onto at most $\ell$ slots is surjective, since a missing value can enforce each sum. Thus short tests of initial outputs alone miss the equation.

For recognition, the intermediate key at $i$ reads $r_i$ and the total abelian sum on $I$. A pair consisting of this key and one output slot at $i$ forces that slot to take the corresponding value displayed above. The same intermediate reading is used in every pair. This gives every required sum equation. Conversely the first $b$ slots recover $\bar r_i$ by partial sums and arbitrary such abelian coordinates can be lifted independently.

For any subgroup $U$ giving this output, its projection to $R^I$ maps onto the whole abelianization. It must equal $R^I$. Indeed a proper subgroup of a finite $2$-group lies in a maximal subgroup, which is normal of index two and contains the derived group. Consequently even the intermediate exact map at $f$ has an image surjecting onto $R$ for every such $U$. Its abelian length is at least the derived length of $R$.

Now take $U=T$ and keep the top exact. At every intermediate and bottom key at $f$ use

$$
 B_f=\{(m,r):r\in L,\ \bar r_f=0\}.
$$

These are transported normal subgroups with abelian quotients.

**Intermediate restoration.** Restore one intermediate index $f$ at a time with the top as the common earlier key. For a test meeting $f$ and $b\in B_f$, its $R$ coordinate at $f$ lies in $R'$. Place this coordinate at $f$ alone in a new element $u$ with zero function. It fixes all initial slots, lies in every coarse subgroup, and fixes every other intermediate exact map. As $u^{-1}b\in M\rtimes L_f$, this proves (1).

**Bottom restoration.** Treat bottom occurrences of the same pair $(f,h)$ together as permitted after Proposition 1. Any two are tested together. Use the intermediate key at $f$ as the common earlier key. For $b$ in its exact kernel take $u$ to be the function supported at $(f,h)$ with the same value as $b$ there, with trivial group coordinates. It fixes all initial slots and all intermediate maps, fixes the exact bottom maps at different pairs and belongs to all remaining coarse groups. The element $u^{-1}b$ lies in $M_{f,h}\rtimes L_f$, as required.

Thus $L^{\rm new}\le 1$ for groups of unbounded derived length. The output equation can involve arbitrarily many slots at a common index. Its purpose is to exhibit an unbounded separation of two parameters for the **same** joint tests with nonzero output. It supplies no worst-case lower bound for graph isomorphism.
