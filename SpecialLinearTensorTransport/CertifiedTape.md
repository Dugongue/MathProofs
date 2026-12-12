# Certifying the stabilizer in expected birthday time

Let $k=\mathbb F_q$ be fixed. Use trilinear forms $T:X\times Y\times Z\to k$ in dimension $n$ on every side. Comparisons satisfy $T'(gx,hy,jz)=T(x,y,z)$. Invert the determinant coordinates to use the natural tensor action.

**Theorem.** There is an always-correct deterministic algorithm **without an oracle** computing generators of the source stabilizer, a comparison if one exists, and witnesses and exact counts for every simultaneous determinant triple. For a source with independent uniform entries and an arbitrary target chosen even after seeing the source, the expected time is
$$
                            q^{n/2}\operatorname{poly}_q(n).
$$
Section 5 uses the published Grochow–Qiao bound, giving worst-case time $q^{\widetilde O(n^{3/2})}$. Invoking the [Qiao–Zhang transporter theorem as in GroupRoute](GroupRoute.md) instead gives worst-case time $q^{O_q(n)}$. With an ordinary TI decision oracle, worst-case time is $q^n\operatorname{poly}_q(n)$ with polynomial-size queries and at most $q^{-\Omega_q(n^2)}$ expected queries. Uniform random choice of a probing subspace also allows arbitrary changes of bases on the source after the sample, with zero error and the same expected bound. In particular special-linear TI can be decided within these bounds.

This strengthens [Tape](Tape.md) by addressing the possible incompleteness of the comparison list. We use [the singular-label argument](BorderLaw.md) and prove the complementary nonsingular assertion below. The new ingredients are using all branches on the source but just one on the target, and extracting several canonical matrices from a random conjugation problem while controlling the dependence between the trace pairing, its inverse and the matrices it selects.

## 1. A certificate from one subspace

A pointed procedure at $x\ne0$ has a finite set of branches. Every branch fails or yields frames, triples of ordered bases, one in each input mode. Under every comparison of marked forms the entire structure including failures and frames must be transported exactly. We use procedures with these properties.

* For each fixed $x\ne0$ on a uniform cube, the probability that **any** branch fails is $O_q(q^{-n})$. The cost of enumerating all branches and frames has polynomial expectation. We use an invariant cost upper bound, a polynomial times a count of enumerated choices.
* On every input it is possible to follow **one** arbitrary branch in polynomial time, obtaining a frame or a failure. Always take at least one branch, declaring failure if no choices are available.

Take fixed subspaces $L\le X,L'\le X'$ of dimension $\lfloor n/2\rfloor+1$. Enumerate all branches on all nonzero source vectors of $L$. On **any** source failure use the fallback below. Otherwise store all source frames, deduplicated, keyed by the full array in frame coordinates. For each nonzero target vector in $L'$ take just one branch. Skip failures. Match one returned frame against all source frames under its key. Do this also with the source itself as target to compute its stabilizer.

Equal keys give genuine comparisons. Conversely every $(g,h,j)$ occurs since $L\cap g^{-1}L'$ contains a nonzero vector $x$. No branch at $gx$ can fail, and the selected frame there pulls back to one of the stored frames at $x$. It is essential that only the source requires exhaustive processing. Even a nonisomorphic target with a huge number of unsuccessful paths has bounded cost.

Cap the number of distinct source frames per key at $(q-1)^2$, and use fallback upon exceeding the cap. This requires more than just the product-one scalar stabilizer since distinct frames for the same key yield distinct maps from a fixed one. Its probability is $q^{-n^2+O_q(n)}$ by [CubeProbe, Section 2](CubeProbe.md). Use the same cap for distinct comparisons. The expected total probing and sorting cost is $q^{n/2}\operatorname{poly}_q(n)$ by summing expectations, even with dependent probes. Sorting uses polynomial comparison cost and polynomial logarithm of the list length. Impose a work limit of $q^n\operatorname{poly}_q(n)$ before fallback, with activation probability at most $q^{-n/2}\operatorname{poly}_q(n)$ by Markov. The union bound for point failures is $O_q(q^{-n/2})$.

For arbitrary rebasing of the source take $L$ uniform using fresh coins. The inclusion probability of any nonzero vector is $(q^{\dim L}-1)/(q^n-1)$. The sums of failure indicators and invariant cost bounds over all vectors are unchanged by rebasing, so the same estimates apply. Uniform sampling by successive basis extensions takes expected polynomial time. The deterministic version needs no such sampling.

**First fallback.** Scan all nonzero vectors on the source for one usable rank $n-12$ label of [Tape, Sections 1–3](Tape.md), requiring also injectivity of the $Y$ flattening. Its complete equivariant frame list has bounded size depending on $q$ alone and polynomial construction time. Take any one such source frame. Scan every nonzero vector on the target for all its frames under that same rank-$(n-12)$ procedure, also taking the source itself as a target. Every comparison sends the chosen label and frame to one of the scanned choices. Thus even with large stabilizers there are at most $O_q(q^n)$ comparison candidates in this case. Sorting, deduplication and explicit output take $q^n\operatorname{poly}_q(n)$ time, paid with probability at most $q^{-n/2}\operatorname{poly}_q(n)$. A target failing the injectivity test cannot match an injective source.

**Second fallback.** Failure to find such a source label, or failure of source injectivity, has probability $q^{-\Omega_q(n^2)}$ by [Tape, Sections 2–3](Tape.md) and the elementary flattening bound. Indeed outside those events a positive fraction of vectors have the prescribed rank and all unusable ones lie in a space of dimension at most $n/64$. This is the only case using an oracle.

For the oracle version use the stabilizer chain fixing the basis vectors of all three modes successively. At each step try all $q^n$ next images by ordinary TI with previous pins. At that step keep a subgroup generated by lifts found so far, starting with the trivial group. Whenever a feasible image is outside its orbit, obtain a lift by greedily completing the pins, using at most $3nq^n$ queries, and adjoin it. Each addition at least doubles the subgroup order, so there are only $O_q(n^2)$ per step. Recompute the orbit on at most $q^n$ vectors by breadth-first search after each addition.

The collected lifts generate the stabilizer by orbit-stabilizer induction, and multiplying the orbit lengths gives its order. Bundle pins per mode as a map from a space with a first vector and forward shift fixing its basis. [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) gives polynomial-size ordinary TI queries. Thus the fallback costs $q^n\operatorname{poly}_q(n)$ and preserves the claimed expectation.

Obtain a source-to-target comparison in this fallback by first testing ordinary TI and then greedily pinning if feasible. Alternatively, for the oracle-free version replace this entire second fallback by the [Qiao–Zhang transporter algorithm, Definition 25 and Theorem 8.10](https://group-iso.github.io/main.pdf#page=95), using [GroupRoute](GroupRoute.md) with the full three general linear groups over $k$ and one layer per mode. The prime-field dimensions are $O_q(n)$. This application uses the full transporter conclusion of the manuscript. The order from generators can also be computed in $q^{O_q(n)}$ time by a permutation stabilizer chain on the three vector sets. Either cost is absorbed by the exceptional probability.

In every case generate the determinant subgroup of the source from the generators, retaining a representative per element by a search on at most $(q-1)^3$ elements. Translate by the comparison. Each attainable tuple has count equal to the source stabilizer order divided by the determinant image size.

## 2. Nonsingular point algorithm

Use the all-branches source test and single-branch target test of [BorderLaw](BorderLaw.md) when $M_x=T(x,-,-):Y\to Z^*$ is singular. Otherwise set
$$
                    A(w)=M_x^{-1}M_w\in\operatorname{End}(Y).
$$
For bounded small dimensions use exhaustive comparison instead of any asymptotic procedures. This normalization turns marked comparisons into conjugation on the values of $A$, with a linear change on $X$ sending $x$ to the target mark. In a basis of $X$ starting with $x$, the matrices are $A_0=I$ and $n-1$ independent uniform matrices conditional on any fixed invertible $M_x$. Require $A$ injective, which fails with probability $q^{-n^2+O(n)}$.

Use $H(w,w')=\operatorname{tr}(A(w)A(w'))$, with radical $R$ of dimension $r$. If $x\in R$, report failure. This costs probability at most $q^{-(n-1)}$, since the $n-1$ random traces must all vanish. In the remaining cases use the following matrices $C$.

* If $r=0$, take the single Casimir matrix $C=\sum_{i,j}(H^{-1})_{ij}A_iA_j$ in any basis.
* If $r>0$, take every $C=A(c)$ for nonzero $c\in R$.

Each choice transforms by conjugation. Put $t=16$ and define $t$ linear forms on $X$ and a subspace $W$ by
$$
        U_a(w)=\operatorname{tr}(A(w)C^{a+1}),\quad 1\le a\le t,
 \qquad W=\{w:H(w,-)\in\langle U_1,\ldots,U_t\rangle\}.
$$
Require the $U_a$ independent. For each $C$ take as branches all ordered eight-tuples in $W$ independent modulo $kx$ in the Casimir case, or modulo $\langle x,c\rangle$ in the radical case. Require that their images under $A$ generate $\operatorname{End}(Y)$ as a unital algebra.

Each retained tuple yields a conjugation-compatible set of $Y$ bases in deterministic polynomial time. Take the first independent matrix words in length-lexicographic order, skipping extensions of dependent words since their products already lie in the span of earlier words of the corresponding lengths. Compute the multiplication table. Apply the finite-algebra algorithm of [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) to the **regular representation in this word basis**. Its explicit matrix-ring isomorphism can be computed deterministically over a fixed finite field. Pull back the matrix units and realize them on $Y$. Choose every nonzero vector in the first diagonal image and apply the first-column matrix units to obtain a basis. The table is the same under conjugation, so these choices are transported exactly.

Use $M_x$ to obtain the dual basis on $Z$ and take the echelon basis of $A(X)$ in the resulting matrix coordinates. Prepend $I$, discarding dependent vectors successively, and pull back by $A$ to give an $X$ basis starting at $x$. Any failed requirement fails that branch. For the one-branch procedure choose one allowable tuple by basis extension, without enumerating alternatives. The number of choices is bounded by $q^{9r+8t}$ times a constant, since $\dim W\le r+t$. We next bound the expectation and failure probability.

## 3. Quadratic conditioning estimate

We give a uniform estimate in all characteristics. Write $D_n=n(n-1)/2+\epsilon(n-1)$ with $\epsilon=1$ for odd characteristic and $0$ otherwise. To specify $H$ requires $D_n$ entries, the upper triangle except $H_{00}$ in odd characteristic, and just the strict upper triangle in characteristic two since $\operatorname{tr}(B^2)=(\operatorname{tr} B)^2$ there.

Consider $N=n-O(1)$ independent random matrices $B_i$ each uniform on an affine subspace of codimension $O(1)$ in $M_n(k)$. Prescribe their Gram entries $\operatorname{tr}(B_iB_j)$ for $i<j$, also $i=j$ in odd characteristic. Put $D'_N=N(N-1)/2+\epsilon N$. The probability is at most $2q^{-D'_N}$ for large $n$. The same bound acquires an extra factor $q^{-(n^2-1)}$ if we also prescribe
$$
                 \sum_{ij}D_{ij} B_i B_j + L(B)                       \tag{1}
$$
for a fixed symmetric $N$-square matrix $D$ of rank $n-O(1)$ and any fixed affine-linear matrix-valued $L$.

**Proof.** In testing (1) retain only $n^2-1$ linear coordinates, with trace-pairing frequencies $P$ in a vector-space complement to $kI$. Expand the indicators by a nontrivial additive character. After taking out the inverse size of the prescribed space the zero frequency contributes one. The absolute value for any quadratic phase is at most $q^{-b/2}$ where $b$ is the rank of its polar form, by squaring the character average and differencing. Restricting to our affine subspaces loses at most $O(n)$ in polar rank in total.

Before restriction, identifying each matrix space with its trace dual, the polar operator has form
$$
          \Lambda\otimes 1+D\otimes J_P,\qquad J_P(B)=PB+BP,
$$
where $\Lambda$ ranges bijectively over symmetric matrices in odd characteristic and alternating matrices otherwise. The second term is absent in the Gram-only case. At $P=0$ and $\operatorname{rank}\Lambda=l>0$, the rank is $ln^2$, with at most $q^{2Nl}$ choices by factorization. These frequencies have negligible total contribution.

For $P\ne0$, set $s=n-\max_\lambda\dim\ker(P-\lambda I)$ over the algebraic closure. This is positive. Every scalar translate of $J_P$ has rank at least $ns$, by triangularizing right multiplication on the column index and looking at the diagonal blocks, all scalar translates of $P$. When $s=1$ we use the sharper lower bound $2n-2$. Write $P=\lambda I+uv^t$ over the closure. After subtracting $2\lambda$, the image is in the sum of the spaces of matrices with column line $ku$ or row line $kv^t$. The map $B\mapsto(v^tB,Bu)$ has rank $2n-1$, and adding the two outer products loses at most one dimension. Any further nonzero scalar shift has rank at least $n^2-(2n-1)$.

Select a nonsingular minor of $D$ of size $n-O(1)$, restrict to its block rows and columns and multiply by its inverse. Triangularizing the resulting coefficient of the identity gives a rank lower bound of $(n-O(1))$ times the scalar-translate bound for $J_P$. For $s=1,2,3$ there are at most $q^{2ns+1}$ possible $P$ since the eigenvalue of multiplicity greater than $n/2$ is Frobenius-fixed. The polar rank is at least $2n^2-O(n)$ even after restriction. There are only $q^{n^2/2+O(n)}$ choices of $\Lambda$. For $s\ge4$ use all $q^{n^2}$ possible $P$ and rank at least $4n^2-O(n)$. These sums tend to zero. This proves the estimates.

Applying the Gram estimate after fixing all random traces shows that each $H$ has probability at most $2q^{-D_n}$. It follows that $\mathbb E q^{9r}=O_q(1)$. Indeed for the uniform distribution on the $D_n$ parameters, the lower-right $(n-1)$-square block in odd characteristic is uniform symmetric. In characteristic two it is also uniform symmetric, as squaring is a bijection on the independent first-row entries. Its nullity is at least $r-1$. A uniform symmetric $m$-square matrix has nullity at least $a$ with probability $O_q(q^{-a(a+1)/2})$, by counting $a$-planes and requiring their first $a$ rows to vanish in adapted coordinates. This proves the cost bound.

## 4. Which tuples are selected?

We now work with the independent matrix distribution of Section 2 and bound the probability of any failed branch by $O_q(q^{-n})$. For the proof only, fix each possible $H$ with $x\notin R$. If $r>0$, also fix one nonzero $c\in R$. We will sum over all such choices.

With $r=0$ take $h=1$ initially fixed matrix $I$. With $r>0$ take $h=2$ and change the coefficient basis to start with $x,c$. The corresponding matrices start with $I,C$. For a fixed $H$ this is a fixed change preserving the independent uniform law of the matrices after $I$ **before** imposing any Gram conditions. All subsequent changes of basis for fixed parameter values are interpreted in this same way. Put $N=n-h$.

For each fixed $H$ and nonscalar $C$, the joint mass is
$$
                       O_q(1)q^{-D_n-n^2}.                            \tag{2}
$$
In the radical case, prescribing the second matrix costs $q^{-n^2}$. In both cases pairings against the $h$ fixed matrices cost $q^{-hN}$ by independence of the trace forms. Apply Section 3 to the remaining Gram conditions, noting $hN+D'_N=D_n-O(1)$. In the invertible Gram case impose the Casimir equation (1) as well. The relevant principal submatrix of $H^{-1}$ has rank $n-O(1)$ by deletion of a bounded number of rows and columns. Its extra factor gives (2) up to a constant. For scalar $C$ the same proof applies when $h=1$, while when $h=2$ scalar $C$ violates injectivity already checked.

Thus, except for probability $O_q(q^{-n})$, we may assume $I,C,\ldots,C^{t+1}$ independent. Indeed for a uniform matrix $C$, expose successive images of a fixed nonzero vector through $t+1$ steps. As long as the previous vectors are independent the next is uniform. Failure costs $O_q(q^{-n})$ by a union bound. Sum (2) over $H,C$ and the at most $q^r$ choices for the radical direction to transfer the estimate, using the bounded moments under uniform Gram parameters in Section 3.

Fix also the $tN$ entries of the $U_a$ on the remaining basis vectors. Equation (2) gains the additional factor $q^{-tN}$ by imposing these independent linear forms before applying Section 3. Their values on the first $h$ vectors are determined. Hence the forms have rank $t$ except for probability $O_q(q^{-n})$, by counting dependent rows in a uniform $t$-by-$N$ matrix. Since $\dim W\ge\operatorname{rank} U$ by the definition of $W$, we can choose $m=8$ members of $W$ independent modulo the first $h$ coefficient vectors. Fix any one such ordered tuple of coefficient vectors, without yet requiring the corresponding matrices to generate. Extend to a basis after the first $h$ vectors. All prescribed pairings and forms are transported by this basis change.

Let $B_1,\ldots,B_m$ be the matrices of these selected members. For each prescribed value of the tuple, put $e$ equal to the dimension it adds to the span of the $h$ fixed matrices and $C^2,\ldots,C^{t+1}$. The joint mass for all the parameters and the tuple is at most
$$
     O_q(1)q^{-D_n-n^2-tN}\,
                    q^{-mn^2+(m-e)(N-m)}.                             \tag{3}
$$
To verify this, pay $q^{-mn^2}$ for the prescribed tuple in addition to the fixed matrices. For each of the remaining $N-m$ matrices impose $h+t+e$ independent trace conditions, including its pairings with the tuple. Apply Section 3 to the remaining Gram block and, when $h=1$, to the Casimir with its still high-rank coefficient matrix. The identity
$$
             D'_N=D'_{N-m}+m(N-m)+D'_m
$$
gives (3), absorbing the bounded number of constraints within the prescribed matrices. No conditional uniformity of the chosen tuple is assumed.

Under the uniform tuple law the event $e<m$ costs $q^{-n^2+O_q(1)}$ by successive exposure, enough even with the loss in (3). For $e=m$ we use that $m$ independent uniform matrices fail to generate the matrix algebra with probability $O_q(q^{-n})$. A common proper nonzero subspace of dimension $a$ costs at most $O_q(q^{-(m-1)a(n-a)})$ after counting choices. Otherwise the generated algebra acts irreducibly. By the finite-dimensional density theorem and Wedderburn's little theorem, if it is proper it centralizes a copy of a field of degree $b\ge2$ dividing $n$. For each $b$ all such copies are conjugate by choosing a field basis of the module, so at most $q^{n^2}$ choices suffice. Their individual centralizer algebras have dimension $n^2/b$. This contributes $q^{-\Omega(n^2)}$ after summing over $b$. For a given $H,C,U$ and radical choice there are at most $q^{8(r+t)}$ ordered coefficient tuples to test. Thus summing (3) over parameters, branches and failing matrix tuples multiplies the $O_q(q^{-n})$ bound by at most a constant times
$
                        \sum_H q^{-D_n}q^{9r}=O_q(1).
$
This covers **all** branches, proving the required bound.


## 5. An oracle-free fallback using the published algebra bound

For an alternative independent of the later transporter manuscript, we give a linear-size encoding of the pinned decision queries into arbitrary algebra isomorphism. [Grochow and Qiao, STOC 2025, Corollary 1.6](https://opus.lib.uts.edu.au/bitstream/10453/189643/2/3717823.3718282.pdf#page=3) gives $q^{\widetilde O(n^{3/2})}$ time over a fixed prime field for algebra isomorphism in dimension $O(n)$. Thus even $q^n\operatorname{poly}_q(n)$ such queries cost $q^{o(n^2)}$, absorbed by the second fallback probability. This gives the same deterministic oracle-free expected bound with worst-case time $q^{\widetilde O(n^{3/2})}$.

Use a constant list of spaces $V_i$ and named bilinear products $V_i\times V_j\to V_l$, at most one output per ordered input pair. Include $X,Y,Z^*$ and the product $X\times Y\to Z^*$ given by $T$. To impose pins use fixed coordinate spaces of dimension at most $n$, mapping into $X,Y$ for their respective pins, and pairing with $Z^*$ into a fixed line for the $Z$ pins. Here are details ensuring these are ordinary bilinear products with independent maps on the named spaces.

* To fix a scalar line give it the usual self-product. An invertible scalar preserving it equals one.
* To pin a vector use a product of two distinct fixed lines into its space with the vector as value on $(1,1)$. To impose a linear map use a product of a fresh fixed line with the domain into the codomain. Thus a coordinate space can be fixed pointwise by a first vector and a forward shift. Omit empty pin lists.

To use just the [prime-field result](https://acm-stoc.org/stoc2025/toc.html), first restrict scalars in the named system to the prime field. On each original space impose the linear maps of multiplication by a fixed field basis, using fresh fixed prime-field lines as above. These force exactly field-linear maps. On the original scalar lines also pin the vector one by fresh prime-field lines to fix them pointwise. Use the following algebra construction over the prime field, with $k$ denoting that field for this construction only. The number of spaces is bounded independently of $n$ and their total dimension is $O_q(n)$.

Choose distinct constants $m_i\ge4$ congruent to one modulo three and take the algebra
$$
       ke\oplus D,\qquad D=\bigoplus_i k^{m_i}\otimes V_i.
$$
Set $e^2=e$. On each summand left and right multiplication by $e$ are the forward shift $J$ and $J^t$ on the first factor. Products in $D$ read only coordinate one of the input blocks, perform the specified bilinear products and put their values in coordinate two of the output blocks. All unspecified products are zero.

The projection onto $ke$ is the unique nonzero character into $k$. In fact a character sends $e$ to zero or one. In the latter case nilpotence of $J$ forces vanishing on $D$, and in the former the images of $J$ and $J^t$ together span each block. Thus $D$ is intrinsic. The unique idempotent over one is $e$. Indeed for $e+v$ idempotent,
$$
                        (I-J-J^t)v=v^2.
$$
In size $m$ the tridiagonal determinant satisfies $d_0=d_1=1$, $d_m=d_{m-1}-d_{m-2}$. Thus $d_m=\pm1$ and $d_{m-2}=0$ at our sizes. The $(1,2)$ entry of the inverse is $d_{m-2}/d_m=0$. As $v^2$ is supported in second coordinates, $v$ has zero first coordinates. Hence $v^2=0$ and $v=0$.

An isomorphism now intertwines both shifts. In each size these generate all matrix units by shifting the projector $I-JJ^t$. Their natural modules of distinct dimensions are nonisomorphic simples. Consequently the isomorphism is exactly a direct sum of $I_{m_i}\otimes g_i$ on $D$, and the remaining equations are precisely the named products. This proves the encoding in every characteristic.

## Context

The birthday approach for matrix codes appears in [Narayanan, Qiao and Tang](https://opencryptology.org/2024/368). Invertible-slice normalization and the conjugacy hull are important in [Couvreur and Levrat](https://opencryptology.org/2025/596). Here the additional ingredient for a nonsingular trace pairing is to contract its inverse and pull the resulting trace tests back to the original space. Compare the independent-entry setting of [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8). [CubeProbe, Section 5](CubeProbe.md) explains the shared-index motivation from [OpenAI's Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). The subspace-intersection certificate now removes the need for a random match. The cost remains exponential and [the unrestricted polynomial reduction](https://arxiv.org/html/2306.03135v2#S1.SS5) remains open.
