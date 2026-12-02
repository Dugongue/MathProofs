# Exact compatibility and stable tomography from affine-net mutually unbiased bases

The ARXC-30069 record reconstructs the affine-plane, line-supported mutually unbiased bases used by Shen, Yu, Shen and Li in their spark theorem. Their real construction has $q+1$ bases on $q^2$ points for every $q=2^m$ with $m\ge1$. The arguments here use the orthogonal parallel classes and flat line bases, so they also apply to incomplete nets, complex line Hadamards, and choices of the line bases that vary from line to line. The compatibility arguments use MathProof's weighted selected-sum and spectral-parent method. The marginal computations use the net incidence identities. [Pinned ARXC-30069 record](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/ARXC-30069/k-sandhu-spec-audit-already-solved-spark-bases.json), [Shen et al.](https://arxiv.org/abs/2109.07782), [Wocjan and Beth](https://arxiv.org/abs/quant-ph/0407081), [MathProof higher-order measurement package](https://github.com/Dugongue/MathProofs/tree/main/DesignolleExtensions)

## 1. Exact setting-dependent generalized noise

A net of order $q\ge2$ has $q^2$ points and $k$ parallel classes of lines, with $2\le k\le q+1$. Each class partitions the points into $q$ lines of size $q$. Lines from different classes meet in one point. On every line choose an orthonormal basis whose coordinate entries all have modulus $1/\sqrt q$. The rank-one projectors $P_{a|s}$ onto the line vectors, with outcome $a$ specifying its line and basis label, give one $q^2$-outcome projective measurement per class $s$.

**Theorem 1.** Write $K(w)$ for the $k\times k$ matrix with diagonal entries $w_s$ and off-diagonal entries $\sqrt{w_sw_t}/q$, where $w\ge0$. A visibility vector $\eta\in[0,1]^k$ is feasible with arbitrary positive measurement noise precisely when
$$
      \sum_s w_s\eta_s\le\lambda_{\max}(K(w))\qquad(w\ge0).
$$
Here feasibility means that one parent measurement has each outcome marginal $M_{a|s}\succeq\eta_sP_{a|s}$. Uniform visibility has exact threshold
$$
       \eta_*=\frac{1+(k-1)/q}{k}.
$$
For the full affine plane this is $2/(q+1)$.

For a tuple of selected unit outcome vectors the weighted Gram matrix has entrywise moduli $K(w)$, since distinct line supports meet in one point. The Rayleigh quotient bound by entrywise absolute values gives $\lambda_{\max}(\sum_s w_sP_{a_s|s})\le\lambda_{\max}(K(w))$. Multiplying each relevant parent marginal by $P_{a|s}$ and tracing gives
$$
 q^2\sum_s w_s\eta_s
 \le \sum_{\mathbf a}\operatorname{Tr}\left(G_{\mathbf a}\sum_s w_sP_{a_s|s}\right)
 \le q^2\lambda_{\max}(K(w)).
$$

To attain the support value for $w\ne0$, choose a nonnegative top eigenvector $u$ of $K(w)$. One exists by applying the Rayleigh principle to entrywise magnitudes. Set $c_s=\sqrt{w_s}u_s$. Pick a point $p$ uniformly and, independently for each setting, choose a uniformly random vector $v_s$ of the flat basis on the line of class $s$ through $p$. Gauge each $v_s$ to have value $1/\sqrt q$ at $p$. The Gram matrix of the gauged vectors is $(1-1/q)I+\mathbf 1\mathbf 1^*/q$. Consequently the normalized state proportional to $\psi=\sum_sc_sv_s$ is a top eigenstate of the weighted selected sum. Its squared norm is the constant
$$
 H=(1-1/q)\sum_sc_s^2+\frac{(\sum_s c_s)^2}{q}>0.
$$
The conditional mean of a gauged $v_s$ at fixed $p$ is $e_p/\sqrt q$, where $e_p$ is the coordinate vector. Its conditional second moment is the line projection divided by $q$. These identities follow by summing the line-basis resolution of the identity. Averaging over uniform $p$ makes the unconditional second moment of $\psi$ equal to $H I/q^2$. Thus the positive operators $q^{-k}|\psi\rangle\langle\psi|/H$, indexed by the point and the $k$ line-basis choices, sum to $I$. Report the selected outcomes and sum any duplicates.

Fix one reported outcome $a$ of setting $s$. Let $L$ be its line, $\Pi_L$ the projection onto that line's coordinate subspace, $P=P_{a|s}$, $B=\sum_{t\ne s}c_t$, and $Q=\sum_{t\ne s}c_t^2$. The first and second moments give the following marginal:
$$
 M_{a|s}=H^{-1}\left[
  (c_s^2+2c_sB/q)P+\frac{Q}{q^2}I+\frac{B^2-Q}{q^2}\Pi_L
  \right].
$$
Indeed, conditioned on the reported outcome, $p$ is uniform on $L$. The lines of any other class through these $q$ points partition the whole point set, so their averaged line projection is $I/q$. The mean of $|e_p\rangle\langle e_p|$ is $\Pi_L/q$. If $v$ is the fixed unit column before gauging and $v_s=\sqrt q\,\overline{v(p)}v$, the mean of $v_s e_p^*$ is $P/\sqrt q$. Substituting these identities gives the formula. Its coefficient on the $P$ eigenspace is
$$
 b_s=\frac{(c_s+B/q)^2}{H},
$$
independent of $a$. The other two eigenspaces have nonnegative coefficients. The parent saturates $w\cdot b=\lambda_{\max}(K(w))$, since every point and outcome tuple in it uses a top eigenstate. This also handles zero entries of $w$.

The feasible region of generalized visibilities is compact, convex, and closed under decreasing nonnegative coordinates. Compactness follows by projecting the finite-dimensional compact set of positive normalized parents with the linear marginal inequalities. Such a region is determined within the nonnegative cube by its nonnegative support directions. In fact replacing a separating vector by its positive part preserves the region's support value by downward closure, and cannot decrease the separating point's score. The attained support values therefore prove the asserted region. For equal weights, the top eigenvector is constant and every $b_s$ equals $\eta_*$. Equal weights also give the matching upper bound.

The usual generalized-noise inequality has the same form for arbitrary measurement tuples. Its exact saturation here uses the concurrency and averaging identities. The net tuples with at least three settings can have outcome-dependent selected-sum spectra. In the real order-two example, choose three nonconcurrent lines. Using one minus sign at one vertex of their intersection triangle gives negative cycle product, and all-positive columns give positive cycle product. Their selected Gram determinants differ. Outcome-independent spectra of higher-order unbiased tuples therefore cannot supply this result directly. [Designolle–Farkas–Kaniewski's noise framework](https://arxiv.org/abs/1906.00448), [Designolle–Farkas on higher-order unbiasedness](https://arxiv.org/abs/2609.20728)

## 2. The same sharp threshold with jointly measurable noise

**Theorem 2.** For every net in Theorem 1, the exact uniform visibility remains $\eta_*$ when the noise measurement tuple itself must have a joint parent. This holds for every subset of at least two classes.

Let $r=k-1$, $\lambda=1+r/q$, and $L,\Pi_L,P$ have the meanings above for a fixed outcome. The concurrent top parent with $c_s=1$ has marginal
$$
 M=\frac{(1+2r/q)P+(r/q^2)I+(r(r-1)/q^2)\Pi_L}{k\lambda}.
$$
Its eigenvalue on $P$ is $\eta_*=\lambda/k$. Subtracting $\eta_*P$ leaves a positive operator constant on $\Pi_L-P$ and on $I-\Pi_L$, with coefficients in ratio $r:1$. Dividing by $1-\eta_*$ produces the unique trace-one operator with zero eigenvalue on $P$ and this ratio. We construct parents for two compatible noise tuples whose mixture has exactly that marginal.

For the first tuple use the same concurrent point and vector choices as above. Put $W=\sum_sv_s$ and choose the normalized state along the vector
$$
 z=e_p-\frac{W}{\sqrt q\,\lambda}.
$$
Since $\langle v_t,e_p\rangle=1/\sqrt q$ and $\langle v_t,W\rangle=\lambda$ for every $t$, $z$ is orthogonal to all selected vectors. Its squared norm is $f=1-k/(q\lambda)=(q-1)/(q\lambda)>0$. The unconditional average of $zz^*$ is $fI/q^2$, by the unconditional identities proved above and $\mathbb E[e_pW^*]=kI/(\sqrt q\,q^2)$. Thus $q^{-k}zz^*/f$ defines a parent. Orthonormality and flatness give
$$
 \mathbb E[e_pW^*\mid a,s]=
       \frac{P}{\sqrt q}+\frac{r\Pi_L}{q\sqrt q}.
$$
Expanding the conditional mean of $zz^*/f$ using this identity and the formula for $M$ gives the noise marginal
$$
 K_{a|s}=\frac{\Pi_L-P}{\lambda(q-1)}
           +\frac{r(I-\Pi_L)}{q^2\lambda(q-1)}.
$$

For a second parent choose $p$ uniformly, prepare its coordinate state, and independently report in each setting a uniformly random line from the $q-1$ lines avoiding $p$ and a uniformly random label on that line. After scaling the ensemble by $q^2$, the parent sums to $I$. Its outcome marginal is $O_{a|s}=(I-\Pi_L)/(q(q-1))$. The tuple
$$
 N=\frac{r}{q}K+\left(1-\frac rq\right)O
$$
has a joint parent by convexity. Its eigenvalues on $\Pi_L-P$ and $I-\Pi_L$ have ratio $r:1$, its trace is one, and it vanishes on $P$. So $M=\eta_*P+(1-\eta_*)N$ as exact effect identities. Smaller uniform visibilities follow by convexly interpolating $M$ with $N$ and retaining the same compatible noise $N$. Generalized-noise feasibility contains every compatible-noise feasible point, so Theorem 1 gives the matching upper bound. This transfers MathProof's top and bottom spectral-parent construction to outcome-dependent selected-sum spectra. [MathProof compatible-noise proof](https://github.com/Dugongue/MathProofs/blob/main/DesignolleExtensions/CompatibleNoiseAndScores.md)

## 3. Stable operator tomography from selected sums

**Theorem 3.** Suppose a real mutually unbiased pair has dimension $d\ge2$. Restrict controls to diagonal phase masks with entries in $\{1,i\}$ in the first basis, together with spectral measurements of $P_a+Q_b$ for selected pairs of its two rank-one projectors. There are $O(\log d)$ masks giving exact tomography of every density matrix. The associated linear observation map, in the normalization below, has squared singular values in $[1/8,1]$. Every injective scheme using these controls requires at least $\lceil\log_2d\rceil$ binary masks. The theorem applies to every real net pair from the pinned record.

Put the first basis in coordinate form and let $U$ be the real orthogonal matrix of the second one. Multiply a state by one known diagonal phase conjugation, obtaining $\rho'$. Measuring the spectral distribution of $S_{ab}=P_a+Q_b$ gives the statistic
$$
 f_{ab}(\rho')=\tfrac12\operatorname{Tr}\bigl[\rho'(S_{ab}^2-S_{ab})\bigr]
      =U_{ab}\sum_cU_{cb}\operatorname{Re}\rho'_{ac}.
$$
The first identity uses the same spectral distribution for both moments. The second expands $P_aQ_b+Q_bP_a$. Since $d\,U_{ab}^2=1$ and $U$ is orthogonal, multiplying the statistics by $\sqrt d$ gives the energy identity
$$
 \sum_{a,b}d\,|f_{ab}(\rho')|^2=\|\operatorname{Re}\rho'\|_{\mathrm{HS}}^2.
$$

Choose $d$ words in $\{0,1\}^m$ with pairwise Hamming distances in $[m/4,3m/4]$. Taking $m=\lceil32\log(2d)\rceil$ suffices. For a random word, the proportion of words outside the required distance interval from a fixed word is at most $2e^{-m/8}$ by the binomial tail bound. At any greedy step fewer than $d$ such forbidden sets cannot cover the cube. This also gives a deterministic finite construction by taking the first allowable word at each step. For each bit position, use the diagonal phases $1,i$ assigned by that bit, and include the identity control.

The diagonal entries are measured in every mask. For an off-diagonal pair, equal bits reveal its real part, and unequal bits reveal its imaginary part up to a sign. Let $\mathcal T(\rho)$ be the complete array of the statistics $\sqrt d f_{ab}$ divided by $\sqrt{m+1}$. Each of the two squared real coordinates of an off-diagonal entry contributes in at least $m/4$ of the masks and at most all $m+1$ of the controls. With the diagonal and both off-diagonal copies counted in the Hilbert–Schmidt norm, the energy identity gives
$$
        \tfrac18\|\rho\|_{\mathrm{HS}}^2
        \le \|\mathcal T(\rho)\|_2^2
        \le \|\rho\|_{\mathrm{HS}}^2
$$
for every Hermitian matrix $\rho$. Linear least squares thus has inverse norm at most $\sqrt 8$ in the normalized observations. The claim is a statement about this normalized frame and spectral expectation data. Sample errors depend on the number of observed pair distributions and their estimation accuracy.

For optimal order, if $m$ binary masks give fewer than $d$ distinct words, there is a pair of coordinates with equal phases in every mask. The purely imaginary off-diagonal Hermitian unit in those two positions has zero real part after every mask. Every $S_{ab}$ is real symmetric, so even its full spectral distributions agree on the two sufficiently small opposite perturbations of $I/d$ in that direction. Therefore an injective scheme requires $2^m\ge d$. This provides an explicit exact block-tomography interface whenever MathProof's quantum Markov recovery is given an output block carrying this measurement pair. The recovery theorem's own finite-length and physical-model hypotheses continue to apply. [MathProof physical recovery theorem](https://github.com/Dugongue/MathProofs/blob/main/InvariantConjectures/Quantum.md)

## 4. Exact setting-dependent white noise for affine-plane Walsh bases

**Theorem 4.** Take any $k\ge2$ parallel classes of $\mathbb F_q^2$ with $q=2^m$, $m\ge1$, and use the real additive-character basis on every line. Its columns have coordinates $q^{-1/2}(-1)^{\operatorname{Tr}(\alpha x)}$ for $\alpha\in\mathbb F_q$, with $x$ the field coordinate on the line. The full white-noise region is
$$
 \left\{t\in[0,1]^k:
       \sum_s w_s\bigl[t_s+(1-t_s)/q^2\bigr]\le\lambda_{\max}(K(w))
                       \quad\text{for every } w\ge0\right\}.
$$
The marginals here are exactly $t_sP_{a|s}+(1-t_s)I/q^2$. The same region applies to depolarizing noise, since every effect has trace one. In particular the uniform threshold is
$$
 t_*=\frac{(1+(k-1)/q)/k-1/q^2}{1-1/q^2}.
$$
For the full family this is $5/9$ at $q=2$ and $9/25$ at $q=4$.

The spectral inequality from Theorem 1 gives the upper bounds because a white-noise marginal has eigenvalue $t_s+(1-t_s)/q^2$ on its selected rank-one projector. We construct a second top-eigenstate parent for the same nonnegative weights $w$, using the same nonnegative coefficients $c_s$ and squared norm $H$ as in Theorem 1.

For each finite slope $s$ choose template line $y=sx+s^2$, and choose $x=0$ for the vertical class if present. Distinct finite template lines meet at abscissa $s+s'$, so no three finite ones meet. The vertical line meets them at distinct ordinates $s^2$ and never meets their pairwise intersections. Keep only the chosen parallel classes. Randomize the configuration by a uniform translation and a uniform nonzero scalar dilation of the plane. Independently choose $u,v,e$ uniformly in the field and multiply coordinates by
$$
 \chi(x,y)=(-1)^{\operatorname{Tr}(u x+v y+exy)}.
$$
Restricting $\chi$ to a line gives a character column up to an overall sign. For $y=sx+b$ the label is $u+sv+eb+(es)^{q/2}$, using $\operatorname{Tr}(esx^2)=\operatorname{Tr}((es)^{q/2}x)$. For $x=b$ it is $v+eb$. Report the translated line and its character label in each setting.

Write $g(p)=\sum_s c_s1_{L_s}(p)$ for the summed coefficient at coordinate $p$ after the affine transform. The selected signed vectors have pairwise overlap $1/q$, because the two factors at each line intersection have the same sign. Therefore the vector with entries $\chi(p)g(p)/\sqrt q$ is the weighted top eigenvector and has squared norm $H$. The unconditional average of its normalized density is $I/q^2$. Averaging $u,v$ kills distinct-coordinate entries, and uniform translation makes the diagonal constant. Scaling the ensemble by $q^2$ gives a parent.

Condition on one line $L$ and its reported label in setting $s$. Each such outcome has probability $1/q^2$, so its parent marginal is the conditional mean of the normalized density. The conditional affine randomization acts on $L$ by all transformations $x\mapsto ax+b$ with $a\ne0$ uniformly. These act transitively on points and on ordered pairs of distinct points. They also act transitively on the coordinates outside $L$ through the corresponding plane transformations preserving $L$. The conditional phase distribution is independent of the geometric configuration since specifying the character label on the fixed $L$ merely fixes one linear-coordinate parameter in terms of the other two.

For finite $L=\{y=sx+b\}$ the fixed label determines $u$ from $v,e$. Averaging $v$ kills off-diagonal entries between different parallel lines, by the nonzero difference between their offsets. For two distinct coordinates $x,x'$ on an outside parallel line of offset $b'$, averaging $e$ kills the off-diagonal entry through the term $e(b'-b)(x-x')$. For fixed vertical $L=\{x=b\}$, the free $u$ kills entries between different parallel lines and the free $e$ kills distinct-coordinate entries on each outside line. On $L$ the phase differences are those of its reported character, so the marginal is in the span of $P,\Pi_L,I$. The diagonal entries outside $L$ are constant by the geometric randomization.

On $L$ the other chosen lines meet it at distinct points. The multiset of $g$-values on $L$ consists of $c_s+c_j$ for $j\ne s$ and $q-k+1$ further copies of $c_s$. Put $B=\sum_{j\ne s}c_j$ and $Q=\sum_{j\ne s}c_j^2$. At a fixed point the conditional second moment is
$$
 c_s^2+2c_s B/q+Q/q.
$$
At two distinct points the conditional product moment is
$$
 c_s^2+2c_s B/q+(B^2-Q)/(q(q-1)).
$$
The first identity uses uniform permutation of the positions of the intersections. For the second, uniform ordered pairs give total cross product $B^2-Q$ from distinct intersections. No permutation assumption beyond pair transitivity is needed. The resulting eigenvalue on $\Pi_L-P$ is their difference divided by $qH$, namely
$$
 \alpha_{\mathrm{template}}=\frac{qQ-B^2}{q^2(q-1)H}.
$$
The eigenvalue on $P$ is $b_s=(c_s+B/q)^2/H$ because the signed line-basis projection of the constructed state has that exact squared magnitude on each chosen outcome.

The concurrent parent has the same eigenvalue $b_s$ on $P$, with eigenvalue $\alpha_{\mathrm{concurrent}}=B^2/(q^2H)$ on $\Pi_L-P$. Mix the two parents with weight $2/(q+1)$ on the concurrent parent and the remaining weight on the template parent. The resulting eigenvalue on $\Pi_L-P$ is
$$
 \alpha=\frac{qQ+B^2}{q^2(q+1)H}=\frac{1-b_s}{q^2-1}.
$$
The last identity expands $H-(c_s+B/q)^2$. Trace one and the scalar action on $I-\Pi_L$ then give the same eigenvalue on that subspace. The resulting marginal is $b_sP+(1-b_s)(I-P)/(q^2-1)$. Also $b_s\ge1/q^2$, since $B^2\ge Q$ and all $c_s\ge0$. More explicitly,
$$
 q^2(c_s+B/q)^2-H
   =(q^2-1)c_s^2+2(q-1/q)c_sB+(1-1/q)(B^2-Q)\ge0.
$$
Thus the marginal has nonnegative white-noise visibility $(b_s-1/q^2)/(1-1/q^2)$, and this vector attains the support in direction $w$. The exact white-noise region is compact, convex and downward closed by independent uniform randomization in each setting. As in Theorem 1, the attained nonnegative supports determine the whole region.

This gives a sharp white-noise family for the sparse affine-plane bases, where even the unweighted selected-sum spectra can depend on the selected outcomes. Earlier white-noise formulas include complete sets of $d+1$ bases and other MUB families. [Designolle et al., MUB noise robustness](https://arxiv.org/abs/1805.09609)

**Compatible-noise corollary.** For these affine-plane character bases, the entire setting-dependent jointly measurable noise region equals the generalized-noise region of Theorem 1.

First, the complementary tuple $N^0_{a|s}=(I-P_{a|s})/(q^2-1)$ has a joint parent. To obtain it, mix the $K,O$ parents of Theorem 2 with weight $\lambda/(q+1)$ on $K$, where $\lambda=1+(k-1)/q$. The eigenvalue on $\Pi_L-P$ is then $1/(q^2-1)$, and trace one makes the eigenvalue on $I-\Pi_L$ equal to it. Both parents have zero eigenvalue on the selected $P$.

Write $a_0=1/q^2$. Every generalized-feasible $\eta$ is dominated coordinatewise by a vector $b$ of white-parent scores with $b_s\ge a_0$. Indeed, the downward closure of the closed convex hull of the constructed support vectors $b(w)$ has exactly the same nonnegative supports as the generalized region, so the two coincide. Taking limits of finite convex mixtures of white parents is allowed by compactness. Put $\eta'_s=\max(\eta_s,a_0)$. Independently randomize the reported outcomes of a white parent with score $b$ to obtain a white parent $M$ of score $\eta'$. For $\eta_s\ge a_0$ this gives $M_{a|s}=\eta_sP_{a|s}+(1-\eta_s)N^0_{a|s}$.

For $\eta_s<a_0$, the new marginal is $I/q^2$. In that setting postprocess the complementary noise marginal towards uniform noise, using weight $(q^2-1)\eta_s/(1-\eta_s)$ on $N^0$ and the remaining weight on $I/q^2$. This weight lies in $[0,1]$, and the resulting noise marginal $N$ satisfies $I/q^2=\eta_sP_{a|s}+(1-\eta_s)N_{a|s}$. Keep $N^0$ in the other settings. Independent classical randomization of the complementary parent gives a joint parent for all of these noise marginals. Thus the exact effect identities hold simultaneously for the original $\eta$ with compatible noise.

## Verification and scope

The universal statements above are written proofs. The companion Python replay uses exact arithmetic for the order-two and order-four affine planes, independent coefficient choices, and the real tomography energy identities. It checks finite instances of the generalized, compatible-noise and white-noise parent formulas and of the tomography construction. The primary references establish the net and MUB construction, earlier spectral upper bounds, robustness for other MUB families, and the local all-order comparison. In particular, the equal-weight MUB-pair robustness values in Theorems 1 and 2 recover established formulas. [Designolle–Farkas–Kaniewski, §III.7](https://arxiv.org/html/1906.00448#S3.SS7)

Replay with Python 3.10 or later.

    python -B verify_affine_measurements.py
