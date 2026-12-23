# Signature thresholds for integral sections of smooth quartics

Write $\mathcal O_L$ for the integers of a number field $L$. A section over a ring means a tuple of polynomials over that ring in the base coordinates satisfying the equation identically. A constant section means the tuple of fiber coordinates is constant. We use Truth Mines contribution 404, *Prove finite-fold Diophantine representation over all totally real integer rings*, only over the ordinary integers. It gives a polynomial representation of each computably enumerable relation with finitely many witnesses above each tuple. The questions on integer rings in [Ganz, Remark 11.11](https://hexagonmath.org/pdf/2612.00860v1#page=161) motivate testing one family across all number fields.

## Theorem 1. Section existence detects a complex place

For any $a\ge1$ and any computably enumerable $E\subseteq\mathbb Z^a$ there is a smooth surjection $X\to\mathbb A^a_{\mathbb Z}$ given by a single equation of total degree at most four with geometrically integral fibers, integral image $E$ and finite integral fibers. For **every** number field $L$, the following are equivalent.

1. There is a section over $\mathcal O_L$.
2. There is a constant section over $\mathcal O_L$.
3. The field $L$ has a complex place.

Even when every integer parameter has an integer point, no totally real extension suffices for a section. Nevertheless for any finite place $p$ of any $L$ there is a constant section over $\mathcal O_L[1/p]$, meaning the ring of elements integral outside $p$.

**Construction.** Take a finite-fold representation of $E$ with input $y$. Adjoin the tests

$$
s(1-s)=0,\qquad y_1=(1-2s)\sum_{i=1}^4 d_i^2 .
$$

These preserve existence and finiteness over the integers by Lagrange's theorem. Retain intermediate sums and products to turn all tests into quadratic or linear polynomials $f_j(y,w)=0$, with $w$ including all witnesses. Specifically retain $s(1-s)$ itself and write the second test by introducing $D=\sum d_i^2$ and testing $y_1-(1-2s)D=0$.

With parameter $x$ put $u=1+2t$ and use the list $H$

$$
u^2 f_j(y/u,w/u),\qquad b-u^2,\qquad uy_i-x_i b\quad(1\le i\le a).
$$

The first expressions mean their polynomial expansions. Put $q(v)=\sum_{i=1}^6 v_i^2$. Our equation is

$$
q(v)=c:=\frac{1-u^4}{8}-\sum_{h\in H} h^2.
$$

This has integral coefficients in $t$. In characteristic two the equation has the form $t+t^2+v_1^2+G=0$ with $G$ independent of $t,v_1$. Shifting $v_1$ by $t$ permits elimination of $t$. In other characteristics the equation equates one to a weighted homogeneous polynomial of weight four in $u,y,w,b,v$ with weights $1,1,1,2,2$ respectively. Euler's identity proves relative smoothness. Over an algebraically closed field of characteristic different from two write $q$ as three hyperbolic pairs. The resulting equation is irreducible by primitivity and linearity in the first coordinate of a pair, with nonempty fibers.

Over totally real integers, $u$ cannot vanish and the mean of the fourth powers of its conjugates is at least one by the norm inequality. Taking traces forces $u=\pm1$, $b=1$ and all $h,v_i$ zero. Over ordinary integers division of $y,w$ by $u$ gives exactly the original witnesses with the sign tests, each lifting twice. Over totally real integers a section would force the same identities polynomially by evaluation on the integer lattice. Thus $s/u$ would be identically zero or one, forcing the first parameter to have fixed sign in a real embedding. This is impossible.

**Approximation lemma.** Over any number field $L$, omit a single place $p$ which is finite or complex. For any fixed $c_0\in L^\times$ positive at every real place the points of $q(v)=c_0$ satisfy strong approximation away from $p$.

Indeed at finite places a quadratic form in six variables is isotropic and represents every scalar. Hasse–Minkowski gives a rational point $v_0$. The spin group acts transitively on the local points. Witt extension gives an isometry, whose determinant can be corrected by a reflection perpendicular to the target. At finite places its spinor norm can be canceled in the stabilizer because the five-dimensional complement contains a hyperbolic plane and products of two reflections realize all square classes. At infinity the spinor norm is trivial. The kernel of spinor norm is the spin image. The strong approximation theorem for simply connected almost simple groups applies to $\operatorname{Spin}(q)$ since it is noncompact at $p$. Approximate the local transformations moving $v_0$ into the prescribed opens, including the finitely many extra places where $v_0$ is nonintegral. Elsewhere impose preservation of the lattice, using the integral group model outside its finitely many bad places. This proves the lemma.

**Constant sections.** Set $y=w=b=0$. Then $c$ is independent of $x$ and equals $1/8$ at $t=-1/2$. At each dyadic place other than $p$ start with $t=0$ and represent the required residue by a single square using perfection. Lift in $t$ since its derivative is a unit. Choose the residue vector nonzero even when the residue to be represented is zero, using two ones. After lifting one may perturb $t$ locally to ensure $c\ne0$ while keeping an integral representation by the local implicit function theorem in a nonzero vector coordinate.

Choose global $t$ by additive strong approximation away from $p$, near these choices at dyadic places, near $-1/2$ at all real places and integral at the remaining finite places outside $p$. Require $c\ne0$ by also prescribing a suitable open at one odd place if necessary. At all odd places where $c$ is integral, solve integrally by setting $v_3=1$, using two squares for the remaining residue and lifting in $v_3$. Two squares suffice by intersection of sets of size greater than half the residue field. The approximation lemma gives a global $v$ integral outside $p$. Omitting a complex place gives an integral section, completing Theorem 1. ∎

## Theorem 2. Density of integral sections detects absence of real places

For the same family, the union of the images of all $\mathcal O_L$-sections is Zariski dense in $X_L$ precisely when $L$ is totally imaginary. If $L$ has both real and complex places, every such section lies in the proper closed locus $b=0$.

**Proof.** At a real embedding every section has bounded $u,v,h$ on the entire real parameter space, hence these polynomials are constant. Thus $b$ is constant. Now $u\ne0$ because $t=-1/2$ is not integral. The residual $s(u-s)$ being constant implies $s$ is constant. The residuals

$$
uD-\sum d_i^2,\qquad uy_1-(u-2s)D,\qquad uy_1-x_1 b
$$

are also constant. Consequently $x_1 b$ differs by a constant from a scalar multiple of a sum of real squares. This forces $b=0$.

For totally imaginary $L$ take the constant section constructed above with $c=c_0\ne0$. Fix its $t,y,w,b$. The possible integral vectors $v_0$ are dense in a nonempty finite-place open of the quadric by the approximation lemma off a complex place. They are Zariski dense by smoothness and geometric integrality. Choose a nonzero integral isotropic vector $l$ of $q$ by Hasse–Minkowski and clearing denominators. The scalars $m=2l\cdot v_0$ take infinitely many nonzero values.

Fix such a value and vector. Replace $t,y,w,b$ by arbitrary constants congruent to the original ones modulo $m$, and put $V=v_0+m z$ for any integral $z\perp l$. With the new coordinates form the polynomial vector

$$
v(x)=V+l\frac{c(x)-q(V)}{m}.
$$

The numerator is coefficientwise divisible by $m$ since the old $b$ was zero. Isotropy and $2l\cdot V=m$ give an integral section. These sections fill a Zariski dense subset of the slice $2l\cdot v=m$. Indeed over $L$ the formula parametrizes that entire slice, taking $V=v$ at any desired point, and integral congruence classes are dense in the affine parameter spaces, including the perpendicular space by clearing denominators in a basis. Each nonzero slice is an irreducible divisor since the equation solves linearly for the coordinate along $l$. Infinitely many such distinct divisors are dense in the integral total space. ∎

## Theorem 3. Nonthin approximation after omission of one place

Fix any integral parameter over any number field $L$ and any one finite or complex place $p$. In every nonempty open of the adelic fiber away from $p$, the rational points satisfying the open condition form a nonthin set in the fiber. Here thin means contained in a finite union of proper closed loci and images of rational points under generically finite dominant maps of degree at least two from integral varieties.

**Proof.** First impose any basic adelic condition, with integrality outside a finite list and $p$. Include all remaining archimedean and dyadic places in the list. Perturb at listed places so $c\ne0$ since a proper closed locus in a smooth geometrically integral variety has empty local interior. The projection to $t,y,w,b$ is now locally open by the implicit function theorem. Choose these coordinates globally by additive strong approximation away from $p$. Ensure $c\ne0$, adding one place if needed. The resulting $c$ is totally positive, with local solutions in the given opens and integral solutions elsewhere outside $p$ by the odd-place argument. Apply the approximation lemma. This proves strong approximation.

We recall why thin images can be excluded using further **integral** local conditions. For each covering map shrink the base to a smooth dense open where the map is finite étale, excluding the closure of any exceptional images. If the source is not geometrically integral, its rational points lie in a proper closed subset by conjugacy of its geometric components, so their images can also be discarded. For a geometrically integral source the geometric monodromy group acts transitively on the sheets. Some element fixes none because the mean number of fixed sheets is one and the identity fixes at least two.

Pass to a finite extension over which a connected geometric Galois closure and all deck transformations are defined. Take a sufficiently large prime splitting completely there with good reduction of these data, avoiding all previously used places. Such primes exist by Chebotarev and spreading out. Twist the reduced Galois cover by the chosen element as Frobenius descent datum. This geometrically integral twist has a residue-field point by Lang–Weil. The estimates are uniform here since the twists split over extensions of bounded degree and admit equations of bounded complexity by restriction of scalars and the descent equations. Its image has Frobenius acting without fixed sheets, so the original cover has no residue-field lift there. Smooth lifting gives a nonempty integral residue neighborhood. No rational point there comes from the cover since finite maps are proper and a lift would reduce. All models may be taken over the chosen open after discarding finitely many primes.

Use one new prime per cover and one more to avoid all proper closed loci by smooth local density. Strong approximation with these additional integral opens avoids the prescribed thin set. ∎

In particular over a field of mixed signature, even in the presence of arbitrary compatible local neighborhoods away from one complex place and integrality at all finite places, the integral points on each fiber escape every prescribed thin set. All integral polynomial sections nevertheless land in the same proper closed subset.
