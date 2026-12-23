# What coincidence measurements determine about shared entanglement

Claude's [quantum entropy note](https://github.com/anthropics/crypto-notes/blob/main/notes/000220-quantum-entropy-new-inequality/README.md) motivates using conjugate copies and several partners. We ask what remains observable with mutually unbiased measurements. The weighted Bell optimization below is part of the theory of [asymmetric cloning and singlet monogamy](https://arxiv.org/abs/0901.3626). We include the argument to identify the entire set of coincidence arrays at its maximum.

Take $m\ge2$ mutually unbiased orthonormal bases $(u_{ti})_{i=1}^d$ in dimension $d\ge2$, so cross-basis squared overlaps equal $1/d$. On $AB$ put

$$
\Omega=d^{-1/2}\sum_i e_i\otimes e_i,\quad E=|\Omega\rangle\langle\Omega|,\quad
P_t=\sum_i |u_{ti}\otimes\bar u_{ti}\rangle\langle u_{ti}\otimes\bar u_{ti}|.
$$

Write $p_t=\langle P_t\rangle$ and $f=\langle E\rangle$ for expectations in a density operator.

## 8. Exact fidelity interval and a separable region

The possible fidelities at given rates are precisely

$$
L=\max\{0,(\sum_t p_t-1)/(m-1)\}\le f\le\min_t p_t,
$$

with the additional equation $1-\sum_t p_t+(m-1)f=0$ if $m=d+1$. For $1/d\le p_t\le1$, separability is possible exactly when $\sum_t(p_t-1/d)\le1-1/d$.

**Proof.** The sum of the product vectors for each basis is $\sqrt d\,\Omega$. Cross inner products equal $1/d$, so $P_tP_s=E$ for distinct bases. Thus $E$, the $P_t-E$, and the remaining projector $R$ are orthogonal sectors of ranks $1,d-1,(d-1)(d+1-m)$ respectively, with the middle rank repeated $m$ times. Their masses must be $f,p_t-f,r=1-\sum_t p_t+(m-1)f$. Mixing normalized nonzero projectors realizes every admissible choice. On product states $f\le1/d$ by Cauchy-Schwarz and hence also on separable states. Conversely mix the separable states $P_t/d$ with weights $(p_t-1/d)/(1-1/d)$ and put the remaining weight on $I/d^2$. Cross rates are $1/d$, as required.

## 9. Exact conditional entropy envelope

For feasible data the maximum of $S(A|B)$ is

$$
\max_f\left[H(f,(p_t-f)_t,r)+\sum_t(p_t-f)\log(d-1)+r\log\operatorname{rank}R-\log d\right]
$$

over 8, omitting absent sectors. Here $H$ denotes Shannon entropy with the same logarithm as von Neumann entropy. The optimizing fidelity is unique.

**Proof.** At fixed masses let $\sigma$ be the normalized-sector mixture from 8. Both marginals are uniform by partial trace of each projector. Every compatible $\rho$ with that fidelity is supported on the positive-mass sectors by positivity. Since $\log\sigma$ is constant within each such sector, relative entropy data processing under partial trace gives

$$
S(\sigma)-S(\rho)=D(\rho\Vert\sigma)\ge D(\rho_B\Vert I/d)=\log d-S(\rho_B).
$$

Thus $\sigma$ attains the maximum. Its eigenvalues give the formula, strictly concave in $f$ on every nontrivial feasible interval.

## 10. Weighted sharing and its full equality space

Let $A$ have $n\ge2$ partners $B_j$, all of dimension $d$, with positive weights $w_j$. Append $j$ to the pair statistics. Then

$$
\sum_j w_j L_j\le\sum_j w_j f_j\le\lambda,\qquad
\sum_j\frac{w_j}{d\lambda-(d-1)w_j}=1,\quad
\lambda>(1-1/d)\max_j w_j.
$$

The second bound is attained exactly by densities supported on the image of the following isometry from the symmetric subspace of $n-1$ partners,

$$
T\chi=\sum_j a_j V_j\chi,\qquad
a_j=\sqrt{w_j/\lambda}\,h_j.
$$

Here $V_j$ inserts $\Omega$ on $AB_j$, placing the remaining factors in increasing order. The vector $h$ is the positive unit top eigenvector of the matrix $M$ with diagonal $w_j$ and off-diagonal $\sqrt{w_iw_j}/d$.

**Proof.** The block row $W=(\sqrt{w_j}V_j)_j$ satisfies $WW^*=\sum_j w_j E_j$. Contracting the two Bell vectors gives $V_i^*V_j$ for $i\ne j$ equal to $1/d$ times the relabeling that moves the occupant of slot $i$ to slot $j$. Thus the quadratic form of $W^*W$ on a block vector is at most that of $M$ on the block norms. The positive matrix $M$ has simple top eigenvalue by Perron–Frobenius. Writing it as $(1-1/d)\operatorname{diag}(w)+\sqrt w\sqrt w^T/d$ gives the displayed secular equation, strictly decreasing from infinity to zero on the indicated interval.

Equality requires norms proportional to $h$ and normalized blocks agreeing under every relabeling by equality in Cauchy-Schwarz. Starting with missing slot 1, moving the vacancy around $1,i,j,1$ swaps occupants $i,j$. Thus the first block must be symmetric, vacuously so for $n=2$. Conversely symmetry suffices. Applying $W/\sqrt\lambda$ to the top eigenspace gives the asserted isometry and exhausts the top eigenspace of $WW^*$. Taking expectations proves the claim by 8.

## 11. Exact rate arrays at saturation

For $n\ge3$ the possible arrays when $\sum_j w_j f_j=\lambda$ are precisely

$$
p_{jt}=a_j^2+\frac{2a_j}{d}\sum_{i\ne j}a_i+
\frac1d\sum_{i\ne j}a_i^2+
\frac{2q_t}{d}\sum_{i<k,\ i,k\ne j}a_i a_k,
$$

where $q_t$ is the probability of equal outcomes in basis $\bar u_t$ on two slots of **one common** density on the symmetric subspace of $n-1$ factors. Thus after subtracting the row constants the array has rank at most one. For $n=2$ drop the last term.

**Proof.** Every maximizing state is $T\tau T^*$ by 10. Expand $T^*P_{jt}T$. Terms involving $V_j$ use $P_{jt}V_j=V_j$, giving the first two terms. For $i\ne j$, the $A$ factor in the diagonal term is maximally mixed and independent of $B_j$, giving $1/d$. For distinct $i,k$ different from $j$, expand both inserted Bell vectors in basis $u_t\otimes\bar u_t$. Projection forces both summation indices to equal the outcome at slot $j$. Contracting leaves $1/d$ times the equal-outcome projector on the spectator at $j$ and the spectator moved from $i$ to $k$, up to relabeling. Symmetry removes that relabeling and makes every such expectation $q_t/d$. Conversely every such $\tau$ gives a maximizing state.

## 12. A triangle for three qubit partners and strict loss for two partners

For three qubit partners and the three Pauli bases the full set of rate arrays at $\sum_j w_j L_j=\lambda$ is the affine triangle in 11 given by $0\le q_t\le1$ and $\sum_t q_t=2$. For two partners in any dimension and $m<d+1$, the maximum weighted lower estimate is strictly below $\lambda$.

**Proof.** Complete bases give $L_j=f_j$ by 8. On the symmetric two-qubit space the three coincidence projectors are $(I+\sigma_t\otimes\sigma_t)/2$, unchanged by conjugating both factors. Their complements there are the three orthogonal lines spanned respectively for $X,Y,Z$ by $|00\rangle-|11\rangle$, $|00\rangle+|11\rangle$, $|01\rangle+|10\rangle$, as direct application of the Pauli matrices shows. Hence $1-q_t$ are arbitrary probability weights, realized by mixtures on these lines. The affine map in 11 is injective since all coefficients are positive.

For two partners equality would require the maximizing space in 10. On it $f_1=(a_1+a_2/d)^2>0$. The residual projector on $AB_1$ kills the first insertion. The second contributes $r_1=a_2^2\operatorname{rank}(R)/d^2>0$ by its uniform partial trace. Thus $L_1=\max(0,f_1-r_1/(m-1))<f_1$. Compactness gives strict loss at the maximum.

## 13. Incomplete families force equal weights at saturation

For $m<d+1$ and $n\ge3$, attaining $\sum_j w_j L_j=\lambda$ requires equal weights and

$$
(n-1)(m-1)\ge d.
$$

**Proof.** On the space in 10 every $f_j=(a_j+\sum_{i\ne j}a_i/d)^2$ is positive by Bell contraction. Equality therefore forces every residual mass to vanish. Fix the spectator density from 11 and vary the real insertion coefficients freely, without normalization. The residual expectation for pair $j$ is a positive semidefinite quadratic form on the other $n-1$ coefficients with common diagonal and common off-diagonal respectively

$$
D=\frac{(d-1)(d+1-m)}{d^2},\qquad
C=\frac{1-\sum_t q_t}{d}+\frac{m-1}{d^2}.
$$

Indeed expand $R=I-\sum_t P_t+(m-1)E$ using 11 and the Bell contractions. A positive null vector has nonzero component along the all-ones vector, so $D+(n-2)C=0$. Since $D>0$, the perpendicular eigenvalue $D-C$ is positive. Thus the coefficients outside each $j$ are equal, hence all are equal. The eigenvector equation in 10 gives $\lambda a_j=w_j(a_j+\sum_{i\ne j}a_i/d)$, forcing equal weights. Finally $C\ge-(m-1)(d-1)/d^2$ gives the claimed threshold.

## 14. Exact characterization at the threshold

Suppose $m<d+1$, $n\ge3$ and $(n-1)(m-1)=d$. Saturation occurs exactly when the weights are equal, $n=3$, and one common unitary change of coordinates and individual vector phases make all bases real.

**Proof.** Equality in 13 forces all $q_t=1$. Every vector in the spectator support then has equal indices on every pair in each conjugate basis, since the complementary projectors have expectation zero and the state is symmetric. With at least three spectators the two-site reduction in the first basis is therefore a mixture of identical-index products, by tracing out at least one spectator. Its coincidence probability in a second unbiased basis is $1/d$, impossible.

With two spectators, choose a unit vector in the support. Its one-site marginal is diagonal in two unbiased bases and thus uniform, since measuring any diagonal state in an unbiased basis gives the uniform law. Its diagonal expansion in each spectator basis consequently has coefficients of modulus $1/\sqrt d$. Absorb their phases into the basis vectors by taking square roots. In coordinates of the first adjusted basis the vector is now $\Omega$. Every other adjusted basis matrix $U$ satisfies $UU^T=I$ by equality of the expansions, hence is real by unitarity. Conjugating back proves the assertion for the original bases.

Conversely, in common real coordinates use $\Omega$ on the two spectators. All $q_t=1$. Equal weights give equal coefficients by symmetry, so the threshold identity gives $D+C=0$ and every residual vanishes. The state from 10 attains the bound.
