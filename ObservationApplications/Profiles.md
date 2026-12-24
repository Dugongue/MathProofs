# Simultaneous realization of all radical and socle jump schemes

Carlson, Friedlander and Pevtsova discuss recovering the Zariski topology of Grassmannians from representations on page 3 of [Representations of elementary abelian p-groups and bundles on Grassmannians](https://arxiv.org/pdf/1106.4474). Page 10 shows how the ordinary nonprojectivity loci can fail to generate that topology. We use their radical and socle invariants instead. Each gives every proper closed subset, and we determine which **schemes** can be prescribed simultaneously across all dimensions and powers.

## Statement

Fix an algebraically closed field $`k`$ of characteristic $`p>0`$ and an elementary abelian group of rank $`n`$ with group algebra $`A`$, radical $`\mathfrak m`$ and $`Z=\mathfrak m/\mathfrak m^2`$. Any linear splitting $`Z\to\mathfrak m`$ identifies $`A`$ with
```math
 L(Z)=\operatorname{Sym}(Z)/(z^p:z\in Z).
```
Indeed the lifted basis generates by the radical filtration, each lift has zero $`p`$-th power and both algebras have dimension $`p^n`$. Write $`L_j`$ for the degree-$`j`$ component functor. For a module $`M`$ and $`H\in\operatorname{Gr}(r,Z)`$ use the action and its adjoint
```math
 L_j(H)\otimes M\longrightarrow M,\qquad
 M\longrightarrow\operatorname{Hom}(L_j(H),M).
```
The first image is the $`j`$-th radical on restriction, and the second kernel the $`j`$-th socle. Their exceptional schemes are defined by the generic-rank minors of the respective maps on the Grassmannian. A map of generic rank zero gives the empty exceptional scheme. Redundantly listing all products in a basis gives the same ideals.

**Theorem.** For every $`1\le r\le n`$ and $`1\le j\le r(p-1)`$ prescribe two proper closed subschemes $`X_{r,j},Y_{r,j}`$ of $`\operatorname{Gr}(r,Z)`$, possibly empty. One finite-dimensional module realizes them as the nonmaximal radical and nonminimal socle schemes respectively if and only if
```math
 X_{r,j}=Y_{r,j}\qquad\text{when }r=1\text{ or }j=r(p-1).
```
The realization can be chosen to have exactly one unit of rank loss at each exceptional point of each test. It gives the prescribed schemes over the entire affine space of splittings, by pullback from the Grassmannians.

For necessity, $`\dim L_j(H)=1`$ in the indicated cases. Trivializing that line gives the same matrix in both tests. Conversely, these are the only positive cases of dimension one. A basis of $`L_j(H)`$ is indexed by distributions of $`j`$ among $`r`$ slots of capacity $`p-1`$. For $`r>1`$ and $`0<j<r(p-1)`$ at least two distributions exist by moving one unit between distinct slots. Properness follows from the definition of generic rank.

## Encoding a scheme at one dimension

Fix a pair $`(r,j)`$, put $`E=L_j(Z)`$ and $`h=\dim L_j(k^r)`$. The map
```math
 \operatorname{Gr}(r,Z)\longrightarrow\operatorname{Gr}(h,E),\qquad
 H\longmapsto L_j(H)
```
is a closed immersion. To see this, fix a coordinate $`r`$-space $`D`$ and a complementary coordinate space. Projection to $`D`$ induces an isomorphism on these degree-$`j`$ spaces exactly when the original projection is invertible. Indeed a lower-dimensional image has a strictly smaller degree-$`j`$ dimension because some legal monomial uses a specified new variable. On the corresponding open charts write a basis of $`H`$ as $`e_i+\sum_a b_{ai}e_a`$ with $`i`$ inside $`D`$ and $`a`$ outside. For a legal monomial of exponent vector $`\nu`$ with $`\nu_i>0`$, its image has coefficient $`\nu_i b_{ai}`$ at the monomial obtained by replacing one $`e_i`$ with $`e_a`$. No other substitution contributes. Since $`\nu_i<p`$, these graph coordinates generate the source chart algebra. This gives a closed immersion into each such chart. These opens cover the image, which is closed by projectivity, proving the assertion.

Thus a prescribed proper scheme $`X`$ at this pair is cut out on the source by equations in the Plücker coordinates of $`\operatorname{Gr}(h,E)`$. Use homogeneous equations of one degree $`m\ge2`$ by multiplying by every complementary monomial. This leaves the ideal sheaf unchanged on the charts with one coordinate invertible.

Write $`F=\bigwedge^h E`$ and $`\Gamma^m F=(F^{\otimes m})^{\mathfrak S_m}`$, dual to $`\operatorname{Sym}^m(F^*)`$. Separate the first tensor slot, then separate one exterior vector with alternating signs. This gives an injection
```math
 C=\Gamma^m F\ \hookrightarrow\ E\otimes P,\qquad
 P=\bigwedge^{h-1}E\otimes\Gamma^{m-1}F.
```
No division is used. In coordinate bases each exterior monomial is distinguished by any of its separated terms. For any subspace $`D'\subseteq E`$,
```math
 C\cap(D'\otimes P)=\Gamma^m(\bigwedge^h D').
```
An exterior slot containing any outside index is detected by separating it. Symmetry then forces all slots into the same exterior subspace. This is a split calculation on adapted bases and holds on moving subspaces by local frames. For $`\dim D'=h`$ the intersection is the line of the $`m`$-th tensor power of a Plücker vector.

Cut $`C`$ by the linear functionals corresponding to the homogeneous equations and call their common kernel $`C_X`$. Put
```math
 T=(E\otimes P)/C_X .
```
The map $`L_j(H)\otimes P\to T`$ at dimension $`r`$ is injective off $`X`$, losing one rank on $`X`$. Its generic-rank minors generate the exact ideal of $`X`$. Indeed projection further modulo $`C`$ has a split constant-rank block with kernel the line just exhibited. Eliminating those pivots leaves the map from that line to $`C/C_X`$. Embedding this last vector space by the defining functionals gives precisely the chosen equations on a local generator. At all smaller dimensions the map is injective since the corresponding degree-$`j`$ dimension is strictly smaller.

## Keeping all larger dimensions constant

If $`r<n`$, put $`h'=\dim L_j(k^{r+1})>h`$. Use the same exterior construction with $`h'`$ and exponent two, with **no** equations. Denote the resulting subspace by $`C'\subseteq B'=E\otimes P'`$. For each basis functional $`\lambda`$ of $`(C')^*`$ choose an extension to $`B'`$. For every such $`\lambda`$ and every basis vector $`v`$ of $`T`$ add one copy of $`B'`$ as an input, mapped by
```math
 b\longmapsto (b\bmod C',\ \lambda(b)v)
```
to a separate copy of $`B'/C'`$ and the shared space $`T`$. Together with the original quotient these form a surjection
```math
 E\otimes U\longrightarrow Q,
```
where $`U`$ is $`P`$ plus the indicated copies of $`P'`$, and $`Q`$ is $`T`$ plus the separate quotients. For $`r=n`$ use just the original map.

At dimensions at most $`r`$ the new inputs are injective after projection to their separate quotients. Elimination of these split injections leaves the original rank test and its ideal. At every dimension $`s>r`$ the kernel of each separate projection on $`L_j(H)\otimes P'`$ has constant positive dimension by the intersection formula. Some $`\lambda`$ detects that kernel, so the shared output $`T`$ is entirely supplied as well. Hence the rank at each larger dimension is constant.

The adjoint test on $`U`$ at power $`j`$ has zero kernel everywhere that $`L_j(H)\ne0`$, except possibly when $`h=1`$ and $`\dim H=r`$. Indeed a kernel vector in a separate component would require $`L_j(H)\otimes v'\subseteq C'`$ for some nonzero $`v'`$. The intersection formula with a line in $`E`$ rules this out because $`h'>1`$. The original component would then require $`L_j(H)\otimes v\subseteq C_X`$. Again this is impossible for $`h>1`$. For $`h=1`$ and $`\dim H>r`$, there are two independent vectors $`e,f`$ in $`L_j(H)`$. The intersection formula on their lines forces $`v`$ to lie both in the line of $`e^{\otimes(m-1)}`$ and in that of $`f^{\otimes(m-1)}`$, so it is zero. For smaller dimensions injectivity of the original map suffices. At dimension $`r`$ with $`h=1`$ the two rank tests coincide as required.

## A module isolating the chosen power

Use the chosen splitting to grade $`A=L(Z)`$. Take a module generated by $`U`$ in degree zero, free through degree $`j-1`$, with degree $`j`$ equal to $`Q`$ by the displayed quotient and all higher degrees zero. This is a quotient of the free module by the indicated degree-$`j`$ relations and all higher terms.

Attach a second module
```math
 \operatorname{Hom}_k(A/\mathfrak m^j,k)\otimes Q
```
with action by precomposition with multiplication. Identify its copy of $`Q`$ dual to degree zero with the existing top $`Q`$, taking the quotient of the direct sum by the anti-diagonal copy. Both copies are killed by the radical. Grade the attached part so that the dual of degree $`d`$ lies in degree $`j-d`$. The resulting module has no degrees beyond $`j`$ and no new degree-zero generators. Hence at power $`j`$ only the maps already analyzed contribute, and all greater powers vanish.

Fix $`0<i<j`$ and any subspace dimension. If $`L_i(H)=0`$ both tests are identically zero. Otherwise the attached component dual to degree $`i`$ tensored with $`Q`$ supplies **every** map $`L_i(H)\to Q`$ under the adjoint test, by restriction of linear functionals. It also supplies all of $`Q`$ in the radical test. Thus the combined maps ending at the common top have constant ranks in both tests. Maps ending below the top have constant ranks separately because ordinary truncated multiplication and its dual are equivariant under $`\operatorname{GL}(Z)`$, transitive on subspaces of each fixed dimension. Distinct output degrees separate the contributions, and below the top the two modules are disjoint. Hence all lower-power ranks are constant.

## Assembly and independence of choices

This gives a module with only the chosen radical exception, accompanied by the identical socle exception precisely in the required cases. Taking transposed actions on the dual exchanges the tests and their determinantal ideals. For each pair take one block for each requested side, using just one common block when equality is required. Take their direct sum. For a block diagonal map the generic-rank minors generate the product of the individual generic-rank ideals, by expanding minors and using the block rank bounds. Constant-rank blocks contribute the unit ideal. At most one block contributes to any specified test, so the schemes and unit jumps are exact.

Finally a block constructed for power $`j`$ is annihilated by $`\mathfrak m^{j+1}`$. Its $`j`$-fold products are literally unchanged under any modification of the lifts by elements of $`\mathfrak m^2`$. This equality holds also for universal lifts over the affine space of splittings. For lower powers the ranks are constant for the chosen splitting. The [all-power independence theorem](Extrema.md) implies the same constant ranks at every other splitting. On the reduced product of the Grassmannian with the splitting space, higher minors therefore vanish identically and the needed pivot minors generate the unit ideal. These statements persist under arbitrary base change. This proves uniformity of the asserted schemes.

In particular, at any fixed dimension and power, every proper closed subset is a single radical jump locus and also a single socle jump locus. Allowing the entire Grassmannian as the ambient closed set recovers its Zariski topology.
