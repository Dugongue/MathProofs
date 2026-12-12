# Undecidability at a full-rank separable boundary

The [absorbing flag example](../TensorMethodsR9/Geometry.md) approached a pure product state. The flag is unnecessary. One can keep every eigenvalue uniformly positive, make the two channels measure and prepare in fixed bases, and arrange that **all possible outputs commute**, including outputs of different channels.

**Theorem.** For any computably enumerable $K\subseteq\mathbb N$ there are two fixed rational channels on a qubit and a fixed finite-dimensional second party, with a shared full-rank separable fixed point $\Omega$. Each channel contracts trace distance by at least a factor two. Every output dominates $\Omega/2$ in positive semidefinite order. There is a rational affine path of full-rank inputs $\rho(t)$ for $0\le t\le1$ such that, starting at $\rho(1/(n+1))$,

* some positive word reaches a separable state exactly for $n\in K$,
* for $n\notin K$ every finite word gives a state with negative partial transpose.

The induced dynamics on the common eigenbasis are two strictly positive rational column-stochastic matrices. Both channels break entanglement with any external reference, even though they can prepare entanglement between their own two output parties.

## The linear test

Use the [affine orbit construction](../TensorMethodsR8/Geometry.md). In ordinary vector coordinates it supplies two invertible integer matrices $G_i$ of size $m$, a vector $x_0+n x_1$ and a coordinate selector $D$ of height $s$. The condition $D G_w(x_0+n x_1)=0$ holds for some word $w$ exactly on $K$. Indeed select all coordinates in the replicated blocks with label $j\ge1$ at every port. These blocks all vanish at an identity hit, never in a protected interior state, and never at a nonidentity control tuple. Since a generator has finite order, an empty witness can be made nonempty.

## Encoding a vector near a separability boundary

Let $\Phi$ be the projector onto $(|00\rangle+|11\rangle)/\sqrt2$, $Z=\operatorname{diag}(1,-1)$ and

$$B(t)=I_4/6+\Phi/3+t(\Phi-I_4/4).$$

At zero this is separable. Indeed $B(0)$ is the average of $P\otimes\overline P$ over the six eigenprojectors of the three Pauli matrices, by direct expansion. The Bell-basis eigenvalues are $1/2+3t/4$ once and $1/6-t/4$ three times. The partial transpose replaces $\Phi$ by half the swap. Its eigenvalues in $B(t)^{T_2}$ are $-3t/4$ once and $1/3+t/4$ three times.

Split the second party into $m$ one-dimensional labels and $2s$ two-dimensional blocks. Write $q=m+2s$. Define the affine encoding $\Psi(x)$ by the following direct sum, divided by $q$.

* At label $j$ place $I_2/2+x_j Z$.
* For each coordinate $h$ of $Dx$ place the two blocks $B(h)$ and $B(-h)$.

Write $\Psi(x)=\Omega+L(x)$, with $\Omega=\Psi(0)$. Whenever $\|x\|_\infty\le1/8$, each block has trace one before division and $\Psi(x)\succeq\Omega/2$. The state is separable exactly when $Dx=0$. For the forward implication a nonzero test entry gives a negative eigenvalue in one sign block, impossible for a separable state. For the reverse implication the direct sum is a mixture of separable states under local embeddings. More quantitatively the sum of the absolute values of the negative eigenvalues after partial transpose is

$$\frac{3}{4q}\|Dx\|_1.$$

## The two channels

Recover a vector from diagonal entries by

$$R(X)_j=\tfrac q2(X_{0j,0j}-X_{1j,1j})$$

on the one-dimensional labels. Then $R(\Psi(x))=x$. Choose a positive rational $\epsilon$ so small that $\|\epsilon G_iR(P)\|_\infty\le1/8$ for either $i$ and every computational basis projector $P$. Only finitely many rational inequalities occur. Define

$$\mathcal E_i(X)=\operatorname{tr}(X)\Omega+L(\epsilon G_i R(X)).$$

This measures the computational basis and prepares $\Psi(\epsilon G_iR(P))$ at outcome $P$. Thus it is a [measure-and-prepare channel](https://arxiv.org/abs/quant-ph/0302031) with rational coefficients. Every preparation dominates $\Omega/2$, so subtracting half the constant channel and doubling the remainder gives another channel. Trace-distance contraction by $1/2$ follows, or directly bound the output difference by half the total variation of the measurement probabilities in trace-distance units. Both maps fix $\Omega$.

Every preparation is diagonal in the same basis, computational on the singleton blocks and Bell on the others. All output states therefore commute. In this basis the transition probabilities are strictly positive and rational. The two transition matrices need not commute with one another.

Finally take $\rho(t)=\Psi(\eta(tx_0+(1-t)x_1))$ for a positive rational $\eta$ making both endpoints satisfy the $1/8$ bound. At $t=1/(n+1)$ and after a word of length $\ell$ the encoded vector is

$$\frac{\eta\epsilon^\ell}{n+1}G_w(x_0+nx_1).$$

The scalar is nonzero, giving exact equivalence. The separation is in **exact** negativity. There is no uniform positive measurement gap because all switched trajectories converge to $\Omega$.

**Context.** The question concerns existence of a finite word, as in [quantum reachability](https://doi.org/10.1016/j.ic.2018.09.001). The output cut is internal to the two-party system. It is different from the system-reference cut in the definition of an entanglement-breaking channel. A targeted search on these topics did not settle priority for the combination of commuting full-rank outputs, strict contraction and exact disentanglement.
