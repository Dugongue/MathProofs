# Geometric stabilizer schemes and the probability of losing determinant classes

We refine *The correction after the first three-mode tensor symmetries*. The distinction between a geometric point, a tangent direction and a higher infinitesimal action matters in characteristic two. In particular the characteristic-two cubic parity family has a noncommutative stabilizer of length four.

Take a uniform concise tensor of order $d\ge3$ and side $n\ge6$ over $\mathbf F_q$. Write $H_T$ for the stabilizer scheme of its line in $\mathrm{PGL}_n^d$. Use
$$
a=n-1,\quad b=n-2,\quad m=n^{d-3},\quad L=nm,\quad
E=(3n^2-6n+4)m,\quad D=E-6a,
$$
$$
P_a=1+q+\cdots+q^a,\quad
A=q^aP_a,\quad S=(q^a-1)P_a,\quad
R=\binom d2q^{-2aL}(1-q^{-L}),\qquad U=\binom d3q^{-E}.
$$

**Theorem.** Each entry of the following table is a probability up to additive error $O_{n,d}(q^{-D-b})$. The union of unlisted nontrivial schemes has probability bounded by the same error. All types listed are split on the recovered-data open sets.

| Scheme | Condition | Probability to the stated precision |
|---|---|---|
| $\mathbf G_m$ | all | $RA^2$ |
| $\mathbf G_a$ | all | $RS^2/(q-1)$ |
| $\mathbf G_a^2$ | $d=3$ | $US^3/(q(q^2-1))$ |
| constant $C_2$ | odd characteristic | $UA^3$ |
| constant $C_2$ | characteristic two | $US^3(1-q^{-m})$ |
| $\mu_2$ | characteristic two, $d\ge4$ | $UA^3$ |
| $\alpha_2$ | characteristic two, $d\ge4$ | $US^3/(q-1)$ |
| $\alpha_2\rtimes\mu_2$ | characteristic two, $d=3$ | $UA^3/q$ |

Here $\alpha_2$ and $\mu_2$ are the additive and multiplicative kernels of Frobenius in characteristic two. The action in the last row is multiplication with weight one.

## 1. Incidence input and smooth cases

We use Sections 1–4 of the cited correction paper, including the bounds on the images of discarded incidences. We summarize precisely the inputs. Outside subsets of codimension at least $D+b$, every nonzero tuple witnessing a symmetry after taking its Jordan parts is on a recovered pair or triple. This applies to group and Lie witnesses together: the bounds exclude the existence of even one witness of any discarded type. A group element preserving the line has both its semisimple and unipotent parts preserving it. The analogous statement holds for a Lie witness, using additive Jordan decomposition of the sum of the mode actions.

For pairs the data are rank-one maps $X,Y$ of equal trace up to common scale with $XM_i=M_iY$ on all paired slices. Nonzero trace gives two hyperplane-line splittings, $A^2$ choices. Zero trace gives two nonzero rank-one square-zero maps up to common scale, $S^2/(q-1)$ choices. The reciprocal torus in the first case and the common shears $(I+tX,I+tY)$ in the second, with the second acting on the source of the slices, account for all points by the uniqueness of the pair data. They also exhaust tangent directions by that same uniqueness and Jordan decomposition. Equality of dimensions and tangent dimensions gives smoothness. The common slice probability and the exclusion of the zero distinguished scalar list give $R$.

For triples write the selected spaces as $H_i\oplus\langle e_i\rangle$ with $\dim H_i=a$. A block using one $e_i$ is a singleton, one using two a doubleton. Use $H$ for the free all-hyperplane block including the outside modes. There is no three-line block. In the parity family only $H$ and the doubletons occur. In the increment families write $N_i e_i=u_i\ne0$, $N_i H_i=0$. The doubletons on each outside slice are $t u_i$ in their remaining mode, and the singleton blocks $B_i$ satisfy
$$
\sum_i u_i\otimes B_i=\epsilon t\,u_1\otimes u_2\otimes u_3,
$$
with factors in the named order. The value $\epsilon=1$ occurs for multiplicative increments at two and is zero for additive increments. In odd characteristic $t=0$ for increment families. In every case $H$ remains unrestricted.

When $d=3,t=0$ the generic singleton presentation is
$$
B_1=u_2 h_3-h_2 u_3,\quad
B_2=h_1 u_3-u_1 h_3,\quad
B_3=u_1 h_2-h_1 u_2,
$$
with $u_i,h_i$ independent for each $i$. The space of tuples $x_i$ solving $\sum x_i\otimes B_i=0$ is the plane spanned by the two tuples $u,h$, by projection and coefficient comparison. All cross terms with two increments vanish on these tensors. The plane gives an entire additive group and all Lie witnesses, so the full stabilizer is smooth and equal to that group. Its parameter count divides by $q^2-1$ nonzero tuples, with the fiber loss $q^{-1}$. The analogous zero-list locus in higher order lies in the error.

In odd characteristic the parity family has only the simultaneous sign involution and zero tangent by the recovered splittings and the three matched doubletons. In characteristic two the multiplicative increment family with $t$ nonzero on some slice has only its recovered involution. Its singleton equation with nonzero right side precludes both parity and additive directions, so the tangent vanishes. The respective parameter counts are $A^3$ and $S^3(1-q^{-m})$.

## 2. Infinitesimal candidates at two

Let $P_i$ be the projection onto $e_i$ along $H_i$. In higher-order parity the unique tangent direction is the common tuple of $P_i$, and the action scaling all $e_i$ by the same $\lambda$ with $\lambda^2=1$ preserves the tensor. For higher-order additive increments with nonzero list $t$ the only tangent direction is the common tuple of $N_i$, up to simultaneous scaling. Here $e_i\mapsto e_i+z u_i$ works for $z^2=0$. The two strata have parameter counts $A^3$ and $S^3/(q-1)$ respectively. On the retained open neither has a nonidentity geometric point.

For parity cubes normalize the doubleton vectors as $u_i$ themselves. Every parity complement is given by replacing $e_i$ by $e_i+c u_i$ with the same $c$ in all modes, yielding the factor $1/q$ in the rational count. The common $P_i$ and the common $N_i$ span the tangent space by the recovered parity and additive data. There are no nonidentity geometric points. The transformations
$$
g_i|_{H_i}=I,\qquad g_i e_i=\lambda e_i+z u_i,\qquad
\lambda^2=1,\quad z^2=0
$$
give a closed subgroup of the stabilizer. In the singleton coefficients the two cross terms cancel, and the zero-line contribution from the doubletons is a multiple of $z^2$. The law is that of $\alpha_2\rtimes\mu_2$: conjugation by the diagonal subgroup acts by $\lambda^{-1}=\lambda$ on the shear. This is nontrivial as a scheme action.

The descriptions to this point determine geometric points and tangent spaces, but alone they do not exclude larger local rings.

## 3. Excluding lifts of nonzero tangents

Work over an algebraic closure in characteristic two. In the cube let $X_i=rP_i+sN_i$. In the higher-order cases use just the allowed direction. Use zero first-order matrices in the other modes. These representatives satisfy $\sum_i X_i T=0$, writing operators in their individual modes. A lift to the ring with $\varepsilon^3=0$ would give matrices $I+\varepsilon X_i+\varepsilon^2Y_i$ in all modes. Representatives exist over this local ring by normalizing a unit entry. Absorb the order-two projective scalar in one $Y_i$. Then
$$
\sum_i Y_i T=\sum_{i<j}X_i X_j T .
$$

Project this equation to the all-hyperplane block, retaining the outside modes. Write $w_i$ for the $H_i$ component of $Y_i e_i$. The result is
$$
\mathcal Y H+\sum_{i=1}^3 w_i\otimes B_i=F,
$$
where $\mathcal Y$ is the sum of the restrictions followed by projection in the three selected modes and the full operators elsewhere. For parity $B_i=0$. For a pure projection direction $F=0$. Otherwise $F=s^2 u_1\otimes u_2\otimes u_3\otimes t$ with the list $t$ taken to be one in the parity cube. Indeed each doubleton contributes once and three equals one in characteristic two. Normalize $s=1$ when nonzero by rescaling the tangent parameter. The projected right side does not depend on $r$. There are thus only two types of projected right side to test.

### The free block

Away from an additional locus of codimension at least $b$ **within each parameter family**, every solution of the projected equation has all constituents of $\mathcal Y$ scalar with sum zero. We detail the dimension estimate because nonhomogeneous right sides must be allowed.

For a fixed tuple of operators and fixed other data the possible $H$ form either the empty set or a translate of the kernel of the sum. For an operator of size $l$ and largest eigenspace $l-x$, the cost modulo scalar addition is at most $2lx-x^2$. More precisely the Jordan columns $c_i$ give the bound $l^2-\sum c_i^2+\#c-1$ by the centralizer formula, including the eigenvalue parameters. Allow one further parameter for the combined scalar. An eigenspace cap for the whole sum is obtained by pairing Jordan columns as in *The leading cause of failure of tensor rigidity*.

In cubes the free block has side $a\ge5$ and the singleton terms in this test vanish. For two or more nonscalar constituents the grouped profile estimates of that paper for cubes give codimension at least $a^2-a+2$ after the eigenvalue-inclusive costs, hence at least $a^2-a+1$ after the extra scalar. Those estimates concern kernel sizes for each tuple, so translation does not alter them. For one active constituent use $xa^2-(2ax-x^2)-1\ge b$. If the sum is a nonzero scalar it determines $H$ once the scalar is chosen.

For $d\ge4$ the free format is $a,a,a,n,\ldots,n$. A maximum defect of one loses at least
$$
a^3 n^{d-4}-d(2n-1)-1-3a
$$
dimensions, allowing all three $w_i$. A maximum defect at least two loses at least
$$
2a^3 n^{d-4}-dn^2-1-3a .
$$
Indeed a defect $x$ in one factor costs at least $x$ times the product of the other dimensions in kernel codimension, by the Jordan pairing bound. Both displayed losses exceed $b$ at $n=6,d=4$ and throughout the range by subtraction. A nonzero scalar sum likewise costs at least $\dim H-1-3a$. These incidence bounds apply with the other parameters held fixed because the whole block $H$ was free. This proves the assertion.

### Contradictions

For parity with $s\ne0$ the projected equation now has zero left side and nonzero right side. In higher-order additive type take a slice with $t\ne0$ and the singleton presentation of Section 1 there. We may require $h_i,u_i$ independent for each $i$, losing only a subset of codimension $a-1=b$ in the presentation on failure. This holds on a chart using the first nonzero $t$, since the corresponding singleton kernel is unrestricted and changing the presentation adds a common multiple of $u_i$. Contract by functionals taking $u_i$ to one and $h_i$ to zero. Every singleton term on the left vanishes and the right side is nonzero.

For $s=0,r\ne0$ subtract the scalar restrictions from the $Y_i$, including the outside modes. Their sum was zero so this does not change the equation. Project to each doubleton. There is no singleton or triple-line input, and the all-hyperplane input can acquire at most one line under a single operator. If $c_i$ is the line-to-line coefficient of $Y_i$, the three equations are $c_j+c_k=r^2$ because each relevant doubleton is nonzero. Summation contradicts $r\ne0$ in characteristic two. This rules out all nonzero second-order lifts.

## 4. Local rings and descent

For a single tangent direction the completed local ring is a quotient of $\bar k[[x]]$. Absence of a lift forces a quadratic relation of order exactly two, so the length-two subgroup is the full scheme. In the parity cube choose parameters lifting the two standard parameters of the contained subgroup. The completed ring is a quotient of $\bar k[[x,y]]$ by an ideal inside $(x^2,y^2)$. If its quadratic initial forms did not span both squares they would vanish on a common nonzero vector over the algebraic closure. Substituting that vector times $\varepsilon$ would give a forbidden lift. Hence the initial ideal contains both squares, giving length at most four. The subgroup already has length four.

All relevant splittings, planes and projective increment data descend by the Frobenius uniqueness or linear-fiber arguments of the correction paper. In particular a rational complement exists on the parity cube by the affine linear shift equations. The displayed subgroups are therefore defined in rational coordinates. The additional bad loci have bounded degrees at fixed format by taking the indicated matrix equations on charts with inverse variables and using affine Bézout and projection. This justifies their contribution to the error over finite fields. It completes the table.

## 5. Determinant consequence

Let $\gamma=\gcd(n,q-1)$. The probability that an ordinary rational orbit among concise tensors fails to split into the maximum $(q-1)\gamma^{d-1}$ special-linear orbits is
$$
{\bf1}_{\gamma>1}RA^2+{\bf1}_{\operatorname{char}\ne2}UA^3+
O_{n,d}(q^{-D-b}).
$$

Indeed the scalar stabilizer contributes tuples of $n$-th powers with product one. The pair torus supplies unrestricted reciprocal determinants on the two lines, reducing the index by a factor $\gamma$. For odd parity the three sign changes give product of determinants $-1$, reducing the maximum by exactly two. All the other rational projective points in the table have unipotent representatives preserving the tensor itself, or are the identity. Their determinants add nothing. Infinitesimal directions can therefore change the geometric stabilizer distribution without changing this rational orbit statistic.
