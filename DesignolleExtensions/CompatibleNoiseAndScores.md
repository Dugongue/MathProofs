# Compatible noise and the full compatibility score body

For an algebraic $k$-fold unbiased measurement with $n$ outcomes, an exact spectral description is available for the whole convex set of compatibility scores, including scores below those of uniformly random noise. This gives an exact formula for the robustness with jointly measurable noise and an exact test for setting-dependent compatible noise. Designolle, Farkas and Kaniewski give the selected-sum ratio as an upper bound for general tuples, and prove tightness for rank-one MUB pairs and the three qubit MUBs. The theorem below proves tightness throughout the algebraic higher-order family. The new ingredient is the bottom-eigenspace parent and its arbitrary signed-weight extension. [Unified framework, §III.7, Appendix E.3, and Appendix E.4](https://arxiv.org/html/1906.00448#A5.SS3)

Throughout, $k,n\ge2$, the finite-dimensional Hilbert space has dimension $d=nr>0$, and $P=(P_{a|i})$ is an algebraic $k$-fold unbiased measurement in the sense of Designolle and Farkas. For $s\in[0,1]^k$, define $A(s)$ by
$$
A_{a|i}(s)=s_iP_{a|i}+(1-s_i)\frac{I-P_{a|i}}{n-1}.
$$
The coordinate $s_i$ is the probability of returning outcome $a$ on a state supported in $P_{a|i}$ when the input measurement is $A(s)$. The formula includes white-noise visibilities in $[0,1]$, the complementary measurements, and intermediate negative white-noise visibilities.

For any measurement tuple $M$ of the same sizes, define its score $b(M)$ by
$$
b_i(M)=\frac1d\sum_a\operatorname{Tr}(P_{a|i}M_{a|i}).
$$
Each score lies in $[0,1]$ and $b(A(s))=s$. Denote by $\mathcal K$ the set of $b(M)$ over jointly measurable $M$, meaning those with a common parent.

## Exact signed support and isotropic representatives

For real $w\in\mathbb R^k$, define the monic degree-$n$ polynomial
$$
\mu(w;z)=\left(\prod_{i=1}^k(1-(w_i/n)\partial_z)\right)z^n
$$
and write $h(w)$ for its largest root. Then
$$
\mathcal K=\{s\in\mathbb R^k \mid w\cdot s\le h(w)\ \text{for every real }w\}
=\{s\in[0,1]^k \mid A(s)\text{ is jointly measurable}\}.
\tag{1}
$$
In particular all compatible score vectors can be realized by parents whose marginals are exactly $A(s)$. This extends the nonnegative spectral witness to genuinely signed directions.

To prove this, for each outcome string $j$ choose isometries $V_i\colon \mathbb C^r\to\operatorname{ran}P_{j_i|i}$, put $V=(V_i)_i$, and let $W=\operatorname{diag}(w_i I_r)$. The weighted selected sum is $S_j(w)=VWV^*$. Factor $S_j(w)=LR$ with $L=VW$ and $R=V^*$. The companion $B=RL=V^*VW$ has blocks $V_i^*V_lw_l$. The scalar Schur calculation (1)–(3) of the anisotropic theorem applies with these blocks. Indeed each simple cycle on support $T$ now carries the factor $\prod_{i\in T}w_i$ even when some weights are negative. Its unweighted cycle sum is $c_{|T|}I_r$ by algebraic unbiasedness. The same inductive Schur complement therefore gives
$$
\det(zI-B)=D_{[k]}(z;w)^r,\qquad
\det(zI-S_j(w))=\bigl(z^{n-k}D_{[k]}(z;w)\bigr)^r=\mu(w;z)^r.
$$
The last equality follows by expanding the differential-operator product, and any inverse powers of $z$ cancel. The determinant relation is valid for $LR,RL$ without a positivity assumption by Sylvester's determinant identity. This proves real-rootedness and outcome independence. The identity $(zI-LR)^{-1}=(I+L(zI-RL)^{-1}R)/z$ and the Schur path expansion give the same ambient resolvent (3), with factors $\prod_i w_i$ along each simple path, since the factor from $L$ supplies the first vertex.

Let $\Pi_j$ be the spectral projection of $S_j(w)$ for $h(w)$, with common rank $u$. This includes a zero or repeated top root. The residue at $h(w)$ of the exact rational resolvent is the projection because $S_j(w)$ is Hermitian. Each coefficient in the resolvent expansion is scalar and depends only on $w$ and the ordered list of distinct settings. Unconditional averaging and one-setting conditional averaging of the residue give respectively scalar multiples of $I$ and operators in the span of $I,P_{a|i}$. The term $I/z$ is constant in all outcomes and is included in the same averaging when taking the residue at zero.

It follows, as for the positive-weight parent, that $G_j=d\Pi_j/(n^k u)$ sums to $I$ and its marginals have the form $A(s)$. In particular $0\le s_i\le1$ by positivity. A trace of $S_j(w)\Pi_j=h(w)\Pi_j$ yields $w\cdot s=h(w)$. An arbitrary parent $H_j$ with score $s'$ satisfies
$$
w\cdot s'=d^{-1}\sum_j\operatorname{Tr}(S_j(w)H_j)\le h(w),
$$
for all real weights, since $S_j(w)\preceq h(w)I$. The set $\mathcal K$ and the set of scores of compatible $A(s)$ are compact and convex, as they are images of compact convex feasible parent sets with affine constraints. Since both attain this support function, equality of convex sets proves (1).

## Setting-dependent compatible noise and the uniform formula

For $t\in[0,1]^k$, call the vector compatible-noise feasible if there exist jointly measurable $N$ and $M$ satisfying $M_{a|i}=t_iP_{a|i}+(1-t_i)N_{a|i}$ for every $i,a$. An exact necessary-and-sufficient criterion is
$$
w\cdot t\le h(w)+h(-(1-t)\odot w)\qquad\text{for all real }w.
\tag{2}
$$
Indeed, necessity of $t\in\mathcal K-(1-t)\odot\mathcal K$ follows by applying the score map. Conversely, if that membership holds, choose $s,v\in\mathcal K$ with $s=t+(1-t)\odot v$. By (1), $M=A(s)$ and $N=A(v)$ are jointly measurable. These satisfy the exact effect identity, since the coefficient of $P_{a|i}$ is $t_i+(1-t_i)v_i$, and the coefficient of the complementary measurement is $(1-t_i)(1-v_i)$. The claimed test (2) is the support description of that compact convex Minkowski difference for fixed $t$.

Write $\lambda_+$ and $\lambda_-$ for the largest and smallest roots of $\mu_{k,n}(z)=(1-\partial_z/n)^kz^n$, including zero if present. The uniform compatible-noise visibility is exactly
$$
\eta^{\mathrm{jm}}(P)=\frac{\lambda_+-\lambda_-}{\,k-\lambda_-\,}.
\tag{3}
$$
For any compatible tuple the average score lies in $[\lambda_-/k,\lambda_+/k]$ by the two directions $w=\pm\mathbf 1$ in (1). When a uniform visibility $\eta$ is feasible, the average of $b(M)=\eta\mathbf 1+(1-\eta)b(N)$ is at least $\eta+(1-\eta)\lambda_-/k$ and at most $\lambda_+/k$. This yields the upper bound in (3). For equality, the uniform spectral coefficients are permutation-invariant, so the top parent for $w=\mathbf 1$ and top parent for $w=-\mathbf 1$ have constant scores $\lambda_+/k$ and $\lambda_-/k$, respectively. Their exact affine marginals provide $M,N$ attaining that upper bound. Equivalently the construction uses the top and bottom eigenspaces of $S_j(\mathbf 1)$. The denominator is positive, since the mean of the roots of $\mu_{k,n}$ is $k/n<k$.

The complementary tuple $A(0)$ is jointly measurable if and only if $k<n$. The paper's root description gives $\lambda_-=0$ exactly in that case, and a normalized kernel-projection parent realizes $A(0)$. If $\lambda_->0$, the score witness excludes $A(0)$. Thus jointly measurable and generalized robustness coincide for $k<n$, including the authors' four-outcome triple, and are strictly different for $k\ge n$. Here strictness follows from $\lambda_+<k$, as shown by the root-recursion inequality in the anisotropic stability proof. In the $n=2$ case formula (3) becomes $2/(1+\sqrt k)$.

These statements are exact mathematical proofs conditional only on algebraic unbiasedness. They have no Lean formalization in this package. The fixed-tuple all-order spectral parent used as a starting point was already available in MathProof; the signed score body, compatible-noise characterization, and uniform spectral ratio are the additions proved here.
