# Sparse derivative laws and comparison at smaller aspect ratios

Fix $k=\mathbb F_q$. Use the independent general linear actions on $X,Z,Y$, with
$$
             \dim X=n,\qquad \dim Z=a,\qquad
             \dim Y=m=a(n\pm1)/2
$$
and assume integrality. The source has independent uniform entries.

**Theorem.** For a sufficiently large absolute constant $C$ the following hold as $n$ grows.

* If $a\ge C n^{3/2}$ there is a deterministic always-correct algorithm without any oracle giving witnesses and exact counts for every joint determinant triple in polynomial expected time.
* If $a\ge C n$ the polynomial expected bound holds **conditional on singularity of the square exterior matrix** in Section 1, using the annihilator construction there for the plus sign. For sufficiently large $n$ this is an intrinsic event with probability bounded below by a positive constant depending only on $q$. The algorithm is always correct outside the event too, with unconditional expected cost at most $q^{O(n)}\operatorname{poly}(N)$ for dense input length $N$.

The target is arbitrary, and the target and basis changes may depend on the source. The expectation concerns only the source. Thus at the linear scale there is also a deterministic polynomial-time procedure with an inconclusive option that gives complete answers on a positive fraction of sources.

The first bound improves $a\ge C n^2$ in [Generators](Generators.md). The algorithm is that of [Parity](Parity.md). We prove new distribution estimates. In the inverse case, matching the law of only $O(n)$ linear observations of the operator suffices, counting a full matrix-valued row as one observation. In the singular case a random subspace of alternating forms suffices and need have only linear dimension. We exploit this by fitting the cubic test into small coordinate sets, and by varying the test subspace with the Fourier coefficient being estimated.

For context see [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5), [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8), and [Kothari, Moitra and Wein](https://arxiv.org/abs/2411.14344) on exterior methods. The distinction between a shared index and several independently variable pairs in [OpenAI, Arithmetic tensor geometry, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) is relevant to the fact that we have the **same** random operator in all three factors of the cubic test. Nothing here resolves the independent-entry cube or unrestricted worst-case question.

## 1. Setup

Take first $m=\gamma a$, where $\gamma=(n-1)/2$. Put $F=\bigwedge^2 X$, $e=\dim F=n\gamma$, $V=\operatorname{End}(X)$ and $M_x y=x\wedge y$. Write $T=\sum e_i\otimes T_i$ in a basis of $X$, with $T_i:Y^*\to Z$. For a linear variation $B:X\otimes X\to F$ set
$$
                A=\sum_i M_{e_i}\otimes T_i,\qquad
                A_B=\sum_i B_{e_i}\otimes T_i ,
$$
where $B_x y=B(x\otimes y)$. Write $t=\operatorname{corank} A$. As in [Generators, Sections 4–6](Generators.md) use
$$
  W(B)=
      \begin{cases}
       \operatorname{tr}(A^{-1}A_B),& t=0,\\
       sA_B r,& t>0,
      \end{cases}
$$
for any nonzero right and left kernel vectors $r,s$. Put
$$
   \mathcal D=\{B:B_x=P M_x+M_x Q\text{ for fixed }P\in\operatorname{End}F,\ Q\in V\}.
$$
In the inverse case $W$ lies in the affine space $\mathcal W_0$ given by prescribing $W(B)=a\operatorname{tr}P+m\operatorname{tr}Q$ on $\mathcal D$. In the singular case it belongs to the parallel linear space $\mathcal W=\mathcal D^\perp$. Define a linear operator $R=R_W$ on $V$ by
$$
      \operatorname{tr}(R(H)K)=W(B),\qquad B(x\otimes y)=Hx\wedge Ky .
      \tag{1}
$$
This represents $W$ by an invertible rearrangement on its image. In a comparison with first map $g$ it intertwines conjugation by $g$, provided any kernel marks are transported. Use the uncorrected $W$ in all characteristics.

The plus format is reduced to the minus format by taking the annihilator of the image of $Y^*\to X\otimes Z$ when injective. In that case take the singularity event on this dual input. Failure of injectivity costs at most $q^{-a(n-1)/2}$ in probability and permits enumerating the first map. The annihilator is a uniform subspace. This amounts to using the minus law conditioned on injectivity of the corresponding flattening, which loses only a bounded factor. We translate candidates by inverse transpose and verify on the original input, as in [Parity](Parity.md).

By [Generators, Section 4](Generators.md) for $a\ge C n$ all fixed moments of $q^t$ are bounded, and $\Pr(t>2n)=O_q(q^{-4n^2})$. Singularity has probability bounded below. Indeed the expected number of nonzero right kernel vectors is at least $1-o(1)$ by counting the full-rank maps $Y\to X$. For each such map the kernel condition costs $ea=nm$ independent scalar equations. Their second moment is bounded by the cited estimate, so use Cauchy–Schwarz. The negligible probability of noninjectivity in the plus conversion does not affect the lower bound.

## 2. What small row distributions guarantee

Call the answer $R(H)$ at a specified $H$ a row. Suppose the joint law on **every** list of at most 128 rows agrees with that for uniform $W$ in $\mathcal W$ or in $\mathcal W_0$, using one fixed choice of the two spaces. We record the consequences needed from [Parity, Sections 1, 3–5](Parity.md).

* Except with probability $q^{-\Omega_q(n^2)}$, every unital subalgebra of $V$ stable under $R$ and containing a nonscalar matrix is all of $V$.
* For the auxiliary commutant dimension $z$ used there, even maximizing over the choices of a basis of $X$, $\mathbb E q^{4z}\le q^{32n+O_q(1)}$.

For clarity, the first result in [Parity](Parity.md) uses the joint law of just 64 rows at powers of each fixed matrix in the large-corner generation step, one row for each low-rank input, and adaptive trajectories of length at most 64 for the final exclusion step. Adaptive transcripts give the same probabilities because each specified transcript is an event on the fixed inputs selected by its earlier answers. Only the proof excluding proper invariant algebras containing a large matrix corner needs an adjustment.

Fix an idempotent $P$ of rank $m_0>3n/4$ and a proper nonzero $L\le X$. If all of $R(PVP)$ preserves $L$ then
$$
        \operatorname{tr}(R(A)(u\otimes v))=0
             \quad (A\in PVP,\ u\in L,\ v\in L^\perp).
$$
The variable part of (1) is alternating in $H,K$ under the uniform reference law since the image of a variation of $W$ consists of symmetric tensors. Thus a test using just 16 specified pairs $u,v$ is an event on 16 opposite rows up to constants. Equivalently the alternating identity holds on the whole affine space with a fixed correction. It suffices that the sampled $W$ belongs to this space, as it does throughout.

Put $S=\operatorname{im}P$. Before the identity-row constraints the tests for $A=z\otimes\lambda$, with $z\in S,\lambda\in(\ker P)^\perp$, have rank given by the span of the polynomials
$$
                        v(x)\lambda(x)\,(z\wedge u).
$$
This follows by evaluating on pure squares in the two symmetric slots, as in [Parity](Parity.md). Identity-row constraints cost at most $n^2$ dimensions. If $\dim L\le n/2$, fix $u\ne0$ and take 16 forms $v$ independent on $S$. The scalar products on $S$ span dimension at least $16(m_0-16)$ by choosing a complementary family of $\lambda$ and counting distinct monomials. The wedge part spans at least $m_0-1$ dimensions independently. Otherwise fix $v\ne0$ and take 16 independent $u$ in $L\cap S$. The scalar span has dimension $m_0$ and the wedge span at least $16(m_0-16)$. These ranks suffice to sum over at most $q^{2n^2}$ choices of $P,L$. This proves the needed adjustment.

For the second conclusion, the calculation in [Derivative, Section 5](Derivative.md) concerns only the 16 rows at rank-one coordinate idempotents $P_i$ for a fixed choice of basis. The common commutant of $P_i,R(P_i)$ is block diagonal on those lines and the complement. The complementary corners are uniform up to bounded codimension. Their joint commutant size has bounded fourth moment there. Summing over at most $q^{32n}$ choices of ordered projections gives the bound, including the maximum.

## 3. The cubic test only needs linearly many rows per increment

Define $U$ by the partial trace of $R^3$ over $X^*$ in $V=X\otimes X^*$. For all sufficiently large $n$ test the rectangle of $U$ with first $k_0=2000$ rows and remaining $n-k_0$ columns. Every scalar matrix has zero rectangle. A nonzero linear test of this rectangle has the form
$$
              P(W)=\operatorname{tr}(D R^3)
$$
where $D$ acts on $V$ by left multiplication by a matrix of rank at most $k_0$. In particular $\operatorname{rank} D\le k_0 n$ as an operator on $V$.

Suppose $W$ is uniform on an affine subspace of a reference space, and for each specified list of at most $6k_0 n$ rows the directions of variation project onto the same row space as $\mathcal W$. We claim
$$
                         \Pr(U\text{ scalar})\le q^{-1000n}.
                         \tag{2}
$$
For a nontrivial additive character take three differences of $P$, with independent uniform increments $H_1,H_2,H_3$ in the direction space. The result $P_3$ is trilinear, the sum of the six ordered products in the trace. Three Cauchy–Schwarz bounds give
$$
          |\mathbb E\psi(P(W))|^8\le \mathbb E\psi(P_3(H_1,H_2,H_3)).
$$
For fixed other increments the test in any one variable is a linear combination of at most $6k_0 n$ rows. Indeed cyclically move its operator to the end in each trace. The coefficient operator of each term has rank at most $\operatorname{rank}D$ and each rank-one summand reads one row by its trace pairing. Thus one can replace the three increments by independent uniform elements of $\mathcal W$ **one at a time**, leaving the expectation unchanged. This step does not demand a uniform distribution on all entries.

For any trilinear form the character average cannot decrease when one argument is restricted to a subspace. Average that argument first, giving the probability that a functional vanishes on the corresponding space. We can therefore upper bound the last expectation by the restricted increments of [Parity, Section 2](Parity.md). We record the small supports required for use also in the singular branch.

In coordinates write $W^{ij}_{kl}$ for the output coefficient $ij$ on $e_k\wedge e_l$. The formula is
$$
             U_{ik}=\sum_{j,a',b',c',d'}
                      W^{b'i}_{a'j} W^{d'a'}_{c'b'} W^{jc'}_{kd'} .
             \tag{3}
$$
Change basis within the two parts of the rectangle so that only $k_0$ columns at most are used by the test, by rank factorization. Choose a nonzero coefficient $\lambda$ at $(i_*,k_*)$. Outside the resulting two index sets for the test choose disjoint sets $A',B',C',D'$ of size $s_0=\lceil 200\sqrt n\rceil$ and one further index $j_*$. Such choices exist for sufficiently large $n$. In order use the following free entries of the three independent increments, with $a',b',c',d'$ running over the respective four sets.
$$
         H_1^{b'i_*}{}_{a' j_*},\qquad
         H_2^{d'a'}{}_{c'b'},\qquad
         H_3^{j_*c'}{}_{k_*d'} .
$$
Use symmetry above and alternation below, and no other entries. They belong to $\mathcal W$ by disjoint upper and lower supports within each increment. Just the displayed order survives in (3), since the external row and column force the first and third increments and the disjoint ranges then force each internal summation. The result is $\lambda u^t B z$ for independent uniform vectors $u,z$ and a uniform square matrix $B$ of size $s_0^2$. Its character average is at most $2q^{-s_0^2}$ by averaging over $B$. Thus every nonconstant Fourier coefficient for the rectangle is at most $(2q^{-s_0^2})^{1/8}$ in absolute value. Fourier inversion bounds the zero probability by this quantity plus $q^{-k_0(n-k_0)}$, proving (2).

## 4. Inverse branch

Use the proof of [Generators, Lemma 3](Generators.md) with $b$ columns resampled and $h=bn$ rows in the exposed left kernel. We make its sparse consequence explicit. Let $\mathcal B$ be a finite set of variations $B\notin\mathcal D$. For $a\ge C_2 h$ with an absolute constant $C_2$, except on an event of probability at most
$$
                           |\mathcal B| q^{-c_2 a h}
                           \tag{4}
$$
for an absolute $c_2>0$, the following holds. For exposed columns of full rank, after conditioning on the first columns and the final $h$-by-$h$ block $S U$ there, at each invertible value the functional $W$ is affine uniform and **no** $W(B)$ for $B\in\mathcal B$ is constant.

Indeed for fixed $B$ the obstruction in that proof gives a relation space of doubled exterior excess $u\ge c_0 h$. The number of possible spaces at that excess is $q^{O(h^2+h u)}$ and the array count times the probability of its equations is at most $q^{2bnh-a u}$. Since $bnh=h^2$ these estimates give (4). The scalar derivative argument needs the blocks of the inverse transpose of $S U$ to span their multiplicity space together. It uses only $bn=h$ and holds for every positive integer $b<m$.

For $l$ rows take for $\mathcal B$ all variations outside $\mathcal D$ of the form
$$
                   B(x\otimes y)=\sum_{i=1}^l H_i x\wedge K_i y ,
                        \qquad H_i,K_i\in V .
$$
There are at most $q^{2l n^2}$ choices. No additional constant functional on these rows means precisely that their joint distribution is uniform on the full reference projection, by (1) and the nondegenerate matrix trace pairing. The reference here is $\mathcal W_0$. Importantly (4) permits this statement on **every** such list at once for each good conditioning.

For $a\ge C n^{3/2}$ take $b=\lceil\sqrt n\rceil$ and $l=6 k_0 n$. Choose $C$ sufficiently large. The exception in (4) is at most $q^{-4n^2}$. Now Sections 2–3 apply. Already at $a\ge C n$, taking $b=1,l=128$ gives the same exceptional bound and Section 2, though it gives no cubic estimate by this argument.

## 5. Left kernels without full column rank

In the singular branch a mark $s$ is a linear map $Z\to F^*$. Its image $J$ need not be all of $F^*$. Define
$$
             D_s=J^\perp\le F,\qquad
             \mathcal W_J=\mathcal W\cap (X\otimes X\otimes J).
$$
The rank of a bivector in $F$ is the rank of its contraction map $X^*\to X$. Its support means the image of that map. It lies in the exterior square of its support, by coordinates.

We first bound the likelihood of exceptional kernels when $a\ge C n$. Nonzero right kernel elements $r$ of rank below $n$ as maps $Y\to X$ have probability $q^{-\Omega(an)}$ of occurring by the proper-image estimate in [Generators, Section 4](Generators.md). For the left elements write $K=(\sum_x M_x^t J)^\perp\le X$. When $0<K<X$ and $s$ is in the left kernel we have $J$ contained in the annihilator of $X\wedge K$. Fix $K$ and count all $s$ with this exact $K$ by at most $q^{a(e-\dim(X\wedge K))}$. Each costs probability $q^{-m(n-\dim K)}$ by the independent tensor columns. Thus their combined exponent is
$$
                 -a(\dim(X\wedge K)-\gamma\dim K)
                     =-a(\dim K)(n-\dim K)/2 .
$$
Summing over at most $q^{n^2}$ spaces gives at most $q^{-4n^2}$ for large $C$. The case $K=X$ forces $s=0$. Take the preceding right kernel exception at most $q^{-4n^2}$ too.

For $K=0$ each fixed $s$ has probability $q^{-mn}$ to belong to the left kernel. There are $q^{ae}=q^{mn}$ maps before imposing any conditions. Hence any exceptional probability over a **uniform map** $s$ bounds the probability of existence of such a marked left kernel element with $K=0$.


For $K=0$ put
$$
              k_s=\dim\{Q\in V:x\wedge Qx\in D_s\text{ for all }x\in X\}.
$$
We claim for any nonnegative test $f$ that
$$
 \mathbb E_T\sum_{r,s} f(s,W)
 \le \mathbb E_{s:Z\to F^*}
   \mathbf 1_{K=0}\,q^{k_s}\mathbb E_{W\in\mathcal W_J} f(s,W).
 \tag{5}
$$
Sum on the left over kernel marks with $r$ full rank and $K=0$. Both laws on the right are uniform.

To prove this fix the two maps and let $j=\dim J$. Put them into coordinate form by bases on $Y,Z$ so that only the first $n$ columns and first $j$ rows, respectively, are used. The corner of the independent slices on those rows and columns identifies bijectively with the unrestricted coefficients of $W$ in $X\otimes X\otimes J$. Its equations are precisely the vanishing of $W$ on $\mathcal D$. Indeed $W(PM)$ tests $Ar$ against all coordinates on the first $j$ rows and $W(MQ)$ tests $sA$ on the first $n$ columns, by independence of the corresponding coordinates of the marks. These families have respective ranks $ej$ and $n^2$, the latter since $K=0$. Their overlap has dimension $k_s$. Namely $M_xQ$ agrees with some $P M_x$ modulo output in $D_s$ precisely if $(x,y)\mapsto x\wedge Qy$ modulo $D_s$ is alternating. Such a map factors through $F$ and can then be lifted to $F$. Testing on basis vectors and pairwise sums detects alternation in every characteristic.

The remaining equations cost $e(a-j)$ and $n(m-n)$ independently on disjoint entries. Thus the fixed pair costs probability $q^{-2nm+k_s}$ and gives the asserted uniform corner law. There are at most $q^{nm}$ choices of $r$, proving (5).

## 6. Good left images suffice at linear dimension

Set $r_0=300$. For a uniform $s$ the chance that $D_s$ contains any nonzero bivector of rank at most $r_0$ is at most $q^{2r_0 n-a}$ by matrix rank factorization. In the absence of such bivectors we have $k_s=1$ since a linear operator preserving all lines is scalar.

In this case the 128-row distributions on $\mathcal W_J$ agree exactly with those on $\mathcal W$. In fact a linear relation on those rows corresponds to $B(x\otimes y)=\sum_{i=1}^{128}H_i x\wedge K_i y$ in the annihilator of $\mathcal W_J$. This says $B\in\mathcal D$ modulo maps with output in $D_s$, by the annihilator of an intersection. Thus for some $Q$ we have
$$
                   \sum_i H_i x\wedge K_i x - x\wedge Qx\in D_s .
$$
The left side has rank at most $258$ so vanishes for every $x$. This gives $B\in\mathcal D$ by alternation as before, proving equality of the projected spaces.

For the cubic estimate impose a second condition on $J$. For each nonzero Fourier coefficient in Section 3 fix once and for all the change of basis and sets used there. Let $P_0\le X$ be the coordinate span in that basis of the external row and column sets after this change and the four internal sets and $j_*$. Its dimension is at most $2k_0+4s_0+1$. For each upper pair $i,j$ used in any of those increments require that $J$ restrict onto the whole dual of
$$
               \bigwedge^2 P_0 + (e_i\wedge X)+(e_j\wedge X).
$$
This space has dimension $O(n)$. Failure means that it contains a nonzero element killed by all the $a$ samples. Even summing over all $q^{k_0 n}$ possible tests and all upper pairs, the failure probability is at most $q^{O(n)-a}$.

These conditions allow exactly the same three restricted increments as in Section 3 **on the coordinates used in the test**. For each prescribed upper pair extend its lower form on $P_0$ linearly into $J$, prescribing zero on $e_i\wedge X+e_j\wedge X$. These prescriptions agree on the intersection by disjointness of the supports. Use the same extension on the symmetric upper pair and take zero at all unused upper pairs. The extended increment annihilates $PM$ by symmetry and $MQ$ by the prescribed zeros, so belongs to $\mathcal W_J$. All lower indices in the third difference of (3) either are contracted with upper indices or are external test indices. Hence the extra lower entries outside $P_0$ have no effect. Apply the three differences on $\mathcal W_J$, then restrict each argument of the trilinear average to its lifted subspace as in Section 3. This proves (2) for uniform $W$ in $\mathcal W_J$.

Call $s$ good when both conditions hold. At $a\ge C n$ with $C$ sufficiently large the probability of **any** bad left kernel mark with $K=0$ is at most $q^{-2000n}$ by Section 5. For the good marks (5) costs only a factor $q$. Combining (2) with Section 2 shows that outside the rank exceptions of Section 5 the singular event with **any** pair yielding a smaller algebra from $I,U$ by linear combinations, products and $R$ has probability at most $q^{-500n}$ for large $n$. We must still control the auxiliary cost on bad marks.

## 7. Fourth moment including bad marks

For uniform $s$, let $d$ be the dimension spanned by all bivectors of rank at most $r_0$ in $D_s$ and let $L_s\le X$ be the sum of their supports. Write $l_s=\dim L_s\le r_0 d$, by choosing a basis among these bivectors. For positive $b$ the union bound on $b$ independent bivectors gives
$$
                        \Pr(d\ge b)\le q^{(2r_0 n-a)b}.
$$
We have $k_s\le n(1+l_s)$. Indeed $x\wedge Qx\in D_s$ implies $Qx\in kx+L_s$, since when the wedge is nonzero its support contains $Qx$. Apply this to each basis vector.

Fix 16 coordinate line projections $P_i$ in an arbitrary common basis. The distribution of $R(P_i)$ under the uniform law on $\mathcal W_J$ has codimension at most $17n(17+l_s)$ in $V^{16}$. For any relation there are matrices $K_i,Q$ satisfying
$$
                    \sum_{i=1}^{16}P_i x\wedge K_i x-x\wedge Qx
                            \in\bigwedge^2 L_s
$$
for every $x$. Indeed the bivector belongs to $D_s$ as in Section 6, and its rank is at most 34. This displayed condition extends to the algebraic closure by testing basis vectors and pairwise sums. Over that closure choose a basis of vectors $x$ each having $x,P_1x,\ldots,P_{16}x$ independent. This is possible since the nonempty open set with all the coordinates nonzero spans. For each such $x$ all of $Qx,K_i x$ lie in the span of $L_s,x,P_1x,\ldots,P_{16}x$, by contracting the display with forms annihilating that span. Thus the linear system on the 17 matrices has dimension at most $17n(17+l_s)$ over the closure, hence also over $k$. This bounds the relation space.

The preceding codimension costs at most $q^{17n(17+l_s)}$ in comparison to 16 independent uniform matrices, also after restricting to complementary corners. The fourth moment calculation in Section 2 then applies, with at most 16 extra commutant dimensions from the lines. Maximizing $z$ over bases and kernel marks by summing in (5), on the singular branch outside the rank exceptions we obtain the bound for the expectation of $q^{4z}$ times that event's indicator
$$
              q^{32n+64+O_q(1)} q^{290 n}\,
                       \mathbb E_s q^{18 n l_s}
                   \le q^{330 n}.
$$
Here the tail estimate for $d$ absorbs $18nr_0 d$ by increasing $C$. The estimate holds even with the choice of marks or bases made after seeing the source.

## 8. Comparison and cost

Use the algorithm of [Parity, final section](Parity.md). For bounded $n$ or $t>2n$ enumerate first maps directly. Otherwise require equal coranks, take any source marks when needed and try their possible images at cost at most $q^{2t}$. When the algebra generated from $I,U$ under $R$ and multiplication is full, construct a basis by linear closure, recording the operations. Use the same expressions in the target. For the resulting pairs $H,H'$ impose $gH=H'g$ simultaneously. An invertible solution implies the solution space is a line because the source matrices span $V$. Try all nonzero multiples in that case.

For a smaller algebra try the images of 16 coordinate line projections, at most $q^{32n}$ possibilities. Impose the intertwining equations both for these and for their rows under $R$. Test for an invertible solution by ordered module isomorphism and enumerate all solutions in that case, at most $q^z$ with $z$ the source commutant dimension of the joint tuple. Thus the total cost factor here is at most $q^{36n+z}$.

Deduplicate first maps and finish the ordered tuple comparison on the other two modes, computing determinant counts and witnesses as in [Extraction, Section 2](Extraction.md). Every actual comparison has its marks and projections included, and candidates are verified on the original inputs. These steps are deterministic and contribute only polynomial factors apart from the indicated enumeration sizes.

The tail $t>2n$ and the exceptional events in Sections 1, 4 and 5 of probability $O_q(q^{-4n^2})$ are affordable even at worst cost factor $q^{n^2+O(n)}$. The full algebra branch has bounded expected factor by the moment of $q^{2t}$. In the singular branch and also the inverse branch at $a\ge C n^{3/2}$, outside those exceptions the smaller algebra event has probability at most $q^{-500n}$ and the fourth moment bound is at most $q^{330n}$. For the inverse branch apply Sections 2–3 under each good conditioning of Section 4. Hölder bounds the remaining expected cost factor by
$$
                      q^{36n}q^{330n/4} q^{-375n}.
$$
These estimates are invariant under changes of input bases since the algebra and scalar tests commute with conjugation and the moment takes the maximum over all projections and marks. For $a\ge C n$ the inverse branch still has the fourth moment estimate by Sections 2 and 4, so the unconditional cost factor is at most $q^{O(n)}$. The singularity probability lower bound now gives the conditional assertion, and a polynomial cutoff by Markov gives the positive fraction assertion. Obtaining a polynomial bound on the inverse branch throughout the linear regime remains open here.
