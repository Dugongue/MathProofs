# All depths of the Chabauty–Kim locus for a scaled set of roots of unity

For $m\ge3$ and $M\ge1$ coprime integers let
$$
 \mathcal X_M=\mathbf P^1_{\mathbf Z}\setminus V(A^m-M^m B^m),
 \qquad t=A/B,\qquad b=\infty.
$$
Use the descending central quotients $U_n=U/U^{n+1}$ of the $\mathbf Q_p$-unipotent geometric étale fundamental group, the crystalline condition at $p$ and the actual integral local Kummer image at every other finite prime. Write $L_n$ for the inverse image of the localized Selmer set on $\mathcal X_M(\mathbf Z_p)$.

**Theorem.** At every odd prime $p\nmid mM$ and for every $n\ge1$,
$$
 L_n(\mathcal X_M)=\{0,\infty\},\qquad
 \mathcal X_M(\mathbf Z)=
 \begin{cases}
 \{0,\infty\}& M=1,\\
 \{\infty\}& M>1 .
 \end{cases}
$$

In particular $m=3$, $M=2$, $p=5$ disproves [ProofAtlas 187](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). It also disproves Conjecture 3.1 with the first model convention of [Balakrishnan, Dan-Cohen, Kim and Wewers, §§2.1–2.7 and 3.1](https://arxiv.org/pdf/1209.0640v4#page=8). The boundary is horizontal, reduced and has $m$ complex points. Indeed it is defined on the affine line by a monic polynomial separable over $\mathbf Q$, so its ring injects into a reduced generic fibre. It is étale at $p$, and $b$ is an integral section. The collision of boundary points at primes dividing $M$ is allowed by that convention. This does not address a version requiring the entire boundary to be étale or the proper-curve case.

## 1. The same local conditions at every depth

Identify the pointed generic curves by $u=t/M$ on $\mathcal X_1$. Outside the primes dividing $M$ the models are isomorphic, including at $p$. At a prime $\ell\mid M$ the model $\mathcal X_1$ has good reduction because $\ell\nmid m$. Its local unipotent Kummer image on integral points consists only of the trivial class at every depth, by [Remark 2.6 of the cited paper](https://arxiv.org/pdf/1209.0640v4#page=9).

A point of $\mathcal X_M(\mathbf Z_\ell)$ has primitive coordinates $[A:B]$ with $A$ a unit, since $A^m-M^mB^m$ is a unit. Thus $[A:MB]$ is integral on $\mathcal X_1$. Under the generic identification, every integral point of the scaled model therefore gives the trivial local class, which is attained by $b$. The local images are identical.

Use a common finite ramification set containing all primes dividing $pmM$. The two Selmer problems are now identical. In particular $u=0$ and $\infty$, both integral on $\mathcal X_1$, give points at every depth for the scaled model. For the point zero, the global torsor comes from the integral point on $\mathcal X_1$ and each required local image at a prime dividing $M$ can be witnessed by infinity. The definition does not require these witnesses to come from one global integral section. For other families in which many extra points even have distinct local classes already at depth one, see [the comparison by residue disks](../IntegralKummerImages/Counterexample.md).

## 2. Two functions suffice at depth one

It remains to bound the first locus on $\mathcal X_1$. Fix a primitive $m$th root of unity $\zeta$ and write $K=\mathbf Q(\zeta)$. Take the functions
$$
 f=\frac{u-\zeta}{u-\zeta^{-1}},\qquad
 g=\frac{u^m-1}{(u-1)^m}.
$$
Both are integral units on the open model, over $\mathcal O_K$ and $\mathbf Z$ respectively, and take value one at infinity. This follows on homogeneous coordinates by factoring $A^m-B^m$.

Suppose $y$ belongs to the first locus, with an associated global Selmer class $P$. Over $K$ the pointed function $f$ takes the restriction of $P$ into $H^1(G_{K,T},\mathbf Q_p(1))$, where $T$ now also denotes the places over the chosen ramification set. This is just functoriality of abelianized unipotent paths, or equivalently the Kummer construction with the coverings $w^{p^j}=f$. Similarly $g$ gives a class over $\mathbf Q$.

Both classes belong to the respective global unit spaces tensored with $\mathbf Q_p$. Indeed Kummer theory with ramification in $T$ gives $T$-units tensored with $\mathbf Q_p$, since the ideal class group is finite. At every finite place in $T$ the valuation of the class is zero. For places away from $p$ this follows from an integral Kummer witness over the underlying rational prime. At places over $p$ the witness is $y$ itself. These arguments apply after restriction at every place over each prime.

The rational unit space tensored with $\mathbf Q_p$ is zero. For $K$, complex conjugation acts trivially on this space since for a unit $e$ the quotient $\bar e/e$ is a unit of absolute value one at every embedding, hence a root of unity. But the class from $f$ changes sign under complex conjugation. The restricted $P$ is invariant since it comes from $\mathbf Q$, and conjugation sends $f$ to $1/f$. Thus this class also vanishes.

At one completion of $K$ above $p$ it follows that $f(y)$ and $g(y)$ are roots of unity, by the kernel of the ordinary rationalized local Kummer map on units. For finite $y$, write $\xi=f(y)$. As $\zeta\ne\zeta^{-1}$ we have $\xi\ne1$ and
$$
 y=\frac{\zeta-\xi\zeta^{-1}}{1-\xi}.
$$
In particular $y$ is algebraic. Under any complex embedding, $|f(y)|=1$ places $y$ on the real axis, the perpendicular bisector of $\zeta$ and $\zeta^{-1}$. Now
$$
 |g(y)|=\prod_{\substack{\omega^m=1\\\omega\ne1}}
 \frac{|y-\omega|}{|y-1|}.
$$
For real $y$ each squared numerator minus the squared denominator is $2y(1-\Re\omega)$. Thus all factors exceed one if $y>0$ and all are smaller than one if $y<0$. This leaves exactly $y=0$ among finite points.

The nesting of the loci completes their determination. Every global integral point is in each locus, and zero is integral precisely for $M=1$ by evaluation of the boundary equation. This proves the integral point statement as well.
