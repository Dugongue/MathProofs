# Central radicals without a bound on the permutation orbits

**Theorem.** Given Cayley tables of two groups with central solvable radicals, one can decide isomorphism and find the full isomorphism coset in deterministic polynomial time.

This extends [the bounded orbit theorem, Section 5](groups.md#5-the-permutation-kernel-problem) to arbitrary orbit lengths. It addresses the general polynomial-time question in the introduction to Section 8 of [Grochow and Qiao](https://arxiv.org/pdf/1309.1776#page=49), including Problem 8.3. For comparison, [Levet](https://arxiv.org/abs/2604.13953) obtains a parallel test of size $n^{O(\log\log n)}$ for general central radicals. We make no corresponding claim about parallel depth.

The extra ingredient is to localize each cyclic coefficient class separately before choosing generators. Transfer permits us to replace an arbitrary permutation group by a $p$-group, where $p$ is determined by the coefficients. The prime also controls the sizes of the lists of normalized lifts.

## 1. Coordinates and restriction

Use the notation and cyclic image criterion of [Sections 1–3](groups.md). Write $A=\operatorname{Rad}(G)=Z(G)$, $Q=G/A$, $S=\operatorname{Soc}(Q)=\prod_{i\in V}T_i$, $Y=Q/S\le\operatorname{Out}(S)$, with $T_i$ nonabelian simple. Let $n$ bound both input orders and $k=|V|\le\log n$. The atoms for the entire construction are the individual positions $V$. For $Q=1$ use abelian group isomorphism and Theorem 1 of the companion. Otherwise identify isomorphic factors with fixed models. The outer group acts by permutations between identical factors with a label in $K_T=\operatorname{Out}(T)$ at each position of type $T$. The quotient $Q$ is the full preimage of $Y$ in $\operatorname{Aut}(S)$.

Enumerate the internal source factor automorphisms as in Section 3 of the companion. The product of their numbers is at most $\prod_i|T_i|^2\le n^2$. Reexpress the source data for each choice. We now test pure atom permutations preserving types. Encode each element by the set of triples of source atom, destination atom and local label, using full automorphisms for $Q$ and outer labels for $Y$. Include the sets of group elements and the atom types. Choosing one representative of each local outer label, the same within each type, gives an equivariant section $q:Y\to Q$.

For a cyclic summand $C=C_{p^a}$ of $A$, take each individual class $b\in U_C(f)$ from Lemma 2 of the companion. For every Sylow $p$-subgroup $P$ of $Y$ let $Q_P$ be its full preimage in $Q$. Then

$$
                H^2(Q,C)\longrightarrow H^2(Q_P,C)
$$

is injective. Indeed corestriction after restriction is multiplication by $[Y:P]$, invertible on a group killed by $p^a$. For a direct verification, take representatives $t$ of the right cosets $Q_P t$ and write $t x=h(t,x)t_x$. If a central extension splits over $Q_P$ via $s$, choose lifts $\widehat t$ and arbitrary lifts $\widehat x$ with factor set $f$. Define $a(t,x)$ in $C$ by

$$
           \widehat t\,\widehat x=a(t,x)s(h(t,x))\widehat{t_x}.
$$

Associativity gives $a(t,x)+a(t_x,y)-a(t,xy)=f(x,y)$. Summing over $t$ proves the assertion.

All Sylow subgroups in question can be listed in polynomial time. Starting with the trivial subgroup $H$, inspect $N_Y(H)/H$ for an element of order $p$, adjoining its lift if found. Until $H$ is Sylow this succeeds by the normalizer condition in a containing Sylow subgroup and Cauchy's theorem. Take all conjugates of a final subgroup. If $p$ does not divide $|Y|$, just use $P=1$.

For each fixed $b$ take a set of pairs consisting of $P$ as a set of words and a complete equivariant encoding of its restriction. A single matched pair already suffices for equality of the transported global classes. Conversely equality matches every pair. Keeping the set for a single class inside the outer set over classes preserves the correspondence of the cyclic images.

## 2. A small family of generators for an outer $p$-subgroup

**Lemma.** Given $P$ as above, one can construct in polynomial time a nonempty family of polynomially many generating sets $X$ of $P$, equivariant under all type-preserving atom permutations transporting $P$. For every such $X$,

$$
                            \prod_{x\in X}|x|\le n^{O(1)} .
$$

The constants are uniform in $p$ and in all orbit lengths. We give the details because a bound on the number of generators alone would not suffice.

### Trees on the permutation orbits

On an orbit $I$ of size $d=p^r$ choose a regular rooted tree with these leaves and $p$ children at every internal node. Label the children of each node by $\mathbb F_p$. Require the permutation action of $P$ to respect the tree and to act between the children of any node and those of its image by a translation in these labels. Such a choice exists. All translations at internal nodes generate a group of order $p^{(d-1)/(p-1)}$, a Sylow subgroup of the symmetric group by the factorial valuation formula. Conjugacy gives a compatible labeled tree.

List all compatible choices. For clarity, a recursive upper bound on the number of trials works as follows. At a node with $u$ leaves its setwise stabilizer is transitive on those leaves whenever the partial block system is invariant. The partition into $p$ child blocks is a block system of that transitive $p$-group. It corresponds to an index $p$ subgroup containing the stabilizer of a chosen leaf. Such a subgroup is normal and is the kernel of a homomorphism to $C_p$. The vector space of homomorphisms killing the point stabilizer has size at most $u$, since its common kernel contains the point stabilizer and its elementary abelian quotient has this space as dual. Find it by the homomorphism equations on the tables. For each partition there are at most $p(p-1)$ admissible labelings, obtained by choosing an origin and an identification of the induced cyclic action with translations.

Recurse independently on each child with its stabilizer, then discard choices incompatible with elements moving one child to another. Every genuinely compatible tree survives. The bound on independent trials per orbit, including the inconsistent choices, is

$$
          \prod_{h=1}^r \big(p^h p(p-1)\big)^{d/p^h}=2^{O(d)}.
$$

Indeed the logarithm is bounded by $d\log p\sum_{h\ge1}(h+2)/p^h=O(d)$. At each recursive call transitivity holds by the block property for its parent stabilizer. No global ordering of the leaves is required. Across all orbits the number of choices is $2^{O(k)}$. We try every choice. A singleton orbit contributes no tree digits.

### Successive quotient coordinates

For type $T$ put $\alpha_T=v_p(|K_T|)$. For each orbit of type $T$ and each height $h=1,\ldots,r$ assign its height-$h$ nodes priority $h+\alpha_T$, with height measured from the leaves. Assign local outer labels priority $\alpha_T$. Process priorities in decreasing order, breaking ties by fixed type and task labels. All nodes of a fixed type and height are processed together. Local labels of the same type are processed together.

Start with $H=P$. Each round maps $H$ to a vector space over $\mathbb F_p$ and replaces it by the kernel $H^+$. The two kinds of rounds are the following.

* At height $h$ the current subgroup fixes all the nodes in question because every ancestor translation has vanished. Take the child translations there. These are additive coordinates on $H$.
* When the local labels of a type are reached, $H$ fixes every leaf of this type. Its label projections $B_i\le K_T$ there are $p$-groups. For every nontrivial projection take a fixed surjection $B_i\to C_p$, using identical choices on identical labeled subgroups. Such a map exists and can be found by linear equations. Take these coordinates together and repeat with the new kernel until all the projections of this type vanish. Each position participates in at most $\alpha_T$ local rounds.

At the end $H=1$. In each round try all subsets of the coordinates which project the image isomorphically onto the full coordinate space on that subset. These exist by linear algebra. The chain itself is independent of the successful subsets. The total number of coordinate occurrences is bounded by

$$
           \sum_I\frac{|I|-1}{p-1}+\sum_{i\in V}\alpha_{T_i}=O(\log n).
$$

Here and below we use Stefan Kohl, *A bound on the order of the outer automorphism group of a finite simple group of given order*, Theorem 1 $|K_T|\le\log |T|$. All subset sequences thus cost polynomial time.

Extend each selected coordinate to a digit on arbitrary $g\in P$. For a node take the translation from it to its image. For a local projection take the label of $g$ from position $i$ to its image, write it as $r u$ with $u\in B_i$ using fixed representatives of the cosets $r B_i$ in $K_T$, and take the image of $u$ under the chosen surjection. Use identity for the representative of $B_i$. We compose actions rightmost first. For $v\in H$, the digit of $g v$ is that of $g$ plus the coordinate of $v$. Indeed $v$ fixes the node or leaf in question, so the translations add or the source label is multiplied on the right. Earlier digits stay fixed.

In each coset $gH$, therefore, the selected digits for this round distinguish precisely its cosets of $H^+$. Induction gives a bijection from $P$ to the full digit space. For each single selected digit take the element with that digit one and all others zero. These elements generate by descending the chain, since the elements belonging to a round lie in its subgroup and span the quotient. Find them by a scan of the table. All choices that could distinguish atoms are included in the family, and the other choices use only fixed local coordinates. This proves equivariance.

### The product of orders

When priority $j$ is processed every element of the current $H$ has order dividing $p^j$. On a type with $\alpha_T>j$ the action and labels have already vanished. Otherwise, on each orbit of that type the permutation preserves every subtree of height $j-\alpha_T$ individually if the tree reaches that height. Its cycles thus have length at most $p^{j-\alpha_T}$, also true for shorter trees. After that power the action is by a tuple of local labels of $p$-power orders at most $p^{\alpha_T}$. This proves the assertion on every orbit.

The sum of the logarithms of the orders of the selected generators charged to an orbit of type $T$ and size $d$ is consequently bounded by

$$
      d\log p\left(\sum_{h\ge1}\frac{h+\alpha_T}{p^h}+\alpha_T^2\right)
            =O(d\log |T|).
$$

For the first term use the geometric series and boundedness of $p\log p/(p-1)^2$. For the local term $\alpha_T^2\log p\le(\log |K_T|)^2=O(\log |T|)$. Summing gives $O(\log n)$ and proves the lemma.

## 3. From the generators to the isomorphism coset

For each pair $(P,b|_{Q_P})$ use the construction of [Section 5.3](groups.md#53-encoding-an-extension-by-a-cyclic-group) with $P$ in place of $Y$. Explicitly, in the cyclic extension $E$ of $Q_P$ take the product section $s$ on the simple factors with their fixed local cocycles. Its uniqueness for those cocycles follows from perfectness. For each generator $x$ from the lemma normalize the lift of $q(x)$ by its $|x|$-th power relative to $s(q(x)^{|x|})$. Choose the first possible central offset. At most $|x|$ lifts remain by cyclicity of $C$. The lemma bounds all joint lists polynomially.

Use all the normalized choices to make the records of Section 5.3. In particular the dictionary names the elements of $C$, the section values on $S$ and the chosen lifts of the generators of $P$. Each name uses fixed labels and individual factor atoms. The shared word objects of depth $|E|$ distinguish the elements of $E$ and let us include its full multiplication table without extra atoms. Equality of records gives an extension isomorphism over the indicated pure permutation, and any such isomorphism matches the families of records. Only polynomially many subobjects occur since $|E|\le n$.

Include the Sylow pairs as in Section 1, take the set over the classes for each $C$, and retain the quotient words and the types. Injectivity of restriction and the cyclic image criterion now characterize the admissible pure permutations exactly. Use [Schweitzer and Wiebking, Theorem 17](https://arxiv.org/pdf/1806.07466#page=23) on these nested sets and tuples. Its time is singly exponential in the number of atoms and polynomial in the size of the shared representation, hence polynomial here. The resulting quotient comparison cosets lift by [Theorem 1](groups.md#1-fixed-quotient-maps-with-arbitrary-abelian-kernels). Combining the branches for the internal automorphisms finishes the proof.
