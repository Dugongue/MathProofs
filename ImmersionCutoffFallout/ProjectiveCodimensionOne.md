# A sharp codimension-one cutoff for immersion into complex projective space

**Theorem.** For every $n\ge4$, deciding whether a closed simply connected smooth $(2n-1)$-manifold admits an immersion into $\mathbb{CP}^n$ is c.e.-complete, already on one oriented homotopy type. In dimensions at most five the same variable-map problem is decidable. The map to projective space is part of the existential quantifier. Epelbaum's decision theorem in odd codimension concerns an immersion in a specified homotopy class. [Epelbaum, Theorem 1.1](https://arxiv.org/abs/2406.07788)

Write $a=n+1$, and let $H$ denote the complex line generator. The Euler sequence gives the reduced stable real tangent class of $\mathbb{CP}^n$ as $a\,r(H-1)$, where $r$ is realification. Each integral class $v\in H^2(M;\mathbb Z)$ is represented by a map to $\mathbb{CP}^n$ because $\dim M<2n$. In codimension one the oriented normal line is trivial. Thus the condition for that map is the stable equality
$$
 \nu_M + a\,r(L_v-1)=0.
$$
Stable cancellation in rank $2n>\dim M$ and Hirsch–Smale then give the genuine immersion. [Hirsch, Immersions of manifolds](https://escholarship.org/uc/item/65z793m5)

## The hard family

Use the geometric construction for the closed Euclidean cutoff with auxiliary row parameter $c=2$ and source dimension $m=2n-1$. This auxiliary use describes a wedge of two-spheres with four-cells attached by $K$ times fixed sums of off-diagonal Whitehead products, and the realization of top-sphere normal classes on actual source manifolds by normal surgery. It places no rank-two condition on the immersion sought here. Denote the complex by $X$. As in the closed construction, the source has variable spheres sent to the wedge axes, and row slices on which a square of a degree-two class with variable values $v_i$ evaluates to $2K Q_j(v)$. All smooth outputs are homotopy equivalent to one base. The stable normal family $\eta_t$ factors through the top quotient and can take arbitrary top coordinates divisible by a fixed period there. [Geometric realization and source certificates](../PortfolioTopTenAudit/ImmersionCutoff-repaired.md)

Let $\epsilon=1$ if $a$ is even, and $\epsilon=2$ if $a$ is odd. Prescribe
$$
 \langle p_1(\eta_t),j\rangle=-2K a\epsilon^2 b_j(t)
$$
on each row, enlarging $K$ to meet the required stable Pontryagin and $G/O$ periods. This changes neither the fixed dimension nor the fixed source homotopy type as $t$ varies. If an immersion exists, its map class $v$ satisfies $p_1(\nu_M)+a v^2=0$. On each variable sphere $\nu_M$ is stably trivial, and the degree-two stable equality forces $a v_i\equiv0\pmod2$. Hence $v_i=\epsilon x_i$ for integers $x_i$. Evaluate the Pontryagin equation on the rows and cancel $2K a\epsilon^2$ to get $Q_j(x)=b_j(t)$.

Conversely from a solution prescribe $v_i=\epsilon x_i$ on $X$. The stable class $\eta_t+a\,r(L_v-1)$ vanishes on its wedge since $a\epsilon$ is even and $\pi_2BSO\cong\mathbb Z/2$. It therefore factors through the top wedge, and each top coefficient is zero by its first Pontryagin value because $p_1$ is injective on $\pi_4BSO$. Pull this equality back to the output manifold. The line class is represented by a projective map there, and the stable cancellation proves existence. Use the effective smooth-manifold enumeration and normal comparison from the closed construction. Existence is c.e. by enumerating integral degree-two classes and finite stable comparison homotopies.

## The dimensions below seven

On a finite complex of dimension at most five a stable spin real bundle is classified by its degree-four spin characteristic class: the first nonzero homotopy group of $B\mathrm{Spin}$ is $\pi_4=\mathbb Z$, and the degree-four class identifies the Postnikov section through degree five. For a closed simply connected source of odd dimension at most five, $H^4(M;\mathbb Z)=0$, by dimension or Poincaré duality. Thus the sum $\nu_M+a\,r(L_v-1)$ is stably zero if and only if it is spin. Its second Stiefel–Whitney class is $w_2(\nu_M)+a v\bmod2$. Decide this by a linear test of the image of integral $H^2$ modulo two. In dimension five the target is $\mathbb{CP}^3$, so $a=4$ and the condition is precisely that the source be spin. This establishes the claimed cutoff. [Bott periodicity and the stable spin class](https://doi.org/10.1515/9781400881826)
