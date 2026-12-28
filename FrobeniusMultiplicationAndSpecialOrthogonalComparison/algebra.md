# Special-linear comparison of Frobenius multiplication tensors

## 1. Result and conventions

Work over $k=\mathbb F_3$ with explicit finite-dimensional associative unital algebras. An algebra is Frobenius if some linear functional $\lambda$ gives a nonsingular pairing $B(x,y)=\lambda(xy)$. We allow nonsymmetric pairings, noncommutative algebras, arbitrary radical length and arbitrary semisimple quotients. A split local commutative algebra is Gorenstein when its socle is a line, equivalently when it is Frobenius.

**Theorem 1.** The following problems are equivalent by deterministic polynomial-time Turing reductions.

1. One tensor with a special orthogonal first mode and two general linear modes.
2. Algebra isomorphism of Frobenius algebras with determinant one on the whole algebra.
3. Special-linear tensor isomorphism on multiplication tensors of Frobenius algebras, with independent changes in all three modes.
4. Either of the last two problems restricted to standard graded split local commutative Gorenstein algebras of socle degree four.

The reduction to degree four can start from arbitrary diagrams measuring one orthogonal determinant. In particular it is a many-one reduction from problem 1. The converse for arbitrary Frobenius algebras produces special orthogonal queries. It does not reduce problem 1 to ordinary TI.

For the diagram convention and its realization by one special orthogonal mode see [the symmetric trilinear construction](../FlagQuotientsAndOrthogonalTensorComparison/eighteen-orthogonal.md) and [the associative construction, Section 10](../CoupledClassicalActionsAndMovingAlternatingForms/structure.md). Ordinary TI is available by marking a fixed unit line. We can include polynomial lists of vector spaces, linear and bilinear arrows, pins and their duals. Maps on included subspaces and quotients are forced by inclusions and projections.

For a multiplication comparison $T(xy)=R(x)S(y)$ the unit gives
$$
 R=L_a\phi,\qquad S=R_b\phi,\qquad T=L_a R_b\phi ,
$$
where $L_a,R_b$ denote left and right multiplication by units and $\phi$ is an algebra isomorphism. Indeed $a=R(1), b=S(1)$ and surjectivity forces both to be units. Cancelling them gives the isomorphism. Thus
$$
                         \det R\det S\det T=\det\phi
$$
over $k$. Requiring all three determinants positive is equivalent to requiring a positive algebra isomorphism, since the identity units work in the converse direction. For each positive isomorphism, the number of positive triples above it is the product of the kernel orders of the two regular determinant characters of the unit group. We return to independently disguised tables in Section 6.

## 2. A quartic construction

Start with a concise symmetric trilinear table $C$ on a space $V$ of positive even dimension $n$ with a nonsingular symmetric metric $H$. We ask for one isometry preserving $C$ with positive determinant. We can require
$$
                      H\notin \{C(v,-,-):v\in V\}.                 \tag{1}
$$
Here is a detail ensuring this promise costs nothing in the [earlier reduction](../FlagQuotientsAndOrthogonalTensorComparison/eighteen-orthogonal.md). In its marker block take $d_2=d_4=1$ by choosing the two identity shifts on the data block, possible because its dimension is prime to three. All other conditions of the construction are unchanged. If $C(v,-,-)=H$, then testing on $e_1$ and the data block kills the data component of $v$. On the marker block a consecutive pair $e_2,e_3$ forces $v_1=0$. Testing on $e_2,e_2$ and $e_4,e_4$ gives $v_2=v_4=1$. Testing on $e_1,e_3$ now gives $v_2+v_4=0$, a contradiction.

On $W=kt\oplus ks\oplus V$ specify a symmetric four-linear table $F$ by the following entries and all their permutations, taking all other entries zero.
$$
 \begin{gathered}
 F(t,t,t,t)=F(t,t,t,s)=F(s,s,s,t)=1,\\
 F(t,t,x,y)=H(x,y),\qquad F(s,x,y,z)=C(x,y,z)
                  \quad(x,y,z\in V).
 \end{gathered}                                                   \tag{2}
$$
This is a multilinear table, with no division by factorials or passage to its diagonal polynomial.

**Lemma.** Every invertible $f:W\to W'$ satisfying $F'(f-,f-,f-,f-)=\mu F$ for $\mu\in k^\times$ has $\mu=1$ and has the unique form
$$
                 f=a\,\operatorname{diag}(1,1,h),\qquad a=\pm1 ,
$$
with $h$ a simultaneous comparison of $H,C$. Every such choice works.

In characteristic three the map $w\mapsto F(w,w,w,-)$ is linear over $k$. Its image is exactly $\langle t^*,s^*\rangle$, since $t,s$ give independent covectors there and cubes from $V$ lie in $ks^*$. Its image annihilator recovers $V$. The condition $F(w,V,V,V)=0$ then recovers $kt+V$. Write
$$
       f(t)=a t'+v,\qquad f(s)=b s'+c t'+w,\qquad f|_V=g .
$$
The entries on $t,s,V,V$ imply $ac H'+b C'(v,-,-)=0$ after transport by $g$. By (1) and conciseness, $c=0$ and $v=0$. The entries on $s,s,V,V$ give $2b C'(w,-,-)=0$, so $w=0$. The entries $t^4,t^3s$ now give $\mu=1$ and $a=b$. The other equations say precisely that $h=ag$ is an isometry carrying the trilinear table. This proves the lemma.

### The algebra and its determinant

Take the symmetric algebra on $W$ and in each degree $i\le4$ quotient by the radical of contraction against $\operatorname{Sym}^{4-i}W$ using $F$. Kill degrees above four. The kernels form a homogeneous ideal because a factor in a product can be moved to the testing argument. The resulting algebra $A_F$ is generated in degree one, local, and has perfect complementary pairings with the top line via evaluation by $F$. Hence it has socle precisely that line. Its multiplication tables need only spaces through degree four. The first contraction has zero kernel, as follows from the two marker covectors and the nonsingular $t,t,V,V$ entries.

The middle degree is the quotient by the radical of the symmetric matrix on $\operatorname{Sym}^2W$. The space $tV$ is a nonsingular summand carrying $H$. The plane on $ss,ts$ is hyperbolic. Replace $tt$ by $tt-ss$ to make it orthogonal to that plane. In the remaining part the $n+1$ vectors of $k(tt-ss)\oplus sV$ pair against $\operatorname{Sym}^2V$ by $H$ and the slices of $C$. These functionals are independent by (1) and conciseness. The latter space is totally isotropic, so its surviving quotient has dimension $n+1$, paired perfectly with the first side. This gives the Hilbert function
$$
                       (1,\ n+2,\ 3n+4,\ n+2,\ 1).
$$
The determinant on $tV$ is $\det h$. On $ss,ts$ the action is identity. On the two remaining paired spaces the determinant product is one by the perfect pairing and $\mu=1$.

Every ungraded algebra isomorphism preserves radical powers, whose associated graded algebra here is the original graded algebra. Its induced first map satisfies the lemma, since fourfold multiplication recovers $F$ with multiplier the top map. Conversely every map in the lemma extends to a graded isomorphism by the contraction construction. The outer degrees cancel in pairs and the total determinant is $\det h$, in bases using paired outer frames and corresponding middle frames. More explicitly use a basis of $V$ on $tV$, the displayed plane basis, a basis of $k(tt-ss)\oplus sV$ and a dual basis on its paired quotient. This gives the reduction in Theorem 1. Each original simultaneous comparison has exactly two graded lifts. All ungraded lifts above a fixed graded map form a torsor under the group inducing identity on the graded algebra, a subgroup of a unitriangular group and hence of odd order. These are separate factors from the multiplication isotopies.

For a split local commutative algebra with one-dimensional socle, a functional nonzero on the socle has perfect product pairing. Indeed every nonzero ideal meets the socle by taking its last nonzero radical multiple. Conversely the annihilator of the maximal ideal in a split local Frobenius algebra has dimension one by the perfect pairing.

## 3. Preparing arbitrary Frobenius algebras

We now prove the upper bound of Theorem 1. The role of the semisimple quotient is to control changes of the Frobenius functional. We build on [the socle calculation](../SLFrobeniusSocle/Proof.md) and [the filtered argument](../FilteredFrobeniusOrientation/FrobeniusOrientation.md). We need the whole determinant, and allow both an unbounded number of simple factors and unbounded matrix degrees.

Write $J$ for the radical and $S=A/J=\prod_i M_{b_i}(E_i)$. Use the explicit deterministic fixed-characteristic radical and quotient theorem of Rónyai as stated by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). A Frobenius functional is a cyclic vector of the left module $A^*$ with $(a\lambda)(x)=\lambda(xa)$. In $A^*/JA^*$ each matrix factor acts on a sum of column modules, identified using matrix units. A cyclic vector exists precisely when the number of copies for each factor is at most $b_i$. Indeed its columns must be independent and coordinate columns then work. Lift a cyclic vector to $A^*$. The quotient by its generated submodule equals its own radical multiple and hence vanishes by nilpotence. This detects and constructs the required functional.

The Nakayama automorphism is defined by $\lambda(xy)=\lambda(y\nu(x))$. It is invertible by nondegeneracy and multiplicative by rotating two factors. Denote its action on $S$ by $\bar\nu$. For any isomorphism $\phi:A\to A'$ there is a unique unit $u$ with $\lambda'(\phi(x))=\lambda(ux)$. Indeed the pairing identifies functionals with elements and nonsingularity forces $L_u$ invertible. With this convention
$$
              \phi^{-1}\nu'\phi=\operatorname{Int}(\nu(u))\,\nu ,
                                                        \tag{3}
$$
as is seen by rotating $ux$ and cancelling $\nu(u)$ on the right. Inner automorphisms have determinant one since $B(xa,y)=B(x,ay)$ makes $R_a$ and $L_a$ adjoint under a perfect pairing. Any unit in the quotient lifts to a unit.

### Fixing the quotient action without exponential enumeration

Use a permutation list of the primitive central idempotents of $S$ and, on each factor, all conjugates of a chosen field generator supported on it. Use common field models by degree. These lists and field identifications are available deterministically by fixed-field factorization, or by the [Frobenius-fixed-space construction](../CoupledClassicalActionsAndMovingAlternatingForms/circuits.md). Pinning entries of a permutation is an ordinary diagram constraint. By testing possible next images successively, find one feasible list match or emptiness. For the self-action, with each successive prefix fixed, complete one feasible list permutation per possible next image. These transversals generate the projected group. We only need the attainable determinant signs over one cross match, the source identity permutation and each projected generator. This follows because the kernel and any lifts of the generators generate the source group. In particular no actual algebra comparison is needed to find the list matches.

For any such problem identify corresponding matrix quotients using the selected center map. A center-linear automorphism of a full matrix algebra is inner, as follows by carrying matrix units to matrix units and applying the first column to a nonzero vector in the first diagonal image. By postcomposing with inner automorphisms we may thus prescribe the entire quotient action to be identity in these coordinates without affecting sign. After this alignment $\bar\nu'$ and $\bar\nu$ agree on the center by (3). They differ by a computable inner automorphism of $S$. Adjust $\lambda'$ by left multiplication by a fixed unit so that they agree on all of $S$. Indeed (3) for the identity map allows any prescribed inner correction on the left of $\bar\nu'$, by lifting its implementing unit through $\bar\nu'$. For source self-comparisons with the identity quotient use the same functional on both copies.

Now (3) forces $u\bmod J=c\in Z(S)^\times$. These central components are multiplicative on source comparisons fixing $S$, and for any cross problem they transform by multiplication by the source components on precomposition. This follows by substituting the functionals in succession and using the identity quotient action. To make $c$ visible in a diagram use $K=\{x:Jx=0\}$. The two annihilators of $J$ coincide by the perfect pairing and $\nu(J)=J$. The map
$$
        K\longrightarrow S^*,\qquad x\longmapsto
                          (\bar y\longmapsto\lambda(yx))
$$
is an isomorphism by nondegeneracy and dimension. In these coordinates $\phi|_K$ is the dual of $L_c$ by the defining equation for $u$. Thus we can force multiplication by each $c_i$ on an $E_i$ line by taking a dual and restricting to the corresponding scalar subspace, which gives $c_i^{-1}$, then inverting again by a multiplication arrow with fixed unit output. All operations on these lines below are named linear and bilinear arrows over $k$.

## 4. Perfect pairings on the sections

Let $J^0=A$, and put $K_i=\operatorname{Ann}(J^i)$ with $K_0=0$. The left and right annihilators agree. Indeed the two perpendiculars of $J^i$ are its two annihilators by the ideal property and nonsingularity, and rotating by $\nu$ identifies the perpendiculars since $\nu(J^i)=J^i$. Use the simultaneous sections
$$
 D_{ij}=\frac{J^i\cap K_{j+1}}
 {(J^{i+1}\cap K_{j+1})+(J^i\cap K_j)}
                      \qquad(i,j\ge0).
$$
They are $S$-bimodules, since either radical multiplication raises the first index. Ordered bases of lifts of the sections give a basis by first filtering by powers of $J$, then by the $K_j$ on each quotient. Thus the total determinant is the product on these sections with a known change of frame. The pairing $B$ gives perfect pairings $D_{ij}\times D_{ji}\to k$. For example the left kernel upstairs is the intersection of $J^i\cap K_{j+1}$ with $K_j+J^{i+1}$, precisely the displayed denominator. The right kernel follows in the same way. For the induced comparison the rule on each pair is
$$
             B'(\phi x,\phi y)=B(c x,y),                         \tag{4}
$$
since the radical correction to a lift of $c$ vanishes on the sections.

On the direct sum of these sections take the perfect bilinear form pairing just opposite sections in the indicated order. Let the commutative semisimple algebra $Z(S)\otimes_k Z(S)$ act by $z\otimes w:x\mapsto zxw$. This is a product of finite fields, since finite fields are separable. The adjoint on this algebra is
$$
                   \theta(z\otimes w)=w\otimes\bar\nu(z),
$$
by associativity and rotation. This is an automorphism which need not square to the identity. Split each section by its primitive field idempotents. A component $P$ pairs perfectly on its right with the unique component obtained by swapping $i,j$ and applying $\theta$ to its idempotent. This follows by inserting the idempotent in the adjoint equation. These successors form cycles, discarding zero components. The field map on each edge is the restriction of $\theta$. All these spaces are transported, since we fixed the quotient action, and the constructions agree in the source and target.

Consider one cycle of length $l$. Use successive edge maps to identify all fields with $E=\mathbb F_{3^e}$. Let $\sigma_j$ be the resulting field map on edge $j\to j+1$ with subscripts modulo $l$, starting at zero. It is identity except possibly on the last edge, where it is $\beta$. Write $F_j$ for the unknown $E$-linear map on component $j$ of common dimension $b$. Let $m_j$ be the component of $c\otimes1$. The matrices $H_j$ for the pairings are determined by writing them as
$$
          \operatorname{Tr}_{E/k}\!\left(x^t H_j\sigma_j^{-1}(y)\right).
$$
Indeed testing with all scalar multiples of the first input and using trace duality recovers an $E$-valued pairing, with the asserted rule on the second input by adjointness. Its matrix is invertible. With target matrices $H'_j$, (4) becomes
$$
           F_j^t H'_j\sigma_j^{-1}(F_{j+1})=m_j H_j .              \tag{5}
$$
All basis changes, including expanding field bases to $k$-bases, are recorded once. Each $m_j$ is a known embedding of one component of $c$, and can be carried by extending its scalar line to $E$.

## 5. Computing the sign of each cycle

Put $p_j=\det_E F_j$ and $r_j=m_j^b\det H_j/\det H'_j$. The desired contribution is $\prod_j\operatorname{Nm}_{E/k}p_j$. Its inputs satisfy
$$
                      p_j\sigma_j^{-1}(p_{j+1})=r_j .              \tag{6}
$$
All constants, products, inverses, field automorphisms and powers on scalar lines can be imposed by polynomial-size diagrams. For example multiplication $E\times E\to E$ forces the output scalar to be the product, and powering can use repeated squaring. The norm to $k$ is the power $(3^e-1)/2$ and the resulting line restricts to the ground-field line. There is no enumeration of field elements.

For even $l$, take the norms of (6) on alternate edges to get the answer. For odd $l$ we have
$$
 p_0\beta^{-1}(p_0)=\prod_{j=0}^{l-1}r_j^{(-1)^j}.
$$
If $\beta$ has even order, write $\beta^{-1}(x)=x^{3^t}$ and $g=\gcd(t,e)$. The integer $\gcd(1+3^t,3^e-1)$ divides $3^g+1$. Indeed modulo that gcd, $3^t=-1$ and $3^e=1$, and in a Bezout expression for $g$ the coefficient of $t$ is odd because $e/g$ is even. Also $3^g+1$ divides $(3^e-1)/2$ by the even geometric factorization. Thus there exists a computable exponent $h$ satisfying
$$
             (1+3^t)h\equiv(3^e-1)/2\pmod{3^e-1}.
$$
It gives $\operatorname{Nm}p_0$ by powering the known scalar product. The other norms follow successively by (6).

### Odd cycles whose field twist has odd order

This includes the identity field automorphism. Fix the square class of each component of $c$. Only polynomially many vectors of classes need consideration. They are binary characters on the group fixing the quotient, by Section 3. Any binary linear test on them is an ordinary TI query by the field norm rule. Find a cross vector by successive bit tests. For the identity quotient on the source, start with the zero span and test a basis of its annihilator for value one. On success complete one vector realizing that test and enlarge the span. Stop when all tests fail. Determine signs over the zero vector and these basis vectors and translate by the signs over one cross vector. This suffices by the same kernel and generator argument as for the list action. In this step the normalization of the quotient is already fixed.

In each odd cycle with odd twist choose constants $\rho_j$ of the prescribed square classes of $m_j$. The class under field extension is obtained by raising the base sign to the relative degree. Nonsquares can be found by starting at $-1$ and taking square roots while possible. Each step doubles the two-power order, and roots are found by splitting quadratics in fixed characteristic. Enlarge the diagram by variable nonzero field scalars $z_j$ with
$$
                z_j\sigma_j^{-1}(z_{j+1})=\rho_j/m_j .            \tag{7}
$$
Every original comparison lifts. Indeed recurrence around the cycle asks for $z_0\beta^{-1}(z_0)$ to equal a square, by the alternating product rule. If $D$ is the odd order of $\beta$, the product
$$
                     \prod_{i=0}^{D-1}\beta^{-i}(v)^{(-1)^i}
$$
times its $\beta^{-1}$-image is $v^2$. This proves solvability.

Use the comparison $G_j=z_j F_j$ on a new copy of the component, forced by the scalar multiplication arrow. By (5) and (7) their direct sum is an isometry of a **fixed** nonsingular bilinear pairing, using source matrices $\rho_j H_j$ and target matrices $H'_j$ around the cycle. The actual determinant wanted is its determinant times $\prod_j\operatorname{Nm}(z_j)^{-b}$. We carry all such correction factors on lines. Thus the answer is independent of the choices in (7).

### From bilinear isometries to one symmetric determinant

For a nonsingular bilinear matrix $B$ put $D=B^{-1}B^t$. Isometries intertwine $D$, and $D^t B D=B$. Split into the generalized $-1$ space and the complementary primary part. The two are perpendicular in both directions because the adjoint of $D$ is $D^{-1}$, so a power of $D+I$ killing one side transfers to an invertible operator on the other side. On the first part $B-B^t=B(I-D)$ is nonsingular alternating. Its isometry determinant is fixed by the ratio of the source and target Pfaffians. On the rest $B+B^t=B(I+D)$ is nonsingular symmetric. Keep all original conditions and measure just this latter determinant, accounting for the known adapted frame changes. The Pfaffian identity holds in odd characteristic by the integral polynomial congruence identity, or by alternating elimination.

Take the orthogonal sum of the remaining symmetric spaces and a unit metric line carrying the product of every computed sign, the desired sign and all frame corrections. This is a single special orthogonal diagram query. The underlying algebra comparison and every equality in the construction remain imposed. Every comparison lifts, and its requested sign is equivalent to determinant one on this sum. The numbers of sections, field factors, cycles and binary basis tests are polynomial. This completes the general upper bound in Theorem 1. $\square$

## 6. Hidden coordinates and signs on the unit group

The result for multiplication tensors permits independent unknown bases. Here are the details, including the possibility of signs introduced by those bases.

Given a bilinear map $U\times V\to W$, compute the algebra of pairs $(P,Q)$ with $T(Px,y)=T(x,Qy)$, multiplying the second component in reverse order. On a promised unital multiplication, setting each input to the unit shows the pairs are $(R_a,L_a)$. The opposite of this algebra therefore gives a model $A$ of the input algebra. The spaces $U,V$ are respectively its right and left regular modules. Find generators $u,v$ by the cyclic-vector argument in Section 3, also applied to the opposite algebra. The maps
$$
              a\mapsto ua,\qquad b\mapsto bv,\qquad
              c\mapsto T(u,cv)
$$
recover based input and output identifications. Indeed $T(ua,bv)=T(u,(ab)v)$ and the output map is invertible because regular generators correspond to units. These tests can also verify a proposed presentation by checking all identities and ranks.

Use the determinants of these identifications on both sides to translate requested mode signs to signs $\epsilon_R,\epsilon_S,\epsilon_T$ in algebra coordinates. Then the required algebra sign is $\delta=\epsilon_R\epsilon_S\epsilon_T$. The left and right unit signs must be $\epsilon_R/\delta,\epsilon_S/\delta$, independently. To test this on the left, the unit group maps onto $S^\times$ with kernel $1+J$ of odd order. On the radical layers take the total number of copies of each column simple. The determinant is the product of the norms of the field determinants to these multiplicities. Every norm is onto by cyclicity of finite field units, so any odd multiplicity gives both signs. The right side uses right modules, and in a Frobenius algebra the two unit characters agree by adjointness. This also gives the factor sizes in Section 1 using the order of $S^\times$ times $|J|$. No presentation changes are silently treated as determinant one.

## 7. The socle-degree boundary

**Theorem 2.** For split local commutative Gorenstein algebras, consider the whole-algebra sign, or equivalently the three special-linear signs on their multiplication tables. For each fixed socle degree $s$ the following hold.

| Socle degree | Standard graded | Grading not required |
|---|---|---|
| $s\le2$ | Deterministic polynomial time | Deterministic polynomial time |
| $s=3$ | Equivalent to ordinary TI | Equivalent to ordinary TI |
| Even $s\ge4$ | Equivalent to special orthogonal TI | Equivalent to special orthogonal TI |
| Odd $s\ge5$ | Equivalent to ordinary TI | Equivalent to special orthogonal TI |

Here $J^{s+1}=0$ and $J^s\ne0$. In the graded column one may forget the grading when taking isomorphisms. These algebras are generated in degree one. For signs we always work in the given frames. In the small degrees a table comparison is also understood to include its prescribed frame signs as in Section 6.

### Low degrees and graded odd degrees

For $s=0,1$ one has the field or the dual numbers. For $s=2$ the algebra is determined by a nonsingular symmetric form on $J/J^2$ with values in the socle line. Try the two line maps and use diagonalization and plane changes. The orthogonal group contains a reflection in positive dimension. These steps decide all signs.

For $s=3$ the space $U=J^2$ is totally isotropic under the perfect product pairing, and $U^\perp=\operatorname{Ann}(J^2)$ is contained in $J$. The form on $U^\perp/U$ is nonsingular. If this quotient is nonzero, take a representative $w$ of nonzero norm. Then $wJ$ annihilates $J$ and $w^2$ is nonzero in the socle. Split $J=kw\oplus\ker(L_w|_J)$. The second summand contains $J^2$ and its products with $w$ vanish. Negating just $w$ is an algebra automorphism of determinant minus one. Ordinary feasibility then suffices. If the quotient is zero, multiplication pairs $J/J^2$ perfectly with $J^2/J^3$ into $J^3$. The left kernel is zero by $\operatorname{Ann}(J^2)=J^2$, and the right kernel is zero by $\operatorname{Ann}(J)=J^3$. Pair $A/J$ separately with $J^3$. For a prescribed socle multiplier the determinant is therefore fixed by the pairings, with the usual frame correction. Try each multiplier by ordinary TI with the line marked.

For standard graded odd degree, each degree pairs perfectly with the complementary one by multiplication to the socle, and the associated graded action suffices for the determinant. Thus after prescribing the socle multiplier all signs are known from the pairings. This uses the same cancellation as [the filtered orientation criterion](../FilteredFrobeniusOrientation/FrobeniusOrientation.md).

### Ordinary hardness at degree three

We give the reduction to avoid any characteristic restriction on identifying cubic polynomials with symmetric tables. Given a trilinear input on three nonzero slots $X_i$, take for each $i$ a space $P_i$ of dimension $2^{i-1}M$ and $Q_i=(X_i\otimes P_i)^*$, where $M>2\sum_i\dim X_i$. Use the symmetric trilinear table consisting of the input on the three different slots and the evaluations on $X_i,P_i,Q_i$, in every ordering. Unspecified entries are zero.

Put $U=\bigoplus_i(P_i\oplus Q_i)$. The contractions of rank less than $2M$ are exactly the vectors of $U$. Indeed their matrices have entries only between the $X$ and auxiliary parts and hence rank at most $2\sum_i\dim X_i$. On $U\times U$ the rank for a vector with quotient components $x_i$ is $2\sum_{x_i\ne0}\dim P_i$. This also distinguishes the three quotient slots and their supports. The common radical on $U$ of the contractions from one quotient slot is precisely the sum of the other two auxiliary blocks, so every auxiliary block is preserved. These facts give conciseness as well, by testing any remaining auxiliary vector against the corresponding slot and auxiliary block.

A lift of a pure quotient slot $j$ under a comparison has no component in the auxiliary block $i\ne j$. To see this, test the zero entries on $X_i,X_j,P_i\oplus Q_i$. Terms with two quotient arguments and one auxiliary argument vanish, as do three auxiliary arguments. Only the pairing of the possible unwanted component against the varying image of $X_i$ and its auxiliary block remains, and these pairings have zero common radical there. Thus testing the three quotient slots recovers precisely the original equivalence, with no extra terms. Every ordinary comparison extends by identity on the pads and inverse duality on the tensor products. Trivial empty slots can be decided separately.

Apply the construction by contraction of Section 2 in degree three to this concise table. An algebra comparison gives a table comparison up to socle multiplier, absorbed into one of the original slots. An original comparison gives a strict graded lift, of determinant one in dual outer frames. This proves ordinary hardness.

### Raising the degree by two

Let $A$ be one of the standard graded constructions of degree $s\ge3$ and put $n_1=\dim A_1$. Tensor it with a standard graded algebra $B$ of Hilbert function $(1,m,1)$ given by a nonsingular symmetric form on $B_1$, where $m>n_1+1$ is odd. The result is standard graded Gorenstein of degree $s+2$ by tensoring the perfect pairings. In the degree-one space the summand $B_1$ is intrinsic. Multiplication from degree one to degree two by any pure $B_1$ vector has rank at most $n_1+1$. A nonzero $A_1$ component gives rank at least $m$ by restriction to $B_1$ and projection to $A_1\otimes B_1$. Thus the quotient by the ideal generated by this summand recovers $A$. A graded map also preserves the subalgebra $B$ and induces maps $f_A,f_B$. The filtration by powers of the ideal generated by $B_1$ gives determinant
$$
                         (\det f_A)^{m+2}(\det f_B)^{\dim A}.
$$
Indeed multiplication identifies each successive piece with $A\otimes B_j$, and any higher terms in the image of an $A$ element disappear on the corresponding piece. For ungraded maps first use the radical grading. All starting dimensions are even and stay even. Thus the determinant is $\det f_A$ and any comparison extends using identity on $B$. Iteration for fixed degree has polynomial cost. This proves the graded columns and even-degree hardness.

### Ungraded odd degrees

For any fixed odd $s\ge5$ take the quartic algebra $A_F$ of Section 2. Adjoin to its radical the powers $z,\ldots,z^{s-1}$, with mixed products against the old radical zero and $z^s=\omega$ the chosen old top generator, $z^{s+1}=0$. Share the unit. This associative local algebra has socle exactly $k\omega$, as seen by multiplying first by the old radical and then by $z$. Let $J$ now denote the new radical.

The characteristic subspace $X=\operatorname{Ann}(J^4)$ equals the old radical plus $z^{s-3},\ldots,z^{s-1}$. Its image modulo $J^2$ is the old first space $W$. Fourfold multiplication on $X$ factors through that image and gives exactly $F$, since $4(s-3)>s$ and mixed products vanish. Consequently the socle action is one and the map on $W$ is as in Section 2. The remaining first quotient line acts by a scalar $\alpha$ with $\alpha^s=1$ by taking the $s$th power of the image of $z$. Hence $\alpha=1$.

In $J^i/J^{i+1}$ for $i=2,3$ the old part is generated by products of $i$ first vectors of $W$, so its action is the corresponding graded map of $A_F$ and the remaining line acts by $\alpha^i$. For $4\le i<s$ just the new line survives, and at $s$ the common top is fixed. The total determinant is therefore the original determinant, and every graded quartic comparison extends fixing $z$. This proves the last case and Theorem 2. $\square$

## 8. A common family for the two group actions

The degree-four construction can be strengthened in characteristic three by combining it with [the polarizable cubic construction](circuits.md). Let $N$ have positive even dimension $n$, with dot product $H$ and concise symmetric table $D$ from that construction. Recall the proved properties. The table is the polarization of a cubic $P$ and satisfies $D(x,x,x)=0$. The form $H$ is outside the space of slices of $D$. A basis of $N$ consists of vectors whose slice rank as matrices is less than $n-3$. Any simultaneous similitude between the two inputs has metric multiplier one, by the nonzero norm of the trace vector.

On $W=kt\oplus ks\oplus N$ take just the two types of entries
$$
                 F(t,t,x,y)=H(x,y),\qquad
                 F(s,x,y,z)=D(x,y,z)
$$
and their permutations. These are the coefficients of full polarization of the ordinary quartic
$$
                  \tfrac14 t^2 H(x,x)+s P(x)
$$
in scalar and vector coordinates. In particular $F(w,w,w,-)=0$ identically.

To recover $N$ intrinsically, take the span of $w$ for which the map $F(w,-,-,-):W\to\operatorname{SymBil}(W)$ has rank less than $n$. Each basis vector of $N$ as above qualifies. On the arguments in $N$ its rank is at most the corresponding matrix rank plus one, and the two markers add at most two. A nonzero $s$ component gives injectivity on the arguments in $N$ by further restriction to $N,N$ and conciseness of $D$. With zero $s$ component and nonzero $t$ component, further restriction to $t,N$ does the same by nonsingularity of $H$. Thus the span is precisely $N$.

As in Section 2, testing against three data arguments next recovers $kt+N$, and mixed entries remove all shears. The first map is
$$
                \operatorname{diag}(a,b,g),\qquad
       H'(gx,gy)=\mu H(x,y),\qquad D'(gx,gy,gz)=\mu b D(x,y,z).
$$
The trace-vector property forces $\mu=1$. Thus $h=bg$ is exactly the original isometry preserving the table. The two marker signs $a,b$ are now independent, giving four graded lifts per original comparison.

The contraction algebra has Hilbert function $(1,n+2,3n+2,n+2,1)$. In the middle there is $tN$ with metric $H$, and $tt,sN$ pair hyperbolically with the quotient of $\operatorname{Sym}^2 N$ of dimension $n+1$. Both $ss$ and $ts$ are in the contraction kernel. The middle determinant is $\det(ag)=\det h$, and the outer terms cancel. The resulting algebra has even dimension $5n+8$. Every radical element has cube zero, by $F(w,w,w,-)=0$, grading and commutativity. Nevertheless $J^4\ne0$.

Write $\lambda$ for projection to the top line in its chosen coordinates. The associative symmetric metric $B(x,y)=\lambda(xy)$ has square determinant. It is the sum of $H$ and $2n+4$ hyperbolic planes, including the outer degrees. Thus it can be made the identity by a determinant-one frame choice. Every strict graded lift preserves this very metric. Conversely every isomorphism, even without requiring a metric, already has the claimed sign by passing to the grading. Moreover every unit multiplication has determinant one, since the unit acts on all radical layers by a common scalar and the total dimension is even. Hence every multiplication isotopy has **the same determinant on all three modes**, equal to the original orthogonal determinant.

**Corollary.** The same pair of constructed multiplication tables works for special-linear comparison on three modes and special orthogonal comparison on the first mode with the associative metric $B$. On this family the two tests have identical yes instances. Every special orthogonal tensor instance reduces to this common family. Both restricted problems reduce back to special orthogonal comparison by Theorem 1 or by naming the metric. The statement concerns the images of this construction. It does not identify the two tests on arbitrary unital algebras with arbitrary metrics.

There is also a single symmetric trilinear realization on the algebra itself. Use $\lambda(xyz)$, with metric $B$. Simultaneous isometries preserving the table preserve multiplication by nonsingularity. Conversely graded lifts work. This table is the polarization of the ordinary cubic obtained by summing $\lambda(x_i x_j x_l)$ over $i\le j\le l$ with $i+j+l=4$, where $x_i$ denotes the homogeneous component. Divide each term by the factorials of repeated-index multiplicities. No three indices can coincide. Graded lifts preserve this cubic, and any isometry preserving the cubic preserves its polarization. This gives the same decision reduction, without asserting that all ungraded lifts preserve the cubic.
