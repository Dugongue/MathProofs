# Two continuous paths of graph bounds meet at the minimum Holevo capacity

Let $G$ be a nonempty finite graph. Write $\vartheta_\alpha(G)$ for the Rényi number of Mghirbi and Douglas at Petz order $0\le\alpha\le2$, and $O_p(G)$ for Li's Hermitian bound at Schatten exponent $1\le p<\infty$. Use bits for the minimum Holevo capacity $C_{\min}$ and natural logarithms for estimates.

**Theorem.** The functions $\alpha\mapsto\vartheta_\alpha(G)$ and $p\mapsto O_p(G)$ are continuous throughout their domains, and
$$
 \lim_{p\to\infty} O_p(G)=\vartheta_1(G)=2^{C_{\min}(G)}.
$$
Uniformly over graphs on $n$ vertices as $s\downarrow0$,
$$
 0\le\log\frac{\vartheta_{1+s}(G)}{O_{1/s}(G)}
 \le O_n(s\log(1/s)),\qquad
 0\le\log\frac{\vartheta_{1+s}(G)}{\vartheta_{1-s}(G)}
 \le O_n(\sqrt{s}\log(1/s)).
$$

Consequently Li's trace-norm bound, the Lovász number, the exponentiated minimum Holevo capacity and the real no-signalling simulation cost $\Sigma(G)$ before integer rounding lie in one path component of the entanglement-assisted asymptotic spectrum, with the topology of pointwise convergence. This spectrum consists of normalized graph parameters additive for disjoint union, multiplicative for strong product and monotone for entanglement-assisted cohomomorphisms.

[Mghirbi and Douglas](https://arxiv.org/abs/2610.20775) prove the spectral properties in Theorem A and collect the endpoint identifications in equation (3). Their §3.3 leaves open general left continuity on $[1,2]$. [Li](https://arxiv.org/abs/2612.15316), Lemma 17, Proposition 18 and Theorem 19, proves a one-sided comparison, a lower limit at least $\vartheta_0(G)$, and left continuity in $p$. The distinction between that lower bound and the limit above is substantial. On the pentagon the limit is $5/2$ by the Mghirbi–Douglas pentagon theorem, whereas $\vartheta_0=\sqrt5$. On strong powers the ratio grows exponentially.

The proof uses simultaneous compressions as in the weighted code inequalities of *Prescribing finite zero-error gains with and without entanglement*. Changing an exponent or removing a sign spoils the forbidden zero entries. The key is to restore them at low cost uniformly in the dimension.

## 1. A common matrix formulation

All spaces are finite-dimensional complex Hilbert spaces of unrestricted dimension. Write $\|\cdot\|_q$ for Schatten norms with ordinary trace. Call distinct nonadjacent vertices forbidden pairs. Compatible states $\rho_i$ are trace-one positive matrices with orthogonal supports on forbidden pairs. The Rényi number is the infimum of $\max_i\exp D_\alpha(\rho_i\|\sigma)$ over compatible states and faithful states $\sigma$, with
$$
 D_\alpha(\rho\|\sigma)=
 \frac{\log\operatorname{Tr}(\rho^\alpha\sigma^{1-\alpha})}{\alpha-1}.
$$
At zero use the support projection in place of the zeroth power and at one take the relative entropy limit. These numbers are nondecreasing in $\alpha$ by log-convexity of the moment, a sum of exponentials in eigenbases. The minimum Holevo capacity is the infimum over compatible families of the maximum over probability vectors of the entropy of the average state minus the average entropy.

For $0<s\le1$ take a faithful state $\sigma$ and a self-adjoint unitary $J$ commuting with it. Set $S=J\sigma^s$. Take projections $Q_i$ satisfying $Q_i S Q_j=0$ on forbidden pairs, with positive weights
$$
 t_i=\operatorname{Tr}|Q_i S Q_i|^{1/s}.
$$
The infimum of $1/\min_i t_i$ is $O_{1/s}$ by Li's formula (22). A singular $S$ can be restricted to its support by projecting the ranges of $Q_i$ there and using the new range projections. Forbidden zeros persist and compression norms can only increase, since the old compressions factor through the new ones by contractions and their adjoints.

With $J=I$ the same infimum is $\vartheta_{1+s}$. Indeed write $U_i$ for an isometry onto the range of $Q_i$ and $A_i=U_i^*\sigma^s U_i$. The maps $\sigma^{s/2}U_i A_i^{-1/2}$ are isometries with orthogonal ranges on forbidden pairs, and the compression of $\sigma^{-s}$ in each is $A_i^{-1}$. All such orthogonal representations arise this way by taking inverse images under $\sigma^{s/2}$. The supported minimization formula of Mghirbi and Douglas, Proposition 3.1, gives least exponentiated divergence on that range equal to $1/\operatorname{Tr} A_i^{1/s}$. Thus $O_{1/s}\le\vartheta_{1+s}$. Both bounds lie in $[1,n]$ by compression and the uniform diagonal representation.

For matrices $Y_i$ with a common output space and possibly different input spaces put
$$
 v_i=\|Y_i^*JY_i\|_1,\qquad
 q_i=\|\sigma^{-s/2}Y_i\|_{2/(1-s)}^2.
$$
The norm at $s=1$ is the operator norm. If $Y_i^*JY_j=0$ on forbidden pairs, use $Q_i$ projecting onto the range of $\sigma^{-s/2}Y_i$. Schatten Hölder gives $v_i\le q_i t_i^s$. When all $v_i>0$, the corresponding graph bound is therefore at most
$$
 \max_i(q_i/v_i)^{1/s}. \tag{1}
$$
The same one-vertex argument gives $q_i\ge v_i$ without any pair conditions.

## 2. Repairing the cross terms

For arbitrary $Y_i$ put $M_{ij}=Y_i^*JY_j$ on forbidden pairs. There exist matrices $Z_i$ in a common extra output space with $Z_i^*Z_j=-M_{ij}$ on those pairs and
$$
 e_i=\|Z_i\|_2^2=\sum_{j\colon\, ij\ {\rm forbidden}}\|M_{ij}\|_1,\qquad
 E=\sum_i e_i .
$$
For each unordered pair use a separate summand. If $M_{ij}=U D V^*$ is a singular value decomposition, put $D^{1/2}U^*$ and $-D^{1/2}V^*$ there for $i,j$, and zero for all others.

Stack $Y_i,Z_i$ vertically and extend $J$ by the identity. The corrected $v_i'$ is at least $v_i-e_i$, and equals $v_i+e_i$ if $J=I$. With $B=\sum_i Z_iZ_i^*$ and any $c>0$ use the new state $(\sigma\oplus cB)/(1+cE)$, restricting the new summand to the support of $B$. Then
$$
 q_i'\le (1+cE)^s (q_i+c^{-s}e_i^{1-s}). \tag{2}
$$

An absent extra block contributes zero. Indeed $\|B^{-1/2}Z_i\|_\infty\le1$. For $s<1$, writing $Z_i=U D V^*$ in singular coordinates on its support, the operator inside the squared norm of $B^{-s/2}Z_i$ satisfies
$$
 D U^* B^{-s} U D \ \le\ D (U^* B^{-1} U)^s D
 \ \le\ D^{2(1-s)}
$$
by operator concavity and monotonicity of the power since $U^*B^{-1}U\le D^{-2}$. Taking the $1/(1-s)$ norm and using the triangle inequality for the two input Gram matrices gives (2), also at $s=1$.

In the positive case suppose $q_i\ge v_i\ge b>0$ and $E$ is small. Taking $c=1$ gives
$$
 \frac1s\log(q_i'/v_i')
 \le \frac1s\log(q_i/v_i)+
 E+\frac{e_i^{1-s}\log(1/e_i)}{b}. \tag{3}
$$
Indeed, apart from the normalization, the change of log ratio is at most $(e_i^{1-s}-e_i)/b$, and $1-e_i^s\le s\log(1/e_i)$. Use zero for the error at $e_i=0$. For $s\le1/2$ the last numerator is at most $E^{1-s}\log(1/E)$ when $E\le\exp(-2)$. All these estimates are independent of the matrix dimension.

## 3. Crossing Rényi order one

Take compatible states of radius $R=\max_i D_{1-s}(\rho_i\|\sigma)\le\log(2n)$, with $0<s\le1/2$. Write
$$
 F_i(t)=\operatorname{Tr}\rho_i^{1-t}\sigma^t,\qquad
 Y_i=\sigma^{s/2}\rho_i^{(1-s)/2},\qquad J=I .
$$
Then $q_i=1$ and $1\ge v_i=F_i(s)\ge e^{-sR}$. By log-convexity and $F_i(1)\le1$,
$$
 F_i(s/2)\ge F_i(s)^{(1-s/2)/(1-s)},\qquad
 \|Y_i-\rho_i^{1/2}\|_2^2=F_i(s)+1-2F_i(s/2)=O_n(s).
$$
Because the original square roots have zero cross terms on forbidden pairs and both families have Hilbert–Schmidt norm at most one per vertex, Schatten Hölder gives $E=O_n(\sqrt{s})$. By (1) and (3),
$$
 \log\vartheta_{1+s}\le R+O_n(\sqrt{s}\log(1/s)).
$$
Taking the infimum and using monotonicity gives the asserted two-sided control around one.

## 4. Removing a Hermitian sign

Take a signed witness from §1 with $t_i\ge1/(2n)$. Let $U_i$ have as columns orthonormal eigenvectors for the nonzero eigenvalues of $Q_i S Q_i$. Write
$$
 U_i^* S U_i=J_i\tau_i^s,
$$
where $J_i$ is the diagonal sign and $\tau_i$ positive diagonal of trace $t_i$. Set
$$
 X_i=\sigma^{s/2}U_i \tau_i^{(1-s)/2}.
$$
Thus $X_i^*JX_i=J_i\tau_i$ and $X_i^*J X_j=0$ on forbidden pairs. By Hölder $\|X_i\|_2^2\le t_i^{1-s}$.

Write $\Pi_\pm$ and $P_{i,\pm}$ for the two sign projections of $J$ and $J_i$. Keep just the matching signs,
$$
 Y_i=\sum_{\epsilon=\pm}\Pi_\epsilon X_i P_{i,\epsilon},
 \qquad L_i=X_i-Y_i.
$$
The identity $\operatorname{Tr}(J_i X_i^*J X_i)=t_i$ gives
$$
 \|Y_i\|_2^2-\|L_i\|_2^2=t_i,\qquad
 \|L_i\|_2^2\le (t_i^{1-s}-t_i)/2=O_n(s).
$$

Now use $Y_i$ with the **positive** convention. We have $v_i\ge t_i$ and $q_i\le t_i^{1-s}$ because $\sum_\epsilon\Pi_\epsilon U_i P_{i,\epsilon}$ is a contraction. Moreover $Y_i^*Y_j=L_i^*L_j$ on forbidden pairs. Indeed both sides vanish between opposite input signs, and on each same-sign block equality is exactly the original signed zero. Thus $E=O_n(s)$ by Hölder. The main cost in (3) is at most $-\log t_i$. Applying (1) and then taking the infimum proves the claimed comparison with $O_{1/s}$ and hence the limit.

## 5. Continuity at every positive reciprocal exponent

We treat both $\Phi(s)=\log O_{1/s}$ and $\Phi(s)=\log\vartheta_{1+s}$, using the appropriate sign convention. Fix $0<a\le s<r\le1$, $\delta=r-s$, and take $X_i,U_i,\tau_i$ as in §4. We change the exponent while retaining good control of the input norm in (1).

In eigenbases for $\sigma,\tau_i$, with eigenvalues $u,v$ respectively, multiply each entry of $U_i$ by
$$
 \exp(-\delta|\log u-\log v|/2)
$$
to obtain $K_i$. This matrix is contractive. Indeed $e^{-b|x-y|}$ is the inner product of unit vectors $\sqrt{2b}\,e^{-b(x-t)}1_{t\le x}$ and $\sqrt{2b}\,e^{-b(y-t)}1_{t\le y}$ in $L^2(\mathbb R,dt)$ for $b>0$. Tensor $U_i$ with the identity and compress between the two isometries attaching the corresponding vectors to basis elements.

Set
$$
 Y_i=\sigma^{r/2}K_i\tau_i^{(1-r)/2}.
$$
At exponent $r$ we have $q_i\le t_i^{1-r}$. Relative to $X_i$, each entry of $Y_i$ is unchanged when $u\ge v$, and otherwise acquires the factor $(u/v)^\delta$. Consequently
$$
 \|Y_i-X_i\|_2^2
 \le t_i\sup_{0<x<1} x^s(1-x^\delta)^2
 \le t_i\left(\frac{2\delta}{e s}\right)^2 .
$$
Here we summed squared entries columnwise, using $u^s v^{1-s}=v(u/v)^s$, and used $1-x^\delta\le\delta\log(1/x)$.

Both families have Hilbert–Schmidt norm at most one per vertex, so $v_i\ge t_i-O_a(\delta)$ and $E=O_{n,a}(\delta)$. When $E>0$ take $c=E^{-1/2}$ in (2), now at exponent $r$. Then $c^{-r}e_i^{1-r}\le E^{1-r/2}\le\sqrt E$ for $E\le1$. If $E=0$ no correction is needed. It follows that
$$
 q_i'\le t_i^{1-r}+O_{n,a}(\sqrt\delta),\qquad
 v_i'\ge t_i-O_{n,a}(\delta).
$$
Since $t_i\ge1/(2n)$ and $r\ge a$, applying (1) and passing to the infimum gives
$$
 \Phi(r)\le\Phi(s)+O_{n,a}(\sqrt{r-s}).
$$
The reverse control follows from monotonicity for the positive case and $\Phi(s)\le(r/s)\Phi(r)$ by Li's Lemma 17 for the signed case. This proves continuity up to $r=1$ in both cases.

For completeness, on Rényi orders below one, fix $0<\beta<\alpha<1$. For any compatible witness the moment $f(t)=\operatorname{Tr}\rho^t\sigma^{1-t}$ is log-convex with $f(0)\le1$. Hence $D_\alpha\le\alpha(1-\beta)D_\beta/(\beta(1-\alpha))$. Taking the maximum and infimum gives left continuity there. Right continuity, including at zero, follows by fixing a witness arbitrarily close to the infimum, since every individual witness is continuous from the right. This completes the proof. $\square$
