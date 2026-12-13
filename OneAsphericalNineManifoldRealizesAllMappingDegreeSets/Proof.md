# A fixed nine-dimensional target for arbitrary computably enumerable degree sets

**Theorem.** There is a smooth closed connected oriented aspherical nine-manifold $N$ such that for each computably enumerable $A\subseteq\mathbb Z$ containing zero there is a smooth closed connected oriented nine-manifold $M$ with $D(M,N)=A$.

The necessary conditions follow by the constant map and enumeration of simplicial approximations between finite triangulations. The question of sufficiency appears in [D. Ganz, *The decidability frontier of Diophantine problems*, Question 10.21](https://hexagonmath.org/pdf/2612.00860v1). We use a surface with a specified pair of integral monodromies to prevent unwanted sign changes.

## 1. Nilmanifold bundles

Use $[a,b]=aba^{-1}b^{-1}$. The two-step nilpotent lattice $H$ has generators $Y,X_i$ and central generators $c_i$ with $[Y,X_i]=c_i$, where $1\le i\le3$. Only the indicated commutators are nontrivial. In abelianization use coordinates $(s,t)\in\mathbb Z\oplus\mathbb Z^3$ in this order, so the commutator is $st'-s't$ in the central basis. Write $W$ for the rational horizontal space $s=0$.

The larger two-step lattice $F$ has letters $U_1,U_2,A_i,B_i$ and central letters $C_i,R_i,S_i$. Its only nontrivial basic commutators are

$$
[U_1,B_i]=C_i,\quad [U_1,A_i]=R_i,\quad
[U_2,B_i]=R_i^{-1},\quad [U_2,A_i]=S_i .
$$

In both groups the indicated central letters are independent. Indeed split the noncentral coordinates into the unindexed block followed by the indexed block. In the group product add all coordinates, adding also to the central coordinates the stated bilinear commutator contribution from the first block of the left input and second block of the right input. This model gives the stated presentations by collecting letters. Real coordinates give contractible simply connected nilpotent Lie groups. Their quotients by the integer lattices acting on the left are compact nilmanifolds $L_H,L_F$ of dimensions seven and seventeen.

Let $J e_3=e_2$, $J e_2=e_1$, $J e_1=0$. The matrices

$$
T_1=I+3J+J^2,\qquad T_2=I+3J^2
$$

act on each indexed triple by column coordinates, identically on the unindexed block. They give commuting automorphisms of each Lie group and lattice by the product law.

Take a closed oriented genus-two surface $\Sigma$ with surface word $[q,h][r,s_0]$. Define $\chi:\pi_1\Sigma\to\mathbb Z^2$ by sending $q,h$ to the standard basis and $r,s_0$ to zero. Over the once-punctured surface take flat bundles with fibers $L_H,L_F$ and monodromies $T_1^{\chi_1}T_2^{\chi_2}$. The boundary monodromy is trivial. Fill in the disk by a loop of central translations along $c_3$ or $C_3$, respectively. The integer central translation is the identity on the nilmanifold. Choose the sign so the lifted surface word evaluates to $c_3$ or $C_3$, since the clutching changes the lift by the specified fiber loop.

Write $N,B$ for the total spaces and $\Gamma,\Lambda$ for their groups. These oriented smooth closed bundles are aspherical and their fiber groups inject by the homotopy sequence. The groups have the fiber relations, the action of the surface lifts by the indicated monodromies, and the single additional relation

$$
[q,h][r,s_0]=c_3\quad\text{or}\quad C_3
$$

by van Kampen using the flat section over the punctured surface.

## 2. A class realizing an integer parameter up to a fixed multiplier

Use the same symbols for the Lie algebra vectors. Put

$$
\begin{aligned}
D={}&\big[U_1\wedge(
 A_1\wedge B_2\wedge B_3+
 B_1\wedge A_2\wedge B_3+
 B_1\wedge B_2\wedge A_3)
 +U_2\wedge B_1\wedge B_2\wedge B_3\big]\\
&\wedge C_1\wedge C_2\wedge C_3 .
\end{aligned}
$$

It is a Lie homology cycle. Brackets giving $C_i$ vanish against the final wedge. Each bracket $[U_1,A_i]$ cancels with $[U_2,B_i]$ in the same position of the last term. The mixed three-vector is the linear coefficient of $\bigwedge_{i=1}^3(B_i+z A_i)$, so $D$ is invariant under both monodromies. Also $C_3\wedge D=0$.

By Nomizu's theorem $D$ represents a rational fiber class $d$ of degree seven. For clarity on rationality, the left-invariant forms for the rational coordinate basis have rational polynomial coefficients and the lattice acts by rational affine transformations. Straighten lifted singular simplices by first replacing their vertices by rational points equivariantly and then interpolating affinely. The straight homotopy is compatible with faces and deck transformations. Thus closed invariant rational forms have rational periods. The invariant complex is defined over $\mathbb Q$, so the real isomorphism gives the rational one by dimension. The identification for homology is dual to the invariant forms, and natural under lattice homomorphisms by their extensions to the simply connected Lie groups.

Let $\alpha$ be contraction of the normalized invariant volume form of $L_F$ by $D$, with sign chosen for Poincaré duality. It represents the dual of $d$ by pairing against invariant closed forms. It is closed by the Lie cycle condition, invariant under the monodromies and annihilated by contraction with $C_3$. Thus it descends over the flat part and is unchanged by the clutching, including its derivative in the circle direction. It extends as a closed form over $B$. This gives a real cohomology class restricting to the specified rational fiber class. Since the restriction map is defined over $\mathbb Q$, there is also a rational preimage by linear algebra. Its Poincaré dual gives $b\in H_9(B;\mathbb Q)$ with fiber intersection $d$.

By Thom's rational realization theorem some $k_0 b$, $k_0$ a positive integer, is the image of the fundamental class of a closed oriented smooth nine-manifold $M_0$. Arrange connectedness over $B$ by tubes. Arrange surjectivity on fundamental groups by adding $S^1\times S^8$ summands mapped through circles. Then perform surgery on disjoint embedded circles representing a finite list of normal generators of the kernel, available by finite presentability. The oriented normal bundles are trivial and the maps extend over the surgery traces. This preserves the fundamental class image and gives $\pi_1M_0\cong\Lambda$ by van Kampen. Fix $k=2k_0$.

## 3. Restrictions on homomorphisms

Take $G=\Gamma$ or $\Lambda$ with fiber group $K=H$ or $F$. Write $(u,b_i)$ for $(Y,X_i)$ or $(U_1,B_i)$, and $d_i=[u,b_i]$. Suppose $\phi:G\to\Gamma$ sends $K$ into $H$ and its fiber image spans the rational abelianization of $H$. Write $\sigma$ for the induced surface endomorphism and $\epsilon$ for its degree. We will show that under **either** of the following conditions the other also holds and $\epsilon=1$.

1. The surface degree is nonzero.
2. The images of $u,b_1,b_2,b_3$ span the rational abelianization of $H$.

The linear map on fiber abelianizations intertwines the surface actions. In case 1 the surface map has degree $\pm1$ by simplicial volume, hence induces a surjection by the index bound on degree, and an automorphism by Hopficity. The unindexed block maps into the common fixed plane spanned by $Y,X_1$. Its image has dimension at most one since its vectors commute and the commutator pairing on this plane is nondegenerate. The indexed block must therefore span $W$, since two independent commuting vectors have to be horizontal. In case 2 the three $b_i$ themselves already span $W$, and the unindexed letter $u$ has nonzero first coordinate.

In both cases the surface action on $W$ gives a crucial restriction. The full fiber map is onto rational abelianization. Thus $\chi(\sigma(r))=\chi(\sigma(s_0))=0$ because those letters act trivially. Write $\chi(\sigma(q))=(a,b')$, $\chi(\sigma(h))=(c,d')$. On the three-dimensional $b_i$ block the induced matrix $B_0$ satisfies

$$
B_0T_1=T_1^aT_2^{b'}B_0,\qquad
B_0T_2=T_1^cT_2^{d'}B_0. \tag{1}
$$

In case 2 $B_0$ is invertible over $\mathbb Q$. The second equality then forces $c=0$ by comparing nilpotency indices after subtracting the identity, and $d'\ne0$. The first gives $a\ne0$. Since $\chi_1\smile\chi_2$ evaluates to one on the surface, $\epsilon=ad'\ne0$. Thus we can now work under case 1 throughout, without yet assuming $B_0$ invertible.

### The surface relation

The image of each $d_i$ lies in the center of $H$, which is the commutator lattice. We claim that the third coordinate of $\phi(d_3)$ equals $\epsilon$. To see this, choose an unindexed fiber letter whose image has nonzero first coordinate. Its horizontal part is in the first horizontal coordinate because the image is monodromy-fixed on abelianization. Each source surface lift centralizes that letter. Write its image as an element of $H$ followed by a word in target surface lifts. The latter acts by a monodromy preserving the third coordinates in both the horizontal and the central block. Hence the third central coordinate of the commutation equation forces the third horizontal coordinate of the $H$ element to vanish, by the formula $st'-s't$.

Quotient $\Gamma$ by $X_1,X_2,c_1,c_2$. This is a well-defined quotient by the subgroup they generate, which is normal by the relations. The remaining fiber is the Heisenberg group on $Y,X_3,c_3$, the surface lifts commute with it, and their surface word is $c_3$. In this quotient the fiber adjustments to the four surface lifts just considered lie in the abelian subgroup generated by $Y,c_3$, so have no effect on the surface word. The words in the standard surface lifts give $c_3^\epsilon$: their subgroup is the central extension of the surface group with relator $c_3$, whose extension class evaluates to one, and pulling back by $\sigma$ multiplies the evaluation by the degree. There are no additional relations on these lifts since they project to the surface presentation and $c_3$ has infinite order. This proves the claim.

Write $\lambda$ for the first coordinate of the image of $u$ and $v$ for the third coordinate of the horizontal image of $b_3$. Thus $\lambda v=\epsilon=\pm1$. In particular both numbers are units. As $\sigma$ is now known to be an automorphism, its induced map on the quotient by $\ker\chi$ is onto, since (by the two vanishing character values above) it preserves that kernel. Thus the pair of target monodromies generated by the images of $q,h$ generates the full monodromy group. The invariant image of $B_0$ contains a vector with nonzero third coordinate. Applying $T_1-I$ and its square shows that the image is all of $W$. This proves case 2.

### The sign

Equation (1) gives $c=0$ and $a,d'=\pm1$, meaning each is a unit. Square the first identity after subtracting the identity from the conjugate matrices to get $B_0J^2 B_0^{-1}=a^2 J^2$, so $d'=a^2=1$. Moreover $B_0$ is upper triangular, since the kernels of $J$ and $J^2$ are preserved. Its diagonal entries in order are $a^2v,av,v$ by comparing first superdiagonals. Hence $B_0$ is integrally invertible. Reducing the first conjugation identity modulo three now gives

$$
I+J^2\equiv I+aJ^2\pmod3 .
$$

Thus $a=1$, proving $\epsilon=1$. The choice of the entry $1$ in $T_1=I+3J+J^2$ enforces the sign.

## 4. Degrees of individual maps

A map of nonzero degree from $N$ or $M_0$ to $N$ has finite-index image. The projection of its normal nilpotent fiber subgroup to the surface group is trivial. Indeed a nontrivial nilpotent subgroup has a nontrivial central element, hence is cyclic by cyclic centralizers, and cannot be normal in a finite-index surface group. The surface endomorphism has finite-index image and must be onto since proper finite-index subgroups have larger genus and need more generators. Thus it is an automorphism. The fiber image has finite index in $H$ as it is the intersection of the full image with $H$. All hypotheses of Section 3 hold, using the fixed fundamental group identification for $M_0$.

Whenever the equivalent conditions of Section 3 hold, the degree is computed from the fiber class and surface degree. Indeed, by asphericity, the map from $M_0$ factors up to homotopy through $B$ by the given classifying map. The maps from $B$ or $N$ can be made fiber-preserving by homotopy lifting because their projections descend on fundamental groups. In the homology Serre filtration the target fundamental class is entirely at base degree two and fiber degree seven. The base-degree-two edge class of $b$ is the invariant fiber class $d$, so naturality gives the evaluation on this fiber class times the surface degree. Equivalently this follows by intersecting with the fiber over a regular value of the base map and summing with local signs.

For $N$ the fiber determinant is $(\lambda\det B_0)\det(\lambda B_0)=1$, since $\lambda=\pm1$ and $\det B_0=\pm1$. For $F$ the image of $U_2$ on abelianization is $-n$ times that of $U_1$ for an integer $n$, by commutation and the unit first coordinate. The $A_i$ map horizontally since they commute with the $B_i$, and $[U_2,B_i]=[U_1,A_i]^{-1}$ shows that they map to $n$ times the $B_i$ vectors. Thus the Lie homology image of $D$ has coefficient $n+n+n-n=2n$ times the same determinant. The last three vectors occupy the full center, so central corrections do not contribute. The target coordinate wedge is its fundamental class with the chosen orientation because the lattice has a unit cube fundamental domain. With $k_0 b$ and $\epsilon=1$ this gives degree $kn$.

Every integer $n$ is possible with standard frame and identity on the surface lifts. Send $U_1$ to $Y$, $U_2$ to $Y^{-n}$, $B_i$ to $X_i$ and $A_i$ to $X_i^n$, with central images given by the brackets. This respects monodromy and the surface relation.

## 5. Choosing the residue and imposing a computation

Fix the desired c.e. set $A$ containing zero. By the classical integral Diophantine representation theorem, take equations on integer variables whose projections are

$$
(n,t_1,\ldots,t_{k-1}),\qquad t_j\in\{0,1\},\qquad kn+\sum_j t_j\in A .
$$

Use differences and four squares to pass between signed integers and naturals. Introducing variables for circuit wires permits constants, sums, products and equalities only.

Take the free product of $\Lambda$ and $k-1$ copies of $\Gamma$. Write $u,b_i$ for the main frame in $\Lambda$ and $u',b'_i$ for the corresponding frame in any additional copy. Adjoin two free letters $P_v,Q_v$ per arithmetic variable $v$. Require every fiber generator and every new letter to commute with $r,s_0$ of every copy, including the main one. For each additional copy impose

$$
[b_i,b'_j]=1,\qquad [u,u']=1,\qquad
[u,b'_i]=[u',b_i]=[u',b'_i]\qquad(1\le i,j\le3).
$$

Suppose the images in $\Gamma$ give a nonzero degree on at least one summand. That summand projects $r,s_0$ to a noncommuting pair in the surface group, so all fiber generators and new letters lie in $H$ by triviality of the pair's centralizer.

The main frame necessarily spans the target abelianization. If the nonzero summand is the main one, this follows from Section 4. Otherwise the additional summand's frame spans. Each main $b_i$ then has horizontal image by the first relations, and $[u',b_i]=[u',b'_i]$ forces the same vector as $b'_i$. The image of $u$ is proportional to that of $u'$ by commutation, and $[u,b'_i]=[u',b'_i]$ forces the proportionality to be one. Thus Section 3 applies to the main summand even if its degree is zero.

With the main frame full, each additional frame on abelianization is its multiple by a bit. In fact $u'$ is a multiple $t$ of $u$, the $b'_i$ are horizontal and $[u,b'_i]=[u',b_i]$ gives $b'_i=t b_i$ on abelianization. Equality with $[u',b'_i]$ gives $t=t^2$. At zero the copy cannot have nonzero degree by Section 4. At one it has degree one by Sections 3 and 4. Conversely, the trivial and identity homomorphisms realize the two bits when the main frame is standard.

Put $C=[u,b_1]$ and $E_v=[P_v,b_1]$. Impose

$$
[Q_v,b_1]=1,\quad [u,Q_v]=E_v,\quad
E_n=[u,A_1],\quad E_{t_j}=[u,b'_1]
$$

using the corresponding additional copy for each bit. For constants, sums, equalities and products impose respectively

$$
E_v=C^m,\qquad E_v=E_aE_b,\qquad E_v=E_a,\qquad E_v=[P_a,Q_b].
$$

With the main frame full, $C$ has infinite order and $E_v=C^{m_v}$ where $m_v$ is the first coordinate of $P_v$ divided by $\lambda=\pm1$. The two relations on $Q_v$ make its vector horizontal and equal to $m_v$ times that of $b_1$. Thus $[P_a,Q_b]=C^{m_am_b}$ and the input relations give precisely $n$ and the bits appearing in the degree calculation. In the standard frame take $P_v=Y^{m_v}$ and $Q_v=X_1^{m_v}$ to realize any solution. These commute with the required $r,s_0$ lifts, which act trivially on the fiber.

## 6. The source

Take the connected sum of $M_0$, the $k-1$ copies of $N$ and one $S^1\times S^8$ for each new free letter. Map to the classifying space of the quotient by the listed relations. Surgery on disjoint circles over that space imposes the relations and preserves the image of the fundamental class as in Section 2. Since $N$ is aspherical, maps from the resulting manifold correspond to homomorphisms of this quotient to $\Gamma$ up to conjugacy. Their degrees can be calculated before surgery, where they are sums of the individual degrees by the pinch to the wedge. Indeed the pinch induces the free product isomorphism on fundamental groups and the circle summands contribute zero.

If every summand contributes zero then the degree belongs to $A$. Otherwise the calculation gives $kn+\sum_j t_j\in A$. Conversely divide any element of $A$ by $k$ with remainder between zero and $k-1$, use that many bits equal to one and choose a solution of the circuit. The standard main map and the selected trivial and identity maps with the indicated new letters realize this degree. This proves the theorem.
