# Four quadratic forms in characteristic two and the complementary symmetric format

Let $q$ be a power of two and $n\ge5$. For four quadratic forms in $n$ variables write $Q(x)=\sum_{i=1}^4 x_i Q_i$ and let $B(x)$ be the alternating polar matrix. We compare by determinant-one changes on the variables and on the four coefficients.

**Theorem.** There is an invariant open set with exceptional density $O(n^{15}/q)$ on which decision, exact transporter counting and recovery of a transporter when one exists are deterministic polynomial-time problems in $n,\log q$. A source in this set can be compared with an arbitrary target. The same conclusion holds for symmetric bilinear matrices with $\binom{n+1}2-4$ slices, including the rank-deficient inputs in the exceptional bound.

This uses quadratic forms as the true dual of symmetric bilinear matrices. Polarization alone loses diagonal coefficients. We use the polar pencil to restrict the possible transformations and test the entire quadratic pencil at the end.

## 1. Intrinsic points

Use the following schemes in the coefficient space $\mathbf P^3$ over an algebraic closure.

* In odd dimension use the submaximal Pfaffians of $B$, imposing corank at least three.
* In even dimension let $P(B)$ be the alternating Pfaffian adjugate whose off-diagonal entries are the Pfaffians after deleting two indices. Use the equations
$$
\operatorname{Pf}(B)=0,\qquad Q(x)(P(B)e_j)=0\quad(1\le j\le n).
$$

On the Pfaffian hypersurface the columns pair to zero since $BP(B)=\operatorname{Pf}(B)I$. Thus evaluation of the quadratic on their combinations is additive with squared coefficients. The Pfaffian adjugate transforms by inverse congruence and a determinant factor, as follows first on invertible matrices and then by polynomial identity. This proves intrinsic invariance of the equations as an ideal. In odd size use the usual exterior minors transformation of the submaximal Pfaffians, also obtained from the coefficients of the Pfaffian after adjoining one row and column.

At the expected rank the conditions in the space of individual quadratics are smooth of codimension three. In odd size eliminate an invertible principal block by alternating congruence. The remaining three alternating entries on the three-dimensional kernel give local equations. In even size the remaining block has size two. Its one alternating entry cuts the Pfaffian equation. Modulo this equation the adjugate columns include a local basis for the radical by the invertible block minor. Vanishing of the restricted quadratic then imposes its two diagonal coefficients independently. The next worse rank costs at least ten in odd size and six in even size, since alternating forms with radical of dimension at least $r$ have codimension $\binom r2$ for the possible exact parities, by choosing the kernel and a form on the quotient.

At fixed $x$ the pencil value and three affine derivatives are independent parameters. At expected rank the three normal derivatives therefore form an arbitrary three by three matrix. Failure of transversality costs four conditions including membership. Varying $x$ costs three. Thus outside a proper closed set all points are simple of expected rank and the scheme is finite.

## 2. A projective frame

A frame here means five ordered points of which every four are linearly independent in homogeneous coordinates. We exhibit five transverse points, with no requirement on the rest of the witness pencil.

In odd size start with five variables and the alternating pentagon whose cyclic edge entries are $z_i$, on the hyperplane $\sum z_i=0$. Its submaximal Pfaffians are the products of disjoint edges. The five points supported on consecutive pairs with entries one are a frame, since deleting one edge of the cycle leaves a spanning tree. Each such point is simple since the three remaining coordinates are each killed by a product with a nonzero disjoint edge. Use any quadratic lifts of these matrices.

In even size start with four variables and five linear forms $L_i$ with sole relation $\sum L_i=0$. Take the pencil
$$
\sum_{i\bmod 5} z_i L_iL_{i+1},\qquad \sum h_i z_i=0
$$
with distinct nonzero $h_i$ over the algebraic closure. The points $e_i/h_i+e_{i+1}/h_{i+1}$ again form a frame. Each corresponding form is a product with common factor $L_{i+1}$. Its radical is cut out by $L_{i+1}=0$ and $L_{i+2}=(h_{i+1}/h_i)L_i$. On that plane set $a=L_i$, $c=L_{i+3}$ and $d=L_{i+4}=c+(1+h_{i+1}/h_i)a$. The three remaining edges give nonzero multiples of $ac,cd,da$, a basis of binary quadratics. The two active edges restrict to zero. Restriction therefore identifies the tangent directions of the parameter space with the three normal directions. Indeed differentiating a change of radical basis adds only polar pairings with radical vectors, which vanish. This proves transversality.

Add hyperbolic pairs multiplied by a linear form avoiding the five points to increase dimension by two at a time. The local Schur equations are unchanged. The five transverse points lift simultaneously under formal perturbation by the invertible Jacobians. Hence the frame incidence dominates parameter space.

## 3. Uniform degree estimates

Write $m$ for the dimension of the affine coefficient space. In a common affine chart containing the five witness points there are fifteen point coordinates. The component through that transverse tuple is smooth there, has dimension $m$ and dominates the coefficient space. Compactify the fifteen coordinates together in $\mathbf P^{15}$. On the affine cone over this closure the degree is at most $(2n)^{15}$. Indeed homogenize in point coordinates only. Each equation has joint degree at most $2n$ (degree at most $n$ in each group), and the component meeting the original open has codimension fifteen. Apply the component form of Bézout, or intersect successively with fifteen general linear combinations retaining the component along its generic point.

The boundary where the homogenizing coordinate or one of the five frame determinants vanishes is cut out by a polynomial of degree at most 21, homogenizing each determinant. It is proper on the chosen component. The projective closure maps onto parameter space by properness. Thus any parameter lacking a frame belongs to the projection of that boundary. This image has dimension at most $m-1$ and degree at most $21(2n)^{15}$ by linear projection of its cone. Here take the closure of the nonzero cone so the vertex adds no unrelated parameters.

For failure of transversality use four affine charts for a single point. The expected-rank contact locus is irreducible of codimension four before projection. Indeed the radical and the nondegenerate quotient polar form vary in an irreducible family, with free quadratic lifts subject in even size to the two linear restrictions. Over it the derivative condition is the irreducible singular-matrix condition in independent normal coordinates. Its closure is a component of the incidence equations and all three-row Jacobian minors, of joint degree at most $6n$ per equation. The same component bound gives degree at most $(6n)^4$ on each chart. The lower-rank locus, when nonempty, is irreducible by the kernel description and has codimension ten or six before projection. Pfaffian equations give degree at most $(2n)^{10}$. Projecting these loci therefore adds only $O(n^{10})$. All estimates hold over the algebraic closure. Slicing by field values of coordinates bounds rational points of a variety of dimension $h$ and degree $\delta$ by $\delta q^h$, even for geometric components.

## 4. Scalar endomorphisms of the polar pencil

Impose the further open condition that the pairs $XB_i=B_iY$ for all four coefficients are exactly the common scalars. Failure costs the zero set of a nonzero minor of degree $2n^2-1$. Here are witnesses.

For $n=2k+1$ use two alternating path matrices on the odd and even edges respectively of the path on $2k+1$ vertices. Their generic pencil kernel is the line with odd coordinates $y^k,xy^{k-1},\ldots,x^k$ and even coordinates zero, by the consecutive row relations. Thus $Y$ and $X^{\mathsf T}$ preserve every line of an irreducible curve spanning the odd coordinate space. A finite union of eigenspaces can contain it only if one eigenspace contains it. Take a permuted second pair with odd space consisting of the old even coordinates plus one old odd coordinate. For each matrix the scalar values agree on the overlap, and the intertwining equations equate the two matrices' scalars.

For $n=2k\ge6$ take the first alternating form block diagonal with blocks $J$ exchanging the two coordinates, the second with distinct multiples of $J$. Then $Y$ commutes with each $B_1^{-1}B_i$, so is block diagonal. Put off-diagonal blocks $J$ along a connected chain in the third form, forcing equal blocks of $Y$. Put $JE_{12}$ and $JE_{21}$ in two different upper block positions of the fourth form, with transposes below. The common block commutes with both matrix units and is scalar.

Combining the conditions proves the density estimate. We may also require the four forms independent, by a single minor bound on failure. The open conditions themselves are invariant and use all relevant minors.

## 5. Comparison, counting and extraction

The finite point schemes on the open set have degree $O(n^3)$ by Bézout. They can be represented by their affine coordinate algebras on the four disjoint charts given by setting the first nonzero coordinate to one and all previous coordinates to zero. After transversality these rings are reduced. One can first reject any bad rank or contact via emptiness tests on the original four ordinary affine charts, using the equations above. At lower rank include the separate rank tests. Existence of a frame is then tested in the fivefold algebra. These fixed-variable polynomial operations have polynomial field cost by the fixed-variable Gröbner degree bound and linear algebra on bounded-degree multiples. Pfaffians themselves may be obtained by alternating elimination over the rational function field or interpolation over a field with more than $n$ elements using the four parameter variables. For the ideal calculations one may use the degree bound for ideal membership as well as the basis degree bound, avoiding any assumption on a particular pivot strategy.

For source and target take five copies of each finite algebra and tensor all ten together. It represents ordered pairs of geometric five-tuples. Restrict to frames. Every zero test splits the current algebra into the kernel and image of multiplication by the element tested, complementary ideals in a finite étale algebra. Invert only on the unit part. The total ranks of live factors never exceed the initial polynomial rank. Thus linear algebra works separately on all factors without finding their geometric points.

The two frames determine one projectivity $P$ from target to source. Use the first four points as bases and adjust the diagonal ratios by the fifth point. Normalize the first nonzero entry to one and impose $z^q=z$ on each entry. Write $M=B(Px)$ and let $N$ be the target polar pencil. Solve $A M=N Y$ linearly. Any invertible solution makes the solution space one-dimensional by the scalar endomorphism condition. Require a one-dimensional space with an invertible normalized generator $(A_0,Y_0)$. Require moreover
$$
Q(Px)(A_0^{\mathsf T}v)=\mu Q_{\rm target}(x)(v)
$$
as a full polynomial identity for a nonzero scalar $\mu$. All normalized quantities use fixed pivot rules, so are rational on every retained geometric point. Every true solution must pass these tests, since polarization gives the strict pair with first entry proportional to the variable transformation in the displayed convention.

The two special-linear conditions for $A=\lambda A_0$ and $C^{\mathsf T}=\mu^{-1}\lambda^{-2}P$ are
$$
\lambda^n=(\det A_0)^{-1},\qquad \lambda^8=\mu^{-4}\det P .
$$
Eighth powering is bijective over the base field. Apply inverse Frobenius three times and check the first equation. Thus each accepted projectivity gives exactly one rational transporter. To recover one matrix $P$ from a nonempty surviving algebra, split each entry into its binary coordinates by trace against a dual basis of $\mathbf F_q/\mathbf F_2$, retaining any nonzero factor after each test. Each trace is a sum of successive squares. This selects actual rational entries without factoring. The remaining matrices follow by base-field linear algebra.

Let $r$ be the rank of the surviving algebra and $s$ the rank of the target fivefold algebra restricted to frames. The exact number of rational transporters is $r/s$. Indeed the ranks count geometric tuples, and each accepted rational projectivity pairs every target frame with exactly its source image. The converse follows from uniqueness of the projectivity. In particular counting repeated frames does not inflate the answer.

## 6. Passing to the complementary format

Let $W$ be the $D=\binom{n+1}2$ dimensional space of symmetric matrices. The dual of this space identifies with quadratics by evaluation on $vv^{\mathsf T}$, since those matrices span and the monomial coefficients give all dual coordinates. Fix a volume on $W$. A full-rank ordered $(D-4)$-tuple determines a decomposable exterior vector. Its contraction with the volume gives a four-vector in the dual, specifying a volume-normalized basis of its annihilator up to $\mathrm{SL}_4$. Congruence by $A$ on $W$ has determinant $(\det A)^{n+1}$, as seen on diagonals and elementary generators. Thus the correspondence is equivariant for the special group with the contragredient action on the dual.

For full-rank inputs each allowed first transformation determines the slice change uniquely on either side. The exterior equality says exactly that this change has determinant one. This preserves transporter counts and recovers the original slice change by linear algebra. Uniform full-rank input induces a uniform nonzero decomposable exterior vector since all fibers have the same size. The four-form estimate therefore transfers by conditioning on full rank. Rank failure for the complementary format is at most $\sum_{i=0}^{D-5} q^{i-D}$, absorbed in the stated bound.

Background for degree and elimination bounds includes J. Heintz, *Definability and fast quantifier elimination in algebraically closed fields*, T. W. Dubé, *The structure of polynomial ideals and Gröbner bases*, and G. Hermann, *Die Frage der endlich vielen Schritte in der Theorie der Polynomideale*. The comparison on finite point algebras develops the method of *Four symmetric slices in arbitrary characteristic*. All statements are for the specified open set. The density estimate becomes informative for sufficiently large fields.
