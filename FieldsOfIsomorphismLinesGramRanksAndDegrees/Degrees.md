# A fixed aspherical target in every dimension at least six

Write $D(M,N)$ for the degrees of continuous maps of connected closed oriented manifolds of equal dimension. A universal target realizes, as the smooth source varies, exactly the computably enumerable subsets of $\mathbb Z$ containing zero. For symmetric universality require also closure under negation on the set side. The two requirements on a general degree set follow from simplicial approximation and enumeration of maps on subdivisions of finite triangulations, and the constant map.

**Theorem.** In every dimension $n\ge6$ there is a smooth aspherical universal target. In every dimension $n\ge7$ there is a smooth aspherical symmetric universal target. In the ordinary construction for $6\le n\le8$, every map of nonzero degree from a source constructed below induces a surjection on fundamental groups.

This addresses both existence questions in [Ganz, Question 11.1](https://hexagonmath.org/pdf/2612.04005v1#page=47). The lower dimensions outside the stated ranges are left open here. We use the central bundle, rational realization, residue summands and arithmetic circuit strategy of [Ganz, Sections 3–8](https://hexagonmath.org/pdf/2612.04005v1) and the [seven-dimensional symmetric construction](../AllSymmetricMappingDegreeSetsInDimensionSeven/Proof.md). The new ingredient is a four-dimensional nilmanifold of class three. Its third commutator simultaneously controls the orientation and encodes multiplication. A second nilmanifold, built from polynomials, supplies a class on which the degree is linear. See also [joint realization](Joint.md).

## 1. Two nilpotent groups

Use commutators $[p,q]=pqp^{-1}q^{-1}$. On the free abelian group with basis $X,c,d$ let $L X=c$, $Lc=2d$, $Ld=0$. Form
$$
 H=\langle y\rangle\ltimes\mathbb Z^3,\qquad y\text{ acts by }\exp L .
$$
Thus $[y,X]=cd$ and $[y,c]=d^2$, in multiplicative group notation. For $p\in H$ write $Y(p),X(p)$ for its first two coordinates in the torsion-free abelianization, in the order $y,X$. Then
$$
 [p,[q,r]]=d^{2Y(p)(Y(q)X(r)-Y(r)X(q))}.
 \tag{1}
$$
Indeed the $c$ coordinate of $[q,r]$ is the displayed determinant. The center is $\langle d\rangle$. A subgroup spanning the rational abelianization has finite index, since the commutators and triple commutators span the remaining successive rational quotients. Its centralizer in $H$ is the center, by the determinant and the action on $c$.

In the polynomial module with indeterminate $t$ take the lattice
$$
 E=\langle X,tX,\ c,tc,t^2c,\ d,td,t^2d,t^3d\rangle_{\mathbb Z}.
$$
Let $F=\langle U,V\rangle\ltimes E$ with the rank-two free abelian group acting by $\exp L,\exp(-tL)$. These actions commute, are integral with integral inverses and preserve the indicated degree bounds. Write $B=X,A=tX,C=c,R=tc,D=d,S=td$ in this source. For every integer $n$ evaluation $t=n$, with $U\mapsto y,V\mapsto y^{-n}$, defines a homomorphism $F\to H$ sending $D$ to $d$.

The real versions are simply connected nilpotent Lie groups. The indicated integral subgroups are lattices, by reducing first the acting coordinates and then the module coordinates. Denote their compact left quotients by $L_H,L_F$ with dimensions four and eleven. Use invariant volumes giving the ordered coordinate boxes volume one. The central letters $d,D$ give circle actions by translation.

## 2. Bundles and a homology class

Choose $(P,e)$ as in [Bases, Sections 1–3](Bases.md), of dimension $a=2,3,4$. Take a principal circle bundle of class $e$. Associate the above two nilmanifolds by their central circle actions, obtaining respectively $N$ and $B_F$. Orient by base followed by fiber. Put $\Gamma=\pi_1 N,\Lambda=\pi_1 B_F$. These spaces are aspherical by the homotopy exact sequence. Their groups are central products over the common cyclic subgroup of the fiber group and the group of the circle bundle. Indeed the total space is the quotient of the product by the anti-diagonal circle, and the fiber groups inject. Thus the standard lifts of the base commute with the fiber, have extension class $e$ with central generator identified with $d$ or $D$, and the quotients by the fibers are $\Pi=\pi_1 P$. Fix the sign consistently in both bundles.

In the Lie homology of $L_F$ use the four-vector
$$
 Z=(2U\wedge A\wedge C+U\wedge B\wedge R+V\wedge B\wedge C)\wedge D .
$$
The boundary before the final wedge, modulo terms containing $D$, is
$$
 2R\wedge C+C\wedge R+2B\wedge S-R\wedge C-2B\wedge S=0 .
$$
Thus $Z$ is a cycle. The coefficient 2 is essential. Also $D\wedge Z=0$ literally.

Here are details ensuring that a positive integer multiple can be used. By the invariant form theorem of Nomizu and duality, contraction of the invariant volume by $Z$ gives a closed form representing its fiber dual, with the sign chosen by the pairing. It is invariant and horizontal for the central circle by $D\wedge Z=0$. It pulls back from the quotient by that circle, so extends over $B_F$ via the natural projection onto that quotient. The fiber dual is rational. In these semidirect product coordinates invariant forms have rational polynomial coefficients and lattice translations are rational affine. Straighten lifted singular simplices by replacing vertices equivariantly by rational points and interpolating affinely. The straight-line homotopy is equivariant, and periods on the resulting chains are rational. Since restriction in cohomology is defined over $\mathbb Q$, existence of a real extension gives a rational extension by linear algebra. Its dual is a class $z\in H_{a+4}(B_F;\mathbb Q)$ with fiber intersection $Z$, in the invariant homology identification.

By Thom's rational realization theorem some $kz$ for a positive integer $k$ is the image of the fundamental class of a closed oriented smooth $(a+4)$-manifold $M_0$. Take it connected and arrange an isomorphism on fundamental groups with $\Lambda$. Join components along paths, add $S^1\times S^{a+3}$ summands mapping through circles to obtain surjectivity, then perform surgery on disjoint embedded circles normally generating the kernel. A finite list exists by finite presentation. Oriented normal bundles on circles are trivial and all maps extend over the traces. Van Kampen gives the desired group and bordism preserves the homology image.

## 3. Rigidity of a nonzero contribution

Consider maps to $N$ from $N$ or $M_0$. The corresponding groups are $G=\Gamma,\Lambda$ with fiber $J=H,F$ and distinguished pair $(u,b_0)=(y,X),(U,B)$ respectively. In the second case maps factor up to homotopy through the fixed $M_0\to B_F$, since $N$ is aspherical.

Suppose first that the degree is nonzero. The image has finite index by the covering space argument. The image of the normal nilpotent group $J$ projects trivially in $\Pi$ by property 1 in [Bases](Bases.md). There is thus an induced base endomorphism $\sigma$. A fiber-preserving homomorphism is realized up to homotopy by a bundle-respecting map, by asphericity of the base and homotopy lifting. Its degree contribution on the chosen class is the degree of $\sigma$ times the fiber evaluation, with the factor $k$ for $M_0$. Indeed in the homology Serre filtration the top target group has only the piece in bidegree $(a,4)$. In this bidegree the source edge term embeds in the base top homology with fiber coefficients, with value given by fiber intersection, since no differential enters from higher base dimension. All actions on homology are trivial by connectedness of the circle. This proves the formula by naturality. Thus $\deg\sigma\ne0$ and the fiber image spans the rational abelianization of $H$. For the latter assertion the lattice homomorphism extends to the real Lie groups by Malcev's theorem, and a deficient abelianized image cannot contribute to the top exterior power.

We also analyze the case where one knows only that $J$ maps into $H$ and that the distinguished pair has independent images in the rational abelianization. In either case the fiber spans. The standard base lifts therefore map to standard lifts times central elements of $H$ by the centralizer observation. In particular the image of $D$ (or $d$) is $d^s$ and functoriality of central extensions gives
$$
 \sigma^*e=s e .
$$
In the nonzero degree case $s\ne0$ by rational Poincaré duality.

In the two abelian blocks of the fiber, each block maps on abelianization into at most a line by the commutator determinant. These lines must be independent. Every module element $w$ has $[w,[v,w]]=1$ for each acting letter $v$. Choosing a pair with independent images and applying (1) shows that the module line has $Y=0$. Put $\lambda=Y(u)$ and $b=X(b_0)$, writing coordinates of images throughout. The identity $[u,[u,b_0]]=D^2$ or $d^2$ now gives
$$
 s=\lambda^2 b .
$$
Thus $s\ne0$ also in the distinguished pair case. By property 2, $\lambda,b$ are units, $\sigma$ induces an automorphism, and $\epsilon=\deg\sigma=b$ in the ordinary case. In the variant $\epsilon=1$. The pair generates the free abelianization and the image also contains $d$ and a commutator with $c$ coefficient a unit. This gives all of $H$, and the full homomorphism is onto $\Gamma$.

For $F$, define $n=X(A)/b\in\mathbb Z$. Commutativity forces the vector of $V$ to be a multiple of that of $U$. From $[V,[U,B]]=[U,[U,A]]^{-1}$ the multiple is $-n$. The Lie maps take $C,R$ modulo $d$ to $\lambda b\,c,n\lambda b\,c$ respectively by the brackets, and $D$ to $\lambda^2 b\,d$. The determinant on $H$ is $\lambda^4 b^3$. On $Z$ it is multiplied by $2n+n-n=2n$. Lower central corrections disappear in these evaluations. The unit coordinate volume in $H$ corresponds to the integral fundamental class. Thus the contributions are
$$
 \deg(N\to N)=\epsilon b,\qquad
 \deg(M_0\to N)=\epsilon b\,K n,\qquad K=2k .
 \tag{2}
$$
The formula holds whenever the distinguished pair is independent and the fiber maps into $H$, even if the resulting degree vanishes. For every $n$ the evaluation homomorphism with identity base lifts realizes the positive choice of frame.

## 4. All residues and all equations

Let $\mathcal A$ be c.e. with zero, assumed symmetric only for the variant. By the Davis–Putnam–Robinson–Matiyasevich theorem write the following c.e. predicate as an existential integral system with constants, sums, products and equalities, using wires for intermediate results.
$$
 t_i\in\{0,1\}\ (1\le i<K),\qquad Kn+\sum_i t_i\in\mathcal A .
$$
One passes between natural and integer variables by differences and Lagrange's four squares theorem.

Start with the free product of $\Lambda$ and $K-1$ copies of $\Gamma$. Adjoin letters $P_v,Q_v$ for each variable. Every fiber generator of every copy and every new letter must commute with the standard base lifts of **every** copy. For each extra pair $u',b'$ impose, using $u,b_0$ from the main copy,
$$
 [b_0,b']=[u,u']=1,\qquad [u,b']=[u',b_0]=[u',b'] .
$$

If one summand contributes nonzero degree, its standard lifts project onto $\Pi$ by Section 3. Property 1 puts all fiber generators and new letters in $H$. If the nonzero contribution is from an extra copy, its pair is independent. The commutations put the main vectors on the same respective lines and the two remaining determinant equalities force the main vectors to equal the extra vectors. Hence the main pair is independent in all active cases. Now each extra pair has respective vectors $t u,t b_0$ in the abelianization, for a common scalar $t$ by the equalities modulo $d$. The last determinant equality gives $t=t^2$. At zero the extra contribution must vanish by Section 3. At one the extra pair has the main values of $\lambda,b$ and its contribution is the common sign $\epsilon b$. Both choices occur with the standard main evaluation by using the trivial or identity homomorphism respectively.

Write $T(p,q)=[u,[p,q]]$, $C_*=T(u,b_0)$ and $E_v=T(P_v,b_0)$. Impose
$$
 [Q_v,b_0]=1,\quad T(u,Q_v)=E_v,\quad
 E_n=T(u,A),\quad E_{t_i}=T(u,b'_i).
$$
Use the corresponding one of the following equations for each gate.
$$
 E_v=C_*^m,\qquad E_v=E_a E_b,\qquad E_v=T(P_a,Q_b),\qquad E_v=E_a .
$$
In the active case $C_*=d^{2\lambda^2 b}$ has infinite order. By (1), $E_v=C_*^{m_v}$ where $m_v=Y(P_v)/\lambda$ is an integer. The $Q_v$ have $Y=0$ and $X=m_v b$, so the product gate has exponent $m_a m_b$. The input equations read exactly the quantities in (2) and the extra bits. Conversely for the standard frame take $P_v=y^{m_v}$ and $Q_v=X^{m_v}$. These choices meet all relations, including the cross commutations.

## 5. The final source

Take the connected sum of $M_0$, the $K-1$ copies of $N$ and circle times sphere summands for the free letters. Map to the classifying space of the presented quotient. Perform circle surgeries over that space for the added relators as in Section 2. The resulting smooth source $M$ has this quotient as its fundamental group. Its fundamental class in group homology is the sum of the pushed classes of the original summands by the pinch map and the surgery bordisms. The circle summands contribute zero. Every homomorphism to $\Gamma$ gives a map since $N$ is aspherical. Its degree is therefore the sum just analyzed.

With any nonzero contribution the degree is $\epsilon b(Kn+\sum_i t_i)$. This belongs to $\mathcal A$ since the ordinary sign is positive and the variant assumes symmetry. The all-zero case is allowed. Conversely divide any desired integer in $\mathcal A$ by $K$ with nonnegative remainder. Represent the remainder by that many ones, choose a solution of the system, and use the standard maps above. This proves exact realization, and the surjectivity assertion follows from Section 3.

For the variant, reversing both base surface orientations together with $y\mapsto y$ and negation on the target module yields a self-map. The signs on the central extension match by the classification of central extensions, and (2) gives degree $-1$. Thus all degree sets into this target are symmetric.

We have proved ordinary universality in dimensions six through eight and symmetric universality in dimension eight. [Bases, Section 4](Bases.md) applied to the six-dimensional sources proves both assertions in every dimension at least nine. Symmetric universality in dimension seven is [Ganz, Theorem B](https://hexagonmath.org/pdf/2612.04005v1). No assumption on the computability of the Thom multiplier is required. It is fixed for a fixed target and construction.

### Background

The topology used here includes Malcev's extension theorem for nilpotent lattices, Nomizu's invariant form theorem, Thom's rational realization theorem, standard circle surgery below middle dimension, and the classification of central extensions by second cohomology. For detailed references and the precursor construction see [Ganz, One aspherical manifold realizes every computably enumerable mapping degree set](https://hexagonmath.org/2612.04005v1).