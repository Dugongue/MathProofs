# Reading a rigid sign by a plane section of the augmented orbit

Let $k=\mathbb F_3$. A product $G$ of general linear groups acts on the space $W$ of based tensor diagram data by the usual bounded-order operations. Let $\chi$ be a product of designated determinants. For a source $x$, form the augmented orbit closure
$$
X=\overline{\{(gx,\chi(g)):g\in G(\bar k)\}}\subset W\times\mathbb A^1.
$$

**Theorem.** Suppose $G_x$ is smooth and has trivial geometric points. Given a bound $D\ge\deg X$, the sign of an ordinary comparison to $y$ can be recovered with one ordinary decision query and randomized work polynomial in $D$ and the diagram length. There is no supplied parametrization, inverse chart, transporter, or list of defining equations. The error probability can be made smaller than any prescribed inverse polynomial.

More generally it suffices that the augmented orbit map be separable and $-1\notin\chi(G_x(\bar k))$. A second version uses only a small-degree **forward** map onto a separating hypersurface. It can apply even if $\deg X$ is large. We also exhibit a rigid family for which every separating forward map and hypersurface have exponentially large degree product.

## The two sheets

First check ordinary comparison. Suppose $y=P x$ with $P\in G(k)$. For a guess $\eta\in\{1,-1\}$, sample
$$
a=(gx,\chi(g)),\qquad b=(g'y,\eta\chi(g'))
$$
with independent $g,g'$ over a large finite extension $E/k$. For the correct guess these are independent translates on the same geometric orbit. For the wrong guess $b$ is outside $X$. Indeed the two orbits in $W\times\mathbb G_m$ are disjoint by the hypothesis on $G_x$ and have equal dimension, and each orbit is open in its own irreducible closure. The boundary in the full affine ambient space is invariant and has strictly smaller dimension, so it cannot contain a point of the other orbit. No closed-orbit hypothesis is used. Here the action on the extra coordinate is by $\chi$.

Put $r=\dim X$, computed as the differential rank of the augmented map. We assume $r\ge1$. A zero-dimensional orbit of a connected group is fixed and the sign is positive.

## Producing a separating hypersurface

Choose a random linear map $L:W\times\mathbb A^1\to E^{r+1}$. With high probability the closure $Y=\overline{L(X)}$ is an absolutely irreducible hypersurface of degree $d\le D$, the map from the group to it is generically separable, and the wrong sheet is not contained in it after projection.

Here is a degree-controlled justification. Require rank $r$ on the tangent image at $(x,1)$, a nonzero minor condition of degree $r$ in the projection entries. Also choose the $r+1$ rows so that their affine hyperplanes through $q=(x,-1)$ have empty common intersection with the projective closure of $X$. At each stage the current projective components have total degree at most $D$ by Bézout. None is the point $q$. The next random hyperplane contains any given component with probability at most $1/|E|$, since containing a point other than $q$ imposes a nonzero linear equation, even over the algebraic closure. Outside these failures dimension drops at each step, including elimination of the finite last section. This excludes the projection center at infinity as well as any preimage of $Lq$. Thus the projection extends to a projective morphism on the closure, so $Lq\notin Y$. Degree cannot increase, by intersecting with generic linear sections and pulling them back. The failure probability is at most $(r+(r+1)D)/|E|$.

Choose this projection before and independently of the two group samples. Fix any such projection for the remaining argument. The equation $F$ of $Y$ need never be computed. For the wrong guess $F(Lb)\ne0$ with high probability by the polynomial root bound, since $q$ lies on that sheet and $F(Lq)\ne0$.

**Forward-map variant.** Instead of random projection one may supply any rational map $L$ of polynomial size and degree whose image of $X$ is dense in an absolutely irreducible hypersurface of degree at most $D$, whose composite with the group has full generic differential rank on that image, and whose image of the other sheet is not contained in that hypersurface. Use the image dimension in place of $r$ below. No upper bound on $\deg X$ is then needed. Both sheets must meet the domain of definition densely. Use an explicit common denominator and numerator polynomials, of bounded degree and evaluable by polynomial-size circuits, with the denominator generically nonzero on both sheets. If the image dimension is zero, its single point can instead be compared directly by sampling the two images.

## Testing a guess using one formal branch

Write $A=La$, $B=Lb$ (or use the given rational map). Choose a random direction $v$ in the image ambient space and use plane coordinates
$$
z(u,t)=A+u(B-A)+tv.
$$
We compute one branch through $A$ by lifting it locally to the group. Write $\phi(h)=L(hx,\chi(h))$. At $g$ choose $r$ matrix-entry directions on which its derivative has independent columns. Require also that $v$ be independent of them in the target. Check also that $B-A$ and $v$ are independent. Count any failed test or undefined evaluation as a failed trial, without conditioning the other trial probabilities on success. With $h(u)$ varying only in those directions and $h(0)=g$, solve
$$
\phi(h(u))=z(u,t(u)),\qquad t(0)=0,
$$
modulo $u^{D^2+1}$. At each order the unknown coefficients enter by the same invertible matrix of derivative columns and $-v$. This is formal implicit inversion and needs no division by factorials. In particular the formal branch continues to every order. Its image lies in $Y$.

By linear equations find the space of all plane polynomials $p(u,t)$ of total degree at most $D$ such that $p(u,t(u))=0\bmod u^{D^2+1}$. Accept the guess if and only if **all** such polynomials vanish at $(1,0)$. For a wrong guess the restriction $F(z(u,t))$ itself belongs to the space but fails that evaluation whenever $F(B)\ne0$. This argument works over an algebraic closure even when the test is carried out over $E$, since the linear kernel commutes with extension of scalars.

For the right guess, generically $F(z(u,t))$ is irreducible of degree $d$ and smooth at the origin. Indeed [Bertini irreducibility for general hyperplane sections](https://stacks.math.columbia.edu/tag/0G4C), applied successively, gives irreducibility of the general plane section of the projective closure. It is generically reduced by transversality on the smooth locus. Passing to the affine part preserves the degree for a general plane. For the correct sign, right multiplication by the fixed rational transporter makes the second group variable another independent copy of the first. The induced rational map to the affine Grassmannian of planes is dominant because a general plane has a curve of intersection with $Y$, hence contains two distinct points in the dense open image of $\phi$. Their preimages and a third direction in the plane give parameters of the required form. More explicitly, the complement of that open in $Y$ has dimension at most $r-1$, so meets a general plane only in dimension at most zero. If $r=1$ the plane is the whole affine target and the assertion follows directly. Indeed the two points and $v$ need only give independent spanning directions within the selected plane. Dominance means the inverse image of the good planes is dense open in the irreducible sampling space. Separately, full differential rank at the first sample and smooth transversality to $v$ are dense open conditions there by separability and the freedom of $v$. Hence all these conditions hold simultaneously. This argument is geometric and makes no assumption that a general plane over a small finite field contains two rational points.

On this good locus, any polynomial of degree at most $D$ vanishing to order greater than $D^2$ on the branch must be divisible by the irreducible plane equation. Otherwise its local intersection multiplicity exceeds the Bézout bound $dD$. The formal coordinate $u$ is a local parameter because the derivative in direction $v$ is nonzero. Divisibility proves acceptance since $B$ lies on the curve.

## Polynomial control of the good samples

One need not use an effective Bertini bound. Regard the truncated substitution test as a matrix with columns the plane monomials of degree at most $D$. On a good plane the kernel has dimension
$$
\binom{D-d+2}{2},
$$
by the divisibility argument. A rank minor witnessing the complementary rank is therefore generically nonzero. Wherever this minor stays nonzero and the restricted $F$ is not the zero polynomial, the kernel must still consist of multiples of that restriction because its multiples of allowed degree already have at least the displayed dimension. A nonzero restriction is ensured by the nonvanishing of the directional derivative of $F$ at $A$ along $v$.

For an explicit degree bound, let $C\ge1$ bound the degrees of a common denominator and the numerators of the two sampled maps in the independent matrix entries. This includes clearing all matrix inverses. It is polynomial in the input degrees and dimensions. For the analysis alone, solve the **scalar** implicit equation $F(z(u,t))=0$. At smooth transverse samples the group lift gives exactly its unique branch regardless of which derivative columns were selected. Clearing the two sample denominators to power $d$ gives coefficients in the sampling variables of degree at most $K=3DC$. Write $\Delta$ for the coefficient of $t$ at $u=0$. Its nonvanishing includes the required transversality.

The coefficient of $u^j$ in the solution $t(u)$, $j\ge1$, has denominator $\Delta^{2j-1}$ and numerator degree at most $(2j-1)K$. Expand the recursion in rooted trees. Each node contributes one coefficient of the cleared scalar equation divided by $\Delta$. A node with fewer than two children consumes at least one order of $u$, since the terms $1,t$ at order zero were removed. Thus at most $2j-1$ nodes occur. The same forest argument for plane monomials, or multiplication of the series, shows the entire substitution matrix can be cleared by $\Delta^{2D^2}$ with entry degrees at most $2D^2 K$. A nonzero witnessing minor therefore costs degree at most $(D^2+1)2D^2 K$.

The other tests use the sample denominators, $\Delta$, a differential minor and an independence minor, or the wrong-sheet evaluation of $F$. Their combined required nonvanishings have total degree at most $30(r+2)(D+1)(C+1)$, by the quotient rule and clearing denominators. For a wrong guess, a failed linear test can simply reject that guess. A false acceptance requires the wrong-sheet evaluation to vanish. Draw independent uniform matrix entries, counting singular draws as failed trials, and independent uniform entries of $v$. The extra degree to ensure both samples belong to $G$ is $2\sum_i n_i$. The polynomial root bound over the extension applies even to nonzero polynomials with algebraic-closure coefficients. Thus it suffices to take the field size larger than, for example,
$$
1000\left((D^2+1)2D^2K+(r+2)(D+1)(C+1)+\sum_i n_i+(r+1)(D+1)\right).
$$
This leaves a constant success margin after both guesses and the projection bound. A trial not returning a unique accepted sign may output an arbitrary bit. Repeat independently and use majority. No odd-degree restriction is needed on this auxiliary field, since the original two signs are being compared as elements, not by quadratic characters.

## An exponential obstruction even with a single moving vertex

The degree promise cannot be made automatic for arbitrary rigid diagrams. Take one $n$-dimensional vertex with a single bilinear product $B$ and one vector pin $e_1$. The only nonzero products on the given basis are
$$
B(e_i,e_i)=e_{i+1}\qquad(1\le i<n).
$$
Use $\chi=\det$ on this vertex. Every automorphism fixes $e_1$ and hence all successive squares. This holds over every commutative base algebra, so the stabilizer scheme is trivial.

**Claim.** Every polynomial vanishing on the augmented orbit but not on the wrong sheet has total degree at least $2^{n+1}-2-n$. This is also a lower bound on $\deg X$.

Indeed choose a fixed $P\in\mathrm{GL}_n(\bar k)$ for which the polynomial does not vanish at $(Px,-\det P)$. Restrict to the translates $P\operatorname{diag}(t_1,\ldots,t_n)$ and put
$$
u_1=t_1,\qquad u_i=t_i/t_{i-1}^2\quad(2\le i\le n).
$$
These are independent torus coordinates by the triangular recurrence. Before applying $P$ the pin has coefficient $u_1$ and the nonzero product coefficients are $u_2,\ldots,u_n$. Applying fixed $P$ is linear on the diagram data. Keep the final scalar $z$ independent. The restricted polynomial in $(u,z)$ is nonzero by evaluation at $u=(1,\ldots,1)$ and $z=-\det P$, and its degree has not increased. It vanishes on
$$
z=(\det P)\prod_{i=1}^n u_i^{\,2^{n-i+1}-1}
$$
because the right side is the determinant of the translating matrix. Polynomial division in $z$ and density of the torus imply divisibility by this graph equation. Its total degree gives the claim. The generic projecting hypersurface above pulls back to a separating polynomial of degree at most $\deg X$, proving the second assertion.

For any separating rational forward map with numerator and common denominator degrees at most $h$, clearing the denominator of a separating hypersurface equation of degree $d$ gives a separating polynomial of degree at most $hd$. Thus $hd\ge2^{n+1}-2-n$. With separate denominators one may first multiply them, losing at most the number of output coordinates in this bound.

The same lower bound holds for every odd determinant power. A positive power multiplies all exponents by that power, and for a negative power one clears the monomial denominator to obtain a primitive linear equation in $z$, irreducible by the Gauss lemma. These exhaust algebraic characters of this single general linear group that agree with the determinant on rational matrices. This obstruction concerns ordinary polynomial degrees on the geometric orbit. It does not bound arithmetic circuit size or exclude extracting additional data from the input before passing to a new diagram. In fact on arbitrary presentations of this family the pinned vector and its successive squares directly give a basis, so the sign is elementary to recover. The example separates rational sign recovery from this particular geometric separation test.

## Scope

Rational fixedness alone does not force geometric separation. For example take labeled matrices generating the full matrix algebra in even dimension $n$ under simultaneous conjugation. The stabilizer consists of scalar matrices. Every ternary scalar has positive determinant in this dimension, yet geometrically the determinant map on the stabilizer is $a\mapsto a^n$ and is surjective. The two sheets then coincide. Even for trivial geometric stabilizer the preceding family rules out a universal polynomial degree bound for the designated character. The unrestricted reduction remains open.
