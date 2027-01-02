# Undecidability and exact dimension inside families of extremal measurement triples

Fix an integer $n\ge 3$ for which a finite three-fold unbiased triple exists. In particular one may take $n=4$. Every setting below is an $n$-outcome projective measurement (PVM) on the same finite-dimensional complex Hilbert space. Write $\tau$ for normalized trace, and label outcomes by $\mathbb Z/n$.

Two settings $A,B$ are shared. Every further setting $T$ must obey

$$
\max_{i,j,a}\|A_i+B_j+T_a\|\le \lambda_n,\qquad
\lambda_n=1+c,\qquad c^3-3c/n-2/n^2=0,\quad c>0.
\tag{1}
$$

Call such a network calibrated. The only input is a list of forbidden pairs of outcomes of **further** settings. A forbidden pair $(E,F)$ has leakage $\tau(EF)=\|EF\|_2^2$, the probability of the two indicated successive outcomes starting in the maximally mixed state. Here $\|X\|_2^2=\tau(X^*X)$. The objective is the largest leakage. Exact feasibility means zero leakage.

**Theorem.** Both exact feasibility and having infimum leakage zero over all finite dimensions are undecidable. This holds with the number of outcomes fixed at four, when every triple $(A,B,T)$ is maximally incompatible even on each of its nonzero reducing subspaces. More precisely, the construction below converts a graph $X$ to a list using $1+7|V(X)|$ further settings. It has these properties.

* The least exact dimension equals $\delta_n$ times the least dimension of a quantum three-colouring of $X$, where $\delta_n$ is the least dimension of a triple satisfying (1). Empty minima are infinite. In particular $\delta_4=8$.
* A three-colouring by PVMs in dimension $m$ with maximum monochromatic edge probability at most $\epsilon$ **per colour** gives a calibrated network in dimension $\delta_n m$ with leakage at most $\epsilon/n$. Conversely leakage at most $\epsilon$ gives a three-colouring by PVMs in the **same** dimension with error at most $K_n\epsilon$, independently of the graph. This last implication needs no calibration.
* Even without the colouring constraints, these networks encode the entire projective packing problem. They have a sharp dimension-budget formula and can have a rational, unattained optimal event frequency with exact finite thresholds along an infinite sequence.

These are results about simultaneous realization with shared settings. Using Xu’s bounded-arity linear system game theorem, we also obtain an RE-hard constant gap, even for a weighted mean of leakages. No undecidability is asserted for a single triple.

## Inputs and calibration

We use Designolle and Farkas, [*k-fold unbiased measurements and maximal incompatibility*](https://arxiv.org/abs/2609.20728v1), Theorems 3, 4, 7 and 13. Condition (1) is exactly the three-fold unbiased condition. In particular, any two projections $E,F$ from different settings of such a triple satisfy $EFE=E/n$ and $FEF=F/n$. These relations imply equal outcome ranks. In the four-outcome case rank one is impossible and their Hadamard construction has rank two. Thus $\delta_4=8$. The cap passes to reducing subspaces.

For clarity, the pair relations alone also follow by a short resolvent argument. For fixed $P=A_i,Q=B_j$, the positive operator $L=\lambda_n I-P-Q$ dominates every $T_a$, hence $L\ge I/n$. Since $T_a L^{-1} T_a\le T_a$, one has $\tau(L^{-1})\le 1$. Write $p,q$ for the ranks of $P,Q$, and $D$ for the ambient dimension. For the $\min(p,q)$ squared singular values $s$ of the overlap of isometric frames for the two ranges, counted with zeros, one has

$$
\operatorname{Tr} L^{-1}
=\frac{D-p-q}{\lambda_n}+\frac{p+q}{c}
+\frac{2}{c}\sum_s\frac{s}{c^2-s}.
$$

Indeed the Gram matrix of the concatenated frames has eigenvalues $1\pm\sqrt{s}$ and $|p-q|$ extra ones, and passing to the frame operator changes only the multiplicity of zero. Thus $s<c^2$. Across all $i,j$ the sum of $s$ is $D$ and their number is at most $nD$. Pad with zeros to $nD$. By strict convexity the average of $\tau(L^{-1})$ over pairs is at least

$$
\frac{1-2/n}{\lambda_n}+\frac{2c}{n(c^2-1/n)}=1,
$$

where the last identity uses the cubic. Equality forces no padding and all $s=1/n$. Since $\sum_{i,j}\min(p_i,q_j)=nD$, all corresponding ranks coincide. Permute the settings to obtain the other pair relations.

The physical interpretation at four outcomes uses Ganz, [*Sharp universal incompatibility of three four-outcome quantum measurements*](https://hexagonmath.org/2612.00398v1), Theorems 1.2 and 1.4. The cap is equivalent to attaining minimum generalized visibility on **every** nonzero common reducing subspace of the triple. Indeed the forward implication follows from the unbiased relations on restrictions. For the reverse, decompose into irreducible summands. Equality on each forces the whole summand to be three-fold unbiased by Theorem 1.4. For $n\ge5$ the same forward interpretation, with minimum visibility $\lambda_n/3$, follows if one uses the Omega Institute's [uniform SOS lower bound](https://github.com/the-omega-institute/trureturing-source-theories/blob/1dc9a0f6aac8269d8bc104549920416e618b450f/docs/develop/theory/MUB_DESIGNOLLE_FARKAS_UNIFORM_ALL_OUTCOME_TRIPLE_SOS.md). The upper bound follows by pairing the marginal inequalities for a parent with the PVM effects and summing traces, then applying (1). Neither the reduction nor its quantitative bounds require that SOS certificate.

## A projection encoded by two shifts

Take a reference further setting $C$. For each desired projection introduce two further settings $U,V$. Forbid all overlaps except those allowed by

$$
U_a\le C_a+C_{a+1},\qquad V_a\le C_a+C_{a-1},
\qquad U_a V_{a+1}=0.
\tag{2}
$$

The first two constraints mean that all pairs with reference outcomes outside the indicated supports are forbidden. The last constraint forbids the displayed pair. At exact feasibility there is a projection $P$ commuting with $C$ such that

$$
U_a=C_a(1-P)+C_{a+1}P,\qquad
V_a=C_a(1-P)+C_{a-1}P.
\tag{3}
$$

Indeed two distinct reference indices occur together in at most one allowed support of $U$, so all off-diagonal blocks vanish by $\sum_a U_a=I$. The same holds for $V$. On each reference block the two possible outcomes of each setting form complementary projections. Initially write $P,Q$ for the sums over blocks of the shifted projections of $U,V$ respectively. The last constraint gives $C_a(1-P)Q=C_{a+1}P(1-Q)=0$ for every $a$, hence $P=Q$.

Calibration now implies $P$ commutes with **all three** reference settings $A,B,C$. In fact for each $E=A_i$ or $B_j$, the equations $EU_aE=EC_aE=E/n$ show $EC_aPE$ is independent of $a$, hence $nEC_aPE=EPE$. The left side is a projection by $C_aEC_a=C_a/n$ and $[P,C_a]=0$. Thus $EP(1-E)PE=0$, proving commutation. Conversely any projection in this commutant gives calibrated settings by (3), since on its two sectors the third setting is merely relabelled.

For two variables $v,w$, impose

$$
U_{v,a} V_{w,a+2}=0\qquad\text{for all } a .
\tag{4}
$$

The supports meet only on $C_{a+1}$, so the products are $C_{a+1}P_vP_w$. This expresses $P_vP_w=0$ exactly. More generally the pair statistics give

$$
\sum_a\tau(U_{v,a} V_{w,a+2})=\tau(P_vP_w),\qquad
\sum_a\tau(C_{a+1} U_{v,a})=\tau(P_v).
\tag{5}
$$

## A complete three-outcome context using one further setting

Given three pairwise orthogonal encoded projections $P_0,P_1,P_2$, introduce $W$ and require

$$
W_a\le C_a+C_{a+1}+C_{a+2},\qquad W_a U_{t,a+t}=0\quad(0\le t\le 2).
\tag{6}
$$

As in (2), the support constraint lists forbidden pairs. By (3), $W_a\le H_a:=\sum_{t=0}^2 C_{a+t}P_t$. Consequently $I\le\sum_a H_a=\sum_t P_t\le I$. We obtain completeness and $W_a=H_a$. Conversely these formulas give a PVM satisfying (6) whenever $\sum_t P_t=I$ and the projections are pairwise orthogonal. It is calibrated by relabelling $C$ on the three sectors.

For each vertex of $X$ use three variables, their pairwise orthogonality tests and one such context. For each edge require orthogonality of the variables of the same colour at the two ends. Thus the decoded projections are precisely quantum three-colourings in the commutant of the reference triple, meaning three-outcome PVMs whose equal-colour projections at adjacent vertices are orthogonal.

More generally one may impose arbitrary orthogonality tests and complete contexts. A two-term context uses (6) with the third term fixed to zero (take its $U$ to equal the reference). Longer contexts are reduced by successive partial sums. Given the partial sum $S$ and the next projection $P$, impose a complete triple $S,P,T$ and the complete pair $T,S'$ to obtain $S'=S+P$. Terminate with a complete pair. These operations introduce no dimension loss.

In finite dimensions the algebra of the reference triple acts in the form $\bigoplus_j M_{d_j}\otimes I_{m_j}$, with commutant $\bigoplus_j I_{d_j}\otimes M_{m_j}$, by the structure theorem for finite-dimensional operator algebras. Each $d_j\ge\delta_n$ by restriction. Thus a colouring exists on each multiplicity space, and conversely tensoring any colouring with a minimal triple works. This proves the least-dimension assertion, and applies equally to general networks of complete contexts and orthogonality tests.

## Dimension-preserving decoding with leakage

Assume every listed probability is at most $\epsilon$, and put $h=\sqrt{\epsilon}$. This section uses only the PVM relations and the listed pairs. We give constants to make the uniformity explicit.

For each $U_a$ of (2), its distance in normalized Hilbert–Schmidt norm from its block diagonal part for $C$ is at most $b h$, $b=n(n-1)$. In fact for $i\ne j$ the block $C_i U_a C_j$ has norm at most $h$ if either index is forbidden. Otherwise it is the negative sum of at most $n-1$ such blocks by uniqueness of the allowed joint support. Sum the squared bounds over ordered pairs. The same argument holds for $V$.

On block $C_i$ let $E_i=C_i U_{i-1}C_i$. Round it at $1/2$ to a projection $P_i$ on that block. Since $\tau(E_i-E_i^2)=\|(1-C_i)U_{i-1}C_i\|_2^2\le b^2 h^2$, we have $\|P_i-E_i\|_2\le b h$. Also $C_i U_i C_i$ differs from $C_i-E_i$ by at most $(n-2)h$ by completeness. For $P=\sum_i P_i$, replacing $U_a$ by the formula (3) costs at most

$$
bh+bh+(b+n-2)h+(n-2)h\le K h,\qquad K=4n^2.
$$

The four terms account for the off-diagonal part, shifted block, stationary block and forbidden blocks. Do the reverse shift independently for $V$, obtaining $Q$ at the same cost. Products of contractions change in $2$-norm by at most the sum of the individual costs. The sum over $a$ of squared $2$-norms of the resulting products in the last test of (2) is

$$
\|(1-P)Q\|_2^2+\|P(1-Q)\|_2^2=\|P-Q\|_2^2.
$$

Thus $\|P-Q\|_2\le\sqrt n(1+2K)h$. Replacing $Q$ by $P$ in each reverse shift costs at most this much, since $C_{a-1}-C_a$ is a contraction. Hence both settings are within $Lh$ of (3), where $L=K+\sqrt n(1+2K)$.

Write $z=n(1+2L)^2\epsilon$. Summing the squared product bounds for (4) yields $\tau(P_vP_w)\le z$ at every demanded orthogonality. For (6), $H_a=\sum_t C_{a+t}P_t$ is still a projection because its three blocks are disjoint. Each forbidden reference block contributes at most $\epsilon$ to $\|(1-H_a)W_a\|_2^2$. Each allowed block contributes at most $(1+L)^2\epsilon$ since $C_{a+t}(1-P_t)$ is a subprojection of the replacement for $U_{t,a+t}$. Therefore

$$
1-\sum_t\tau(P_t)
\le\sum_a \tau\big((1-H_a)W_a\big)
\le n^2(1+L)^2\epsilon\le nz .
$$

At each vertex put $P=P_0,Q=P_1,R=P_2$. Keep $P$, and let $Q'$ project onto the range of $(1-P)Q$. Its trace loss is at most $\tau(PQ)\le z$, since the lost dimension is the intersection of the two ranges. Moreover $(1-Q')Q=(1-Q')PQ$ gives $\|Q-Q'\|_2^2\le 2z$ using $\tau(Q')\le\tau(Q)$. Put $R'=1-P-Q'$. Since $\tau(Q'R)\le(1+\sqrt2)^2 z\le 6z$, we obtain

$$
\|R-R'\|_2^2
=1-\tau(P)-\tau(Q')-\tau(R)+2\tau(PR)+2\tau(Q'R)
\le(n+15)z.
$$

These PVMs obey all equal-colour edge bounds with error at most $(1+2\sqrt{n+15})^2z$. This gives the claimed $K_n$ after substituting for $z$. In the other direction tensor the input PVMs with a minimal calibrated triple. All tests except the edge tests are exact. Each edge test costs precisely $1/n$ times the corresponding error by equal reference ranks.

## Undecidability

Harris, [*Universality of graph homomorphism games and the quantum coloring problem*](https://arxiv.org/abs/2305.18116), Corollary 4.13, gives undecidability of $\chi_t(X)\le 3$ for both $t=q$ and $t=qa$. For $q$ the perfect strategy condition is exactly existence of a finite matrix three-colouring as above, using the tracial description of synchronous correlations and restricting to one simple summand.

For $qa$ the condition is equivalently arbitrarily small per-colour edge error in finite matrices with exact PVMs at the vertices. Here are details of this equivalence. Such matrices yield synchronous correlations by normalized traces of products, so compactness gives a perfect limit. Conversely the tracial characterization recalled in §2 of Harris gives PVMs in a tracial ultrapower of the hyperfinite $\mathrm{II}_1$ factor. Take positive contractive lifts and approximate each finite tuple in trace $2$-norm by positive contractions in a common full matrix subalgebra, using trace-preserving conditional expectations and hyperfiniteness. Along the ultrafilter the projection, completeness and orthogonality errors tend to zero. Rounding at $1/2$ preserves these limits since for $0\le x\le1$ the rounding distance is at most $2x(1-x)$. The preceding three-projection orthogonalization, with trace deficit and pair errors tending to zero, gives exact PVMs with vanishing edge errors. Thus the two undecidability assertions follow by the two directions of the transfer.

In particular there is no computable upper bound in the list length for the least dimension of exactly feasible lists, even at $n=4$. Otherwise one could decide feasibility by real closed field elimination over finitely many dimensions, since the cap is algebraic and all conditions are semialgebraic.

## A constant promise gap, also for a weighted average

This strengthening uses a separate recent input. Haochen Xu, [LIN-MIP* = RE with Perfect Completeness and Optimal Communication](https://arxiv.org/abs/2612.47756), Corollary 1.2, gives an RE-hard promise for rational binary linear system games of row length at most four. The yes case admits a perfect finite-dimensional strategy, the no case has entangled value at most a fixed $s<1$. We use this theorem as an external preprint result.

**Corollary.** For each fixed $n$ as above there is a constant $\gamma_n>0$ for which it is RE-hard under polynomial-time reductions to distinguish

* a calibrated network with all listed leakages zero,
* lists for which every finite-dimensional assignment of PVMs, **even if (1) is dropped**, has maximum leakage at least $\gamma_n$.

The same holds for a rationally weighted mean of listed leakages, with weights supplied in the instance. Thus exact feasibility is RE-complete, and no algorithm uniformly approximates the optimal leakage to arbitrary additive precision. The hardness also applies if (1) is relaxed by an arbitrary nonnegative tolerance.

**Proof.** Give every positive-probability row a context whose labels are its satisfying assignments (at most eight), and each queried variable a binary context. For every sampled incidence forbid each inconsistent row-answer and bit-answer pair using (4). Use (2) for each projection. Enforce each context by the partial-sum construction above, including all pairwise orthogonality tests of its original labels. For a singleton use a complete pair with a fixed zero. A fixed zero variable can use $U=V=C$ without introducing a new setting. Tests between two zero variables are unnecessary. Equivalently one can pad short contexts by zero terms in (6). There are boundedly many tests per context or incidence for fixed $n$.

In the yes case there is an exact matrix operator solution on the supported rows, by Xu's Proposition 5.2(ii) at error zero. Equivalently, in a perfect projective strategy each row-bit projection and Bob's corresponding projection act identically on the shared state. They preserve the two Schmidt supports and are intertwined there by the invertible diagonal Schmidt matrix after transposing Bob's projection. Thus on Alice's support the bit projections agree across rows, commute within each row, and obey its parity. Their joint spectral projections and the individual bit projections solve our context constraints. Tensor with a minimal calibrated triple.

For the weighted test first sample a row-variable incidence with the game distribution, then uniformly sample one of the tests for that row context, that variable context, or that incidence, including all their auxiliary tests. This gives rational weights of polynomial encoding length. Let $e$ denote the conditional average leakage for this incidence. Each relevant test has leakage at most $B_n e$ with $B_n$ a fixed bound on the number of local tests.

Decode all variables by the forward-shift rounding above. Decode every full context in a fixed order, independently of the incident question on the other side. We verify that each decoded label is within $O_n(\sqrt e)$ in $2$-norm of a PVM label, with constants independent of dimension and of the number of questions. Indeed the estimates above give pairwise overlap traces $O_n(e)$ for demanded orthogonalities and trace sum at least $1-O_n(e)$ on each elementary triple or pair. The trace sum is also at most $1+O_n(e)$, since for a sum $S$ of the encoded projections one has $0\le\tau((I-S)^2)=1-\tau(S)+\sum_{i\ne j}\tau(P_iP_j)$. Subtracting the two trace equations for each partial-sum step shows that the original labels have trace sum $1+O_n(e)$ as well.

To round the original projections, successively project each range off the span of the previously rounded ranges, keeping the resulting range, except that the last label takes the entire remaining complement. For each nonfinal step, if $F$ is the sum of previous rounded projections and $Q$ is the next label, then $\tau(FQ)=O_n(e)$ by the triangle inequality on products and the induction hypothesis. As in the three-label proof, rank loss in normalized trace is at most $\tau(FQ)$ and squared distance is at most $2\tau(FQ)$. At the final step $\tau(FQ)=O_n(e)$ still holds and $1-\tau(F)-\tau(Q)=O_n(e)$ by the trace sum. Thus $\|I-F-Q\|_2^2=O_n(e)$. There are at most eight steps. The rounding uses only the context's own projections, so these bounds hold simultaneously for every incidence with its own value of $e$.

Each inconsistent pair of rounded labels has overlap trace $O_n(e)$ by (4) and the triangle inequality in $2$-norm. On a maximally entangled state use the rounded row measurements and the transposes of the rounded variable measurements. Each joint probability is the corresponding overlap trace. There are at most sixteen inconsistent pairs per incidence. Hence the game rejection probability is at most $C_n$ times the weighted mean leakage for a constant independent of the game. In the no case this gives the required gap $(1-s)/C_n$, also a lower bound on the maximum. The unweighted maximum needs only the list, with probabilities discarded. Exact feasibility is recursively enumerable by testing consecutive dimensions via real closed field elimination. This proves the corollary.

## Event frequencies, graph ranks and finite thresholds

Use only (2) and (4), one variable per vertex of a nonempty graph $Y$ and one orthogonality requirement per edge. Put $p_v=\sum_a \tau(C_{a+1}U_{v,a})$. For nonnegative weights $w_v$, write $M_w(m)$ for the maximum of $\sum_v w_v\operatorname{rank}P_v$ over projective packings of $Y$ in dimension $m$ (orthogonal projections at adjacent vertices, zero allowed). With exact tests and calibration the best $\sum_v w_vp_v$ in dimension **at most** $D\ge\delta_n$ is

$$
\max_{1\le m\le \lfloor D/\delta_n\rfloor}\frac{M_w(m)}m.
$$

Indeed each multiplicity space contributes a packing score with weight $d_jm_j/\dim H$, and tensoring realizes the reverse inequality. Optimizing the least event frequency instead gives

$$
\sup \min_v p_v=1/\xi_f(Y)
$$

over all finite dimensions, with equality attained precisely when projective rank is attained. For the upper bound restrict every decoded range to the common minimum rank, allowing a trivial bound when this is zero. For the converse tensor any equal-rank projective representation with the minimal reference triple. This second argument uses the entire decoded space, avoiding any exchange of a minimum and a convex combination.

As an application use the **projective** graph $Y$ in NuShen, [*One Missing Dimension*](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Graph-Theory/One-Missing-Dimension/paper.pdf), Theorem F.1 and Appendix H (the complement of the fitting graph in the simultaneous convention). This example depends on that preprint result. Its inputs are

$$
\rho=3244+1/1118,\quad m_k=8(2^{k+1}-1),\quad
r_k=1118m_k-8,\quad D_k=3244r_k+m_k,\quad k\ge0 .
$$

The graph has 6489 vertices, projective rank $\rho$, no attaining finite representation, and rank $r_k$ representations in dimension $D_k$.

At four outcomes the event optimum is the unattained rational $1/\rho$. Require instead the integer thresholds $D p_v\ge 8r_k$ for every vertex in physical dimension $D$. These quantities are ranks by (5). The exact minimum is **$8D_k$**. The tensor construction gives sufficiency. Conversely

$$
D\ge 8\rho r_k=8D_k-64/1118,
$$

so integrality forces the full dimension. The deficit in the best least frequency with dimension budget $D$ is $\Theta(1/D)$ for all sufficiently large $D$. In dimension $d\le D$ and minimum decoded rank $r$, the integer $1118(d-\rho r)$ is strictly positive, giving deficit at least $1/(1118\rho D)$. The examples in dimension $8D_k$ give deficit at most $8/(1118\rho D_k)$, and successive $D_k$ have bounded ratio by their formulas.

The graph example, the interpretation via generalized visibility, and the colouring reduction have separate dependencies. The dimension and leakage proofs use only the stated geometric properties of the calibrated triples. All arguments here are informal mathematical proofs.
