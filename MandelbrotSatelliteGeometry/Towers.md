# Shrinking tests independent of the December preprints

Let $M$ be the connectedness locus of $f_c(z)=z^2+c$. We use the classical tuning description. A letter is a maximal proper small copy of $M$, with its tuning map $T:M\to M$. A word denotes the composition of these embeddings, outermost first, and its copy is the image of $M$. Relative periods are the periods of the letters. Absolute periods multiply. Copies are disjoint or nested and extension of the word describes inclusion. See [Lyubich, §5](https://arxiv.org/pdf/math/9903201) and [Milnor, §6 and Appendix B](https://arxiv.org/pdf/math/9905169).

An infinite word yields a nonempty nested intersection. Singleton intersection is equivalent to diameters tending to zero by compactness. It gives local connectivity at the parameter. Indeed the rational separation fiber of any point of a copy stays in the copy by [Schleicher, Theorem 3.1 and proof of Corollary 3.2](https://arxiv.org/pdf/math/9902156). A trivial fiber gives local connectivity by [Schleicher, Proposition 3.5](https://arxiv.org/pdf/math/9902155). This argument does not assume global local connectivity.

## 1. Uniformity with finitely many unrestricted periods

**Theorem.** For each integer $b\ge 2$, integer $k\ge0$ and $\varepsilon>0$ there is a length $L(b,k,\varepsilon)$ such that every word of at least this length with at most $k$ relative periods exceeding $b$ has copy diameter less than $\varepsilon$. The exceptional periods have unrestricted sizes and positions.

**Proof.** First, maximal proper copies form a null family, meaning only finitely many have diameter above any positive threshold. Otherwise take distinct such copies $C_i$ with points $x_i,y_i\in C_i$ converging to distinct $x,y$.

A fixed rational separation line meets only finitely many $C_i$. Its rays are outside $M$ except at their landings, and each landing belongs to at most one of the disjoint copies. Any connecting arc runs, except for its endpoints, inside one hyperbolic component. If a copy meets this component it contains it, since the external decorations of the copy are attached only at boundary parameters, and the hyperbolic component is connected. More explicitly, a rational ray pair cutting off a point outside the copy from the copy would have to cross the component, which is impossible. Thus the arc also meets at most one copy in its interior. A line separating $x,y$ would separate $x_i,y_i$ eventually and meet their connected copy. Consequently $x$ has nontrivial fiber.

By [Yoccoz's theorem in Schleicher, Theorem 5.4](https://arxiv.org/pdf/math/9902156), $x$ is infinitely renormalizable. Choose a fixed proper copy $B$ containing it. The attachment points of its decorations are parabolic or Misiurewicz, with trivial fibers, so none equals $x$. All but at most one $C_i$ are disjoint from $B$ by maximality. Each then lies in one decoration by connectedness and the ray-pair decomposition. By [Petersen and Roesch, Theorems 2 and 4](https://arxiv.org/pdf/1003.3947), only finitely many decorations of $B$ are large enough to contain such a $C_i$ for large $i$. Their closures meet $B$ only at their attachments and thus miss $x$. This contradicts $x_i\to x$.

By uniform continuity under any fixed tuning, the immediate subcopies of every node likewise form a null family. Keep the words of diameter at least $\varepsilon$ with at most $k$ exceptions. They form a prefix-closed finitely branching tree. If lengths were unbounded, König's lemma would give an infinite branch. Its relative periods are bounded by the maximum of $b$ and its finitely many exceptions. This contradicts bounded-type shrinking [Dudko and Lyubich, §1.2 after Theorem C](https://arxiv.org/pdf/2309.02107). This proves the theorem.

In particular choose increasing $L_j\ge L(j,j,1/j)$ for $j\ge2$. Any tower whose first $L_j$ letters include at most $j$ periods above $j$ for infinitely many $j$ gives local connectivity. For example place arbitrary letters at positions $L_j+1$ and fill the other positions with period doubling. The arbitrary letters can have unbounded periods and alternate between primitive and satellite types.

**A probabilistic consequence.** Given any increasing unbounded nonnegative function $g$ on the integers, there is a full-support independent identically distributed law on the letters with infinite expected $g$ of the relative period, yet almost sure shrinking. Give period 2 mass $1/2$, put $b_1=2,\ \delta_0=1/2$, and at step $j$ take $m_j\ge L(b_j,0,1/j)$. Choose $0<\delta_j<\min(\delta_{j-1}/2,2^{-j}/m_j)$. Choose $b_{j+1}>b_j$ with $g(b_{j+1})>4/\delta_{j-1}$. Give the finite shell of periods $(b_j,b_{j+1}]$ mass $\delta_{j-1}-\delta_j$, allocating at least $\delta_{j-1}/4$ to a main-cardioid satellite of period $b_{j+1}$ and positive mass to each other letter. Every shell contributes at least one to the expectation. The probability of seeing a period above $b_j$ among the first $m_j$ positions is at most $m_j\delta_j<2^{-j}$. Borel–Cantelli and the theorem give the claim.

## 2. A two-level quantitative test

Let $W$ be the satellite of a period $h$ component at reduced rotation $a/b$, with $n=hb$. Take signed angles in $(-1/2,1/2]$. By [Levin, Theorem 4 and equation (8)](https://arxiv.org/pdf/0710.4406v4), for an absolute $K\in(0,1]$ the chart $F(L)=\psi_W(e^L)$ is univalent on

$$
|L|<d_W=K\min\{n|a|4^{-h},1/n\}.
$$

On a closed $p/q$ limb the continued parent log multiplier lies within $2n\log 2/q$ of $2\pi i p/q$ on the appropriate branch by the Pommerenke–Levin–Yoccoz inequality. When this entire disk is in the chart the limb lies in its image. Indeed the local inverse identity holds at the attachment and persists by continuation on the connected limb, with the multiplier continued in its wake as in Levin, §5.2.

For $0<r\le d_W/2$ let $E_W(r)$ consist of the root of $W$ and all such limbs satisfying $(2\pi|p|+2n\log 2)/q\le r$. Then

$$
\operatorname{diam} E_W(r)\le C(r/d_W)\sqrt{\operatorname{area} W},\qquad
\operatorname{diam} L(W,p/q)\le C \frac{n}{qd_W}\sqrt{\operatorname{area} W}
$$

for each included limb. Indeed on the half-radius disk Koebe distortion bounds $|F'|/|F'(0)|$ above and below by absolute constants. The left half of this smaller disk maps into $W$, so integration gives $d_W|F'(0)|\le C\sqrt{\operatorname{area} W}$. Apply the upper derivative bound along segments. In particular for any such choices of $r_W$,

$$
\sum_W (d_W/r_W)^2(\operatorname{diam} E_W(r_W))^2<\infty
$$

by disjointness of the components inside $|c|\le2$.

**Theorem.** Suppose infinitely many successive pairs of letters in a tower are satellite steps as above, first $a/b$ producing $W$, then $p/q$, and along them

$$
q\ge\delta n^2,\qquad n|p|/q\le C_0,\qquad |p|/q\le e^{-\delta h}
$$

for fixed $\delta>0,C_0<\infty$. Then the copies shrink and $M$ is locally connected at the limit. Other letters are unrestricted.

**Proof.** Remove a fixed prefix of sufficiently large absolute period $S$. In the remaining tower $h'=h/S,\ n'=n/S$ and the angles are unchanged. With $R=(2\pi|p|+2n'\log2)/q$ we have

$$
n'R\le 2\pi C_0/S+2\log 2/(\delta S^2)
$$

and

$$
4^{h'} R/(n'|a|)\le (2\pi+2\log2)\exp\big((\log 4/S-\delta)h\big),
$$

since $|p|\ge1$. Choose $S$ so the first bound is below $K/2$ and the exponent coefficient is negative. Then $R\le d_{W'}/2$ eventually. The next copy lies in this limb and the areas of the distinct $W'$ tend to zero. The estimate above gives shrinking on a subsequence and hence throughout. Uniform continuity of the fixed prefix restores the assertion.

## 3. A test using a single orbit of algebraic conjugates

For any sequence of centers of distinct exact periods tending to infinity, let $A_j$ be the full set of algebraic conjugates of the chosen center at step $j$. One may discard any $o(|A_j|)$ elements, obtaining $A'_j$. For every fixed tuning $T$ including the identity,

$$
\lim_j\operatorname{diam} T(A'_j)=\operatorname{diam} T(M).
$$

Indeed the centers are algebraic integers since $f_c^p(0)$ is monic integral as a polynomial in $c$. Every conjugate retains exact period by the defining equalities and inequalities, so belongs to $M$. The degrees tend to infinity since bounded-degree monic integral polynomials with roots of modulus at most two have bounded coefficients and there are finitely many of them.

Let $\nu_j$ be uniform on $A_j$, $m=|A_j|$. The absolute discriminant of the minimal polynomial is an integer at least one. For $B>0$ this yields

$$
\iint\max(\log|z-w|,-B)\,d\nu_j(z)d\nu_j(w)\ge -B/m.
$$

Only the diagonal costs anything after truncation. Pass to a weak limit first, then let $B$ increase to infinity. The logarithmic energy with the displayed sign is nonnegative. The exterior parameter uniformization tangent to the identity at infinity gives capacity one, so equilibrium uniqueness identifies every limit with harmonic measure from infinity. Its support is all of $\partial M$ by regularity of the Green function and the maximum principle. Deleting a vanishing fraction preserves weak convergence.

A tuning takes $\partial M$ onto $\partial T(M)$ by invariance of domain applied in both directions on interior disks. The diameter endpoints of the copy lie on that boundary. Each neighborhood of either endpoint therefore receives positive limiting measure after tuning, proving the formula.

This test uses an iterated limit. For each fixed level take arbitrarily late conjugacy orbits first, then let the level increase. No uniformity in a moving tuning is presumed.
