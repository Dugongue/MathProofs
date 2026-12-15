# Uniform limits with exact spherical curvature moments

On the unit round sphere use normalized area $d\sigma$, the Laplacian $\Delta=\operatorname{div}\nabla$, and the $L^2$ projection $\Pi_N$ onto the harmonics of degrees at most $N$. For a positive smooth function $w$ the metric $w^{-2}g_0$ has curvature
$$
 H(w)=w^2+w\Delta w-\lvert\nabla w\rvert^2
     =w^2+\tfrac12\Delta(w^2)-2\lvert\nabla w\rvert^2.
$$
A spherical polynomial is the restriction to the sphere of a real polynomial in three coordinates.

**Theorem.** Let $K,w$ be smooth real functions with $w>0$. The following conditions are equivalent.

1. $K\le H(w)$ pointwise.
2. For every positive sequence $\epsilon_N\to0$ there are positive spherical polynomials $w_N$ with
$$
 \|w_N-w\|_\infty<\epsilon_N,\qquad \Pi_N H(w_N)=\Pi_N K
 \quad\text{for every }N\ge1.
$$
3. There are positive smooth functions $w_j$ converging uniformly to $w$ and integers $N_j\to\infty$ such that $\Pi_{N_j} H(w_j)=\Pi_{N_j}K$.

Thus the inequality describes precisely the possible smooth positive limiting factors under exact finite moment constraints. The polynomial degree in condition 2 may depend on $N$ and the requested accuracy. No common linear bound is asserted. Realization by the limiting metric itself requires equality $K=H(w)$. For example, $w=1$ satisfies the inequality for $K=-1$, while Gauss–Bonnet excludes a metric of constant curvature minus one on the sphere.

## 1. Necessity

Condition 2 implies condition 3. Assume condition 3. Testing the constant harmonic gives
$$
 2\int\lvert\nabla w_j\rvert^2\,d\sigma=\int(w_j^2-K)\,d\sigma.
$$
The right side is bounded. Along a subsequence $w_j$ therefore converges weakly in $H^1$ to its uniform limit $w$. Fix any nonnegative spherical polynomial $\phi$. Its degree eventually lies in the matched range. Integration by parts gives
$$
 \int \phi K\,d\sigma
 =\int(\phi+\tfrac12\Delta\phi)w_j^2\,d\sigma
  -2\int\phi\lvert\nabla w_j\rvert^2\,d\sigma .
$$
Multiplication by $\sqrt\phi$ preserves weak $L^2$ convergence of the gradients. Lower semicontinuity of their squared norm and uniform convergence of the first term imply
$$
 \int\phi K\,d\sigma\le\int\phi H(w)\,d\sigma .
$$
Every continuous nonnegative function is a uniform limit of squares of spherical polynomials by polynomial approximation of its square root. Thus the inequality holds for every nonnegative continuous test. Continuity of $K$ and $H(w)$ proves condition 1.

## 2. Exact matching near a strict upper bound

Fix $N$ and a smooth positive $v$ such that
$$
 D=H(v)-K>0 .
$$
We prove that every uniform neighborhood of $v$ contains a positive spherical polynomial matching $\Pi_N K$. We use an oscillatory construction related to [Polynomial completion](Completion.md), with the measurement degree held fixed.

Let $V$ be the range of $\Pi_N$. Choose a closed $L^2$ ball $B$ about zero in $V$ of radius $r>0$ small enough that $D+h>0$ everywhere for every $h\in B$. This is possible by finite dimensionality. Let $x_1,x_2,x_3$ be the ambient coordinate functions. Since $\sum_i\lvert\nabla x_i\rvert^2=2$, put
$$
 a_h=\sqrt{(D+h)/2},\qquad
 v_{j,h}=v+\frac{a_h}{j}\sum_{i=1}^3\cos(jx_i).
$$
In each fixed smooth norm the $a_h$ vary in a compact set. Hence $v_{j,h}\to v$ uniformly over $h\in B$, and
$$
 \nabla v_{j,h}=\nabla v-a_h\sum_i\sin(jx_i)\nabla x_i+O(j^{-1})
$$
uniformly in the same parameters.

For every fixed polynomial test $\phi$ we obtain
$$
 \int\phi\lvert\nabla v_{j,h}\rvert^2\,d\sigma
 =\int\phi\left(\lvert\nabla v\rvert^2+
          \tfrac12 a_h^2\sum_i\lvert\nabla x_i\rvert^2\right)d\sigma+o(1)
$$
uniformly on $B$. Indeed every oscillatory term after expansion has phase $jx_i$, $2jx_i$ or $j(x_i\pm x_l)$ with $i\ne l$. Each underlying linear function is a nonzero multiple of a height after rotation. Its pushforward of a smooth amplitude times area has an integrable density by latitude integration. The Riemann–Lebesgue lemma gives decay, uniformly for compact families of amplitudes by a finite net in $L^1$.

Pairing the other two terms of $H(v_{j,h})$ with $\phi$ amounts to integrating $v_{j,h}^2$ against $\phi+\Delta\phi/2$. They converge uniformly to the corresponding terms for $v$. Consequently the limiting expression against each test is the integral of
$$
 \phi(H(v)-2a_h^2)=\phi(K-h).
$$
Taking a finite orthonormal basis of $V$ gives
$$
 \sup_{h\in B}\left\|h+\Pi_N(H(v_{j,h})-K)\right\|_2\longrightarrow0 .
$$

First fix $j$ so large that this supremum is below $r/3$, all $v_{j,h}$ are positive, and each lies within half the desired tolerance of $v$. Now put $W_h=\Pi_L v_{j,h}$ for one common sufficiently large integer $L$. These projections approximate the family uniformly in $C^2$, since the family at fixed $j$ is bounded in $H^5$, harmonic tails tend uniformly to zero in $H^4$, and $H^4$ embeds in $C^2$. We can therefore keep $W_h$ positive and within the desired tolerance of $v$ while making
$$
 \sup_{h\in B}\left\|h+\Pi_N(H(W_h)-K)\right\|_2<r.
$$
The vector inside the norm depends continuously on $h$. Brouwer’s theorem gives a fixed point of this map from $B$ to itself, which means exactly $\Pi_N H(W_h)=\Pi_N K$. This proves the strict case.

## 3. Passing from the weak inequality to strict inequalities

Suppose now that $K\le H(w)$. For any $t>0$ set $v_t=\sqrt{w^2+t}$. The second expression for curvature gives the pointwise identity
$$
 H(v_t)-H(w)=t+\frac{2t}{w^2+t}\lvert\nabla w\rvert^2>0 .
$$
Thus $H(v_t)>K$ everywhere. Given $N$ choose $t$ small enough that $v_t$ is within $\epsilon_N/2$ of $w$ uniformly. Section 2 supplies a positive polynomial within $\epsilon_N/2$ of $v_t$ with precisely the required moments through degree $N$. This proves condition 2 and completes the equivalence.
