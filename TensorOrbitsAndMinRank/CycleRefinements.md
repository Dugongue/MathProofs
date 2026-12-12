# Frobenius orbits of six-cycles and a field-uniform exponential bound for tensor isomorphism

**Research draft.** Let $k=\mathbb F_q$ in standard finite-field coordinates, $K$ its algebraic closure, and $F$ the $q$-power Frobenius. A cube is a trilinear form $A$ on three distinguished copies $X,Y,Z$ of $k^n$. Two cubes are equivalent when $A(x,y,z)=B(fx,gy,hz)$ for three invertible $k$-linear maps.

**Theorem.** There is an invariant source test with uniform decline probability
$$
                      O((\log n)^3/\sqrt n)
$$
for every prime power $q$, with an absolute implied constant. The test and a complete invariant on its accepted class take deterministic bit time
$$
                      2^{O(n)}\operatorname{poly}(\log q).
$$
Against any target the same bound gives a decision and a representation of all transporters by finite reduced algebras and two free nonzero scalars. Explicit listing and a canonical representative over $k$ take deterministic $2^{O(n)}q^{O(1)}$ time. Section 5 first gives a direct canonization argument for $\log_2 q\le\sqrt n$, and §6 treats all field sizes.

The point of the uniform base is that a single fixed period suffices even to achieve density tending to one. For every growing $q$, explicit search again costs $q^{o(n)}$ on this class. For fixed $q$ the bound is still exponential and does not resolve [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14). Nor is this a mean bound on a total algorithm.

We use [simple-root enumeration, §4](../TensorCyclesAndSearch/NextSelection.md) and adapt the incidence arguments of [long cycles](../TensorCyclesAndSearch/LongCycles.md). We vary the degree of a Frobenius orbit instead of the length of a walk. A system in just $6(n-1)$ affine variables captures **all** the degrees used here.

## 1. Two types of orbit

Use natural logarithms except where indicated. For sufficiently large $n$ put
$$
       a=\lceil 20\log_2 n\rceil,\qquad
       b=\lfloor\sqrt n/(\log n)^2\rfloor.
$$
Below an absolute cutoff the test may always decline. For $a\le m\le b$ consider a six-cycle of projective lines over $K$ in cyclic order
$$
                          x_1,y_1,z_1,x_2,y_2,z_2.
$$
Adjacent lines contract to zero identically on the remaining slot, including the edge from $z_2$ to $x_1$. Let $\rho$ rotate this list by three. We impose either $F^m C=C$ (split type) or $F^m C=\rho C$ (twisted type), where $C$ is this ordered list. In both cases require that the family $F^j C$, $0\le j<m$, gives $2m$ independent lines per mode. Consequently the orbit of the cycle modulo rotation has size exactly $m$, with $2m$ ordered descriptions. The line degree is $d=m$ in the split type and $d=2m$ in the twisted type. Write $E=\mathbb F_{q^d}$. Choose representatives compatibly by Frobenius, using one nonzero $E$-vector per orbit of lines and its successive conjugates.

Here are conventions for joint counts. For a family of orbits put $p=\sum 2m$, the number of marked lines per mode. Suppose first that the family is independent within each mode. Extend the marked vectors to bases with additional $k$-vectors. This is possible since the marked spans are defined over $k$. Indeed, expanding a representative of degree $d$ in a $k$-basis of $E$ gives $d$ coefficient vectors over $k$ with the same geometric span as its conjugates. The change of columns is the matrix of the distinct embeddings on the basis, invertible by separability. This observation also applies to dependent lists.

In such independent bases Frobenius permutes marked basis elements and fixes external ones. The coordinates of a uniform $k$-tensor are therefore independent uniform choices, **one per Frobenius orbit of entries**, from the field of degree equal to the orbit length, with all other entries determined by conjugation. This follows by taking the fixed vectors of the permutation with field Frobenius on coefficients. The edge conditions set a Frobenius-stable collection of entries to zero. The edges are matchings in each pair of modes, adjacent edges intersect once, and there are no triangles. They kill exactly $3p(n-1)$ entries, so the incidence probability is $q^{-3p(n-1)}$. The other orbits remain free.

More generally a Frobenius-stable family of homogeneous linear equations on the entries costs as many $k$-conditions as its rank over $K$. To see this in ground coordinates, the reduced row echelon form of the span of the equations is fixed by $F$, hence rational. This rule will be used even when some equations are conjugates of others.

## 2. Recovery from one orbit

Fix one ordered cycle, retaining the conditioning on all the independent incidences of §1. Require rank $n-1$ at each vertex. The zero row and column of a slice at one vertex come from its two neighbors. Additional zeros are required at all matched pairs in the other two modes. If another orbit is not defined over $E$, its vectors need not give an $E$-basis. We accordingly use the following argument, which works with all degrees.

In the marked bases over $K$, the affine space for the slice at the vertex is the full space with those prescribed zeros. Its law is uniform on the $F^d$-fixed part of this space. In fact the chosen vertex returns precisely at step $d$, so prescribing the slice subject to this fixed-point condition determines the slices at all its conjugates consistently, and imposes no other restriction. The allowed slice space descends to $E$ by row reduction in ground coordinates. After deleting the forced row and column, the matrix has side $n-1$ between spaces over $E$, with a zero matching in geometric coordinates. For each potential $E$-kernel line supported on at least two geometric coordinates, the evaluation rank is $n-1$ over $K$, hence over $E$. For a coordinate line it is at least $n-2$, and at most $n-1$ lines are coordinate lines. Summing the probabilities gives $O(q^{-d})$. Conjugation handles the other cycles in the same orbit.

Write $M_1,M_2:Y\to Z^*$ for the slices at $x_1,x_2$. Require the pencil $M_1+tM_2$ to be regular, meaning that its determinant is not identically zero. Given the rank condition a sufficient additional test is $A(x_2,y_1,z_2)\ne0$, since this is the sole entry pairing the right and left kernels of $M_1$ and controls the linear coefficient. The entry is unforced and has degree-$d$ orbit, costing $q^{-d}$ in failure probability. We use a union bound under the original edge conditioning throughout.

Normalize all marked $X$ vectors in this orbit relative to $x_1$. For each other such vector $x$, take a marked pair $y,z$ in a third six-cycle in the orbit, distinct from the cycles of $x_1$ and $x$, and with $y,z$ nonadjacent. Use the first such choice in a fixed order derived from the ordered cycle and its successive conjugates. Require both entries in the ratio below nonzero and replace
$$
                         x\ \longmapsto\
                x\frac{A(x_1,y,z)}{A(x,y,z)} .
$$
Do the same for all $Y$ vectors relative to $y_1$, using vectors in the other two modes. Each entry is free with orbit length $d$. The total failure bound for these tests is $O(mq^{-d})$. The resulting $X$ and $Y$ lists transport up to common scalars $\alpha,\beta$ respectively. All ratios use the original representatives.

Write $M_i$ for all $s=2m$ normalized $X$ slices with the first two from the ordered cycle. Choose any $\lambda\in K$ making $D=M_1+\lambda M_2$ invertible. Close the span of the $s$ marked $Y$ vectors under every $D^{-1}M_i$ using a fixed queue order for retaining independent vectors. Require this to span $Y_K$. Also require injectivity of the full slice map from $X$. Use the resulting ordered basis of $Y$, the dual of its $D$ image as basis of $Z$, and pull the reduced row echelon basis of the image of the slice map back to $X$ in these coordinates. Under transport the three bases scale by $\alpha,\beta,(\alpha\beta)^{-1}$ respectively, since all the coordinate slices acquire the same factor $\alpha^{-1}$ before taking the row echelon basis.

**Descent of generation failure.** Let $U$ be the generated space and $V=DU$. Every element of the marked slice span sends $U$ into $V$. Every invertible $D'$ in that span therefore satisfies $D'U=V$. Hence the space generated using $D'$ is contained in $U$, and the converse inclusion follows by symmetry. The pair is independent of the invertible combination and of the representative scalings. Since the slice span and seed span are Frobenius-stable, both spaces descend to $k$.

For completeness, suppose $\dim U=l<n$, and set $c=n-l$. Necessarily $l\ge s$. There are at most $16q^{(2l-s)c}$ choices of rational $U,V$ with $U$ containing the seed span, by the Gaussian coefficient bound. For each of the $s$ marked slices a zero column and a zero row are forced. Before imposing the remaining zero matching, the constraint $M_iU\subset V$ costs $(l-1)c$ equations unless $V$ lies in the corresponding row hyperplane, in which case it costs $(l-1)(c-1)$. At most $c$ of those hyperplanes can contain $V$, by independence of the corresponding $Z$ vertices. The remaining matching zeros lose at most $sp$ equations. These ranks are computed in geometric bases on disjoint slices. For the count use the original unscaled conjugate slices, so the combined constraints are Frobenius-stable and have this same cost over $k$. The surplus in the exponent is at least
$$
              (l-1)(sc-c)-(2l-s)c-sp
                      = (s-3)lc+c-sp .
$$
Since $s\ge4$ and $lc\ge n-1$, summing over dimensions gives failure $q^{-n+O(p^2)}$. Noninjectivity of the full slice map costs at most $q^{n-n^2+3p(n-1)}$ by dividing its unconditional bound by the incidence probability.

## 3. Simplicity over the extension

We require that the six projective points form a simple root of the edge equations, meaning that the differential in their projective variables has trivial kernel. This is a property of the individual cycle. To count failures for an $E$-cycle, one must take account of the common ground tensor in all its conjugates.

A nonzero tangent solution, if one exists, can be taken over $E$ since the differential is defined there. Use indices $i$ modulo six and denote a point representative by $e_i$. Lift each variation $t_i$ by setting its coefficient at $e_i$ to zero in the marked bases. This lifting respects $F^d$, even if other orbits require larger fields. In mode order the equations are
$$
              A(t_i,e_{i+1},-)+A(e_i,t_{i+1},-)=0 .
              \tag{1}
$$
Once all marked slices have rank $n-1$, a zero variation forces the next one to vanish. We need therefore consider only tuples for which every variation is nonzero.

Use $d$ copies of (1), conjugating both the points and the variations. In the split case these form $m$ separate cycles. In the twisted case the second $m$ copies repeat the cycles with a shift by three, with **potentially different variations** at a given vertex. We handle this duplication before doing rank counts.

### Twisted descent

In the twisted case the solution space of (1) over $E$ is stable under the semilinear involution $J=\rho F^m$. It contains a nonzero fixed solution if it is nonzero. For any nonzero solution $v$, take $v+Jv$ if this is nonzero. Otherwise use $\theta v+J(\theta v)$ for $\theta\in E$ with $\theta^{q^m}\ne\theta$. This applies also in characteristic two. Consequently it suffices to count $J$-fixed tuples, taking only the first $m$ conjugate cycles. Their union is now Frobenius-stable just as in the split case. In either case there are $L=6m$ variation slots, one at each distinct marked vertex of the orbit. Each orbit of slots is specified by one $E$-vector modulo its vertex, and the sum of the slot orbit lengths is $L$. Simultaneous multiplication of the original six variations by $\mathbb F_{q^m}^\times$ preserves the allowed tuples and does not change their equations on $A$.

### Rank count

Use all $p$ marked basis vectors in each mode as internal, with $r=n-p$ external coordinates. Write $u_i$ for the external projection of $t_i$ on each of the $m$ cycles. In the counts below, the $L$ slots together give $Lr$ scalar external parameters over $k$, with at most $L(p-1)$ internal parameters. Indeed each slot orbit of length $d$ has one free $E$-vector of $r$ external coordinates and $p-1$ internal coordinates in an $E$-basis modulo its line. The tests across the $m$ cycles form a Frobenius-stable family. We compute their rank geometrically under the edge conditioning, and apply §1 to get their cost over $k$.

Suppose first that all the external projections within each mode are independent jointly across the $m$ cycles. Use these projections as part of external bases for the rank calculation. Test (1) on all external coordinates. The terms with two external indices use a distinct matrix $R_i$ at each marked vertex, on the external spaces of its predecessor and successor in that order. For a left relation with test vectors $w_i$, the coefficient of $R_i$ must vanish, giving
$$
                  w_i\otimes u_{i+1}+u_{i-1}\otimes w_{i-1}=0 .
                  \tag{2}
$$
A nonzero relation on a cycle propagates around it and forces $w_i$ proportional both to $u_{i-1}$ and $u_{i+2}$, impossible. Thus the external tests give $Lr$ independent equations in the two-external blocks.

For the internal tests (1) uses no two-external blocks. On edge $i$, testing at $e_{i-1}$ gives the same equation as the preceding edge tested at $e_{i+1}$, by the original edge zeros. Keep one from each such pair. Its one-external term $A(u_i,e_{i+1},e_{i-1})$ is free. For tests at the other $p-2$ marked vertices of the missing mode both one-external entries are free. No such retained entry repeats, since $u_i$ can appear only at its two incident edges and equality of the other indices would require the duplicated test already removed. These tests add $L(p-1)$ equations. Counting all tuples up to simultaneous $\mathbb F_{q^m}^\times$ scaling gives a contribution at most $1/(q^m-1)$.

The exceptional projection patterns have total contribution $q^{-n+O(p^2)}$, as follows.

* If all projections are nonzero but dependent in some mode, there are at most $q^{Lr-r+O(p^2)}$ tuples. Indeed the conjugate columns of each slot orbit can be changed to the $k$-coefficient columns of its representative, as in §1. Dependence then costs one free column up to choosing its coefficients and position. By (2) the left nullity on the external tests is at most one per cycle. This gives the stated bound.
* If $h$ projections are nonzero with $0<h<L$, each of the $m$ cycles has the same mixed pattern up to labeling. At least $h+1$ edges meet nonzero projections. The number of tuples is at most $q^{hr+O(p^2)}$, since the nonzero slots are a union of slot orbits. For a relation on the external tests of the indicated edges set $w_i=0$ on unused edges. If $u_{i+1}\ne0$, (2) forces $w_i$ into the span of $u_{i-1}$. If $u_i\ne0$, the next equation forces it into the span of $u_{i+2}$. The rank is at least $(h+1)r-L$.
* If all projections vanish, there are $q^{O(p^2)}$ tuples. The first term on any one edge tested externally involves a nonzero combination of free entries, since the only forbidden partner of $e_{i+1}$ in that mode is $e_i$ and its coefficient in $t_i$ is zero. The second term uses disjoint entries. This alone gives rank at least $r$ in the whole family.

This proves the simplicity estimate. No independence between the conjugate cycles under the ground-field probability law was assumed.

## 4. Orbit counting

Call an orbit good if its lines are independent within each mode, incidence holds, every slice at a marked vertex has rank $n-1$, the root is simple, and all the recovery tests of §2 pass in every ordered description. Use pencil regularity itself in the test. Generation is independent of the invertible member used. For any independent family of orbits with $p$ slots per mode, given the incidences the probability that some orbit fails the remaining conditions is at most
$$
                        O(p^2 q^{-a})+q^{-n+O(p^2)} .
                        \tag{3}
$$
Indeed §§2–3 apply to each of the at most $p$ ordered descriptions. The constants are absolute.

Let $W$ count good orbits with $a\le m\le b$, including both types, and set
$$
                 H=\sum_{m=a}^b\frac1m,\qquad
                 h_0=\lceil 12\log n\rceil .
$$
Fix an ordered list of $h\le h_0$ orbit lengths $m_i$ and types, and count ordered tuples of distinct good orbits with these specifications. Here $p=2\sum_i m_i=O(\sqrt n/\log n)$.

**Independent lists.** For a slot orbit of degree $d$, choose one projective point over $\mathbb F_{q^d}$ and take the required conjugates. In the split case there are six choices of points per ordered description and in the twisted case three, with the other three then forced. The total number before imposing independence is
$$
             \prod_{\text{slot orbits}}\frac{q^{dn}-1}{q^d-1}
                 =q^{3p(n-1)}(1+O(pq^{-a})).
$$
The independence restriction loses at most a fraction $O(q^{-n+p})$ for large $n$. To see this, use independent uniform vectors before discarding zeros. Their coefficient columns give $p$ independent uniform $k$-vectors per mode in the probabilistic sense. Linear dependence has probability $O(q^{-n+p})$ by the first dependence bound. Conditioning the sampled extension vectors to be nonzero loses at most a constant factor, and their line representatives have the stated law.

Multiply by the incidence probability, use (3) and divide by $\prod_i(2m_i)$ for descriptions. This gives the independent contribution
$$
             \frac{1+O(p^2 q^{-a})+O(q^{-n+O(p^2)})}{\prod_i (2m_i)} .
$$

**Dependent lists.** No two distinct good orbits share any projective line. A marked rank-$n-1$ slice forces the next line, and coincidence would determine the same cycle up to rotation and hence the same orbit. Suppose the joint spans have dimensions $l_X,l_Y,l_Z$, at least one less than $p$. There are at most $q^{n(l_X+l_Y+l_Z)+O(p^2)}$ choices of representatives, by counting the coefficient columns over $k$ with these ranks. This holds for unrelated extension degrees since all the changes between conjugates and coefficient columns are invertible over $K$.

The $XY$ edge tensors span a space of dimension at least $l_X$, strictly greater if $l_X<p$. Indeed choose $l_X$ edges whose first factors form a basis. A further edge in their span would, by contraction against a dual basis vector with nonzero coefficient, have its second factor proportional to an earlier one. This contradicts distinctness. Applying the same argument cyclically gives total rank at least $1+l_X+l_Y+l_Z$ across the mode pairs. Testing the edges against complements of the respective joint spans uses disjoint blocks for the three pairs, so the full incidence rank is at least $(n-p)(1+l_X+l_Y+l_Z)$. The equations descend as in §1. The total dependent contribution is at most $q^{-n+O(p^2)}$.

**Zero probability.** Sum over all ordered specifications and divide by $h!$. Each $m$ contributes two types of weight $1/(2m)$. The number of specifications is at most $(2b)^h$, and $p^2=o(n)$ uniformly in this range. Thus for sufficiently large $n$ and $1\le h\le h_0$,
$$
          \mathbb E\binom Wh
                =\frac{H^h}{h!}(1+O(n^{-18}))+O(q^{-n/2}).
$$
The consecutive Bonferroni bounds through orders $h_0-1,h_0$ enclose $\Pr(W=0)$. Since $H\le\log n$ the alternating-series error is at most $(eH/h_0)^{h_0}=O(n^{-10})$, and the accumulated moment errors are $O(n^{-18}e^H+h_0q^{-n/2})$. Hence
$$
                 \Pr(W=0)=e^{-H}+O(n^{-10})
                           \sim a/b .
$$

## 5. Algorithms

### Obtaining the cycles

Use the chart construction of [isolated six-cycles, §§1 and 4](../TensorCyclesAndSearch/NextSelection.md). We recall the necessary properties. In each of polynomially many affine charts, normalize one coordinate per vertex, keep all $ZX$ equations, omit one $YZ$ component using the contraction with the next $X$ point, and omit two $XY$ components using a nonzero minor of the two marked $Z$ points. There remain $6(n-1)$ quadratic equations in as many unknowns, equivalent on the chart also for the differential. Simple-root enumeration yields all simple geometric zeros represented over finite reduced $k$-algebras in $2^{O(n)}\operatorname{poly}(\log q)$ time. Specifically the method deforms the equations by cubes, computes a determinant on $3^{6(n-1)}$ monomials, and lifts candidate coefficient lists by finite algebra extensions and reduction. It requires no polynomial factorization to give the geometric lists.

Impose the original equations, differential rank and all chart restrictions, then retain a line tuple only on the first chart that contains it. Inside that chart take the coordinates normalized as in the chart. This removes chart multiplicity by a rule that may depend on coordinates, while keeping each geometric tuple once. Calculations on the geometric points of a reduced algebra proceed by splitting into the kernel and image of multiplication at every zero test. These ideals are complementary products of fields and can be found by linear algebra. Repeated $q$-powering is done by repeated squaring, so testing the Frobenius conditions up to $2b$ takes polynomially many algebra operations times a polynomial in $\log q$.

For each $m$ and type, check the defining conditions and all the goodness requirements, including all ordered descriptions. In particular the conjugate line tests are projective. Test rank and independence geometrically. Test the determinant polynomial by its coefficients. For each normalized pencil take a fixed finite set $\Lambda$ of more than $n$ distinct scalar values in $K$, closed under Frobenius. For $q>n$ take the first $n+1$ members of $k$ in fixed field coordinates. For $q\le n$ use the roots of $u^{q^j}-u$ with $j$ minimal such that $q^j>n$, represented simply by the quotient algebra of that separable polynomial of degree at most $n^2$. The set is the same for both tensors. A regular pencil always has an invertible member on this grid. Evaluate the generation test on invertible members. Its outcome is independent of which such member is used. Membership in the good class therefore descends from the grid to the cycle. For instance, one may project the successful components to the cycle algebra by taking the kernel of its map to the surviving grid product algebra and keeping the complementary ideal. Retain the source if and only if some good orbit exists.

### A complete invariant

For each good ordered cycle and each admissible grid value retain the recovered basis matrices $P_X,P_Y,P_Z$ of §2. Write as a record the following data in fixed coordinate order.

* The tensor array in these three bases.
* For each mode $i$, the projective matrix $P_i^{-1}F(P_i)$, normalized by dividing by its first nonzero entry. Here $F$ acts on entries.

All transporters over $k$ preserve these records, including multiplicities, by the common-scalar laws in §2 and the use of a common grid. Representative choices on a chart do not matter. Conversely suppose two records agree, with basis matrices $P_i$ on the source and $Q_i$ on the target. Then $R_i=Q_iP_i^{-1}$ give a transporter over $K$ by equality of the arrays. The transition records imply $F(R_i)$ is proportional to $R_i$. Normalizing each $R_i$ at its first nonzero entry gives an invertible matrix $R'_i$ over $k$. Consequently
$$
             A(x,y,z)=c\,B(R'_Xx,R'_Yy,R'_Zz)
$$
for a nonzero scalar $c$ which lies in $k$ by comparison of one nonzero coefficient. The slice injectivity ensures such a coefficient exists. Thus $(cR'_X,R'_Y,R'_Z)$ is a rational transporter.

To encode the record multiset without choosing roots, take the product algebra of the surviving lists, representing a disjoint union of geometric points. Let $L_j$ be the multiplication matrix for record entry $j$. Output the coefficients of
$$
                   \det\left(t\,\mathrm{Id}-\sum_j u^j L_j\right)
                   \quad\text{over }k .
$$
Over $K$ this is the product of the monic linear factors in $t$ for all records, so it determines the multiset by unique factorization. The degrees and matrix sizes are bounded by $2^{O(n)}$, and division-free determinant arithmetic over the two-variable polynomial ring stays within the claimed bound. This is a complete invariant on the accepted class. A rejected target cannot be isomorphic to an accepted source.

### Search and canonical representatives

To represent all transporters use the tensor product of the two surviving reduced algebras, which is reduced over a finite field. It describes all pairs of geometric points. Keep equal records and form $R'_i,c$ there as above. For each geometric point of this final algebra the whole family is
$$
            (v R'_X,w R'_Y,c(vw)^{-1}R'_Z),\qquad
                      v,w\in k^\times .
$$
Every transporter occurs because it carries any good ordered source cycle and its grid value to a retained target choice. All stored entries $R'_i,c$ are fixed by Frobenius. For an explicit list split by testing their equality with each element of $k$ successively, then enumerate $v,w$ and remove duplicates. This costs $2^{O(n)}q^{O(1)}$. The reduced description alone needs only $2^{O(n)}\operatorname{poly}(\log q)$ bit operations, as all algebra dimensions, ordered tests and record lengths have that bound and the number of nontrivial splits cannot exceed the number of geometric points.

For a canonical representative when $\log_2 q\le\sqrt n$, work explicitly over each $E$ needed, using any fixed field construction for each degree. A monic irreducible can be found by enumeration and trial division in $q^{O(d)}$ time. For rationalizing the geometric lists over $E$, first restrict to points fixed by $F^d$ and then split the base extension of the lists by coordinate equality with elements of $E$. For this construction alone take **all** $\lambda\in E$ making the pencil invertible, in place of the grid. Since $q^d>n$ this preserves acceptance. For the basis matrices in §2 also try all rescalings by $(v,w,(vw)^{-1})$ with $v,w\in E^\times$. For each of the three resulting bases expand the columns in a fixed $k$-basis of $E$ and retain the first independent coefficient vectors in fixed order. These span each ground space since their extension spans contain the original columns. They commute with rational transport, and the scalar trials absorb every change of representatives under transport. Return the least tensor array in the resulting ground bases in a fixed lexicographic order. Its equality for two inputs is equivalent to rational isomorphism. The extra factor $q^{O(d)}$ is absorbed by $2^{O(n)}$ since $d\le2b$. This completes the proof. $\square$

## 6. Canonization without enumerating extension scalars

**Strengthening.** The canonical representative can in fact be computed in $2^{O(n)}q^{O(1)}$ bit operations for **every** $q$. This removes the degree-dependent power of $q$ in the direct canonization argument. We give elementary field-algorithm details so that the distinction from the $\operatorname{poly}(\log q)$ decision bound is explicit.

**Field operations.** Over any presented finite field $L$ of characteristic $p_0$, squarefree univariate factorization is deterministic in time polynomial in $p_0$, the degree and $\log |L|$. In the quotient by the polynomial, find the fixed subspace for $|L|$-powering by linear algebra over $L$. It consists of independent constants in $L$ on the irreducible factors, by the Chinese remainder theorem. A basis therefore separates any two factors. To split by a basis element $z$, use all traces to the prime field of $bz$, for $b$ running through a prime-field basis of $L$. Compute these traces by summing successive $p_0$-powers. They distinguish constants by nondegeneracy of the finite-field trace pairing, since the trace polynomial is nonzero of degree less than $|L|$ and multiplication by a nonzero element is bijective. Split by testing the $p_0$ possible values via greatest common divisors. This yields all factors. The same trace separation splits any finite reduced algebra consisting of points rational over $L$, using multiplication kernels for the tests. All choices and orders below can be fixed deterministically in the given coordinates.

For clarity a field $E$ of degree $d$ over $k$ can be built in time polynomial in $d,p_0,\log q$ with a presentation depending only on $k,d$. Factor the integer $d$ by trial division and build successive extensions of prime degrees $\ell$ starting from the current field $L$.

* For $\ell=p_0$ choose $a_0\in L$ of nonzero absolute trace by testing a basis. Then $t^{p_0}-t-a_0$ has no root in $L$, and Frobenius over $L$ permutes its roots by a nonzero translation in the prime field. Thus it is irreducible.
* Otherwise adjoin a primitive $\ell$-th root of unity by a nontrivial irreducible factor of $t^\ell-1$. This gives an extension $L'$ of degree $h\le\ell-1$. Starting from that root of unity, repeatedly extract $\ell$-th roots inside $L'$ by factorization while possible. The multiplicative order increases by a factor $\ell$ at each step, so the number of steps is at most $\log_2|L'|$. For the final element $z$ the polynomial $t^\ell-z$ is irreducible over $L'$. Indeed Frobenius acts on a root by a nonidentity $\ell$-th root of unity and fixes all those roots of unity. In the resulting field of degree $h\ell$ over $L$, take the fixed space of $|L|^\ell$-powering to obtain the required degree-$\ell$ field with a basis by linear algebra.

Store ordinary multiplication tables in the successive bases. All intermediate dimensions over $k$ are at most polynomial in $d$.

We also need a deterministic choice of a preimage under the norm $N:E^\times\to k^\times$ in time polynomial in $d,q$. For each prime $\ell$ dividing $q-1$, the preceding root extraction starting in $E$ produces a non-$\ell$-th-power $z_\ell$ in $E$. The norm of a generator of $E^\times$ generates $k^\times$ by the formula $N(t)=t^{(q^d-1)/(q-1)}$. Therefore $N(z_\ell)$ is not an $\ell$-th power in $k^\times$. Together these norms generate $k^\times$, since no prime dividing $q-1$ divides every generator exponent. Enumerate their multiplicative closure in $k^\times$, storing one lifted product in $E^\times$ for each element, starting at one. This also covers the trivial group.

**Canonical descent of a basis.** Work over the fixed presentation of each $E$ above. Extract all retained degree-$d$ cycles explicitly there by the trace separation procedure, after base extension of the restricted geometric lists. Use the first invertible pencil member with parameter in $E$ in a fixed list of $n+1$ distinct elements. Such a choice is preserved by every rational transporter, since the normalized slices scale together.

For any recovered basis matrix $P$ over $E$, write $T=P^{-1}F(P)$ and let $T_0$ be $T$ divided by its first nonzero entry. This normalized matrix is preserved under left multiplication of $P$ by a rational change of basis and under arbitrary rescaling of $P$ in $E^\times$. The product
$$
                      T_0 F(T_0)\cdots F^{d-1}(T_0)=\mu I
$$
is a scalar with $\mu\in k^\times$, since the corresponding product for $T$ telescopes. Choose the deterministic norm preimage $z$ of $\mu^{-1}$ and put $T_1=zT_0$. Then $T_1=\delta T$ for a scalar $\delta$ of norm one.

Find a fixed ordered $k$-basis of the solution space $T_1F(v)=v$ by row reduction in the chosen coordinates of $E$. Under $w=Pv$ this is $\delta F(w)=w$. Its solutions are exactly $\xi k^n$ for some $\xi\in E^\times$, since the image of $t\mapsto t^{q-1}$ equals the norm-one group by cyclicity and counting. Thus applying $P$ to the selected basis and dividing the entire resulting matrix by its first nonzero entry gives a rational basis. Under rational transport these bases transport up to one ground scalar in each mode, since $T_1$ and the selected solution coordinates agree for corresponding records.

Write the cube in the resulting rational bases and divide the array by its first nonzero entry. This last scaling can be realized by rescaling the first basis. Taking the lexicographically least of these arrays gives a canonical representative over $k$. The list is invariant under rational transport and every array represents the original orbit. Field construction, trace splitting and norm correction have polynomial overhead in $q,n$ and the geometric list sizes, proving the strengthened bound. $\square$
