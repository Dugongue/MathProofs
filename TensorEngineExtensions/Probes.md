# Finding small actions inside large tensor transporter spaces

**Informal theorem.** Fix a finite field $k=\mathbb F_q$. For a pencil $A(v):X\to Y$, linear in $v\in V$, write
$$
 h A(v)=B(fv)g,\qquad D(f,g,h)=(\det f,\det g,\det h).
$$
We give a deterministic polynomial-time procedure with an ordinary tensor isomorphism (TI) oracle. It reduces the computation of the exact joint set of $D$ to polynomially many feasible comparisons with additional restrictions on the label map $f$. Every terminal comparison has the same source stabilizer. A computable success condition gives the full determinant set and witnesses by ordinary TI alone. The procedure also works with any one of the three modes designated as labels, dualizing and inverting determinants as appropriate.

There are two ways to make progress. Both are tests on the source equations and work for arbitrary target coordinates.

* A vector, matrix or tensor on the labels can have a small number of possible images in spite of an arbitrarily large linear span. We find these images by computing small graded pieces successively, even up to degree linear in the number of image coordinates. A sufficient bound uses just one degree $a$. At most $O((\log N)^a)$ independent degree-$a$ monomials modulo leading forms suffice, with no bound on the number of independent lower-degree monomials.
* An image can also have exponentially many possible values, sparsely distributed in its ambient space. Linear algebra can separate it into polynomially many classes by determining the operators for which the image must be an eigenvector. One TI query tests a whole class. No list of its vectors is needed.

Both steps can be repeated with the same original variables. For any fixed polynomial list of source vectors, matrices or tensors to try, exhausting the two steps gives the **same terminal relation space in every order**. This includes arbitrary interleavings of the two steps. No spanning family of small orbits is assumed as input. It remains open whether unrestricted special-linear TI reduces to ordinary TI.

## 1. The fixed equations

Take dense input length $N$ and a constant degree $d\ge 2$. Use variables for $f,g,h$ and their inverses. Use the displayed pencil equation on basis vectors, both inverse identities, and field equations on individual entries if $q\le d$. Include any previous label restrictions described below. Form $J$ in polynomials of degree at most $d$ by linear span and repeated multiplication by each variable of every member of degree less than $d$. Intersect the span with degree at most $d-1$ before each multiplication round. This handles cancellations and is polynomial-time linear algebra. All relations vanish on genuine solutions. This type of truncation is related to [Derksen's approximate categories](https://arxiv.org/abs/1012.2081).

A test vector $v$ is any specified nonzero element of a direct sum $W$ of tensor words on $V,V^*$, including the trivial word. Write $\rho(f)$ for the induced transformation on the words. The image
$$
 y=\rho(f)v
$$
has $n=\dim W$ entries of degree at most $b$, where $b$ is the maximum word length. The inverse variables serve for duals. Use polynomially many such vectors, polynomial total dimension and constant word lengths with $2b\le d$. For example one can take the standard basis of each of several word spaces. One may include polynomially many further powers $v^{\otimes s}$ within the same degree bound. These choices are made on the source only.

At a source step work with self-comparisons and some earlier restrictions. The surviving triples are a group $G$. At a feasible comparison to any target with the corresponding restrictions they form $uG$ for any one true comparison $u$. We use $u$ for the proof only. Write $a=\rho(f_u)$. Throughout the construction substituting $u$ on the left identifies the cross relation space with the source one. Indeed it acts by invertible linear changes on the entry variables, on inverse matrices by right multiplication by fixed inverses. Inverse and pencil equations are carried to invertible combinations of their components. Field equations transform linearly over $k$. The identification for each new restriction is checked below. The degree filtration and closure by linear forms are preserved. In particular the image variable changes by $y\mapsto ay$. For a source self-comparison this holds with any $u\in G$.

A vector pin requires a particular image. A subspace pin requires a particular image of a subspace as a whole. Both may be used on the word spaces. They are ordinary TI queries. Force duals by evaluation into a fixed line, tensor products by the canonical bilinear maps whose images span, and direct sums by inclusions. For a subspace add an inclusion with the required source and target images. All constraints retain the original tensor. To pack many maps, use one slot for each space and separate slots for every occurrence in a map or pin. Combine into one direct sum. A coordinate space on the slot indices is fixed by its first vector and the forward shift. Its basis vectors act on the sum as the slot projections by one bilinear map. A single linear map contains identity links from each space to its occurrence slots. Another collects all unary maps. A single bilinear map collects the binary maps on the designated occurrence slots with all unused blocks zero. A vector collects all pins in their respective slots. This fixed number of tensors of order at most three reduces to ordinary TI by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135).

## 2. Enumerating projected images by graded linear algebra

Fix $v$ and a constant $a_0\ge1$ with $a_0 b\le d$. Collect all polynomials $P(Y_1,\ldots,Y_n)$ of degree at most $a_0$ for which $P(y)\in J$. This is a kernel calculation. In each degree $j\le a_0$ homogenize a basis of the degree-at-most-$j$ part to degree $j$ with an extra variable $T$. Generate a homogeneous ideal $I$ by these lists together with
$$
 Y_i^q-Y_iT^{q-1}\quad (1\le i\le n).
$$
The degree-by-degree instruction makes the ideal independent of the basis choices. Every true $[1:y]$ is a zero and the possible zeros need not all be genuine. The source and cross ideals are related by the linear image change of Section 1 with $T$ fixed. In particular the dimensions of all homogeneous pieces
$$
 R_j=(k[T,Y]/I)_j
$$
agree at the two endpoints of this substitution. They can only decrease if $J$ increases.

Set $L=(q-1)n$ and require $\dim R_j\le B$ for $0\le j\le L+1$, with $B$ a fixed polynomial in $N$. Call this the graded test. For convenience ignore the trivial case $n=0$. The following calculation either verifies the bound or stops at the first violation, in polynomial time even upon failure.

Write $U$ for the span of the variables $T,Y_i$. Start with $R_0=k$ for a feasible comparison. Given all previous pieces and variable multiplications, take $U\otimes R_{j-1}$ and factor out
$$
 X\otimes (Z w)-Z\otimes (X w),\qquad X,Z\in U,\quad w\in R_{j-2},
$$
and the images of the given homogeneous generators of degree exactly $j$. Omit the commutation relations at $j=1$. Use a basis for each displayed argument. A generator monomial is evaluated by saving its first variable and evaluating the rest by the stored maps. The resulting quotient is $R_j$. Indeed in a product of $j$ variables, swaps past the first place already hold on the shorter suffix, and the displayed relations implement the missing first swap. All multiples of earlier generators vanish since a positive-degree multiplier can be moved to the front. This constructs a well-defined inverse from homogeneous monomials modulo the ideal. The quotient also supplies all variable maps $R_{j-1}\to R_j$. The working generators number at most $(n+1)B$ at each accepted input step. This is a graded version of computing multiplication by variables in a quotient algebra, with an explicit dimension cutoff.

Multiplication by $T$ from $R_L$ to $R_{L+1}$ is onto. Any monomial without $T$ of degree $L+1$ has an exponent at least $q$, so the field relations supply a factor $T$. On the dual of $R_{L+1}$ impose successively
$$
 M_i^*\lambda=c_i M_T^*\lambda,\qquad c_i\in k,
$$
where $M_i,M_T$ are multiplication by $Y_i,T$ from $R_L$. Retain all nonzero solution spaces, branching over the $q$ choices for each next coordinate. For a fixed parent the children are in direct sum. Indeed from $\sum_c\lambda_c=0$ apply $M_i^*$ and use injectivity of $M_T^*$ to get $\sum_c c\lambda_c=0$, then iterate and use Vandermonde. Thus at most $B$ active branches are present at any level. Evaluation at any genuine image is a nonzero functional since $T^{L+1}$ takes value one. It follows that the surviving tuples contain every true image. Filter them by actual TI vector pins. This avoids any assumption of completeness of the polynomial consequences.

When the graded test passes for a source vector, pin its image to itself at the next source step. Add the equations $y=v$ to the source relations. For a cross-comparison enumerate the corresponding list using its own graded calculation, choose any feasible image $w$, and add $y=w$. Left composition by a true surviving comparison takes $v$ to $w$, proving the required identification of restrictions. The source child is the point stabilizer of $v$.

### A bound using one low degree

Let $h_a$ be the dimension in degree $a$ of $k[T,Y]/(I,T)$ for a fixed positive $a$. It can be computed in this degree alone by eliminating homogeneous relations. In particular it counts degree-$a$ monomials independent modulo the available top forms, after setting $T=0$. Then in **every** degree $j$,
$$
 \dim R_j \le
 \left(\sum_{r=0}^{a-1}n^r\right)
 \exp\left((q-1)\max(1,a!h_a)^{1/a}\right).
 \tag{1}
$$

To prove this, first $\dim R_j\le \dim R_{j-1}+\dim(R_j/TR_{j-1})$. Hence it suffices to bound the total dimension of $k[T,Y]/(I,T)$. Choose a monomial order. In any degree the monomials which do not lead elements of the ideal form a basis, by row reduction. Such monomials are closed under divisors because a leading term remains leading after multiplication by a monomial. Their exponents are below $q$ by the field relations. On a support of size $t$ every $a$-subset must give one of at most $h_a$ allowed squarefree monomials. Order that support in all $t!$ ways, separating consecutive groups of $a$ indices and a final group of size $r<a$. Each whole group has at most $a!h_a$ ordered choices, and the last at most $n^r$. Dropping disjointness only increases this bound. Multiply by $(q-1)^t$ for the exponents, divide by $t!$, and sum in $t$. This proves (1).

In particular $h_a=O((\log(N+2))^a)$ suffices with a suitable polynomial cutoff. No assumption on a monomial order in the target is required. A different sufficient condition is that, in some source coordinates, the graph whose edges are the allowed distinct pairs at degree two has an ordering with at most $s=O(\log N)$ later neighbors per vertex. Indeed each support is a clique. For each possible first vertex there are at most $(q-1)q^s$ exponent choices including that vertex. This gives the uniform bound $1+n(q-1)q^s$. Only the graded test needs to be run, even if the favorable coordinates are unknown.

## 3. Splitting an image by its common eigenspaces

Even if the graded test fails, compute
$$
 \mathcal E=\{S\in\operatorname{End}(W): (Sy)_i y_j-(Sy)_j y_i\in J\ \text{for all } i,j\}.
$$
This is a linear system in $S$, since $2b\le d$. Every genuine image is a common eigenvector over $k$ for this space of operators. The operators need not commute. To find all their simultaneous eigenspaces, start from $W$ and for each successive basis operator intersect the remaining spaces with its eigenspaces for all eigenvalues in $k$. Keep nonzero intersections. Distinct eigenvalues split each parent into a direct sum of children within it, possibly spanning only a proper subspace. The number of surviving spaces never exceeds $n$.

The source vector $v$ lies in one of these simultaneous eigenspaces, say $F$. For any genuine comparison $u$ the cross operator space is $a\mathcal E a^{-1}$ by the substitution of Section 1, since the vanishing equation is the exterior product of $Sy$ and $y$. Thus the cross list of spaces is exactly the image of the source list under $a$. In particular $aF$ is the unique space on the cross list containing the image $av$.

At the source require $y\in F$. In the equations this adds only the linear functionals annihilating $F$ applied to $y$. In TI this is implemented by the **subspace pin** $\rho(f)F=F$. These conditions are equivalent on the current genuine comparisons because they permute the whole list of eigenspaces. In a cross-comparison try each space $F'$ on its list with the pin $\rho(f)F=F'$, retaining all earlier constraints. Exactly the feasible class images pass. Add $y\in F'$ to the equations for a chosen feasible class. The subspace pin and these equations again agree on genuine solutions. Left composition by a surviving comparison identifies the two sets of added equations. No test asking TI whether a vector can belong to an arbitrary subspace has been assumed.

Here is an explicit sufficient condition for detecting classes. Suppose $y$ is forced into a direct sum of known or unknown ambient spaces $W_i$ in the sense that its linear relations cutting out that sum belong to $J$. Suppose also that products of coordinates from distinct summands belong to $J$. Then every summand projection, extended by zero on a complement, belongs to $\mathcal E$. Indeed the cross products give the required minors, including those with the complement by multiplying the linear relations. Thus the selected class is contained in one summand. For powers of vectors this condition can hold in a tensor power even when there is no such direct sum on the original points.

### A dimension criterion from coordinatewise products

The following explains when a nontrivial split must occur, without requiring a supplied partition. It uses an extra exactness hypothesis for this explanation only. Take a vector with orbit $\mathcal O=Gv$ on the source, and use the probe $v^{\otimes s}$. Write $C$ for the space of linear functions on the original orbit, viewed as a code in $k^{\mathcal O}$. Write $C^s$ for the span of products of $s$ members under coordinatewise multiplication. Its dimension is the rank of the list of tensor powers of orbit points, by transposing the coordinate matrix. This powers-to-codes step is related to the method of [Li and Liu](https://arxiv.org/abs/2606.24349). Ordered tensor powers work here without a restriction on the characteristic.

Suppose the current relations capture every homogeneous identity of degree $2s$ in the image coordinates of the original probe that holds on $\mathcal O$. If
$$
 \dim C^s < s(\dim C-1)+1,
 \tag{2}
$$
then the eigenspace step on the power strictly shrinks the genuine source group. To see this, the multiplier space $\operatorname{St}(C^i)=\{z:zC^i\subset C^i\}$ increases with $i$ since $C^{i+1}=C^i C$. If the last multiplier space were just the constants then all earlier ones would be too. Iterating the [code Kneser inequality of Mirandola and Zémor, Theorem 3.3](https://arxiv.org/pdf/1501.06419),
$$
 \dim C^i\ge\dim C^{i-1}+\dim C-\dim\operatorname{St}(C^i),
$$
would contradict (2). Take a nonconstant multiplier $z$. Multiplication by $z$ on $C^s$ acts dually on its evaluation vectors by their individual values $z(x)$. These vectors identify with $x^{\otimes s}$ in their span. Extend the dual map to the whole tensor space. Its eigenvector minors are identities of degree $2s$, so it belongs to the computed operator space by hypothesis. Two orbit points have different eigenvalues. Hence the class containing the identity image misses some genuine image and its stabilizer is proper.

The proof of the algorithm uses the actual computed operators, even when the identities are incomplete. A rank inequality alone on a possibly inexact relaxation is not substituted for (2).

## 4. Exhaustion and the determinant calculation

Use the chosen fixed list of probes, degree and size bounds. On the source, take any applicable step in Sections 2 or 3 whose added equations strictly enlarge $J$ after closure. Repeat until none is available. The number of strict steps is bounded by the dimension of the polynomial space of degree at most $d$ in the original variables. The extra TI spaces never enter this variable count.

**Order independence.** Each update, defined to do nothing when its test fails, is monotone for inclusion of closed source relation spaces admitting the identity. In Section 2 passing the graded cutoff persists when $J$ increases, since the homogeneous ideal increases. The equations added are always $y=v$. In Section 3 the operator space increases, so its common eigenspace containing $v$ decreases. Thus the equations for containment increase. Truncated closure itself is monotone. Any terminal relation space containing the initial relations consequently contains every iterate, by induction. Applying this to two terminal runs in both directions proves equality. In particular the terminal space is at least as strong as that obtained by any prescribed sequence of these steps.

**Completing the cross and self choices.** First ask ordinary TI, returning the empty set on failure. Follow the source sequence on the cross-comparison. Every feasible prefix with its chosen target pins is a left coset in the sense $uG$ of the corresponding source subgroup. At each step the cross test is available by the identification proved for the equations. Choose one feasible next image by TI and continue. For each source stage separately enumerate the entire set of feasible next images of the current source stabilizer and complete each one once, following the same remaining steps. In these runs the target may be the source tensor with earlier nonidentity images. All subgroup choices for the source chain itself use identity images.

Each next value corresponds to a coset of the child stabilizer. Hence one lift per feasible source value, together with the child group, generates the parent group by coset decomposition. We need only the determinant images of these lifts and the terminal subgroup. At the end this takes one completed base comparison, one completed comparison for every next source value at every stage and the terminal source self-comparison. There are polynomially many. If an exact determinant calculation is available on these terminal restricted comparisons, one can thus recover the source determinant group by taking the subgroup generated by the returned self values, then multiply by one returned base triple. The same construction gives witnesses if terminal witnesses are available, by composing the lifts and inverses in the group of triples, which has at most $(q-1)^3$ elements.

**An automatic success test.** If the terminal source equations include every entry of $f-I$ then the terminal label action is trivial. This can be checked by linear algebra. In each terminal comparison the transported equations therefore fix every entry of $f$ to a known scalar, found by reducing its linear polynomial modulo the relation space against the constant 1. The restrictions used here were all on the label action, so after that map has been fixed the remaining two maps are unrestricted except for the original pencil comparison. The algorithm now finishes as follows.

In a basis $v_j$ put $A_j=A(v_j)$ and $B_j=B(fv_j)$. Solve the linear equations
$$
 R=\{(s,t):tA_j=A_js\ \forall j\},\qquad M=\{(g,h):hA_j=B_jg\ \forall j\}.
$$
The first is a unital algebra with componentwise multiplication and $M=P_0R$ for some invertible $P_0$ by feasibility. Compute the radical $I$ and matrix factors of $R/I=\prod_l \operatorname{Mat}_{d_l}(E_l)$ by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495), deterministic in fixed characteristic. For each factor choose an $E_l$-basis $u_i$ of $(M/MI)e_{11}$ in that factor. The sum of $u_i e_{1i}$ over indices and factors generates the right regular module $M/MI$ by multiplication by matrix units. Lift to $P\in M$. Since $M/PR=(M/PR)I$, nilpotence gives $M=PR$. Thus $P=P_0r$ with $rR=R$, so $P$ is invertible.

Let $a_l,b_l$ be the multiplicities of the simple column module of factor $l$ on the two spaces $X,Y$. Compute them on the filtration by powers of $I$ by summing the $E_l$-dimensions of the images of the left $e_{11}$ on the graded pieces. Determinants multiply on the filtration. The determinant on a column module over $k$ is the norm of its field determinant, by splitting into field embeddings. Every norm occurs by cyclicity, and every quotient unit lifts through the nilpotent ideal. Thus the additional determinant subgroup is generated by $(1,z^{a_l},z^{b_l})$ over $l$ and $z\in k^\times$. For witnesses, a norm preimage can be found deterministically over fixed $k$. For a field $E_l$ put $m=|E_l^\times|$. For each prime $\ell\mid q-1$ write $m=\ell^u r$ with $\ell\nmid r$. Starting at $1$, find a nonidentity $\ell$th root and then successively take $\ell$th roots in $E_l$ until obtaining order $\ell^u$. Such roots exist by cyclicity and the degrees are bounded, so deterministic polynomial factorization in fixed characteristic suffices. Its norm generates the $\ell$-part of $k^\times$. Combining these generators and trying powers in the fixed field gives any prescribed norm. Lift the corresponding diagonal units in the matrix factors and compose with $P$.

More generally one may check for a trivial label action by the linear equations even before exhaustion. Alternatively, once all remaining source symmetries preserve a known flag, one can continue with ordinary TI tests on that flag. Retain the existing pins. Subsequent label pins still leave the same two-mode calculation after fixing $f$. The theorem gives a reduction to smaller restricted comparisons whenever the direct success test is inconclusive.

## 5. Generating probes and class pins without choosing a special source basis

One can apply both calculations **before** any transporter is known to a system defined on either endpoint individually. Take polynomially many systems of bounded degree in polynomially many variables. Specify a vector $y$ of bounded-degree polynomials on each. Require that each comparison induce an invertible linear substitution carrying the two spans of equations onto one another and transporting $y$ by the indicated word action on the labels. Use the truncated closure in those variables with degree at least twice the output degree and at least the initial equation degrees.

* If the graded test passes, compute the full candidate set by the dual calculation of Section 2, **without** filtering by TI. The entire list is carried to the other endpoint's list. Indeed the defining condition is the existence of a nonzero functional satisfying $M_Z^*\lambda=Z(1,c)M_T^*\lambda$ for every linear form $Z$ on the homogenized variables. This transforms by the given linear change on the output. Even spurious tuples in this finite list can thus be matched safely.
* Independently compute the simultaneous eigenspace list of Section 3 on each endpoint. Again the entire list is transported by every comparison. This is true even if most spaces contain no actual output point.

Pin list members individually. For each next source member try every target member by ordinary TI, with earlier pins retained. The source chain argument of Section 4 applies since the lists are permuted. These are fixed polynomial lists, so this adds only polynomially many stages. For the subsequent transporter calculation include a point pin as its image equations and a subspace pin as the equations requiring its basis to map into the matching subspace of the same dimension. These equations transform under left composition as required. One may also include basis vectors of the computed source spaces as additional probes. The order-independence assertion of Section 4 applies to the two transporter steps with fixed probe list after this preliminary construction.

## 6. An exponential jump between the two steps

Let $V=\bigoplus_{i=1}^m U_i$ with $\dim U_i=t$ and use the pencil $A(v):k^m\to V$ whose $i$th column is $v_i\in U_i\subset V$. The tensor is concise. Allow arbitrary independent bases on the three modes at both endpoints.

The rank-one labels are exactly the nonzero vectors in the union of the summands. Every linear subspace contained in that union lies in one summand, since the sum of nonzero vectors in distinct summands leaves the union. Therefore every label action permutes the summands. Conversely every permutation with arbitrary invertible component maps is realized by taking the corresponding permutation on $k^m$ and the same label map on the output. The orbit of a single nonzero vector of $U_i$ has $m(q^t-1)$ possible values spanning all $mt$ dimensions.

Take the variable $x\in V$ with equations the two-by-two minors of $A(x)$ and output $y=x$. Under any comparison $x\mapsto f x$ carries these equations to invertible linear combinations by taking second exterior powers in the other two spaces. In the displayed coordinates all pair products of coordinates from distinct summands occur as minors. The computed operators contain the summand projections. Every nonzero vector inside a summand is a genuine solution, forcing each operator to be scalar on each summand by testing sums of basis vectors. Thus the list of Section 5 is **exactly the hidden summands**.

The same relations hold in the transporter calculation for a nonzero probe $v$ in $U_i$. In self coordinates, for $d\ge4$ the equations imply $A(y)=h A(v)g^{-1}$ for $y=fv$ by multiplication with the inverse variables and the inverse identities. The right side is formally an outer product. Every two-by-two minor of $A(y)$ therefore belongs to $J$. Indeed replace one entry of a product at a time by the corresponding quadratic expression. The entry difference has degree at most two and already belongs to $J$, so the final multiplication needs degree at most four.

For $t=O(\log N)$ the graded test with $a_0=2$ succeeds with a polynomial cutoff. Modulo $T$ all monomials use at most one summand and each exponent is below $q$, so the total bound is $1+m(q^t-1)$. For $t$ growing faster than $\log N$ the true image count defeats every fixed polynomial bound on the graded test for that probe, since Section 2 bounds the number of values by the cutoff. Nevertheless the eigenspace calculation of Section 5 recovers the summands in both regimes.

After all summands are pinned as spaces the label action is the full product of the general linear groups. For a terminal comparison choose any isomorphism between each pair of matched summands. Their direct sum is feasible since any other such map differs by the full product on the source. For the source group take one diagonal generator of the determinant in each summand and use the two-mode calculation of Section 4 to lift it. This suffices together with the subgroup fixing the whole label. Indeed the product of special-linear groups is generated by elementary additions. Each has a lift with all three determinants one by raising an arbitrary lift to a power that is one modulo the characteristic and zero modulo $q-1$. Elimination by row additions gives the generation statement, since signed swaps and reciprocal diagonal scalings are products of row additions. Thus the reductions with this elementary completion give exact joint recovery throughout the example even when the fraction of candidate vectors in the ambient space is exponentially small. The preliminary step requires neither enumeration of the rank-one labels nor even a single known vector in a summand.
