# Retractions onto an even sphere with finite fibres and equidistributed cup squares

Fix an even integer $d\ge 2$. Can an integral sphere retraction be detected by testing maps to spaces with finite homotopy groups, then requiring arbitrarily accurate agreement of real measurements of its cup square? The following family passes all these tests simultaneously. An exact zero of even one measurement decides the retraction question, and that question is halting-complete.

**Status.** Informal proof conditional on the two cited OpenAI preprint theorems. The single-fold theorem supplies the finite fibres. The December 12 release's odd zeta theorem supplies the specific real measurements and their joint distribution. The latter input is unnecessary for the topological statements alone.

## Theorem

Let $K$ be the halting set. There is a computable family of finite CW pairs $(X_t,A)$, $t\in\mathbb N$, with $A=S^d$, formed by wedging on $n$ more $d$-spheres and attaching $r$ cells of dimension $2d$. Only one attaching map varies, by a multiple of the Whitehead square on $A$. The quotients $X_t/A$ have the same homotopy type, and the suspended pairs are all homotopy equivalent relative to $\Sigma A$.

1. Every map from $A$ to a space $Y$ whose $\pi_d$ at the image basepoint is finite extends to $X_t$. This works also for individual maps representing torsion classes in an infinite group.
2. The set $\mathcal R_t$ of retractions onto $A$ up to homotopy fixing $A$ is finite. It is nonempty exactly for $t\in K$. No total computable function of $t$ bounds its cardinality. We give an exact count below.
3. Write $u_x\in H^d(X_t;\mathbb Z)$ for the unique class with degrees $(1,x)$ on the spheres, $x\in\mathbb Z^n$. For the oriented cellular basis $e_j$ of $H_{2d}(X_t;\mathbb Z)$ and $k\ge 1$, form
$$
 \theta_{t,k}(x) =
 \sum_{j=1}^r \zeta(2j+1)^k
 \langle u_x\smile u_x,e_j\rangle
 \pmod{\mathbb Z}.
$$
For each $k$, its zero set consists precisely of degree vectors of retractions. For every fixed $h\ge 1$ and $M\ge 1$, on **every** residue class modulo $M$ the first $h$ measurements are jointly equidistributed in $(\mathbb R/\mathbb Z)^h$ over growing integer boxes. Convergence is uniform in $t$, box translations and the residue class as the shortest side tends to infinity.

Consequently, even after imposing any finite list of the extension tests in part 1 on the very same degrees, one gets simultaneous approximations to any prescribed finite list of measurements. For example, demanding distance less than $\epsilon$ from zero in the first $h$ coordinates leaves relative density $(2\epsilon)^h$ inside a suitable congruence class for $0<\epsilon<1/2$, whether or not $t$ halts.

## An integer system with controlled counts

By OpenAI, [*Single-fold Diophantine representations*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Single-fold-Diophantine-representations-September-24-2026/paper.pdf), choose $P$ with exactly one $w\in\mathbb N^m$ solving $P(t,w)=0$ for $t\in K$ and none otherwise. Here $0\in\mathbb N$. Over the integers use a variable $s$ with $s-t=0$ and the residuals
$$
 P(s,w),\qquad \sum_{\ell=1}^4 a_{i\ell}^2-2w_i-1\quad(1\le i\le m).
$$
The latter force $w_i\ge 0$. Introduce $z$ and $q(z)=(2z-1)(3z-1)$. Require $q(z)z=0$ and multiply every displayed residual by $q(z)$ before requiring it to vanish. Keep $s-t=0$ unchanged. Integrally, $z=0$ and $q(0)=1$. Modulo every $M$ we can instead take $q(z)=0$ by choosing $3z=1$ on the 2-primary part and $2z=1$ on the odd part, using the Chinese remainder theorem.

Replace the polynomial computations by acyclic integer addition and multiplication gates, introducing a fresh output variable at each step and retaining each final output equation $b=0$ separately. In particular take $b=q(z)z$ as a terminal multiplication with its own variable, unused elsewhere. Gate values extend the input uniquely over any ring. Write the resulting quadratic polynomials as $Q_{t,j}(x)$, $1\le j\le r$. Only $s-t$ depends on $t$. The common zero set $D_t$ has points modulo every $M$. Over $\mathbb Z$ it is empty off $K$, and on $K$ its size is
$$
 |D_t|=\prod_{i=1}^m 8\sigma_1(2w_i+1)
$$
by [Jacobi's four-square formula](https://dlmf.nist.gov/27.13) for ordered signed representations of odd numbers, where $\sigma_1$ sums positive divisors. This use of odd numbers gives both positivity and growth. Each $w_i$ is bounded by $|D_t|$ on yes instances. A computable upper bound for $|D_t|$ would therefore decide $K$ by bounded search in $P$.

## Realizing the equations and counting the entire fibre

Let $W$ be the wedge of the $n+1$ spheres with inclusions $\iota_i$ indexed from $0$, starting with $A$. Homogenize each $Q_{t,j}$ to degree two using $x_0$, writing the result as $\sum_{i\le l} c_{jil}x_i x_l$. Define
$$
 \beta_j=\sum_{i\le l}c_{jil}[\iota_i,\iota_l],\qquad
 L=|\pi_{2d}(S^d)|.
$$
Serre's finiteness theorem gives $1\le L<\infty$. For fixed $d$ this is a fixed integer. Attach the cells along $\beta_j$ precomposed with degree $L$. This implements the Whitehead product construction for sphere extension used by [Čadek, Krčál, Matoušek, Vokřínek and Wagner](https://arxiv.org/abs/1302.2370). We need the extra degree factor to control homotopies. Collapsing $A$ kills the sole variable term $-Lt[\iota_0,\iota_0]$. Suspending kills all Whitehead products, giving a wedge of suspended spheres and one $(2d+1)$-sphere per cell, with the original suspended wedge preserved.

For a map on $W$ fixing $A$, with degree vector $(1,x)$, the $j$th obstruction is
$$
 L Q_{t,j}(x)[\iota,\iota]\in\pi_{2d-1}(S^d)
$$
by naturality and bilinearity, where $\iota$ is the identity of $S^d$. The square has Hopf invariant $2$ up to orientation, since folding the two factors of the attaching wedge of $S^d\times S^d$ pulls the degree class back to their sum. Its square evaluates to $2$ for even $d$. Thus the retraction degrees are exactly $D_t$. The same Hopf calculation, by mapping each one-cell attachment to the cone of its composite into $S^d$, gives orientations with
$$
 \langle u_x^2,e_j\rangle=2L Q_{t,j}(x).
$$
Here the Hopf invariant multiplies by the degree of precomposition, by naturality on the top cell of the cone. For a map $f$ on $A$ representing a class of order $M$, use a solution modulo $M$ and choose integer lifts $x$. On the other spheres use $f$ precomposed with degrees $x_i$. Each obstruction is then $L Q_{t,j}(x)[f,f]=0$ since $M[f,f]=[Mf,f]=0$. This proves part 1 and works for a finite list using a common multiple.

Fix $x\in D_t$. The maps of $W$ relative to $A$ with these degrees form a path connected space $B_x$. Extending across the cells amounts to choosing paths from the composites to constant maps in
$$
 C=\prod_{j=1}^r \operatorname{Map}_*(S^{2d-1},S^d)_0 .
$$
One may use reduced cones here. Collapsing the radial basepoint segments of ordinary cones is a homotopy equivalence relative to $W$, by the cofibration property and contractibility of these segments joined at the wedge point. Thus the extension space has the homotopy fibre description for the composite map $B_x\to C$. Its components are the cosets in $\pi_1 C$ of the image of $\pi_1 B_x$, after a choice of path at the basepoint.

Already the unscaled composites along $\beta_j$ lie in the null components. The map factors through these composites followed by precomposition with degree $L$ in every factor. At the constant map this last operation acts on $\pi_1$ by multiplication by $L$ on $\pi_{2d}(S^d)$, by suspension of the degree map. It kills the group. Transport from the unscaled basepoint to the constant maps gives the same vanishing. Therefore
$$
 |\mathcal R_t|=L^r|D_t|.
$$
Counting restriction degrees alone would omit the factor $L^r$.

## Exact detection and simultaneous approximation

Apply OpenAI, [*Algebraic independence of odd zeta values*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/paper.pdf). For each $k\ge 1$, the distinct monomials $1,\zeta(3)^k,\ldots,\zeta(2r+1)^k$ are rationally linearly independent. Thus one exact zero modulo $\mathbb Z$ forces all the cup-square coordinates to vanish.

Order the terminal equations involving $b$ as $b-q(z)z=0$ and $b=0$, at positions $a,c$. Varying only $b$ by $M$ translates the first $h$ measurements by the vector with entries
$$
 v_k=2LM\big(\zeta(2a+1)^k+\zeta(2c+1)^k\big).
$$
For every nonzero $\lambda\in\mathbb Z^h$, $\lambda\cdot v$ is irrational by the same algebraic independence. On any line of $N$ successive permitted values of $b$, the absolute mean of the corresponding character is at most
$$
 \frac{2}{N|1-\exp(2\pi i\,\lambda\cdot v)|}.
$$
This geometric sum bound is independent of every other coordinate and of $t$. Averaging over the remaining coordinates and applying Weyl's criterion proves the claimed uniform equidistribution. Uniformity for boxes in the torus follows by approximating their indicators from above and below by continuous functions and then by trigonometric polynomials.

Finally choose the residue class of a modular solution for the common multiple of the orders in any finite set of tests. Every vector in this class works on the wedge for all those tests, while the preceding estimate still applies. The approximation statement concerns the real measurements modulo one. It does not assert that the integer cup-square coordinates themselves are small.
