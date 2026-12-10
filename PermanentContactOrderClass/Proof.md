# Contact-order classes for the Segre border rank of the row permanent

---

## 0. Setting and notation

$R$ is a discrete valuation ring with uniformizer $t$, valuation $v$, fraction field $L$ and residue field $k$. Either characteristic may be $0$ or $p$, so mixed characteristic is allowed. Let $V=k^n$ or $R^n$ with basis $e_1,\dots,e_n$. A *normalized arc of length $r$* is

$$
X=\sum_{s=1}^r\lambda_s\bigotimes_{i=1}^n x_{s,i},\qquad x_{s,i}=e_1+\sum_{j=2}^n u_{sij}e_j,\quad u_{sij}\in R,\ \lambda_s\in L^\times,
$$

with $X\in (R^n)^{\otimes n}$ and $X\bmod t=P_n$. (The requirement $u_{sij}\in R$ says the anchor coordinate is a coordinate of least valuation in each row factor.) Put

$$
c_{s,i}=\min_{j\ge2}v(u_{sij})\in\mathbb Z_{\ge0}\cup\{\infty\},\qquad \pi_s=-v(\lambda_s).
$$

The case $R=K[[t]]$ with $u_{sij}\in t^aR$ and $\pi_s\le(n+1)a$ for all $s$ is Theorem 1 of `PermanentAllRows.md`.

Subset matrix (as in `PermanentAllRows.md`): for $S=\{s_1<\dots<s_p\}$, $T=\{h_1<\dots<h_q\}\subseteq\{2,\dots,n\}$ put $L_{S,s}=\prod_{i=1}^p u_{s,i,s_i}$, $R_{s,T}=\prod_{i=1}^q u_{s,n-q+i,h_i}$, $M=L\,\mathrm{diag}(\lambda)\,R$. Then $\operatorname{rank}_L M\le r$. Relabel columns by $U=T^c$.

## 1. Theorem A (per-summand contact condition)

**Theorem A.** Let $X$ be a normalized arc of length $r$ over any discrete valuation ring, specializing to $P_n$ with $n\ge3$. Suppose that there are two rows $i_0\ne i_1$ such that for every summand $s$

$$
v(\lambda_s)+\sum_{i=1}^n c_{s,i}+\min_{i\notin\{i_0,i_1\}}c_{s,i}\ \ge\ 0. \tag{A}
$$

Then $r\ge2^{n-1}$, and this is sharp.

**Proof.** $P_n$ is invariant under permuting rows, so we may take $i_0=1$, $i_1=n$. Consider an entry $M_{S,T}$, with $p=|S|$ and $q=|T|$.

*Disjoint positions* ($p+q\le n$). The entry is the coefficient of $X$ at the word that has labels $S$ on rows $1..p$, labels $T$ on rows $n-q+1..n$, and $e_1$ on the remaining rows. So it lies in $R$. If $p+q<n-1$, at least two rows carry $e_1$, so the coefficient of $P_n$ vanishes and the residue is $0$. If $p+q=n-1$, exactly one row carries $e_1$, and the residue is $1$ if $T=S^c$ and $0$ otherwise. If $p+q=n$, the entry is integral.

*Overlapping positions* ($p+q\ge n+1$). The row sets $\{1..p\}$ and $\{n-q+1..n\}$ together cover all rows. Their intersection $\{n-q+1,\dots,p\}$ is nonempty and contained in $\{2,\dots,n-1\}$, because $q\le n-1$ and $p\le n-1$. So summand $s$ contributes a term of valuation at least

$$
v(\lambda_s)+\sum_{i=1}^n c_{s,i}+\min_{2\le i\le n-1}c_{s,i}\ \ge 0
$$

by (A). Thus $M$ is integral.

Order rows and columns by $|S|$ and $|U|$. Entries with $|S|<|U|$ have $p+q<n-1$, so their residue is $0$. The equal-size blocks reduce to the identity, and entries with $|S|>|U|$ are integral. Hence $\det M\equiv1\pmod t$ and $2^{n-1}=\operatorname{rank}M\le r$. Sharpness: the inclusion–exclusion arc of `PermanentAllRows.md` has $c_{s,i}=1$ and $\pi_s=n-1$, which satisfies (A). $\square$

**Strictly larger than the uniform class.** Theorem 1 requires $\max_s\pi_s\le(n+1)\min_{s,i}c_{s,i}$. Let $B_m(t)$ be the inclusion–exclusion arc with $t$ replaced by $t^m$, so its weights are $\pm t^{-m(n-1)}$ and its contacts are $m$. Then $X=B_1+B_2-B_3$ is a normalized arc specializing to $P_n$ in every characteristic. Every summand satisfies (A), since $\pi=m(n-1)\le(n+1)m$. The uniform condition, however, needs $3(n-1)\le n+1$, which fails for $n\ge3$. For $n\ge3$ Theorem A applies and Theorem 1 does not. Theorem A also admits summands that do not tend to the anchor point in two rows ($c_{s,1}=c_{s,n}=0$), provided $\pi_s\le\sum_{1<i<n}c_{s,i}+\min_{1<i<n}c_{s,i}$. A label-wise refinement is immediate: replace $c_{s,i}$ by the actual valuations $v(u_{s,i,j})$ of the coordinates used in each overlapping entry.

*Controls.* For $n=3$ the overlapping entries are those with $p=q=2$, and the doubled row is row 2. Condition (A) then reads $\pi_s\le c_{s,1}+2c_{s,2}+c_{s,3}$, and the conclusion $r\ge4=b_3$ is correct. The argument uses only the disjoint-row coefficients of $P_n$: unitriangular residue on the size-ordered subset blocks. A tensor with smaller border rank, such as the W-type tensor, does not have this coefficient pattern, so no false bound follows.

## 2. Theorem C (quantitative, arbitrary weights)

**Theorem C.** Let $X$ be any normalized arc of length $r$ specializing to $P_n$, $n\ge3$. Fix two rows $i_0,i_1$. Let $e$ be the number of summands violating (A) for this pair. Then

$$
r\ \ge\ 2^{n-1}-(n-2)\,e .
$$

More precisely, $r\ge2^{n-1}-\sum_{s}\ell_s$, where $\ell_s$ is the number of sizes $p\in\{2,\dots,n-1\}$ for which some overlapping entry in row-size $p$ receives a non-integral contribution from summand $s$.

**Proof.** Let $E$ be the set of violating summands. Write $M=N+Q$, where $Q_{S,U}=\sum_{s\in E}\lambda_sL_{S,s}R_{s,U^c}$ on overlapping entries ($|S|\ge|U|+2$) and $Q_{S,U}=0$ elsewhere. On disjoint entries $N$ agrees with $M$, so these entries are tensor coefficients. On overlapping entries $N$ is the sum over $s\notin E$, which is integral by the proof of Theorem A. So $N$ is integral with residue unitriangular in the size order, and $\operatorname{rank}N=2^{n-1}$.

For one summand, the masked matrix $\mathbf 1_{|S|\ge|U|+2}\cdot(\lambda_sL_{\cdot,s}R_{s,\cdot})$ splits into row blocks by $p=|S|\in\{2,\dots,n-1\}$. Each block has the form $\lambda_s\,\ell_p\,\rho_{\le p-2}^{\mathsf T}$, of rank $\le1$, so the whole masked matrix has rank $\le n-2$. Blocks on which the contribution is integral can be moved into $N$, which gives $\ell_s$. Hence $r\ge\operatorname{rank}M\ge\operatorname{rank}N-\operatorname{rank}Q\ge2^{n-1}-\sum_s\ell_s$. $\square$

**Corollary C1.** Every normalized arc of length $r<2^{n-1}$ specializing to $P_n$ has, for every choice of the two outer rows, at least $\lceil(2^{n-1}-r)/(n-2)\rceil$ summands with $\pi_s>\sum_ic_{s,i}+\min_{i\notin\{i_0,i_1\}}c_{s,i}$.

Consistency: $e\le2$ is proved exact in `pnval/ValuationCycles.md` and `ExceptionalWeights.md` under the uniform bound on the other summands. Theorem C is weaker for $e\le2$ but holds for all $e$ and uses the per-summand condition (A). For $n=3$ it gives $r\ge4-e$, which is consistent.

## 3. Theorem B (reduction to anchored, flag-normal arcs in residue characteristic 2)

**Theorem B.** Fix $n\ge2$ and $r$. Suppose $b_n\le r$ in characteristic $0$, or in characteristic $2$. Then there exist a discrete valuation ring $R$ with algebraically closed residue field of characteristic $2$ and a normalized arc of length $r$ over $R$ specializing to $P_n$ with the following properties.

1. (Anchoring) $u_{sij}\in tR$ for all $s,i,j$. Every summand point tends to $[e_1]$ in every row, so all $c_{s,i}\ge1$.
2. (Secant flags) For every row $i$ and every finite tuple of summands whose $i$-th row vectors span a $d$-dimensional space over $L$, the saturated $R$-span of those vectors reduces to $\langle e_1,\dots,e_d\rangle$. In particular, for every pair $s\ne s'$ with $x_{s,i}\ne x_{s',i}$: $v(u_{s,i,2}-u_{s',i,2})<v(u_{s,i,j}-u_{s',i,j})$ for all $j\ge3$.
3. Any further finite family of $GL_n$-equivariant rational maps (over $\mathbb Z$) from decomposition data to projective $GL_n$-varieties may be imposed simultaneously. Their limits are then fixed by the upper triangular Borel subgroup.

The fraction field can be taken of characteristic $0$ in the first case and of characteristic $2$ in the second. Conversely, if every arc with properties 1–2 over every such $R$ has $r\ge2^{n-1}$, then $b_n\ge2^{n-1}$ in characteristic $0$ and in characteristic $2$, and also in every characteristic outside a finite set of odd primes.

**Proof.** Let $\Pi_{\mathbb Z}=((\mathbb P^{n-1})^n)^r\times_{\mathbb Z}\mathbb P(\bigoplus_s\mathcal O(1,\dots,1)_s)$ parametrize $r$ ordered Segre points together with their tensor lines up to a common scale. Take the rational sum map to $\mathbb P(V^{\otimes n})$, together with the rational maps $\Pi\dashrightarrow\mathrm{Gr}(d,V)$ given by the row-$i$ span of each tuple, and any further maps from item 3. Let $\Gamma$ be the closure over $\mathbb Z$ of the graph over the open set where all of them are defined. Then $\Gamma$ is integral, projective over $\mathbb Z$, flat over $\mathbb Z$ (its generic point lies over $\mathbb Q$) and $GL_{n,\mathbb Z}$-stable, where $GL_n$ acts diagonally on all rows.

The image of $\Gamma$ in $\mathbb P(V^{\otimes n})_{\mathbb Z}$ is closed and contains the characteristic-0 secant variety. If $b_n\le r$ in characteristic $0$, the section $[P_n]:\operatorname{Spec}\mathbb Z\to\mathbb P$ meets the image at the generic point, hence everywhere. So the fibre $F$ of $\Gamma$ over $[P_n]$ in characteristic $2$ is nonempty and projective. In characteristic $2$, $P_n=\sum_\sigma e_\sigma$ equals the alternating tensor $\sum_\sigma\operatorname{sgn}(\sigma)e_\sigma$, and $g\cdot P_n=\det(g)P_n$ for all $g\in GL_n$. So $F$ is $GL_n$-stable, and by the Borel fixed point theorem it has a point $\gamma_0$ fixed by the upper triangular Borel subgroup $B$ (cf. Buczyńska–Buczyński, Fixed Ideal Theorem). The only $B$-fixed point of $\mathbb P^{n-1}$ is $[e_1]$, and the only $B$-fixed point of $\mathrm{Gr}(d,V)$ is $\langle e_1,\dots,e_d\rangle$.

$\Gamma$ is noetherian. By EGA II 7.1.9 there is a discrete valuation ring $R$ and a morphism $\operatorname{Spec}R\to\Gamma$ that sends the generic point to the generic point of $\Gamma$ and the closed point to $\gamma_0$. Its residue field may then be enlarged to an algebraic closure by a flat local extension of discrete valuation rings with the same uniformizer. The generic point carries a genuine decomposition with nonzero sum. At the closed point each Segre point reduces to $[e_1]$, so we may take primitive representatives with $e_1$-coordinate $1$ and other coordinates in $tR$, which gives 1. The projective class of the sum reduces to $[P_n]$. Rescaling by one unit and one power of $t$, absorbed into the $\lambda_s$, makes $X$ integral with $X\bmod t=P_n$. Item 2 is the statement that the $R$-points of $\mathrm{Gr}(d,V)$ obtained by saturating the spans reduce to the standard flag. For a pair, the saturated span is $Rx_{s,i}+Rw$ with $w=t^{-m}(x_{s,i}-x_{s',i})$ primitive, and $w$ has $e_1$-coordinate $0$. So $\bar w\in k^\times e_2$, which is the stated valuation inequality.

The characteristic-2 hypothesis is handled the same way over $\mathbb F_2$, using an equicharacteristic $R$. For the converse: if all such arcs have $r\ge2^{n-1}$, the characteristic-2 fibre is empty for $r<2^{n-1}$. The inverse image of the closed image under the section is then a closed subset of $\operatorname{Spec}\mathbb Z$ that omits $(2)$. It is therefore a finite set of odd primes and omits the generic point. This is the argument of `PermanentAllRows.md`, Theorem 2, made uniform in $n$. $\square$

**Lemma B3 (two-summand partial sums).** In an arc as in Theorem B, also impose (item 3) the limit of the projective class of each partial sum $\lambda_sx_s^{\otimes}+\lambda_{s'}x_{s'}^{\otimes}$. For each pair, let $d=\min_iv(x_{s,i}-x_{s',i})$, and let $c_i\in k$ be the leading $e_2$-coefficient of $x_{s,i}-x_{s',i}$ on the rows attaining $d$. If $v(\lambda_s+\lambda_{s'})\ge v(\lambda_s)+d$, then $\sum_ic_i=0$ in $k$.

*Proof.* Expand $x_s^{\otimes}=x_{s'}^{\otimes}+\sum_i\delta_i^{(i)}+(\text{higher})$, where $\delta_i=x_{s,i}-x_{s',i}$. By item 2 and anchoring, the leading part of the partial sum is $\alpha_0e_1^{\otimes n}+\beta\sum_ic_ie_2^{(i)}$. Here $\alpha_0$ is present only if $v(\lambda_s+\lambda_{s'})\le v(\lambda_s)+d$, and $e_2^{(i)}$ has $e_2$ in row $i$ and $e_1$ elsewhere. All other terms have strictly larger valuation, because $d\ge1$ and the $j\ge3$ parts have larger valuation. The limit line is $B$-stable. Applying $1+\varepsilon E_{12}$, which sends $e_2^{(i)}$ to $e_2^{(i)}+\varepsilon e_1^{\otimes n}$, gives $\sum_ic_i=0$ whenever some $c_i$ appears. $\square$

This is a genuine constraint on near-cancelling pairs. For example, if only one row attains $d$, then the pair cannot cancel to that order. I did not convert it into a length bound.

## 4. What is new, and controls

- Theorem A strictly enlarges the exact-value class of Theorem 1 (per-summand, row-wise contact; two free rows; arbitrary mixtures of speeds). The source of the gain is the observation that overlapping subset-matrix entries never double the first or last row.
- Theorem C: among the earlier MathProofs packages and the literature consulted, it is the first bound for arbitrary weights in which the loss is linear in the number of violating summands, with no condition on how large their poles are. The earlier exact results allow at most two such summands.
- Theorem B gives the residue-characteristic-2 normalization (anchoring plus standard secant flags plus $B$-fixed limits of any equivariant data) uniformly in $n$. The ingredients are the same as in the seven-row proof; the general-$n$ statement and its combination with A and C are new. Combined: **if $b_n<2^{n-1}$ in characteristic 0, there is an anchored, flag-normal arc in residue characteristic 2 of length $r<2^{n-1}$. In it, for every pair of outer rows, at least $\lceil(2^{n-1}-r)/(n-2)\rceil$ summands satisfy $\pi_s>\sum_ic_{s,i}+\min_{i\ne i_0,i_1}c_{s,i}\ (\ge n+1)$.**
- Controls. (i) The examples in the earlier package "Repeated-row moments for curved permanent degenerations" have $2^{n-1}+2$ summands and arbitrarily large poles in repeated-row entries. They violate (A) in exactly 2 or 3 summands, and Theorem C gives only $r\ge2^{n-1}-3(n-2)$ there, which is consistent. (ii) Torus rescaling by $(0,\delta,\dots,\delta)$ improves the overlapping slack by $2\delta$, but it creates poles of order $\delta(n-1-k)$ in error words with $k\le n-2$ non-anchor letters. This is exactly the accuracy trade-off already in `pnval/ValuationCycles.md`, so it gives no new class. (iii) Every theorem above is proved by a matrix that factors through the $r$ rank-one summands, so none of them applies to border cactus decompositions. They therefore avoid the cactus barrier for scheme-theoretic arguments (see the companion packages on slice defects and flattening barriers).

## 5. Remaining gap

Arcs, which by Theorem B may be taken anchored and flag-normal in residue characteristic 2, in which at least $(2^{n-1}-r)/(n-2)$ summands have pole order exceeding $\sum_ic_{s,i}+\min_{\text{middle}}c_{s,i}$. Closing the gap needs one of the following:

(a) A normalization that bounds per-summand pole excess. The data in item 3 control limits of partial sums, as in Lemma B3, but not pole orders directly.

(b) An improvement of the rank loss $n-2$ per violating summand in Theorem C to $0$. One route is to show that the masked deep contribution of a violating cluster is cancelled modulo the column space of $N$.

(c) A proof that every normalized arc admits a reweighting, or a choice of outer rows and frames, for which (A) holds. I could not reduce this to a named statement. It is equivalent to the integrality of all overlapping subset-matrix entries after such changes, and `RepeatedRowMoments.md` shows that it fails without the changes.

## 6. References

- W. Buczyńska, J. Buczyński, border apolarity, arXiv:1910.01944.
- A. Conner, A. Harper, J. M. Landsberg, border apolarity for matrix multiplication, arXiv:1911.03515.
- Liu, tensor rank of the permanent, hexagonmath.org/2611.01113v1.
- Earlier MathProofs packages: Powers of two and the row permanent; the Laurent evaluation-algebra series (evaluation pairing, valuation cycles, exceptional weights, repeated-row moments, minimal three rows).
