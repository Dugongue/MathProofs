# All intermediate fields at once for companions of curves

Let $M/K$ be a finite Galois extension of global fields whose group $G$ is a $p$-group. For every subgroup $D\le G$ give a finite pointed set $S_D$. Prescribe pointed maps

$$
r_{D,E}\colon S_D\longrightarrow S_E\quad(E\le D),\qquad
c_g\colon S_D\longrightarrow S_{gDg^{-1}}\quad(g\in G).
$$

Restrictions compose, conjugations act, and conjugations commute with the corresponding restrictions. Identities act identically and $c_d$ on $S_D$ is the identity for $d\in D$. These are precisely the compatibility rules for a contravariant pointed-set functor on the orbit category.

**Theorem.** There exists a smooth projective geometrically integral curve over $K$ of arbitrarily large genus for which this is the diagram of **all** companions over $M^D$, with base change and transport by field isomorphisms over $K$. A companion is an isomorphism class of forms isomorphic to the original over every completion. The original is the basepoint.

The same diagram holds via Jacobian formation for the canonically principally polarized Jacobian. At each field the underlying Jacobians are pairwise isogenous there by isogenies of degree avoiding any prescribed finite set of primes different from $p$. The exact field of definition of all geometric curve automorphisms can be taken Galois over $K$, containing $M$ with relative degree $p^2$. The geometric automorphism group can have nilpotency class at most two and exponent dividing $p$ for odd $p$, or four for $p=2$. The relative degree is minimal among such extensions of $p$-power relative degree if the original label $S_1$ over $M$ is nontrivial.

In particular, for an abelian $p$-extension one can prescribe arbitrary pointed restriction maps respecting composition on the entire lattice, with trivial transports. The theorem also allows nontrivial normalizer actions. Neither transfers nor addition on the given sets are required.

**Fixed splitting field version.** If the automorphism group is to split over $M$ itself, the exact necessary and sufficient condition for the curve diagram is that $S_D$ be a singleton whenever $D$ lies in a decomposition group of $M/K$. One may require exact splitting field $M$, the same group bounds, free action and the same polarized diagram. The isogeny assertion here is made only for the enlarged construction.

This extends the two-generator, conjugacy-constant case in *Nonlinear descent on the full lattice of a Galois extension*. We also use the line-module cancellation argument of *Prescribed local forms of curves and Jacobians with isogenies of coprime degrees*.

The construction combines the permutation presentation of local cohomology with quadratic tests for pairs of coordinates. The issue for nonnormal subgroups is that a sum over a nontrivial orbit can become a sum of different labels after restriction. We retain those sums until after the quadratic tests.

## 1. Field and local tests

Choose a Galois extension $L/K$ with group $Q=G\times T$, where $T=C_p^2$ and $L^T=M$, such that every decomposition group projects to a proper subgroup of $T$. Call a subgroup with proper projection small.

Here are details of the auxiliary extension. In characteristic different from $p$, take a finite nonempty set of places $S$ including the archimedean ones, large enough to kill the ideal class group of the ring of $S$-integers. By Chebotarev choose a fresh finite place $v$ outside $S$, away from $p$, splitting in $M$ and in the extension obtained by adjoining the $p$th roots of unity and $p$th roots of generators of the finitely generated $S$-unit group. A surjection from the residue multiplicative group at $v$ to $C_p$ kills the $S$-units. It defines an idèle class character by using this map on the local units at $v$ and zero elsewhere on

$$
\prod_{s\in S}K_s^\times\times\prod_{s\notin S}\mathcal O_s^\times .
$$

Indeed this open group represents every class and its intersection with the principal idèles consists of $S$-units. Class field theory gives a cyclic extension ramified at $v$ alone and split at $S$. Repeat with $v$ added to $S$ and the first extension included in the splitting conditions for the next prime. The two extensions split at one another's ramified prime. Elsewhere their compositum has cyclic local groups. The two inertia groups generate the product and guarantee disjointness from $M$.

In characteristic $p$ take a rational subfield over a finite field over which $M$ is finite separable. Choose distinct monic irreducibles $a,b$ of the same sufficiently large degree outside the branch locus. Use Artin–Schreier parameters $a/b,b/a$. Each has a single simple pole at which the other vanishes, so the same inertia and splitting argument applies, including disjointness before base change. Both are unramified at infinity.

For a finite group $A$ with $Q$-action, over $L^H$ the localization kernel for the associated finite étale group scheme is the part of $H^1(H,A)$ trivial on every intersection of $H$ with a decomposition group in $Q$. Indeed restriction over $L$ of a locally trivial class is a homomorphism trivial everywhere locally, hence trivial by Chebotarev. Factor through $H$ and apply the same inflation test locally. In particular all cyclic subgroups are tested by Chebotarev over $L^H$. We shall show that every class passing the cyclic tests is trivial on all small subgroups of $H$.

For the fixed splitting field version use $L=M$, $Q=G$, call subgroups lying in a decomposition group small and use the original diagram. Necessity follows from the local test over $L^H$ when $H$ is small. In both versions the small subgroups form a conjugation-stable downward closed family including all cyclic subgroups.

## 2. A presentation remembering all restrictions

Put $k=\mathbb F_p$. In the enlarged construction extend the diagram to $Q$ by giving $D\times T$ the set $S_D$ and all other subgroups the singleton, using the evident transports and restrictions. This is functorial since overgroups of groups containing $T$ contain $T$. In either construction denote the resulting sets by $S_H$ (so in the enlarged diagram the original label over $M$ now occurs at $H=T$) and linearize them to $V_H$ over $k$, with the basepoint interpreted as zero and the other elements as a basis.

Take $P_0$ to be the direct sum of $k[Q/H]$ over all $H$ and basis labels $s$ of $V_H$. For each $J$ define a $J$-invariant linear map $\pi_J$ on $P_0$ to $V_J$ with trivial $J$-action. A coset $tH$ in the summand for $s$ maps to zero unless fixed by $J$, in which case it maps to the restriction of $c_t s$ to $J$. This is well defined and conjugation equivariant as a family. Set

$$
K_H=\{v\in P_0^H\mid \pi_J(v)=0\text{ for every }J\le H\},\qquad W_H=P_0^H/K_H .
$$

These kernels are preserved by restriction, conjugation and transfer. For transfer from $R$ to $H$, apply $\pi_J$ to the sum of translates of $v\in K_R$ indexed by $H/R$. In each nonsingleton $J$-orbit the terms have equal images and their number is divisible by $p$. At each fixed coset $hR$ the term vanishes by the test at $h^{-1}Jh\le R$.

Take $P_1$ to be the direct sum of $k[Q/H]$ for bases of all $K_H$, mapping by $u$ to $P_0$ via the chosen vectors at the identity cosets. Orbit sums and the three closure properties give $u(P_1^H)=K_H$. Since $K_1=P_0$, this is a surjection of modules. Write $B=\ker u$.

The connecting map embeds $W_H$ in $H^1(H,B)$ as exactly the cyclically trivial classes. Indeed the cocycle of $v$ is $z_g=ga-a$ for $u(a)=v$. It vanishes in cohomology on every small subgroup since $W_J=0$ there. Conversely every cyclically trivial class maps to zero in $H^1(H,P_1)$, since permutation modules have zero cyclic localization kernel. For the latter assertion use Shapiro on each orbit, where a homomorphism from a stabilizer to $k$ is detected on cyclic subgroups by evaluation at the fixed coset. The property also passes to direct summands.

**Normalizer argument.** Suppose each $\pi_J(v)$ for $J\le H$ has at most one nonzero coordinate. Then these vectors are all restrictions of $\pi_H(v)$. Indeed if $J<H$, let $N=N_H(J)>J$ by the normalizer property of finite $p$-groups. Both $\pi_J(v)$ and the restriction of $\pi_N(v)$ are $N$-invariant and supported on at most one label, hence supported on $N$-fixed labels. On each such label the two coefficients agree. In the $J$-fixed cosets of the permutation basis, nonsingleton $N$-orbits contribute zero to that coefficient by divisibility by $p$, and singleton contributions agree by functoriality. Iterate up to $H$. Thus the surviving classes in $W_H$ are zero and the nonzero multiples of single labels at $H$, each realized by a multiple of its identity coset.

## 3. One quadratic test

Fix a nonsmall subgroup $H$. We construct maps for each coordinate $i$ of $V_H$ and then test distinct pairs $i,j$ when available. Put

$$
X=\coprod_{R<H} H/R,\qquad U=k[X],\qquad I=\ker(\epsilon\colon U\to k)
$$

with $\epsilon$ augmentation. Every proper subgroup fixes a point, whereas $U^H$ has augmentation zero. Choose $t$ of augmentation one. Then $\gamma_g=gt-t$ is a nontrivial class in $H^1(H,I)$ vanishing on proper subgroups.

The $i$th coordinate of $\pi_H u$ lifts to an $H$-map $a_i\colon P_1\to U$. On a permutation orbit with proper stabilizer choose a point fixed by that stabilizer and scale by the required coordinate. On singleton orbits take zero since $u(P_1^H)=K_H$. Restriction gives $b_i\colon B\to I$, and likewise $b_j$. For $v\in P_0^H$ and $x=\pi_H(v)$ the images of its connecting cocycle are cohomologous to $x_i\gamma,x_j\gamma$, since $\epsilon a_i(a)=x_i$ when $u(a)=v$.

Use the central module

$$
D=\{y\in U\otimes I\mid (\epsilon\otimes1)y\in I^H\}.
$$

It has zero cyclic localization kernel on every subgroup of $H$. Indeed on any proper subgroup $R$, $I$ is a summand of $U$ via a fixed point. There $D$ splits as $I\otimes I$ plus a trivial copy of $I^H$, so is a summand of a permutation module. Over $H$, $U\otimes I$ itself is such a summand by induction from the proper stabilizers of $X$. Thus any cyclically trivial $D$-cocycle has a primitive in $U\otimes I$. Its projected cocycle in the trivial module $I^H$ vanishes identically by the cyclic tests, so the primitive projects to an invariant and already belongs to $D$.

On $(I\times I)\times D$ put the group law

$$
(u,v,d)(u',v',d')=(u+u',v+v',d+d'+u\otimes v').
$$

Bilinearity gives associativity. Pull back to $B$ by $(b_i,b_j)$, giving a central extension with equivariant set section given by zero central coordinate.

**Claim.** The class of $v$ at $H$ admits a cyclically trivial lift precisely when $x_i x_j=0$. When it lifts, the lift can be made trivial on every small subgroup. On any proper $R<H$, every $B$-cocycle trivial in cohomology on all small subgroups of $R$ lifts with that same property.

For necessity map the lift to the displayed group. Change by a coboundary there to normalize its first two components to $(x_i\gamma,x_j\gamma)$. For its central coordinate $c_g$ we have

$$
c_{gh}=c_g+g c_h+x_i x_j\gamma_g\otimes g\gamma_h .
$$

Consequently $y_g=c_g+x_i x_j t\otimes\gamma_g$ is an ordinary cocycle in $U\otimes I$. It is cyclically trivial. Indeed on a cyclic subgroup write the normalized lift as $w^{-1}gw$ with $w=(u,v',d)$. Then $gu-u=x_i\gamma_g$, $gv'-v'=x_j\gamma_g$ and $c_g=gd-d-u\otimes x_j\gamma_g$. A primitive for $y$ is $d+(x_i t-u)\otimes v'$. Thus $y$ is globally a coboundary. The projection of $c_g$ into $I^H$ is a homomorphism vanishing on cyclic subgroups by the same formula. Projecting $y$ shows $x_i x_j\gamma$ is a coboundary in $I$, which forces $x_i x_j=0$.

Conversely, when one coordinate is a coboundary, normalize it to zero in the displayed group. Use zero central coordinate and undo the normalization. This is a lift of the exact pair, trivial wherever the other coordinate is a coboundary. Pairing it with the original $B$-cocycle gives a lift in the pullback. For local triviality, the two local witnesses can be matched since their projections differ by a fixed element, which lifts by the equivariant set section. More explicitly, if $w^{-1}gw$ is the lifted pair and the desired projected witness is $a$, multiply $w$ on the left by a fixed lift of $a-\operatorname{pr}(w)$. On a proper $R$ the images of every cyclically trivial $B$-class under both $b_i,b_j$ vanish, by the description using $P_1$ and the invariant augmentation-one point for $R$. This proves the claim.

## 4. Forcing the coefficient of a label to equal one

The pair equations alone leave scalar multiples. The same module gives an inhomogeneous equation without adding a scalar group. For each coordinate $i$ use $I\times D$ with

$$
(u,d)(v,e)=(u+v,d+e+u\otimes v),\qquad
g*(u,d)=(gu,gd-\gamma_g\otimes gu).
$$

These are group automorphisms by linearity of the correction, and form an action by the cocycle identity for $\gamma$. Pull back along $b_i$. There is again an equivariant set section. In fact every $R$-fixed $v\in I$ has an $R$-fixed lift. For $R<H$ take central coordinate $(t-t_R)\otimes v$ with $t_R$ an $R$-fixed point of $X$. For $R=H$ take $t\otimes v$, which belongs to $D$ because $v$ is invariant. Choose such lifts on orbit representatives for their stabilizers and transport.

Normalize the projected cocycle in $I$ to $x\gamma$ with $x=x_i$. The lift equation is now

$$
c_{gh}=c_g+g c_h+(x^2-x)\gamma_g\otimes g\gamma_h.
$$

Hence $y_g=c_g+(x^2-x)t\otimes\gamma_g$ is an ordinary cocycle in $U\otimes I$. On a cyclic subgroup a witness $(u,d)$ gives $gu-u=x\gamma_g$ and

$$
c_g=gd-d-\gamma_g\otimes gu-u\otimes x\gamma_g .
$$

Writing $\delta_g a=ga-a$, we have

$$
y_g=\delta_g(d-t\otimes u)+(xt-u)\otimes\delta_g u .
$$

The last tensor has invariant first factor there. As before $y$ is a coboundary and the projection of $c$ to $I^H$ is zero. Thus $(x^2-x)\gamma$ is a coboundary and $x\in\{0,1\}$.

Conversely for either value use $c=0$ after normalization. On a proper subgroup $R$ the normalized lift is trivial. For $x=1$ put $u=t-t_R$ and use the witness $(u,u\otimes u)$, since $\delta_g(u\otimes u)=\gamma_g\otimes gu+u\otimes\gamma_g$ on $R$. For $x=0$ this is immediate. For a test restricted from the start to a proper subgroup, the projected cocycle is a coboundary and can be normalized to zero. Undo normalization and match witnesses in the pullback as before using fixed lifts. All small subgroups of $H$ are proper.

## 5. Simultaneous tests

For every nonsmall subgroup coinduce each pullback extension of Sections 3 and 4 from $H$ to $Q$ and pull it back along the canonical map from $B$ to its coinduced restriction. Take their fibre product over $B$ and call it $A_0$ (take $B$ in the absence of tests). It has central kernel the product of the coinduced $D$'s and an equivariant set section. This kernel has zero cyclic localization kernel on every subgroup by the orbit decomposition and Shapiro.

For clarity, on a subgroup $E$ each block consists of coordinates over $Q/H$ with the usual transported actions. At an orbit representative $tH$ the stabilizer is $E\cap tHt^{-1}$. The condition there is exactly the corresponding test on $t^{-1}Et\cap H$ after transport. This follows from nonabelian Shapiro, or directly by choosing a transporter from the representative to each point. For an arrow $g$ carrying one point to another, compose its source transporter, $g$, and the inverse target transporter to get a stabilizer element. Evaluate the stabilizer cocycle there and transport to the target. Composition of arrows gives the cocycle law. The resulting projection is cohomologous to the prescribed one, since the values on the transporters can be normalized to identity by a change of witnesses at the individual points. Lift that change by the set section to get exact equality. The same orbit description on a smaller subgroup gives the restrictions to its point stabilizers. In particular triviality on all small subgroups passes through this construction, since smallness is preserved by conjugation and passage to subgroups. Witnesses match over $B$ by the fixed-lift argument of Section 3.

Thus the only conditions on $v\in P_0^E$ are the coordinate and pair tests at every nonsmall $J\le E$. They are necessary by the identity cosets, and sufficient since all other stabilizer tests are conjugate to these or occur at proper subgroups of a test group. There is at most one cyclically trivial class above any given $B$-class. Align the two projections by a coboundary. The difference is a central cocycle, and on each cyclic subgroup the witnesses can be aligned in projection by the equivariant section. Hence the difference is cyclically trivial and so a coboundary.

By the normalizer argument and the coordinate tests, precisely zero and the individual basis labels survive. Restrictions and transports are the given ones. The finite group $A_0$ has class at most two by centrality. Its law in the zero-coordinate set splitting is addition with a bilinear correction, so taking a power $m$ adds $\binom m2$ times the self-correction to the linear multiple. This gives the asserted exponent bound, preserved by adjoining an elementary abelian direct factor.

## 6. Curves, polarizations and degrees

Multiply this finite group by the additive regular module $k[Q]$ to give a faithful action, without changing any kernels by Shapiro. Call the result $A$. Apply [Bragg, Theorems 3.1 and 4.1](https://arxiv.org/pdf/2304.02778#page=15) to realize the corresponding finite étale group scheme as the full automorphism scheme of a smooth projective geometrically integral curve of arbitrarily large genus with free action. Galois descent and Section 1 give the asserted diagram. In the enlarged construction a smaller splitting extension of relative $p$-power degree would be cyclic over $M$, forcing the companion set there to be a singleton.

In genus at least three freeness rules out hyperellipticity by ramification of the hyperelliptic cover. A purely inseparable double cover of the line over an algebraically closed field has genus zero. By [strong Torelli, Milne, Theorem 12.1](https://jmilne.org/math/xnotes/JVs.pdf#page=38) the polarized Jacobian has automorphism group the product of $A$ with constant inversion, equivariantly. Rigidity gives étaleness, and the extra constant factor has zero localization kernel by Chebotarev. Formation of the Jacobian commutes with twisting.

Finally in the enlarged construction let $E=D_0\times T$ and $z$ be a companion cocycle there. For $\ell\ne p$ consider the two permutation representations on $\mathbb F_\ell[A]$ of $A\rtimes E$ given on basis elements by

$$
(b,g)x=g(x)b^{-1},\qquad (b,g)x=z_g g(x)b^{-1}.
$$

On preimages of lines of $T$ and of zero these agree up to left translation, by triviality on small subgroups. Inducing back gives isomorphic tensor products with the corresponding coset modules. Now

$$
\bigoplus_{R\text{ line}}\mathbb F_\ell[T/R]\simeq
\mathbb F_\ell[T]\oplus\mathbb F_\ell^{\,p}.
$$

Indeed on the regular module distinct line averages multiply to the full average, and their sum is the identity plus $p$ times the full average. Remove the common constant direction in each image. Krull–Schmidt cancellation of the regular tensor terms and then comparison of multiplicities give an isomorphism of the original representations. It commutes with right multiplication, hence is left multiplication by a unit $u_\ell$ satisfying $z_g g(u_\ell)=u_\ell$.

For finitely many such primes (add one if needed), lift the units simultaneously to $u\in\mathbb Z[A]$ by Chinese remaindering coefficients on the orbits of $x\mapsto z_g g(x)$. The determinant $d$ of left multiplication is nonzero and prime to the chosen primes. The adjugate gives $v=d u^{-1}\in\mathbb Z[A]$. Acting on the Jacobian, $u$ descends to the twist and $v$ descends in the reverse direction. Both composites are multiplication by $d$. Thus the maps are isogenies of degrees avoiding those primes. Compose through the original Jacobian to compare any pair, forgetting polarizations.
