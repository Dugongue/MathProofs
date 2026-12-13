# An integral sandwich theorem for Hilbert's tenth problem

**Theorem.** There is a computable family of finite polynomial systems with coefficients in $\mathbb Z[x,y]$ such that the following are equivalent for each input integer $t\ge0$.

1. $t$ belongs to a fixed computably enumerable complete set.
2. The system has a solution in $\mathbb Z[x,y]$.
3. The system has a solution by continuous complex-valued functions on $\mathbb C^2$.

In particular the same reduction proves undecidability for **every** ring between $\mathbb Z[x,y]$ and the continuous complex-valued functions on $\mathbb C^2$.

**Local version.** Let $R$ be a commutative unital ring, $g_1,g_2\in R$ and $\chi:R\to C(T,\mathbb C)$ a unital ring homomorphism for a topological space $T$. If $(\chi g_1,\chi g_2)$ has a continuous section over a nonempty open subset of $\mathbb C^2$, then Hilbert's tenth problem over $R$ with coefficients in $\mathbb Z[g_1,g_2]$ is $\Sigma^0_1$-hard.

These statements address the subring part of [*The decidability frontier of Diophantine problems*, Question 7.28](https://hexagonmath.org/pdf/2612.00860v1#page=108). We use the elliptic surface construction of [§7 of that paper](https://hexagonmath.org/pdf/2612.00860v1#page=83). Its rational polynomial witnesses can have denominators depending on an unknown Diophantine solution. We choose a **fixed** surface with varying projective boundary conditions, and a finite projection with all its bad-prime fibres near a common point of normalization. The integral closure for this projection then contains unimodular witnesses for every positive instance.

## 1. A fixed elliptic construction

Fix a computably enumerable complete subset of $\mathbb N$. By Davis–Putnam–Robinson–Matiyasevich and four squares, membership of $t$ is equivalent to solvability of a fixed polynomial equation over the integers with one input fixed to $t$.

Introduce integer unknowns for intermediate values of a straight-line program. Use two different homogenizing coordinates $n_0,n_{0'}$ fixed to one and an input coordinate $n_1=t$. We obtain a fixed system of homogeneous quadrics in an integer vector $n$ of length $m$, each using only products of **distinct** coordinates. Use an extra copy for a repeated factor, equating the copy by a linear equation multiplied by $n_0$. Homogenize constants by $n_0 n_{0'}$, other linear terms by $n_0$, and keep both homogenizers out of the original circuit. Add unused coordinates if needed so $m\ge3$.

Write the quadrics as $L_j(nn^{\mathsf T})$ for integral linear forms on symmetric matrices, and set

$$
\Lambda=\{H\in\operatorname{Sym}_m(\mathbb Z):L_j(H)=0\text{ for all }j\}.
$$

This lattice contains the identity matrix.

Use the smooth plane cubic $E:Y^2Z=X^3-XZ^2+Z^3$ with origin $O=[0:1:0]$, its symmetric bundle $M=\mathcal O_E(O)$, and a fixed rational identification $M^3\simeq\mathcal O_E(1)$. On $B=E^m$ let $P$ be the origin and $\phi_v(z)=\sum_i v_i z_i$ for integral vectors $v$. Rigidify $M$ at $O$, and all pulled-back bundles at $P$, choosing the frame so that the three plane coordinates there are $(0,1,0)$. This can also be done by scaling the fixed identification for $M^3$.

For the coordinate vectors $e_i$ put $M_i=\phi_{e_i}^*M$ and $M_{ij}=\phi_{e_i+e_j}^*M\otimes M_i^{-1}\otimes M_j^{-1}$. Define

$$
\mathcal L(H)=\bigotimes_i M_i^{H_{ii}}\otimes\bigotimes_{i<j}M_{ij}^{H_{ij}}.
$$

The [theorem of the cube](https://public.websites.umich.edu/~asnowden/teaching/2013/679/L04.html) gives rigidified isomorphisms

$$
\phi_v^*M\simeq\mathcal L(vv^{\mathsf T}).
$$

Explicitly the cube expresses the bundle for $u+v+w$ as the product of those for $u+v,v+w,w+u$ divided by those for $u,v,w$. This is the vanishing third difference identity. The bundle for zero is trivial and symmetry identifies opposite vectors. Thus the pair difference $D(u,v)=M_{u+v}M_u^{-1}M_v^{-1}$, writing $M_u=\phi_u^*M$, is biadditive, with $D(u,u)=M_u^2$. This gives the displayed formula using only tensor products, duals, the fixed cube isomorphism on $E^3$ pulled back by triples of homomorphisms, and symmetry. All isomorphisms are normalized at the origin.

Let $\Gamma_0,\Gamma_{0'},\Gamma_1$ denote the corresponding coordinate curves in $B$. We need a smooth projective surface $\Sigma$ with these curves for the three input tests. Three independent coordinate axes through one point cannot all lie on a smooth surface there. Use the following modification. Keep $\Gamma_0,\Gamma_{0'}$ as they are and **translate** $\Gamma_1$ by a rational point in both the $0$ and $0'$ factors, with both entries nonzero, for example $(0,1)$ on the affine curve in each factor. Denote the translate by $\Gamma_1'$ and their union by $A_0$. The translate is disjoint from the other two. On $\Gamma_1'$ the prescribed map to $E$ will be $z\mapsto[t]z+Q$, where $Q$ is the sum of the two translation entries.

Take a smooth complete intersection surface $\Sigma\subseteq B$ containing $A_0$ as in [Lemma 7.10 of the frontier paper](https://hexagonmath.org/pdf/2612.00860v1#page=89).
 At each cut by an ample system vanishing on $A_0$ with globally generated twisted ideal, Bertini applies off $A_0$. At its smooth points the singularity condition has codimension at least $\dim Y-1$ in the section space on the current variety $Y$, and at the sole node at least $\dim Y-2$. Thus there is a smooth cut when $\dim Y\ge3$. Connectedness follows by ampleness. These choices can be made over $\mathbb Q$. Lefschetz gives an isomorphism on $H^1$ and an injection on $H^2$ under restriction from $B$ to $\Sigma$.

Choose a basis $h_s$ of $\Lambda$ with $\mathcal L(h_s)$ very ample. Indeed the identity is primitive and gives an ample class. Extend it to a basis $I,e'_2,\ldots,e'_r$. Take $h_1=KI+e'_2$ for $K$ large, then $I+Jh_1,e'_3+Jh_1,\ldots,e'_r+Jh_1$ for a large integer $J$ in this basis change. Choose distinct smooth geometrically integral divisors $D_s$ on $\Sigma$ in these systems, all avoiding $P$ and none containing an anchor curve. Choose their rational defining sections $\sigma_s$ normalized at $P$. Write

$$
D=\sum_s D_s,\qquad W=\Sigma\setminus D.
$$

This is affine. For any solution vector $n$, express $nn^{\mathsf T}=\sum_s k_s h_s$. The product $\prod_s\sigma_s^{k_s}$ gives a nowhere vanishing frame for $\phi_n^*M$ on $W$ by the rigidified isomorphism above. In its cube express the three pulled-back plane sections by functions

$$
F_n=(X_n,Y_n,Z_n)\in\mathbb Q[W]^3.
$$

They generate the unit ideal and take the value $(0,1,0)$ at $P$. They represent $\phi_n$ projectively. Their required restrictions to the first two coordinate curves are the identity, and to the translated curve the map specified above. We need only equality of projective images on these curves.

## 2. The topological obstruction

Suppose there is a continuous map from $W(\mathbb C)$ to the punctured affine cone of $E$ satisfying those projective restrictions on $A_0\cap W$. Its projection $f$ to $E$ pulls a symplectic integral basis of $H^1(E)$ back to $a,b$ with $3a\smile b=0$, since the tautological bundle has been trivialized by the lift.

For clarity we recall the cohomology computation from [Lemmas 7.9 and 7.11 of the same construction](https://hexagonmath.org/pdf/2612.00860v1#page=89). All spaces here have their complex topology. The Chern class of $\mathcal L(H)$ on $B$ has diagonal coefficients $H_{ii}$ on the fundamental classes of the factors and mixed components $H_{ij}J$, where $J$ is the standard two-by-two alternating matrix. This follows by pulling back the cup product on $E$ and expanding on the factors. Hence these classes are independent for independent $H$, also on $\Sigma$ by Lefschetz. The pair sequence and duality identify $H^2(\Sigma,W;\mathbb Z)$ with the free group on the irreducible components of $D$, mapped to their classes, and $H^1(\Sigma,W;\mathbb Z)=0$. Consequently

$$
H^1(B;\mathbb Z)\simeq H^1(W;\mathbb Z)
$$

and the kernel in degree two over $\mathbb Q$ is exactly the span of the classes of the $h_s$.

Lift $a,b$ to $B$, and write $T_i$ for the integral two-by-two matrices of their paired evaluations on the homology of the factors. The anchored restrictions give $T_0=T_{0'}=I_2$ and $T_1=tI_2$. Deleting finitely many points of each curve preserves injectivity on first cohomology, and translations do not alter these matrices.
 The cup product on $B$ must have the class of a matrix $H\in\Lambda\otimes\mathbb Q$. Its $0,i$ component gives $JT_i=H_{0i}J$ for $i\ne0$. Thus $T_i=n_i I_2$ for integers $n_i$, with the prescribed three entries. All cup components now give $H=nn^{\mathsf T}$ by injectivity, proving membership of $t$ in the complete set.

The argument needs only a fixed bounded portion of the affine surface and anchor curves, in the following sense. Given a finite projection $\rho:W\to\mathbb A^2$, the restriction of the pair $(W,A_0\cap W)$ to the inverse image of a sufficiently large open complex ball about zero is a homotopy equivalence of pairs by semialgebraic triviality at infinity for the proper function $\|\rho\|^2$. This is the localization step in [Theorem 7.13](https://hexagonmath.org/pdf/2612.00860v1#page=92). The cohomology argument therefore works on this restriction.

## 3. Uniform arithmetic of the elliptic witnesses

All $F_n$ are regular unimodular triples on a single model of $W$ over $\mathbb Z[1/N]$ for some fixed $N\ge2$. Indeed spread out $E$ as an elliptic scheme, its plane embedding, the rigidified bundle, symmetry and the cube isomorphism, the surface, divisors and normalized sections, inverting only finitely many primes. Every integral multiplication and addition is then defined on the elliptic scheme. The finite operations described in §1 produce each required isomorphism integrally, independently of the size of $n$. The boundary sections are invertible frames on the complement and the three plane sections have no common zero on the model.

We also need uniform control near $P$ at any specified prime $p$, even one of bad reduction. Fix affine generators $u_j$ of $\mathbb Q[W]$ vanishing at $P$. There exists an integer $c_p$ such that in any complete nonarchimedean extension of $\mathbb Q_p$, whenever $w\in W$ satisfies $v_p(u_j(w))\ge c_p$ for every $j$, then

$$
v_p(X_n(w)),\quad v_p(Y_n(w)-1),\quad v_p(Z_n(w))\ \ge1
$$

for **all** solution vectors. Here $v_p(p)=1$.

To prove this, use a rational parameter and a rigidified local frame of $M$ at $O$. There is an arbitrarily small parameter disc stable under addition and inversion. Indeed addition is given near $(O,O)$ by a convergent series with linear term $z+w$ and inversion has linear term $-z$. Shrinking the disc makes every higher term no larger than its radius. The estimates hold over complete extensions by the same power series, or by the local implicit function theorem in the plane chart at $O$. Make the disc small enough that the plane coordinates in the cubed frame agree with $(0,1,0)$ modulo $p$, meaning valuation at least one for the differences.

On products of these discs the scalar factors of the **fixed** cube isomorphism and symmetry in the chosen local frames are congruent to one modulo $p$, after shrinking again. They are rational regular units near the origin with value one. Every pulled-back group argument remains in the disc, so the same congruence holds for all products, inverses and pullbacks used in the isomorphism of §1. The finitely many normalized $\sigma_s$ have this property in the induced frames near $P$ as well. Thus arbitrary powers and the resulting frame for $\phi_n^*M$ retain it. Taking $c_p$ large ensures all local conditions because regular functions near $P$ are quotients of polynomials in the generators with denominators nonzero there. This proves the uniform assertion.

## 4. Concentrating the fibres of a finite projection

We give the arithmetic projection argument in detail. Its role is to impose these local conditions at finitely many primes at once, without losing integrality elsewhere.

Take a very ample bundle $L=\mathcal O_\Sigma(aD)$, with $s_0$ cutting out $aD$. Choose a smooth geometrically integral curve $C=(s_1=0)$ in $|L|$ through $P$ by Bertini, transverse to the smooth parts of $D$ and missing the intersections of its components. Thus $Z=C\cap D$ with reduced structure is finite étale over $\mathbb Q$.
 Choose $s_2$ in $H^0(\Sigma,L)$ nonvanishing on $Z$.

Enlarge $N$ once to give projective flat models and all this data over $A=\mathbb Z[1/N]$, with $L$ relatively very ample. In particular the common zero set of $s_0,s_1$ has support the finite étale model of $Z$, whose coordinate ring we take to be the product of the corresponding rings of integers with $N$ inverted. The restriction of $s_2$ is a frame there. Such choices hold after spreading out and removing finitely many primes. Write $S$ for the primes dividing $N$. For each $p\in S$ take the neighbourhood of §3 with $c_p$ increased by two.

We claim that for some large $k$ there is a section $s$ of $L^k$ over the model such that

* $s$ is a frame on $Z$ over $A$,
* at each $p\in S$ every geometric zero of $s|_C$ lies in the prescribed neighbourhood of $P$.

### The framed Jacobian

Let $d=\deg L|_C$. Use the generalized Jacobian $G=\operatorname{Pic}^0(C,Z)$ of degree-zero line bundles with a frame along $Z$. This is the extension of the ordinary Jacobian by

$$
T=(\operatorname{Res}_{Z/\mathbb Q}\mathbb G_m)/\mathbb G_m
$$

as in [the description of generalized Jacobians for reduced moduli](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/60031C6B9CE3CA2E79A834EB241978CF/S0010437X23007662a.pdf/modular_curves_and_neron_models_of_generalized_jacobians.pdf#page=2). Equivalently, a frame is a nowhere vanishing section along $Z$ and its simultaneous scaling does not change the class. One may construct this group using the Poincaré bundle normalized at the rational point $P$, taking its frames along $Z$ modulo common scalars. In particular over a local field the points have exactly the indicated interpretation.

Let $U$ be the image in $\prod_{p\in S} T(\mathbb Q_p)$ of the units of the coordinate ring of $Z$ over $A$. Then

$$
\left(\prod_{p\in S}G(\mathbb Q_p)\right)/\overline U
$$

is compact. Indeed before dividing by common scalars the valuation maps on the products of local multiplicative groups have compact kernels. The global $S$-units have image of finite index on the valuation lattices by finiteness of the ideal class groups, taking a principal power of each prime over $S$. This gives compactness for the torus quotient. The map to the product of ordinary Jacobians is surjective because degree-zero bundles are represented using $P$ and can be framed on a finite product of fields. It has local continuous sections by the local submersion theorem, and the target is compact by properness. Together these facts give compactness of the displayed quotient.

Let $\xi$ be the class of $L|_C(-dP)$ framed by $s_2$ times the canonical frame of $\mathcal O(-dP)$ away from $P$. For arbitrarily large positive $k$ we can therefore put $k\xi+u$ simultaneously as near zero as desired for a **single** $u\in U$. Indeed positive multiples return arbitrarily close to zero in a compact group, by taking differences of far-apart terms in the same small neighbourhood, and one can approximate the resulting adjustment from $\overline U$ by an actual unit.

Fix $b>2g(C)-2+\deg Z$, positive. At each $p\in S$ every framed class sufficiently close to zero is represented by

$$
\mathcal O_C(E_p-bP)
$$

with its canonical frame off the divisor, where $E_p$ is effective of degree $b$ supported entirely in the chosen neighbourhood. To see this, take the normalized Poincaré family and locally choose representatives for its frames modulo common scaling. This last choice is a local section of a $\mathbb G_m$-torsor near the identity, with the identity frame chosen there. Twist the resulting family of framed bundles by $bP$. Restriction of global sections to $Z$ is surjective with locally free kernel by the vanishing of $H^1$ after twisting by $-Z$, and cohomology and base change. Lift the given frames locally by a continuous family of sections taking the canonical section with divisor $bP$ at the identity. Their divisors are close to $bP$ in the symmetric power. For any degree, the condition on all geometric points is open there. Indeed, on the open of divisors supported in $C\cap W$ the elementary symmetric functions of each $u_j$ on the divisor, counting multiplicities, are regular. The bound $v_p(u_j)\ge c$ at every geometric point is equivalent by the monic root bound to valuation at least $ic$ for the elementary symmetric function of order $i$, an open condition even for nonsplit divisors. Dividing by the section of $bP$ gives the asserted framed description.

Choose $k$ large with $kd\ge b$ and $k\xi+u$ in these fixed neighbourhoods. If the chosen unit representing $u$ is $a_Z$, the definition of the framed class now gives, at each $p\in S$, a section of $L^k|_C$ with divisor

$$
E_p+(kd-b)P
$$

and with **exact** restriction $a_Zs_2^k$ along $Z$. A common scalar in a frame comparison can be absorbed into the section. Importantly, the neighbourhood of zero used here was chosen for fixed $b$ before choosing $k$.

### Global approximation and finiteness

For sufficiently large $k$, relative Serre vanishing gives surjections over $A$ from sections on $\Sigma$ to those on $C$, then to those on $Z$. Lift $a_Zs_2^k$ on $C$ over $A$. In the kernel of restriction to $Z$, choose a correction approximating all the differences from the local sections to arbitrary precision.
 This is possible because the kernel spans each local kernel by flat base change and $A$ is dense in $\prod_{p\in S}\mathbb Q_p$ by the Chinese remainder theorem. At this fixed $k$ the desired support condition on zeros is open, as above. Lift the resulting section to $\Sigma$. This proves the claim.

On $W$ set

$$
\rho=(r_1,r_2)=(s_1/s_0,s/s_0^k).
$$

The three sections $s_0^k,s_1^k,s$ of $L^k$ have no common zero on the model, by the frame condition on $Z$. They define a finite map to the projective plane over $A$, since the map is proper and a positive-dimensional fibre would contradict ampleness on a geometric fibre. It follows that $W$ over $A$ is finite over $A[r_1^k,r_2]$, hence over $A[r_1,r_2]$. The generic fibre map $\rho$ is dominant by dimension. Its zero fibre at every $p\in S$ has all geometric points in the required small neighbourhood, with no assumption of reducedness.

## 5. An integral algebra containing all witnesses

Take $x=r_1/N^h$, $y=r_2/N^h$ for an integer $h$ to be chosen large. Let $\mathcal B$ be the integral closure of $\mathbb Z[x,y]$ in $\mathbb Q(W)$. It is a finite module by [the Nagata property](https://stacks.math.columbia.edu/tag/032E). Over $\mathbb Q$ it gives $\mathbb Q[W]$ since $W$ is normal and the map is finite. After inverting $N$ it contains the coordinate algebra of the model of $W$ over $A$ by the finiteness just proved. In particular all $F_n$ are unimodular over $\mathcal B[1/N]$.

We prove that for sufficiently large $h$ **all** $F_n$ are unimodular over $\mathcal B$ itself.

For each generator $u_j$ from §3 consider its monic characteristic polynomial under multiplication in the finite locally free $\mathbb Q[r_1,r_2]$-algebra $\mathbb Q[W]$. Local freeness follows from miracle flatness for a finite map from a smooth surface to a smooth plane. The characteristic polynomial at $(0,0)$ has roots the values at the geometric points of the fibre counted with lengths, by the local Artin decomposition.

For $p\in S$ put the $p$-adic Gauss valuation on $\mathbb Q(x,y)$, so the value of a polynomial is the minimum valuation of its coefficients. Write $c=c_p$. At $(r_1,r_2)=(0,0)$ the coefficient $i$ positions below the leading term of the characteristic polynomial has valuation at least $ic$ by the zero-fibre condition. After substituting $r_1=N^h x,r_2=N^h y$, every nonconstant term in that coefficient also has valuation at least $ic$ for all sufficiently large $h$. This is a finite list of bounds. Consequently in every extension of the Gauss valuation to $\mathbb Q(W)$ the element $u_j$ has valuation at least $c$, by the monic root bound after dividing roots by $p^c$.

Complete the valued fields and apply §3 at the generic point of $W$. For every such extended valuation, $X_n,Y_n,Z_n$ are integral and $Y_n-1$ has valuation at least one. A function $f\in\mathbb Q[W]$ integral for all extensions at $p$ has characteristic polynomial coefficients in $\mathbb Z_{(p)}[x,y]$. Indeed the coefficients are polynomials over $\mathbb Q$ and their Gauss valuations are nonnegative by taking all conjugates. Away from $S$ the coefficients for $F_n$ are integral already by integrality over $A[x,y]$ and normality of the base.

Applying this argument to each entry, and also to $(Y_n-1)/p$ for each $p\in S$ (division by $p$ is harmless at the other primes), shows

$$
X_n,Y_n,Z_n\in\mathcal B,\qquad Y_n\in1+p\mathcal B\quad(p\in S).
$$

No maximal ideal of $\mathcal B$ contains the three entries. Those above $S$ miss $Y_n$, and all others are handled after inverting $N$. This gives integral Bézout witnesses and proves the assertion.

## 6. Encoding the equations

The algebra $\mathcal B$ and all projection choices are now fixed. Choose a finite module presentation over $\mathbb Z[x,y]$, representatives of the unit and products of its generators, and generators for each contracted ideal

$$
I_\Gamma=\mathcal B\cap I(\Gamma\cap W)\subseteq\mathbb Q[W],
\qquad
\Gamma\in\{\Gamma_0,\Gamma_{0'},\Gamma_1'\}.
$$

These ideals are finitely generated since $\mathcal B$ is Noetherian. For each prescribed map on an anchor curve choose a triple $H_\Gamma$ of elements of $\mathcal B$ representing it at the generic point of the curve. Such triples are computable from $t$ with fixed data. Indeed the coordinate generators of $\mathcal B$ span $\mathbb Q[W]$ over $\mathbb Q[x,y]$, so they generate the function field of the anchor after restriction and taking fractions. Compute the rational projective map by the elliptic group law, using the constant map where appropriate, and clear denominators. Equivalently enumerate polynomial triples in fixed generators until the identities hold in the function field and the triple is nonzero there. All fixed generators restrict to fixed rational functions on an elliptic curve.

Use unknowns $X,Y,Z$ in the algebra together with three Bézout multipliers and impose

$$
Y^2Z-X^3+XZ^2-Z^3=0,\qquad UX+VY+W'Z=1,\qquad
(X,Y,Z)\times H_\Gamma\in I_\Gamma\times I_\Gamma\times I_\Gamma
$$

for all three anchors. Membership uses auxiliary algebra multipliers for the chosen ideal generators. Express each algebra unknown as a linear combination of module generators with unknown polynomial coefficients. Expand using the fixed multiplication table. To require that a resulting coefficient vector represents zero, require that it be a linear combination of the fixed module relations, again with unknown polynomial coefficients. This produces the required finite systems over $\mathbb Z[x,y]$. No freeness over the integral polynomial ring is needed.

If $t$ is a positive instance, §5 supplies the unimodular triple in $\mathcal B$. Its anchor products lie in the contracted ideals by construction. Thus the encoded system has integral polynomial witnesses. Conversely any continuous solution on $\mathbb C^2$ gives a continuous triple on $W(\mathbb C)$ by evaluating coefficient functions at the scaled projection and the algebra generators at the point of $W$. The relations hold pointwise and unimodularity keeps the triple off the vertex. The projective conditions hold on each anchor outside a finite subset where the chosen representative vanishes, hence everywhere on it by continuity. Section 2 proves membership of $t$.

The reduction is computable because all choices preceding the varying anchor map are fixed finite data for **one** complete set. Neither effective bounds uniform in a varying surface nor a Diophantine solution are required to compute the input-dependent equations.

## 7. Local sections

Given a section over a nonempty open set, first shrink to a product of discs avoiding zero. For each coordinate choose an integer power large enough that the image of its disc meets the positive real axis, then a positive rational $a_i/b_i$ in that image. Local inversion of the powers gives a continuous section over a ball about zero for the pair of functions

$$
b_i(\chi g_i)^{e_i}-a_i,\qquad i=1,2 .
$$

Take $h$ still larger in §5 so that scaling by $N^{-h}$ places the large ball required in §2 inside this ball. The unscaled map $\rho$ is fixed before this enlargement. All arithmetic arguments remain valid.

Substitute $b_i g_i^{e_i}-a_i$ in the polynomial system. Positive instances have solutions by integral polynomial substitution in $R$. A solution in $R$ maps under $\chi$ to continuous functions on $T$. Composing with the section gives a solution on the ball, which suffices for the localized argument of §2. This proves the local version.

Thus the conclusion applies, in particular, to the ring of entire functions on $\mathbb C^2$ with integral Taylor coefficients at zero, via the identity section. It also applies to any intermediate ring regardless of whether it contains $\mathbb Q$.

The theorem concerns two named functions supplying a local section. It does not settle the separate question about one nonconstant function on an arbitrary Stein manifold.


*Status.* Written proof. The negative implication adapts the cohomological obstruction of the cited work. Sections 3–5 establish the uniform integrality required for the positive implication.
