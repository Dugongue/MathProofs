# Linear factors for matrix-valued Gaussian broadcasts

Let $T$ be a finite or countable tree of bounded degree. To each oriented edge $uv$ assign a real $k\times k$ matrix $M_{uv}$, with $M_{vu}=M_{uv}^{\mathsf T}$ and $\sup_{uv}\|M_{uv}\|\le\rho<1$. The Gaussian broadcast has marginal $N(0,I_k)$ at every vertex and transition
$$
 X_v\mid X_u=x\ \sim\ N(M_{uv}^{\mathsf T}x,\ I_k-M_{uv}^{\mathsf T}M_{uv}).
$$
Rooting for the purpose of specifying the law makes child transitions independent. Reversal of the corresponding bivariate normal leaves the prescription invariant, so it defines the same law at every root. Its block covariance $K_{uv}$ is the ordered product of the matrices along the path from $u$ to $v$.

**Theorem.** Suppose for every oriented edge $pu$,
$$
 \sum_{\substack{w\sim u\\w\ne p}} M_{uw}M_{uw}^{\mathsf T}\preceq I_k. \tag{1}
$$
Then this broadcast is a linear factor of independent Gaussian vertex labels conditional on the matrix environment. The same measurable rule works for every such environment, commutes with tree isomorphisms on every input, and is covariant under independent orthogonal changes of coordinates at the vertices. If the environment is a factor of independent labels, splitting the labels gives a joint factor of environment and state.

This is a sufficient condition at the matrix boundary, where equality can hold in (1). The covariance operator need not be bounded. The homogeneous scalar case on the $d$-regular tree recovers the exact threshold $|M_{uv}|\le(d-1)^{-1/2}$ of Backhausz and Virág. Their Proposition 12 and proof give the sharp obstruction in that case. [Backhausz–Virág, *Spectral measures of factor of i.i.d. processes*](https://arxiv.org/abs/1505.07412)

## Boundary information

Put $\delta=1-\rho^2>0$. Given all observations at depth $r$ in a forward subtree, their likelihood as a function of its root state has a positive semidefinite quadratic coefficient $J$, the information matrix. A branch that ends before the specified depth contributes zero. If the child supplies information $0\preceq J\preceq j I_k$, an edge with matrix $M$ transmits toward its parent the information
$$
 M J^{1/2}(I+J^{1/2}QJ^{1/2})^{-1}J^{1/2}M^{\mathsf T}
 \preceq \frac{j}{1+\delta j}\,MM^{\mathsf T},
 \qquad Q=I-M^{\mathsf T}M.
$$
The formula follows by integrating the Gaussian transition against the child's quadratic likelihood. It also holds for singular $J$ by continuity of Gaussian integration, or by completing the square with the invertible matrix $Q^{-1}+J$. For the inequality use $Q\succeq\delta I$, inverse monotonicity in the positive definite order, and $0\le x/(1+\delta x)\le j/(1+\delta j)$ for $x\in[0,j]$. An observed child transmits $MQ^{-1}M^{\mathsf T}\preceq\delta^{-1}MM^{\mathsf T}$ directly.

At each interior vertex the matrices from separate branches add because the observations in those branches are independent given its state. It follows from (1) and induction that the forward information at distance $r\ge1$ is bounded by $j_rI_k$ for $j_r=1/(\delta r)$. At an unrestricted root the sum over all neighbors of $M_{uw}M_{uw}^{\mathsf T}$ is at most $(1+\rho^2)I_k$, by using any one neighbor as the excluded parent and then restoring that term. This bound also holds for an isolated root. Thus observing the entire sphere of radius $r$ changes the root covariance from $I_k$ to $(I_k+J)^{-1}$, with
$$
 0\preceq I_k-(I_k+J)^{-1}
 \preceq \frac{1+\rho^2}{\delta r}\,I_k. \tag{2}
$$
All statements apply also to a finite tree and to an empty observation sphere.

## A root-free factor

For each ordered edge define $R_{uv}=I_k-M_{uv}M_{uv}^{\mathsf T}$ at its initial endpoint. Define $H$ on $\ell^2(V(T);\mathbb R^k)$ by the blocks
$$
 H_{uu}=I_k+\sum_{v\sim u}(R_{uv}^{-1}-I_k),\qquad
 H_{uv}=-R_{uv}^{-1}M_{uv}\quad(u\sim v),
$$
with other off-diagonal blocks zero. The identity $R_{uv}^{-1}M_{uv}=M_{uv}R_{vu}^{-1}$ makes $H$ self-adjoint. Bounded degree and $\delta>0$ give a uniform upper bound on its operator norm. On a finite connected subtree the corresponding precision matrix follows by multiplying the Gaussian transition densities from any root. In particular the off-diagonal and diagonal formulas follow from the identities above and
$M_{uv}R_{vu}^{-1}M_{uv}^{\mathsf T}=R_{uv}^{-1}-I_k$.
For a finite ball $\Lambda$, include its adjacent exterior vertices in this finite calculation. The conditional law in $\Lambda$ given those exterior states has covariance $H_\Lambda^{-1}$, where $H_\Lambda$ is the principal compression. Each $H_\Lambda$ is positive definite, so $H$ is positive on finitely supported vectors, hence positive.

Take increasing balls exhausting the tree. For every vertex $u$ in a fixed finite set, the exterior eventually lies outside an arbitrarily large sphere centered at $u$. By the spatial Markov property, conditioning on that sphere shields $u$ from the exterior. The variance removed by the exterior is therefore at most that removed by the sphere, by the covariance decomposition for Gaussian conditional expectation. Equation (2) gives convergence of the diagonal covariance blocks of $H_\Lambda^{-1}$ to those of $K$. On a fixed finite set, $K-H_\Lambda^{-1}$ restricted to that set is positive semidefinite as a difference of unconditional and conditional covariances. Cauchy–Schwarz gives entrywise convergence on that set.

For finitely supported $f$, the variational formula for a positive self-adjoint operator gives
$$
 \|H^{-1/2}f\|_2^2
 =\sup_{g\ {\rm finitely\ supported}}
     \big(2\langle f,g\rangle-\langle g,Hg\rangle\big)
 =\sum_{u,v} f_u^{\mathsf T}K_{uv} f_v.
$$
For the first equality the supremum over all vectors gives the spectral integral of the reciprocal, allowing infinity. This follows by completing the square for $H+\eta I$, then letting $\eta\downarrow0$, and finite support is dense since $H$ is bounded. For the second equality, maximizing over one ball gives the conditional covariance form for $H_\Lambda^{-1}$, and the preceding limit applies. Thus $H^{-1/2}e_{v,i}$ belongs to $\ell^2$ for every coordinate vector.

With independent standard normal $k$-vectors $Z_u$, output at $(v,i)$ the white-noise pairing of $H^{-1/2}e_{v,i}$ with $Z$, using limits of sums over graph balls about $v$. The limit exists almost surely because the independent centered shells have summable variances. The sampler is linear in the Gaussian labels as an $L^2$ random variable. Use the zero vector if any coordinate limit fails at that vertex. Polarizing the variational formula gives the exact target covariance, and the output is jointly Gaussian as a limit of linear combinations in $L^2$. Regularized coefficients from $(H+\eta I)^{-1/2}$ converge to the required coefficients by the spectral theorem. For each $\eta>0$, polynomial approximation computes these regularized matrix entries as limits of functions of finite neighborhoods. This proves measurability without choosing a root. Graph isomorphisms and orthogonal frame changes conjugate $H$ and its regularizations. The finite ball sums, their limits and the zero fallback therefore have the claimed covariance on every input.

## A noncommuting example

On the 3-regular tree, label the three incident edges distinctly at every vertex by colors $1,2,3$. Take $k=2$ and put $M_i=\sqrt{2/3}\,P_i$, where $P_i$ projects onto a unit direction at angle $0^\circ,60^\circ,120^\circ$, respectively. The largest eigenvalue of the sum of any two distinct $P_i$ is $1+1/2=3/2$, so (1) holds at equality in a direction at every oriented edge. All edge norms are $\sqrt{2/3}>1/\sqrt2$, and distinct edge projections do not commute. The result gives the conditional linear factor on this fixed marked tree.

## Scalar recurrence in Lean

The matrix broadcast theorem has a written proof. Lean verifies this scalar bound for the boundary-information recursion with the standard axioms propext, Classical.choice and Quot.sound.

```lean
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace GaussianBroadcast

theorem boundaryInformationRecurrence (delta : ℝ) (information : ℕ → ℝ)
    (hdelta : 0 < delta) (hnonnegative : ∀ n, 0 ≤ information n)
    (hstart : information 0 ≤ 1 / delta)
    (hstep : ∀ n, information (n + 1) * (1 + delta * information n) ≤ information n) :
    ∀ n : ℕ, information n ≤ 1 / (delta * ((n : ℝ) + 1)) := by
  intro n
  induction n with
  | zero => simpa using hstart
  | succ n ih =>
    let bound : ℝ := 1 / (delta * ((n : ℝ) + 1))
    have hbound : 0 < bound := by dsimp [bound]; positivity
    have hinformation : 0 ≤ information n := hnonnegative n
    have hden : 0 < 1 + delta * information n := by positivity
    have hboundDen : 0 < 1 + delta * bound := by positivity
    have hcompare : information n / (1 + delta * information n) ≤
        bound / (1 + delta * bound) := by
      apply (div_le_div_iff₀ hden hboundDen).2
      change information n ≤ bound at ih
      nlinarith
    calc
      information (n + 1) ≤ information n / (1 + delta * information n) :=
        (le_div_iff₀ hden).2 (hstep n)
      _ ≤ bound / (1 + delta * bound) := hcompare
      _ = 1 / (delta * (((n + 1 : ℕ) : ℝ) + 1)) := by
        have hn1 : 0 < (n : ℝ) + 1 := by positivity
        have hn2 : 0 < (n : ℝ) + 1 + 1 := by positivity
        rw [Nat.cast_add, Nat.cast_one]
        dsimp [bound] at hboundDen ⊢
        field_simp [ne_of_gt hdelta, ne_of_gt hn1, ne_of_gt hn2, ne_of_gt hboundDen]

end GaussianBroadcast
```
