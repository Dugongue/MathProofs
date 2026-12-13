# A seven-dimensional target for all symmetric degree sets

We prove that one fixed closed connected oriented smooth aspherical seven-manifold $N$ admits precisely the symmetric computably enumerable subsets of $\mathbb Z$ containing zero as its degree sets $D(M,N)$, with the source varying among closed connected oriented smooth seven-manifolds. This addresses the dimension question in [Ganz, §10.5, Question 10.21](https://hexagonmath.org/pdf/2612.00860v1).

## 1. The two bundles

Our commutator is $[a,b]=aba^{-1}b^{-1}$. Use the torsion-free two-step nilpotent group $H$ with generators $Y,X_1,X_2$ and central generators $c_1,c_2$, where

$$
[Y,X_i]=c_i,\qquad [X_1,X_2]=1 .
$$

Its abelianization has coordinates $(s,t)\in\mathbb Z\oplus\mathbb Z^2$ in the order $Y,X_1,X_2$. Its commutator is the central vector $s t'-s't$. Put $W=\{s=0\}$ in the rationalized abelianization.

A second two-step group $F$ has noncentral letters $U_1,U_2,A_i,B_i$ for $i=1,2$, central letters $C_i,R_i,S_i$, and the only nontrivial basic commutators are

$$
[U_1,B_i]=C_i,\quad [U_1,A_i]=R_i,\quad
[U_2,B_i]=R_i^{-1},\quad [U_2,A_i]=S_i.
$$

The central letters are independent. Explicitly these groups are lattices in real nilpotent groups. In each case order the noncentral coordinates in two blocks (the $Y$ or $U$ letters, then the $X$ or $A,B$ letters). Multiply by adding coordinates and adding to the central coordinates the indicated bilinear cross term from the first block of the left factor and the second block of the right factor. Integer coordinates give the stated presentations by collecting letters, and real coordinates give contractible Lie groups. Write $L_H,L_F$ for the compact quotients by left lattice multiplication.

Both groups have an automorphism $T$ fixing all unindexed letters and $U_1,U_2$, and acting on every other indexed pair by fixing the first entry and multiplying the second by the first. It respects the bilinear cross term. Its matrix on a pair of column coordinates is $\left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)$.

Use an oriented closed genus-two surface $\Sigma$ with generators $q,h,r,s_0$ and relator $[q,h][r,s_0]$. Let $\chi:\pi_1\Sigma\to\mathbb Z$ send $q$ to one and the others to zero. Form bundles over $\Sigma$ with fibers $L_H,L_F$ respectively. Over the punctured surface use flat bundles with action $T^\chi$. Along the boundary the monodromy is trivial. Glue over the disk by a loop of central translations through the second central generator $c_2$ or $C_2$. Choose the sign so the surface relation on the lifted generators becomes

$$
[q,h][r,s_0]=c_2\quad\text{or}\quad C_2
$$

respectively. Indeed the lifted boundary loop changes by precisely that fiber loop under clutching. Central translations descend and form a circle because integer central translations are trivial on the quotient. The bundles are smooth and oriented. Denote their total spaces by $N$ and $B$, with groups $\Gamma$ and $\Lambda$. They are aspherical by the homotopy sequence, and the fiber groups inject. The presentations consist of the fiber relations, the indicated surface relation, and conjugation by $q$ acting by $T$ with the other three lifts commuting with the fiber. These descriptions follow by van Kampen, using the flat section over the punctured surface. We have $\dim N=7$ and $\dim B=14$.

The target has a fiberwise orientation-reversing diffeomorphism fixing $c_i$ and negating all three noncentral coordinates. It commutes with the monodromy and clutching and reverses the orientation of $N$. Hence every degree set into $N$ is symmetric. It contains zero and is c.e. by simplicial approximation and enumeration on finite subdivisions.

## 2. A rational seven-class

Use upper-case group letters also for the corresponding Lie algebra vectors. The brackets are the displayed commutators in additive notation. Set

$$
D=\big(
 U_1\wedge A_1\wedge B_2
 +U_1\wedge B_1\wedge A_2
 +U_2\wedge B_1\wedge B_2
 \big)\wedge C_1\wedge C_2 .
$$

This is a Lie homology cycle. The terms involving brackets $C_i$ vanish against the final two vectors, and the remaining contributions to the boundary before the final wedge are
$R_1\wedge B_2,-R_2\wedge B_1,-R_1\wedge B_2+R_2\wedge B_1$.
It is $T$-invariant since $A_1\wedge B_2+B_1\wedge A_2$, $B_1\wedge B_2$ and $C_1\wedge C_2$ are invariant. Also $C_2\wedge D=0$.

By Nomizu's theorem for compact nilmanifolds this gives a class $d\in H_5(L_F;\mathbb Q)$. We use the natural identification given by invariant forms and its dual. To check rationality directly, the invariant forms on our coordinate groups have polynomial coefficients over the rationals for the rational Lie algebra basis. The lattice acts by rational affine transformations. One may integrate these forms on rational straight simplices to compute periods. Indeed, in the universal cover one can straighten each lifted singular simplex by affine interpolation of its vertices, after an equivariant choice of rational points replacing the vertices, since both interpolation and the straight homotopy are compatible with the affine deck action. Thus invariant rational cocycles have rational periods. The invariant complex is defined over the rationals, and Nomizu's real isomorphism then gives the rational isomorphism by dimension. For the induced map on fiber homology we use that lattice homomorphisms extend to the simply connected nilpotent Lie groups by Malcev's theorem.

Sweep $d$ by the circle of translations through $C_2$. Its class in degree six vanishes, since the sweep corresponds to wedging with $C_2$. More explicitly the action is induced by the homomorphism from the product of the real line with the Lie group sending $(t,g)$ to $\exp(t C_2)g$. Naturality gives precisely this wedge formula.

We claim that a rational class $b\in H_7(B;\mathbb Q)$ has fiber intersection $d$, with orientations given by base followed by fiber. Let $\alpha$ be the Poincaré dual of $d$ in the fiber. Over the punctured surface the flat bundle is pulled back from the mapping torus of $T$ by a map to the circle representing $\chi$ that is constant on a boundary collar. The invariant class $\alpha$ extends over the mapping torus by the Wang sequence. Pull this extension back. On the boundary it is just the fiber class in the flat trivialization. Under the central clutching it stays the same. Indeed the only possible new Künneth component is the circle class times contraction of $\alpha$ by $C_2$. An invariant representative is obtained by contracting a normalized invariant volume form by $D$ on the twelve-dimensional nilmanifold. The additional contraction vanishes since $C_2\wedge D=0$. This description of the dual follows by pairing against invariant closed forms. Equivalently the mixed component vanishes by the sweep calculation and Poincaré duality. Thus the cohomology class glues to the fiber class on the disk by Mayer–Vietoris. Its Poincaré dual in $B$ is the required $b$.

By Thom's rational realization theorem some positive integer multiple $k b$ is the fundamental class image of a closed oriented smooth seven-manifold mapping to $B$. Fix $k$ once and for all. We may require the source $M$ connected and its map to induce an isomorphism $\pi_1M\to\Lambda$. First join components over paths and add $S^1\times S^6$ summands mapping through circles to get a surjection. Then do surgery on disjoint embedded circles representing a finite set of normal generators of the kernel, which exists by finite presentability. Normal bundles are trivial by orientation, and van Kampen gives the quotient. All maps extend over the surgery traces and the homology class image stays $kb$.

## 3. Detecting full fiber images

Throughout, $G$ will be either $\Gamma$ or $\Lambda$, with fiber $J=H$ or $F$. Call the distinguished triple of fiber letters $(u,b_1,b_2)$ respectively $(Y,X_1,X_2)$ or $(U_1,B_1,B_2)$. Write $d_i=[u,b_i]$.

Consider a homomorphism $\phi:G\to\Gamma$ sending $J$ into $H$. Denote the induced surface homomorphism by $\sigma$ and its degree by $\epsilon$. We record the consequences of the condition that $\phi(J)$ spans $H_{\rm ab}\otimes\mathbb Q$ after projection. Such a subgroup has finite index in $H$, since its commutators also span the central lattice rationally.

For every lifted surface generator $a$ the induced linear map of fiber abelianizations intertwines $T^{\chi(a)}$ and $T^{\chi(\sigma(a))}$. Thus $\chi(\sigma(h))=\chi(\sigma(r))=\chi(\sigma(s_0))=0$. We will need the following implication under either of two additional assumptions.

* The induced surface map has nonzero degree.
* The images of the distinguished triple span the target abelianization.

Under the first assumption, the surface map has degree $\pm1$ by simplicial volume and induces a surjection by the index bound for degree, hence an automorphism by Hopficity. Thus $\chi(\sigma(q))=\pm1$. The commuting $U$ vectors in the $F$ case lie in the fixed plane of $T$ in the target, spanned by $Y,X_1$. Since the commutator pairing on that plane has no two-dimensional isotropic subspace, their span has dimension at most one. In the $H$ case there is only one such letter. Therefore the other commuting block must have span at least two. Two independent commuting abelianization vectors must both belong to $W$ by the commutator formula. It follows that the second block spans $W$ and a first-block letter has nonzero $Y$ coefficient.

Under the second assumption the independent commuting $b_1,b_2$ already span $W$ and $u$ has nonzero first coefficient. In either case the lifts of $h,r,s_0$ sent to $\Gamma$ have trivial noncentral fiber coordinates after writing an image as a fiber element times a word in the standard surface lifts. Indeed their projected characters vanish, so the word in surface lifts acts trivially on $H$. They centralize the full fiber image, whose centralizer in $H$ is its center.

Reduce now the surface relation modulo $\langle c_1\rangle$. The remaining central coordinate $c_2$ is invariant under the monodromy. Changing the lift of $\sigma(q)$ by any fiber element makes no change in the commutator with the image of $h$, since the latter centralizes the fiber. The other three lifts differ from words in standard surface lifts by central fiber coordinates that are central even in the quotient. Consequently the $c_2$ coordinate of $\phi(d_2)$ equals $\epsilon$. Indeed the standard surface lifts modulo $\langle c_1\rangle$ generate the central extension with surface relator $c_2$, the extension class evaluating to one on the surface. Pullback by $\sigma$ evaluates to its degree. There are no additional relations on these lifts since their projection has the surface presentation and $c_2$ has infinite order.

In the first case, for $J=F$, the nonzero value of this coordinate implies that $U_1$ itself has nonzero first coefficient $\lambda$ and $B_2$ has nonzero second horizontal coefficient $b$, with $\lambda b=\epsilon$. The same holds for $H$. Conjugating $b_2$ by $q$ then gives the first horizontal column $b_1$ as $\chi(\sigma(q)) b$ times the first standard horizontal vector. In particular the distinguished triple spans. In the second case the same conjugation identity and independence already imply $b\ne0$ and $\chi(\sigma(q))\ne0$, so $\epsilon=\lambda b\ne0$ and the first case applies. Thus both assumptions lead to the same conclusions, including

$$
\lambda=\pm1,\qquad b=\pm1,\qquad
\epsilon=\pm1,\qquad \det B_0=\pm1
$$

where $B_0$ is the horizontal matrix with columns the two $b_i$ images. The images of $d_i$ have matrix $\lambda B_0$ in the central lattice.

In the $F$ case, the image of $U_2$ on abelianization is a multiple $-n$ of that of $U_1$ because they commute, and $n$ is integral since $\lambda$ is a unit. The relation $[U_2,B_i]=[U_1,A_i]^{-1}$ gives $A_i\mapsto n B_0 e_i$ on abelianization. Here the $A_i$ lie in $W$ because they commute with both $B_i$.

For later use, a nonzero contribution to degree from $N$ or from $M$ automatically puts us in this situation. In fact a map to $N$ of nonzero degree has finite-index image. The projection of the normal nilpotent fiber subgroup to the surface group is then a normal nilpotent subgroup of a finite-index surface group, hence trivial. A nontrivial such subgroup would have a nontrivial central element, so would be cyclic by the cyclic centralizer property, and a cyclic subgroup cannot be normal in a non-elementary surface group. The induced surface endomorphism has finite-index image and must be onto: a proper finite-index subgroup has larger genus and requires more generators. It is an automorphism by Hopficity, hence has degree $\pm1$. The fiber image therefore has finite index in $H$ since it is the intersection of the full image with $H$. For $M$ we use the fixed isomorphism with $\Lambda$.

## 4. The degree formula

A map from $B$ or $N$ inducing a fiber-preserving homomorphism is homotopic to a bundle-respecting map by asphericity of the base and homotopy lifting. Pairing its image of $b$ or $[N]$ against the target orientation gives the surface degree times the evaluation on the fiber intersection class. This follows, for example, by naturality on the base-degree-two quotient of the homology Serre filtration. The target top class has no other filtration piece as the fiber has dimension five. The base-degree-two edge class of $b$ is the invariant fiber class $d$, and that of $[N]$ is the fiber fundamental class.

Under the equivalent conditions of Section 3 a map $N\to N$ has degree

$$
\epsilon\cdot(\lambda\det B_0)\det(\lambda B_0)=\epsilon\lambda .
$$

For a map $M\to N$, compute using $kb$ in the aspherical space $B$. The Lie homology map applied to $D$ yields the same determinant multiplied by $n+n-n=n$. Indeed the terms with $A_1,A_2$ contribute $n$ each and that with $U_2$ contributes $-n$. Central corrections to the noncentral vectors vanish against the two final central factors, and the standard coordinate wedge in $H$ gives its integral fundamental class since a unit cube is a lattice fundamental domain. The degree is therefore

$$
k\epsilon\lambda n.
$$

Every integer $n$ occurs with the standard frame and identity surface map. Take $U_1\mapsto Y$, $U_2\mapsto Y^{-n}$, $B_i\mapsto X_i$, $A_i\mapsto X_i^n$, and define the central images by the brackets. This respects the two-step relations, commutes with the shear and sends $C_2$ to $c_2$, so it extends with the standard surface lifts.

## 5. Accounting for residues modulo the fixed multiplier

Let $A\subseteq\mathbb Z$ be symmetric, c.e. and contain zero. Use the classical integral Diophantine representation theorem to describe by a finite polynomial system the relation

$$
(n,t_1,\ldots,t_{k-1})\in\mathbb Z^k,\qquad
t_j\in\{0,1\},\qquad kn+\sum_j t_j\in A .
$$

The list of bits is empty for $k=1$. This relation is c.e., and the passage from naturals to integers uses differences and four squares. Use variables for circuit wires so the equations consist of constants, additions, equalities and products.

Start with the free product of one main group $\Lambda$ and $k-1$ copies of $\Gamma$. In formulas use $u,b_i$ for the main distinguished triple and $u',b'_i$ for that of a particular additional copy. For each arithmetic variable $v$ adjoin two free letters $P_v,Q_v$. Impose that every fiber generator of every copy and every new free letter commutes with the surface lifts $r,s_0$ of **every** copy. This holds within each individual copy for the original fiber generators. For each additional copy impose

$$
[b_i,b'_j]=1,\qquad [u,u']=1,\qquad
[u,b'_i]=[u',b_i]=[u',b'_i]\qquad (1\le i,j\le2).
$$

Suppose a homomorphism from this group with relations to $\Gamma$ has at least one nonzero summand contribution. The projection of that summand's $r,s_0$ generates a nonabelian subgroup by Section 3. Its centralizer in the surface group is trivial, so all fiber generators and the new letters map into $H$.

If an additional copy contributes nonzero degree, its distinguished triple spans the target abelianization by Section 3. Then the main $b_i$ are horizontal since they commute with both $b'_j$. The relation $[u',b_i]=[u',b'_i]$ gives equality of the horizontal vectors, since $u'$ has nonzero first coordinate. As $u$ commutes with $u'$, its vector is proportional to that of $u'$, and $[u,b'_i]=[u',b'_i]$ makes the proportionality one. Thus the main distinguished triple spans even when the main contribution vanishes. If the main contribution is nonzero this is already known. In all cases Section 3 applies to the main group.

Conversely with a full main triple, the $b'_i$ are horizontal and $u'$ is a multiple $t$ of $u$ on abelianization. From $[u,b'_i]=[u',b_i]$ the two $b'_i$ are the same multiple of the $b_i$. The last equality with $[u',b'_i]$ gives $t=t^2$, hence $t=0$ or $1$. At zero the additional copy cannot contribute by Section 3. At one it has the same distinguished triple on abelianization and consequently the same $\lambda$ and $\epsilon$, the latter being determined by $[u',b'_2]$ modulo $c_1$. Its contribution is $\epsilon\lambda$. Both choices are possible when the main map uses the standard frame, by the trivial and identity maps respectively.

It remains to impose the circuit. Set $C=[u,b_1]$, $E_v=[P_v,b_1]$ and impose

$$
[Q_v,b_1]=1,\qquad [u,Q_v]=E_v.
$$

For the input variables impose $E_n=[u,A_1]$ and $E_{t_j}=[u,b'_1]$ for the corresponding copy. For constants, sums, equalities and products impose respectively

$$
E_v=C^m,\qquad E_v=E_aE_b,\qquad E_v=E_a,\qquad E_v=[P_a,Q_b].
$$

Indeed, with the main triple full, $C$ has infinite order, and $E_v=C^{m_v}$ with $m_v$ the first coordinate of $P_v$ divided by $\lambda=\pm1$. The relations force $Q_v$ horizontal with vector $m_v$ times that of $b_1$. Thus $[P_a,Q_b]=C^{m_am_b}$, and the input relations give precisely the integers in the degree formula. Conversely for the standard main frame one can take $P_v=Y^{m_v}, Q_v=X_1^{m_v}$. These commute with all the indicated surface lifts when each extra map is trivial or the identity. This proves exact realization of the circuit in all cases with nonzero total degree.

## 6. Passing to manifolds

Take the connected sum of $M$, the $k-1$ copies of $N$, and a copy of $S^1\times S^6$ for each new free letter. Map to the classifying space of the quotient group defined by all the relations of Section 5. Perform surgery over that space on disjoint embedded circles for the relators, as in Section 2. This makes the quotient the fundamental group and preserves the image of the fundamental class. All maps to $N$ correspond to homomorphisms to $\Gamma$ up to conjugacy. Their degrees are the sums of the contributions of the original summands, since the pinch onto the wedge induces the free product isomorphism on fundamental groups and sends the fundamental class to the sum. The extra circle summands contribute zero by asphericity.

If some contribution is nonzero the calculation gives total degree $\epsilon\lambda(kn+\sum t_j)$, in $A$ by symmetry. If all vanish, zero belongs to $A$. For any $d\in A$ use Euclidean division by $k$, realize the remainder by that many ones among the $k-1$ bits, and choose a solution of the circuit. The standard main map, the corresponding trivial or identity additional maps and the specified new letters realize $d$. This completes the proof.
