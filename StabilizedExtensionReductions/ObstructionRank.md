# The number of obstruction coordinates in projective extension

For fixed \(n\ge2\) and \(m\ge2\) write
\[
Y_{n,m}=\mathbb CP^{n-1}\cup_{m\eta_n}e^{2n},
\]
where \(\eta_n\) generates \(\pi_{2n-1}(\mathbb CP^{n-1})\). The stabilized projective-extension target is \(Y_{n,n!}\). Use finite simplicial pairs \((X,A)\) of dimension at most \(2n\) and explicitly given boundary maps to the target. A primary class is a homotopy class of extensions to \(K(\mathbb Z,2)\) relative to the given primary boundary map. Whenever one exists, these classes form a torsor over \(H^2(X,A;\mathbb Z)\). Counting modulo \(m\) below counts elements of this torsor modulo \(mH^2(X,A;\mathbb Z)\) that admit an extension. It counts primary classes, with no multiplicity from choices of a higher lift.

**Theorem 1.** For \(n=3,\ m=6\), let
\[
   r=\dim_{\mathbb F_2}H^6(X,A;\mathbb F_2).
\]
Extension, construction of an integral primary class and an obstruction primitive, and exact counting of admissible primary classes modulo six take \(2^r\,\mathrm{poly}(|X|+|f|)\) deterministic bit time. This holds with arbitrary boundary maps into \(Y_{3,6}\), without restrictions on \(H^6(X,A;\mathbb F_3)\). Conversely, any explicitly given system of \(r\) Boolean quadratic equations and \(t\) affine ternary equations reduces to one \(Y_{3,6}\)-extension instance. The two systems use the same variable indices, and the solution set of primary classes modulo six is exactly the product of their solution sets. The output has \(H^6(X,A;\mathbb Z/6)\cong(\mathbb Z/6)^{r+t}\) in this construction. In particular, with no ternary rows the binary obstruction dimension is exactly \(r\). The prescribed map in all the constructed instances is one fixed generator on \(S^2\).

Under the Exponential Time Hypothesis, even the fixed-marking decision problem has no \(2^{o(r)}\,\mathrm{poly}(|X|)\) algorithm. The lower bound on this parameter holds for every fixed factorial target \(Y_{n,n!}\) with \(n\ge3\), using the binary top-obstruction dimension in degree \(2n\).

**Theorem 2.** Fix \(n,m\) and let \(s\) be the largest number of cyclic summands, over primes \(p\mid m\), of \(H^{2n}(X,A;\mathbb Z/p^{v_p(m)})\). There is a one-sided randomized extension and witness algorithm of bit complexity \(2^{O_{n,m}(s)}\mathrm{poly}(|X|+|f|)\) with any fixed desired success probability less than one. A reported positive answer always has a checkable obstruction primitive. Thus logarithmically many top obstruction coordinates suffice for a randomized polynomial-time algorithm.

## From extension to field equations

The Hopf fibration identifies the \((2n-1)\)-stage of \(\mathbb CP^{n-1}\) with the fiber of the cup-power map \(K(\mathbb Z,2)\to K(\mathbb Z,2n)\) representing \(x^n\). Attaching the cell along \(m\eta_n\) replaces the fiber group \(\mathbb Z\) in degree \(2n-1\) by \(\mathbb Z/m\) and reduces the same \(k\)-invariant modulo \(m\). The stage projection permits exact relative extension decisions in dimension at most \(2n\), by lifting cell by cell into its \(2n\)-connected range.

Represent the fixed boundary stage map by a pair \(a_A,b_A\) with \(a_A\) an integral 2-cocycle and \(\delta b_A=\bar a_A^n\) modulo \(m\). A pair of fixed cocycles for the target can be precomputed and pulled back along the input simplicial map, using a fixed barycentric subdivision for compatible simplicial orderings. Solve the primary integer linear system \(\delta z=0,\ z|_A=a_A\). If it fails, the answer is negative. Otherwise take a solution \(z_0\) and use integral relative 2-cocycles \(v_i\) representing Smith generators of \(H^2(X,A;\mathbb Z)\), including any torsion generators. Write \(z=z_0+\sum_i x_i v_i\). The relative top obstruction is
\[
    [\bar z^n-\delta b_0]\in H^{2n}(X,A;\mathbb Z/m)
\]
for any cochain extension \(b_0\) of \(b_A\). Exact changes of \(z\) relative to \(A\) leave this class unchanged, by homotopy invariance of the primary lift, or the relative cup-product homotopy. Adding \(m\) times any relative class leaves the reduced cochain class unchanged. Hence we may count and solve on the stated quotient of the primary torsor. Smith coordinates and reduction modulo each prime power give an explicit presentation of this finite domain. The obstruction class is zero precisely when the remaining equation for a relative primitive is solvable. This is another integer linear system with modular slack variables. [Manin, *Rational homotopy type and computability*](https://arxiv.org/abs/2007.10632)

For \(n=3\), the two primary domains after Chinese remaindering are vector spaces over \(\mathbb F_2\) and \(\mathbb F_3\). Choose integer cocycle representatives of their generators. The coefficients in the relative cohomology-valued expansion in the variation coordinates obey the ordinary multinomial rule. Even-degree absolute and relative cocycles commute in a product with at least one relative factor, up to a relative coboundary. The constant term is the obstruction at \(z_0\). Modulo 3 all mixed terms vanish and each variable cube equals the variable, so the ternary problem is affine linear. Modulo 2 the fully distinct triples vanish, pure cubes are linear functions, and \(x_i^2x_j=x_ix_j\). This leaves one quadratic function per binary top coordinate. Polynomial-time cochain and normal-form computations produce all the polynomials with polynomial-sized coefficients and domain coordinates. The count of ternary solutions is a power of three or zero. It can be multiplied by the binary count because the two congruence choices combine independently inside the quotient of the primary torsor.

## Counting and finding a binary solution in \(2^r\) times a polynomial

For quadratics \(Q_1,\ldots,Q_r\) on \(\mathbb F_2^d\), the number of their common zeros is
\[
2^{-r}\sum_{\lambda\in\mathbb F_2^r}\ \sum_{x\in\mathbb F_2^d}
      (-1)^{\sum_{j=1}^r\lambda_j Q_j(x)}.
\]
The formula follows by summing the characters of the additive group of \(\mathbb F_2^r\). Each inner quadratic sum can be computed without enumerating \(x\). If \(x_i x_j\) occurs, write the quadratic as
\[
  x_ix_j+x_i a(w)+x_j b(w)+c(w),
\]
where \(w\) excludes those two variables and \(a,b\) are affine. The sum over \(x_i,x_j\) is \(2(-1)^{a(w)b(w)+c(w)}\). For example summing over \(x_j\) leaves only \(x_i=b(w)\), with a factor of two. Replace the remaining polynomial by \(c+ab\), reducing squares by \(w_i^2=w_i\), and repeat. An affine polynomial with a nonzero linear part has zero sum. A constant polynomial has sum equal to its sign times the domain size. All sign sums have polynomial bit length. Fix the binary variables successively and use the count to find a root. This takes only a polynomial factor more time. Lift the CRT solution to integral normal-form coordinates and solve for the obstruction primitive to obtain a compressed witness for actual extension.

## The converse and the ETH bound

Start with a wedge of one \(S^2\) for each variable and one more for an anchor \(h\). Prescribe the positive generator on the anchor alone, so \(h=1\). In a copy of the even-cell skeleton of \(\mathbb CP^2\times S^2\) below the top cell, identify the two coordinate spheres with any specified pair of variable or anchor spheres. These roles can be the same sphere. Use an attaching colimit with mapping cylinders to keep the wedge embedded. Each template adds no unpinned degree-two generators: its two generators are its role spheres. On a choice with role degrees \(a,b\), the top attaching map has obstruction \(3a^2b\), computed on the closed product from \((a u+b v)^3\). This holds for every primary extension on the skeleton since its degree-two class is fixed by its roles, and the skeleton has dimension four. Thus modulo 6 this template supplies the binary monomial \(ab\) and gives zero in the ternary factor. A linear term uses \(a=h\), and a constant term uses both roles equal to \(h\).

For a ternary monomial \(a\) or a constant use the top attachment of \(\mathbb CP^3\) with its single role sphere, taking two copies of the attachment in the signed sum. Its obstruction is \(2a^3\) modulo 6, which vanishes in the binary factor and equals \(2a\) in the ternary factor. A second coefficient is implemented by sign or a fixed multiplicity. Include one top cell per equation, attached by the signed sum of all its template maps in the skeleton. Additivity in \(\pi_5\) makes each top obstruction exactly the desired row, up to a unit in its prime field. The same wedge degree variables describe every primary class, since all models for the common lower skeleton are obtained by adding four-cells to the wedge up to homotopy relative to the wedge. There are no five-cells in this relative CW model, so the top cohomology is free on the top attachments with coefficients \(\mathbb Z/6\). The maps therefore preserve the precise paired solution sets. In particular a single binary quadratic row reduces to the one-coordinate polynomial-time extension problem.

For the explicit simplicial construction, fix triangulated role inclusion and top attaching-map templates once. For each row make the attaching sphere a connected sum of as many fixed marked \(5\)-spheres as there are terms. In collars, collapse the neck complement of the marked disks to a point, and on each resulting summand use the fixed attaching map or its orientation reverse. This is the standard pinch construction, with a finite collar template and a number of simplices proportional to the number of terms. Attach the mapping cylinder of the resulting simplicial sphere map and cone the free end. Role maps and the wedge have polynomial-size triangulations by the same mapping-cylinder construction. The new simplicial pair has the homotopy type of the relative CW model above, with the anchor subcomplex and its given map preserved. All dimensions and each individual template are fixed.

For every \(n\ge3\) the template \(\mathbb CP^2\times(S^2)^{n-2}\) has top cup evaluation
\[
   \frac{n!}{2}\,a^2 b_1\cdots b_{n-2}.
\]
With all but the first sphere role set to the anchor this is zero modulo \(n!\) precisely when the corresponding binary monomial vanishes. One top cell per Boolean equation now gives the same binary reduction at every fixed \(n\). In higher dimensions its lower template skeleton may contain many intermediate even cells, all below degree \(2n-1\), so it contributes no extra primary generators after the roles are identified.

To obtain a parameter lower bound, start with sparse 3-SAT. For a clause with literals \(\ell_1,\ell_2,\ell_3\), introduce a bit \(u\) and impose
\[
  u=(1-\ell_1)(1-\ell_2),\qquad u(1-\ell_3)=0.
\]
Exactly one auxiliary bit is possible for every satisfying assignment to the original variables. The two equations are quadratic, and the number of rows is at most twice the number of clauses. The sparsification lemma makes a \(2^{o(r)}\mathrm{poly}(|X|)\) algorithm for these output pairs contradict ETH. This lower bound is for general pairs with a fixed marked input map. [Impagliazzo, Paturi and Zane, *Which problems have strongly exponential complexity?*](https://cseweb.ucsd.edu/~russell/ipz.pdf)

## An algebraic application to equations in variable finite groups

Let \(B:U\times U\to V\) be an explicit bilinear map between vector spaces over \(\mathbb F_2\), and give \(U\times V\) the group law
\[
   (u,v)(u',v')=(u+u',v+v'+B(u,u')).
\]
The input may specify \(B\) and the dimensions, so the group can have exponentially many elements in its representation length. Consider equations with constants given by circuits of multiplication and inverse in this group. An assignment may also be required to obey arbitrary affine equations on the scalar coordinates. The first coordinate of each circuit node is an affine polynomial in the scalar input coordinates. The second is a quadratic polynomial, by the group law and the inverse formula \((u,v)^{-1}=(u,v+B(u,u))\). This representation can be computed symbolically gate by gate in polynomial time, even for circuits with shared values. In particular no expansion into long words is required.

Use Gaussian elimination on the first-coordinate equations and on any affine conditions. On the resulting affine parameter space reduce the second-coordinate equations as polynomials of degree at most two, using \(x_i^2=x_i\). Eliminate affine combinations of these rows at any stage by further Gaussian elimination and substitution. Compute a basis of the remaining polynomials, or use the number of quadratic rows as a bound. With \(r\) rows left, the preceding construction is a single \(Y_{3,6}\) instance with \(r\) binary obstruction coordinates. Its binary primary coordinates recover the original group solutions bijectively after the affine substitution. The ternary coordinates are free and can be pinned to zero with affine ternary rows if unweighted counting of the exact product is desired. This supplies \(2^r\mathrm{poly}(\text{input size})\) decision, witness and exact counting, uniformly in the presented bilinear groups. Existing results on polynomial equations and circuits over fixed finite nilpotent groups already give tractability in their fixed-parameter regimes. The reduction here preserves the remaining quadratic constraint count and is uniform in the input presentations. [Földvári and Horváth, *Solving a fixed number of equations over finite groups*](https://link.springer.com/article/10.1007/s00012-020-00701-6) · [*Even faster algorithms for CSAT over supernilpotent algebras*](https://arxiv.org/abs/2002.08634)

## Randomized parameter bound for all fixed dimensions and moduli

Work at a prime power \(q=p^a\mid m\). Smith coordinates give at most \(s\) polynomial equations of degree at most \(n\) modulo powers \(p^b\) with \(b\le a\). Treat a smaller modulus equation as a modulo-\(q\) equation after multiplying by \(p^{a-b}\). The independent primary parameters range over cyclic \(p\)-groups of orders dividing \(q\), including the reductions of free parameters. Sample each uniformly and encode an order-\(p^h\) parameter using \(h\) independent base-\(p\) digits. Substitute the digit expansions into the integer polynomials. The degree remains at most \(n\), so each new monomial involves at most \(n\) digit variables.

For a congruence \(F=0\bmod q\), write \(F\) as a sum of its monomial terms \(F_i\), including the constant term. Work in power series over \(\mathbb F_p\), truncated modulo \(T^q\), and use
\[
   (1+T)^F=\prod_i(1+T)^{F_i}.
\]
This identity holds pointwise for all integer values, including negative values by the formal inverse. Every coefficient of a factor is a function of at most \(n\) digits, so its unique representative with each degree at most \(p-1\) has total degree at most \(n(p-1)\). The \(T^{p^j}\) coefficient of the product has degree at most \(n(p-1)p^j\), since each positive exponent chosen from a factor costs at least one power of \(T\). It equals the \(j\)-th digit \(d_j\) of \(F\bmod q\) by the characteristic-\(p\) binomial identity. Consequently the root indicator \(\prod_{0\le j<a}(1-d_j^{p-1})\) has degree at most \(n(p-1)(q-1)\). Multiplying the at most \(s\) indicators gives a polynomial function of degree at most \(D=ns(p-1)(q-1)\). This bound is on its degree, and the algorithm evaluates the original equations.

A nonzero reduced polynomial function of degree at most \(D\) on independent uniform digits has nonzero probability at least \(p^{-D}\). Induct on the number of variables, taking the highest nonzero coefficient in the last variable. If the exponent there is \(e>0\), the leading coefficient is nonzero with probability at least \(p^{-D+e}\) and the remaining polynomial has at least one nonzero value on \(\mathbb F_p\). If \(e=0\), apply induction without that variable. This also covers constant functions. Hence, for a soluble local system, \(O(p^D)\) independent samples suffice for constant success probability. Repeat a constant number of times for the finitely many prime factors and use CRT and normal form as above. Negatives have no witnesses that pass the equation check. This proves the claimed bound and recovers a genuine relative extension through its cochain data.

The polynomial-time reductions and complexity bounds are written proofs. Lean independently checked the binary Gauss-pair identity without axioms. Exact replay compared the reference solver with exhaustive counting on 768 small systems.
