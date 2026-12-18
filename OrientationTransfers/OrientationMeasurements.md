# How much linear information reveals one tensor orientation?

*Research note with an informal proof*

Let $T$ be public over $k=\mathbb F_q$. Let $G$ be the product of its three general linear groups and write $J$ for the image of its stabilizer under the three determinants. Call a mode of dimension $n$ **active** if its coordinate copy of $k^\times$ is not contained in $J$. If none is active, the ordinary orbit is a single special-linear orbit. Otherwise choose an active mode and $b\in k^\times$ whose coordinate element is outside $J$.

Consider two experiments. Apply a uniformly random change of basis in this mode with determinant $1$ or $b$, respectively, using the action that substitutes the new arguments in the form. One may independently apply uniform determinant-one changes in the other modes. With this option the outputs are uniform on two distinct special-linear orbits by equal fibers. In both experiments ordinary tensor comparison to $T$ always accepts. Special-linear comparison distinguishes the cases perfectly. No knowledge of a witness is provided.

## 1. A measurement bound

One query returns a field element given by any linear functional of the presented tensor. For $t$ nonadaptive queries the total variation distance of the two transcripts is at most
$$
 \min\{1,(q-2)\rho_n^{-1}q^{(t-n^2)/2}\},\qquad
 \rho_n=|\mathrm{GL}_n(k)|/q^{n^2}.
$$
For adaptive queries the corresponding bound is
$$
 \min\{1,(q-2)\rho_n^{-1}q^{t-n^2/2}\}.
$$
The bounds include randomized measurements using shared distributions of coins. Thus at fixed field constant distinguishing advantage requires at least $n^2-O_q(1)$ nonadaptive field measurements or $n^2/2-O_q(1)$ adaptive measurements. For changes confined to this single mode, $n^2$ nonadaptive measurements suffice: the contraction map there is injective since a kernel would permit all determinants. Invert the resulting linear embedding of matrices into tensors.

The proof uses the matrix Gauss sum evaluated in [Li and Hu](https://arxiv.org/abs/1105.4513). Here is the needed argument. Fix a nontrivial additive character $\psi$ and any nontrivial multiplicative character $\chi$. Put
$$
 F(U)=\sum_{M\in\mathrm{GL}_n(k)}\chi(\det M)\psi(\operatorname{tr}(UM)).
$$
For singular $U$ right-multiply $U$ by a matrix fixing it and of arbitrary determinant, using its kernel. Substitution in the sum gives $F(U)=0$. For invertible $U$ substitution reduces the magnitude to that at the identity. Average $M$ under right multiplication by upper unitriangular matrices. Orthogonality in the strict upper entries of the multiplier kills all $M$ with a nonzero entry below the diagonal. Thus
$$
 F(I)=q^{n(n-1)/2}\left(\sum_{x\ne0}\chi(x)\psi(x)\right)^n.
$$
The inner magnitude is $\sqrt q$ by expanding its squared absolute value and summing over the ratio of the two nonzero variables. Therefore $|F(U)|=q^{n^2/2}$ for every invertible $U$.

Expand the two fixed-determinant probability measures by multiplicative character orthogonality. Their trivial terms cancel. Every additive Fourier coefficient of their difference, in the unnormalized sum convention for a measure, has magnitude at most
$$
 B=2(q-2)\rho_n^{-1}q^{-n^2/2}.
$$
It vanishes at every singular matrix frequency. Condition on the other two basis changes. Each tensor query becomes a linear functional of $M$. For fixed queries the transcript Fourier coefficients are sampled matrix coefficients. Parseval and Cauchy–Schwarz give total variation at most $q^{t/2}B/2$. For an adaptive tree every leaf is an affine fiber of the queries along that branch. Its indicator has Fourier expansion with sum of absolute coefficients one if nonempty, by averaging the characters of the annihilator. Each leaf probability difference is at most $B$, and there are at most $q^t$ leaves. Averaging over all conditioning proves both bounds.

There is also exact blindness. If the span of queried matrix frequencies contains only singular matrices, the two transcript laws coincide. This holds for observations of all tensor entries on any proper subspace of the changed argument. It holds branchwise for adaptive trees with the same span property on each branch.

## 2. A communication problem already present inside every active orbit

Suppose Alice and Bob hold additive shares of the target tensor and $T$ is public. Even if the target is promised ordinarily equivalent to $T$ by a single mode change, determining special-linear equivalence costs $\Omega(n^2\log q)$ bits of randomized communication for constant bounded error, for $n>2$. The same order holds in qubits with prior entanglement.

Indeed given matrices $A,B$ with $\det(A+B)\in\{1,b\}$, each party substitutes its own matrix in the chosen argument. Their resulting tensors add to the substitution of $A+B$ by linearity. This is exactly the two-case determinant communication problem of [Sherstov and Storozhenko, Theorem 1.6](https://arxiv.org/pdf/2410.20094#page=6). The orientation answer recovers the case by choice of $b$. This transfers their lower bound. On this single-mode promise the matching classical upper bound follows by sending the $n^2$ coordinates of the public linear left inverse applied to one share.

## 3. A concrete family and the limitation

Start with the scalar core $xyz$. Its determinant image consists of triples of product one. In *A decision reduction through tensors with exponentially large symmetry degree*, the seven-position construction preserves the entire image. Its symplectic half-dimension may be increased by any multiple of $q-1$ without changing the proof. Thus all three modes remain active at arbitrarily large equal dimensions for $q>2$ even though the hidden core has dimension one. For any one changed mode every proper restriction is statistically useless, while ordinary isomorphism is constant on the promise.

The lower bounds concern restricted observations or distributed input. A centralized algorithm can read all entries, form nonlinear invariants and submit arbitrary new tensors to an ordinary decision oracle. There is no lower bound on that oracle model here.
