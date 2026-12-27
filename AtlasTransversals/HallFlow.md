# A determinant condition for two-and-a-half-dimensional Hall flow

ProofAtlas 438 asks for global smoothness or a singularity for unrestricted data. We prove a sufficient condition using both eigenvalues of a spatial derivative matrix, allowing arbitrarily large initial gradient norms. For comparison see the [small magnetic field theorem](https://arxiv.org/abs/1912.09194) and [component regularity criteria](https://arxiv.org/abs/2206.12026). The unrestricted case is unresolved here.

On the plane let $u,B$ have three components, $\partial_3=0$, $\nabla\cdot u=\nabla\cdot B=0$, $j=\nabla\times B$ and

$$
\begin{aligned}
\partial_t u+u\cdot\nabla u+\nabla p &= B\cdot\nabla B+\nu\Delta u,\\
\partial_t B+u\cdot\nabla B+h\nabla\times(j\times B)&= B\cdot\nabla u+\eta\Delta B .
\end{aligned}
$$

Take $\nu,\eta>0$, $h\ne0$ and smooth data in every nonnegative integer Sobolev space. Put $U=(u,B)$, $\mu=\min(\nu,\eta)$ and

$$
G_{ik}=\int_{\mathbb R^2}\partial_i U\cdot\partial_k U,\qquad
d=\det G,\qquad M=\|U\|_2^2,\qquad i,k\in\{1,2\}.
$$

**Theorem.** There are absolute constants $c,C>0$ such that the solution is unique and global if

$$
|h|^4 d(0)\exp(CM(0)/\mu^2)<c\mu^4.
$$

At any finite maximal smooth time $T$ one necessarily has

$$
\liminf_{t\uparrow T}|h|^4 d(t)\ge c\mu^4.
$$

Thus the weak direction need not stay fixed in a test for continuation. The determinant is joint in the fields. Small determinants for the two separate matrices do not imply the hypothesis if their principal directions differ.

## Differential estimate

Integration against the fields gives

$$
M'+2\mu\operatorname{tr}G\le0
$$

by divergence freedom and $(j\times B)\cdot j=0$. Whenever the fields are not both zero, $G$ is positive definite since a square-integrable function constant along a direction vanishes. Zero data at any time give the zero forward solution.

Fix an instant and take an oriented orthonormal eigenbasis of the plane, with derivatives $\partial_i$ in this frame for this estimate only. Write

$$
E_i=\|\partial_i U\|_2^2,\quad E_1\le E_2,\quad E=E_1+E_2,\quad
D_i=\|\nabla\partial_i U\|_2^2,\quad R_i=D_i/E_i.
$$

Using derivatives in the frozen frame, Jacobi's determinant formula gives $(\log d)'=\sum_i E_i'/E_i$, including at equal eigenvalues. No derivative of the frame occurs.

The key mixed estimate is

$$
\||\nabla U|\,|\partial_i U|\|_2
\le 2 E^{1/4}D_1^{1/4} E_i^{1/4}D_i^{1/4}
\le C d^{1/4}R_1^{1/4}R_i^{1/4}\sqrt{E_i}.
$$

Indeed bound the first squared factor by its supremum in direction one, the second by its supremum in direction two, then integrate the product of the two one-variable functions. The one-dimensional inequality $\sup|f|^2\le2\|f\|_2\|f'\|_2$ and Cauchy–Schwarz give the first bound. For the second use $EE_1\le2d$. The choice of the weaker direction for the first supremum works for **both** derivatives simultaneously.

Differentiate each equation once and test by its corresponding derivative. The undifferentiated transports cancel in the sum. The remaining transport and stretching terms are bounded by $C\int|\nabla U||\partial_i U|^2$. After integration by parts for curl, the Hall contribution involving $(\partial_i j)\times B$ vanishes. The other contribution costs at most $C|h|\int|\nabla U||\partial_i U||\nabla\partial_i U|$. Hence

$$
\frac{E_i'}{2E_i}+\mu R_i
\le C d^{1/4}R_1^{1/4}R_i^{1/4}
+C|h|d^{1/4}R_1^{1/4}R_i^{3/4}.
$$

Summing, using weighted arithmetic-geometric means and Young's inequality, yields

$$
(\log d)' +\mu(R_1+R_2)\le (C/\mu)\sqrt d
\quad\text{whenever}\quad |h|^4 d<c\mu^4
$$

for sufficiently small absolute $c$. Also $\int_0^t\sqrt d\le M(0)/(4\mu)$ by the energy inequality. Thus the initial condition prevents a first exit by continuity.

## Continuation

On any interval where the determinant stays below the threshold the same estimates without division by $E_i$, followed by summation, give

$$
E'\le C E \left(d^{1/4}\sqrt{R_1+R_2}
+|h|d^{1/4}(R_1+R_2)\right).
$$

The logarithmic estimate alone contains a possible loss when $d$ tends to zero. To obtain an upper bound on $E$, use the following weighted version instead. At the start of the interval choose the eigenframe there, **keep it fixed**, and let $\lambda=E_2(0)/E_1(0)\ge1$ with time translated to that start. Set

$$
W=\lambda E_1+E_2,\qquad Z=\lambda D_1+D_2.
$$

The mixed estimate in this fixed frame still holds in its first form with $E=\operatorname{tr}G$, regardless of subsequent off-diagonal entries. As $D_1\le Z/\lambda$, it gives

$$
\||\nabla U|\,|\partial_i U|\|_2
\le C\lambda^{-1/4} W^{1/4} Z^{1/4} E_i^{1/4}D_i^{1/4}.
$$

Multiply the differentiated energy inequalities by the weights $\lambda,1$ and sum. Hölder for these two weighted terms yields

$$
W'/2+\mu Z\le C\lambda^{-1/4}W\sqrt Z+
C|h|\lambda^{-1/4}\sqrt W\,Z.
$$

While $|h|^4W^2/\lambda$ is below an absolute small multiple of $\mu^4$, absorption gives

$$
W'+\mu Z\le (C/\mu)\lambda^{-1/2}W^2.
$$

For a bound with integrable coefficient, estimate the transport terms separately by the ordinary planar inequality

$$
\int |\nabla U||\partial_i U|^2 \le C\sqrt E\sqrt{E_i D_i}.
$$

Using this estimate instead of the first term of the weighted bound gives $W'+\mu Z\le(C/\mu)E W$ under the same smallness condition, after reducing the threshold if needed. Since $W(0)^2/\lambda=4d(0)$, Gronwall and $\int E\le M(0)/(2\mu)$ prevent a first exit and bound $W$ and $\int Z$ globally on the lifespan, by adjusting $c,C$ in the theorem.

For clarity, these bounds prevent high Sobolev breakdown. For integer $k\ge3$ the transport commutators after top-order cancellation cost at most $C_k\|\nabla U\|_\infty\|U\|_{H^k}^2$. The Hall commutator at order $l$, $1\le l\le k$, after moving curl and dropping its orthogonal term, costs at most

$$
C_k|h|\|\nabla U\|_4\|\nabla^l U\|_4\|\nabla^{l+1}U\|_2 .
$$

Indeed each product has two derivatives of orders between one and $l$ summing to $l+1$ before the final factor, so interpolate in $L^4$ between those endpoints. The same interpolation gives an alternative bound $C_k\|\nabla U\|_2\|\nabla^l U\|_4^2$ for the transport terms, by interpolating all three derivative factors between orders one and $l$ using endpoint spaces $L^2,L^4$ with total interpolation weight two at the upper endpoint. At $l=1$ use Hölder directly. Thus the planar $L^4$ inequality and absorption give

$$
\frac{d}{dt}\|U\|_{H^k}^2
\le C_{k,\mu,h}\left(E+\|\nabla U\|_4^4\right)\|U\|_{H^k}^2 .
$$

The coefficient is integrable by $\|\nabla U\|_4^4\le C E Z$. The usual smooth local theory applies here. In particular the same estimates with Sobolev embedding provide a uniform local bound on Fourier truncations, and the difference energy estimate gives uniqueness since the leading Hall difference crossed with the undifferenced field cancels, leaving a term bounded by $|h|\|j\|_\infty\|\delta B\|_2\|\nabla\delta B\|_2$. This yields continuation.

Finally if a finite maximal time existed, the fixed-frame argument could start at any $t<T$ using only $\int_t^T E$ in the exponential. This integral tends to zero by the original energy inequality. The contrapositive gives the stated lower limit, with the same decreased absolute $c$.

## Large gradients and the remaining issue

Take two fixed smooth compactly supported profiles $\phi,\psi$ with nonzero second derivatives in the second variable. For either field use horizontal components

$$
A(\partial_2\phi,-\delta\partial_1\phi)(\delta K x_1,K x_2)
$$

with the corresponding profile, and allow vertical components of the form $A f(\delta K x_1,K x_2)$ with fixed smooth compactly supported $f$. Then $M(0)=O(A^2/(\delta K^2))$, and the directional energies in these coordinates are $O(A^2\delta)$ and of order $A^2/\delta$, respectively. Thus $d(0)=O(A^4)$ by the diagonal product bound. Fix $A>0$ sufficiently small and take $K=\delta^{-1}$ as $\delta$ decreases to zero. Both fields can have unbounded gradient norms within this family of global solutions.

The energy inequality controls the time integral of the square root of the determinant. It does not force that determinant below the continuation threshold before every possible finite endpoint.
