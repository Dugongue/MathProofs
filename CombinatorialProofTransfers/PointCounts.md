# Elliptic point counts from one binary matrix-completion pattern

For a commutative ring A with identity, let an anchored binary pattern specify some entries of a matrix by 0 or 1, including a leading 2 by 2 identity block. Its completion functor takes A to the matrices over A satisfying the prescribed entries and all 3 by 3 minors. Over a field this is the usual set of rank-two completions.

**Theorem.** There is an explicit 40 by 38 anchored binary pattern whose completion functor over every commutative ring A is naturally identified with pairs (x,y) of units of A satisfying y²=x³+x. For every k≥1 its number of completions over the field with q=5ᵏ elements is

\[
q-3-(1+2i)^k-(1-2i)^k.
\]

There is no modulus M and no list of rational polynomials indexed by q modulo M that agrees with the number of completions over every sufficiently large field of characteristic 5. Thus a single rank-two binary pattern has a non-PORC finite-field count.

## The exact pattern

Write every entry as the pairing of a row vector with a column vector. In the presence of the identity anchor this factorization is unique, even over a ring. In fact a matrix with blocks I₂,B,A,D has the required minors exactly when D=AB. Each entry of D−AB is the minor consisting of that entry and the corresponding two anchor rows and columns. Conversely the resulting matrix factors through a free rank-two module.

The following lists all observations. Different subscripted names label different positions even when their values coincide. Every unlisted entry is free.

Use anchor rows r₀,r₁ and columns c₀,c₁. Fix a row f and a column g by r₀g=r₁g=fc₀=fc₁=1. Fix columns d,e by r₀d=1, fd=0, r₁e=1, fe=0. Fix rows h,n₀,n₁ by hc₀=1,hg=0,n₀c₁=0,n₀e=1,n₁c₀=0,n₁d=1. Thus f,g=(1,1), d,h=(1,−1), e=(−1,1), n₀=(−1,0), and n₁=(0,−1).

For each scalar label t in {x,y,a,b,c,u,v}, add rows Rₜ,Dₜ,Qₜ,Pₜ and columns Uₜ,Vₜ,Kₜ,Lₜ. The observations for label t are

| Value | Entries |
| --- | --- |
| 0 | r₁Uₜ, Dₜd, r₀Vₜ, RₜKₜ, Qₜc₀, hLₜ, Pₜc₁ |
| 1 | Rₜc₁, RₜUₜ, DₜUₜ, DₜVₜ, n₀Kₜ, QₜKₜ, QₜLₜ, PₜLₜ |

Read t as the first coordinate of Rₜ. These assignments are precisely the prior MathProofs unit-wire chart. They identify the remaining vectors uniquely, as follows.

| Row | Value | Column | Value |
| --- | --- | --- | --- |
| Rₜ | (t,1) | Uₜ | (t⁻¹,0) |
| Dₜ | (t,t) | Vₜ | (0,t⁻¹) |
| Qₜ | (0,t⁻¹) | Kₜ | (−1,t) |
| Pₜ | (t⁻¹,0) | Lₜ | (t,t) |

Indeed RₜUₜ=1 makes t a unit. The remaining equations give these entries successively from Uₜ and Rₜ. Every displayed assignment satisfies the given observations.

For each triple (s,t,w) in [(x,x,a),(a,x,b),(y,y,c),(u,c,b),(v,c,x)] introduce its own row J and column H and prescribe JUₛ=JV_w=PₜH=n₁H=1 and JH=0. The unit coordinates give J=(s,w), H=(t,−1), so this forms exactly the equation st=w. Finally introduce one row W and prescribe WUᵤ=WVᵥ=Wg=1. This gives W=(u,v) and u+v=1. There are six fixed rows, five fixed columns, 28 of each for the seven unit labels, five multiplication rows and columns, and one final row.

The forced wire values are a=x², b=x³, c=y², u=b/c, v=x/c. The last equation is equivalent to y²=x³+x. Conversely if x and y are units satisfying this equation, every forced scalar is a unit and the formulas above determine one completion. They are taken using only ring operations and inversion of units, so they commute with every ring homomorphism. In scheme terms the completion scheme is the affine chart with coordinate ring

\[
\mathbb Z[x,y,x^{-1},y^{-1}]/(y^2-x^3-x).
\]

## The point count and non-PORC proof

Over the field with five elements the smooth projective elliptic curve E given by y²=x³+x has four points. The three affine points have x=0,2,3 and y=0. For x=1,4 the right sides are 2,3, which are nonsquares. The remaining point is the point at infinity. All four points of the geometric 2-torsion are therefore rational over the base field. In every extension field of characteristic 5, the points excluded by xy≠0 are exactly these four points.

The standard elliptic curve Frobenius formula now has trace 5+1−4=2 and characteristic polynomial T²−2T+5, with roots α=1+2i and β=1−2i. It gives #E(F_{5^k})=5^k+1−αᵏ−βᵏ. Removing the four points proves the claimed completion count.

For any positive modulus M, the powers of 5 modulo M are eventually periodic. On the 5-primary part they are eventually zero and on the coprime part they repeat with multiplicative order. On one resulting infinite progression k=k₀+dj, a putative residue polynomial P would satisfy P(q)−q=O(√q). This forces P(T)=T+C. It would follow that α^{k₀}(αᵈ)ʲ+β^{k₀}(βᵈ)ʲ is constant for all j≥0. Both αᵈ and βᵈ have modulus >1. If they are distinct, subtracting consecutive equations and then using j=0,1 gives an invertible 2 by 2 Vandermonde system with two nonzero coefficients, a contradiction. If they are equal, α/β is a root of unity. But α/β =(−3+4i)/5, whose rational trace is −6/5. A root of unity and its inverse are algebraic integers, so that rational trace would have to be an integer. This proves non-PORC.

## Exact universality for counts

**Theorem.** For every affine finite-type scheme X over Z one can explicitly stratify X into finitely many locally closed subschemes, each isomorphic over Z to an anchored binary rank-two completion scheme. Consequently for every finite field F_q its point count is a finite sum of counts of fixed binary anchored rank-two completion patterns that are independent of q. At each prime, its zeta function is a finite product of the corresponding completion zeta functions.

Compile integer coefficient polynomial equations for X into arithmetic gates with constants 0, 1, and −1. Introducing one variable and defining equation for each gate output is a coordinate-ring isomorphism, by elimination. For each assignment of zero or unit to every wire, impose that status on the compiled scheme. This gives a finite stratification by locally closed subschemes: any point with a residue field lies in exactly one stratum, and the structure on each stratum is given by quotienting by the zero wires and inverting the unit wires.

Simplify each gate within one stratum. At a multiplication gate, if either input is zero then the output is zero and the gate is automatic, unless the statuses are inconsistent and the stratum is empty. Otherwise both inputs are units and the output must be a unit. At an addition gate with one input zero, the other input and output agree. If both inputs are units and the output is zero, the second is the negative of the first. If all three are units, use the unit addition described above. Constants with inconsistent statuses give empty strata. Represent unit equalities as multiplication by 1, and negation as multiplication by −1. In the unit chart, t=1 is pinned by Rₜc₀=1 and t=−1 is pinned by Rₜg=0. All gates make any internal chart variables unique, and fresh rows and columns can be used for every gate. The empty strata can be omitted. If the base ring admits a zero ring test algebra, an inconsistent zero/unit requirement gives the zero coordinate ring, hence the empty scheme, as expected.

The matrix chart for each stratum is an isomorphism on coordinate rings by explicit elimination. Over fields, every wire is exactly zero or nonzero, so the count is the claimed sum. Taking the exponential of the series with coefficients #X(F_{p^k})/k gives the zeta product. The construction may have exponentially many strata. It gives exact counts over all finite fields with a finite collection of patterns for each fixed X.

## References

The construction uses the anchored chart and unique unit-wire gadgets from [Arithmetic and geometric universality at rank two](https://github.com/Dugongue/MathProofs/tree/main/RankTwoGeometricUniversality). The point count uses the elliptic curve Frobenius formula, as in [Schoof, Elliptic curves over finite fields and the computation of square roots mod p](https://doi.org/10.1090/S0025-5718-1985-0777280-6).


## Parsimonious counts of combinatorial witnesses

**Theorem.** From a Boolean circuit with one output, a polynomial-time algorithm constructs a single anchored binary rank-two pattern. Over every field of characteristic zero or at least seven, its completions are in bijection with the accepting input assignments of the circuit. The pattern is independent of the field. Over Z[1/30], the completion scheme is a disjoint union of one copy of the base for each accepting input assignment.

Use ordinary Boolean circuit gates AND and NOT. Each input and gate output is a unit wire constrained by s²=1. Work with the signs −1 and 1 for false and true. NOT is the equation z=(−1)x. Over these signs, the AND relation is exactly

\[
3+x+y+xy=4+z+z.
\]

The possible left partial sums after inserting x and then y are 2 or 4, then 1, 3, or 5. After adding xy the left value is 6 when both x and y are 1, and 2 otherwise. On the right the first partial sum is 3 or 5, and its final value is 2 or 6 according to z. All these values belong to {1,2,3,4,5,6}. They are units over Z[1/30], so the existing unit-addition and multiplication charts realize the equality with every auxiliary wire forced. Produce constants 2, 3 and 4 by the successive exact sums 1+1, 2+1 and 3+1. Pin the final Boolean output to 1. The distinction between 2 and 6 holds because 4 is a unit. The additions, multiplications and pinning take a bounded number of observations per original gate or input.

For the scheme statement, in any Z[1/30]-algebra A, solutions of s²=1 correspond to idempotents e=(s+1)/2. Given the input idempotents, their products with the corresponding complementary idempotents decompose A as a product of components indexed by ordinary Boolean input assignments. In each component every input is the prescribed sign. The gates force all output signs and all auxiliary entries uniquely by the displayed identities. Requiring the final sign 1 simply sets every rejecting component to the zero ring. Conversely any such product decomposition on accepting inputs yields the corresponding completion, and all operations commute with base change. This is the functor of points of the claimed finite union.

For example, take a circuit whose variables indicate edges in a bipartite graph, accepting exactly when every vertex meets exactly one selected edge. The completed matrices are then in bijection with perfect matchings. A circuit testing a binary parity-check matrix and one prescribed Hamming weight gives exactly the coefficient of that weight in a binary linear code's weight enumerator. Both map one combinatorial witness to one completed matrix, over all the stated fields with the same pattern. Taking a circuit for an arbitrary instance of Boolean satisfiability also makes counting anchored binary rank-two completions #P-complete under parsimonious polynomial-time reductions over each fixed finite field of characteristic at least seven. Membership guesses one canonical field symbol for each unobserved entry and tests all 3 by 3 minors.

## At most eight observations per row and column

All constructions above, including each individual stratum and the circuit compiler, also work with at most eight specified cells in each row and each column. The following transformation preserves the completion scheme over every ring. The explicit 40 by 38 elliptic pattern above is the smaller pattern before this transformation.

Use an anchored binary tree to duplicate the constant vectors. Each node consists of two rows and two columns. At the root these are the original anchor. For each child, prescribe the I₂ block between its new columns and its parent's two rows, and between its new rows and its own columns. The unique factorization with the original anchor forces the child basis vectors. The tree can have a private leaf for every external use of a fixed vector. Keep each leaf's private version of the six fixed rows and five fixed columns generated by the fixed observations in the first part of the construction. Redirect the external pairing to the same named vector of that leaf. The constant values and all their new entries are forced. An internal basis row has at most six observations, from its own two columns and at most two children. An internal nonroot basis column has four, from the parent rows and its own rows. At a leaf, the fixed-vector construction adds at most three observations to any of its four basis vectors, and the external use adds at most one. The nonbasis fixed vectors have at most four local defining observations plus the single external use.

For each scalar that is used multiple times, put separate copies on its external gate ports. Connect the copies by a directed path of equality gates tᵢ·1=tᵢ₊₁, using a fresh, pinned unit 1 at each equality. Retain any original pin as a separate port. Within a unit-wire chart a row has at most three observations and a column has at most three. A scalar copy is used once at an original gate port and at most twice for equality gates. Thus no variable-chart row or column exceeds six observations. Each new product row or column carries at most three pairings. The same is true for the row pinning the sum of two units to 1. The bounded-degree transformation takes linear size in the number of scalar uses and fixed-vector uses. Applying the same transfer to the counting reduction gives the parsimonious #P-completeness assertion with this bounded degree as well.

## Prior counting universality

Belkale and Brosnan used matroid realization spaces to show that graph hypersurface point counts generate the arithmetic of finite-type schemes in a localized counting ring. Halasi and Pálfy used systems prescribing ranks of multiple submatrices to realize arbitrary polynomial systems up to factors of q−1. Their elliptic example already gives finite-field counts that cannot be described by finitely many polynomials. The result here uses one global rank-two condition, only individually prescribed 0/1 entries, no count factor, and observations of bounded degree. Its uniform general construction is a finite stratification with a bound that can grow exponentially in the number of wires, whereas the single-pattern Boolean compiler has polynomial size. [Belkale–Brosnan](https://arxiv.org/abs/math/0012198) · [Halasi–Pálfy, §§2.1–2.2](https://zhalasi.web.elte.hu/papers/04.pattern3.pdf)


## Rank one has polynomial point counts

For every fixed binary pattern with a 1 by 1 identity anchor, its exact rank-one completion count over F_q is a polynomial in q. Consequently rank two is the first anchored rank that admits a non-PORC count.

The anchor gives a unique factorization into row scalars x_i and column scalars y_j, with the two anchor scalars equal to 1, and a matrix entry is x_i y_j. Consider the bipartite graph on all scalar positions whose edges are the prescribed 1 entries. Every vertex on a 1 edge must be nonzero. All row scalars in a connected component are equal, and every column scalar there is their reciprocal. The component containing the anchor has one choice. Each other component containing a 1 edge contributes q−1 independent choices.

If a prescribed 0 joins two vertices forced nonzero in this way, there are no completions. Every prescribed 0 joining a forced-nonzero vertex to another vertex forces the latter to zero. Discard the forced-zero vertices and the forced-nonzero vertices, and let H be the graph of prescribed 0 entries on the remaining positions, including isolated vertices. The nonzero support in H may be any independent set S. It contributes (q−1)^|S| assignments, since all equations on H are products required to vanish. If c is the number of 1-edge components outside the anchor component, the resulting count in the consistent case is

\[
(q-1)^c\sum_{S\text{ independent in }H}(q-1)^{|S|}.
\]

The sum is finite and its index set depends only on the fixed pattern. This establishes polynomiality over all finite fields.

