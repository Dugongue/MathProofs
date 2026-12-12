# A tensor-rank-two curve with independent quantum entropies across every cut

**Theorem.** For each $n\ge2$ there is a one-parameter family of pure $n$-qubit states whose density matrix has rational functions over $\mathbb Q$ as entries. The tensor rank is two everywhere on $0<t<1$. The $2^{n-1}-1$ von Neumann entanglement entropies, one per unordered nontrivial bipartition, are algebraically independent as functions over $\mathbb C(t)$.

Thus the full list of nonempty marginal entropy functions obeys only the polynomial consequences of purity and equality on complementary subsets. All cuts have Schmidt rank two. This is minimal because a product state has zero entropy across every cut. The result concerns functional polynomial identities. It implies neither independent variation of all coordinates nor numerical independence at a given parameter.

## A rational construction

Take distinct primes $p_i\equiv3\pmod4$, and let

$$
c_i=\frac{2p_i}{p_i^2+1},\qquad d_i=\frac{p_i^2-1}{p_i^2+1},\qquad
v_i=c_i|0\rangle+d_i|1\rangle .
$$

Both entries are positive and $c_i^2+d_i^2=1$. Write $c_S=\prod_{i\in S}c_i$ and $c=c_{[n]}$. All subset products are distinct: $p_i$ divides its own numerator, no other numerator, and no denominator since $-1$ is not a square modulo $p_i$.

Use the normalized state

$$
|\psi(t)\rangle=\frac{|0\rangle^{\otimes n}+t\bigotimes_i v_i}{\sqrt{1+2ct+t^2}} .
$$

For any cut $S|S^c$, put $x=c_S$, $y=c_{S^c}$, $u=t/(1+2ct+t^2)$ and $D_S=(1-x^2)(1-y^2)$. On each side, orthogonalize the two product vectors starting with the all-zero vector. The unnormalized amplitude matrix in those two-dimensional spaces is

$$
\begin{pmatrix}1+txy & tx\sqrt{1-y^2}\\
ty\sqrt{1-x^2}&t\sqrt{1-x^2}\sqrt{1-y^2}\end{pmatrix}.
$$

The normalized reduced state therefore has its two positive eigenvalues given by

$$\lambda_{S,\pm}=\frac{1\pm\sqrt{1-4D_Su^2}}2.$$

In particular its rank is two. Since $xy=c$, knowing $D_S=1+c^2-x^2-y^2$ determines the unordered positive pair $\{x,y\}$, hence the cut. Thus all $D_S$ for distinct cuts differ.

## Separating a shared logarithmic singularity

Work over $\mathbb C(u)$ near a small positive base point. The entropy germ is

$$H_S=-\lambda_{S,+}\log\lambda_{S,+}-\lambda_{S,-}\log\lambda_{S,-}.$$

Every cut has its logarithmic singularity at the **same** point $u=0$. At zero the minus eigenvalue vanishes to order two and the plus eigenvalue is one. A small positive circuit $A$ therefore changes each entropy by $-4\pi i\lambda_{S,-}$.

Each cut has its own square-root branch point $1/(2\sqrt{D_S})$. Choose a based circuit $B_S$ around it avoiding zero and all other branch points. It interchanges the eigenvalue sheets only at that cut. Along $B_S$ then $A$ then the reverse of $B_S$, the original continuation of the entropy along the outward and return paths cancels. The extra increment from $A$ is carried back on the exchanged sheet. Hence it is $-4\pi i\lambda_{S,+}$ at cut $S$ and the original minus increment elsewhere. Finally traverse $A^{-1}$. This composite circuit preserves every eigenvalue sheet and translates only one entropy, by

$$-4\pi i\sqrt{1-4D_Su^2}.$$

The argument does not require the initial entropy itself to be singular at the square-root branch point.

These nonzero translations can be repeated independently. At each base point in a small disk, a polynomial relation with denominators cleared would vanish on a Cartesian product of infinite arithmetic progressions. Repeated univariate interpolation forces every coefficient to vanish throughout the disk. This proves independence over $\mathbb C(u)$, and hence over $\mathbb C(t)$ because $t$ is algebraic over $\mathbb C(u)$.

More generally, for arbitrary real $0<c_i<1$ on this path the transcendence degree is exactly the number of distinct $D_S$. Equal values give identical entropy functions. One representative per value suffices for the same proof.

**Context.** Prior work studies [quantum entropy vectors](https://drops.dagstuhl.de/storage/00lipics/lipics-vol022-tqc2013/LIPIcs.TQC.2013.270/LIPIcs.TQC.2013.270.pdf) and [nonorthogonal product superpositions](https://arxiv.org/abs/1412.0377). The transfer here combines eigenvalue permutations with logarithmic winding to separate all cuts despite a common zero. The argument uses no conjecture on transcendental numbers. Priority is unverified.
