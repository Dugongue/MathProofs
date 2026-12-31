# Sharp transfer across commutation phases in the three-matrix comparison

Use the [three-coefficient formulation](../TernaryCube/Three.md). For three square matrices of the same size put
$$
 F(U,V)=A\otimes I+B\otimes U+C\otimes V.
$$
Write $M$ for the maximum of the eleven test norms there. Recall that $b(U,V)$ is the supremum of $\|F(U,V)\|$ over all finite coefficient sizes with $M\le1$. At a fixed pair of size $r$, size $r$ suffices for the coefficients. The reciprocal squared constant $b(U,V)^{-2}$ is an actual generalized visibility.

We prove an optimal transfer factor for comparing two scalar commutation phases. It leads to a dimension-independent interval satisfying the six-dimensional comparison bound and a uniform reduction of the entire scalar-phase problem to finitely many specified pairs at each accuracy.

Related work on changing commutation phase by dilation is [Gerhold and Shalit, *Dilations of q-commuting unitaries*](https://arxiv.org/abs/1902.10362). Here we compare the norm of a three-term pencil including its constant term, using distinct input and output vectors. The resulting factor involves the norm of $I+S+T$ at the phase displacement. All estimates needed for the comparison are proved below.

## 1. Optimal comparison of two phases

For each real $\theta$ let
$$
 D_\theta(A,B,C)=\sup_{VU=e^{\mathrm i\theta} UV}\|F(U,V)\|,\qquad
 L(\theta)=D_\theta(1,1,1).
$$
Here the unitaries may act on arbitrary complex Hilbert spaces, so irrational phases are allowed. Angles and distances between them are taken modulo $2\pi$, using shortest representatives in absolute values. The coefficients remain finite matrices.

**Theorem 1.** For all $\theta,\phi$,
$$
 D_{\theta+\phi}(A,B,C)\ge\frac{L(\phi)}3 D_\theta(A,B,C),\qquad
 \frac{L(\phi)}3\ \ge\ \exp\!\left(-\frac{|\phi|}{6\sqrt3}\right). \tag{1}
$$
For a given $\phi$ the first factor is best possible uniformly in $\theta$ and the coefficients. Thus for any nonzero coefficient triple the logarithm of $D_\theta$ is Lipschitz with constant $1/(6\sqrt3)$.

**Proof.** Choose unitaries $S,T$ at phase $\phi$ and unit vectors $x,y$ with the real part of $\langle y,(I+S+T)x\rangle$ arbitrarily close to $L(\phi)$. There is a cyclic symmetry of the list $(I,S,T)$. Rotate to $(S,T,I)$ and left multiply every entry by $S^*$. The resulting pair $S'=S^*T,T'=S^*$ still satisfies $T'S'=e^{\mathrm i\phi}S'T'$. The three matrix elements are rotated if the output vector $y$ is replaced by $S^*y$. Apply the operation again for the other rotation.

Take the direct sum of the three pairs, writing it as $(S_0,T_0)$. On the normalized direct sums of the input and corresponding output vectors, the three matrix elements of $I,S_0,T_0$ are all the same number
$$
 \ell=\tfrac13\langle y,(I+S+T)x\rangle .
$$
For every $U,V$ at phase $\theta$ the pair $U\otimes S_0,V\otimes T_0$ has phase $\theta+\phi$. Taking the matrix element on its last factor gives $\ell F(U,V)$. Supremizing proves the first bound. For $A=B=C=1$ and $\theta=0$ it is equality.

To prove the second bound, on $L^2(\mathbb R)$ use the unitaries
$$
 (W(a,b)f)(t)=e^{\mathrm i b(t-a/2)}f(t-a).
$$
For $p=(a,b)$ and $q=(a',b')$, direct multiplication gives $W(q)W(p)=e^{\mathrm i\det(p,q)}W(p)W(q)$ and $W(q)^*W(p)$ is a phase times $W(p-q)$. For the normalized Gaussian $f(t)=\pi^{-1/4}e^{-t^2/2}$,
$$
 \langle f,W(p)f\rangle=e^{-|p|^2/4}
$$
by completing the square and the Gaussian Fourier integral.

For $\phi\ne0$ take $0,p,q$ as the vertices of an equilateral triangle with $\det(p,q)=\phi$. Its center $z$ has squared distance $2|\phi|/(3\sqrt3)$ to each vertex. Thus the matrix elements of $I,W(p),W(q)$ between $f$ and $W(z)f$ have common absolute value $\exp(-|\phi|/(6\sqrt3))$. The first is positive and we can phase the other two independently to make their elements positive without changing commutation. The desired estimate follows. The zero angle is immediate.

The same result in the opposite direction gives the logarithmic bound. For nonzero coefficients the norm is positive since independent scalar changes of phase allow recovery of each coefficient by averaging. $\square$

## 2. Uniform intervals of strict validity

Write
$$
 \beta(\theta)=\sup_{M\le1} D_\theta(A,B,C),\qquad
 c=2\sqrt3\sin(\pi/9).
$$
The supremum again allows every finite coefficient size. These quantities are bounded since $M$ dominates each coefficient norm. From (1), $\log\beta$ is Lipschitz with the same constant. In fact $\beta$ is even and has period $2\pi/3$. Conjugating coefficients and labels preserves the eleven-test maximum and reverses the phase. Tensoring labels with the pair $(\tau X,\tau^{-1} Z)$ of the positive three-dimensional test shifts the phase by $2\pi/3$ without changing the supremum over coefficients at those labels. Here $\tau=e^{2\pi\mathrm i/9}$, $Xe_j=e_{j+1}$ and $Ze_j=e^{2\pi\mathrm i j/3}e_j$. Indeed the [tensor identity, Section 6](../TernaryCube/Three.md) uses only finite amplification of coefficients and a fixed vector in the tensor product with the conjugate representation, so applies to infinite-dimensional labels too.

Put $d=\operatorname{dist}(\theta,(2\pi/3)\mathbb Z)$. The exact commuting value $\beta(0)=c$ follows by the [scalar interpolation theorem, Section 4](../TernaryCube/Three.md) and joint spectral calculus. We obtain
$$
 c\,e^{-d/(6\sqrt3)}\le\beta(\theta)\le c\,e^{d/(6\sqrt3)} .
$$
In particular, for $d\le 1/24$,
$$
 \beta(\theta)<\frac{237}{200}\frac{240}{239}
 <\frac{119}{100}<\sqrt{17/12}<\sqrt{1+s_*} .\tag{2}
$$
Indeed $c<237/200$, $\sqrt3>5/3$ and $e^u\le1/(1-u)$ for $0\le u<1$. The last parameter is the [six-dimensional optimum parameter](../TernaryPhaseOptimum/Root.md). The visibility in this class therefore exceeds $12/17$.

This applies more generally to finite-dimensional pairs for which $K=VU V^* U^*$ commutes with both $U,V$ and the argument of each eigenvalue of $K$ has distance at most $1/24$ from $(2\pi/3)\mathbb Z$. Indeed the spectral subspaces of $K$ reduce both labels, and the norm of the full expression is the maximum over the subspaces. Different subspaces can use different phases.


**Perturbations without centrality.** Suppose $\|VU-e^{\mathrm i\theta} UV\|\le\varepsilon$, with $d$ as above. For every positive integer $n$,
$$
 b(U,V)\le e^{d/(6\sqrt3)}
 \left(c+1-\cos\frac{\pi}{2n+2}+\frac{n\varepsilon}{2}\right).
$$
Indeed tensor the labels with the auxiliary pair from the proof of (1) at the phase displacement from $\theta$ to the nearest multiple of $2\pi/3$. The resulting labels satisfy the corresponding cube-root commutation relation to within $\varepsilon$, since the new factor satisfies its own relation exactly. Their expression, tested on the auxiliary factor as in (1), gives a multiple of the original expression of modulus at least $e^{-d/(6\sqrt3)}$ in the limit. Apply the [almost commuting estimate, Sections 5 and 6](../TernaryCube/Three.md) to the tensor pair. Its proof applies also on Hilbert spaces of arbitrary dimension, since the commuting case uses joint spectral calculus and the compression uses a finite list of copies of the label space. This proves the estimate.

In particular if $d\le1/48$ and $\varepsilon\le1/30000$, taking $n=25$ gives
$$
 b(U,V)<\frac{480}{479}\left(\frac{237}{200}+\frac5{52^2}+\frac{25}{60000}\right)<\frac{119}{100}.
$$

## 3. A finite list of pairs at every accuracy

Let $\beta_{\rm cen}$ be the supremum of $b(U,V)$ over all finite-dimensional unitary pairs for which $K$ commutes with both labels. For a prime $p\ge3$ write
$$
 X_p e_k=e_{k+1},\qquad Z_p e_k=e^{2\pi\mathrm i k/p}e_k,\qquad
 H_p=\max\left\{c,\ \max_{1\le j<p} b(X_p,Z_p^j)\right\}
$$
with indices modulo $p$.

**Theorem 2.** One has
$$
 H_p\le\beta_{\rm cen}=\max_{\theta\in[0,\pi/3]}\beta(\theta)
 \le e^{\pi/(6\sqrt3 p)}\sec(\pi/p)\,H_p . \tag{3}
$$
Thus at order $p$ only $p-1$ fixed noncommuting pairs with coefficient size $p$ are needed for a relative error $O(1/p)$ uniform in the original dimensions. In particular the sharp comparison for the whole central-commutator class is equivalent to $H_p\le\sqrt{1+s_*}$ along any unbounded sequence of primes. An additive error tending to zero along that sequence also suffices.

**Proof.** Suppose $j$ is nonzero modulo $p$ and the phase is $2\pi j/p$. Then $U^p,V^p$ commute with both labels. The joint spectral theorem decomposes the pair over the values of these powers. It suffices here to consider separable Hilbert spaces, since for any norm-testing vector one can restrict to the separable reducing space generated by its finitely many components under words in $U,V$ and their adjoints. On a fiber remove scalar phases from $U,V$ to make both powers one. The first generator cycles the eigenspaces of the second in steps of exponent $j$. Since $j$ is coprime to $p$, a basis of the eigenspace for one gives by successive translates a decomposition into copies of $X_p,Z_p^j$. Consequently
$$
 D_{2\pi j/p}(A,B,C)=\max_{|a|=|b|=1}\|F(aX_p,b Z_p^j)\| .
$$

Conjugation by products of $X_p,Z_p$ gives all independent multiples of the two generators by $p$-th roots of unity. Allowing a common scalar factor of modulus one preserves the norm too. Thus multiplying the three terms of $F(X_p,Z_p^j)$ independently by $p$-th roots of unity preserves the norm. The convex hull of these roots contains the disk of radius $r=\cos(\pi/p)$. Taking independent convex combinations with multipliers of means $r,ra,rb$ on the three terms gives
$$
 r\|F(aX_p,b Z_p^j)\|\le\|F(X_p,Z_p^j)\|.
$$
Therefore $\beta(2\pi j/p)\le\sec(\pi/p) H_p$, which holds also at $j=0$ by Section 2.

Every angle is within $\pi/p$ of one of these grid angles. Apply (1) to obtain the upper bound in (3). The lower bound $H_p\le\beta_{\rm cen}$ follows from the listed examples and the sharp commuting value. Spectral decomposition of $K$ gives $\beta_{\rm cen}\le\sup_\theta\beta(\theta)$. The upper estimate on this supremum by a factor tending to one times $H_p$ now forces equality. Continuity and the symmetries give the indicated maximum interval. $\square$

## 4. Smaller physical witnesses and a cubic phase change

Here is a direct way to identify the measurements behind this comparison. First **without** assuming a commutation relation, put $W_0=I,W_1=U,W_2=V$ on $\mathbb C^r$. In dimension $3r$ take the three projective measurements with isometry columns
$$
 P_{i,a}: \qquad
 3^{-1/2}\big(\omega^{ak}W_{k-i}^*\big)_{k=0,1,2},
 \qquad i,a\in\mathbb Z/3,\qquad \omega=e^{2\pi\mathrm i/3}. \tag{4}
$$
The effects are the projections onto the indicated column ranges. For a fixed $i$ these ranges are orthogonal by summing cube roots of unity. Their generalized visibility is exactly $b(U,V)^{-2}$. Conversely every ternary projective triple in dimension $m$ has the same visibility as some (4) with $r=3m$. In particular the [six-dimensional phase example](../TernaryPhaseOptimum/Root.md) gives a pair of size 18, hence coefficients of size at most 18 attaining the comparison ratio $\sqrt{1+s_*}$.

To verify the first assertion, use the regular action in [the transfer theorem, Sections 2 and 3](../TernaryCube/Three.md). It realizes $b(U,V)$ through incidence labels $I,U,V$ in line-row convention, so the column entries in point-row convention use their adjoints. At a point $x=g^{-1}(0)$ of coordinate sum $k$ the affine translation part of $g$ has sum $-k$. For a line $h^{-1}L_0$ varying coordinate $i$, that sum for $h$ is $-i$ because the inverse permutation sends $e_0$ to $e_i$. Thus $hg^{-1}$ has permutation exponent $k-i$ and uses matching label $W_{k-i}$.

For $y=x+(l-k)e_i$ the block of the incidence outcome projection from $y$ to $x$ is
$$
 \tfrac13\omega^{a(k-l)}W_{k-i}^*W_{l-i}
$$
by the [incidence definition](../TernaryPhaseOptimum/Incidence.md). All other blocks vanish off the coordinate line. Decompose by the characters $\psi$ of the translation plane of coordinate sum zero. On vectors with entries $\psi(x-ke_0)\xi_k$ the displayed block picks up the additional factor $\psi(e_i-e_0)^{l-k}$. This only shifts the outcome label at setting $i$. Each of the nine summands is therefore (4) up to relabeling. Direct sums of relabelings have the original visibility, by compression and direct sum of parents.

Conversely for an arbitrary projective triple $E_{i,a}$ on dimension $m$, take nine copies $(b,c)$ with measurements $E_{i-b,a-c}$ there. The unitary $J$ shifting $b$ up by one advances the setting. The unitary $D$ shifting $c$ up by one and multiplying by $\omega^b$ advances the outcome. They satisfy $DJ=\omega JD$ and $D^3=J^3=I$. Identify the three eigenspaces of $D$ via $J$, so each has dimension $3m$. The zero-setting zero-outcome projection has rank $3m$ by summing the original ranks over both labels. Its diagonal blocks in these coordinates are $I/3$ because the sum of its three translates under $D$ is $I$. Writing it as the projection onto an isometric column therefore gives three unitary rows divided by $\sqrt3$. A common right unitary makes the first row $I/\sqrt3$. Translating by $J$ and $D$ gives (4), proving the converse.

Now assume $VU=\zeta UV$ where $\zeta$ has order $n$. Write $Y=U^*$ and $T=V^*$, so $TY=\zeta YT$. Normalize the first measurement in (4) by the common left unitary $\operatorname{diag}(I,Y^*,T^*)$. Apply right unitary changes to the columns of the other settings to make their top blocks $I/\sqrt3$. Omitting the common factor $1/\sqrt3$ and the outcome phases, the three columns become
$$
 (I,I,I),\qquad (I,S,R),\qquad
 (I,\zeta^{-1}SR^*,\zeta S),
 \qquad S=Y^*T^*,\quad R=T^*YT^* .
$$
Indeed the final two entries of the last column before simplification are $Y^*T Y^*,T^*Y^*$. Moreover
$$
 RS=\zeta^3 SR
$$
by commuting the two monomials. Decompose $S,R$ into common reducing summands of dimension $n/\gcd(n,3)$ using the eigenvalue cycling argument in Section 3 for the order of $\zeta^3$ (with a primitive exponent coprime to that order). This includes order one by ordinary diagonalization. Each summand reduces every displayed block. Thus the visibility is the minimum of visibilities of triples in dimension $3n/\gcd(n,3)$, regardless of the original multiplicity.

These size reductions hold independently of (1). The estimates above leave the full central-phase comparison and the arbitrary-pair inequality open.
