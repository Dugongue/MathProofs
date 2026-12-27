# Symmetries and coloured projective points for binary Sidon transversals

Let $V,W$ be binary vector spaces of dimension $n$. Call $S\subset V\oplus W$ a transversal if each coordinate projection is bijective. It is Sidon if all sums of two distinct members, indexed by unordered pairs, are different. Equivalently no four distinct members sum to zero. Writing $S$ as the graph of $f$, this is exactly the almost perfect nonlinear permutation question, since the two orders of one pair give the same sum.

Consider the group $\Gamma$ of pairs of invertible affine maps $(A,B)$ preserving $S$. Thus $fA=Bf$. Only coordinate-preserving symmetries are meant.

* In even dimension $\Gamma$ has odd order. In suitable affine coordinates it acts linearly on both sides. Proper inclusions between the fixed spaces of nested subgroups more than double dimension.
* In dimension eight, without any enumeration, $\Gamma$ is cyclic of order dividing 85. Using the published finite exclusions specified below leaves only orders one and five.
* The order-five case is equivalent to a labelled configuration of 51 points in $\operatorname{PG}(3,16)$ with conditions on projections, collinear triples and four-point circuits. No projective line carries four of the points. The conditions on a prescribed support include a simultaneous linear system over $\mathbb F_3$.

We do not assume that every transversal has a nonidentity symmetry.

## Involutions and nested fixed spaces

Suppose $n$ is even and an involution acts on the graph. Both coordinate maps are nonidentity involutions because the projections are bijective. Write each affine involution as $x\mapsto x+Nx+c$ with $N^2=0$ and $Nc=0$. Its displacement set is $c+\operatorname{im}N$, where $\operatorname{rank}N\le n/2$.

If there are no fixed points, on each side the rank is strictly less than $n/2$, since at equality the image would equal the kernel and contain $c$. But the $2^{n-1}$ two-cycles have distinct pair sums, in a product of size at most $2^{n-2}$. If there are fixed points, center coordinates at a fixed graph point. The two ranks coincide, say $r$, by equal fixed point counts. For $r<n/2$ there are at least $2^{n-2}$ two-cycles with sums among only $(2^r-1)^2$ labels. At equality $r=n/2$, put $b=2^r$. In addition to the $(b^2-b)/2$ two-cycles, the $\binom b2$ pairs of fixed points use the same product of nonzero image spaces since image equals kernel. This would require $b(b-1)\le(b-1)^2$. Cauchy's theorem now gives odd order. Summing the odd number of translates of one input produces a common fixed input by affinity, and its output is fixed too. Translate this graph point to zero.

For a subgroup $H$ denote the fixed spaces by $V_H,W_H$. They have the same dimension by the bijection. If $K\le H$ with $V_H$ proper in $V_K$, put $b=\dim V_H$, $a=\dim V_K$. On any nonzero coset of $V_H$ in $V_K$, the map to $W_K/W_H$ given by $f$ is injective. Indeed a coincident pair would have its sum fixed by $H$. The pair would be preserved setwise by the Sidon property and then pointwise by odd order. Also zero in the quotient is unavailable. Thus $2^b\le2^{a-b}-1$, proving $2b<a$. This does not require normality of $K$.

In an elementary abelian subgroup of odd prime exponent, group nontrivial character spaces by their kernel over a splitting field. Each kernel is a hyperplane, and the grouping descends because conjugation preserves kernels. If two distinct hyperplanes occur then at least a third occurring hyperplane contains their intersection. Otherwise that intersection fixes just the common block and the two indicated blocks. The larger block together with the common block would violate strict doubling.

## A transitive moving summand

Suppose a cyclic symmetry acts trivially in dimension $b\ge1$ and regularly on the nonzero vectors of a complementary $m$-space on both sides, $m\ge3$. Then no such transversal exists.

Indeed put $Q=2^m$. By irreducibility, the two moving summands can be identified with $\mathbb F_Q$ so a generator acts by primitive multipliers $\alpha,\alpha^e$, $\gcd(e,Q-1)=1$. This identification follows by adjoining the cyclic operator to the binary scalars. For each fixed coordinate $x$ and $y\ne0$ the map has the form
$$
f(x,y)=(g(x),c_x y^e),\qquad c_x\ne0 .
$$
For pairs in the same row with moving difference one and neither entry zero, there are $Q/2-1$ unordered choices per row. The output sum lies entirely in the moving space and is nonzero. Thus $2^b(Q/2-1)\le Q-1$, forcing $b=1$.

Let $D$ be the set of $y^e+(y+1)^e$ with $y\ne0,1$. It has size $Q/2-1$, is stable under squaring, and is disjoint from $\lambda D$ for $\lambda=c_1/c_0$. In the permutation of $\mathbb F_Q^\times$ by multiplication by $\lambda$, each cycle has odd length and hence at least one point outside $D\cup\lambda D$. Only one such point exists. The permutation is a single cycle, and the marked positions $D$ alternate with the unmarked ones except for one double gap of unmarked positions. Since $|D|\ge3$, $D$ meets $\lambda^2 D$. But squaring the original disjoint sets gives disjoint $D,\lambda^2D$, a contradiction.

## Dimension eight

The odd primes dividing $|\operatorname{GL}(8,2)|$ are $3,5,7,17,31,127$, by factoring $2^i-1$ for $i\le8$. For a prime order element the moving dimension is a multiple of the order of two modulo that prime, by the binary cyclotomic factors. The fixed dimension is less than four, and cannot be two, since the four graph points over a fixed plane sum to zero.

Order seven would require fixed dimension two or five. Orders 31 and 127 have moving dimension five and seven respectively, with regular action on nonzero vectors, already excluded. An order-three symmetry would have zero fixed dimension. Its three-point orbits sum to zero on both sides by the norm operator, contradicting the Sidon property with the origin. The remaining primes five and seventeen would each have zero fixed dimension. Consequently the action on the 255 nonzero inputs is free, since any nontrivial stabilizer contains an element of prime order. The order of $\Gamma$ divides 85. Both Sylow subgroups of a group of order 85 are normal by Sylow counting, proving cyclicity.

For comparison, the admissibility table and §5.3 of [Beierle, Brinkmann and Leander, *Linearly Self-Equivalent APN Permutations in Small Dimension*](https://arxiv.org/pdf/2003.12006) leave only classes 22 and 30 in dimension eight, of orders five and two. Using their reported finite exclusions for the order-seventeen pairs thus reduces the possibilities to trivial symmetry or order five. Here one uses their tests of individual pairs up to changes of basis, common powers and interchange, which preserve order. We have not replayed that computation. The preceding argument and the following geometric criterion are independent of it.

## An exact projective criterion for order five

Set $K=\mathbb F_{16}$ and $H=\mu_5\subset K^\times$. Write $[x]\in\mathbb Z/3$ for the multiplicative class modulo $H$, in additive notation. For order five in dimension eight the action on each side has no fixed vectors and the fifth cyclotomic polynomial is irreducible over the binary field. Make both spaces $K^2$ by sending the same primitive fifth root to their respective operators. Every nonzero graph orbit has the form $Hv$ in $K^4$.

A single orbit together with zero is Sidon, and its fifteen unordered pair sums give every nonzero multiple of $v$ once. Indeed the only binary dependence among the five fifth roots is their full sum by the minimal polynomial. It follows that distinct orbits give distinct projective points. There must be $255/5=51$ points.

Choose distinct projective points with representatives $v_i=(a_i,b_i)$ and both projections nonzero. Seek labels $c_i\in\mathbb Z/3$ specifying the orbit $H t_i v_i$ with $[t_i]=c_i$. The following conditions are necessary and sufficient.

1. Over every projective input point there are exactly three indices. Write their input projections as $a_i=s_i a$ relative to one representative $a$. The three $c_i+[s_i]$ must be distinct. Impose the identical requirement on the output projections.
2. For every collinear triple with dependence $\sum r_i v_i=0$, the three $[r_i]-c_i$ must be distinct.
3. No four selected points are collinear. For each minimally dependent quadruple with dependence $\sum r_i v_i=0$, the four $[r_i]-c_i$ must not all coincide.

All relations here are over $K$. The coefficients in a minimal dependence are nonzero and unique up to common scaling. Rescaling representatives merely changes the label convention.

For the proof, (1) is exactly bijectivity of both projections. In a triple dependence, equal adjusted classes on two indices let us scale the coefficients so those two terms are orbit elements. The third term is either a member of its orbit or a sum of two distinct members by the fifteen-sums observation. This gives a forbidden quadruple, adding zero when necessary. Thus (2) is necessary. The circuit condition in (3) likewise excludes a common scaling into four orbits.

To prove necessity of the line bound, absorb the labels into the chosen representatives. Suppose four lie on one line. In the basis given by the first two write the next two as $(x,y),(z,t)$. By (2) the classes of $x,y$ are the two nonzero classes, as are those of $z,t$. Applying (2) to the triples containing the last two points gives $[x]\ne[z]$, $[y]\ne[t]$, and $[xt+yz]=0$. Let $a\in\mathbb F_4^\times$ have class $[x]$. Rescale the two basis representatives by fifth roots to arrange $(x,y)=(a,a^2)$, and the last representative by a fifth root to give $(z,t)=(a^2\rho,a)$ for $\rho\in H$. Then
$$
1=N_{K/\mathbb F_4}(a^2+a\rho)=1+\rho+\rho^{-1}.
$$
Thus $\rho=1$ and the four representatives sum to zero, contrary to the Sidon property. In this derivation the final contradiction uses the four-term condition inherent in being Sidon.

Conversely a forbidden quadruple supported on one or two directions is impossible by the single-orbit observation and independence of distinct directions. On three directions two singleton terms appear with equal adjusted classes, violating (2). On four directions a dependence with all coefficients nonzero is minimal unless all are collinear, since a dependent triple spans a line and the fourth would have to belong to it. Thus (3) excludes this last case. This proves sufficiency.

## Compatibility of all the labels

For any prescribed support, use one incidence row with three ones for each input fibre, output fibre and collinear triple. Put on the right respectively $-\sum [s_i]$ with the relevant projection scalars, or $\sum [r_i]$ for a collinear triple. Call the resulting matrix and column $M,b$. Then $Mc=b$ is necessary. In fact the three classes in each rule must sum to zero and, once that holds, they are either distinct or all equal. Thus every linear dependency of rows must also annihilate $b$. For instance in each connected component of the bipartite multigraph of input and output directions, the sum of input rows equals the sum of output rows. The product of all input scalars divided by all output scalars on that component must belong to $H$, independently of the choices of representatives.

There is a further restriction on the multigraph. Three parallel edges are impossible. Indeed in the plane of vectors over the corresponding pair of directions, rescale the direction bases so both projections of the first representative are one. Write the labelled representatives $(x_i,y_i)$ for $i=1,2,3$ in these two coordinates. By the projection rule the three classes on either side run over all classes. By the triple rule the coefficients $r_i$ of their dependence also run over all classes. The sums $\sum r_i x_i=\sum r_i y_i=0$ have nonzero terms. On either side the three term classes sum to zero and cannot all coincide, since three distinct fifth roots cannot sum to zero. Thus they are all distinct. Two permutations of $\mathbb Z/3$ whose pointwise sum is a permutation differ by a constant, as every permutation is affine of slope $1$ or $-1$. So $[x_i]$ and $[y_i]$ each differ from $[r_i]$ by a constant. Moreover a zero sum of three terms in three distinct classes is a common scalar times the three cube roots of unity. To see this, normalize the terms by scaling to $1,a\rho,a^2\sigma$ with $a$ a primitive cube root and $\rho,\sigma\in H$. Taking norms in $1+a\rho=a^2\sigma$ gives $a+a(\rho+\rho^{-1})=a$. Hence $\rho=\sigma=1$. The ratios $(r_i x_i)/(r_i y_i)$ therefore belong to a single scalar multiple of the cube roots, and all have the same class. They must coincide, contrary to distinct projective points.

Finally, within the affine solution space $Mc=b$, remove the all-equal loci of each triple and of the adjusted coefficients of each four-point circuit. These are affine subspaces or empty. There is a simultaneous choice precisely when this complement is nonempty. More explicitly, for a subset $J$ of the removed loci let $M_J,b_J$ append all their equality rows to the original system. The exact number of choices modulo adding a common constant to all labels is
$$
\frac13\sum_{J : \ \operatorname{rank} M_J=\operatorname{rank}(M_J\mid b_J)}
(-1)^{|J|}3^{51-\operatorname{rank}M_J}.
$$
This follows by inclusion-exclusion and the free common shift. It distinguishes the consistency of all equations from the existence of a label avoiding all forbidden loci. No support with positive count is established here. The case with no affine symmetry and the general even-dimensional existence problem remain open in this argument.
