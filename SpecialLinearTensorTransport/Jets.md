# Higher derivatives expose tensor comparisons hidden from the derivation algebra

**Informal results.** Let $k=\mathbb F_q$ have characteristic $p$. From a raw tensor one can compute the vector space of first derivatives that extend to automorphisms through any prescribed order $d$, in deterministic time polynomial in the input length and $d$ over fixed $k$. This works across arbitrarily many powers of the characteristic. For each order, all three mode projections are transported by every tensor comparison.

Over fixed $k$ these spaces give a sufficient test for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). One good projection on **one mode** suffices. The test can work when ordinary derivations project onto the full matrix algebra and none of the expected elementary transformations moving a vector between distinct blocks lifts. In a family in Section 4 all nonzero contractions along that mode even have the same rank over the algebraic closure. A single order equal to an arbitrary power of $p$ reveals the blocks.

## 1. Actual extension through order $d$

Write a tensor as a bilinear map $A:X\times Y\to Z$, and put $G=\mathrm{GL}(X)\times\mathrm{GL}(Y)\times\mathrm{GL}(Z)$. Its linear action on tensors is
$$
((f,g,h)\cdot A)(x,y)=hA(f^{-1}x,g^{-1}y).
$$
For $d\ge1$ let $S_d=k[t]/(t^{d+1})$ and
$$
J_d(A)=\{u\in G(S_d): u(0)=1,\ u\cdot A=A\}.
$$
Write $L_d(A)$ for the set of coefficients of $t$ in those triples. At order one this gives the ordinary derivation triples
$$
cA(x,y)=A(ax,y)+A(x,by).
$$
Addition of first coefficients is induced by group multiplication. Substitution $t\mapsto\lambda t$ handles scalar multiplication. Thus $L_d$ is a $k$-space. The spaces decrease with $d$. A comparison over $k$ carries each one onto its counterpart by simultaneous conjugation. We do not infer smoothness or extension to a formal power series from any finite test.

**Theorem 1.** Bases of all $L_i(A)$, $1\le i\le d$, and corresponding extending triples through their respective orders, are computable in deterministic polynomial time in $d$ and the tensor dimensions over fixed $k$.

**Proof.** Work with matrices over each $S_i$. For $1\le s\le i+1$ use the subgroups $U_s$ congruent to the identity modulo $t^s$. For any subgroup $H\subseteq U_1$, the coefficient of $t^s$ in $H\cap U_s$ is an additive space over $\mathbb F_p$, with kernel $H\cap U_{s+1}$. A list adapted to $H$ has, at each level $s$, elements of $H\cap U_s$ giving a prime-field basis of this coefficient image. In increasing level order and fixed order within a level, the products of these representatives with exponents from $0$ through $p-1$ give every element exactly once. This follows by removing the leading coefficient one level at a time. The number of representatives is at most
$$
i[k: \mathbb F_p]\big((\dim X)^2+(\dim Y)^2+(\dim Z)^2\big).
$$

Inductively suppose there is such a list for $J_{i-1}(A)$, starting with the trivial group at zero. Let $H_i$ be its full preimage in $U_1$ at order $i$. Lift each representative by appending zero as its degree-$i$ coefficient and append a full basis at level $i$. This is adapted to $H_i$. Invertibility follows from the constant terms. For $u\in H_i$ put
$$
u\cdot A=A+t^i E_i(u)\qquad\text{in }S_i .
$$
Since $u(0)=1$, $u$ fixes every tensor divisible by $t^i$ at this order. Consequently $E_i(uv)=E_i(u)+E_i(v)$. Its kernel is exactly $J_i(A)$.

Evaluate $E_i$ on the list. Solve the homogeneous linear system with these columns over the prime field, expanding coordinates. Though multiplying representative words can have higher-degree cross terms, the error of an ordered product is exactly the sum of the errors weighted by its exponents. Thus the solution space describes precisely the exponent lists of the desired kernel.

Take a row echelon basis of that solution space, ordering coordinates by increasing level. Convert each row to its actual ordered product. These products form an adapted list for $J_i(A)$. In fact an ordered word belongs to $U_s$ precisely when all its exponents in levels below $s$ vanish. Such solutions are spanned by rows whose pivots are at level $s$ or later. The projections of the rows pivoting at level $s$ give independent vectors spanning the possible exponent tuples at that level, and hence independent leading coefficients spanning the required image. This proves the induction.

All computations are polynomially many matrix operations over explicitly truncated polynomials, including inversions by the finite series for matrices congruent to identity. The stored representatives are actual coefficient arrays, so expression lengths do not grow along the induction. The first level gives the desired basis over the prime field. Select linearly independent members over $k$ for a $k$-basis. This proves Theorem 1. $\square$

In particular one need not make an arbitrary choice of lower-order lifts for a proposed first derivative and treat a failure of those choices as a genuine obstruction. The linear system retains all possible corrections through the preceding order.

## 2. A one-mode reduction

Let $N$ be the explicit input length and fix constants $c,C>0$. For a chosen mode $X$ and any $1\le d\le (N+2)^c$ form the unital associative algebra
$$
R_d=k\langle a:(a,b,c')\in L_d(A)\rangle\subseteq\operatorname{End}_k X.
$$
Take the span and close under products. Write $I=\operatorname{rad}R_d$ and $R_d/I=\prod_j M_{s_j}(E_j)$. In each layer $I^uX/I^{u+1}X$ let the nonzero isotypic parts have dimensions $s_j m_{ju}$ over $E_j$, with $m_{ju}$ the multiplicity of the column module. All computations use linear algebra and [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18).

**Theorem 2.** Over a fixed finite field, assume that for some such mode and order each nonzero part satisfies
$$
 s_j m_{ju}[E_j:k]\ \le\ C\log_2(N+2).
$$
Then one can recover all simultaneous determinant triples by a deterministic polynomial-time Turing reduction to ordinary TI over $k$. A second sufficient test, using the [basic label algebra theorem](../TensorDeterminantsBeyondTriangularLabels/Basic.md), allows arbitrary field degrees when $s_j=m_{ju}=1$. There is no bound on the dimensions of the other two modes.

**Proof.** Try all indicated modes and orders if necessary. Every comparison transports $R_d$, its radical filtration, and the central idempotents of its semisimple quotient. An ordinary TI query can prescribe any of these idempotent matches by exposing conjugation on endomorphisms by evaluation, a subspace by inclusion and a quotient by projection. Numerical field identifications can be fixed by specifying the image of a generator of each center field, with at most the field degree many possibilities by finite-field factorization. The induced isotypic parts are then matched. The diagram encoding of [Classical, Section 2](Classical.md) keeps the original tensor and all pins in each query and reduces them to ordinary TI by [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4).

For a part of small $k$-dimension match an ordered basis one vector at a time. Each has polynomially many possible images in its target part. Under the second alternative a large part is one-dimensional over its center, so the map is already restricted to a field multiplier in coordinates respecting the center match. In the small case, a rational flag is now fixed on $X$, by concatenating bases inside successive layers in matched order. Remaining upper triangular entries can be exposed in order of increasing superdiagonal by the intervals of this flag. At each such interval only the corner entry is still unknown. This leaves a fully specified label map and an ordered matrix tuple on the other two modes. Compute the simultaneous determinants there as in [Classical, Section 6](Classical.md), by a generator of the comparison module and multiplicities on both spaces for its source endomorphism algebra.

For the field alternative choose splittings of the filtration and take an explicit representative of each already fixed map or field identification. After removing this block-diagonal map, allow all upper blocks and on the diagonal the field multipliers or $k$-scalars on the fixed parts. This is the unit group of an algebra with commutative semisimple quotient. Apply the basic label algebra theorem to the original pair with just that restriction.

Throughout, use a point stabilizer chain on the source, trying every possible image of the next mark with earlier marks fixed. For every successful choice complete a single feasible continuation by ordinary TI. Also complete one comparison to the target and keep the last source stabilizer. This costs polynomially many queries since only the sum of the possible next-image counts generates tasks. At each leaf dropping auxiliary marks after restricting the label as above only adds genuine comparisons. Each required representative is still covered. Products of one lift per orbit point and members of the last stabilizer generate the full source group by successive removal of the mark images. Therefore all returned source triples generate exactly its determinant image. Translate by one returned target triple, or report the empty set if the initial ordinary TI test fails. This proves Theorem 2. $\square$

Because the algebra is transported, the additional projective normalization tests of [Classical](Classical.md) can also be applied with $R=R_d$. Theorem 2 itself uses no hypothesis about lifting any infinitesimal symmetry. In particular the lifting queries of that paper are unnecessary for the examples below.

## 3. A multiplication tensor that delays the first useful order

Let $U$ have dimension $n\ge3$, put $Q=p^a$ with $a\ge1$ and use ordinary symmetric powers, viewed as homogeneous polynomials on formal generators $x_1,\ldots,x_n$ of $U$. Let $D\ge1$. For any subspace $W\subseteq S^D U$, use the span $W^{[Q]}$ of $Q$-th powers in $S^{DQ}U$. Write $h=DQ$. Consider the tensor
$$
 A_W:U\times S^{h-1}U\longrightarrow S^hU/W^{[Q]},\qquad (x,v)\longmapsto xv\bmod W^{[Q]}.
$$

**Claim.** For any commutative $k$-algebra $B$, a label map $f\in\mathrm{GL}(U_B)$ extends to an automorphism over $B$ if and only if $S^h(f)$ preserves $W^{[Q]}_B$. In that case the second map is a unit scalar times $S^{h-1}(f)$ and the third map is the same scalar times the induced quotient map. Subscripts denote extension of scalars.

Indeed let $g$ be the second map and $g'=(S^{h-1}(f))^{-1}g$. Equating the two decompositions of $x_i x_j m$ for a monomial $m$ of degree $h-2$ gives
$$
 \Delta_{ij}=x_i g'(x_jm)-x_j g'(x_i m)\in S^h(f)^{-1}W^{[Q]}_B .
$$
Every monomial of the latter space has every exponent divisible by $Q$, since substituting a linear change in a $Q$-th power has this property even over $B$. For distinct $i,j,l$ the identity
$$
 x_l\Delta_{ij}+x_i\Delta_{jl}+x_j\Delta_{li}=0
$$
has three disjoint monomial supports modulo $Q$ in their exponents. Thus every $\Delta_{ij}=0$. Multiplication by a variable is injective even over a ring with zero divisors.

The equalities imply $g'(x_i m)=x_i g_1(m)$ independently of $i$ after removing the factor $x_i$. Indeed divisibility follows by choosing $j\ne i$, and equality after division follows by cancellation of $x_i x_j$. This defines a linear operator $g_1$ one degree lower. Writing $x_i x_j m'$ in two orders yields the same identities for $g_1$. Descending to degree zero proves that $g'$ is scalar, necessarily a unit. Products span degree $h$, so invertibility on the quotient forces preservation of the kernel and determines the third map. Conversely every such pair of maps extends by this formula. This proves the claim.

For $B=S_d$ and a label jet $f=1+tb+\cdots$, all $Q$-th powers are unchanged through degree $Q-1$. At degree $Q$ the change on $u^Q$ for $u\in W$ is $(D_b u)^Q$, where $D_b$ is the polynomial derivation induced by $b$ on $U$. Since $k$ is perfect, $(D_b u)^Q$ belongs to $W^{[Q]}$ exactly when $D_b u\in W$. Applying the claim gives the exact projected spaces
$$
 \operatorname{pr}_U L_{Q-1}(A_W)=\operatorname{End}_k U,\qquad
 \operatorname{pr}_U L_Q(A_W)=\{b:D_b W\subseteq W\}.
$$
For the sufficiency at order $Q$ take $f=1+tb$. The criterion is a statement about actual extensions through that order.

## 4. Constant contraction rank with a full first projected Lie algebra

Take $n=4s$, $s\ge2$. Partition the formal generators into $s$ independent two-by-two matrices $X_i$. Put
$$
 W=\operatorname{span}_k\{\det X_i:1\le i\le s\}\ \subset S^2 U.
$$
This works also in characteristic two. The polar form of each determinant is nonsingular on its own four variables. Hence every nonzero linear combination has polar rank at least four, even geometrically. A product of two linear forms has polar rank at most two. Thus no nonzero member of $W$ has a linear factor over an algebraic closure. By perfectness over that closure every nonzero member of the extended $W^{[Q]}$ is a $Q$-th power of such a form and also lacks a linear factor. For every nonzero geometric label $x$, multiplication by $x$ modulo $W^{[Q]}$ is therefore injective on $S^{2Q-1}U$. All these contractions have the same rank.

At order $Q$, preserving $W$ infinitesimally forces every off-block entry of $b$ to vanish. Indeed, for a fixed determinant the terms in $D_b\det X_i$ involving variables from a different block are the four first partial derivatives multiplied by the corresponding outside linear forms. The partial derivatives are linearly independent linear forms on block $i$, so all those outside forms vanish. Conversely infinitesimal left and right matrix multiplications on each individual $X_i$ preserve its determinant line, since for a matrix $C$ the variation of $\det((1+tC)X_i)$ at zero is $\operatorname{tr}(C)\det X_i$, and likewise on the right. These operators generate the full matrix algebra on that block. Products of left and right matrix units give every matrix unit on the four entries, supported on that block.

It follows that the first $Q-1$ projected algebras are the full matrix algebra on $U$, whereas
$$
R_Q=\prod_{i=1}^s M_4(k).
$$
There is no radical and every block has multiplicity one. Theorem 2 recovers the determinant triples from raw entries in arbitrary bases. The blocks need not be supplied, and they can permute. An elementary addition mixing two blocks cannot lift to an actual label symmetry, because it fails to normalize $R_Q$. With $Q$ fixed and $s$ growing, the earlier full matrix algebra fails the small-dimension condition for every fixed constant. The prescribed order is also affordable when $Q$ grows, since $\dim S^{2Q-1}U\ge 2Q$.

## 5. A full flag from one order

For a second example choose a full flag $0<U_1<\cdots<U_{n-1}<U$. Use $D=1$ and take the direct sum of $A_{U_i}$ on the two data legs with a **common** label $U$. At the identity, every jet on either data leg has invertible diagonal blocks in this presentation, because its constant term is the identity. The diagonal equations of tensor comparison give the individual tensor equations on those blocks, regardless of the off-diagonal entries. Conversely diagonal solutions on all blocks give a solution. Therefore the projected space through order $Q-1$ is all of $\operatorname{End}_k U$ and at order $Q$ it is the algebra of maps preserving the flag. This algebra is already upper triangular, with one-dimensional simple parts on the radical layers of its natural module. Theorem 2 applies again. For fixed $Q$ it handles unbounded label dimension.

Both examples separate the higher-order test from the corresponding test at ordinary first order. They do not assert that higher derivatives distinguish arbitrary tensors. At an identity with only scalar infinitesimal symmetries the procedure need not reveal any further splitting.
