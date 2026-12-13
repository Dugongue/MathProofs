# Common junctions on two quadrics and the six-variable boundary

Let $K$ be a number field. For $m$ distinct marked $K$-points of a projective variety, a common junction is a further $K$-point joined to each of the marks by a line on the variety. Let $J_m(n)$ ask for such a junction on the intersection of two quadrics in $n$ variables. Let $P_6$ ask whether a smooth complete intersection of two quadrics in $\mathbb P^5$ has a $K$-point.

**Theorem.** Using the arithmetic theorems listed in Section 3, including Wei's recent preprint, set

$$
 b(m)=
 \begin{cases}
 10 & m=2,\\
 2m+7 & m=1\text{ or }m\ge3 .
 \end{cases}
$$

1. For $n>b(m)$ the problem $J_m(n)$ is decidable, uniformly in the input. This includes singular intersections.
2. At $n=b(m)$ the problem is computably many-one equivalent to $P_6$, even with the input restricted to smooth complete intersections. The lower reduction preserves existence of local points as well, in the sense that a local point on the six-variable intersection is equivalent to a local junction.

In particular the rational line distance test $d(p,q)\le2$ on a pair of quadrics is decidable for $n\ge11$, and in ten variables is equivalent to $P_6$. For distinct marks on a line one can use any third point on it. For a single mark this gives a decision procedure for a line through the mark when $n\ge10$ and the same arithmetic equivalence in nine variables. The theorem makes no undecidability assertion about $P_6$.

## 1. Removing the marked points

Write $B_1,B_2$ for the symmetric polar forms of the two quadrics. For marks represented by $p_i$ put

$$
 H=\{x:B_j(p_i,x)=0\ \text{for every }i,j\}.
$$

Then $\dim H\ge n-2m$. By expansion on each joining line the problem asks for a nonzero common zero of the restricted forms on $H$, excluding the projective marks themselves.

Every mark lying in $\mathbb P(H)$ belongs to the common radical of the two restrictions. If this radical has dimension at least two, it supplies infinitely many projective solutions. If it is a line whose projective point is unmarked, use that point. If it is a line representing a mark, pass to the quotient by that line. Both forms descend and a nonzero common zero on the quotient is necessary and sufficient. No other mark can lie in $\mathbb P(H)$ in this case. With zero common radical no exclusions remain.

For $m=2$ a mark lies in $\mathbb P(H)$ only when the two marks are already joined by a line, a positive case. Thus the unresolved test uses at least $n-4$ variables for $m=2$, and at least $n-2m-1$ otherwise.

## 2. Arbitrary pairs in at least six variables

We show that for a pair in $N\ge6$ variables testing a nonzero common zero is decidable except possibly for a smooth complete intersection with $N=6$.

Dependent equations reduce to one quadratic form, decidable by Hasse–Minkowski. For independent equations with matrices $A,B$, first suppose $\det(A+tB)$ vanishes identically. Over $K(t)$ choose a nonzero vector $w$ in the kernel. Differentiating $w^{\mathsf T}(A+tB)w=0$ gives $w^{\mathsf T}Bw=0$, since both terms involving $w'$ vanish. Hence both forms vanish at $w$, and a rational specialization avoiding poles and the zero vector suffices.

Now the binary determinant is nonzero. A pencil member of corank $r$ gives a determinant root of multiplicity at least $r$ by multilinearity. If some geometric member has rank at most two, it is unique since $2(N-2)>N$. It is therefore defined over $K$. Its rational zero locus is a union of linear subspaces over $K$ or just the radical, by the classification of binary quadratic forms. Restrict the remaining equation to each subspace and solve a single quadric.

We can now assume every geometric pencil member has rank at least three. The quadrics have no common factor and cut out a complete intersection $Z$. A singular point lies in the projective kernel of a singular member, and conversely a point of $Z$ in such a kernel is singular. A rational singular point must arise from a rational member since the relation between the gradients can be chosen over $K$. Test the finitely many rational determinant roots, restricting the other quadric to the corresponding kernel. A positive answer finishes the test.

We check geometric integrality in all remaining cases. Kernels of members of rank at least four have projective dimension at most $N-5$. For rank three the dimension is $N-4$, but intersection with the other quadric drops the dimension by one unless the whole kernel is totally isotropic for it. Choose a nonsingular pencil member $B_0$ as the other quadric. Total isotropy of a space of dimension $N-3$ is impossible for $N>6$. For $N=6$ such a space $L$ satisfies $L=L^{\perp_{B_0}}$. If $R$ is the rank-three member, $B_0^{-1}R$ has image and kernel both equal to $L$. It is square-zero, so $\det(R+tB_0)=t^6\det B_0$. Thus the determinant has only one geometric root, rational, and the rational kernel already gives solutions.

Consequently the singular locus has dimension at most $N-5$, of codimension at least two in $Z$. The complete intersection is normal over the algebraic closure by Serre's criterion and connected by projective complete-intersection connectedness. Hence it is geometrically integral. It cannot be a cone, since a vertex would be in the common radical, excluded by the nonsingular pencil member. These steps are effective by polynomial arithmetic, linear algebra and the Jacobian test.

## 3. The arithmetic decision

Take a smooth projective resolution $Y\to Z$ which is an isomorphism over the smooth locus. The preceding singular-point test has already given a negative answer for that locus of singularities. Thus $Y(K)\ne\varnothing$ if and only if $Z(K)\ne\varnothing$. A resolution is effective in characteristic zero. Alternatively enumerate equations for smooth projective varieties with a projective graph in a product mapping to $Z$, and check for an isomorphism above the smooth open using affine covers and explicit inverse formulas. The search terminates by resolution of singularities.

The following results apply to smooth proper models of the geometrically integral non-conical intersections remaining here.

* For $N\ge9$ use the Hasse principle of Colliot-Thélène, Sansuc and Swinnerton-Dyer, Theorem A(ii), as recalled in [Wei's introduction](https://arxiv.org/pdf/2612.12782#page=1).
* For $N=8$ use [Molyakov's Hasse principle](https://doi.org/10.1007/s00209-025-03737-3).
* For $N=7$ use the Hasse principle in [Wei, Theorem 1.1](https://arxiv.org/pdf/2612.12782#page=2).
* For $N=6$ with $Z$ singular use weak approximation with the Brauer–Manin obstruction in [Wei, Theorem 1.2](https://arxiv.org/pdf/2612.12782#page=2). In particular nonemptiness of the Brauer–Manin set implies a rational point.

In the Hasse cases run two searches in parallel. Enumerate $K$-points, and search for a place with no local point on $Y$. At a real place use real quantifier elimination. At a finite place enumerate exponents and test for primitive solutions to the projective equations modulo powers of the prime after clearing denominators. Failure of local solubility is detected at some finite stage by compactness. This proves termination, and the next section explains the corresponding negative search in the Brauer–Manin case. When $N=6$ and $Z$ is smooth, retain this exact instance of $P_6$.

## 4. A negative search for the Brauer–Manin obstruction

Here are details to avoid requiring an algorithm that computes the entire Brauer group. For a smooth projective $Y/K$, emptiness of $Y(\mathbb A_K)^{\mathrm{Br}}$ is semidecidable.

Enumerate finite lists of Azumaya algebras on $Y$. This uses finite affine trivializations of their underlying vector bundles, structure constants and transition matrices. The equations for gluing, algebra identities and the isomorphism $A\otimes A^{\mathrm{op}}\to\operatorname{End}(A)$ are checkable on affine opens. By Gabber's theorem every Brauer class on this projective variety has such a representative. If the Brauer–Manin set is empty some finite list suffices by compactness of the adelic space and continuity of evaluation, as recalled in [Berg et al.](https://math.mit.edu/~poonen/papers/many_brauer.pdf).

For a given list choose a finite set of places containing the archimedean places outside which the algebras extend to a projective integral model. This is effective by clearing denominators in the data and in certificates of the cover and algebra identities. At all remaining places evaluations are zero by properness and the vanishing of the Brauer group of the ring of integers of a nonarchimedean local field.

At each of the finitely many places a degree-$a$ algebra has invariant among the multiples of $1/a$ modulo one. At real places only zero and $1/2$ can occur and at complex places only zero. Enumerate the finite tables of possible invariants satisfying reciprocity in each column. For every table search for one place where its row cannot occur.

Indeed, represent each prescribed invariant there by a fixed local central simple algebra $D$. At a finite place one can use the cyclic algebra of the unramified extension of degree $a$, Frobenius and an appropriate power of a uniformizer, by the local invariant formula. These data are computable to arbitrary precision by lifting a residue-field extension and its Frobenius via Hensel's lemma. At real places use split or Hamilton algebras. The row occurs precisely if the fibre product over $Y$ of the relative Severi–Brauer varieties for $A\otimes D^{\mathrm{op}}$ has a local point. Each of these varieties parametrizes right ideals of reduced dimension one, so existence in the fibre is equivalent to splitting. The test is projective, using the closed right-ideal equations in relative Grassmannians. To obtain an explicit embedding one may enumerate twists of each underlying vector bundle until its dual is generated by global sections, checking generation on affine charts. Dualizing the resulting surjection embeds the twisted bundle into a trivial bundle and leaves its relative Grassmannian unchanged. This gives ordinary Grassmannian coordinates and closed equations for the projective fibre product. The same compactness or real decision test as above detects a missing local row. All local coefficients used here can be taken algebraic, by choosing a polynomial lift of the separable residue-field generator and its conjugates.

If the ordinary adelic set is empty, the independent local search of Section 3 detects this. Otherwise, for a list obstructing all adelic points, every reciprocity table fails at some place because the choices at distinct places are independent and all omitted evaluations vanish. Dovetail the searches until an entire list is certified obstructing. Conversely such a certificate excludes all rational points by reciprocity. This proves the required negative semidecision.

## 5. The reverse reduction at the boundary

Start with two forms in six variables defining a smooth complete intersection. Their binary determinant has six distinct geometric roots. Recall the elementary criterion that a pair with a nonsingular pencil member is smooth exactly when its determinant has simple roots. For a corank-one member the derivative of the determinant in the other direction is a nonzero scalar times the other form evaluated on a kernel generator, by the adjugate formula. In higher corank the kernel has a geometric zero of the other form. In either case a multiple root is equivalent to a singular point on the intersection. An identically vanishing determinant would also give a singular point by the kernel argument in Section 2.

Add disjoint variable blocks to the two equations by direct sum. All new determinant roots will be simple and disjoint from each other and from the original roots. Consequently the enlarged intersection is smooth.

For $k\ge2$ take a block in $2k$ variables $a,z$ with forms

$$
 a^{\mathsf T}Ra+z^{\mathsf T}z,\qquad 2a^{\mathsf T}z,
$$

where $R$ is symmetric, invertible, with zero diagonal and simple spectrum. Such matrices are obtained by sums of two-dimensional blocks with off-diagonal entries one and, for odd $k$, one three-dimensional block with off-diagonal entries $1,1,2$. The latter has eigenvalues $-2,1+\sqrt3,1-\sqrt3$. Scale the blocks by nonzero rationals to separate all eigenvalues. The determinant in affine pencil parameter $t$ is $\det(R-t^2 I)$, with $2k$ simple roots. Further rational scaling avoids any prescribed finite list of roots. The $k$ coordinate marks in the $a$ block belong to the intersection and their simultaneous polar conditions set the entire block to zero.

For $m=2$ just add this block with $k=2$. The simultaneous polar subspace is the original six-dimensional space and all its projective solutions are unmarked. This gives $n=10$.

For $m=1$ or $m\ge3$ add a three-variable block

$$
 xz+y^2,\qquad xy+z^2,
$$

with mark $e_x$. Its pencil determinant is $-(1+t^3)/4$, and scaling the second form by a nonzero rational avoids collisions. The polar conditions leave exactly the $x$ axis. For $m\ge3$ also add the preceding $2k$ block with $k=m-1$. In both cases $n=2m+7$. The simultaneous polar space is the direct sum of the original six-dimensional space and $K e_x$. Its projective zeros other than $e_x$ project precisely to points of the original intersection, and any original solution gives a junction with $x=0$. All these arguments hold over extensions.

This proves the reverse reductions. For the forward many-one reductions, already decided cases may be sent to fixed smooth yes and no instances. For example take diagonal forms $\sum_i d_i X_i^2,\sum_i i d_i X_i^2$ with $1\le i\le6$. For a yes instance use $d_1=1,d_2=-2,d_3=1$ and all others one. For a no instance over a general number field one may instead use a pair of disjoint anisotropic ternary forms over a finite completion, one on each triple of variables, and take a sufficiently small perturbation over $K$ giving simple determinant roots. Local insolubility is open by compactness. Such an instance can be found by enumeration with the finite-place negative test. This completes the theorem.
