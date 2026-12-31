# The greatest quantum and entanglement-assisted spectral point of graphs

## Statements

Graphs are finite and simple. Write $\vee$ for the OR product (adjacent in at least one coordinate), $\boxtimes$ for the strong product, $+$ for disjoint union and $\overline G$ for the complement. Write $G^{\vee n}$ for the $n$-fold OR power. We use complex finite-dimensional strategies in the quantum and assisted models. Graphs in bounds and ratios are nonempty. For spectral statements extend both rank parameters by zero at the empty graph.

**Theorem 1.** For a graph $G$ on $N\ge1$ vertices let $\xi_f(G)$ be projective rank and $\chi_q(G)$ quantum chromatic number. Put $h=\lceil\log_2 N\rceil$. Then
$$
 \xi_f(G)\ \le\ \chi_q(G)
 \le\ 1+2h\lceil \xi_f(G)\log(2N)\rceil ,
 \tag{1}
$$
where the unmarked logarithm is natural. In particular
$$
 \lim_{n\to\infty}\chi_q(G^{\vee n})^{1/n}
 =\lim_{n\to\infty}\chi_*(G^{\vee n})^{1/n}
 =\xi_f(G).
 \tag{2}
$$
Here $\chi_*$ permits unrestricted finite-dimensional entanglement assistance. The same limit holds for maximal entanglement with general encoding measurements. The loss before taking roots is at most quadratic in $n$ for each fixed graph.

**Theorem 2.** The two asymptotic spectra of graphs defined by Li and Zuiddam [LZ], for quantum and entanglement-assisted cohomomorphisms, have the **same pointwise greatest element**:
$$
 G\longmapsto \xi_f(\overline G).
$$
This is also the infimum of the rational costs $b/a$ with $a,b$ positive integers for which there exists a finite nonempty catalyst $C$ with
$$
 (aG)\boxtimes C\ \le_q\ (bK_1)\boxtimes C. \tag{3}
$$
Here $aG$ means $a$ disjoint copies. Every strictly larger rational cost works, even with the prescribed numerator and denominator. Allowing entanglement assistance in (3) gives the same infimum. No assertion of attainment at equality is needed.

**Theorem 3.** With tracial rank $\xi_{\rm tr}$ and synchronous commuting quantum colouring, (1) and the quantum limit in (2) hold with $\xi_{\rm tr},\chi_{qc}$. Complement tracial rank is the greatest spectral point for synchronous commuting cohomomorphisms. The corresponding catalytic infimum is $\xi_{\rm tr}(\overline G)$.

We give proofs below, including the rounding lemma underlying all three assertions. Section 6 gives consequences for computability and dimension, using additional preprints. In particular there are fixed finite graphs on which the commuting and finite-dimensional colouring rates differ exponentially in the block length before taking roots.

### Context

The product in (2) is important. A colouring for lexicographic powers may overlook conflicts between vertices already different in an earlier nonadjacent coordinate. We instead bound the cost of colouring a **single arbitrary graph**. The argument takes the small residual projections in the method of [Q] and completes them recursively on half-sized induced graphs. One extra projection per vertex suffices, with no clones of the vertices.

For background on the spectra and the quantum spectral point see [LZ]. The assisted spectral membership is also recorded in [Li, Lemma 2.6(e)]. We prove the rank inequality here to keep the dependence transparent. The upper envelope and the operational interpretation by exact catalysts follow from (1). The catalytic construction is the mixed-power argument used also by Liu and Liu [LL]. These upper envelopes concern cost of simulation, distinct from the minimum spectral values studied for zero-error transmission.

## 1. Conventions and lower bounds

A projective representation assigns orthogonal projections $P_v$ on a common $\mathbb C^d$ of positive common rank $r$, with $P_vP_w=0$ for adjacent vertices. The infimum of $d/r$ is $\xi_f$. Equivalently one minimizes $1/\min_v\tau(P_v)$ using normalized trace, since larger ranges can be trimmed. For $\xi_{\rm tr}$ use projections in a finite von Neumann algebra with faithful normal tracial state $\tau$, minimizing the same quantity. A tracial state on a unital operator algebra can be passed to its tracial GNS von Neumann algebra, so this agrees with the tracial convention in [P].

Write $G\to_q H$ for a family of projections $E_{vx}$, indexed by $v\in G,x\in H$, summing to the identity in each row and with $E_{vx}E_{wy}=0$ if $v,w$ are adjacent and $x,y$ are equal or nonadjacent. The projections in a row are pairwise orthogonal. The commuting version uses the same conditions in a finite tracial von Neumann algebra, the standard synchronous tracial formulation. The assisted version uses positive semidefinite matrices summing in each row to a fixed positive matrix $\rho$ of trace one with the same zero products on forbidden pairs. Restrict to its support. Requiring scalar $\rho$ gives the maximally entangled convention. The chromatic parameters minimize $c$ for a map to $K_c$. Cohomomorphisms $G\le_i H$ mean $\overline G\to_i\overline H$.

For either projective or tracial rank $\xi$, the following identities hold, where $G*H$ denotes join:
$$
 \xi(K_c)=c,\qquad
 \xi(G*H)=\xi(G)+\xi(H),\qquad
 \xi(G\vee H)=\xi(G)\xi(H).
 \tag{4}
$$
For join, the supports of the two vertex families are orthogonal. If every vertex has normalized trace at least $t$, the two supports have trace at least $t\xi(G)$ and $t\xi(H)$ by restriction to the corresponding corners. Conversely take a direct sum with trace weights proportional to the two approximating costs. In matrices use rational approximations to the weights and direct-sum repetitions, trimming ranks if necessary. For OR product the upper bound follows by tensor product. For the converse the projection onto the closed span over each $G$-vertex has trace at least $t\xi(H)$ by the corner argument. These projections are orthogonal along $G$-edges. This proves (4), including for infima that are not attained.

For the tracial model a homomorphism followed by a tracial representation $Q_x$ gives projections $\sum_x E_{vx}\otimes Q_x$ of at least the same minimum trace. For assisted homomorphisms followed by an ordinary projective representation of $H$ of rank $r$ in dimension $d$, let $k$ be the support dimension of $\rho$ and set
$$
 B_v=\sum_x E_{vx}\otimes Q_x.
$$
Their supports are orthogonal along edges. The congruence of each $B_v$ by $\rho^{-1/2}\otimes I$ is between zero and the identity, with trace $kr$, so the **original** support has rank at least $kr$ in dimension $kd$. The congruence is only for the rank estimate. Orthogonality is used before it. Thus projective rank is monotone even under assisted homomorphisms. In particular
$$
 \xi_f(G)\le\chi_*(G)\le\chi_q(G),\qquad \xi_{\rm tr}(G)\le\chi_{qc}(G).
$$

## 2. Completing residual projections on two halves

Fix a representation with minimum trace $t>0$, and write $l=\lceil t^{-1}\log(2N)\rceil$. On its $l$-fold tensor power let $P_{vj}$ mean $P_v$ acting in slot $j$. At vertex $v$ form
$$
 A_{vj}=P_{vj}\prod_{i<j}(I-P_{vi}),\qquad
 R_v=\prod_{i\le l}(I-P_{vi}).
$$
For each vertex these projections partition the identity. Along an edge $vw$, $A_{vj},A_{wj}$ are orthogonal since they are dominated by the projections for the same slot. Also $\tau(R_v)\le e^{-tl}\le 1/(2N)$. The projection onto the closed span of all residual ranges thus has trace at most $1/2$ by subadditivity of dimension. The residuals themselves need not commute.

Split the vertices into two nearly equal parts $V_0,V_1$. Conjugate all measurements in part $b$ by the same unitary $U_b$, choosing the two unitaries to send the span projection to orthogonal projections. This is elementary in matrices. In a finite factor it follows from comparison of projections by trace, with equivalent complements. Section 3 justifies passage to a factor.

Use $2l$ colours labelled $(b,j)$ for the conjugated first-success projections, putting zero in the other part's palette. For residual colours take colourings $D^b_{vc}$ on the induced subgraphs, padding the shorter palette by zeros. Work on a tensor product with both colouring spaces. At vertex $v\in V_b$ the remaining entries are
$$
 (U_b R_v U_b^*)\otimes D^b_{vc},
$$
with identities on unused factors, and the first colours are tensored with identities. These measurements are complete. Across the cut the first palettes are disjoint and the residual supports orthogonal. Within a part the first colours obey the edge rules by common conjugation and residual colours by the smaller colouring.

This proves, for either projective measurement model and $N\ge2$,
$$
 \chi(G)\le 2l+\max_{b=0,1}\chi(G[V_b]).
$$
Repeat with the original representation restricted to each subset. Its trace bound persists and a singleton uses one colour. The depth is $h$, giving cost at most $1+2hl$. Even for an unattained infimum take $l=\lceil\xi(G)\log(2N)\rceil$ from the start: at $t=1/\xi(G)$ the bound $(1-t)^l< e^{-tl}\le1/(2N)$ has strict slack, which persists nearby. This proves (1) and its commuting version.

## 3. Two orthogonal copies in the tracial model

Place any finite tracial algebra $M$ used above in a finite factor without changing traces. To see this, form the bilateral infinite tensor product
$$
 D=\overline{\bigotimes}_{i\in\mathbb Z}(M\ \overline\otimes\ M_2(\mathbb C))
$$
with product trace and shift $\sigma$, and take the crossed product by the shift. The original algebra embeds in one slot. In the regular crossed-product construction the trace on finite sums $\sum a_k u^k$ is $\tau(a_0)$, where $uau^*=\sigma(a)$. It gives a faithful normal tracial state with Fourier terms orthogonal in $2$-norm [AP].

For a central element its coefficients satisfy $x a_k=a_k\sigma^k(x)$ for every $x\in D$. For fixed $k\ne0$ approximate $a_k$ in $2$-norm by a finite-support tensor sum $c$. Choose a trace-zero self-adjoint unitary $x$ from a matrix slot with that slot and its translate outside the support. Then
$$
 \sqrt2\,\|c\|_2=\|xc-c\sigma^k(x)\|_2\le2\|a_k-c\|_2.
$$
So $a_k=0$. The coefficient at zero is shift-invariant, hence scalar by mixing: products of two local elements in sufficiently separated slots have factorized trace, and local elements are dense in $2$-norm. This proves the factor assertion. Apply it to the algebra containing the residuals before choosing the unitaries. Only matrices are used in the finite-dimensional theorem.

## 4. Rates and spectral maxima

Apply (1) to $G^{\vee n}$. By (4) the lower bound is $\xi_f(G)^n$, and the upper bound divided by this number is $O((1+n\log N)^2)$. Squeezing proves (2) and the same proof applies to commuting colourings. More generally for mixed OR products the corresponding loss is bounded by a constant times $(1+\sum_i\log |G_i|)^2$.

A spectral point for one of the given cohomomorphism orders is a nonnegative parameter $\phi$ additive under disjoint union, multiplicative under strong product, normalized at $K_1$, monotone for that order, and zero at the empty graph. Complementing (4) and using Section 1 gives spectral points $\overline{\xi_f}$ for the finite-dimensional orders and $\overline{\xi_{\rm tr}}$ for the commuting one. For every such $\phi$,
$$
 \phi(G)^n=\phi(G^{\boxtimes n})\le\chi_i(\overline G^{\vee n}),
$$
since a colouring gives the required comparison to an edgeless graph. Taking roots gives the claimed maxima. For the maximally entangled convention the same sandwich holds for any parameter satisfying the displayed spectral axioms.

Thus even if assisted and quantum minima differ, the two upper envelopes agree on every disjoint sum and strong product. Li's graph in [Li, Theorem 1.1(a)] gives a strict difference of transmission rates despite this identity of upper envelopes.

## 5. Exact catalyst return

Apply the greatest spectral point to (3) to get $a\xi(\overline G)\le b$, since its value on any nonempty catalyst is positive. Conversely write $X=aG$, $Y=bK_1$ with $a\xi(\overline G)<b$. By the rate formula, for some $n\ge1$ we have $X^{\boxtimes n}\le_i Y^{\boxtimes n}$. In the assisted case we can already take a quantum comparison. Put
$$
 C=\sum_{j=0}^{n-1} X^{\boxtimes j}\boxtimes Y^{\boxtimes(n-1-j)}
$$
using disjoint union and zeroth power $K_1$. In $X\boxtimes C$ and $Y\boxtimes C$ the intermediate summands agree up to permutations. Apply the comparison to the unmatched pure power and identities to all matched summands, tensoring identities with the strategy space as needed. Distinct summands stay distinct, so the catalyst returns exactly. A single catalyst works for any finite list of strict comparisons by multiplying their catalysts.

## 6. Information carried by the rate

**Corollary 4.** Every computably enumerable Turing degree occurs for (2), simultaneously for the finite-dimensional quantum, maximally entangled and assisted conventions on one graph. There are examples on which the commuting rate is strictly smaller.

The first assertion follows from [G, Theorem 1.1]. Projective rank is upper semicomputable by enumerating dimensions and testing the finite matrix constraints over real closed fields. In contrast $\xi_{\rm tr}$ is lower semicomputable. Test a proposed common lower trace $t>0$ by words in the projection generators. Use truncated moments on all words up to length $2l$, with real and imaginary parts in $[-1,1]$, normalization, adjoint symmetry, cyclic invariance, the projection and edge relations in all contexts fitting the truncation, trace at least $t$ on each generator and a positive semidefinite moment matrix indexed by words through length $l$. Feasibility at rational $t$ and fixed $l$ is decidable. Feasibility at every level gives a tracial positive functional by compactness. In its GNS space left multiplication by a self-adjoint idempotent is contractive by orthogonal decomposition into its image and that of its complement, so the generators are bounded. The relations give the desired tracial representation. Conversely any such representation gives all the moment matrices. Enumerating finite failures gives lower bounds $1/t$ converging from below to $\xi_{\rm tr}$. Equality with $\xi_f$ at a graph would therefore make its value computable. Any noncomputable example from [G] gives
$$
 \lim_{n\to\infty}
 \left(\frac{\chi_*(G^{\vee n})}{\chi_{qc}(G^{\vee n})}\right)^{1/n}
 =\frac{\xi_f(G)}{\xi_{\rm tr}(G)}>1 .
$$
This needs no inclusion between assisted and commuting one-shot models.

**Corollary 5.** There is a fixed graph for which even assisted colourings within any fixed factor of optimal cost on OR powers require support dimensions eventually exceeding every computable function of the power.

Choose $G$ from [G, Theorem 1.6], with dimension for projective rank within $2^{-j}$ eventually exceeding every computable function of $j$. Let $\xi_d$ be the rank infimum in dimensions at most $d$, with empty infimum infinite. The corner proof of (4) gives $\xi_d(G^{\vee n})\ge\xi_d(G)^n$, since each corner has dimension at most $d$. A $c$-colour assisted protocol in support dimension $k$ yields by Section 1 a representation of dimension $kc$ and ratio at most $c$. If $c\le C\chi_q(G^{\vee n})$ with fixed $C\ge1$, Theorem 1 gives
$$
 \xi_{kc}(G)\le c^{1/n}
 \le \xi_f(G)\exp(O_{G,C}(\log(2n)/n)).
$$
This includes protocols within factor $C$ of their own optimum. The additive error is at most $H/\sqrt n$ for a fixed integer $H>0$. The dimension-capped infimum is attained when finite by discreteness of the ratios. For any total computable support bound $f(n)$, group lengths by $H^2 4^j\le n<H^2 4^{j+1}$. The maximum of $f(n)\lceil C\rceil N^n$ over such an interval is computable in $j$. A protocol meeting that support bound at any large length gives error at most $2^{-j}$ within this computable dimension, contradicting [G].

Finally, using [the companion amplification theorem](Activation.md), Theorem B, two complementary graphs can have independent prescribed c.e. degrees for (2) even with one common integer giving all their ordinary and assisted transmission rates. This last application alone uses that theorem.

## References and scope

* [LZ] Y. Li and J. Zuiddam, [Quantum asymptotic spectra of graphs and non-commutative graphs, and quantum Shannon capacities](https://arxiv.org/abs/1810.00744).
* [P] V. I. Paulsen, S. Severini, D. Stahlke, I. G. Todorov and A. Winter, [Estimating quantum chromatic numbers](https://arxiv.org/abs/1407.6918), for tracial rank, products and the tracial formulation of colouring.
* [AP] S. Popa, [Kyoto lectures on finite factors](https://www.kurims.kyoto-u.ac.jp/~narutaka/PopaKyoto2019Lecture01-05.pdf), on dimension, tensor products and crossed products.
* [Q] [Projective packing and rank are exact rates of quantum codes and colourings](../JointTestsAndRankProfiles/QuantumRates.md), Section 2.
* [Li] Y. Li, [Entanglement-Assisted Shannon Capacity Can Exceed the Complex Haemers Bound](https://hexagonmath.org/2612.13034v1), Theorem 1.1 and Lemma 2.6.
* [LL] Chunqing Liu and Chuyu Liu, [Sharp Discriminant Obstructions and Denominator Spectra in Tensor Powers of Quadratic Orders](https://hexagonmath.org/2612.12683v1), Section 3, for the mixed-power catalyst construction in another conversion problem.
* [G] D. Ganz, [Computably enumerable degrees of projective rank and packing on finite graphs](https://hexagonmath.org/2612.11018v1), Theorems 1.1 and 1.6.

These are informal proofs. The rounding estimate, maximality and catalytic formula are independent of the recent separation and computability preprints. The OR power in the colouring formula is the complement of a strong power of the complement. It is not a formula for the chromatic rate of strong powers of the original graph or for its Shannon capacity.
