# Recovering a single field from the minors of a tensor

Use $K=\mathbf F_4$, $\bar x=x^2$ and the three independent unitary groups. A cube is balanced when each flattening has Hermitian row Gram matrix $I$. We consider the [single-cube problem](../SpecialUnitaryTensorDescent/OneCube.md) with a promised unitary binary presentation and the last two comparison determinants fixed at one.

**Theorem.** There is a deterministic polynomial-time selector using fourth minors and linear equations. Whenever the algebra in Section 1 is a field of degree equal to the first side length, the full determinant profile for unitary comparison to the conjugate reduces to ordinary tensor comparisons over $K$.

For each odd $m\ge7$ there are balanced examples of side $n=3m$ on which this succeeds, realizing all three singleton first-determinant profiles. They have the following additional properties.

* All ordinary pair adjoints are scalar, even after field extension.
* Every nonzero first-mode subspace invariant under the unitary stabilizer has dimension at least $m$.
* The examples have identical values in the same coordinates for every unitary-equivariant scalar, vector or two-index tensor function with outputs on the original modes and their duals. This includes contraction networks with at most two open ends.

The selector returns a subspace of an endomorphism space. An individual equivariant endomorphism cannot make this distinction.

## 1. A formal derivative test

Let $V$ be the first mode. Contract against $x\in V^*$ and call the resulting matrix $X(x)$. In degree seven on $V^*$ take the span $I_7$ of the formal fourth minors of $X(x)$ multiplied by all cubic monomials. Set

$$
 D=\{A\in\operatorname{End}(V^*):
 [\epsilon]f(x+\epsilon Ax)\in I_7\text{ for all } f\in I_7\}.
$$

Here $\epsilon^2=0$. Use formal polynomials throughout, without reduction modulo finite-field identities. Testing a basis of $I_7$ suffices. These fixed-degree spaces have polynomial dimension, and $D$ is given by linear equations. Use $R=D^\mathsf T$ on $V$.

The span of minors is invariant under invertible row and column operations by Cauchy–Binet. A first-mode comparison $g$ substitutes $g^\mathsf T x$ in the contraction, so $D$ is transported by $g^{-\mathsf T}$ and $R$ by $g$. The construction commutes with coefficient conjugation and extension of scalars.

Check that $R$ is a field of degree $\dim_K V$ by checking dimension, identity, products, commutativity and bijectivity of fourth powering, then requiring its fourth-power fixed space to have dimension one. Indeed bijectivity rules out nilpotents and a finite reduced commutative algebra is a product of fields with one fixed dimension per factor. A nonzero vector identifies $V$ with the regular module by evaluation. The multiplication tables and these coordinates suffice for the [field-product determinant test](FieldProducts.md), using conjugated data at the target. Every comparison transports this mark. Thus all determinants survive on the stated class. Outside it the test is inconclusive.

Suppose over the algebraic closure $I_7$ consists of the span of all mixed monomials in some linear coordinates. Then $D$ is exactly diagonal there. Diagonal infinitesimal changes preserve this span. Conversely for $i\ne j$ the coefficient of $x_i^7$ in the derivative of $x_i^6x_j$ is $A_{ji}$, which must vanish. If fourth-power Frobenius permutes the coordinate lines transitively the descended algebra is one field, since there is a single orbit of primitive idempotents.

## 2. A cyclic tensor with binary descent

Use indices modulo $n=3m$, with $m\ge7$ odd. Set $(b_0,b_1,b_2)=(0,2,m+1)$ and

$$
 T=\sum_{i\in\mathbf Z/n}\sum_{k=0}^2 e_i\otimes e_{i+k}\otimes e_{i+b_k}.
$$

Let $P e_i=e_{i+1}$. Simultaneous shift fixes $T$. Choose a trace-orthonormal basis $(\beta_j)$ of $\mathbf F_{2^n}$ over $\mathbf F_2$. Indeed the trace pairing is nondegenerate with $\operatorname{Tr}(1)=1$. After splitting off unit lines a remaining alternating part splits into hyperbolic pairs. A unit line $e$ together with a hyperbolic pair $u,v$ perpendicular to it has orthonormal basis $e+u,e+v,e+u+v$, allowing each pair to be absorbed.

Write $S_{ij}=\beta_j^{2^i}$ with $0\le i<n$. Then $S^\mathsf T S=I$ and $S^{[2]}=P^{-1}S$, where brackets denote entrywise powers. Consequently

$$
 B=(S^{-1},S^{-1},S^{-1})T
$$

is binary. The three difference sets for pairs of modes are $\{0,1,2\}$, $\{0,2,m+1\}$ and $\{0,1,m-1\}$, with no repetitions. Every pair of indices occurs at most once and each single index occurs three times. The bilinear row Grams of $T$ are $I$, and orthogonality of $S$ preserves them. For binary $B$ these are also its Hermitian Grams.

## 3. Recovering the field

In split coordinates $X(x)$ has entries $x_{r-k}$ at $(r,r+b_k-k)$ for $k=0,1,2$. Its row shifts are $0,1,m-1$. Each coordinate axis gives rank three, so every fourth minor vanishes on each axis.

Each product of four distinct variables is a principal fourth minor. A nonidentity permutation contributing to the determinant would contain a cycle of length at most four with forward steps $1$ and $m-1$. With at most three long steps the total is positive and less than $3m$. Four long steps have sum strictly between $3m$ and $6m$. Neither can close.

We also obtain $x_0^3x_j$ for every $j\ne0$. On rows $0,1,2$ and columns $0,2,m+1$ the matrix is

$$
 \begin{pmatrix}x_0&0&0\\0&x_0&0\\0&x_2&x_0\end{pmatrix}.
$$

The union of the full column supports of these rows is $\{0,1,2,3,m-1,m,m+1\}$. Append row $j+k$ and column $j+b_k$ with

$$
 k=\begin{cases}
 2&j\in\{1,m-1\},\\
 1&j\in\{2,3,m,m+1\},\\
 0&\text{otherwise}.
 \end{cases}
$$

The row is new and the appended column is outside the union. For $k=2$ these columns are $m+2,2m$, and for $k=1$ they are $4,5,m+2,m+3$, all below $3m$. Expansion in the new column proves the claim. Translation gives $x_i^3x_j$ for every $i\ne j$.

Every mixed degree-seven monomial has a variable of exponent at least three or uses at least four variables. This proves the mixed-monomial criterion. Since $S^{[4]}=P^{-2}S$ and $n$ is odd, the fourth-power action is transitive. The recovered algebra for $B$ is one field of degree $n$.

## 4. Pair adjoints and the unitary stabilizer

For any two modes contract the remaining one against the coordinate covectors in the split basis. Each matrix is a matching of size three. On each side the coordinate supports as the contracted index varies are all translates of one of the three sets in Section 2 or its negative. These sets have trivial translation stabilizer. A nontrivial stabilizer of a three-element set would make it a coset of the subgroup of order three, impossible here. The intersection of the support spaces containing a specified axis is therefore that axis alone. Indeed containment of a second axis would give an inclusion, hence equality, of the two equally large sets of incident supports.

If $x_i T=y_j T$ for operators on a pair of modes, both operators preserve the respective support spaces of each such matrix. By intersection each is diagonal. Equality on the nonzero entries identifies the diagonal values on the corresponding bipartite incidence graph. This graph is connected because each of the three difference sets contains zero and a generator of $\mathbf Z/n$. Thus both operators are the same scalar. The argument holds over every extension and passes through changes of basis.

Now let $g$ be any unitary stabilizer of $B$ and write its maps in split coordinates as $H_a=Sg_aS^{-1}$. By Section 3 the first normalizes the full diagonal algebra, so is monomial. Contractions against the first axes are permuted up to scale. Intersecting supports as above shows that $H_2,H_3$ are monomial as well. Since

$$
 H_a^{[4]}=P^{-2}H_aP^2,\qquad
 H_a^{[2]}=P^{-1}H_a^{-\mathsf T}P,
$$

the underlying permutations commute with the transitive shift by two, so are translations. The pair difference sets have trivial translation stabilizer and hence the translations agree. Remove the simultaneous translation, which has determinant one and itself comes from a binary orthogonal stabilizer.

Write the remaining diagonal entries as $\lambda_i,\mu_i,\nu_i$. The second displayed identity gives $z_{i+1}=z_i^{-2}$ for each of the three sequences. The entries of $T$ require

$$
 \lambda_i\mu_{i+k}\nu_{i+b_k}=1\quad(k=0,1,2).
$$

The first two equations give $\mu_{i+1}/\mu_i=\nu_i/\nu_{i+2}=\nu_i^{-3}$. Thus $\mu_i/\nu_i$ is a cube root of unity, constant by the recurrence. The last equation gives $\nu_{i+m+1}=\nu_i^{-2}=\nu_{i+1}$. All three sequences have period dividing $m$. The product over one period has cube one by multiplying $z_{i+1}=z_i^{-2}$ around that period. There are three periods, so every determinant is one.

Conversely take $z$ of order $2^m+1$ and put $\nu_i=\mu_i=z^{(-2)^i}$, $\lambda_i=\nu_{i+1}$. These periodic sequences satisfy the three equations. The diagonal matrices satisfy the second displayed identity, whence after conjugation by $S^{-1}$ they satisfy $g_a^{[2]}=g_a^{-\mathsf T}$. Applying the relation twice shows that the matrices are defined over $K$, and they are unitary. The first matrix has exactly $m$ distinct eigenvalues, since $(-2)^j-1$ is nonzero of absolute value less than $2^m+1$ for $0<j<m$. The simultaneous shift cycles their eigenspaces transitively. Every invariant first-mode subspace splits over the algebraic closure into its intersections with these eigenspaces, all of equal dimension. Its dimension is a multiple of $m$.

## 5. A twist invisible at two open ends

Put $C=S^{-1}PS$. This is binary and orthogonal. Since $n$ is odd,
$Q=\sum_{j=0}^{n-1}C^j$ is a rank-one Hermitian idempotent. For $a\in K^\times$ set

$$
 U_a=I+(a-1)Q,\qquad B_a=(U_a,I,I)B .
$$

This is a unitary change of determinant $a$ in the first slot. It preserves balance, the field criterion, the pair-adjoint assertion and the invariant-dimension bound. All comparisons from $B_a$ to $\bar B_a$ arise by composing the inverse change, a unitary stabilizer of $B$, and the conjugated change. Hence the determinant triple is always $(\bar a/a,1,1)=(a,1,1)$. A binary presentation exists in every case. At $a=1$ the tensor itself is binary, so the additional implication from a special comparison to a special binary presentation holds throughout.

For a unitary-equivariant output with at most two indices, the independent scalar triples $(s,t,(st)^{-1})$ fix $B$. On a single mode or its dual the scalar character is nontrivial, and among pairs only one mode paired with its own dual has trivial character. This uses the three weights $(1,0),(0,1),(-1,-1)$ modulo three and their negatives. Thus the only possibly nonzero nonscalar outputs are endomorphisms. Conjugate slots can also be read as duals by unitarity.

Every such endomorphism at $B$ commutes with $C$ by simultaneous shift invariance. In the first mode it therefore commutes with $Q$ and with $U_a$. The other two modes are unchanged by the twist. Equivariance proves equality of all these numerical outputs at every $B_a$. In contrast the fourth-minor construction transports an entire algebra and the resulting field test recovers the exact determinant. This separation does not cover arbitrary outputs with more indices or imply a selector for unrestricted cubes.
