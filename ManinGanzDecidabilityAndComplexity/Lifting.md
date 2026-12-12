# When is unmarked lifting decidable?

## A family with a fixed fibre Postnikov type in every dimension from four on

**Status.** Written proof. All cohomology is integral. Completeness refers to computable many-one reductions.

For a map $p:E\to B$, the **unmarked lifting problem** asks, given $g:T\to B$ on a finite complex, whether $g\simeq pF$ for some $F:T\to E$. The homotopy is part of a witness. Equivalently one asks for a strict lift after fibration replacement. There is no prescribed lift on a subspace.

**Theorem 1.** For every $D\ge4$ there are three fixed finite simply connected complexes $E,B,X$ of dimension $D$ and computable families

$$
p_n:E\longrightarrow B,\qquad g_k:X\longrightarrow B\qquad(n,k\in\mathbb N)
$$

with the following properties.

1. Every $p_n$ has simply connected homotopy fibre. These fibres all have the same integral Postnikov type through degree $D-1$. Every map from a complex of dimension below $D$ to $B$ lifts through every $p_n$.
2. For a fixed c.e.-complete set $K$, if $n\in K$ then $p_n$ has a homotopy section and **every** input lifts, in every dimension. If $n\notin K$ then unmarked lifting through $p_n$ is c.e.-complete already on $g_{2j}$ as $j$ varies.
3. One fixed marking on a single $2$-sphere in $X$ makes lifting through **every** $p_n$ c.e.-complete on those same even inputs.
4. For a standard enumeration $(W_i)$ of c.e. sets, $g_{2j+1}$ lifts through $p_{2i}$ exactly when $j\in W_i$. In particular the index set of $i$ for which lifting is decidable on this odd line is $\Sigma^0_3$-complete.

The parameters enter affinely in the specified pullbacks of cohomology generators. Maps between fixed finite complexes are encoded using subdivisions as needed. Part 4 concerns the parameter language in $j$. The unrestricted problems at these even indices are all c.e.-complete.

Thus there is no algorithm deciding, from a map of these fixed spaces, whether its unmarked lifting problem is decidable, even under the promise of the two alternatives in part 2. This also holds if the decision problem being classified is restricted to source dimension $D$. The common fibre type is an ordinary Postnikov type. The fibrations **over the base** can differ.

The distinction matters in the setting of [Manin's lifting question, §1.4](https://arxiv.org/abs/2007.10632). Earlier undecidability results include the [extension constructions of Čadek et al.](https://arxiv.org/abs/1302.2370) and the [lifting constructions for immersions of Manin and Weinberger](https://arxiv.org/abs/1812.09413). The [Manin–Ganz extension cutoff](https://hexagonmath.org/2612.00484v2) treats extension with boundary data. Here a section can make all unmarked instances positive while the very same map remains hard with a fixed boundary condition.

## 1. Two arithmetic inputs

Let $H$ be the halting set, let $K=\{2i+1:i\in H\}$, and take a c.e. relation $U$ satisfying

$$
U(n,2j)\iff j\in H,\qquad
U(2i,2j+1)\iff j\in W_i,\qquad
U(2i+1,2j+1)\iff\mathrm{false}.
$$

We use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf) twice. Passing from nonnegative to integer witnesses is possible by the four-squares theorem.

* There is a finite list $P$ of homogeneous quadratic forms with
  $n\in K\iff \exists m\in\mathbb Z^r,\ m_1=n,\ P(1,m)=0$ for $n\ge0$. Introduce variables for the intermediate values of a polynomial circuit and homogenize the gate equations with the first coordinate.
* There are symmetric integral matrices $A_\ell$ of a common size $q$ and three linearly independent vectors $C,T,N\in\mathbb Z^L$, with $T,N$ even, such that

$$
 U(n,k)\iff \exists y\in\mathbb Z^q,\quad
 (y^\top A_\ell y)_{\ell=1}^L=C+kT+nN .
 \tag{1}
$$

Indeed, introduce internal variables for the inputs $k,n$, with separate equations setting those variables equal to the inputs. Use a coordinate $y_0$ with $y_0^2=1$. Homogenize every internal gate using $y_0$ and impose $y_k y_0=k,\ y_n y_0=n$ on the two input coordinates. Dividing all coordinates by $y_0=\pm1$ recovers a solution. Double the equations to make all off-diagonal matrix entries integral. The three displayed normalization and input equations certify column independence.

## 2. A finite model for cohomology equations

Put $d=D-2$. Use left coordinates of degree $2$ and right coordinates of degree $d$. Let $M$ be a finite product of the corresponding integral Eilenberg–Mac Lane spaces. Given $l$ bilinear cup equations $Q=0$ in degree $D$, let $E_\infty$ be the homotopy fibre of their representing map $M\to K(\mathbb Z^l,D)$. A tuple on any CW complex comes from a map to $E_\infty$ exactly when these equations vanish. This follows by choosing a nullhomotopy of the composite with the representing map.

Let $B_\infty$ be another product of such spaces and $L_n:M\to B_\infty$ a split projection in integral coordinates, possibly after a change of basis. Write $p_n^\infty$ for its composite with $E_\infty\to M$. We record carefully how to pass to finite spaces without adding unintended obstructions.

Choose finite-type CW models and take their $D$-skeleta $E_0,B$ for $E_\infty,B_\infty$. Here we use the standard finite-type theorem for simply connected spaces with finitely generated homotopy in each degree. It applies by the homotopy exact sequence. Attach to $E_0$ by wedge a fixed finite list of $D$-spheres, obtaining $E$. Map the spheres to a generating set of $\pi_D B$, finitely generated by Serre's theorem. On $E_0$ take a cellular approximation into $B$ of $p_n^\infty|_{E_0}$. Call the resulting map $p_n$. Thus $\pi_D p_n$ is onto. The comparison $E\to E_\infty$ collapses the extra spheres. The comparison square commutes up to homotopy since $\pi_D B_\infty=0$.

For every $g:S\to B$ with $\dim S\le D$ we have

$$
g\text{ lifts through }p_n
\iff
\exists\text{ tuple on }S\text{ with }Q=0
\text{ and }L_n(\text{tuple})=g^*(\text{base coordinates}).
\tag{2}
$$

Necessity follows from the comparison square. For sufficiency realize the tuple in $E_\infty$ and approximate into $E_0$. The composite and $g$ become homotopic in $B_\infty$. On the $(D-1)$-skeleton of $S$ this homotopy can be taken in $B$ by relative cellular approximation. Over each remaining $D$-cell the obstruction to finishing that homotopy is a sphere in $\pi_D B$, obtained from the boundary of the cell times an interval together with the two ends. Pinch a small ball inside the cell and change the map into $E$ by a preimage sphere with the cancelling sign. This adjusts exactly that obstruction. The changes have disjoint interiors, so the homotopy extends. The same argument works relative to a prescribed subcomplex when the tuple realization and the initial comparison homotopy respect it.

The fibre comparison induces isomorphisms through degree $D-1$. Indeed the two space comparisons induce isomorphisms below $D$, and the incoming connecting maps from degree $D$ of each base are zero by surjectivity for $p_n$ and vanishing for $B_\infty$. Apply the homotopy exact sequences. The homotopy fibre of $p_n^\infty$ is the homotopy fibre of $Q$ restricted to $\ker L_n$, by taking homotopy pullbacks in stages. Here the kernel denotes the product of Eilenberg–Mac Lane spaces in split kernel coordinates.

**Effectivity for fixed spaces.** The finite skeleta may be replaced by fixed homotopy equivalent finite simplicial models of the same dimension, using simplicial approximations of attaching maps and mapping cylinders. Fix these models, representatives of the finitely many coordinate classes, and the extra sphere maps once. To compute the restriction of $p_n$ to $E_0$, enumerate simplicial maps on subdivisions into $B$ until the required pullbacks agree in cohomology. This terminates by cellular approximation. These tests characterize its composite into $B_\infty$, which is all the argument uses. The wedge maps can be based by using a common vertex and based approximations. The same enumeration computes the $g_k$. These are existence statements about computable families for each fixed $D$ and require no algorithm to recognize arbitrary CW models.

## 3. The maps

The base has left coordinates $z,a,b$ and right coordinate $\zeta$. For $D=4$ use only three base coordinates and put $\zeta=z$ throughout, including in the total space. The left coordinates of $M$ are

$$
 z,b,u,v,c,w,s,x_1,\ldots,x_r .
$$

The right coordinates are $\zeta,\widehat c,\widehat w,\widehat s,\widehat x_1,\ldots,\widehat x_r$, subject to the convention on $\zeta$. In $L_n$ retain $z,b,\zeta$ and set

$$
a=u-3nv-nb .
\tag{3}
$$

Require the following equations in degree $D$, writing products for cups.

$$
\begin{aligned}
 q\zeta &= z\widehat q &&(q=c,w,s,x_1,\ldots,x_r),\\
 s\widehat s &=s\zeta,\qquad & P^\flat((s,x),(\widehat s,\widehat x))&=0,\\
 v(\zeta-\widehat s)&=0, & c\widehat s&=0,\\
 u\zeta&=3v\widehat x_1+v\widehat s+c\zeta,\\
 w\widehat w&=2c\widehat c, & w\widehat c&=0 .
\end{aligned}
\tag{4}
$$

For $P^\flat$ replace each monomial $q_iq_j$ with $q_i\widehat q_j$ in a fixed ordering. This specifies $Q$.

In kernel coordinates $z=b=\zeta=0$ and $u=3nv$. The only occurrence of $u$ in (4) is multiplied by $\zeta$. Consequently the restricted equations are independent of $n$. The fibre comparison in Section 2 proves the fixed Postnikov assertion. Simple connectivity follows from the split projection on $\pi_2$ and simple connectivity of both spaces. In dimensions below $D$ all equations vanish for dimensional reasons, giving lifts by (2).

Suppose $n\in K$ and take a witness $m$ from Section 1. On $B$ itself put

$$
\begin{gathered}
s=z,\quad \widehat s=\zeta,\quad x_i=m_i z,\quad \widehat x_i=m_i\zeta,\\
v=a+nb,\qquad u=(3n+1)v,\qquad
c=w=\widehat c=\widehat w=0.
\end{gathered}
$$

Equations (3) and (4) hold, so (2) applied to the identity gives a homotopy section.

## 4. The fixed source and the converse

Let $V$ be free with basis $e,t,h$ and $q$ further basis elements spanning $Y=\mathbb Z^q$. Build $X$ with left group $\mathbb Z z\oplus V$, right group $\mathbb Z\zeta\oplus\widehat V$, and top group

$$
\mathbb Z(z\zeta)\ \oplus\ V\ \oplus\ \mathbb Z^L.
$$

The copy of $V$ in top degree records $r\zeta=z\widehat r=r$ for $r\in V$. The product $r\widehat r'$ on $V$ is the symmetric bilinear map $J$ into the final summand defined by

$$
 J(e,e)=C,\quad J(e,t)=T/2,\quad J(e,h)=N/2,\quad
 J(y,y')=(2y^\top A_\ell y')_\ell .
$$

All other basis pairs vanish apart from symmetry. For $D=4$ the two groups coincide and the displayed table is symmetric.

Here is a direct realization. Take the wedge of spheres for the left and right bases, identifying the two lists for $D=4$. For each top coordinate attach one $D$-cell by the sum of the indicated multiples of the attaching maps of $S^2\times S^d$ on the corresponding pairs of wedge factors. In dimension four use each off-diagonal pair once and use the Hopf map for diagonal entries. To see the cup coefficients directly, map the wedge into the product of Eilenberg–Mac Lane spaces classifying its coordinate classes. It extends across each top cell, and the top-cell evaluation of a cup product is additive in the attaching map. Indeed relative homotopy classes for this product relative to the wedge in degree $D$ identify with $\pi_{D-1}$ of the wedge since the product has $\pi_D=\pi_{D-1}=0$. Pair their relative Hurewicz images with the unique relative lifts of the cup classes, using vanishing of wedge cohomology in degrees $D-1,D$. The individual evaluations are the product-of-spheres and $\mathbb{CP}^2$ calculations. This proves the table, with orientations chosen accordingly.

Choose $g_k$ by pulling the base coordinates back to

$$
 z,\qquad a=e+kt,\qquad b=h,\qquad \zeta .
$$

In the table of $X$, the equations $q\zeta=z\widehat q$ identify the two coefficient vectors exactly. In particular multiplication by $\zeta$ on the left group is injective. Write $s=\lambda z+r$ with $r\in V$. The first two summands of $s\widehat s=s\zeta$ give $\lambda^2=\lambda$ and $(2\lambda-1)r=0$. Hence $s=z$ or $s=0$.

**Case $s=z$.** We get $c=0$. Write $x_i=m_i z+r_i$. The coefficient of $z\zeta$ in the polynomial equations gives $P(1,m)=0$. Substituting (3) into the equation for $u\zeta$ gives

$$
(e+kt+nh)\zeta=(1+3m_1-3n)v\zeta+3v\widehat r_1 .
$$

The coefficient of $z\zeta$ forces the $z$-coordinate of $v$ to vanish, since $1+3m_1-3n$ is nonzero. The final term now lies entirely in $\mathbb Z^L$. Comparing the $e$-coordinate in the middle summand gives $1=(1+3m_1-3n)v_e$. The only integer unit congruent to $1$ modulo $3$ is $1$. Thus $m_1=n$ and $n\in K$.

**Case $s=0$.** We get $v=0$ and $c=u=e+kt+nh$. In $w\widehat c=0$ the middle summand forces $w_z=0$. Writing the remaining first three coordinates as $\alpha,\beta,\gamma$, the last summand gives

$$
\alpha C+(\beta+k\alpha)T/2+(\gamma+n\alpha)N/2=0.
$$

Independence forces all three to vanish. Thus $w=y\in Y$, and $w\widehat w=2c\widehat c$ gives exactly (1) after cancelling the common factor of two. Conversely any solution of (1) gives this branch by setting $w=y$, taking all $x_i=0$ and using the corresponding right coordinates. Homogeneity gives $P^\flat=0$.

This proves

$$
g_k\text{ lifts through }p_n \iff n\in K\ \lor\ U(n,k).
\tag{5}
$$

## 5. One sphere and the two index sets

On the $z$-sphere of $X$ prescribe the map to $E$ with coordinate $z=1$ and all other independent coordinates zero. Such a map exists by the construction through degree two. Its projection agrees up to homotopy with every $g_k$ on this sphere. Choose a fixed comparison map on the sphere into $B$. The representatives of $g_k$ can agree with it by homotopy extension. For strict agreement with the projection too, include the sphere into $E_0$ by adjoining the mapping cylinder of its prescribed map, then use homotopy extension for $p_n$. This fixed replacement does not increase dimension. Equivalently use a specified comparison homotopy. The marking excludes $s=z$.

For the converse with the marking, the solution in the zero branch has precisely the prescribed coordinates on the sphere. Its restriction is therefore homotopic to the prescribed map in $E$ by the isomorphism on $\pi_2$ with the coordinate space. Use homotopy extension to make it equal. The comparison homotopy into $B_\infty$ can be chosen with the given track on the sphere. For each degree $j$ of a base coordinate, the ambiguity of tracks on the sphere is $H^{j-1}(S^2)$, which vanishes except when $j=3$. For $j=3$ any difference extends from the sphere to $X$ since $H^2(X)\to H^2(S^2)$ is onto. Modify the comparison homotopy by that loop, then use homotopy extension. The top-cell corrections in (2) leave the sphere fixed. Thus the marked condition is precisely $U(n,k)$.

The even inputs now give the required hardness. Positive instances are c.e. by enumerating simplicial witnesses and homotopies on subdivisions, including relative ones. Equation (5) and the section prove that the set of indices with decidable unmarked lifting in this family is exactly $K$. For even indices the odd input language is exactly $W_i$. The [classical index-set theorem for REC](https://bimsa.net/doc/notes/12624.pdf) therefore gives $\Sigma^0_3$-completeness of deciding recursiveness on this line. This last assertion is separate from the c.e.-complete index set for the unrestricted family.

## 6. Closed manifolds with a fixed source

**Theorem 2.** There are fixed closed simply connected PL manifolds $M_X,M_E,M_B$ of dimensions $9,9,14$ respectively, and a computable sequence $P_n:M_E\to M_B$, for which deciding surjectivity of

$$
(P_n)_*:[M_X,M_E]\longrightarrow [M_X,M_B]
$$

is c.e.-complete in $n$. Whenever it fails, membership in the image is c.e.-complete on maps given by simplicial representatives. The same index set therefore decides whether the image membership problem is decidable. The homotopy fibres of $P_n$ have the same simply connected $3$-type.

**Proof.** Use $D=4$. For a finite complex $T$ of dimension four take a PL embedding in $\mathbb R^m$ by general position, $m\ge10$, and let $M_T$ be the boundary of a compact [regular neighborhood](https://people.math.harvard.edu/~lurie/281notes/Lecture34-Part3.pdf) $N_T$. Write $r_T:M_T\to T$ for inclusion followed by retraction. For any finite $S$ with $\dim S+1+4<m$, the induced map

$$
[S,M_T]\longrightarrow [S,T]
$$

is bijective. Indeed maps into $N_T$ and homotopies between them can be moved off $T$ by relative PL general position, and $N_T\setminus T$ retracts to its boundary by the regular neighborhood mapping cylinder description. The same argument works based. Thus $M_T$ is connected and simply connected, $r_T$ induces isomorphisms on homotopy groups through degree four, and there is a homotopy right inverse $i_T:T\to M_T$ by taking $S=T$.

Use $m=10$ for $X,E$ and $m=15$ for $B$. Take fixed simplicial representatives allowing subdivision and put

$$
P_n=i_B p_n r_E,\qquad G_k=i_B g_k r_X.
$$

The fibre conclusion follows by the homotopy exact sequences and the isomorphisms through degree four. A lift of $g_k$ gives one of $G_k$ by composing with $i_E$ and $r_X$. Conversely if $P_nF\simeq G_k$, then $r_E F i_X$ lifts $g_k$, by composing the relation with $r_B$ and $i_X$.

For $n\in K$ let $\sigma$ be a homotopy section of $p_n$. Any $G:M_X\to M_B$ is homotopic to $i_B r_B G$ since $9+1+4<15$. It therefore lifts by $i_E\sigma r_B G$. For $n\notin K$, the even probes $G_{2j}$ encode $H$ by (5), proving both failure of surjectivity and completeness. Here the all-positive conclusion concerns the fixed source $M_X$. It does not require a section of $P_n$ over the entire manifold $M_B$. $\square$
