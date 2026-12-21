# Sharp observation length at prescribed stationary ranks

A finite quantum instrument consists of completely positive maps $\Phi_a$ on matrices indexed by a finite output alphabet, with trace-preserving sum. From a stationary density matrix $\rho$ for that sum, word $a_1\ldots a_l$ has probability

$$
\operatorname{tr}(\Phi_{a_l}\cdots\Phi_{a_1}(\rho)).
$$

**Theorem.** Fix any two stationary density matrices of ranks $d,e$ in possibly different ambient dimensions and allow the instruments to vary subject to stationarity. On a common alphabet with at least two symbols, the sharp universal length for determining equality of all word probabilities is

$$
N=d^2+e^2-1.
$$

Binary instruments attain the bound with their respective total channels equal to the resets $X\mapsto\operatorname{tr}(X)\rho$ and $X\mapsto\operatorname{tr}(X)\tau$. They can be arbitrarily close to the corresponding independent coin instruments of any prescribed bias $0<b<1$. If $N\ge2$, the one-letter marginals equal that bias exactly. At length $N$ every proper marginal agrees and every binary word probability differs.

## Upper bound

Each branch takes $\rho$ to a positive matrix dominated by $\rho$. Every positive input supported on its range is dominated by some multiple of $\rho$, so all branches preserve that support. The same holds for $\tau$. Restrict to the real spaces of Hermitian matrices on the two supports.

In their direct sum start at $(\rho,\tau)$ and apply the two instruments in parallel, using the same letter in both coordinates. Let $V_l$ span all vectors reached through length $l$, including the empty word. Equality of two consecutive spaces implies invariance under every letter and hence stabilization. Since $\dim V_0=1$ and the ambient dimension is $N+1$, $V_N$ contains the entire orbit. Equality through length $N$ says the difference of traces vanishes on $V_N$. Equality at that length alone suffices by summing over continuations.

## A signed moment construction

Put $n=d^2$, $m=e^2$. At nodes $j=0,\ldots,N$ use signed weights

$$
w_j=(-1)^{N-j}\binom Nj.
$$

Their sum against any polynomial of degree below $N$ is zero, and against $x^N$ is $N!$. Indeed the weighted sum is the $N$th forward difference at zero, and each difference lowers positive degree by one and multiplies the leading coefficient by the old degree.

Split after the first $n$ nodes. The first sum is $W=(-1)^{N+n-1}\binom{N-1}{n-1}\ne0$ by Pascal's identity, and the second is $-W$. Normalize each group by its own sum. Their moments agree through degree $N-1$ and differ by $N!/W$ at degree $N$. For $N\ge2$ subtract the common first moment from every node. This preserves the discrepancy and makes both first moments zero.

In each group take the diagonal operator with the resulting nodes, initial vector of ones and final functional given by the normalized signed weights. Its moments are the functional applied to successive powers on the initial vector. Transport this real system to the Hermitian space on the corresponding support, mapping the initial vector to the density matrix and the kernel of the functional isomorphically to the traceless space. Such an isomorphism exists since the functional takes value one on the initial vector. The functional becomes trace. Denote the transported operator by $A$ in either system and extend it complex linearly.

## Positive instruments and the first discrepancy

On each support write $R(X)=\operatorname{tr}(X)\rho$, using the corresponding state. Use the branches

$$
\Phi_0=bR+\varepsilon A,\qquad
\Phi_1=(1-b)R-\varepsilon A.
$$

The Choi matrix $\sum_{ij}E_{ij}\otimes R(E_{ij})=I\otimes\rho$ is positive definite on the support. The perturbation has Hermitian Choi matrix since $A$ preserves adjoints. Both branch matrices therefore remain positive definite for sufficiently small common $\varepsilon>0$. Positivity gives complete positivity directly by decomposing a Choi matrix into outer products of vectors $\sum_i e_i\otimes v_i$. Each outer product gives a map $X\mapsto VXV^*$ with $Ve_i=v_i$, as seen on matrix units.

For singular states compress inputs to the support with projection $P$ and embed outputs back. Add the two respective fractions $b,1-b$ of $\operatorname{tr}((I-P)X)\rho$ to the branches. These terms are completely positive by the same matrix criterion and restore the full reset without affecting observations.

Expand a word in resets and perturbations. Each reset separates the trace into a product of moments $\operatorname{tr}(A^j\rho)$ for the consecutive runs of perturbations. Through length $N-1$ all terms match. At length $N$ only the term without resets differs. For a word with $h$ ones the difference is exactly

$$
(-1)^h\varepsilon^N N!/W.
$$

Summing over even one omitted position cancels it. This also explains how every proper marginal can agree at the first distinguishing length. Extra alphabet symbols may be assigned zero maps.
