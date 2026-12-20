# Determinant decisions by subspace descent over $\mathbb F_3$

**Theorem.** Let $T,T'$ be dense three-tensors of the same positive format over $k=\mathbb F_3$, with middle spaces $V,V'$. Each middle space carries an unordered set of $m$ distinct subspaces, given by bases. Write $N$ for the total input length. Form the algebra
$$
E=\{x\in\operatorname{End}(V): xU\subseteq U\text{ for every source subspace }U\}.
$$
Let $b$ be the largest dimension over $k$ of a simple $E$-module. Ordinary **unmarked GL three-tensor decision** queries suffice to compute the entire set of attainable determinant triples of tensor isomorphisms carrying the first set onto the second. The deterministic running time, counting the size of the queries, is $3^{O(b)}N^{O(1)}$. Only the source has a width parameter. The decision for special linear isomorphism tests membership of $(1,1,1)$.

Consequently the reduction is polynomial for $b=O(\log N)$. For unmarked inputs the same conclusion holds when a polynomial-time rule produces polynomial-size arrangements of this width carried onto each other by every tensor isomorphism. No rule for all tensors is asserted. The empty arrangement gives $b=\dim V$, hence an unconditional polynomial reduction whenever one mode has logarithmic dimension. This is a mathematical proof without formal verification.

## Making constrained decisions

We use the fixed-signature reduction of Futorny, Grochow and Sergeichuk as stated in [Grochow and Qiao, Theorem 10.3](https://arxiv.org/pdf/1907.00309#page=49). A fixed system of vector spaces, linear and bilinear maps and tensors of order at most three compiles to ordinary three-tensor isomorphism in polynomial time. Dual actions can be implemented with perfect pairings. A scalar line with its field multiplication is rigid. An inclusion from an auxiliary space specifies a subspace, since the auxiliary basis change is free.

Here are explicit packing details to keep the signature fixed. A label space $k^m$ with coordinatewise multiplication has precisely the coordinate permutations as automorphisms, by the primitive idempotents. Mark
$$
\bigoplus_i e_i\otimes U_i\subset k^m\otimes V.
$$
The tensor product space is tied to its factors by the canonical bilinear map. This enforces precisely an unordered match. To fix a prefix of labels in a chosen order, include a vector naming the first and an operator sending each prefix vector to the next, killing the last and everything outside. Reorder the target accordingly. Omit empty components.

We also need simultaneous constraints $H W_i=W'_i$ and $H v_i\equiv v'_i\pmod{W'_i}$ on the middle map $H$. Use a second label space with its entire basis fixed by the same chain construction. In its tensor product with $V$ mark $D=\bigoplus_i e_i\otimes W_i$. Include the quotient map to a fresh space with kernel $D$ and mark the class of $\sum_i e_i\otimes v_i$ there. The induced quotient map exists uniquely when $D$ is carried correctly, so the constraints are exact. Take zero vectors for subspace-only constraints. All sizes are polynomial. These queries return a single bit.

## Finding one middle map

First match the subspaces one by one, retaining a choice only on a positive completion query. For a completed ordering find **any** linear isomorphism $L$ of the two ordered arrangements, ignoring the tensors. This is constructive module isomorphism for the star quiver with arrows the subspace inclusions. Use the deterministic polynomial algorithm of [Brooksbank and Luks, Testing isomorphism of modules](https://citeseerx.ist.psu.edu/document?doi=c2002ca40d487b7c4f73b14bee95eb06736531ba&repid=rep1&type=pdf). Concretely the vertex projections and arrow matrices on the direct sum specify the module. Every feasible middle map is in $LE^\times$.

Compute an $E$-composition series $0=V_0<\cdots<V_t=V$ as justified below. All feasible maps send $V_i$ to $LV_i$. Choose an adapted basis. For each basis vector in layer $i$, try all at most $3^b$ images modulo $LV_{i-1}$ inside $LV_i$, retaining a positive completion. Next refine its image modulo $LV_{i-2}$ and so on down to zero, always trying at most $3^b$ refinements. The simultaneous constraints above implement every step. This determines a feasible $H$.

After applying $H$ to the source, let $X_j,Y_j$ be corresponding matrix slices. The other maps are $P,R^{-t}$ where $PX_j=Y_jR$. This is again constructive module isomorphism, now for parallel arrows. Thus every positive prefix used here admits an actual lift. The oracle never has to supply a witness.

## Accounting for all signs

On the source alone take the automorphism group preserving the unordered arrangement. Form a chain by fixing successive labels, then successive basis images modulo the indicated layers in exactly the preceding order, with $L=I$. After the label stage the group preserves the series, so each new condition is a point stabilizer in a genuine action. For every possible next image with a positive answer recover one full lift by the preceding completion procedure, keeping the prefix fixed. These are coset representatives. The chain has polynomial length, with at most $m+3^b$ choices per step. Repeating completion for each representative still costs $3^{O(b)}N^{O(1)}$.

The terminal subgroup fixes the middle space pointwise. Its elements correspond to the units of
$$
B=\{(P,R):PX_j=X_jR\ \forall j\}
$$
using the original source slices. Write $B/J(B)=\prod_i M_{s_i}(k_i)$ and $e_i=[k_i:k]$. For the two natural modules, let $a_i,c_i$ be the multiplicities of the simple module of factor $i$. The terminal determinant image is generated by
$$
((-1)^{a_i},1,(-1)^{c_i})\qquad\text{for all }i.
$$
Indeed determinants multiply down composition series. On each simple quotient the determinant is the field norm of the matrix determinant. Norms onto $k^\times$ are surjective, inversion on that group is trivial, and every unit modulo the nilpotent radical lifts to a unit. No explicit matrix splitting of these possibly large factors is required.

Take the subgroup generated by these triples and the signs of all chain representatives. Induction up the chain proves equality with the full automorphism image. Translate by the signs of one transporter, or return the empty set if the initial query failed.

## Deterministic algebra computations

For clarity, the following details give the required bounds without a randomized splitting assumption. All algebras here are unital with explicit bases.

For either algebra $A$, use its faithful regular module. In a composition series let $m_i$ be the multiplicities of its distinct simples. All are positive. Start with $I=A$. At round $h=0,1,\ldots$ the ideal $I$ is the preimage of the factors with $3^h\mid m_i$, meaning that the other coordinates vanish. For $x\in I$ extract the coefficient of $z^{3^h}$ in $\det(1+z x)$ on the regular module. It equals
$$
\sum_{3^h\mid m_i}(m_i/3^h)\operatorname{Tr}_{k_i/k}(\operatorname{tr}(x_i)).
$$
This follows by multiplying along the series and applying Frobenius to the repeated factors. Evaluate this functional on products of basis elements of $I$ and take the left kernel of the resulting bilinear form inside $I$. Nondegeneracy of matrix trace paired with finite-field trace gives exactly the next ideal. Once $3^h>\dim A$ the ideal is the radical.

In the center of the quotient solve $x^3=x$ by linear algebra. This gives one copy of $k$ per simple factor. Split by simultaneous eigenspaces of multiplication by its basis elements, obtaining all simple ideals and their identities. Their center dimensions give $e_i$ and their dimensions are $e_i s_i^2$. For either natural $B$-module $M$, sum the dimensions of the images of the corresponding central idempotent on $J^j M/J^{j+1}M$ and divide by $e_i s_i$. This computes the multiplicities used above in polynomial time.

For $E$ one also needs a series. Work on the radical layers, split by the central idempotents. In each simple algebra $C\simeq M_s(F)$ of center $F$ find a primitive idempotent $p$ as follows. Only the abstract matrix description is needed. If $s=1$ take the identity. Otherwise choose a noncentral element $x$ by linear algebra. Factor its minimal polynomial over $F$ (even enumeration of monic polynomials up to degree $s$ costs $|F|^{O(s)}$). If reducible, a proper nonconstant factor evaluated at $x$ is nonzero singular. If irreducible of degree $d$, the centralizer is $M_{s/d}(F[x])$ by viewing the underlying space over $F[x]$. When $d<s$, a recursively obtained primitive idempotent there is nonzero singular in $C$.

When $d=s$, put $K=F[x]$. Solve $yx=x^{|F|}y$ for a nonzero $y$. In the abstract model on $K$ these solutions are multiplication by a scalar followed by Frobenius, hence $y^s$ is a nonzero scalar in $F$. Enumerate $u\in K$ with norm $(y^s)^{-1}$. Then $uy$ has a nonzero fixed vector since every norm-one scalar is a $(|F|-1)$st power in $K^\times$. It is not the identity because $d>1$. Thus $uy-1$ is nonzero singular.

From any such singular element $z$ solve $zwz=z$ and take the idempotent $zw$. Recurse in the corner of whichever of this idempotent and its complement has smaller rank, comparing corner dimensions. A primitive idempotent there stays primitive in $C$. At each branching the two recursive matrix sizes are at most half the parent size and the product of size and center degree over $k$ never increases. This gives $3^{O(b)}N^{O(1)}$ total cost. On any nonzero remaining module for this factor choose a nonzero vector in the image of $p$. Its cyclic span is simple since it is a nonzero quotient of $Cp$. Pass to the quotient and repeat, then pull back the series.

## A family with large subspaces

In $V=k^r\oplus k^r$ take the two coordinate summands and the graphs of the identity and a single nilpotent Jordan block $J_r$, for $r\ge2$. The first three constraints force an endomorphism to be $\operatorname{diag}(X,X)$ and the fourth requires $XJ_r=J_rX$. Thus $E\simeq k[t]/(t^r)$ and $b=1$ although every marked subspace has dimension $r$. The algorithm allows permutations of these four subspaces. This example concerns the enriched problem. Arbitrarily appending these marks to unmarked inputs could discard valid transporters.
