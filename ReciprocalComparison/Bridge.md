# One special-linear tensor map per graph isomorphism

**Theorem.** Over every explicit finite field, uniformly even when the prime is given in binary, there is a polynomial-time reduction from graph isomorphism to special-linear comparison of concise $n\times n\times(n+1)$ tensors which is bijective on actual maps. The two translations on maps are polynomial-time. In ordinary comparison the same construction has exactly $(q-1)^2$ maps per graph isomorphism, with a distinguished representative. No target padding by radical directions is used.

The construction also gives a total decision language of **arbitrarily scrambled** instances. On the ordinary orbit of the family, the comparison maps with **any prescribed determinant triple** are either empty or in bijection with graph isomorphisms. The extra feasibility test uses just the field and a uniquely verified decoding of each individual tensor. Consequently UP membership of GI is equivalent to UP membership of each of the two restricted tensor languages, including domain recognition as part of acceptance. For the indicated encodings these UP statements can all be replaced by PermUP statements.

## 1. Controlling the graph size and every sign

Start with a simple graph $X$ on $v$ labeled vertices. Let $k=\mathbf F_q$ and $M=q-1$. Choose an odd prime
$$
                n\ge 2v+19,\qquad n\nmid M .
$$
Take the first eligible prime. This has polynomial magnitude in $v+\log q$ by the prime number theorem, since at most $\log_2 M$ distinct primes divide $M$. Testing consecutive candidates by trial division and testing the remainder of $M$ suffice at that magnitude. Equivalently use the [prime spacing bound](../IsomorphismAndRestrictedCounts/Targets.md). In particular $\gcd(n,M)=1$.

Keep $X$ on a set $A$ and add one private leaf per vertex, in a second copy of the same label order. Add a vertex $c$ adjacent to every vertex in $A$. At $c$ attach four paths of lengths $3,4,5,n-2v-13$, counting edges from $c$. Join the first vertices of the paths of lengths three and four. Label the new fixed vertices in a common order. Write $F(X)$ for the resulting graph. The fourth length is at least six and the total vertex count is $n$.

The vertex $c$ is the unique vertex of largest degree, namely $v+4$. Each old vertex has degree at most $v+1$ and the path vertices have degree at most three. Among the neighbors of $c$ exactly the vertices of $A$ have a neighbor of degree one. Their private leaves are then forced, and the four paths are fixed individually by the distinct lengths after removing the extra edge on the two adjacent first vertices. This also treats $v=0,1$. Hence every isomorphism extends uniquely, with two copies of its permutation and all remaining vertices fixed. In particular **every** transporter permutation is even. The graph is connected, noncomplete and contains a triangle.

## 2. Diagonal and adjacency slices

For a padded graph $F$ with adjacency matrix $A_F$ take
$$
 T_F(x,y,z)=\sum_{i=1}^n x_i y_i z_i
                 +z_{n+1}\,x^t A_F y .
$$
All three slots are concise by the coordinate slices and the independence of the adjacency slice. Use $T_{F'}(g_1x,g_2y,g_3z)=T_F(x,y,z)$ as convention. We recall the argument of [Graph slices, Theorem 7](../GraphIsomorphismAndOrderBits/GraphSlices.md) to track the last determinant.

The rank-one lines in the matrix space of slices are precisely the diagonal axes. A symmetric matrix of rank one is a scalar times $uu^t$ and its off-diagonal support is a clique and isolated vertices. A nonzero adjacency coefficient would contradict connectedness and noncompleteness. Thus the two changes of matrix coordinates must be monomial, with the same permutation on the two sets of axes. The off-diagonal support forces a graph isomorphism $\pi$. The two scale lists satisfy $a_i b_j=\lambda$ with common nonzero $\lambda$ on all oriented edges. Even walks connect any two vertices since the graph is connected with an odd cycle. Therefore both lists are constant. Since the slices are independent the third map is forced. Writing $P$ for the permutation matrix of $\pi$, all comparisons are
$$
        g_1=aP,\qquad g_2=bP,\qquad
        g_3=(ab)^{-1}\operatorname{diag}(P,1),
                  \qquad a,b\in k^\times .
$$
Substitution proves sufficiency. The determinant triple is
$$
                    (a^n,\ b^n,\ (ab)^{-(n+1)})
$$
because of the doubled permutation in §1. The first two coordinates determine $a,b$ uniquely by $\gcd(n,M)=1$. Thus for determinant one both are one and the last determinant is automatically one. This proves the bijection, including the empty case. Reading the permutation from the first map and restricting to $A$ inverts the extension. On ordinary maps $a=b=1$ is a distinguished representative for each graph isomorphism.

## 3. Decoding from arbitrary bases

Let the language require each input tensor to be ordinarily equivalent to a member of this family. For an arbitrary input $U$ in the format we first recover a labeled graph $X$ and a triple $D$ with
$$
                         U(Dx)=T_{F(X)}(x)
$$
where the notation applies the three matrices in their respective slots. The recovery has one polynomially verifiable transcript on the family. Require every check below and reject failed recognition.

Apply [the intrinsic decoding in Graph slices, Theorem 8](../GraphIsomorphismAndOrderBits/GraphSlices.md). Here is the size issue for a varying field. Work with formal quadratic minors of the generic slice, using their coefficient span. In genuine coordinates their span consists of all quadratic monomials except the squares of the diagonal slice variables. An induced path of length two gives the square of the adjacency variable up to sign. An edge avoiding a specified vertex then gives its product with the corresponding diagonal variable modulo that square. Principal minors give the remaining mixed terms. The dual annihilator after a basis change is the span of $v_i v_i^t$ for the independent hidden diagonal directions $v_i$. The functional on a mixed monomial is represented by a single symmetric entry, so no division by two occurs.

Compress to the sum of the column spaces in a fixed basis. The algebra of left multipliers preserving this compressed space is conjugate to the full diagonal algebra, by testing on diagonal matrix units in hidden coordinates. Split its common eigenlines using a fixed echelon basis of the algebra. In place of trying all field elements, for each basis matrix require the sorted factorization of its characteristic polynomial into linear factors with multiplicities. Test by multiplying back, checking order and distinctness of the roots. A genuine diagonal algebra always passes. This costs polynomially many bits even in large characteristic and admits only one list per matrix. Intersect eigenspaces incrementally, keeping only nonzero intersections. Distinct simultaneous eigenspaces form a direct sum, so at most $n$ occur at each stage. Require $n$ lines spanning the space.

Sort the lines in fixed coordinates, normalize rank-one factors by first nonzero entries, put them on the diagonal and choose a complementary slice by the first successful basis pivot. Its off-diagonal support gives the graph. Check symmetry of the off-diagonal **support**. Opposite entries need not have the same value before rescaling. Require the nonzero off-diagonal entries to factor as row times column weights, propagating them on the bipartite incidence graph with the first weight fixed to one in each connected component. Correct these scalings, subtract the diagonal contribution and recover the slice basis change by a linear solve. Decode §1, ordering the recovered old vertices by their visible labels, and rebuild the entire graph to verify it. In particular require the specified choice of $n$ for this $v,q$. Compose the coordinate changes and verify the displayed tensor identity directly. These checks ensure soundness on arbitrary arrays and all choices in a successful decoding are fixed. For a fixed field the recovery is deterministic polynomial time.

Suppose $U_0,U_1$ give $D_0,D_1$. A map on the original tensors is $D_1 g D_0^{-1}$ with $g$ as in §2. If the recovered vertex counts differ the answer is negative. Otherwise for prescribed determinants $t_i$ put
$$
                r_i=t_i\,\det(D_{0,i})/\det(D_{1,i}).
$$
The extra test is precisely that the uniquely determined $a,b$ with $a^n=r_1,b^n=r_2$ satisfy $(ab)^{-(n+1)}=r_3$. For $M>1$ take powers by the inverse of $n$ modulo $M$. For $M=1$ all determinant entries are one. If the test succeeds there is exactly one lift per isomorphism of the recovered graphs. If it fails there are none. In particular arbitrary ordinary scramblings can destroy special-linear equivalence. Special-linear scramblings preserve the original bijection.

## 4. Consequences for unique witnesses

A UP verifier for graph comparison can be preceded by the two unique decodings and the deterministic determinant test. For ordinary comparison omit this last test. Conversely restrict the two tensor languages to the explicit images of §2, choosing a fixed field if fields are part of the input. Polynomial-time preprocessing preserves the number of accepting words. This proves the equivalences. They apply also to the tagged union of both tensor decisions, since the tag fixes the branch.

For PermUP use [the reciprocal construction](../IsomorphismClassMap/Witnesses.md). Recognizable easy positives for the restricted languages are identical copies of the tensors of §2 built from the labeled paths encoding arbitrary strings there. One recognizes these by reading the fixed coordinates and rebuilding, without inferring a hidden labeling. Thus UP gives the fixed-point-free involution version of PermUP for each language. The converse is immediate.

Unconditionally one may impose the [graph certificate condition](Graphs.md) on the decoded source. With it the positive comparison is in UP, including arbitrary prescribed determinant triples. With both decoded graphs certified, both answers and the actual count have unique transcripts. The same reasoning works with a canonical full graph table certified by [the order tests](Orders.md) for the positive side. This does not assert that arbitrary tensors admit the decoding or that the graph certificate conditions hold universally.
