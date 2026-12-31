# A single velocity observation with arbitrary quadratic equations at infinity

Consider the unforced incompressible Navier–Stokes equations of viscosity one on $\mathbb R^3$. The observation is the vertical component of velocity at the origin. All the initial velocities below are horizontal, so the heat equation gives observation zero for every input and every time.

We construct a closed linear space of data in which the image of the parameter unit ball can be arbitrarily small in $H^4$. After projectivizing the parameters, the directions for which

$$
\int_1^\infty t^{1/2}|u_3(t,0)|\,dt<\infty
\tag{1}
$$

can form **any compact metric space**, simply by allowing different subsets of one fixed orthogonal sequence of initial fields. Every unit input has the same radial energy spectrum. The fields are smooth, band limited and of finite energy. The solutions exist globally and are regular.

There is also a finite-dimensional arithmetic version. For a suitable fixed family, the directions satisfying (1) give the very same projective scheme as a space of mixed Hodge substructures on one smooth rational affine cubic. In this family a single primitive pairing question about (1) is undecidable, even though two global solutions always give coprime pairing values 4 and 9. Section 7 specifies the lattice and obtains the full pairing spectra with one elementary transvection. In Section 8, with no restriction to rational directions, deleting just one basis field from a fixed sequence gives a $\Sigma^0_2$-complete existence problem.

The proof uses actual solutions at fixed amplitudes. There is no differentiation in the data, no sampling subsequence and no singularity assumption. The underlying cancellation comes from the pressure projection. The individual terms carrying the equations are interactions of two horizontal waves that generate vertical velocity.

## 1. The realization theorem

Let $E$ be a real Euclidean coordinate space or real $\ell^2$. Let $Q_1,Q_2,\ldots$ be any finite or countable list of real homogeneous quadratic polynomials, each using only finitely many coordinates of $x\in E$.

**Theorem.** There is a bounded linear map $L$ from $E$ to the horizontal solenoidal fields in $H^4(\mathbb R^3)$, with Fourier support in the unit ball, such that the following hold.

* $L$ is a positive scalar times an isometry in $L^2$ and its $H^4$ operator norm may be arbitrarily small. For almost every $r>0$ the integral of $|\widehat{Lx}(r\theta)|^2$ over the unit sphere is a fixed function of $r$ times $\|x\|^2$.
* For every $\|x\|\le1$ the global regular solution $u_x$ from $Lx$ satisfies, with a common $\omega>0$ and constants $c_j>0$,

$$
u_{x,3}(t,0)=t^{-13/10}
\sum_{j\ge1}c_j Q_j(x)\cos(j\omega\log t)+O(t^{-2})
\qquad (t\ge1).
\tag{2}
$$

The series is absolutely uniformly convergent on the unit ball and the remainder bound is uniform there. One may take $c_j$ rational. The whole velocity at the origin is vertical. The same scalar expansion holds uniformly on each bounded part of the horizontal plane through the origin.

Thus (1) is equivalent to all $Q_j(x)=0$, to $u_{x,3}(t,0)=o(t^{-13/10})$ and to $u_{x,3}(t,0)=O(t^{-2})$. Indeed a nonzero continuous periodic function of $\log t$ stays bounded away from zero in absolute value on intervals of fixed positive logarithmic length recurring arbitrarily late. Its contribution to (1) diverges, whereas the remainder is integrable with the weight. Fourier uniqueness isolates the equations. More precisely, for $T=2\pi/\omega$ the polynomial $c_j Q_j$ is exactly

$$
\lim_{a\to\infty}\frac2T
\int_a^{a+T} e^{13s/10}u_{x,3}(e^s,0)\cos(j\omega s)\,ds .
\tag{3}
$$

This identifies the equations themselves, which matters when the ideal they generate is nonradical. No infinitesimal information is attributed to a set of real points alone.

For context, the [relative heat theorem](../EverywhereLocal/Heat.md) describes the leading behavior in the bulk. Here the entire linear contribution disappears in the observation. We prove the needed next-order estimates directly.

## 2. A uniform second-order expansion

Write $H_t=e^{t\Delta}$ and

$$
\mathcal B(v,w)(t)=-\int_0^t H_{t-s}\mathbb P\operatorname{div}(v\otimes w)(s)\,ds ,
$$

with $\mathbb P$ the Leray projection. Put $\beta=9/5$, $a=3/20$ and $\delta=2/5$. For integers $k\ge1$ let $X_k$ have norm

$$
\sup_{t\ge0}(1+t)^{a+(k-1)\delta}
\left(\|v(t)\|_2+(1+t)^{3/4}\|v(t)\|_\infty\right).
$$

Assume the initial field $f$ is small in $H^4$, and its Fourier transform has angular $L^2$ norm at radius $r$ at most $\epsilon r^{\beta-3}\mathbf1_{r\le1}$, with small $\epsilon$. Then $\|H_t f\|_{X_1}\le C\epsilon$ by radial integration, using Plancherel and Fourier $L^1$. In particular the $L^\infty$ exponent is $\beta/2=9/10$.

The heat-projected derivative kernel at time $s$ has $L^p$ norm bounded by $C_p s^{-2+3/(2p)}$ for $1\le p\le\infty$. Indeed besides first derivatives of the heat kernel it involves integrals from $s$ to infinity of third derivatives, by the multiplier for the inverse Laplacian. Gaussian derivative bounds give the assertion. Consequently

$$
\mathcal B:X_i\times X_j\longrightarrow X_{i+j}
\quad(i+j=2,3)
\tag{4}
$$

is bounded. For $t\ge2$ and $s\le t/2$ use the product in $L^1$ with decay exponent $\gamma=2a+(i+j-2)\delta$. The kernel costs $Ct^{-5/4}$ or $Ct^{-2}$ in the two output norms and integration costs $Ct^{1-\gamma}$ since $\gamma<1$. For $s\ge t/2$ use the kernel in $L^1$ and the product in the output norm, at cost $Ct^{1/2}$ times the product bound. This gives (4), using $a+1/4=\delta$. For $t\le2$ the integrable kernel in $L^1$ suffices throughout. If $i+j=4$ the early integral is bounded since $\gamma=11/10>1$, and the late $L^\infty$ bound is $O(t^{1/2-\gamma-3/2})=O(t^{-21/10})$. In particular

$$
\|\mathcal B(v,w)(t)\|_\infty\le C(1+t)^{-2}
\|v\|_{X_i}\|w\|_{X_j}\quad(i+j=4).
\tag{5}
$$

The embedding $X_2\subset X_1$ gives the small fixed point in $X_1$. It is the regular solution. For instance the small $H^4$ forward mild construction of [Sections 2 and 4 of the heat note](../EverywhereLocal/Heat.md) uses the same forward Picard iterates. More explicitly their Fourier envelopes under absolute values and time supremum are bounded at each interaction by $C|\xi|^{-1}$ times convolution, which is bounded on weighted Fourier $L^2$ of order four into itself by the estimate there. Thus for small $H^4$ data they converge also in bounded continuous $H^4$, with positive-time smoothing by the heat equation.

Set $v=H_t f$, $w=\mathcal B(v,v)$ and $z=\mathcal B(v,w)+\mathcal B(w,v)$. Then $u-v\in X_2$ and $u-v-w\in X_3$ by (4). Expanding once more gives

$$
u-v-w-z=\mathcal B(u-v,u-v)
+\mathcal B(v,u-v-w)+\mathcal B(u-v-w,v).
$$

Its uniform norm is $O((1+t)^{-2})$ by (5). We will use horizontal fields with $Rf=-f$ for the rotation $R$ through $\pi/3$ about the vertical, acting on both argument and vector. Thus $R^2u=u$ and $Rz=-z$ by equivariance. At the origin $u$ is vertical and $z_3=0$. Since also $v_3=0$, only $w_3$ needs to be computed there.

On a bounded part of the horizontal plane we also have $z_3=O(t^{-2})$. To detail the spatial estimates, for $t\ge1$,

$$
\|\nabla^l y(t)\|_\infty\le C_l t^{-9/10-(k-1)\delta-l/2}
\quad ((y,k)=(v,1),(w,2),(z,3)),\quad l=0,1,2 .
$$

For $v$ this is radial integration. For each successive bilinear term use derivatives of the kernel on the first half of the integral, gaining $t^{-l/2}$, and put derivatives on the product in the second half using the already established estimates, enlarging constants on compact positive time intervals. This proves the bounds by induction. Use one derivative for $z_3$. For $w_3$, invariance under $R^2$ forces the horizontal gradient at the origin to vanish, so two derivatives give an error $O(t^{-23/10})$ on the indicated sets.

## 3. A nonzero interaction in every required angular mode

First allow complex data, using a complex bilinear product. Use spherical coordinates $r>0$, $p=\xi_3/r\in(-1,1)$ and horizontal azimuth $\theta$. Write $e_\theta=(-\sin\theta,\cos\theta,0)$. For any positive odd multiple $m$ of three take Fourier profiles

$$
A_\alpha(\xi)=r^{\beta-3+i\alpha}a_m(p)e^{im\theta}e_\theta,\qquad
B_\lambda(\xi)=r^{\beta-3+i\lambda}b_m(p)e^{-im\theta}e_\theta.
\tag{6}
$$

Here $a_m,b_m$ are real smooth functions supported away from the poles, respectively even and odd. Normalize both angular factors in $L^2$ of the sphere. Both modes have $R$ eigenvalue $-1$. The parameter $\lambda$ here is a real frequency, unrelated to the exponent $\beta$.

For the moment do not truncate at $r=1$. Let $D_m(\alpha,\lambda)$ be the vertical value at $(1,0)$ of the sum of the two ordered bilinear interactions of the free heat evolutions of (6). With the angular functions suitably chosen this is real analytic in the two real frequencies and is **not identically zero**.

Here are the convergence details. At positive time $s$ each free heat field has $L^2$ norm $O(s^{-a})$ and uniform norm $O(s^{-9/10})$. The kernel bounds of Section 2 give convergence of the early integral since $2a<1$, and of the late integral by smoothing. The same bounds apply to absolute Fourier integrals. In the first half bound the convolution of the two heated absolute profiles pointwise by their $L^2$ norms and integrate the final heat derivative multiplier in $L^1$. In the second half use the two Fourier $L^1$ norms and the supremum of that multiplier, bounded by $C(1-s)^{-1/2}$. Small changes in the real radial powers leave strict integrability at zero frequency and at $s=0$. This gives holomorphy in a strip in both frequencies by domination.

We prove nonvanishing before integrating the two radii. Let $\xi,\eta$ have radii $r,l$, vertical cosines $p,q$, azimuths $\theta,\phi$, horizontal radii $r',l'$, and set $k=\xi+\eta$. Up to a fixed nonzero constant the multiplier in the vertical component is

$$
i k_3\frac{(e_\theta\cdot k)(e_\phi\cdot k)}{|k|^2}
=-i(rp+lq)\frac{r'l'\sin^2(\theta-\phi)}{|k|^2}.
\tag{7}
$$

Indeed both input vectors have zero vertical component, leaving precisely the longitudinal correction of the Leray projection. Interchanging inputs gives the same multiplier. Its heat factor is

$$
\int_0^1 e^{-(1-s)|k|^2-s(r^2+l^2)}\,ds .
$$

Take $p=0$, $q=1/2$ and $(r,l)=(\epsilon,2\epsilon)$. Divide (7) by $\epsilon$ and let $\epsilon\downarrow0$. The heat factor tends uniformly to one and the azimuthal dependence, up to a nonzero constant, becomes

$$
\frac{\sin^2\psi}{A+B\cos\psi},\qquad \psi=\theta-\phi,\qquad A>B>0 .
$$

Its Fourier coefficient of order $m$ is nonzero for every $m\ge2$. In fact the coefficients of the reciprocal denominator are $C(-d)^{|j|}$ for some $0<d<1$, by the geometric series after writing the denominator as a positive multiple of $1+2d\cos\psi+d^2$. Multiplication by $\sin^2\psi$ gives at $m\ge2$ the extra factor $(2-d^2-d^{-2})/4$.

Fix $\epsilon$ sufficiently small for the chosen $m$. At $p=0$ changing $q$ to $-q$ reverses the sign of the vertical multiplier and preserves the heat factor. Thus one may take an even positive bump near zero for $a_m$ and opposite bumps near $\pm1/2$ for $b_m$. By continuity the angular integral is nonzero on an open set of radius pairs. The radii here are unequal, so there is no singular denominator in this continuity argument. With the fixed real powers and volume factors included, the remaining integral in $\log r,\log l$ is the Fourier transform of a nonzero $L^1$ function by the absolute bounds above. Fourier uniqueness proves the assertion about $D_m$.

Parabolic scaling gives the corresponding value at $(t,0)$ exactly as

$$
t^{1/2-\beta-i(\alpha+\lambda)/2}D_m(\alpha,\lambda) .
\tag{8}
$$

This follows by scaling both frequencies by $t^{-1/2}$ and time by $t$. Each heated profile contributes $t^{-(\beta+i\alpha)/2}$ or $t^{-(\beta+i\lambda)/2}$ and the time integral with one derivative contributes $t^{1/2}$.

## 4. Assembling one real family

Expand all the $Q_j$ in monomials. Assign a distinct positive odd multiple $m$ of three to each occurrence of a monomial, reserving infinitely many unused modes. For that occurrence in $Q_j$ we require

$$
\alpha+\lambda=-2j\omega,\qquad D_m(\alpha,\lambda)\ne0 .
$$

A single positive $\omega$ works for the entire list. Indeed for each occurrence fix a real $\alpha$ for which the function of $\lambda$ is not identically zero. Its exceptional $\omega$ form a discrete set in $(0,\infty)$. Avoid the countable union of all these sets.

For a Fourier profile $A$ write $A^\#(\xi)=\overline{A(-\xi)}$. For a monomial $d x_b x_c$ use the real field with Fourier profile

$$
x_b(\sigma A_\alpha+(\sigma A_\alpha)^\#)
+x_c(\tau B_\lambda+(\tau B_\lambda)^\#),
\tag{9}
$$

where $\sigma,\tau$ may be complex constants. At the origin only interactions whose signed azimuthal orders sum to zero contribute to vertical velocity, by rotation invariance of that scalar evaluation. Thus distinct $m$ never interact there at second order. Within a mode, the two $A$ terms alone or the two $B$ terms alone give zero vertical value by reflection in the horizontal plane. Each pair has a definite reflection parity, so its self-interaction is reflection invariant. The two surviving cross terms, counting each in both orders, are conjugates. By (8) their sum is

$$
2 x_b x_c\,t^{-13/10}
\operatorname{Re}\left(\sigma\tau D_m(\alpha,\lambda)e^{ij\omega\log t}\right).
$$

Choose $2\sigma\tau D_m=c_j d$ and $|\sigma|=|\tau|$. The rational number $c_j>0$ can be made so small for the finitely many terms of that equation that the sum of their squared angular coefficients, counting both reflected partners, is at most $2^{-j-2}$. It may also be chosen so $c_j\sup_{\|x\|\le1}|Q_j(x)|\le2^{-j}$. These choices are independent between equations.

At every radius the angular factors of different absolute orders are orthogonal. The two signs of a given order are orthogonal, and the two reflection parities are orthogonal. Consequently the squared angular norm is $r^{2\beta-6}\sum_i d_i x_i^2$ with $0\le d_i<1$. For each coordinate add in a distinct reserved mode an even-parity $A_0$ profile and its reflected conjugate scaled to supply the missing $1-d_i$. This changes no quadratic vertical observation. The resulting angular norm is $r^{\beta-3}\|x\|$. The infinite sums are justified by taking finite sets of whole modes. The squared angular norm of any omitted tail after removing the radial factor is independent of radius and tends to zero for each $x$ by the orthogonal decomposition. The bounds of Section 3 then pass the bilinear integral to the limit.

Finally multiply by a sufficiently small positive rational number and cut off at the unit frequency ball to define $L$. Absorb the square of the small factor into the $c_j$. The map is real, divergence free and horizontal. Radial integration gives the claimed scaled isometry, boundedness in every Sobolev norm and smallness in $H^4$. In particular all the unit inputs have identical norms in every radial Fourier weight for which these norms exist.

Cutting off changes the quadratic observation by $O(t^{-2})$ uniformly in space. Indeed in the difference one heat factor comes from frequencies above one. For $s\le t/2$ its $L^2$ norm times that of the other is bounded by $C s^{-2a}e^{-s/2}$, integrable on $(0,\infty)$, and the kernel costs $Ct^{-2}$. For $s\ge t/2$ the two uniform norms have the analogous exponential gain and the kernel costs $C(t-s)^{-1/2}$ in $L^1$. This argument also compares the full and cut-off profiles at the origin. The spatial estimates in Section 2 apply directly to the cut-off fields. This proves (2) and the theorem.

## 5. Every compact metric space by restricting the inputs

We use the unit sphere of $E$ modulo sign, with the norm quotient topology, as the space of directions. The test (1) is independent of the sign by (2). Because $L$ is a scaled isometry, these are also the directions of the actual initial fields in their $L^2$ topology.

Let $K_0=[0,1]^{\mathbb N}$ be the Hilbert cube. Take a countable unital rational algebra $\mathcal A$ of continuous functions on $K_0$ containing the coordinate functions and closed under $f\mapsto\sqrt{|f|}$. For instance start with rational polynomials in finitely many coordinates and iterate the operations. Enumerate the functions without repetition. Choose positive rational weights $w_f$ so that $\sum_f w_f^2(1+\|f\|_\infty)^2<\infty$. Use the parameter Hilbert space with coordinates $x_f$ and write $y_f=x_f/w_f$.

Use the following countable homogeneous quadratic equations for all $f,g\in\mathcal A$.

$$
y_1(y_{f+g}-y_f-y_g)=0,\qquad
y_1 y_{fg}=y_fy_g .
\tag{10}
$$

If $y_1=0$, the square equations force all coordinates to vanish. Otherwise the quotients $y_f/y_1$ form a unital rational algebra homomorphism to $\mathbb R$. It is positive because every nonnegative member is a square. Comparison with rational constants makes it bounded for the uniform norm. Its values on the coordinate functions specify a point of $K_0$, and uniform density of the finite-coordinate polynomials by Stone–Weierstrass implies it is evaluation there.

Conversely each evaluation gives the direction of $(w_f f(z))_f$ for $z\in K_0$. The summability condition makes this map continuous into the norm topology before normalization, and the constant coordinate prevents vanishing. Thus it is a homeomorphism onto the solution directions by compactness.

Every compact metric space embeds as a closed subset $K$ of $K_0$, for example by suitably normalized distances to a countable dense set. Delete the basis fields indexed by functions vanishing on $K$. Their common zero set is exactly $K$. Indeed outside $K$ choose a basic rational open box containing the point and disjoint from $K$. A product of positive parts of the affine inequalities defining the box is positive at the point and zero on $K$. These positive parts belong to $\mathcal A$ by closure under absolute values. Applying Section 1 once to (10) proves the compact-space assertion, including the empty case. The retained directions form the entire solution set of (1) on the retained space.

## 6. Exactly which sets of permitted inputs admit a solution?

Think of a subset $M\subset\mathbb N$ as allowing the corresponding basis fields, with all choices of square-summable coefficients. Give these subsets the product topology of zero-one sequences. A family of subsets is increasing if adding permitted fields preserves membership.

**Classification.** For systems as in Section 1, existence of a nonzero direction satisfying (1) defines an increasing $F_\sigma$ family of permitted sets, meaning a countable union of closed sets. Conversely, **every increasing $F_\sigma$ family** occurs, using one fixed sequence of fields with distinguished inputs indexed by $\mathbb N$ and auxiliary fields whose permitted set is fixed for the given family.

For the upper bound restrict coefficients to the weakly compact Hilbert unit ball. Each finite-coordinate equation is weakly continuous. The conditions $x_i=0$ whenever $i\notin M$ are jointly closed in the product. Require $|x_j|\ge1/k$ for one index $j$ and one positive integer $k$. Projection from this compact set gives a closed set of permits. The union over $j,k$ suffices by homogeneity. Increasingness is immediate.

For the converse write the desired family as $\bigcup_n K_n$ with each $K_n$ compact in the zero-one cube. It is also the union of their upward closures. Use independent copies of (10), numbered by $n\ge1$. In each block use Section 5 to restrict to $K_n$, viewed inside the Hilbert cube. Let $x_{n,i}$ denote the weighted coordinate for the $i$th coordinate function in block $n$. Add real coordinates $s_{n,i}$ and equations

$$
s_{n,i}^2=s_{n+1,i}^2+x_{n,i}^2,\qquad n,i\ge1 .
\tag{11}
$$

The distinguished fields are precisely those for $s_{1,i}$. If $s_{1,i}$ is forbidden, all $x_{n,i}$ vanish. If every block is zero, square summability forces every $s_{n,i}=0$. Thus a nonzero solution has a nonzero block giving an element of some $K_n$ contained in $M$. Conversely use that block alone and put $s_{k,i}=|x_{n,i}|$ for $k\le n$ and zero for larger $k$. This is square summable, and rescaling gives a unit direction. All equations are fixed independently of the closed sets. Only the auxiliary deletions use the $K_n$.

## 7. One finite family, one cubic and one elementary transvection

Here the projective scheme of directions passing (1) can be smooth and isomorphic over $\mathbb Q$ to ordinary projective space. Its integral pairing spectra along a single elementary transvection can nevertheless have undecidable membership, inclusion, equality and cofiniteness problems.

For any projective scheme over $\mathbb Q$, choose homogeneous quadratic equations after a Veronese embedding. Indeed raise all generating equations to a common degree at least two by multiplying by every monomial of the needed degree. They become linear equations in the Veronese coordinates. The Veronese itself is given by quadratic exchanges between two monomials, since repeated exchanges connect all groupings of a given product. Multiplying each linear equation by every coordinate leaves its ideal sheaf unchanged and makes it quadratic. Apply Section 1 to the resulting list. The polynomial outputs (3) define the given scheme after real base change and their rational coefficients give its model over $\mathbb Q$. It is these outputs that specify the scheme, including any nilpotents.

For the smooth example take the full Veronese $X$ with lattice and tests constructed in [Pairing spectra, Sections 3–5](Spectra.md). Use its quadratic exchange equations in Section 1, in the coordinates of the given embedding. A rational direction means a real line in parameter space spanned by a rational vector. Its physical representative is the field obtained from a unit vector on that line. The two choices of sign agree on the test (1). Each rational direction passing (1) has primitive representatives $\pm v_D(z)$, where $z$ is a primitive integral vector and $v_D$ lists all degree-$D$ monomials. Primitivity follows because the pure powers occur.

On one fixed cubic the rational mixed Hodge subobjects of the graded dimensions in the cited construction correspond exactly to these same directions. Their bottom lines have intersection lattices generated by the same $v_D(z)$ in a coordinate summand. Rational Betti subspaces stable after transport to étale homology at just one prime, or at all primes, give the same answer. No change of the fluid family is needed as the arithmetic test varies.

Let $U$ be one elementary integral transvection and $\varphi$ one primitive row on the finite parameter lattice. For integer $t\ge0$, write $S_t$ for the values of $|\varphi U^t v|$ on primitive representatives of rational directions passing (1). The variable $t$ here indexes the lattice test, independently of physical time. By [the simultaneous prime and primitive construction](Spectra.md), one can choose this fixed pair so that

* every composite occurs at every index, in particular 4 and 9,
* membership of 1 is any preassigned computably enumerable set of indices,
* independently, the primes congruent to 3 modulo 8 occur according to any preassigned computably enumerable relation between indices and those primes, with every other prime permanent.

The elementary reason for the separation is that $1+8(t-a)$ has absolute value one just at $t=a$ and never has absolute value a probe prime. Multiplication by a probe prime gives that prime at $a$ and composites elsewhere. The cited Veronese construction enforces exactly the permitted linear polynomials on power-free values. Its full classification and sharp threshold for arbitrary $k$-free values thus hold verbatim for the fluid directions.

One may combine all the decision problems just mentioned on a single orbit. Reserve the even rows for the universal enumeration of enumerable sets of probe primes, without the value one, and use the odd rows for any nonrecursive enumerable membership pattern of one. The probe primes are an infinite effectively listed sequence by Dirichlet's theorem on primes in progressions. On the even rows the reductions in [Section 7 of Pairing spectra](Spectra.md) give $\Pi^0_2$-complete inclusion and equality and $\Sigma^0_3$-complete cofiniteness. The matching upper bounds for all rows follow by enumerating the primitive representatives. This proves the claims. Integrality here concerns the finite-dimensional parameter lattice alone. The next result removes even that restriction on the directions by using countably many fields.

## 8. One deletion, real directions, and an exact logical bound

Here is an effective counterpart to Section 6. The input is an index of a field to remove from a fixed list. One asks for **any nonzero real direction** satisfying (1) on the remaining closed span. There is no lattice condition and no bound on the support of the direction.

Recall that a $\Sigma^0_2$ predicate relative to a binary oracle $O$ has the form $\exists k\,\forall l\, R^O(e,k,l)$ with $R$ decidable in that oracle. The following statement holds simultaneously for every $O$, including the empty oracle.

**Theorem.** There is one fixed orthogonal sequence as in Section 1 with distinguished fields $d_e$ and a separate collection of paired fields. Keep one field of each pair according to a designated bit of $O$. All other fields are kept except for the single deletion $d_e$. The set of indices $e$ admitting a nonzero solution is $\Sigma^0_2$-complete relative to $O$. In particular, with the choices for the empty oracle permanently fixed, this gives just one sequence and one deletion. The fields $d_e$ can be labeled along an orbit of a coordinate shift, by adding unused negative indices with their coefficients forced to vanish.

The upper bound holds for any Section 1 presentation with an effectively enumerated list of rational quadratic equations and oracle-decidable permits. Indeed choose a coordinate $j$ and require $|x_j|\ge1/k$ in the unit ball. For each finite initial list of equations, forbidden-coordinate conditions and partial norm bounds, feasibility is a finite rational semialgebraic decision by quantifier elimination over the reals. For example exhaust all coordinates by the bounds $\sum_{i\le l} x_i^2\le1$ and use the cube $[-1,1]^{\mathbb N}$. Feasibility of every finite stage is equivalent to simultaneous feasibility by compactness. The two initial existential integers followed by the universal finite-stage test prove the claim. This is a complexity bound for the specified presentation and decision question, without any assertion about arbitrary descriptions of smooth fields.

**Universal lower bound.** Use a fixed universal enumeration of effectively open subsets $U_{e,k}$ of the binary sequence space by finite binary strings, with $e,k\ge1$. Here $e$ indexes programs enumerating pairs of a positive integer $k$ and a string. Then

$$
\{e\mid \exists k\ O\notin U_{e,k}\}
\tag{12}
$$

is $\Sigma^0_2$-complete relative to $O$. In detail, membership in $U_{e,k}$ is witnessed by a finite stage and a matching string. Conversely for any predicate as above enumerate the finite oracle prefixes witnessing a negative answer to some $R^O(e,k,l)$. A halting negative answer uses only a finite prefix. The program with the original input fixed gives the required universal index. This proves completeness with the ordinary many-one convention, uniformly in the oracle.

Use one block for each $k$. In that block take a real coordinate $h$, Boolean coordinates $b_{i,0},b_{i,1}$ for every bit position $i$, coordinates $p_\sigma$ for finite binary strings, and a coordinate $z_e$ for every deletion label. We use logical coordinates here, each of which is a positive rational multiple of an actual Hilbert coordinate. For each variable $v$ other than $h$ impose $v^2=hv$. Impose

$$
b_{i,0}+b_{i,1}=h,\qquad
p_{\varnothing}=h,\qquad
h p_{\sigma a}=p_\sigma b_{|\sigma|+1,a}\quad(a=0,1).
$$

Linear equations here are multiplied by $h$. For every string $\sigma$ enumerated for $U_{e,k}$ impose

$$
p_\sigma(h-z_e)=0 .
$$

The paired fields are precisely those for $b_{i,0},b_{i,1}$ in each block, retaining $b_{i,O_i}$. A block with $h=0$ is zero by the square equations. Otherwise all ratios to $h$ are Boolean, and $p_\sigma/h$ detects exactly the prefixes of $O$. Hence $z_e$ is forced equal to $h$ if $O\in U_{e,k}$, and is free to be zero otherwise. The other $z$'s can all be set equal to $h$.

Within each block scale the actual coordinates to be $2^{-j}$ times their logical values in a fixed enumeration by positive integers $j$. A block with $h=1$ then has finite squared norm. Use (11) with $x_{k,e}$ the actual scaled coordinate for $z_e$ in block $k$, and $d_e$ the field of $s_{1,e}$. All resulting equations are rational, homogeneous quadratic and effectively enumerable, independently of $O$. Deleting $d_e$ forces the $e$th coordinate to vanish in every block. There must be a nonzero block for any nonzero solution, by square summability in (11). Conversely any one permissible nonzero block gives a solution by the finite tail construction of Section 6. This proves (12) for precisely the stated fluid problem. For the bilateral shift version, the extra equations on the remaining indices are simply squares. The shift is an isometry on the parameter space, with no claim that it commutes with fluid evolution.

**Uniformity of the fields.** The equations above can be presented as a total sequence by outputting the finitely many newly listed constraints at each stage, together with a padding equation if necessary. The analytic choices in Sections 3–4 can even be taken computable in the norm representation of $H^4$. Here is an existence proof to rule out hidden oracle information in these choices.

Use smooth bumps of the explicit type $\exp(-1/(1-z^2))$ on $|z|<1$ and zero outside, with rational translations and dilations. The integrals for $D_m$ are computable at rational frequencies. Indeed the first-half majorant of Section 3 bounds the discarded time interval $(0,\eta)$ by $C\eta^{1-2a}$ with an effective constant from radial Gaussian integrals. On $s\ge\eta$ one can truncate the two frequencies to compact annuli by the radial powers and Gaussian tails, using $|k|\le|\xi|+|\eta'|$ for input frequencies $\xi,\eta'$. The multiplier at $k=0$ has a continuous zero extension with bound $C|k|$. Elsewhere the truncated integrand has elementary derivative bounds on compact patches. This gives rational enclosures to arbitrary precision by uniform continuity, including the bump normalizations.

Choose $\omega$ by nested intervals inside $[1,2]$ of lengths tending effectively to zero. Within the preceding interval find rational bump parameters, a rational $\alpha$ and a smaller closed rational interval on which $D_m(\alpha,-2j\omega-\alpha)$ is certified nonzero for the required occurrence. Search for strict nonvanishing at rational interior points by the preceding enclosures, interleaving the precision tests. Section 3 and analyticity guarantee success. A neighborhood with a positive lower bound follows by the same truncation estimates uniformly in the phases and uniform continuity on the truncated region. Allocate one interval step to every equation, treating all its finitely many terms successively and shrinking even on padding steps. Each fixed coefficient is then computable. Choose rational $c_j$ with strict bounds as in Section 4. The geometric tail there makes the filler amplitudes computable as well. Use a fixed sufficiently small rational multiplier for the entire family, independent of the oracle. The basis fields have computable $H^4$ names by radial truncation and the orthogonal tail bounds. No numerical solution is needed.

## 9. The observation can start in a region at rest

All conclusions about (1)–(3) persist if the initial velocities must vanish on any prescribed bounded region. This version keeps the parametrization by a closed linear embedding. We do not require orthogonality, the exact radial spectra or band limitation after this modification.

Enclose the region in a ball about the origin. Every smooth horizontal divergence-free field $f$ used above has a horizontal stream function $\psi$ with $(\partial_2\psi,-\partial_1\psi,0)=f$, fixed to vanish on the vertical axis. Integrate the closed horizontal one-form $-f_2\,dx_1+f_1\,dx_2$ radially on each horizontal plane. Subtract the field with stream function $\chi\psi$, where $\chi$ is a fixed radial smooth compact cutoff equal to one on the ball. This preserves horizontality and the rotation character, since the normalized stream function commutes with rotations about the vertical. The subtracted field $g$ is compactly supported with mean zero, being formed of derivatives. Its derivatives of every fixed order are uniformly bounded on the input unit ball by band limitation of the original map and the radial integral.

Consequently $H_tg$ has $L^2$ and uniform bounds $O((1+t)^{-5/4})$ and $O((1+t)^{-2})$, by its first moment and the heat kernel. Its Fourier transform is $O(|\xi|)$ near zero and rapidly decreasing at infinity. Thus all free-field estimates of Section 2 hold for the modified family, reducing the overall multiplier if needed. The change in the quadratic term is $O(t^{-2})$ uniformly. On the first half of the time integral the product of the two $L^2$ bounds is integrable since $5/4+a>1$. On the second half use the two uniform bounds with the integrable kernel as before.

Finally the correction is compact into $H^4$ by fixed support, uniform higher derivative bounds and Rellich compactness. The new map has zero kernel, since a band-limited field equal to a compactly supported field is real analytic and vanishes on an open set. An injective compact perturbation of a bounded-below map is bounded below. Otherwise a sequence of unit vectors mapped towards zero would have convergent images along a subsequence under the compact part, hence a norm-convergent subsequence of inputs and a unit vector in the kernel. Thus the new parameter space is still closed and all topological assertions persist. For the effective version take a ball of integer radius and a computable smooth cutoff.

## 10. Even the whole leading energy hierarchy is independent of direction

For all the unit directions in Section 1 the leading constants in **every** fractional Sobolev energy and every time derivative of it are identical. Here the relative error can be taken $O_{s,k}(t^{-4/5})$, uniformly in the direction. More explicitly if $\kappa>0$ is the overall multiplier in Section 4, then for fixed real $s\ge0$ and integer $k\ge0$,

$$
(-1)^k\frac{d^k}{dt^k}\||D|^s u_x(t)\|_2^2
=t^{-3/10-s-k}\left(
2^k\kappa^2\int_0^\infty r^{2s+2k+2\beta-4}e^{-2r^2}\,dr
+O_{s,k}(t^{-4/5})\right).
$$

Here $|D|$ is the Fourier multiplier $|\xi|$. This uses the original band-limited family. The comparison with the [full derivative theorem](Hierarchy.md) is that here we can identify the profile for the leading energies directly from the initial spectra, and rotation cancels the first error term.

Indeed for large $T$ rescale velocity by $T^{9/10}u(T\tau,\sqrt T\,y)$, using the same rescaling on $v,w$ of Section 2. Write the results as $U,V,W$, and put $\epsilon=T^{-2/5}$. The equation now has nonlinear coefficient $\epsilon$. On $1/2\le\tau\le2$ the $L^2\cap L^\infty$ bounds in Section 2 give

$$
V=O(1),\qquad W=O(\epsilon),\qquad U-V-W=O(\epsilon^2).
$$

These estimates persist in every fixed spatial Sobolev norm and with any fixed number of time derivatives near $\tau=1$. Here are details to preserve the powers of $\epsilon$. Write $B=W/\epsilon$, $C=(U-V-W)/\epsilon^2$. The three equations for $V,B,C$ are heat equations with right sides respectively zero, $\mathcal D(V\otimes V)$ and

$$
\mathcal D\big(V\otimes(B+\epsilon C)+(B+\epsilon C)\otimes V+
\epsilon(B+\epsilon C)\otimes(B+\epsilon C)\big),
$$

where $\mathcal D=-\mathbb P\operatorname{div}$. All coefficients are bounded. From bounded derivatives through order $l$ in $L^2\cap L^\infty$ on one interval one gets order $l+1$ after moving its left endpoint slightly to the right. In the mild formula starting at $b$ place $l+1$ derivatives on products, using the $L^1$ kernel bound $C(\tau-\sigma)^{-1/2}$. The highest derivative terms occur linearly with bounded coefficients. On a subinterval of length $\eta$ the supremum of the order-$l+1$ norm weighted by $(\tau-b)^{1/2}$ is bounded by a constant plus $C_l\sqrt\eta$ times itself, since the two inverse square root factors integrate to $\pi$. The free term uses just one heat derivative. Choose $\eta$ small and restart as needed. The fields are smooth for each fixed $T$, so absorption gives uniform bounds. Induction proves all spatial estimates. Time derivatives follow from the equations in Sobolev norms by multiplication and boundedness of the projection there.

Under $R$, the fields $V$ and $B$ have opposite signs, so their cross term in every radial Sobolev inner product vanishes identically in time. Thus the rescaled energies and their derivatives at $\tau=1$ differ from those of $V$ by $O_{s,k}(\epsilon^2)$. Evaluating the heat energies by radial integration, the cutoff at $\sqrt T$ makes an exponentially small error. Undo the scaling to obtain the formula. In particular all the changes of topology and arithmetic in Sections 5–8 occur within one common leading hierarchy.
