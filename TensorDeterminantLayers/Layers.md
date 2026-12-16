# Computing determinants from the first radical layer

Fix a finite field $k=\mathbb F_q$. Consider a concise bilinear map $A:V\times X\to Y$, so both input kernels vanish and the outputs span. Put
$$
 R=\{(a,b):A(av,x)=A(v,bx)\},\qquad
 (a,b)(c,d)=(ac,db).
$$
This is an associative algebra acting on $V$ and on $X^*$, faithfully on each by conciseness. Write $J$ for its radical, $S=R/J$ and form just two modules
$$
 U=V/JV\quad\text{over }S,\qquad
 W=J/J^2\quad\text{over }S\otimes_k S^{\rm op}.
$$
For either module decompose its acting algebra as a product of matrix rings $M_t(E)$ over finite fields. For each factor let $m$ be the multiplicity of its simple column module, equivalently the dimension over $E$ of the image of its first diagonal matrix unit.

**Theorem.** Let $w$ be the maximum of $m[E:k]$ over just the factors with $m\ge2$, taking zero for an empty maximum. With an ordinary TI oracle one can compute all simultaneous comparison determinants in deterministic time
$$
 q^{O(w)}\operatorname{poly}(N)
$$
for dense input length $N$. In particular $w=O(\log N)$ suffices. The matrix sizes, the field degrees on multiplicity-one factors, and the dimensions of all higher radical layers are unrestricted. Either input slot may be used as $V$, and the three slots can be permuted by dualizing appropriately. On exchanging an argument with an output use the associated trilinear form and invert the determinant coordinates for dual actions.

The proof uses the basic label algebra result stated in [Assembly](Assembly.md), and yields determinant sets without requiring witnesses. Its important feature is that even unknown scalars on many large extension fields propagate through all higher layers. They need never be enumerated.

## 1. The algebra is visible to the oracle

Test ordinary feasibility first. Every comparison $(f,g,h)$ to $B$ induces the isomorphism
$$
 (a,b)\longmapsto(faf^{-1},gbg^{-1})
$$
of the corresponding pair algebras. Attach the two evaluation maps on $V,X$ with this algebra as another space. They force exactly that action. Include the characteristic subspaces $J,J^2,JV$ and projections giving $S,U,W$. The analogous constructions at the target are transported by every comparison. Thus any map, vector or subspace pins on these spaces can be used in ordinary TI by [the packing argument](Translations.md). Decompose finite algebras using their faithful regular representations and [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495). On a matrix factor all module calculations reduce to the first diagonal image and the other matrix units. A tensor product of finite separable fields is a product of fields, so the two indicated module algebras are semisimple.

For a unit $(a,b)$ the comparison $(a,b^{-1},1)$ realizes inner conjugation on $R$. Its possible simultaneous determinants form a computable subgroup $D$. For each $M_t(E)$ of $S$ let $r,s$ be its column multiplicities on $V,X^*$ summed over the successive radical layers. Include the generators
$$
 (z^r,z^{-s},1),\qquad z\in k^\times.
$$
Indeed $(b^{-1})^{-\mathsf T}=b^{\mathsf T}$ acts on the dual, so the second exponent **on $X$** is $-s$. This follows since the determinant on one column module is the norm of the field determinant, every norm occurs, and units lift through nilpotent ideals.

## 2. Recording a comparison

Record the isomorphism of centers of $S$ one field factor at a time by pins on its basis. There are polynomially many choices per step, including the target index and one of the field identifications as in [Assembly](Assembly.md). Discard incompatible matrix sizes. For a completed center map choose the matrix algebra map $\phi$ applying those identifications entrywise in fixed matrix units.

Every feasible center map admits a comparison inducing exactly $\phi$ on $S$, at the cost of a determinant in $D$. Indeed over each center two such algebra maps differ by inner conjugation. For images $F_{ij}$ of the matrix units, the vectors $F_{i1}u$ from a nonzero vector in the image of $F_{11}$ give a conjugating basis. Lift the correcting unit to $R$ on the source. Consequently one may impose the entire $\phi$ by pins. For the identity center choice take $\phi=1$.

Now both module maps intertwine fixed identifications of their acting algebras. For $W$ the identification is induced by $\phi$ on both tensor factors. This specifies the correspondence even for the several field factors in a tensor product of centers. Choose transported matrix units and identify the fields by these maps. In a component the remaining freedom is an invertible $m$ by $m$ matrix over $E$ on the first diagonal image, acting identically on every copy of that image indexed by the matrix units. If $m\ge2$, prescribe one basis vector image at a time there by TI, with at most $q^w$ options. If $m=1$, prescribe nothing.

For each feasible full record we therefore have on $U,W$ explicit spaces of allowed linear maps
$$
 P_U C_U,\qquad P_W C_W,
$$
where each $P$ is invertible and each $C$ is a commutative unital algebra. Use the known maps on the prescribed components and arbitrary fixed module identifications on the remaining ones. Allow the algebra of independent field scalars on the latter and just base scalars on each prescribed component. This deliberately enlarges the record. All comparisons in it remain covered.

## 3. Propagation without tensor powers of growing length

Set $U_i=J^iV/J^{i+1}V$, so $U_0=U$. At each step multiplication supplies a surjection
$$
 \pi: W\otimes_k U_i\longrightarrow U_{i+1}
$$
and a target version $\pi'$. They are well defined by the radical powers. Suppose $P_i C_i$ already covers the possible maps of the $i$th layer. On the tensor product use $P=P_W\otimes P_i$ and the commutative algebra $C=C_W\otimes C_i$ in its natural representation. Compute by linear equations
$$
 C_0'=\{c\in C:c\ker\pi\subseteq\ker\pi\},\qquad
 M=\{z\in PC:z\ker\pi\subseteq\ker\pi'\}.
$$
Feasibility gives an unknown invertible $z_0$ in $M$ carrying kernel onto kernel. Then $M=z_0 C_0'$ since the inverse of an invertible element of a finite-dimensional unital matrix algebra belongs to that algebra. One can find such an invertible element by the following procedure.

Modulo the product of $M$ by the radical of $C_0'$ the right module is regular over a product of fields. In each field component choose any nonzero vector and lift their sum to $z\in M$. It generates by radical nilpotence, so $z=z_0 c$ with $c$ a unit. Descend $z$ to the quotients for $P_{i+1}$ and take the induced image of $C_0'$ there for $C_{i+1}$. This retains all possible next-layer maps and preserves commutativity. Each step uses spaces of dimension at most polynomial in the original dimensions, regardless of the number of layers.

In adapted splittings of $V$ take the block diagonal $P_*$ of these layer identifications. Use the algebra of block triangular maps preserving the radical filtration with independent indicated $C_i$ on the diagonal and arbitrary allowed strict blocks. Its semisimple quotient is commutative since the strict blocks form a nilpotent ideal. The basic label theorem on the original pencils and this translate computes a set of genuine triples containing every triple of the record. Extra triples are harmless because the original tensor equation is always required.

## 4. How many records are needed

Complete one cross record greedily by feasibility. For the source self-comparisons use each position of the center list in turn, holding earlier entries at identity. For every feasible next value complete once, normalizing on $S$ after completing the center. The actual normalized comparisons still represent every required coset since their center maps are unchanged. Inside the subgroup fixing the center, the determinants are generated by $D$ and the determinants of the subgroup fixing $S$ pointwise, by inner correction. For the latter subgroup apply the same identity-prefix procedure to the module vector images. Include the full identity record.

At either kind of position, two comparisons agreeing on the next value and fixing the preceding entries differ by an element of the next stabilizer. The determinant subgroup generated by $D$ and the returned self sets thus contains the whole self image by backwards induction, and all its elements are genuine. Translate by any returned cross triple. This costs only polynomially many positions with at most $q^{O(w)}\operatorname{poly}(N)$ options and completion cost per position, proving the theorem.

## 5. A consequence for multiplication tensors

For multiplication in any finite-dimensional associative unital algebra $T$, substitution of the two identities shows that the pair algebra consists of right and left multiplication by the same element, hence is $T^{\rm op}$. The first module is regular over the semisimple quotient. In particular for **any split basic algebra** with quotient $k^r$ one gets a polynomial reduction whenever every corner of the radical modulo its square has logarithmic dimension. This permits arbitrary relations and arbitrarily many corners. For a local commutative algebra with residue field $k$ only the dimension of the radical modulo its square matters. Detection of the bound uses the raw tensor in independent bases. No identity elements or presentation of the algebra are needed.

The bound can still be large. When the pair algebra is just $k$ and $\dim V\ge2$, the first module alone contributes $\dim V$.

## 6. Removing the matrix size from the regular case

For multiplication tensors the bound can be improved to count **only $W$**, even if $T$ has arbitrary matrix factors modulo its radical. Here are details including how to handle hidden bases.

Recover multiplication coordinates from the pair algebra. In the model $V$ is left regular over $R=T^{\rm op}$ and $X$ is right regular. Find cyclic vectors $v,x$ by the regular-module procedure. Modulo the radical, in each factor $M_t(E)$ choose an $E$-basis $u_i$ of the first diagonal image of the left module. Then $\sum_i e_{i1}u_i$ generates that component, by applying matrix units. Sum across components and lift, using nilpotence. For the right module use the opposite formula. Verify both cyclic maps are isomorphisms. In these coordinates,
$$
 A(rv,xs)=A(v,x(sr))
$$
where the right action on $X$ uses the second coordinate in $R$. The map $z\mapsto A(v,xz)$ is invertible in the model since the cyclic vectors are units. Check it directly. This identifies the tensor with ordinary multiplication on $R^{\rm op}$. Passing to the opposite algebra exchanges the two bimodule actions and preserves the multiplicities and center degrees. Apply the same construction at the other end and carry all frame determinants.

For multiplication, any comparison has the form
$$
 f(z)=a\sigma(z),\qquad g(z)=\sigma(z)b,\qquad h(z)=a\sigma(z)b
$$
for units $a,b$ and an algebra isomorphism $\sigma$. Indeed set $a=f(1),b=g(1)$ and substitute the identities into the comparison equation. The two multiplications are bijective, hence these are units, and cancelling gives multiplicativity of $\sigma$. Include the determinants from both unit actions, using column multiplicities for left multiplication and the analogous right-module calculation for right multiplication. These contributions are independent. It remains to cover the common algebra isomorphisms. Pin the identities on the two input spaces to restrict to them in the feasibility queries.

Use the center and matrix normalization of Section 2 directly on this algebra. Inner conjugations act simultaneously in the three modes and their determinants are already included by the two unit actions. Once the quotient identification is fixed, the entire map on the head of the first mode is known. Only the bimodule $J/J^2$ needs image choices. Propagate to the remaining layers as in Section 3. The determinant calculation on the enlarged spaces may again forget all pins, including the identity pins. Any extra answers are still genuine multiplication comparisons. The induction of Section 4 applies to the pinned algebra isomorphisms with the unit contributions included. This proves the stronger bound.
