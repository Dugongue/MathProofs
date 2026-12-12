# A deterministic square-root exponent for symmetric trilinear forms and odd-characteristic cubics

**Research draft.** Fix $k=\mathbb F_q$ and $V=k^n$. A transporter is an invertible change of variables carrying one input to the other. For polynomials use equality of coefficients.

**Theorem.** For symmetric trilinear forms in every characteristic, and for homogeneous cubic polynomials in odd characteristic, there is an oracle-free deterministic algorithm listing every transporter on every input pair. Its bit cost satisfies
$$
       \mathbb E_A\max_{A'\simeq A,\,B}T(A',B)
                      \le q^{n/2+O_q(\sqrt n)}
$$
for a uniform source $A$. The theorem also applies to the uniform law on symmetric trilinear forms satisfying $A(x,x,x)=0$ in characteristic three.

The previous [certified-subspace bound](../TensorSpaceAndWidth/FormsSharper.md) has leading exponent $2n/3$. The new argument works at almost every individual vector. Instead of needing a large radical to supply many labels, it uses multiplication and a trace functional for a regular symmetric pencil. The alternating case, including the polarization of cubics in characteristic two, is outside the argument.

## 1. Records at a vector

For cubics polarize by taking the coefficient of $uvw$ in the polynomial evaluated at $ux+vy+wz$, and keep the original polynomial for recording and verification. On the three multiplicity types polarization multiplies coefficients by $1,2,6$. Thus the resulting form, again written $A$, has independent uniform entries on unordered triples with repetitions, except that in the restricted characteristic-three law the all-equal entries are zero. These descriptions hold in every fixed basis.

Write $M_x=A(x,-,-)$ and $K_x=\ker M_x$. Fix a nonzero vector $x$. Decline it if $x\in K_x$ or $\dim K_x>3\sqrt n$. If $M_x$ is invertible take $W=kx$ and $M=M_x$. Otherwise try every nonzero $z\in K_x$, taking
$$
            W=\langle x,z\rangle,\qquad M=M_x+tM_z
$$
over $L=k(t)$ with $t$ indeterminate. In the first case also use $L=k(t)$ if convenient. Discard a choice with singular $M$. Define the linear functional $\tau$ and multiplication by
$$
         \tau(v)=\operatorname{tr}(M^{-1}M_v),
         \qquad u*v=M^{-1}A(u,v,-).
$$
Starting with $x$ or the ordered pair $x,z$, adjoin the coefficient vectors of $M^{-1}\tau$ and close the growing ordered list under adjoining coefficient vectors of products of its members. Use a fixed order, retain only independent vectors over $k$ and continue until no more can be added. Here use the common denominator $\det M$ for products and $(\det M)^2$ for the trace vector, multiplying through and reading coefficients in increasing degree. Under transport these polynomials change by the transporting map and a common nonzero scalar for each denominator type. To ensure literal equivariance use the **monic** associates of the two denominators instead. They agree on corresponding choices since a congruence multiplies the determinant by a nonzero constant. All degrees are $O(n)$ and the procedure has polynomial cost per choice, for instance using minors and polynomial arithmetic.

Whenever the list fills $V$, record the original input in this ordered basis, keeping the basis for recovery. The number and work of all choices per point are bounded by $q^{O_q(\sqrt n)}$. Occurrences transport under every isomorphism and equality of records gives a transporter by matching bases. Use actual vectors throughout.

## 2. A pencil is regular with sufficiently high probability

At fixed $x$, the chance of $x\in K_x$ is at most $q^{1-n}$. The probability of exceeding the kernel cap is $q^{-n}$ or less for large $n$, by restricting to a complement of $kx$. There the matrix is uniform symmetric, and killing a specified $j$-space on dimension $p$ costs $jp-j(j-1)/2$ equations. There are at most $4q^{j(p-j)}$ such spaces by the Gaussian coefficient formula.

Now fix independent $x,z$ and condition **only** on $A(x,z,-)=0$, an event of probability $q^{-n}$. In coordinates beginning with these vectors the pencil has block form
$$
\begin{pmatrix}
a&0&u^\mathsf T\\
0&tb&tv^\mathsf T\\
u&tv&C+tD
\end{pmatrix}.
$$
Here $u,v$ are independent uniform vectors of length $n-2$, and $C,D$ are independent uniform symmetric matrices independent of the first two rows. The scalars $a,b$ may both be forced zero. Except at cost $q^{-n+O_q(1)}$ the two vectors are independent. Eliminate a nonzero diagonal pivot among $a,tb$ by Schur complement, which shifts $C$ or $D$ by a known matrix. A remaining zero diagonal position pairs with its independent row $u^\mathsf T$ or $tv^\mathsf T$. After accounting for all nonzero pivots, regularity is equivalent to regularity of the trailing pencil restricted to the common kernel of these remaining rows. Indeed in a basis reducing the rows to identity followed by zeros, the initial positions and their partners form an invertible block whose inverse is zero on the partner square. The remaining pencil has dimension $p\ge n-4$ and independent uniform symmetric coefficients.

For completeness, the probability that two such matrices $C,D$ give a singular pencil is at most $q^{-p+O_q(\log p)}$. If its nullity is $a\ge1$, clear denominators in a kernel basis and let $U$ be the span of the coefficient vectors, of dimension $u$. Comparing coefficients gives $CU\subset DU$. Both matrices vanish on $U\times U$, since for polynomial solutions $r(t),s(y)$ the expressions
$$
 r(t)^\mathsf T(C+tD)s(y),\qquad
 r(t)^\mathsf T(C+yD)s(y)
$$
both vanish. Subtract and compare coefficients. The pencil on $U$ has rank $u-a$ and image in $R=DU$. Its rank is at least $\dim R$ by leading terms of minors, so $\dim R=u-a$ and $R$ lies in the annihilator of $U$. There are at most
$$
       16q^{u(p-u)+(u-a)(p-2u+a)}
$$
choices of $U,R$. Carrying $U$ into $R$ for both forms imposes $u(u+1)+2u(p-2u+a)$ equations by the square and rectangular blocks. The surplus is
$$
                 a(p-u)+a^2+u\ge p.
$$
Summing over dimensions gives the claim, using the symmetric sign in the [pencil estimate](../TensorSpaceAndWidth/FormsSharper.md). Thus the same $q^{-n+O_q(\log n)}$ bound holds for a singular marked pencil conditional on the fixed incidence.

## 3. Growth of the rational span

Use either $w=\dim W=1$ with no conditioning, or $w=2$ conditional only on the fixed incidence of §2. We bound the joint event that $M$ is regular but its final rational span $U$ is proper. Write $l=\dim U$ and $s=n-l$. Over $L$, closure gives
$$
            A(U,U,-)_L\subseteq M U_L,\qquad \tau\in M U_L,
$$
where the first expression denotes the extended span of the functionals. The first inclusion is equality since the marked vectors lie in $U$ and supply $M$. Consequently the annihilator $H$ of the rational span of these functionals has dimension $s$ and satisfies
$$
                         A(U,U,H)=0,\qquad \tau(H)=0.
                         \tag{1}
$$
In particular $H$ is rational even when $M$ depends on $t$.

Fix rational spaces $U,H$ of these dimensions with $W\subseteq U$. The number of choices is at most $16q^{(2l-w)s}$. Put $j=\dim(U\cap H)$ and $D_i=i(i+1)/2$. Before conditioning, use a basis adapted to $U,H$ and count the independent unordered positions forced by $A(U,U,H)=0$. The outside $s-j$ basis vectors contribute $(s-j)D_l$. For the intersection, assign a triple to its earliest position among the first $j$ basis elements of $U$ and discount at most one forced diagonal per position. The contribution is at least $\sum_{i=0}^{j-1}(D_{l-i}-1)$. Conditioning on the incidence when $w=2$ loses at most $n$ equations. Thus the cost is at least
$$
            (s-j)D_l+\sum_{i=0}^{j-1}(D_{l-i}-1)-(w-1)n .
                         \tag{2}
$$
For $3\le l<24$ the surplus over the space choices in the exponent is at least
$$
             (D_l-2l+1)s-O(1)\ge n-O(1).
$$
For $l\ge24$ the average of the first $j$ terms $D_l,D_{l-1},\ldots$ is at least the average of all $l$, equal to $(l+1)(l+2)/6$. Hence the surplus is at least
$$
             \big((l+1)(l+2)/6-2l\big)s-l\ge n.
$$
For the last inequality use $s\ge1$ and $(l+1)(l+2)/6-2l\ge2l+1$ for $l\ge24$.

## 4. The trace excludes the one- and two-dimensional exceptions

For $l=1,2$, (2) pays for the space choices up to a constant. We show an additional saving $n-O(1)$ using the second condition in (1). Choose a rational basis beginning with $U$, completed by a complement $Y$. Expose all entries with at least two arguments in $U$. This decides the incidence and the first condition in (1). Next expose all entries with an argument in $U$, fixing $M$. Discard singular pencils. Write $G$ for the $Y,Y$ block of $M^{-1}$ in the dual coordinates, of rank at least $n-2l$ over $L$.

The unexposed trilinear form $P$ on $Y$ is uniform with the original diagonal convention. For $v\in H$ with projection $y\in Y$, the varying part of $\tau(v)$ is the contraction
$$
                        \sum_{i,j}G_{ij} P(y,e_i,e_j).
$$
Its coefficient vector in the unordered variables of $P$ is the commutative product of the linear polynomial for $y$ with the quadratic
$$
                           Q=\sum_{i,j}G_{ij}X_iX_j,
$$
deleting pure cubes in the restricted characteristic-three law. In odd characteristic this multiplication is injective in $y$ even after that deletion. Indeed $Q$ has rank at least two for large $n$, and over an algebraic closure a nonzero linear combination of pure cubes in characteristic three is the cube of one linear polynomial. The factorization would force $Q$ to have rank one. In the unrestricted law injectivity just uses $Q\ne0$. Thus at least $\dim\operatorname{proj}_Y H\ge n-2l$ independent linear equations on $P$ are required. Rank over $L$ suffices, since one can fix the nonpivot variables over $k$ and then the pivot variables have at most one choice over $L$.

In characteristic two the law here is unrestricted symmetric. The same argument works when $Q\ne0$. We bound the remaining event $Q=0$ after just the first exposure. Over an algebraic closure define the linear functional $\lambda(v)=\sqrt{M(v,v)}$. If $Q=0$, every covector $\alpha$ annihilating $U$ satisfies $\alpha^\mathsf T M^{-1}\alpha=0$. Consequently $\lambda$ vanishes on $M^{-1}\operatorname{Ann}(U)$, so $\lambda\in M U$ over the algebraic closure. The latter space is fixed by the first exposure. Therefore the diagonal of $M$ on $Y$ lies in the span of the entrywise squares of at most $l$ fixed vectors there. But its coordinates are independent uniform elements of $k$ for $w=1$, or independent uniform elements of $k+tk$ for $w=2$, since they use one marked argument and two matching complementary arguments. Membership costs at least $n-2l$ independent coordinates by projection onto a basis of coordinate functionals of that span. This supplies the required saving in characteristic two as well.

Combining §§3–4 and summing over dimensions bounds the joint regular-but-proper probability by $q^{-n+O_q(\log n)}$ in either experiment. For $w=2$ sum the conditional failure estimate, including singular pencils, over at most $q^n$ possible $z$, multiplying each by its incidence probability $q^{-n}$. This upper bounds failure whenever a nonzero independent kernel vector is available, without bias from choosing one adaptively. Together with §2 we obtain
$$
          \Pr[\text{no record at a given nonzero }x]
                          \le q^{-n+O_q(\log n)}.
                         \tag{3}
$$

## 5. Adaptive intersections and exact completion

Let $F(A)$ count all nonzero vectors without a record. This count is presentation invariant and $\mathbb E F\le\operatorname{poly}_q(n)$ by (3). Try increasing $m$ starting at $\lceil(n+1)/2\rceil$. In the first coordinate $m$-space of the source require fewer than $q^{2m-n}-1$ failures among nonzero vectors. On passing, compare with all occurrences in the first coordinate $m$-space of the target by sorting and joining, verifying recovered maps and deleting duplicates. The inverse image of that target space under each transporter intersects the source space in dimension at least $2m-n$. Some nonzero vector of the intersection therefore succeeds and that transporter is found.

If the test fails up through $m=n$, use the [previous certified-subspace algorithm](../TensorSpaceAndWidth/FormsSharper.md), including its exact completion. In this case $F=q^n-1$, an event of probability at most $q^{-n+O_q(\log n)}$. At any last dimension tried, including this failure case,
$$
                         q^m\le O_q(q^{n/2}\sqrt{1+F}).
$$
Indeed either $m$ is minimal or the preceding failed test witnesses at least $q^{2m-2-n}-1$ global failures.

Put $J=|\operatorname{Aut}(A)|$. We have $\mathbb E J^2=O_q(1)$ by the [stabilizer count](../FixedFormsWidthsAndMeasurements/FixedForms.md), as follows. For each nonscalar $g$ greedily build pairs $v,gv$ independent modulo earlier pairs, stopping at $j=\lfloor n/4\rfloor$ pairs or when stuck. If stuck earlier then $g$ is scalar modulo the span of the pairs. Indeed each vector outside that span has proportional image modulo the span, and adding members of the span shows that their images lie in every quotient line. The quotient has dimension at least two. Thus the span is preserved and the quotient action is scalar. There are at most $q^{1+4nj}$ possibilities by factoring a rank-at-most-$2j$ difference from a scalar. At the cutoff use $q^{n^2}$. For fixed $g$, preservation costs at least $j\binom{n-2j}{2}$ equations by evaluating at a first member of a pair and two distinct basis vectors complementary to the pairs. Transformed entries involve a second member and original entries do not. For the second moment count two maps with maximum pair count $j$, assigning scalars count zero. Squaring the cumulative choice bound and charging the equations of one maximizing map still gives a summable contribution, since $j\binom{n-2j}{2}$ grows as $\Omega(jn^2)$.

For each source occurrence and each transporter the target vector is determined, with at most $q^{O_q(\sqrt n)}$ choices there. Hence before fallback the running time in any presentation is at most
$$
                  q^{n/2+O_q(\sqrt n)}\sqrt{1+F}(1+J).
$$
Cauchy–Schwarz proves the claimed mean bound for this part. On fallback the earlier algorithm prior to its endomorphism completion costs at most $q^{2n/3+O_q(\sqrt n)}(1+J)$, whose expected contribution on the failure event is at most $q^{n/6+O_q(\sqrt n)}$ by Cauchy–Schwarz. Its endomorphism completion has bounded expected contribution even without restricting to the failure event, by §§5–6 of the cited proof. These estimates already maximize over presentations and targets. This proves the theorem. $\square$
