# A half-slice bound for border subrank and graph tensors

## Headline

**Theorem 1 (half-slice bound).** Suppose an order-three tensor lies in $L_1\otimes L_2\otimes V_3+L_1\otimes V_2\otimes L_3+V_1\otimes L_2\otimes L_3$. Then its border subrank over any algebraically closed field, and its subrank over any field, is at most $\lfloor(\dim L_1+\dim L_2+\dim L_3)/2\rfloor$. The bound combines additively with slice rank. Applied to the graph tensors of the repository note GeometricRankIsNPHard, it gives $\nu(G)\le Q(T_G)\le\underline Q(T_G)\le\lfloor\nu^*(G)\rfloor$ in every characteristic, where $\nu^*$ is the fractional matching number. The same tensors have $\mathrm{GR}=\mathrm{SR}=\tau(G)$. So border subrank sits on the matching side of LP duality and geometric rank on the cover side, and $\underline Q(T_G)=\nu(G)$ whenever $\lfloor\nu^*\rfloor=\nu$. This answers that note's open question for those graphs, odd cycles and the triangle $W$ included.

**Ranking (honest).** The main target was NP-hardness, ideally inapproximability, of order-three subrank and border subrank. Exact-threshold NP-hardness over every field is already in the repository (see §0). APX-hardness is already there in order $\ge4$ and in characteristic 2. It remains open in order three in characteristic $\ne2$, and this report does not close it. Theorem 5 reduces it to one structural conjecture, the matching bound for tight supports, which has numerical support. Theorems 1–3 are clean and characteristic-free, but they are tools and exact formulas, not a headline hardness result. We place them around #35–#45, not in the top 20.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Half-slice bound: if $T\in\sum_{j}(\text{two of three modes in }L)$ plus a part of slice rank $s$, then $\underline Q(T)\le s+\lfloor(\ell_1+\ell_2+\ell_3)/2\rfloor$. The same holds for $Q$ over every field. One-line corollary: $\underline Q(W)=1$ | PROVED |
| 2 | Graph tensors, every characteristic: $\nu(G)\le Q(T_G)\le\underline Q(T_G)\le\lfloor\nu^*(G)\rfloor$, while $\mathrm{GR}=\mathrm{SR}=\tau(G)$. Hence $Q=\underline Q=\nu$ when $\lfloor\nu^*\rfloor=\nu$, e.g. graphs with a perfect or near-perfect matching, odd cycles ($\underline Q=k$, $\mathrm{GR}=k+1$) and $K_{k,k,k}$ ($\lfloor3k/2\rfloor$ versus $2k$) | PROVED |
| 3 | $Q(W\oplus W)=2$ over every field. This is the smallest graph tensor with $\lfloor\nu^*\rfloor>\nu$; Theorem 1 gives only 3 | PROVED (exact subrank). Border version OPEN, numerically 2 |
| 4 | Square-factor criterion: for $T\in K^n\otimes K^n\otimes K^M$ with third-mode slice space $W$, if $\det|_W$ is divisible by the square of a linear form, then $\underline Q(T)\le n-1$ | PROVED |
| 5 | If tight supports satisfy $\underline Q\le\nu(\mathrm{supp})$ over $\overline K$ (conjecture TM), then order-three border subrank and subrank of 0/1 tensors are APX-hard over $K$, in every characteristic. TM also implies $\underline Q(T_G)=\nu(G)$ for all graphs | CONDITIONAL on TM |
| 6 | Conjecture TM and the additivity question $\underline Q(\bigoplus_i T_{K_i})=\sum_i\underline Q(T_{K_i})$ for factor-critical $K_i$ | OPEN |

---

## 0. Where the complexity of subrank stands (context, not a result)

These repository notes are relevant: DiagonalTensorComplexity/Subrank.md, WitnessComplexity, TensorThresholdsAndRecovery/Adjacent.md and ComplexityBridges/subrank/Proof.md. Together they already give the following.

* NP-hardness over every algebraically closed field of distinguishing $Q=n$ from $\underline Q<n$ on binary $n\times n\times M$ tensors, by reduction from 3-colourability. This rests on the rank-one obstruction, Lemma 2 of DiagonalTensorComplexity/Subrank.md.
* For every fixed field, exact $Q_K(T)=n$ is polynomial-time equivalent to the existential theory of $K$. Over $\mathbb Q$ this is undecidable by the announced Bhargava–Burungale theorem (arXiv 2611.16130).
* A constant-factor gap, $Q=N$ against $\underline Q\le(1-\delta)N$, NP-hard in order $\ge4$ over every field and in order 3 in characteristic 2. That note states explicitly that it does **not** cover complex order-three border subrank with a gap.

So the open complexity question in this cluster is inapproximability in order three over fields of characteristic $\ne2$. The obstacle is precise. The char-2 proof bounds $\underline Q$ by the matching number of the support, through a degree-$r$ hyperdeterminant. In characteristic $\ne2$ no degree-$r$ invariant of $r\times r\times r$ tensors is nonzero at $U_r$: the relevant Kronecker coefficient is $g((1^r),(1^r),(1^r))$, which is $0$ for $r\ge2$. On the parity cube $000,011,101,110$ the matching bound itself fails, since $\nu=1<2=Q$. Theorem 5 isolates the hypothesis that would close the gap.

There is a second obstruction, recorded in GeometricRankIsNPHard item 6 and sharpened here. Every bound in Theorems 1–2 is certified by an explicit decomposition, so it is an NP certificate for "$\underline Q\le k$". Such bounds can never give many-one NP-hardness of a gap problem unless NP = coNP. Gap hardness in characteristic $\ne2$ needs an upper-bound mechanism without short certificates. The char-2 hyperdeterminant, which sums over all size-$r$ sublists, is of that kind.

## 1. Conventions

$K$ is a field and $\overline K$ its algebraic closure. $U_r=\sum_{i\le r}e_i\otimes e_i\otimes e_i$. The subrank $Q_K(T)$ is the largest $r$ with linear maps $A,B,C$ over $K$ satisfying $(A,B,C)\cdot T=U_r$.

The border subrank $\underline Q(T)$ over $\overline K$ is the largest $r$ such that $U_r$ lies in the Zariski closure of $\{(A,B,C)\cdot T\}$. Over an algebraically closed field this is equivalent to a degeneration over the valuation ring $R=\overline K[[\varepsilon]]$ (Strassen; Bürgisser–Clausen–Shokrollahi, *Algebraic Complexity Theory*, §20.6). Explicitly, there are $A,B,C$ over $F=\overline K((\varepsilon))$ with $S_\varepsilon:=(A,B,C)\cdot T\in R^{r\times r\times r}$ and $S_\varepsilon\equiv U_r\pmod\varepsilon$. The same valuation-ring formulation, with an arbitrary valuation ring, is used in Lemma 2 of DiagonalTensorComplexity/Subrank.md. The arguments below work verbatim for any valuation ring.

Slice rank $\mathrm{SR}$ and geometric rank $\mathrm{GR}$ are as in Kopparty–Moshkovitz–Zuiddam (arXiv 2002.09472), who prove $Q\le\underline Q\le\mathrm{GR}\le\mathrm{SR}$.

**Saturation.** For an $F$-subspace $V\subseteq F^r$, the module $\Lambda=V\cap R^r$ is a direct summand of $R^r$ of rank $\dim_FV$. The reason is that $R^r/\Lambda$ is finitely generated and torsion-free over a valuation ring, hence free. Its reduction $\bar\Lambda\subseteq\overline K^r$ has dimension $\dim_FV$. A surjection $\pi:R^r\to R^r/\Lambda$ extends to $F^r$ with kernel $V$, and its reduction $\bar\pi$ has kernel exactly $\bar\Lambda$.

**Corank lemma.** Let $\sigma_j:K^r\to K^{m_j}$ be linear with $\dim\ker\sigma_j=d_j$. Then $(\sigma_1,\sigma_2,\sigma_3)\cdot U_r\ge U_{r-d_1-d_2-d_3}$, that is, the left side restricts to the right.

*Proof.* We first show $(\sigma,1,1)S\ge U_{s-d}$ whenever $S\ge U_s$ and $\dim\ker\sigma=d$.

* For $S=U_s$: extend a basis of $\ker\sigma$ by coordinate vectors $e_k$ with $k\in I$, where $|I|=s-d$. The vectors $\sigma e_k$ with $k\in I$ are independent. Take functionals $\phi_a$ with $\phi_a(\sigma e_k)=\delta_{ak}$ for $a,k\in I$, and project modes 2 and 3 to the coordinates in $I$. The entry at $(a,b,c)$ becomes $\sum_k\phi_a(\sigma e_k)[k=b][k=c]=\delta_{ab}\delta_{bc}$.
* In general, let $(\alpha,\beta,\gamma)S=U_s$ and let $\sigma'$ have kernel $\alpha(\ker\sigma)$, of dimension at most $d$. Then $\sigma'\alpha$ vanishes on $\ker\sigma$, so $\sigma'\alpha=\alpha''\sigma$ for some $\alpha''$. Hence $(\alpha'',\beta,\gamma)(\sigma,1,1)S=(\sigma',1,1)U_s\ge U_{s-d}$.

Apply this once in each mode. ∎

## 2. Theorem 1: the half-slice bound (PROVED)

**Theorem 1.** Let $T\in V_1\otimes V_2\otimes V_3$ and let $L_j,M_j\subseteq V_j$ be subspaces with $\ell_j=\dim L_j$ and $s_j=\dim M_j$. Suppose
$$T\in\underbrace{\textstyle\sum_j M_j\otimes(\text{other two modes})}_{\text{slice part}}\;+\;\underbrace{L_1\otimes L_2\otimes V_3+L_1\otimes V_2\otimes L_3+V_1\otimes L_2\otimes L_3}_{\text{two-of-three part}}.$$
Then over every algebraically closed field
$$\underline Q(T)\ \le\ s_1+s_2+s_3+\Big\lfloor\tfrac{\ell_1+\ell_2+\ell_3}{2}\Big\rfloor,$$
and the same bound holds for $Q_K(T)$ over every field $K$.

*Proof.* We first treat the case $s_j=0$, for border subrank. Take a degeneration $S_\varepsilon=(A,B,C)\cdot T\equiv U_r$ as in §1. Let $\Lambda_1,\Lambda_2,\Lambda_3$ be the saturations of $A L_1$, $BL_2$ and $CL_3$, of ranks at most $\ell_j$, and let $\pi_j$ be the quotient maps.

* $\pi_1A$ kills $L_1$ and $\pi_2B$ kills $L_2$, so $(\pi_1,\pi_2,1)S_\varepsilon=(\pi_1A,\pi_2B,C)\cdot T=0$. Each of the three summands of the two-of-three part has $L_1$ in mode 1 or $L_2$ in mode 2.
* Reducing mod $\varepsilon$ gives $\sum_i\bar\pi_1e_i\otimes\bar\pi_2e_i\otimes e_i=0$. The $e_i$ in mode 3 are independent, so $\bar\pi_1e_i\otimes\bar\pi_2e_i=0$ for each $i$. That is, $e_i\in\bar\Lambda_1\cup\bar\Lambda_2$.
* By symmetry every $e_i$ lies in at least two of $\bar\Lambda_1,\bar\Lambda_2,\bar\Lambda_3$.
* The coordinate vectors inside $\bar\Lambda_j$ are independent, so there are at most $\dim\bar\Lambda_j\le\ell_j$ of them.

Double counting gives $2r\le\ell_1+\ell_2+\ell_3$. For exact subrank over $K$, run the same argument with $\varepsilon$ absent.

In general, write $T=T'+T''$, with $T'$ the slice part and $T''$ the two-of-three part. Let $\sigma_j$ be the quotient by the saturation of $A M_1$, $BM_2$, $CM_3$ respectively. Then $(\sigma_1,\sigma_2,\sigma_3)S_\varepsilon$ is a restriction over $F$ of $T''$, integral, with reduction $(\bar\sigma_1,\bar\sigma_2,\bar\sigma_3)U_r$. By the corank lemma this restricts to $U_{r-s_1-s_2-s_3}$. Hence $\underline Q(T'')\ge r-\sum s_j$ by transitivity of degeneration, and the first case finishes the proof. ∎

**Examples.**

* $W=e_0e_0e_1+e_0e_1e_0+e_1e_0e_0$ lies in the two-of-three part with $L_j=\langle e_0\rangle$, so $\underline Q(W)\le\lfloor3/2\rfloor=1$. Usually this needs an orbit-dimension count; here it is characteristic-free and one line. The same choice gives $\underline Q(W^{\oplus k})\le\lfloor3k/2\rfloor$.
* By contrast $\mathrm{GR}(W)=\mathrm{SR}(W)=2$. So the half-slice bound can beat geometric rank, the strongest previously used one-shot bound in this cluster.

## 3. Theorem 2: border subrank of graph tensors (PROVED)

$G$ is a graph with a proper 3-colouring $V\sqcup H\sqcup D$. $T_G$ is the graph tensor of the repository note GeometricRankIsNPHard: one entry per edge, at its two endpoint indices and at a private index in the third mode. $\nu$, $\nu^*$ and $\tau$ are the matching, fractional matching and vertex cover numbers.

**Theorem 2.** Over every algebraically closed field, of any characteristic,
$$\nu(G)\le Q(T_G)\le\underline Q(T_G)\le\lfloor\nu^*(G)\rfloor\le\lfloor\tfrac32\nu(G)\rfloor,\qquad \mathrm{GR}(T_G)=\mathrm{SR}(T_G)=\tau(G).$$
The upper bound also holds for $Q_K$ over every field $K$. In particular $Q=\underline Q=\nu(G)$ whenever $\lfloor\nu^*(G)\rfloor=\nu(G)$.

*Proof.*

* The lower bound $\nu\le Q$ and the equality $\mathrm{GR}=\mathrm{SR}=\tau$ are items 6 and 1 of GeometricRankIsNPHard. The lower bound restricts to the indices of a matching.
* The fractional vertex cover LP of a graph has a half-integral optimum $y:V(G)\to\{0,\frac12,1\}$ (Balinski; Nemhauser–Trotter), with value $\tau^*=\nu^*$ by LP duality.
* Put $U=y^{-1}(1)$ and $L=y^{-1}(\tfrac12)$. Let $M_j$ and $L_j$ be spanned by the vertex indices of $U$, respectively $L$, of the colour of mode $j$.
* An edge with an endpoint in $U$ lies in the slice part at that endpoint. Otherwise $y_u+y_v\ge1$ forces both endpoints into $L$, and the entry has two of its three indices in $L$.
* Theorem 1 gives $\underline Q\le|U|+\lfloor|L|/2\rfloor\le\lfloor\nu^*\rfloor$.
* Finally $\nu^*\le\frac32\nu$ for every graph. ∎

**Corollaries.**

* (a) If $G$ has a perfect or near-perfect matching then $\nu=\lfloor|V(G)|/2\rfloor\ge\lfloor\nu^*\rfloor$, so $Q=\underline Q=\nu$.
* (b) Odd cycles $C_{2k+1}$: $\underline Q=k$ while $\mathrm{GR}=k+1$. For the triangle this is $W$.
* (c) $K_{k,k,k}$: $\underline Q=\lfloor3k/2\rfloor$ while $\mathrm{GR}=\mathrm{SR}=2k$.
* (d) **Kőnig picture.** On graph tensors, geometric and slice rank compute the cover number, and border subrank is pinned between the matching number and the floor of the common LP value. A gap between $\underline Q$ and $\nu$ can only come from several disjoint odd structures; GeometricRankIsNPHard asked whether $\underline Q(T_G)=\nu(G)$ always.
* (e) **Exact reduction of the open case.** Let $A$ be the Gallai–Edmonds set. Removing it by slices (the corank step above) gives $\underline Q(T_G)\le|A|+\underline Q(\bigoplus_KT_K)$, the sum over components $K$ of $G-A$. These are factor-critical odd components and even components with perfect matchings. So $\underline Q(T_G)=\nu(G)$ for all $G$ is equivalent to additivity of border subrank over direct sums of such graph tensors.

## 4. Theorem 3: $Q(W\oplus W)=2$ (PROVED over every field)

Restricting $W\oplus W$ to $K^r$ amounts to writing $U_r$ as a sum of two "tangent" tensors
$$\Theta_t=p_tq_ts_t'+p_tq_t's_t+p_t'q_ts_t\qquad(t=1,2).$$
Suppose $U_3=\Theta_1+\Theta_2$ and let $P,Q,S$ be the spans of the $p_t$, $q_t$, $s_t$, each of dimension at most 2.

**Step 1: the shape of $P,Q,S$.**

* Every term of $\Theta_t$ has $p_t$ in mode 1 or $q_t$ in mode 2, so quotienting by $P$ and $Q$ kills $U_3$. Hence every $e_i$ is in $P\cup Q$, and likewise in $P\cup S$ and $Q\cup S$. This is the two-of-three argument.
* Counting gives $6\le\dim P+\dim Q+\dim S\le6$. So all dimensions equal 2 and each $e_i$ lies in exactly two of the subspaces.
* After relabelling, $P=\langle e_2,e_3\rangle$, $Q=\langle e_1,e_3\rangle$, $S=\langle e_1,e_2\rangle$. The pairs $p_1,p_2$, $q_1,q_2$ and $s_1,s_2$ are bases.

**Step 2: contracting with coordinate functionals.**

* Contract mode 1 with $e_1^*$, which vanishes on $P$: $E_{11}=\sum_t e_1^*(p'_t)\,q_ts_t^{\mathsf T}$. Because the $q_t$ and the $s_t$ are independent, the rank of the right side is the number of nonzero coefficients. So exactly one $t$, call it $t_1$, has a nonzero coefficient, and $q_{t_1}\propto e_1$, $s_{t_1}\propto e_1$.
* In the same way $e_2^*$ in mode 2 gives one $t_2$ with $p_{t_2}\propto e_2$ and $s_{t_2}\propto e_2$. Then $t_2\ne t_1$.
* $e_3^*$ in mode 3 gives one $t_3$ with $p_{t_3}\propto e_3$ and $q_{t_3}\propto e_3$. Then $t_3\ne t_2$, so $t_3=t_1$, which contradicts $q_{t_1}\propto e_1$.

Hence $Q(W\oplus W)\le2$, and $Q(W\oplus W)\ge2$ by restricting to each copy. ∎

The border version is not settled by this argument, because individual factors may degenerate in the limit. The question is whether $U_3$ lies in the closure of the join of the tangential variety of $\mathrm{Seg}(\mathbb P^2\times\mathbb P^2\times\mathbb P^2)$ with itself. That join has dimension 25 by the Jacobian count below, so it is defective. Numerically $U_3$ is not in it.

## 5. Theorem 4: square-factor criterion (PROVED)

**Theorem 4.** Let $T\in K^n\otimes K^n\otimes K^M$ with $K$ algebraically closed, and let $W\subseteq K^{n\times n}$ be the span of its third-mode slices. Suppose $\det|_W$, a form of degree $n$ on $W$, is zero or divisible by $\ell^2$ for a nonzero linear form $\ell$ on $W$. Then $\underline Q(T)\le n-1$.

*Proof.*

* A degeneration to $U_n$ gives $M_l\in W_F$ and $A,B$ with $m_l=AM_lB^{\mathsf T}\in R^{n\times n}$ and $m_l\equiv E_{ll}$.
* Then $g(c)=\det\big(\sum c_lm_l\big)=\det A\det B\cdot\det\big(\sum c_lM_l\big)$ is a form in $c$ with coefficients in $R$. It lies in the cone $X$ of degree-$n$ forms on $K^n$ divisible by a square of a linear form.
* $X$ is closed, being the image of a proper map, and is defined over $\mathbb Z$. The membership $g\in X$ is a polynomial identity.
* So the reduction $c_1\cdots c_n$ lies in $X$, which contradicts unique factorisation. ∎

Example: for $C_5$ the slice space is $\{[[x,z,0],[0,y,w],[w,0,0]]\}$ with $\det=zw^2$. This re-proves $\underline Q(T_{C_5})=2$ independently of Theorem 2. The criterion is computable by polynomial factorisation, so by the remark in §0 it cannot by itself yield hardness.

## 6. Theorem 5: conditional APX-hardness in order three (CONDITIONAL)

A support $\Phi\subseteq X\times Y\times Z$ is *tight* if there are injective $\alpha:X\to\mathbb Z$, $\beta:Y\to\mathbb Z$, $\gamma:Z\to\mathbb Z$ with $\alpha+\beta+\gamma=0$ on $\Phi$. Equivalently, no difference $e_x-e_{x'}$ of two indices in the same mode lies in the $\mathbb Q$-span of the vectors $e_x+e_y+e_z$ with $(x,y,z)\in\Phi$. $\nu(\Phi)$ is the largest set of triples pairwise distinct in all three coordinates.

**Conjecture TM($K$).** For every tensor over $K$ with tight support $\Phi$, $\underline Q_{\overline K}(T)\le\nu(\Phi)$.

* In characteristic 2, TM holds even without tightness. This is the hyperdeterminant bound of ComplexityBridges/subrank/Proof.md, (1).
* The parity cube shows that tightness is needed in characteristic $\ne2$. Its support is not tight, since twice $e_{a_0}-e_{a_1}$ is in the span.
* Graph tensors are tight, using generic vertex weights and private weight $-(w_u+w_v)$, and $\nu(\mathrm{supp}\,T_G)=\nu(G)$. So TM implies $\underline Q(T_G)=\nu(G)$ for all $G$, and Theorem 2 is the case $\lfloor\nu^*\rfloor=\nu$ of TM.

**Theorem 5 (CONDITIONAL on TM($K$)).** There is $\delta>0$ such that, for 0/1 order-three tensors with minimum side $N$, it is NP-hard to distinguish $\underline Q_{\overline K}(T)=N$ from $\underline Q_{\overline K}(T)\le(1-\delta)N$. The same holds for $Q_K$ in place of $\underline Q$ on the yes side, as a degeneration.

*Proof.* Use the five-triple gadget $P(H)$ of ComplexityBridges/subrank/Proof.md §3 for a tripartite hypergraph $H$ with $n$ vertices per class and $m\le5n$ edges. That note proves three facts:

* $\mathrm{supp}\,P(H)$ is tight;
* $\nu(\mathrm{supp}\,P(H))=2m+\nu(H)$;
* $\underline Q(P(H))\ge2m+\nu(H)$ in every characteristic, by an explicit degeneration.

TM gives the matching upper bound, so $\underline Q(P(H))=2m+\nu(H)$. Petrank's bounded-occurrence gap for 3-dimensional matching (as used in §4 of that note) then gives $\delta=\epsilon/11$. ∎

A proof of TM in characteristic 0 would therefore complete order-three inapproximability for border subrank over $\mathbb C$, the case that note explicitly leaves open. It would also prove $\underline Q(T_G)=\nu(G)$ for all graph tensors.

## What is new relative to the sources

1. The half-slice bound, Theorem 1: a characteristic-free one-shot upper bound on (border) subrank that can beat slice rank and geometric rank. Not in KMZ, GeometricRankIsNPHard or ComplexityBridges.
2. $\nu\le\underline Q(T_G)\le\lfloor\nu^*\rfloor$ and the exact value $\nu$ when $\lfloor\nu^*\rfloor=\nu$. This answers part of GeometricRankIsNPHard open question 1, which had only $\nu\le\underline Q\le\tau$, and reduces the rest exactly to additivity over factor-critical components.
3. Exact $Q(W\oplus W)=2$ over every field.
4. The square-factor criterion: a degeneration-stable full-threshold obstruction, finer than the rank-one obstruction on some instances ($C_5$).
5. Isolation of TM as the single missing input for order-three APX-hardness in characteristic $\ne2$, and the observation that it would also settle graph tensors. Includes the reason degree-$r$ invariants cannot supply it: $g((1^r)^3)=0$.

## Enumeration-only data

Programs are beside this file and are built with `g++ -O2 -std=c++17`.

* `subrank_lm.cpp`: complex Levenberg–Marquardt search for $(A,B,C)\cdot T\approx U_r$ with annealed regularisation. The minimum residual has a floor near a positive constant (0.25, 0.33, 0.5 or 1) when no restriction or degeneration was found, and is about $10^{-12}$ when one was. Results:

| Tensor | Residual at $r$ | Residual at $r-1$ |
|---|---|---|
| $W$ | 0.50 at $r=2$ | — |
| parity cube | $10^{-10}$ at $r=2$ (control) | — |
| $W\oplus W$ | 0.33 at $r=3$ | $10^{-15}$ at $r=2$ |
| $W^{\oplus3}$ | 0.25 at $r=4$ | — |
| $C_5$ | 0.50 at $r=3$ | $10^{-12}$ |
| bowtie | 0.50 at $r=3$ | $10^{-16}$ |
| two triangles joined by an edge | 1.0 at $r=4$ | $10^{-14}$ |
| $C_7$ | 0.50 at $r=4$ | $10^{-15}$ |
| random dense $3\times3\times4$ (border control) | $1.2\cdot10^{-6}$ at $r=3$, parameter norm 9 | — |

* 25 random tight 0/1 supports and 20 random tight supports with coefficients in $\pm\{1,2,3\}$ (`tightgen.cpp`, `tightgenw.cpp`), all of format at most $3\times3\times4$: no case reached $r=\nu(\mathrm{supp})+1$. The minimum residual was at least 0.5 throughout.
* Gadget $P(H)$ (`pgadget.cpp`), in characteristic 0:

| $H$ | $2m+\nu(H)$ | Residual at $2m+\nu+1$ | Residual at $2m+\nu$ |
|---|---|---|---|
| $\{000\}$ | 3 | 1.0 | $10^{-8}$ |
| $\{000,011\}$ | 5 | 1.0 | $10^{-15}$ |
| $\{000,011,101\}$ | 7 | 1.0 | $10^{-12}$ |

This is consistent with TM on the gadget.
* `joinrank.cpp`: the generic Jacobian rank mod $10^9+7$ of $(A,B,C)\mapsto(A,B,C)\cdot T$. For $W\oplus W$ at $r=3$ it is 25 of 27, so the self-join of the tangential variety is defective. For $C_5$ and the bowtie at $r=3$ it is 22. For the dense control it is 27.

These are heuristics for orientation and prove nothing.

## Open questions

1. **TM in characteristic 0.** For tight $T$, is $\underline Q(T)\le\nu(\mathrm{supp}\,T)$? Even the exact-subrank version $Q\le\nu$ is open. It would give order-three APX-hardness over $\mathbb C$ by Theorem 5.
2. **Additivity on graph tensors.** Is $\underline Q(T_{K_1}\oplus\cdots\oplus T_{K_s})=\sum_i\lfloor|K_i|/2\rfloor$ for factor-critical $K_i$? The first case is $\underline Q(W\oplus W)=2$. Theorem 3 proves its exact-subrank version. Equivalently, is $U_3$ outside the closure of the sum of two tangent vectors to $\mathrm{Seg}(\mathbb P^2)^{\times3}$?
3. **Tangential rank of the unit tensor.** Is $U_r$ a sum (or limit of sums) of fewer than $r$ tangent vectors of the Segre variety? Theorem 1 gives at least $2r/3$ tangent vectors.
4. **Certificate-free upper bounds.** Find an upper bound on order-three border subrank in characteristic 0 that sums over all size-$r$ sublists like the char-2 hyperdeterminant. Any bound coming from a single decomposition, such as Theorems 1, 2 and 4, slice rank or the strata of geometric rank, is an NP certificate and cannot yield many-one gap hardness unless NP = coNP.
