# Certifying the full order by counting geometric components

Let $H$ be the ordinary or special-linear stabilizer of a dense three-tensor over $k=\mathbb F_q$. Use the reduced group over the algebraic closure, with identity component $C$, dimension $d$, geometric component group $\Gamma$ and $b=|\Gamma|$. Write $F$ for $q$-Frobenius. Reduction does not change the points under consideration.

**Theorem.** Assume $C$ solvable, $b$ polynomially bounded, and $d,b$ supplied correctly or obtained with unique total transcripts. The exact rational order and the full Frobenius cycle counts on $\Gamma$ have unique polynomial-time transcripts on this promise. For geometrically equivalent pairs with these hypotheses one also obtains the exact number of rational comparisons, including zero. There is no restriction on divisibility of $b$ by the characteristic or on the common splitting degree. This result uses local section procedures. It does not assume an unrestricted optimal-record theorem.

## 1. Local inputs and size bounds

We use [arithmetic and graded sections, Sections 1–3](../FiniteFieldTensorEPAudit/circuits.md) and the subsection [One scalar section](../DisconnectedStabilizersAndTensorComparison/counting.md). For prescribed flags and an invertible graded map $a$, the section with graded part in $aR^\times$ for a commutative reduced unital graded algebra $R$ has a count and a matrix span obtainable with a unique transcript. We use this for the block direct sum of the named natural modules. The feasible graded parameters form a fiber of monomial equations in the units of a product of finite fields. Fixed left and right matrices give a lift of each parameter, and all lifts above it arise by multiplying by the generated strict triangular kernel. To span the parameters one groups coordinate characters that are proportional on the fiber by the integer relations on their exponents. Distinct characters of the homogeneous fiber are linearly independent, and the pairwise tests use only composita of pairs of fields. Take the span of lifts and close under the kernel generators. For the identity section the same character calculation with exponents multiplied by $b$ gives the span of $b$th powers of feasible grade matrices. The powers concern the commuting grades only.

Let $n$ be the sum of the three dimensions, $a_0$ the sum of their squares, $B=3^{a_0}n^3$. Affine Bézout bounds the sum of degrees of the component closures by $B$. Cut first by cubics in $a_0$ matrix entries, then by at most three determinants, then restrict to the invertible locus. For the cubic bound, in a tree of successive cuts keep components already contained in the next equation and charge a factor at most three only at a dimension drop. Each branch has at most $a_0$ drops.

Choose the least eligible prime $\ell>b$ such that
$$
             Q=q^\ell>100(n+1)b^{n+1}B
$$
and satisfying the conditions of [single-extension descent, Theorem 1](../PrimeFieldsAndTensorStabilizerOrders/Base.md). That result permits arbitrary polynomial lower thresholds for $\ell$. Work over $k_j=\mathbb F_{Q^j}$ for $1\le j\le b$ with $\phi=F^\ell$. Construct each over a common $k_1$ with fixed arithmetic conventions, using fixed subfields inside it for divisors of $j$. The least eligible prime has polynomial magnitude by the cited descent result. A single compositum of all degrees is unnecessary. The permutations $\phi,F$ have identical cycle lengths on any set of size $b$.

For $L=Q^j$ each $\phi^j$-stable component has one $C(k_j)$-coset of points by [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf). The unipotent radical is split over the finite field, and the quotient is a torus of rank at most $n$. The torus count is the product of $L-\zeta$ over the roots of unity given by the finite action on the character lattice. Indeed the rational points are the kernel of the Frobenius difference isogeny with that determinant in absolute value, separable since its differential is minus the identity. Exactness on rational points follows from Lang. Thus
$$
 \left||C(k_j)|/L^d-1\right|\le (1+1/L)^n-1<1/(8b).
$$
The size of any union of rational cosets divided by $L^d$ rounds to its component count.

If a subgroup of $H$ given by additional linear equations on entries has at least $L^d/2$ points over $k_j$, it contains $C$ geometrically. Otherwise its dimension is at most $d-1$, since equal dimension forces equal identity components. It then has at most $B L^{d-1}$ points. For the affine point bound, slice each positive-dimensional irreducible component by a nonconstant coordinate at each field value and use induction and the hyperplane degree bound. Dimension zero is immediate, as is containment of $C$ if $d=0$.

## 2. Complete lists without a common splitting field

For each $j$ guess flags on the named spaces and a unital commutative reduced algebra $R$ on the grades preserving the given blocks. Require $\phi$-stability, using echelon bases over $k_1$ for descended data. These guesses may vary with $j$. Verify the identity section
$$
 K=\{g\in H:g\text{ preserves the flags and }\operatorname{gr}(g)\in R^\times\}
$$
has at least $L^d/2$ points. For invertible flag-preserving maps the condition on grades is linear membership in $R$, by Cayley–Hamilton. Hence $C\le K$.

Guess a sorted list of at most $b$ distinct nonempty sections labelled by subspaces $D=aR$ in echelon form. Recover an invertible seed from a proposed space by splitting $R$ into its field idempotents $e_i$. Take the first nonzero echelon vector of each $De_i$, sum these vectors and check invertibility and $D=aR$ for the resulting $a$. For a genuine label every nonzero field multiplier is invertible on that summand, proving success. Use the local count to check nonemptiness. Distinct labels are disjoint on invertible grades, and every represented component is included in full, since $C\le K$.

For $s\mid j$, measure $v_{D,s}$, the number of represented components fixed by $\phi^s$. If $D$ is not $\phi^s$-stable use zero. Indeed a stable component would have a $k_s$-point, forcing its label stable. Otherwise descend $D$ by fixed-space linear algebra to the subfield of size $Q^s$ and apply the section procedure and rounding there. Every stable component contributes exactly one rational coset. Thus
$$
                  e_j=\sum_D\sum_{s\mid j}\mu(j/s)v_{D,s}
$$
counts represented components of exact period $j$, by Möbius inversion. This is at most the true number of such components even for arbitrary passing trial data.

Require both
$$
         \sum_{j=1}^b e_j=b,\qquad
         \sum_D v_{D,j}=\sum_{s\mid j}e_s\quad(1\le j\le b).
$$
The first equality forces every $e_j$ to be exact. The second forces the entire list at each degree, including labels supporting no component of exact period $j$. In particular every $H(k_j)$ is fully covered. The output number of cycles of length $j$ is $e_j/j$.

## 3. Uniqueness of the trials

Sum the spans of all listed sections to obtain the algebra $A=\operatorname{span}_{k_j} H(k_j)$ on the sum of the named spaces. Require the flags to be exactly the descending radical flags $J(A)^i V$ on each named module $V$, stopping at zero. The radical is uniquely characterized by nilpotence and separability of the quotient over the perfect field. Test ideal membership, nilpotence by powers and separability by the linear equations for a separability element. The flags are $\phi$-stable since the full rational algebra is.

On these flags the rational points of the unipotent radical of $C$ act trivially on the grades. Indeed they form a normal $p$-subgroup of $H(k_j)$ and act trivially on every simple module by the invariant fixed-space argument. The grade image $D_0$ of $C(k_j)$ is therefore an abelian group of order prime to $p$, coming from the torus quotient. Its span $R_0$ is commutative reduced by simultaneous diagonalization and is $\phi$-stable. This choice supplies a large identity section containing $C(k_j)$, so the point bound in Section 1 ensures geometric containment too. Complete lists then exist since each component contributes to just one label.

For any passing trial let $L_0$ be the grade image of $K(k_j)$. We have $D_0\le L_0\le R^\times$ and $|L_0/D_0|$ divides $b$, by the component map. In particular
$$
                  D_0^b\le L_0^b\le D_0,\qquad
                  [D_0:D_0^b]\le b^n .
$$
The last inequality bounds the kernel of powering on the simultaneously diagonalized group. The preimage of $D_0^b$ in $C(k_j)$ has at least $L^d/(2b^n)$ points. If its grade span were smaller than the span of $D_0$, some linear functional would cut $C$ properly while vanishing on the preimage. The upper bound $B L^{d-1}$ contradicts the field choice. In dimension zero the assertion is immediate. Thus the check
$$
                       R=\operatorname{span}_{k_j}(L_0^b)
$$
forces exactly $R_0$ and succeeds there. It is available by the local power-span calculation. This proves uniqueness of all trial data. Sum the unrounded counts at $j=1$ and use single-extension descent to recover $|H(k)|$.

## 4. Comparison

For a geometrically equivalent pair first obtain the two unique self-calculations. A $k_j$-comparison conjugates the rational stabilizers, so it carries the radical flags to one another. Repeat the section lists with maps between the two graded spaces and the source algebra $R$. If the radical flags have different shapes at a degree, require the empty comparison list at that degree. Each geometric comparison component is a translate of $C$, and there are exactly $b$ such components. Thus the two completeness checks give the unique lists again. Use descent on the count at $j=1$, treating zero separately. This gives both answers to rational comparison on the geometric promise. It does not certify that the two geometric orbits coincide.

