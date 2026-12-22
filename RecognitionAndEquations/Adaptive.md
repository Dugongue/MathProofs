# Hard instances of determinant recognition and adaptive arithmetic tests

Work over the complex numbers. Write $X_d$ for the closure of homogeneous size-$d$ determinants of linear forms in $d^2$ variables. We use the construction in [Determinant separators with free linear operations](../FreeLinearSeparators/Proof.md), in particular its trilinear projection theorem and Sections 1 through 5. The two extensions here are an affine Boolean family and a lower bound for randomized recognition with branching.

## Theorems

1. There are uniformly constructible affine maps $b\mapsto F_b$ on Boolean cubes, with integral coefficients of polynomial total sparse bit length, such that deciding $F_b\in X_d$ given the bits is NP-complete. Even the sparse form alone suffices for NP-hardness. On this family membership is equivalent to **exact** determinantal representability. Every negative instance simultaneously has the following property. Each polynomial in monomial coefficients vanishing on $X_d$ but nonzero there has degree $\exp(\Omega(d^2))$ or greater and requires $\Omega(d^{5/2})$ binary nonscalar multiplications even in the division-free border model with affine operations free. The forms use $2d+2$ essential variables, with the remaining variables unused.
2. For **each** negative instance there is a polynomial family through it on which recognizing membership in $X_d$ costs $\Omega(d^{5/2})$ products or divisions on generic inputs, even allowing adaptive affine operations and equality tests for free. This holds in expectation with bounded two-sided error. There is also a tradeoff between the number of tests and their degrees along the generic path.

The generic inputs in the second statement range over complex parameters. The second statement does not give a time bound at a particular Boolean input. In particular it does not rule out a cheap equality test isolating a prescribed negative point.

## A Boolean family with two additional choices

Index the input bits by all signed clauses of length three on $m$ Boolean variables, using any fixed ordering and allowing repetitions. A bit selects its clause. Satisfiability of the selected clauses is NP-complete by the usual 3-SAT theorem. Deleting unused variables and renumbering gives polynomial length in the reduction from a list of clauses.

Here are the ingredients we use from the cited construction.

* Its labels are vector spaces $L_i$ with trilinear tests on distinct triples. For
  $d=1+3\sum_i\dim L_i+h$ with $h\ge0$, Section 1 gives an affine-linear map of the test coefficients to forms after homogenization and extension. A split $L_i=V_i\oplus W_i$ making both pure restrictions of every test zero gives an exact determinant. Membership in $X_d$ implies such vanishing for subspaces with dimensions summing to $\dim L_i$, possibly intersecting. In particular each one-dimensional label still has one of two colors. Nonzero singleton triple tests impose not-all-equal (NAE).
* Fix $r=k$ a large multiple of 32. Section 5 uses two tests controlled by the same singleton. We give their roles to **separate** singletons $P,Q$. The last line test uses $P$ with a fixed $V$ multiplier. It is active for $P=V$. The first evaluation test uses $Q$, forcing the large-subspace condition when $Q=W$. Leave the other tests unchanged, omitting the old switch and its copying constraints. Before adding Boolean labels the total label dimension is $O(r)$.
* In detail, at $s=\theta=0,H=0$ the active line test is impossible even in the dimension-sum model. For general $s,H$ it admits complementary solutions at $N=\exp(\Omega(r^2))$ distinct values of $\theta$. When inactive, complementary solutions exist at $s=0$ and at general $s$, independently of $H,\theta$, by the choice of line and fixed complements in Section 4.
* For $Q=W$, all three $4r$-dimensional labels of the trilinear parameter $T$ have $V$ dimensions at least $3r$. Thus the diagonal $T_*=\sum_{i=1}^{4r}x_i y_i z_i$ is impossible even in the dimension-sum model. A general element of the first $V$ has at least $3r$ nonzero entries, giving a pairing of rank at least $3r$, too large to vanish on the other two $V$ spaces. On the other hand this branch gives exact determinants for general mixed forms, meaning forms zero on both pure blocks for general splittings of dimensions $3r,r$. For $Q=V$ every $T$ works by placing the first label entirely in $W$, the other two entirely in $V$, and the three dual labels entirely in $W$.

Take $V$ as true. Add the Boolean clauses
$$
 P\lor \neg Q\lor C
$$
for each selected clause $C$. For clarity, an OR of five literals is NAE on the five literals and a fixed false label. Split a longer NAE on $a,b,R$ into NAE on $a,b,u$ and NAE on $\neg u,R$ with a fresh existential bit $u$. If $a=b$ then $\neg u=a$ is forced, giving exactly the original condition. If they differ the first triple is automatic and one can choose the other sign to satisfy the second condition. Repeat to triples. Use fresh occurrence labels, forcing equality by two oppositions. Opposition of distinct labels $A,B$ uses three fresh labels, the three triples containing $A,B$ and one fresh label, and the triple of the fresh labels. This enforces precisely opposition. These conventions avoid repeated test triples. Multiply each NAE triple for the split clause by its selection bit, leaving all sign and copy constraints intact. For a deselected clause the auxiliary bits are unrestricted. Thus the coefficients are affine in the input bits even though the meaning of a clause involves a disjunction.

Set $r$ to a multiple of 32 comparable to the cube dimension and use $h=0$. Then $d=\Theta(r)$. Use the integral scaling of Section 6 (binomial expansions, integer evaluations, rational markers and common denominator clearing of polynomial bit length), independent of all parameters. The new tests are singleton triples with integral entries. The underlying affine polynomial has degree at most four in $2d+1$ variables, so homogenization to degree $d$ preserves polynomial total sparse length. Its essential dimension is $2d+2$ by the first derivative argument of Section 6 with no additional block. Indeed the linear $z$ term detects the $z$ and homogenizing directions, the nondegenerate quadratic pairing detects all paired directions and two independent marker matrices are read on the mixed paired terms.

Specialize to $s=\theta=0,H=0,T=T_*$. Any border solution forces $P=W,Q=V$, hence satisfiability. Conversely for a satisfying assignment choose those colors, disabling both obstructions, and obtain an exact determinant. This proves the claimed decision equivalence.

Fix any unsatisfiable input. Write $G(T,s,H,\theta)$ for its family before specialization. If a separator is nonzero at the specialization, its pullback is nonzero there as well. Setting $P=Q=V$ satisfies the Boolean part regardless of the bits. For general $s,H$ the $N$ values of $\theta$ above give exact determinants for every $T$. Since $G$ is affine in $\theta$, the root count forces degree at least $N$, by polynomial identity in the other parameters. Setting $P=Q=W$ also satisfies the Boolean part. At $s=0,H=0,\theta=0$ the pullback in $T$ vanishes on the closure $Y$ of the mixed forms. Every independent list of at most
$$
 q=r^2\lfloor\sqrt r\rfloor
$$
linear readings of $T$ has dense image on $Y$ by the cited projection theorem. Thus the pullback cannot factor through so few readings. A circuit with $a$ products and arbitrary affine operations factors through at most $2a+1$ readings by recording the direct input part of each operand and the output. The same bound passes to limits since the least number of readings is the rank of the list of first derivatives in characteristic zero, a closed upper-bound condition by minors. This proves the first theorem.

## Adaptive recognition

Consider any finite computation tree with complex constants and tests for equality to zero. Allow divisions where defined. Charge each binary product or division one unit and all affine operations and tests zero. Require the tree to be defined on the family. Allow any finite distribution over such trees with error at most $\epsilon<1/2$ at every input. This includes arbitrary bounded finite coin budgets. The input is the coefficient vector, not hidden witnesses.

There is a common dense open set of parameters on which the answer is negative and each tree follows its own fixed path. Indeed $X_d$ is closed and the family contains a negative point. Each test on the generic path is a rational function of the parameters, either zero identically or nonzero on a dense open. Use the intersection of the resulting finitely many open sets. Write $a$ for a tree's charged cost on this path and $t$ for its number of tests there.

Fix general $s,H,\theta$ so these paths hold for generic $T$ and the inactive line construction works. Compare such a generic input with a general point of $Y$ at the same external parameters. The latter is positive by the $W,W$ choice and closure. The variety $Y$ is irreducible by its parametrization by invertible basis changes and mixed entries.

Whenever $2a+1\le q$, both inputs take the same path for general choices. In fact each test factors rationally through at most $2a+1$ linear readings of $T$ by the operand count, because the coefficient vector is affine in $T$. This statement is per test, without a bound on the number of distinct free readings used along the path. Each division operand has the same property. Discard dependent readings separately for each expression. Density preserves every generic nonvanishing, including that of divisors, and every rational identity persists wherever defined. Irreducibility lets us impose these finitely many open conditions simultaneously on $Y$ for every cheap tree. Induction along each path proves the claim. Coupling by the same tree on the two inputs now gives
$$
 \Pr[2a+1>q]\ge 1-2\epsilon.
$$
This proves the expected lower bound on generic negative inputs. It also holds on general positive inputs in this comparison if the cost is measured there. Indeed any tree whose answers differ must incur more than $(q-1)/2$ charges **before the first differing test**, by applying the same argument to every cheap prefix of every generic path.

There is a second comparison on the same generic paths. Fix general $T,s,H$ and vary $\theta$. The $N$ positive values each differ in answer from a generic negative input. Any tree taking a different branch there must do so at a generically nonzero test becoming zero. For precision, along the path maintain one polynomial denominator for the inputs, previous charges and affine combinations. All numerators and the denominator start in degree at most one in $\theta$. A product can square the common denominator. For division of $A/D$ by $B/D$ use $DB$ with new numerator $AD$. Earlier numerators are rescaled accordingly. Thus all degrees are at most $2^a$, and the denominator stays nonzero up to the first divergence since divisions on that prefix are defined. A tree can distinguish at most $t2^a$ of the positive values along this path. Summing the coupled success inequalities gives
$$
 \mathbb E[\min(N,t2^a)]\ge(1-2\epsilon)N.
$$
This last tradeoff allows a tree to spend many free tests. The projection bound is independent of their number.

The arithmetic lower bound concerns exact equality branching over the complex numbers. It does not address order tests, bit algorithms or superpolynomial unrestricted circuit lower bounds.
