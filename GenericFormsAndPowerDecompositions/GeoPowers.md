# One point short of a complete intersection

## Irreducible fibers, explicit Seshadri bounds and identifiability of powers

Work over the complex numbers. Let $m\ge2$ and $k\ge3$. Put
$$
 a=m-1,\qquad s=ak-m-1=a(k-1)-2,\qquad \delta=k^a,
 \qquad g=1+s\delta/2,\qquad N=2g+\delta,\qquad b=N(N+1)/2 .
$$

**Theorem.** The following statements hold.

1. For a general $m$-dimensional space of degree-$k$ forms on $\mathbb P^m$, **every** hyperplane in the space cuts out an integral curve.
2. For $k^m-1$ general points of $\mathbb P^m$ the ordinary multipoint Seshadri constant of $\mathcal O(1)$ is at least $b/(kb-1)>1/k$. The bound already holds after deleting any one point from a general complete intersection of $m$ forms of degree $k$.
3. Let $1\le r<k^m$. If
$$
 d> \max\{r,\ b[k(m+1)-m-2]-m-1\},
$$
a general sum $\sum_{i=1}^r f_i^k$ of powers of degree-$d$ forms in $m+1$ variables has a unique such presentation up to permutation and multiplication of each summand's base by a $k$-th root of unity. The closure of these sums has affine dimension $r\binom{d+m}{m}$.

The range in the third assertion covers every subgeneric rank once $d$ is large for fixed $m,k$. Indeed the ratio $\binom{kd+m}{m}/\binom{d+m}{m}$ tends to $k^m$, and [Fröberg, Ottaviani and Shapiro](https://arxiv.org/abs/1112.1371) give the upper bound $k^m$ on generic rank. See also [Brosch and Shapiro](https://arxiv.org/abs/2612.09441) on maximal rank and [Waring identifiability for powers of forms via degenerations](https://doi.org/10.1112/plms.12579) on identifiability. Our bound on $d$ is designed for uniformity, with no attempt to make it small.

The central argument is a dimension estimate. If a fiber splits, its two pieces must meet along a scheme which fails to impose independent conditions in degree $s$. The number of free parameters for changing the fiber would force the opposite by a determinant argument. Working with schemes lets us treat all contacts, including nontransverse intersections on singular components.

## 1. The curves and their base points

Choose general forms $F_1,\ldots,F_m$ of degree $k$ with reduced transverse base locus $P$ of size $k^m$. Every subset of at most $m+1$ points is linearly independent. Indeed a minimal dependent set of $t\le m+1$ distinct points has dimension of parameters strictly less than $mt$, since dependence is a proper closed condition. It imposes $t$ independent conditions on each form. To separate any one point, split the others into two nonempty proper groups. Neither group spans that point by minimal dependence. Use the product of two separating hyperplanes times a suitable form of degree $k-2$. Incidence and the finitely many choices of $t$ give the assertion.

Any hyperplane of forms is spanned, after renumbering, by
$$
                         G_i=F_i-\lambda_i F_m,\qquad 1\le i\le a .
$$
They cut out a complete intersection curve $C$, since adjoining $F_m$ leaves only finitely many points. It is smooth at the base points. Every component meets $F_m=0$, hence is generically reduced, and the whole curve is reduced by Cohen–Macaulayness. A component of degree $e$ contains $ke$ distinct base points by transversality. It spans dimension at least $\min(m,ke-1)$ and at most $e$ by the elementary degree bound on a nondegenerate curve. As $k\ge3$, every component spans $\mathbb P^m$.

Suppose contrary to assertion 1 that for a general tuple some such curve splits as $C=A\cup B$ into nonempty unions of components with none in common. We may work at a general member of a family of these splittings dominating the parameter space of tuples. Here are details about this use of generality. Relative Hilbert schemes for the two subschemes and the parameters $\lambda$ describe the choices, with the conditions of reducedness, lack of common components and equality of the union with $C$ imposed constructibly by stratification and flatness. Alternatively choose a splitting at the geometric generic tuple and spread it over a finite extension of the function field, shrinking the base so that the families are flat and have the stated properties. By generic smoothness an arbitrary perturbation of the $F_i$ lifts to first order in the family at a general point. This argument applies at the geometric generic tuple, which suffices since geometric integrality in the flat projective family of complete intersections is open and the parameter of hyperplanes is projective.

Put $Z=A\cap B$ scheme-theoretically. This finite scheme fails to impose independent conditions on degree-$s$ forms. Indeed adjunction gives $\omega_C=\mathcal O_C(s)$, and
$$
                \mathcal I_{Z/C}(s)=\omega_A\oplus\omega_B
$$
with pushforwards understood. To see this, the ideals of $A$ and $B$ on $C$ sum directly and each is the annihilator of the other since $C$ is reduced. Apply duality for the finite closed immersions into $C$ to identify $\operatorname{Hom}_{\mathcal O_C}(\mathcal O_A,\omega_C)$ and its counterpart for $B$. By Serre duality $h^1(\mathcal I_{Z/C}(s))\ge2$ while $h^1(\mathcal O_C(s))=1$ since the complete intersection curve is connected. The restriction to $Z$ therefore fails to be onto even from $H^0(C,\mathcal O_C(s))$.

## 2. A determinant supported on the intersection

On $A$ let $\mathcal M$ be the cokernel of
$$
 \mathcal{H}om(\mathcal I_{A/\mathbb P^m},\mathcal O_A)(-k)
               \longrightarrow \mathcal O_A^a,\qquad
                \phi\longmapsto(\phi(G_j))_j .
$$
It has finite support in $Z$, since away from $B$ the $G_j$ are local complete intersection equations of $A$. We need the scheme inclusion
$$
                     \operatorname{Fitt}_0(\mathcal M)
                            \subseteq\mathcal I_{Z/A}.                 \tag{1}
$$

Work locally in a regular ambient ring $S$ with twists trivialized, and write $I,J$ for the ideals of $A,B$. Put $Q=S/I$ and $D=S/(G_1,\ldots,G_a)=S/(I\cap J)$. Any $a$ homomorphisms $I\to Q$ are classes in $\operatorname{Ext}^1_S(Q,Q)$ by the defining exact sequence. Their Yoneda product yields a class in $\operatorname{Ext}^a_S(Q,Q)$. Pull it back along $D\to Q$ to
$$
                       \operatorname{Ext}^a_S(D,Q)=Q ,
$$
using the ordered Koszul resolution. Its value is the determinant of the $a$ rows $(\phi(G_j))_j$, up to a common sign. Indeed this holds at the generic point of each component of $A$, where $D=Q$ and the product in the complete intersection Ext algebra is exterior multiplication. This last identity follows by lifting the coordinate functionals to contractions on the Koszul complex. The equality extends because $Q$ is reduced.

Each class of $\operatorname{Ext}^a_S(Q,Q)$ lifts to $\operatorname{Ext}^a_S(Q,S)$ since $Q$ is Cohen–Macaulay of codimension $a$ and hence has projective dimension $a$. Here reduced pure curves are Cohen–Macaulay. The pullback of the lift to $\operatorname{Ext}^a_S(D,S)=D$ is annihilated by $I$, since the original class is. The annihilator is $J/(I\cap J)$ by reducedness and absence of common components. Reducing to $Q$ gives a member of $(I+J)/I$. This proves (1) for every determinant without any smoothness requirement on $A$.

## 3. First variations force too few conditions

Let $R$ be the homogeneous coordinate ring of the ambient projective space and $R_j$ its degree-$j$ forms. Write $v_i$ for the images in $\mathcal M$ of the coordinate vectors of $\mathcal O_A^a$. By the lifting of arbitrary perturbations in Section 1,
$$
              \dim\sum_i R_k v_i\le a                              \tag{2}
$$
inside $H^0(\mathcal M(k))$. Indeed vary the first $a$ forms with $F_m$ fixed. Since the equations still vanish on a first-order deformation of $A$, their variations modulo $I$ are values of a homomorphism $\mathcal I_A\to\mathcal O_A$, up to sign. Locally this follows by writing lifts of the generators in the flat deformed ideal and taking the first-order coefficients modulo $I$. Thus the classes of arbitrary variations can be canceled by changing the $a$ numbers $\lambda_i$, which gives (2).

Choose a linear form $L$ avoiding the support of $\mathcal M$. Multiplication by $L^{k-1}$ is injective on its sections, so $\dim\sum_i R_1 v_i\le a$. Define
$$
 U_i=\{\ell\in R_1:\ \ell v_i\in\sum_{j<i}R_1v_j\},\qquad
 t_i=\operatorname{codim}_{R_1}U_i .
$$
Then $\sum_i t_i\le a$. For any $\ell_i\in U_i$ the defining relations furnish a triangular matrix of relations with diagonal entries $\ell_i$. Hence by (1)
$$
                             U_1 U_2\cdots U_a\subseteq (I_Z)_a .    \tag{3}
$$
Here products denote spans. We may now reorder these spaces so that $t_1\ge\cdots\ge t_a$.

For each $i$, the zero set of $U_i$ is a proper linear subspace of dimension $t_i-1$, interpreted as empty when $t_i=0$. It meets $C$ in at most finitely many points by nondegeneracy of every component. Choose a new general linear form $L'$ missing all these intersections and $Z$. Modulo $U_i,L'$ there are $u_i=\max(0,t_i-1)$ variables and the images of the $G_j$ have no common projective zero. Consequently they contain a regular sequence of $u_i$ degree-$k$ forms by general linear combinations. The quotient by this sequence vanishes above degree $u_i(k-1)$ by the complete intersection Hilbert series. Equivalently in $R/(G_1,\ldots,G_a,L')$ every form in degree at least $u_i(k-1)+1$ belongs to the ideal generated by $U_i$.

Since $t_i\le a-i+1$,
$$
                  i+u_i(k-1)\le 1+(a-1)(k-1)\le s+1 .
$$
We can therefore extract linear factors successively from $U_1,\ldots,U_a$ in degree $s+1$, with sums allowed. By (3) this gives
$$
                         (R/(I_Z,L'))_{s+1}=0 .
$$
It follows that the Hilbert function of $Z$ has reached its length by degree $s$, since multiplication by $L'$ is injective on $R/I_Z$ and the quotient vanishes in all subsequent degrees. This contradicts Section 1. All fibers are integral, as claimed.

## 4. Positivity after deleting one point

Blow up $P$ to obtain $X$, with hyperplane pullback $H$ and exceptional divisors $E_i$. Fix one $E=E_i$. The morphism
$$
            f:X\to\mathbb P^a,\qquad h=f^*\mathcal O(1)=kH-\sum E_i
$$
is given by the $F_i$. Its fibers are the curves studied above. Indeed the graph is the incidence space where the vector of forms is proportional to the target vector, as one sees locally at each base point in the coordinates given by the forms. Each exceptional divisor is a section. Flatness follows by equidimensionality and smoothness of source and target. Every fiber is integral of degree $\delta$ and arithmetic genus $g$ by adjunction.

On each fiber $NE-H$ has degree $2g$, so it has zero first cohomology and is globally generated. Indeed even after tensoring with the ideal of a point the resulting torsion-free rank-one sheaf has degree $2g-1$ and cannot admit a nonzero map to the dualizing bundle of degree $2g-2$, since such a map would inject. Apply Serre duality. By base change $\mathcal K=f_*\mathcal O_X(NE-H)$ is a vector bundle and its pullback generates $\mathcal O_X(NE-H)$.

Restriction to the multiple section gives
$$
 0\to\mathcal K\to\mathcal J=f_*\mathcal O_{NE}(NE-H)
                  \to\mathcal B=R^1 f_*\mathcal O_X(-H)\to0 .
$$
Indeed $-H$ has negative degree on integral fibers, so has zero direct image and constant first cohomology dimension. The bundle $\mathcal J$ has successive filtration quotients $\mathcal O(-i)$ for $i=1,\ldots,N$ in that order, by increasing the multiple of $E$ since $H$ restricts trivially to $E$ and its normal bundle is $\mathcal O(-1)$. These extensions split as $H^1(\mathbb P^a,\mathcal O(i-j))=0$ for $j<i$. Thus $\mathcal J^\vee$ is generated by global sections and $\det\mathcal J=\mathcal O(-b)$.

Relative duality and the canonical divisor formula give
$$
        \omega_{X/\mathbb P^a}=\mathcal O_X(sH+h),\qquad
        \mathcal B^\vee=f_*\mathcal O_X((s+1)H+h).
$$
Thus $\mathcal B^\vee(-1)$ is globally generated. Indeed the sections in degree $s+1$ on each fiber lift to ambient forms by the complete intersection resolution, and base change applies by fiberwise duality. As $\operatorname{rank}\mathcal B=g-1+\delta\ge1$, also $(\det\mathcal B^\vee)(-1)$ is globally generated. Now $\mathcal K^\vee$ is a quotient of $\mathcal J^\vee$ and
$$
         \mathcal K(b-1)\simeq
        \bigwedge^{\operatorname{rank}\mathcal K-1}\mathcal K^\vee
                    \otimes(\det\mathcal B^\vee)(-1).
$$
Consequently $(b-1)h+NE-H$ is globally generated.

On the blowup $Y$ at all points except the chosen one put $D=kH-\sum_{E_i\ne E}E_i$. Its pullback is $h+E$. The pullback of $(b-1)D-H$ differs from the generated divisor above by $(b-1-N)E$, effective since $N\ge3$. Thus the pullback has nonnegative intersection with curves outside $E$, and degree zero on curves inside $E$. This proves that $(b-1)D-H$ is nef. Also $D$ is ample by Nakai–Moishezon. Indeed a positive multiple is the sum of this nef divisor and $H$, whose top power is positive on subvarieties outside the exceptional divisors. On each exceptional divisor $D$ restricts to $\mathcal O(1)$. Hence $bD-H$ is ample and stays ample on a Zariski open set of point configurations. Dividing by $kb-1$ gives the asserted lower bound on the Seshadri constant.

## 5. Independent tangent spaces with one degree to spare

Put $q=k-1$. For general $f_i\in R_d$ we claim that
$$
              (R_{d+1})^r\to R_{kd+1},\qquad
                   (u_i)\mapsto\sum_i f_i^q u_i                       \tag{4}
$$
is injective. By openness and deletion take $r=k^m-1$ and $f_i=L_i^d$, where $L_i$ correspond to the points blown up on $Y$ in the dual projective space. The differential pairing transposes (4) to testing all Taylor coefficients through order $d+1$ at these points, up to invertible changes of coordinates and factorials. Indeed in coordinates with $L_i=X_0$ its summand tests coefficients of monomials with total degree at most $d+1$ in the other variables.

Surjectivity of jet evaluation follows from
$$
         H^1(Y,\mathcal O_Y((kd+1)H-(d+2)\sum E_i))=0
$$
with the sum now over exceptional divisors on $Y$. The direct image is the twist by $kd+1$ of the ideal of the indicated fat points by the description of point blowups, and its first cohomology injects into that upstairs. Subtracting the canonical divisor from the displayed divisor gives
$$
                   (d+m+1)D-[k(m+1)-m-2]H ,
$$
ample by Section 4 and the bound on $d$. Kodaira vanishing proves (4).

Put $W=\langle f_i^q\rangle$. Injectivity persists in all lower coefficient degrees by monomial multiplication. Therefore
$$
                    \{v\in R_{qd}:v R_d\subseteq W R_d\}=W .         \tag{5}
$$
Indeed if $v R_j\subseteq W R_j$ for $1\le j\le d$, take $u\in R_{j-1}$ and write $vuX_l=\sum_i f_i^q a_{il}$. After multiplying by $X_h$ and interchanging $l,h$, independence in coefficient degree $j+1$ gives $X_h a_{il}=X_l a_{ih}$. Hence $a_{il}=X_l b_i$ for coefficients independent of $l$. Cancel to obtain $vu\in W R_{j-1}$ and descend to $j=0$.

## 6. Recovery

For general $f_i$ the only nonzero $q$-th powers in $W$ are multiples of individual $f_i^q$. It suffices to rule out combinations with at least two terms after restriction to a fixed line. These restrictions are general binary forms $p_i$ of degree $d$, and their $q$-th powers are independent, as seen by specializing to powers of distinct linear forms and using the Vandermonde determinant. Normalize a putative combination to
$$
                       h^q-p_1^q=\sum_{i=2}^r c_i p_i^q\ne0 .
$$
For fixed right side, each of $h-p_1$ and $h-\zeta p_1$ for a nontrivial $q$-th root of unity $\zeta$ is one of finitely many divisors up to scale. Hence the possible $p_1$ have dimension at most two. Allowing the coefficients to vary uses at most $r-1$ more parameters, still less than $d+1$. This excludes the combination for general tuples, including after any permutation.

The differential of the sum map at a general tuple has image $WR_d$ and full source rank. In characteristic zero the closure of the sums thus has the asserted dimension, and at a general sum its affine tangent space is $WR_d$. For any other presentation by $r$ terms, varying one base $g_i$ shows $g_i^q R_d\subseteq WR_d$. By (5) and the preceding paragraph each nonzero $g_i$ is proportional to some $f_j$. Since the $f_j^k$ are independent by (4) in coefficient degree $d$, each occurs once and the proportionality constants have $k$-th power one. This proves assertion 3.

## Scope

The strict bound in Section 4 has explicit parameters for all $k\ge3$ and $m\ge2$. It does not assert equality at the volume bound $(k^m-1)^{-1/m}$. Qualitative results on maximal multipoint Seshadri constants for sufficiently many points, including OpenAI's *Maximal Multipoint Seshadri Constants in Higher Dimensions* (October 2026), address a different range and are not used in the proof. The argument for integral fibers needs $k\ge3$. Sums of squares have orthogonal symmetries and call for a separate [identifiability statement](GeoIdentifiability.md).
