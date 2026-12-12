# Hilbert's tenth problem over subrings of continuous functions in two complex variables

## Abstract

We give an integral version of the elliptic-curve construction for undecidability in two complex variables. There is a computable family of finite systems over $\mathbb Z[z_1,z_2]$ for which every yes instance has a solution by integer-coefficient polynomials and every no instance has no continuous complex-valued solution on $\mathbb C^2$. This proves undecidability for every intermediate ring, including subrings of entire functions that contain the coordinate functions but need not contain $\mathbb Q$. We also prove a local version.

## 1. Statement and prior work

We use rings with identity and homomorphisms preserving the identity. Write $C(T,\mathbb C)$ for the ring of continuous complex-valued functions on a space $T$. Hilbert's tenth problem with named elements asks whether a finite system of polynomial equations with integer coefficients and those elements as constants has a simultaneous solution in the given ring.

**Theorem 1.** There is a computable transformation from integer polynomial equations $G$ to finite systems $S_G$ over $\mathbb Z[z_1,z_2]$ such that the following are equivalent.

1. $G$ has a solution over $\mathbb Z$.
2. $S_G$ has a solution over $\mathbb Z[z_1,z_2]$.
3. $S_G$ has a solution over $C(\mathbb C^2,\mathbb C)$, with $z_1,z_2$ the coordinates.

Consequently one and the same transformation proves undecidability for all rings
$$
 \mathbb Z[z_1,z_2]\subseteq R\subseteq C(\mathbb C^2,\mathbb C).
$$

**Theorem 2.** Let $R$ be a commutative ring with $g_1,g_2\in R$ and let $\chi:R\to C(T,\mathbb C)$ be a homomorphism. Suppose the map $\gamma=(\chi(g_1),\chi(g_2))$ admits a continuous section on some nonempty open subset of $\mathbb C^2$. Then Hilbert's tenth problem for $R$ with $g_1,g_2$ named is undecidable. A reduction can be chosen once a rational complex ball inside that open set is fixed.

**Corollary.** For every unital subring of the entire functions on $\mathbb C^2$ containing the coordinates, even solvability of a single equation over $\mathbb Z[z_1,z_2]$ is undecidable.

Indeed two equations $F=G=0$ can be replaced by $F^2-z_1G^2=0$. If the two specialized entire functions were nonzero, their finite orders in $z_1$ along $z_1=0$ would give an even order on the left of $F^2=z_1G^2$ and an odd order on the right. These orders can be computed from the first nonzero coefficient in the $z_1$-series with entire coefficients in $z_2$. If either function vanishes identically, so does the other. Iterating gives one equation.

In particular this answers the subring part of [Question 7.28 in *The decidability frontier of Diophantine problems*](https://hexagonmath.org/pdf/2612.00860v1#page=108). The [preprint contributed by David Ganz](https://hexagonmath.org/2612.00860v1) identifies its text as primarily AI-generated. Its §7.2 develops the elliptic cone, the quadratic construction on a product of elliptic curves, and the obstruction from the cup product. Its Theorem 7.13 assumes a $\mathbb Q$-algebra. Those geometric ideas are central here. We reproduce the arguments needed for the new integral setting.

Clearing denominators of equations over a number field does not ensure integral polynomial solutions. We instead use a smooth cubic over an entire ring of integers, choose boundary divisors meeting the two coordinate curves only at their common origin, and apply an arithmetic finite-morphism theorem. Prescribing only the projective values on the two punctured curves avoids a normalization of scalars. Finite module presentations then give the required integral polynomial equations and integral witnesses.

## 2. Encoding the given integer equation

Introduce integer variables for the intermediate additions, subtractions and products evaluating $G$, and for the constant $1$. Include a final linear test for zero. Use two distinct extra coordinates indexed $0,0'$ with prescribed values $1$. Each gate becomes a homogeneous quadratic equation with no square term. For example $x_\ell=x_i x_k$ becomes $x_\ell x_0-x_ix_k=0$. Duplicate an operand in a square, imposing equality of the duplicate and original by multiplying their difference by $x_0$. A constant-one gate is $(x_\ell-x_{0'})x_0=0$. We thus have quadratic forms $Q_j$ in $m\ge2$ variables, with
$$
 G\text{ soluble in integers}
 \iff
 \exists n\in\mathbb Z^m\quad n_0=n_{0'}=1,\quad Q_j(n)=0\ \text{for all }j.
 \tag{1}
$$
For each $Q_j$ replace a monomial $x_p x_q$, $p\ne q$, by $S_{pq}$ to obtain a linear function $L_j$ on symmetric matrices. Define
$$
 \Lambda=\{S\in\operatorname{Sym}_m(\mathbb Z):L_j(S)=0\text{ for every }j\}.
$$
In particular every diagonal matrix belongs to $\Lambda$, and $nn^{\mathsf t}\in\Lambda$ exactly when all the quadratic tests hold.

## 3. Integral line bundles for quadratic forms

Fix $u=\sqrt[3]{28}$, $K=\mathbb Q(u,i)\subset\mathbb C$ and the ring of integers $\mathcal O$ of $K$. The imaginary unit will only be needed for Theorem 2. Write $S=\operatorname{Spec}\mathcal O$. Over $S$ take the Weierstrass cubic
$$
 E \colon\quad Y^2 Z+uXYZ+YZ^2=X^3,\qquad O=[0:1:0].
$$
Its discriminant is $u^3-27=1$ by the Weierstrass formula with $a_1=u$, $a_3=1$ and other coefficients zero. It is therefore an elliptic scheme over all of $S$. Write $M=\mathcal O_E(1)$. The hyperplane $Z=0$ cuts out $3O$, so $M$ is symmetric, of degree three, and trivialized at $O$ by $Y$.

Let $B=E^m$ over $S$. For a vector $n\in\mathbb Z^m$, let $\phi_n:B\to E$ be the sum of $n_p$ times the projection $\mathrm{pr}_p$ in the elliptic group law. We use a homomorphism
$$
 \mathcal L \colon\operatorname{Sym}_m(\mathbb Z)\longrightarrow\operatorname{Pic}(B)
$$
sending $E_{pp}$ to $\mathrm{pr}_p^*M$ and $E_{pq}+E_{qp}$ for $p<q$ to
$$
 (\mathrm{pr}_p+\mathrm{pr}_q)^*M
 \otimes(\mathrm{pr}_p^*M)^{-1}\otimes(\mathrm{pr}_q^*M)^{-1}.
$$
Here $E_{pq}$ denotes the elementary matrix. Each of these bundles is trivialized along the zero section.

**Lemma 3.** Over the whole base $S$ we have
$$
 \mathcal L(nn^{\mathsf t})\simeq\phi_n^*M.                    \tag{2}
$$
On the $p$-th coordinate axis $\mathcal L(H)$ restricts to $M^{H_{pp}}$.

**Proof.** On the generic fibre write $q(n)=\phi_n^*M$ in additive notation for the Picard group. The [theorem of the cube](https://jmilne.org/math/CourseNotes/AV.pdf#page=27) implies that $q(v+w)-q(v)-q(w)$ is biadditive. Since $q(-v)=q(v)$ and $q(0)=0$, its diagonal value is $2q(v)$ and $q(av)=a^2q(v)$ by induction. Expanding in the coordinate basis gives (2) on the generic fibre.

The quotient of the two bundles on $B$ has a rational section trivializing it on the entire generic fibre. Its divisor is vertical. The scheme $B$ is regular and its fibres over the closed points of $S$ are integral and reduced, so every vertical prime divisor is a full fibre with multiplicity one in the pullback of its base point. The quotient is thus pulled back from $S$ and its restriction to the zero section is trivial. This proves (2) integrally. The restriction assertion follows directly from the generators and the trivialization of $M$ at $O$. $\square$

## 4. A surface with prescribed boundary over the integers

Let $N\subset B$ be the union of the two coordinate axes indexed $0,0'$, with scheme-theoretic intersection the zero section. We first construct a projective integral surface over $K$ inside $B_K$ containing $N_K$, and take its closure $\Sigma$ in $B$.

For $m=2$ use $B$ itself. Otherwise cut successively by $m-2$ sufficiently ample hypersurfaces through $N_K$ so that the resulting surface is smooth and geometrically connected. Here are details of the choice. Twist the ideal sheaf of $N_K$ by a sufficiently large very ample power so it is generated by global sections. On a smooth intermediate variety of dimension $k\ge3$ containing $N_K$, the linear system is base point free away from $N_K$, where Bertini gives smoothness for a general member. At a fixed point of $N_K$ the differentials span the annihilator of its tangent space in the cotangent space of the intermediate variety. This follows by generating the ideal before passing to the cotangent space. Singularity thus imposes $k-1$ independent linear conditions at a smooth point of the curve and $k-2$ at its unique node. The smooth points vary in dimension one and the node is fixed. Hence the singular members along the curve lie in a proper closed subset. Connectedness follows from the connectedness theorem for ample divisors, also after extension to $\overline K$. We can take the cuts over $K$ since the field is infinite.

The schematic closure $\Sigma$ contains $N$ by flatness of $N$ over $S$. It is integral and flat over $S$, as its local rings are torsion-free over the local Dedekind base. Its closed fibres have dimension two by flat projectivity, and all but finitely many are geometrically integral by openness of geometric integrality near the generic point. On complex points weak Lefschetz applied to the successive smooth cuts gives
$$
 H^1(B(\mathbb C),\mathbb Z)\ \simeq\ H^1(\Sigma(\mathbb C),\mathbb Z),
 \qquad
 H^2(B(\mathbb C),\mathbb Q)\ \hookrightarrow\ H^2(\Sigma(\mathbb C),\mathbb Q).
 \tag{3}
$$
In this notation complex points always use the chosen embedding $K\subset\mathbb C$.

**Lemma 4.** There is an integral basis $h_1,\ldots,h_r$ of $\Lambda$ and sections $s_j$ of $\mathcal L(h_j)|_\Sigma$ with the following properties.

* Each line bundle is relatively ample, and the divisor $D_j=(s_j=0)$ has a geometrically integral curve as generic fibre.
* The support of $D_j\cap N$ is exactly the zero section.
* The divisor $D=\sum_jD_j$ has fibre dimension at most one at every prime of $\mathcal O$.

**Proof.** From each two-dimensional irreducible component of each exceptional closed fibre of $\Sigma$ choose a closed point off $N$. This is a finite set $P$, taken with its reduced structure. We will prescribe nonzero values there.

The identity matrix $I$ is primitive in $\Lambda$, so extend it to a basis $I,e_2,\ldots,e_r$. We have $r\ge m\ge2$. The bundle $\mathcal L(I)$ is relatively ample by the product embedding. First take $h=aI+e_2$ for sufficiently large positive $a$. Then use the basis
$$
 h,\qquad I+b h,\qquad e_j+b h\quad(3\le j\le r)
$$
for sufficiently large positive $b$. These are unimodular basis changes. By relative Serre vanishing and ampleness, first for high powers of $\mathcal L(I)$ and then for high powers of $\mathcal L(h)$, each resulting $H$ has the following properties. Its entries $H_{00},H_{0'0'}$ are positive, $\mathcal L(H)|_\Sigma$ is relatively ample, and sections on $N\sqcup P$ extend over $\Sigma$. For the extension use the ideal of $N\sqcup P$ and affineness of $S$. We may also assume that over the generic fibre sections vanishing on $N_K$ have no base points off $N_K$ and give a map with two-dimensional image. Indeed their sheaf after subtracting one fixed very ample twist can be made globally generated, so products with that twist separate points on a nonempty open set.

On the two axes prescribe $Z^{H_{00}}$ and $Z^{H_{0'0'}}$ under the identifications in Lemma 3. These sections glue on $N$ because both vanish on the common section $O$. Their vanishing has support precisely $O$ in every fibre. Prescribe any nonzero values on $P$ and extend the resulting section. On the generic fibre vary it by the sections vanishing on $N_K$. The projective linear system spanned by the extension and these varying sections has base locus supported at the node and image of dimension two. Bertini's irreducibility theorem in characteristic zero gives a geometrically integral general member. More explicitly, the system has no fixed curve and is not composed with a pencil, and Bertini smoothness away from the base locus gives generic reducedness. A Cartier divisor on the smooth surface has no embedded points. Restricting to coefficient one for the prescribed extension amounts to taking the affine chart of this linear system. The integral sections vanishing on $N\sqcup P$ span their generic-fibre space after tensoring with $K$, by localization, and form a Zariski dense subset there. Thus this choice can be made over $\mathcal O$ with the prescribed restrictions.

No two-dimensional component of an exceptional fibre lies in the divisor, by the values on $P$. On each other closed fibre the restriction to either axis away from $O$ ensures the section is not identically zero on the integral fibre. This proves the required fibre bound for each $D_j$ and for their union. $\square$

Write $W=\Sigma\setminus D$ and $A=W\cap N$. Thus $A$ is the disjoint union of two copies of $E\setminus O$ over $S$. Both carry the ordinary affine coordinate functions $x=X/Z,y=Y/Z$, together giving a prescribed map $f:A\to E$.

**Lemma 5.** There is a finite morphism $\pi:W\to\mathbb A^2_{\mathcal O}$. In particular $W$ is affine and its ring $B_W$ is finite as a module over $\mathbb Z[t_1,t_2]$, where $t_i$ act through $\pi$.

**Proof.** Apply the [coordinate hyperplane property of Chinburg, Moret-Bailly, Pappas and Taylor, Definition 1.1 and Theorem 1.2](https://arxiv.org/pdf/1201.0678#page=1) to the projective scheme $\Sigma$ over the ring of integers $\mathcal O$. Use $d=2$, the relatively ample bundle $\bigotimes_j\mathcal L(h_j)|_\Sigma$, and its single prescribed section $\prod_j s_j$. Lemma 4 supplies the bound $d-1$ on the fibre dimension of the zero locus. The theorem supplies a finite morphism to $\mathbb P^2_{\mathcal O}$ with the given support as preimage of one coordinate hyperplane. Restriction to the complementary chart proves the first assertion. The module assertion uses finiteness of $\mathcal O$ over $\mathbb Z$. $\square$

## 5. The obstruction on complex points

A lift of a map to $E(\mathbb C)$ means a continuous choice of its homogeneous coordinates in $\mathbb C^3\setminus\{0\}$. We use integral cohomology unless coefficients are indicated otherwise. For brevity we omit $(\mathbb C)$ in the topological argument.

**Lemma 6.** Suppose a continuous map $\psi:W\to E$ has a lift, and $\psi|_A=f$ or is homotopic to $f$. Then (1) has a solution.

**Proof.** Fix a symplectic basis $\alpha,\beta$ for $H^1(E,\mathbb Z)$ with $\omega=\alpha\smile\beta$ the positive generator of $H^2(E,\mathbb Z)$. In particular $c_1(M)=3\omega$. Put $a=\psi^*\alpha$ and $b=\psi^*\beta$. The lift trivializes the pullback of the tautological bundle $M^{-1}$, so $3a\smile b=0$.

For a symmetric rational matrix $H$, write $[H]$ for the rational linear extension of $\frac13 c_1(\mathcal L(H))$ on $B$. Lemma 3 gives $[nn^{\mathsf t}]=\phi_n^*\omega$. On homology cycles $c,c'$ in distinct factors $p,q$, written as columns in the dual cycle basis, the mixed component of $[H]$ is
$$
 H_{pq}c^{\mathsf t}Jc',\qquad
 J=\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
$$
On a single factor the restriction is $H_{pp}\omega$. These formulas follow first for $nn^{\mathsf t}$ from addition on $E$, then by linearity since such matrices span the symmetric matrices. Thus $H\mapsto[H]$ is injective.

By (3) the classes of the $D_j$ on $\Sigma$, which are $3[h_j]|_\Sigma$, are independent over $\mathbb Q$. In particular the geometrically integral divisors yield distinct complex curves. Duality for the closed union $D$ in the oriented compact real four-manifold $\Sigma$ gives
$$
 H^k(\Sigma,W;\mathbb Z)\simeq H_{4-k}(D;\mathbb Z).
$$
This applies to the possibly singular union by triangulability of complex algebraic sets. Its third homology is zero and its second homology is freely generated by the fundamental classes of the irreducible components, as is also seen by normalizing the curves and identifying finitely many points. The map from relative to absolute second cohomology sends these generators to the divisor classes and is injective by their rational independence. The exact sequence and (3) now give
$$
 H^1(B;\mathbb Z)\simeq H^1(W;\mathbb Z),\qquad
 \ker\big(H^2(B;\mathbb Q)\to H^2(W;\mathbb Q)\big)
   =\{[H]:H\in\Lambda\otimes\mathbb Q\}.
$$

Let $\tilde a,\tilde b$ be the unique integral classes on $B$ lifting $a,b$. We have $\tilde a\smile\tilde b=[H]$ for some $H\in\Lambda\otimes\mathbb Q$. For each $p$ let $M_p$ be the integer matrix on cycles sending $c$ in the $p$-th factor to $(\tilde a(c),\tilde b(c))^{\mathsf t}$. On the two punctured axes the map is homotopic to the identity inclusion into $E$. Removing a point from $E$ preserves its first cohomology, so $M_0=M_{0'}=I_2$. The mixed component of $\tilde a\smile\tilde b$ on factors $0,q$ is $c^{\mathsf t}M_0^{\mathsf t}JM_qc'$. It follows that
$$
 JM_q=H_{0q}J\qquad(q\ne0).
$$
Hence $M_q=n_q I_2$ with $n_q=H_{0q}\in\mathbb Z$ for $q\ne0$, and $n_{0'}=1$. Set $n_0=1$. We obtain $\tilde a=\phi_n^*\alpha$, $\tilde b=\phi_n^*\beta$, so $[nn^{\mathsf t}]=[H]$. Injectivity gives $nn^{\mathsf t}=H$, proving (1). $\square$

## 6. Integral solutions and descent to the two coordinate variables

Let $\mathfrak a=(\ell_1,\ldots,\ell_s)$ be the ideal of $A$ in $B_W$. Choose lifts $\tilde x,\tilde y\in B_W$ of its affine coordinate functions. Consider equations over $B_W$ in $X,Y,Z,U,V,L$ and the coefficients expressing the two ideal memberships
$$
 \begin{aligned}
 Y^2 Z+uXYZ+YZ^2&=X^3,\\
 UX+VY+LZ&=1,\\
 X-\tilde x Z&\in\mathfrak a,\qquad Y-\tilde y Z\in\mathfrak a .
 \end{aligned}                                                    \tag{4}
$$
Explicitly each membership is an equality to $\sum_j\ell_j P_j$ with its own list of new unknowns.

If (1) has a solution $n$, then on $W$ the bundle $\phi_n^*M$ is trivial. Indeed, write $nn^{\mathsf t}=\sum_j k_jh_j$ with $k_j\in\mathbb Z$. By (2) the required bundle is the product of the powers $\mathcal L(h_j)^{k_j}$, trivialized on $W$ by the nowhere vanishing $s_j$ and their inverses. Thus the three projective coordinates pulled back along $\phi_n$ are regular functions on $W$ generating the unit ideal, since they generate the line bundle at every point. They satisfy the cubic. On both axes $\phi_n$ is the identity, giving the last two conditions in (4). This gives a solution of (4) over $B_W$, including the unit-ideal coefficients and the ideal-membership coefficients. This entire step takes place over $\mathcal O$.

Conversely, any solution of (4) by continuous functions on $W(\mathbb C)$ with its coefficients evaluated pointwise yields a lift as in Lemma 6. The unit equation rules out a zero triple, and on $A$ the last two equations force $Z\ne0$ and the specified projective value. Thus (1) follows.

We record the module descent explicitly, since a free basis over the integer polynomial ring is unnecessary. Put $P=\mathbb Z[t_1,t_2]$. Choose a finite presentation
$$
 P^c\xrightarrow{J}P^b\xrightarrow{e}B_W\longrightarrow0
$$
as $P$-modules, possible by Lemma 5 and Noetherianity. Represent constants of (4) and products of pairs of generators $e_i=e(\mathbf e_i)$ by coefficient vectors in $P^b$. Replace every unknown in (4) by $\sum_i e_i v_i$ with new unknowns $v_i$. Expand using these products. For each resulting equation with coefficient vector $F(v)$ impose
$$
 F(v)=Jw
$$
with a fresh column $w$. This is a finite system over $P$. Every solution of (4) in $B_W$ gives a solution in $P$, by choosing representatives for its entries and using exactness of the presentation.

Now rename $t_1,t_2$ as $z_1,z_2$. Given a continuous solution of the resulting equations on $\mathbb C^2$, evaluate its entries at $\pi(q)$ for each $q\in W(\mathbb C)$ and reconstruct each original unknown by $\sum_i e_i(q)v_i(\pi(q))$. Products evaluate correctly and every column of $J$ becomes a relation among the $e_i(q)$. Hence (4) holds continuously on $W(\mathbb C)$. No flatness of this change of coefficients is needed. By Lemma 6 this proves the reverse implication of Theorem 1.

## 7. Effectivity of the construction

Only a terminating search is needed. No uniform numerical estimate on the ample powers or on the size of a finite projection is required. We give details to separate this issue from the existence of solutions to (1).

The field $K$, its ring of integers, the cubic, the addition morphism, and the line bundles in Lemma 3 are fixed or obtained by explicit algebraic operations. The group law can be handled by a finite affine cover of $E\times_S E$ with rational formulas regular on its members. Even a search for this cover suffices, since one can test coverage, agreement on overlaps, the cubic identity and agreement with the chord law on a dense open set. Regular morphisms into the separated scheme $E$ agreeing on that open set agree everywhere on this integral source. The lattice $\Lambda$ and changes of integral basis are computable by integer linear algebra.

Enumerate the complete intersections over $K$ in §4. Containment of the two axes, expected dimensions and smoothness of successive cuts are checkable by polynomial ideal calculations and the Jacobian criterion over the algebraic closure. Geometric connectedness follows from the ample cuts. Take the schematic closure by contracting the generic ideal on the projective charts. Contraction can be done by clearing denominators of a monic Gröbner basis over $K$ and saturating by a common nonzero integer clearing the coefficients and leading-term reductions. After this integer is inverted, division by the monic basis computes the contraction there. Saturation gives contraction to the original ring. Polynomial ideal operations over $\mathcal O$ can equally be performed over $\mathbb Z$ with a fixed finite presentation for $\mathcal O$.

Enumerate integral bases of $\Lambda$ and sections of the corresponding bundles on $\Sigma$, represented by local polynomials on finite affine trivializations. Check that the zero support on $N$ is exactly the origin section, and check geometric integrality and dimension one for the generic divisors by absolute decomposition over the number field. It is enough to search simultaneously for a finite map of the form in Lemma 5. Indeed, by the power-of-the-bundle assertion following [Theorem 1.2 of Chinburg et al.](https://arxiv.org/pdf/1201.0678#page=2), or by its proof, one may use three sections of a common positive power of the ample boundary bundle, with no common zero and first zero support $D$. Alternatively, the search may directly enumerate maps on affine charts of $W$ together with a finite algebra presentation as below. Lemmas 4 and 5 guarantee existence. The search need not decide the relative ampleness of arbitrary candidates if it certifies the required conclusion directly.

For precision, one such certificate consists of an affine algebra of finite presentation over $\mathcal O[t_1,t_2]$, monic equations over $\mathcal O[t_1,t_2]$ satisfied by its algebra generators, and mutually inverse morphisms of its spectrum and $\Sigma\setminus D$ given on finite affine refinements. These data can be enumerated. Verification on charts uses ideal membership for identities, and testing generation of the unit ideal for covering and emptiness. The maps and inverses exist with finite such descriptions by Lemma 5. Conditions on supports are likewise checked by emptiness of constructible differences. The proofs after Lemma 5 require only this certificate, the integral sections, their stated axis restrictions up to support, and the checked generic properties. In particular a failing candidate cannot obstruct the search by an unverified assumption on a special fibre.

The monic equations bound the necessary module generators by the reduced monomials and an integral basis of $\mathcal O$. One can compute the module relations by first quotienting by the separate monic equations in the algebra generators, giving a finite free module over $\mathcal O[t_1,t_2]$. Multiply each remaining defining relation by every basis monomial to generate its ideal as a module. Restrict scalars using the integral basis to obtain the presentation over $P$. The ideal of the closed axes and the lifts of their coordinates can be computed on these same charts, or enumerated with identities proving generation and restriction. All finite searches can be interleaved. None calls for knowing a solution of (1).

This proves computability in Theorem 1. The implication from polynomial to continuous solutions holds by inclusion. The remaining assertions of that theorem follow from the negative solution of Hilbert's tenth problem over $\mathbb Z$ by Davis, Putnam, Robinson and Matiyasevich.

## 8. A local section suffices

To prove Theorem 2 choose a ball of radius $r>0$ rational with centre $c\in\mathbb Q(i)^2$ inside the domain of a section $\sigma$ of $\gamma$. On $W(\mathbb C)$ the real function $\rho=\|\pi\|^2$ is proper and semialgebraic, since $\pi$ is finite. For a computable $L_0>0$, inclusion of
$$
 (W_L,A_L)=(\{\rho\le L^2\},A(\mathbb C)\cap\{\rho\le L^2\})
   \ \longrightarrow\ (W(\mathbb C),A(\mathbb C))
$$
is a homotopy equivalence of pairs for every $L>L_0$. In fact semialgebraic triviality for $\rho$ compatible with $A$ gives a product over an unbounded terminal interval, and the tail can be retracted to any slice there. A bound can be found by enumerating real algebraic semialgebraic descriptions of such a trivialization and its inverse and checking the identities and continuity by real quantifier elimination. The data are over real algebraic numbers. If a description exists with real constants, its finite formula with those constants treated as parameters has a realization over the real algebraic numbers by the elementary equivalence with parameters of these real closed fields.

Take a positive integer $M$ with $Mc\in\mathbb Z[i]^2$ and $Mr>L>L_0$ for a chosen rational $L$. Before the module descent, replace the algebra $B_W$ by
$$
 B'= B_W\otimes_{\mathcal O[t_1,t_2]}\mathcal O[z_1,z_2],
 \qquad t_j\longmapsto Mz_j-Mc_j .
$$
This algebra is finite over $\mathbb Z[z_1,z_2]$. The coefficients $Mc_j$ belong to the auxiliary ring of integers. The module descent removes them as named coefficients, just as it removes $u$. The presentation can be computed by tensoring a finite presentation over $\mathcal O[t_1,t_2]$ and restricting scalars. Right exactness suffices.

A solution of (1) still yields a solution in $\mathbb Z[z_1,z_2]$, hence in $R$ on substituting $g_1,g_2$ for the coordinates. Conversely, given a solution in the ring, apply $\chi$ and then evaluate at
$$
 \sigma\big(c+\pi(q)/M\big),\qquad q\in W_L .
$$
The argument belongs to the chosen ball. The specialized values of $z_j$ are $c_j+\pi_j(q)/M$, so $Mz_j-Mc_j=\pi_j(q)$. Consequently evaluation on $B'$ is compatible with every defining relation and the recovery in §6 gives a continuous lift on $W_L$ with the prescribed projective values on $A_L$. Composing with a homotopy inverse of pairs gives a lift on $W(\mathbb C)$ whose projective restriction to $A(\mathbb C)$ is homotopic to $f$. Lemma 6 gives (1), proving Theorem 2.

The reduction uses only the fixed ball and the input equation. The section itself need not be computable. The conclusion is for systems with two named elements admitting a local section as stated. The argument does not decide Hilbert's tenth problem for the one-variable rational function field $\mathbb C(t)$ with $t$ named.
