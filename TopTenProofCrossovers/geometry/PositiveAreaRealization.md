# The sharp positive-area alphabet for lattice triangle realization

A finite instance gives labelled points, a set of unordered triples, and a positive integer for each triple. An integer realization places the labels in \(\mathbb Z^2\) so that the absolute doubled area of each measured triangle has its prescribed value. Every observed triangle is nondegenerate. Labels that never occur together in a measured triangle may coincide, and their straight segments need not form a plane drawing. The input has no prescribed point locations.

**Sharp alphabet theorem.** With doubled area \(1\) alone, realization is equivalent to rainbow four-coloring of the measured triples. It is NP-complete, has witnesses among four fixed lattice points, and an assignment modulo \(2\) is sufficient. With positive doubled areas in \(\{1,2\}\), integer realization is computably enumerable complete. Hardness persists with all of the following simultaneous promises.

- There is a rational realization and a compatible family of congruence realizations modulo every positive integer.
- After normalizing one measured unit triangle, the rational realization scheme is smooth and geometrically integral.
- All but twenty-nine distinguished point labels occur in at most twenty measured triples.

For the congruence promise, an unsigned area \(a\) means a signed determinant equal to \(a\) or \(-a\) in the residue ring. The construction has witnesses with a single specified sign for each observation, preserved at every modulus. A separate fixed-pattern result has one varying positive area and every other area in \(\{1,2\}\).

The earlier lattice-area compiler used signed observations and exact collinearities. Here the measurements are all positive magnitudes, so each triangle used by the arithmetic is nondegenerate. Dobbins, Kleist, Miltzow and Rzążewski's area-universality theorem considers arbitrary triples under a universal quantifier, and their Prescribed Area Extension theorem considers an embedded plane graph with fixed locations. Their positive-face Prescribed Area question for plane graphs without fixed locations is a distinct problem. The present result concerns exact realization of one assignment on arbitrary triples. The corresponding arbitrary-triple problem is existential-real complete over \(\mathbb R\). [Dobbins–Kleist–Miltzow–Rzążewski, Theorems 1.3 and 1.4 and Open Problem 2](https://doi.org/10.1007/s00454-022-00381-0)

## Unit areas alone

A lattice triangle of doubled area \(1\) reduces to three distinct elements of \(\mathbb F_2^2\). Conversely every three distinct elements of \(\mathbb F_2^2\), lifted to the corners of the unit square, have absolute doubled area \(1\). Thus any rainbow four-coloring produces a common integer realization of all the triangles. For NP-hardness start from graph four-colorability, which follows from graph three-colorability by adjoining one universal vertex. For each edge add a fresh vertex and measure its triangle with the endpoints at area \(1\). The endpoints must have distinct colors, and any such colors extend to the fresh label. This gives the claimed exact finite criterion and the matching complexity result. [Garey–Johnson–Stockmeyer, graph coloring hardness](https://doi.org/10.1016/0304-3975%2876%2990059-1)

## A grid specified by positive areas

Write \([P,Q,R]=\det(Q-P,R-P)\). For bookkeeping we may order each triple when evaluating a determinant. The actual measurements use only \(|[P,Q,R]|\).

Measure \(|[O,E,F]|=1\). Translation and the inverse of the matrix with columns \(E-O,F-O\) normalize \(O,E,F\) to \((0,0),(1,0),(0,1)\). This affine map and its inverse preserve the integer lattice and unsigned areas. Define two additional labels \(J,L\) by
\[
\begin{array}{c|rrrrrrrr}
\text{triangle}&OEJ&OFJ&EFJ&OEL&OFL&OJL&EJL&FJL\\ \hline
\text{area}&2&1&2&2&2&2&2&1.
\end{array}
\]
The first three tests give \(J=(1,2\epsilon)\) with \(\epsilon=\pm1\). The next two give \(L=(2\delta,2\eta)\) with \(\delta,\eta=\pm1\). The \(OJL\) measurement then gives \(\eta=\epsilon\delta\). The \(EJL\) measurement gives \(|2\delta-1|=1\), hence \(\delta=1\). The \(FJL\) measurement gives \(|2\epsilon-1|=1\), so \(\epsilon=1\). Therefore \(J=(1,2)\) and \(L=(2,2)\).

The other twenty-four reference points are fixed by the accompanying finite [calibration certificate](calibration.json). Its indices first name \(O,E,F,J,L\), in that order, then the new point in each listed row. Every entry \((i,j,a)\) of a row measures the triangle from previously fixed points \(i,j\) to its new point at unsigned doubled area \(a\). This is a certificate of uniqueness over both \(\mathbb R\) and \(\mathbb Z\). To verify a row, choose two independent area forms. Their four sign choices give at most four candidates by solving two linear equations. The remaining measurements remove every candidate except the listed point. All coefficients and all candidate tests are exact rational arithmetic. The supplied checker independently verifies every row, not merely the advertised coordinates. Together with the seed there are twenty-nine reference labels and ninety-three measurements.

The certificate includes horizontal unit edges with endpoints \((0,h),(1,h)\) and vertical unit edges with endpoints \((h,0),(h,1)\) for \(h\in\{-1,0,1,2,3\}\). It includes \((0,-2),(1,-1)\) and the apex points \((a,-2),(-2,a),(a,0),(0,a)\) for \(a\in\{-3,-1,1,3\}\). To fix a point to a rail \(y=h\) for \(h=0,1,2\), require unsigned area \(1\) above the horizontal reference edges at \(h-1,h+1\). This gives the two equations \(|y-h+1|=|y-h-1|=1\), so \(y=h\). Use the two vertical reference edges for a rail \(x=h\).

## Copying an unbounded scalar with positive measurements

For each scalar introduce points \(P_j=(p_j,0)\) and \(R_j=(r_j,1)\) for \(j=-1,0,1\), and \(S=(s,2)\). The second coordinates are fixed by the rail tests. These letters refer to the points of this scalar only. For each \(j\), use the two apexes \((t,-2)\) with \(t=2j-1,2j+1\) and measure both triangles with \(P_j,S\) at area \(2\). Their signed areas are \(4p_j-2s-2t\). The equations are
\[
|4p_j-2s-4j+2|=|4p_j-2s-4j-2|=2.
\]
Hence \(s=2(p_j-j)\). For each \(j\), also take the two apexes \((t,0)\) for the same \(t\), and measure the triangles with \(S,R_j\) at area \(1\). The signed values \(s-2r_j+t\) give \(s=2(r_j-j)\). Consequently, for the unrestricted scalar \(x=p_0\), these points are exactly
\[
P_j=(x+j,0),\qquad R_j=(x+j,1),\qquad S=(2x,2).
\]

Use a second copy with the coordinates interchanged. It gives \(Q_j=(0,y+j),T_j=(1,y+j),W=(2,2y)\) for another scalar \(y\). This introduces only unsigned measurements, so coordinate transposition preserves every label. Introduce \(D\) and measure \(P_jR_jD\) and \(Q_jT_jD\) at area \(1\), for \(j=-1,1\). The two vertical supports force \(D_x=x\), and the two horizontal supports force \(D_y=y\). Next measure the triangles from \(D\) to the edges \((0,-1),(1,0)\) and \((0,-2),(1,-1)\) at areas \(1\) and \(2\). Their signed values are \(y-x+1\) and \(y-x+2\). The two magnitudes force \(x=y\). Now every point in the scalar copy is determined by one unbounded scalar.

The argument uses only linear equalities with fixed coefficients, once the two measurements of each signed expression are combined. In the forward direction all coordinates are polynomial in the scalar, with integer coefficients. Each signed area equals a prescribed constant with a fixed sign.

## Multiplication and addition

To impose \(xy=z\), introduce two fresh mixed points \(U_1,U_2\). Put each at first coordinate \(x\) by measuring area \(1\) from it to the two vertical unit supports of scalar \(x\), at \(x-1\) and \(x+1\). For \(U_1\), use the horizontal supports at \(z,z+1\) with areas \(1,2\), respectively. For \(U_2\), use the supports at \(z-1,z\) with areas \(1,2\). The same paired-line argument now gives
\[
U_1=(x,z-1),\qquad U_2=(x,z-2).
\]
The triangles \((O,U_1,T_{y,0})\) and \((O,U_2,T_{y,0})\) have signed values \(xy-z+1\) and \(xy-z+2\). Prescribing magnitudes \(1,2\) forces \(xy-z=0\). The same construction forces doubling using \(J=(1,2)\) in place of \(T_{y,0}\).

For addition \(x+y=z\), double \(x\) into a fresh scalar \(u\), and use the two triangles \((P_{u,j},S_y,R_{z,0})\) for \(j=-1,1\). They have signed values \(u+2y-2z+j\). Prescribing both areas \(1\) forces \(u+2y-2z=0\), giving the addition equation.

A constant \(x=c\) for \(c=0,1\) is forced by area \(1\) from \(P_{x,0}\) to the fixed vertical supports at \(c-1,c+1\). Build any binary-encoded integer constant using addition and negation, where negation is an addition with zero output. Equality \(x=y\) is forced by measuring both triangles \((F,P_{x,j},P_{y,0})\) for \(j=-1,1\) at area \(1\), since the two signed values are \(y-x-j\).

Compile a polynomial system as a circuit of these gates and pin its output wires to zero. Each gate and auxiliary point is then uniquely determined by the scalar inputs whenever the equations hold. Fresh auxiliary labels keep all measured triples distinct as unordered triples. To bound occurrences, route scalar fan-out through binary trees of equality copies, with at most two consumer ports per scalar. A scalar is introduced by one producing port or a constant pin, and a final test can use a separate copy. At most fourteen internal measurements meet a scalar point, with that bound attained at a shared upper rail point. Each producing or consuming port adds at most two measurements at a particular point. Mixed points have at most five measurements. Thus nonreference labels occur in at most twenty triangles. The circuit, number of vertices and number of measurements have polynomial size.

The reverse decoding proves a bijection of normalized placements and scalar solutions over \(\mathbb Z\) and \(\mathbb R\). The route over \(\mathbb R\) gives existential-real hardness because existential real formulas have polynomial-size polynomial-system encodings using gate variables. Membership there follows by successively asserting \([P,Q,R]^2=a^2\). The integer existence problem is computably enumerable by coordinate enumeration. Polynomial solvability over \(\mathbb Z\) supplies computably enumerable hardness. The shared-origin subcase with arbitrary binary-encoded positive magnitudes still lies in NP by guessing signs and using the signed determinant transfer of integer rank-two completion. [Matiyasevich, Diophantineness of enumerable sets](https://www.mathnet.ru/eng/dan35274) · [Lohrey–Zetzsche, compressed exponent equations](https://arxiv.org/abs/1509.05957)

## Exact normalized scheme and smooth locally feasible hard instances

Over \(\mathbb Q\), impose each measured magnitude as the polynomial equation \([P,Q,R]^2-a^2=0\). After normalizing the unit frame, the seed equations split into the finitely many sign branches enumerated above. This splitting is exact as coordinate rings because the two roots of \(s^2-a^2\) differ by a unit when \(a=1\) or \(2\). Each row of the reference certificate then splits into four sign branches for two independent affine linear forms. Each branch fixes the coordinates uniquely and gives a reduced rational point. The remaining equations retain just the listed point.

Each successive paired measurement with signed expressions \(B\pm c\) and prescribed magnitudes \(c,c\) generates the same ideal as \(B=0\), since subtracting their two squared equations gives \(4cB=0\). The pair \(B+1,B+2\) of magnitudes \(1,2\) similarly gives \(2B=0\). Here every coefficient to cancel is a nonzero rational. Thus the rail, scalar and mixed-point coordinates all eliminate, and the remaining equations are exactly the prescribed polynomial system. The normalized geometric scheme is isomorphic to the source scheme, including its scheme structure. No free shape parameters are introduced by the construction.

For an integer polynomial system \(f_i(\mathbf x)=0\), first let \(M(t)=(2t-1)(3t-1)\), and set
\[
G(\mathbf x,t,u)=u^2+\sum_i \bigl(M(t)f_i(\mathbf x)\bigr)^2 .
\]
The polynomial \(M\) has no integral root. Over \(\mathbb Z\), the equation \(G=0\) therefore requires \(u=0\) and every \(f_i=0\). To produce a smooth geometrically integral normalized scheme, apply the positive-area compiler to the single equation
\[
z^3+z=c^2G(\mathbf x,t,u)^2
\]
with a suitable nonzero integer \(c\). Over \(\mathbb Z\), a negative \(z\) gives a negative left side. If \(z>0\), the coprime positive factors \(z\) and \(z^2+1\) would both be squares, yet \(z^2<z^2+1<(z+1)^2\). Thus \(z=0\) and \(G=0\), preserving the original integer existence predicate.

The hypersurface is geometrically integral. A factorization of this monic cubic over the algebraic closure would give a root in the rational function field of the other variables, hence a polynomial root \(r\) by integral closedness. In the polynomial unique factorization ring, \(r\) and \(r^2+1\) are coprime. The identity \(r(r^2+1)=c^2G^2\) would force \(r^2+1=h^2\) for a polynomial \(h\), since all nonzero scalars have square roots. Then \((h-r)(h+r)=1\), so \(r\) and \(G\) would be constant. The term \(u^2\) excludes this.

For smoothness, a singular point would satisfy \(3z^2+1=0\). At \(G=0\) this is incompatible with \(z^3+z=0\). At \(G\ne0\), all the partial derivatives of \(G\) must vanish. A polynomial in characteristic zero is constant on each irreducible component of its critical locus. Indeed its differential vanishes in that component's function field, whose constants over an algebraically closed field are just the ground field. Thus there are only finitely many critical values of \(G\). Each nonzero critical value and each of the two possible \(z\) values forbids only finitely many choices of \(c\). Enumerate nonzero integers \(c\) and check smoothness by the Jacobian ideal over \(\mathbb Q\), stopping at a good choice. This effective step does not require a polynomial time bound. Poonen's work already gives undecidability for integral points under even stronger smooth projective closure hypotheses in a general polynomial model. The new conclusion here is the transfer through a fixed positive geometric alphabet and exact normalized realization scheme with explicit local witnesses. [Poonen, smooth projective closure and Hilbert's tenth problem](https://arxiv.org/abs/0902.3571)

Take \(\mathbf x=0,u=z=0,t=1/2\) for a rational point. For the local family use \(t=1/2\) over every odd-prime integer ring and \(t=1/3\) over the \(2\)-adic integers. The polynomial forward formulas have integral coefficients, so reduce each witness modulo all powers of its prime. The Chinese remainder theorem assembles compatible realizations at every positive modulus with the same choices of signed areas. This argument works at primes dividing \(c\) and at \(2\) because it uses the forward identities and does not divide a modular measurement. The same mask gives rational and modular witnesses before the smoothing step.

## One varying observation on a fixed layout

Let \(A\) be any fixed computably enumerable subset of the positive integers. Apply the Diophantine representation theorem to \(\{x\in\mathbb Z:|x|\in A\}\) to obtain a single polynomial \(f(x,\mathbf y)\) with the required integer existential predicate. Build the positive-area circuit for \(M(t)f(x,\mathbf y)=0\) once. Add the observation \(|[O,F,P_{x,0}]|=N\) for input \(N>0\), with the same scaffold at every input. This is an unobserved triple of the scalar template and forces \(x=N\) or \(x=-N\). The integer realization exists exactly when \(N\in A\). Every other observed area is still \(1\) or \(2\). The rational and compatible modular realizations use \(x=N,\mathbf y=0\) and the same mask roots. The construction thus transfers any fixed indexed computably enumerable predicate, including a fixed family of topological instances under a computable choice of index, into a fixed geometric observation pattern. The promise of a smooth geometrically integral normalized scheme above uses a separate construction.

The full classification and transfer are written proofs. The [replay checker](check-positive-area.py) verifies every reference point by exact sign enumeration, exercises the arithmetic gadgets on integer and rational controls, and checks compatible modular witnesses. Publication priority for the exact alphabet boundary and fixed-pattern strengthening remains unverified.
