# Removing ternary cancellation from comparison sums

Use the notation of Frobenius marking (F). Write
$$
G=\prod_i\mathrm{GL}_{n_i}(\mathbb F_3),\qquad
a=\sum_i n_i^2,\qquad e=\sum_i\binom{n_i}{2}.
$$
For source $x$ put $H=\operatorname{Aut}(x)\le G$. Comparisons to a ternary target $y$ are empty or form $gH$. Write $\chi$ for any product of the vertex determinants. All constructions below are deterministic. They reduce the task to specific coefficient evaluations, with **no claim of a polynomial algorithm for those evaluations**.

## A lift with sharp worst-case precision

Use the ring $A=\mathbb Z/3^{e+1}$ and ternary representatives $0,1,-1$. Form arithmetic circuits over $A$ by lifting the input tables entrywise. Put $T(z)=z^{3^e}$, using $e$ successive cubings. For every ring element this is exactly the representative of its residue modulo three. Indeed if $z\equiv c\pmod{3^j}$ for such a representative and $j\ge1$, cubing gives $z^3\equiv c\pmod{3^{j+1}}$.

For the $a$ matrix entries $u_j$ let
$$
I(U)=\prod_i T(\det U_i)^2\prod_l(1-T(d_l(U))^2),
\qquad D_\chi(U)=\prod_{i\text{ in }\chi}T(\det U_i),
$$
where $d_l$ run over the scalar comparison errors. Division-free determinant circuits suffice. At representative inputs $I$ is the exact indicator and $D_\chi$ is the exact signed value on comparisons. For a requested list of signs multiply $I$ by the factors $(1+\epsilon\,D_\chi)/2$ and call the resulting polynomial $J$. An empty list gives $J=I$.

Reduce modulo the monic equations $u_j^3=u_j$. For any circuit $f$ the following **one coefficient** equals its sum over all representative tuples in $A$:
$$
\mathcal C(f)=
[\prod_j u_j^2]\operatorname{rem}
\left(f\prod_j(-1+3u_j^2)\right).
$$
Indeed on the reduced basis $1,u,u^2$ the one-variable coefficient with this correction takes values $3,0,2$, the three sums. Apply in all variables. Using only the plain top coefficient with sign $(-1)^a$ would lose the constant contribution in the lifted ring.

The value $\mathcal C(J)$ now detects signed feasibility. Each nonempty fiber has cardinality equal to the order of a subgroup of $G$, so its three-adic valuation is at most $e$ by the order formula for $G$. For an ordinary feasible comparison this valuation is $r=v_3(|H|)$ for **every** nonempty prescribed sign fiber, since imposing signs gives a subgroup of two-power index. Hence the precision $e+1$ works simultaneously, and precision $r+1$ suffices when $r$ is known. In a reference group of smaller three-part one may use its corresponding bound whenever the source group is contained in it. Precision $e$ would already fail to distinguish the unfiltered count for empty data from zero when $e>0$.

More explicitly, divide $\mathcal C(J)$ and $\mathcal C(JD_\chi)$ by $3^r$ and take the ratio of the second to the first modulo three, for a nonempty fiber. This gives $+1$ or $-1$ for a constant sign and zero for both signs, since the two classes in the latter case have equal cardinality. For a fixed number of designated determinants these ratios on their products specify the whole affine sign space by binary linear algebra. For a longer list, feasibility of arbitrary products suffices. Find a base point by fixing bits successively. Given some known difference directions, test a basis of their annihilator for a value differing from that at the base point. Each success extends to a point by successive fixing and increases the dimension of known differences. If none succeeds these directions are complete.

All rings and circuits submitted to the coefficient problem have polynomial descriptions. Repeated cubings have high formal degree but reduction may be performed after each gate. There is still a basis of size $3^a$. An evaluation procedure for the original ternary coefficient need not extend to these rings.

## The first surviving coefficient over the moving frame

There is also a characteristic-three version giving a geometric denominator nonzero **everywhere** on the marked orbit, at a degree cost controlled by the three-part. In the free algebra with column equations $u^{[3]}=B_i u$ and reduced monomial basis let $m_f$ denote multiplication by $f$. Write
$$
E_j(f)=[z^j]\det(1+z m_f),\qquad q=3^r.
$$
Use the polynomial $F$ of the marking construction, including the invertibility factors and all error indicators. On the marked orbit at $(w,B)=g\tilde x$, the algebra splits as a product of evaluation fields over the algebraic closure. Exactly $|H|$ values of $F$ are nonzero, all equal to the same nonzero $C_1(B)$. Thus
$$
\det(1+z m_F)=(1+z^q C_1(B)^q)^{|H|/q}.
$$
The first nonconstant term has index $q$. If $\chi(H)=1$, the same formula with $F\chi(U)$ replaces $C_1(B)$ by $C_1(B)\chi(g)$. Consequently
$$
P=E_q(F\chi(U)),\qquad
Q=E_q(F)\left(\prod_{i\text{ in }\chi}\det B_i\right)^{(q-1)/2}
$$
satisfy $P=\chi(g)Q$ with $Q$ nowhere zero on the orbit. Here $\det B_i=(\det g_i)^2$ removes the extra Frobenius power. If both signs occur, opposite values pair with equal multiplicity, giving $E_q(F\chi(U))=0$ since $q$ is odd. In the fixed-sign case, $E_q(Fu_j)$ likewise recovers the $q$th power of any entry constant on the comparison set after division by $E_q(F)$.

With weights $1/2$ on unknowns and one on data, put $d=b+2c_0+3c_1+4c_2$ as in the marking calculation. If $f$ has weight at most $D$, the entry of $m_f$ from monomial $v$ to monomial $w$ has data degree at most $D+\mathrm{wt}(v)-\mathrm{wt}(w)$ since reduction preserves weight. These shifts telescope on principal minors. Hence both displayed polynomials have degree at most $\lfloor q(d+\deg(\chi)/2)\rfloor$. This is polynomial when $q$ is polynomial. The matrix of multiplication can still be exponentially large.

At ternary data an index-$j$ coefficient is a single ordinary ternary sum on $j$ copies. Order the $a$-tuples lexicographically using any order of the three representatives. Sum the product of $f$ on each copy multiplied by the indicators that each tuple strictly precedes the next. These indicators have polynomial circuits by testing the first differing coordinate with ternary equality indicators. Exactly one ordering of each subset survives, so no division by $j!$ occurs. This is the usual signed top-coefficient extraction on $ja$ entries with a circuit of size polynomial in $j$ and the input size. For any prescribed sign fiber, using its indicator gives the binomial coefficient of its cardinality choose $j$ modulo three. Testing $j=1,3,\ldots,3^r$ suffices if the three-part is bounded by $3^r$. With ordinary feasibility known one can find the first surviving index on the unfiltered fiber by successive tripling. The ordering test is extra circuit data, not an ordinary diagram constraint.

## One-copy cancellation by a source flag

There is a different one-copy formula at ternary targets. Choose any full source flags and let $S$ be the intersection of $H$ with their product of upper unitriangular groups. Generators are available by the unipotent comparison procedure (R). In fact any given ternary three-subgroup $S\le H$ can be used after choosing adapted flags. A three-group acting on a nonzero ternary space fixes a nonzero vector by orbit counting, and the same argument on successive quotients gives the flags. Fixed spaces are kernels of generator differences.

Order the source basis vectors $v_1,\ldots,v_b$ vertex by vertex in flag order. Put $S_j$ equal to the pointwise stabilizer in $S$ of the first $j$ vectors, with $S_0=S$. On $S_{j-1}$ the map
$$
s\mapsto sv_j-v_j
$$
is an additive homomorphism into the preceding span, with image $D_j$ and kernel $S_j$. Its image basis is obtained by linear algebra on generator images. Generators for the kernel can also be obtained by imposing the vector pins directly in the unipotent procedure when $S$ is the flag intersection. For general supplied $S$ one may use a unitriangular generating sequence as described below.

For an invertible comparison $U$ choose the lexicographically first independent rows of a matrix with columns $U d$, for a fixed basis $d$ of $D_j$. Require the entries of $Uv_j$ on these rows to be zero. For zero-dimensional $D_j$ require nothing. Let $W(U)$ be the product of the indicators of all these tests. This is a polynomial-size ternary circuit. Incremental elimination uses nonzero test $t^2$, inverse on nonzero entries given by $t$, and Boolean selectors for pivots. It may return arbitrary choices on singular inputs since the comparison indicator excludes them.

Exactly one element of each right action orbit $US$ passes. At stage $j$ the remaining choices form $U'S_{j-1}$ by induction. All candidate columns are $U'v_j+U'D_j$ and the chosen row set is common to all choices because $D_j$ is pointwise fixed. Restriction on these rows is an isomorphism on $U'D_j$. There is exactly one allowed column, leaving a coset of $S_j$. At the end $S_b=1$.

Thus the unweighted count after inserting $W$ is the original count divided by $|S|$, also on every prescribed sign fiber. If $S$ is Sylow, one ternary extraction per test suffices, regardless of $r$. Otherwise the lifted precision drops to $1+r-\log_3|S|$ when $r$ is known, and the number of copies needed in the subset construction drops to $3^r/|S|$. For lifting, apply $T$ to the output of a lifted circuit for $W$. A list of flags containing one adapted to a Sylow subgroup suffices without identifying it, by taking a nonzero answer on any flag. No general polynomial list or procedure finding such a flag is supplied.

For completeness, a supplied generating list of an arbitrary $S$ needs only polynomial group operations. Use a central series of the ambient unitriangular group obtained by deleting entries one at a time in increasing distance above the diagonal, with ties arbitrary. Each quotient has order three and conjugation is trivial on it by matrix multiplication. Maintain at most one representative per level with leading coordinate one. Sift an element by removing powers of representatives on the left, inserting a new representative at the first missing nonzero level after normalizing by a square if needed. Sift the input generators, then cubes of representatives and commutators of each pair, repeating until no insertions occur. Each insertion fills a level. At termination the ordered products with exponents zero to two form the generated group. Indeed by descending induction the later representatives form a subgroup, normalized by the next representative since its commutators with later ones sift into this subgroup, and its cube also belongs to that subgroup. Finiteness turns inclusion under conjugation into equality. This compresses any generating list. For the kernel of one additive coordinate, use at most three coset representatives and the elements $t s (\overline{t s})^{-1}$ for representatives $t$ and generators $s$ and their inverses, with the bar denoting the chosen representative. They generate by telescoping any kernel word. Compress after each coordinate to keep polynomial list size.

The flag weighting removes cancellation on rational points. It need not define a global geometric section and does not establish efficient coefficient evaluation. Even the rigid case still needs a way to compute a nontrivial comparison statistic from the coefficient.
