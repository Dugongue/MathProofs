# Sharp costs of extending maps to the two-sphere

## Statement

Let $K$ be a fixed connected finite simplicial complex with a piecewise Euclidean metric and $A$ a subcomplex, possibly empty. We use the unit sphere. Write $\omega$ for its integral orientation class. For $u\in H^2(K;\mathbb Z)$ let $h(u)$ be the maximum absolute coordinate of its free part in a fixed basis, with value zero if the free rank is zero.

Prescribe a Lipschitz map $f:A\to S^2$ and an integral class $u$. Assume that at least one continuous extension $F:K\to S^2$ with $F^*\omega=u$ exists. Write $\mathcal L(f,u)$ for the infimum of Lipschitz constants of such extensions, imposing equality with $f$ pointwise on $A$. Put
$$
 T=1+\operatorname{Lip}(f)+\sqrt{h(u)},\qquad
 r=\operatorname{rank}_{\mathbb Q}\left(
 H^1(A;\mathbb Q)\xrightarrow{y\mapsto\delta(y\smile u|_A)}
 H^4(K,A;\mathbb Q)\right),
$$
where $\delta$ is the connecting homomorphism. The empty map has Lipschitz constant zero.

**Theorem 1.** There are constants depending only on the fixed pair, metrics and basis such that
$$
               cT\le 1+\mathcal L(f,u)\le C T^{r+1}.
$$
The exponent $r+1$ is best possible for every $r\ge0$, even among simply connected four-dimensional finite complexes with fixed pair for each $r$. In particular the exponent is one whenever $H^1(K;\mathbb Q)\to H^1(A;\mathbb Q)$ is onto, since $u|_A$ extends. The full range of ranks is bounded by the codimension of that image.

The cost for $A=\varnothing$ has order $\sqrt{h(u)}$ for nonzero free part, in every dimension and without a simple connectivity assumption. Prescriptions on finitely many disjoint embedded subcomplexes homeomorphic to two-spheres have the same linear bound in $T$. The extra exponent for general $A$ comes from solving a linear system over the integers, whose coefficients depend on the class being realized.

### Application to a question about six-manifolds

[D. Ganz, *Arithmetic and universality in six-dimensional topology*, Question 30.3](https://hexagonmath.org/pdf/2612.01531v1) asks for a uniform power bound in Proposition 13.2, and when the area exponent $1/2$ is attained. On **all** the instances of that proposition, if $H_*$ is the least height of a realizing spherical class and $L_*$ the least Lipschitz cost, then
$$
                        c\sqrt{H_*}\le L_*\le C\sqrt{H_*}.
$$
In the coordinates of that preprint, formula (29) minimizes the first-block norm over the quadratic solutions satisfying the evaluation constraints. Theorem 4.1 there gives a spherical lift of each such solution with second block zero, and every spherical class projects to a solution. Thus the first-block minimum equals the full coordinate minimum in the displayed basis, and is comparable to it in any fixed basis. Apply Theorem 1 with empty boundary to a minimizing lift. When $H_*=0$ the prescribed evaluations vanish and a constant map works. The constants are independent of the matrix of evaluation constraints and its right side. This reasoning also applies to arbitrary fixed finite complexes with prescribed integral evaluations. Taking an integer constant above $C$ gives a computable power bound for each fixed complex. No algorithm for extracting the best constant from a variable triangulation is asserted.

There is a short independent argument in the particular setting of Theorem 4.1 of that preprint. Its fixed projection to a wedge of two-spheres with four-cells attached may be made Lipschitz using a finite polyhedral model. On the wedge realize the minimizing degree vector by maps of Lipschitz constant $O(\sqrt{H_*})$. Every attaching sphere then maps nullhomotopically by the quadratic equations. [A. Berdnikov's linear homotopy theorem for maps $S^3\to S^2$](https://doi.org/10.1112/topo.12239) fills each four-cell at the same order of cost. Composition with the fixed projection gives the desired estimate. The full proof below is independent of the six-manifold construction.

## Ingredients for the proof

We use [A. Berdnikov and F. Manin, *Scalable spaces*, Theorem A](https://arxiv.org/abs/1912.00590), namely that for a fixed finite simplicial complex, nullhomotopic $L$-Lipschitz maps to $S^2$ have $O(1+L)$-Lipschitz nullhomotopies. In particular a nullhomotopic boundary map of a fixed simplex extends at this cost, using the nullhomotopy on an outer collar and a constant on the remaining inner simplex. We also use [J.-P. Serre, *Groupes d'homotopie et classes de groupes abéliens*](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Serre-Classes.pdf) for the finiteness of $\pi_j(S^3)$, $j>3$, hence of $\pi_j(S^2)$ in the same range by the Hopf fibration.

Here are other elementary cost conventions.

* On a fixed two-disk with constant boundary one can realize degree $m$ at cost $O(1+\sqrt{|m|})$. Pack $|m|$ disjoint disks of radius comparable to $|m|^{-1/2}$ in a square and use rescaled degree-one collapses, reversing orientation if necessary.
* A map $S^3\to S^2$ of Lipschitz constant $L$ has Hopf invariant of absolute value $O((1+L)^4)$. For a smooth representative use the pullback of the normalized area form, of $L^2$ norm $O(L^2)$. Its coexact primitive has $L^2$ norm bounded by a fixed multiple of that norm by the spectral gap on the round three-sphere. The integral of their product gives the bound. Lipschitz maps admit smooth approximations in the same homotopy class with Lipschitz constant $O(1+L)$, by smoothing in charts followed by radial projection.
* Conversely a Hopf invariant $m$ costs $O(1+|m|^{1/4})$. Write $|m|$ as a sum of four squares. For each square postcompose the Hopf map by the two-sphere map of the corresponding degree, which multiplies Hopf invariant by the square of the degree. Add the maps by a fixed pinch and reverse the source orientation for negative $m$.
* To insert a sphere class in a disk map without changing its boundary, first compress the old map into the region outside a smaller concentric disk by a fixed radial collapse. Use the smaller disk with constant boundary for the new sphere class, rotating the target to match the basepoint. The cost is bounded by a constant times the sum of the two costs. Relative homotopy classes of extensions of a fixed nullhomotopic boundary map differ by such insertions, as is seen by adjoining a fixed nullhomotopy on a collar.

We may assume $f$ sends $A^{(1)}$ to one point $p\in S^2$. In fact its restriction to the graph is nullhomotopic. Use the linear nullhomotopy result there, then extend the homotopy over $A$ by a fixed Lipschitz retraction of $A\times[0,1]$ onto its bottom and the sides over the graph. Such retractions for finite simplicial pairs follow by extending one simplex at a time, projecting a prism to its bottom and side faces from a point above its top. Any extension of the changed boundary can be returned to the original one by the reverse homotopy and the corresponding retraction for $(K,A)$, preserving its absolute class and costing at most a fixed multiple of $T$ plus its own cost. Ordinary homotopy extension carries the initial continuous extension through the same changes. This does not alter $r$.

One may take either the ambient metric on the subcomplex or the intrinsic metrics on its components in these estimates with additive constant 1. On each fixed component the intrinsic metric is bounded by a fixed multiple of the ambient one, by the finite simplex geometry, and different components have positive separation.

## A controlled map through dimension three

Throughout the proof cochains are integral simplicial cochains in fixed bases unless otherwise indicated. Boundedness for a cochain means a bound on its maximum absolute coefficient.

Set $X_j=A\cup K^{(j)}$. Choose a continuous extension $F$ realizing $u$. Homotope $F$ relative to $A$ to send $K^{(1)}$ to $p$, using simple connectivity of the sphere. Its two-simplex degrees form a cocycle representing $u$. The restriction to $A$ is the degree cochain of $f$, bounded by $O(T^2)$ by area.

There is a cocycle $c$ for $u$ restricting to these degrees on $A$ and bounded by $O(T^2)$. Start with fixed representatives of free generators and the finite torsion choices. The difference on $A$ is a coboundary. Choose a primitive there with norm at most a fixed multiple of the norm of the difference, and extend that cochain to $K$ by zero on the remaining edges. This bound on primitives holds for any fixed integer matrix on its integral image, by taking preimages of a lattice basis and extending the resulting linear section to the real span.

Define $F_0$ on $X_2$ by $f$ on $A$, the constant $p$ on the edges, and the controlled degree constructions for $c$ elsewhere. Its restriction to each missing three-simplex boundary has degree zero since $c$ is a cocycle. Fill by linear nullhomotopies. We have
$$
                F_0:X_3\to S^2,\qquad
 F_0^*\omega=u|_{X_3},\qquad \operatorname{Lip}(F_0)=O(T).
$$
For each four-simplex outside $A$ write $h_\sigma$ for the Hopf invariant on its boundary with the induced orientation. This cochain has norm $O(T^4)$.

Identify $S^3$ with unit quaternions and $S^2$ with unit imaginary quaternions, acted on by conjugation, denoted $q\cdot v$. There is a continuous $Q:X_3\to S^3$ with
$$
                             F=Q\cdot F_0\quad\text{on }X_3.
$$
Indeed the pullbacks of the Hopf principal circle bundle by the two maps have the same first Chern class, hence are isomorphic. If the isomorphism sends a lift $b$ of $F_0$ to a lift $a$ of $F$, then $ab^{-1}$ is independent of the choice of $b$ and gives $Q$.

On $A$ we have
$$
            Q=\cos\theta+f\sin\theta,\qquad
              e^{i\theta}:A\to S^1,\quad y=[e^{i\theta}]\in H^1(A;\mathbb Z).
$$
Only a circle-valued angle is intended. The map $S^1\times S^2\to S^3$ given by this expression has degree two with consistent orientations, since the two semicircles cover the sphere with equal local degree. Equivalently its volume integral uses $\sin^2\theta\,d\theta$ times the area form. Thus $Q|_A$ pulls the orientation class back to $2y\smile u|_A$.

On each four-simplex boundary the Hopf invariant of $Q\cdot F_0$ is the Hopf invariant of $F_0$ plus the degree of $Q$, since the two factor restrictions of the action induce the Hopf generator and the identity on $\pi_3$. As $F$ extends, the degree cochain for $Q$ on the four-simplex boundaries is $-h$. With compatible orientation conventions this gives
$$
           M_u y=-[h],\qquad M_u y=\delta(2y\smile u|_A)
                          \quad\text{in }H^4(K,A;\mathbb Z).                 \tag{1}
$$
In particular $h$ is a relative cocycle. For the cochain description of the connecting homomorphism, deform $Q$ on $X_3$ to be constant on the two-skeleton. Its three-simplex degrees restrict to a cocycle on $A$ and their coboundary is the signed sum computing each boundary degree. A simultaneous reversal of the Hopf generator convention changes only the corresponding sign in (1).

## Reducing the integral ambiguity

Two elementary facts account for the rank in the exponent.

**Lemma 2.** There is an integer $D\ge1$ depending only on $\dim K$ such that any map $q:A\to S^3$ with $\delta(q^*[S^3])=0$ has its pointwise $D$-th power extendible to $K$. Here $[S^3]$ denotes the integral orientation cohomology class.

**Proof.** Extend through the three-skeleton by 2-connectivity. The boundary degree obstruction in dimension four represents the specified connecting class, as above. When zero in relative cohomology it can be killed on every simplex by inserting integer degrees on the three-simplices outside $A$. Extend across the four-simplices. At each subsequent stage with boundary dimension $j>3$, postcompose the current map by the power map on $S^3$ of exponent annihilating $\pi_j(S^3)$. Pointwise multiplication induces addition on homotopy groups, so all obstructions at this stage vanish. The product of the finitely many exponents works. $\square$

**Lemma 3.** If an integral matrix of fixed dimensions has rank $r$, entries $O(T^2)$ and right side $O(T^4)$, then given any solution $y$ and fixed positive integer $E$, there is an integral solution $y'$ congruent to $y$ modulo $E$ in every coordinate and of norm $O(T^{2r+2})$.

**Proof.** For rank zero reduce all coordinates modulo $E$. Otherwise choose a nonsingular $r$-square minor of determinant $\Delta$. Reduce the nonpivot coordinates modulo $E|\Delta|$ and solve the pivot equations. Cramer's rule shows that the pivot changes are integral multiples of $E$. The other rows then hold by rational dependence and consistency. The nonpivot coordinates are $O(|\Delta|)$ and the pivot coordinates are
$$
 O\left(T^{2r-2}(T^4+T^2|\Delta|)/|\Delta|\right)=O(T^{2r+2}).
$$
This proves the claim. $\square$

Apply Lemma 3 to the free part of (1), in fixed bases. Its coefficients are $O(T^2)$ by linearity in $u$, its right side is $O(T^4)$, and its rank is $r$. Let $E=D$ times an exponent of the torsion subgroup of $H^4(K,A;\mathbb Z)$. The group $H^1(A;\mathbb Z)$ is free. For the new solution $y'$ we have $y-y'=Dz$ with $M_u z=0$ integrally, since $(y-y')/E$ maps to torsion.

Represent $z$ by a circle map on $A$ and form the associated stabilizing quaternion map using $f$ as above. Lemma 2 extends its $D$-th power to a map $P:K\to S^3$. Replace $F$ by $P^{-1}\cdot F$ and $Q$ by $P^{-1}Q$. The boundary stays fixed. The absolute class stays fixed because the action pulls $\omega$ back from the second factor in $H^2(S^3\times S^2;\mathbb Z)$. Now the angle class is $y'$, of norm $O(T^{2r+2})$.


Choose a representative of this angle class taking all vertices to 1, with edge windings bounded by $O(T^{2r+2})$, using fixed integral cocycles for a basis. One can prescribe the windings on edges and extend since they form a cocycle and $S^1$ has no higher homotopy. Homotope the angle on $A$ to this representative and extend the induced homotopy of $Q$ over $X_3$. The map $Q\cdot F_0$ stays fixed on $A$. Further homotope $Q$ relative to $A$ to equal 1 on the remaining vertices and edges, using simple connectivity of $S^3$. Extend these homotopies of $Q\cdot F_0$ to $K$. No metric estimate on these preliminary homotopies is needed.

The map $F$ now sends the one-skeleton to $p$. On each two-simplex its degree differs from that of $F_0$ by the winding of $Q$ on the boundary in the stabilizer circle of $p$, up to a fixed orientation sign. Indeed choose a Hopf lift of $F_0$ over the disk. Multiplication by $Q$ gives a lift of $F$. The boundary windings of the lifts measure their respective degrees by the boundary isomorphism of the Hopf fibration, and their difference is the asserted winding. Thus all two-simplex degrees of the adjusted $F$ are $O(T^{2r+2})$. Write $B=T^{r+1}$. We can now replace the maps of the two-simplices outside $A$ by degree representatives of cost $O(B)$, extending the homotopies to the whole complex. This time the two-skeleton choices are known to come from a global extension relative to $A$.

## Controlling the remaining cells

Extend this controlled map from $X_2$ to $X_3$ at cost $O(B)$ by the linear nullhomotopy theorem, temporarily ignoring the relative homotopy choices of $F$ on the three-cells. Denote the resulting map by $G$. The difference to $F$ on the three-simplices is a cochain $a\in C^3(K,A;\mathbb Z)$ of Hopf insertions. If $h_G$ records the Hopf invariants on the four-simplex boundaries, then
$$
                            da=-h_G.
$$
Indeed on an oriented four-simplex each insertion changes the boundary class by its signed contribution according to the incidence number, and the final boundary of $F$ fills. The entries of $h_G$ are $O(B^4)$. Choose an integral solution $a_0$ of norm $O(B^4)$ by the fixed-matrix bound on primitives.

We must preserve extendibility above dimension four. Write $a-a_0$ in a fixed basis of the lattice of relative three-cocycles. Reducing its coefficients modulo $D$ gives
$$
                         a=a'+Dz,\qquad
                 \|a'\|_\infty=O(B^4),\qquad dz=0 .
$$
There exists a map $R:K\to S^3$ equal to 1 on $X_2$ and of degrees $Dz$ on the remaining three-simplices. In fact start with degrees $z$ there, extend over four-simplices because $dz=0$, and take the successive powers used in Lemma 2. The map $R^{-1}\cdot F$ is a global extension with the same absolute class and with insertion cochain $a'$ relative to $G$. This last assertion follows by concentrating each rotation on an interior ball where the old map has been homotoped constant. The orbit map there is the Hopf generator.

Perform the insertions $a'$ on $G$ at cost $O(B)$ by the fourth-root Hopf estimate. We have now realized the restriction to $X_3$ of a global extension up to homotopy relative to $X_2$. Use homotopy extension to make it exact. At every remaining dimension $j\ge4$ fill the simplex boundaries by linear nullhomotopies. Correct each relative choice to agree up to homotopy with the chosen global extension, using a fixed finite list of sphere insertions for $\pi_j(S^2)$. The cost remains $O(B)$ since there are only finitely many dimensions. This proves the upper bound in Theorem 1. The lower bound follows from restriction to $A$ and the area bound on fixed two-cycles detecting the free part of $u$. $\square$

## Sharp examples

Fix $r\ge1$. Put $Z=S^2_0\vee S^2_1$ and $V=\bigvee_{j=1}^r S^1_j$. Define
$$
 A=(Z\times V)\vee S^3,\qquad
 K_0=A\cup\bigcup_{j=1}^r D_j^2 ,
$$
attaching $D_j^2$ along $\{*\}\times S^1_j$. For each $i=0,1$ and $j$ define
$$
                 \phi_{ij}: \partial(D^2\times D_j^2)\to K_0.
$$
On $D^2\times S^1_j$ use the quotient $D^2/\partial D^2=S^2_i$ and the indicated circle. On $\partial D^2\times D_j^2$ project to $D_j^2$. These definitions agree on the common torus. Let $\iota$ be the extra three-sphere inclusion. Attach $r$ four-cells to $K_0$ by the based sums
$$
                \phi_{01}-\iota,\qquad
                \phi_{0j}-\phi_{1,j-1}\quad(2\le j\le r).
$$
Call the result $K$. These fixed attachments may be taken simplicial after approximation and realized by triangulated mapping cylinders capped by cones. This gives a finite simplicial pair with the same extension tests relative to $K_0$ and keeps the indicated disks as fixed Lipschitz parameterized disks. The space $K$ is simply connected since the disks kill the generators of $\pi_1(A)$. The restrictions $H^2(K)\to H^2(A)$ are isomorphisms over $\mathbb Z$, since the added disks have boundary the basis of $H_1(A)$ and the four-cells do not affect degree two. Also $\dim H^1(A;\mathbb Q)=r$.

For each integer $n\ge1$ define $f_n$ on $Z\times V$ by projection to $Z$ and based maps of degrees $1,n$ to $S^2$. On the extra three-sphere take Hopf invariant $2n^2$. The cost is $O(\sqrt n)$ by the constructions above. Its absolute extension class $u_n$, if realized, is uniquely determined with $h(u_n)=O(n)$.

Let $m_j$ be the degree on the disk $D_j^2$ with constant boundary. Under a proposed extension over $K_0$, the image of $\phi_{ij}$ is the Whitehead product of the degree on $S_i^2$ with $m_j$. Indeed on its two solid tori the map has exactly the product-cell attaching description. The Whitehead square of the identity of $S^2$ has Hopf invariant 2, with orientations chosen accordingly. This also follows by folding the wedge of two spheres in $S^2\times S^2$, since the square of the sum of their two cohomology generators evaluates to 2. Therefore the four-cell extension equations are precisely
$$
                    m_1=n^2,\qquad m_j=n m_{j-1}\quad(2\le j\le r).
$$
There is an extension, and every extension has $m_r=n^{r+1}$. The area on that fixed disk forces Lipschitz cost at least $c n^{(r+1)/2}$. Since $T$ has order $\sqrt n$ and the rank in Theorem 1 is at most $r$, this proves optimality and forces rank $r$ for all sufficiently large $n$. For $r=0$ use $K=S^2\vee S^4$ with empty boundary and degree $n$ on the two-sphere.

The examples separate the cost of realizing a class without boundary constraints from the cost of matching actual boundary maps. The power loss comes entirely from the free integral ambiguity in degree one on the boundary.

