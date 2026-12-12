# Arbitrary incidence under dominant morphisms on one punctured projective model

## 1. Results

Let $R\subseteq\mathbb N^2$ be any computably enumerable relation. All varieties and families below are defined over $\mathbb Q$ and all assertions on morphisms hold over every field of characteristic zero.

**Theorem A.** There is a smooth geometrically integral projective variety $X$, with a divisor $D$ isomorphic to a projective space, and two smooth families of open subvarieties of $X$ parametrized by the affine line. At nonnegative integer parameters their fibres are
$$
 U_i=X\setminus Z_i,\qquad V_j=X\setminus\{p_j\}.
$$
Here $Z_i$ is a smooth geometrically integral quartic hypersurface of $D$, of codimension two in $X$. All $Z_i$ are translates of one such quartic by powers of one unipotent projective transformation of $D$. The points $p_j$ lie on one fixed projective line in $D$. The following describe **all dominant morphisms** among these varieties.

* There is a dominant morphism $U_i\to V_j$ exactly when $(i,j)\in R$.
* Apart from these arrows there are only identities.
* Every dominant morphism is an open immersion and extends uniquely to an automorphism of $X$.

There is no supplied action on points or divisors in the decision problem. Even the existence of any dominant morphism from a fixed smooth quasi-projective variety to the complement of a single varying rational point of a fixed smooth projective variety can be computably enumerable complete. The target can instead be fixed by using the other parameter. The same lower bounds hold for the existence of any open immersion, since these varieties have the same dimension. All the opens agree outside codimension at least two in the common projective model. Their rings of regular functions consist of constants by normality.

**Theorem B.** There is also a fixed smooth projective variety $X$ on which all dominant endomorphisms are automorphisms forming a free abelian group of finite rank, with the following properties.

1. For any prescribed computably enumerable $W\subseteq\mathbb N$, with $X$ chosen for $W$, there is a computable sequence of endomorphisms $g_n$ with common image and common constant square. Some dominant endomorphism $f$ satisfies $f(x)\ne g_n(x)$ at every geometric point $x$ if and only if $n\in W$.
2. On such a fixed $X$ there is a **single** endomorphism $g$ with constant square for which every dominant endomorphism $f$ has finitely many transverse coincidences with $g$, yet membership in the set of possible geometric coincidence counts is computably enumerable complete.

For the second assertion one may equivalently ask about fixed point counts among $f^{-1}g$. The first assertion replaces simultaneous avoidance conditions in [the earlier paper on coincidence spectra](https://github.com/Dugongue/MathProofs/blob/e966aae6c6ef8e4544cdd0d1228aedc8d04b01b2/ManinGanzProjectiveMorphisms/Dominance.md) by comparison with just one map. Theorems A and B concern different questions. The first allows open varieties. The second keeps projectivity and specifies a comparison map. The unrestricted dominant morphism problem between smooth projective varieties remains open here.

**Context.** [Poonen's automorphism construction](https://math.mit.edu/~poonen/papers/automorphism-combined.pdf) encodes Diophantine conditions by moving a point into a subvariety on a blowup of an elliptic power. We use such an exceptional projective space and arrange a prescribed free abelian group of shears. The extension lemma below makes *every* dominant map of the open varieties obey the same arithmetic, including maps without a prescribed extension. For the projective result the shear group realizes arbitrary integer matrix pencils in a single coincidence equation.

## 2. A projective model controlling every dominant map

Use $E/\mathbb Q$ given by $y^2=x^3-x+1$, with point $P=(1,1)$ of infinite order. Indeed $[4]P=(3,-5)$ violates Nagell–Lutz. The nonintegral $j$-invariant $-6912/23$ excludes complex multiplication. Thus maps of powers of $E$ to themselves are integral matrices followed by translations, by rigidity. The geometric endomorphism ring of $E$ remains $\mathbb Z$ over all algebraically closed fields of characteristic zero, as can also be seen by descent of a given endomorphism to a finitely generated field and embedding in $\mathbb C$.

Fix $q\ge3$ and a list of $q$ labels from $\{0,1,\ldots,r\}$ with each positive label occurring. Put
$$
 A=E^q_a\times E^q_b\times E_c .
$$
Our desired automorphisms, indexed by $x\in\mathbb Z^r$, are
$$
 M(x)(a,b,c)=(a+L(x)b,b,c),\qquad
 L(x)_{kk}=x_{\ell(k)},\qquad x_0=0 ,
 \tag{1}
$$
where $L$ is diagonal and $\ell(k)$ is the label at position $k$. We construct $X$ by blowing up disjoint smooth centres in $A$.

**Point centres.** Take a finite set of points in the $(a,c)$ coordinates with $b=0$, consisting of the vertices of the standard simplex and one interior point, all scaled to integral vectors and then evaluated at $P$. Explicitly let $d=q+1$, choose distinct positive integers $w_0,\ldots,w_d$, and put $s=\sum w_i$. The vertices are $0,s e_1,\ldots,s e_d$ and the interior point is $\sum_{i=1}^d w_i e_i$. Any invertible affine map of the real span permuting this configuration preserves the vertices and fixes the unique interior point. Its distinct barycentric coordinates force the identity permutation. For an affine automorphism of $A$ permuting these points the same reasoning applies, since its translation is a tuple of multiples of $P$ and equality on those tuples is equality of integer vectors. Thus it fixes the origin and induces the identity on the $(a,c)$ subspace.

**Centres of dimension $q$.** For each $k=1,\ldots,q$ use $k+1$ translates of $E^q_a$ with $b=e_kP$ and $c$ at distinct positive multiples of $P$. Choose all these last coordinates outside those of the point centres. An automorphism preserving the point centres and permuting these $q$-dimensional centres acts on the quotient coordinates $(b,c)$ by
$$
 (b,c)\longmapsto (B b,c+\lambda b).
$$
The distinct numbers of translates over the different $b$-values force $B e_k=e_k$ for all $k$. A finite nonempty set of multiples of $P$ cannot be invariant under translation by a nonzero multiple, so $\lambda=0$. This leaves a shear $(a,b,c)\mapsto(a+Lb,b,c)$ with an arbitrary integral matrix $L$.

**Small centres.** For each of the following subgroups take one translate with last coordinate a fresh positive multiple of $P$, different for each, and zero initial offsets in the other coordinates.

* For positive label at $k$, take the two-dimensional subgroup spanned by the $k$th $a$ and $k$th $b$ coordinate.
* For zero label take only the $k$th $b$ coordinate.
* For each pair $k,l$ with the same positive label use the two-dimensional subgroup spanned by the diagonal $a$ direction $e_k+e_l$ and the corresponding diagonal $b$ direction.

Here an integral direction denotes the image of the corresponding homomorphism from $E$. These centres have dimension strictly less than $q$. Once the last coordinate is fixed each must be preserved individually. The first two conditions force $L$ diagonal with zeros in the indicated positions. The third identifies the indicated entries. Conversely every (1) preserves all centres. All centres are pairwise disjoint and have codimension at least two. None meets $c=-P$.

Let $\pi:X\to A$ be their blowup and $D$ the exceptional divisor over the origin. It is the projective space of tangent directions at zero. On it (1) acts by the same matrices in projective coordinates, using an invariant differential to identify the tangent lines.

**Extension lemma.** Let $S,T$ be proper closed subsets of $D$, possibly empty. Every dominant morphism $X\setminus S\to X\setminus T$ is the restriction of a unique lift of (1). Conversely that lift restricts to such a morphism precisely if $M(x)^{-1}T\subseteq S$, using the projective action on $D$.

**Proof.** Work geometrically. Blowing down gives a dominant rational self-map of $A$, everywhere defined by [Weil's extension theorem, Milne's course notes, Theorem 3.2](https://www.jmilne.org/math/CourseNotes/AV.pdf#page=23). Call it $F$. It is a translation of an isogeny by dominance, hence finite étale in characteristic zero. On $X\setminus S$ the composite with the target blowdown equals $F\pi$ by separatedness.

For each target centre $J$, its inverse image under $F\pi$ in $X\setminus S$ must be empty or an effective Cartier divisor. This follows by pulling back the corresponding exceptional divisor under the given dominant map, using the [blowup ideal property](https://stacks.math.columbia.edu/tag/01OF) and disjointness. Each connected component $K$ of $F^{-1}J$ is smooth irreducible of the same codimension as $J$, and the components are disjoint. If $K$ is not contained in any source centre, the blowdown is an isomorphism over a dense open of $K$ and the required Cartier condition fails there. If $K$ lies strictly inside a source centre $J'$, that centre has positive dimension, so its exceptional divisor is untouched by deletion of $S$. Over $K$ the preimage in this divisor is a projective bundle of dimension
$$
 \dim K+\operatorname{codim}_A J'-1 <\dim A-1,
$$
again impossible. Thus every $K$ is a source centre. This includes the case of the zero centre, whose exceptional divisor retains a nonempty open.

In particular, the preimages of all point centres are point centres. Counting the points in these disjoint étale fibres gives $\deg F=1$. The inverse permutation of all centres is now an injection of a finite set into itself, hence a permutation. The construction gives precisely (1). Its lift exists by functoriality of blowup under isomorphism and agrees with the original map on a dense open, hence everywhere on its domain. All such lifts are defined over $\mathbb Q$, proving the claim over the ground field as well. The converse is immediate by restriction. $\square$

## 3. A full directed incidence pattern

Use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf), four squares for nonnegativity, and variables for additions and multiplications to obtain integral polynomials of degree at most two with
$$
 (i,j)\in R\quad\Longleftrightarrow\quad
 \exists x\in\mathbb Z^r,\quad Q_\nu(x,i,j)=0\quad\text{for all }\nu .
$$
Include a new variable $h$ in $x$ and the redundant equations $h^2=0$ and $h y=0$ for every other variable $y$ including both parameters. Set
$$
 F(x,i,j)=\sum_\nu Q_\nu(x,i,j)^2 .
$$
If $F(y+tv)$ is constant in real $t$ for every real argument $y$, each polynomial $Q_\nu(y+tv)$ is bounded and hence constant. Using $h^2$ first gives $v_h=0$. Then taking $h=1$ in the mixed equations gives every other component of $v$ equal to zero.

Take the first $r$ labels to be $1,\ldots,r$ and all others zero. Enlarge $q$ as needed. Inside $D=\mathbb P^{2q}$ take the projective subspace $B$ with coordinates $[x:i:j:z]$ defined by
$$
 a_k=x_k\ (1\le k\le r),\qquad
 a_{r+1}=i,\quad a_{r+2}=j,\qquad
 b_1=\cdots=b_r=c=z,
$$
all remaining coordinates zero. In the chart $z=1$ the shears translate $x$ and leave the parameters alone. Write $H_s$ for the projective transformation adding $s c$ to $a_{r+1}$ and fixing the other coordinates. It commutes with the shears and translates $i$ on this chart.

Choose a smooth quartic hypersurface $Z\subset D$ restricting on $B$ to the degree-four homogenization of $F$. To see existence, use enough extra normal coordinates $w_k$ for one per homogeneous coordinate $y_k$ on $B$. Adding $\sum_k w_k y_k^3$ to the homogenization gives nonzero normal gradient everywhere on $B$. Smoothness along $B$ is open in the affine space of extensions by properness. Outside $B$ the linear system spanned by one extension and all quartics vanishing on $B$ has no base points, so Bertini gives general smoothness there. A nonzero coefficient on the extension can be normalized to one. These open conditions admit a rational choice, which can also be found by enumerating rational coefficients and testing smoothness. A smooth hypersurface of this positive dimension is geometrically integral, since two components would meet.

Define $Z_i=H_i^{-1}Z$, and let $p_j$ be the point $[0:0:j:1]$ of $B$. The complements vary as open subsets of $X$ times the affine line, so the families are smooth. The extension lemma for an arrow $U_i\to V_j$ asks exactly for
$$
 M(x)^{-1}p_j\in Z_i
 \quad\Longleftrightarrow\quad F(-x,i,j)=0.
$$
Since $x$ ranges over all integer vectors and these are sums of squares of integers, this proves the stated incidence even when the ground field is algebraically closed.

There can be no arrow $V_j\to U_i$ by dimension of the deleted sets. For an arrow between two $V$'s the two points must match, forcing equal parameters and zero shear. For an arrow $U_i\to U_k$, inclusion of quartics forces equality by irreducibility. Thus $H_k M(x) H_i^{-1}$ preserves $Z$. Its pullback scales a defining quartic by a constant. On $B$ in the chart $z=1$ this would scale $F$ by a translation in the direction $(x,k-i,0)$. Comparison of the top degree terms gives scaling one. Iterating the translation gives constancy of the polynomial along all integer translates and then along real translates by polynomial identity. The redundant rows therefore give $k=i$ and $x=0$. This proves Theorem A.

The choice of $R$ can itself be universal, by taking a universal computably enumerable relation with the program index in the first parameter. Then a single fixed family of punctured targets realizes every computably enumerable membership problem as the source varies. Alternatively a complete row gives the fixed-source conclusion. The transpose gives the fixed-target conclusion.

## 4. One comparison map on a projective variety

We now use the repeated labels allowed in §2. We give a realization principle covering both parts of Theorem B.

Let $D_n(x)$ be an integral polynomial in $x_1,\ldots,x_r$ with constant term one. Allow dependence on $n$ through computable coefficients on one finite list of monomials. There exist integral square matrices $A_{\nu,n}$ of a common size $s$ giving the determinant identity and elliptic system below.
$$
 D_n(x)=\det\left(I_s+\sum_\nu x_\nu A_{\nu,n}\right),\qquad
 \left(I_s+\sum_\nu x_\nu A_{\nu,n}\right)z=e_1P
 \quad\text{on }E^s
 \tag{2}
$$
The system has no solution if $D_n(x)=0$ and has exactly $D_n(x)^2$ geometric solutions, all simple, otherwise.

To see this, let $z_1$ be a distinguished unknown. For each nonconstant monomial $c x_{i_1}\cdots x_{i_l}$ use fresh variables to form a chain
$$
 y_0=z_1,\qquad y_k=x_{i_k} y_{k-1}\quad (1\le k<l),
$$
where $y_0$ is just notation. The first equation is $z_1+\sum c x_{i_l} y_{l-1}=P$, with the sum over monomials and each using its own chain. Arrange the chain equations after this equation, with coefficient one on the new variable. These equations have the required linear pencil form and auxiliary block lower triangular with diagonal one. Elimination leaves $D_n(x) z_1=P$. This proves both the determinant identity and the solution claim by the finite étale degree of nonzero elliptic multiplication and $P\ne0$. A zero coefficient does not require changing the chain.

Realize the pencil by choosing labels and matrices
$$
 U\colon\mathbb Z^s\to\mathbb Z^q,\qquad V_n\colon\mathbb Z^q\to\mathbb Z^s,\qquad
 V_nL(x)U=\sum_\nu x_\nu A_{\nu,n}.
$$
Use a block of $s$ repeated labels $\nu$ for each variable, with the corresponding block of $U$ the identity and that of $V_n$ equal to $A_{\nu,n}$. Include one block of zero labels on which both matrices have identity blocks. Pad to $q\ge3$ with further zero labels and zero rows and columns if needed. Thus $U$ is split injective and $V_n$ split surjective. They also act on powers of $E$. The same $X$ from §2 with these fixed labels works for every $n$.

Define the endomorphism $g_n$ by blowing down, applying
$$
 (a,b,c)\longmapsto (0,U(V_n a+e_1P),-P),
$$
and lifting back on the open where $\pi$ is an isomorphism. The image avoids all centres by the last coordinate. It is the same copy of $E^s$ for every $n$, and the square is constant with value $(0,U e_1P,-P)$.

Every dominant endomorphism $f$ is the lift of some $M(x)$ by §2. All coincidences with $g_n$ lie over $c=-P$, where no blowup is present. Their equations are
$$
 a=-L(x)b,\qquad b=U z,\qquad z=V_n a+e_1P,\qquad c=-P .
$$
Eliminating the variables gives precisely the system (2). These substitutions are scheme-theoretic, with inverse given by the displayed equations. In particular when the coincidence set is finite and nonempty it is reduced, giving transverse intersection of the two graphs.

For Theorem B(1) take an integral polynomial system $Q_\nu(y,n)=0$ representing $W$ by existential integer variables $y$, and use the extra integer variable $t$ with
$$
 D_n(y,t)=1-t+3t\sum_\nu Q_\nu(y,n)^2 .
$$
Its constant term in the unknowns is one. Vanishing requires $t(1-3\sum Q_\nu^2)=1$, which over the integers forces $t=1$ and every $Q_\nu=0$. Consequently a dominant endomorphism with no coincidence exists exactly at the requested inputs.

For Theorem B(2) fix a computably enumerable complete set $W_*\subseteq\mathbb N$ and an integer system $Q_\nu(y,u)=0$ whose possible integer inputs $u$ are exactly the **positive** integers $n+1$ with $n\in W_*$. Introduce one extra variable $t$ and let $S$ be the sum of the squares of
$$
 t(t-1),\quad u(1-t),\quad tQ_\nu(y,u)\quad\text{for every }\nu .
$$
Now use just one polynomial
$$
 D(y,u,t)=(1+u^2+S)^2+S .
$$
Its constant term is one. It is always positive and can be a perfect square only if $S=0$, since any positive $S$ is strictly smaller than the gap to the next square after $(1+u^2+S)^2$. Consequently the possible coincidence counts include
$$
 \big(1+(n+1)^2\big)^4
$$
exactly for $n\in W_*$. Indeed realizing such a count forces $S=0$ and $u^2=(n+1)^2$, hence $t=1$ and $u=n+1$ by the input restriction. Conversely an integer witness gives that count. All counts are computably enumerable by ranging over the integer variables. This proves completeness.

If a common variety is desired for both statements, use the union of the variable lists, and pad both pencils by identity blocks to the same size before choosing the repeated labels. This completes Theorem B.
