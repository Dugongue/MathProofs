# Unambiguous tensor isomorphism from large Sylow subgroups in two modes

Let $k=\mathbb F_q$ be fixed, $q=p^f$. For a concise nonzero bilinear map $T:X\times Y\to Z$ write
$$
 H=\{(a,b)\in\operatorname{GL}(X)\times\operatorname{GL}(Y):
           (a\otimes b)\ker T=\ker T\},
$$
using the linearization on $X\otimes Y$. The third map $c$ in $T(ax,by)=cT(x,y)$ is unique since the linearization is surjective. Thus $H$ represents the whole automorphism group. Any two modes may be used by viewing the third dually. Use dense input length $n$ in an encoding of fixed length for each format.

**Theorem.** For fixed nonnegative integers $C,b$, impose the following condition on each of the two projected groups $G\le\operatorname{GL}(V)$ of $H$. The choice of alternative can differ between modes.

1. The $p$-part of $[\operatorname{GL}(V):G]$ is at most $(n+2)^C$.
2. For some flag in $V$ with successive dimensions increasing by at most $b$, the group $G$ contains the full group of linear transformations acting identically on the successive quotients and preserving the flag.

The condition itself is in UP. Its conjunction with ordinary comparison to an arbitrary target is in UP, and one can simultaneously prescribe the three determinants. With the condition on both sides, nonisomorphism is also in UP. On a source passing the condition, the unique successful computation supplies generators and order of $H$. On ordinary positive pairs it supplies the exact number of comparisons for each determinant triple.

The flags and groups are all unknown. Neither alternative requires independence of the two projections. In particular this covers simultaneous actions of unbounded general linear groups on the two input modes, including the exterior product $T(x,y)=x\wedge y$, with no size hypothesis on the third projection. The second alternative permits the $p$-part of the index to grow exponentially.

We prove a more general criterion in Section 1. The central point is to recover **the full group** from just a Sylow $p$-subgroup. This will use a list of its normal subgroups of polynomial index, plus comparisons preserving small flag steps. No generators of a projected group have to be guessed. Finally a sequence of intrinsic choices leaves just one Sylow subgroup eligible for acceptance.

The method applies also to groups $H$ on a fixed number of named spaces, given as the simultaneous stabilizer of a polynomial list of vectors and subspaces in fixed-arity tensor products, including dual slots. Comparisons carry all named data to their counterparts. For tensor isomorphism we need only the one subspace $\ker T$. Related uses of Sylow subgroups and graded transport are in [Sylow intersections](SylowIntersections.md), [Growing core](GrowingCore.md) and [Tensor comparison from generators of a basic algebra](ArrowLifting.md). Here the relevant Sylow subgroup need not be normal.

## 1. A condition measured on invariant intervals

Let $P$ be a $p$-subgroup of $\operatorname{GL}(V)$. A $P$-invariant interval means $U<W$ with both subspaces invariant. Put $d=\dim W/U$, and let
$$
 e_P(U,W)=\log_q |\operatorname{im}(P_{(U)}\longrightarrow\operatorname{GL}(W/U))|,
$$
where $P_{(U)}$ fixes $U$ pointwise. All such logarithms are integer multiples of $1/f$. For a fixed integer $\lambda\ge0$ set
$$
 E(P)=\max_{0=W_0<\cdots<W_t=V}
 \sum_{j=1}^t
  \max\left\{0,\ \binom{d_j}2-\lambda d_j-e_P(W_{j-1},W_j)\right\},
 \qquad d_j=\dim W_j/W_{j-1},
$$
using all $P$-invariant flags. Take $c$ a nonnegative integer bounded by a fixed multiple of $\lceil\log_q(n+2)\rceil$ and computable in polynomial time from $n$.

**General criterion.** For a Sylow $p$-subgroup $S$ of $H$, require $E(P_i)\le c$ in each named space $V_i$, where $P_i$ is the projection of $S$. All conclusions of the theorem hold with this condition. By conjugacy it does not matter which Sylow subgroup is taken.

We explain first why the two stated alternatives fit. Write
$$
 \delta(P)=\binom{\dim V}2-\log_q|P|.
$$
This is nonnegative by unitriangularity in a suitable basis. In characteristic $p$, every nonzero representation of a finite $p$-group has a nonzero fixed vector, for instance by orbit counting over $k$, giving such a basis by induction.

For each invariant flag,
$$
 \log_q|P|
   \ \le\ \sum_j\big(d_j\dim W_{j-1}+e_P(W_{j-1},W_j)\big).
$$
Indeed count the successive pointwise stabilizer indices. Once the quotient map is given, its lifts to $W_j$ fixing $W_{j-1}$ differ by at most the indicated free lower-layer entries. Since $e_P\le\binom{d_j}2$, we obtain $E(P)\le\delta(P)$. The projection of a Sylow subgroup onto a group image is Sylow there. Hence in alternative 1, $\delta(P_i)\le C\log_q(n+2)$.

For a flag $F$ write $U(F)$ for its full strict unipotent group as in alternative 2. In that alternative a Sylow subgroup $P$ can be chosen containing $U(F)$. Every $P$-invariant subspace lies between consecutive terms of $F$, allowing endpoints. In fact a vector in one layer with nonzero class can be shifted by arbitrary vectors of the preceding term under $U(F)$. It follows that for a $P$-invariant interval $U<W$, the image of $P_{(U)}$ on $W/U$ contains the full strict unipotent group of the induced flag there. Choose a basis adapted to $F,U,W$. All shears from later to earlier distinct layers of this interval lift to shears fixing $U$. The induced jumps $a_l$ are at most $b$, so
$$
 e_P(U,W)\ge\binom d2-\sum_l\binom{a_l}2
          \ge\binom d2-(b-1)d/2.
$$
Thus $E(P)=0$ for $\lambda\ge b$. We will also need exact tests for the original alternatives after verifying the general criterion.

### Listing the invariant subspaces

Assume $E(P)\le c$ and set $D_0=2\lambda+1+\lceil\sqrt{2c}\rceil$. Every trivial invariant subquotient has dimension at most $D_0$ by inserting its interval in a flag. In particular each invariant subquotient has fixed-space dimension at most $D_0$ and has largest trivial quotient of dimension at most $D_0$. The latter quotient is by the span of $(u-1)v$ for group generators $u$ and vectors $v$.

Fix any invariant complete flag and its term $F_h$ of dimension $h$. If $W$ is any invariant $h$-space, put $A=W\cap F_h$, $d=h-\dim A$. The interval from $A$ to $W+F_h$ splits as the direct sum of two invariant $d$-spaces. Its group image has order at most $q^{2\binom d2}$. Hence
$$
                       d^2\le 2\lambda d+c,
$$
so $d\le D_0$. There are at most $q^{dD_0}$ possibilities for $A$, since it can be reached by $d$ successive invariant hyperplanes starting from $F_h$. At each step the hyperplanes contain the kernel of the largest trivial quotient. Similarly the image of $W$ modulo $F_h$ has at most $q^{dD_0}$ possibilities by successive invariant lines. For each pair of choices the number of complementary graphs giving $W/A$ is at most $q^{d^2}$. Thus the total number of invariant subspaces is at most
$$
                (\dim V+1)(D_0+1)q^{3D_0^2},
$$
polynomial in $n$.

List the invariant subspaces from zero by adjoining fixed lines in quotients and removing repetitions. Every invariant subspace is reached by unitriangularity. Stop with failure on exceeding the count bound or a fixed-space bound. Both failures prove the criterion false. With the full list, compute $E(P)$ as a maximum path sum over inclusions. The group orders for $e_P$ are obtained by unitriangular group operations. More explicitly one fixes the vectors of a basis of $U$ successively and computes the order of the image on $W/U$ by triangular sifting. We recall the required transport operations in Section 5.

## 2. A large irreducible action

We give an elementary bound which keeps the square of the exceptional dimension small. Write $\operatorname{UT}_m(k)$ for upper unitriangular matrices.

**Lemma.** If $G\le\operatorname{GL}_m(k)$ is irreducible and contains a $p$-group $P$ with $\delta(P)=\delta$, then
$$
           \operatorname{SL}_m(k)\le G
      \qquad\text{or}\qquad
           m\le 3(5+f)\sqrt{\delta+1}.
$$

*Proof.* Arrange $P\le\operatorname{UT}_m(k)$. Put $t=\lceil4\sqrt{\delta+1}\rceil$ and assume $m>t$. Let $W$ be the first $t$ coordinates and $B$ the complementary coordinates. Use the additive rectangle of matrices $1+x$ for $x\in\operatorname{Hom}(B,W)$, with $x$ zero on $W$. Its intersection with $P$ has index at most $q^\delta$. The corresponding additive subspace of maps contains a largest $k$-subspace $M$ of $k$-codimension at most $f\delta$. Indeed the original space has at most $f\delta$ defining prime-field equations. Each such equation is the trace of a $k$-linear form by nondegeneracy of the finite-field trace pairing, and one may impose vanishing of those forms.

The subgroup $P_W$ of $P$ lying in the upper unitriangular group on $W$ alone, extended by identity on $B$, preserves $M$ by left multiplication, using conjugation of the rectangle. Hence the annihilator
$$
 L=\{y\in\operatorname{Hom}(W,B): \operatorname{tr}(yx)=0\ \text{for every } x\in M\}
$$
satisfies $LA\subseteq L$ for $A=\operatorname{span}_k P_W$, using ordinary matrix trace. We have
$$
       \dim L\le f\delta,\qquad
       \dim A\ge\log_q |P_W|\ge\binom t2-\delta\ge t^2/4.
$$
We claim that for some nonzero $v\in W$ the image $Lv=\{yv:y\in L\}$ has dimension at most $4f\delta/t$.

For each successive column $j$ take the possible column vectors of elements of $A$ whose earlier columns vanish. The dimensions of these spaces sum to $\dim A$ and each is at most $t$. Thus at least $t/4$ columns have a nonzero such vector $v_j=a_j e_j$. The corresponding possible columns of $L$ contain $Lv_j$, since $La_j\subseteq L$ and the earlier columns of $a_j$ vanish. Their dimensions sum to $\dim L$, proving the claim. For this $v$, every covector $\phi$ vanishing on $W$ and on $Lv$ gives $v\phi\in M$ by the annihilator pairing. In particular $G$ contains $1+s v\phi$ for all $s\in k$.

For each $u$ in the orbit of $v$ define
$$
 \begin{aligned}
 A(u)&=\{\phi\in V^*:\ \phi(u)=0,\quad 1+s u\phi\in G\ \text{for every }s\in k\},\\
 K(u)&=\bigcap_{\phi\in A(u)}\ker\phi,\qquad V=k^m .
 \end{aligned}
$$
The covectors form a linear space by multiplication of the indicated matrices. The $K(u)$ are equivariant and have a common dimension $d$, with
$$
             1\le d\le t+4f\delta/t\le(5+f)\sqrt{\delta+1}.
$$
We can assume $m>3d$.

If $w$ is an orbit vector outside $K(u)$, then
$$
                          K(u)\subseteq K(w)+ku.
$$
Indeed the transvections along $w$ with covectors in $A(w)$ annihilating $u$ fix $u$ and preserve $K(u)$. Since $w\notin K(u)$ all these covectors annihilate $K(u)$. Taking annihilators gives the inclusion. It follows that $u\notin K(w)$ too, since otherwise equality of dimensions would give $K(u)=K(w)$. Thus $K(u),K(w)$ meet in a hyperplane of each.

The orbit spans $V$ by irreducibility, so choose such $u,w$ and put $D=K(u)\cap K(w)$. For any orbit vector $x$ outside $K(u)+K(w)$ the two hyperplanes cut out in $K(x)$ must coincide, since otherwise they span $K(x)$ inside that sum. Thus $K(x)=D+kx$. For any orbit vector $y$, choose $x$ outside $K(u)+K(w)+K(y)$, possible since $m>3d$. Then $K(x)\cap K(y)$ has dimension $d-1$ and lies in $D$, so $D\subseteq K(y)$. Thus $D$ is the intersection over the orbit, invariant and proper. Irreducibility forces $D=0$, and $d=1$. Hence $A(u)$ is the full annihilator of $u$. Taking a basis from the orbit supplies all elementary transvections in that basis and proves the lemma. $\square$

For later use set
$$
       a=9(5+f)^2,\qquad D_1=a\lambda+\lceil\sqrt{a(c+1)}\rceil.
$$
If a group containing $P$ acts irreducibly on an invariant subquotient of dimension $m$ and $E(P)\le c$, the projected $p$-group there has deficiency at most $\lambda m+c$ by Section 1. The lemma forces the full special linear group whenever $m>D_1$, since otherwise $m^2\le a(\lambda m+c+1)$. Importantly, $D_1^2=O(\log(n+2))$.

## 3. A short list of subgroups of a Sylow subgroup

Let $S$ be a Sylow $p$-subgroup of $H\le\prod_i\operatorname{GL}(V_i)$ satisfying the general condition. We define a list $\mathcal R$ of normal subgroups of $S$ using only $S$ and its representations, and include $S$ itself. For each space and every invariant interval of its projected group $P_i$, use the homomorphism $\rho$ of $S$ on the interval, and let $m$ be its dimension.

* For $m\le D_1$ include $\ker\rho$.
* For $m>D_1$ with $|\rho(S)|=q^{\binom m2}$, use a basis of its invariant complete flag. In this basis $\rho(S)=\operatorname{UT}_m(k)$. For every $j<m$ include
$$
                 R=\{s\in S: \rho(s)_{j,j+1}=0\}.
$$
* Other intervals supply no entries.

A full unitriangular group has only the coordinate prefixes as invariant subspaces, by the shear argument of Section 1. In the second case the displayed entry adds under multiplication. All listed groups are normal in $S$ and
$$
              \log_q[S:R]\le B_0=D_1^2+1.
$$
Section 1 gives polynomially many entries. The small image kernels can be found by listing the group image and taking Schreier differences for lifts of its elements. The additive cuts are just kernels to the additive group of $k$.

**Generation lemma.** For every intermediate group $S\le L\le H$,
$$
                     L=\langle N_L(R): R\in\mathcal R\rangle.
$$

*Proof.* Take a composition series of each named space as a module for $L$. This is a proof device, with no need to know the series. Take the actions on all their irreducible factors in any order. These are homomorphisms of $L$, and the corresponding subquotients occur among the intervals considered above. The image of $S$ in each factor is Sylow in the image of $L$.

At the current homomorphism $\rho$ let $K$ be the common kernel of the preceding actions in $L$, initially $L$ itself, and $K'=K\cap\ker\rho$. Put
$$
              G=\rho(L),\qquad M=\rho(K)\triangleleft G,\qquad U=\rho(S).
$$
We claim that $M$ is generated by elements each normalizing a subgroup $A\le U$ with $R=S\cap\rho^{-1}(A)$ on the list. For a small factor take $A=1$.

For a large factor $G$ contains $\operatorname{SL}_m(k)$ by Section 2. Use the basis with $U=\operatorname{UT}_m(k)$. Recall that a normal subgroup $M$ of such $G$ is scalar or contains $\operatorname{SL}_m(k)$ for $m\ge3$. Here is a proof. If $M$ is nonscalar then $[M,\operatorname{SL}_m(k)]$ is nonscalar. Otherwise each element of $M$ conjugates each elementary transvection to a scalar multiple of itself, necessarily the same matrix by its eigenvalues. Commuting with all elementary transvections forces a scalar. The nonscalar commutator group is normal in the special linear group and acts transitively on the lines by the doubly transitive action there. A normal subgroup with a nontrivial orbit has this property because its orbits form an invariant partition. Thus the special linear group is the product of the commutator group and a line stabilizer. The abelian group of transvections along that line, including the identity, is normal in the line stabilizer. Its conjugates generate the special linear group and have identical images modulo the commutator group. Hence that quotient is abelian and therefore trivial, by perfectness from the elementary three-index commutator formula.

Scalars normalize $U$. If $M$ contains the special linear group, generate it using upper elementary transvections, lower elementary transvections in adjacent positions and diagonal matrices in $M$. The elementary generators give the special linear group, and the diagonal matrices realize the remaining determinants. The upper and diagonal matrices normalize $U$. A lower adjacent transvection in position $(j+1,j)$ normalizes
$$
                      A=\{u\in U:u_{j,j+1}=0\},
$$
since this is the strict unipotent group for the flag with the $j$th subspace omitted. This proves the claim.

We now lift one such generator, retaining the earlier kernel conditions. Choose $k_0\in K$ with this image. Since $K$ is normal in $L$, the image of $S\cap K$ is Sylow in $M$, hence equals $U\cap M$. For $r\in R$ the commutator
$$
                k_0 r k_0^{-1}r^{-1}
$$
lies in $K$ and has image in $A\cap M$. Thus that image is realized by a member of $S\cap K$ which automatically lies in $R$. Consequently $k_0 R k_0^{-1}\le K'R$. Since $R\cap K'=S\cap K'$ is Sylow in $K'$, the group $R$ is Sylow in $K'R$. Conjugacy inside $K'R=RK'$ now allows a multiplier $k'\in K'$ with
$$
                         k'k_0\in N_L(R).
$$
Indeed the left factor from $R$ in a conjugating element of $RK'$ can be discarded. This retains both the current image and all earlier trivial images.

We have generated $K$ modulo $K'$ by elements in the listed normalizers that lie in $K$. Proceed through all factors. The final kernel acts trivially on all composition factors in all spaces and is therefore a normal $p$-subgroup of $L$. It lies in $S$ and so is covered by $N_L(S)$. This proves the generation lemma. $\square$

## 4. Small steps in the flags of all listed groups

For a $p$-group $Q$ acting on $V$, write $F(Q)$ for its ascending socle flag. Starting at zero, take at each step the full inverse image of the fixed space on the remaining quotient. The flag reaches $V$ by unitriangularity and is preserved by the normalizer of $Q$.

For $R\in\mathcal R$ let $R_i$ be its projection on $V_i$. Then $R_i$ is normal in $P_i$, so $F(R_i)$ is $P_i$-invariant. For the consecutive terms $W_{j-1}<W_j$ of this flag put $e_j=e_{P_i}(W_{j-1},W_j)$. We have
$$
                  \sum_j e_j\le\log_q[P_i:R_i]\le B_0 .
$$
Indeed consider the simultaneous image of $P_i$ on all the grades. In the successive projection onto the first $j$ grades, the kernel of forgetting the $j$th grade has order at least $q^{e_j}$ because the pointwise stabilizer of $W_{j-1}$ acts trivially on all earlier grades. But $R_i$ acts trivially on every grade. This proves the bound and explains the use of pointwise stabilizers in the criterion.

For $d\ge4\lambda+2$ one has $\binom d2-\lambda d\ge d^2/4$. Thus for every listed subgroup, in every named space, its socle flag satisfies
$$
             \sum_{j: d_j\ge4\lambda+2} d_j^2
                   \le 4(c+B_0).                                      \tag{1}
$$
The same holds for $S$ with $B_0$ replaced by zero. The contribution of all large steps together is logarithmic.

For every $S\le L\le H$, define
$$
 L[R]=\{\ell\in L: \ell_i\text{ preserves } F(R_i)\text{ for all }i\}.
$$
This contains $N_L(R)$. Therefore
$$
                       L=\langle L[R]:R\in\mathcal R\rangle .            \tag{2}
$$
No normalizers need to be computed. In the intended applications $L$ is specified as $H$ with the additional requirement of preserving some explicitly given subspaces. Each group on the right of (2) will then be obtained by a deterministic filtered transport with the extra constraints included.

## 5. The deterministic transport used in the proof

We record the operations to clarify the complexity of (2). Suppose source and target flags on the named spaces have matching dimensions and satisfy (1). Require the maps to match the flags, together with any further prescribed pairs of subspaces, and transport the given objects. A deterministic polynomial algorithm gives a representative, homogeneous generators and the order, or reports emptiness.

First choose splittings. On the steps of size at least $4\lambda+2$ list all possible linear identifications of corresponding grades. The list of simultaneous choices has size at most $q^{4r(c+B_0)}$ for $r$ named spaces by (1), polynomial since $r$ is fixed. With these choices fixed, the remaining homogeneous group before imposing the data has the full strict triangular kernel and on the smaller steps the product of the bounded general linear groups. This product is represented faithfully by permutations on the disjoint union of the small vector sets. Its nonabelian composition factors, and those of all its subgroups, have bounded order. For a successful list entry the homogeneous subgroup fixing the large grades pointwise is the same for every other success. Thus one takes its generators and the differences of successful representatives. The order is the subgroup order times the number of successful entries.

For each entry use filtered vector and subspace transport as in [Arrow lifting](ArrowLifting.md), Section 3. Here are details of the reductions. Maintain a permutation image with matrix lifts and a kernel in a fixed unitriangular basis. In any space acted on, including dual tensor spaces, use a stable filtration with trivial graded action of this kernel. Such a filtration is furnished by the successive images of the augmentation ideal of the kernel, starting with the whole space and taking the span of the images of the previous space under the generator differences from the identity. Normality gives stability, and the filtration terminates by unitriangularity.

Match vectors in order of filtration degree. Once the earlier entries match, their stabilizer acts affinely on the current entry, with kernel elements acting by translations. The translation image is a prime-field subspace, obtained from generators. Modulo it the affine action factors through the permutation image. Use a constant coordinate to make the action linear. Apply [Luks and Miyazaki, Theorem 1.4](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=4) to this representation of the permutation group. Transport follows from stabilization in two copies with a swapping generator, testing for a swapping element in the resulting stabilizer. Lift the representative and stabilizer generators by words and correct their translations in the kernel. This retains the whole transporter. The new triangular kernel is the kernel of the additive translation map.

For subspaces first match the graded spaces by the same theorem on subspace stabilizers, using a direct sum in the two-copy test. Pull the target back to the common graded space. After choosing splittings and a graded complement, the actual subspaces are graphs of strictly raising maps $F$ from the common graded space to the complement. A group matrix written in these two parts acts by
$$
                    F\longmapsto (C+DF)(A+BF)^{-1}.
$$
Here $C$ is strictly raising. At the first unmatched positive degree difference, a variation of $F$ enters linearly through the degree-preserving parts of $D$ on the left and $A^{-1}$ on the right. Variation of the inverse contributes only at later differences because its multiplier is strictly raising. Thus the affine procedure above applies to successive differences. After each constraint one keeps a representative and the full homogeneous subgroup for imposing the next one.

The permutation operations use [standard sifting with words](https://doi.org/10.1109/SFCS.1980.34). Triangular groups use sifting by prime-field coordinates in increasing distance from the diagonal, keeping pivots and sifting their commutators and $p$th powers, as in [Growing core](GrowingCore.md). The kernel of an additive map is generated normally by generator commutators, generator $p$th powers and words from a basis of linear dependencies of the images. Normal closure is by sifting conjugates. Orders multiply from the permutation image and triangular kernel. One can also impose the identity on every flag grade from the outset, in which case the entire starting homogeneous group is triangular.

This proves the deterministic transport assertion. In particular each $L[R]$ in (2) can be found with generators. Their union is a polynomial list giving $L$ itself. We will obtain the order of $H$ separately, without a general matrix group order procedure.

## 6. Certifying and selecting just one Sylow subgroup

Guess one tuple of flags $F_i$ in the named spaces, using canonical reduced subspace encodings, increasing dimensions and fixed padding. Require (1) with zero in place of $B_0$. Form
$$
                S=H\cap\prod_i U(F_i)
$$
by the deterministic test of Section 5 with identity on all grades. Compute $P_i$ by projection. Require $F_i=F(P_i)$ and verify $E(P_i)\le c$ by Section 1. Compute the order of the subgroup of $H$ preserving the flags by Section 5. Require its $p$-part to be $|S|$.

These tests imply that $S$ is Sylow in $H$. If $S$ were proper in a larger $p$-subgroup, its normalizer there would strictly contain $S$, by the normalizer condition for finite $p$-groups. This normalizer would preserve the computed flags, contrary to the order test. Conversely a true Sylow subgroup satisfying the criterion gives such flags. Their full strict kernel in $H$ is exactly the Sylow subgroup since that kernel is a $p$-subgroup containing it. The order test then passes. Thus at this point the possible guesses correspond bijectively to Sylow subgroups, and on inputs failing the condition there are none.

### Intrinsic composition series

For a surviving guess recover generators of $H$ by (2) with $L=H$. In each named space obtain the full lattice of invariant subspaces for the projection of $H$ by filtering the list for $P_i$ against the recovered generators. Choose a fixed deterministic maximal chain in this lattice, using reduced coordinates to break ties. It is a composition series and depends only on $H$ in the given coordinates. Use the resulting simple factors in a fixed order. All induced spaces have fixed deterministic bases from the ambient coordinates.

We will choose a complete flag inside each such factor. Start with $L=H$ and after each choice restrict $L$ further to preserving the chosen flag, imposed by taking the inverse images of its terms in the original space. At each step require that the projection of the guessed $S$ fixes the chosen flag. Consequently $S\le L$ whenever we continue. By (2) and Section 5 we recover generators of this current $L$ at each step, using the same original list $\mathcal R$.

Let $G$ denote the image of this current $L$ on the factor being treated, of dimension $m$.

**Small dimension.** For $m\le D_1$, list $G$ in the matrix space of size $q^{m^2}$. Choose the first complete flag in a fixed ordering whose stabilizer in $G$ has the same $p$-part of its order as $G$. There is one by unitriangularity of a Sylow subgroup, and complete flags can be listed by bases within the same polynomial bound. Record its orbit size by group orders.

**Large dimension.** For $m>D_1$, the original projection of $H$ on this simple factor contains $\operatorname{SL}_m(k)$ by Section 2. The image of $S$ is full upper unitriangular in a suitable basis. Hence $G$ still contains that unitriangular group. We need the following description.

If $G\le\operatorname{GL}_m(k)$ contains the upper unitriangular group, its invariant subspaces form a subchain of the coordinate flag. Inside each successive block of the subchain, $G$ contains the special linear group acting on that block alone. For the latter assertion take any absent coordinate prefix of length $j$ and choose $g\in G$ moving it. Upper triangular row and column elimination writes $g$ as an upper unitriangular matrix, a monomial matrix, and another upper unitriangular matrix in that order. Indeed one may pivot at the last nonzero row of the first column, clear above by row additions and clear the rest of that row by column additions, then continue on the remaining rows and columns. The monomial part therefore belongs to $G$ and moves the same prefix out of itself. Its permutation sends some earlier letter to $r>j$ and a later one to $s\le j$. Conjugating an upper elementary subgroup gives the entire root subgroup in position $(r,s)$. If $s<j$, commute with the upper group in $(s,j)$ to get $(r,j)$. If $r>j+1$, commute with the upper group in $(j+1,r)$ to get $(j+1,j)$. Together with the upper groups this supplies all elementary matrices within each claimed block.

It follows that every complete flag refining the invariant subchain lies in the same orbit as the coordinate flag. Indeed the separate special linear groups act transitively on the complete flags in their blocks, since determinants of changes of basis can be corrected by rescaling one basis vector. This orbit consists exactly of those refinements, and these are exactly the complete flags fixed by some Sylow $p$-subgroup of $G$. The last assertion uses the unique invariant complete flag of the full upper unitriangular group and Sylow conjugacy.

Find the invariant subchain by testing the terms of the flag fixed by the projection of $S$ against the generators of $G$. Choose a deterministic refinement in the original fixed coordinates using only the invariant subchain, for example by extending bases in a fixed order. The number of refinements, hence the orbit size to record here, is the product over block dimensions $d$ of
$$
                       \prod_{h=1}^d \frac{q^h-1}{q-1},
$$
where each factor is the number of lines at the corresponding stage in a quotient.

### Why the choice is unique

In either case the chosen flag depends only on the current group and the original coordinates. In particular the large-dimensional rule uses the **entire** invariant subchain and discards the auxiliary basis in which the unitriangular subgroup was exhibited. Thus independently of the guess we have specified a definite descending chain of subgroups starting at the true $H$.

At every step the new stabilizer has the full $p$-part of the old order, by choice of flag in the projected group and the orbit-stabilizer formula. The description of the large-dimensional choice continues to apply throughout this abstract chain, since every intermediate group of full $p$-part contains a Sylow subgroup of $H$ and its image on each large original factor is still full unitriangular in some basis. At the end the group preserves a complete flag in every named space. Its intersection with the strict unipotent groups is a normal $p$-subgroup with index prime to $p$, by looking at the diagonal entries. Therefore the final group contains exactly one Sylow subgroup of $H$.

Any successful guess supplied a Sylow subgroup contained in every stabilizer, so it must be this one. Conversely this final Sylow subgroup satisfies every test. Its original socle flags are forced and all further computations are deterministic. This proves unambiguity without a canonical form algorithm for general matrix groups. The group order is also available, by multiplying the recorded orbit sizes by the final subgroup order obtained through Section 5 on complete flags.

### Exact tests of the two alternatives

To recover the condition of the opening theorem use $\lambda=b$ and $c=C\lceil\log_q(n+2)\rceil$. Alternative 1 is now a direct comparison of the integer $q^{\binom{\dim V_i}2}/|P_i|$ to the threshold. For alternative 2 list all $P_i$-invariant subspaces. Keep those $W$ such that $P_i$ contains all $1+x$ with $\operatorname{im}x\subseteq W\subseteq\ker x$. Test on elementary shears, using a prime-field basis of coefficients. These subspaces form a chain since invariance under all shears at one cut forces every other invariant subspace to be comparable to that cut.

If the second alternative holds, by Sylow conjugacy a conjugate flag has its strict group inside $P_i$. Each cut of that flag is $P_i$-invariant. Indeed among subspaces invariant under the strict group it is unique in its dimension, and $P_i$ has an invariant complete flag. All its cuts therefore appear in the retained chain. Conversely the shears at all retained cuts generate the strict group of the chain, by elementary matrices in an adapted basis. Thus alternative 2 is exactly the test that successive jumps in the chain are at most $b$. This verifies the original disjunction on every mode after the more general test, without guessing which alternative holds.

## 7. Comparison and counts

For ordinary comparison run the unique recognition on the source and on the target. An isomorphic target must pass whenever the source passes. Any comparison conjugates the full groups and takes a source Sylow subgroup to a target Sylow subgroup. After a target automorphism it therefore carries the selected Sylow subgroup to the selected one. It then transports the two tuples of socle flags. Conversely an actual comparison with the stated flag constraints suffices. This last test is deterministic by Section 5, and it supplies a representative when successful. This proves the positive assertion with just the source condition. With the conditions on both sides, require failure of the final flagged comparison for nonisomorphism.

For bilinear maps the required output component of every representative and every group generator is recovered on the spanning values. The determinant triples of the recovered source generators generate the determinant image in $(k^\times)^3$. Multiply this subgroup by the determinant triple of a comparison representative. This gives the full set of possible triples, each with count $|H|$ divided by the order of the image. Hence determinant conditions introduce no further ambiguity.

A group can fail even the general condition. For example, if a projection is scalar in increasing dimension, its Sylow $p$-subgroup is trivial, and the single interval from zero to the full space already has cost quadratic in the dimension for fixed $\lambda$. Thus the method supplies no unconditional UP bound for ordinary tensor isomorphism.

## 8. Examples separating the conditions

Take $r$ ordered blocks, of sizes $d_i\ge3$, and two spaces
$$
                 X=\bigoplus_{i=1}^r X_i,\qquad
                 Y=\bigoplus_{i=1}^r Y_i,\qquad
                 \dim X_i=\dim Y_i=d_i.
$$
Use bases $x_{ia},y_{ia}$ in the blocks. Define the kernel $M$ to be the sum of all $X_i\otimes Y_j$ for $i<j$ and all lines $k(x_{ia}\otimes y_{ia})$. Take the bilinear map into $(X\otimes Y)/M$ induced by tensor product.

If $x\ne0$ has last nonzero block $i$, the fiber
$$
                     \{y:x\otimes y\in M\}
$$
has dimension $\sum_{j>i}d_j+\epsilon$, where $\epsilon=1$ if the last block has only one nonzero coordinate and is zero otherwise. Indeed all earlier blocks of $y$ must vanish and the $i$th block must give a diagonal pure matrix with the $i$th block of $x$. The analogous statement holds for $y$ with the order reversed. In particular the map is concise. These dimension ranges separate the indices and recover the entire prefix flag of $X$ and suffix flag of $Y$, together with the coordinate lines in each quotient block.

Thus each projected group preserves its flag and induces only monomial matrices in the blocks. Each contains the whole strict unipotent group of its flag, since every resulting correction to a diagonal term lies in a permitted off-diagonal block. Every block monomial tuple occurs in each projection, by using the corresponding permutations in the other mode. It follows that the $p$-part of the index in either mode is
$$
                      \prod_i \frac{q^{\binom{d_i}2}}{(d_i!)_p},
$$
where each denominator means the $p$-part of that factorial and is taken inside the product. In particular constant block sizes three give the second alternative with index $p$-part exponential in the block count.

For a stronger separation let all but one of the blocks have size three, with the remaining size $s=3+\lfloor\sqrt{\log_q r}\rfloor$. The first alternative fails eventually for every fixed polynomial cutoff since dense length grows polynomially in $r$. The second also fails for every fixed $b$. Indeed any strict group of a flag of jumps at most $b$ contained in a projection must preserve the block flag. On the large block it would therefore induce a group containing the strict group of a flag with jumps at most $b$, by the interval argument of Section 1. The latter has order at least $q^{\binom s2-(b-1)s/2}$, whereas the monomial group has $p$-part $(s!)_p\le p^{s/(p-1)}$.

Nevertheless the general criterion holds with $\lambda=1$ and $c=O(\log n)$. Choose Sylow subgroups containing the strict groups of the original block flags. For any interval of an invariant flag the lower bound of Section 1 on $e_P$ subtracts only the sum of $\binom a2$ over its induced jumps $a$. Those coming from blocks of size at most three cost at most their dimensions and are paid for by $\lambda d$. Over a whole flag, the induced jumps coming from the large block have total size $s$, since all terms of the flag are comparable with every original block boundary. Their total cost is at most $\binom s2$. This proves the assertion.
