# Bounded witnesses for transport by local groups

Consider a family of structures on $n$ labels. A comparison permutes the labels and also makes a change of coordinates on each of a list of ordered tuples. Each datum sees only the coordinates on subtuples of its own tuple. We prove a bounded-witness theorem when the groups of coordinate changes are arbitrary, with no commutativity assumption. We allow arbitrary non-normal stabilizers, but the stabilizer for a given type of datum must be the same for all its allowed input values. The conclusion applies to arbitrary inhomogeneous cosets.

Three consequences are useful for determinant problems.

* If every even permutation lifts, then every permutation lifts for sufficiently many labels. No finiteness or splitting assumption is needed.
* In the finite case, isomorphism reduces to matching bounded-arity colors. A prescribed product of unary characters with values in an abelian group can be included in these colors, even when the permutation group is small.
* For fixed finite groups, if all even permutations lift on the source, one can include permutation signs in the prescribed products and reduce to ordinary three-tensor isomorphism over the original field.

All bounds are uniform in the number of labels and in the inhomogeneous data. The witness bound depends only on the two arities. The statements concern a restricted presentation of transporters. They do not supply such a presentation for an arbitrary three-tensor.

## 1. Local equations

A template has finitely many variable sorts $t$ with arities $r_t\ge 0$ and groups $G_t$. On a finite label set $S$ its assignments form the group
$$
 M(S)=\prod_t G_t^{\operatorname{Inj}([r_t],S)} .
$$
A variable of arity zero is a single global variable. Each equation sort $e$ has arity $d_e$ and a specified list of slots, namely variable sorts on specified ordered subtuples of the $d_e$ positions. It has a subgroup $H_e$ of the product of those slot groups. On **each** injection $\alpha:[d_e]\to S$, the indicated assignments must belong to a left coset of $H_e$. The coset may depend arbitrarily on $\alpha$. Duplicate slots are allowed, as are empty slot lists. There can also be impossible equations, represented by an empty allowed set in place of a coset.

Under restriction along injections we obtain the induced instances on smaller sets. The homogeneous system uses $H_e$ itself throughout and has a group of solutions $U(S)\le M(S)$ closed under all restrictions. The solutions of any instance are empty or a single left coset of $U(S)$, by translating by any one solution.

Let $r$ be the largest variable arity and $d$ the largest equation arity, taking zero for an empty list.

**Theorem 1.** For arbitrary groups and subgroups an instance has a solution if and only if every restriction to at most
$$
 b=r+d+1
$$
labels has a solution. The bound imposes no limit on the number of sorts or on how many equations use any single variable. It is important that the slot lists and the homogeneous subgroups be fixed for all injections of each sort.

## 2. Extension by one label

We use induction on $r$. If $r=0$, on each equation sort the list of variables is independent of the injection. Two distinct cosets are disjoint. If the coset varies among injections of one sort, join two such injections by successive replacements of a single entry by an unused label and swaps of two positions. Such a path exists by first matching the sets of labels and then their order. At some consecutive pair the cosets differ, witnessing failure on at most $d+1$ labels. An impossible equation witnesses failure by itself. Otherwise the coset is constant within each present equation sort. Any restriction to $\min(d,|S|)$ labels contains at least one injection of every present sort, so solving it suffices. This includes the case of no variables.

Let $r>0$. Fix a new label $p$, and suppose all variables avoiding $p$ on a set $Y$ have been assigned, solving the instance there. The remaining problem on $Y\sqcup\{p\}$ is a new instance on $Y$ of maximum variable arity at most $r-1$. Split each variable and equation containing $p$ by the position of $p$ and delete that position. In a local equation substitute all slots avoiding $p$. The remaining condition is impossible or a left coset of the subgroup obtained by requiring the omitted slots to be the identity in the original subgroup. Indeed the quotient of two admissible lists, in the order first inverse times second, has identity at every omitted slot. Conversely right multiplication by such a subgroup element preserves the list of fixed values. The residual homogeneous template is independent of the assigned values. The residual equation arity is at most $d-1$, since each remaining equation used $p$. If $d=0$ there is nothing left to solve.

By induction the residual problem has witness bound $a=(r-1)+(d-1)+1$. Suppose the theorem fails and take a smallest inconsistent restriction. Its size exceeds $a+2$. Write it as $Y\sqcup\{p\}$ and choose a solution $x$ on $Y$. For any $T\subseteq Y$ of size at most $a$ choose **one spare label** $h\in Y\setminus T$ and put $Z=T\cup\{h\}$. Choose a solution $y$ on $Z\sqcup\{p\}$ by minimality.

On $Z$ the difference $(y|_Z)^{-1}(x|_Z)$ belongs to $U(Z)$. Rename $h$ to $p$, leaving $T$ fixed. This gives an element of $U(T\cup\{p\})$, since the homogeneous equations are unchanged by relabeling. Right multiplication of $y|_{T\cup\{p\}}$ by that element makes it agree with $x$ on $T$. This gives a solution to the residual instance restricted to $T$. The inductive hypothesis now extends $x$ over $p$, a contradiction. $\square$

## 3. Simultaneous stabilization

For each $S$ let
$$
 U_j(S)=\operatorname{im}\big(U(S\sqcup[j])\longrightarrow U(S)\big).
$$

**Corollary.** Put $q=r+d+1$. Then $U_j(S)=U_q(S)$ for all $j\ge q$, simultaneously for all $S$.

Indeed, to ask whether $x\in U(S)$ belongs to $U_j(S)$, regard the old labels as fixed parameters and the $j$ extra labels as the new ground set. Split every variable and equation by **all** positions occupied by old labels and the specific old labels occupying them. Delete those positions and substitute the assigned values for variables wholly on $S$. As in Section 2 this gives cosets, possibly empty, and increases neither arity. The number of sorts can depend on $S$, which does not affect the bound. The resulting instance is invariant under reindexing the extra labels. For $j\ge q$, its restriction to any $q$ labels therefore asks exactly for membership in $U_q(S)$. Apply Theorem 1. $\square$

In particular the projection of $U(Y)$ to $T\subseteq Y$ is independent of $Y$ once $|Y\setminus T|\ge q$.

## 4. Permutation lifts and bounded colors

Suppose each equation sort has a set of colors acted on from the left by the product of its slot groups. Its input colors are restricted to a subset on which **every stabilizer equals** $H_e$. For example, one may use the group itself acting by left translation through a homomorphism, with arbitrary colors. Let $c,c'$ be two arrays of allowed colors. A comparison consists of a bijection $\sigma:S\to S'$ and a variable assignment $x\in M(S)$ such that
$$
 x\cdot c=\sigma^*c',\qquad (\sigma^*c')_{e,\alpha}=c'_{e,\sigma\alpha}.
 \tag{1}
$$
The action on an array uses the indicated slots in every coordinate. Equation (1) gives an instance of Theorem 1, including possible empty local transporters.

For each ordered tuple of at most $b$ distinct labels, record the orbit of the restricted color array under all local assignments on that ordered set, numbering the labels by their tuple positions. A bijection lifts if and only if it preserves all these orbit colors. This is exactly Theorem 1. In particular for $n\ge b+2$, if every even permutation of the source lifts to an automorphism, then every permutation does. On any tested tuple a given odd permutation agrees with an even permutation obtained by exchanging two labels outside the tuple.

Fixed finite groups and finite color tables give a deterministic polynomial-size construction of the orbit colors. An independent bounded-arity relational structure on the labels may be included by using trivial groups. Arbitrary further restrictions on $\sigma$ may instead be imposed separately, in which case the conclusion about even permutations applies only to (1) itself unless the additional restrictions are also taken into account.

## 5. Simultaneous products of unary characters

In this section the groups and color tables are finite and fixed. Let $A$ be a fixed finite abelian group written additively. Suppose $h_0$ is a homomorphism from the product of the zero-arity groups to $A$, and $h_i$ uses a single homomorphism from the product of the unary groups at label $i$ to $A$, identical for all $i$. We view them as homomorphisms on assignments by projection. Put
$$
 h=h_0+\sum_{i\in S}h_i.
$$
We may test all components of $h$ jointly. For instance, for monomial block comparisons take the several determinants of the unary block maps, valued multiplicatively in a fixed finite subgroup of $(K^\times)^p$. We treat the sign of permuting blocks below.

**Theorem 2.** There is a deterministic polynomial-time transformation to bounded-arity colors on the labels such that a bijection preserves the transformed colors exactly when it has a lift in (1) with $h(x)=\delta$ for a prescribed $\delta\in A$. The number and arity of color sorts are bounded independently of $n$.

Let $q$ be as in Section 3, $k=q+2$ and $n\ge k$. The finite subgroup $\Gamma=h(U(S))$ satisfies the following formula. In it $B$ is an ordered $k$-tuple, identified with its support, and $o$ is its first label. For the second term assume $n>k$ and take one $i$ outside $B$. When $n=k$ omit that term.
$$
 \Gamma=
 \left(h_0+n h_o+\sum_{j\in B}(h_j-h_o)\right)(U(B))
 +
 (h_i-h_o)(U(B\cup\{i\})).
 \tag{2}
$$
The right side contains the left by summing the contributions, since the second image is the same for all outside labels.

For the other inclusion work modulo $\Gamma$. For $w\in U([n+1])$, each restriction omitting one label has $h$-value zero there. Subtracting two such evaluations shows that $h_i(w)-h_j(w)=0$ there for every pair. By stabilization on a pair this holds on every $U(T)$ with $|T|\ge k$. In particular $h_0+n h_o$ vanishes modulo $\Gamma$ on $U(S)$, hence on $U(B)$ by stabilization on $\{o\}$. This proves (2). Thus $\Gamma$ is computable by constant-size group tests with the integer coefficient $n$.

Write $L_B$ and $L_{B,i}$ for the first and second homomorphism in (2), taken modulo $\Gamma$. To evaluate a local function $f_L$ on an array $z$ on the relevant ordered set, select a fixed allowed representative $z_*$ for each orbit meeting the allowed arrays. Choose any assignment $w$ carrying $z_*$ to $z$ and put
$$
 f_L(z)=L(w)\in A/\Gamma .
$$
This is well-defined since the stabilizer of $z_*$ is exactly the homogeneous solution group, which $L$ kills by (2). Consequently the difference of $f_L$ at two allowed arrays related by $x$ is exactly $L(x)$. Use ordered coordinates $B$ or $B$ followed by $i$ to make the local choices identically on both sides.

Add a color at each $B$ with value
$$
 s_c(B)=f_{L_B}(c|_B)+
 \sum_{i\notin B} f_{L_{B,i}}(c|_{B\cup\{i\}}).
$$
For any actual lift in (1),
$$
 s_{c'}(\sigma B)-s_c(B)=h(x)\pmod\Gamma .
 \tag{3}
$$
Use $s_c(B)+\delta$ on the source and $s_{c'}$ on the target, retaining the orbit colors of Section 4. Preservation first guarantees some lift. Equation (3) then gives the required value modulo $\Gamma$, and right multiplication by an element of $U(S)$ realizes it exactly. For $n<k$ use all full ordered tuples. Their local orbit colors already determine whether a lift exists. Compute $\Gamma$ directly, use $L=h\bmod\Gamma$ on each full tuple and the same shifted-color test. This proves Theorem 2. $\square$

## 6. Signs and ordinary tensors

Allow the additional term
$$
 h(x)+\operatorname{par}(\sigma)\,\epsilon=\delta ,
 \tag{4}
$$
where $2\epsilon=0$ in $A$ and $\operatorname{par}$ is zero for even and one for odd, in the two input orders. For all sufficiently large $n$ suppose every even permutation of the source lifts in (1).

Take $n\ge\max(b,k)+2$. By Section 4 a transposition fixing $B$ pointwise lifts on the source. Its value under $h$ belongs to $\Gamma$ by (3). Therefore right multiplication by an identity-permutation lift gives an automorphism with odd permutation and $h$-value zero. Composing with it changes the sign without changing $h$, since $h$ is invariant under reindexing. Thus existence for (4) is equivalent to existence with prescribed $h$ in $A/\langle\epsilon\rangle$. Apply Theorem 2 with this quotient. For the bounded exceptional sizes one can use full ordered tuples as in Section 5, adding the parity of each tuple in its input order times $\epsilon$ to the colors on its own side. The difference of these two extra contributions gives the actual sign term. The same method applies for every permutation group when $\epsilon=0$.

To encode a colored comparison by ordinary three-tensors over any field $K$, use the algebra $K^S$ with pointwise multiplication and one such algebra for each nonempty tuple list. Any isomorphism permutes the primitive idempotents. Include the pullbacks from $K^S$ along all tuple positions, so the induced permutations are the required ones. For each color mark its indicator vector. Multiplication maps, linear maps and marked vectors pack by the elementary unital-algebra construction in [Determinant products on permuted labels, Section 5](LocalProductsFI.md). Empty lists impose no condition, and an empty label set uses only the arity-zero color tests. This gives a single deterministic polynomial-size ordinary three-tensor comparison over $K$, independent of any splitting assumptions on $K$.

The sign argument uses the alternating-group hypothesis for large $n$. The bounded witnesses for (1) by themselves do not remove parity conditions on arbitrary isomorphisms of relational structures.
