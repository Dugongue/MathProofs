# Rational Hodge classes under branched base change

Let $f:X\to C$ be a surjective morphism of smooth connected projective complex varieties with $C$ a curve. Let $S$ be the finite set of critical values. Write

$$
D^p(X)=\big(H^{2p}(X,\mathbf Q)\cap H^{p,p}(X)\big)/\mathrm{cl}\,\mathrm{CH}^p(X)_{\mathbf Q}.
$$

We give families of connected covers $\pi:C'\to C$, branched away from $S$, for which $Y=X\times_C C'$ has the same codimension-two defect as $X$. Write $q:Y\to X$ for the finite map. All cohomology is rational. The fiber product is smooth because $f$ is smooth at the branch values and $\pi$ is étale elsewhere.

## Two choices of family

**Finite groups.** Choose a nontrivial finite group $G$ with a finite presentation on nonidentity generators, all relators of length at most $L$ in the generators and their inverses. In a disk disjoint from $S$ take $\max(3,L+1)$ consecutive blocks of ordered branch points. Each block lists the labels $a,a^{-1}$ in succession for each generator $a$. Labels are the images of positive meridians along the arms of a star in cyclic order. Use trivial handle monodromy outside the disk. Each block has product one and generates $G$, so the data define a connected regular cover by the Riemann existence theorem. Vary the ordered points freely in $C\setminus S$ without collisions in the Hurwitz component of these data. This describes one component, with no assertion for every cover of the given degree.

For instance all nonidentity elements with the multiplication table relations allow four blocks. For the adjacent transpositions of the symmetric group use the Coxeter presentation with relators of length at most six, giving seven blocks. Passing to the quotient by a point stabilizer gives simply branched covers of the corresponding degree.

**One moving branch point.** For $d\ge2$ fix distinct regular values $a,b,c$. Take cyclic covers of order $d$ with exponents $+1$ at $t,c$ and $-1$ at $a,b$, moving only $t$ away from $S$ and the fixed marks. These exist by taking $d$-th roots of the line bundle of $t+c+(d-1)a+(d-1)b$ and normalizing. All choices of the root are allowed.

**Theorem.** At a very general parameter in either family the following hold. In the one-parameter case only countably many parameters are excluded.

1. Every rational Hodge class on $Y$ is the sum of a pullback from $X$ and Gysin images of rational Hodge classes on resolutions of components of fibers over $S$, with the resolution classes in codimension one less.
2. Pullback induces $D^2(X)\simeq D^2(Y)$. More generally it induces $D^p(X)\simeq D^p(Y)$ whenever the resolutions satisfy the rational Hodge conjecture in codimension $p-1$. If $f$ is smooth, pullback is an isomorphism on the rational Hodge classes themselves in every degree.
3. If the Lefschetz standard conjecture holds on the indicated resolutions, the rational Hodge conjecture in codimension $p$ on $X$ implies it in codimension $p$ on $Y$.

All conclusions descend to any intermediate cover by averaging over its subgroup. In dimension four the rational Hodge conjecture is equivalent for $X$ and $Y$ because the other codimensions follow from Lefschetz theory. The theorem also applies with $X$ replaced by $X\times T$ for any fixed smooth projective $T$, using the resolutions for that product and allowing the exceptional parameter locus to depend on $T$.

## Restriction to the punctured curve

For the regular cover split cohomology by deck averaging. The invariant part is pulled back from $X$, by the finite quotient theorem (finite pushforward has no higher direct images and the invariant constant sheaf descends). Call the kernel of averaging the new part. Pullback reflects algebraicity by pushforward and division by the degree.

At a very general point every rational Hodge class has finite monodromy orbit in the smooth projective family of total spaces. To see this, rigidify the covers by labeling a fiber over an extra fixed regular value, excluding collisions with that value. The choices of monodromy data are finite, giving a finite étale parameter cover of the configuration space. Equivalently take the finite covering given by the braid action on marked epimorphisms, then use Riemann existence on the universal punctured curve and normalize along the disjoint branch sections. The fiber marking kills deck ambiguity. Locally the completions are the usual power maps, so the curves and the base-changed total spaces form smooth projective families. We may work on any such finite cover and use powers of parameter loops. By the [Cattani–Deligne–Kaplan theorem](https://arxiv.org/abs/alg-geom/9402009), outside countably many proper algebraic loci the flat continuations of a Hodge class remain Hodge. A polarization is positive definite on the real Hodge classes of the given degree. The orbit after clearing denominators lies in a fixed lattice at fixed norm, hence is finite.

Let $B$ denote the branch set and $U=C\setminus(S\cup B)$. On $U$ write $E$ for the augmentation part of $\pi_*\mathbf Q$, the complement of the constants in the regular permutation representation. It has no $G$-invariants. For $k=2p>0$, Leray identifies the new part of the cohomology of $Y$ over $U$ with

$$
H^1(U,F),\qquad F=V\otimes E,\qquad V=R^{k-1}f_*\mathbf Q|_U .
$$

Indeed $U$ has cohomological dimension one for local systems, and the degree-zero term for $R^kf_*\mathbf Q\otimes E$ vanishes because branch meridians act trivially on the first factor and generate $G$ on the second. The same observation handles $k=0$. The identification is natural under motion of the punctures. The first factor comes from the fixed local system on $C\setminus S$.

Represent the restricted class by a cocycle $z$ for the representation $\rho$ on a fiber of $F$. Thus $A_\gamma(v)=\rho(\gamma)v+z(\gamma)$ is an affine action, with change of origin corresponding to a coboundary. We use the convention that ordered words multiply their actions in the written order. At each branch meridian $b$,

$$
z(b)\in(1-\rho(b))F.
$$

In fact the restriction to a small punctured disk comes from the smooth family on the filled disks upstairs. Its degree-one Leray component vanishes there. More explicitly the degree-zero edge component already vanishes on $U$, so on every filled disk the class vanishes by restriction to a fiber, a cohomology isomorphism. This proves the asserted local coboundary property.

## The disk argument

Suppose a closed disk avoids $S$, its boundary $\delta$ avoids the marks, its inside branch labels multiply to one and the outside contains meridians whose actions have no common fixed vector. Suppose also that a power of the boundary twist is available in the parameter family. The conclusion is

$$
A_\delta=1.
$$

Choose a basepoint outside. The twist fixes outside loops and conjugates inside meridians by $\delta$ up to choice of orientation, as is seen by dragging their common access path through the boundary annulus. Since $\rho(\delta)=1$, this preserves the linear representation. Its action on the cocycle is by precomposition, after removing any finite deck ambiguity by a power. Indeed the isotopy is supported away from $S$ and transports the fixed first factor identically at the basepoint, and the covering action is determined by its value on the marked fiber. The finite orbit gives a nonzero power fixing the class. The coboundary difference vanishes outside, so its defining vector is fixed by the outside meridians and is zero. Evaluating on each inside meridian $b$ now gives $N(1-\rho(b))z(\delta)=0$ for some nonzero integer $N$.

Consequently $z(\delta)$ is invariant under the subgroup generated inside. This subgroup acts through a finite group since $V$ is constant on the disk. Its averaging operator kills every $z(b)$ by the local coboundary property, hence kills the translation of their product as well. Thus $z(\delta)=0$. The affine identity is unchanged by changing the access path. For freely moving marks the twist is a full twist in the disk. For two marks with one fixed it is also realized by pushing the moving mark once around the fixed one.

## Finite groups and relations

Transport the finite-orbit problem to the reference star. For any ordered subsequence of arms whose labels multiply to one and which leaves an entire block unused, the product of the corresponding affine meridians is one. Indeed thicken the selected substar to a disk. Its boundary reads precisely that subsequence up to conjugacy. The unused consecutive block lies in one exterior sector and still generates $G$ there, since changing its common access path conjugates all its labels together. The disk argument applies. Auxiliary fiber markings can be placed off the star and strips, or forgotten up to finite deck ambiguity.

Applied to inverse pairs from different blocks this gives the same affine lift for every occurrence of each generator and inverse lifts for inverse letters. To compare two occurrences use an inverse in a third block. Each defining relator can then be read in successive blocks with a spare block outside. Thus the affine lifts define a representation of the finite group $G$. The barycenter of any orbit is fixed. Change the origin to make all branch translations zero.

It remains to test a set of simple based handle loops and meridians of $S$ in the exterior, denoted by $\beta$. Their $G$-monodromy is trivial. For each generator join its branch point in the first block to its inverse in the second by an embedded arc going once along $\beta$. A thin disk about this arc has boundary word, up to conjugacy,

$$
b_a\,\beta\,b_{a^{-1}}\,\beta^{-1}.
$$

For precision, place the two directions of the simple loop in the gap preceding the first block at the star center. Orient it so the returning direction precedes the departing one, then the selected first and second arms in cyclic order. Round the junction by joining departure to the first arm and return to the second. The two joins are disjoint and a spare block remains together outside. Each exterior generator can be drawn separately this way, inverting it if needed. The disk avoids $S$ even when the loop circles a puncture.

The linear part of $\beta$ commutes with the branch action. Hence the disk identity forces $z(\beta)$ to be fixed by $a$. Varying $a$ gives $z(\beta)=0$. These loops and the branch meridians generate, proving that the restricted class vanishes.

## One moving point

Each branch meridian acts on $F$ without fixed vectors, because its label generates the cyclic group. Its affine action therefore has a unique fixed point, defining a flat affine section near that puncture. Along any embedded arc from $t$ to $a$ or $b$ avoiding the other marks and $S$, the endpoint sections agree by transport. Indeed the two meridians in the disk about the arc have reciprocal labels and the mark $c$ is outside. Their affine actions are inverse by the disk argument.

Here is a collection of such arcs sufficient to glue a global section. On a surface of genus $g$ embed two vertices $t,a$ joined by $2g+1$ edges with disk complement. To construct this embedding, give the edges identical cyclic orders at both vertices and thicken the graph. The boundary advances by two positions every two steps, so there is one boundary component. Euler characteristic gives genus $g$ after capping. Add parallel edges cutting off bigons until $S\cup\{c\}$ can be placed with at most one puncture in each face. Add $b$ as a leaf joined to $t$ in a face. A homeomorphism places the marks at their prescribed positions. The endpoint sections glue on the thickened graph with its marked vertices removed. They extend across each disk or once-punctured disk since its boundary surjects on fundamental groups. This global fixed affine point says exactly that the cocycle is a coboundary.

## Recovering classes on the projective total space

We have proved that every new Hodge class restricts to zero over $U$, simultaneously in all degrees. For a smooth projective ambient variety the kernel of restriction off a divisor is the sum of Gysin images from resolutions of its components. This is the rational weight argument of Deligne, *Théorie de Hodge III*, Corollaire 8.2.8, recalled in [Benoist–Ottem, Theorem 2.1](https://arxiv.org/pdf/2003.02199#page=4). Indeed localization in homology and strictness pick out the pure lowest weight of the boundary homology, supplied by the resolutions. Semisimplicity of polarizable pure Hodge structures gives Hodge preimages after the Tate shift.

Every new Hodge class restricts to zero on every smooth fiber, including those over branch values, by local constancy. We will use the following injectivity observation. If a new Hodge class $\alpha$ restricts to zero on all resolutions above $S$, it vanishes. Choose the pullback of an ample class from $X$ and take the Lefschetz dual of $\alpha$ with the signs of the Hodge–Riemann relations. Explicitly, for $\dim Y=N$ replace each primitive term $h^j u$ with $u$ of type $(i,i)$ by $(-1)^i h^{N-2i-j}u$. This is again a rational new Hodge class, because the decomposition commutes with deck transformations. Its pairing with $\alpha$ is positive for nonzero $\alpha$ by primitive orthogonality and the bilinear relations. Yet the dual is supported over the removed values, and the projection formula gives zero pairing by the assumed restrictions. This proves injectivity.

In a Gysin decomposition of $\alpha$, project every summand to the new part by subtracting its deck average. The sum from the branch fibers restricts trivially to every resolution above $S$ by disjointness and hence vanishes by injectivity. Only bad fibers remain. This proves the first assertion. The second follows since in codimension two the required preimages are divisors by the Lefschetz $(1,1)$ theorem.

For the third assertion fix $s\in S$ and let $J:D\to X$ denote the union of the resolutions at $s$. Each sheet $u$ above $s$ gives the identical local situation, with map $J_u:D\to Y$. The maps $J_u^*J_{u*}$ all equal $A=J^*J_*$, by étale local identification over a small disk and excision for the supported pushforward. Different sheets are disjoint. Thus a Hodge preimage $\beta_u$ in the first assertion gives

$$
J_u^*\alpha=A\beta_u,\qquad
A:H^{2p-2}(D)(-1)\longrightarrow H^{2p}(D).
$$

The class $J_*\beta_u$ downstairs is algebraic by the hypothesis on $X$, so $A\beta_u$ is algebraic. Under the Lefschetz standard conjecture on $D$ the two spaces admit algebraic polarization pairings with algebraic inverses. Indeed the Lefschetz decomposition projectors and inverse Lefschetz maps are algebraic, and the primitive pairings are signed cup products with powers of an ample class. Therefore the polarization adjoint $A^\dagger$ is algebraic. It is also the adjoint for the positive Hodge metrics, as $A$ respects the Weil operators. Choose a rational polynomial $P$ such that $P(A^\dagger A)$ inverts $A^\dagger A$ on its nonzero spectrum and vanishes at zero, by the minimal polynomial. Then

$$
\beta'_u=P(A^\dagger A) A^\dagger(A\beta_u)
$$

is algebraic and $A\beta'_u=A\beta_u$. Reassemble the Gysin images for all sheets and bad values and subtract the deck average. The restrictions still agree with those of $\alpha$ by equivariance. Injectivity proves equality and hence algebraicity.

## Application to pencils

Suppose for each bad value specialization from the cohomology of its fiber to that of a nearby fiber is injective in degree $2p$. Then every new Hodge class in that degree restricts trivially to the bad fibers by compatibility with specialization. Injectivity above shows there are no such classes.

In particular take a Lefschetz pencil on a smooth projective $N$-fold $M$, with smooth base locus $Z$, one ordinary node per singular fiber and nonzero rational vanishing cycle at each node. Set $X=\mathrm{Bl}_Z M$. The vanishing cycle exact sequence has its sole local reduced cohomology in degree $N-1$. The map from nearby cohomology to that line evaluates on the nonzero vanishing cycle and is surjective. Thus specialization is injective in all degrees. For the covers above we obtain, by the blowup formula with its algebraic summand maps,

$$
D^p(Y)\simeq D^p(M)\oplus D^{p-1}(Z).
$$

For example, on $M=\mathbf P^4$ a general pencil of degree $m\ge5$ has these properties. The vanishing cycles span primitive middle homology and are conjugate up to sign by Picard–Lefschetz theory for the very ample embedding. The primitive part is nonzero by adjunction since a smooth member has holomorphic three-forms. The surface $Z$ satisfies the rational Hodge conjecture by the divisor theorem. Hence these fourfolds $Y$ satisfy it in every degree. In the cyclic family the parameter curve $C'$ has genus $d-1$ by Riemann–Hurwitz. The incidence hypersurface in $\mathbf P^4\times C'$ has canonical bundle the restriction of $\mathcal O(m-5)\boxtimes(K_{C'}\otimes\pi^*\mathcal O(1))$, ample for $m\ge6$.
