# Counting exterior syzygies by their generators

Let $k=\mathbb F_q$ be a fixed finite field. Use independent changes of bases on $X,Z,Y$ with
$$
     \dim X=n,\qquad \dim Z=a,\qquad \dim Y=m=a(n\pm1)/2 .
$$
Assume integrality.

**Theorem.** For an absolute constant $C$, if $a\ge C n^2$, the deterministic algorithm of [Parity](Parity.md) gives witnesses and exact counts for all joint determinant triples in polynomial expected time on independent uniform entries of the source. It always gives the correct answer, uses **no isomorphism oracle**, and the expectation is uniform in the target and in arbitrary changes of bases chosen after seeing the tensors.

This replaces $a\ge 8n^6$ in that argument. The key is a counting lemma for subspaces of many parallel copies of the exterior representation. It bounds the number of subspaces of a given excess over the dimension inequality by counting small matrices extracted from the syzygies. In the invertible case we resample **$n$ columns at once** and bound the obstruction to a single scalar variation, without requiring surjectivity onto a much larger space of variations. A second result gives corank moments already at $a\ge C n$.

The question is [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). For background on independent general linear actions see [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8), and for exterior methods [Kothari, Moitra and Wein](https://arxiv.org/abs/2411.14344). Sharing one variation across copies is crucial to the obstruction estimate, related in motivation to shared indices in [OpenAI, Arithmetic tensor geometry, Section 1.1](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). The theorem remains rectangular. It does not cover independent entries of large cubes or unrestricted worst-case inputs.

## 1. Exterior expansion and the subspaces to be counted

Throughout take $n\ge 8$ and put
$$
 F=\bigwedge^2 X,\quad e=\binom n2,\quad \gamma=(n-1)/2,\quad
 M_x v=x\wedge v.
$$
For a multiplicity space $D=k^h$ and $H\le X\otimes D$ write
$$
      MH=\sum_{x\in X}(M_x\otimes 1)H,\qquad
      \Delta(H)=\dim MH-\gamma\dim H .
$$
The support $\operatorname{supp}H\le D$ is the span of its coefficients, so $H\le X\otimes\operatorname{supp}H$. The core $\operatorname{core}H\le D$ is the largest subspace with $X\otimes\operatorname{core}H\le H$.

**Lemma 1.** The excess $\Delta$ is nonnegative. For an absolute constant $C_0$, the following hold.
$$
\begin{aligned}
 H\ne X\otimes D_0\text{ for all }D_0\le D
                   &\implies \Delta(H)\ge(n-1)/2,\\
 \dim\operatorname{supp}H-\dim\operatorname{core}H
                   &\le C_0\Delta(H),\\
 \#\{H: \Delta(H)\le u\}&\le q^{C_0(h^2+h u)}\qquad (u\ge0).
\end{aligned}
\tag{1}
$$
We may assume $h>0$. The lower gap can also be obtained by a direct graph specialization. We prove the counting and support assertions at the same time.

Order the coordinates of $D$. Let $p_i$ be the dimension of the image on coordinate $i$ after requiring all earlier coordinates to vanish in $H$. These sum to $\dim H$.
A $p$-space in $X$ has exterior image dimension $\gamma p+p(n-p)/2$. The leading-coordinate spaces of $MH$ contain the corresponding exterior images. Hence
$$
             \Delta(H)\ge \tfrac12\sum_i p_i(n-p_i).
             \tag{2}
$$
Split $D=D_1\oplus D_2$ using coordinates with $p_i\ge n/2$ for $D_1$. Project $H$ to $X\otimes D_1$. The kernel and cokernel dimensions together are at most
$$
           \sum_i\min(p_i,n-p_i)\le 4\Delta(H)/n .
$$
Indeed the kernel has at most the small leading dimensions, and the image contains independent projected vectors witnessing all large leading dimensions.

Choose a section on the image and extend to a graph $G$ of
$$
                    A:X\otimes D_1\to X\otimes D_2 .
$$
The sum of the two codimensions of $G\cap H$ in $G,H$ is at most $4\Delta(H)/n$. Adding or removing one vector changes $\Delta$ by at most $n$, so $\Delta(G)\le5\Delta(H)$. If all $p_i$ were zero or $n$ we have $H=G$.

## 2. A graph is controlled by disjoint sets of coordinates

Use the kernel of exterior multiplication $\Gamma^2 X\subseteq X\otimes X$, the symmetric tensors in every characteristic. Then
$$
 \Delta(G)=\operatorname{rank}\left(
       \Gamma^2 X\otimes D_1
       \xrightarrow{\,1\otimes A\,} X\otimes X\otimes D_2
       \xrightarrow{\,\wedge\,} F\otimes D_2\right).
       \tag{3}
$$
Indeed the projection of $MG$ to $F\otimes D_1$ is surjective, and its kernel is the image shown.

Write $A=(A_{ij})$ in the coordinates of $X$. For disjoint index sets $S,T,R$ let $A_{T,S}$ be its block of output indices $T$ and input indices $S$. Then
$$
                        |R|\operatorname{rank} A_{T,S}
                            \le \delta:=\Delta(G).
                        \tag{4}
$$
In (3) take symmetric pairs between $R$ and $S$ and read the output on $R\wedge T$. The resulting matrix consists of $|R|$ copies of the indicated block. This holds after any simultaneous change of basis on $X$. If $\delta<n-2$, (4) on singleton $S,T$ kills every off-diagonal block, in every basis. Shearing a pair of basis vectors then shows all diagonal blocks equal. This is a product graph. With (2) this proves the gap in (1).

For each $i$, the sum of the images of the off-diagonal blocks in row $i$ has dimension at most $9\delta/n$. Take $T=\{i\}$ and divide the other indices uniformly into $S,R$ in two nearly equal sizes. Choose a basis of that sum from the contributing block images. Each basis member comes from a retained block with probability at least $1/3$, whereas the dimension retained is always at most $3\delta/n$ by (4). Dually for each $j$ the common kernel of the off-diagonal blocks of column $j$ has codimension at most $9\delta/n$.

The rank of $A_{ii}-A_{11}$ is at most $9\delta/n$ too. Indeed conjugate by the shear with matrix $1+e_{i1}$ for $i\ne1$. The new $i,1$ block is $A_{i1}+A_{ii}-A_{11}-A_{1i}$, and each off-diagonal block in either basis has rank at most $\delta/(n-2)$.

Consequently $A-1\otimes A_{11}$ has coefficient image in a subspace of $D_2$ of dimension at most $18\delta$ and vanishes on $X$ tensored with a subspace of $D_1$ of codimension at most $18\delta$. Thus the graph's support and core have dimensions differing by at most $36\delta$, using the graph of $A_{11}$ on the multiplicity spaces. Adding one vector can enlarge support by at most $n$ dimensions. Intersecting with a hyperplane reduces the core dimension by at most $n$ since one must impose only the $n$ tests on a basis of $X$. The distance estimate from $G$ to $H$ gives the second assertion of (1).

For the count, fix the coordinate split and bound $\delta\le5u$. Choosing $A_{11}$ and the diagonal differences costs $q^{O(h^2+h u)}$ by the rank bounds. Here an $s$-by-$t$ matrix of rank at most $l$ has at most $q^{(s+t)l}$ possibilities by factoring. For the off-diagonal array take uniform disjoint $S,T,R$ partitioning the indices in three nearly equal sizes, each at least $n/4$. Each off-diagonal block occurs in $A_{T,S}$ with probability at least $1/16$. Each such subarray has at most $q^{O(h u)}$ possible values by (4), since the sum of its row and column dimensions is at most $nh$ and its rank at most $20u/n$.

To justify adding information from these overlapping subarrays, take the off-diagonal array uniform on all allowed arrays and use entropy to base $q$. In a fixed order on the blocks write its entropy as the sum of the conditional entropies given previous blocks. On any subarray the corresponding conditional entropies can only be larger, since fewer previous blocks are used. Hence the expected subarray entropy is at least $1/16$ of the full entropy. This proves the desired count without paying a logarithmic factor.

There are at most $2^h$ coordinate splits. To recover possible $H$ from a graph one can remove at most $4u/n$ dimensions and add at most $4u/n$ dimensions. This costs $q^{O(h u)}$ choices by listing linear equations on the graph and vectors of $X\otimes D$. This finishes Lemma 1.

## 3. A nonsplit variation

Write $B_x:X\to F$ for a linear tuple in $x$, and define
$$
 \mathcal D=\{B_x=P M_x+M_x Q: \ P\in\operatorname{End}F,\
                                      Q\in\operatorname{End}X\}.
$$
Use the doubled tuple
$$
                 N_x=\begin{pmatrix}M_x&B_x\\0&M_x\end{pmatrix}
$$
with multiplicity $D=k^h$ on each side. For $H\le (X\otimes D)^2$ define $\Delta_B(H)=\dim NH-\gamma\dim H$ by the same image-span convention. Put
$$
 I=\{v:(v,0)\in H\},\qquad L=\operatorname{pr}_2 H .
$$
Write $H$ as $I$ plus a graph $(C v,v)$ over $v\in L$ with $C:L\to X\otimes D$ any lifts. Let $K(L)$ be the kernel of $X\otimes L\to F\otimes D$ by exterior multiplication. As in (3),
$$
 \Delta_B(H)=\Delta(I)+\Delta(L)+\operatorname{rank}\left(
         K(L)\xrightarrow{\,M C+B\,}(F\otimes D)/MI\right).
         \tag{5}
$$
The arrow on a sum of simple tensors uses $M_x C v+(B_x\otimes 1)v$ for each $x\otimes v$. Formula (5) follows by projecting $NH$ onto the second copy. In particular all three terms are nonnegative.

**Lemma 2.** For a fixed $B$ there are at most $q^{O(h^2+h u)}$ spaces $H$ with $\Delta_B(H)\le u$. If
$$
     B\notin\mathcal D,\qquad
     \operatorname{core}I=0,\qquad \operatorname{supp}L=D ,
     \tag{6}
$$
then $\Delta_B(H)\ge c_0 h$ for an absolute $c_0>0$.

For the count first fix $I,L$ by Lemma 1. Against one choice $C_0$ with the required bound, take differences $C-C_0$. Their maps on $K(L)$ modulo $MI$ have rank at most $2u$. The corresponding graph spaces enlarged by $I$, using $C-C_0$ in place of $C$, have ordinary exterior excess at most $3u$ by (5) with $B=0$. Distinct original spaces give distinct difference spaces. Apply Lemma 1 with multiplicity $2h$.

For the gap we use a fact about quadratic polynomial identities. If $B\notin\mathcal D$ there is a vector $x$ over the algebraic closure for which
$$
                             B_x x\notin x\wedge X
                             \tag{7}
$$
over that field. Indeed otherwise $b(x)=B_x x$ satisfies $x\wedge b(x)=0$ identically. At $x_1=0$ the equations give $x_i b_{1j}=x_j b_{1i}$ for $i,j>1$, so $b_{1j}|_{x_1=0}=x_j l$ with one common linear polynomial $l$ by coprimality. Take linear functions $y_1=-l$, $y_j=(b_{1j}-x_j l)/x_1$. Then $b-x\wedge y$ has zero first row and its wedge with $x$ is zero, hence it vanishes by the equations involving the first coordinate. All these linear polynomials are defined over $k$.
Writing $y=Q x$ leaves the alternating bilinear map $(x,v)\mapsto B_x v-M_x Qv$, which factors through $F$ in every characteristic. This would give $B\in\mathcal D$.

Set $u=\Delta_B(H)$. Under (6), Lemma 1 shows that $\dim\operatorname{supp}I\le C_0 u$ and $\dim\operatorname{core}L\ge h-C_0 u$. Take $x$ from (7) and a functional $\lambda$ on $F$ over the extension killing $x\wedge X$ and taking $B_x x$ to one. The kernel in (5) contains every $x\otimes x\otimes v$ for $v\in\operatorname{core}L$ after scalar extension. Read the output by $\lambda$ and project to $D/\operatorname{supp}I$. This is well defined modulo $MI$ and gives exactly $v$ modulo that support. Thus the last term in (5) is at least $h-2C_0u$. Rank did not change on scalar extension, proving the gap.

## 4. The random exterior matrix and its corank

Use the minus format $m=\gamma a$. For a basis $(e_i)$ of $X$ write the independent uniform tensor as $\sum_i e_i\otimes T_i$ with $T_i:Y^*\to Z$. Set
$$
           A=\sum_i M_{e_i}\otimes T_i,\qquad
           A_B=\sum_i B_{e_i}\otimes T_i,\qquad
           t=\operatorname{corank} A .
$$
The matrix $A$ is square of size $nm=ea$. We first show for $a\ge C n$, with sufficiently large absolute $C$, that
$$
      \mathbb E \prod_{i=0}^{l-1}(q^t-q^i)\le 1+q^{-\Omega(an)}
                         \qquad (1\le l\le 2n).
      \tag{8}
$$
The product counts ordered independent lists of $l$ kernel vectors. Stack them as a map $Y\to X\otimes k^l$ of image $H$. There are at most $q^{m\dim H}$ choices with this image. On each of the $a$ independent tensor rows the equations have rank $\dim MH$ since the column coordinates of the stacked vectors span $H$. The combined exponent is therefore $-a\Delta(H)$. A product image $X\otimes D_0$ must be full by independence, contributing at most one. All other images have gap at least $(n-1)/2$ and number at each excess $u$ bounded by (1). Summing the geometric tail in half-integer steps proves (8), since $l^2\le 4n^2$ and $a$ is a sufficiently large multiple of $n$.

In particular every fixed moment of $q^t$ is bounded for sufficiently large $n$, and
$$
                        \Pr(t>2n)\le O_q(q^{-4n^2}).
$$
Indeed for $t\ge l$ the product is at least $q^{lt}\prod_{i\ge1}(1-q^{-i})$.

## 5. Uniformity of the coefficient derivative

From now on take $a\ge C n^2$ with a sufficiently large absolute constant. When $A$ is invertible define the functional
$$
                         W(B)=\operatorname{tr}(A^{-1}A_B).
$$
It lies in the affine space $\mathcal W_0$ with prescribed restriction on $\mathcal D$,
$$
             W(P M+M Q)=a\operatorname{tr}P+m\operatorname{tr}Q .
$$
The restriction is consistent. If $P M_x=-M_x Q$ for all $x$, then $Q$ preserves every line by testing on $x$, so the pair consists of opposite scalars and $ae=mn$.

**Lemma 3.** Outside a source event of probability $q^{-\Omega(a n^2)}$, the invertible branch satisfies the following inequality for every nonnegative function $f$.
$$
      \mathbb E[1_{\text{good and invertible}} f(W)]
                       \le \mathbb E_{W_0\text{ uniform in }\mathcal W_0} f(W_0).
                       \tag{9}
$$
Here the indicator specifies the fixed good event of the lemma. We give the proof since the number of resampled columns and the obstruction being counted differ from [JointLaw, Section 3](JointLaw.md).

Delete the last $b=n$ columns in each $T_i$, so that $A=[A_0,U]$ after reordering, with $h=bn=n^2$ columns of $U$. Write $A_B=[A_{B,0},U_B]$. We need only consider full column rank of $A_0$. Fix a basis of its left kernel stacked in a matrix $S$ with $h$ rows. For each $B$ use any $S'$ satisfying
$$
                       S'A_0+S A_{B,0}=0 .
                       \tag{10}
$$
Such solutions exist by full column rank.

Consider a variable **single** tensor column $z=(z_i)_{1\le i\le n}\in Z^n$ with associated maps
$$
         U(z)v=\sum_i M_{e_i}v\otimes z_i,\qquad
         U_B(z)v=\sum_i B_{e_i}v\otimes z_i .
$$
Stack the two $h$-by-$n$ matrices
$$
                 S U(z),\qquad S'U(z)+S U_B(z).
$$
Let $H$ consist of the linear relations on their entries valid for every $z$. Under the entry pairing it lies in $(X\otimes k^h)^2$. We use the tensor-product coordinates in which the entries indexing columns of these matrices correspond to $X$ and those indexing rows correspond to $D=k^h$.

**The bad event.** Exclude any $B\notin\mathcal D$ and solution $S'$ for which $L=\operatorname{pr}_2 H$ has support equal to $D$. The first-intersection space $I$ of Section 3 automatically has zero core. Indeed a nonzero core vector would be a nonzero row combination of $S$ killing $M_x v\otimes z$ for all $x,v,z$, contradicting independence. Thus the excluded systems have $\Delta_B(H)\ge c_0 h$.

For fixed $B,H$, count all arrays $S,S'$ having exactly this relation space. Treating the coefficient at each of the $a$ positions of $Z$ separately, the pair of arrays must annihilate $NH$. Indeed pairing a relation $(u,v)$ with the two tables for a column supported on a single $e_i$ and a single $Z$ coordinate gives precisely the pairing with
$$
                 ((M_{e_i}\otimes1)u+(B_{e_i}\otimes1)v,\
                                  (M_{e_i}\otimes1)v).
$$
There are at most $q^{a(2eh-\dim NH)}$ array choices. For each fixed choice the conditions $SA_0=0$ and (10) have probability
$$
                       q^{-(m-b)(2nh-\dim H)},
$$
since the space of relations is exactly $H$ for each of the $m-b$ independent columns. Combining gives an exponent at most
$$
                      2bnh-a\Delta_B(H)=2h^2-a\Delta_B(H).
$$
The number of $B$ is at most $q^{n^2 e}\le q^{h^2}$. Sum over them and use Lemma 2 for the possible $H$. This bounds the probability of the bad event by
$$
              \sum_{u\ge c_0 h} q^{O(h^2+h u)-a u}
                         \le q^{-\Omega(a h)}
$$
where the index takes half-integer steps and $a/h$ is a sufficiently large constant or larger. Choices of $S,S'$ depending on the exposed columns are covered by this union bound.

**The conditional variation.** Fix good first columns, and condition on $C_1=S U$ with any invertible value of positive probability. The remaining columns are uniform on an affine subspace. Invertibility of $A$ is exactly invertibility of $C_1$. Complete the rows of $S$ by rows $R$ above them with $R A_0=1$. Multiply $A+\varepsilon A_B$ over the dual numbers on the left by the row matrix with blocks $R,S+\varepsilon S'$. Its lower left block vanishes by (10). The logarithmic derivative of the determinant gives
$$
        W(B)=\text{constant}+
            \operatorname{tr}\big(C_1^{-1}(S'U+S U_B)\big).
        \tag{11}
$$
Indeed the upper left block and the row change have derivatives fixed by the first columns. This uses $\det(1+\varepsilon D)=1+\varepsilon\operatorname{tr}D$ and $\varepsilon^2=0$.

The whole functional $W$ varies affinely, by applying (11) on a basis. If its image is a proper affine subspace of $\mathcal W_0$, some $B\notin\mathcal D$ has $W(B)$ constant. The scalar term following the constant in (11), as a linear functional of the last $b$ tensor columns, must factor through $S U$, because it vanishes on the kernel of this conditioning map. Thus for each of the $b$ columns a linear relation exists on the two tables above, with the coefficient on the second table prescribed by the corresponding $n$-column block of $C_1^{-t}$ under the entry pairing. The coefficient on the first table is unrestricted. All these prescribed blocks belong to $L$. Their coefficient vectors in $k^h$ are the columns of an invertible matrix. Hence $\operatorname{supp}L=D$, the excluded case. This proves surjectivity onto $\mathcal W_0$, so uniformity conditionally and (9) follow.

## 6. The singular branch at the same dimensions

Use nonzero right and left kernel elements $r,s$ and put $W(B)=sA_B r$. The functional vanishes on $\mathcal D$. We need the sum estimate of [JointLaw, Section 4](JointLaw.md), with a sharper count to handle $a$ of order $n^2$.

The expected number of nonzero right kernel elements of less than full rank as maps $Y\to X$ is $q^{-\Omega(an)}$ by the proper-image part of (8). For left kernel elements, view $s$ as a map $Z\to F^*$ with image $U$. Put
$$
                  K=\left(\sum_x M_x^t U\right)^\perp\le X .
$$
Then $U\le (M K)^\perp$. Write $j$ for its codimension there. The expected count at fixed image $U$ is at most
$$
       q^{a\dim U-m(n-\dim K)}
                      =q^{-a(j+\Delta(K))}.
$$
This uses the $m$ independent column equations. For fixed $K$ there are at most $O_q(q^{ej})$ choices of $U$ at that codimension. For $K=0$ and proper $U$, sum over $j\ge1$. For $0<K<X$ use the gap of (1), $j\ge0$ and at most $q^{n^2}$ choices for $K$. The case $K=X$ forces $s=0$. Altogether the probability of any nonzero deficient left kernel element is $q^{-\Omega(a)}$.

For completeness fix a full-rank pair $r,s$. After independent coordinate changes on $Y,Z$ they act by projections onto the first $n,e$ coordinates. The corner of the tensor with these columns and rows is uniform in the dual of the space of $B$ and gives exactly $W$ there.
The kernel equations in the corner are exactly annihilation of $\mathcal D$. The equations from $Ar=0$ pair with arbitrary $P M$, and those from $sA=0$ with arbitrary $M Q$. Their independent number is $e^2+n^2-1$ from the scalar calculation in Section 5. The remaining rows give $e(a-e)$ independent equations by spanning of the exterior outputs, and the remaining columns give $n(m-n)$ independent equations since the common kernel of $M_x$ is zero. These use disjoint entries. Hence this pair is in the kernels with probability $q^{-2mn+1}$, and conditionally $W$ is uniform on $\mathcal D^\perp$. There are at most $q^{2mn}$ choices of the pair. Thus outside the deficient-kernel exceptions the expectation of the sum of any nonnegative function over nonzero kernel pairs is at most $q$ times its uniform expectation on $\mathcal D^\perp$. No independence between different choices of the kernel elements is required.

## 7. Algorithm and expected cost

We spell out how the preceding estimates replace all the size-dependent inputs of [Parity](Parity.md). The remaining results there about an operator on $\operatorname{End}(X)$ involve only $n$ and $q$.

Use $W$ on the inverse branch or the pairing of any nonzero kernel pair on the singular branch. For a genuine tensor comparison with first map $g$, the transported $W$ transforms on viewing it as a map $F\to X\otimes X$ by $(g\otimes g)W(\bigwedge^2g)^{-1}$. In the singular case try every image pair on the target, at cost at most $q^{2t}$, after checking equal coranks. For $t>2n$ just enumerate $g$. For other inputs realign indices of $W$ as in [Parity, Section 1](Parity.md), obtaining the operator $\mathcal R$ on $\operatorname{End}(X)$ intertwining conjugation by $g$.

Use the matrix given by the partial trace of $\mathcal R^3$ there. Together with the identity, close under multiplication, linear combinations and $\mathcal R$. When the result is the full matrix algebra, record a basis by a list of operations and perform the same operations on the target. For each basis member $P$ with resulting target matrix $P'$ impose $gP=P'g$. If an invertible solution exists the space is a line, since the common centralizer is scalar. Try the nonzero scalar choices.

On the smaller-algebra event use [Parity, final part of the matching algorithm](Parity.md), with the auxiliary rank-one projections of [Derivative, Sections 5–6](Derivative.md). The needed statements there are as follows.

* For $W$ uniform on either affine space in Sections 5–6 the probability of a smaller algebra is $q^{-\Omega_q(n^2)}$.
* For $t\le 2n$ the smaller-algebra procedure exhausts the necessary first-mode candidates in time bounded by $q^{36n+z}\operatorname{poly}(N)$ for dense input size $N$. Here $z$ is the dimension of the auxiliary simultaneous commutant for the chosen projections. On either uniform law the fourth moment of $q^z$, allowing a maximum over the projection choices in that proof, is at most $q^{O_q(n)}$.

For every distinct $g$ found, solve the ordered tuple problem on the other two modes, including witnesses and counts by determinants as in [Extraction, Section 2](Extraction.md). Every candidate must work on the original tensor. Deduplicate $g$ before summing. This is the same exhaustive algorithm for every source, with no test of the probabilistic events.

The $q^{n^2}$ enumeration factor when $t>2n$ is absorbed by (8). The good derivative laws transfer the smaller-algebra probability and the fourth moment bound by (9) and the sum estimate of Section 6. Thus Cauchy–Schwarz, including the $q^{36n}$ factor, makes that contribution negligible. All exceptional probabilities in Sections 5–6 are $q^{-\Omega(a)}$ or smaller, with absolute exponent constants for sufficiently large $n$. Take $C$ large enough to absorb even the worst-case factor $q^{n^2+O(n)}$ on them. The expected number of kernel marks to try is bounded by (8). Uniformity for input basis changes follows from the invariant full-algebra test, the sum over kernel pairs and the maximum over projection choices. Bounded $n$ needs only exhaustive first-mode enumeration.

For $m=a(n+1)/2$ use the annihilator of the image of $Y^*\to X\otimes Z$, as in [Derivative, Section 7](Derivative.md). On injectivity this gives the minus format on dual modes with a uniform source subspace, equivalently a uniform matrix conditioned to have independent columns. Conditioning costs a bounded factor, and arbitrary choices of basis are allowed. Lack of injectivity on the source has probability at most $q^{-a(n-1)/2}$ and permits enumeration of $g$. Otherwise reject failure of injectivity on the target. Translate the dual first-mode candidates by inverse transpose and finish on the original tensor. This proves the theorem.
