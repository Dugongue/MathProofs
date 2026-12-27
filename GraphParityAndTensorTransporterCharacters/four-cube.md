# Every determinant character in a connected algebra with radical cube zero

Fix a finite field $k=\mathbb F_q$ with $q>2$. Write $m=q-1$ and $P_d=(k^\times)^d$ for $d\mid m$. For an ordered three-tensor pair of the same positive format let $C$ be the set of determinant triples of its general linear transporters, empty if there are none. Use three covariant modes unless otherwise stated.

**Main result.** Over each fixed field, unrestricted special-linear three-tensor isomorphism is equivalent by deterministic polynomial-time Turing reductions to determinant-one **algebra** isomorphism of connected split basic algebras with $J^3=0\ne J^2$, with a bounded number of simple factors modulo the radical. The reduction to these algebras is nonadaptive, uses a constant number of tests, and the dimensions of the algebras are linear in the sum of the three input dimensions. It recovers the entire set $C$. The target can equivalently use special-linear isomorphism of the multiplication tensors. The same reduction on ordinarily isomorphic inputs only queries ordinarily isomorphic pairs.

The mechanism is an exact identity for transporter sets and counts. It isolates one arbitrary primitive cyclic character at a time. The character tests themselves are still special-linear problems. The result is a restriction of the full open problem to one family, not an ordinary-isomorphism algorithm for that family.

## One scalar question

Let $d$ be a prime power dividing $m$ and let the desired character modulo $P_d$ have an exponent prime to $d$. Permute modes so that exponent is last, view the tensor as a bilinear map $T:U\times V\to W$ by dualizing the first two spaces, and raise the character and prescribed value to the inverse of the last exponent modulo $d$. Thus for bilinear transporters
$$
T'(f u,g v)=hT(u,v)
$$
the question becomes whether
$$
(\det f)^a(\det g)^b\det h\in cP_d.
$$
The two dualizations negate the first two exponents. No conciseness, nonsingularity or rigidity is assumed.

## Construction

Take one middle vertex, incoming vertices with arrow spaces $U_i$ into the middle, and outgoing vertices with arrow spaces $V_j$ from the middle. Write $U_0=U,V_0=V$, $u_i=\dim U_i,v_j=\dim V_j$. A separate space $W_{ij}$ goes directly from incoming $i$ to outgoing $j$. Use the split algebra with one coordinate idempotent per vertex. Each arrow space is the corresponding off-diagonal corner, so an arrow from $i$ to $j$ has left idempotent $i$ and right idempotent $j$. The only possibly nonzero products between arrows are
$$
U_i\times V_j\longrightarrow W_{ij}.
$$
At $(0,0)$ use $W$ and $T$. At selected other pairs use the full tensor product $W_{ij}=U_i\otimes V_j$ and the canonical product. All remaining corners are zero. Triple arrow products vanish and associativity follows from the corner rules. The sum of all arrows is the radical $J$. The quotient is a product of copies of $k$ and connectedness of the underlying star forces the center to be just $k$, by commuting first with idempotents and then with arrows.

Choose $2\le l,s\le d+1$ with $1-l\equiv a$ and $1-s\equiv b$ modulo $d$.

* For each of $l$ arms of the first kind take a fresh outgoing $j$ with $v_j\equiv-1$ and a fresh incoming $i$ with $u_i\equiv-1-u_0$ modulo $d$. Select the two free products $(0,j),(i,j)$.
* For each of $s$ arms of the second kind take a fresh incoming $i$ with $u_i\equiv-1$ and a fresh outgoing $j$ with $v_j\equiv-1-v_0$ modulo $d$. Select the two free products $(i,0),(i,j)$.

Choose all incoming dimensions pairwise distinct, and likewise all outgoing dimensions, using positive representatives and avoiding the original dimension on each side. For the first two arms of the first kind insist on $v_j=kd-1,(k+1)d-1$ respectively for some positive integer $k$, chosen to avoid $v_0$ before filling the remaining slots. These choices need only $O(d^2)$ per auxiliary dimension. In particular $J^2\ne0$. There are $3+2(l+s)$ vertices. No free product uses both original spaces, so total size is linear for fixed $d$. Use the same ordered bases on both sides, changing only $T$ to $T'$.

## All isomorphisms and their determinants

Any algebra isomorphism induces a permutation of the primitive quotient idempotents. It respects the corner dimensions on $J/J^2$. Only the middle vertex has both incoming and outgoing arrows in this layer, since every $U_i,V_j$ survives. Extra direct arrows from a nonsurjective $T$ do not alter this observation. The incoming and outgoing dimensions adjacent to the middle now fix all other vertices.

The images $e'_i$ of the standard idempotents can be restored to the standard list $e_i$ by a unique conjugation from $1+J$. Indeed $w=\sum_i e'_i e_i$ is one modulo $J$ and $w e_i=e'_i w$. Uniqueness follows from the absence of diagonal radical corners. These conjugations have determinant one since they act trivially on the radical layers and quotient.

An isomorphism fixing the idempotents consists exactly of one original transporter $(f,g,h)$ and independent invertible maps on the auxiliary incoming and outgoing spaces. Each free product forces the tensor product of its two maps, and imposes no further condition. This also proves ordinary equivalence in both directions.

In the total determinant a free corner contributes $(\det f_i)^{v_j}(\det g_j)^{u_i}$, where $f_i,g_j$ are the adjacent arrow maps. Thus the exponents on $f_0,g_0$ are $1+\sum v_j$ over first-kind arms and $1+\sum u_i$ over second-kind arms, respectively $a,b$ modulo $d$. The exponent on $h$ is one. Each first-kind arm contributes auxiliary exponents
$$
1+v_j,\qquad 1+u_0+u_i
$$
and each second-kind arm contributes
$$
1+v_0+v_j,\qquad 1+u_i.
$$
All are divisible by $d$. The first two specified dimensions give the two exponents $kd,(k+1)d$, so the auxiliary determinant image is **exactly** $P_d$. This proves that the determinant set above each original transporter is exactly its character coset.

Moreover for each prescribed determinant in this coset the number of lifts is exactly
$$
\frac{q^{\dim J}}{|P_d|}
\prod_{i\ne0}|\mathrm{GL}_{u_i}(k)|
\prod_{j\ne0}|\mathrm{GL}_{v_j}(k)|.
$$
Indeed the auxiliary determinant is a surjective homomorphism onto $P_d$ and the idempotent conjugations contribute independently. No labeled vertices need be retained by the oracle.

To ask for the determinant $c$ using a determinant-one test, transport the target algebra structure by a fixed matrix of determinant $c^{-1}$. For unital associative algebras this test equals special-linear equivalence of their multiplication tensors. For a multiplication transporter $(F,G,H)$, evaluation at the two units gives $(F,G,H)=(L_x\sigma,R_y\sigma,L_xR_y\sigma)$ with $x,y$ units and $\sigma$ an algebra isomorphism. Consequently $\det\sigma=\det F\det G/\det H$. Conversely an algebra isomorphism acts simultaneously in all three modes.

## Recovery and scope

Take $d$ running over the maximal prime powers dividing $m$. For each $d$ use all primitive triples modulo $d$ and all prescribed residues in $k^\times/P_d$. This is a constant list for fixed $k$. Multiplication by a unit modulo $d$ just relabels a test, so one representative per unit orbit suffices.

Here is why these projections recover $C$. A nonempty $C$ is a coset of a subgroup of $(k^\times)^3$. For a point outside it, translate by the inverse of a coset representative and choose a cyclic character of the quotient nontrivial on that translated point. Such a character exists by finite abelian decomposition. Project to a prime-power component still detecting it. Express this homomorphism in cyclic coordinates modulo the maximal corresponding $d$, embedding its image if needed. If the exponent vector has a common prime factor, divide out its maximal common prime power and lift the resulting vector to a primitive triple modulo $d$. The old character is a power of this test, so the new test also excludes the point. Thus intersecting the preimages of all the reported sets recovers the coset. Empty input transporter sets give empty reports. The construction is polynomial in $q$ if the field varies, with no claim of a bound polynomial in $\log q$.

In particular over $\mathbb F_3$ there are just seven nonzero parity characters. Testing whether the identity occurs needs only their seven zero-bit tests. Each test asks for determinant one on one algebra. For full coset recovery also test the opposite bits.

### Seven vertices suffice over the ternary field

For $d=2$, the auxiliary determinant image must be trivial, so the two coprime exponents are unnecessary. Use $l=1-a$ and $s=1-b$ for bit representatives. This requires at most seven quotient vertices. If there is no arm and the original product is nonzero then $J^2$ is still nonzero. Zero tensors can be handled directly, since the transporter set is empty against a nonzero tensor and all triples occur between two zero tensors.

In fact six vertices suffice. Only the case $a=b=0$ uses seven. Here the two original arms use one new odd outgoing dimension and one new odd incoming dimension, together with two compensating dimensions. If $u_0$ is odd, omit the compensating incoming vertex in the first arm, since $1+u_0$ is already even. If $v_0$ is odd, the symmetric omission works in the second arm. If both are even, keep just one new odd incoming and one new odd outgoing vertex and use all three free products other than the original pair. Both auxiliary exponents are even and both original input exponents are even. All distinctness requirements can still be met. In particular this last case has only five vertices.

The sharper restriction here is the algebra class realizing the character. The projection argument builds on *Reducing special-linear tensor isomorphism to one determinant*. The earlier *Tensor Isomorphism reduces to determinant-one correction* gives ordinary isomorphism hardness with a supplied witness. Our reduction from the unrestricted special-linear problem does not supply an unknown ordinary witness. In the companion note on square-zero radicals, the layer $J^2=0$ admits character recovery by ordinary graph isomorphism. A reduction of the present connected cube-zero family to ordinary tensor isomorphism would settle the full question over the corresponding fixed field.
