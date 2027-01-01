# Distinct sets of active factors

This gives a second family without the power-of-two or terminal-action conditions. Assume $G=\operatorname{Aut}X$ is transitive and radical-free, with intransitive socle $N$. Assume the following description of $N$ exists.

* There are $k\le C\log_2 n$ factors for a fixed constant $C$. They are alternating groups on alphabets of sizes $m_i\ge7$, possibly different.
* Each socle orbit is an entire product of the alphabets in a subset $S$ of the factor names. The corresponding factors act independently and naturally, using the same alphabet for a name throughout. All other factors fix the orbit pointwise.
* Distinct orbits have distinct subsets $S$.

Thus vertices are partial words, one letter in each position of the support $S$ and blanks elsewhere. Every factor occurs. The supports have equal cardinality by transitivity and the permutation of factors under conjugation. There is no supplied support family or alphabet size. No upper bound on the induced orbit group is required.

**Theorem.** On this promise there is exactly one successful polynomial-time word recovering $N$ and $G$. On pairs there is one such word for the comparison coset, including the empty answer.

## 1. Tests

Guess just a product $H$ by its canonical factor tables. Check precisely the displayed conditions for $H$, including injectivity of the vertex-to-word map and full Cartesian products. Require uniform support cardinality. Use the stabilizer subgroups as letters and the connectivity test on individual factor orbits of [PowerTwo, Section 2](PowerTwo.md#2-the-certificate-and-its-tests), allowing all degrees at least seven. Require simultaneous symmetric letter changes on each coordinate. These hold for the truth by the same connectivity and double transitivity proofs. The two-coordinate test there is replaced by the following one.

For every subset $W$ of at least two proposed names, consider words using at least one name of $W$. Write each as a pair of patterns on $W$ and its complement, including blanks. Reject if both statements hold.

1. The pairs present form the full Cartesian product of their two projections.
2. Every transposition of the occurring first patterns, keeping the second pattern unchanged and fixing all words disjoint from $W$, is a graph automorphism.

This is polynomial since the number of subsets is at most $n^C$ and the patterns are taken from actual words.

For the truth, suppose first that some support contains two names $i,j\in W$. Exchange two first patterns from that support differing just at $i$. Two words differing only at $j$, with one having the first pattern being exchanged, now differ in two positions. This violates within-orbit Hamming distance preservation by the normalizer of $N$. If no two names of $W$ ever occur together, exchange a pattern containing $i$ with one containing a different $j$. Under condition 1 a word using the first pattern leaves its support, while another word of the same support with a different $i$-letter stays fixed. This splits a true orbit, also impossible.

## 2. No proposed factor moves a true name

Every graph automorphism acts by permuting the true names and relabeling their letters consistently. Indeed conjugation transports the point stabilizer subgroups defining each alphabet, and the true supports identify their orbits. In particular an element fixing a support and all its words fixes each name of the support and its letters, by independent variation.

Let $U=A_b$ be a proposed factor, $b\ge7$. Each of its vertex orbits is either fixed or natural. Write $B_S$ for the true orbit on $S$. If $U$ moves $S$, then for every $x\in B_S$ we have $U_x\le U_S<U$. Each $U_x$ is a natural point stabilizer, hence maximal, so $U_x=U_S$ for every such $x$. In particular $U_S$ fixes the entire orbit pointwise.

Suppose $U$ moves a true name $h$, with name orbit $Q$. We claim that it moves every $S$ containing $h$. Otherwise $Q\subseteq S$. Each of the $b$ natural point stabilizers $A_{b-1}$ in $U$ fixes at most one point of $Q$. Indeed if it fixes a point it is the full stabilizer there by maximality. It is self-normalizing, so the same subgroup cannot stabilize another point of that transitive set. Also $|Q|\ge b$, since a nontrivial action of $A_b$ is faithful and $|A_b|>(b-1)!$. Each such $A_{b-1}$ therefore has a nontrivial orbit on $Q$ of size at least $b-1$ by the same order argument.

All letters in $Q$ use a common alphabet size $m\ge7$. On any orbit of names under a stabilizer, the letters of a word fixed by it are determined by one letter there, even with twists. Each stabilizer thus fixes at most the fraction $m^{-(b-2)}$ of $B_S$. Since $b\,m^{-(b-2)}<1$, some word is fixed by none of the natural stabilizers. This contradicts the proposed action. The same argument shows that whenever $U$ preserves $S$ it fixes every name of $S$.

We have proved that whenever $h$ is moved and $h\in S$, the group $U_S$ fixes all names in $S$ and equals $U_h$ by maximality. Thus $U_x=U_h$ on the entire region where $h$ is active. Also $S\cap Q=\{h\}$ by the one-fixed-point bound.

Now take another proposed factor $V$ fixing $h$ as a name but acting nontrivially on its alphabet. The letter action is faithful by simplicity. It cannot move any support containing $h$, since the nontrivial point stabilizer just found for a moved support would act trivially on every $h$-letter. On each such support $V$ fixes all names. It can act nontrivially on just one alphabet there. In fact every nontrivial letter orbit is an equivariant image of a natural vertex orbit and hence natural by primitivity. Two nontrivial letter actions would allow independent choices of letters with distinct natural point stabilizers. The stabilizer of the resulting word would be contained in their proper intersection, impossible.

Thus throughout the region using $h$, this $V$ acts only at $h$. Its restriction there, extended by the identity, preserves the graph by the true simultaneous letter symmetries. Connectivity of the individual $V$-orbit graph forces all its motion to be in that region. But $V$ commutes with $U$, and some element of $U$ takes the region to a disjoint one since $h$ and its other translates never occur together. This is a contradiction.

Finally, varying the letter at $h$ leaves **every** proposed factor stabilizer unchanged. For factors moving $h$ this was proved using $U_x=U_h$. Factors fixing $h$ act trivially there by the preceding paragraph and act on all other positions independently of its value. The proposed word would fail to distinguish the resulting vertices. This proves the claim that all proposed factors fix every true name.

## 3. No amalgamation or subdivision

Every proposed factor now acts on at most one true alphabet per support by the two-letter argument above. If it acted on two different alphabets their regions would be disjoint, and restricting to one would again preserve the graph, contradicting connectivity. Consequently each proposed factor acts on one true name only.

Let $W_h$ collect the proposed names acting at $h$. It is nonempty by word injectivity. On any true support containing $h$ the pattern on $W_h$ is determined entirely by the $h$-letter. Distinct letters have distinct patterns, since the rest of the proposed word is unchanged by varying that letter. The number of nonblank entries in the pattern is independent of the letter by the uniform proposed support size. It is positive since some member of $W_h$ acts nontrivially. Outside the region for $h$ the pattern is blank.

Hence on the words meeting $W_h$ every occurring pattern can be combined with every occurring complementary pattern, by varying the true letter alone. All pattern permutations work simultaneously by the true symmetric group on that letter. The test in Section 1 forces $|W_h|=1$. The resulting one-letter pattern determines the true letter bijectively. Indeed all proposed letters occur, by nontriviality and the full natural action. The induced action is the full alternating group in either labeling. Thus $H=N$.

## 4. Computing the orbit matches and the lifts together

Use one table on the $k$ names with five symbols per coordinate. They encode absence from both words, presence in the first alone, presence in the second alone, presence in both with equal letters, and presence in both with different letters. Record a special symbol for invalid support pairs, and otherwise record adjacency. Every indicated choice is realizable for valid supports. Adjacency is well defined by simultaneous symmetric letter changes. Keep alphabet size as a type of each coordinate.

For comparison match these colored tables by type-preserving permutations of positions. The table size is $5^k\le n^{O(1)}$. Use the [multiple-alphabet comparison method](../GraphHiddenOrbits/Transport.md#2-comparing-tables-by-permutations-of-their-coordinates) based on [Babai, Codenotti, Grochow and Qiao](https://doi.org/10.1137/1.9781611973082.107) and [Babai's coset intersection bound](https://arxiv.org/pdf/1512.03547#page=4). It returns the entire transporter in polynomial time. Different numbers of factors preclude comparison.

Every graph comparison transports the socles, hence respects these data. Conversely the validity markers force a table comparison to match the supports. There is exactly one orbit over each. Choose a bijection of corresponding alphabets once per name, using it on every occurrence. This gives a genuine graph comparison by the table. Lift generators as well and adjoin independent simultaneous symmetric changes of letters. This gives all solutions, since fixing all names leaves only those changes. In particular self-comparison gives the full group. $\square$

## 5. An uncolored family

Let $r\ge2$, $k=2r+1$, and $m\ge7$. Form $k$ classes of $m$ letters. Vertices are $r$-sets of letters meeting each class in at most one letter. Join two sets if they intersect in $r-1$ letters and their union is still a partial transversal. This is a relation of the [nonbinary Johnson scheme](https://arxiv.org/abs/2612.44329). Here is a direct verification of the group.

Use the analogous graph on $j$-sets for $2\le j\le r$. Every clique with at least three members either contains a common $(j-1)$-set or lies in a common $(j+1)$-set. Indeed for two members their intersection and union give these alternatives for a third. A member containing the intersection and going outside the union cannot be adjacent to one inside the union missing part of the intersection. The second alternative gives size at most $j+1$. For the first, choose one extra letter from each unused class. The largest cliques have precisely this form and size $k-j+1>j+1$.

Group the largest cliques by chains of intersections of size at least two. Different centers have at most one common extension. Choices for the same center are connected by changing one letter at a time. Taking the union in each group recovers all extensions of each center. Two such families intersect exactly when the centers are adjacent in the graph at level $j-1$. Descent reaches the complete multipartite graph on the individual letters, and each higher vertex is determined by its centers. All the resulting permutations of classes and letters work. Thus the full group is $S_m^k\rtimes S_k$.

The normal product $A_m^k$ has trivial centralizer. Its factor supports distinguish the names, and fixing the names leaves independent letter permutations with trivial centralizer of $A_m$ in each. Hence it is the socle and the radical is trivial. The group is transitive, with a nontrivial invariant partition by supports. There are $n=\binom kr m^r$ vertices, so $k=O(\log n)$. Taking $m=7+\lceil\log_2 k\rceil$ allows unbounded simple orders while $\log n=O(k\log\log k)$ and the induced group on supports has order $k!$, superpolynomial in $n$. This induced action need not be listed element by element.
