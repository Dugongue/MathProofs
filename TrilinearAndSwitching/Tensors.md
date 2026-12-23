# Universal pullbacks of symmetric and alternating trilinear forms

We ask for **one common linear map** on all three arguments. We describe the equivalence relation on maps explicitly. The parameter count concerns distinct positions up to permutation, following the question of varying a single tensor entry in [Ganz](https://hexagonmath.org/2612.03148v1).

## Theorem 1. Two universal families with one common pullback

Let $R$ be any commutative ring and $Z$ an affine scheme of finite presentation over $R[t_1,\ldots,t_a]$. In each of the two categories

* fully symmetric trilinear forms,
* alternating trilinear forms,

there are a form $S_t$ and a fixed form $T$ on finite free modules such that for any test algebra and parameter, the solutions

$$
S_t(Fx,Fy,Fz)=T(x,y,z)
$$

modulo isometries of $T$ on the right and the additive group of source shears below on the left correspond naturally and bijectively to the points of $Z$ over that parameter. Every solution admits a split left inverse. Each parameter occurs in a single permutation orbit of entries of $S_t$, with coefficients given by symmetry or alternating signs. In the symmetric case this orbit has size three. Both forms have injective contraction maps over every residue field. The assertion includes characteristic two, using trilinear tensors rather than diagonal evaluations.

### Matrices recording the equations

Represent the defining equations by variables $z_i$, affine assignments in triangular order and products $z_i z_j=z_k$. Give each product two fresh copies of its operands by affine assignments. For each final zero test multiply a fresh copy by a fresh constant one and prescribe zero. For each parameter use a free input $z_p$ with $z_p z_h=t_l$ for a dedicated $z_h=1$. All product pairs are distinct unordered pairs of distinct indices and the parameter pairs are disjoint. These extensions preserve the solution functor because all intermediate values are unique.

Use a symmetric matrix $A$ indexed from zero, with $A_{00}=c$ and $A_{0i}=z_i$. Impose the affine assignments with constants multiplied by $c$. In the distinct product positions impose $A_{ij}=z_k$, zero or $t_l c$ as appropriate. These linear constraints leave free coordinates $c$, all variables without affine assignments and all unspecified entries above or on the diagonal in positive indices. At $c=1$ vanishing of all second minors means exactly $A=(1,z)(1,z)^{\mathsf T}$ in column notation. Such matrices thus parametrize the desired solutions over every algebra.

In the symmetric case use data matrix $D(A)=A$. In the alternating case take

$$
D(A)=\begin{pmatrix}0&A\\-A^{\mathsf T}&0\end{pmatrix}.
$$

Write $k=1,2$ respectively, and $A_0=e_0e_0^{\mathsf T}$. Adjoin a zero row and column and a marker block $cM$, where $M$ is an identity or a standard symplectic matrix respectively, of even size $m$ larger than the size of $D(A)$. Call the combined size $b$.

### Padding and conversion to forms

On a free module $W$ of rank $n=b+p$ use a decomposition of its dual into the preceding $b$ coordinates and $p$ extra coordinates spanning $P$. Let $J$ consist of all matrices of the given symmetry type supported on entries with at least one index in $P$. In the alternating case the diagonal is always zero. Use the two slice modules

$$
U=J\oplus\{\operatorname{diag}(D(A),0,cM)\},\qquad
V=J\oplus R\operatorname{diag}(D(A_0),0,M).
$$

The blocks in braces are extended by zeros in the padding. Both inclusions split, by the free coordinates. Let $h$ be the rank difference, independent of $p$. Choose $p>b+2h+4$.

For the alternating construction make one amendment before forming $U$. Allow the positive-by-positive block of $A$ to be nonsymmetric and impose each product entry only in the indicated order. Keep $A_{i0}=A_{0i}$. This leaves the rank-one test unchanged and each parameter appears just once in $A$. For the symmetric construction choose the basis slice for $c$ with the two free diagonal entries of each parameter pair $p',h'$ set equal to $t_l$. Its variable term is $t_l(e_{p'}+e_{h'})(e_{p'}+e_{h'})^{\mathsf T}$. A fixed unimodular congruence sends these disjoint sums to separate coordinate vectors. This change of basis gives the claimed parameter placement. We work in the original coordinates.

On $W\oplus U$ set $S_t(u,w,w')=u(w,w')$, extend by the required symmetry and put all other homogeneous components zero. Do the same for $T$ on $W\oplus V$. The asserted parameter occurrences follow directly. A source shear is an isometry

$$
(w,u)\longmapsto(w,u+Lw),\qquad L:W\to U .
$$

The isometry condition is just vanishing of the restriction to the graph of $L$, linear in $L$. In particular the permitted shears form an additive group defined without using any solution.

### Recognizing the slice summand

Over a field a nonzero $w$ pairs through $J$ with a space of covectors of dimension at least $p-1$. Indeed fix a coordinate where $w$ is nonzero and pair it with each padding coordinate other than itself. Consequently both forms are concise, since vectors in the slice summand already contract to their own matrices. For $w\ne0$ contraction by $(w,u)$ in the source has rank at least $2(p-1)$ by the two opposite off-diagonal blocks and zero slice-by-slice block.

A pullback over a field is injective by concision of $T$. Restricting any bilinear form to its image drops rank by at most $2h$, by deleting rows and columns. Since $2(p-1)-2h>n$ whereas contraction by any target slice has rank at most $n$, every pullback takes $V$ into $U$. Its induced map on $W$ is injective too. Indeed if a target vector in $W$ maps into $U$ then it pairs to zero with all target slices and therefore vanishes.

Over any test ring the $W$ block $B$ is now invertible by reduction at every maximal ideal. The map itself is split injective since its maximal minors generate the unit ideal, so a linear combination of the adjugate left inverses gives a left inverse. The image of $W$ is a graph, necessarily killed on triples by the source form. Apply the inverse shear to put it back in $W$. Write the remaining image of $v\in V$ as $(a_v,Hv)$. Evaluation on one slice and two ordinary arguments gives

$$
Hv=B^{-\mathsf T}v B^{-1}.
$$

Two slices and one ordinary argument then give $v(B^{-1}a_u)=\pm u(B^{-1}a_v)$ as covectors, where the sign depends on the convention. For fixed $v$ in the displayed basis of $V$ the right side, as $u$ varies, is supported inside the row support of $v$, involving at most two padding positions. For any coordinate $i$ choose a padding index $j\ne i$ outside that support. Take $u$ the mixed matrix on $i,j$. Its evaluation on $B^{-1}a_v$ in coordinate $j$ reads precisely the $i$th component up to sign. Thus $a_v=0$ for every basis vector. This rules out infinitesimal errors as well.

### Reading the class

Put $X=B^{-\mathsf T}$. It remains to classify inclusions $XVX^{\mathsf T}\subset U$ by their image submodules. Indeed target isometries preserve $V$ by the preceding argument applied to the target itself with codimension zero. Source shears fix $U$ pointwise. Conversely two block maps with the same slice image are isomorphisms onto the same submodule $W\oplus XVX^{\mathsf T}$, so differ by a target isometry.

Write $r$ for the dummy zero position and $\pi$ for projection away from the padding in the covector space. For every $f\in P$ and every covector $y$ the dummy row of the transformed mixed matrix gives

$$
(Xf)_r\,\pi Xy\ \pm\ (Xy)_r\,\pi Xf=0 .
$$

Take $Xy$ a coordinate vector outside the padding and distinct from $r$. This gives $(Xf)_r=0$. Then take $Xy=e_r$ to get $\pi Xf=0$. Invertibility gives $XP=P$ and $XJX^{\mathsf T}=J$. Modulo $J$ the remaining generator is thus an invertible congruence on the first $b$ positions of a matrix of rank $m+k$. Its marker coefficient is a unit, since over any residue field vanishing of that coefficient leaves rank strictly below $m$.

Divide by the marker coefficient and remove the $J$ component. The resulting unique normalized matrix has $c=1$, and all its minors of size $m+k+1$ vanish by congruence. Including the marker block in those minors gives vanishing of every size $k+1$ minor of $D(A)$. For the alternating case each second minor of $A$ occurs up to sign as a third minor of $D(A)$ by adjoining a row and column for the opposite entry $-A_{00}=-1$. Thus in both cases $A$ is the desired outer product.

Conversely the shear on data covectors sending $e_0$ to $(1,z)$ and fixing the other basis vectors, on both copies in the alternating case, gives this congruence and preserves $J$. Extending by identities gives $X$ and thereby a block pullback. The normalized matrix determines the entire slice image. All constructions commute with base change, proving the theorem. ∎

## Theorem 2. Removing the source quotient

Over a field at any fixed parameter, the functor of pullbacks modulo **only** target isometries is represented by a vector bundle over the prescribed affine scheme. Its zero section is the block construction. In particular its geometric irreducible components correspond to those of the prescribed scheme, and over a finite field of order $q$ the number of classes is $q^{s-t}$ times the number of rational points, where $s,t$ are the dimensions of the source and target shear spaces. Over an empty scheme the class count is zero.

**Proof.** Denote those linear spaces by $L_S,L_T$. They commute with extension to any test algebra because the defining equations are linear over the field. Over the prescribed scheme use the explicit block solution $(B,H)$ of Theorem 1. The embedding of vector bundles

$$
L_T\longrightarrow L_S,\qquad D\longmapsto HDB^{-1}
$$

is split locally. Indeed $H$ admits a left inverse by extracting the $J$ component and marker of the normalized slice image followed by a basis change, and linear projection to $L_T$ splits its inclusion in all target linear maps. The formula lands in $L_S$ by evaluation on triples in $W$. Its quotient is therefore a vector bundle of rank $s-t$ when the base is nonempty.

At any test point the possible images are precisely translates of $W\oplus HV$ by source shears. Two translates agree precisely if the difference of the shear maps takes values in $HV$. In that case transporting the difference back via $H$ and $B$ gives a target shear since the block pullback preserves the trilinear form. Conversely every target shear gives such a difference. Equality of images is equivalent to target isometry equivalence by split injectivity. The quotient on points agrees with the bundle quotient since the pulled-back sequence splits over every affine test scheme. This proves representability. Local triviality gives the component assertion and the fiber count gives the formula. ∎

## Theorem 3. Simultaneous arithmetic separation in both symmetry types

Let $R$ be the ring of integers of any totally real number field and $C$ any computably enumerable subset of the positive integers. There are two one-parameter families as in Theorem 1, one in each symmetry, with the following properties at every positive integer $n$.

* A common-map pullback exists over every commutative local $R$-algebra and every finite commutative $R$-algebra.
* Over $R$ a pullback exists exactly when $n\in C$. At each parameter the two sets of classes of Theorem 1 are finite and canonically matched.
* Along the successful parameters, both their common cardinality and the height needed to represent **all** those classes eventually exceed every total computable function of $n$. Height here means the largest absolute integral basis coordinate of any entry of the map.

**Proof.** Use the finite-fold representation theorem of Truth Mines, contribution 404, *Prove finite-fold Diophantine representation over all totally real integer rings*, as an external input. It represents any computably enumerable relation in integral basis coordinates by a polynomial over $R$ with finitely many full witness tuples at each input.

Take an enumeration $\varphi_i$ of partial computable functions on natural numbers and use the relation on rational integers inside $R$

$$
n\in C,\quad y=0\quad\text{or}\quad
n\in C,\quad \exists i\le n\ \bigl(\varphi_i(n)\downarrow,\ 0\le y\le\varphi_i(n)\bigr),
$$

where indices and outputs are nonnegative. This is enumerable with finite sections at each $n$. Take its representing equation $G(n,w)=0$ with $y$ now included in $w$. Add variables $b,s$ and impose

$$
b^2=b,\quad (1-b)s=0,\quad b(2s-1)(3s-1)=0,\quad bw=0,\quad (1-b)G(n,w)=0.
$$

Over $R$ neither two nor three is a unit, forcing $b=s=0$. Over a local algebra either two or three is a unit, so set $b=1$, $s$ its reciprocal and $w=0$. Finite commutative algebras decompose into local ones. Theorem 1 applied twice to this same scheme proves the existence and matching claims.

For any total computable function of index $i$ and every success $n\ge i$ there are at least $1+\varphi_i(n)$ distinct values of $y$. This gives the cardinality assertion. For a proposed total computable height bound $B(n)$ there are at most $(2B(n)+1)^a$ maps in that box, for a fixed number $a$ of integral coordinates. Applying the cardinality conclusion to this latter function proves the height claim. ∎

## Theorem 4. Pointwise pullbacks versus polynomial choice

In both symmetry types there exist fixed integral families with a single parameter orbit as in Theorem 1 satisfying all the following simultaneously.

* At every integer parameter there is a common-map integral pullback.
* Over the integer ring of a number field there is a single polynomial matrix giving a pullback identically in the parameter precisely when the field has a complex place.
* This equivalence still holds if one allows polynomial matrices with coefficients in the field whose values at ordinary integers are integral. Over every number field one may choose a polynomial pullback integral outside any one prescribed finite place.
* In the class scheme of Theorem 1, the images of integral polynomial choices are Zariski dense in the total space over the field precisely for totally imaginary fields. In mixed signature the integral classes in each integral fiber nevertheless escape every thin subset of that fiber.

**Proof.** Take the scheme in [Signature thresholds, Theorem 1](Geometry.md) with one base coordinate and full integer image. The block construction in Theorem 1 gives a pullback over the polynomial ring from any section over that ring. Conversely any polynomial pullback determines a section by the same functorial classification applied over the polynomial ring. This argument concerns existence of actual matrices before taking equivalence classes. The section results and the nonthin assertion follow from Theorems 1–3 there, taking the omitted place complex in mixed signature.

For the assertion about integer-valued polynomials, apply the classification over the field polynomial ring. The resulting section specializes at every rational integer to an integral point by naturality, using the assumed integral value of the matrix at that integer. Even if the pullback identities were initially imposed only at those integers they hold identically by polynomial identity. Over a totally real field the trace argument of the quartic construction at each integer gives $u^2=1$, $b=1$ and all residuals zero. These are polynomial identities. In particular the sign variable divided by $u$ is an idempotent polynomial and therefore constant. The parameter would then have a fixed weak sign in a real embedding, impossible at the two integers $1,-1$. The positive direction already holds with integral coefficients. ∎
