# Reading three determinants from one flag over a varying finite field

We give a deterministic polynomial-time reduction from special-linear three-tensor comparison to **ordinary three-tensor decision over the same field** under explicit hypotheses. The field size may be exponential in its encoding length. One intrinsic full flag gives a many-one reduction. Unordered data which yield flags after their images are fixed give a Turing reduction.

This is an informal proof concerning [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). The unrestricted question remains open. The [earlier triangular-label results](../TensorDeterminantsBeyondTriangularLabels/README.md) allow substantially more general matrix tuples at fixed field size. Here we use noncommutative rank to recover a determinant ratio uniformly, including in small characteristic.

## 1. Hypotheses and conclusions

Write a dense tensor as $A:V\to\operatorname{Hom}_k(X,Y)$ over an explicitly represented finite field $k=\mathbb F_q$, with $\dim V=l$, $\dim X=a$, $\dim Y=b$ positive. A transporter to $B$ satisfies
$$
 hA(v)=B(fv)g .
 \tag{1}
$$
We prescribe $(\det f,\det g,\det h)=(\delta_f,\delta_g,\delta_h)$ in the original bases, with all three targets nonzero. Dual conventions invert the corresponding determinants, leaving the all-one request unchanged.

Put $e=\gcd(a,b)$, $a'=a/e$, $b'=b/e$ and $N=ba'=ab'$. Use the following two conditions on $A$.

* **Rank.** For slices $A_i$ in any basis, the square matrix space spanned by $A_i\otimes E_{uv}$, where $E_{uv}$ are the $a'$ by $b'$ matrix units, has full noncommutative rank. Equivalently, for some $d$ the formal polynomial
$$
 P_{A,d}(Z)=\det\left(\sum_i A_i\otimes Z_i\right)
 \tag{2}
$$
is nonzero, where $Z_i$ are independent generic $a'd$ by $b'd$ matrices.
* **Correction.** For every $z\in k^\times$ the ordered automorphisms, meaning $f=1$ in (1) with $B=A$, attain the pair $(z^{a'},z^{b'})$ on $X,Y$.

The correction condition is automatic if $\gcd(a,b,q-1)=1$, by common scalar multiplication. It also holds for any square tuple with a scalar direct summand, by scaling the two spaces of that summand together. A general test is given in Section 5.

**Theorem 1.** Suppose complete flags in the label spaces of $A,B$ are given over a common explicit finite extension $K/k$ of polynomial degree. Then prescribed-determinant comparison with $f$ required to respect the flags reduces to one ordinary TI decision under the two conditions above. If the flags are intrinsically recovered in deterministic polynomial time and every ordinary transporter respects them, this decides the original, unmarked problem. No assumption on the other two maps beyond (1) and the requested determinants is made.

**Theorem 2.** In place of the flags, suppose one can recover in deterministic polynomial time polynomial-size lists of distinct subspaces of the label spaces over $K$, possibly colored, carried bijectively to each other by every transporter. Assume that for each realized full matching one can construct in deterministic polynomial time complete flags over $K$ respected by all transporters inducing this matching. Then prescribed-determinant comparison reduces by deterministic polynomial-time Turing reduction to ordinary TI. The permutation group can be arbitrary. For instance spanning sets of lines suffice, by choosing a basis from the source list and taking the matched lines.

The cost includes the bit length of the field presentation. All field extensions used internally will be treated as vector spaces over $k$ in oracle queries.

## 2. A leading coefficient common to all large blow-ups

We first explain the main step. For an ordered tuple $C_j$ of square matrices of size $N$, with the indices partitioned into ordered groups, consider
$$
 P_{C,d}=\det\left(\sum_j C_j\otimes U_j\right)
$$
with independent generic $d$ by $d$ matrices $U_j$. The groups give total degrees in the entries of their variables. Assume full noncommutative rank. We will construct a tuple $C^*$ of the same size and indexing, a nonzero scalar $\kappa$ and a vector $w$ of nonnegative integers such that, for **every** $d$,

1. every multidegree present is lexicographically at least $dw$,
2. $P_{C^*,d}=\kappa^d[P_{C,d}]_{dw}$, where brackets take the whole multihomogeneous part,
3. $C^*$ has full noncommutative rank.

In particular $w$ is intrinsic to the ordered groups as the lexicographic minimum of the normalized multidegrees over all $d$. Matrices within one group may be dependent or zero. We retain all indices, even when a basis of their span is used in a rank test.

We use [Ivanyos, Qiao and Subrahmanyam, Theorem 1.5 and Lemma 4.1](https://arxiv.org/pdf/1512.03531) for constructive noncommutative rank and blow-up regularity. Work throughout in a finite extension large enough for their polynomial field-size bounds, including the blow-ups below. If the current field is too small, an extension of polynomial cardinality suffices and can be constructed by enumerating monic polynomials of the required degree and testing irreducibility. Nonvanishing of a formal determinant persists on extending the field. The method is related to the [weighted determinant method of Hirai](https://arxiv.org/abs/1805.11245). We detail the coefficient identity since knowing the optimal weight alone would not give the determinant ratio.

For the first group multiply each of its matrices by an indeterminate $z$, leaving all other matrices constant. While the constant terms have deficient noncommutative rank, take a shrunk subspace $S$ with image span $R$ under those constant terms, with $\dim R<\dim S$. By constant invertible row and column operations put $S$ in the first columns and $R$ in the first rows. Multiply those columns by $z^{-1}$ and those rows by $z$. Every entry stays polynomial because the constant term of the block on $S$ outside $R$ was zero. For every $d$ the determinant has been multiplied by
$$
 (c\,z^{-(\dim S-\dim R)})^d,
$$
where $c$ is the product of the two constant basis determinants. Keep the product $\kappa_1$ of these constants and the sum $w_1$ of the drops.

For a nonzero original blow-up polynomial the degree in $z$ is at most $Nd$. Polynomiality therefore forces $w_1\le N$. Each step adds at least one to $w_1$, so the process stops with full noncommutative rank in the constant terms. Replacing the tuple by these constant terms keeps precisely the coefficient of $z^{dw_1}$ times $\kappa_1^d$, and all lower coefficients were zero. The matrices during a stage have degree at most $N+1$.

Repeat on the new tuple for the remaining groups in order, each time introducing a fresh single variable. Induction gives all three assertions with $\kappa$ the product of the recorded constants. This requires polynomial work even when the number of groups grows. No expanded determinant polynomials are needed.

Two consecutive sizes give an exact scalar, without choosing roots. From full rank obtain an invertible evaluation of $C^*$ in size $d_0\le N+1$ by the cited theorem. Direct sums give one in size $m=Nd_0$. Pad the evaluation matrices by a zero row and column. The new evaluation has rank $Nm>(N-1)(m+1)$, so the cited constructive regularity lemma yields an invertible evaluation at $m+1$. Basis parameters of a matrix space can be converted to coefficients in the original list by linear equations.

## 3. The two equations on flag quotients

Choose adapted bases with matrices $F_A,F_B$ in the original label coordinates. Write $f=F_B U F_A^{-1}$ with $U$ upper triangular of diagonal $c_i$. Use the adapted slices in (2). For each $i$ decompose $Z_i$ into $a'b'$ blocks of size $d$. These are exactly the variables of Section 2, grouped by slice, in order $l,l-1,\ldots,1$.

Set
$$
 \chi(g,h)=(\det h)^{a'}(\det g)^{-b'} .
$$
Equation (1) implies
$$
 P_{B,d}\left(\left(\sum_{i\ge j}U_{ji}Z_i\right)_j\right)
 =\chi(g,h)^d P_{A,d}(Z).
 \tag{3}
$$
Replacing any variable of group $j$ by a variable of group $i>j$ strictly increases the multidegree in the specified lexicographic order. Thus the least component of a nonzero polynomial survives unchanged except for the diagonal factors. In particular a feasible pair has the same $w$ on both sides. If $B$ fails the rank test or the two vectors differ, reject.

Use the two evaluations for $A^*$ from Section 2 on both final tuples. Denote the resulting determinants by $D_{A,d},D_{B,d}$. Reject if either target value vanishes, since this cannot happen for a feasible comparison. Taking the least component in (3) gives
$$
 \frac{D_{B,d}}{D_{A,d}}=
 \left(\frac{\kappa_B}{\kappa_A}\frac{\chi(g,h)}{\prod_i c_i^{w_i}}\right)^d ,
$$
where $w_i$ indexes the group belonging to slice $i$. Thus the explicit nonzero constant
$$
 \gamma=\frac{\kappa_A}{\kappa_B}
 \frac{D_{B,m+1}D_{A,m}}{D_{A,m+1}D_{B,m}}
$$
satisfies $\chi(g,h)=\gamma\prod_i c_i^{w_i}$ on every transporter respecting this pair of flags.

Keep (1), the flag requirements and any specified subspace matches. Add just the equations
$$
 \prod_i c_i=\delta_f\,\frac{\det F_A}{\det F_B},
 \qquad
 \gamma\prod_i c_i^{w_i}=\delta_h^{a'}\delta_g^{-b'} .
 \tag{4}
$$
If these hold, put $x=\delta_g/\det g$, $y=\delta_h/\det h$. Then $y^{a'}=x^{b'}$. Choose integers $p,r$ with $pa'+rb'=1$. The element $z=x^p y^r$ belongs to $k^\times$ and has $z^{a'}=x$, $z^{b'}=y$. The correction hypothesis adjusts $g,h$ on the source by precisely this pair while fixing $f$. Conversely a prescribed transporter satisfies (4).

This proves more than decision. On the set of feasible label maps, the two expressions for $\det f$ and $\chi$ describe **all** determinantal information modulo the available corrections. In particular they can be multiplied across independent comparisons before imposing any equations.

## 4. Ordinary queries and unordered objects

Here are details of the translation to ordinary TI. Use tensor systems with marked vectors, linear maps and bilinear maps. A rigid coordinate space is fixed by marking its first basis vector and its nilpotent forward shift. Subspaces are specified by inclusions. Use the canonical bilinear tensor product map to force $f\otimes 1$ on $V\otimes_k K$ with the coefficient space rigid. This lets us mark subspaces over $K$. For each flag quotient use the projection of the corresponding flag member onto a copy of the extension field in its adapted basis. The induced map is multiplication by $c_i$.

For scalars in the extension, a copy with its map required to commute with the action of the rigid coefficient algebra has map multiplication by a nonzero scalar, by evaluation at one. A bilinear product from two copies to a third forces the third multiplier to be the product of the first two. A vector marked as $1$ on the source and $\alpha$ on the target prescribes multiplier $\alpha$. Thus monomial equations, also with binary exponents by repeated squaring, are available with polynomial size. Use the larger auxiliary field of Section 2 throughout if necessary. These constraints leave the original maps over $k$.

To keep the number of tensors bounded, replace repeated uses of spaces in the linear and bilinear maps by separate occurrences tied to the originals by identities. Take their direct sum together with the original spaces. A rigid space with one basis element per summand acts by the corresponding coordinate projectors via a single bilinear map. All direct sum maps are therefore block diagonal. Pack the identities as maps from originals to their occurrence copies in a single block matrix. Pack the indicated linear maps into another, all bilinear maps on their separate occurrences into one bilinear map, and the vectors into one vector. A tensor (1) is itself a bilinear map. This uses a bounded number of tensors of order at most three. The [Futorny–Grochow–Sergeichuk reduction in Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14) therefore has polynomial size. This proves Theorem 1. A preliminary rejection can return a fixed unequal pair.

For Theorem 2 let $t$ be the number of objects. First ask ordinary TI. On a positive instance fix a complete realized matching $\sigma_0$ by trying images successively, requiring only the matches already chosen and the next candidate. The same procedure with source against itself gives generators for the realized permutation group $P$. In detail, at each point stabilizer take one full permutation realizing each possible image of the next point while fixing earlier points. These generate by stripping the image of each successive point.

Define the homomorphism on source automorphisms
$$
 \theta=(\det f,\chi(g,h))\in D=(k^\times)^2.
$$
Let $J$ be its image on the kernel of the permutation action. There is an induced homomorphism $\phi:P\to D/J$. Put $\delta=(\delta_f,\delta_h^{a'}\delta_g^{-b'})$. Let $u$ be the class of $\theta$ of any transporter realizing $\sigma_0$, divided by $\delta$, using the same determinant expression for transporters. This is independent of the lift. Our problem is $u\in\phi(P)$ by the correction argument.

Neither the subgroup $J$ nor any representative of $u$ is needed. We can test
$$
 u^j\phi(\tau)=1
 \tag{5}
$$
for any signed binary integer $j$ and $\tau\in P$. Use two independent comparisons $T_0,T_1$ from $A$ to $B$, the first realizing $\sigma_0$, the second realizing $\sigma_0\tau$. Construct their flags and the two formulas of Section 3 separately. Require
$
 \theta(T_0)^{j-1}\theta(T_1)=\delta^j
$
exactly. Indeed $T_0^{-1}T_1$ induces $\tau$, so this is precisely (5) modulo $J$. These are two monomial equations in a single ordinary query. This works because the second pair alone can vary by all of $J$, even when powering on $J$ is not surjective. This last point is important for tests of powers.

Let $M=\operatorname{lcm}(1,\ldots,t)$, taking $M=1$ for an empty list. Check $u^M=1$ by (5), since $\phi(P)$ has exponent dividing $M$. For every maximal prime power $p^v$ in $M$ take $j=M/p^v$. Enumerate the subgroup generated by the $j$th powers of the generator images, storing just permutation representatives. Equality of two stored images is tested by (5) with exponent zero and the quotient permutation. There are at most $p^{2v}\le t^2$ elements, since $D/J$ is a quotient of a product of two cyclic groups and the enumerated subgroup is killed by $p^v$. Repeated multiplication by the generators until no new element occurs suffices. Test if $u^j$ lies in this list by (5) with the inverse representatives. Necessity is immediate. For sufficiency the integers $M/p^v$ have gcd one when $M>1$, and $M=1$ was already settled. All prime powers of $M$ are obtained by sieving through $t$, irrespective of $q$. This proves Theorem 2.

## 5. Checking the correction condition

The following gives an optional deterministic test valid for variable $q$. Form by linear equations
$$
 E=\{(r,s): sA_i=A_i r\ \text{for all }i\}.
$$
Its units are exactly the ordered automorphisms. Write $J_E$ for its radical. In the semisimple quotient $\prod_\nu M_{d_\nu}(K_\nu)$ let $(x_\nu,y_\nu)$ be the multiplicities of the corresponding simple module in $X,Y$. The determinant image is precisely the product of the images
$$
 z\longmapsto (z^{x_\nu},z^{y_\nu})\qquad(z\in k^\times).
$$
Indeed determinants multiply on radical layers, one simple contributes a field norm of a matrix determinant, finite field norms are onto and units lift modulo a nilpotent ideal. Full rank in (2) forces this image into $\ker\chi$ by the coefficient formula with identity labels. To test containment of the desired corrections in the image, test whether $(a',b')$ belongs to the integer lattice generated by these pairs and $(q-1)\mathbb Z^2$. This follows by using an abstract generator of $k^\times$ and needs only integer normal form.

Here is how to obtain all distinct pairs without splitting the center into fields. First use the regular representation of $E$ with simple multiplicities $m_\nu>0$. For characteristic $p$ start at $I_0=E$. Inductively $I_j$ is the preimage of the factors with $p^j\mid m_\nu$, zero elsewhere. For $x\in I_j$ take the inverse $p^j$-Frobenius of the coefficient of $t^{p^j}$ in the regular determinant $\det(1+tx)$. This is
$$
 \sum_{p^j\mid m_\nu}(m_\nu/p^j)
 \operatorname{Tr}_{K_\nu/k}(\operatorname{tr}x_\nu).
$$
Indeed this follows by multiplying along a composition series and applying Frobenius. The left kernel on $I_j$ of this functional on products $xy$ with $y\in E$ gives $I_{j+1}$, by nondegeneracy of matrix and finite field trace pairings. Stop at $p^j>\dim E$, when the preimage is $J_E$. This is the trace procedure also used for [geometric signs](../GeometricTensorSigns/Proof.md).

Take the center $Z$ of $E/J_E$, a product of finite fields. Determine the ranks over $Z$ of $E/J_E$ and of all radical layers of $X,Y$, splitting $Z$ only as needed for elimination. Present each such module as a quotient of a free $Z$-module by sending generators to a $k$-basis and finding the kernel by $k$-linear equations. A $k$-basis of that kernel generates it over $Z$. In elimination a nonzero nonunit pivot splits the current product algebra into the image and kernel of multiplication by the pivot. These are complementary ideals with identities obtained by projecting one. Continue separately, refining a common partition. There are at most $\dim_k Z$ final pieces and all operations are polynomial. On each piece the rank of $E/J_E$ is $d_\nu^2$, and the sums of the layer ranks divided by $d_\nu$ give $x_\nu,y_\nu$. This suffices since repetitions of a pair leave the image unchanged.

## 6. An intrinsic family with only singular slices

Here are raw instances of Theorem 1 with growing dimensions. Let $l\ge4$, $V=k[z]/(z^l)$, $v=\sum v_i z^i$. Take the direct sum of the following matrix tuples in the two matrix modes, sharing $V$.

* Multiplication by $v$ on $V$.
* One scalar entry $v_0+v_1$.
* Any positive number of copies of the alternating three by three matrix for cross product by $(v_1,v_2,v_3)$.

Every slice is singular even over the algebraic closure. Nevertheless (2) is nonzero at size two. Set $Z_0=Z_1=I_2$, $Z_2=\operatorname{diag}(0,1)$, $Z_3$ the swap matrix and other variables zero, except that in characteristic two set $Z_0=\lambda I_2$ with $\lambda\ne0,1$ in an extension. The multiplication block is triangular with invertible diagonal and the scalar block is invertible. Eliminating the two identity blocks in the alternating component leaves the commutator of $Z_2,Z_3$, which is invertible in every characteristic. The scalar summand supplies correction.

To recover the flag compute $E,J_E$ as above. The multiplication and scalar summands have no intertwiners between them, since the zeroth coefficient is identity and the first compares a nilpotent operator with one. Between either and the alternating part, the zeroth coefficient forces one map of any intertwiner to vanish. The zero common kernel and full image span of the alternating slices then kill the other. The alternating triple has scalar endomorphisms since its kernels run through every line, forcing a scalar on the domain and hence on the image span. Its repetitions give a full matrix algebra. The multiplication block has endomorphisms the regular algebra $V$, by commuting with multiplication by $z$. Thus for $1\le j<l$ the space $J_E^j X$ is exactly $z^j V$ in that block. The intrinsic subspaces
$$
 \{v:A(v)J_E^j X=0\}=z^{l-j}V
$$
give the whole flag. These constructions commute with arbitrary changes of bases by (1). An arbitrary target failing the same intrinsic dimensions cannot be equivalent.

## 7. Scope

No multivariate blow-up determinant is expanded and no search for an ordinary tensor transporter is assumed. The proof uses the ranks of matrix spaces, keeps one leading component across all blow-up sizes, and imposes two monomial identities on actual comparisons. For arbitrary tensors a suitable flag may be unavailable, the square space can have deficient noncommutative rank, or ordered correction can be too small. The theorem makes no assertion of a reverse reduction in those cases.
