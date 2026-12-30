# Recovering the translation subgroup in type two

For a type-two bielliptic surface write
$$
 S=(A\times F)/D,\qquad
 D=A[2]=\langle a,b\rangle,\qquad
 \rho_a(u)=-u,\qquad \rho_b(u)=u+f,
$$
where $A,F$ are elliptic curves, $f\in F[2]$ is nonzero, and $d\in D$ acts by translation by $d$ in the first coordinate and by $\rho_d$ in the second. Write $E=A/D$ and $F'=F/\langle f\rangle$.

**Theorem.** In the birational ordered comparison of [Order two, §2](../SignedTorsionOperations/OrderTwo.md) for surfaces of type two, each individual Hilbert-square letter determines its marked fibre $(F,\langle f\rangle)$ up to isomorphism. Thus the third-power test of [Four squares, §4](Fibre.md) holds also in type two, using marked fibres as colours.

In particular if the group $H$ of [the marked product test](../SignedTorsionOperations/LastCM.md) for one nonempty selected type-two list has finite order prime to three, the input freely generates a normalized pre-lambda subring. The geometric step is to recover a **specific** double cover of $F'$ using integral cohomology.

## 1. The two involutions

Write $K$ for the zero fibre of the Albanese sum $\operatorname{Hilb}^2 S\to E$. The argument of [Four squares, §1](Fibre.md) applies also here. Indeed translations by $A$ act faithfully since $D$ acts faithfully on $F$, the elliptic base map on the translation group for a letter of weight $j$ is $x\mapsto j\bar x$, and the same splitting cover table applies. The translation fields again span all global vector fields. On general Albanese fibres the matched vertical projectors therefore identify individual $K$ factors birationally with the actions of the images of the translation kernels. On a square factor the kernel before taking its image is $\{x:2x\in D\}$. Its subgroup of doubles is $D$ and $D$ acts faithfully on $K$ by inspection on a general pair with distinct bases.

The symmetric model of $K$ is the quotient of $T=A\times F\times F$ by
$$
 c_d(x,u,v)=(x+d,\rho_d(u),\rho_d(v)),\qquad
 s(x,u,v)=(-x,v,u).
$$
This follows by choosing lifts of the two bases to $x,-x$. The ambient translation by $d\in D$ on $K$ is represented by
$$
 \tau_d(x,u,v)=(x+d,u,v).
$$
For $c_ds$ the fixed curves are $2x=d$, $v=\rho_d(u)$. For each $d$ the four choices of $x$ are identified transitively and freely by the $c_{d'}$. Thus downstairs there are four curves isomorphic to $F$. As in [Four squares, §2](Fibre.md) the resolution blows up the fixed curves upstairs and takes the quotient. Each exceptional divisor downstairs is ruled over its curve, with normal degree $-2$ on a ruling. The action of $\tau_e$ on its base is $\rho_e$, by returning the lifted $x$ to its chosen representative.

On rational third cohomology the contribution from $T$ is fixed by all $\tau_d$ since they are translations. The four exceptional contributions are copies of $H^1(F,\mathbb Q)(-1)$ by the blow-up formula and finite group invariants. Thus $\tau_b$ is the unique nonidentity element of this intrinsic square subgroup acting trivially on $H^3(K,\mathbb Q)$. The other two elements induce the same involution modulo $\tau_b$. These descriptions are invariant under the equivariant birational comparisons, by the integral graph argument of [Four squares, §2](Fibre.md).

## 2. Resolving the further quotient

The involution $\tau_b$ acts as simultaneous translation by $(f,f)$ on the two fibre coordinates, modulo $c_b$. Its fixed points on $K$ lie off the exceptional divisors because it acts freely on their bases. In the ordered presentation the new fixed curves are
$$
 2x=d,\qquad v=\rho_d(u)+f .
$$
Indeed fixing a point modulo the group requires a swap, since pure diagonal translation by $(f,f)$ cannot itself fix a point and nonzero $d$ shifts $x$. The old and new curves are disjoint.

First divide by the free simultaneous translation on $T$, replacing $F\times F$ by
$$
 B=(F\times F)/\langle(f,f)\rangle .
$$
On $A\times B$ the remaining actions are $c_d$ and $s$, with the fibre part of $c_d$ now scalar $\varepsilon_d=\pm1$ according to the sign of $\rho_d$. Above each $2x=d$ the fixed locus of $c_ds$ has two components. They are the old and new curves, each isomorphic to $F'$ by the first fibre coordinate modulo $f$. In coordinates the two equations are $v=\varepsilon_d u+\delta$ for $\delta=0,f$, with the designation of the old one depending on $d$. The four lifts of the same $d$ are again identified freely by the $c_{d'}$.

Let $K'$ be the smooth resolution obtained by blowing up all these curves upstairs and taking the quotient. Equivalently it resolves $K/\langle\tau_b\rangle$ along the four new curves. Each stabilizer acts as negation on the two normal coordinates, giving the same normal degree $-2$ as before. The canonical bundle is torsion. For instance the invariant volume on $A\times B$ descends over the free locus and extends without zeros in the local resolution of the transverse double point. In local normal coordinates $u,v$ the blow-up writes $v=ut$, and $du\wedge dv=u\,du\wedge dt$ is half the pullback of $d(u^2)\wedge dt$ in the quotient.

Write $\tau$ for the remaining involution induced by $\tau_a$. As above the minus eigenspace of rational $H^3(K')$ for $\tau$ is precisely the direct sum from the eight exceptional divisors, since $\tau$ acts by inversion on each $F'$ and trivially on ambient cohomology.

The four old summands together are intrinsic. To see this, use the rational map $K\dashrightarrow K'$ given by the further quotient, defined off the new fixed curves. Graph pullback on rational third cohomology kills the four new exceptional summands. The old ones pull back injectively since on each old exceptional base the map is the double cover $F\to F'$ and the map is étale along these divisors. These assertions follow on the open complement of the fixed curves and restriction from $H^3(K)$ there is injective by cohomology with supports. Thus the kernel on the minus space consists exactly of the four new summands and its orthogonal complement there for the cup product is the old sum.

This description is preserved in comparing two presentations. The equivariant birational map on $K$ induces a birational map on $K'$ compatible with the rational quotient maps. Both comparisons are isomorphisms in codimension one by torsion of the canonical bundles. The pullbacks on third cohomology commute in this diagram. Indeed remove the fixed curves and the exceptional sets of the birational identifications from the source and also the inverse images of the omitted target sets. Away from the fixed curves the quotient map is finite étale onto the complement of the new exceptional divisors, so these additional omissions in the source have codimension at least two. On this common open the diagram commutes literally, and restriction on source third cohomology is injective. The graph correspondences for the birational maps identify the integral Hodge structures modulo torsion and their pairings as in [Four squares, §2](Fibre.md).

## 3. The integral lattice of the old summands

Let $W=H^1(F',\mathbb Z)$. Use the four old Gysin maps to identify $W(-1)^4$ with a sublattice $L_0$ carrying the orthogonal sum of $-2$ times the elliptic alternating forms. Write $L$ for its rational span intersected with integral third cohomology modulo torsion. The pairing gives
$$
 L_0\subseteq L\subseteq \tfrac12 L_0.
$$
Let $\eta\in W/2W$ be the nonzero character defining $F\to F'$. We prove
$$
 L/L_0=\langle(\eta,\eta,\eta,\eta)\rangle
   \quad\text{inside }(\tfrac12 L_0)/L_0=(W/2W)^4 .
 \tag{1}
$$

Remove all eight exceptional divisors from $K'$ and denote the complement by $U$. A rational combination of the old Gysin classes is integral modulo torsion exactly when its image in $H^3(K',\mathbb Q/\mathbb Z)$ is zero, by the coefficient sequence. By the localization sequence and the Thom isomorphism this means that its coefficients modulo integers on the old curves, extended by zero on the new curves, occur as the residues of an element of
$$
 H^2(U,\mathbb Q/\mathbb Z)\longrightarrow
 \bigoplus_{\text{eight curves}} H^1(F',\mathbb Q/\mathbb Z).
$$
Here $H^1$ of each ruled exceptional divisor is that of the base. The residue on a loop is evaluated by sweeping a small normal meridian around the loop, which is the circle-bundle description of the boundary map.

Write $\Lambda$ for the lattice of $F$ and choose a basis $e,g$ with $f=e/2\bmod\Lambda$. Put
$$
 D_+=(e/2,e/2),\qquad D_-=(e/2,-e/2),\qquad
 M=\Lambda^2+\mathbb Z D_+ .
$$
Here $\Lambda^2$ denotes the direct sum of the two lattices. The lattice $M$ of $B$ has basis $D_+,D_-,(g,0),(0,g)$. The lattice of $F'$ is $\Lambda'=\mathbb Z(e/2)+\mathbb Z g$. Thus $\eta$ vanishes on $\Lambda$ and detects $e/2$.

The universal cover of $U$ is the universal vector space of $A\times B$ with the inverse images of the fixed curves removed. This is the complement of a locally finite system of complex affine lines in complex dimension three, hence is simply connected with zero second homotopy group by general position for discs of dimensions two and three. Its deck group is
$$
 \Gamma=M\rtimes(\Lambda_E\rtimes\langle r\rangle).
$$
Here $\Lambda_E$ is the lattice of $E$ containing the lattice of $A$ with quotient $D$. Its element $\lambda$ translates the first vector coordinate by $\lambda$ and acts on the two fibre coordinates by the scalar $\varepsilon_{\bar\lambda}$. The involution $r$ negates the first coordinate and swaps the other two. This follows by lifting the explicit actions on $A\times B$. Thus $H^2(U,\mathbb Q/\mathbb Z)$ identifies with group cohomology in degree two, since one may build a classifying space by attaching cells of dimension at least four.

View a class there as a central extension of $\Gamma$ by $\mathbb Q/\mathbb Z$. On commuting loops the value on their torus is the commutator of their lifts. In cocycle coordinates the two triangles of the torus give $c(u,v)-c(v,u)$, exactly the central term obtained by comparing the two orders of multiplication in the extension.

For a lift of $d$ choose $\lambda\in\Lambda_E$ over $d$ and put $\gamma=\lambda r$ in the displayed semidirect product. The two components over $x=\lambda/2$ in the first coordinate have meridians represented, in either order, by
$$
 \gamma,\qquad D_{-\varepsilon_d}\gamma .
$$
Indeed the first fixes the vector diagonal of sign $\varepsilon_d$ and adding the opposite half-vector gives a parallel fixed line with $v-\varepsilon_d u=f$ modulo $\Lambda$. The corresponding normal meridian goes once around the exceptional divisor and lifts to half a turn in the two normal coordinates, inducing that stabilizer. The base loop $t\in\Lambda'$ is represented on either line by the translation
$$
 h_t=(t,\varepsilon_d t)\in M .
$$
These translations commute with the indicated meridians. One may take a constant normal direction along the lifted line because the base loops have identity linear part. This identifies the residue evaluations with precisely the above commuting pairs.

For $t\in\Lambda$ write $h_t=UV$ with $U=(t,0)$ and $V=(0,\varepsilon_d t)$ in multiplicative notation. Each meridian interchanges $U,V$ by conjugation, and its square is the identity. In a central extension it therefore interchanges their lifts with inverse central corrections, because the square of the lifted meridian is central. Its commutator with a lift of $UV$ is consequently the commutator of the lifts of $V,U$. In particular the two meridians give identical residues on $\Lambda$. If the new residues vanish, each old residue factors through $\Lambda'/\Lambda$.

For $t=e/2$ we have $h_t=D_{\varepsilon_d}$. The difference of the two residues on this loop is the commutator of lifts of $D_{-\varepsilon_d}$ and $D_{\varepsilon_d}$ by the commutator identity, since the values are central. Up to sign this is independent of $d$. With the new residues zero the old values have order dividing two, so the sign is immaterial. This proves the upper inclusion in (1).

For the reverse inclusion take the two homomorphisms $u_+,u_-:\Gamma\to\mathbb F_2$ given by the parities of the $D_+,D_-$ coordinates of its $M$ part. They are homomorphisms since the scalar and swap actions preserve those parities separately. Write $v$ for the parity of $r$. The following bilinear expression in characters is a two-cocycle with values in $\mathbb Q/\mathbb Z$, using the inclusion of $\mathbb F_2$ as the elements killed by two.
$$
 c(\alpha,\beta)=\tfrac12\big(
 u_+(\alpha)u_-(\beta)+
 v(\alpha)(u_+(\beta)+u_-(\beta))\big).
$$
Its residues vanish on $t\in\Lambda$. On $t=e/2$ the first meridian $\gamma$ gives $1/2$ and the second gives zero. We must account for the fact that the old curve may be the second rather than the first. Let $w: \Gamma\to\mathbb F_2$ record the coefficient of $b$ in $\bar\lambda\in D$ for the $\Lambda_E$ component of a group element. This is a homomorphism because negation acts trivially modulo the lattice of $A$. The displacement in $\rho_d$ is $w(\gamma)f$. Add to the cocycle the term
$$
 \tfrac12 w(\alpha)(u_+(\beta)+u_-(\beta)).
$$
It interchanges the two residue values exactly where this displacement is nonzero. The resulting class has zero residues on every new curve and residue $\eta/2$ on every old curve, interpreting $\eta/2$ as the character with values zero and $1/2$. This proves (1).

## 4. Reading the marked curve

Compare two ordered presentations and denote the corresponding data on the second side by hats. The intrinsic Hodge isometry $L\to\widehat L$ has rational block entries $M_{ij}:W_\mathbb Q\to\widehat W_\mathbb Q$ after removing the Tate twist. Every $2M_{ij}$ is integral by (1), and in a fixed column their reductions modulo two are identical maps with image in the line spanned by $\widehat\eta$. Their determinants sum to four by the pairing identity. Every nonzero integral entry has positive determinant, the degree of the associated elliptic isogeny.

If the common reduction in a column is nonzero, all four doubled entries have nonzero reduction of rank one. They therefore have positive even determinants, impossible since the sum would be at least eight. Hence the original entries are integral. Their determinants sum to one in each column, so exactly one is nonzero and gives an isomorphism. Invertibility gives a permutation of the four factors. By (1) each corresponding isomorphism carries $\eta$ to $\widehat\eta$. The isomorphism of elliptic curves therefore identifies their connected double covers and their deck translations. This recovers $(F,\langle f\rangle)$ as claimed.

With this weight-two colour available, [Four squares, §4](Fibre.md) applies verbatim with $F$ replaced by the marked fibre. Both the bare and the weight-two variables now have the same indexing by isomorphism classes of marked fibres. This proves the stated third-power test. It leaves open character supports for which the earlier tests and this third-power test all vanish.
