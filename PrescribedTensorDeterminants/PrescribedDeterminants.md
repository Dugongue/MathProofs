# Prescribed tensor determinants over growing finite fields

Let $k=\mathbf F_q$ be explicitly presented, with characteristic $p$. An ordinary tensor isomorphism oracle answers whether two trilinear forms are isomorphic by independent changes of basis. It returns one bit. We seek a transporter
$$
 T(x_1,x_2,x_3)=S(g_1x_1,g_2x_2,g_3x_3)
$$
whose determinant triple equals a prescribed $\delta\in D=(k^\times)^3$, and ask only for existence.

**Theorem.** On concise trilinear forms there is a Las Vegas Turing reduction to ordinary tensor isomorphism over the same field, with expected work and query length polynomial in $L+2^w$. Here $L$ is the dense input bit length, including the field data, and $w$ is the largest relevant multiplicity in the joint radical layers defined below. Deterministically the bound is polynomial in $L+2^w+p$. Thus arbitrary field sizes are allowed at logarithmic relevant multiplicity, with deterministic polynomial time when the characteristic is polynomially bounded.

The key distinction for growing fields is that neither the determinant classes of individual transporters nor generators of their determinant subgroups need to be recovered. We test relations among hidden classes by putting independent tensor comparisons into one ordinary isomorphism query. This avoids enumerating $k^\times$, factoring $q-1$ or computing discrete logarithms.

The reduction addresses a class of [Chen, Grochow, Qiao, Tang and Zhang's Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). Section 7 gives a second parameter from derivations that can help even with scalar pair adjoints. Section 8 removes the concision restriction. The unrestricted polynomial-time question remains open.

## 1. A lemma on hidden determinant classes

Suppose ordinary transporters from $T$ to $S$ exist. The automorphisms of $T$ act on $N$ labels with image $P\le\mathfrak S_N$, and each transporter induces a bijection to the corresponding target labels, compatibly with composition. Put
$$
 B=\det(\ker(\operatorname{Aut}(T)\to P))\le D .
$$
Two transporters inducing the same bijection have determinants in the same class modulo $B$, and every triple in that class is realized. The latter follows by precomposing with elements of the kernel.

Take one attained transporter bijection $\pi_0$ and generators $\pi_1,\ldots,\pi_t$ of $P$. In $D/B$ let $d_0$ be the determinant class above $\pi_0$ divided by $\delta$, and let $d_j$ be the determinant class of a lift of $\pi_j$ for $j>0$. Existence of the prescribed transporter is equivalent to
$$
 d_0\in\langle d_1,\ldots,d_t\rangle.
$$

**Lemma.** If relations $\prod_{j=0}^t d_j^{a_j}=1$ can be tested for binary nonnegative exponents, membership takes polynomially many tests in $N+t$, with polynomial exponent bit lengths.

**Proof.** Take $M=\operatorname{lcm}(1,\ldots,N)$, using $M=1$ for no labels. The map from $P$ to $D/B$ given by lifting is a homomorphism, so $d_j^M=1$ for $j>0$. First test $d_0^M=1$, rejecting on failure. For each maximal prime power $\ell^a\mid M$ raise every class to $M/\ell^a$, which kills all other parts and acts invertibly on the $\ell$-part. The resulting powered classes have exponent dividing $\ell^a\le N$. Membership holds exactly when it holds after each powering, by primary decomposition.

Every subgroup of $D/B$ has primary rank at most three, by the structure theorem for finite abelian groups. A generating list of a finite abelian $\ell$-group of rank at most three contains a generating sublist of length at most three, by choosing a basis modulo $\ell$ and lifting. Try all such sublists of the powered automorphism classes and all exponents from $0$ through $\ell^a-1$. Equality to the powered $d_0$ is a single relation test, with negative exponents interpreted modulo $M$. Computing $M$ and its prime powers uses only primes up to $N$. $\square$

The relation test below includes a separate free kernel comparison, even when the exponents have a common divisor. Raising possible lifts to powers without this extra comparison could discard required kernel corrections.

## 2. Ordinary decision queries for systems

We use systems of named vector spaces with a common invertible map on each, and specified tensors of order at most three on those spaces and their duals. In particular one may specify linear maps, bilinear maps and vectors. Even a growing list can be compared in one polynomial-size ordinary query.

For a brief proof, form a direct sum $U$ of the original spaces and a separate copy of the underlying space for every occurrence in every tensor. Let $b$ be the number of summands. Include the coordinate algebra $k^b$ with its multiplication and the shift sending each coordinate idempotent to the next and the last to zero. The only algebra automorphism commuting with that shift is the identity. Include its block projection action on $U$, forcing all summands to be preserved. One endomorphism of $U$ with identity blocks from each original summand to all its occurrence copies forces the same map on all those copies. Now sum the specified tensors on their occurrence spaces separately for each order and pattern of duals. Different summands have distinct ordered supports, so equality is componentwise. Scalar tensors can be checked directly. This gives a constant number of tensors of order at most three. Apply [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14). If cubical queries are required, pad all three dimensions with zeros. An isomorphism preserves the flattening kernels and induces an isomorphism of quotient forms, which lifts to the original spaces by choosing complements and any matching of the equally sized original kernels.

## 3. Adjoint corrections and the parameter

We assume all three flattenings injective, which is the definition of concise here. Check ordinary equivalence first. Empty dimensions of a concise form force all dimensions to be zero, where only the identity determinant triple occurs.

For a pair $i<j$ form the algebra $A_{ij}$ of pairs $(u,v)$ satisfying
$$
 T(\ldots,u x_i,\ldots,x_j,\ldots)
 =T(\ldots,x_i,\ldots,v x_j,\ldots).
$$
The product is ordinary in the first coordinate and opposite in the second. Both actions are faithful by concision. Two incident algebras commute on the common space, because their operations can be moved to separate other slots in either order.

A unit acts by $u,v^{-1}$ in the corresponding positions, an automorphism inducing its inner automorphism on that pair algebra and identity on the others. Write $D_0$ for the determinant image generated by all such units. Write $J_{ij}$ for the Jacobson radical. For each factor $\operatorname{Mat}_d(E)$ of $A_{ij}/J_{ij}$, count the multiplicities $a_i,a_j$ of its natural simple module on the two spaces, taking the opposite action at the second end. Its contribution to $D_0$ is one column of powers
$$
 (x^{a_i},x^{-a_j}) \quad\text{in slots }i,j,\qquad x\in k^\times .
$$
Indeed, on successive radical layers each simple contributes the norm to $k$ of the determinant over $E$ or its inverse. The finite-field norm is onto, and units lift modulo nilpotent ideals. Columns vary independently. The calculation uses multiplicities and integer exponents only.

For each mode $i$, tensor its two incident algebras over $k$, taking opposites as necessary for left actions. Denote the resulting algebra by $A$, its factors by $A',A''$, and put
$$
 R=J(A')\otimes A''+A'\otimes J(A''),\qquad Q=A/R .
$$
The actions commute, so the mode space $V_i$ is an $A$-module. The ideal $R$ is nilpotent by expanding products. The quotient $Q$ is semisimple since tensor products of finite separable fields are products of fields. Consider each layer $R^t V_i/R^{t+1}V_i$ and each factor $\operatorname{Mat}_d(E)$ of $Q$. Write $m$ for its multiplicity there. Its contribution is **relevant** if $m>0$ and the triples with $x^d$ in slot $i$ and ones elsewhere, for $x\in k^\times$, are not all in $D_0$. Take $w$ to be the largest relevant $m$ across the two inputs, or zero if there is none.

To test relevance, identify $k^\times$ abstractly with $\mathbf Z/(q-1)$. The exponent column $d e_i$ must lie in the integer lattice generated by the adjoint columns and $(q-1)\mathbf Z^3$ for the contribution to be irrelevant. Integer normal form suffices. No actual generator of $k^\times$ is needed.

All algebra tables have polynomial dimension. Compute radicals and explicit semisimple matrix coordinates by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), using the regular representation for table algebras. This is Las Vegas in polynomial time in dimension and $\log q$, or deterministic with polynomial dependence also on $p$. For two centers $E,F$ of equal degree, decomposing $E\otimes_k F$ gives an explicit isomorphism by projecting both to any simple factor. Indeed the tensor product splits as a product of copies of $E$, by separability and uniqueness of finite fields. All field isomorphisms are then obtained by Frobenius. Radical powers, quotient bases, and images of matrix idempotents use ordinary linear algebra.

## 4. Recovering the discrete action

For each pair quotient and each simple factor with center of degree $f$, take as labels all $f$ embeddings of a common degree-$f$ field into that center, remembering the primitive central idempotent. All transporters act on labels, and the whole label bijection determines the action on the centers. The number $N$ of labels is polynomial in $L$. Pair units act trivially on them, so $D_0\le B$ in the notation of Section 1.

To test extension of any partial label bijection, include the tensor, pair algebra multiplications, both actions at the endpoints, and the maps to their semisimple quotients in a system. The induced maps on the algebras are forced by faithfulness. For each specified label, mark the images of a basis of its common field in the quotient, paired with the corresponding target vectors. The system has an isomorphism exactly when the partial matching extends.

Extend an empty matching one label at a time to get $\pi_0$. With both inputs equal to $T$, repeat while fixing an initial segment of the labels and trying every possible image of the next one. Complete one bijection for each attainable such image. The resulting permutations generate $P$, since any action can be made to fix successively more labels by canceling the corresponding representative. This needs polynomially many queries and yields no matrices of transporters.

## 5. Determinant lines for a prescribed bijection

Fix one attained bijection. Choose the quotient-algebra map on every matched pair factor to carry each matrix unit to the corresponding one and to induce the prescribed center map. This is legitimate because the matrix sizes agree. Any realizing transporter can be normalized to these maps by precomposing with pair units. Indeed two maps with the same center action differ by an inner automorphism of each matrix algebra, by uniqueness of its natural simple module. Such corrections lift independently. Impose the chosen maps by marking basis vectors in every pair quotient. The determinant cost of normalization lies in $D_0$.

On each mode this fixes the induced map on $Q$. Choose matrix coordinates for the source factors and transport those coordinates to the target along that known map. All module maps on a matched layer component now have the form
$$
 I_d\otimes h,\qquad h\in\mathrm{GL}_m(E),
$$
by commutation with the matrix units. To make $h$ available to the system, include the filtration subspaces with their injections, the layer quotients with their projections and the images of the first matrix idempotents with their injections. The maps on these images are exactly the $h$. All newly included spaces are forced, and each normalized transporter extends. Specifically the $d$ images of diagonal matrix units are identified via off-diagonal units, so $h$ acts in the same coordinates on each. The determinant on the layer component over $k$ is
$$
 \operatorname{Norm}_{E/k}(\det_E h)^d .
$$

There is also a known basis correction in each mode. Choose bases on all the layers in the matched order and lift them to bases of the original spaces adapted to the filtration. If the column matrices are $C_T,C_S$ in the original coordinates, multiply the layer determinants by $\det(C_S)/\det(C_T)$, since the matrix in the adapted bases is block triangular. This includes all permutations and changes of field coordinates.

Omit irrelevant layer factors. Their contributions belong to $D_0$. For every relevant $h$, include the exterior powers of its $E$-space through degree $m$, with successive wedge multiplications. The images of the multiplications span the next grade, forcing the top map to be the scalar $\det_E h$ in the two chosen volume bases. For $m=1$ the first space itself suffices. These operations require total $k$-dimension at most $[E:k]2^m$ per occurrence.

Here and below a scalar line over $E$ is a copy of $E$ with all basis multiplication operators specified as matching endomorphisms. Its isomorphism is multiplication by an unknown nonzero scalar. Ordinary multiplication between two input lines and an output line forces the output scalar to be the product. Repeated squaring realizes powers with only logarithmically many maps. In particular the exponent $(q^{[E:k]}-1)/(q-1)$ gives the norm. Tie its value to a $k$-line by the inclusion of $k$ in $E$. A known nonzero scalar $c$ is imposed on a line by marking $1$ on the source and $c$ on the target. All the operations are tensors over $k$ of order at most three.

We therefore obtain three $k$-lines encoding the determinant triple of a normalized transporter modulo $D_0$, with known basis corrections included. More precisely, for each realized system isomorphism the scalar triple differs from the actual determinant by an element of $D_0$. Every normalized transporter extends to the system. It is unnecessary to enumerate any possible values of these lines.

## 6. One ordinary query per hidden relation

For a relation in Section 1 use one independent comparison for each $d_j$ with nonzero exponent. The base comparison is from $T$ to $S$ above $\pi_0$, including the correction by $\delta^{-1}$. Each generator comparison is from $T$ to itself above its specified label permutation. Add another independent comparison from $T$ to itself above the identity label permutation, with exponent one.

Multiply the resulting triples on scalar lines, raising each to its assigned exponent. Finally include an arbitrary element of $D_0$ by supplying a free $k$-line variable for each column of powers from Section 3 and applying those powers. Negative powers on $k^\times$ can be reduced modulo $q-1$. Force the product triple to equal one by marking its output lines.

If the comparison succeeds, reduction modulo $B$ proves the desired relation. Conversely suppose the relation holds. Choose any normalized lifts of the requested bijections. Their powered product with the target correction has determinant triple in $B$. The extra identity-label comparison can supply its inverse modulo $D_0$, by the definition of $B$ and normalization. All omitted layer contributions are also in $D_0$. The free columns therefore remove the remaining discrepancy exactly. This proves equivalence in both directions.

The systems and their compilation have size polynomial in $L+2^w$ since all exponents have polynomial bit length. Section 1 uses polynomially many such tests, proving the theorem. The only randomized preprocessing is the finite-algebra decomposition in Section 3. When the pair adjoints are all scalar, the multiplicity for a full mode is its original dimension whenever the mode is relevant. The exponential term can thus persist on general inputs.

## 7. A second parameter from derivations

The hidden-class lemma also works without normalizing by pair units. This gives a second polynomial-time class, including inputs on which all three pair adjoints are scalar. We state the extension independently of the adjoint parameter.

Compute the derivations of a form $T$ by the linear equations

$$
 T(X_1x,y,z)+T(x,X_2y,z)+T(x,y,X_3z)=0
$$

for all basis triples. On mode $i$ let $C_i$ be the unital associative algebra generated by the projected $X_i$. Repeated linear spans and products compute it in polynomial time. Every transporter conjugates the three projected spaces, hence their generated algebras. In fact the argument below works for any three polynomial-time computable unital subalgebras of the mode endomorphisms that all transporters conjugate to their counterparts.

For each $C_i$ filter $V_i$ by the powers of its radical. For each factor $\operatorname{Mat}_a(E)$ of the semisimple quotient write $b_t$ for its multiplicity on layer $t$, including zero where absent, and put $b=\sum_t b_t$. Define $u$ as the maximum of the following numbers over all factors, modes and inputs, starting at zero.

* Include $a$ when $q-1$ does not divide $b$.
* Include all $b_t$ when $q-1$ does not divide $a$.

**Proposition.** The theorem holds with $u$ in place of $w$. Thus for these two choices one can use $\min(u,w)$.

**Proof.** Use Section 4 on the centers of $C_i/J(C_i)$ in place of the pair quotient centers. Include the algebra and its action on $V_i$ in the system, forcing its comparison by conjugation. After the label bijection has been fixed, use common center coordinates and match the matrix factors. Only their center maps are pinned. On equivalent inputs the radical layers and all multiplicities match.

For each simple factor add a copy of its natural module $E^a$ with the matrix action of the quotient. Its comparison must be an $E$-linear map $A$ implementing the induced algebra isomorphism by conjugation. Such a map always exists by the uniqueness of the natural simple module after identifying centers. Use the same $A$ in every layer of that factor. For each positive $b_t$ add a multiplicity space $E^{b_t}$ with all field basis multiplications marked as endomorphisms. Include the bilinear map

$$
 E^a\times E^{b_t}\longrightarrow J(C_i)^t V_i/J(C_i)^{t+1}V_i
$$

obtained from a chosen module identification of $E^a\otimes_E E^{b_t}$ with the corresponding direct summand. As before, the filtration spaces and their arrows are included. This forces the component comparison to be $A\otimes h_t$ with $h_t$ the multiplicity comparison. Conversely any realizing transporter extends. After removing $A$ its component maps commute with every matrix unit and hence have exactly the form $I_a\otimes h_t$.

In the resulting bases the factor contributes

$$
 \operatorname{Norm}_{E/k}(\det_E A)^b
 \prod_t\operatorname{Norm}_{E/k}(\det_E h_t)^a .
$$

Changing the scalar of $A$ changes those of the $h_t$ inversely and cancels from the product. The basis corrections are computed in Section 5. A power divisible by $q-1$ needs no determinant computation, and all other determinants are on spaces of dimension at most $u$ over their center. Apply the determinant lines and the relation tests of Sections 5 and 6 with $D_0$ trivial. The extra identity-label comparison still supplies the full kernel image $B$. This proves the proposition. $\square$

### A family with scalar pair adjoints

Take odd $n\ge5$ and index each basis by $\mathbf Z/n$. Give the form arbitrary nonzero entries on the triples

$$
 (i,i,i),\qquad(i,i+1,i+2)
$$

and zero elsewhere. Any two labels in different modes determine at most one supported triple. Hence the slices in each mode have disjoint nonempty supports, proving concision.

Every derivation is diagonal. Fix an outer position $a\in\{0,2\}$, numbering positions from zero, and different labels $u,v$ in it. The supported constant triple through $u$ and the supported shifted triple through $u$ each give a test by replacing $u$ with $v$. In either resulting derivation equation, the term from mode $a$ is the $(u,v)$ entry times a nonzero coefficient. For cancellation from another mode there must be a supported triple containing $v$ in position $a$ and the unchanged label in some other position $b$. In the constant test this requires $v-u=a-b$. In the shifted test it requires $v-u=b-a$, since the unchanged label is $u+b-a$. The two sets of possible differences are disjoint for these outer positions when $n\ge5$. Thus one test forces the entry to vanish. With both outside operators diagonal, testing a supported triple modified only in the middle forces every middle off-diagonal entry to vanish as well.

For arbitrary $\lambda_i\in k$, the three diagonal lists
$$
 (\lambda_{i+1})_i,\qquad (-\lambda_i-\lambda_{i+1})_i,\qquad (\lambda_i)_i
$$
give a derivation. Each projected list family separates all coordinate positions. It therefore generates the full diagonal algebra, since for any chosen position one can multiply affine-linear factors taking value one there and vanishing at each other position in turn. Thus $u=1$ for $q>2$.

Each pair adjoint supplies a derivation by negating its second operator and setting the third to zero, so its operators are diagonal. Their entries agree along the supported pairs, which form a connected bipartite graph for each choice of modes. Indeed the steps are one or two modulo the odd integer $n$. Hence each pair algebra consists of scalars. Its unit determinants have product one, making every single-mode first power relevant for $q>2$. Therefore $w=n$ despite $u=1$. Both conclusions persist after arbitrary independent changes of basis.

## 8. Allowing nonzero flattening kernels

The procedure extends to arbitrary inputs with the parameters measured on the concise quotients. Check corresponding dimensions and flattening ranks and reject any mismatch. In each mode choose bases for the quotients by the flattening kernels, lift those bases, and append bases for the kernels. A transporter in these coordinates has block form
$$
 \begin{pmatrix} g_i&0\\ *&r_i\end{pmatrix},
$$
where the $g_i$ give a transporter on the quotient forms. Every such quotient transporter extends with arbitrary invertible $r_i$ and arbitrary lower-left blocks since the forms ignore their kernels. If $P_i,Q_i$ have the adapted source and target bases as columns, the prescribed determinant in these coordinates is $\delta_i\det(P_i)/\det(Q_i)$.

Whenever a kernel has positive dimension, $\det r_i$ is arbitrary. In the relation tests one can therefore adjoin a free scalar in that coordinate, equivalently passing to the quotient by that factor of $D$. The primary rank bound can only decrease. Previously irrelevant contributions remain irrelevant. For zero quotient forms one only needs to test that each prescribed determinant on a zero-dimensional original space equals one. All additional computations take polynomial time.

In particular these upper bounds cover nonconcise inputs. They can still be exponential in a mode dimension, for example when both intrinsic algebra constructions yield only scalar operators on a large concise mode.
