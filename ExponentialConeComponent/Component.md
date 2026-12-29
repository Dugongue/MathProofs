# Exponential points from a component at infinity

Write $\mathbb T^n=(\mathbf C^\times)^n$. For an irreducible algebraic variety $V\subset\mathbf C^n\times\mathbb T^n$ let $X$ be the closure of the first projection and let $d=\dim X$. The cone at infinity of $X$ means the fibre over $s=0$ in
$$
 \overline{\{(s,sx):s\in\mathbf C^\times,\ x\in X\}}
 \subset\mathbf C\times\mathbf C^n .
$$
We use its reduced components. They are cones of dimension $d$ by the scaling action and the principal ideal theorem.

**Theorem.** Suppose $\dim V\ge n$, $1\le d\le n$, and there is **one** component $C$ of this cone such that
$$
 C\cap L=\{0\}
 \quad\text{for every rational complex linear space }L
 \text{ of dimension } n-d.
 \tag{1}
$$
Here rational means defined by integral linear equations. In any prescribed nonempty Zariski open of $V$, for every sufficiently large $R$ there are $\gg R^d$ distinct smooth transverse points $(z,\exp z)$ with $\|z\|\le R$.

This gives a general-position case of [Zilber's exponential-algebraic closedness, ProofAtlas 269](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), in arbitrary dimensions. It allows arbitrary algebraic dependence between the two projections. The unrestricted problem remains open here. The condition on $C$ holds after a very general linear change on the additive side, since a general complementary plane misses the projectivization of $C$ by dimension, and there are only countably many prescribed rational planes. Such a change on the additive side alone changes the exponential problem, so this observation gives no reduction for a fixed input.

The proof uses the balanced contact and stability theorems in [Real parts of algebraic varieties and balanced polyhedra](../BalancedContact/Contact.md). A resolution of the moving torus fibres supplies the polyhedra. We keep their bounded cells and translations because, even after matching the leading direction on the cone, there can be displacements of logarithmic size. At the resulting contacts we use [Gallinaro's theorem on linear products, Corollary 8.10](https://arxiv.org/pdf/2203.13767#page=42) and the implicit function theorem.

## 1. Algebraic preparation

Put $r=n-d$. For every $L$ in (1) the linear projection of $C$ modulo $L$ is finite and surjective. Indeed the coordinate ring modulo the ideal of the linear coordinates of the projection is finite dimensional by (1), hence lifting a homogeneous basis and inducting on degree gives a finite module over the coordinate algebra of the projection. Surjectivity follows by dimension. At a point of $C$ outside countably many proper algebraic subsets the tangent space $H$ therefore satisfies
$$
 H\oplus L=\mathbf C^n\qquad\text{for every such }L
 \tag{2}
$$
by generic smoothness in characteristic zero. In particular $H$ lies in no proper rational hyperplane, since inside such a hyperplane it would meet a rational $r$-plane nontrivially. We will use this additive freedom for the linear product theorem.

Let the prescribed open be contained in the smooth locus after shrinking. We can assume $\dim V=n$. Indeed at a point of the open where the projection to $X$ is smooth and $X$ smooth, take $\dim V-n$ linear sections transverse on the fibre. The component through the point has dimension $n$ and still dominates $X$. Its transverse points in the specified open are also transverse in the original variety. We may shrink the open further in the proof.

Normalize the scaled family defining $C$ and choose a divisor over the component $C$. There are, near general points of this divisor and after a power substitution, algebraic local charts
$$
 s=t^h,\qquad sx=\Psi(t,p),\qquad p\in\mathbf C^d ,
 \tag{3}
$$
where the map $p\mapsto\Psi(0,p)$ is a local isomorphism onto a smooth open patch of $C$. In detail, near the general point of the divisor the normalization is smooth and $s$ is a local defining equation to the power $h$ times a unit. Adjoin an $h$th root of that unit on an étale neighborhood. Multiplying the defining equation by this root gives $t$. Choose $p$ from linear coordinates of the scaled additive variables giving local parameters on $C$, since the divisor maps generically finitely and separably to $C$. This gives a smooth irreducible algebraic base $S$ with a divisor $D$ over $C$, using a component after the étale extension and shrinking around the generic point. The chart in (3) is taken in the analytic topology, with algebraic functions. This parameter extraction is the divisorial form of the Newton–Puiseux step in [GLn](https://math.mit.edu/~drew/gln/), revision `2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474`, file `ZilberPink/SiegelEffective/PointCount/NewtonPuiseux.lean`, theorem `newton`.

Pull the torus family over $X$ back to $S$ where $t\ne0$, and take an irreducible component dominating $S$ and meeting the required open. Its relative dimension is $r$. Take a proper model over $S$ and a [log resolution in characteristic zero](https://www.math.purdue.edu/~wlodarcz/singularities/Resolution.pdf#page=3) including $t=0$, all torus zeros and poles, and the complement of the good open. On the good open the model maps into the prescribed part of $V$. Write $M$ for the resulting smooth total space and $E_i$ for the components of its simple normal crossings divisor. Set
$$
 a_i=(m_i,D_i)=\operatorname{ord}_{E_i}(t,w)\in\mathbf Z^{1+n},
 \qquad m_i\ge0 .
$$
Call $i$ vertical if $m_i>0$.

Use generic smoothness for the map to the $p$ coordinates on $M$ and on all strata. Near a general central fibre, fixing $p$ gives a smooth $(r+1)$-fold with a normal crossings divisor. More explicitly, shrink along a dense open of $D$ so the fibre over each point of this open has these local properties. All intersections involving a vertical divisor lie over $D$ here, and on such intersections the map to $D$ agrees locally with the map to $p$. For each tuple $I$ of $r+1$ distinct components including a vertical one, the intersections over a point of $D$ consist of finitely many points, with their number constant after shrinking by properness and generic smoothness. Empty intersections are allowed. At an intersection point use coordinates $p$ and $q_i$ for $i\in I$, with $E_i$ given by $q_i=0$. Locally
$$
 (t,w)=U(q,p)\prod_{i\in I} q_i^{a_i},
 \tag{4}
$$
where all entries of $U$ are holomorphic units. Here powers and products are taken componentwise.

## 2. The polyhedra and their balance

Take each such intersection point for which the $r+1$ vectors $a_i$ are linearly independent. Use one copy of the polyhedron
$$
 \sigma_I=\left\{\sum_{i\in I} D_i \lambda_i:
       \lambda_i\ge0,\quad\sum_{i\in I}m_i\lambda_i=1\right\}
 \subset\mathbf R^n .
 \tag{5}
$$
The map in (5) is injective on the parameter hyperplane, so the polyhedron has dimension $r$. Its direction space $L_I$ is rational. Give it the weight
$$
 m_j\left\|\bigwedge_{i\in I\setminus\{j\}}
       (D_i-(m_i/m_j)D_j)\right\|
 \tag{6}
$$
for any vertical $j\in I$, using Euclidean volume and the empty wedge of norm one. Independence of $j$ follows by contracting the exterior product of the $a_i$ by the first coordinate functional. Denote the collection by $\mathcal P$.

To check balance, take $r$ indices $J$ with independent vectors, including a vertical $j$. Each connected curve component $\Gamma$ of their intersection over a fixed general point of $D$ is smooth and complete. These are the intersections giving possible walls of (5) when one more divisor is added. Degrees of the principal divisors of $t,w_1,\ldots,w_n$ as line bundles restricted to $\Gamma$ give
$$
 \sum_{i\notin J}\#(\Gamma\cap E_i)\,a_i
       \ \in\ \operatorname{span}_{\mathbf R}\{a_h:h\in J\}.
 \tag{7}
$$
Indeed the terms for $h\in J$ come from the degrees of $\mathcal O(E_h)|_\Gamma$. Other intersections are transverse by construction.

Apply $(m,D)\mapsto D-(m/m_j)D_j$ to (7) and then project orthogonally off the span of the vectors obtained from $J$. Dependent extensions give zero. Each independent extension gives the projected vector pointing inward from the wall, and its length times the fixed weight (6) for $J$ equals (6) for $J\cup\{i\}$. This is precisely cancellation of the weighted unit normals. These cancellations over the walls of individual polyhedra suffice after common subdivision since new interior walls cancel in opposite pairs. Thus $\mathcal P$ is balanced.

There is a piece with only one vertical divisor. For $r>0$ choose $r$ torus coordinates algebraically independent over the base. The projection from the good open to $S\times\mathbb T^r$ contains a nonempty Zariski open. Along small positive $t$ and general fixed $p$, its images in $\mathbb T^r$ contain nonempty Zariski opens. This follows by avoiding the first nonzero coefficients of the finitely many exceptional functions expanded at $t=0$. Choose a real vector $b\in\mathbf R^r$ outside the finitely many proper spans of the order vectors restricted to those coordinates. Take a sequence $t\to0$ with points on the good open where the chosen log moduli equal $t^{-1}b+O(1)$, possible by Euclidean density of Zariski opens. By properness over the base, pass to a limit point in the central fibre. In the local monomial presentation at that point, vertical coordinates contribute only $O(|\log t|)$ to the log moduli since all have nonnegative orders in $t$ and the vertical orders are positive. Thus the restricted order vectors of the horizontal coordinates through the point must span $\mathbf R^r$. There are at most $r$ such coordinates, so exactly $r$, and with the vertical one we have the required full intersection. For $r=0$ the assertion follows directly from properness and dominance.

## 3. Passing to infinity

For $R>1$ set
$$
 t=R^{-1/h},\qquad B_R=-\log t,\qquad
 \mathcal P_R=-(B_R/R)\mathcal P
$$
with unchanged weights. The volume measures grouped by direction space converge on compact sets to those of a nonempty balanced fan $\mathcal P_\infty$. In fact the pieces with exactly one vertical index give the negatives of their recession cones, with the same weights. All other pieces disappear in this limit. This is immediate from (5), which expresses each piece in independent affine coordinates as a bounded simplex times an orthant. Here one can take a common subdivision into cones. Balance persists by the closedness calculation of Section 1 of the balanced contact note. The currents obtained by fixed smooth convolution converge with their derivatives and are closed. Conversely the boundary calculation there gives exactly the normal sum on the relative interior of a wall by taking convolution kernels tending to a point, so these sums vanish in the limit.

The origin is a contact of $C$ with $\mathcal P_\infty$. By (1) and Theorem 1 of the balanced contact note, choose a contact $z_0\in C$ satisfying (2), on the smooth locus, over which all the preceding generic choices are available. In doing this, the image of the good open of $D$ contains a nonempty Zariski open in $C$ by dominance. The incidence counts and order vectors defining our collection were fixed over this good open, so the choice of the contact uses no information that changes with $z_0$.

Choose a chart (3) with $\Psi(0,p_0)=z_0$. For small positive $t$ work on
$$
 C_R=\{\Psi(t,p):p\text{ near }p_0\}.
$$
These local graphs converge in $C^1$ to the smooth patch of $C$. Every listed direction $L_I$ has complexification complementary to $H=T_{z_0} C$ by (2). Theorem 2 of the balanced contact note gives, in any sufficiently small fixed neighborhood of $z_0$, at least a fixed multiple of $\eta^{-d}$ mutually $\eta$-separated points
$$
 z_R=\Psi(t,p_R),\qquad \Re z_R\in|\mathcal P_R|
 \tag{8}
$$
for all large $R$ and $0<\eta<1$.

We prove next that in some fixed neighborhood and for all large $R$, **each** such contact yields an exponential point in the prescribed open at distance bounded by a fixed constant from $Rz_R$, with transversality. It suffices to prove that along any sequence with $R\to\infty$ and $z_R\to z_0$ one can pass to a subsequence with a bounded distance. Otherwise one could choose counterexamples requiring distances tending to infinity in neighborhoods shrinking to $z_0$.

## 4. The limiting torus variety

Pass to a subsequence using a fixed piece (5) in (8) and one of its full intersection charts (4) over $p_0$. Thus there are nonnegative numbers $\ell_i$ depending on the sequence with
$$
 \sum_{i\in I}m_i\ell_i=B_R,\qquad
 \sum_{i\in I}D_i\ell_i=-R\Re z_R .
 \tag{9}
$$
Let $J$ be the indices for which $\ell_i\to\infty$, taking a subsequence so all remaining $\ell_i$ have finite limits. The set $J$ contains a vertical index. We have nonzero limits in the tori, after one more subsequence,
$$
 \begin{aligned}
 c_0&=\lim t\exp\left(\sum_{j\in J}m_j\ell_j\right),\\
 c&=\lim \exp\left(Rz_R+\sum_{j\in J}D_j\ell_j\right),
 \end{aligned}
 \tag{10}
$$
by (9) and compactness of phases.

Fix $p=p_0$ on the central fibre. In the intersection of $E_j$ for $j\in J$, take the smooth irreducible component through our full intersection point and remove all remaining marked divisors. This gives a nonempty open $Y$, approaching the full intersection in chart (4). On $Y$ form the product over $Y$ of the punctured normal lines of these divisors, that is, the restrictions of $\mathcal O(E_j)$ with their zero sections removed. Write this bundle as $\mathcal N$.

On $\mathcal N$ there is an algebraic map to $\mathbf C^\times\times\mathbb T^n$ given by the leading coefficients of $(t,w)$ along the divisors of $J$. In local equations $q_j$ and corresponding nonzero normal coordinates $v_j$ it is
$$
 (F_0,F)=
 \left.\left((t,w)\prod_{j\in J} q_j^{-a_j}\right)\right|_Y
 \prod_{j\in J} v_j^{a_j}.
 \tag{11}
$$
All factors after cancellation are units. The formula glues since changing a local equation by a unit multiplies the normal coordinate by its restriction. The total space has dimension $r+1$. The equation $F_0=c_0$ is smooth of dimension $r$ because some $m_j>0$.

On this level there is a component on which $F$ is generically immersive with logarithmic tangent complementary to $H$. To check this, approach the full intersection along $Y$, letting the remaining $q_i$, $i\in I\setminus J$, tend to zero through nonzero values. For each such choice solve $F_0=c_0$ using the normal variables, possible since some $m_j>0$. In logarithmic coordinates the derivative columns of $(F_0,F)$ are exactly $a_j$ for the normal variables and $a_i+o(1)$ for the remaining variables by (4). This also holds with no remaining variables, with the latter condition empty. By independence and (2), on the level the logarithmic derivative of $F$ has rank $r$ and image complementary to $H$ at some point, since the limiting image is the complexification of $L_I$.

Let $W$ be the irreducible closure in the torus of the image of this component under $c^{-1}F$. It has dimension $r$ and contains a nonempty smooth open attained with these derivative conditions, by constructibility. Then $H\times W$ is rotund. Indeed the logarithmic derivative of the ratio map $(a,w)\mapsto w/\exp a$ is surjective at such a point, so it remains surjective after projecting onto any quotient by a subtorus. Since the projected ratio factors through the corresponding simultaneous algebraic quotient of the two factors, that quotient image has dimension at least the target dimension. Equivalently, at the generic point of $W$ the sum of the projected tangent dimensions is at least that dimension.

Gallinaro's Corollary 8.10 applies to this additively free rotund linear product, even if $W$ has constant characters. Its conclusion is Zariski density of $\exp H\cap W$ in $W$. Thus there are a point $Q$ on the indicated level of $\mathcal N$ with the full derivative conditions and a vector $\zeta_0\in\mathbf C^d$ satisfying
$$
 F_0(Q)=c_0,\qquad F(Q)=c\,\exp(D_p\Psi(0,p_0)\zeta_0).
 \tag{12}
$$
The derivative of this system in the $r+1$ coordinates of $Q$ and $d$ coordinates of $\zeta_0$ is invertible by complementarity.

## 5. Lifting

Use a local normal crossings chart about the underlying point of $Y$ in (12), where the only marked components are those of $J$. Complete the coordinates $p,q_j$ for $j\in J$ by local coordinates along $Y$. Make the substitutions
$$
 p=p_R+\zeta/R,\qquad q_j=e^{-\ell_j}v_j\quad(j\in J),
$$
using variables near (12). In the total space $M$ impose that the base parameter equals the prescribed $t=R^{-1/h}$ and
$$
 w=\exp\big(R\Psi(t,p_R+\zeta/R)\big).
$$

Divide the base and torus equations by $\exp(-\sum_{j\in J}\ell_j a_j)$ componentwise. On the left the monomial expansions give locally uniform holomorphic convergence to $(F_0,F)$ in (11). On the right (10) gives the right sides of (12), now with variable $\zeta$ in place of $\zeta_0$, since
$$
 R\big(\Psi(t,p_R+\zeta/R)-\Psi(t,p_R)\big)
 \ \longrightarrow\ D_p\Psi(0,p_0)\zeta .
$$
Derivatives converge on smaller polydiscs. The simple solution persists by the implicit function theorem, or by contracting after applying the inverse limiting derivative to the error. All marked parameters are nonzero at the obtained points. Thus they lie in the required good open. The base equation cuts out the family at $t$, and the remaining full rank gives transversality there. This implies transversality in $V$, since the graph equations on that family are pulled back from $V$. The resulting additive coordinates differ from $Rz_R$ by a bounded amount, as claimed.

Let the resulting uniform bound be $K>0$. Use (8) in the fixed neighborhood with $\eta=(2K+1)/R$. The lifts from distinct contacts are distinct. They have norm $O(R)$, giving the theorem after a constant rescaling of $R$.

