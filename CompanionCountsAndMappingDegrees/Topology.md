# A universal aspherical target for mapping degrees in dimension seven

**Theorem.** There are a smooth closed connected oriented aspherical seven-manifold $N$ and constants $r,D,l$ with the following property. Every computably enumerable set $S\subseteq\mathbb Z$ containing zero is the set of degrees of maps $X\to N$ for a smooth closed connected oriented seven-manifold $X$ such that

* $\pi_1 X$ is an at most $l$-generated subdirect product of $r$ copies of $\Gamma=\pi_1 N$,
* both groups are residually torsion-free nilpotent, embed in $\mathrm{GL}_D(\mathbb Z)$ and have finite classifying spaces,
* every degree in $S$ occurs by a map surjective on fundamental groups, and every nonzero degree map is surjective on fundamental groups.

Here a subdirect product means a subgroup projecting onto each factor. Only the target is asserted to be aspherical. Necessity of the conditions on $S$ follows from constant maps and enumeration of simplicial maps on subdivisions.

Section 8 gives a cyclic tower in which the possible degree sets depend exactly on divisibility of the covering degree by three. The underlying orientation problem is that on pairs, a single shear leaves a sign ambiguity. We use a different source of rigidity. Two monodromies include conjugations by **fractional powers** of lattice generators. Their effects on the center modulo three determine the missing sign. Over a finite cover we can remove both conjugations by changing lifts, so the rational homology construction still works.

## 1. The bundles

Use $[x,y]=xyx^{-1}y^{-1}$ and $i=1,2$. Define a two-step lattice $H$ with first block $Y$, second block $X_i$ and central letters $c_i$. Its only nontrivial basic commutators are $[Y,X_i]=c_i^3$. Define another lattice $F$ with first block $U,V$, second block $A_i,B_i$ and central letters $C_i,R_i,S_i$. Its only nontrivial basic commutators are

$$
[U,B_i]=C_i^3,\qquad [U,A_i]=R_i^3,\qquad
[V,B_i]=R_i^{-3},\qquad [V,A_i]=S_i^3.
$$

For both groups use coordinates in the three indicated blocks, multiplying by addition with the displayed bilinear commutator term from the left first block and right second block added to the center. Collecting letters proves these are the indicated presentations with independent central letters. Real coordinates give contractible nilpotent Lie groups, with compact left lattice quotients $L_H,L_F$. Use the corresponding Lie algebra basis and unit coordinate volume.

Write $(u,b_i,d_i)$ for $(Y,X_i,c_i)$ or $(U,B_i,C_i)$. Let $T$ fix the first block and act on every indexed pair by $T e_1=e_1$, $T e_2=e_2+3e_1$. It preserves the product law. Use the automorphisms

$$
Q=\operatorname{Ad}(b_1^{1/3})T,\qquad
P=\operatorname{Ad}(u^{1/3})
$$

in the real groups. They preserve the lattices since all brackets are divisible by three. They commute since $T$ fixes $u,b_1$ and the groups are two-step. In particular $Q(u)=ud_1^{-1}$, $Q(b_2)=b_2 b_1^3$ and $P(b_i)=b_i d_i$.

Over the genus-two surface $\Sigma$ with group $\Pi$ and surface word $[q,h][w,z]$, use monodromies $Q,P,I,I$ respectively. On the punctured surface take the flat bundles with these actions. Fill the boundary by clutching along the loop of central translations through $d_2$. Integer central translations act trivially on the quotient. Choose the sign making the lifted relation

$$
[q,h][w,z]=d_2.
$$

Indeed the flat section gives lifts over the punctured surface and clutching changes the boundary loop by precisely this fiber letter. Thus by van Kampen the presentations have the fiber relations, the stated conjugation actions, and this lifted relation. Both bundles are oriented and smooth, with asphericity and fiber injection following from the homotopy sequence. Write $N,B$ for their total spaces and $\Gamma,\Lambda$ for their groups in the cases $H,F$, respectively. In particular $\dim N=7$.

## 2. A seven-class on the larger bundle

In the Lie algebra of the large fiber set

$$
D_0=(U\wedge A_1\wedge B_2+U\wedge B_1\wedge A_2+
 V\wedge B_1\wedge B_2)\wedge C_1\wedge C_2.
$$

It is a cycle. The $C_i$ brackets vanish after wedging, and the $R_i$ contributions in the first two terms cancel those in the third. It is $T$-invariant by the determinant-one action on pairs, using the coefficient of $t$ in $(B_1+tA_1)\wedge(B_2+tA_2)$. It defines a rational five-class $\delta$ by Nomizu's theorem and duality. For the rational assertion, invariant forms in this basis have rational polynomial coefficients and deck translations are rational affine. Straighten lifted simplices by replacing vertices equivariantly by rational points and interpolating affinely. The straight homotopy respects deck transformations and faces. Thus closed rational invariant forms have rational periods, and the real comparison is an isomorphism over the rationals by dimension. This description is natural for homomorphisms by Malcev extension. In particular inner automorphisms of the real group preserving the lattice act trivially on this homology, since their Lie algebra actions on the chain complex induce the identity by the Cartan homotopy formula. Hence $\delta$ is invariant under $Q,P$.

We show that $\delta$ is the fiber intersection of a class $\beta\in H_7(B;\mathbb Q)$. Pull back to the degree-nine surface cover given by the kernel of the $q,h$ exponent sums modulo three. Choose words in the original lifts for the surface generators upstairs. A word with exponent sums $3a,3b$ acts by $\operatorname{Ad}(B_1^a U^b)T^{3a}$. Changing the lift by left multiplication by $(B_1^a U^b)^{-1}$ leaves the pure shear. The new lifted surface relation belongs to $\langle C_1,C_2\rangle$. Indeed before changing lifts it is a product of conjugates of the original relator value and its inverse, by the presentation of $\Pi$. The corrections belong to $\langle B_1,U,C_1,C_2\rangle$, which is preserved by the old lifts. The new relation centralizes $F$ by the pure shear action, so lies in the indicated central pair.

Consequently we can use upstairs the bundle with these pure shears and clutching through this central element. The two bundles have identical group extensions by their presentations, hence equivalent aspherical total spaces over the surface up to homotopy, inducing the identity on fiber groups. Contract the invariant volume form on $L_F$ by $D_0$, with sign giving the Poincaré dual of $\delta$. The result is closed by the cycle condition, invariant under the shears and annihilated by contraction with either $C_i$. Thus it extends as a closed form across the clutching, including the derivative in the circle direction. The rational dual class therefore lifts over the rationals by linear algebra applied to restriction. Take Poincaré duality upstairs and push the resulting class down divided by nine. Its fiber intersection is $\delta$ since all nine local contributions are translates of the invariant $\delta$.

Thom's rational realization theorem gives a closed oriented smooth seven-manifold $M$ representing $k\beta$ over $B$ for a fixed positive integer $k$. Connect components by tubes and add $S^1\times S^6$ summands mapping through circles to get a surjection on fundamental groups. Perform surgeries over $B$ on disjoint embedded circles representing normal generators of the kernel, a finite list by finite presentability. Oriented normal bundles over circles are trivial and the map extends over the traces. This preserves the homology image and makes $\pi_1 M=\Lambda$ by van Kampen.

## 3. Determining the sign

Consider a homomorphism from $\Gamma$ or $\Lambda$ to $\Gamma$ carrying the fiber into $H$. Let $\sigma$ be its surface homomorphism, of degree $\epsilon$. In $H$ use noncentral coordinates $(s,t)\in\mathbb Z\oplus\mathbb Z^2$, for which the commutator is $3(st'-s't)$. Write $W$ for the plane $s=0$. Suppose the fiber image spans all three rational noncentral coordinates and either

1. $\epsilon\ne 0$, or
2. the images of $u,b_1,b_2$ span all three coordinates.

We prove both conditions hold and determine the sign of the resulting degree.

Each source central letter maps to the center of $H$ since it commutes with a spanning image, by the commutator formula. Thus the map on noncentral coordinates is well-defined and intertwines the surface actions.

In case 1, $\epsilon=\pm1$ by simplicial volume. The surface map induces an automorphism by the index bound for degree and Hopficity. The first block maps into the common fixed plane spanned by $Y,X_1$ by equivariance, hence spans at most a line since its letters commute. The second block must thus span at least a plane, necessarily $W$ since independent commuting vectors are horizontal. In case 2 the two $b_i$ already span $W$. In either case some first-block letter maps to a vector with nonzero $s$. Equivariance and spanning imply that the $q$ exponent of each of $\sigma(h),\sigma(w),\sigma(z)$ is zero and that $a$, the $q$ exponent of $\sigma(q)$, is nonzero. In particular the first block has zero $X_2$ coordinate. Put $v$ equal to the $X_2$ coordinate of the image of $b_2$. Conjugation by $q$ on $b_2$ gives the vector $av X_1$ for $b_1$. The same calculation applies to $A_1$ using $A_2$ if present.

Let $\lambda$ be the $Y$ coordinate of the image of $u$. The image of $d_i$ is the central vector $\lambda$ times the horizontal image of $b_i$, by taking the unique cube root of the commutator. In particular $d_1$ has zero $c_2$ coordinate, as does $R_1$ in the larger case by $[V,B_1]=R_1^{-3}$.

We claim
$$
\lambda v=\epsilon.
$$
Pass to the quotient of the target by $\langle X_1,c_1\rangle$. Each source surface generator centralizes the chosen first-block letter there, since the only possible corrections before projection involve $d_1,R_1$. Its image in the quotient has the form $Y^s c_2^j$ with $s\ne0$. Write each surface lift image as a fiber adjustment times a word in standard lifts. Those words centralize $Y,c_2$ in the quotient. Thus each adjustment must have zero $X_2$ coordinate, so commutes with all the standard lifts and with the other adjustments. The standard lifts generate the central extension of $\Pi$ with surface relator $c_2$ in this quotient, since they project to the surface presentation and $c_2$ still has infinite order. Its class evaluates to one and pulling back by $\sigma$ multiplies the evaluation by $\epsilon$. Comparing the lifted relation proves the claim.

In case 2 we have $\lambda v\ne0$, hence case 1. In case 1 both factors are units, and $a=\pm1$ since $\sigma$ is an automorphism. The matrix $L$ of the two $b_i$ vectors in $W$ is upper triangular with diagonal $av,v$, giving case 2 as well.

Now work modulo three in all fiber coordinates. The fiber quotient is abelian. On it $Q$ subtracts $s$ from the $c_1$ coordinate and $P$ adds the horizontal vector to the central pair. If the $h$ exponent of $\sigma(q)$ is $b$, comparison on $b_2$ gives $bv=0\bmod 3$ since $Q(b_2)=b_2 b_1^3$. Thus $b=0\bmod 3$. Comparing the $c_1$ coordinate on $u$ using $Q(u)=ud_1^{-1}$ now gives

$$
-a\lambda\equiv-\lambda av\pmod 3.
$$

So **$v=1$** and $\epsilon\lambda=1$. This argument uses the integral lattice even though the fractional conjugations disappear from the rational homology calculation.

## 4. Degrees

Any nonzero degree map from $N$ or $M$ to $N$ satisfies the preceding hypotheses. Indeed its image has finite index. The projection of the normal nilpotent fiber subgroup to $\Pi$ is trivial. Otherwise a nontrivial central element of that projection would force the projection to be cyclic by cyclic centralizers, impossible for a nontrivial normal subgroup of a finite-index surface group. The resulting surface endomorphism has finite-index image, hence is onto since a proper finite cover has larger genus and needs more generators. By Hopficity it is an automorphism, so the fiber image is the intersection of the full image with $H$ and has finite index in $H$.

Whenever the conditions of Section 3 hold, the homomorphism is onto. Indeed $u,b_i$ generate all noncentral coordinates, $d_i$ generate the center by the unit determinant of $\lambda L$, and the surface quotient is covered. By asphericity every map from $M$ factors up to homotopy through $B$. Maps from $B$ or $N$ respecting the fiber groups may be made fiber-preserving by asphericity of the base and homotopy lifting. On top homology of the target the only Serre filtration term has base degree two and fiber degree five. Thus the degree is the surface degree times the coefficient on the fiber intersection class, by naturality and the identification of top base homology with invariant coefficients.

For a self-map of $N$ this yields
$$
\epsilon(\lambda\det L)\det(\lambda L)=\epsilon\lambda=1.
$$
For the larger fiber the vector of $V$ is $-n$ times that of $U$ for an integer $n$, by commutation and $\lambda=\pm1$. The relations for $R_i$ show that the $A_i$ vectors are $n$ times the $B_i$ vectors. Consequently the three terms of $D_0$ give respectively $n,n,-n$ times the same determinant. Central corrections to noncentral letters vanish against the two final central factors. The result for $M$ is $kn$.

Every integer $n$ occurs with the standard surface lifts and
$$
U\mapsto Y,\quad V\mapsto Y^{-n},\quad B_i\mapsto X_i,\quad A_i\mapsto X_i^n,\quad
(C_i,R_i,S_i)\mapsto(c_i,c_i^n,c_i^{-n^2}).
$$
These maps respect the shear, both fractional conjugations by extension to real groups, and the surface relation.

## 5. Encoding an arbitrary degree set

Fix $S$ as in the theorem. By the Davis–Putnam–Robinson–Matiyasevich theorem take an integral Diophantine description of the relation
$$
t_j\in\{0,1\}\quad(1\le j<k),\qquad
\sum_j t_j\le1,\qquad kn+\sum_j j t_j\in S .
$$
Use a universal enumeration with the index for $S$ specialized by a single constant, and differences and four squares to pass between integers and naturals. Use arithmetic circuit equations for constants, sums, products and equalities. The number of variables is bounded independently of $S$.

Start with the free product of $\Lambda$ and one copy of $\Gamma$ per bit, adjoining two free letters $P_x,Q_x$ per circuit variable $x$. Require each fiber generator and each free letter to commute with $w,z$ of every factor. For every optional copy denote its distinguished letters by $u',b_i'$ and impose

$$
[b_i,b_j']=1,\quad [u,u']=1,\quad
[u,b_i']=[u',b_i]=[u',b_i']\qquad (i,j=1,2).
$$

Use in the resulting group the homology class $\xi$ obtained by adding the image of $[M]$ and $j$ times the image of $[N]$ from each optional factor $j$. If a homomorphism to $\Gamma$ gives any nonzero contribution, the corresponding $w,z$ project to a noncommuting pair by Section 4. Thus all fiber letters and new letters map into $H$ by the trivial common centralizer in the surface group.

The main triple spans the noncentral coordinates. Indeed if an optional factor contributes nonzero degree then $b_i$ map horizontally by commutation with both $b'_j$, and $[u',b_i]=[u',b_i']$ forces their vectors to equal those of $b_i'$. Commutation makes the vector of $u$ proportional to that of $u'$, and $[u,b_i']=[u',b_i']$ forces proportionality one. If the main factor contributes nonzero degree it already has the spanning property. Section 3 therefore applies to it.

Conversely, with the main triple spanning, the same commutations make $b_i'$ horizontal and $u'$ a multiple $t$ of $u$ on noncentral coordinates. Then $[u,b_i']=[u',b_i]$ gives the same multiple for the $b_i'$, and equality with $[u',b_i']$ forces $t=t^2$. If the multiple is zero the contribution is zero by Section 4. If it is one the optional map has degree one.

Set $C=[u,b_1]$, $E_x=[P_x,b_1]$. Require
$$
[Q_x,b_1]=1,\qquad [u,Q_x]=E_x,\qquad
E_n=[u,A_1],\qquad E_{t_j}=[u,b'_1]
$$
with the corresponding factor for each bit. For constants, sums, equalities and products impose respectively
$$
E_x=C^m,\qquad E_x=E_y E_z,\qquad E_x=E_y,\qquad E_x=[P_y,Q_z].
$$
Write $L_0$ for the final quotient and retain $\xi$ for the image class. When the main triple spans and the new letters map into $H$, $C$ has infinite order and $E_x=C^{m_x}$ where $m_x$ is the $Y$ coordinate of $P_x$ divided by $\lambda$. The vector of $Q_x$ is horizontal and equals $m_x$ times that of $b_1$, proving the multiplication rule. The distinguished inputs are precisely $n$ and the optional bits. Thus every image of $\xi$ has coefficient in $S$, using $0\in S$ when all contributions vanish. Every nonzero coefficient gives a surjective homomorphism.

For every circuit solution take the standard main homomorphism of Section 4, the identity or trivial homomorphism for each optional factor according to its bit, and $P_x=Y^{m_x}$, $Q_x=X_1^{m_x}$. These satisfy all relations. This family $\mathcal F$ consists of surjections realizing all of $S$ by Euclidean division by $k$, including an all-inactive solution for zero.

## 6. Controlling the source group

Killing $w,z$ gives a quotient $J$ of $\Gamma$ injective on $H$. Indeed first extend $H$ by $h$ acting by $P$, then by $q$ acting on $H$ by $Q$ and sending $h$ to $c_2 h$. This defines an automorphism since $P,Q$ commute and $c_2$ is central in $H$, with inverse acting by $Q^{-1}$ and taking $h$ to $Q^{-1}(c_2^{-1})h$. These cyclic extensions are torsion-free. They give a nilpotent group since one can build a central series from below by adjoining in turn $c_1,c_2,X_1,X_2,Y$, then the abelian quotient. Consequently $\Gamma$ embeds in $\Pi\times J$.

The surface group is [residually torsion-free nilpotent](https://people.maths.ox.ac.uk/bridson/papers/PCMI/mrbPCMI.pdf) and integral linear. For the latter, map the successive reflections of a compact right-angled hyperbolic pentagon to $e_1,e_2,e_1,e_2,e_3$ in $(\mathbb Z/2)^3$. The kernel acts freely by independence on each adjacent pair and the chamber description of stabilizers. It preserves orientation by reflection parity and has quotient area $8\pi/2=4\pi$, hence is a genus-two surface group. The faithful Coxeter geometric representation is integral in the right-angled case. Also $J$ embeds in an integral unitriangular group by the classical embedding theorem for finitely generated torsion-free nilpotent groups. Thus subgroups of bounded powers of $\Gamma$ satisfy both desired linear and residual properties.

Let $G$ be the simultaneous image of $L_0$ in $\Gamma^{\mathcal F}$. Its projection to $\Pi^{\mathcal F}$ is exactly $\Pi^p$ with repeated coordinates, where $p\le k$ counts the realized bit patterns. The main surface lifts give the diagonal. Each active pattern has a separate optional factor generating its individual coordinate, and these isolate the all-inactive coordinate from the diagonal.

The projection to $J^{\mathcal F}$ is torsion-free nilpotent of bounded class and bounded generator number, hence has bounded Hirsch length by counting iterated commutators in each lower central quotient. It embeds by projection to a bounded number of coordinates. While the kernel is nontrivial choose a coordinate detecting a nontrivial element. Its image there is infinite by torsion-freeness, so the kernel Hirsch length drops strictly. Length zero forces triviality. Together with one representative per surface pattern this detects all of $G$ by the embedding of $\Gamma$ above. Each coordinate projects onto $\Gamma$. Repeating coordinates if needed gives a fixed $r$.

The kernel of $G\to\Pi^p$ embeds in the nilpotent projection, so is finitely generated torsion-free nilpotent and has a compact nilmanifold classifying space. The quotient has a finite classifying space given by the product of surfaces. Thus $G$ has a finite classifying space by the extension fibration. Indeed over each attaching disk the pullback is fiber homotopy trivial, so the homotopy pushout along its boundary preserves finite homotopy type inductively. In particular $G$ is finitely presented.

Finally take the connected sum of $M$, $j$ copies of $N$ for each bit $j$, and one $S^1\times S^6$ per new letter. Send the repeated copies through their common optional factor. The resulting map to $BG$ induces a surjection and sends the fundamental class to the image of $\xi$ by the pinch to the wedge. Perform surgery over $BG$ on finitely many kernel generators as in Section 2. This gives $X$ with group $G$ and unchanged fundamental class image. By asphericity of $N$, maps $X\to N$ correspond to homomorphisms $G\to\Gamma$ up to conjugacy. Precomposing with $L_0\to G$ bounds all their degrees by Section 5 and ensures surjectivity for nonzero degrees. Every member of $\mathcal F$ factors through $G$, proving realization of the full set with the claimed surjectivity. $\square$

## 7. All symmetric sets on a cover of the same target

**Corollary.** The connected degree-nine cover $\widehat N$ obtained by imposing the two exponent congruences of Section 2 has exactly the symmetric computably enumerable subsets of $\mathbb Z$ containing zero as its degree sets, as the smooth closed connected oriented source varies. Each such set occurs with the group and surjectivity conclusions of the theorem for $\widehat N$, with possibly different fixed bounds. In particular
$$
D(N,N)=\{0,1\},\qquad D(\widehat N,\widehat N)=\{-1,0,1\}.
$$

**Proof.** Apply the lift change of Section 2 to $H$ in place of $F$. The new base has genus ten. Its character given by the old $q$ exponent divided by three is primitive, since $q^3$ belongs to the covering subgroup. Choose standard surface generators on which the character takes value one on the first generator and zero on the others. This uses the transitivity of the integral symplectic group on primitive vectors and the surjection from the oriented mapping class group onto the integral symplectic group. Thus only the first generator acts nontrivially, by $T^3$. The lifted surface word has value
$$
c_1^e c_2^9
$$
for some integer $e$. Indeed before changing lifts the word lies in the central pair of the fiber, and modulo $c_1$ its exponent on $c_2$ is nine by the degree of the covering and the central extension on the standard lifts. Changing lifts uses only $X_1,Y$ and their commutators with each other and the old lifts, which cannot affect this exponent. This gives a pure shear bundle model up to homotopy as in Section 2. Negating the three noncentral coordinates and fixing the two central ones is an automorphism commuting with this monodromy and clutching. It has fiber degree $-1$, hence gives a self-homotopy equivalence of degree $-1$ on $\widehat N$. Postcomposition makes all degree sets symmetric.

For sufficiency use the same genus-ten base, shear $T^3$ and lifted surface word $C_1^e C_2^9$ in the larger bundle. The invariant form of Section 2 extends directly since both central contractions vanish. In Section 3 the shear coefficient three is replaced by nine on both sides of equivariance, so $b_1$ still has vector $av X_1$. Projecting the surface word gives $9\lambda v=9\epsilon$ by the same central extension argument. All the conclusions through the triangular matrix calculation hold, with no use of reduction modulo three. Thus a spanning triple gives the unit sign $\epsilon\lambda$ in the self-degree formula, and every nonzero self-degree is a unit. The main summand now contributes $k\epsilon\lambda n$ for its fixed multiplier $k$. The standard realizations are unchanged since they preserve the two central letters in the lifted word.

Use any second handle for the pair $w,z$ in Section 5. All active triples agree on noncentral coordinates, hence have the same $\lambda,v$ and the same $\epsilon=\lambda v$. The total degree when any summand contributes is therefore
$$
\epsilon\lambda\left(kn+\sum_j j t_j\right),
$$
which lies in the prescribed set by symmetry. Standard realizations give every requested value with positive sign factor. The proof of Section 6 applies verbatim to the simultaneous image after taking for $J$ the quotient killing all handles except the first. In its cyclic extension description the second generator acts trivially on $H$, the first acts by $T^3$ and sends the second generator to its product on the left by $c_1^e c_2^9$. The same central series works. The new surface group is a subgroup of the original one, so inherits both residual and linear properties. This proves the corollary. $\square$


## 8. A cyclic tower with an exact divisibility criterion

There is a single aspherical seven-manifold $N_0$ and an epimorphism $\pi_1 N_0\to\mathbb Z$ with the following property. For each $d\ge1$ take the connected cyclic cover $N_d$ given by reduction modulo $d$. As the smooth closed connected oriented source varies, the degree sets for $N_d$ are

* all computably enumerable sets containing zero if $3\nmid d$,
* exactly the symmetric ones among them if $3\mid d$.

The group and surjectivity conclusions hold for each fixed $d$, with bounds allowed to depend on $d$.

**Proof.** In Section 1 use $P=I$ on both fibers. Let $N_0$ denote this modified small bundle before taking covers, and take the $q$ exponent for the epimorphism. The surface cover has genus $d+1$. Choose standard generators adapted to the primitive character given by the old $q$ exponent divided by $d$, as in Section 7. Taking words in the old lifts, only the first generator acts nontrivially. Its action is
$$
 Q^d=\operatorname{Ad}(b_1^{d/3})T^d .
$$
The new lifted word has value $c_1^a c_2^d$ for some integer $a$. It belongs to this pair of central letters by the conjugate-relator argument of Section 2. Modulo $c_1$ the exponent of $c_2$ is $d$ by the central extension computation of Section 7. Use the matching large bundle with the same monodromy prescription and value $C_1^a C_2^d$.

If $3\mid d$, change the first lift by $b_1^{-d/3}$. The action becomes $T^d$ and the lifted relation retains its second exponent because the second generator acts trivially. The proof of Section 7 now applies with shear coefficient $3d$ and central extension coefficient $d$ in both bundles. In particular negation reverses orientation, and in the sign argument $d\lambda v=d\epsilon$ still yields $\lambda v=\epsilon$.

Suppose $3\nmid d$. The invariant fiber class still lifts rationally. Pull the large bundle back by the degree-three cover killing the new first exponent modulo three. The resulting inner corrections are conjugations by integral powers of $B_1$ and can be removed. The lifted relation still lies in the central pair since all corrections are powers of $B_1$ fixed by the monodromy, and the earlier central pair is preserved. The form and transfer argument of Section 2 applies with divisor three.

In Section 3 both shear coefficients are now $3d$, so the triangular calculation is unchanged. The first generator sends $u$ to $ud_1^{-d}$, with $d_1$ denoting the indexed central letter of Section 1. All other generators act trivially. The projected relation again gives $d\lambda v=d\epsilon$. Writing $a_0$ for the first exponent of the surface image of the first generator, the comparison on $u$ modulo three becomes
$$
                     -d a_0\lambda\equiv -d\lambda a_0 v\pmod3 .
$$
Here $a_0=\pm1$ under the spanning hypotheses by the same argument as before. Thus $v=1$, giving the positive sign in every active block. The standard maps preserve the modified action and both central letters. Sections 4–6 apply with any second handle providing $w,z$. In the quotient $J$ kill all but the first handle, let its second generator act trivially on the fiber and its first act by $Q^d$, multiplying the second generator on the left by $c_1^a c_2^d$. The same central series works, and the surface group again lies in the genus-two group. This proves the two alternatives. $\square$
