# Determinants under solvable matrix group covers

Fix a finite field $k=\mathbb F_q$. All time bounds count the full explicit input, including all given matrices. We use ordinary three-tensor isomorphism (TI) decision over $k$. A comparison can also include ordered linear or bilinear maps, specified subspaces and marked vectors. These are retained throughout. Write $U$ for a designated space on the source side and $U'$ for its counterpart. These may be exposed subquotients on which a comparison induces an isomorphism.

**Theorem.** Suppose a matrix group $H\leq GL_k(U)$ is given by generators, together with an isomorphism $P:U\to U'$ such that every true comparison induces a map in $PH$. If $H$ is solvable, the entire set of attainable determinants on $U$ can be recovered in deterministic polynomial time with a TI oracle. The same holds jointly for any fixed number of designated spaces with separate solvable covers. In particular covers on the three natural modes give a reduction of special-linear TI to ordinary TI over the same field.

This is a covering hypothesis. No generators of the true automorphism group, permutation action of $H$, bound on prime divisors of its order, integer factorization or discrete logarithm algorithm are required. Membership in $PH$ need only be necessary. The proof uses a polynomial-degree permutation **quotient** which it constructs. The kernel can contain large field multipliers that remain unknown.

The result is an informal proof. It does not construct these covers on arbitrary tensors. The general direction in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135) remains open.

## 1. Computations with normal subgroups

We recall a technique from [Luks, Computing in Solvable Matrix Groups, Theorem 4.5 and Section 5](https://ix.cs.uoregon.edu/~luks/solmatgrp.pdf). Let $S$ generate $H$. For $N=\langle T\rangle^H$, the normal closure of a finite list of elements in $H$, and any explicitly evaluable matrix representation $\sigma$ of polynomial dimension, compute a basis of
$$
 L_\sigma(N)=\operatorname{span}_k\{\sigma(x):x\in N\}
$$
made of actual images, retaining the corresponding $x$. Start with the identity and the images of $T$. Repeatedly adjoin independent products of basis members and independent conjugates by members of $\sigma(S\cup S^{-1})$. The final span contains images of the required conjugates and their products. Positive powers include inverses since the group is finite. Each accepted basis member has a witness obtained by the same operations in $H$. The number of enlargements is at most the square of the representation dimension.

In the application $K$ will be the kernel of the action of $H$ on a polynomial-size list of objects. We compute normal generators of $K$ in $H$, even when ordinary generators for $K$ are unavailable. Form the permutation image $D$ from the action of $S$ and use a stabilizer chain on its points with representative words recorded as straight-line programs. These are deterministic polynomial-time permutation operations, as reviewed in [Babai, Automorphism groups, isomorphism, reconstruction, Section on permutation group algorithms](https://people.cs.uchicago.edu/~laci/handbook/handbookchapter27.pdf).

For clarity, let $D_i$ fix the first $i$ points. Use a transversal $T_i$ in $D_i$ for the cosets $tD_{i+1}$, using the identity for the subgroup. Every permutation has a unique normal form $t_0t_1\cdots$ by sifting. Evaluate the representative words in $H$. Lift the following relations between permutations and collect the discrepancies in $H$.

* For each original generator equate its image with its normal form.
* For every $i$, $t\in T_i$ and $u$ a representative from any $T_j$, $j\ge i$, or its inverse, equate $ut$ with its normal form beginning at level $i$.

All discrepancies belong to $K$. In the quotient by their normal closure every element is a word in the representatives. Left multiplication of a normal form by a single representative or inverse reduces again to normal form, by passing the remaining tail to the next level and using induction there. Hence the quotient has order at most $\prod_i|T_i|=|D|$ and already maps onto $D$. This proves the normal generation assertion. There are polynomially many relations and evaluation of straight-line programs needs no expansion into long words. For the initial empty list take $K=H$.

## 2. Finding a small orbit

**Lemma.** Let $V$ be an irreducible $kH$-module of dimension $n$ with explicit generator matrices. Suppose $K\triangleleft H$ is given by normal generators and its image on $V$ is solvable and nonabelian. One can deterministically find a matrix in $\operatorname{End}_k(V)$ moved by $K$ under conjugation whose entire $H$-orbit has size at most $n^5$. The computation is polynomial in the given data.

Work in the images on $V$, keeping lifts when needed. Begin with $N=K$. Maintain that $N$ is normal in $H$, is contained in $K$ and is not central in $K$. Test whether
$$
 [x,y]z=z[x,y]\qquad (x,y\in N,\ z\in K),
 \qquad [x,y]=xyx^{-1}y^{-1}.
$$
Each entry of the difference is trilinear in $x\otimes x^{-T}$, $y\otimes y^{-T}$ and $z$. Indeed each monomial has one entry of each of $x,x^{-1},y,y^{-1},z$. Thus Section 1 supplies a test by basis triples, with actual witnesses to failure. If it fails replace $N$ by the $H$-normal closure of the offending commutator. This is a noncentral subgroup of $K$ inside the derived subgroup of the preceding $N$. As $N$ is solvable, this strictly decreases its order. There are at most $n^2\log_2 q$ decreases in the image. At termination
$$
 [N,N]\subseteq Z(K).
$$

Form $A=\operatorname{span}_k N$ and its center $B$. This algebra $A$ is semisimple. Its radical $J$ is normalized by $H$ and $JV$ is $H$-invariant. Nilpotence rules out $JV=V$, so $JV=0$ by irreducibility, whence $J=0$. Thus $B=\prod_i E_i$ is a product of finite fields with primitive idempotents $e_i$. We use deterministic finite-algebra decomposition over a fixed field as in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495). In particular one may split a commutative semisimple algebra by taking the kernel of $b\mapsto b^q-b$ and splitting by its basis elements at all scalars of $k$.

If $K$ acts nontrivially on $B$, find a moved member of a $k$-basis consisting of elements supported on single field factors. Testing commutation with $K$ uses Section 1. The conjugates of that member are obtained by sending its supporting field to one of the isomorphic factors by a $k$-isomorphism. There are at most $\sum_i [E_i:k]\le n^2$ possibilities.

Otherwise $K$ fixes $B$ pointwise. The group $N$ cannot be abelian, since then $A=B$ and $N$ would be central in $K$. Choose $x,y\in N$ with $yx\ne xy$ by testing a basis of $A$ consisting of group elements. Choose $i$ such that $e_i yx\ne e_i xy$. Then $e_i x$ is moved by $y$. We bound its orbit.

Every commutator of elements of $N$ lies both in $N$ and in $Z(K)$, hence in $B^\times$. For fixed $j$, the matrices $e_j u$ for $u\in N$ are units of $e_j A$ and are simultaneous eigenvectors over $E_j$ under conjugation by $N$. Two with the same eigencharacter have quotient centralizing $e_j N$, hence central in $e_j A$ and in $E_j^\times$. Distinct $E_j$-lines therefore give distinct eigencharacters. Representatives are linearly independent over $E_j$, since a shortest relation between distinct characters can be shortened by applying a group element and subtracting a scalar multiple. There are at most $\dim_{E_j}(e_j A)\le n^2$ such lines.

Conjugation by an element of $H$ sends $e_i x$ to some $e_j u$ for $u\in N$. The map on $e_i V$ is semilinear for the induced isomorphism $E_i\to E_j$. In particular the determinant of the conjugated operator on $e_j V$ over $E_j$ is the image of $\det_{E_i}(x|_{e_i V})$ under that isomorphism. There are at most $[E_i:k]\le n$ such values for each $j$. On a fixed line, scaling by $\lambda\in E_j^\times$ multiplies the determinant by $\lambda^{s_j}$ where $s_j=\dim_{E_j}(e_j V)\le n$. Each determinant value therefore occurs at most $n$ times. There are at most $n$ indices $j$, proving the bound $n^5$. Orbit traversal by the given generators lists the matrices and the generator permutations directly. $\square$

## 3. The permutation quotient and the residual determinants

First test ordinary feasibility. If a base comparison exists, composing it with source automorphisms shows that every source automorphism acts inside the respective covering group. For several designated spaces replace the covers by their direct product acting on the direct sum, preserving the labels of the spaces. Compute a composition series of each designated space for the given covering action, using the finite-dimensional image algebra. Include the natural quotient of every successive pair of terms as a separate constituent $V$.

Start with the empty list of objects on all constituents. Let $K$ be the kernel in $H$ of the action on the accumulated list, which is a disjoint union of whole $H$-orbits tagged by constituent. As long as some constituent has nonabelian $K$-image, apply the lemma there and add its entire orbit. Testing abelianness uses a basis of the span computed from the current normal generators. Each step strictly shrinks $K$ because a moved object is included. If the direct sum has dimension $m$, at most $m^2\log_2 q$ steps suffice. All normal generators are recomputed from the current permutation quotient, so no successive blowup in generating lists occurs.

At termination the algebra $A_V$ spanned by the image of $K$ on each $V$ is commutative semisimple by the same radical argument. Write $A_V=\prod_j E_j$ and $V=\bigoplus_j e_j V$. On these summands the residual actions are multiplications by some $a_j\in E_j^\times$. Their joint determinant on $V$ equals
$$
 \prod_j N_{E_j/k}(a_j)^{s_j}
 =\prod_j a_j^{\,s_j(q^{[E_j:k]}-1)/(q-1)}.
$$
The parameters may be correlated in any way. We never replace the true comparisons by arbitrary choices of these parameters.

## 4. Recovering the exact simultaneous set

Test ordinary feasibility first. On a nonempty comparison the true source self maps on the designated spaces belong to $H$, since they are differences of true comparisons. Every comparison carries the chosen flags to their images under $P$. On the corresponding target constituents identify coordinates using $P$. The resulting constituent maps permute the lists of Section 3 by conjugation. For source self comparisons use the identity in place of $P$.

Test images of the objects successively, keeping each chosen image while extending to a feasible full permutation. A prescribed matrix correspondence $X\mapsto Y$ requires only the commuting diagram $gX=Yg$ on that constituent. Thus an ordinary TI query tests each extension. Obtain one full permutation for the initial comparison. For the source self comparisons take a point stabilizer chain on the list. At each point fix earlier points and try every possible image for that point. For each feasible choice complete one full permutation. The resulting permutations generate the true source permutation image, by removing the successive images one point at a time. The number of completions and queries is polynomial in the list size.

For each resulting full permutation, including the identity on the source, use constructive membership in the **covering** permutation quotient to obtain $h\in H$ inducing it. Evaluate the straight-line program on the original matrices. Set $Q=Ph$ for a comparison and $Q=h$ for a self comparison. Every feasible map in this task is in $QK$. On every constituent use the target identification induced by $Q$. Its residual map belongs to $A_V^\times$.

Here are explicit determinant constraints in these coordinates. For a factor $E_j$ take a nonzero $v\in e_j V$. Introduce a moving copy of $E_j$ linked to $V$ by $t\mapsto tv$ on both sides in the identified coordinates. Its map is forced to be multiplication by the actual $a_j$. Repeated field multiplication maps between copies of $E_j$ force the corresponding powers in the displayed formula by binary exponentiation. The products span their output spaces and the exponents have polynomial bit length. The final power belongs to $k^\times$, so inclusion of $k$ gives a moving $k$-line with this multiplier. Multiply the lines for all constituents of each designated space separately. Mark a nonzero vector to prescribe each product after dividing out the known determinant of $Q$ on that space. Composition flags give exactly these products because the residual action is block upper triangular. Impose every requirement on the same original comparison with the full prescribed permutation. Every true map with the desired determinants extends to these auxiliary maps, and any successful query has the required determinants.

There are only constantly many determinant tuples. The identity-permutation task gives the determinant image of the kernel in the true source group. Adjoin one attainable tuple from each completed source permutation. They generate the full source determinant group, since the selected permutations generate its quotient image and any two lifts differ by a kernel member. Translate by one tuple from the initial comparison to obtain the exact simultaneous set.

All constraints used here are polynomial lists of linear and bilinear arrows and vector marks. Inclusions and quotient projections expose the constituent spaces. To reduce the number of tensors to a constant, use one direct sum with a separate slot per space and per occurrence of a space. Act by the coordinate algebra on these slots, with its basis pinned by a first vector and a forward shift. Link occurrences to the original by identity arrows. Bundle the links, unary arrows and binary arrows separately using disjoint occurrence slots, and encode vectors by maps from a fixed line. These operations preserve precisely the required simultaneous isomorphisms. The fixed-system reduction of [Chen et al., Theorem 4.1](https://arxiv.org/abs/2306.03135) now yields polynomial-size TI instances over $k$. This proves the theorem.

The small-orbit lemma uses solvability only for the successive derived subgroup decreases in the current kernel. Consequently the same result holds when one is given an initial polynomial list of entire conjugation orbits on the constituents whose pointwise kernel has solvable image on every constituent, even if the covering group itself is nonsolvable. The algorithm starts with that list and proceeds unchanged.
