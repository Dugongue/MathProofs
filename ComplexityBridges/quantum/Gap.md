# A constant distance promise for mixed-unitary detection

## 1. What the gap measures

[Lee and Watrous, conclusion item 2](https://arxiv.org/pdf/1902.03164#page=18) ask about stronger distance promises, including the promise that a channel is either mixed-unitary or a constant distance outside the mixed-unitary set. Norm conventions matter here. Use their Choi convention $H=J(\Phi)$ with trace $d$ for a channel on dimension $d$. The normalized Choi state is $H/d$.

**Proposed theorem.** There is an absolute constant $c>0$ such that the following promise is strongly NP-hard under deterministic polynomial-time many-one reductions on real rational Choi matrices of unital channels.

* YES. The channel is mixed-unitary.
* NO. For every mixed-unitary $\Psi$, writing $K=J(\Psi)$, all the following bounds hold simultaneously.
$$
 \|(H-K)/d\|_1\ge c,\qquad
 \|\Phi-\Psi\|_\diamond\ge c,\qquad
 \|H-K\|_{\mathrm{op}}\ge c,\qquad
 \|H-K\|_F\ge c\sqrt d,\qquad
 \|H-K\|_1\ge cd.
$$

Here $\|\cdot\|_1$ is the trace norm with no factor of one half. This is a **one-sided** constant gap. The YES channel can be placed in the interior with an inverse-polynomial inradius. No constant YES inradius is asserted. Nor are constant lower bounds asserted for the Frobenius and operator distances between the *normalized* Choi states.

## 2. Repeating the local tests, keeping the variables shared

Take the perfect-completeness hardness of maximum 3-colorable subgraph of [Guruswami and Sinop, Theorem 2.1 and proof](https://theoryofcomputing.org/articles/v009a011/v009a011.pdf#page=4). We only need the weaker gap $\gamma=1/100$. It is NP-hard to distinguish graphs admitting a proper 3-coloring from graphs in which every 3-coloring leaves at least $\gamma$ of the edges monochromatic. We may count parallel edges separately. In particular rational edge weights from a gap construction present no obstacle. Normalize their sum to one and replace each weight $w_e$ by $\lceil 200m_0 w_e\rceil$ copies, where $m_0$ is the original edge count. A NO gap of $1/50$ before replacement, allowed by the theorem since $1/50<1/33$, still gives at least $1/100$ afterwards. Remove isolated vertices. Write $m\ge1$ for the resulting edge count and $n\le2m$ for the vertex count.

Use the discrete construction of [Mixed, §§1–2](Mixed.md), with the following reorganization. For **each** edge $ij$ make the full block list for the graph on two vertices with that one edge. Use one scalar block, five blocks for each endpoint, and one edge block, giving size
$$
 k=1+(2\cdot5+1)32=353.
$$
Concatenate the lists on the diagonal, in size $d=km$. There is only **one** scalar $z$ and **one** triple $v_i$ per vertex in all these copies. The map $L$ takes these shared coefficients to the vectorization of the resulting matrix $F$. Let
$$
 H_0=L\,\operatorname{diag}(1,I_{3n}/3)L^t,\qquad
 Q=\operatorname{proj}_{\operatorname{range}_{\mathbb C} L}.
$$
Sections 1–2 of Mixed apply without change. The independent random assignment still gives both channel marginal conditions on every block. A proper coloring, independently signed at each vertex and subject to one common random coordinate permutation, gives a mixed-unitary decomposition of exactly this $H_0$. The range projector satisfies $\operatorname{tr}(QH_0)=d$ and has rank at most $3n+1\le7m\le d$.

## 3. How a single unitary would color most edges

Set $\epsilon=10^{-6}$. Take any complex unitary $U$ of size $d$ and any matrix $F$ of our form with complex coefficients. Group their columns by graph edge, writing $U_e,F_e$ for the $d$-by-$k$ arrays. Say an edge is good if $\|U_e-F_e\|_F\le\epsilon$. Since the columns of $U_e$ are orthonormal,
$$
 \|F_e^*F_e-I_k\|_F\le(2+\epsilon)\epsilon\le 3\epsilon
$$
on every good edge. This estimate uses the entire column group, allowing arbitrary off-diagonal blocks of the unitary. The nonzero rows permitted in $F_e$ lie in its own diagonal block, so every squared-norm and unitarity defect used in [Mixed, §3](Mixed.md) is bounded there by exactly the required amount.

If any edge is good, the shared scalar has $|z|\ge1/2$. Rotate all coefficients by the common phase making $z$ positive. For each vertex touching a good edge give it the color of the largest absolute coordinate of $\operatorname{Re}v_i$. These colors are independent of the choice of incident good edge. Indeed the estimates of Mixed, §3 give a largest absolute coordinate above $1/2$, the others at most $8\epsilon$, and along good edges the real triples have absolute dot product at most $7\epsilon$. The two endpoints therefore have different colors. Color all remaining vertices arbitrarily. If no edge is good there is no constraint on the colors.

In a NO graph at least $\gamma m$ edges must be bad. Summing the column errors gives, for every $U$ and $F$,
$$
 \|U-F\|_F^2\ge\gamma m\epsilon^2=\alpha d,\qquad
 \alpha=\gamma\epsilon^2/k .
$$
Minimizing over $F$ and averaging over a mixed-unitary decomposition gives
$$
 \operatorname{tr}((I-Q)K)\ge\alpha d,\qquad
 \operatorname{tr}(Q(H_0-K))\ge\alpha d .
$$
In particular the same projector separates **every** mixed-unitary channel from this input.

## 4. From the separating observable to distances

We can use $H_0$ itself or move it into the positive definite channel region by taking
$$
 H=(1-\lambda)H_0+\lambda I_{d^2}/d,\qquad \lambda=\alpha/4 .
$$
The pairing of $Q$ with the depolarizing matrix is nonnegative, so $\operatorname{tr}(Q(H-K))\ge(\alpha-\lambda)d$. On YES instances, convexity preserves mixed-unitary membership. In fact the mixed YES centre has a Frobenius inball of radius $\lambda/[d(d^2-1)]$ in the unital trace-preserving Hermiticity-preserving affine space, by [Watrous's ball theorem](https://arxiv.org/pdf/1902.03164#page=13).

Take $c=\alpha/2$. By duality the pairing is bounded above by $\|H-K\|_1$, by $\operatorname{rank}(Q)\|H-K\|_{\rm op}$, and by $\sqrt{\operatorname{rank}(Q)}\|H-K\|_F$. This proves all the Choi estimates. Applying the channel difference to half of a normalized maximally entangled state gives $(H-K)/d$ up to ordering of tensor factors, proving the diamond estimate directly. More generally every raw Schatten $p$ distance is at least $c d^{1/p}$ by the same rank bound and duality.

The output is explicit and all numbers have polynomially bounded numerators and denominators. The constant is small and no optimality is claimed. The construction takes no tensor powers, and its size is polynomial even when the Choi matrix is written as a dense array.

## 5. The promise upper bound

For mixed-unitary detection with an inverse-polynomial or constant NO separation $\eta$ in any one of the preceding norms and actual membership on YES inputs, there is also a polynomial-bit NP verification procedure on promised inputs. Take a known rational lower bound $0<\eta\le1$ for the separation, and put $\beta=\eta/(100d^4)$. Guess at most $d^4+1$ complex rational matrices $A_i$ and nonnegative rational weights summing to one. Require
$$
 \|A_i^* A_i-I\|_F\le\beta,\qquad
 \left\|H-\sum_i p_i\operatorname{vec}(A_i)\operatorname{vec}(A_i)^*\right\|_F\le\beta .
$$
These tests use rational squared norms. On a YES input use Carathéodory in the real space of Hermitian Choi matrices. Approximate each real and imaginary entry on a binary grid of step at most $\beta/(100d^7)$, round the weights down on that grid and put the missing mass on the first term. Indeed the matrix errors are at most twice $d$ times the step and the weight errors sum to at most $2(d^4+1)$ times the step. Replacing a unitary by a matrix at Frobenius distance $t\le1$ changes its unitarity equation by at most $3t$ and its Choi outer product by at most $(2\sqrt d+1)t$ in Frobenius norm. Each original outer product has norm $d$. These bounds give both tests with polynomially many bits.

Conversely, by singular value decomposition and $|s-1|\le|s^2-1|$ for $s\ge0$, each accepted $A_i$ is within $\beta$ of a unitary. The corresponding genuine mixed-unitary Choi matrix $K$ has $\|H-K\|_F\le4\sqrt d\,\beta$. Raw trace norm costs at most another factor $d$, covering all the stated Choi norms. For the diamond norm a crude factor $d^{5/2}$ over raw Frobenius norm suffices. Write any input of trace norm one, with arbitrary auxiliary dimension, in $d^2$ blocks on the system indices. Each block has trace norm at most one by compression between isometries. The output is a sum of tensor products of those blocks with the corresponding Choi blocks, each latter block of trace norm at most $\sqrt d\,\|H-K\|_F$. The triangle inequality gives the factor claimed. Thus no promised NO input can pass. This proves the matching promise-NP upper bound also for the two-sided inverse-polynomial mixed-unitary promise in [Mixed, §3](Mixed.md). It gives no NP upper bound for exact membership without a gap.
