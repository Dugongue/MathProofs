# Extracting low-rank interactions inside an arbitrary tensor

Use a fixed finite field $k=\mathbb F_q$. For a trilinear form on $X,Y,Z$ write $r(y)$ for the rank of $T(-,y,-)$, and similarly on the other modes. All the lists below are intrinsic, meaning that every comparison carries the whole list to the corresponding list. They can include extra vectors.

**Theorem 1.** For any fixed positive integers $r,s$ there is a deterministic polynomial-time algorithm on arbitrary tensors listing a polynomial-size intrinsic subset of $X^*$ containing every
$$
                    T(-,y,z),\qquad r(y)\le r,\quad r(z)\le s .
 \tag{1}
$$
Neither low-rank set needs to span. The algorithm does not try to recognize which of the listed vectors have the indicated witnesses.

**Consequences.** In particular, if (1) spans, deterministic polynomial time with ordinary TI decisions gives witnesses and exact counts for every attainable joint determinant triple. It also suffices that the spans of the low-rank arguments on the two sides have total codimension $O(\log N)$ for dense input length $N$. One may repeat the procedure on successive restrictions, with no bound on the number of layers, and finish at logarithmic slice rank.

**Theorem 2.** Consider a concise pencil $A:D\to U\otimes V$ with image $M$. For fixed $s$ suppose
$$
                \dim\big(M\cap(U\otimes W)\big)\le s\dim W
                                  \quad(W\le V).
 \tag{2}
$$
If $M$ is spanned by matrices of rank one, the same reduction works, again with witnesses and counts. Condition (2) can hold even if every nonzero contraction on either other mode has linear rank. If the basis bound on $M$ is relaxed to two, even with (2) for $s=1$, the restricted special-linear problem retains the full unrestricted question under polynomial-time Turing reductions. With a rank-three basis this is true with (2) for $s=1$ on **both** sides.

These are sufficient classes and restricted equivalences for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). Section 6 gives a faster parameter bound in the presence of a low-rank basis. The list algorithms themselves use no oracle.

## 1. A dimension test and an enumeration lemma

Let $M\le U\otimes V$ be an arbitrary matrix space. Its elements act from $V^*$ to $U$. Under (2) we can enumerate all nonzero $u$ for which $u\otimes v\in M$ for some nonzero $v$, in time polynomial in the input and $(1+\dim M)^{(q-1)s}$. This only uses linear algebra.

Choose one coordinate of $u$ and normalize it to one. Repeat over the choice of coordinate and restore all nonzero multiples. Write $P$ for contraction at that coordinate, sending matrices to $V$. At each node keep a subspace $L\le M$, initially $M$. Repeatedly replace
$$
                     L\ \longleftarrow\ L\cap(U\otimes PL)
$$
until stable. This retains every relevant rank-one tensor in $L$ since $P(u\otimes v)=v$. Discard zero spaces. For each successive coordinate with contraction $Q$, split into $q$ children by intersecting with $\ker(Q-aP)$ for $a\in k$, then perform the same stabilization. At a surviving leaf every nonzero matrix has the required form with the prescribed first factor, since all its rows are the given multiples of its normalized row.

For a node of dimension $d$ and distinct surviving children $L_i,L_j$ of dimensions $d_i,d_j$, contraction by $Q-iP$ kills $L_i$ and sends $L_j$ onto $PL_j$. By stabilization and (2),
$$
                          d\ge d_i+\dim PL_j\ge d_i+d_j/s .
$$
Set $h=(q-1)s$. If $a,b$ are the largest and second largest child dimensions,
$$
             d^h-a^h\ge h(d-a)a^{h-1}\ge(q-1)b^h .
$$
Thus the sum of the $h$-th powers never increases, including at nodes with one child. This proves the bound level by level.

### Passing to a quotient satisfying (2)

There is a canonical subspace $B\le V$ such that the image $\bar M$ in $U\otimes(V/B)$ satisfies (2), and every $\lambda\in V^*$ with $\dim M\lambda\le s$ kills $B$. Here $M\lambda$ denotes the span of the evaluations. Compute $B$ as the smallest maximizer of
$$
                 \dim(M\cap(U\otimes B))-s\dim B .
$$
The objective is supermodular by the inclusion for sums and the identity for intersections. Thus maximizers are closed under intersections and sums. Maximality gives (2) on the quotient by taking preimages. Intersecting $B$ with $\ker\lambda$ would lose at most $s$ dimensions of matrices, so minimality proves the assertion about $\lambda$.

For the polynomial computation, let $\mathcal C$ consist of the contractions $M\to V$ by $U^*$. Equivalently maximize
$$
                       \dim L-s\dim\mathcal C(L)\qquad(L\le M)
$$
and minimize $\dim L$ among maximizers. The two formulations match by taking $B=\mathcal C(L)$ and $L=M\cap(U\otimes B)$, since either strict improvement would contradict maximality. The minimum dimensions match in order because the primary objective is fixed.

For $t=\dim M+2$, use the matrix space from $M^{t-1}$ to $V^{ts}$ with each block independently in $\mathcal C$. If $L$ is the sum of the coordinate projections of an input subspace, its image span is $\mathcal C(L)^{ts}$ and the input subspace can be enlarged to $L^{t-1}$. Thus maximizing dimension minus image dimension optimizes $t(\dim L-s\dim\mathcal C(L))-\dim L$ as required. Use [Ivanyos, Qiao and Subrahmanyam, Theorem 7](https://drops.dagstuhl.de/storage/00lipics/lipics-vol067-itcs2017/LIPIcs.ITCS.2017.55/LIPIcs.ITCS.2017.55.pdf#page=7), padding to square matrices and extending the field as in [LocalRanks, Section 1](LocalRanks.md). Extra zero input coordinates belong to every maximizer. The optimum and its smallest maximizer descend since uniqueness over the algebraic closure gives Frobenius invariance and hence a basis over $k$.

Apply the enumeration to $\bar M$. We have proved that a polynomial-size intrinsic list always contains $u$ whenever
$$
              u\otimes v\in M,\qquad \lambda(v)\ne0,\qquad
                                \dim M\lambda\le s
 \tag{3}
$$
for some $v,\lambda$. The list is intrinsic even if most columns of the original space have large rank.

## 2. Turning individual rank bounds into columns

Put $U=X^*$ and $A=\{T(-,y,-):y\in Y\}\le U\otimes Z^*$. Introduce variables $w=(w_1,\ldots,w_r)\in(Z^*)^r$. Write $\mathcal P_j$ for polynomial **functions** on this space of degree at most $j$. They have the basis of monomials of total degree at most $j$ with every exponent below $q$, by reduction modulo $x^q=x$ and successive univariate interpolation. These spaces are intrinsic under linear changes of variables.

Put $d=(r-1)(q-1)+1$. Treat $u_1,\ldots,u_r$ as vector inputs in $U$. Take the linear span in $(U^*)^{\oplus r}\otimes\mathcal P_d$ of the relations
$$
               P(w)\,L\left(\sum_{i=1}^r u_i\otimes w_i\right),
                  \qquad P\in\mathcal P_{d-1},\quad L\in A^\perp .
$$
Intersect this span with the summand using only $u_1$. Write $M\le U\otimes\mathcal P_d^*$ for the annihilator of the resulting relations on that summand. These operations are polynomial in $N^{O_q(r)}$ using bases. Whenever $\sum_i u_i\otimes w_i\in A$ we have
$$
                           u_1\otimes\operatorname{ev}_w\in M .
 \tag{4}
$$

For any $z\in Z$, take the column
$$
                 \lambda_z(w)=w_1(z)\prod_{i=2}^r(1-w_i(z)^{q-1})
                                \in\mathcal P_d .
$$
Then $M\lambda_z\subseteq A z$. Indeed for $\alpha$ vanishing on $Az$, choose $L=\alpha\otimes z$ and multiply by the product in this expression. All terms after the first vanish as functions, giving the relation $\alpha(u_1)\lambda_z(w)$. This is why eliminating the other vector inputs retains the desired rank bound.

For a nonzero value in (1), take a rank factorization of $T(-,y,-)$ using $u_1=T(-,y,z)$ as the first vector in a basis of its image. Then $w_1(z)=1$, all other $w_i(z)=0$, padding with zeros if necessary. Equation (4) gives a witness for (3) since $\lambda_z(w)=1$ and $\dim Az=r(z)\le s$. Include zero separately. This proves Theorem 1. No rank assumption was used on a third vector or on any complement of the low-rank spans.

The construction deals with repeated uses of the same index by multiplication of functions in a fixed finite-dimensional space. This is related to the distinction between shared and independent indices in [OpenAI, Arithmetic tensor geometry, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). In this calculation the exponent $q-1$ tests vanishing exactly over $k$.

## 3. Using the lists for comparison

With (2) and a rank-one spanning set for $M$, the list in Section 1 spans $U$ by concision. This proves the positive part of Theorem 2 by fixing this mode, as detailed below. For Theorem 1 take the common kernel $X_1$ of the list. If the spans $Y_0,Z_0$ of the low-rank arguments have total codimension $t$, then
$$
                            T(X_1,Y_0,Z_0)=0 .
$$
Thus $T$ restricted to $X_1,Y,Z$ has slice rank at most $t$. Neither span needs to be computed. If the list spans $X^*$ the restriction is already zero.

More generally at each round on the current restricted tensor take the lists for all three modes and replace each space by the common kernel of its list. Stop if no dimension drops. All these flags transport. At any stage if the remaining restriction has slice rank at most $t$, use the frequency lists of [OneRound](OneRound.md) on it in $q^{O(t)}\operatorname{poly}(N)$ time to obtain a final vanishing triple. One may increase $t$ until vanishing is checked. First test ordinary isomorphism, and use the same thresholds on the two inputs.

For each flag layer its dual is spanned by the corresponding marks. The method of [Heavy, Section 4](Heavy.md) pins the images of basis marks by TI decisions, finishing off the triangular entries one field element at a time. For polynomially many layers, encode the nested spaces by inclusions and quotients in one indexed system of arrows as in [Operators, Section 3](Operators.md). All added data are forced by the quotient maps on the original three modes modulo the final triple. Apply [Pinned](Pinned.md) with the [odd](Constructive.md) or [even](Even.md) algorithm at each completed prescription.

Explicitly, on the source take successive stabilizers of the prescribed marks and triangular entries along the identity path. Try all candidate images at each step, completing each feasible one greedily, then obtaining a witness from the pinned algorithm. The representatives together with the terminal kernel give the full determinant image by taking products. Multiply the orbit sizes by the terminal kernel order for the full count. One completed cross comparison translates the image, with equal counts at every attained triple by the homomorphism property. This proves the promised bounds. The same argument works without concision, or one may restore contraction kernels as in [Sparse](Sparse.md).

## 4. One bounded basis can suffice even with large minimum ranks elsewhere

Here is a uniform example where (2) is useful. In $U,V$ of dimension $n$, take $m=\lfloor4n/3\rfloor$ independent uniform vectors $u_i$ and likewise $v_i$, with the two lists independent. Use
$$
                              A(e_i)=u_i\otimes v_i .
$$
With probability $1-q^{-\Omega_q(n)}$, the tensor is concise, satisfies (2) on both sides with $s=3$, and every nonzero contraction on $U^*$ or $V^*$ has rank $\Omega_q(n)$. The rank-one presentation may be hidden.

Indeed each sublist of size $a$ has rank at least $2a/3$ with this probability simultaneously. For a failure on one sublist put $j=\lceil 2a/3\rceil-1$. The probability is at most $C_q q^{-(a-j)(n-j)}$ by counting $j$-subspaces, since their number is at most $q^{j(n-j)}\prod_{\ell\ge1}(1-q^{-\ell})^{-1}$. Here $a-j\ge a/3$ and $n-j\ge n/9$. Sum over at most $m^a$ sublists and all sizes. Also for some fixed $\epsilon>0$ every nonzero functional is nonzero on at least $\epsilon m$ list entries. The failure probability for either list is bounded by
$$
                 q^{n-m}\sum_{i\le\epsilon m}\binom mi(q-1)^i ,
$$
exponentially small for sufficiently small $\epsilon$ by the binomial bound. Together these claims give the two minimum ranks.

Every linear combination with support size $a$ has matrix rank at least $a/3$ by the product rank inequality on its two factor matrices. This gives injectivity. In a $j$-dimensional coefficient subspace one can make $j$ independent coordinate projections all equal to one. Consequently if all its matrices are supported on $U\otimes W$ then $j\le3\dim W$, as claimed. The same reasoning applies on the other side.

## 5. A change at rank two

We detail the reduction to avoid an assumption that a supplied rank-one basis must be mapped to the other supplied basis. By [RankOneBasis](RankOneBasis.md), for an arbitrary input comparison problem and any character $\chi$ of the three determinants, we may use an injective pencil $A:D\to U\otimes V$ with a supplied rank-one basis, such that

* the attainable determinant tuples of $A'f=(g\otimes h)A$ are exactly $(\chi,1,1)$ as the original comparison varies, in order $f,g,h$,
* every nonzero contraction on $U^*$ or $V^*$ has rank $n=\dim U=\dim V\ge2$.

Indeed run the [finite-symmetry construction](../FiniteSymmetryTensorTransport/Finite.md) there with first row $\chi$ and both other rows trivial. Both inversions in the repeated-pencil complement then act on one. Equivalently one can first form that cube and then use the full determinant-preserving transformation of RankOneBasis. Its dimensions give $\dim D>1$.

### A rank-two basis with (2) for $s=1$

Take a new line $ka$ and a copy $D_V$ of $D$. Use
$$
        \widehat A(d)=A(d)+a\otimes d_V
                     \in (ka\oplus U)\otimes(V\oplus D_V).
$$
Projection at the $a$ coordinate is injective as a map from the matrix space into $V\oplus D_V$. This proves (2) with $s=1$. Every nonzero slice has rank at least two, and the supplied basis has rank exactly two.

On the dual of $V\oplus D_V$ the vectors of contraction rank at most one are precisely $D_V^*$. A nonzero $V^*$ component gives rank at least $n$ after projecting to $U$. Their common annihilator recovers $V$, and their contraction images span $ka$. Thus every comparison recovers the original pencil by quotienting the first output by $ka$ and using $V$ in the second output. The label map is unchanged. Conversely lift $(f,g,h)$ by $1\oplus g$ and $h\oplus f$ on the two outputs. This is special-linear whenever the original three determinants are one. A special-linear comparison of the new pencils necessarily has $\det f=1$. This is exactly the test $\chi=1$.

### A rank-three basis with (2) in both directions

Use two copies of $D$ and two lines. Put
$$
       \widetilde A(d)=A(d)+a\otimes d_V+d_U\otimes b
             \in(ka\oplus U\oplus D_U)\otimes(kb\oplus V\oplus D_V).
$$
Each side now has an injective projection of the matrix space by one coordinate contraction. All nonzero slices have rank at least three with equality on the supplied basis. On the first dual, rank at most one again singles out $D_U^*$, since a nonzero $a$ coordinate sees all of $D_V$ and a nonzero $U^*$ coordinate sees rank at least $n$ in $V$. Likewise recover $D_V^*$. These subspaces give lines $kb,ka$ by contraction and recover $ka\oplus U,kb\oplus V$ by annihilation. Quotient by the lines to read the original pencil. Lift by $1\oplus g\oplus f$ and $1\oplus h\oplus f$. This gives the same character test. Both constructions preserve concision and ordinary feasibility.

For completeness, an ordinary comparison set is empty or its determinant set is a coset $tH$ in $(k^\times)^3$. In the latter case $1\in tH$ exactly when every character can attain one on the coset. If $t\notin H$, a cyclic factor in the quotient detects its class, and that factor embeds into $k^\times$ by the exponent bound. Thus a constant number of the above tests suffices over fixed $k$. The test with the trivial character also detects emptiness. The two hardness results concern special-linear comparison on the indicated classes and leave the reduction to ordinary TI open.

## 6. A faster bound for one growing rank

Suppose $Y$ has a basis with ranks at most $r$ and $Z$ one with ranks at most $s$. Neither is supplied. The result of [TwoBases](TwoBases.md) admits the bound
$$
                            N^{O(r)}q^{O(rs)}
$$
with ordinary TI decisions, also for growing parameters. In particular constant $r$ and logarithmic $s$ give polynomial time.

First consider $M\le U\otimes V$ with a basis of $V^*$ on which $\dim M\lambda\le b$. We show how to enumerate all nonzero $u$ with $u\otimes v\in M$ for some nonzero $v$ in time polynomial in the dimensions and $q^b$.

Choose an extension $K/k$ of smallest degree with $|K|>(\dim U) q^b$. Try the maps $\pi:U\to K$ given in coordinates by
$$
                        \pi(u)=\sum_{i=1}^{\dim U}u_i\theta^{i-1}
                              \quad(\theta\in K).
$$
For every fixed subspace of dimension at most $b$, one such map is injective on it, by counting roots over its nonzero vectors. The field may be built by exhaustive search in polynomial time in $|K|$. This use of polynomial evaluation is related to the sampling construction in [Heavy, Section 2](Heavy.md).

For each map and each $0\ne a\in K$, solve linearly for
$$
           L=\{(D,v)\in M\oplus V:(\pi\otimes1)D=a\otimes v\}.
$$
Write $P:L\to V$ for the projection to $v$ and $Q_i:L\to V$ for row $i$ of $D$. Seek simultaneous solutions of
$$
 Q_i x=u_i P x,\qquad \lambda Q_i=u_i\lambda P,\qquad
                     \lambda P x\ne0
$$
for $x\in L,\lambda\in V^*$. Split one coordinate $u_i$ at a time into $q$ children. At each child intersect the current right and left spaces with the respective linear equations. Keep exactly those children on which the pairing $(\lambda,x)\mapsto\lambda Px$ has positive rank. Between different children that pairing vanishes, by evaluating $\lambda Q_i x$ in the two ways. Thus the sum of the child pairing ranks is at most the parent rank, as witnessed by a block diagonal submatrix on suitable lists of vectors. This bounds the number of surviving nodes per level by $\dim V$.

Every surviving leaf gives an actual rank-one matrix by the right equations and the nonzero pairing. Conversely given $u\otimes v\in M$ with both factors nonzero, take a hidden basis member $\lambda$ with $\lambda(v)\ne0$ and choose $\pi$ injective on $M\lambda$. Then $a=\pi(u)\ne0$. For any $(D,w)\in L$ we have $D\lambda=u\lambda(w)$ by that injectivity, so all left equations hold. The right witness is $(u\otimes v,v)$. This proves completeness, including for rectangular or singular maps $P$.

To apply this, write $A\le X^*\otimes Z^*$ for the matrix space from $Y$. Use
$$
 M=\operatorname{im}\left(A\otimes\bigwedge^{r-1}Z^*
                \longrightarrow X^*\otimes\bigwedge^r Z^*\right)
$$
by exterior multiplication on the second factor. Here $r$ may be capped at $\dim Z$, with the zero case handled separately. Each column indexed by a wedge of $r$ hidden basis vectors of $Z$ lies in the sum of their contraction images in $X^*$, of dimension at most $rs$. Apply the enumeration with $b=rs$.

For a rank-$j$ matrix in $A$ with $1\le j\le r$, write it as $\sum_{i=1}^j u_i\otimes v_i$ with both lists independent. To expose $u_i$, wedge with all the other $v_l$ and enough additional vectors extending the independent list to size $r$. This gives a rank-one member of $M$ with first factor $u_i$. Hence the enumerated list spans $X^*$ on concise inputs. The use of exterior multiplication keeps the column bound linear in $s$. Section 3 finishes the argument. This last enumeration needs the column basis hypothesis for completeness, whereas Sections 1 and 2 give an intrinsic list on arbitrary inputs.
