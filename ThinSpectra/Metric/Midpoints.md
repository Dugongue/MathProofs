# Linear error for chords of Banach balls

**Theorem.** Let $X$ be any nonzero real normed space and let $Y$ vary in a family of nonzero real Banach spaces with common moduli of uniform convexity and uniform smoothness. Suppose $\mathcal R$ is a correspondence between the two closed unit balls, surjective on both sides, of distortion at most $\delta$. For any choice $(x,f(x))\in\mathcal R$, any two points $u,v$ of the source ball and $0\le t\le1$,
$$
 \|f((1-t)u+tv)-(1-t)f(u)-tf(v)\|\le C\delta .
$$
The constant depends only on the two uniform bounds. There is no continuity or measurability assumption on the choice. The estimate also applies to a $\delta$-isometry with $\delta$-dense image by adjoining pairs at distance at most $2\delta$ from each prescribed image, increasing distortion to at most $5\delta$ for $\delta>0$.

The statement is about the errors on individual chords. A single affine approximation with dimension-independent error on the entire ball would require a further argument. For background on approximate isometries on whole spaces see [Šemrl](https://users.fmf.uni-lj.si/semrl/preprints/aproxisomet.pdf). The proof here uses the coverage condition on the target ball. In [the unit-ball transfer](Balls.md) we also give a direct proof of the needed interior estimate for small perturbations of Hilbert norms.

## 1. Normalizing a putative counterexample

We first prove
$$
 \sup_{\|m\|\le1/2,\ \|a\|\le1/2}
 \left\|\tfrac12(f(m+a)+f(m-a))-f(m)\right\|\le C_0\delta . \tag{1}
$$
Exact isometries satisfy this by strict convexity. Otherwise, if no such constant exists, take a sequence of examples, each with a fixed $m$ of norm at most $1/2$, writing
$$
 U(a)=f(m+a)-f(m),\quad E(a)=\tfrac12(U(a)+U(-a)),\quad
 W(a)=\tfrac12(U(a)-U(-a)),\quad A=\sup_{\|a\|\le1/2}\|E(a)\|
$$
so that $A>0$ and $\delta/A\to0$. We suppress sequence subscripts. Then $\delta\to0$ by boundedness, and $A\to0$ by uniform convexity. Indeed at any nonvanishing limiting half-length the two vectors $U(a),-U(-a)$ have approximately equal norms and their average has asymptotically that same norm. At vanishing half-length both norms tend to zero.

Here are the differentiability details needed below. Write $Q(x)=\|x\|^2$. On bounded sets we have
$$
 Q(x+h)=Q(x)+J(x)h+o(\|h\|),\qquad
 \|J(x)\|=2\|x\|,\quad J(x)x=2\|x\|^2,
$$
uniformly over the family, with $J$ uniformly continuous in dual norm there. Indeed for a unit vector $x$ the error in the supporting functional approximation of the norm lies between zero and twice its modulus of smoothness evaluated at $\|h\|$, by comparison with $x-h$. Scale and square away from zero. Near zero the error for $Q$ is bounded by $(4\|x\|+\|h\|)\|h\|$ directly. These facts give the uniform expansion with twice the norm times the norming functional, taking zero at zero. Approximation of $J(x)v$ by fixed-step difference quotients uniformly for unit $v$ gives the continuity assertion.

Compare the squared distances between $f(m+a),f(m+b)$ and between $f(m-a),f(m-b)$. They differ by $O(\delta)$. By evenness of $Q$ these are its values at $W(a)-W(b)$ plus and minus $E(a)-E(b)$. Divide their difference by $2A$ and use the expansion. Uniformly in both arguments,
$$
 J(W(a)-W(b))\big((E(a)-E(b))/A\big)=o(1). \tag{2}
$$

## 2. An even field that preserves distances to first order

Take the Banach ultraproduct $Z$ of the targets along a free ultrafilter on the sequence. Its norm is uniformly convex by the common bound. The expansion above passes to the ultraproduct by uniformity, with $J(x)y$ given by the ultralimit of the corresponding evaluations. Consider all pairs
$$
 (x,e)=([W(a)],[E(a)/A])
$$
for sequences of allowed $a$. They satisfy $\|x\|\le1/2$, $\|e\|\le1$, and by (2)
$$
 J(x-y)(e-b)=0 \quad\text{for every two pairs }(x,e),(y,b). \tag{3}
$$
The pair $(0,0)$ occurs, pairs are invariant under $(x,e)\mapsto(-x,e)$, and some pair has $\|e\|\ge1/2$ by near maximization.

Every $x$ in the open ball $V$ of radius $1/2$ occurs. Indeed $\|f(m)\|\le\|m\|+\delta$ by comparing the suprema of distances to all points in the two balls. Thus representatives of $x$ translated by $f(m)$ lie in the target ball on an ultrafilter-large set. Take corresponding source points $m+a$. The strict margin implies $\|a\|\le1/2$ there, and $U(a)$ agrees with the desired displacement within $\delta$. Use $a=0$ elsewhere. Since $A\to0$, $W(a)$ has the same limit.

For each such $x$ the second coordinate is unique. Two choices have difference annihilated by every $J(x-y)$ for $y$ near $x$, and these functionals separate vectors by testing in their own direction. Write the result as $e(x)$. It is even with $e(0)=0$. It is continuous. For a fixed interior $x$, choose small $r>0$, take $y=x-rv$ for each unit $v$, and subtract (3) at $x,y$ and $z,y$. Then
$$
 |J(rv)(e(x)-e(z))|\le2\|J(z-y)-J(x-y)\|.
$$
The right side tends uniformly to zero as $z\to x$, and the supremum on the left is $2r\|e(x)-e(z)\|$.

## 3. Small steps and the boundary

Start simultaneously at $x,-x,0$ in $V$. For fixed $0<t<1/2-\|x\|$ apply $w\mapsto w+(t/N)e(w)$ successively $N$ times to each point. All iterates stay in $V$ since $\|e\|\le1$. The origin stays fixed. By (3) and uniform differentiability, each squared pairwise distance changes by $o(t/N)$ per step, uniformly as $N\to\infty$. The three final distances therefore tend to the original ones. Uniform convexity forces the midpoint of the two outer final points to tend to zero. On the other hand the endpoint starting at $w$ is
$$
 w+t e(w)+o(t)
$$
uniformly in $N$ as $t\downarrow0$, since every step stays within $t$ of $w$ and $e$ is continuous there. Let $N\to\infty$ first, then divide by $t$ and let $t\downarrow0$. This gives $e(x)+e(-x)=0$, so evenness gives $e(x)=0$ throughout $V$.

If $(x,e)$ has $\|x\|=1/2$, then for every $v$ with $J(x)v>0$ the point $y=x-sv$ belongs to $V$ for small positive $s$. Thus $J(v)e=0$ by (3) and positive homogeneity. Reversing signs and taking limits gives this for every $v$, forcing $e=0$. This contradicts the pair of norm at least $1/2$ in the second coordinate and proves (1).

Apply (1) to the half-sized endpoints $u/2,v/2$. Also apply it to each pair $0,w$ for $w=u,v,(u+v)/2$. Substituting $2f(w/2)=f(0)+f(w)+O(\delta)$ gives a midpoint estimate on the entire ball. Finally let $D$ be the supremum of the chord errors, which is bounded. Each point in the first half of a chord is the midpoint of its initial endpoint and a point farther along that chord, with the reverse description in the second half. Thus $D\le C_1\delta+D/2$, proving the theorem.

The linear order cannot generally be improved. On the real interval $[-1,1]$ use the increasing piecewise linear bijection fixing both endpoints and taking zero to $\delta$ for $0<\delta<1$. Its displacement lies in $[0,\delta]$, giving distortion at most $\delta$, and the midpoint error attains $\delta$.
