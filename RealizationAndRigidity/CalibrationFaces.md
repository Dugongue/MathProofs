# Universal faces of the Grassmannian of three-planes

Let $G_{p,N}$ be the oriented Grassmannian in unit Plücker coordinates and $C_{p,N}=\operatorname{conv}G_{p,N}$ its mass ball. A constant calibration is a linear functional of maximum one on $G_{p,N}$. Its contact set is the set of maximizing planes. The convex hull of this set is the corresponding exposed face of $C_{p,N}$.

**Theorems.**

1. Every nonempty real projective algebraic set occurs, up to semialgebraic homeomorphism, as the full contact set of a constant three-form. Its distinct planes can be required to meet only at zero. Every locally integral calibrated three-cycle for this form is locally a finite sum of flat pieces with positive integer multiplicities.
2. The linear images of contact sets, allowing the ambient dimension to vary, are precisely the nonempty compact semialgebraic sets. In particular **every nonempty compact convex semialgebraic set is a linear image of one exposed face of a three-plane mass ball**.
3. Already $C_{3,10}$ has no finite semidefinite lift. The same holds for $C_{p,N}$ and its polar whenever $p,N-p\ge3$ and $\max(p,N-p)\ge7$.

The first result concerns real point sets. There is no assertion about nonreduced structures. The second result has sharp form degree. For one-forms the contact set is a point. A two-form in skew normal form calibrates exactly the complex lines in the top singular subspace with its induced complex structure. Indeed equality in the operator norm and Cauchy–Schwarz gives exactly this condition. These contact sets are connected.

The starting point is the Cartan three-form, whose equality case is classical (Tasaki, as discussed in [*Parallel calibrations and minimal submanifolds*](https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-56/issue-2/Parallel-calibrations-and-minimal-submanifolds/10.1215/ijm/1385129954.pdf)). We give the needed argument directly. For the convex background see [Sanyal, Sottile and Sturmfels, *Orbitopes*, Section 7](https://arxiv.org/abs/0911.5436). Their obstruction for $C_{3,6}$ concerns spectrahedra. [Kriebel](https://aleckriebel.com/research/grassmann-orbitopes-calibrations-separable-states/) excludes projected spectrahedra for $C_{4,12}$ via separable states. Below, quaternionic lines give a different obstruction in degree three.

## 1. A calibration on quaternionic matrices

Equip $W_m=\mathfrak{sp}(m)$, the real vector space of skew-Hermitian quaternionic matrices, with the Frobenius inner product $\langle A,B\rangle=\operatorname{Re}\operatorname{tr}(A^*B)$. Set

$$
\Phi(A,B,C)=\tfrac12\langle AB-BA,C\rangle .
$$

Cyclicity of the real trace makes this alternating. For unit matrices one has

$$
\Phi(A,B,C)=\langle AB,C\rangle\le \|AB\|_F
\le\|A\|_{\rm op}\|B\|_F\le1,
$$

since the skew part of $AB$ is $(AB-BA)/2$. Equality requires $\|A\|_{\rm op}=\|A\|_F$, hence quaternionic rank one, and likewise for $B,C$. A rank-one skew-Hermitian matrix has kernel orthogonal to its image, so has the form $q a q^*$ with $q$ a unit column and $a$ a unit imaginary quaternion. Equality in the product estimate forces the same image line for all three matrices. Conversely the frame

$$
(q i q^*,q j q^*,q k q^*)
$$

is orthonormal with value one. Changing $q$ by a right unit scalar rotates the imaginary basis with determinant one. These oriented planes, indexed by $\mathbb H\mathbb P^{m-1}$, give all equality cases. Write $w(q)$ for their unit trivectors. Directly,

$$
\langle w(q),w(q')\rangle=|q^*q'|^6 .
$$

Indeed, the cross Gram matrix comes from $a\mapsto h a\bar h$ on imaginary quaternions, where $h=q^*q'$. This is a rotation times $|h|^2$, or the zero map.

## 2. Prescribing the contact set

Let $L\subset\operatorname{Sym}_m(\mathbb R)$ be a linear space. Restrict $\Phi$ to the Euclidean subspace

$$
V_L=iL\oplus jL\oplus kL .
$$

An equality plane contained in this subspace must have a real representative $q$. In fact all entries of $q a q^*$ are purely imaginary for every imaginary $a$. Make one nonzero coordinate of $q$ positive real by right multiplication. The entries in its column then force every $q_j$ real, since $\operatorname{Re}(q_j a)=0$ for all imaginary $a$. Thus the contact set, whenever nonempty, is precisely

$$
\{w(x):\, x\in\mathbb R^m,\ |x|=1,\ xx^t\in L\}.
$$

The three summands give the three copies of $xx^t$ in the wedge. Distinct such planes intersect trivially. The continuous semialgebraic bijection from the corresponding projective set is a homeomorphism by compactness. Linear conditions on $xx^t$ express all homogeneous quadrics. Every real projective algebraic set has a quadratic presentation after a Veronese embedding. Choose a positive degree at least the degrees of the defining forms, multiply each form by all monomials to reach this degree, and impose the resulting linear equations on the Veronese coordinates. Multiplying linear equations by every coordinate makes them quadratic. The Veronese image itself is cut out by quadratic exchanges, since all groupings of a monomial into blocks of equal degree are related by exchanges of factors. This proves the contact-set assertion.

For a presentation over $\mathbb Q$, one can retain the standard metric and rational coefficients in dimension $3m^2$ by embedding the three symmetric blocks into all real matrices and pulling back the restricted form by orthogonal projection onto $V_L$. The projection has rational entries by the Gram matrix formula. A unit frame retaining unit volume under projection lies entirely in $V_L$, so no contact planes are added. A contact plane is rational precisely when the corresponding projective point is rational. Indeed its first block gives the line of $xx^t$, whose nonzero columns recover $[x]$, and the Veronese map has a rational inverse on its image.

## 3. Rigidity of calibrated cycles

Take a locally integral three-current without boundary in an open subset of $V_L$, calibrated almost everywhere by this constant form. It is locally mass minimizing, since the form is closed and has comass one. By the interior regularity theorem of Almgren (see [De Lellis and Spadaro, *Regularity of area minimizing currents III*](https://arxiv.org/abs/1306.1194)), its relatively closed singular set has Hausdorff dimension at most one.

By continuity every tangent on a smooth regular patch is calibrated. On such a patch write $P=xx^t$ for the smoothly varying trace-one projector. It is recovered by normalizing the line in the first block by its trace. Use the three block traces as local coordinates $t_1,t_2,t_3$ on the patch. Their differentials restrict to an isomorphism on each calibrated plane. For the inclusion with blocks $f_a$ this gives

$$
\partial_b f_a=\delta_{ab}P .
$$

Equality of mixed derivatives gives $\partial_b P=0$ by choosing $a\ne b$. Thus each regular patch is planar.

In any relatively compact open ball, extend each such patch in its affine plane through the complement of the singular set. This complement in the plane disk is connected. For example the union of rays from either of two given regular points through the singular set has three-dimensional measure zero by the dimension bound, so a two-segment path avoids it. The points in the disk outside the singular set having this same plane patch form both an open and a relatively closed set there, by closedness of the support and local planarity at any regular limit. Multiplicity is constant on it by the constancy theorem. Thus the whole disk, up to a null set, occurs with that multiplicity. Only finitely many such disks meet a concentric half-ball since each contributes a uniform positive mass in the larger ball and distinct disks overlap only in null sets. The singular set carries no three-dimensional mass. This proves the asserted local description.

In particular on the standard flat torus in the rational construction, a nonzero integral calibrated cycle exists exactly when the original projective set has a rational point. A rational plane gives a subtorus. Conversely lift the cycle to Euclidean space and extend a regular disk to a whole plane by the same argument on increasing balls. Its lattice translates are locally finite as distinct planes, so projection of the integer lattice to its orthogonal complement is discrete. This projection spans the complement, hence has rank equal to its dimension. The lattice kernel therefore has rank three, as required. The argument applies in the larger space used for rational coefficients, since all calibrated tangent planes still lie in the indicated subspace and the extra orthogonal coordinates are locally constant on regular patches.

## 4. Linear images

Let $K\subset\mathbb R^d$ be nonempty, compact and semialgebraic. By the finiteness theorem (Bochnak, Coste and Roy, *Real Algebraic Geometry*, Theorem 2.7.2), $K$ is a finite union of basic closed sets. Encode an inequality $g(z)\ge0$ by $g(z)=v^2$ in a new variable. The algebraic lift of each piece is compact, since its projection is compact and all added variables are bounded. Pad these lifts with zeros to a common dimension and take their finite union, again algebraic. Denote the resulting compact algebraic set by $D$.

Add one further coordinate $u$ with $|z|^2+u^2=R^2$ for $z\in D$ and $R$ larger than the maximal norm on $D$. Homogenize with coordinate $t$. Every real projective point has $t\ne0$ by the sphere equation. The original coordinates on the chart $t=1$ are recovered on unit representatives $b$ by the quadrics $(1+R^2)b_j b_t$.

Use the quadratic presentation of Section 2 with the full tensor coordinates $x=b^{\otimes e}$ of the Veronese map, imposing equality of repeated coordinates. This preserves unit length. Each $b_j b_t$ on the unit sphere is a linear function of $xx^t$ by contracting the other $e-1$ pairs of indices. Finally under the summand identification in the exterior cube, $w(x)$ is $(xx^t)^{\otimes3}$. Taking traces in two slots recovers $xx^t$ linearly. These maps on subspaces extend linearly to the ambient spaces. Their composite takes the contact set onto $K$.

Conversely contact sets are compact semialgebraic and linear images preserve both properties by compactness and Tarski–Seidenberg. Taking convex hulls proves the assertion for convex $K$. Convex hulls of compact semialgebraic sets in finite dimensions remain compact semialgebraic by Carathéodory's theorem.

## 5. The ten-dimensional obstruction

A semidefinite lift means a representation as a linear image of an affine slice of a finite-dimensional positive semidefinite cone. We also use the term spectrahedral shadow. Such representations pass to linear images and affine sections by imposing the extra linear equations on the lift.

Now $W_2$ has real dimension ten. Identify its quaternionic lines with the unit sphere in $\mathbb R^5$ by

$$
q\longmapsto X=\sqrt2(qq^*-I/2)
$$

in the trace-zero Hermitian matrices with Frobenius metric. Every unit matrix in that space comes from a line, since its eigenvalues are $\pm 1/\sqrt2$. We have $|q^*q'|^2=(1+X\cdot X')/2$. The Gram identity of Section 1 shows that $w(q)$ and

$$
2^{-3/2}(1,X)^{\otimes3}
$$

have identical pairwise inner products as families. They correspond by a linear isometry of their spans, because a linear relation is detected by the vanishing squared norm of the same combination. Consequently the Cartan face is linearly equivalent to the convex hull of all moments through degree three of points on $S^4$.

Identify $\mathbb R^5$ isometrically with trace-free real symmetric three-by-three matrices. Maximize the cubic $\operatorname{tr}(X^3)$ on this sphere. The maximizing set is

$$
X=\sqrt{3/2}(vv^t-I/3),\qquad v\in S^2 .
$$

Indeed, under the trace and norm constraints the multiplier equations make the three eigenvalues solve a common quadratic. Two are equal and comparison of the two possible signs selects the displayed orbit. This cubic is a linear functional on the moment coordinates. Its maximizing face therefore maps linearly onto $\operatorname{conv}\{v^{\otimes6}:v\in S^2\}$ by taking the tensor cube of $I/3+\sqrt{2/3}X$ and regrouping indices.

If this last body had a semidefinite lift then the cone of linear functionals nonnegative on it would be a spectrahedral shadow. Here is the duality detail. For a nonempty lifted body $\{T(Z):Z\succeq0,\ \mathcal A Z=b\}$ compress to the range of a feasible matrix of maximum rank. Convex averaging shows this contains the range of every feasible matrix. In this space there is a positive definite feasible point. For compact image, strict-feasibility duality for semidefinite programs gives

$$
\min \langle f,T(Z)\rangle\ge0
\quad\Longleftrightarrow\quad
\exists y,\quad T^*f-\mathcal A^*y\succeq0,\quad b\cdot y\ge0.
$$

On symmetric tensors this contradicts [Scheiderer, *Spectrahedral shadows*, Corollary 4.25](https://arxiv.org/abs/1612.07048), since nonnegativity of a ternary sextic on the unit sphere is global nonnegativity by homogeneity. Thus $C_{3,10}$ has no lift. The two successive faces only need to be affine sections in succession.

For $p\ge3$ and $N-p\ge7$, contract by a fixed unit simple $(p-3)$-covector and orthogonally project the remaining trivector to a fixed ten-space orthogonal to those directions. Each step takes a unit simple vector to a simple vector of norm at most one, or zero. This follows for contraction by using an orthonormal basis adapted to a single covector and iterating. Every unit simple trivector of the ten-space is attained by adjoining the fixed directions. Hence $C_{3,10}$ is a linear image of $C_{p,N}$. Hodge star exchanges $p$ and $N-p$. Finally, the same duality argument with a constant bound shows the polar of any lifted compact body containing zero in its interior is lifted. Apply bipolarity, noting that the mass balls are centrally symmetric and span their ambient spaces. This proves all three theorems.
