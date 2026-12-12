# Tensor transport over large binary factors

**Research draft.** Let $F=\mathbb F_q$ and let $K_i/F$ be any explicit finite extensions. Consider the product of groups
$$
                  \prod_i \mathrm{GL}_{m_i}(K_i),\qquad m_i\in\{1,2\}.
$$
Use their natural modules viewed over $F$, their duals, direct sums and repeated copies. An input consists of two lists of dense tensors of orders at most three on these spaces. On each leg one specifies the representation, and occurrences of one factor use the same group element. We ask for the existence and number of elements carrying the first list to the second.

**Theorem 1.** Decision and exact counting take Las Vegas expected polynomial time in the input bit length. The number of binary factors, the size of the base field, the individual extension degrees and the degree of a simultaneous splitting field need no separate bounds. In fixed characteristic the algorithm can be deterministic. One may prescribe determinants on the original $F$-spaces or individual $K_i$-modules.

**Corollary.** For an arbitrary nondegenerate bilinear form $B$ over $F$ with semisimple asymmetry $S=B^{-1}B^{\mathsf T}$ and each geometric eigenvalue of multiplicity at most two, isometry transport of tensor lists of orders at most three has the same bounds. This includes several forms on different supporting spaces. It also applies to the full centralizer of such an $S$ without the form constraint.

Indeed an isometry commutes with $S$, as is seen by transposing $g^{\mathsf T}Bg=B$ and comparing. For semisimple $S$, the decomposition into irreducible primary spaces identifies its centralizer group with the displayed product, one extension per irreducible polynomial. The isometry condition is imposed by appending the same form as a covariant bilinear function on both sides. This proves the corollary from Theorem 1.

The corollary addresses [Chen, Grochow, Qiao, Tang and Zhang, Question 1.11](https://arxiv.org/pdf/2306.03135#page=10). The earlier [tensor transport argument, Theorem A](../TensorProofComplexityRestrictionAndIsomorphism/Forms.md) has polynomial dependence on the largest remaining repeated-block general linear group order. Even a single binary factor over a field of degree $d$ can cost exponential time in $d$ there. Here only specified small subgroups and scalar operations enter after resolving a graph of projective matrix equations.

## 1. Block equations and projective markings

For each tensor, distribute over direct sums. Identify the dual of a field module with the $F$-dual by the nondegenerate trace pairing. A tensor product of the at most three occurring fields over $F$ splits as a product of extension fields $M$ via the Chinese remainder theorem, by successively factoring defining polynomials. The degrees of all $M$ are at most the product of the three degrees. A block equation over $M$ now has at most three indices, each of size one or two. Each occurrence comes with its own embedding into $M$, so even repeated occurrences can have different twists.

For dimension two, write the inverse transpose as a fixed conjugate of the natural matrix divided by its determinant, by the alternating matrix identity. Absorb the constant changes into the two tensors. Keep **all** scalar factors, including determinant inverses, in the original transport problem. For the next few steps we extract necessary conditions by ignoring overall scalars in each nonzero block. In dimension one the action contributes just a scalar.

Check zero blocks and flattening ranks for agreement. A size-two index with rank one marks a line in its plane on each side. Its unknown matrix must map the source line to the target line. Remove these simple factors for the projective analysis, retaining the line constraints. The remaining tensor on size-two indices is concise. The possibilities are as follows.

* No indices remain, giving no further projective condition. A single concise index of size two is impossible.
* Two indices remain, giving an invertible matrix block. With source and target matrices $P,Q$ this gives $[X P Y^{\mathsf T}]=[Q]$ for the two embedded matrices. Brackets identify nonzero scalar multiples. Using the alternating matrix identity, write this as
  $$
                     [Y]=[C X D]                                      \tag{1}
  $$
  for explicit invertible $C,D$ over $M$. This is an edge in a graph on the original binary factors. Loops and multiple edges are allowed.
* Three indices remain. On each index the determinant of the contraction pencil is a nonzero binary quadratic. Otherwise the two basis slices would be rank one with a common image or covector line, by considering their sum, contrary to conciseness. Its projective roots over a quadratic extension mark one point or an unordered pair of points of the dual projective line. Pass to their annihilators to mark the natural plane. The source and target markings must correspond. This works also for a repeated root in characteristic two.

A **mark** below means one line or an unordered pair. It need not be rational over the field of the original factor.

## 2. How to use a mark

Suppose a projective matrix over $K$ must send a specified mark over an extension to another. Frobenius conjugates over $K$ carry the same requirement. Reject if their orbit lengths as marks differ. If the mark is invariant, we have either a rational line, two rational lines or a conjugate pair over the quadratic extension. The two sides must have the same type. Choose a rational projectivity identifying the marks. For conjugate lines, a linear map sending a conjugate basis $v,v^{|K|}$ to the corresponding target basis is rational by descent.

If the mark is not invariant, a single line gives a prescribed image also for its next conjugate. Orbit length two gives a rational unordered pair, and we may keep just this necessary condition. For a longer orbit, three distinct lines determine at most one projectivity. For a noninvariant pair take its union with its next conjugate, consisting of three or four points. Enumerate the at most four assignments from the two pair correspondences. Require a consistent bijection and recover the projectivity from three points. Test rationality by normalizing one nonzero matrix entry to one, and check the original mark. An empty list rejects. Otherwise the resulting list is a coset of a subgroup of projective order at most four. If the subgroup is trivial, any rational line and its image may serve as a weaker mark. For a nonidentity subgroup element its eigenlines form a rational mark invariant under the subgroup, since every group of order at most four is abelian. Use that mark and its image. Rationality of the final marks means invariance **as sets**.

Thus we always obtain a necessary rational mark correspondence of one of the three types above. We retain the exact tensor tests, so weakening is harmless. A mark travels across (1). If $X$ sends $U$ to $V$, then $Y$ sends $D^{-1}U$ to $CV$, using the specified embeddings. The reverse direction uses the inverse relation. Apply the preceding rationalization after each step. Along a spanning tree one initial mark therefore suffices for an entire connected component. Each step requires at most a quadratic extension of its edge field to contain the incoming mark. There is no product of extension degrees along a path.

For every such component we now restrict the variables to the resulting cosets, one per vertex. Choosing bases independently on the source and target turns them into the following groups in the original tensor tests.

1. A rational line gives an upper triangular group over $K$.
2. A rational split pair gives the diagonal group with a coordinate interchange.
3. A conjugate pair gives multiplication by the units of the quadratic extension of $K$ and the order-two action of its nonidentity $K$-automorphism. In the conjugate basis the scalars are $z,z^{|K|}$.

The third description follows by using coordinates $(x,x^{|K|})$ on the rational plane. Section 5 treats these groups together with the remaining scalar constraints. We next resolve every component with no initial mark.

## 3. A projective descent step

Let $K\subseteq M$ be finite fields over $F$, let $\tau$ be a power of $q$-Frobenius on $M$, and let $A,B\in\mathrm{GL}_2(M)$. Consider a variable $[X]\in\mathrm{PGL}_2(K)$ subject to
$$
                 [X^\tau]=[A X B].                                    \tag{2}
$$
In polynomial time we either reject, extract a necessary mark on $X$, or give the complete projective solution set as
$$
         [X]=[U Z V],\qquad [Z]\in\mathrm{PGL}_2(K^\tau),
               \qquad U,V\in\mathrm{GL}_2(K),                          \tag{3}
$$
with unique projective parameter. If $K^\tau=K$ in the third case, the original equation is automatic.

First, an equation $[X]=[P X Q]$ says that $X$ conjugates $[Q^{-1}]$ to $[P]$. If exactly one is scalar, reject. If both are nonscalar, their eigenlines give a necessary mark by §2. If both are scalar this equation is void.

Apply the $|K|$-power Frobenius $\rho$ to (2). Comparing with (2) gives $[X]=[A^{-1}A^\rho X B^\rho B^{-1}]$. Unless this rejects or marks, $[A],[B]$ are rational over $K$. Normalize representatives there. Write $s$ for the order of $\tau$ on $K$ and $k=K^\tau$. Iterating (2) gives
$$
 [X]=[P X Q],\qquad
 P=A^{\tau^{s-1}}\cdots A^\tau A,\qquad
 Q=B B^\tau\cdots B^{\tau^{s-1}} .
$$
Again reject or mark unless $P=\alpha I$ and $Q=\beta I$. The scalars lie in $k$ since cyclic shifts conjugate the products.

We give details of effective descent to avoid a discrete logarithm assumption. Rescale $A$ so that $P=I$. We have $N_{K/k}(\det A)=\alpha^2$. In characteristic two the unique square root of $\det A$ has norm $\alpha$. In odd characteristic an element of $K^\times$ is square precisely when its norm is square, by Euler's criterion. Thus $\det A$ has a square root with norm $\pm\alpha$. If necessary multiply that root by an element of norm $-1$ as follows. Take a generator of the 2-part of $K^\times$, by projecting a random unit to that part and testing the order. Its norm generates the 2-part of $k^\times$ by surjectivity and cyclicity. A power raising the latter generator to order two suffices. For deterministic fixed characteristic, start at $-1$ and take successive square roots in $K$ as long as possible to reach a generator of the 2-part. Each step doubles the order. Now divide $A$ by the resulting scalar of norm $\alpha$. The same argument applies to $B^{\mathsf T}$.

With this normalization solve $U^\tau=A U$ and $V^\tau=V B$ by linear algebra over $k$, obtaining invertible matrices. For the first equation the semilinear operator $L(v)=A^{-1}v^\tau$ has $L^s=1$. Its fixed vectors span $K^2$. Indeed for every vector $v$ and every $c\in K$, the sum $\sum_{j=0}^{s-1}L^j(cv)$ is fixed. If a linear functional kills all such sums, independence of the distinct automorphisms $\tau^j$ as functions of $c$ gives that it kills $v$. Equivalently, write them as distinct powers of the size-$k$ Frobenius with exponents less than $s$ and use the polynomial root bound. Choose independent columns, and transpose for $V$. Substituting $X=UZV$ in (2) leaves $[Z^\tau]=[Z]$, equivalent to projective rationality over $k$ by entry normalization. This proves (3).

## 4. Resolving components without marks

Work on a connected component of the edge graph of §1 having no marks. Process its edges, keeping groups of original vertices joined by processed edges. In each such group, retain a single parameter $[X]$ over a field $K$ with known embeddings into the original fields $K_i$. The complete projective choices at its vertices have the form
$$
             [g_i]=[U_i\,\iota_i(X)\, V_i],
             \qquad U_i,V_i\in\mathrm{GL}_2(K_i).                     \tag{4}
$$
Each individual projection is injective on projective parameters. Initially the groups are singletons and all transformations are identity.

After substitution of (4) and stripping the constants, an edge joining distinct groups gives $[Y]=[C X D]$ with $X,Y$ over fields $K,L$ respectively, viewed inside the edge field $M$ by the relevant embeddings. These embeddings need only be used for this one step. Put $\tau(z)=z^{|L|}$ on $M$. The condition that $[C X D]$ be rational over $L$ is exactly
$$
       [X^\tau]=[(C^\tau)^{-1} C X D (D^\tau)^{-1}].
$$
Apply §3. On success without a mark use $[X]=[UZV]$ with $Z$ over $k=K\cap L$. We have
$$
               [Y]=[(CU) Z (VD)] .
$$
Both outside factors are individually projectively rational over $L$. Indeed $U^\tau$ is projectively $(C^\tau)^{-1}CU$ and $V^\tau$ is projectively $VD(D^\tau)^{-1}$. Normalize those outside factors in $L$. This merges the groups, giving (4) for every original vertex by composing embeddings and multiplying constants in its own field. Every parameter is allowed and recovers all solutions on processed edges.

For an edge internal to one group the two embeddings of its field into the edge field differ by a power of Frobenius. Identify the first image with $K$. The equation is now (2) directly. Use §3 to update its parameter field, embeddings and constants. No previous edge has to be reconsidered.

If a necessary mark is obtained at any point, transfer it using (4) to a single original vertex. Specifically $X$ sending $U'$ to $V'$ forces $g_i$ to send $V_i^{-1}\iota_i(U')$ to $U_i\iota_i(V')$, extending the embedding to a quadratic extension if needed. Now use §2 on the original connected component and discard its partial parametrization. This is valid because we retain every original tensor equation.

If all edges were processed without a mark we obtain one free projective parameter over a field $k$ for this component. The lifted tuples are precisely
$$
       g_i=\lambda_i U_i\,\iota_i(Z)\,V_i,\qquad
       \lambda_i\in K_i^\times,\qquad Z\in\mathrm{GL}_2(k).             \tag{5}
$$
Every tuple in the image has exactly $|k|-1$ parameter choices. Uniqueness in projective coordinates permits only a scalar change to $Z$, and then each $\lambda_i$ is determined.

### Eliminating the last large factor

On every nonzero block involving a vertex of this component, its indices occur as exactly the two full binary indices of a matrix relation. Any additional index is a field line or a rank-one index marked elsewhere. Consequently replacing $Z$ in (5) by any matrix of the same determinant leaves the entire transformed tensor unchanged.

Here is a proof that does not assume a common twist on the two indices. Absorb the right constants $V_i$ into the source and remove the left constants $U_i$ from the target in the original representations. Every $Z$ satisfies the projective matrix equation. At $Z=I$ the two matrix lines agree, so the resulting representation of $\mathrm{GL}_2(k)$ on those two indices preserves the source matrix line. Its action on that line is a character into $M^\times$. Every elementary transvection has characteristic-power order, hence acts trivially. They generate $\mathrm{SL}_2(k)$ by ordinary row reduction. This proves the assertion also on the dual indices with determinant factors restored. Any prescribed determinants are preserved as well.

We may thus replace $Z$ by $\operatorname{diag}(t,1)$ with $t\in k^\times$ in the original comparison equations. For counting we must multiply the number of resulting solutions by
$$
             \frac{|\mathrm{SL}_2(k)|}{|k|-1}=|k|(|k|+1)
$$
per completed free component, by (5) and the equal sizes of the determinant fibers. This factor is used only when applying (5), never for a component returned to marking.

## 5. The residual comparison

We specify the result on solvable groups used here. We use [Tensor transport with arbitrarily many nonabelian factors, Theorem B and §§3–6](../TensorProofComplexityRestrictionAndIsomorphism/Forms.md) as a lemma. In the needed case it has the following hypotheses.

* A unitriangular group $U$ acts on a filtered space by the identity on successive layers. Its generators and a faithful unitriangular prime-field representation are available.
* A group $D$ of extension-field units acts on each layer by monomials in its scalar parameters under the indicated field embeddings, in explicit extension-field coordinates.
* A group $H$ in a product of explicitly small groups normalizes $D$, both normalize $U$, and the image of $H$ on any one layer has polynomial order. Both $D,H$ preserve a specified splitting of the filtration.

The lemma decides and counts transporters for $U\rtimes(D\rtimes H)$ in polynomial time given the field constructions. The count is in the group of parameters, so nonfaithful tensor representations are allowed. Briefly, its proof computes canonical representatives for unitriangular orbits by successive translation spaces, choosing complements equivariant under scalar changes. On each further layer one enumerates the small image of the projected stabilizer in $H$. In its kernel, after factoring out translations with trivial linear part, an affine diagonal action has a fixed point since its linear image has order prime to the characteristic. Scalar tests in the resulting quotient are homomorphism tests by integer Smith form. The projected stabilizer is updated by subgroup kernels and the translations are lifted. This last stabilizer update is essential because independently choosing swaps at many binary factors by enumeration would have exponential cost. Only this previously established solvable-group step is imported.

Apply the lemma as follows.

* Use the inverse of the chosen target-side base changes and the source-side changes on the entire tensor lists. In free components use (5) with the diagonal substitution. These components now contribute the parameters $t$ and all $\lambda_i$ to $D$. Include the initial size-one field factors as well.
* In marked components a line gives a unipotent shear over $K_i$ and two diagonal units. A split pair gives two diagonal units with interchange. A conjugate pair gives one unit over the quadratic field and conjugation. Thus $U$ is the product of the additive shear groups, generated by additive bases and faithfully represented on the original planes. The swaps and conjugations give $H$, a product of groups of order two. The scalars form $D$.
* On the natural module of a line stabilizer give the fixed line degree one and a complementary coordinate degree zero, and reverse the order on duals. On other modules use degree zero. Take tensor products by total degree. Refine each degree into the separate words of homogeneous summands, keeping each swapped pair together. The action of $U-1$ strictly raises degree. On one word at most three involutions act, so its $H$-image has order at most eight. Scalar coordinates are obtained by the field product decomposition of §1, with the quadratic fields included. Dual coordinates use trace pairings.
* An additional determinant equality is imposed on a one-dimensional coordinate over the relevant field by sending $1$ to the adjusted prescribed scalar. Over $F$, restriction of scalars replaces determinant by its field norm. In these equations $U$ acts trivially, $D$ acts by monomials and the image of $H$ consists of signs. Indeed a quadratic-field conjugation on a plane has determinant $-1$ even in characteristic two. Known changes of bases contribute only constant factors. The additional coordinates therefore satisfy the same hypotheses.

This gives the desired decision and count after the correction in §4. All extension degrees used within a tensor word are polynomially bounded. The graph processes each edge once before either completing its component or passing to a spanning tree of marks. Normalization and embeddings back into the original fields after each step prevent accumulation of large composita. The field operations used are polynomial arithmetic, linear algebra, Frobenius, polynomial factorization over finite fields and subfield embeddings. One may find an embedding by adjoining basis elements successively and factoring their relative minimal polynomials in the destination. The standard finite-field factorization algorithms give Las Vegas expected polynomial time. For fixed characteristic $p$, splitting squarefree quotients via the fixed space of the $p$-power map and all $p$ scalar fibers of its basis elements is deterministic polynomial time, even when the base field grows. This also implements the square roots in §3. All counts have polynomial bit length by the ambient group orders. Theorem 1 follows. $\square$

**Search.** With an oracle for taking a specified power root in a finite field on soluble inputs, the scalar step of the cited lemma returns a witness by its §8. Everything here lifts constructively, using the diagonal representative itself in (5). Conversely, finding a transporter already encodes root extraction on soluble instances of the semisimple isometry case. For completeness, over a sufficiently large field use distinct pairs of reciprocal, non-self-inverse eigenvalues, one for each label of a repeated-squaring and multiplication chain computing $x^e$, plus a label $b$ for the constant one. Reduce $e$ modulo $q-1$ first, handling zero directly. The number of labels is $O(\log q)$, so enough pairs exist, and bounded fields can use enumeration. Take one form block
$$
                      \begin{pmatrix}0&1\\ c_i&0\end{pmatrix}
$$
per pair. The asymmetry has distinct eigenvalues and its isometries are exactly scalings by $t_i,t_i^{-1}$ on the two vectors $v_i^+,v_i^-$. A single order-three tensor with coefficient one at $(b^+,b^+,b^-)$ and each $(i^+,j^+,k^-)$ for a multiplication $k=i\cdot j$ forces $t_b=1$ and $t_k=t_it_j$ when the target entries stay one. Use fresh labels for gate outputs. An additional entry one at $(\mathrm{out}^+,b^+,b^-)$ with target $a\ne0$ imposes $x^e=a$. All unlisted entries are zero. Thus the full search question here has the same root-extraction obstruction as the earlier multiplicity-one case.

## 6. A sufficient criterion in the presence of Jordan blocks

Here is one extension beyond semisimplicity. Let $S$ be any operator such that each elementary divisor $f^j$ occurs at most twice. In the product case use this condition on each supporting space. Write $C$ for its commuting algebra and $J$ for the radical. Form the filtrations by $J^i V$ on natural spaces and the reversed annihilator filtrations on duals. Use total filtration degree on tensors. Extract from **each** nonzero tensor its first nonzero associated graded component, rejecting any discrepancies in these degrees. Include the form itself for the isometry problem. Apply the marking procedures of §§1–4 to these components. Components may also be extracted from further supplied equivariant tensor data of order at most three.

**Criterion.** If every binary factor is marked, including by propagation or the descent test, full decision and counting are polynomial with the same field qualifications. One may leave unmarked any factors whose individual group orders are polynomially bounded.

To see this, the residue algebra of $C$ is the product of $\operatorname{Mat}_{m_{fj}}(F[T]/f)$, indexed by elementary divisors. Reduction on blocks of equal length gives this map. Products through a different length acquire a factor of $f$ on returning to the original length. In the kernel every nondecreasing step in a sequence of block maps increases divisibility by $f$, and strictly decreasing runs are bounded. This shows nilpotence and identifies $J$. A section is given by lifting $T\bmod f$ to a root of $f$ modulo $f^j$ by Newton iteration and using constant matrices on copies of the same block. Thus $C^\times$ is the product of $1+J$ with a semidirect complement given by these general linear factors.

The graded data transform under the complement alone. Each graded space splits into copies of the indicated natural field modules, or their duals. Hence the extracted marks are necessary. Use the section to implement the constant coordinate changes from §2 on the **whole** spaces and restrict the complement to the marked groups. To absorb the extra shears, take the inverse image $J'$ in $C$ of the sum of the strictly triangular spaces on line-marked factors, zero elsewhere. This is a nilpotent algebra since $(J')^2\subseteq J$. Its group $1+J'$ is normalized by all remaining diagonal, swap and small factors. Generators come from bases of successive powers modulo the next power over the prime field, by successive correction. Use the filtration by powers of $J'$ now. A compatible splitting exists by restricting the algebra section to diagonal matrices on the line-marked planes and full matrix algebras on the others. This subalgebra is semisimple, preserves the powers filtration by normalization or by left multiplication on $J'$, and its module complements are found by matrix units and linear algebra. Each layer word again involves at most three factors. List the remaining small groups as factors of $H$ and apply §5 to the full tensor data. This proves the criterion.

An unmarked free parameter on the associated graded may acquire new constraints from higher terms. The determinant substitution of §4 applies to the complete semisimple equations. It is not asserted for such a parameter in the general filtered case.

## 7. Equivariant class-two groups

For odd $p$, let $G$ have class at most two and exponent $p$ with a specified automorphism $\sigma$ of order prime to $p$. Suppose the actions on $V=G/Z(G)$ and $W=Z(G)$ each have geometric eigenvalue multiplicities at most two. In the model with bases, commutator structure constants and automorphism matrices, isomorphisms intertwining the specified automorphisms can be decided and counted in Las Vegas polynomial bit time.

Indeed use the usual class-two vector space structure given in multiplicative notation by $x+y=xy[x,y]^{-1/2}$, where $[x,y]=x^{-1}y^{-1}xy$. Centrality and bilinearity of commutators give associativity and commutativity, and scalar multiplication is powering. The group law is recovered by adding half the bracket. Choose $\sigma$-invariant complements to the centre by semisimplicity, obtainable by linear intertwiner equations for a splitting. Compare the given operators on the quotient and centre by rational canonical form and align them if possible. The remaining comparison is exactly the orbit of the commutator in $V^*\otimes V^*\otimes W$ under the two operator centralizers. Apply Theorem 1. Multiply the count by $p^{\dim_F\operatorname{Hom}_\sigma(V,W)}$, here $F=\mathbb F_p$, for arbitrary intertwining central shifts of the lifts. Every such shift preserves the bracket, and these exhaust the ambiguity by the vector space description.
