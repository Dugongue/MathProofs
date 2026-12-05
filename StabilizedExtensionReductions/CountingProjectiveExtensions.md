# Realizing polynomial congruences by stabilized projective extension

Fix an integer \(n\ge 2\), set \(P_n=\mathbb{CP}^{n-1}\), and write \(m=n!\). The inputs are connected compact oriented triangulated PL \(2n\)-manifolds \(M\) with a simplicial map \(f\colon\partial M\to P_n\). The stabilization is the interior connected sum with \((S^2)^n\).

**Theorem 1 (realization).** For fixed \(n\ge 3\), let \(q>1\) and \(e\ge2\) be fixed integers with \(q\mid e!\). If \(n\ge e+D\), every polynomial \(F\) of total degree at most \(D\) over \(\mathbb Z/q\) can be reduced to the stabilized projective extension problem. The reduction runs in polynomial time on a list of monomials and variables. The integral primary extensions form an explicitly parametrized affine lattice \(\mathbb Z^N\), with one coordinate for each input variable, and their integer top obstruction at parameter \(x\) is \(mF(x)/q\) modulo \(m\). Thus the reduction preserves precisely the root set in the primary coordinates modulo \(q\). For \(q=p\) prime, the same statement holds whenever \(n\ge p+D-1\), using a Frobenius power.

**Theorem 2 (counting threshold).** The problem of counting the primary residue classes modulo \(m\) that admit an extension after stabilization is in FP for \(n=2,3\) and is \(\#\mathsf P\)-complete under polynomial-time one-call metric reductions for every fixed \(n\ge4\). Hardness holds on the explicit manifold family constructed below, where the primary lattice is free. The polynomial-time existence result holds throughout this family.

Here a primary extension is a relative homotopy class of extensions of the induced map to \(K(\mathbb Z,2)\). The set of primary extensions, when nonempty, is an affine torsor for \(H^2(M,\partial M;\mathbb Z)\). Primary residue classes are obtained by quotienting this torsor by \(mH^2(M,\partial M;\mathbb Z)\). A residue class is counted once if its top obstruction is zero modulo \(m\). This definition counts the primary data on \(M\), with extension over the stabilizing summand permitted. Counting homotopy classes of all completed maps is a different operation.

## The obstruction as an integer-valued function

The homotopy fibre of the map \(K(\mathbb Z,2)\to K(\mathbb Z,2n)\) with class \(x^n\) is the \((2n-1)\)-type of \(P_n\). This follows from the sphere bundle of a direct sum of \(n\) copies of the universal complex line, whose Euler class is \(x^n\). This stage determines existence of a relative lift on a \(2n\)-dimensional source, because the map from \(P_n\) to the stage is \(2n\)-connected. In a simplicial cocycle presentation, choose an integral two-cocycle \(a\) on \(P_n\) representing \(x\), and prescribe \(z|_{\partial M}=f^*a\). The obstruction is the relative class of \(z^n\), since \(a^n\) vanishes as a cochain on the \((2n-2)\)-dimensional triangulation of \(P_n\). It is measured by evaluation on the relative fundamental class. Subdivision supplies ordered simplicial cochains whose cup products are natural under the simplicial maps at issue.

More explicitly, if \(z_0\) is one integral primary extension cochain and \(u\) is a relative cohomology class of degree two, then
\[
 O(z_0+u)=O(z_0)+
 \sum_{i=1}^{n}\binom ni
 \big\langle [z_0]^{n-i}u^i,[M,\partial M]\big\rangle.
\tag{1}
\]
Every mixed term contains a relative factor, so the expansion follows from graded commutativity in the absolute-relative cup module. Equation (1) also shows that the obstruction is well-defined modulo \(m\) on primary residues. On \((S^2)^n\) the top power of a class with coordinates \(t_1,\dots,t_n\) evaluates to \(m\,t_1\cdots t_n\). The connected-sum pinch adds this to the original obstruction, and taking \(t_2=\cdots=t_n=1\) gives any multiple of \(m\). This proves the stabilization criterion directly.

## A manifold construction that ties cup-power coordinates

Use oriented closed blocks of dimension \(2n\), each a product of a complex projective space and spheres, with the standard coordinate generators of \(H^2\). Use a block \(S^2\times S^{2n-2}\) for each input variable and for one anchor. These carrier blocks have a single degree-two coordinate and zero \(n\)th cup power. Each monomial block has a prescribed label on every coordinate, drawn from the variables and the anchor.

For each label, list all its occurrences, including its carrier, and join consecutive occurrences by an equality constraint. Thus each coordinate is used in at most two equalities. The geometric construction uses a dedicated connected-sum neck for each equality. At each endpoint choose a separate embedded oriented coordinate sphere representing the dual of that coordinate. In a product these spheres are copies of a projective line or of a two-sphere factor, and finitely many representatives can be chosen pairwise disjoint by general position in dimension \(2n\ge6\). The standard representatives and their disjoint perturbations can be fixed for each block template before reading the input. Excise a small ball centered on each chosen sphere, meeting it in a standard disk. For each equality glue the two port spheres by an oriented neck. Attach the two punctured coordinate spheres by an annulus through that neck, with orientations giving the difference of the two coordinate classes. To see that the required orientation is available, the gluing of port spheres can reverse the ambient orientation while either preserving or reversing orientation along the coordinate circle, by selecting the reflection in its plane or in a transverse direction. A constraint within a block uses two ports of that same block. Add unused disjoint ports and a chain of plain necks between the blocks to make the result connected.

Denote the resulting closed oriented manifold by \(X\). Its degree-two cohomology is the direct sum of the block degree-two groups, and evaluation of an \(n\)th cup power is the sum of the block evaluations. One way to see this is to collapse each neck's spherical cross-sections to obtain the graph of capped blocks joined by intervals. Collapsing a tree of paths between the chosen attachment points gives a wedge of the block spaces and a graph up to homotopy. The local pinch has degree one onto each block, by excision at a point away from all the ports. The cohomology in degree two and the cup formula follow, with cross-block products zero. Cycles among the necks add graph classes only in degree one in this description and do not enter the formula.

The equality spheres are disjoint because the chosen copies and necks were disjoint. Remove disjoint open normal disk neighborhoods of these spheres and of an additional anchor coordinate sphere in its carrier. The resulting manifold is \(M\). It is connected because these cores have codimension at least four. By the Thom isomorphism and excision, restriction from \(X\) to \(M\) is an isomorphism in degree two. Indeed, the cohomology of the pair is zero below degree \(2n-2\). The boundary of each removed neighborhood is a sphere bundle over \(S^2\) with fibre \(S^{2n-3}\). Its first cohomology is zero, and its second cohomology identifies with that of the core, with restriction given by pairing against that core. These conclusions also follow from the cellular or Serre filtration since \(2n-3\ge3\).

Take \(f\) constant on each equality boundary. On the anchor boundary, take the projection to the anchor sphere followed by its degree-one inclusion as \(\mathbb{CP}^1\) in \(P_n\). The equality constraints then identify precisely the coordinates carrying a common label, and the anchor coordinate is one. All the variable coordinates remain free. Since \(H^1(\partial M;\mathbb Z)=0\), the exact sequence of the pair identifies the group of primary differences with the kernel in absolute degree two, which is exactly the free lattice on the variables. An absolute class with the correct restrictions has an integral cocycle with the prescribed boundary values, by correcting a representative by a coboundary extending the boundary difference.

On each removed neighborhood, \(f\) has an actual extension to \(P_n\), either constant or via the anchor disk-bundle projection. The cocycles from these extensions glue to the specified primary data on \(M\). The cup obstruction evaluates to zero on each removed neighborhood, as those maps factor through a two-dimensional complex. Therefore \(O\) on \(M\) is exactly the closed cup evaluation on \(X\) at the constrained coordinates. This verifies the integer obstruction before reduction.

For complexity, the number of sphere copies and ports per block is bounded by a constant depending only on fixed \(n\). The cap, annulus, normal neighborhood, and port-boundary pieces can all be chosen from a fixed library of finitely triangulated PL pieces. In particular, cut a normal neighborhood of each equality sphere where its annulus meets a middle spherical cross-section of its neck, so the removal glues along the same triangulated boundary annulus neighborhood. The templates on the two sides of each port are fixed and can be given a common boundary triangulation. Twisting of normal bundles causes no obstruction to this construction, since only the constant map is needed on the equality boundary. Choose the anchor neighborhood in its standard product normal chart, where the projection is simplicial after a fixed subdivision. At most two barycentric subdivisions of the assembled pieces turns their gluing by simplicial face identifications into a triangulation with distinct simplex vertices, with only constant overhead in fixed dimension. The variable carriers, monomial blocks, neck pieces and boundary map therefore have size linear in the number of these pieces. The list of incidences and template identifications can be generated by scanning the input variable and monomial lists.

## Encoding the congruence

On the monomial block
\[
 B_e=\mathbb{CP}^{e}\times (S^2)^{n-e}
\]
a degree-two class with coordinates \(a,b_1,\dots,b_{n-e}\) has top evaluation
\[
    \frac{n!}{e!}\,a^e\,b_1\cdots b_{n-e}.
\tag{2}
\]
Indeed only the exponent tuple \((e,1,\dots,1)\) survives the cup-power expansion. For a monomial of degree \(d\le D\), fix \(a\) to the anchor and label \(d\) sphere coordinates by the variable factors of the monomial, with repetition allowed. Pad the other sphere coordinates by the anchor. A coefficient \(c\bmod q\) is represented by \(c\,e!/q\) copies for \(0\le c<q\). For fixed \(n,q,e\) this is a constant number of copies per term, and gives contribution \((m/q)c\) times the monomial value. For the constant monomial use only anchors. If \(q=p\) is prime, instead take \(e=p\) and put one factor of a nonconstant monomial in the projective coordinate, using \(a^p\equiv a\bmod p\). The other coordinates carry the remaining factors with anchor padding. This gains one in the maximum degree and proves Theorem 1.

For \(q=2\), use \(e=2\) and the Frobenius case. The formula gives a direct reduction from any fixed number \(h\) of Boolean polynomial equations of degree at most \(D\) whenever \(n\ge hD+1\): replace \(F_1=\cdots=F_h=0\) over \(\mathbb F_2\) by
\[
       1+\prod_{j=1}^{h}(1+F_j)=0.
\]
The expansion has polynomial size for fixed \(h,D\). The original Boolean assignment is recovered by reducing the primary coordinates modulo two. For any fixed prime \(p\), the same construction uses \(1-\prod_j (1-F_j^{p-1})\) and the dimension bound \(n\ge p+hD(p-1)-1\), provided \(n\ge3\). These are geometric witness reductions, with no auxiliary existential assignments on the manifold for the polynomial combination. The fixed number of source equations is essential to these size and dimension statements.

## Counting at the first two values of \(n\)

Compute the integral primary equation and the finitely generated group of relative primary differences by integer normal forms. If the primary equation fails, the count is zero. Otherwise choose \(z_0\) and cocycle representatives of generators for the free part. Torsion differences have no effect on (1), since each term involving such a difference is torsion in top relative integral cohomology, while this group is \(\mathbb Z\). Multiply the resulting free-coordinate count by \(|T/mT|\), where \(T\) is the torsion subgroup. Each remaining coordinate ranges over \(\mathbb Z/m\).

For \(n=2\), the mod-two function of these coordinates is affine linear. In its cup-power expansion all mixed quadratic coefficients are even and \(x^2=x\) as a function over \(\mathbb F_2\). This case is counted by linear algebra.

For \(n=3\), work separately modulo two and three by the Chinese remainder theorem. Modulo three the function is affine linear, because mixed coefficient multiplicities are multiples of three and \(x^3=x\). Modulo two it is quadratic as a Boolean function: terms involving three distinct varying coordinates have coefficient divisible by six, and repeated coordinates reduce by \(x^2=x\). The quadratic root count is also polynomial. For a quadratic \(Q\) on \(b\) binary coordinates, split its polar alternating bilinear form into symplectic pairs and radical coordinates by Gaussian elimination. In these coordinates it has the form
\[
 c+\sum_{i=1}^s(x_i y_i+\alpha_i x_i+\beta_i y_i)+\ell(r).
\]
If \(\ell\ne0\), exactly half of the assignments are roots. Otherwise the signed sum over the \(b\) coordinates is
\((-1)^{c+\sum_i\alpha_i\beta_i}2^{b-s}\), since the two-variable sum for each pair is \(2(-1)^{\alpha_i\beta_i}\). The root count is half of \(2^b\) plus this signed sum. Cup expansion, normal forms, and all arithmetic here take polynomial bit time, since \(n\) is fixed. The mod-two and mod-three counts multiply, proving the low-dimensional half of Theorem 2.

## Hardness from dimension eight

Counting primary residue classes belongs to \(\#\mathsf P\) for every fixed \(n\). Integral normal forms give the affine group of possible residues with free and torsion coordinates, each of bounded range because \(m\) is fixed. Guess one canonical representative for every coordinate and accept if its cup obstruction is zero modulo \(m\). Checking a residue uses polynomial time, and there is one guess for each primary residue.

For the lower bound it suffices to count roots of cubic Boolean polynomials. Here is a direct one-call reduction from counting satisfying inputs of a Boolean circuit. Give each gate its own output wire. Use a list \(g_1,\dots,g_\ell\) of degree-at-most-two equations over \(\mathbb F_2\) on all \(N\) wires, one equation for each AND or NOT gate and one for the output pin. Thus an AND gives \(xy+z=0\), a NOT gives \(1+x+z=0\), and the output is fixed to one. Gate values are uniquely determined by the free inputs, so the number of wire assignments satisfying all the \(g_j\)'s is exactly the number \(S\) of satisfying circuit inputs. Include a tautological equation if needed to ensure \(\ell\ge1\).

The cubic
\[
          F(x,t)=\sum_{j=1}^{\ell}t_jg_j(x)
\]
has \(2^\ell\) choices of \(t\) yielding zero at each satisfying \(x\), and \(2^{\ell-1}\) choices at all other \(x\). Consequently its root count is
\[
         2^{\ell-1}(2^N+S).
\tag{3}
\]
Realize this cubic in dimension \(2n\) using Theorem 1 with \(p=2\). Every binary value of a primary coordinate has exactly \(m/2\) lifts modulo \(m\), and there is no torsion in the relative primary lattice of this construction. Its extension residue count \(L\) is therefore
\[
      L=(m/2)^{N+\ell}2^{\ell-1}(2^N+S).
\]
Division by the known factor and subtraction of \(2^N\) recover \(S\) from the one count. All integers involved have polynomial bit length. Since counting circuit witnesses is \(\#\mathsf P\)-complete, this proves hardness at every fixed \(n\ge4\).

The cubic counting mechanism is classical. The topological contribution is its exact realization inside the same single-obstruction manifold problem that admits polynomial-time extension decision, together with the matching polynomial counts in dimensions four and six. For comparison, the counting literature already establishes hardness for cubic Boolean roots and supplies quantum-circuit applications of the corresponding signed sums. [Valiant, *The complexity of enumeration and reliability problems*](https://doi.org/10.1137/0208032) · [Cheng and Wan, *On the list and bounded distance decodability of Reed–Solomon codes*](https://www.cs.cmu.edu/~venkatg/pubs/papers/mod-root-count.pdf) · [Bremner, Montanaro and Shepherd, *Average-case complexity versus approximate simulation of commuting quantum computations*](https://arxiv.org/abs/1504.07999)

## Deterministic relative approximation

**Theorem 3.** For every fixed \(n\ge2\), there is a deterministic fully polynomial approximation scheme for the count in Theorem 2. It detects zero counts exactly.

As above, compute the primary affine lattice and ignore torsion coordinates during the obstruction test, multiplying by their exact contribution at the end. The count of admissible free-coordinate residues is \(m^b\) times the acceptance density of an integer polynomial \(F\) of degree at most \(D=n\) modulo \(m\). By the Chinese remainder theorem this density is the product of the separate acceptance densities modulo \(q=p^a\) for the prime powers dividing \(m\). It suffices to handle one fixed \(q\).

Substitute the base-\(p\) digits of each variable as independent variables over \(\mathbb F_p\), using their representatives \(0,\dots,p-1\) for the integer evaluation. The substituted polynomial still has integer degree at most \(D\). For the formal series \((1+T)^{F(x)}\) in characteristic \(p\), factor it as the product of \((1+T)^{c_M M(x)}\) over the monomials \(M\) of the substituted polynomial. The factors are defined even for negative exponents, since \(1+T\) is a unit in the formal series ring. Each factor has constant \(T\)-coefficient \(1\), and each other coefficient, as a function of the field digits, depends on at most \(D\) digits. Every such function is represented by a reduced field polynomial of degree at most \(D(p-1)\) by separate-variable interpolation. When extracting the coefficient of \(T^{p^j}\) of the product, at most \(p^j\) factors contribute terms of positive \(T\)-degree. It follows that the coefficient is a polynomial \(d_j(x)\) of degree at most \(Dp^j(p-1)\) over \(\mathbb F_p\).

For \(0\le j<a\), this coefficient is the \(j\)-th base-\(p\) digit of \(F(x)\bmod q\). To check this, write the integer \(F(x)\) as its standard residue plus a multiple of \(q\). The characteristic-\(p\) identity \((1+T)^q=1+T^q\) shows that the multiple has no effect modulo \(T^q\). For a nonnegative standard residue, factoring according to its digits shows that the coefficient of \(T^{p^j}\) is exactly digit \(j\): all the smaller digit factors combined have degree at most \(p^j-1\). Thus the root indicator is
\[
      I_q(x)=\prod_{j=0}^{a-1} (1-d_j(x)^{p-1}),
\]
a polynomial over \(\mathbb F_p\) of degree at most \(E=D(p-1)(q-1)\).

A nonzero reduced polynomial of total degree at most \(E\) on \(\mathbb F_p^s\) has nonzero fraction at least \(p^{-E}\). For a variable of positive degree \(t\le p-1\), its leading coefficient as a polynomial in that variable is a nonzero reduced polynomial of degree at most \(E-t\) on the other variables. Induction gives nonzero fraction at least \(p^{-(E-t)}\) for that coefficient. On those fibres, the original polynomial is nonzero at at least one value of the remaining variable, by the univariate root bound. Permitting the factor \(1/p\) still yields at least \(p^{-E}\). The base case is a nonzero constant. This applies to the reduced representative of \(I_q\), whose reduction using \(x^p=x\) can only decrease its degree.

Use Viola's explicit generator for polynomial tests of fixed degree \(E\) over the prime field \(\mathbb F_p\). To fool the output distribution to error \(\delta\), its seed length is \(O_{p,E}(\log(s+1)+\log(1/\delta))\). Enumerate all seeds and evaluate whether the integer polynomial modulo \(q\) vanishes on the generated digit vectors. The estimate is the generator frequency of \(I_q=1\), so the additive error is at most \(\delta\). The explicit reduced indicator itself need not be computed. A zero density gives an identically zero indicator and estimate zero. A positive density is at least \(p^{-E}\), so \(\delta=\varepsilon p^{-E}/(4h)\), where \(h\) is the number of prime-power factors and \(0<\varepsilon\le1\), guarantees each positive factor relative error at most \(\varepsilon/(4h)\). The product is then within relative error \(\varepsilon\). Multiplying by \(m^b\) and the known torsion factor gives the count approximation as a rational number. The enumeration runs in time polynomial in the input size and \(1/\varepsilon\) since \(n\) is fixed. [Viola, *The sum of d small-bias generators fools polynomials of degree d*](https://www.cs.columbia.edu/~viola/papers/d.pdf)
