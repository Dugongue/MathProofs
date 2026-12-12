# Small matrix blocks plus an arbitrary perturbation of small slice rank

Fix a finite field $k=\mathbb F_q$ and a constant $b$. Write a trilinear form as a pencil
$$
                  M(x):Y\longrightarrow Z^*,\qquad x\in X.
$$
Assume $M=D+P$, where in some bases $D$ is a block diagonal pencil with at most $b$ rows and $b$ columns per block, and $P$ has slice rank at most $s$. Rectangular blocks and zero rows or columns are allowed. The entries of **every** block can use arbitrary linear forms on the same space $X$. All bases, blocks and summands in this promise are hidden.

**Theorem.** Given such a source, any target and an error tolerance $0<\epsilon<1/2$, one can compute witnesses and exact counts for all simultaneous determinant triples using ordinary TI decisions over $k$, with probability at least $1-\epsilon$ and cost
$$
                    q^{O_{q,b}(s+1)}
                       \operatorname{poly}_{q,b}(N,\log(1/\epsilon)),
$$
where $N$ is dense input length. At logarithmic $s$ this gives a randomized polynomial-time Turing reduction. All comparison witnesses are checked. On a failed run a list can be incomplete or counts wrong.

The promise includes pencils becoming block diagonal after restriction to subspaces of total codimension $s$ in the three modes. Extend the restricted pencil by zero on complements. The difference is supported on the three sets of complementary indices, hence has slice rank at most $s$. The sum formulation also allows arbitrary compressions of the two matrix modes with kernel dimensions summing to at most $s$, after padding the compressed matrix back with zero rows and columns. Indeed projecting off a kernel of dimension $h$ changes a tensor by at most $h$ slices. For this application the uncompressed sizes can be supplied or padded to the upper bounds. Removing the extra kernels at the end uses the concise quotient formulas in [Sparse](Sparse.md).

For [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5), this permits unrestricted overlaps among the label spaces of the blocks, unlike the local independence hypothesis in [Bypass](Bypass.md). It allows small slice rank error in place of small ordinary tensor rank error in the diagonal case of [RankOracle](RankOracle.md). These earlier algorithms have deterministic guarantees in their settings. For $s=0$ the two matrix modes have bases of bounded contraction rank and [TwoBases](TwoBases.md) already applies.

The main difficulty is that the ordinary matrix rank of a block can have Fourier coefficients of either sign. A sum of these rank functions can conceal directions through cancellation. We instead extract, up to a bounded additive error, a sum of **zero-block indicators**. The main step uses several shared labels and an extrapolation to the full pencil. For broader context on shared indices in tensor operations see [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). The extrapolation below is a finite identity over the rationals.

## 1. Counting small summands by linear equations

Fix $t\ge0$, bounded in terms of $b$. View a tuple of $t+1$ maps as a representation of two vertices with $t+1$ parallel arrows. A morphism is a pair of linear maps commuting with the arrows. We construct an additive rational-valued statistic $L_t$ on tuples of **any** size, invariant under the two independent basis changes. On every tuple having a decomposition into blocks of dimensions at most $(b,b)$, its value is the number of indecomposable summands on which arrow zero, the **first** arrow, vanishes. Count multiplicities and include summands supported on one vertex.

Here is an elementary construction, related to [Krull–Remak–Schmidt for quivers, Section 1.7](https://www.ams.org/bookstore/pspdf/gsm-184-prev.pdf#page=16). Enumerate one representative of every nonzero indecomposable of the bounded dimensions by exhaustive search. The endomorphisms of an indecomposable are either invertible or nilpotent by the splitting into eventual kernel and image. The nonunits form a linear subspace. Indeed products with nonunits are nonunits, and if a sum of two nonunits were a unit then multiplying by its inverse would express the identity as a sum of two nonunits, impossible since one minus a nilpotent is invertible.

For each representative $A$ form an arrow of representations $f:A\to B$ by taking as components bases of all morphism spaces to the representatives, using only the nonunits for the endomorphism space of $A$. Thus $B$ has one copy of the corresponding representative per basis element. Put $C=\operatorname{coker} f$, computed at the two vertices. For any tuple $V$ put
$$
       m_A(V)=
       \frac{\dim\operatorname{Hom}(A,V)-\dim\operatorname{Hom}(B,V)
                             +\dim\operatorname{Hom}(C,V)}{e_A},
$$
where $e_A>0$ is the codimension of nonunits in $\operatorname{End}(A)$.

The numerator is the dimension of the cokernel of precomposition with $f$. It is zero on every other representative by the choice of components. On $A$ the image of precomposition is exactly the nonunits, since an isomorphism factoring through another indecomposable would split off a copy of $A$ there. Thus $m_A$ is additive and counts copies of $A$ on any sum of the listed representatives. Finite decomposition into indecomposables follows by repeated splitting. Sum $m_A$ over representatives with zero first arrow to obtain $L_t$.

All auxiliary dimensions are constant. In particular $L_t$ is computable by linear algebra, is bounded in magnitude by $C_{q,b,t}(\dim Y+\dim Z)$, and changes by at most $C_{q,b,t}s$ if each arrow is perturbed by a matrix of rank at most $s$. For the last assertion, in the morphism equations for a test representation $A$ the change is $F\mapsto(\Delta_j F)_j$, with $\Delta_j$ the arrow changes and $F$ the map at the first vertex. This has rank at most $(t+1)s$ times the first dimension of $A$. Use the same argument for $B,C$ and sum the bounds with absolute coefficients.

## 2. Extrapolating the probes

Let $S\le X$ be any subspace. For a tuple pencil $D$ as in the theorem define for $x\in S$
$$
     F_{t,S}^D(x)=\mathbb E_{y_1,\ldots,y_t\in S}
                      L_t(D(x),D(y_1),\ldots,D(y_t)).
$$
The labels are independent uniform, each shared across **all** matrix blocks. There exist rational numbers $\alpha_t$ for $0\le t\le b^2$, depending only on $q,b$, such that
$$
        \sum_t\alpha_t F_{t,S}^D(x)=
                       H(x)=\sum_i [x\in K_i].
                       \tag{1}
$$
Here split each block of the full restricted pencil $D|_S$ into indecomposable summands (using a basis of $S$ as arrows). The subspace $K_i\le S$ consists of the labels killing summand $i$. Each has codimension at most $b^2$.

Indeed, fix one original block and let $V$ denote the space of its matrices attained on $S$. The random matrices in this block are independent uniform in $V$. The probability their span lies in $U\le V$ is $(q^{-t})^{\operatorname{codim}_V U}$. Hence by subtraction in increasing dimension the probability of span **equal** to $U$ is a polynomial of degree at most $b^2$ in $q^{-t}$. At zero these polynomials give mass one to $V$ and zero to proper subspaces.

For fixed $x$ the count on this block depends only on the span of the random matrices and on the distinguished first matrix. All direct decompositions, their further splittings, and the vanishing of the distinguished matrix on each summand are defined by just those data. The count is well-defined by Section 1. Hence the expectation for the block is a polynomial in $q^{-t}$ whose value at zero is the desired count for the entire restricted pencil on this block. Use the Lagrange weights for evaluation at zero from $1,q^{-1},\ldots,q^{-b^2}$. Additivity and linearity of expectation prove (1), without requiring independence between blocks.

Now choose $S$ as the common kernel of the $X$-slice factors of the perturbation, so $d=\operatorname{codim} S\le s$. Every $P(x)$ with $x\in S$ has matrix rank at most $s$, since each remaining slice contracts to rank at most one. Thus
$$
          F(x)=\sum_t\alpha_t F_{t,S}^M(x)
             \quad\text{satisfies}\quad
                  |F(x)-H(x)|\le C s
                         \qquad(x\in S)                      \tag{2}
$$
with a computable constant $C=C(q,b)$ obtained from Section 1. The algorithm knows neither $S$ nor $F$.

## 3. Visible frequencies leave only small slice rank

Use a fixed nontrivial additive character as in [Membership](Membership.md), with normalized Fourier coefficients. Let $R\le S^*$ be the span of the frequencies of $F$ with magnitude at least
$$
 \gamma=\tfrac12 q^{-h},\qquad
 h=\left\lceil\frac{2Cs+1}{(q-1)q^{-b^2}}\right\rceil .
$$
Write $U_i=K_i^\perp\le S^*$. The image of $\sum_i U_i$ in $S^*/R$ has dimension at most $b^2h$.

Indeed otherwise select $h$ successive summands each increasing the span modulo $R$. Choose one vector from each new $U_i$ outside the previous span plus $R$. Their span $B_1$ has dimension $h$ and intersects $R$ trivially. Restricting a uniform label to the annihilator of $B_1$ increases the expected indicator of each selected summand by at least $(q-1)q^{-b^2}$, since at least one of its defining equations becomes automatic. The other expectations cannot decrease. By (2) the mean of $F$ rises by at least one. Yet the change is the sum of the nonconstant coefficients on $B_1$, of magnitude at most $q^h\gamma=1/2$. This proves the dimension bound.

Consider the **observable** functions
$$
             G_t(x,y_1,\ldots,y_t)
                      =L_t(M(x),M(y_1),\ldots,M(y_t))
$$
on $X^{t+1}$. A coefficient of $F$ at $u$ is the sum over $t$ with weights $\alpha_t$ of the coefficients at $(u,0,\ldots,0)$ of $G_t$ restricted to $S^{t+1}$. By Fourier inversion each restricted coefficient is the sum of all $q^{d(t+1)}$ coefficients extending this tuple on the full space.

Consequently take the **first components** of all full frequencies of all $G_t$ of magnitude at least
$$
                 \rho=\frac{\gamma}{q^{s(b^2+1)}\sum_t|\alpha_t|}.
$$
Their restrictions to $S$ span a space containing $R$. This remains true for any superset of these components. Let $X_1$ be the common kernel in $X$ of such a superset. On $S\cap X_1$ the linear map $x\mapsto D(x)$ has image dimension at most $b^2h$ by the preceding dimension bound. On all of $X_1$ its image has dimension at most $b^2h+s$. Expanding in a basis of this image proves
$$
            \operatorname{slice\ rank}(T|_{X_1\times Y\times Z})
                           \le b^2h+2s .                    \tag{3}
$$
The second $s$ includes the original perturbation. In particular an arbitrarily large space of labels unused by $D$ causes no problem.

## 4. Comparison with complete accounting

First test ordinary isomorphism. Use [Membership, Section 1](Membership.md) on the observable $G_t$ divided by a common linear size bound from Section 1, rescaling the thresholds too. On the source use threshold $\rho$ in original units to obtain all coefficients above it in magnitude, including equality, and none below $\rho/2$. Make larger lists with threshold $\rho/2$ on both source and target. The cost including the evaluations is $q^{O_{q,b}(s+1)}\operatorname{poly}_{q,b}(N,\log(1/\epsilon))$. Divide the failure allowance among these finitely many searches. Work on the event all guarantees hold.

Every true comparison transports the tuple statistics exactly by precomposition on labels, so also transports their Fourier magnitudes by the dual action. Thus every comparison carries the smaller list of first components into the corresponding larger list. This holds at once for all comparisons between the tested inputs and for the source self problem. In particular no test of how near a coefficient is to the threshold is necessary.

Pin a basis from the smaller list successively, testing images in the larger list by ordinary TI as in [Bypass, Section 5](Bypass.md). At each step of the self identity chain count all possible images under prior pins, and greedily complete each feasible choice. Complete one cross comparison prescription as well. A complete prescription identifies $X_1$ and its target and fixes the quotient map. In the self identity case the terminal group fixes the quotient pointwise.

At each such completion apply [OneRound](OneRound.md) on the restriction to $X_1\times Y\times Z$ and its prescribed partner using (3). Use its lists of dual vectors on these spaces, always testing feasibility on the **original** tensors with all previous marks. This is valid because every remaining comparison induces a restricted comparison. Pin each of the three lists on a basis of its span. The resulting kernels $X_2\le X_1,Y_2\le Y,Z_2\le Z$ give a vanishing triple. The maps on $X_1/X_2,Y/Y_2,Z/Z_2$ are now prescribed. To get the whole quotient map on $X/X_2$, the only missing entries are the block from a complement of $X_1$ into the prescribed target of $X_1/X_2$. Prescribe it one column at a time, refining along a complete flag in $X_1/X_2$. Each next coset has $q$ candidate images since the preceding quotient map is known. All these operations are inclusions, quotients and vector pins.

Apply [Pinned](Pinned.md) and its constructive algorithms [in odd](Constructive.md) and [in even](Even.md) characteristic to the original forms and these final quotient maps. For the group calculation continue the stabilizer chain at every stage along the identity prescriptions. A feasible alternative to an identity step is completed just once to an actual representative, since all allowed images at each later step are covered by the lists or the flag refinements. The product of orbit sizes times the final kernel order gives the group order. The representative determinants and the terminal image generate its determinant image by successive removal of representatives. A single cross comparison translates this image and multiplication of witnesses gives witnesses throughout. The nonempty fibers have equal size by the group homomorphism property.

Cap all list lengths by the energy bounds and all later steps by the proved bounds, reporting failure if a required completion fails or the vanishing check fails. This controls the cost even on the exceptional event. The procedure does not need to know the hidden decomposition on any successful input.

The main restriction is that $b$ is constant. In particular the finite enumeration of small representations can be very large, and this argument gives no polynomial cost guarantee when the block dimensions grow. Nor does the sampling argument certify that the first frequency lists are complete on any individual run.

