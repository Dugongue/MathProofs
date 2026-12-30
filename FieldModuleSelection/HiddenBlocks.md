# Summing scalar shifts through hidden blocks of arbitrary depth

We read a product of multipliers on permuted lines using ordinary tensor attachments. In particular the number of equal-degree fields in [Reading the last determinant with a product of finite fields](FieldProducts.md) can be arbitrary if the permutation group on those fields has no section isomorphic to a fixed alternating group. This includes every solvable group. We need no generators or block systems. The result concerns transported data. It leaves the selection of a suitable algebra on arbitrary inputs open.

## 1. The comparison and the hypothesis

Use ordinary named systems of bounded-order tensors over a fixed finite field $K$. Let $X,X'$ be finite label sets at the two endpoints. Each comparison $f$ induces a bijection $x\mapsto f x$. At each label there is a copy of a torsor for the same fixed cyclic group $C$, written additively. Thus in chosen coordinates the action has the form
$$
                     (x,t)\longmapsto (f x,t+\lambda_x).
$$
The coordinate origins need not be respected. For example, the nonzero vectors of a based line over $K$ carry the translations by $K^\times$, written additively using a fixed generator. We assume these labels, torsors and their induced maps are available in the ordinary system. They may be realized by coordinate algebras of sets, with the fiber translations named. We also allow an auxiliary set of labels for forming tuples, or several named sorts. Let $Z$ be the disjoint union of the available label sets including $X$, with $X$ a distinguished sort. All sets used here have polynomial size.

Let $G$ be the source automorphism group before any of our new attachments. Write $G_A$ for the pointwise stabilizer of a tuple $A$ of source labels. Fix $b\ge1$.

**Hidden partition hypothesis.** There is a rooted tree of nonempty subsets of $X$ with root $X$, singleton leaves and children partitioning each internal node. For each internal node some tuple of at most $b$ labels in $Z$ has pointwise stabilizer preserving each child individually as a set.

The tuple may be different at each node. Neither the tree nor any of the tuples need be given. There is no bound on depth, child count or the base size for the action on the whole label set. Even invariance of the tree under $G$ is unnecessary. For $X$ empty use the zero sum directly.

**Theorem 1.** Under this hypothesis there is a deterministic polynomial-size ordinary attachment giving a single named $C$-translation with value $\sum_{x\in X}\lambda_x$. Every original comparison extends. Above each original comparison every extension gives exactly this value. Even without the hypothesis, a lift with the true sum always exists.

One can apply this simultaneously to polynomially many families over the same comparison. Each may have its own tree. No statistics of the comparison or its automorphism group are required as input.

## 2. Moving tuples and fixed indices

Use every ordered tuple $A$ of at most $2b$ labels of $Z$, including repetitions and the empty tuple. These tuples **move** under $f$. Separately, use fixed indices $T$ running through the same source tuples, and fixed indices $i$ running through $X$. These are names on both endpoints, never permuted. For every $T,i$, introduce a family of $C$-torsors over the moving tuples of the length and sorts of $T$. Write $d(A,T,i)$ for the shift above $A$ to the torsor over $f A$.

Impose the following rules.

1. A nonzero $d(A,T,i)$ is allowed only if some $h\in G$ sends $T$ to $A$.
2. Whenever $|A|<2b$, for each insertion of one moving label $x$ into $A$ impose
   $$
   d(A,T,i)=\sum_u d(A^+,T^+_u,i).                                    \tag{1}
   $$
   Here $A^+$ uses the specified insertion and $T^+_u$ inserts $u$ at the same position in $T$, with $u$ ranging over the corresponding fixed source sort. Impose this for every insertion position.
3. For every moving $x$ in $X$ require
   $$
                 \lambda_x=\sum_{i\in X}d((x),(i),i).                   \tag{2}
   $$

Read the named translation as $\sum_{i\in X}d((),(),i)$. The sums in these instructions are all over **fixed** indices. In (1) the moving label $x$ is a parameter of the equation. It is not being summed out.

Given an actual comparison, take
$$
           d(A,T,i)=
           \begin{cases}
             \lambda_i &\text{if }A=T,\\
             0 &\text{otherwise}.
           \end{cases}
$$
All three requirements hold, using the identity automorphism in the first one. This gives the asserted lift without any promise. The equality $A=T$ in this argument only chooses shifts on the source for this particular lift. It is not attached as a relation between moving tuples and names.

## 3. Realizing the support rule over a moving tuple

Here is a detailed implementation, using the recording technique in [Reading one moving projective frame for all three tensor determinants](../SpecialUnitaryTensorDescent/MovingFrame.md), Section 1. Denote by $\mathcal S[A]$ the original source with the entries of $A$ pointed in order, and by $\mathcal T[A']$ the corresponding pointed target. All decorations below are independent copies of the **original** systems with only the indicated point marks. No copy includes any new torsor or its other decorations.

For fixed $T,i$, decorate the torsor above $A$ on the source with $\mathcal S[A]$ at position $0$ and with $\mathcal S[T]$ at every other position. Decorate the torsor above **each** $A'$ on the target with $\mathcal T[A']$ at position $0$ and with $\mathcal S[T]$ at every other position. In particular the nonzero positions on the target use the fixed pointed **source**. This is specified for all tuples before any comparison is known.

For a given $f$, the incidence of torsors with their moving tuples forces the target tuple to be $A'=fA$. Zero shift lifts by $f$ on the zero decoration and identities elsewhere. Nonzero shift requires a comparison $\mathcal S[A]\simeq\mathcal S[T]$, equivalent by inversion to an automorphism sending $T$ to $A$. Conversely given such an automorphism $h$, use $h^{-1}$ from position zero to a nonzero position, $fh$ from the position crossing to zero, and identities between all other decorations. This works for every nonzero shift. The internal pointed copies do not constrain $f$ further. This proves rule 1 exactly.

Realize addition by the relation $u+v=w$ on three torsors in their chosen coordinates. Translations preserve this relation exactly when their shifts satisfy the same equation. Fresh torsors for partial sums keep the arity bounded. For (1) use records over $A^+$, with the deletion map supplying $A$ for the left-hand side. For (2) use records over $x$. Fixed indices have the same ordering at both ends. Use a separate torsor over the empty tuple for the output.

For precision, a finite set $I$ is carried by $K^I$ under coordinatewise multiplication. Isomorphisms permute its primitive idempotents. Projections from record sets are specified on these idempotents and force the permutation of records when there is exactly one record per listed tuple. Torsor translations are named maps within each fiber. To place decorations over a position set take direct sums of corresponding spaces and the module actions of the position algebra by projections. Named tensors are summed over equal positions. Each position idempotent then forces its summand to the summand at the image position. This both enforces the independent tests and allows arbitrary independent lifts of successful ones. For nonzero vector labels on lines the indicator of a vector is also mapped to that vector in the appropriate space.

Writing $n=|Z|\ge1$, the number of shift variables is at most $(2b+1)n^{4b+1}$. There are at most $2b(2b+1)n^{4b+2}$ insertion identities before forming partial sums, each with at most $n$ terms on the right. All tuple arities are bounded for fixed $b$, and the copied systems have polynomial size. The field of the tensor comparison is unchanged, irrespective of the order of $C$. The packing of [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md) with trivial output characters gives one ordinary explicit three-tensor comparison when the output translations are tested by ordinary constraints.

## 4. Why every lift reads the right sum

Fix any lift. For each subset $U\subseteq X$ preserved by $G_A$ with $|A|\le b$, define
$$
 D_A(U)=\sum_{T\,:\,T\mapsto A}\ \sum_{i\in h_T^{-1}U} d(A,T,i),
 \qquad h_T\in G,\quad h_T T=A .                                        \tag{3}
$$
The outer sum is over attainable tuples. The preimage is independent of the choice of $h_T$ since two choices differ on the left by an element of $G_A$.

If another tuple $B$ of length at most $b$ also works for $U$, use (1) repeatedly to expand (3) at the concatenation $(A,B)$. Each nonzero extended term is supported on some $(T,R)$ admitting a single $h$ with $h(T,R)=(A,B)$. Such an $h$ can be used for both restrictions. Hence the index condition $i\in h^{-1}U$ agrees with that from either restriction. In particular, the expansion obtained from $B$ by inserting the coordinates of $A$ at the front is identical. This proves $D_A(U)=D_B(U)$, also when the tuples overlap. Write the common value as $D(U)$.

A partition whose parts are preserved by a common such stabilizer has
$$
                         D(U)=\sum_j D(U_j)
$$
for $U$ the union of its parts, by using that tuple in every term of (3). A singleton $\{x\}$ admits the tuple $(x)$, and each attainable preimage under a map carrying $(i)$ to $(x)$ is precisely $\{i\}$. Therefore $D(\{x\})=\lambda_x$ by (2). The whole set admits the empty tuple and so $D(X)$ is the output. Additivity at each node proves Theorem 1. The proof uses at most two short tuples at a time regardless of how many levels separate a leaf from the root.

## 5. A group criterion and applications

**Corollary 2.** Fix $s\ge5$. Theorem 1 applies when the permutation group induced on $X$ has no section isomorphic to $A_s$, the alternating group of degree $s$. Here a section is a quotient of a subgroup. One may take $b=\max(1,\lceil f(s+1)\rceil)$ where $f$ is the linear bound of [Burness and Shalev, *Permutation groups with restricted stabilizers*, Theorem 1](https://arxiv.org/pdf/2012.12818#page=1). Excluding $A_s$ also excludes $A_{s+1}$, since the latter contains the former.

Indeed partition into orbits, using the empty tuple. In a transitive action on a nonsingleton node take a coarsest invariant partition with more than one part, allowing the singleton partition. The action on the parts is primitive, since any nontrivial coarsening would contradict the choice. The setwise stabilizer of a part acts transitively on it, so repeat within each part. At each stage the part is a block for the action on its original orbit. In fact any element moving its parent away has disjoint image, and any element preserving the parent permutes the children.

Each primitive group encountered is a section of the original permutation image. Its point stabilizers consequently have no $A_s$ section. The cited theorem gives a base of at most $b$ children, meaning that fixing them individually kills the action on the child set. Choose one label in each base child, taking at least one label in the parent. Fixing the tuple preserves the parent by the block property, and then fixes each base child and hence every child. This proves the hypothesis.

For example the full automorphism groups of regular rooted binary trees have unbounded base sizes on their leaves, due to independent swaps of sibling leaves. The child actions have bases of size one, and there is no need to find the tree. More generally every solvable group satisfies the criterion with $s=5$, since its sections are solvable. One can use the tree condition directly for group families with bounded child bases even when the excluded-section condition fails.

**Field products.** In Section 4 of [the field-product construction](FieldProducts.md), after the componentwise norms on one equal-degree group one has a monomial action on $K^r$. Its $r$ lines have intrinsic labels from the primitive idempotents of the product of fields, and can be listed using the supplied product models. The nonzero vectors give torsors for $K^\times$. In characteristic two the product of the multipliers is the determinant. Apply Theorem 1 directly on these labels instead of taking an exterior algebra of dimension $2^r$. The only required hypothesis here is the hidden partition condition for the source permutation image on those factors. Automorphisms inducing the identity permutation may act arbitrarily on all other data. The norm step removes the field automorphisms as in the linked construction. The same argument works after the exterior algebra over the product on a logarithmic module rank. Thus the number of factors of the same degree and rank is unrestricted under this group criterion, with no bound on field degrees.

All groups used in checking the hypothesis refer to the ordinary objects including the transported algebra, before the new tests. For polynomial lists of candidate algebras it is enough for every tested branch to have the summation guarantee when nonempty, and for some branch to retain a desired witness on each positive input.

**Odd characteristic.** When a monomial action has a permutation sign contribution, apply the construction also to the two orderings of each unordered pair of labels. They are torsors for the order-two group. In fixed endpoint orders the total shift is the inversion parity. The permutation image on pairs is a quotient of the image on labels, so the same excluded-section criterion suffices. This records the sign on the very same comparison as the multiplier product.

## 6. Another attachment for highly transitive actions

There is an alternative when a bounded base is unavailable but the shifts on fixed labels are constrained. We extend the difference argument of [the monomial comparison construction](../BalancedCubeDeterminants/Monomial.md), Section 3. This version reads the sum for the given comparison without assuming that $|X|$ annihilates the coefficient group.

Assume $|X|\ge4$, the source action is three-transitive, and for every ordinary source automorphism fixing two distinct labels its shifts there are equal. These assumptions transfer to the target if a comparison exists. Under these assumptions a polynomial-size ordinary attachment forces the sum and every ordinary comparison lifts.

For $i\ne j$ choose a third label $h$ and an automorphism $a$ sending $i$ to $j$ while fixing $h$. Define
$$
              r_{ij}=\lambda_i(a)-\lambda_h(a),\qquad r_{ii}=0 .
$$
For fixed $h$ this is independent of the lift by taking the ratio of two lifts. Compare different choices of $h$ by using one lift fixing both, by three-transitivity and equality of its shifts on those two labels. Composition using a common spare label gives $r_{ij}+r_{jk}=r_{ik}$, and inversion gives $r_{ji}=-r_{ij}$.

Write $\sigma_i=\sum_{j\in X}r_{ij}$ and use primes at the target. Conjugating the defining automorphism by $f$ gives
$$
             r'_{f i,f j}=r_{ij}+\lambda_j(f)-\lambda_i(f).
$$
Hence for each moving $x$ the desired total is
$$
             |X|\lambda_x+\sigma'_{f x}-\sigma_x .                      \tag{4}
$$

For every fixed endpoint label $z$ and $a\in C$ there is an ordinary test for the assertion that its endpoint sum is $a$. For an individual difference use ordinary self-comparisons with the prescribed matches and shifts, disjoining over possible shifts with that difference. For the sum use additive coordinates $C=\mathbb Z/m$. For each row entry take variables $v_c$ enabled by the tests for its values $c$, with $\sum_c v_c=1$. The expression $\sum_c c v_c$ equals the unique successful value. Sum these expressions and require $a$. For $m=1$ there is nothing to test. To enable a nonzero translation by a test, put the test source at zero and its target elsewhere on both sides, using private copies as in Section 3. Disjunction uses binary translations summing to one with each enabled by its alternative.

Index by the fixed disjoint union of both endpoint label sets. Denote the appropriate endpoint sum at each $z$ by $\sigma(z)$. Above moving $x$ take translations $u_{x,z,a}$ enabled only by the tests for $\sigma(z)=a$. Impose
$$
                 \sum_{a\in C}u_{x,z,a}=[z=f x]-[z=x].
$$
Use target and source indices respectively in the two brackets. This is an ordinary affine constraint. At the source prescribe a sum of positions equal to $[z=x]$ and at the target above $y$ prescribe a sum equal to $[z=y]$. Their difference is exactly the required sum of shifts. Since exactly one guard succeeds for each $z$,
$$
                 \sum_{z,a} a u_{x,z,a}=\sigma'_{f x}-\sigma_x .
$$
Equation (4) now ties the shift on a single external torsor to the desired total above every $x$. Fixed indices allow binary partial sums. Every comparison admits these choices, completing the proof.

This alternative has its own hypothesis. For instance, a three-transitive permutation image alone does not rule out independent scalings at two fixed labels. Neither construction proves that an unmarked tensor admits suitable transported labels.
