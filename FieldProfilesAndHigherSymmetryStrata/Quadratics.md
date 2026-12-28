# A quartic exceptional-set bound for four quadratics in characteristic two

Let $n\ge5$, let $q$ be a power of two and take four quadratic forms on an $n$-dimensional space. Write $Q(x)$ for their linear combination with four coefficients and $B(x)$ for its alternating polar matrix. This paper improves the exceptional probability in *Four quadratic forms in characteristic two and the complementary symmetric format* from $O(n^{15}/q)$ to $O(n^4/q)$. The previous comparison by projective frames is replaced by connected configurations. We retain deterministic decision, exact special-linear transporter counts and recovery of a transporter when one exists, in polynomial bit time.

**Theorem.** For a uniform source the exceptional probability is at most
$$
\frac{4(6n)^4+2n^2+3}{q}.
$$
The open condition is invariant and a good source can be compared to an arbitrary target. For the complementary format of symmetric bilinear matrices with $\binom{n+1}2-4$ slices the bound remains $O(n^4/q)$. This is a large-field estimate.

## 1. The point scheme and one degree bound for all bad ranks

Use the intrinsic scheme in $\mathbf P^3$ of the preceding paper. For odd $n$ impose the submaximal Pfaffians of $B$. For even $n$ impose
$$
\operatorname{Pf}B=0,\qquad Q(x)(P(B)e_j)=0\quad(1\le j\le n)
$$
where $P$ is the Pfaffian adjugate. On the Pfaffian hypersurface its columns pair to zero, so squares of coefficients govern evaluation on their span. The transformation law for $P$ follows from $BP=\operatorname{Pf}(B)I$ on invertible matrices and polynomial continuation. In odd size the equations transform as the coefficients of the Pfaffian bordered by one column and row. Thus these schemes are intrinsic.

At expected rank the normal coordinates are three alternating entries on the residual three-space in odd size. In even size they are one alternating entry on the residual plane and the two diagonal quadratic coefficients on that plane. Indeed split off a nonsingular principal block by congruence. Modulo the residual alternating equation in even size, two adjugate columns give a basis of the radical, since their two by two minor is a unit. This gives the asserted local ideals and smooth codimension three in the space of single forms.

On each of four affine point charts take all defining equations and all three-row minors of their Jacobian in the three point variables. Joint degrees in coefficients and point coordinates are at most $6n$. Write $m$ for the dimension of the affine coefficient space. At fixed point the value and three derivatives of the pencil are independent parameters. At expected rank the normal derivative is therefore an arbitrary three by three matrix and its singularity adds one condition. At lower rank the value alone costs at least ten conditions in odd size and six in even size, by choosing the radical of an alternating form. At those ranks the Jacobian vanishes. In odd size its entries use smaller Pfaffians that vanish at corank at least five. In even size the adjugate vanishes, so the Pfaffian derivative and the derivatives of the quadratic evaluations vanish.

The common bad locus in dimension $m+3$ thus has codimension at least four. Over the algebraic closure choose four linear combinations of **all** the equations, including the minors. At each step avoid vanishing identically on any current component of dimension greater than $m-1$. This is possible since none lies in the common base locus. The resulting envelope has dimension at most $m-1$ and degree at most $(6n)^4$ by Bézout. Closure of its linear projection to coefficient space preserves this dimension bound and cannot increase the degree bound. A variety of dimension $s$ and degree $D$ has at most $Dq^s$ field points by coordinate slicing, also for geometric components. Four charts give the first term of the bound. This envelope argument avoids paying a degree exponent equal to the codimension of each lower-rank stratum.

The good condition used below is absence of bad points, not avoidance of any auxiliary envelope. It is open by projectivity. On this open the point incidence is finite étale by the local three equations with nonsingular derivative and properness. Its degree is constant since the parameter open is irreducible.

## 2. Exact geometric degrees

**Odd size $n=2k+1$.** Use the alternating cycle on $n$ vertices whose cyclic edge entries are linear forms $L_i$ in general position on $\mathbf P^3$. When no edge is missing there is an invertible principal even path minor. With one or two edges missing, the path decomposition has exactly one odd component. A path with nonzero edge entries has corank one in odd size and zero in even size by the consecutive row recurrence. Three missing edges give corank three exactly when their cyclic gaps are all odd. In this case the radical generators on the three odd paths have nonzero endpoint entries, including for a singleton path. Varying the missing edges independently gives the three independent normal entries on the radical. The nonmissing edges vary only within each path and contribute zero to that alternating restriction. There are no four simultaneous zeros. This is a transverse example.

Counting positive odd compositions of $n$ into three parts, marking the starting edge and dividing by three gives
$$
D=\frac n3\binom{k+1}2=\frac{n(n^2-1)}{24}.
$$

**Even size.** The degree is $D=\binom{n+1}3$. Here it matters that the quadratic evaluation equations are retained. Work with the projective incidence of pairs $(x,U)$ with $U$ a two-plane and $Q(x)$ factoring through the quotient by $U$. This incidence is defined over the integers by vanishing on $U$ and vanishing of the polar pairings with the entire space. Over the expected rank the plane is unique. In a chart where a complementary polar block is invertible the graph of $U$ is forced by the cross pairings, leaving exactly the three coefficients of the restricted binary quadratic. This elimination works over a local ring without dividing by two. At lower polar rank in characteristic two the restriction to the radical is geometrically the square of a linear form, so contains a singular two-plane. Thus on our transverse open the incidence has precisely the stated simple fibers.

Lift any geometric transverse pencil in characteristic two to the Witt ring of its algebraically closed field, a mixed-characteristic discrete valuation ring. The pair incidence over this ring is proper and étale at every point of the special fiber by the preceding elimination and Jacobian. The complement of the étale locus has closed image missing the closed point, hence is empty. Proper quasi-finite implies finite, so the two geometric fiber lengths coincide. This also handles a hypothetically empty special fiber.

In characteristic zero the finite étale locus for the pair incidence is open by the same properness argument and is irreducible in the affine parameter space. Its degree is witnessed by the symmetric matrix
$$
\operatorname{diag}(L_1,\ldots,L_n)+L_{n+1}{\bf1}{\bf1}^{\mathsf T}
$$
with $n+1$ planes in general position. Its cofactors span the products omitting two forms, by the off-diagonal cofactors followed by elimination on the diagonal ones. Their common scheme is the set of simple triple intersections: at each such point the three individual local linear equations occur up to units. The rank is exactly $n-2$ there since otherwise all cofactor differentials vanish. The radical plane is unique and the incidence has degree $\binom{n+1}3$. This proves the mixed-characteristic claim.

## 3. Seven marks always suffice

Put $r=(n-1)/2$ in odd size and $r=n-1$ in even size. The equations have degrees at most $r$. No line contains more than $r$ points. No plane contains more than $r^2$: restrict the equations, take all monomial multiples to degree $r$ and choose two combinations without a common curve over the algebraic closure. This is possible because the base scheme is finite. Apply plane Bézout.

For odd $n\ge7$ and even $n\ge6$ the degree in Section 2 exceeds both $r^2+1$ and $2r$. The points therefore span the four-dimensional vector space and cannot be covered by two complementary proper vector subspaces, whose dimensions would be $1,3$ or $2,2$.

For $n=5$ there are five points and no three collinear. If four lie on a plane they impose four independent conditions on plane quadrics, by products of lines separating each of the four from the others. Thus the five restricted Pfaffians span at most two quadrics. They must span exactly two coprime quadrics $f,g$ since a common curve is impossible. Write the Pfaffian vector as $uf+vg$ with independent constant vectors. Its alternating syzygy yields $Bu f+Bv g=0$ on that plane. Coprimality forces both linear coefficients to vanish. A common two-dimensional kernel implies rank at most two for an alternating matrix of size five. This would make every Pfaffian vanish on the whole plane. Hence any four are independent.

Choose four basis points. Join two basis indices if some point has both corresponding coordinates nonzero. The graph must be connected since a disconnection gives a complementary covering. Three additional points witnessing a spanning tree suffice, allowing repetitions. Call an ordered seven-tuple admissible when the first four form a basis and the remaining three together connect the graph. A projectivity matching two admissible tuples is unique if it exists: after matching bases the ratios along a tree fix the diagonal up to common scale. Test the remaining coordinates as well. This argument needs no general-position hypothesis beyond transversality.

## 4. Exact comparison

Require independent forms and scalar strict polar endomorphisms, meaning that the equations $XB_i=B_iY$ have precisely the common scalar pairs. Failure is contained in the union of two minor hypersurfaces of degrees four and $2n^2-1$. Here are the witnesses for the second minor, as in *Four quadratic forms in characteristic two and the complementary symmetric format*.

For odd size take the two alternating path matrices on alternate edges of a path through all vertices. The kernel at generic pencil parameters $x,y$ has odd coordinates $y^k,xy^{k-1},\ldots,x^k$, all others zero. Both $Y$ and $X^{\mathsf T}$ preserve these lines, hence are scalar on their span by irreducibility of the curve and finiteness of the eigenvalues. A permuted second pair covers the even coordinates plus one odd coordinate. The scalars agree on the overlap and the equations equate them. For even size use diagonal two by two blocks $J$ exchanging the coordinates, followed by distinct multiples in the second matrix. Commutation of $Y$ with the first inverse times the others makes it block diagonal. Use off-diagonal blocks $J$ along a chain in the third matrix to equate the blocks of $Y$. In the fourth use blocks $JE_{12},JE_{21}$ in two distinct upper positions and their transposes below. The common block commutes with both matrix units and is scalar. This proves the probability bound by the polynomial zero estimate.

For completeness the decision and counting argument uses the finite reduced point algebras over the base field. One can test transversality by emptiness on each ordinary chart in three variables. Then use the disjoint charts with first nonzero coordinate normalized to one and earlier coordinates zero. The fixed-variable Gröbner basis and ideal membership degree bounds give polynomial field cost for the quotient bases and multiplication tables. Pfaffians can be interpolated in the four parameters over a field of size greater than $n$, with bounded polynomial overhead by taking the least sufficient extension. All costs are polynomial in $n,\log q$ in the explicit finite-field model.

Take seven tensor copies of each point algebra and tensor the two results together. Over the algebraic closure this represents ordered pairs of seven-tuples, and its rank is $D^{14}$. Zero tests split a finite étale algebra into the kernel and image of multiplication by the tested element. Both are ideals with identities and the element is invertible on the latter. This allows elimination and pivot choices factor by factor, with disjoint ranks adding to at most the initial rank. Restrict to admissible tuples, counting each tuple once even if several trees work.

Normalize the projectivity $P$ from target to source by its first nonzero entry. Impose $z^q=z$ on all entries. Write $M=B(Px)$ and $N$ for the target polar pencil. Solve $AM=NY$. If an invertible pair exists, scalar strict endomorphisms make this solution space one-dimensional by composing with its inverse. Require an invertible normalized generator $(A_0,Y_0)$ of a one-dimensional space. Check the full quadratic identity
$$
Q(Px)(A_0^{\mathsf T}v)=\mu Q_{\rm target}(x)(v),\qquad \mu\ne0.
$$
It is necessary by polarizing any equivalence and using strict scalarity. All generator choices are determined by rational pivot rules. For $A=\lambda A_0$, $C^{\mathsf T}=\mu^{-1}\lambda^{-2}P$, the conditions for both determinants to be one are exactly
$$
\lambda^n=(\det A_0)^{-1},\qquad \lambda^8=\mu^{-4}\det P.
$$
Inverse Frobenius three times gives the unique candidate. Hence each surviving projectivity gives one transporter and every transporter is captured. If the target fails a required open condition against a good source, invariance rejects it.

The rank of the surviving algebra divided by the rank of the admissible sevenfold target algebra is the exact count. Every rational transporter matches every geometric admissible target tuple with a unique source tuple, and any matched tuple determines at most one transporter. To extract a solution on a nonzero factor, separate the entries of $P$ into binary coordinates using traces against a dual field basis. For each bit retain any nonempty branch. The resulting rational matrix determines the remaining data over the base field.

Finally let $W$ be the space of symmetric matrices of dimension $s=\binom{n+1}2$. Its dual identifies with quadratics by evaluation on $vv^{\mathsf T}$. A volume on $W$ sends the exterior product of $s-4$ independent slices to a four-vector specifying their annihilator with volume. Congruence on $W$ has determinant $(\det A)^{n+1}$, so this is equivariant for determinant-one changes with the dual action. For either full-rank list the first transformation uniquely determines the slice change, with determinant one exactly when the exterior vectors agree after transport. This preserves counts and recovers the complementary map by linear algebra. Uniform full-rank lists give uniform nonzero decomposable exterior vectors since all fibers have equal size. Conditioning and the rank failure probability at most $\sum_{i=0}^{s-5}q^{i-s}$ preserve the stated order of the error.

For the elimination and degree bounds see T. W. Dubé, *The structure of polynomial ideals and Gröbner bases*, G. Hermann, *Die Frage der endlich vielen Schritte in der Theorie der Polynomideale*, and J. Heintz, *Definability and fast quantifier elimination in algebraically closed fields*. The counting quotient follows the distinction between projected witnesses and total lifts in *Signed transport, minimal cut groups and restricted observations*.
