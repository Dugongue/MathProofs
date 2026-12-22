# Complementary subspaces with all determinant constraints retained

Use positive explicit tensor dimensions. A tensor is concise if each flattening has full mode rank. The following reduction uses the split-pencil theorem in [Pencils](Pencils.md) and the diagram construction in [Filtration](Filtration.md).

**Theorem.** Start with a tensor pair of the same format. Reject unequal support ranks and strip deficient modes to their actual supports, handling zero separately. Sort dimensions $a\le b\le c$. At a concise triple with $a>2$ and $ab/2<c<ab$, replace the last flattening by its annihilator as below and repeat. Stop at a full square flattening $c=ab$, a matrix, or a pencil. On all inputs reaching these endpoints, with split terminal regular parts and their distinct projective points supplied in the pencil case, special-linear equivalence reduces to one ordinary TI instance in deterministic polynomially many field operations. This includes all triples for which
$$
\Phi=a^2+b^2+c^2-abc>0
$$
at every concise stage after stripping, subject to the terminal splitting and point conditions. No point list is needed for a purely singular endpoint. Over explicitly represented finite fields with polynomial-time arithmetic the bound is polynomial in bits, including the supplied data. No rational bit bound for iterated changes of frame is asserted.

**Proof.** Keep three nonzero scalar variables at each stage for the actual transporter determinants, initially all one. Accumulate monomial equations linking successive triples. The invariant is exact realizability of determinant triples, with all choices over the ground field.

For a deficient mode the support is the span of contractions against the other two factors. A transporter restricts to it, and any such transport extends with arbitrary ambient determinant by scaling one complementary basis vector. Use the original coordinates for full modes, whose determinants therefore pass unchanged. The smaller determinants on deficient modes are unconstrained by the old ones. For two zero tensors every determinant triple is possible. Permutations just reorder the variables.

Write the last flattening as a full column matrix $F$ of size $ab\times c$, with target $F'$. Write the transporter equation
$$
 F'=(P\otimes Q)F R^t,\qquad (\det P,\det Q,\det R)=(x,y,z).
$$
For $c=ab$ the exact condition is $x^b y^a z=\det F'/\det F$, since $P,Q$ can have arbitrary prescribed determinants and $R$ is then forced. A concise format with $a=1$ has $b=c$ and falls here.

Otherwise let $N$ be a basis matrix of $\ker F^t$ and choose $U$ with $F^t U=I$. Rescale one column of $N$ to give $[N,U]$ determinant one. Do likewise at the target. Write $D=P\otimes Q$. Then
$$
 N'=D^{-t}N S^t
$$
for some invertible $S$ precisely when $F'$ and $DF$ have the same column space, which determines $R$ uniquely. In the two completed frames $D^{-t}$ has diagonal blocks $S^{-t}$ and $R$, the second because $F'^t D^{-t}U=R$. Thus the new determinant triple is
$$
 (x^{-1},y^{-1},x^b y^a z).
$$
Conversely a new transporter gives the old one by inverse transposition in the first two modes and the unique $R$ above. This proves the exact invariant in both directions.

Each complementary move decreases the sum of dimensions, and preserves $\Phi$ by expansion. At $3\le a\le b\le c\le ab/2$, the quadratic in $c$ is decreasing and at $c=b$ has value $a^2-(a-2)b^2\le0$. This proves the stated sufficient condition. Stripping can change $\Phi$, so positivity at the original input alone is not assumed to persist.

## The last pencil with variable determinants

Repeat the classification in [Pencils](Pencils.md) with the following changes. Denote the desired slice, row and right determinants by $\delta,x,y$. Multiply the frame ratios $\alpha,\beta$ there by $x,y$ respectively. Require $\det g=\delta$ instead of one in each candidate. With no points take $g=\operatorname{diag}(\delta,1)$, since the determinant effects below depend only on $\delta$. At one point take diagonal $t,\delta/t$ in the two unit frames. For two or more points keep the same projective candidates and impose the modified determinant equation.

To undo the transformed singular block $L_e$ use the inverse symmetric power in degree $e$ on the left and the symmetric power in degree $e-1$ on the right. Their determinants are
$$
 \delta^{-\binom{e+1}{2}},\qquad \delta^{\binom e2}
$$
by multiplying diagonal weights. Use one for the empty mode and interchange the contributions on transposing. For a regular block the coefficient of $w'$ in $gw$ is $\delta/t$, so the triangular matrix $S$ in the pencil proof now has determinant $(\delta/t^2)^{r(r-1)/2}$. The two contributions are $(\det S)^{-1}t^{-r}$ and $\det S$. The stabilizer calculation is unchanged. These equations account for every actual slice map because the unused upper entry has no effect on either determinant.

## A single output of polynomial size

Keep all intermediate scalar variables. Do not eliminate them by repeated substitutions. Each alternative is a polynomial list of monomial equations on nonzero variables, with polynomial total exponent length. Here is a direct compilation avoiding any index bound on a large lattice.

Represent each variable by the isomorphism scalar of a separate based line in two diagrams. Successive bilinear product maps with coefficient one in both diagrams force their output scalar to equal the product of their input scalars. Use a marked unit line and products into it for inverses. To require a monomial to be $c$, mark its output by the basis vector in the source and $c$ times that vector in the target. Reuse input lines freely. These conditions are necessary and sufficient. The diagram construction of [Filtration](Filtration.md) yields one ordinary tensor pair per alternative.

For completeness one can pass from an ordinary tensor to a unital algebra before using the balanced disjunction of [Pencils](Pencils.md). Read the tensor as a bilinear map $U\times V\to W$ by dualizing the first two spaces. Take three orthogonal vertex idempotents with sum one and corners $12,23,13$ equal to $U,V,W$. Give each vertex a distinct positive number of square-zero loops. The only product of two radical generators allowed to be nonzero is $12$ times $23$ into $13$, given by the map. This is associative since radical triple products vanish and the idempotents act by the corner rules. The off-diagonal spaces and loops form the radical by nilpotence and the split semisimple quotient. Loop dimensions in the radical modulo its square distinguish the vertices. If their images are $f_i$ and the target idempotents are $e_i$, the element $\sum_i f_i e_i$ is a unit modulo the radical and intertwines the two systems, so conjugation aligns them. The three off-diagonal corners then recover exactly the bilinear map up to independent bases. Conversely any such maps extend by identity on loops and vertices. This proves the algebra test even for nonsurjective bilinear maps.

There are at most polynomially many alternatives, all introduced at the final pencil. Balanced disjunction and multiplication tensors give one ordinary TI pair. All moves, diagrams and tables have polynomial size because dimensions decrease and the monomial equations are kept locally at each stage. This proves the claimed bounds.

## A further stopping rule

One may also stop at any tensor for which the intrinsic flags of [Filtration](Filtration.md) have logarithmically bounded jumps in every mode whose determinant is constrained. Indeed the following operation permits eliminating all unconstrained determinants. At a support restriction discard the old determinant on a deficient mode by keeping it as a free scalar subject to earlier equations only. Treat the new determinant as a new variable. A terminal determinant absent from all active equations needs no flag. Compare flag dimensions for constrained modes and reject mismatches.

Retain the terminal tensor in the diagram and construct its determinant lines for just those modes, with the bases given by the products of wedges divided by the adapted basis determinants. Leave these bases unmarked. In these bases the line maps are exactly the actual transporter determinants by the triangular determinant formula. Use these lines as the corresponding variables in the monomial diagram above. The full diagram has an isomorphism precisely when the terminal tensor has a transporter satisfying all earlier constraints. The one-tensor construction applies unchanged, with no choice of a terminal transporter by the reduction.

In particular, if the three original supports are all proper, even completely unrestricted ordinary tensor equivalence on the supports is enough. Every support transporter extends with determinant one independently in each mode. This is also the reason that padding each mode by a single unused coordinate gives the opposite reduction from ordinary TI to special-linear TI over every field. In the converse direction the padded transporter restricts to intrinsic supports, and these maps extend to the original dimensions.
