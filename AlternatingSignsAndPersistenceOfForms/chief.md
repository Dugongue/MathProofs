# Independent signs forced by alternating chief factors

Let $G$ be the full automorphism group of a graph on $M$ vertices, or any $2$-closed permutation group of degree $M$. Choose any chief series $1=G_0<\cdots<G_h=G$ of normal subgroups. Select each level $j$ such that
$$
 G_j/G_{j-1}\simeq A_n^t,\qquad n\ge20,\qquad M<\binom n{\lfloor n/2\rfloor}.
$$
The parameters may vary with $j$. Let $b$ count selected levels and $a$ sum their multiplicities $t$.

**Theorem.** At each selected level the conjugation image of $G$ on that chief factor is the full
$$
 S_n^t\rtimes P_j
$$
over its transitive permutation image $P_j$ on the components. In particular all independent outer signs occur. The total signs at the $b$ levels give a joint surjection $G\twoheadrightarrow C_2^b$. Moreover at least $a$ composition factors of $G$ are cyclic of order two, counted with multiplicity.

**Corollary.** If the abelianization of $G$ has odd order, including if $G$ is perfect, any occurrence of $A_n$ as a composition factor for $n\ge20$ forces $M\ge\binom n{\lfloor n/2\rfloor}$. Indeed a chief series refines to a composition series and every nonabelian chief factor is a direct power of a nonabelian simple group.

This reaches factors deep inside groups admitting no alternating quotient. The sign restriction matters since $S_n$ acts on the empty graph on $n$ vertices. For the original quotient question see [Babai, Conjecture 16.2](https://arxiv.org/pdf/2110.08492#page=33).

## 1. Naturality of the lifting argument

Write $H^{(r)}$ for permutations agreeing on each ordered $r$-tuple with some member of $H$, possibly varying with the tuple. We use the earlier proofs *Alternating quotients force exponentially many vertices*, Section 3, and *Local consistency of cosets with alternating symmetry*. The numerical conclusion alone would be insufficient.

Specifically, let $K\trianglelefteq H$ on the same domain with $H/K=A_n$ under the numerical hypotheses above. On the set $I$ of $K$-orbits the alternating action is faithful and has an extension to $S_n$ each of whose elements is induced by some member of $H^{(2)}$. These are the steps before the contradiction to closedness in that proof. Faithfulness follows from [Babai, Lemma 8.3.3](https://arxiv.org/pdf/1512.03547#page=62) since a trivial action would make every point stabilizer surject.

By [Dixon and Mortimer, Theorem 5.2A](https://doi.org/10.1007/978-1-4612-0731-3), in the ordinary case the stabilizer of an index lies between the pointwise and setwise alternating stabilizers of a support of size less than $n/2$. The extension acts by any even completion on that support. The exceptional action is on unordered equal bipartitions with the natural symmetric extension.

**Every permutation of $I$ centralizing $A_n$ centralizes this extended $S_n$.** Indeed it preserves each index's stabilizer exactly. An ordinary support is unique since its complement is the unique orbit of size greater than $n/2$ of that stabilizer on the letters. The exceptional stabilizer is transitive and determines its partition uniquely. Its independent alternating groups on the two halves must fix each block of any invariant bipartition by perfectness, forcing the original halves. Thus in the ordinary case the same even completion works at both indices, and in the exceptional case the map simply identifies copies by their partitions.

## 2. Passing from a component to the whole group

Fix a selected $N/K=G_j/G_{j-1}$. Let $H_i$ be the inverse image in $N$ of its $i$-th component. Apply Section 1 to each $H_i$ with this common $K$. The action of $N/K$ on $I$ is faithful since its kernel meets every component trivially. Indeed commutators of kernel elements with each component lie in that intersection, so the kernel is central and trivial.

The group $G$ preserves the orbit system by normality of $K$. For component $i$ take a lift $u_i\in H_i^{(2)}$ of an odd permutation. It belongs to $G$ by monotonicity and $G^{(2)}=G$. On $I$ it conjugates the chosen component by an odd permutation and centralizes all others by naturality. Faithfulness gives exactly this conjugation action on $N/K$ itself.

Every automorphism of $A_n$ here comes from $S_n$. Indeed the index $n$ subgroups are exactly the point stabilizers by the same small-index theorem with parameter two. An automorphism permutes them, and their faithful conjugation action gives the assertion. Automorphisms of the power permute its minimal normal subgroups, the simple components. Thus the image lies in $S_n^t\rtimes P_j$. It contains all inner actions and the independent odd actions, hence the entire base. This proves equality, with transitivity by chief minimality.

## 3. Independence

The lift at level $j$ fixes each orbit of $G_{\ell-1}$ setwise for every higher selected level $\ell$. Indeed at each point it agrees with a member of $H_i\le G_j\le G_{\ell-1}$. Since the higher factor acts faithfully on its orbit set, the lift induces trivial conjugation on that factor.

The product of the signs in the base coordinates is a character because the top action permutes coordinates. One lift per selected level gives a triangular evaluation matrix over $\mathbb F_2$ with diagonal ones. This proves independence.

Intersect the kernels of the full conjugation actions successively from the highest selected level down. Just before imposing level $j$, the current subgroup contains $G_j$ and all its selected odd lifts. Its image at level $j$ therefore contains the normal base $S_n^t$. This contributes at least $t$ cyclic factors of order two to that successive quotient by refining through $A_n^t$. Adding along the chain proves the multiplicity claim.

Disjoint unions of a fixed number of cliques of distinct orders in $[n,2n]$ for large $n$ attain equality in both counts. Identical cliques give the full wreath product and illustrate why individual coordinate signs need not be characters.

For $r$-closed groups with $r\ge3$ the same conclusions hold replacing the size hypothesis by
$$
 M<\min\left\{\binom n{1+\lfloor(n-5)/r\rfloor},\ \tfrac12\binom n{\lfloor n/2\rfloor},\ 2^{n-2}\right\}.
$$
Use Theorem 1 of the earlier lifting proof with $H_i^{(r)}$ throughout. Only ordinary supports arise.
