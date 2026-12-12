# Norms in towers and cyclic permutation lifts for tensor determinants

Let $K$ be an explicitly presented number field. Compare bilinear tensors by $hT(x,y)=T'(fx,gy)$. Determinants are taken over $K$. All algorithms here are deterministic, measured in the bit length $N$ of the explicit input. We use ordinary tensor isomorphism (TI) decision over the same field.

**Main result.** Suppose each of the three modes carries a flag and each successive quotient is a direct sum of blocks $F^t$, possibly with different finite extensions $F/K$. Use the same descriptions on the other side, allowing independent bases. Assume the following.

* Every genuine comparison preserves the flags and matches the blocks on each layer by semilinear maps for $K$-isomorphisms of the indicated fields. The block permutations and field isomorphisms need not be given.
* Each $t\le C\log_2(N+2)$ for a fixed $C$.
* Each $F/K$ has a supplied tower with polynomially bounded degrees of the **individual relative normal closures** over the respective bases. Alternatively it suffices that the Galois group of the normal closure of $F/K$ has all nonabelian composition factors of bounded order. This includes all solvable Galois groups and requires no tower data.

Then testing any prescribed determinant triple has a polynomial-time Turing reduction to TI. In particular the result applies to raw isotopes of multiplication tensors of finite étale $K$-algebras satisfying the field condition. For these multiplication tensors the reduction uses a **single** ordinary TI comparison. 

Two distinctions matter here. The full splitting field of a single block may have exponential degree. Also a determinant image over $K$ can be infinite. In the general reduction one TI comparison after the permutation queries handles the entire source determinant subgroup, without finding any actual lift of the permutation generators.

This is a written proof of a sufficient result for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135). It does not settle unrestricted TI versus special-linear TI.

## 1. Norms without a common splitting field

Consider a tower $K=F_0\subset F_1\subset\cdots\subset F_s=F$. For each $i$ let $M_i$ be a normal closure of $F_i/F_{i-1}$ over $F_{i-1}$. Only the individual $M_i$ are needed. The tower and all its maps are over $K$.

Suppose an isomorphism on a moving copy of $F_i$ is forced to be multiplication by $y\in F_i^\times$. We construct a moving copy of $F_{i-1}$ with multiplier $N_{F_i/F_{i-1}}(y)$. Put $M=M_i$, $d=[F_i:F_{i-1}]$ and list all $F_{i-1}$-embeddings $\rho_1,\ldots,\rho_d:F_i\to M$. Start with a pointwise fixed copy $Z_0=M$. For $j=1,\ldots,d$ use a copy $Z_j=M$ and the bilinear map
$$
 Z_{j-1}\times F_i\longrightarrow Z_j,\qquad (z,v)\longmapsto z\rho_j(v).
$$
If the preceding action multiplies by $w$, the displayed arrow forces multiplication by $w\rho_j(y)$ on its output since the products span. The final multiplier is the relative norm. Include a copy of $F_{i-1}$ into $Z_d$ by the specified embedding. Its action is forced to be that norm and conversely all these maps extend every initial multiplier. Repeat down the tower. The tower identity for norms gives $N_{F/K}(y)$ on a $K$-line.

No conjugate of a preceding auxiliary system is needed. An interface between successive levels is only one copy of a field. In particular the dimensions add across levels, with cost at most
$$
 \sum_i (1+[F_i:F_{i-1}])[M_i:K]
$$
for the product chains. This avoids multiplying the relative splitting degrees.

## 2. Obtaining and bounding the towers

We give details for the version with no tower supplied. Use [Lenstra's polynomial-time factorization over number fields](https://ir.cwi.nl/pub/2541/2541D.pdf) and exact linear algebra. The use of blocks in computing intermediate fields is related to [Landau and Miller's algorithm for solvability by radicals](https://www.sciencedirect.com/science/article/pii/0022000085900133). The following direct procedure also applies with a number field as the ground field.

For the current field $L$ strictly containing $K$ take a generator $\theta$ over $K$ and factor its minimal polynomial over $L$. For each irreducible factor other than $X-\theta$, let $\beta$ denote a root in the corresponding simple extension of $L$. Compute the equalizer in $L$ of the inclusion and the $K$-embedding $\theta\mapsto\beta$. This is a proper subfield containing $K$, computed by linear equations. Every proper intermediate field $P$ is contained in one of these equalizers. Indeed there is another $P$-embedding of $L$ in the algebraic closure by separability. Replacing its image of $\theta$ by an $L$-conjugate does not change the equalizer. Thus a largest-dimensional equalizer is a maximal proper intermediate field. Repeat from that field. There are at most $\log_2[F:K]$ strict steps.

The normal closure group of each relative step acts primitively on its embeddings, since intermediate fields would give proper blocks and conversely by the Galois correspondence. This group is a section of the original normal closure group, by taking the subgroup fixing the relative base and then restricting to the relative normal closure. The bound on nonabelian composition factors passes to sections by intersecting and refining a composition series. By [Babai, Cameron and Pálfy](https://www.sciencedirect.com/science/article/pii/0021869382903234) the order of a primitive group with this bound is polynomial in its degree. Hence each relative closure degree is polynomial, as required. Build each closure separately by adjoining missing roots using factorization and list the embeddings using those roots.

**Bit bounds.** We include details because a chain of successively enlarged presentations could otherwise cause excessive coefficient growth. Take an integral primitive element of $F/\mathbb Q$ with conjugates of polynomial bit size, using the given power presentation and clearing denominators. From a multiplication table, one can choose a primitive element on the moment curve of a basis. For every two distinct embeddings the collision condition on that curve is a nonzero polynomial of degree less than the dimension. A polynomial number of consecutive integers suffices, testing degrees by linear algebra. Clearing denominators of a monic minimal polynomial by scaling the element makes it integral with polynomial bit size. Use the resulting power basis throughout as the ambient rational basis of $F$.

Store each intermediate field as a rational row-reduced subspace of this fixed space. Its canonical entries have polynomial bit size uniformly over the intermediate fields. Indeed after extension to the normal closure it is the space where the coordinates of the embeddings of $F$ agree whenever the embeddings agree on that intermediate field. This description follows from the splitting of a separable field into its embedding coordinates. In the ambient power basis the equations are differences of powers of conjugates. The row-reduced subspace therefore has entries which are ratios of minors of size at most $[F: \mathbb Q]$ with algebraic integer entries of polynomial logarithmic size in every conjugate. The ratios are rational. If $\alpha/\beta=a/b\ne0$ in lowest terms for algebraic integers $\alpha,\beta$, then $\alpha/a=\beta/b$ is an algebraic integer by Bézout. Some conjugate has modulus at least one by its nonzero integral norm. Thus $|a|,|b|$ are bounded by the largest conjugate sizes of $\alpha,\beta$. The determinant expansion gives the claimed bit bound. No normal closure is computed in this estimate.

At every equalizer step reduce back to this basis and choose a fresh integral primitive element as above. In constructing a relative closure, all new roots are conjugates of a single integral element of polynomial logarithmic size. Maintain an absolute primitive element of the compositum by adding a small integer multiple of the next root, starting at a primitive element of the relative base. As before each pair of embeddings forbids at most one integer, so the coefficients can be bounded polynomially in the closure degree. All conjugate sizes remain of polynomial logarithmic size. The minimal polynomial and the coordinates of the roots and base elements in this power basis have polynomial bit sizes by the elementary symmetric formulas and Cramer's rule on the embedding matrix with the same minor bound. These conversions are computed in the successive explicit quotient presentations by rational linear algebra. This gives polynomial bit complexity under either stated tower condition, with a fixed polynomial degree cap. For a supplied tower use its given embeddings or the corresponding subspaces of $F$.

**Example of the degree distinction.** Let $P/\mathbb Q$ be cyclic of degree $m$, for instance a cyclotomic field of prime conductor with $m$ one less than that prime. Choose a rational prime splitting completely in $P$. Choose $a\in P$ with valuation one at one prime above it and zero at all the others by the Chinese remainder theorem for prime ideals and their squares. The $m$ conjugates of $a$ have independent square classes by these valuations. Thus $F=P(\sqrt a)$ has degree $2m$ over $\mathbb Q$, with two normal steps, but its normal closure has degree $m2^m$ by adjoining the independent square roots. This example concerns field degrees. The algorithm requires neither a splitting prime nor a prime search.

## 3. Determinant lines for fixed blocks

A determinant system for a group of maps on $U$ includes a distinguished line. Every group element must extend to the system, and every system automorphism with action $u$ on $U$ must act by $\det_K u$ on that line. Extra automorphisms are allowed only with this same identity.

For a block $F^t$ and its $F$-linear group, pin $F$ by a $K$-basis and use its module action. Use the successive exterior powers over $F$, forced by wedge multiplication of a vector with an exterior power. The products span the next space and their total dimension over $K$ is at most $[F:K]2^t$. The final $F$-line in fixed coordinates acts by multiplication by $\det_F u$. Section 1 forces the norm on a $K$-line. This is $\det_K u$, as follows after splitting $F$ by the embeddings.

For the kernel of all block and field matches take the product of these determinant lines over the blocks of each layer and over the flag layers. Use inclusion and projection to enforce the flag and its quotient maps. On direct sums and flags the block triangular determinant formula proves the two required properties. Arbitrary strictly upper blocks are allowed. A cross-comparison with a specified ambient identification $P$ is put in these coordinates by using the identity link at the source and $P$ at the target. The resulting multiplier must then be multiplied by the known constant $\det P$. For testing a fixed value one may equivalently divide the required value by this constant.

Here is a finite-index operation used twice below. Suppose $G_0\le G$ has index $b$ and a determinant system for $G_0$ is available. For representatives $u_i$ of the left cosets make $b$ identical copies of the system. Link their auxiliary spaces and lines to the common space and line via $u_i$ and $\det u_i$. Permit the copies to permute as whole systems. A map $x$ matching copy $i$ to copy $j$ acts within that copy by $u_j^{-1}xu_i$. The two links therefore force the public line to carry $\det x$. Conversely every $x\in G$ extends by its left permutation of cosets, since then the auxiliary maps belong to $G_0$. Only the ambient representatives must be explicit, not genuine tensor automorphisms. For simultaneous determinant lines on several spaces use the same copy permutation and the corresponding links on each space.

## 4. Lifting cyclic parts of the permutation quotient

Expose all the block matches, together with the field maps. Use a field algebra and its module action at each block and the inclusion of the block into its quotient. Mark also the set of $K$-conjugates inside that field of a primitive element over $K$. More precisely, choose a common model for each isomorphism type, with a common generator, and attach the indices for all its roots in that model to the parent block. Field isomorphisms and roots are found by number-field factorization. This finite set distinguishes every field map since each is determined by the image of the generator. Equivalently one may allow the target list to include all typed blocks carrying these roots. The total number $m$ of indices is polynomial. An isomorphism of the decorated systems makes a permutation of these indices and records its complete block and field matching. The covering condition ensures every true comparison extends.

Use ordinary TI to test a full comparison and then pin the indices one at a time to obtain a full permutation for one cross-comparison. For source self-comparisons fix the earlier indices and try all images of the next, completing each feasible choice to one full permutation. The resulting permutations $s_i$ generate the actual permutation image $D$, by successively removing the point images. These procedures require only polynomially many queries with a polynomial list of marked indices. No witness in the tensor group has been recovered.

Write $A$ for the actual source automorphism group and $A_0$ for its kernel on the indices. Write $\delta$ for the simultaneous determinant homomorphism. The quotient $\delta(A)/\delta(A_0)$ is a finite abelian image of $D$ even if $\delta(A_0)$ is infinite. For every $s_i$ split its order $b_i$ into maximal prime powers $d$ and retain
$$
 t_{i,d}=s_i^{\,b_i/d}.
$$
Each $d$ divides a cycle length and hence is at most $m$. These orders are computed by factoring the cycle lengths by trial division. The integers $b_i/d$ have gcd one for each nontrivial $s_i$, so the $t_{i,d}$ still generate $D$.

For each such $t=t_{i,d}$ let $A_t$ be the preimage of $\langle t\rangle$ in $A$. We have an equality of subsets of $(K^\times)^3$
$$
 \delta(A)=\delta(A_0)\prod_t\delta(A_t).
$$
Indeed modulo $\delta(A_0)$ the factors generate the finite abelian image, where the subgroup generated by finitely many subgroups is their setwise product. The right side uses **one element per factor**, with no repeated powers needed.

Let $G_0$ denote the ambient group preserving all flags and acting blockwise linearly over each indicated field, with arbitrary strictly upper blocks. It has the determinant systems of Section 3. In adapted coordinates an ambient representative $u$ of $t$ is obtained by moving each block in its chosen basis with the indicated field map on entries and using zero upper blocks. Use all modes at once. The map $u$ normalizes $G_0$ and $u^d\in G_0$. The ambient group generated by $u,G_0$ has index $d$ over $G_0$ since $t$ has order $d$. Thus Section 3 constructs determinant lines for this group using $d$ copies. In particular these lines extend every element of $A_t$.

Use an independent source self-comparison with the original tensor and these determinant lines for each $t$, and another for $G_0$. For the cross-comparison take the full permutation already found, with the ambient identification $P$ given by the same adapted-basis construction. Use a cross copy of the original tensor with the fixed-match determinant system. Link the three products of the corresponding lines across all copies by ordinary bilinear multiplication. After the known $\det P$ corrections, impose the requested three values by vector marks. This is one final TI test.

To verify completeness, take any actual comparison with the chosen cross permutation. Its determinant tuple translates $\delta(A)$ to the full set. The displayed product identity realizes every desired correction in the independent copies. For soundness even an extra automorphism of an auxiliary determinant system has the right multiplier on the lines and still solves the attached original comparison. The product of a cross-comparison with source automorphisms is a true comparison. This proves the claim without enumerating field elements or testing membership in an infinite determinant subgroup.

## 5. Multiplication tensors in arbitrary bases

For completeness one can bypass the permutation queries altogether for multiplication of an étale algebra $R=\prod_j F_j$. Suppose the source is an isotope of this multiplication. First choose $u_0,v_0$ so that $\alpha=T(-,v_0)$ and $\beta=T(u_0,-)$ are invertible. On each input basis use $(1,t,\ldots,t^{n-1})$ for consecutive integers $t$. After splitting the algebra, invertibility requires $n$ nonzero linear forms, so at most $n(n-1)$ parameters fail. Define on the output
$$
 z\star w=T(\alpha^{-1}z,\beta^{-1}w).
$$
In hidden field coordinates this is ordinary componentwise multiplication divided by a fixed unit, hence isomorphic to $R$ by rescaling. Verify commutativity, associativity, identity and nondegeneracy of the trace pairing, which in characteristic zero characterize étale multiplication. Perform the same tests on the target, rejecting on failure. Indeed an ordinary isomorphism would carry the promise to it. Factor into fields by the primitive-element method and factorization of the minimal polynomial, and match isomorphic fields by factorization. If the resulting algebras cannot be matched reject, as also follows from the next calculation.

Between unital commutative algebras every invertible triple satisfying $h(xy)=f(x)g(y)$ has form
$$
 (f,g,h)=(a\sigma,b\sigma,ab\sigma)
$$
for units $a=f(1)$, $b=g(1)$ and an algebra isomorphism $\sigma$. Indeed the unit substitutions show that multiplication by $a,b$ is invertible, and $(ab)^{-1}h$ is multiplicative. This both proves necessity of the field matching and constructs a base comparison from a single algebra isomorphism. Restore the basis changes and divide the desired triple by this known base tuple, obtaining $(d_1,d_2,d_3)$ for a self-comparison.

For each algebra automorphism $\sigma$ its determinant $\epsilon$ is a sign, since it permutes embedding coordinates over a splitting field. The obtainable signs are computed using generators within each field (all self maps by factorization), and transpositions between identified copies of the same field. These generate all automorphisms by the primitive idempotents. The required sign is uniquely
$$
 \epsilon=d_1d_2/d_3.
$$
Check that it occurs. The remaining conditions are exactly
$$
 d_1/\epsilon\in\prod_j N_{F_j/K}(F_j^\times),\qquad
 d_2/\epsilon\in\prod_j N_{F_j/K}(F_j^\times).
$$
For each factor use a moving regular field module over a pinned field. Its possible maps are precisely multiplication by arbitrary nonzero elements. Section 1 and multiplication of the resulting lines impose both displayed conditions independently in a single comparison. Deterministic early answers can use constant yes or no pairs.

## 6. Packing and scope

For the ordinary TI compiler, index every space and map occurrence by a colored directed graph with fixed edge types for incidences and ordered slots. Use membership edges to the respective parent indices for permutable copies and field-root lists. Marking an index gives it a distinguished color. Use the coordinate algebra $K^I$ of all indices. Isomorphisms permute its primitive idempotents. Keep adjacency matrices for the edge kinds and the pullback of functions on the pointwise pinned color set. A pinned space uses a first basis vector and forward shift. The direct sum of indexed spaces carries the idempotent projections. For each argument or result position take separate occurrence copies with projections indexed by the map occurrences. The map adding the copies into their underlying spaces forces the same actions as on those spaces. Bundle the arrows of each arity by disjoint slots with all mixed bilinear terms zero. Vectors use just the output slots. This realizes exactly the indicated graph and space matches by a constant number of tensors of order at most three. Apply [Chen et al., Theorem 4.1](https://arxiv.org/abs/2306.03135). All packing is done once per query, after the copies have been constructed.

The proof uses cyclic subgroups of bounded degree in a finite permutation image and successive **relative** field norms. It does not assume local norm conditions imply a global norm, or that norm equations can be solved in deterministic polynomial time. The reduction remains over the original number field. A primitive field of large symmetric normal closure still need not meet the tower condition, and general tensors need not carry the flag and block data.
