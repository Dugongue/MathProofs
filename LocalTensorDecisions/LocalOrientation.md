# One local algebra and one constrained mode suffice

*Research note with an informal proof*

Fix $k=\mathbb F_q$, $m=q-1$. We compare trilinear forms in independent labeled modes. A comparison satisfies $T=T'(F,G,H)$, and a special-linear comparison requires determinant one in all three modes. An oriented algebra comparison requires determinant one on the underlying space in its supplied bases.

**Theorem.** Over each fixed field, the following decision problems are polynomial-time equivalent by a constant number of nonadaptive queries.

1. Unrestricted special-linear three-tensor isomorphism.
2. Oriented isomorphism of commutative local unital algebras $A$ with radical $J$, residue field $k$, $J^3=0$, $\operatorname{ann}_A(J)=J^2$, and $m\mid\dim A$.
3. Comparison of the multiplication tensors of these algebras with determinant one required on just the first mode.
4. Conjugacy by a determinant-one matrix of the regular radical matrix spaces of these algebras.

Dropping determinant requirements gives the corresponding equivalences for ordinary tensor isomorphism. The constructions below have linear side dimension in the sum of the input dimensions. In characteristic two one can require every element of $J$ to square to zero.

This strengthens the split multi-vertex construction in *Tensor orientation already occurs at radical cube zero*. The local algebra has a single vertex. No splitting into auxiliary summands is given to the isomorphism test.

## 1. Which characters to test

Assume first that the tensor is nonzero and concise, so contraction is injective in each mode. Write $a,b,c$ for the three determinants. The joint set of triples is empty or a coset of a subgroup of $(k^\times)^3$ by composition with stabilizers. It suffices to test all characters with at least one exponent $-1$ modulo $m$. To see this, separate a point outside a nonempty coset by projecting onto a cyclic primary factor of the quotient, of order $\ell^e$, and embedding into $k^\times$. Its exponent vector is $(m/\ell^e)v$ with some coordinate of $v$ a unit modulo $\ell^e$. Scale $v$ by a unit making that coordinate $-1$ and lift with the coordinate exactly $-1$ modulo $m$. Raising this lifted character to $m/\ell^e$ gives a unit power of the separating character. Thus the lifted test already separates. For $m=1$ use the trivial character to test existence.

After reordering modes we need a character $a^{1-i}b^{1-j}c^{-1}$. Choose $2\le i,j\le m+1$ with the required residues. Regard the input as the product $\beta:X\times Y\to Z^*$ whose linear extension on $X\otimes Y$ is surjective.

## 2. A multiplication table with no vertex labels

Use $i$ left indices with $L_t=X$, $j$ right indices with $L_t=Y$, and optionally some additional indices with $L_t=0$. For each take two auxiliary spaces $D_t,C_t$ with dimensions $d_t,h_t$. Choose an integer $B\ge2$ large enough for distinct $d_t\in[B,2B)$ all congruent to $-1$ modulo $m$. Choose
$$
 h_t>\max_u d_u,\qquad h_t\equiv-1-\dim L_t\pmod m .
$$
Choose sizes deterministically in the same order on both inputs. All are bounded in terms of $q$.

Define
$$
 U=X\oplus Y\oplus\bigoplus_t(D_t\oplus C_t),\qquad
 W=Z^*\oplus\bigoplus_t((D_t\otimes L_t)\oplus(D_t\otimes C_t)).
$$
On $A=k1\oplus U\oplus W$ declare the only nonzero products between radical summands, up to commutativity, to be
$$
 xy=\beta(x,y),\qquad d l=d\otimes l,\qquad d c=d\otimes c
$$
for $d\in D_t,l\in L_t,c\in C_t$ with the same $t$. Every radical triple product vanishes. Thus $A$ is associative and local with $J=U\oplus W$, $J^2=W$. The absence of any annihilator in $U$ follows by pairing with the $C_t$ first to kill $D_t$ components and with the $D_t$ next to kill all remaining components. This gives the asserted annihilator condition. The diagonal squares vanish throughout $J$ in characteristic two.

An additional index with $L_t=0$ increases $\dim A$ by $d_t+h_t+d_th_t\equiv-1\pmod m$. Take between zero and $m-1$ of them so that $m\mid\dim A$. The residue of the dimension before adding them depends only on the input shape and $i,j$, so $B$ and all sizes can be chosen after determining the number needed.

## 3. Recovering the constraints from multiplication

Work intrinsically on $U=J/J^2$ with its product into $W$. For $u\in U$ consider the rank of multiplication by $u$ from $U$ to $W$. A vector with a nonzero $D_t$ coordinate has rank at least $h_t$ by testing $C_t$. A vector with a nonzero $X$ or $Y$ coordinate has rank at least $2B$ by testing the corresponding two or more $D_t$ spaces and projecting to the $D_t\otimes L_t$ outputs. A vector supported only on the $C_t$ has rank equal to the sum of $d_t$ over its nonzero components. Consequently the nonzero vectors of rank exactly $d_t$ are precisely $C_t\setminus\{0\}$. This is an invariance proof. The forward reduction does not enumerate the low-rank locus.

Set $C_0=\bigoplus_t C_t$ and $E=\operatorname{ann}_U(C_0)=C_0\oplus X\oplus Y$. In $U/E$ the common annihilator of all $C_u$ with $u\ne t$ is exactly $D_t$. Moreover
$$
 EE=Z^*,\qquad UC_0=\bigoplus_t D_t\otimes C_t .
$$
Modulo $EE+UC_0$ the product of $D_t$ with $E/C_0$ is well-defined. Its common kernel on $E/C_0$ is $Y$ for a left index, $X$ for a right index and the whole space for an extra index. Thus both original inputs are intrinsic subspaces of $E/C_0$. Their product recovers the original bilinear map. This forces an actual comparison of the input tensors.

## 4. Determinants and counts

In the intrinsic flags just constructed the induced maps on the core spaces have determinants $a,b,c^{-1}$. If the maps on $D_t,C_t$ have determinants $u,v$, respectively, their contribution including the two product spaces is
$$
 u^{1+\dim L_t+h_t} v^{1+d_t}(\det L_t\text{ map})^{d_t}.
$$
Here the determinant for the zero space is one. The first two powers are one. The remaining factor is $a^{-1}$ on the left, $b^{-1}$ on the right and one for an extra index. Conversely every comparison extends with arbitrary invertible auxiliary maps and the forced products. Hence the algebra determinant set is exactly the image under the required character. A demanded value is tested by a target basis change of that determinant.

For clarity the exact number of algebra comparisons over each core comparison is
$$
 q^{(\dim U)(\dim W)+\sum_t h_t\dim L_t}
 \prod_t|\mathrm{GL}_{d_t}(k)|\,|\mathrm{GL}_{h_t}(k)|.
$$
To verify this, remove the chosen block-diagonal maps. The remaining maps on $U$ add $C_0$ components to $X,Y$ and $E$ components to the $D_t$. Compare products of two different $D$ spaces. Projection to $D_t\otimes L_t$ kills the $L_t$ component of every other $D$ correction. There are at least two indices of each side, so every core component of every $D$ correction vanishes. Projection to $D_t\otimes C_t$ kills all off-diagonal $C$ components. A remaining correction $f:D_t\to C_t$ satisfies $d\otimes f(e)+e\otimes f(d)=0$ for all $d,e$. Independent vectors give $f=0$. Zero products of $D_t$ with the opposite side or with both sides at an extra index now leave exactly the free maps $L_t\to C_t$. These act by shears on the product spaces and extend. All maps $U\to W$ can be added freely. These corrections have determinant one. The action on $W$ is forced by surjectivity of the product.

For arbitrary input spaces first check corresponding shapes and contraction ranks. Quotient out the contraction kernels. Every positive kernel permits arbitrary determinant by rescaling a kernel coordinate. For zero kernels correct the demand by the source-to-target adapted basis ratio. Test the constant number of compatible quotient triples by the character tests in §1, taking a disjunction of conjunctions. Zero tensors compare directly. There are at most $3m^2$ tests per quotient triple, or one ordinary existence test when $m=1$.

## 5. One constrained mode

Write $N=\dim A$. For any unit $u=\lambda1+j$ the regular multiplication map $L_u$ has determinant $\lambda^N=1$ because $L_j$ is nilpotent. For the multiplication tensor $(x,y,f)\mapsto f(xy)$ every comparison satisfies
$$
 P(x)Q(y)=R(xy)
$$
with third tensor map $R^{-\mathsf T}$. Putting $u=P(1)$ and $v=Q(1)$ shows both are units since $L_u Q=R=L_v P$. Then $\sigma=(uv)^{-1}R$ is an algebra isomorphism and $P=L_u\sigma$, $Q=L_v\sigma$. All three maps $P,Q,R$ have determinant $\det\sigma$. Thus the actual tensor determinant triple is
$$
 (\det\sigma,\det\sigma,(\det\sigma)^{-1}).
$$
In particular imposing the first determinant alone is equivalent to imposing all three on this family. Conversely any algebra comparison gives a multiplication tensor comparison. This proves equivalence with problem 3, and the same multiplication argument gives the reduction of problem 2 back to problem 1.

## 6. A single conjugating matrix

Let $\mathcal N_A=\{L_j:j\in J\}$ inside $\operatorname{End}(A)$. It is a commuting matrix space, closed under multiplication, with all triple products zero. A matrix $S$ conjugating $\mathcal N_A$ onto $\mathcal N_{A'}$ also conjugates $kI+\mathcal N_A$ onto $kI+\mathcal N_{A'}$. Faithfulness of the regular representation gives a unital algebra isomorphism $\sigma$ satisfying $SL_xS^{-1}=L_{\sigma(x)}$. Evaluation at the identity gives $S(x)=\sigma(x)S(1)$, so $S(1)$ is a unit and $\det S=\det\sigma$. Conversely $\sigma$ itself conjugates the spaces.

Even when only matrix spaces in arbitrary bases are supplied on the promise of regularity, one can recover the required algebra comparison. In $kI+\mathcal N$ choose a vector $v$ outside $\mathcal N k^N$ by linear algebra. In regular coordinates this is a unit, so evaluation $M\mapsto Mv$ is a linear isomorphism. Transport matrix multiplication to $k^N$ by this evaluation. The regular action in the supplied basis is the original representation, and the preceding proof applies. No simultaneous diagonalization or generator recovery is required.

Thus the remaining decision problem can be expressed with one determinant on a conjugator for commuting nilpotent matrices. The ordinary conjugacy answer alone still forgets that determinant.

