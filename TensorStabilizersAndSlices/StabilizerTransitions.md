# Stabilizer moments of finite-field tensors at and beyond the transition

*Research note with informal proofs*

For independent base changes in any fixed number of labeled modes at least three, we determine the transition of every nonnegative real stabilizer moment, including its profile in the critical window. Removing zero exposes a second transition driven by rank-one tensors. Well below the transition, the first correction comes from a single deficient flattening. We give consequences for complete isomorphism listing under changes of distribution.

## 1. Statements

Fix a prime power $q$ and order $d\ge3$. Let $X=(\mathbb F_q^n)^{\otimes d}$ and $G=\mathrm{GL}_n(q)^d$. The kernel $K$ consists of scalar tuples of product one. Indeed fixing every pure tensor forces each map to preserve every line. Write $S=|G_x|/|K|$, $M(b)=\mathbb E S^b$ for uniform $x$, and $M_+(b)$ for the conditional moment given $x\ne0$. Put

$$
 P_j=\prod_{i=1}^j(1-q^{-i}),\qquad
 H=n^{d-1},\quad B=n^{d-2}/d .
$$

The following quantities are the probabilities and normalized stabilizer sizes of the zero and nonzero rank-one strata, respectively.

$$
 p_0=q^{-n^d},\quad s_0=q^{dn^2}P_n^d/(q-1)^{d-1},
$$
$$
 p_1=q^{-n^d}(q^n-1)^d/(q-1)^{d-1},\quad
 s_1=q^{dn(n-1)}P_{n-1}^d .
$$

The rank-one elements form a single orbit. Each has $(q-1)^{d-1}$ expressions as a product of nonzero vectors, which proves the formulas by orbit-stabilizer.

**Theorem 1.** There is $c>0$ depending only on $q,d$ such that uniformly for all real $b\ge0$,

$$
 M(b)=(1+p_0s_0^b)(1+O(q^{-cH})),\qquad
 M_+(b)=\left(1+\frac{p_1}{1-p_0}s_1^b\right)(1+O(q^{-cH})).
$$

In either law write $p,s$ for the displayed probability coefficient and stabilizer size. The center is $b_*=\log_q(1/p)/\log_q s$. At $b=b_*+u/\log_q s$ for fixed real $u$ the moment tends to $1+q^u$. Under weighting by $S^b$, the distinguished stratum then has probability tending to $q^u/(1+q^u)$. The centers are $B+O(n^{d-4})$ and $B+n^{d-3}/d+O(n^{d-4})$, respectively. In particular for three modes they are $n/3+O(1/n)$ and $(n+1)/3+O(1/n)$. These expansions use $P_j$ bounded away from zero for fixed $q$.

**Theorem 2.** Set $p_D=d(q^n-1)q^{-H}/(q-1)$ and $s_D=q^n(1-q^{-1})$. Then

$$
 \Pr(S>1)=p_D+O(q^{-2H+O(n^{d-2})}).
$$

Uniformly for $1\le b\le B$ we have

$$
 M(b)=1+p_0(s_0^b-1)+p_D(s_D^b-1)
       +O(q^{-(1+c)H+bn})
$$

for some $c>0$. Here $p_D$ counts hyperplanes with multiplicity. The factor $s_D$ explains why the excess mean stabilizer is much larger than the excess symmetry probability. Multiplying $M(1)$ by $q^{n^d}|K|/|G|$ gives the orbit count.

For context, [Bläser, Li, Qiao and Rogovskyy, Theorem 2.1](https://arxiv.org/pdf/2503.07299#page=6) study a related action with a shared change of basis on two factors. [Su and Xia, Lemma 3.3](https://arxiv.org/pdf/2610.11092#page=11) give a general fixed-space method for stabilizer moments. Here the independence of all factors makes it possible to count stabilizers by forgetting one coordinate on the support.

## 2. Supports and fixed spaces

For a nonzero tensor let $U_i$ be the image in mode $i$ obtained by contracting all other modes. Write $m_i=\dim U_i$, $h=\sum_i(n-m_i)$. In adapted bases the tensor lies in $\bigotimes U_i$ and is concise there, meaning that every mode image is full. Each stabilizer preserves all these subspaces. If $S'$ denotes the normalized stabilizer in the smaller format, then

$$
 S=q^{nh}\left(\prod_i P_{n-m_i}\right) S'.
$$

Indeed a prescribed invertible restriction has $q^{m_i(n-m_i)}|\mathrm{GL}_{n-m_i}(q)|$ extensions. We take $P_0=1$. On the concise tensor a stabilizing tuple is uniquely determined by any $d-1$ components. The ratio of two extensions acts trivially on all contractions in the remaining mode.

For a matrix $g_i$ on $U_i$ let $c_i$ be the dimension of its matrix centralizer and put $r_i=m_i-\max_\lambda\dim\ker(g_i-\lambda I)$. Put $z_i=1-c_i/m_i^2$. Then

$$
 z_i\ge r_i/m_i,\qquad
 \operatorname{codim}\operatorname{Fix}(\bigotimes_i g_i)
 \ge \left(\prod_i m_i\right)\frac{\sum_i z_i}{d}.
$$

To see this, over the algebraic closure let $u_i(\lambda,j)$ count Jordan blocks of size at least $j$ at eigenvalue $\lambda$. Intertwiners between two blocks have dimension zero at unequal eigenvalues and the smaller block size otherwise, by the image of a cyclic generator. Hence $c_i=\sum u_i^2\le(m_i-r_i)m_i$. Triangularize all factors except a pair $i,j$. On each diagonal block the fixed-space equation is an intertwiner equation between $g_i$ and a scalar multiple of $g_j^{-\mathsf T}$. Its nullity is at most $\sqrt{c_i c_j}$ by Cauchy–Schwarz on the block counts. Inverse transpose relabels eigenvalues and preserves sizes. Solving successively, the full fixed fraction in dimension is at most $\sqrt{(1-z_i)(1-z_j)}\le 1-(z_i+z_j)/2$. Average over pairs. Scalar extension preserves rank.

For a single factor of size $m$, the number of matrices with a given centralizer dimension $c$ is at most $q^{m^2-c+3m}$. Rational canonical form has at most $2^mq^m$ choices by listing degrees and monic polynomials. The centralizer contains at least $q^{c-m}$ units. Restrict determinant to the centralizer and reduce modulo each coordinate relation $x^q=x$. The reduced polynomial has degree at most $m$ and is nonzero at the identity. A nonzero reduced polynomial of degree at most $e$ in $c$ variables has at least $q^{c-e}$ nonzero evaluations by induction on the leading coefficient in the last variable, using $q-j\ge q^{1-j}$ for last degree $j$. The class size bound follows.

## 3. The bulk estimate

Put $x_i=m_i/n$, $v=\prod_i x_i$, and let $L$ be the maximum of $\sum z_i$ over the concise stabilizer. Set

$$
 A=\sum_i(x_i-v)+vL.
$$

There are polynomially many choices of the ranks and $L$, since all centralizer dimensions are integers and $d$ is fixed. The probability of a stratum is at most

$$
 q^{-n^d(1-v+vL/d)+O(n^2)} .
$$

Indeed choose supports and one maximizing tuple at cost $q^{O(n^2)}$, then count fixed tensors on those supports.

Every stabilizing tuple, including ones that do not maximize $L$, satisfies

$$
 \sum_i x_i^2 z_i\le vL+\sum_i(x_i-v)=A
$$

since $0\le z_i\le1$ and $v\le x_i$. Drop a component with largest $m_i^2 z_i$. Sum over the possible dropped indices and centralizer dimensions. By injectivity of the remaining projection and the single-factor count,

$$
 \log_q S\le n^2\left(d-\sum_i x_i+\frac{d-1}{d} A\right)+O(n).
$$

Multiplying the probability bound by this size bound raised to $B$ leaves an exponent at most $-n^d A/d^2+O(n^{d-1})$. For every $0\le b\le B+2n^{d-3}/d$ the same bound with a changed constant holds, since $S\le q^{dn^2}$. Thus for a sufficiently large fixed $C$ the strata $A>C/n$ together contribute at most $q^{-(2d+10)H}$ throughout that range.

For $A\le C/n$ there are only two regimes. If some $x_i<1/2$, then $x_j-v\ge x_j/2$ for $j\ne i$, so all $m_j$ are bounded, including the smallest. Otherwise $x_j-v\ge (1-x_i)/2$ for $j\ne i$ and $v\ge2^{-d}$. Hence $h=O(1)$ and the maximum $t$ of $\sum r_i$ over concise stabilizers is $O(1)$ by §2. All constants below may depend on this fixed cutoff.

## 4. Near full support

If $t=0$ the concise stabilizer is precisely the scalar kernel. The case $t=1$ is impossible by concision. For $t>0$ the largest eigenspaces $E_i$ have rational eigenvalues $\lambda_i$ by uniqueness and Frobenius. A tuple attaining $t$ costs at least $tH-O(n^{d-2})$ independent equations on the support. For product of eigenvalues different from one, use the entire tensor product of the $E_i$. Otherwise the image of $\bigotimes g_i-I$ contains each product with $\mathrm{im}(g_i-\lambda_i I)$ in position $i$ and $E_j$ elsewhere. Each has dimension $r_i H+O(n^{d-2})$. They are coordinate subspaces in bases adapted to the two subspaces in each factor, and pair intersections have dimension $O(n^{d-2})$.

For fixed defects, factoring differences from scalars costs at most $q^{2nt+O(1)}$ choices. Supports cost $q^{O(n)}$ by listing annihilator bases. Since $n^d-\prod m_i=hH+O(n^{d-2})$, the probability is at most

$$
 q^{-(h+t)H+O(n^{d-2})}.
$$

Dropping the largest defect in every stabilizing tuple and counting the remaining matrices gives

$$
 \log_q S\le nh+2nt(d-1)/d+O(1).
$$

At $b=B+O(n^{d-3})$ the net loss in units of $H$ is at least

$$
 h(1-1/d)+t(1-2(d-1)/d^2)-O(1/n).
$$

For $h+t\ge2$ this exceeds one by a fixed margin, since $t=1$ is impossible and $d\ge3$. For smaller $b$ the bound only improves.

When $h=1,t=0$ the support formula gives exactly $s_D$. Each of the $d(q^n-1)/(q-1)$ mode hyperplanes costs $H$ equations. Two distinct conditions cost at least $2H-n^{d-2}$ equations, by intersecting product spaces. Subtracting multiply deficient cases and cases with extra concise symmetry gives probability $p_D+O(q^{-2H+O(n^{d-2})})$ using the bulk and bounded-support estimates as well. For $h=t=0$ we have $S=1$.

## 5. Small supports and the two transitions

For bounded $m_i$ put $s=\sum_i m_i$. The probability is at most $q^{-n^d+O(n)}$ by choosing support bases and the core. The stabilizer has logarithm at most $dn^2-ns+O(1)$. For $b\le B$ the contribution is thus at most $q^{-sH/d+O(n^{d-2})}$. For $s=d$ this is the rank-one orbit, and for $s>d$ there is an extra fixed margin. To see the stronger error in Theorem 2 for $s=d$, subtract $bn$ from the exponent before maximizing over $b\le B$. The maximum occurs at $B$ and is at most $-(1+1/d)H+O(n^{d-2})$. Together with §4 this proves Theorem 2, including the probability assertion by taking unweighted counts.

Up to the second center $b_1=\log_q((1-p_0)/p_1)/\log_q s_1$, the contribution of bounded supports with $s>d$ is at most $q^{-(s-d)H/d+O(n^{d-2})}$ by substitution. The center lies below the upper endpoint in §3 for sufficiently large $n$. The full-support estimates show that all nonzero exceptional strata other than rank one contribute $O(q^{-cH})$ throughout $[0,b_1]$.

For larger $b$, every nonzero tensor has $S\le s_1$ for sufficiently large $n$. In fact dropping the largest mode gives $\log_q S\le dn^2-ns+(d-1)\sum m_i^2/d\le dn^2-ns/d$. This suffices for $s>d^2$. Bounded $s>d$ follows from the sharper estimate above, and $s=d$ gives equality. Multiply the exceptional bound at $b_1$ by $s_1^{b-b_1}$. This proves the conditional formula. For the unconditional formula, up to $B$ all nonzero exceptions together cost $O(q^{-cH})$. Beyond $B$ multiply that bound by $s_0^{b-B}$ and use $p_0s_0^B=q^{-O(n^{d-2})}$. This proves Theorem 1.

## 6. Consequences for complete listing

Under weighting by $S^b$ the expected number of maps to an isomorphic target, also the maximum list size over all targets averaged in this law, is exactly $|K|M(b+1)/M(b)$. Theorem 1 gives

$$
 |K|\frac{1+p_0s_0^{b+1}}{1+p_0s_0^b}(1+O(q^{-cH})).
$$

The analogous formula uses the second center on nonzero inputs. Thus output cost begins to rise one full moment order before the sampling transition.

At $b=1$ this weighting is uniform over isomorphism classes by orbit-stabilizer. The formulas distinguish sampling a class uniformly from weighting a class by its size.

Here is an algorithmic version. Write $H_F(x)=\max_{x'\in Gx,y\in X}T_F(x',y)$ for any exact deterministic listing algorithm $F$ with write-only output. There exists an exact algorithm $J$ using polynomial additional workspace such that for all $b\ge0$,

$$
 \frac{\mathbb E[S^b H_J]}{M(b)}
 \le
 \frac{O(\mathbb E H_F)+q^{-\Omega(H)}
       +\operatorname{poly}(n)p_0s_0^{b+1}}{M(b)} .
$$

The field and order are fixed. This preserves the starting mean through $b=B-1$ since $p_0s_0^B$ is exponentially small in $n^{d-2}$. Put the zero test and all preliminary support scans inside the auxiliary procedure racing against $F$. At zero enumerate all invertible tuples if the target is zero, using a scan of all matrices and invertibility tests. On every input run $F$ and the auxiliary algorithm in parallel suppressing output and replay the first to finish. In a fixed multitape model this costs a constant times the smaller time. Charge $F$ on $S=1$. For $d\ge4$ the direct enumeration cost $q^{dn^2}\operatorname{poly}(n)$ on all other nonzero tensors is absorbed by the exceptional estimates through $B-1$.

For $d=3$ use the following auxiliary algorithm. View the source as a matrix pencil $M_x$ and the target as $N_y$, with equations $P M_x(u)=N_y(fu)Q$ for invertible $P,Q,f$. Fix $r=120$. For the first $r$ independent coordinate labels put

$$
 Z=|\{(P,Q): PM_x(e_i)=M_x(e_i)Q,\ 1\le i\le r\}|,
$$

including singular pairs. Then $\mathbb E Z^{24}=O_q(1)$. Expand into 24 pairs and let $a$ be the maximum eigenvalue defect among their 48 matrices. At most $(a+1)^{48}q^{48+96na}$ choices occur by rank factorization for $a<n/2$ and trivial counting otherwise. One attaining pair imposes at least $na$ conditions per independent slice, by triangularizing the other matrix and solving by columns or transposing. Summing with factor $q^{-rna}$ proves the bound.

Choose the ordered independent $r$ labels minimizing this space dimension by enumeration. The minimum is invariant under presentations and its cardinality is at most the originally sampled $Z$. Reject unequal pencil kernel dimensions and denote their common dimension by $\ell$. Enumerate images of the selected labels, solving the linear system on $P,Q$ for each choice. Skip any solution space of different dimension from the minimum, since an invertible pair identifies the two by left multiplication. For each retained invertible pair solve linearly for $f$ with these images, testing invertibility among at most $q^{n\ell}$ candidates. Each solution determines its image tuple uniquely. The algorithm uses polynomial workspace and its worst presentation cost $H_C$ satisfies

$$
 H_C\le q^{rn}Z q^{n\ell}\operatorname{poly}(n),\qquad
 \mathbb E H_C^{12}\le q^{O(n)}
$$

by Cauchy–Schwarz and $\Pr(\ell\ge j)\le q^{nj-n^2j}$ from a union bound on kernel vectors. Bounded dimensions can use brute force.

The bulk in §3 absorbs the pointwise cost $q^{3n^2+O(n)}$. For bounded nonzero supports of dimensions $O(1)$ use a faster competing procedure. Reduce to supports, enumerate all core maps and extend each by all invertible block extensions. Reject unequal ranks. For isomorphic inputs this costs $\operatorname{poly}(n) S$ up to a constant depending on the support bound, by the extension formula and $P_n$ bounded below. For other targets only polynomial work is needed. Thus the extra factor is paid by the moment at $b+1\le B$.

On the near-full exceptional strata apply Hölder with exponents $12,12/11$ to $H_C$ and the restricted weight. The loss coefficients in §4 become $1-12/(11d)$ and $1-24(d-1)/(11d^2)$, both positive at $d=3$. This absorbs $q^{O(n)}$ even when $h+t=1$. Finally for $b>B-1$ multiply the nonzero exceptional charge at $B-1$ by $s_0^{b-(B-1)}$, absorbing it into the displayed zero term as in §5. No tensor search hypothesis is required for the transfer itself.

**Nonzero sources.** With the input law conditioned on nonzero tensors the same bound holds with $M_+$, conditional expectations, $p_1/(1-p_0)$ and $s_1$ in place of their unconditional counterparts. To see this, use the bounded-support extension procedure also for $d\ge4$ on rank-one sources. Up to $b_1-1$ charge rank one separately by its list size. On the remaining nonzero exceptions use the same argument as above. The estimates in §§3–5 hold through $b_1$, and replacing $B$ by $b_1$ changes the two Hölder loss coefficients by only $O(1/n)$. For larger $b$ use $S\le s_1$ and the identity $p_1 s_1^{b_1}=1-p_0$. Thus the second transition also controls algorithmic overhead.

**Finite check.** In side dimension two over the binary field, direct enumeration gives 8 orbits for order three and 112 for order four. One verification is to enumerate the six invertible matrices in each factor, form each Kronecker product $g$ and sum $2^{\dim\ker(g-I)}$ over the tuples, dividing by $6^d$. The stabilizer sizes at zero and a nonzero rank-one tensor are respectively $(216,8)$ and $(1296,16)$ in the two orders. This checks the normalization independently of the asymptotic argument.
