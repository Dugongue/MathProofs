# Joint twist probabilities in integral Drinfeld centers

The [Etingof–Nikshych–Ostrik question](https://arxiv.org/abs/0809.3031) asks in particular whether every integral fusion category is weakly group-theoretical. We give a necessary test on the center of any such category and a small-orbit sufficient condition. The test keeps one rational quadratic space for all the prime comparisons. It does not assume a braiding on the original category.

Let $\mathcal C$ be an integral fusion category over $\mathbb C$ of dimension $D>1$ and rank $r$. Use its pseudo-unitary spherical structure. In its Drinfeld center write $d_X,\theta_X$ for dimensions and twists of simple labels and $0$ for the unit. The center is integral by forgetting, and has dimension $D^2$. Let $s=S/D$ be its normalized modular matrix with positive first column and $T$ the twist matrix. We use the standard modular identities and cyclotomic Galois action as in [Azzouz, Burciu, Dong and Palcoux, §3](https://hexagonmath.org/pdf/2612.01778v1) and [Burciu, Dong and Palcoux, §3](https://hexagonmath.org/pdf/2611.00233v3). No cube-free or simplicity assumption is used here. In particular Galois acts by permuting the characters $S_{XY}/d_Y$ indexed by $Y$. It preserves their formal codegrees $D^2/d_Y^2$, hence their positive dimensions, fixes the unit and preserves twist orders by the Galois square action. Thus a Galois automorphism of $S$ permutes its columns, or equivalently its rows, with no signs.

Put probability $d_X^2/D^2$ on each label. Let $b$ be the number of Galois orbits of labels with twist one, including the unit. An event $A$ on primes $J$ depends only on the valuations of the twist order at those primes. Below we use events excluding the all-zero valuation pattern. Write $a_A=\Pr(A)$.

**Theorem.** There are simultaneous vectors $w_A$ in one rational positive definite space of dimension $b-2$ such that for events on disjoint prime sets
$$
 \langle w_A,w_B\rangle=\Pr(A\cap B)-\frac r{r-1}a_Aa_B.
 \tag{1}
$$
Their squared lengths are at most $a_A-r a_A^2/(r-1)$. In particular, if $k$ positive-probability events on pairwise disjoint prime sets have every right side of (1) strictly negative, then $b\ge k+1$. This applies when no two of the events occur together. If $b=3$, the product of the three right sides around any triangle of disjoint prime sets must be nonnegative. Moreover **$b\le2$ forces $\mathcal C$ to be pointed**, hence weakly group-theoretical.

## Two distinguished vectors

Let $F$ forget the half-braiding and let $K$ denote induction, the adjoint to $F$. Write $m_X=[K(\mathbf1):X]$. We have
$$
 m_0=1,\quad \sum d_Xm_X=D,\quad \sum m_X^2=r,\quad Tm=sm=m .
$$
Indeed $F K(\mathbf1)=\bigoplus_{Y\in\operatorname{Irr}(\mathcal C)}Y\otimes Y^*$, giving the first three facts by adjunction. For the last identities use [Ng–Schauenburg, equation (5.4)](https://arxiv.org/pdf/0806.2493) at object $\mathbf1$ with rotation index one. The unit row gives $\sum d_X\theta_X m_X=D$ since the ordinary indicator of the unit is one. Equality in the triangle inequality gives $Tm=m$. On every row the rotation of the unit tensor factor on $\operatorname{Hom}(F X,\mathbf1)$ is the identity by the half-braiding unit axiom, so the same equation gives $sm=m$. Applying Galois to this equality shows $m$ is constant on orbits.

The two vectors $e_0$ and $m-e_0$ are orthogonal, with squared lengths $1,r-1$, and are supported on the twist-one orbits. If there is just one orbit besides the unit, its common dimension $d$ divides $D$ by integrality of the formal codegree, but $d$ also divides $D-1$ by the induction formula. Thus $d=1$. Every summand of $K(\mathbf1)$ then forgets to a copy of the unit, since it has dimension one and admits a nonzero map to the unit after forgetting. The direct sum formula for $FK(\mathbf1)$ forces each $Y\otimes Y^*$ to be the unit. This proves pointedness. The argument also works when all nonunit constituents have the same dimension.

## The simultaneous projection

Write $N$ for the order of $T$ and $P_A$ for the diagonal projection onto event $A$. Define
$$
 v_A=s^{-1}P_A s e_0 .
$$
This vector is supported on labels having no twist primes outside $J$. To see this, choose an integer $u$ equal to one on the prime-power factors of $N$ inside $J$ and zero on the rest, by the Chinese remainder theorem. Then $P_A$ is a polynomial in $T^u$ by interpolation. By [Ng–Schauenburg, Theorem 6.7](https://arxiv.org/pdf/0806.2493) the modular representation of the center factors through $\operatorname{SL}_2(\mathbb Z/N)$. There the conjugate of the upper unipotent of parameter $u$ by the Weyl element commutes with the upper unipotent of parameter $1-u$, as they have disjoint factor supports. Thus $s^{-1}P_A s$ commutes with $T^{1-u}$, which fixes $e_0$. This proves the assertion.

The coordinates
$$
 D^2v_A(Y)=\sum_{X\in A}d_X\overline{S_{XY}}
$$
are integers. They are algebraic integers fixed under all Galois automorphisms by permuting the summation labels. Applying the column permutation instead shows constancy on the orbits of $Y$. In fact $d_Y$ divides the displayed integer, by integrality of the character values $S_{XY}/d_Y$.

Project $v_A$ onto the twist-one labels to obtain $z_A$. When $J$ and the prime set of $B$ are disjoint, the two supports can meet only there. Consequently
$$
 \langle z_A,z_B\rangle=\langle v_A,v_B\rangle=\Pr(A\cap B).
$$
All $z_A$ belong to the same rational space of functions constant on the $b$ orbits, with the orbit sizes as diagonal weights. Since $v_A(0)=a_A$ and $\langle m,v_A\rangle=0$ by $sm=m$ and $P_A m=0$, remove the two distinguished directions by putting
$$
 w_A=z_A-a_A e_0+\frac{a_A}{r-1}(m-e_0).
$$
This gives (1) and the length bound since $\|v_A\|^2=a_A$. For the dimension assertion, vectors with strictly negative pairwise inner products cannot have a dependence with both positive and negative coefficients. Otherwise the two positive combinations on opposite sides would have negative inner product despite being equal. A dependence space of dimension at least two contains a vector with opposite signs in two positions by projecting onto two independent coordinates. Hence the rank is at least $k-1$. The triangle assertion is immediate in one dimension. $\square$

## Arithmetic test for a whole cut

Take two disjoint pools of primes and arbitrary lists of events within each pool. The rectangular matrix of the right sides of (1) has rank at most $b-2$. There is a stronger necessary integer test. Index the nonunit twist-one orbits by $i$, of sizes $h_i$, dimensions $d_i$ and multiplicities $m_i$. Put $M_A=D^2a_A$. There must be integers $u_{Ai}$ for all events simultaneously satisfying
$$
 \begin{aligned}
 \sum_i h_i m_i d_i u_{Ai}&=-M_A,\\
 \sum_i h_i d_i^2 u_{Ai}^2&\le M_A(D^2-M_A),\\
 \sum_i h_i d_i^2 u_{Ai}u_{Bi}
 &=D^4\Pr(A\cap B)-M_A M_B
 \end{aligned}
$$
with the last equation imposed across the cut. Take $u_{Ai}=D^2z_A(i)/d_i$. For disjoint events in a single pool the corresponding integer rows add for their union. These are finite constraints for any proposed orbit and twist table. They can exclude a proposed center before choosing its full modular matrix. Legitimate weakly group-theoretical examples also satisfy the constraints. No argument here bounds the number of neutral orbits of a putative counterexample or forces a nilpotent Morita representative in general.
