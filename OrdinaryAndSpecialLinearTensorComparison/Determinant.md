# Prescribed determinants for Frobenius multiplication over growing finite fields

The question is whether one can decide special-linear three-tensor comparison by ordinary three-tensor comparison over the same field. We prove results for raw tensors that are independent changes of bases of multiplication in associative Frobenius algebras. These statements include noncommutative examples. Section 5 also treats general concise tensors with two intrinsic spanning lists over arbitrary finite fields. They address a restriction of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).

Write $k=\mathbb F_q$, $p=\operatorname{char}k$ and let $L$ denote the dense input length including the field description. Given a bilinear map $T:U\times V\to W$ and another map $T'$ in the same format, prescribe the determinants of all three maps in

$$
H T(x,y)=T'(Px,Qy).
$$

For covariant tensors invert the prescriptions on the two argument slots. All three equal to one gives the special-linear question. The source is promised to be ordinarily equivalent to multiplication in a finite-dimensional nonzero unital associative algebra $A$ admitting a functional $\lambda$ with $(x,y)\mapsto\lambda(xy)$ nonsingular. The target is arbitrary. No algebra coordinates, Frobenius functional or decomposition are supplied.

## Results

**Theorem 1.** In characteristic two, the prescribed determinant decision reduces in deterministic polynomial time to ordinary TI decisions, with no restriction on $q$, the radical, the semisimple quotient, or the number of components. For arbitrary characteristic the same algorithm has deterministic cost polynomial in $L,p$, or Las Vegas expected cost polynomial in $L$, in each of the following cases.

* The algebra admits an automorphism of determinant $-1$.
* All simple factors of the semisimple quotient have even matrix sizes.
* More generally the small-corner bound from Section 2 below holds.

The first is a promise about existence, with no such automorphism needed by the reduction. The last condition, with any fixed logarithmic constant, can be checked from the multiplication and explicit quotient data. In particular, on a product of primary algebras, even order of every socle twist suffices irrespective of matrix size. Checking a **squared** prescription on the algebra isomorphism after normalizing the raw tensors works with no condition in any characteristic.

Call a finite-dimensional algebra primary here if its quotient by the Jacobson radical is simple, including a full matrix algebra over an extension of $k$.

**Theorem 2.** For products of primary Frobenius algebras the reduction in characteristic two uses only two rounds of ordinary TI decisions. The first consists of parallel comparisons, the second of one comparison. This also holds in odd characteristic under any of the conditions of Theorem 1, with its stated dependence on $p$. The number of factors of the same size is arbitrary.

**Theorem 3.** Suppose the source is a product of primary Frobenius algebras and some factor has a nonnegative integer grading with strictly positive total weight
$w=\sum_j j\dim_k A_j$ bounded by a fixed polynomial in $L$. For odd characteristic require this weight to be odd. Then there is a **single ordinary TI instance**, computed in deterministic time polynomial in $L,p$ or Las Vegas expected time polynomial in $L$. No grading need be supplied, and none of the other factors need be graded. In characteristic two any one nontrivially standard graded factor suffices, since an algebra of dimension $n$ generated in degree one over degree zero has no nonzero graded part in degrees above $n$.

Section 4 gives a more general bound in terms of the largest primary power in a known quotient of the determinant group. In particular no grading is needed there if all prime powers exactly dividing $q-1$ are polynomially bounded. This one-instance statement then holds in characteristic two, and in odd characteristic with a determinant $-1$ automorphism or with all primary factors of even dimension satisfying the small-corner bound. This includes the case where each factor has even matrix size or an even-order socle twist.

These results build on [the fixed-field corner calculation](../DeterminantTransportCharts/Frobenius.md) and [the product construction](../TensorDeterminantDescent/ProductAlgebras.md). We remove the enumeration of $k^\times$ in the first, and separate the primary parts of an effective correction quotient in the second. In all statements a Las Vegas construction always returns a correct reduction upon termination.

## 1. Normalization and scalar operations

We use ordinary TI to test isomorphism of finite lists of named vector spaces with linear and bilinear maps and marked vectors over $k$. A single named-system comparison packs into one ordinary three-tensor comparison by [the balanced construction, Theorem 1(2)](../DeterminantCharacterReductions/Markers-v2.md) with all weights zero. See also [Grochow and Qiao, Section 5](https://arxiv.org/abs/2306.16317). A polynomial list of conjunctions is just one such system with disjoint names. To store a nonzero scalar on a comparison use the multiplier between two based lines. A nonzero bilinear multiplication from two lines to a third forces its multiplier to be the product. Repeated squaring, inversion by a fixed product equal to one, and marking vectors thus impose multiplicative equations with binary exponents. This imposes conditions on unknown maps without having to compute them.

For clarity, here are the normalization details. Solve
$T(Xu,v)=T(u,Yv)$ by linear algebra. In multiplication coordinates the projected algebras consist exactly of right and left multiplications, respectively, by substituting the unit into the identity. Each input is therefore a regular module over its projected algebra. Apply [Brooksbank and Luks, constructive module isomorphism](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) to obtain cyclic generators $a,b$ as images of the regular identities. They are units in hidden multiplication coordinates. Set $D=T(-,b)$ and $E=T(a,-)$, and put $m(x,y)=T(D^{-1}x,E^{-1}y)$ on $W$. This is isomorphic to the hidden algebra, since in hidden coordinates $m(x,y)=xb^{-1}a^{-1}y$. Reject failed normalization or invalid unital associative laws. Normalize both sides and replace the three requested determinants by $d_1,d_2,d_3$, multiplying the original first two by $\det D'/\det D$ and $\det E'/\det E$, leaving the last unchanged.

Every ordinary comparison of the normalized laws is

$$
(L_u\phi,\ R_v\phi,\ L_uR_v\phi)
$$

for an algebra isomorphism $\phi$ and independent target units $u,v$. Indeed evaluating at each unit gives these multipliers and cancellation leaves the common isomorphism. Left and right multiplication by a unit have equal determinants by adjointness under a Frobenius pairing, so every inner automorphism has determinant one.

Use the regular representation and [Rónyai's algorithm as stated in Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) for the radical $J$ and explicit quotient

$$
S=A/J=\prod_i M_{n_i}(E_i).
$$

The theorem gives precisely the two costs asserted above. A Frobenius functional can be obtained by module isomorphism of the left regular module with its dual under $(a f)(x)=f(xa)$, taking the image of the unit. Check the target likewise. Put $m_i$ equal to the sum of the multiplicities of the simple column module of factor $i$ in the left modules $J^r/J^{r+1}$, including $r=0$. These multiplicities are computed from dimensions of their central parts by dividing by $n_i[E_i:k]$. Units lift through the radical. The determinant on a column module is the field norm of the matrix determinant. Hence all multiplication determinants form $(k^\times)^m$ for $m=\gcd_i m_i$, by surjectivity of the finite-field norm.

The exact test is therefore

$$
d_3/d_2,\ d_3/d_1\in (k^\times)^m,\qquad
\det\phi=d,\qquad d=d_1d_2/d_3 .
$$

The first two tests use exponentiation by $(q-1)/\gcd(q-1,m)$. Ordinary algebra isomorphism is always required. From now on we work only with $\phi$. If the source has an automorphism of determinant $-1$, or if $p=2$, then existence with $(\det\phi)^2=d^2$ suffices.

## 2. The quotient action and the missing determinant

The center of $S$ has $M=\sum_i[E_i:k]$ geometric points, with $M\le\dim A$. Permutations of like factors and field isomorphisms act faithfully on them. Use an explicit list of the embeddings into one model field of each degree. To find maps between two factors of degree $e$, take a field generator in one, map it to a root of its minimal polynomial in the other, and take all relative Frobenius powers. Root finding of a split separable polynomial has the stated costs, for example by applying Theorem 18 above to its quotient algebra.

For a deterministic generator, avoid all maximal proper subfields, computed as fixed spaces for the prime divisors of $e$. If $q$ exceeds their number, add one direction outside the next subfield to the current vector with a coefficient chosen to preserve all earlier avoidances. Each subfield forbids at most one coefficient unless the direction lies inside it, in which case the earlier avoidance is preserved. Otherwise count good points in arbitrary affine subspaces by inclusion-exclusion and linear algebra. There are at most $2^{\omega(e)}\le e$ intersections, with $\omega$ counting distinct prime factors. A generator exists by finite-field theory. Fix the coordinates one by one by trying all $q$ values and retaining a positive count. For degree one no avoidance is needed.

Let $P$ be the group induced by source algebra automorphisms on these points. A partial prescription on points specifies factor destinations and field maps, with inconsistent prescriptions rejected. One matched embedding fixes the field map on that factor. For every prescribed factor require the matrix comparison to be entrywise that field map. Any other quotient lift differs there by inner conjugation, which lifts to inner conjugation in the full target algebra. This preserves determinants and the action on centers. Matrix innerness follows by applying the transported matrix units to a nonzero vector in the first diagonal image to obtain a basis. Thus partial prescriptions are ordinary comparisons with quotient projection and marked matrix-basis images.

Ordinary TI decisions now construct a feasible center correspondence $\pi_0$ between source and target or detect emptiness. Likewise they give generators $\pi_1,\ldots,\pi_s$ of $P$. In point order, for each possible next image fixing the preceding points ask for feasibility and greedily complete each feasible choice by further queries. The coset representatives generate by successive point stabilizers. This costs polynomially many decisions and produces no full algebra map.

### A scalar for a fixed center correspondence

Use the paired sections of [the fixed-field calculation](../DeterminantTransportCharts/Frobenius.md). For a fixed correspondence require the entrywise quotient maps as above. We attach the scalar $(\det\phi)^j$ to a named line, for $j=2$ unconditionally and for $j=1$ under a corner condition. Every feasible map after inner adjustment extends and forces this scalar.

For $J^{s+1}=0$ put

$$
X_{rt}=J^r\cap\operatorname{Ann}(J^{t+1}),\qquad
Q_{rt}=X_{rt}/(X_{r+1,t}+X_{r,t-1})\quad(0\le r,t\le s)
$$

with $J^0=A$ and negative second indices giving zero. The two annihilators agree for radical powers by Frobenius duality, since the Nakayama automorphism preserves those powers. The $Q_{rt}$ are successive subquotients of the radical layers and are $S$-bimodules. Multiplication pairs $Q_{rt}$ with $Q_{tr}$ into $\operatorname{Ann}(J)$, perfectly after applying the functional. In fact the orthogonal of $X_{tr}$ is $\operatorname{Ann}(J^t)+J^{r+1}$, and intersection with $X_{rt}$ gives the displayed denominator. The socle $\operatorname{Ann}(J)$ identifies with the dual of $S$ by $x\mapsto(\bar y\mapsto\lambda(yx))$, with one action twisted by the Nakayama automorphism. Thus it is a regular bimodule twisted on that side, by matrix and field trace duality.

Let $e_i$ denote the first matrix unit on the diagonal of factor $i$. The socle has a one-dimensional left $E_i$-line $S_i=e_i\operatorname{Ann}(J)e_{\sigma i}$ for a permutation $\sigma$ preserving matrix sizes and field degrees, and all other such corners vanish. With $v=(r,t,i,l)$ form

$$
V_v=e_i Q_{rt} e_l,\qquad \tau v=(t,r,l,\sigma i),\qquad w_v=n_i n_l .
$$

Multiplication pairs $V_v,V_{\tau v}$ into $S_i$. Composing with field trace in a chosen line basis gives a perfect $k$-pairing. Indeed a nonzero first vector has a nonzero product by perfection of the section pairing. Insert $e_l$ between the factors and use a matrix unit on the right to bring the nonzero product into the indicated socle corner. The corresponding argument with a left matrix unit works for the other vector. The left field action on a socle corner can be implemented by a right field action through its twist, so for either fixed nonzero argument the products fill the line. This proves perfection after trace.

Let $\delta_v$ be the determinant of the induced $k$-map on this corner and $u_i$ the unknown multiplier of the semilinear map on $S_i$. Put $z_i=\operatorname{Norm}_{E_i'/k}u_i$ in the matched target. For the pairing matrices $B_v,B'_v$ one has

$$
\delta_v\delta_{\tau v}
=\frac{\det B_v}{\det B'_v}\,z_i^{\dim_{E_i}V_v},\qquad
\det\phi=c_0\prod_v\delta_v^{w_v}.
$$

The first identity moves the multiplier to the first argument under trace and uses invariance of trace under the field map. The second expands the corners by matrix units, with $c_0$ the determinant of the map between the resulting adapted bases in corresponding order. Each corner occurs $w_v$ times and the weight is constant on a cycle.

The norms need no guesses. Name all sections via inclusions and projections. The field map and chosen bases give a line comparison with multiplier $u_i$. Multiplication on copies of the field, respecting that field map on the scalar algebra, computes $u_i^{(q^{[E_i:k]}-1)/(q-1)}$ by binary powering of line multipliers. Restrict the result to the $k$-line generated by one. This forces $z_i$ on a based $k$-line.

Multiplying all edge formulas gives the squared determinant. On even cycles multiplying alternate edges gives the unsquared product. Even weights need only the square. On each remaining odd cycle of odd weight pick one corner of least $k$-dimension and implement its determinant on the top exterior power by naming the successive wedge multiplication maps. The maps are forced by the spanning pure wedges, in any characteristic. Propagate using the edge formulas. The **rational small-corner bound** means that each such minimum is $O(\log L)$, ignoring zero spaces. The exterior cost is then polynomial. This proves the scalar assertion without iterating over $q-1$ possible values. When using $j=2$ for the decision take the first condition of Theorem 1 or characteristic two.

### Splitting only the odd cycles

There is a sharper bound in Theorem 1. Each remaining odd cycle lies above just one orbit of $\sigma$. In fact $\tau^2$ advances both factor indices by $\sigma$. If $\tau^{2a+1}$ fixes the corner with indices $i,l$, then $i=\sigma^a l$ and $l=\sigma^{a+1} i$. All center degrees on this cycle are consequently equal, say $e$. Extend **this cycle only** to the degree-$e$ field over $k$. Split every relevant center into its primitive geometric idempotents. Refine each corner by left and right multiplication by these idempotents. The fixed center correspondence specifies the matching of the refined corners. All these operations cost polynomial time with the field operations of Section 2, without a common splitting field for unrelated factors.

The socle twist now gives a permutation $\widetilde\sigma$ of the geometric points. The same pairing proof over the extension field gives the edge identities for the refined corners, with one-dimensional socle targets. Scalar extension preserves the old perfect pairings, and each refined space pairs only with the space indicated by the new permutation. The product of the determinants over all refined corners of the old cycle, including the determinant ratios of the refined frames and the target reordering, is the scalar extension of the original product. Use multiplication in the extension for this product and the unit inclusion of $k$ to return it to a base line. The coefficient field is held fixed by a basis, distinct from the center actions. All arrows over it are named $k$-linear or bilinear data, with $x\mapsto x\otimes e_j$ for a basis $(e_j)$ forcing scalar extension.

It therefore suffices that the minimum **geometric** dimension on each nonzero odd refined cycle of odd weight is $O(\log L)$. This is the **small-corner bound** used here. It includes the previous rational version. There is no bound at all on corners above even cycles of $\widetilde\sigma$, since a refined odd cycle of length $d$ forces $\widetilde\sigma^d$ to fix its two indices. In particular an even-order socle twist on a primary factor avoids this restriction there.

## 3. Eliminating the field-size search

Let $D\subseteq B\subseteq k^\times$ be the images under $(\det)^j$ of the kernel of the point action and of the full source automorphism group. The quotient $B/D$ is a cyclic image of $P$. Thus its exponent divides

$$
r=\operatorname{lcm}(1,2,\ldots,M).
$$

This integer has polynomial bit length and all its exact prime-power factors are at most $M$. Let $c$ denote the scalar on an arbitrary lift of $\pi_0$ divided by $d^j$, and $h_i$ the scalar on any lift of $\pi_i$. These elements are purely for the proof. They are well defined modulo $D$ and the $h_iD$ generate $B/D$. The desired test is $c\in B$.

Check $c^r\in D$. For every exact prime power $\ell^a\parallel r$, also require

$$
(c h_i^t)^{r/\ell^a}\in D
\quad\text{for some }i,\quad 0\le t<\ell^a,
$$

including the identity among the generators. Each individual membership is one ordinary comparison. Use separate copies of the three diagrams attached to $\pi_0,\pi_i$ and the identity action on the source, and equate the indicated product of powers to the last scalar. The equations are invariant under choices of lifts since the last scalar ranges over $D$.

If $c\in B$, some generator projects to a generator of each cyclic primary part, so all the checks succeed. Conversely the initial test places $cD$ in the $r$-torsion of $k^\times/D$. Raising to $r/\ell^a$ kills all other parts there and acts invertibly on the $\ell$-part. The tests place every primary projection of $cD$ in the corresponding projection of $B/D$, which proves membership. This also covers $r=1$. All tests after construction of the point permutations form one polynomial parallel batch. This proves Theorem 1.

## 4. Products without the field-size or multiplicity bound

Suppose $A$ is a product of primary algebras. The primitive central idempotents of the semisimple quotient lift to central idempotents of $A$. To recognize this property solve for central lifts by linear algebra, then apply the polynomial $3x^2-2x^3$ repeatedly. It fixes idempotents and squares the ideal containing $x^2-x$, by a polynomial identity valid in every characteristic. The resulting central idempotents are orthogonal and sum to one since the radical contains no nonzero idempotent. Their uniqueness follows by the same argument applied to the cross products of two decompositions. Thus the local factors used here are intrinsic. Every summand is Frobenius by restriction to the direct factor. Reject a target failing these tests.

On a matched pair of primary factors require the quotient map to preserve matrix units, allowing any field map on the center. The sections and first corners are preserved and the multiplier $u$ on the single socle line is semilinear over that center map. Multiplication on field lines followed by restriction to $k$ still gives its norm. The adapted bases use the chosen $k$-bases of the corners and their repeats by matrix units. Thus the unknown center map affects only the corner determinants. The pairings use trace, invariant under all center maps. This verifies the scalar construction with every field twist still permitted when $j=2$ and also when $j=1$ for even matrix size.

### Semilinear comparison on a primary factor

In fact we can use $j=1$ on any primary factor satisfying the geometric bound. Here is the extra argument that avoids having to prescribe the field isomorphism. Use one fixed field model $E$ of degree $e$ for the source and target centers. On the socle corner write the right action of $z\in E$ as multiplication on the left by $z^{q^\theta}$. The exponent $\theta$ modulo $e$ is intrinsic since the center maps commute with Frobenius.

Only the diagonal sections $Q_{rr}$ of odd weight require work, since the other corners pair in twos or occur with even multiplicity. In the first matrix corner of such a diagonal section split into subspaces

$$
 V_h=\{x:xz=z^{q^h}x\text{ for all }z\in E\},\qquad h\in\mathbb Z/e.
$$

These sum directly by the splitting of $E\otimes_k E$ into its $e$ factors. They are preserved under every matched comparison. Multiplication pairs $V_h$ perfectly with $V_{\theta-h}$ after trace, since the right exponent of a nonzero product is the sum of the exponents. Two distinct partners therefore give the product of their determinants by the same edge identity. Frame changes in this splitting are known.

For a self-paired $V_h$ of $E$-dimension $a>0$ we have $2h=\theta$ modulo $e$. Use $E$-coordinates and write its multiplication into the socle line as $x^t B y^{q^h}$. The matrix $B$ is nonsingular by perfection. If the center map is $\varphi$ and the map on $V_h$ is $x\mapsto C\varphi(x)$, then

$$
 C^t B' C^{q^h}=u\varphi(B),\qquad
 (\det_E C)^{1+q^h}=u^a\,\varphi(\det_E B)/\det_E B'.
$$

The last ratio is exposed by the center map on a field line with frames $\det_E B,\det_E B'$ respectively. More explicitly, identify the line with the center by sending its coordinate one to the indicated frame on each side. Its multiplier is the stated ratio. Products and powers work as in Section 2.

Put $g=\gcd(e,h)$, $o=e/g$. When $o$ is even, raise the last identity to

$$
 \sum_{i=0}^{g-1}\sum_{j=0}^{o/2-1} q^{i+2jh}.
$$

The exponent on $\det_E C$ is the norm exponent modulo $q^e-1$, since the residues $i+mh$ for $0\le i<g$, $0\le m<o$ run once through $\mathbb Z/e$. When $o$ is odd, the geometric bound gives $a=O(\log L)$. Indeed after splitting $E$ each geometric left index $i$ in this sector has right index $i+h$ in Frobenius numbering, and the edge map advances $i$ by $h$. All pieces have dimension $a$ and their cycles have length $o$. In this case take exterior products over $E$ with semilinear comparison to expose $\det_E C$, and then take the norm.

In the resulting bases the $k$-determinant is this norm times $(\det_k\varphi)^a$. If $\varphi$ is Frobenius to power $d$, its determinant is $(-1)^{(e-1)d}$ by a normal basis. It is one in characteristic two or for odd $e$. Otherwise the same sign is read on the trace-zero line of the quadratic subfield, using identical frames on the two sides. This completes the unsquared comparison without specifying a single field twist.

### Two rounds

Ask all ordinary algebra comparisons among factors of both inputs in parallel. These give the isomorphism types. Check equal multiplicities on the two sides and choose a matching by type. In characteristic two or under the determinant $-1$ promise, use $j=2$. Also use $j=2$ if any odd-dimensional isomorphism type repeats, since swapping two such factors by an isomorphism and its inverse has determinant $-1$. In the remaining case use $j=1$ with the geometric bound. For the union of the two promises one need not know which holds. If no odd-dimensional type repeats, one may use $j=1$ whenever the bound has been verified and $j=2$ if it fails.

For every matched pair impose its scalar diagram and take the product, including the $j$-th power of the known frame determinant for the chosen matching. Test the result against $d^j$ in one ordinary comparison. Changing the matching of identical types is generated by transpositions as above, with determinant $(-1)^l$ in dimension $l$ per factor. These signs disappear on squaring, and in the remaining case no odd-dimensional type repeats. Thus the chosen matching suffices. This proves Theorem 2.

### A one-instance construction

Suppose the image of the source algebra automorphisms under $(\det)^j$ contains $(k^\times)^b$ for a known positive integer $b$, and fix $j$ in advance. Use $j=2$ in characteristic two or with a determinant $-1$ automorphism. Alternatively use $j=1$ if all factors have even dimension and satisfy the geometric bound. Put $m=\gcd(b,q-1)$. The one-instance construction has time and size polynomial in $L,\log b$ and the largest exact prime power dividing $m$, with the same field-algorithm costs as in Theorem 1. If $m=1$ the last parameter is one. Trial division up to the largest prime factor suffices to find these primary powers.

Require independently an ordinary comparison of the two normalized algebra laws. For each exact prime power $a\parallel m$ project scalar values by $z\mapsto z^{(q-1)/a}$ into the cyclic group $\mu_a$. Together these projections have kernel $(k^\times)^b$. The attainable global scalars are one coset of a subgroup containing that kernel. Its image in $\prod_{a\parallel m}\mu_a$, where the product uses just the exact primary powers, is the product of its projections since the orders are pairwise coprime. Thus the separate tests need not use the same matching.

For one such $a$ list the $a$ roots using the quotient algebra of $X^a-1$ and the splitting theorem above. Identify them additively with $\mathbb Z/a$ by testing generators and listing powers. Choose arbitrary orders for the factors of each input, and divide the requested $d^j$ by the $j$-th power of the determinant ratio of the two assembled frames. All permutation signs after taking $j$-th powers are trivial. Project the adjusted scalar to obtain a target $t$ in additive notation.

For each pair consisting of a source factor $i$ and target factor $l$ of the same dimension and matrix type, and each $z\in\mathbb Z/a$, form an ordinary comparison testing that the edge is possible with projected scalar $z$. This uses the preceding primary construction and binary powering. Introduce a weight $w_{ilz}\in\mathbb Z/a$ for each edge, required to vanish unless the edge test holds. Require

$$
\sum_{l,z}w_{ilz}=1,\qquad
\sum_{i,z}w_{ilz}=1,\qquad
\sum_{i,l,z} z w_{ilz}=t.
$$

An actual matching gives these equations by its incidence indicators. Conversely the ordinary comparison guarantees equal multiplicities by isomorphism type. In one type choose a model and maps from the model to all its occurrences, denoting their projected scalars by $x_i$ on the source and $y_l$ on the target. The possible labels for a pair in this type form $y_l-x_i+H$ for the subgroup $H$ from model automorphisms. Thus the weighted sum on this type is the sum of all $y_l$ minus the sum of all $x_i$ plus an element of $H$, by the row and column equations. Every such value is attainable on any fixed matching, by correcting a single edge. This proves sufficiency without choosing the model maps in the reduction.

Here are details of compiling the equations. For a weight use the coordinate algebra $k^{\mathbb Z/a}$ with the cyclic shift. Its algebra isomorphisms preserving the shift are the translations, by the primitive idempotents. Represent the weight by its translation amount. Addition of two variables is imposed by a marked incidence tensor on a triple of copies, supported on $(r,s,r+s)$ on both sides. An offset in the last target coordinate adds the corresponding constant. A marked idempotent fixes a variable. Repeated additions and auxiliary variables implement the displayed system.

To impose a guard consisting of an ordinary comparison of two named systems $X,Y$ of identical format, attach $X$ at position zero and $Y$ at all other positions on **both** sides. For every named space use the sum of the spaces at the positions with the coordinate algebra acting by projection. Use the original arrows independently on each position, zero across distinct positions, and use inclusions of the pertinent fibers for vector data or equivalently a map from the coordinate algebra giving the vectors. A translation by zero is always possible. A nonzero translation requires $X\simeq Y$ and that condition suffices by comparing separately on the matched positions. Use disjoint auxiliary names for the guards. When an edge is impossible from its format simply forbid a nonzero weight. Everything is a named system of bounded tensor order and polynomial total size. Pack once, including the independent ordinary comparison. For the preceding use of the product theorem no inversion statistic for the matching is necessary.

Finally, a grading of total weight $w$ gives source automorphisms with determinant $c^w$ for all $c\in k^\times$, by scaling the homogeneous layers of that one factor. An odd weight supplies determinant $-1$ in odd characteristic. Take $j=2$. For any fixed polynomial bound $W(L)\ge w$ one may use

$$
b=2\operatorname{lcm}(1,\ldots,W(L)).
$$

Its bit length is polynomial and every primary power dividing it is bounded by $2W(L)$. This proves Theorem 3, including the claim that one need not identify the graded factor. The alternative using the primary powers of $q-1$ takes $b=q-1$.

## 5. An independent application to two lists of subspaces

Here the source need not be multiplication. Consider a concise trilinear form on $U,V,W$ over **any** explicit finite field. Conciseness means that contraction in each mode is injective. An ordinary comparison acts on the contraction image of $W$ inside $U^*\otimes V^*$ by the tensor product of the two inverse transposes.

Suppose we have polynomial-size lists of subspaces in $U^*$ and $V^*$ respectively, with optional colors. The spaces are given over explicit extensions of polynomial degree. For each extension model include every relative Frobenius conjugate, dropping duplicates within each color. Use matching field models on the two inputs. Assume that every ordinary comparison, including each automorphism, carries the lists bijectively to their counterparts over the given models, preserving colors. The lists must be supplied or deterministically recoverable in polynomial time. Their geometric spans are the two entire spaces.

**Theorem 4.** If the maximum subspace dimensions $b,c$ in the two lists satisfy $bc=O(\log L)$, prescribed simultaneous determinants have a deterministic polynomial-time Turing reduction to ordinary TI. This is polynomial in bit length even for large characteristic, without a factorization oracle. One can prescribe any list of monomial equations in the three determinants with binary exponents. There is no additional bound on the number of Frobenius orbits or the degree of a common splitting field.

In particular, given an intrinsic list of projective points in $W$ whose contractions have ranks at most $s$, use their two supports in $U^*,V^*$ when those supports span. Then $s^2=O(\log L)$ suffices, even if the points miss a large part of $W$. This extends the [ternary support construction](../DeterminantRecoveryBeyondSpanningLoci/eight-supports.md). We must combine determinant tests without enumerating the field and refine two flags without constructing field embeddings.

### Three characters at once

Let the projected automorphism group act on the $M$ points of the disjoint union of the lists. Partial prescriptions on points are ordinary comparisons. For a subspace over $E$ force scalar extension of a base map by intertwining the maps $x\mapsto x\otimes e_i$ for a basis $(e_i)$ of $E/k$, then use the subspace inclusion. Evaluation pairings force the dual actions. Hence Section 2 gives one feasible matching, if any, and projected generators.

For the moment suppose each fixed feasible matching has an ordinary diagram exposing all three determinants as line multipliers. If the prescribed monomials define $F:(k^\times)^3\to(k^\times)^u$, first require that the specified right side belongs to $\operatorname{im}F$. This is one ordinary comparison using three free lines and multiplicative equations. Apply Section 3 with $D,B$ the images under $F\circ\det$ of the pointwise kernel and full automorphism group respectively. Use the image of a matching lift divided by the prescribed right side in place of the scalar $c$ of that section. Keep the initial and primary tests but replace $h_i^t$ by

$$
 h_{i_1}^{t_1}h_{i_2}^{t_2}h_{i_3}^{t_3},
 \qquad 0\le t_j<\ell^a.
$$

Indeed each primary part of $B/D$ has at most three generators since it is a subquotient of a product of three cyclic groups. Among the supplied generators one can choose at most three generating that part. Reduce modulo $\ell$, select a basis from the images and lift. The quotient by the chosen subgroup equals its own multiple by $\ell$ and thus vanishes. Pad with identities. Trying all choices is polynomial since $\ell^a\le M$. Each test uses the same lift for all coordinates of any one factor. The final comparison inducing the identity permutation ranges over the whole subgroup $D$. This proves the simultaneous test, even with many equations.

### Determinant lines without field factorization

Fix one matching. Order the orbits in each source list arbitrarily and order the target by their images. Sum the subspaces one whole orbit at a time. This gives rational flags since a Frobenius-stable subspace has a Frobenius-fixed reduced echelon basis. For each rational step extend only to the field of its orbit and insert the subspaces one by one between the ends of the step. The refined increments are at most $b$ or $c$, respectively. Every comparison inducing the matching carries each refined flag to its partner. In particular the target order within an orbit is the transported order.

Filter $U^*\otimes V^*$ by lexicographically adding products of the rational flag spaces. The steps have quotients $X\otimes Y$, with $X,Y$ the corresponding flag increments. This follows by using adapted bases. Intersect with the contraction image of $W$. Each resulting rational step embeds into such an $X\otimes Y$. Suppose the refinements of $X,Y$ use fields $E,E'$ respectively. Work just for this step over

$$
 R=E\otimes_k E'.
$$

This algebra is a product of fields by separability. Its dimension is the product of the individual degrees. The refinements extend to this algebra by the two canonical embeddings. Take the corresponding lexicographic refinement and intersect again. Over every field component each refined ambient increment has dimension at most $bc$, giving the same bound on the intersected increment.

There is no need to factor $R$. Carry out ordinary elimination for both inputs, with the following rule for a proposed pivot $x$. The kernel and image of multiplication by $x$ are complementary ideals, giving respectively the zero and invertible parts. Find them by $k$-linear algebra. Split the current algebra only when both are nonzero, continuing separately and retaining the already processed data by projection. There are at most $\dim_k R$ final pieces. This gives free modules with adapted bases over each piece. Feasibility of the matching forces equal ranks on the two sides. The coefficient algebra is fixed pointwise.

On each refined increment of rank $d$ force its determinant by successive exterior multiplications over the current algebra. Their total free rank is at most $2^d$. All these systems are ordinary $k$-linear and bilinear data after restriction of scalars, with the scalar actions included and the coefficient algebra pinned by a basis. Inclusions and projections force the induced maps. Multiply the top-line scalars, including the adapted basis determinant ratio, to obtain the multiplier for the rational step after scalar extension. Link it to one common $k$-line by the unit inclusion into each piece. This gives exactly the rational determinant because the product of the pieces is a faithful scalar extension. For the two original flags the argument uses just their individual fields. Finally multiply over rational steps with basis corrections and invert dual determinants. This supplies the three required lines, proving Theorem 4.

The proof also allows larger products $bc$ if $b,c=O(\log L)$ individually and, in each refined ambient increment, the intersected increment has either dimension or codimension $O(\log L)$ on every field component. This condition can be checked in the same elimination for the chosen source order. For small codimension use the exterior determinant on the quotient instead. For an ambient product of two refined increments of ranks $s,t$ the ambient determinant is the first determinant to power $t$ times the second to power $s$ in the corresponding product bases. Dividing by the quotient determinant and applying basis corrections gives the intersected determinant.

## Scope

Section 3 handles a large field by using the exponent of a permutation quotient and testing products of unknown scalars. It allows arbitrary coupling between simple factors but uses adaptive ordinary queries to find the projected permutations. Section 4 can avoid those queries when the factors act independently and the scalar quotient admits the stated size bound. Neither step assumes a field-wide list of scalar values or an oracle returning any transporter. These proofs do not settle the unrestricted reduction for arbitrary three-tensors.

