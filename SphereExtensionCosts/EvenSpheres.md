# Quantitative extension to even spheres by finite congruences

Let $X$ be a fixed connected finite simplicial complex with a piecewise Euclidean metric and $A$ a subcomplex. Fix an even $n\ge2$. Write $\omega$ for an orientation class in $H^n(S^n;\mathbb Z)$ and use the maximum norm on the free part of integral cohomology in fixed bases. Given $f:A\to S^n$ Lipschitz and $u\in H^n(X;\mathbb Z)$, assume there is a continuous extension pulling $\omega$ back to $u$. Set
$$
 T=1+\operatorname{Lip}(f)+\|u\|^{1/n},\qquad
 r=\operatorname{rank}_{\mathbb Q}\left(
 H^{n-1}(A;\mathbb Q)\xrightarrow{\,y\mapsto\delta(y\smile u|_A)\,}
 H^{2n}(X,A;\mathbb Q)\right).
$$
Here $\delta$ is the connecting homomorphism, and empty boundary has zero cost.

**Theorem.** There is an extension with the prescribed pullback and Lipschitz constant $O(T^{r+1})$. The implicit constant depends only on the fixed pair, metrics, degree and bases. The exponent is optimal for every $n,r$, already for simply connected complexes of dimension $2n$. Without boundary, every realizable primary class has a representative with cost $O(1+\|u\|^{1/n})$.

For $n=2$ see [the direct proof by rotations](SphericalHeight.md). We prove the assertion for even $n\ge4$. We use the linear nullhomotopy bound for maps from fixed sphere boundaries to $S^n$, from [Berdnikov and Manin, *Scalable spaces*, Theorem A](https://arxiv.org/abs/1912.00590). Indeed the volume form gives the required multiplicative representatives for the cohomology algebra of the sphere. A nullhomotopy fills a disk at the same cost up to constants by using an outer collar. We also use the classical computation of the rational homotopy groups of spheres and Serre finiteness. The proof is informal.

## 1. A finite congruence lemma

Use normalized simplicial cochains with the ordinary ordered cup product. Let $P_R$ for $R=\mathbb Z$ or $\mathbb Z/m$ be the simplicial space of pairs
$$
       a\in Z^n(-;R),\qquad b\in C^{2n-1}(-;R),\qquad db=a\smile a .
$$
In other words its simplices are these data on standard ordered simplices. A map from a simplicial set is exactly such data on that set. This is the homotopy fibre of the squaring map $K(R,n)\to K(R,2n)$, by pulling back the coboundary fibration from all cochains of degree $2n-1$ onto cocycles of degree $2n$. The simplicial group of all cochains is contractible by extension from boundaries, and the fibre is the cocycle model of $K(R,2n-1)$.

Put $P=P_{\mathbb Z}$. Choose on the singular simplicial set of the sphere a fundamental integral cocycle $U$ and a cochain $V$ with $dV=U^2$. This gives a map $p:S^n\to P$ in simplicial models. On a fixed ordered triangulation of the target we can take $U$ to be any chosen fundamental top cocycle there, by extending a cochain adjustment, and $V$ vanishes there by dimension. The homotopy fibre of $p$ has finite homotopy groups in all degrees and is simply connected. Indeed the primary map is an isomorphism in degree $n$. In degree $2n-1$ its value on a sphere map is, up to sign, the Hopf invariant. Trivialize the pulled-back primary cocycle by a primitive on the source sphere. The secondary evaluation is then the evaluation of the primitive cupped with the cocycle minus the pulled-back $V$, equivalently the cup-square coefficient on the mapping cone. The Whitehead square has invariant $\pm2$ by folding the product-cell attachment on $S^n\times S^n$. Thus the map is a rational isomorphism in this degree as well. The long exact sequence gives the claim.

**Lemma.** Given a dimension bound $d$, there is an integer $D>0$ such that for any finite simplicial pair $(Y,B)$ of dimension at most $d$ the following holds. Two maps to $P$ equal on $B$ and equal modulo $D$ have the same liftability through $p$ with a specified lift on $B$. Here a lift includes a homotopy over the base, so one can equivalently take a fibration replacement. The comparison is relative to $B$.

**Proof.** First we have
$$
 \mathop{\rm colim}_{m} H^j(P_{\mathbb Z/m};F)\ \simeq\ H^j(P;F)
 \tag{1}
$$
for every finite abelian coefficient group $F$, taking all moduli ordered by divisibility. To see this first use the analogous assertion for $K(R,1)$. With coefficients $\mathbb F_p$ we can restrict to $m$ divisible by $4p$. For a finite cyclic group the degree-one class is reduction and the degree-two generator is the central extension by $\mathbb F_p$ given by the cyclic group of order $mp$. The two-periodic cyclic resolution, with maps alternately generator minus one and the norm, gives a one-dimensional group in each degree and multiplication by the degree-two generator is periodicity (shift the resolution by two). On raising $m$ to $mp$ the extension splits after pullback, and only degrees zero and one survive. These identify with the cohomology of the circle.

Induct on the degree of the Eilenberg–Mac Lane space by the bar construction. Its simplicial degree $i$ has the $i$-fold product of the previous space, so the assertion holds there by field Künneth and filtered colimits. The first-quadrant bar spectral sequence gives it on the realization. Then the Serre spectral sequences of
$$
 K(R,2n-1)\longrightarrow P_R\longrightarrow K(R,n)
$$
give (1). These comparisons take filtered colimits page by page, which is exact. In each fixed total degree only finitely many filtration terms and pages are relevant. All spaces here have finite-dimensional cohomology in each degree for field coefficients, by the same arguments. General finite coefficients follow by short exact sequences.

Use the relative Moore–Postnikov tower of $p$ over $P$ through fibre degree $d$. All stages are simply connected and each new stage is the homotopy fibre of a class of the previous stage with finite coefficients, since the homotopy groups of the fibre are finite. This finite tower descends to some $P_{\mathbb Z/D}$ up to homotopy pullback. In detail, descend the first class by (1). Over larger multiples use its pullbacks. The resulting system of new stages again has property (1) with the integral stage on the right, by Serre comparison with the same fixed Eilenberg–Mac Lane fibre of finite type. Repeat for the finitely many classes. Equality after reduction now identifies all relative lifting problems to the last stage. Indeed a homotopy pullback replaces a lift by a lift over the reduced map, with the specified boundary data transported by the same equivalence. One can use actual pullbacks of fibrations for this statement. The remaining map from the sphere model to the last stage has $d$-connected homotopy fibre, so obstruction theory on $(Y,B)$ introduces no further conditions. This proves the lemma. $\square$

We use the usual equivalence between simplicial and topological homotopy for finite pairs. A homotopy lift agreeing on $B$ yields a continuous sphere map with that boundary and the indicated relative cochain data up to homotopy, using homotopy extension. No quantitative bound on this preliminary map is required.

## 2. Bounding the primary change

Write $X_j=A\cup X^{(j)}$. As in the two-sphere proof, homotope $f$ to the constant basepoint on the $(n-1)$-skeleton of $A$ at cost $O(T)$, returning to the original map at the end. This uses connectivity and the linear nullhomotopy estimate on the fixed skeleton, and fixed Lipschitz retractions of prisms onto their bottoms and sides. Take a continuous realizing map $F$ constant on $X^{(n-1)}$, by relative homotopy extension. Its degrees on oriented $n$-simplices form a cocycle $c_F$. The coefficients on $A$ are $O(T^n)$ by volume.

Choose an integral cocycle $c$ representing $u$ with precisely the same restriction on $A$, of size $O(T^n)$. Start with fixed representatives of free generators and torsion choices and correct the restriction by a coboundary, extending a primitive on $A$ by zero. A primitive of bounded linear cost on an integral image exists by a fixed lattice basis. Realize $c$ on $X_n$ by a map $F_0$ equal to $f$ on $A$ with cost $O(T)$, using packed degree-one balls of radius comparable to $|m|^{-1/n}$ for degree $m\ne0$.

The relative class $[c_F-c]$ is $\delta y$ for some $y\in H^{n-1}(A;\mathbb Z)$. We need the estimate
$$
 \big\|\delta(2y\smile u|_A)\big\|=O(T^{2n}). \tag{2}
$$
Here and below norms on cohomology disregard torsion. We justify this estimate so that it is independent of the cost of $F$.

Subdivide with mesh comparable to $1/T$ using shape-regular simplices, with a sufficiently small constant, and approximate $F_0$ simplicially on $X_n$, fixing the constant coarse $(n-1)$-skeleton. This is possible by the star criterion on a fixed target triangulation, from the Lipschitz bound. One may use regular edgewise subdivision then one barycentric subdivision on both sides to make the simplicial map ordered. Its Lipschitz bound is still $O(T)$. Change $F$ along this homotopy on $A$ keeping the coarse $(n-1)$-skeleton fixed, so the coarse degrees remain unchanged. Use the pairs $(a_F,b_F)$ pulled back on this fine triangulation. On $A$ the secondary cochain vanishes since the map is simplicial.

There is a real fine cocycle $a$ on $X$ agreeing with $F_0^*U$ on $X_n$, bounded by $O(1)$ on fine simplices. Here is one construction.

* Pull back a smooth top form supported in one open target simplex of integral one, choosing $U$ there to be the corresponding simplicial cocycle. On $X_n$ this closed piecewise form $\Omega$ has norm $O(T^n)$, and integrals over the coarse $n$-simplices equal $c$. Its fine integrals are $F_0^*U$.
* The Whitney form of $c$ on the coarse triangulation is closed of norm $O(T^n)$ on all of $X$. On $X_n$ its difference from $\Omega$ has a primitive of norm $O(T^n)$ with compatible face restrictions. This is the simplex contraction to Whitney forms. Recall the [Dupont contraction formula](https://arxiv.org/abs/1807.02517). On each simplex the homotopy is a finite signed sum of products of a Whitney form and iterated integrations along affine contractions to vertices. The identity $dH+Hd=1-W\int$ gives the primitive. On fixed simplices each integral operator has bounded sup norm by the bounded derivatives of the affine contraction in space and time. The same formula applies to this piecewise smooth input: on a test face or simplex it integrates pullbacks along a finite product of intervals, with Stokes' formula on the pieces cut out by the fine triangulation. Common faces cancel by compatibility. Equivalently the homotopy identities for integration to each vertex follow from prism Stokes, and the Whitney formula combines these identities. The traces of the primitive and its differential on every face obey the same bounds.
* Extend this primitive one coarse simplex at a time from the boundary by pulling it back by radial projection on an outer collar and cutting off smoothly before the centre. Both its norm and the norm of its differential remain $O(T^n)$, since the collar is fixed and the differential on the boundary is already bounded at this scale. Correct the Whitney form by the differential, with sign giving $\Omega$ on $X_n$. Integration on fine simplices now gives the desired cocycle by Stokes and the mesh bound.

We have $[a_F-a]=\delta y$ in real relative cohomology, by summing fine integrals over coarse simplices. Both cocycles agree on $A$. Write $a_F-a=dz$ with $z|_A$ representing $y$ over the reals. Such a primitive exists by the definition of the connecting map, adding a relative cochain to an extension of a representative. The identity
$$
 a_F^2-a^2=d(z\smile a+a\smile z+z\smile dz)
$$
gives $\delta(2y\smile u|_A)=-[a^2]$ since $a_F^2=db_F$ with $b_F|_A=0$. A fixed relative $2n$-cycle has $O(T^{2n})$ simplices after subdivision and each coefficient of the square is bounded. Evaluation on a fixed basis of cycles proves (2).

## 3. Changing the extension

Let $D$ be as in the congruence lemma for dimension $\dim X$. Write $M y=\delta(2y\smile u|_A)$, now over the integers. The induced matrix on free parts has rank $r$ and entries $O(T^n)$. By (2) and Cramer's rule we may replace $y$ by $y'$ with
$$
 \|y'\|=O(T^{n(r+1)}),\qquad y'-y=Dv,\qquad Mv=0\quad\text{integrally}.
$$
Indeed use the same torsion component and impose congruence on the free coordinates modulo $E$, where $E$ is $D$ times the exponent of target torsion (one for trivial torsion). Fix $My$ on the free part. For a nonzero rank-$r$ minor of determinant $\Delta$, reduce nonpivot variables modulo $E|\Delta|$ and solve for the pivot variables. The changes are multiples of $E$ and the pivot sizes are
$$
 O\big(T^{n(r-1)}(T^{2n}+T^n|\Delta|)/|\Delta|\big).
$$
For rank zero reduce all free coordinates modulo $E$. In either case the quotient of the change by $E$ maps to torsion, proving the last assertion.

Choose an integral cochain $z$ extending a representative of $v$ from $A$ to $X$ on the fine triangulation. Replace $a_F$ by $a'=a_F+Ddz$. The difference of squares divided by $D$ is
$$
 d(z\smile a_F+a_F\smile z+D z\smile dz).
$$
Its relative class is $Mv=0$. Choose a relative integral primitive $b$ and put $b'=b_F+Db$. This yields a map to $P$ equal to the old map modulo $D$ and unchanged on $A$. The lemma produces a global extension of $f$ with these primary data up to homotopy relative to $A$. Its absolute class is still $u$.

After making the coarse $(n-1)$-skeleton constant relative to $A$, the new degree cochain differs from $c$ by $\delta y'$ in relative cohomology. More explicitly the *difference* of pullbacks is a relative cocycle and homotopies fixed on $A$ change it by relative coboundaries. Use fixed cocycle representatives for $y'$ on the coarse boundary and extend by zero before taking the coboundary. We may therefore prescribe the degrees as $c$ plus this coboundary. Indeed differences by relative coboundaries are realized by homotopies on the $(n-1)$-faces of the specified degrees on their prisms, fixed on their boundaries, extended to the whole complex. The degree changes are the signed sums over the faces. With $B=T^{r+1}$ the new degrees are $O(B^n)$. Replace each map on an $n$-simplex outside $A$ by a degree representative of cost $O(B)$, extending the homotopy to $X$. We now have the desired metric bound through $X_n$ and a continuous extension.

## 4. The secondary integer

For dimensions $n<j<2n-1$ use linear nullhomotopies to fill each remaining $j$-simplex, then match the chosen global homotopy class relative to its boundary by inserting an element of the finite group $\pi_j(S^n)$ on an interior ball. This costs $O(B)$ using fixed representatives, and homotopy extension preserves global extendibility. In dimension $2n-1$ fill similarly but initially ignore the homotopy class. The new map $G$ on $X_{2n-1}$ has cost $O(B)$.

On boundaries of $2n$-simplices the Hopf invariants of $G$ are $O(B^{2n})$. This follows by integrating the pullback of a unit-integral form of degree $n$ against its coexact primitive, using the fixed $L^2$ estimate for primitives on the sphere, as in [the case $n=2$](SphericalHeight.md). Conversely any integer multiple $m$ of a fixed generator of the free part of $\pi_{2n-1}(S^n)$ costs $O(1+|m|^{1/(2n)})$ up to torsion. Write $|m|$ as a sum of four squares, postcompose the generator by maps of the indicated degrees (cost the $n$-th root of the degree), add by a fixed pinch and change source orientation if needed. Postcomposition multiplies Hopf invariant by the square of the degree, and the torsion correction costs a constant.

Compare the global extension $F$ now chosen with $G$ on individual $(2n-1)$-simplices. Their relative differences are sphere insertions. Let $l$ be the cochain of free coefficients for going from $G$ to $F$, zero on $A$. If the chosen generator has Hopf invariant $h\ne0$, then $h\,dl$ is minus the boundary Hopf cochain of $G$ by additivity on the incident faces. Thus $dl=O(B^{2n})$. Take a relative integral solution $l_0$ with $dl_0=dl$ of size $O(B^{2n})$ by the fixed primitive bound. Reduce the coordinates of $l-l_0$ in a fixed basis of the relative cocycle lattice modulo $D$. This gives
$$
 l=l'+Dz,\qquad dz=0,\qquad l'=O(B^{2n}).
$$

Apply the lemma again, this time relative to $X_{2n-2}$. In the pair for $F$ leave the primary cochain unchanged and subtract $Dh z$ from its secondary cochain, taking the sign convention in which the generator maps to $h$ in the fibre coordinate. The new pair still satisfies the equation and agrees with the old one modulo $D$.
 Here one may use the coarse triangulation. A lift gives a global map whose difference from $G$ has free coefficients $l'$. Indeed on a single simplex relative to its boundary the change of the pair is the image of $-Dh z$ in $\pi_{2n-1}(P)$ under translation by a fibre cocycle. This fibre group maps isomorphically to $\pi_{2n-1}(P)$, and a homotopy fixed on the faces preserves the relative difference. Implement these insertions and the actual torsion choices of the lift on $G$ at cost $O(B)$. This matches a global extension up to homotopy relative to $X_{2n-2}$. All higher sphere groups are finite, so linear filling and bounded insertion costs finish the induction. Dimensions above $\dim X$ throughout are simply omitted. Finally reverse the initial boundary homotopies. This proves the estimate.

## 5. Sharpness

For $r\ge1$ use
$$
 Z=S_0^n\vee S_1^n,\quad V=\bigvee_{j=1}^r S_j^{n-1},\quad
 A=(Z\times V)\vee S^{2n-1}.
$$
Fill each $S_j^{n-1}$ at the basepoint of $Z$ by a disk $D_j^n$. For $i=0,1$ let $\phi_{ij}$ on $\partial(D^n\times D_j^n)$ use the quotient onto $S_i^n$ with the second coordinate unchanged on $D^n\times\partial D_j^n$, and projection to the second disk on the other piece. Denote the extra sphere inclusion by $\iota$. Attach $2n$-cells by
$$
 \phi_{01}-\iota,\quad
 \phi_{0j}-\phi_{1,j-1}\quad(2\le j\le r).
$$
Use fixed triangulated mapping cylinders and cones on simplicial approximations as in the two-sphere proof. The resulting fixed complex is simply connected. The restriction in degree $n$ is an isomorphism since the disk boundaries give a basis in degree $n-1$ homology.

For an integer $m\ge1$, use on the product the projection followed by based degree $1,m$ maps to $S^n$. On the extra sphere use the Whitehead square followed by a degree $m$ map of $S^n$. The cost is $O(m^{1/n})$. By naturality and bilinearity this last class is **exactly** $m^2$ times the Whitehead square, including torsion. With constant boundary the disk degrees $b_j$ give, on the product boundaries, the corresponding Whitehead products. Since the square has infinite order, extendibility is equivalent to
$$
 b_1=m^2,\qquad b_j=m b_{j-1}\quad(2\le j\le r).
$$
Thus extensions exist with uniquely determined absolute primary class and every extension has $b_r=m^{r+1}$. The volume bound on the last fixed disk forces cost at least a constant times $m^{(r+1)/n}$. Here $T$ is comparable to $m^{1/n}$ and the obstruction rank is at most $r$, hence necessarily $r$ for large $m$ by the proved upper bound. For rank zero take $S^n\vee S^{2n}$ with empty boundary and increasing degrees on the first summand. This completes the proof.
