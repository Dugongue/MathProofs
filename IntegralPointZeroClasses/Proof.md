# Integral points and the local zero classes of Kobayashi distance

*Conditional research note. The number-theoretic hypothesis is explicit. The geometric input also awaits independent verification.*

## 1. Statement

Let $V$ be a quasi-projective variety over a number field $k$. Fix a projective closure $\bar V\subset\mathbf P^N$ and put $B=\bar V\setminus V$. Fix models over the integers of $k$ outside finitely many places $S$. For $P\in V(\bar k)$ write $F=k(P)$,
$$
\delta(F)=\frac{\log|\operatorname{disc} F|}{[F:\mathbf Q]},
\qquad
N_B^{(1)}(P)=\frac{1}{[F:\mathbf Q]}
\sum_{\substack{v\text{ finite},\ v\nmid S\\ P\bmod v\ \in B}}\log\#\kappa(v).
$$
Use the absolute logarithmic projective height $h$. Enlarging $S$ by finitely many places changes the count by a bounded amount. Reduction is taken in the proper model.

**Arithmetic hypothesis.** On a smooth geometrically integral projective variety $Y$ over a number field, for a reduced simple normal crossings divisor $D$ with $K_Y+D$ big, an ample height $h_A$ and any degree bound $r$, suppose that
$$
h_A(Q)\le C\big(1+\delta(k(Q))+N_D^{(1)}(Q)\big)
\tag{1}
$$
holds off $D$ and a proper closed subset for points of degree at most $r$ over the base field. In (1) $k$ denotes the field of definition of this pair. One may choose different exceptional subsets and constants for different $r$.

This is the bounded-degree log-general-type consequence of the truncated inequality in OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, December 2026 preprint. See also the [verification report](https://math.mit.edu/~drew/vojta/) for the scope of checks of the formal statements. We take (1) as a hypothesis, independently of any certification claims. To pass from the usual truncated inequality, use a positive multiple of $K_Y+D$ minus an ample divisor with an effective representative. Remove its support and absorb a sufficiently small ample-height error. The difference between normalized absolute and relative log discriminants is a base-field constant.

For an embedding $\sigma:\bar k\hookrightarrow\mathbf C$, let $V_\sigma$ denote the resulting complex space. Call a point $x$ **isolated in its zero class** if $d_{V_\sigma}(x,y)>0$ for every sufficiently close $y\ne x$.

**Theorem.** Assume (1) and the geometric conclusion of *A single Kobayashi zero class and logarithmic general type*. For every $r\ge1$ there is a constant $C_r$ such that
$$
h(P)\le C_r\big(1+\delta(k(P))+N_B^{(1)}(P)\big)
\tag{2}
$$
for all $P\in V(\bar k)$ of degree at most $r$ over $k$ for which $\sigma P$ is isolated in its zero class for **at least one** embedding $\sigma$. There is no additional exceptional set in this assertion.

More precisely, (2) holds away from a finite union of positive-dimensional geometric closed subvarieties of $V$ failing logarithmic general type. On each of these subvarieties, for every embedding into the complex numbers, every point belongs to a compact connected subset of its zero class containing another point. One can find such a subset in any prescribed neighborhood of the point. If $V$ is geometrically integral and one complex realization has even a single point isolated in its zero class, the exceptional union is proper.

In particular if $V$ is Kobayashi hyperbolic at one complex embedding of $k$, (2) holds everywhere in bounded degree. Its $S$-integral points over any fixed number field extension are finite. Even without hyperbolicity, any Zariski dense set of integral points over a fixed field on a positive-dimensional geometrically integral variety forces every point of every complex realization to lie on such arbitrarily small connected sets of zero distance.

## 2. Proof

Start with the geometric irreducible components of $V$. The induction works on a geometric irreducible closed subvariety $W\subset V_{\bar k}$.

* For a zero-dimensional $W$ there is only one point and a constant suffices.
* If $W$ has positive dimension and fails log general type, retain it in the exceptional union and stop on this branch.
* Otherwise choose a projective log resolution $\pi:Y\to\bar W$ that is an isomorphism over a dense open $W^\circ\subset W$, with $D=(\pi^{-1}(\bar W\setminus W))_{\rm red}$ simple normal crossings. Here $\bar W$ is the closure in $\bar V_{\bar k}$. Use a finite field extension $k'/k$ over which all these data are defined.

In the last case $K_Y+D$ is big. Bigness and its failure are independent of the embedding by base change for global sections on the fixed compactification. Apply (1) over $k'$ to $Y,D$ and an ample $A$. Away from the image of its exceptional set and $W\setminus W^\circ$, the lift $Q$ of $P$ has field $k'(Q)=k'k(P)=:F'$ and degree at most $r$ over $k'$. The exceptional image is closed and proper in $\bar W$ by projectivity and dimension.

We give the comparisons for changing fields and pairs. First,
$$
\delta(F')\le \delta(F)+O_{k'}(1).
$$
Indeed take an integral primitive element $\alpha$ of $k'/\mathbf Q$ with minimal polynomial $f$. The relative different of $F'/F$ divides the principal ideal of $g'(\alpha)$ for the minimal polynomial $g$ over $F$, by the trace-dual formula for the order generated by $\alpha$. Indeed the inverse different is contained in the trace dual of that order, which is $g'(\alpha)^{-1}\mathcal O_F[\alpha]$. This element divides $f'(\alpha)$ since $g$ divides $f$ over $\mathcal O_F$. The latter fixed element has bounded normalized logarithmic absolute norm, so the discriminant tower formula proves the assertion.

Next, spread out the morphism to $\bar V$ and the containment $\pi(D)\subset B$ outside a finite set of places. Every prime counted for $Q$ outside that set lies over a prime counted for $P$. The sum of the residue degrees of primes above a fixed one, counting each once, is at most $[F':F]$. After normalization we obtain
$$
N_D^{(1)}(Q)\le N_B^{(1)}(P)+O(1).
$$
Finally $h(P)\le c h_A(Q)+O(1)$ by functoriality and ampleness, since $cA-\pi^*\mathcal O_{\bar V}(1)$ is ample for $c$ sufficiently large, with the inclusion of $\bar W$ understood. These three comparisons give (2) on the indicated open of $W$.

Repeat on the finitely many components of the omitted proper closed subset of $W$. Dimension strictly decreases and the tree is finite. Take a common constant for all branches. Each retained positive-dimensional $W$ fails log general type at every embedding. Theorem A of *A single Kobayashi zero class and logarithmic general type* gives nontrivial zero classes through all its complex points. The stopped-chain argument there works in arbitrarily small neighborhoods. Inclusion into $V_\sigma$ decreases distances, proving the asserted exclusion of every point isolated in its zero class at even one embedding. The properness assertion follows by applying that theorem to $V$ itself.

For a fixed number field, integral points have bounded counting term and bounded discriminant term. Northcott's theorem gives finiteness outside the exceptional union. This proves both final assertions. $\square$

## 3. Example of the scope

The smooth rationally defined affine examples from *Every finitely presented group at the metric boundary of a highly connected smooth affine hypersurface* are Kobayashi hyperbolic, regardless of the group. Thus (2) applies on every one of these hypersurfaces under the stated hypotheses, even though their metric completions can add spaces with arbitrary finitely presented fundamental groups. The proof of (2) does not require that the affine variety embed hyperbolically in a compact space.
