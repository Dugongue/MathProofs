# Third cohomotopy and the multiplicity of sphere retractions in dimension six

## The numerical answer

Let $M$ be a closed simply connected smooth six-manifold. Orient it and set
$$
 \epsilon=\begin{cases}0& w_2(M)=0,\\1& w_2(M)\ne0,\end{cases}
 \qquad
 l=\dim_{\mathbb F_2}H^4(M;\mathbb F_2),\qquad
 s=\operatorname{rank}_{\mathbb F_2}\operatorname{im}
 \bigl(Sq^2\rho_2:H^2(M;\mathbb Z)\to H^4(M;\mathbb F_2)\bigr).
$$
Here $\rho_2$ is reduction modulo two. Omitted cohomology coefficients are integral. Throughout the paper brackets around a top-degree class indicate evaluation on the fundamental class, with the appropriate coefficients.

Define $D\subset\mathbb Q/\mathbb Z$ by one of the following two prescriptions. In the spin case take
$$
 D=\left\{\frac{[p_1(M)x]}{48}\bmod1 :
           x\in H^2(M),\ x^2\in 2H^4(M)\right\}.
$$
In the nonspin case take
$$
 D=\left\{\frac{[x^3]}6+
           \frac{[w_2(M)\rho_2 y]}2\bmod1 :
       x\in H^2(M),\ y\in H^4(M),\ 2y=x^2\right\}.
$$
In the latter expression an element of $\mathbb F_2$ divided by two means its image in $\mathbb Q/\mathbb Z$. Allow **all** the integral halves $y$, including their possible differences by 2-torsion.

**Theorem 1.** The set $D$ is a subgroup. Put $g=12/(2^\epsilon |D|)$. The pullback of the orientation class gives a surjection of groups
$$
  [M,S^3]_*\longrightarrow H^3(M)
$$
with central kernel isomorphic to
$$
                 \mathbb Z/g\ \oplus\ (\mathbb Z/2)^{l-s-\epsilon}.
$$
The cyclic factor is the image of the collapse onto the top cell, before making the choice of a complementary subgroup. In particular its order and the kernel require no triangulation once the indicated cohomological data are given. No restriction on torsion in homology is needed.

The group law on maps is pointwise quaternion multiplication. For comparison, [P. Li, J. Pan and J. Wu, *Cohomotopy sets of $(n-1)$-connected $(2n+2)$-manifolds for small $n$*, Theorem 1.1(3) and the proof of Proposition 4.2](https://arxiv.org/abs/2410.16055) give a sequence involving a group $G_{12}$ described as a quotient of $\mathbb Z/12$ when homology has no 2-torsion. The top-cell computation below determines the order of that quotient in this setting. We calculate the Hurewicz kernel directly. We do not need a decomposition of the suspension of the whole manifold.

**Corollary 2.** Suppose $M$ is stably parallelizable with free homology and $H_3(M)=0$. Then
$$
               \kappa_M=|[M,S^3]_*|=12\cdot 2^{b_2(M)-s}.
$$
In particular for every manifold in [D. Ganz, *Arithmetic and universality in six-dimensional topology*, Theorem 4.1](https://hexagonmath.org/pdf/2612.01531v1), the upper bound of its Lemma 16.4 is attained:
$$
                         \kappa_M=12\cdot 2^{b_2(M)} .
$$
If the substitution (31) there starts with $m$ equations and $n$ variables including the anchor, the answer is $12\cdot 2^{n+4m}$. Thus for unrestricted lists with $m\ge1$ and $n\ge1$, allowing the anchor as sole variable, the resulting values are exactly $12\cdot2^b$ for $b\ge5$. With at least one further variable the range starts at $b=6$. This answers Question 30.4 for those presentations.

Indeed the spin and Pontryagin classes needed in the formula vanish by stable parallelizability. In the specified realizations the cubic is $6\sum_j z_j Q_j(x)$ with integral $Q_j$. In its symmetric trilinear pairing, every value on $(e_i,e_i,e_k)$ for basis vectors is even, by comparing coefficients. Consequently every square pairs evenly with every degree-two class. Integral duality and freeness give $s=0$. Each old equation adds two variables and becomes two equations, and the construction has one degree-two generator per variable and per equation. All the exponents in the stated ranges already occur by using one equation and varying the list of variables. These applications use only the stated cohomological properties of the preprint's manifolds.

## The punctured manifold and the top cell

Let $X=M\setminus\operatorname{int}(D^6)$ and let $\alpha:S^5\to X$ be the attaching map. The space $X$ has the homotopy type of a finite four-complex. We include a justification to accommodate torsion. The only potentially nonzero positive homology groups of $X$ are in degrees two through four, and $H_4(X)\simeq H^2(M)$ is free. First map a wedge of two-spheres into $X$ representing generators of $H_2$, attaching three-cells for a basis of the lattice of relations. The map extends by Hurewicz. Call the resulting complex $Y_0$. It has zero third homology and maps isomorphically on $\pi_2$. By relative Hurewicz for the mapping cylinder pair, $H_3(X,Y_0)$ is represented by relative three-disks. Their boundaries are nullhomotopic in $Y_0$ by injectivity on $\pi_2$, so add a wedge of three-spheres to represent generators of $H_3(X)$. The new pair $(X,Y_1)$ is 3-connected and $H_4(X,Y_1)$ is free, an extension of a subgroup of $H_3(Y_1)$ by $H_4(X)$. Attach four-cells for a relative Hurewicz basis. The resulting map is an integral homology equivalence between simply connected complexes, hence a homotopy equivalence.

Write $\eta_j:S^{j+1}\to S^j$ for the suspended complex Hopf maps. We use the classical low-dimensional calculations
$$
 \pi_4(S^3)=\langle\eta_3\rangle\simeq\mathbb Z/2,\quad
 \pi_5(S^3)=\langle\eta_3\eta_4\rangle\simeq\mathbb Z/2,\quad
 \pi_6(S^3)\simeq\mathbb Z/12,
$$
with $\eta_3\eta_4\eta_5$ the nonzero element of order two, and $\pi_{j+1}(S^j)=\langle\eta_j\rangle$ of order two for $j\ge3$. See [H. Toda, *Composition Methods in Homotopy Groups of Spheres*](https://doi.org/10.1515/9781400882625). A map $S^{j+1}\to S^j$ in this range is detected by $Sq^2$ on the bottom class of its cone, by suspension from the complex projective plane.

By the cofibration sequence, the top-cell group is
$$
        G=\pi_6(S^3)\big/\{a\circ\Sigma\alpha:a\in[\Sigma X,S^3]_*\}.
                                                        \tag{1}
$$
The image of restriction to $[X,S^3]_*$ consists exactly of classes whose composite with $\alpha$ vanishes. We determine the latter condition first.

### The lower-dimensional contribution

For a four-complex $X$ every class in $H^3(X)$ lifts to a map to $S^3$. The kernel of this pullback on homotopy classes is
$$
        H^4(X;\mathbb F_2)/Sq^2\rho_2 H^2(X).
                                                        \tag{2}
$$
For clarity, the first Postnikov obstruction to lifting a degree-three integral class through $S^3\to K(\mathbb Z,3)$ is $Sq^2$ of its reduction. The fibre is 3-connected with fourth homotopy group $\mathbb Z/2$. The five-skeleton of a model of the base is $S^3\cup_{\eta_3}e^5$, obtained by killing $\pi_4$. On it the obstruction is nonzero, as an identity on the bottom sphere cannot extend. Its degree-five mod-two group has dimension one and $Sq^2$ is nonzero there. This identifies the universal obstruction. On a four-complex, choices above the zero class are $H^4(X;\mathbb F_2)$ modulo the action of loops in the base mapping space. These loops are the suspended classes from $H^2(X)$, and the obstruction on their suspensions is $Sq^2\rho_2$ by stability. This gives (2). In dimension five the vanishing of that first obstruction already suffices for existence.

Every element in (2) is represented by a composite $X\xrightarrow{b}S^4\xrightarrow{\eta_3} S^3$. Indeed every class in $H^4(X;\mathbb F_2)$ lifts integrally since $H^5(X)=0$, and the integral lift is represented by a map to $S^4$ in dimension four. Composing uses the generator of $\pi_4(S^3)$ in the preceding obstruction description. The map $b\alpha$ is nonzero precisely when
$$
                [Sq^2 \rho_2 b^*\omega_4]
                    =[w_2(M)\rho_2 b^*\omega_4]=1 ,
                                                        \tag{3}
$$
where $\omega_j$ denotes the orientation class on $S^j$. In (3) we identify classes on $X$ with those on $M$ in degree four. The first test follows by mapping the attaching cone to the cone of $b\alpha$ with degree one on the top cell. The equality is Wu's formula. Composing with $\eta_3$ preserves this test because $\eta_3\eta_4\ne0$.

The functional in (3) has rank $\epsilon$ by mod-two duality, and vanishes on the denominator of (2), also directly by $Sq^2 Sq^2=Sq^3 Sq^1$ on reductions of integral classes. Its kernel on (2) thus has dimension $l-s-\epsilon$. Representatives of a basis with $b\alpha=0$ extend by first extending $b$ to $M$ and then composing with $\eta_3$. Each resulting map has order at most two under pointwise multiplication.

The kernel of $[M,S^3]_*\to H^3(M)$ is central. Indeed the commutator of two maps factors through their smash product into $S^3\wedge S^3=S^6$. The intermediate map has degree the pairing of the two degree-three classes, hence is null when one class vanishes. Therefore the preceding basis lifts split the kernel as $G\oplus(\mathbb Z/2)^{l-s-\epsilon}$.

For the surjectivity assertion, if $M$ is nonspin we can change any lift on $X$ by an element of (2) with nonzero test (3), toggling its sole attaching obstruction in $\pi_5(S^3)$. If $M$ is spin, every degree-three homology class has a framed embedded oriented representative. Indeed the construction of $Y_1$ above exhibits third homology generators represented by three-spheres. By addition in $\pi_3$ and general position we obtain a representative with only transverse double points. Resolve a double point inside a ball by replacing the two coordinate three-disks by a tube $S^2\times[0,1]$. In the two coordinate planes it is parameterized by $(r(t)v,s(t)Av)$ for an orthogonal $A$, with a smooth arc in the first quadrant joining the axes, radial near the ends. The determinant of $A$ can be chosen to match the orientations. This does not change the homology class. The resulting oriented three-manifold has $w_2=0$ by Wu's formula in dimension three. Its oriented normal bundle has $w_2=0$ by spin of $M$, hence is trivial since a spin rank-three bundle over a three-complex is trivial. Collapse of a framed tube realizes the dual degree-three cohomology class.

## A numerical test on $\pi_6(S^3)$

We record the normalization explicitly. For a map $\beta:S^{j+3}\to S^j$, use its cone $C_\beta$ and a reduced class in $KO^j(C_\beta)$ extending the bottom generator. Such a class exists since $KO^{-3}(\mathrm{pt})=0$. Its complexified Chern character has bottom component one and top component $z$ in the usual suspension coordinates. Set
$$
                         e_R(\beta)=z/2\bmod1 .
$$
Another extension changes $z$ by an even integer, since complexification $KO^{-4}(\mathrm{pt})\to K^{-4}(\mathrm{pt})$ multiplies generators by two. We use the standard real and complex Bott normalizations, as in [M. F. Atiyah, R. Bott and A. Shapiro, *Clifford modules*](https://doi.org/10.1016/0040-9383(64)90003-5). The number is unchanged by suspension and additive. For additivity extend the bottom generator over the complex with both attaching cells, then pull back along the map of cones for the sum, pinching to the two cells in top degree.

On the quaternionic Hopf map $\nu:S^7\to S^4$ this number is $\pm1/24$. Its cone is $\mathbb H P^2$ and the reduced quaternionic tautological line is a bottom generator in $KSp^0=KO^4$. Its underlying complex character in positive degrees is $-c_2+c_2^2/12$. The Whitehead square of the four-sphere identity has invariant zero since its suspension is null. Choose signs so that $2\nu-[\iota_4,\iota_4]$ has Hopf invariant zero. This difference is a suspension from $\pi_6(S^3)$. Indeed the Hopf bundle exact sequence projects $\pi_7(S^4)$ onto $\pi_6(S^3)$ with kernel generated by $\nu$. Suspension is a section up to sign, by adjunction of the classifying map $S^4\to BS^3$ of the Hopf bundle. Since the suspended group is torsion and $\nu$ has Hopf invariant one, the kernel of Hopf invariant is exactly the suspended group.

It follows that $e_R$ has an element of order twelve in its image from $\pi_6(S^3)$. Thus $e_R$ is injective there. Its double $e_C=2e_R$ has kernel the unique subgroup of order two. Equivalently $e_C$ is the top coefficient modulo one, calculated using complex $K$-theory alone.


## Evaluating the top-cell subgroup

Take $a: \Sigma X\to S^3$ and put $\beta=a\Sigma\alpha$. Let $x$ be the desuspension of $a^*\omega_3$. The possible classes $x\in H^2(M)$ are exactly those with $x^2\in2H^4(M)$. Indeed $\Sigma X$ has dimension at most five up to homotopy, so this follows from the primary $Sq^2$ obstruction above and the coefficient sequence for reduction modulo two.

The square with vertical maps the identity on $S^6$ and $a$ on $\Sigma X$, and horizontal maps $\Sigma\alpha$ and $\beta$, induces a map
$$
                     \Sigma M\longrightarrow C_\beta
$$
of degree one on the top cells, with orientations chosen consistently. Pulling back the real class defining $e_R$ and desuspending gives $B\in\widetilde{KO}^2(M)$. Its complexification, placed in degree zero by Bott periodicity, has Chern character
$$
                        x+z\,\omega_M ,
                                                        \tag{4}
$$
where $\omega_M$ is the normalized integral orientation class, and $z/2$ gives $e_R(\beta)$ modulo one. We use reduced classes, so there is no rank term.

### Spin case

The real spin pushforward of $B$ belongs to $KO^{-4}(\mathrm{pt})$. Its complexification is even. The complexified spin pushforward formula gives
$$
               z-\frac{[p_1(M)x]}{24}
                   =[\widehat A(TM)\operatorname{ch}(B_{\mathbb C})]
                   \in 2\mathbb Z .
$$
For the normalization, the Chern character of the complexified spin Thom class of a stable normal bundle $N$ is the ordinary Thom class times $\widehat A(N)^{-1}$. In formal two-plane roots $t$ the factor is $(e^{t/2}-e^{-t/2})/t$, from the two half-spin characters. The Thom collapse therefore contributes $\widehat A(TM)=1-p_1(M)/24$ in the degrees used here. This is the spin orientation of [Atiyah, Bott and Shapiro](https://doi.org/10.1016/0040-9383(64)90003-5), with the characteristic-class convention of [Atiyah and Singer, *The index of elliptic operators III*](https://doi.org/10.2307/1970717). Thus $e_R$ sends the image subgroup in (1) precisely to the indicated spin set $D$. Injectivity gives $|G|=12/|D|$.

### Integral halves from maps to the loop space

For the nonspin calculation we need to know the integral second Chern class on $X$, including possible 2-torsion. Let $E_a\in\widetilde K^0(X)$ be obtained by pulling back the suspended generator in $\widetilde K^1(S^3)$ along $a$ and desuspending. This is the restriction of the complex class in (4).

**Lemma 3.** As $a$ varies, the pairs $(c_1(E_a),c_2(E_a))$ are exactly the pairs $(x,y)$ with $2y=x^2$.

**Proof.** We already have $c_1=x$. The class $E_a$ is pulled back along the adjoint $X\to\Omega S^3$ from the universal class defined by evaluation $\Sigma\Omega S^3\to S^3$. Its character in degree four vanishes. In the loop space $H^4(\Omega S^3;\mathbb Z)$ is torsion-free, for example by the reduced product model of [I. M. James, *Reduced product spaces*](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/jamesred.pdf). Thus the character identity gives $2c_2=c_1^2$ integrally on the loop space, and so after pullback. The universal argument is important when $H^4(X)$ has torsion.

Every allowed $x$ already occurs. To vary the half, put $P=S^3\cup_2 e^4$. The map $\eta_3:S^4\to S^3$ extends to $b: \Sigma P\to S^3$ since it has order two. We claim $E_b$ is nonzero in $\widetilde K^0(P)=\mathbb Z/2$. Otherwise the suspended generator on $S^3$ extends in complex $K^1$ over $C_b$. Its restriction to the cone of the bottom map $\eta_3$, which is $\Sigma\mathbb C P^2$, would have degree-five character coefficient congruent to $1/2$ modulo $\mathbb Z$. Indeed on $\mathbb C P^2$ the reduced line bundle has character $u+u^2/2$ and its square has character $u^2$, giving the two generators. But $H^5(C_b;\mathbb Q)=0$ since $\Sigma P$ is rationally acyclic in reduced homology. This proves the claim.

The generator of $\widetilde K^0(P)$ has $c_2$ equal to the generator of $H^4(P)=\mathbb Z/2$, by pulling back the corresponding generator on $S^4$ along the top-cell collapse. This class is the integral Bockstein of the bottom mod-two class. Every $v\in H^3(X;\mathbb F_2)$ is pulled back from that bottom class by some $p:X\to P$, since $P$ is 2-connected with $\pi_3=\mathbb Z/2$ and $X$ has dimension at most four up to homotopy. Adding $b\Sigma p$ to $a$ by suspension pinch adds $E_{b\Sigma p}$ in $K$-theory. Its first Chern class is zero, so it adds precisely the integral Bockstein of $v$ to $c_2$. These Bocksteins exhaust all elements annihilated by two. This proves the lemma. $\square$

### Nonspin case

There is an element of order two in the subgroup being divided out in (1). In fact choose $b:X\to S^4$ with $b\alpha=\eta_4$, possible by (3). Then $a=\eta_3\eta_4\Sigma b$ gives $\beta=\eta_3\eta_4\eta_5\ne0$. Thus $e_C$ suffices to calculate the remaining quotient.

For the complex class of (4), write $c_1=x,c_2=y$. Restriction to $X$ identifies degree-two and degree-four cohomology. By Lemma 3, the pairs occurring are exactly those in the nonspin definition of $D$. In degree six the ordinary character formula gives
$$
                 z=\frac{[x^3]}6-\frac{[xy]}2+\frac{[c_3]}2.
$$
The identity $Sq^2\rho_2 c_2=\rho_2(c_1c_2+c_3)$ follows by splitting into line bundles and applying the Cartan formula. A virtual bundle may first be represented by an actual bundle minus a trivial bundle. Applying Wu's formula yields
$$
                   e_C(\beta)= z\bmod1
                      =\frac{[x^3]}6+\frac{[w_2(M)\rho_2 y]}2\bmod1.
$$
This proves that $D$ is the image under $e_C$ of the subgroup in (1). Since that subgroup contains the full order-two kernel of $e_C$, we get $|G|=6/|D|$. This completes the proof of Theorem 1. $\square$

## Examples and the relative count

For spin $M$, the order of the top-cell group can be $2,4,6$ or $12$. All four occur among projectivizations $\mathbb P(E)\to S^4$ of complex rank-two bundles with $c_1=0$, $c_2=-d\,v$, where $v$ generates $H^4(S^4)$ and such bundles exist by clutching. Let $x$ be the first Chern class of the dual tautological line. Then $x^2=dv$ with pullback understood. The vertical tangent line has first Chern class $2x$, and $TS^4$ is stably trivial, so the total space is spin with $p_1=4dv$. For even $d$ the square of every degree-two class is even and $g=\gcd(12,d)$. Use $d=2,4,6,0$ respectively. There are no other spin orders. Indeed complexifying the spin test gives $2e_R=[x^3]/6\bmod1$ by the same Chern class calculation as above. Here $[x^3]$ is even, so $D$ has exponent dividing six.

To see directly why the computed group counts relative retractions, fix a based embedded two-sphere $A\subset M$ which admits a retraction, and fix a realized pullback class of a retraction. Maps restricting to the identity on $A$ and with this class form, up to homotopy relative to $A$, a torsor for $[M/A,S^3]_*$ acting by quaternionic conjugation. Indeed two such maps have isomorphic pullbacks of the Hopf circle bundle since their first Chern classes agree. An isomorphism can be made the identity on $A$ because its discrepancy is circle-valued there and $H^1(A)=0$. Taking the ratio of corresponding Hopf lifts gives the desired rotation on $M$, equal to 1 on $A$. A rotation whose action is homotopic to the original map relative to $A$ can be deformed, relative to $A$, to a stabilizing rotation by lifting that homotopy through the circle bundle of rotations. The stabilizer is parameterized by the circle of angles around the original map, and $H^1(M,A)=0$ makes this final rotation null relative to $A$.

Finally $[M/A,S^3]_*\to[M,S^3]_*$ is an isomorphism by the cofibration sequence. The restriction $[\Sigma M,S^3]_*\to[\Sigma A,S^3]_*$ is onto by the given retraction, and $[A,S^3]_*=0$. Thus each realized class contributes precisely $|[M,S^3]_*|$ relative homotopy classes of retractions. In the six-manifold construction of Corollary 2 this yields the stated explicit multiplicity independently of the marked parameter.

