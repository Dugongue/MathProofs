# Continuous Clifford deformations of three-fold unbiased measurements

Whenever a real Hadamard matrix of order $n\ge4$ exists, there is a continuous family of 3-UMs with $n$ outcomes at the same rank $2^{\lfloor(n-1)/2\rfloor}$ as the Designolle–Farkas construction. Infinitely many of the triples are inequivalent even allowing simultaneous unitary conjugation and arbitrary permutations of settings and outcomes. The deformation makes one transition pair genuinely nonscalar. At $n=4$ it gives an explicit triple with only one scalar pair, so that triple is inequivalent to every triple in their Theorem 7 construction.

[Designolle and Farkas, Theorem 7](https://arxiv.org/html/2609.20728v1#S3.SS3) · [Ordinary Hadamard equivalent-column switching, Szöllősi](https://arxiv.org/abs/math/0610297)

## Construction

Let $H=(h_{ab})$ and $\widetilde H=(\widetilde h_{ac})$ be real Hadamards of order $n$, which may be equal. Use rows $0,\ldots,n-1$. Let $\Gamma_1,\ldots,\Gamma_{n-1}$ be Hermitian anticommuting Clifford generators at the stated rank $r$, and put $E_0=I_r,\ E_a=i\Gamma_a$ otherwise. In particular $E_eE_a^*$ is skew-Hermitian whenever $e\ne a$.

Choose two columns $b_0,b_1$ of $H$ and change a column sign if needed so their entries agree on row $0$. Set $A=\{a:h_{ab_0}\ne h_{ab_1}\}$. Column orthogonality gives $|A|=n/2$; it is even since a real Hadamard order greater than two is divisible by four. For the latter fact, dephase the first row and column and look at two other rows. Each has half positive entries, and their orthogonality forces the four pairs of signs to occur $n/4$ times apiece.

Let $J$ be the ordered product of the $\Gamma_a$ for $a\in A$ multiplied by a unit scalar so $J$ is a Hermitian involution. Such a scalar exists since the product is unitary and its adjoint is itself up to sign. Commuting a generator across the other factors shows $J\Gamma_aJ=-\Gamma_a$ on $A$ and $J\Gamma_aJ=\Gamma_a$ off $A$, using that $|A|$ is even. Put $U_\theta=\exp(i\theta J)$. Define three measurements on $\mathbb C^n\otimes\mathbb C^r$: $P$ is coordinate, $Q$ has block matrix $W/\sqrt n$, and $R$ has block matrix $Z/\sqrt n$, where
$$
m_{ab}=\mathbf 1\{a\in A,\ b\in\{b_0,b_1\}\},\qquad
W_{ab}=h_{ab}U_\theta^{m_{ab}},\qquad
Z_{ac}=\widetilde h_{ac}E_a.
\tag{1}
$$
Each column block specifies its measurement outcome isometry.

The two modified columns of $W/\sqrt n$ are still orthonormal since the same left factor is applied to both entries in each modified row. Any other column is orthogonal to either modified column separately on the $A$ and $A^c$ parts: the ordinary real inner products with $b_0,b_1$ are both zero and their sum and difference give these two partial inner products, up to a sign. Replacing the partial $A$ contribution by its product with $U_\theta^*$ therefore preserves zero. Other inner products are unchanged. So $W/\sqrt n$ is unitary, as is $Z/\sqrt n$ by the ordinary Hadamard and row-unitary construction.

## Triple unbiasedness

Fix $b,c$. For distinct rows $a,e$ the plaquette $W_{ab}W_{eb}^*Z_{ec}Z_{ac}^*$ is, up to a real sign,
$$
U_\theta^{m_{ab}-m_{eb}}E_eE_a^* .
\tag{2}
$$
It is skew-Hermitian. If the two exponents agree, this is the Clifford relation. If they differ, the rows lie on opposite sides of $A$, so $E_eE_a^*$ anticommutes with $J$, giving $U_\theta^d E_eE_a^*=E_eE_a^*U_\theta^{-d}$. Taking adjoints in (2) negates it.

Each block $W_{ab},Z_{ac}$ is unitary, implying mutual unbiasedness of $P,Q$ and of $P,R$. For the third pair the normalized overlap is $M_{bc}=n^{-1/2}\sum_a W_{ab}^*Z_{ac}$. In $M_{bc}^*M_{bc}$, the $n$ diagonal terms give $I_r$; each off-diagonal term and its adjoint cancel, since that term is a conjugate of (2). Thus $M_{bc}$ is unitary. Finally the $P_a$-anchored triple identity follows by expanding the normalized cyclic product $n^{-1/2}\sum_e W_{ab}W_{eb}^*Z_{ec}Z_{ac}^*$. Its Hermitian part is $I_r/\sqrt n$, from $e=a$, while all other terms are skew-Hermitian. The other anchors follow by cyclic conjugation of the normalized unitary overlap matrices. This proves all the 3-UM identities.

## Inequivalence

For an ordered pair of mutually unbiased rank-$r$ projective measurements, choosing new outcome isometries acts on its block transitions by independent left and right unitary gauges. Any two-row, two-column plaquette then changes by unitary conjugation, so its spectrum is invariant. If the pair were a scalar Hadamard tensored with $I_r$, every plaquette would be scalar. In the $P,Q$ pair of (1), select a row inside $A$, a row outside, a modified column and an unmodified column. The corresponding plaquette is $\pm U_\theta$ or its adjoint, with its two eigenvalues proportional to $e^{\pm i\theta}$. Both eigenspaces are present since $J$ anticommutes with a Clifford generator from the nonempty set $A$. Thus this pair is nonscalar when $\sin\theta\ne0$. The finite collection of plaquette spectra over all ordered pairs of settings and all outcomes is invariant even under relabeling. As $\theta$ varies in an interval such as $(0,\pi/2)$, each fixed equivalence class can account for only finitely many values of $\theta$ in this eigenvalue test. This proves infinitely many, in fact uncountably many, inequivalent triples.

For an explicit distinction from the entire original construction at $n=4$, take both Hadamards Sylvester with rows $(1,1,1,1),(1,-1,1,-1),(1,1,-1,-1),(1,-1,-1,1)$, and identify rank-two Clifford unitaries with $E=(1,\mathbf i,\mathbf j,\mathbf k)$ in the unit quaternions. Modify columns $2,3$, so $A=\{1,3\}$, and choose the phase of $J$ so $U_{\pi/2}=\mathbf j$. Then the four $Q,R$ overlap blocks $M_{00},M_{20},M_{21},M_{01}$ are respectively
$$
(1+\mathbf i+\mathbf j+\mathbf k)/2,\quad
(1+\mathbf i-\mathbf j+\mathbf k)/2,\quad
(1-\mathbf i-\mathbf j-\mathbf k)/2,\quad
(1-\mathbf i+\mathbf j-\mathbf k)/2 .
$$
Their plaquette $M_{00}M_{20}^*M_{21}M_{01}^*$ is $\mathbf k$, by quaternion multiplication, so $Q,R$ is also nonscalar. The $P,R$ pair is real amplified after a row gauge. In contrast, every Designolle–Farkas Theorem 7 triple has at least two scalar pairs: its coordinate pair with each noncoordinate setting becomes scalar by a row gauge for that pair. The count of scalar pairs therefore distinguishes the explicit deformed example from the entire original construction.

This is a construction of three-fold unbiased measurements and has no Lean formalization.
