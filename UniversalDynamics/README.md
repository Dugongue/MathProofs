# Stability inside global pointwise convergence

**Theorem A.** In some fixed dimension, Lyapunov stability at zero is $\Sigma^0_1$-hard for integer polynomial vector fields even under all the following promises.

* Only degrees nine and eleven occur. The degree eleven part is a negative scalar multiple of $\|w\|^{10}w$.
* Zero is the only equilibrium. Every solution exists for all forward time and converges to zero.
* In the negative case a nonconstant complete trajectory tends to zero in both time directions.

Thus deciding global asymptotic stability remains hard when convergence of every individual trajectory is given in advance.

**Theorem B.** There is a **single homogeneous degree eleven integer vector field** and a fixed linear space of equilibria such that Lyapunov stability of a rational equilibrium in that space is $\Sigma^0_1$-hard. The input points may have integer coordinates. Stability here tests arbitrary ambient perturbations. On the reduction inputs every trajectory in the corresponding invariant parameter slice converges to the marked equilibrium. The fixed vector field is forward complete everywhere.

The distinction from ordinary undecidability for homogeneous fields, as in [Korda](https://arxiv.org/abs/2609.22058), is the global convergence promise in A and the fixed equation in B. We make no minimal dimension or priority claim.

## Angular data

Use the [fixed-size reduction F2](../FixedReplicator/README.md), which builds on [Yuan and Sun](https://hexagonmath.org/pdf/2612.05984v1) and [Ganz, Theorem 8.13](https://hexagonmath.org/pdf/2612.00734v1#page=92). Our proofs depend on those results. Write $x,y$ for the probability vectors, $p,q$ for their starred coordinates, $Z=pq$, $u=2-p-q$. In replicator time $\tau$ let

$$
x_i'=x_i f_i,\qquad y_j'=y_j h_j,\qquad
f_i=(Ay)_i-x^TAy,\quad h_j=(x^TB)_j-x^TBy,\qquad g=f_*+h_* .
$$

Then $Z'=Zg$. All orbits except the starred corner approach $K=\{Z=0\}$. For halting inputs $K$ attracts and is stable. For nonhalting inputs there is an exterior orbit approaching it in backward time.

Two uniform observations will be useful.

1. Since all alternatives strictly improve at the corner, for some $0<r<1$ and $c>0$, $u'\ge c u$ on $u\le r$, also for all nearby tables. Indeed the two terms in the derivative dominate a positive multiple of $p(1-p)+q(1-q)$. Thus $B=\{u\ge r\}$ is forward invariant. While in the cap, $\int u\,d\tau\le r/c$ up to first exit.
2. At a halting table, given any $\eta>0$, there is a neighborhood of the table and a common finite $T$ such that every orbit starting in $B$ has $Z<\eta$ for all $\tau\ge T$. To see this, YS Proposition 10.3 and Lemma 10.2 as used in F2 give a common small threshold below which $Z$ stays below $\eta$ under small table perturbations. Indeed their estimate is $Z(\tau)\le Z(0)^\theta e^{-\lambda\tau}$ with $\theta,\lambda>0$. At the original table every point of $B$ eventually enters below half this threshold. Continuous dependence and a finite subcover of $B$ give the assertion. For A alone ordinary stability at the original table suffices here.

## The radial equation

Take real blocks $U,V$ and write $w=(U,V)$, $R=\|w\|^2$, $a=\|U\|^2/R$, $b=\|V\|^2/R$. Where both blocks are nonzero set

$$
x_i=U_i^2/\|U\|^2,\qquad y_j=V_j^2/\|V\|^2,\qquad
s=(ab)^2 Z.
$$

Use the field

$$
2\dot U_i=U_i R^4 [s(f_i+g+u)-R],\qquad
2\dot V_j=V_j R^4 [s(h_j+g+u)-R].
$$

These expressions extend polynomially. Indeed $R^4s=\|U\|^2\|V\|^2 U_*^2 V_*^2$ cancels all angular denominators, including those of the mean payoffs. All terms from the angular expressions vanish if either block vanishes, since after cancellation every monomial still contains the two starred squares. When either star vanishes there is pure inward motion $\dot R=-R^6$. Zero is stationary.

Summing and using the zero mean of each fitness difference shows $a,b$ are constant and

$$
\dot R=R^5[s(g+u)-R].
$$

This bounds $R$ forward and gives global existence. With positive starred squares, neither can vanish at finite time by the multiplicative equations. In clock time $d\tau/dt=R^4s$ the squared proportions satisfy the original replicator equations. Crucially the ratio $Q=R/s$ satisfies

$$
(\log R)'=g+u-Q,\qquad Q'=Q(u-Q).
$$

In particular $Q\le\max(Q(0),2)$. If clock time has a finite forward endpoint, the angular flow and logistic equation extend there with $s,Q$ positive, so the clock speed is bounded below, a contradiction. Thus on every noncorner orbit with positive stars, $s\to0$ and $R\to0$. At the corner $g=u=0$, giving pure inward motion again. This proves global convergence and uniqueness of the equilibrium for A.

## Uniform stability and its failure

At a halting table the following argument works uniformly for nearby tables. When $Q\ge3$, $(\log R)'$ need not be negative, so instead fix $H>3+\sup |g|$ on a compact table neighborhood. While $Q\ge H$, $R$ decreases. Once $Q\le H$ it stays so. Restart there if needed.

During any initial stay in the corner cap, integration gives

$$
R(\tau)\le R(0)\frac{Z(\tau)}{Z(0)} \exp(r/c)
\le R(0)(1-r)^{-2}\exp(r/c).
$$

The exact corner is already covered. On entering $B$, for the first $T$ units of clock time the growth factor is at most $\exp(HT)$. Thereafter $R=Qs\le H Z<H\eta$ by observation 2. These bounds give stability by first choosing $\eta$ and then the initial radius. They include arbitrarily unbalanced blocks and arbitrary signs of the real coordinates.

For a nonhalting table take the exterior orbit above. It lies in $B$ for all time since its distant past is there. Its future also approaches $K$. Put $a=b=1/2$ and solve the ratio equation on the entire line by

$$
Q(\tau)^{-1}=\int_{-\infty}^\tau
\exp\left(-\int_v^\tau u(\xi)\,d\xi\right)dv .
$$

Differentiation verifies the equation and $r\le Q\le2$. Set $R=Qs$, $U_i=\sqrt{a R x_i}$, $V_j=\sqrt{b R y_j}$. Zero coordinates are identically zero, and logarithmic differentiation on the others gives precisely the field after the time change. Clock speed is bounded above, so physical time extends infinitely both ways. This nonzero orbit tends to zero at both ends and contradicts stability. Clearing denominators by one positive integer finishes A.

## Freezing the equation

Append constant coordinates $(d,P,S)$, with $P,S$ matrix-shaped. In the degree nine part replace $A,B$ by $dP,dS$ and the term $u$ by $d^2u$. Keep the radial degree eleven damping unchanged. This gives one homogeneous rational field, made integral by a fixed time scaling. For any fixed parameters the radial bound still gives forward completeness. All points $w=0$ are equilibria.

For $d>0$ make the constant change $w=d\widetilde w$. Up to a positive time factor $d^{10}$ the transformed equation is the one just proved with tables $P/d,S/d$. At $(1,A,B,0)$ the ambient stability assertion now follows from the uniform neighborhood estimate, because the parameters never move and $d$ remains near one. The negative witness lives in the exact slice. Multiplying the entire marked point by a positive common denominator preserves stability and convergence in its slice by homogeneity. This proves B.

## Related theorems in this collection

* [Stationary singularities with three copied coordinates](Algebra.md)
* [Prescribed homotopy type of a sink content](Topology.md)
* [Attractor images and exact halting-query costs](Degree.md)
* [One unit-rate reaction network](UniversalCopy.md)

All proofs here are informal.

