# A local quadratic criterion for coupled actions

This proves a reduction of the character inequality to smaller quadratic inequalities on **kernels**. The two projections of the group need not be injective, and the restrictions of the character may split. We use the notation of [the coupling theorem](Gluing.md).

## 1. The quadratic quantity

For a set $I$, write $G=S_I$ and use the finite group algebra with involution $g^*=g^{-1}$ and coefficient trace $\tau(x)=x_1$. For a Hermitian matrix $B$ on $I$, and an irreducible character $\theta$ of $N\le G$, put
$$
 T_B=\sum_{g\in G} b(g)g^{-1},\qquad
 p_\theta=\frac{\theta(1)}{|N|}\sum_{g\in N}\theta(g)g,\qquad
 Q(B,N,\theta)=\frac{\tau((p_\theta T_B p_\theta)^2)}{\tau(p_\theta)} .
$$
Here $b(g)=\prod_{i\in I}B_{i,g(i)}$. The projection $p_\theta$ uses the conjugate isotypic convention. The projections for $N$ are orthogonal, sum to the identity and have traces $\theta(1)^2/|N|$. This $Q$ is the self-form of [Yair Lavi's generalized quadratic inequality, equation (1.2)](https://hexagonmath.org/pdf/2612.01158v1#page=2).

Let $H\le S_I\times S_J$, with $I,J$ disjoint. For each side $U$, put
$$
  N_U=H\cap S_U
$$
where $S_U$ fixes the other side pointwise. Write $\chi|_{N_U}=\sum_\theta m_{U,\theta}\theta$ for an irreducible character $\chi$ of $H$, and put $w_{U,\theta}=m_{U,\theta}\theta(1)/\chi(1)$.

**Theorem.** For Hermitian $A$ one has
$$
 |L(H,\chi;A)|^2
 \ \le\prod_{U=I,J}
     \left(\sum_\theta w_{U,\theta} Q(A[U],N_U,\theta)\right).
 \tag{1}
$$
For positive semidefinite $A$, it therefore suffices that the two weighted means satisfy the quadratic upper bounds $P(A[U])^2$. Even these bounds are only needed on the specific restrictions that occur.

**Proof.** Work in the tensor product algebra with product trace $\tau$. Write $e=p_\chi$ for the central idempotent in the subgroup algebra and $\phi(Z)=\tau(eZ)/\tau(e)$. This is a positive unital functional by traciality. Since $H$ preserves the two sets, the off-diagonal blocks do not occur on the left of (1). In particular
$$
 L(H,\chi;A)=\phi(T_{A[I]}\otimes T_{A[J]}).
$$
Each $p_\theta$ on either side commutes with $e$ because it belongs to the algebra of $H$. Thus in this expression we may replace each $T_{A[U]}$ by its block diagonal part
$$
 X_U=\sum_{\theta\in\operatorname{Irr}N_U}p_\theta T_{A[U]}p_\theta .
$$
Indeed insert the identity as a sum of projections on both sides of a factor and move one projection around the trace. The other factor acts on the opposite set and commutes with these projections. Orthogonality kills the unequal pairs. Hermitian symmetry gives $X_U^*=X_U$, so Cauchy–Schwarz gives
$$
  |\phi(X_I\otimes X_J)|^2
       \le\phi(X_I^2\otimes1)\phi(1\otimes X_J^2).
$$
On the algebra of side $U$, the functional $\phi$ is the convex combination of $\tau(p_\theta\,\cdot\,)/\tau(p_\theta)$ with weights $w_{U,\theta}$. This follows on each group basis element by restricting $\chi$ to $N_U$, with all basis elements outside $N_U$ giving zero. Applying this to $X_U^2$ yields exactly (1). For positive semidefinite $A$ finish with Lieb's block inequality.

## 2. Scope

* Trivial $N_U$ costs only $Q=P(|A[U]|^{\circ 2})$, so that side is covered by [Zhang's inequality](https://arxiv.org/pdf/2612.07595#page=2) in arbitrary degree. With two trivial kernels we recover the two faithful restrictions argument.
* For example, using [Lavi's reported result in orders at most five](https://hexagonmath.org/pdf/2612.01158v1#page=1) as an external premise gives the character inequality for every subgroup of $S_5\times S_5$ in disjoint action. It also permits one invariant part of size at most five paired with a part of arbitrary size whenever restriction to the **small** part is faithful, since the kernel supported on the large part is then trivial. That finite-order premise uses certificates in the cited work. The proof of (1) uses none.
* Any upper bound $T_{A[U]}\preceq P(A[U])1$ for a positive semidefinite input also suffices on that side. Indeed $T_{A[U]}\succeq0$ by its Gram representation, and compression to a projection preserves the interval.

Equation (1) uses squares of compressions. Replacing a bound on these squares by a bound only on the corresponding first moments would reverse the useful direction of Cauchy–Schwarz. Thus an unrestricted iteration of (1) to many factors requires additional input.
