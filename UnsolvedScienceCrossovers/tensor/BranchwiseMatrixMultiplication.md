# Inequivalent fast matrix multiplication schemes from independent branches

In these theorems a scheme of length $r$ is a list of $r$ simple tensors expressing the matrix multiplication tensor, with each factor given in matrix coordinates. Equivalence allows simultaneous de Groote transformations, term reorderings, scalar redistribution within a nonzero term, cyclic mode rotations, and reversals of the cycle with transposes. Over a field these transformations give the full factor-linear isotropy action together with the indicated mode symmetries. The proofs give explicit finite and infinite families of schemes at a common multiplication count.

The integral seeds are Winograd's seven-term $2\times2$ scheme and the new 49-term $4\times4$ repair of the Dumas–Pernet–Sedoglavic scheme by aghilliotti. The exact data below are from the pinned Unsolved Science revision. The common three-vertex action is the one used in our ordered-slice determinant character calculation. The branchwise construction uses coefficientwise contraction as in our tensor-network equations, with the choice of complementary local map retaining the outer summand label. The product-trace separator uses the same double-cycle contraction as aghilliotti's integral-representative analysis. [Winograd submission](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/CS-0001/0jz-winograd-2x2-7m-15a.json) · [Integral repair submission](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/CS-0001/aghilliotti-integral-rank48-residual-reduction.json) · [Ordered-slice determinant character](https://github.com/Dugongue/MathProofs/blob/main/CyclicCongruenceOrientation/MatrixMultiplication.md) · [Tensor-network equations](https://github.com/Dugongue/MathProofs/blob/main/UnsolvedScienceProofTargets/01-tensor-network-unrestricted.md) · [Double-cycle trace submission](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/graveyard/CS-0001/aghilliotti-dps-rank48-integrality-barrier.json)

For completeness, every ordinary factor-linear autotopism of matrix multiplication over a field has the indicated form. If $P(X)Q(Y)=R(XY)$ with $P,Q,R$ invertible linear maps, let $A=P(I)$ and $B=Q(I)$. Evaluating at an identity shows that left multiplication by $A$ and right multiplication by $B$ are invertible, so $A$ and $B$ are invertible matrices. The map $F(X)=A^{-1}R(X)B^{-1}$ is an algebra automorphism, since $F(X)=A^{-1}P(X)=Q(X)B^{-1}$ and applying these two forms gives $F(X)F(Y)=F(XY)$. To see it is inner, take the image of a nonzero vector under the idempotent $F(E_{11})$ and call it $v$. The vectors $F(E_{i1})v$ form a basis: application of $F(E_{1j})$ to a linear relation makes its $j$-th coefficient vanish. In that basis $F(E_{ij})$ are the standard matrix units. Writing $F(X)=CXC^{-1}$ gives the three ordinary input and output maps $P(X)=ACXC^{-1}$, $Q(Y)=CYC^{-1}B$, and $R(Z)=ACZC^{-1}B$. In coefficient coordinates their action is $U\mapsto D^{-\mathsf T}UE^{\mathsf T}$, $V\mapsto E^{-\mathsf T}VF^{\mathsf T}$, and $W^{\mathsf T}\mapsto F^{-\mathsf T}W^{\mathsf T}D^{\mathsf T}$ for three invertible matrices $D,E,F$. This calculation uses the shared three-vertex action in the ordered-slice proof.

## 1. An explicit large family at Strassen's multiplication count

**Theorem.** For each $k\ge 1$, there is a single collection of integral schemes for $4^k\times 4^k$ matrix multiplication, each with $49^k$ terms, that remains pairwise inequivalent over every nonzero commutative ring with identity. The number in the collection is
\[
\prod_{j=0}^{2k-2}\left(1+\binom{2k-2}{j}6^{2k-2-j}\right)
 \ge 6^{(k-1)(2k-1)}.
\]

Use the coefficient convention
\[
 XY=\sum_s\langle U_s,X\rangle\langle V_s,Y\rangle W_s,\qquad
 \langle U,X\rangle=\sum_{i,j}U_{ij}X_{ij}.
\]
Thus $U_s,V_s,W_s^{mathsf T}$ are the three cyclically oriented factor matrices. A *branch* of a scheme is one of its summands, with a chosen inner scheme attached. If an outer scheme is for size $a$ and each branch is given a size-$b$ inner scheme, taking the modewise Kronecker products of the outer factors with that branch's inner factors gives a scheme for size $ab$. Indeed, with paired indices, the matrix multiplication tensor for $ab$ is the regrouped Kronecker product of the two matrix multiplication tensors. First summing over the inner terms gives the same size-$b$ tensor on every branch, and summing over the outer terms gives the size-$a$ tensor. This identity holds over every commutative ring and gives the sum of the inner lengths as the new length.

Let $A$ be the Kronecker square of Winograd's scheme and $B$ be the integral repair. In Winograd's scheme six terms have rank $1$ on every factor and one term has rank $2$ on every factor. Each rank-one matrix has an entry $\pm1$, and the rank-two determinants are $\pm1$, so these ranks hold over every field. All 147 factors of $B$ are primitive over the integers. In particular, they stay nonzero in every field. The output factor of term 40 of $B$ is
\[
\begin{pmatrix}
-1&1&-1&0\\
1&0&0&0\\
0&1&-1&1\\
1&-1&1&0
\end{pmatrix}.
\]
Its determinant is zero since the fourth row is the negative of the first. The minor on rows $1,2,3$ and columns $1,2,4$ is $-1$. Therefore the number $c_K$ of rank-three factors in $B$ is positive over every field $K$.

Take $A^{\otimes(k-1)}$ as the outer scheme. Over any field, its term has rank $2^j$ on every factor exactly when $j$ of the $2k-2$ Winograd factors in its index are rank two. There are $m_j=\binom{2k-2}{j}6^{2k-2-j}$ outer terms at that level. For every tuple $(b_j)$ with $0\le b_j\le m_j$, attach $B$ to the first $b_j$ terms of that level in lexicographic order, and attach $A$ to the other terms. The length is $49^k$. All factors remain nonzero over any field.

Fix any field $K$. The number of factors in the entire scheme with matrix rank $3\cdot 2^j$, counting all three modes, is exactly $c_K b_j$. This uses multiplicativity of ordinary matrix rank under Kronecker product, the power-of-two ranks of $A$, and the fact that the only positive rank divisible by 3 for a $4\times4$ matrix is 3. These counts are invariant under equivalence. Thus the invariant recovers the entire tuple over every field. Any equivalence over a nonzero commutative ring would descend to a field after reducing modulo a maximal ideal. It follows that these schemes remain inequivalent over every such ring. Multiplying $m_j+1\ge 6^{2k-2-j}$ gives the displayed bound. $\square$

## 2. Infinitely many integral schemes with the same ranks and term spectra

**Theorem.** There is an explicit family $(D_t)_{t\ge 0}$ of length-343 integral schemes for $8\times 8$ matrix multiplication. The schemes are pairwise inequivalent over every characteristic-zero field. They have the same complete rank pattern and the same characteristic polynomials of the three cyclic products for every labeled term. Over a finite field of cardinality $q$ and characteristic different from 2 and 3, the same construction gives at least $\lceil q/4\rceil$ inequivalent schemes with those common invariants.

Take Winograd's scheme as the outer scheme and $B$ as the inner scheme in all seven branches. Modify the first branch only. With one-based matrix indices, put $E=E_{21}$ in size 4 and $G_t=I+tE$. Each inner triple there is replaced in cyclic coordinates by
\[
(U,V,W^{\mathsf T})\longmapsto(G_tU,V,W^{\mathsf T}G_t^{-1}).
\]
Here $G_t^{-1}=I-tE$. This is a de Groote action and keeps the inner sum equal to the matrix multiplication tensor, so the branch identity proves correctness for each $t$ over every commutative ring. It preserves all individual factor ranks. At the first vertex the full term's cyclic product is conjugated by $I_2\otimes G_t$, and the products at the other two vertices stay equal as matrices. It therefore preserves all single-term spectra even with term labels.

For a scheme $D$, write $L_{v,i}$ for the cyclic product of the $i$-th term starting at vertex $v$. Define the scalar
\[
 H(D)=\sum_{v=1}^3\sum_{i<j}\operatorname{tr}(L_{v,i}L_{v,j})^2.
\]
Each de Groote transformation conjugates the products at a given vertex by its common change of basis. Rescaling one term's factors with total product one leaves each of its cyclic products fixed. Reordering terms or cycling vertices permutes the terms of the sum. Reversal of the cycle transposes the products and permutes the vertices, and $\operatorname{tr}(X^{\mathsf T}Y^{\mathsf T})=\operatorname{tr}(YX)=\operatorname{tr}(XY)$. This proves invariance, including under the simultaneous geometric action on decompositions over a field.

For the first vertex let $Y_1,\ldots,Y_7$ denote the outer products and $X_1,\ldots,X_{49}$ the inner products. The branch change preserves all pairs except pairs at vertex 1 with one term in branch 1 and the other outside it. The trace of a product of Kronecker matrices factors. Therefore
\[
\begin{split}
 H(D_t)-H(D_0)&=C\left(F(t)-F(0)\right),\\
 C&=\sum_{i=2}^{7}\operatorname{tr}(Y_1Y_i)^2,\\
 F(t)&=\sum_{u,v=1}^{49}\operatorname{tr}(G_tX_uG_t^{-1}X_v)^2.
\end{split}
\]
The finite arithmetic certificate evaluates $C=3$ and $F(t)=1254+384t^2+36t^4$. To reproduce the calculation, form the three coefficients
\[
 \operatorname{tr}(X_uX_v),\quad
 \operatorname{tr}((EX_u-X_uE)X_v),\quad
 -\operatorname{tr}(EX_uEX_v)
\]
for each ordered pair $(u,v)$, convolve that triple with itself, and sum. The full difference is $1152t^2+108t^4$. This is strictly increasing on the nonnegative integers. A characteristic-zero field retains distinct integer values of the invariant. In characteristic different from 2 and 3 the quartic is nonconstant, and each value has at most four preimages, proving the finite-field bound. $\square$

## 3. Large families with all single-term invariants fixed

**Theorem.** For $m\ge 1$, let $r=49\cdot 7^m$ and $N=4\cdot 2^m$. Over a field $K$, there is an explicit family of length-$r$ schemes for $N\times N$ matrix multiplication with identical factor ranks and identical three cyclic characteristic polynomials at every labeled term. It is parametrized by $\operatorname{PGL}_4(K)^b$, with
\[
 b=\begin{cases}7^m-1,&\operatorname{char}K\ne2,\\6^m,&\operatorname{char}K=2.\end{cases}
\]
Each equivalence class contains at most $M^{256b}$ parameter values, where $M=3\binom r2$. In particular over an algebraically closed field, the image of the pair-trace invariants has dimension $15b$. Over $\mathbb F_q$ the count of inequivalent schemes is at least
\[
 \frac{\bigl(q^{15}(1-q^{-2})(1-q^{-3})(1-q^{-4})\bigr)^b}{M^{256b}}.
\]
There are also at least $(L+1)^{12(7^m-1)} / M^{256(7^m-1)}$ inequivalent integral schemes in the family obtained by choosing all strict-triangular entries of the lower and upper unitriangular parameter matrices in $\{0,\ldots,L\}$.

**Proof.** Take $m$ Kronecker copies of Winograd as outer scheme and attach $B$ in each branch. For the first cyclic vertex the outer products $Y_i$ satisfy $\operatorname{tr}(Y_6Y_i)=1$ for $i\ne6$ and $\operatorname{tr}(Y_6^2)=2$. These identities are checked on the exact seven-term scheme. Fix the branch $a=(6,\ldots,6)$. For each other branch $j=(j_1,\ldots,j_m)$, its oriented pair with $a$ has outer trace weight $\alpha_j=2^{\#\{s:j_s=6\}}$. Allow an independent change of basis $G_j$ at the first inner vertex of every branch where this scalar is nonzero in $K$. This admits exactly the stated number of branches, including all and only the words avoiding 6 in characteristic 2. All remaining branches are left fixed. The branch composition formula proves correctness, and the changes preserve all ranks and labeled individual spectra as in Section 2.

Use the multiset of all $M$ traces $\operatorname{tr}(L_{v,i}L_{v,j})$ underlying $H$. It is invariant by the same argument as for $H$. For each active branch $j$, its cross-pairs with the fixed branch include the labeled measurements
\[
 \alpha_j\operatorname{tr}(G_j X_uG_j^{-1}X_v),\qquad u,v\in S,
 \qquad S=\{1,\ldots,14,16,33\}.
\]
The 16 matrices $X_u$ for $u\in S$ are an integral basis of the full matrix space: the determinant of the $16\times16$ matrix of their row-major coordinate vectors is $-1$. Thus they are a basis over every field. The trace form $\operatorname{tr}(XY)$ is nondegenerate over every field since the elementary matrices $E_{ij}$ and $E_{ji}$ pair dually. Consequently, knowing all 256 labeled measurements for one active branch determines $X\mapsto G_jXG_j^{-1}$ on the entire space, by dividing by $\alpha_j$ and using the trace form to recover the image of each $X_u$. Two invertible matrices inducing that conjugation differ by a scalar, since their quotient commutes with every elementary matrix. This recovers the point in $\operatorname{PGL}_4$.

When only the multiset is known, each labeled measurement has at most $M$ possible values. Across the $b$ branches the multiset therefore has at most $M^{256b}$ possible parameter values, and each finer invariant has at most as many. Since equivalence preserves the multiset, this proves the class-size bound. Its elementary symmetric functions give a regular map on the algebraic parameter space $\operatorname{PGL}_4^b$ with finite fibers, so over an algebraically closed field the dimension of the image is $\dim\operatorname{PGL}_4^b=15b$. Counting ordered independent columns of an invertible $4\times4$ matrix and dividing by $q-1$ gives $|\operatorname{PGL}_4(\mathbb F_q)|=q^{15}(1-q^{-2})(1-q^{-3})(1-q^{-4})$, yielding the bound over finite fields.

For the integral assertion, choose each $G_j$ as a product of a lower and an upper unitriangular integer matrix. Its inverse is integral. Over $\mathbb Q$, the resulting $\operatorname{PGL}_4$ points are distinct for distinct choices: the product has $(1,1)$ entry 1, removing scalar ambiguity, and lower and upper unitriangular subgroups intersect trivially, giving uniqueness of the two factors. The $12b$ strict-triangular entries then give the asserted number of rationally inequivalent integral schemes by the same class-size bound. Rational inequivalence implies integral inequivalence. $\square$

## Verification and scope

The universal statements have written proofs. The independent arithmetic checker verifies every coefficient of both seed tensors (64 and 4,096 coefficients), their term counts and primitivity, the Winograd ranks and the specified rank-three minor, both sets of outer pair weights, the unit determinant of the cyclic basis, and all coefficients of the trace polynomial. It uses exact integer arithmetic and the pinned upstream bytes. The first result is a rank-pattern count. The second separates schemes despite their coincident complete rank patterns and termwise cyclic characteristic polynomials. The multiplication counts specify constructions in this model. They give upper bounds and do not establish optimal tensor ranks.

Rank patterns and recursive fast multiplication are established techniques. Prior work includes algorithms for deciding equivalence and extensive finite catalogues of inequivalent rank-23 schemes. The new claims here are the explicit characteristic-uniform recursive count and the quantitative trace-separated families at fixed rank pattern and term spectra. Bibliographic search does not establish priority for either statement. [Berger–Absil–De Lathauwer–Jungers–Van Barel](https://arxiv.org/abs/1902.03950) · [Borowiecki et al., rank-23 catalogue](https://arxiv.org/abs/2611.31155) · [Kauers–Moosbauer, flip graphs](https://www.algebra.uni-linz.ac.at/people/mkauers/publications/kauers23f.pdf)

## Data attribution

The two JSON inputs are unchanged copies from Unsolved Science, revision 3924a870f2e90afc335a10e943d37cfaca94fcdc. The Winograd data were contributed by 0jz and reproduce Winograd's published algorithm. The integral repair data were contributed by aghilliotti and build on the scheme of Dumas, Pernet, and Sedoglavic. Unsolved Science Maintainers and Contributors license the inputs under CC BY 4.0. [Winograd input](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/CS-0001/artifacts/0jz-winograd-2x2.json) · [Integral repair input](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/CS-0001/artifacts/aghilliotti-integral-rank48-residual-reduction/integral-repair49.json) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) · [Upstream license notice](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/LICENSE-DATA)
