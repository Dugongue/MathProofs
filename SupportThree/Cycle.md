# Tensor isomorphism from triples of coordinates

## 1. Main theorem

Take a prime field $k=\mathbb F_p$. An input in dimension $m$ consists of the coordinate basis of $k^m$ and a list of **three-element subsets** of the coordinates. Each subset gives the vector with ones on the subset and zeros elsewhere. Forget the list after taking its quadratic completion. That is, mark every projective point $[v]$ whose ordered square tensor belongs to the span of the ordered squares on the input. Compare the marked sets by projective linear equivalence. Charge every coordinate, every listed triple and the binary length of $p$.

**Theorem.** This problem is polynomial-time many-one equivalent to ordinary trilinear tensor isomorphism over $k$. This holds for every fixed prime, including two, and uniformly for variable primes. One may require independence of the input squares. No pairs or coefficient labels are needed besides the coordinate basis. The reductions to triples and back preserve existence of witnesses, and a projective comparison of the constructed sets induces a tensor comparison in polynomial time.

For the reverse reduction use the multiplication tensor of the truncated associative algebra in [Completion, §2](../CurvatureComplexity/Completion.md). For variable primes the degree also includes all explicitly presented finite extensions by the prime-field reduction of [Cohomology, §5](../CurvatureComplexity/Cohomology.md). Throughout this note TI uses three independently invertible mode maps, with no determinant restriction.

In the geometric language of [Completion, §1](../CurvatureComplexity/Completion.md), form the point-line incidence graph with one leaf at each marked point. This is an exact finite presentation of the homeomorphism type of an admissible set for four densities on a three-dimensional Schwarzschild exterior in [McCormick's weighted setting](https://arxiv.org/abs/2601.19875). Homeomorphisms modulo isotopy give precisely the projective witnesses. The smooth realization uses [the mixture classification](../MassAndCurvature/Mixtures.md) at any fixed area and mass strictly above the Penrose value, or at equality allowing ties. The bit bound concerns the point list. It never requires expansion of the full incidence graph.

With the basis and only **pairs**, completion has exactly the graph isomorphism degree by [Completion, §6](../CurvatureComplexity/Completion.md). Thus the consecutive support bounds two and three realize the graph and tensor comparisons respectively. An upper reduction to GI for all the triples here would imply one for unrestricted finite-field TI over the corresponding fields. The result itself makes no such assertion.

## 2. A quadratic map remembering the three modes

Write a tensor as a bilinear map $T:X\times Y\to Z$ by dualizing its third mode. A witness $(A,B,D)$ satisfies $T'(Ax,By)=DT(x,y)$. Take equal positive formats throughout. Format mismatches and zero-dimensional cases can be decided directly and sent to constant instances. For example, in dimension four a basis alone and a basis with one triple have different numbers of marked points.

Introduce scalar coordinates $u_1,u_2,u_3$ and three copies of $Z$ with coordinates $z_1,z_2,z_3$. Let $(E_1,\ldots,E_5)=(X,Y,k,k,k)$ with variables $(e_1,\ldots,e_5)=(x,y,u_1,u_2,u_3)$. Use tag spaces $R_j$ with coordinates $r_j$ and distinct dimensions $\max(\dim X,\dim Y,1)+j$. Put


$$
V=X\oplus Y\oplus k^3\oplus Z^3\oplus\bigoplus_{j=1}^5 R_j,\qquad
q_T=\left(T(x,y)+\sum_{i=1}^3u_i z_i,\ (e_j\otimes r_j)_{j=1}^5\right).
$$

For any quadratic $Q$ its polar is $Q(v+w)-Q(v)-Q(w)$, with no division by two. Let $\mathcal P_T$ be the span of polars of the scalar components of $q_T$.

**Recovery lemma.** Even the polar space alone, up to invertible substitution in the variables, recovers TI. The same holds after pulling back along any linear surjection $\pi:\widetilde V\to V$.

First quotient by the common radical of the polars. Downstairs it is zero. The tag components force every $e_j,r_j$ of a radical vector to vanish, and testing against the scalar $u_i$ directions then forces each $z_i=0$. Thus upstairs the common radical is exactly $\ker\pi$.

Every form with nonzero coefficient $\ell\in Z^*$ on the first output has rank at least six on restriction to $k^3\oplus Z^3$, from the three pairings $u_i\ell(z_i)$. A combination of tag forms has rank twice the sum of the ranks of its rectangular coefficient matrices, by its off-diagonal blocks. Thus the span $\mathcal L$ of the rank-two forms is precisely the tag part. Its common radical is $Z^3$.

To identify the individual variables intrinsically, consider the maximal linear subspaces of forms all of whose nonzero elements have rank two. They lie in single tags since adding forms from different tags gives rank four. Within a tag the coefficient matrices have rank one, so each such subspace fixes a line in one factor and varies the other factor freely. Indeed the sum of two simple tensors with both pairs of factors independent has rank two as a rectangular matrix. Once a pair shares only its first line, every further member must share it too, and likewise for the second line. One-dimensional factors give just the entire tag as maximal subspace.

Hence the subspaces of dimension $\dim R_j$ select precisely the families $\ell_0\otimes R_j^*$ for lines $k\ell_0\subset E_j^*$. These dimensions exceed all $\dim E_i$ and are distinct. Their span recovers the whole $j$th tag. In $V/Z^3$ the common radical of all other tags recovers the block $E_j\oplus R_j$. Within this block the images of the maps to the dual defined by the individual polar forms are planes spanned by one covector from each factor. For the family with fixed line $k\ell_0$, intersecting these images recovers that line because $\dim R_j\ge2$. Thus $E_j^*$ is intrinsic in the block dual. So is $R_j^*$, by using the other families when $\dim E_j\ge2$. For scalar $E_j$ we need only the quotient coordinate $u_i$, already recovered up to scale.


Consequently the input variable projections transform by invertible maps $A,B$ and the first scalar by $a\in k^\times$. The quotient $\mathcal P_T/\mathcal L$ identifies with $Z^*$, so pullback from the target induces the dual of an invertible $D:Z\to Z'$. Test the pulled-back polar on an $X$ vector and a $Y$ vector. Every tag vanishes on this pair, and all scalar slots in both images vanish. It follows that

$$
T'(Ax,By)=DT(x,y).
$$

In particular $(A/a,B/a,D/a^2)$ is independent of projective scaling, and this projection respects composition. Conversely use the tensor witness on $X,Y$, its output map on every $Z$ copy and identities on scalars and tag spaces. This carries the **quadratic** systems to one another and splits the normalized projection. For surjections with equally sized kernels one can lift by any fixed splittings and coordinate identifications of those kernels.

This recovery needs only linear algebra on the displayed constructions. For example to read a supplied equivalence one descends through the known kernels, projects to the named coordinates and reads the output dual from the pullbacks modulo the known tags. It is not necessary to search an arbitrary space for low-rank forms.

## 3. Turning output addition into triangles

We now construct a surjection $\pi$ and a list of vectors of support at most three, with coefficients in $\{0,1,-1\}$, for which the quadratics vanishing on the list are **exactly** the scalar span of $q_T\pi$. The triangle forcing addition takes place in three different copies of the output. It works even in characteristic two.

Write $x_l,y_j$ for individual basis vectors of the input spaces and $a_i$ for the vector of the scalar slot $u_i$. Form a finite set $S\subset Z\setminus\{0\}$ containing the output basis, all nonzero $T(x_l,y_j)$, and the intermediate nonzero values of addition chains building these entries from the basis. Close under negation. Binary expansion of the coordinates and vector addition suffice. If an intermediate sum vanishes use zero as a known constant. Denote the copy of $v\in S$ in slot $i$ by $f_i(v)$.

Use one independent coordinate upstairs for each of the following symbols. The displayed values are their images under $\pi$. Read $i+1$ cyclically modulo three.

* The $x_l,y_j,a_i$, all basis vectors of the tag spaces and the $f_i(v)$.
* $p_{ij}=a_i+a_j$ for $1\le i<j\le3$.
* $h_i(v)=a_i+f_{i+1}(v)$ for $v\in S$.
* $g_l=x_l+a_1$.

The images include a basis, and every displayed vector is null for $q_T$. For now include as seeds all upstairs axes and all signed pairs and triples of distinct axes whose images are null for $q_T$. This is a polynomial list. In formulas involving symbols below, linear combinations mean combinations of the corresponding independent axes upstairs.


**Proof of the equations.** Let $Q$ vanish on this list and let $B$ be its polar. All diagonal coefficients vanish, so $B$ on pairs of distinct axes determines $Q$, including in characteristic two. Call the first group of symbols elementary. Between elementary symbols the only potentially nonzero entries are

* input edges $B(x_l,y_j)$,
* output edges $B(a_i,f_i(v))$,
* the entries between each tag and its own variable block.

All other pairs sum to a null vector downstairs. The same test forces a zero between any two symbols with zero interaction downstairs.

For the composite symbols in the last three groups there is a useful rule. In the expansions of two distinct symbols there is at most one potentially interacting pair of elementary constituents. Indeed $p_{ij}$ only meets a single matching output or a single matching tag. A $g_l$ has one input and one scalar, which interact with disjoint types of partners and with separate tags. Two $h$ symbols cannot interact in both directions because the cycle has length three. Each composite consists of two mutually orthogonal null constituents.

Thus the polar entry between two symbols is zero if there is no interaction and otherwise equals the corresponding elementary entry. To check the second assertion let $w$ have constituents $b,c$ with only $b$ interacting with the other symbol $v$. The signed triple $w-b+v$ is null downstairs since its image is $c+v$. Also $B(w,b)=0$. Hence $B(w,v)=B(b,v)$. Reduce the other endpoint in the same manner. If symbols coincide in such a reduction, the relevant pair is already orthogonal since constituents of a single symbol are orthogonal. This proves the rule.

The signed triple $p_{ij}+f_i(v)-f_j(v)$ is null downstairs. The rule shows that $B(a_i,f_i(v))$ is independent of $i$. Call this common scalar $L(v)$, and put $L(0)=0$. The test $a_i+f_i(v)+f_i(-v)$ gives $L(-v)=-L(v)$ for odd characteristic, which is automatic in characteristic two.

Now use the **three output copies**. For $v,w,t\in S$ with $v+w+t=0$, the triple

$$
h_1(v)+h_2(w)+h_3(t)
$$

is null downstairs. Its three edge values for $B$ are precisely $L(v),L(w),L(t)$. Thus $L(v+w)=L(v)+L(w)$ whenever the three nonzero vectors involved are in the list. Zero terms and zero results are covered by the sign rule. Induction along the chosen addition chains gives $L(v)=\ell(v)$ for one linear form $\ell\in Z^*$, determined by the output basis. Here we use that $k$ is a prime field.


Finally for $v=T(x_l,y_j)\ne0$ take $g_l+y_j-f_1(v)$. Its value under $Q$ is $B(x_l,y_j)-\ell(v)$, which must be zero. Zero tensor entries already give null pairs. Therefore $Q$ is the pullback of the component with coefficient $\ell$ plus an arbitrary combination of tag components. Conversely all of these vanish by construction.

There is no distinction here between recovering a space of equations and recovering the marked points. Every seed is a marked point and every marked point satisfies every equation vanishing on the seeds, by the definition using square tensors. The two vanishing spaces are therefore identical. This observation applies at each of the following steps as well.

The number of axes is $O(abc\log(2p))$ for mode dimensions $a,b,c\ge1$, using the dense table, ordinary binary chains and the indicated tag dimensions. One can equalize dimensions within the format by padding with axes mapping to zero, including all null pairs with them. All added directions are then in the common radical. Enumerating the candidate signed supports and testing their displayed vector equations takes polynomial bit length and time. Keeping a basis of the square span starting with the coordinate squares leaves at most $m(m+1)/2$ vectors in dimension $m$. The full linear witness description before the next changes is in [Forms](Forms.md). A different construction in [Triangles](Triangles.md) avoids the logarithmic factor when field coefficients on the list are allowed.

## 4. Binary triples with no pairs

Over $k=\mathbb F_2$ write $C\subseteq\widetilde V$ for the completed cone of §3, including zero. Add a single basis vector $e_*$ and replace every pair by the triple including $e_*$. Keep every old triple and all basis vectors. In coordinates

$$
v=\sum_i x_i e_i,\qquad t=x_*+\sum_i x_i,
$$

the new list consists exactly of $(1,v)$ for $v$ on the old list, together with $(1,0)$. The new cone is exactly

$$
\{0\}\ \cup\ \{(1,v):v\in C\}.
$$

Indeed the equations $x_i^2=t x_i$ force this chart for nonzero points. Any homogeneous quadratic vanishing on the new list has zero $t^2$ coefficient. On the chart its terms $t x_i$ may be replaced by $x_i^2$, giving an old vanishing quadratic. Conversely every old vanishing quadratic is still an equation on the new list. This proves both inclusions.

The coordinate $t$ is intrinsic as the unique functional taking value one on all nonzero points, since they span. Thus a comparison induces an affine map $v\mapsto Lv+b$ between the old cones. For every target equation $Q'$ we have $Q'(b)=0$. The polynomial
$$
Q'(Lv)+\sum_i B_{Q'}(Le_i,b)x_i^2
$$
vanishes on $C$ by the affine identity over the binary field. Its polar is just the pullback by $L$ of the target polar. Applying the inverse as well gives equality of the polar spaces under $L$. The recovery lemma applies. Conversely any linear comparison of the old cones lifts by leaving $t$ unchanged, so every tensor witness still lifts.


## 5. Odd primes and the extra equation in characteristic three

For every axis $e$ of the padded signed construction use three copies mapping to $\pi(e)$ and three mapping to $-\pi(e)$. Denote the resulting map by $\pi_1$. Keep all axes and use every **unsigned** pair or triple of distinct axes whose sum is null downstairs. The vanishing space is exactly the scalar components of $q_T\pi_1$.

Indeed for opposite copies $e^+,e^-$ both their sum and the sum with any third axis are null. This gives $B(e^+,e^-)=0$ and $B(e^+,w)=-B(e^-,w)$ for any other axis. Copies with the same sign have zero mutual entry by the pair test. Thus the quadratic descends under signed summation of the six coordinates per old axis, and the old signed tests all occur. This proves the claim by §3.

Now add at least five further axes with zero image, called auxiliary axes, writing $\pi_2$ for the extended map. Use a total number $m$ of coordinates divisible by three, large enough that $m>2\dim V+2$. Keep the basis and use **only triples** as follows.

* Keep the unsigned triples just constructed.
* Include every triple of auxiliary axes and every triple with two auxiliary axes.
* For each unsigned pair just constructed, adjoin each auxiliary axis in turn to make triples.

For a quadratic vanishing on this list, write $b_{ij}$ for its off-diagonal coefficients. On any complete set of at least five indices on which all triples occur, all $b_{ij}$ have a common value $\lambda$ with $3\lambda=0$. Indeed subtracting the equations on triples with the same two indices gives
$$
(b_{ik}-b_{il})+(b_{jk}-b_{jl})=0
$$
for all distinct $i,j$ outside $k,l$. There are at least three such outer choices and two is invertible. All differences therefore vanish. Substitution gives the result.

Apply this first to the auxiliary axes with one old axis, then with the endpoints of each former pair. The common coefficient agrees on all these sets. After subtracting $\lambda F$ where
$$
F(x)=\sum_{i<j} x_i x_j ,
$$
we have zero coefficients at auxiliary axes and on every former pair. Subtraction preserves every triple test because $3\lambda=0$. The unsigned construction now gives exactly the vanishing space

$$
\mathcal Q=\operatorname{span}(q_T\pi_2)+
\begin{cases}
0 & p\ne3,\\
k F & p=3 .
\end{cases} \tag{2}
$$

In characteristic different from three the earlier recovery and lifting apply directly.


In characteristic three the polar matrix of $F$ is $J-I$, with $J$ the all-ones matrix. This is nonsingular since $m=0$ in $k$ and $J^2=0$. Every form in the first summand of (2) has polar rank at most $\dim V$ and every form outside it has polar rank at least $m-\dim V>\dim V$. Thus a comparison carries the first summand onto its counterpart, and §2 again recovers TI.

For the converse we explain the six copies. Factor $\pi_2$ through the signed summation $S:k^m\to\widetilde V$ that ignores the auxiliary axes. The row space of $S$ is totally isotropic in the **dual** form with matrix $(J-I)^{-1}=-I-J$. Indeed the rows have disjoint supports, each sums to zero and each has squared coordinate sum $6=0$ in $k$. Both inputs use the same $S$ by format padding.

Every invertible transformation of this row space extends to a linear isometry of the dual form. To see this, for the row basis $l_i$ take partners $w_j$ pairing to $\delta_{ij}$ by nondegeneracy. If their Gram matrix is $M$, replace $w_j$ by $w_j-\frac12\sum_i M_{ij}l_i$. The new partners are mutually orthogonal and isotropic. Act on the rows by the desired transformation, on the partners by its inverse transpose, and on the orthogonal complement by the identity. Dualizing, any desired invertible map $L$ on $\widetilde V$ lifts to an isometry $\widehat L$ of $F$ with $S\widehat L=L S$. In fact use the dual action of $L$ on the row space identified by $S^*$. Preservation of the polar suffices since two is invertible.

Apply this to a lift $L$ of the tensor witness in §2. Its new lift preserves the extra form and compares the first summands in (2), proving the required converse. The extension uses only linear algebra of polynomial dimension.

Finally one may again keep independent squares, retaining the basis first. The resulting presentations have exactly the advertised support and unit coefficients. The extra form in characteristic three and the affine freedom in characteristic two explain why the witness counts for the signed construction are stated separately.

