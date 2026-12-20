# A convergent cubic completion

For a prescribed bidegree $(1,2)$ coefficient tensor $S$ write $C(S)$ for the minimum symmetric border rank among **actual full homogeneous cubics** with the specified coefficients. All other bidegrees may be chosen once. The entire sum of cubes must then converge to that fixed polynomial.

**Theorem.** For the graph construction of [Symmetric matrix slices](Gap.md),

$$
m+\tau\le \underline R_{1,2}(S)\le C(S)\le m+\tau+3.
$$

Thus deciding the threshold for minimum border Waring rank of a completion is NP-hard, with arbitrary polynomial additive gaps and the same relative gaps below $250/249$. The no case is robust to a fixed relative perturbation of the prescribed array.

**Proof.** Projection of a convergent sum of cubes gives the lower comparison. For the upper bound use the same cover and subtraction as in the transfer theorem. Complete each subtracted square $p_i(x)(y_i+d_i y_z)^2$ by the single cube

$$
\big(p_i(x)/3+y_i+d_i y_z\big)^3.
$$

Similarly complete $a_0(x)y_z^2$ with one cube. The remaining required polynomial is $2y_z\sum_{j=1}^t a_j(x)b_j(y)$ with $t\le\tau$. A full completion of this part is

$$
y_z\sum_{j=1}^t (a_j(x)+b_j(y))^2.
$$

The two extra types of terms have bidegrees $(2,1)$ and $(0,3)$, both free.

For any linear forms $h_1,\ldots,h_t$, the cubic $w\sum h_j^2$ has symmetric border rank at most $t+2$. To see this, choose a real $(t+1)\times t$ matrix $P$ with orthonormal columns spanning the orthogonal complement of the all-ones vector. Put $u_i=\sum_j P_{ij}h_j$. Then $\sum_i u_i=0$ and $\sum_i u_i^2=\sum_j h_j^2$. Hence

$$
\lim_{\epsilon\to0}
\frac{\sum_{i=1}^{t+1}(w+\epsilon u_i)^3-(t+1)w^3}{3\epsilon^2}
=w\sum_j h_j^2.
$$

Scalar coefficients can be absorbed by complex cube roots. This cancels the divergent terms in the full polynomial. Adding the three budgets proves the claim.

For $b$ disjoint graph copies with a shared $y_z$, the interval becomes $[b(m+\tau),b(m+\tau)+3]$. In particular four copies suffice for exact recovery by taking the floor after division by four and subtracting $m$. For the robust gap in [the transfer theorem](Gap.md) use $s=r+3$ and the same $\gamma'>\gamma$. Projection of any completion still gives the lower bound on the perturbed prescribed array, while $\gamma'r>\gamma(r+3)$ for all sufficiently large $r$.

The chosen completion depends on a cover. This proves hardness when the unspecified coefficients are existentially quantified. It leaves the complexity of testing an entirely specified cubic unresolved here.