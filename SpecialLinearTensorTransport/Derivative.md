# Comparison search over all finite fields by an alternating form on endomorphisms

Let $k=\mathbb F_q$ be any fixed finite field, with characteristic $p$. Use independent general linear maps $(g,h,f)$ on the three modes $X,Z,Y$ of a tensor in $X\otimes Z\otimes Y$. Take
$$
              \dim X=n,\qquad \dim Z=a\ge n^{10},\qquad
              \dim Y=m=a(n-1)/2
 \tag{1}
$$
when integral. Write $N$ for the dense input length.

## 1. Main theorem

There is a **deterministic, always correct algorithm without any TI oracle** giving witnesses and exact counts for every simultaneous determinant triple. For independent uniform source entries and an arbitrary target its expected running time is polynomial in $N$ when
$$
   \bigl(n\text{ even and }(p\ne2\text{ or }4\mid a)\bigr)
   \quad\text{or}\quad
   \bigl(n\text{ odd and }p\mid n\bigr).
 \tag{2}
$$
In the remaining cases of (1) it has expected time $q^{O(n)}\operatorname{poly}(N)$. The conclusions also hold with $m=a(n+1)/2$. The target can depend arbitrarily on the source. The expected bounds allow arbitrary basis changes on either input, including changes chosen after seeing the entries.

In particular all dimensions can be divisible by $q-1$, for instance with $2(q-1)\mid n$ and $4(q-1)\mid a$. In this example central corrections have trivial determinant image, as does the first exterior determinant character. The result gives average polynomial time for the special-linear question of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) on these formats. It does not address balanced large cubes or unrestricted worst-case complexity.

**Idea.** Start with the coefficient derivative or kernel pairing of [JointLaw](JointLaw.md). Its random part gives an alternating bilinear form on $\operatorname{End}(X)$ with the identity in the radical. In even dimension a second radical direction is forced. Usually a matrix $A$ in that direction lets us evaluate the same random form on $A^2,A^3,\ldots$ and obtain a tuple behaving like fresh random matrices for the purpose of estimating the size of its commutant. We prove an exact row distribution under a minimum-rank condition. A second procedure using externally chosen rank-one matrices controls the expected cost on rare exceptional inputs. The latter point allows an average-time theorem without a decline option.

For the independent-entry context see [Li, Li, Qiao, Tao and Wang, §1.3](https://arxiv.org/pdf/2604.00591#page=8). As in the distinction between shared and independent indices in [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf), one must retain the dependencies between different uses of a tensor. The bilinear identities in Section 3 are what make that possible here. No arithmetic estimates are used.

## 2. The derivative over arbitrary fields

Use $E=X$, $F=\bigwedge^2 X$, $d=n$, $e=\binom n2$. For $M_x u=x\wedge u$ and $T=\sum_i e_i\otimes T_i$ with $T_i:Y^*\to Z$ form
$$
          L=L_M=\sum_i M_{e_i}\otimes T_i:E\otimes Y^*\to F\otimes Z .
$$
This is square of size $md=ae$. For a variable linear tuple $D:X\to\operatorname{Hom}(E,F)$ use the same convention for $L_D$. Compute a tensor $W\in X\otimes X\otimes F^*$ by
$$
  W(D)=\operatorname{tr}(L^{-1}L_D)
     \quad\text{if }L\text{ is invertible},\qquad
  W(D)=sL_D r
     \quad\text{otherwise},
 \tag{3}
$$
where $r$ and $s$ are any nonzero right and left kernel vectors, with $s$ a row. As long as these marks are transported by the induced maps, $W$ transforms as $(g\otimes g)W(\bigwedge^2g)^{-1}$.

Let $\mathcal D$ consist of tuples $D_x=P M_x+M_x Q$ for arbitrary endomorphisms of $F,E$ and set $\mathcal W=\mathcal D^\perp$. In the singular branch $W\in\mathcal W$. In the inverse branch it belongs to the affine space $\mathcal W_1$ specified by
$$
               W(D)=a\operatorname{tr}P+m\operatorname{tr}Q
                    \qquad(D\in\mathcal D).
 \tag{4}
$$
The specification is consistent since the simultaneous endomorphisms of $M$ are scalar and $ae=md$. In the polynomial cases (2) use $W$ unchanged in the singular branch. In the inverse branch subtract, in odd characteristic, the natural map
$$
           x\wedge y\longmapsto (a/2)(x\otimes y-y\otimes x).
$$
Its value on $D$ in (4) is exactly the right side. This follows by composing with exterior projection for $P$ and by partial trace for $Q$, using $m=a(n-1)/2$. In characteristic two under (2), both $a$ and $m$ are even, so the affine space is already linear. Thus both branches supply a tensor in $\mathcal W$ under (2). We keep the letter $W$ after this correction.

The following probability facts use (3) before correction. All constants in the estimates may depend on $q$.

* Up to a source event of probability $q^{-\Omega(a)}$, the inverse branch taken together with invertibility assigns any subset of $\mathcal W_1$ at most its uniform fraction.
* Up to another event of probability $q^{-\Omega(a)}$, the expected number of ordered nonzero kernel pairs yielding any subset of $\mathcal W$ is at most $q$ times its uniform fraction.
* For $t=\operatorname{corank} L$, each fixed moment $\mathbb E q^{jt}$ is bounded. Also $\Pr(t>2n)\le O_q(q^{-4n^2})$.

Here and below an estimate outside an exceptional event concerns the expectation with its indicator of success, without dividing by a conditioning probability. We justify the use of [JointLaw, Sections 2–4](JointLaw.md) beyond its original field. The image of a $j$-space under $M$ has dimension $ej/d+j(n-j)/2$. The only simultaneous endomorphisms are scalar since the kernels of $M_x$ for $x\ne0$ are precisely the lines $kx$. The transposed tuple has strict expansion at reciprocal slope by taking annihilators. These arguments are characteristic free.

In the inverse calculation there, delete the last tensor column and take a row basis $S$ of the left kernel of the remaining matrix $L_0$, which must have full column rank. Write $S'L_0=-S L_{D,0}$. With the indicated exceptional probability excluded, for every $D\notin\mathcal D$ and every such $S'$, the rows of $S,S'$ give a surjection $Z\to(F^*)^{2d}$. In brief, a proper joint image $J$ would have strict expansion under $d$ parallel copies of
$$
             \begin{pmatrix}M_x^t&0\\ D_x^t&M_x^t\end{pmatrix}.
$$
Indeed equality forces the first projection onto by independence of the rows, and the intersection with the second half to be $F^*$ tensored with a proper multiplicity space. Taking a component modulo that space would split the extension and put $D\in\mathcal D$. For this fixed $J$ and $D$, counting arrays and the $m-1$ independent column equations costs at most $q^{-a/2+2d^2}$ by the reciprocal slope denominator. There are at most $q^{nde+(2de)^2}$ choices. Now condition on the invertible value $SU$ for the last $d$ columns $U$ of $L$. The varying part of the derivative at $D$ is
$$
                  \operatorname{tr}((SU)^{-1}(S'U+S U_D)).
$$
Here $U_D$ is the corresponding block of $L_D$. It is nonconstant by the surjection, since the $S'$ components can vary while the $S$ components stay fixed. Hence the conditional affine image is exactly (4). No characteristic-two cancellation is needed.

For the singular calculation, except with probability $q^{-\Omega(a)}$ every nonzero right or left kernel vector has full rank as a map $Y\to E$ or $Z\to F^*$ by strict expansion. For each fixed full rank pair, choose bases so these are coordinate projections. The corner of the tensor cut out by them is $W$, uniform subject to the linear equations of $\mathcal W$, and the other equations concern disjoint entries. As in [JointLaw, Section 4](JointLaw.md), the pair probability is $q^{-2md+1}$ because the unique dependence of the row and column equations comes from the scalar pair. Summation proves the claimed expectation bound. Finally [OrbitSeed, Section 4](OrbitSeed.md) applies with slope denominator at most two. The total variation error against an independent square matrix is $q^{-\Omega(a/n^2)}$, and the independent tail at $2n$ is at most $O_q(q^{-4n^2})$ by counting subspaces in its kernel. Use the moment estimate there for the unbounded moments.

## 3. A row distribution on endomorphisms

Let $V=\operatorname{End}(X)$, $D_0=n^2$. View $W$ as giving a bilinear form on $V$ by pairing with the map $X\otimes X\to\bigwedge^2 X$ sending $x\otimes y$ to $A x\wedge B y$,
$$
                   b_W(A,B)=\operatorname{tr}(R_W(A)B).
 \tag{5}
$$
The trace pairing defines $R_W$ uniquely. All matrix arguments and results transform by conjugation under $g$. For $W\in\mathcal W$ it lies in $\Gamma^2 X\otimes(\bigwedge^2 X)^*$, where $\Gamma^2 X$ means the symmetric tensors inside the tensor square. Indeed annihilating the terms $P M_x$ means its output is killed by exterior projection. This makes $b_W$ alternating in every characteristic, as seen on the spanning tensors $x\otimes x$ of $\Gamma^2 X$. Annihilating $M_x Q$ imposes precisely $b_W(I,B)=0$ for all $B$. Uniformity on $\mathcal W$ is therefore uniformity on symmetric outputs subject to this last row being zero.

**Row lemma.** Let $A_1,\ldots,A_l\in V$ be such that every nonzero coefficient combination has matrix rank greater than $2l$. For uniform symmetric outputs before imposing the identity row condition, the list of rows
$$
                      (b_W(A_i,-))_{1\le i\le l}
$$
has exactly the distribution from a uniform alternating form on $V$. In particular one may take $A_1=I$ and condition on that row being zero to get the law on $\mathcal W$.

To prove this, a dependence tested by matrices $B_i$ is equivalent to the polynomial identity
$$
                      \sum_i A_i x\wedge B_i x=0 .
 \tag{6}
$$
Pair with pure squares and all exterior covectors. The identity is formal, since evaluation at basis vectors and their pair sums detects all homogeneous quadratic coefficients even for $q=2$. Work over the algebraic closure. For generic $x,y$ the $2l$ vectors $A_i x,A_i y$ are independent. Indeed a nontrivial rational relation for random rational $x,y$ costs at most $q^{-2l-1}$ by fixing the variable with a nonzero coefficient matrix after the other is chosen. A union bound proves existence of one independent pair and hence the assertion on an open set.

At a generic $x$, expansion of (6) in a basis starting with the $A_i x$ shows that each $B_i x$ is a combination of them, with a symmetric coefficient matrix. For generic $x,y$ compare the coefficients at $x,y,x+y$. Joint independence forces them to be identical. Thus they are constant, by fixing a generic $x$ and varying $y$ on a dense open set. The $B_i$ are symmetric combinations of the $A_j$ as operators. These dependencies are exactly the universal ones for alternating forms, including the diagonal conditions in characteristic two. Equality of the linear images follows, proving the lemma.

## 4. A forced second direction

Assume (2) and take $W$ uniform in $\mathcal W$. Define $V_0=V$ for even $n$ and $V_0=\ker\operatorname{tr}$ for odd $n$ in (2). In both cases $V_0$ has even dimension $b_0$ and contains $I$. Compute
$$
          K=\{A\in V_0:b_W(A,V_0)=0\},\qquad k_0=\dim K .
$$
Since an alternating form has even rank, $K$ has dimension at least two. Thus we can mark a nonscalar $A\in K$. We will use its powers through $A^{17}$.

### 4.1. Bounding the cost of guessing $A$

For a fixed nonscalar $A\in V_0$ there is a useful crude estimate
$$
                   \Pr(A\in K)\le q^{-D_0+2n+3}.
 \tag{7}
$$
Indeed dependencies of the row at $A$ modulo the identity row correspond to $B\in V_0$ admitting a matrix $C$ with
$$
                      Ax\wedge Bx+x\wedge Cx=0 .
$$
Thus $Bx\in\langle x,Ax\rangle$ at every geometric $x$ where the latter has dimension two. One may choose a basis of such $x$ over the closure, since this is a nonempty open condition for nonscalar $A$. The dimension of possible $B$ is at most $2n$ by evaluation on this basis. Ranks of these linear equations agree under extension, proving (7). If every nonzero combination of $I,A$ has rank greater than four, the row lemma instead gives the exact probability $q^{-(b_0-2)}$.

Let $h=\lfloor n/16\rfloor$ and take $n$ sufficiently large. Except with probability $q^{-\Omega(n^2)}$, every nonscalar in $K$ has rank greater than $2h$. Indeed there are at most $q^{4nh}$ matrices of rank at most $2h$ by factoring through that dimension. Use (7). For $2\le j\le h$ count $j$-spaces in $V_0$ containing $I$ whose nonzero elements have rank greater than $2h$. Each is contained in $K$ with probability
$$
             q^{-(j-1)(b_0-1)+\binom j2},
$$
by the row lemma on the quotient by $I$. The number of candidates is at most $C_q q^{(j-1)(b_0-j)}$, with $C_q=\prod_{i\ge1}(1-q^{-i})^{-1}$. Thus
$$
            \Pr(k_0\ge j)
              \le C_q q^{-(j-1)(j-2)/2}+q^{-\Omega(n^2)}
                 \qquad (2\le j\le h).
 \tag{8}
$$
In particular the event $k_0>h$ has probability $q^{-\Omega(n^2)}$ and every fixed moment of $q^{k_0}$ truncated to $k_0\le h$ is bounded.

### 4.2. The power test

Require
$$
            \operatorname{rank} P(A)>36
              \quad(0\ne P\in k[t],\ \deg P\le17).
 \tag{9}
$$
This takes polynomial time for fixed $q$. For a uniform matrix in $V$, failure has probability $q^{-\Omega(n^2)}$. In fact Jordan form shows that some eigenvalue which is a root of such a $P$ would have eigenspace dimension at least $(n-36)/17$. Let its minimal polynomial have degree $c\le17$ and put $u=\lfloor(n-36)/17\rfloor$. The kernel of that minimal polynomial on $A$ is a vector space over $\mathbb F_{q^c}$ of dimension at least $u$, since the conjugate roots have equal geometric eigenspace dimensions and the polynomial is separable. For a fixed polynomial count injective $k$-linear maps $J$ from $(\mathbb F_{q^c})^u$ to $X$ intertwining multiplication by the root and $A$. There are at most $q^{ncu}$ candidates, each with probability $q^{-ncu}$. When a witness exists there are at least $|\mathrm{GL}_u(\mathbb F_{q^c})|$ witnesses by precomposition. Summing over boundedly many polynomials proves the estimate. Multiplying the resulting count of bad nonscalar matrices by (7) shows that except with probability $q^{-\Omega(n^2)}$, every nonscalar in $K$ passes (9).

For a passing nonscalar $A\in K$, form the ordered tuple
$$
                  \mathcal L_A=(R_W(A^j):2\le j\le17).
 \tag{10}
$$
For fixed passing $A$, conditional on $A\in K$, the tuple is uniform on a subspace of codimension bounded by an absolute constant in $V^{16}$. Indeed apply the row lemma to $I,A,\ldots,A^{17}$ and impose the first two row conditions. One could even set both first rows entirely to zero. Every list of remaining rows vanishing on the span of these 18 matrices extends to an alternating form with these first two rows zero, by completing to a basis. This bounds the codimension by $16\cdot18$. No independence between $A$ chosen by an algorithm and the other rows has been assumed.

## 5. Controlling exceptional costs by a second tuple

Write $c(\mathcal L)$ for the dimension of the common commutant of an ordered tuple. We need moment bounds because a very rare large commutant can dominate an exhaustive enumeration.

**Moment estimate.** For 16 independent uniform matrices of size $b$ and $1\le j\le4$,
$$
                    \mathbb E q^{j c(\mathcal L)}=O_q(1).
 \tag{11}
$$
Count ordered lists of $j$ commuting witnesses, meaning each witness commutes with the sampled tuple. Let $u$ be the largest, over these witnesses, of $b$ minus the largest geometric eigenspace dimension. For $u=0$ the witnesses are scalar. Otherwise there are at most $O_q(q^{2jbu})$ lists. For $u<b/2$ subtract a rational scalar from each matrix leaving rank at most $u$, since a majority eigenspace has rational eigenvalue. For $u\ge b/2$ use the trivial count. The commutant of a witness attaining $u$ has dimension at most $b(b-u)$ by summing over Jordan blocks, since the image of a cyclic generator of a block of length $l$ belongs to a space of dimension at most $l(b-u)$. The list thus costs probability at most $q^{-16bu}$. Sum over $u$ to get (11). The same estimate up to constant factors holds for a uniform distribution on any affine space of bounded codimension.

For (10), sum over all fixed $A$ passing (9) and belonging to $V_0$. Each costs $q^{-(b_0-2)}$ for membership in $K$. Using (11) conditionally gives
$$
      \mathbb E \sum_{\substack{A\in K\text{ nonscalar}\\A\text{ passes (9)}}}
                     q^{4 c(\mathcal L_A)}=O_q(1).
 \tag{12}
$$
This covers any choice of $A$ on that branch.

**Auxiliary procedure.** For arbitrary parity and either affine or linear law for $W$, choose the first 16 coordinate projections $P_i$ onto individual basis lines. Use the tuple
$$
                    \mathcal P=(P_i,R_W(P_i):1\le i\le16).
 \tag{13}
$$
For any such choice in any fixed basis its commutant satisfies (11) with a changed constant. To see this, a commuting matrix is diagonal on these 16 lines with a separate block on the complementary coordinate space $J$. The complementary block must commute with all 16 restrictions of $R_W(P_i)$ to the $J,J$ corner.

These corners are jointly uniform on an affine space of codimension at most 16. It suffices to consider the difference space $\mathcal W$. Any dependency, tested by matrices $B_i$ supported in the complementary corner, would require a matrix $C$ satisfying
$$
             \sum_i P_i x\wedge B_i x=x\wedge Cx ,
$$
since we imposed only the identity row after passing to symmetric tensors. For $x\in J$ this requires $Cx=\lambda x$ with a common scalar $\lambda$. At $x=e_i$ it requires $Ce_i=\lambda_i e_i$. Now use $x=e_i+y$ with $y\in J$ to get $B_i y=(\lambda-\lambda_i)y$. Thus only scalar blocks occur as dependencies. Apply (11) on $J$ and add at most 16 dimensions for the other block.

There are at most $q^{32n}$ ordered choices of these projections under all changes of basis, since each has rank one. Consequently even the maximum of $q^{4c(\mathcal P)}$ over all such choices has expectation $q^{O(n)}$. This bound will be used on a branch of probability $q^{-\Omega(n^2)}$ in (2).

## 6. Algorithm

For bounded $n$ one can simply enumerate $g$. In general the following operations use deterministic polynomial-time linear algebra over the fixed field except for the explicit enumerations.

1. Compute $t$ on both inputs and reject a mismatch. If $t>2n$, use exhaustive enumeration of $g\in\mathrm{GL}(X)$ and the ordered comparison procedure below.
2. Otherwise compute (3) on the source. When $t>0$, choose arbitrary nonzero right and left kernel vectors. On the target try every possible pair of their nonzero images, at most $q^{2t}$ choices. Apply the stated corrections when using (2).
3. Under (2), if $k_0\le h$, choose a nonscalar $A$ in $K$ and test (9). If it passes, use (10). For each target pair keep only matching $k_0$ and try all $A'\in K'$ as the image of $A$. Include $A$ and $A'$ themselves as marks on the ordered tuples. For the other branches including failure of (9), use (13) instead. For the latter tuple try all ordered target lists of 16 rank-one matrices, at most $q^{32n}$ choices by factorization, and evaluate $R_{W'}$ on them. Include both the matrices and their evaluations as in (13).
4. Find one invertible simultaneous intertwiner $g$ of the resulting tuples or certify none. If there is one, enumerate all invertible intertwiners by composing with the units of the source commutant. This costs at most $q^{c(\mathcal L)}\operatorname{poly}(N)$ per tuple pair for the relevant unmarked tuple in (10) or (13). Retain distinct $g$ across all branches and guesses.
5. For each retained $g$ solve the original tensor comparison on the other two spaces and record witnesses and counts by determinant.

Here are details of the algebraic subroutines. In step 4 one must avoid enumerating a potentially large space of *singular* cross maps. The module test in [Extraction, Section 2](Extraction.md) applies to these ordered tuple intertwiners as well. Compute their space $M$ as a right module under the source commutant algebra $B$. If an invertible map $u$ exists then $M=uB$. Compute the radical $J$ and explicit simple matrix factors of $B/J$ by the finite-field algebra algorithms of [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). Check that $M/MJ$ has the regular multiplicities. In a factor $M_l(K)$ this means the first matrix unit $e_{11}$ has image of $K$-dimension $l$. For a basis $v_j$ of that image use $\sum_j v_j e_{1j}$ as generator. Sum over factors and lift to $M$. This generates by nilpotence, hence must be invertible if any invertible map exists. Test it. Only after success enumerate the units by testing elements of the source algebra.

In step 5 write the target tensor in the basis $g e_i$ on the first mode, giving ordered equations $hT_i=T'_i f^{-t}$. Use the same module procedure with pairs of maps, and [Extraction, Section 2](Extraction.md) for their determinant distribution. Briefly the radical units have determinant one. On each simple matrix factor both ambient determinants are powers of the field norm of the factor determinant by the two composition series. Lifting suitable diagonal units and closing their images in $(k^\times)^2$ gives witnesses. The order of the unit group is the product of the general linear group orders times $|J|$, and the fibers of the homomorphism have equal size. Translate by the comparison found and invert the determinant coordinate of $f^{-t}$. Thus large stabilizers of the remaining two modes do not require enumeration. Summing over distinct $g$ counts each comparison exactly once.

Every genuine comparison transports (3) with the marked kernel vectors and intertwines the conjugation actions in (5). In step 3 the spaces $V_0,K$ are transported by conjugation, and in (13) the images of the projections are among the guesses. Thus no comparison is lost. Step 5 removes extraneous candidates. All steps work on arbitrary inputs, including two zero tensors.

## 7. Expected work and the larger format

The branch $t>2n$ costs $q^{n^2}\operatorname{poly}(N)$ times a probability at most $O_q(q^{-4n^2})$. On the other branches, outside the exceptional event of Section 2, **any nonnegative function** of the selected tensor $W$ may be bounded in expectation by the corresponding uniform expectations on the two branches times $1$ and $q$. For the singular case sum the function over all full rank ordered kernel pairs. For a basis-dependent choice use the maximum over permitted choices before this estimate. For instance use the sum in (12) and the maximum following (13). Basis changes on the input preserve the set of eligible kernel vectors and act by conjugation on these tests. This explains why selection after seeing the tensor is harmless.

The exceptional event of probability $q^{-\Omega(a)}$ itself contributes negligibly, since the capped procedure has cost at most $q^{O(n^2)}\operatorname{poly}(N)$ for $t\le2n$. We henceforth estimate on its complement.

On the branch (10), up to polynomial factors the cost is bounded by
$$
                         q^{2t}q^{k_0}q^{c(\mathcal L_A)}.
$$
The first factor has bounded fourth moment by Section 2. The second on this branch has bounded fourth moment by (8), and the third by (12). Hölder's inequality gives the polynomial expected bound, without independence between any of these statistics.

In (2) the branch (13) is needed only if $k_0>h$ or a nonscalar $A\in K$ fails (9). The probability is $q^{-\Omega(n^2)}$ by Sections 2 and 4. Up to polynomial factors its cost is bounded by $q^{36n}q^{c(\mathcal P)}$ because $t\le2n$. The fourth moment of the commutant factor is at most $q^{O(n)}$ including the maximum over bases. Cauchy–Schwarz thus bounds this branch by a negligible expected cost. When (2) fails, simply use (13) throughout for $t\le2n$. The same moment estimate immediately gives the $q^{O(n)}\operatorname{poly}(N)$ bound. Storing and sorting or hashing candidate matrices for deduplication incurs only polynomial overhead, since the logarithm of the number generated is polynomial in $N$.

Finally suppose the original third dimension is $m_+=a(n+1)/2$. Consider the image of the flattening $Y^*\to X\otimes Z$. Failure of injectivity has probability at most $q^{m_+-na}=q^{-m}$ where $m$ is as in (1). Use exhaustive $g$ enumeration with the original ordered comparison procedure on that event. For injective source reject a noninjective target. Take annihilators in $X^*\otimes Z^*$ and choose any bases for them, giving tensors of third dimension $m$. Under the original comparison they are carried by $g^{-t},h^{-t}$, with the new label maps uniquely determined. The annihilator is a uniform $m$-subspace for independent uniform entries conditional on injectivity, hence distributed as the span of an independent uniform matrix of $m$ columns conditioned on full rank. The latter conditioning costs a bounded factor. The estimates for (1) are basis-independent. Use the algorithm through step 4 on the annihilator tensors, invert-transpose the candidates on the first mode, and run step 5 on the **original** inputs. This transfers the expected bound without any choice of determinant normalization for the complement.

The parity condition in (2) supplies the extra radical direction used for the polynomial bound. Without it the argument provides only the second procedure and its stated exponential dependence on $n$.
