# Prescribing the entire space of shortest mixed-unitary ensembles

Let $Z$ be a nonempty real algebraic subset of a product of unit circles. There is a mixed-unitary channel whose space of **all** shortest ensembles, unordered and modulo individual scalar phases, is semialgebraically homeomorphic to $Z$. Every such ensemble has uniform weights and length equal to the Choi rank. The channel is specified without finding a point of $Z$. With rational polynomial data its Choi matrix has rational real and imaginary parts. For rational Laurent equations with a bounded number of terms with binary exponents the construction has polynomial size.

For empty $Z$ the same recipe gives a trace-preserving unital completely positive map whose Choi range contains no unitary.

## Phase equations

Expand real equations using $\operatorname{Re}z=(z+z^{-1})/2$ and $\operatorname{Im}z=(z-z^{-1})/(2i)$. Introduce named phase variables for products and inverses of monomials by repeated squaring. Use product equations $xy=z$, identifications, the constant one, and tests

$$
 \sum_{j=1}^m c_j\operatorname{Re}(\alpha_j z_j)=0,\qquad
 c_j\in\mathbb R,\quad \alpha_j\in\{1,i\}.
$$

Variables may repeat. Use $xy=1$ for inversion. All auxiliaries are uniquely determined. A dummy variable pinned to one ensures that there are $n\ge1$ named variables.

We first exhibit a square matrix with single phase monomials as nonzero entries up to known coefficients, unit row and column norms and unitarity exactly when one such test holds. Put

$$
 X(z)=\begin{pmatrix}0&z\\ \bar z&0\end{pmatrix},
 \qquad D=\operatorname{diag}(1,-1).
$$

On $m+1$ binary factors set $G_j(z)=D^{\otimes(j-1)}\otimes X(z)\otimes I^{\otimes(m+1-j)}$. Use one more binary factor with flip $K=X(1)$. Write $A=\sum_j(1+c_j^2)$, $b=(A-1)/2$, $a=(A+1)/2$. Take

$$
 B=\frac1a\left[
 \sum_{j=1}^m\big(G_j(\alpha_j z_j)\otimes I+
 c_jG_j(1)\otimes K\big)+bG_{m+1}(1)\otimes I\right].
$$

The flips have distinct support patterns, and $A+b^2=a^2$. Matrices at different indices anticommute since $DX=-XD$ for each flip. At a common index the anticommutator of $X(w)$ and $X(1)$ is $2\operatorname{Re}(w)I$. Hence $B$ is Hermitian and

$$
 B^2=I+\frac{2}{a^2}\sum_j c_j\operatorname{Re}(\alpha_j z_j)\, (I\otimes K).
$$

This proves the test. Dimension is $2^{m+2}$, which is why the polynomial size statement bounds terms per test.

## Labelling matrix entries

Construct a block diagonal linear pencil $U(z)=\sum_{j=0}^{p-1}z_j A_j$. Now subscripts refer to labels, distinct from the named variables above. Include scalar blocks $z_j$ for **every** label. In a unitary evaluation they have modulus one, and we divide the entire matrix by its scalar $z_0$ to fix $z_0=1$.

Whenever $i+j=k+l$ modulo $p$, we can require $z_i z_j=z_k z_l$ by including

$$
 \begin{pmatrix}(3/5)z_i&(4/5)z_k\\ (4/5)z_l&-(3/5)z_j\end{pmatrix}.
$$

Its row norms are one and row orthogonality is exactly the desired relation. Within each row and each column the two labels are different whenever the relation is nontrivial. Any coincidence there cancels the relation by the index identity. Omit trivial relations.

Choose an integer $T>10(n+1)^2$ also exceeding ten times the sum of the squares of the test matrix dimensions plus ten times the number of product gates. Take $p=200T$. Labels run from zero to $p-1$. Only the interval $[40T,50T)$ may contain variable labels. Write $g=z_1$. Force all labels outside this interval to equal $g^j$ by the two-by-two relations. Use $z_j z_0=z_{j-1}z_1$ successively before the interval, $z_{50T}z_0=z_{20T}z_{30T}$ to jump across it, then continue successively. Impose $z_{p-1}z_1=z_0^2$. Thus $g^p=1$. Any unused label $j$ inside the interval is also fixed to $g^j$ by splitting it as $20T+(j-20T)$.

Call $g^{-j}z_j$ the value at label $j$. Two interval labels $i\ge j$ can be made to have equal values by $z_i z_0=z_j z_{i-j}$. Pinning to one uses the unused-label rule. Assign labels as follows.

* Each named variable number $h=1,\ldots,n$ has two copies at

$$
 l_h=40T+(n+1)h,\qquad r_h=49T+h.
$$

* For a product take fresh input copies $i,j$ in $[43T,43T+T/10)$ and an output copy $k$ in $[47T,47T+T/10)$. Require $z_i z_j=z_k z_{i+j-k}$. The last label is below $40T$ and positive, giving the named product relation.
* Give each test matrix $B$ of size $d$ a disjoint segment of $d^2$ labels starting at $s$ inside $[45T,46T)$. Label entry $(u,v)$ by $s+du+v$ for zero-based indices. For each nonzero entry replace its phase variable by the corresponding label coordinate, retaining the coefficient. For a conjugate phase use a named inverse, introduced before sizing the construction. Constant entries use a label pinned to value one. Thus the resulting block at evaluation is $B$ multiplied on the left and right by diagonal phases $g^{s+du}$ and $g^v$. Its unitarity is precisely the original test.
* Require all copies of each name to agree in value with its first copy. Implement identifications and pins as above. Mark as variable labels only the named copies, including copies of names later constrained to one.

All labels fit by taking the least integer satisfying the size bounds, increased by a factor of two if needed for rounding. Let $E$ be the set of variable labels. In particular for each $h$ the difference $r_h-l_h$ occurs exactly once among ordered differences of elements of $E$ modulo $p$. Indeed such a large positive difference must go from the leftmost band to the rightmost band. The differences $9T+j-(n+1)i$ are all distinct. No modular wrap is possible at these sizes.

We have proved that normalized unitary evaluations are exactly the pairs $(g,x)$ with $g^p=1$ and $x\in Z$. Their coordinates are $z_j=g^j f_j(x)$, with $f_j$ either a named phase or one, and $f_j=1$ outside $E$.

## The channel and its shortest ensembles

Use the channel $\Phi(H)=\sum_j A_j H A_j^*$. In every block each nonzero entry uses one label, with no repeated label in a common row or column. Each row and column has coefficient squared norm one. Therefore $\sum A_j^*A_j=\sum A_j A_j^*=I$, independently of feasibility. The scalar blocks make the $A_j$ independent, giving Choi rank $p$.

Vectorization identifies the Choi matrix with $\sum_j |A_j\rangle\langle A_j|$. In any mixture of unitary conjugations every unitary lies in this span, since a vector in the kernel is orthogonal to every term of the positive sum. Independence, by applying a left inverse to the matrix of vectorized columns, makes equality of the Choi matrices equivalent to

$$
 \mathbb E[z_i\overline{z_j}]=\delta_{ij}
$$

under the ensemble weights. The global phase normalization does not affect these equations. For any one $x\in Z$, varying $g$ uniformly over the $p$ roots gives the identity by character orthogonality. Thus the lower bound $p$ is attained whenever $Z$ is nonempty.

Conversely the fixed labels below $40T$ and from $50T$ onward include more than half the cyclic group. Their differences cover the whole group, so $\mathbb E[g^a]=0$ at each nonzero frequency $a$. Fourier inversion gives a uniform distribution on the roots. At length $p$ there must be exactly one atom per root, each of weight $1/p$.

Fix a name and let $F(g)$ be its value in that atom. Pairing the label $l_h$ against any fixed label $j\notin E$ gives $\mathbb E[F(g)g^{l_h-j}]=0$. Thus the Fourier coefficients $\mathbb E[F(g)g^{-a}]$ can be nonzero only for $a\in E-l_h$. Repeating with $r_h$ restricts them to $E-r_h$ as well. The intersection is precisely $\{0\}$ by the unique difference property. Hence $F$ is constant. This holds for every name, so the ensemble comes from a single $x$.

The forward map to unordered ensembles is continuous and semialgebraic, using a fixed ordering of the roots before taking the finite quotient. Its inverse reads the named values at $g=1$, recognizable by the scalar blocks after normalization. The root labels are distinct and fixed, so this selection is continuous on the ensemble space and semialgebraic. This proves the theorem.

## Local equations, including nilpotents

There is a stronger statement about real algebraic equations. Equip $Z$ with the equations used to define it, without taking radicals. Use the actual equations for unitarity, Choi equality and weights summing to one on the ensemble side. At every corresponding solution the completed local rings are isomorphic. We fix phases and order locally as above. Positivity of the weights is automatic on real points near the indicated solution.

Indeed work over a local Artinian real algebra with residue field $\mathbb R$, adjoining $i$ and conjugating it to $-i$. One subtlety is that a positive-range argument alone does not control infinitesimals. Instead stack the $p$ vectorized unitaries in a matrix $V$ and write $P$ for the diagonal of their weights (each is an invertible element). Then $VPV^*$ equals the fixed Choi matrix. Since $V$ has a unit maximal minor by reduction to the residue field, $PV^*$ has a right inverse. Thus $V$ lies in the fixed column span over this algebra as well. The scalar blocks allow exact phase normalization. Every label has unit norm. The two-by-two constraints still hold exactly by row orthogonality. The test block identity gives precisely its real equation since $2/a^2$ is invertible.

Each root $g$ of $g^p=1$ is fixed at its residue value, by the invertible derivative or by factoring the difference of powers. The ordering by distinct roots thus fixes the labels of the atoms without choices. Fourier inversion and the unique difference argument use only invertible complex constants, so force the same weights and a single common tuple as before. These constructions are inverse and commute with base change, proving the local assertion. Here the pencil, its coefficients and the star operation are interpreted in real and imaginary coordinates.

Consequently every pointed affine real scheme of finite type at a real point has the same completed local ring as a shortest ensemble at a real point of this parameter space. Translate the point to zero and replace each real variable by the imaginary part of a phase near one. The real part is uniquely determined locally by its square being one minus the imaginary part squared and residue one, since the derivative is two. This proves the assertion on every Artinian test algebra. For example impose $y_{j+1}=y_j^2$ on imaginary parts and $y_k=0$. The resulting locus is finite, yet at the all-one phases a tangent with $y_0=t$ lifts modulo $t^{2^k}$ and fails modulo $t^{2^k+1}$. The matrices have polynomial dimension in $k$.

## Complexity and topology

**A second optimum.** For real rational Choi matrices it is existential-real complete to decide whether a second ensemble of length equal to Choi rank exists, given one such ensemble in the root-of-unity form below. One can also omit the supplied ensemble and ask for two distinct rank-length ensembles on arbitrary channels. In either problem membership follows from the real equations for two lists, positive weights and distinctness. At this length all rays in a list are distinct by rank. Inequality of unordered lists is witnessed by one unitary ray absent from the other, tested by comparing their vectorized rank-one projectors. In the supplied version take as encoding rational coefficient matrices evaluated at all powers of a primitive $p$-th root, with the common weights $1/p$. These numbers have polynomial real-algebraic descriptions. For $p>2$ one can specify the root with positive imaginary part and largest real part among its nonidentity powers by polynomial equations and comparisons on its powers, requiring all $p$ powers distinct. For $p=1,2$ the roots are rational. Validity of the supplied ensemble can be included in the existential test.

Reduce from [Abrahamsen, Adamaszek and Miltzow, ETR-INV](https://arxiv.org/pdf/1704.06969), where variables in $[1/2,2]$ obey pin, addition and inversion equations. Represent each by $5/4+(3/4)\operatorname{Re}z$. Choose a phase $s$ with $s^2=1$. Multiply each residual by $1-\operatorname{Re}s$ and impose $(1+\operatorname{Re}s)(1-\operatorname{Re}z)=0$ for every input phase. The $s=1$ branch gives the single all-one solution and $s=-1$ gives precisely the feasibility test. Products of real parts expand by $\operatorname{Re}u\operatorname{Re}v=(\operatorname{Re}(uv)+\operatorname{Re}(u/v))/2$. Thus only bounded-term tests with real rational coefficients are needed, giving real rational $A_j$ and Choi matrix. The default ensemble is exactly $U_j=\sum_l g_j^l A_l$ over all $p$-th roots $g_j$. The channel is always mixed-unitary. This proves both hardness assertions. Adding a free circle constrained to one only on the default branch makes it equally hard to distinguish a unique optimum from infinitely many.

**Examples.** Every sphere of dimension $d-1$ occurs as the entire shortest ensemble space. In $d$ circles impose $\sum_j(1-\operatorname{Re}z_j)=1/2$. The coordinates $\operatorname{Im}z_j/\sqrt{1+\operatorname{Re}z_j}$ give the sphere of squared radius $1/2$ with continuous semialgebraic inverse. For a graph one may instead impose $(1-\operatorname{Re}z_i)(1-\operatorname{Re}z_j)=0$ on nonedges. The space is a connected union of coordinate subtori indexed by cliques. Give each circle one zero-cell at one and one open one-cell. The product cells indexed by cliques form a subcomplex, and every cellular boundary vanishes since the two ends in each circle coincide with opposite signs. Thus the integral homology is free, with Betti number in degree $j$ equal to the number of $j$-vertex cliques, including the empty clique. Computing even a specified Betti number with the degree as input is #P-hard on these connected examples. Use a part for each input, gate and output test of a fan-in-two Boolean circuit. Vertices are valid local truth-table rows. Between parts connect exactly the rows agreeing on common wires. A clique of size the number of parts contains one row per part, so is uniquely equivalent to a satisfying assignment. All-one phases again give a supplied optimum.

## Every closed smooth manifold as the full space of shortest ensembles

**Theorem.** For every nonempty compact smooth manifold without boundary there is a mixed-unitary channel with Choi entries in $\mathbb Q(i)$ whose entire shortest ensemble space is diffeomorphic to the manifold. All shortest ensembles are uniform of length equal to Choi rank. More generally any nonempty real locus of a projective scheme over $\mathbb R$ can be used, with its semialgebraic topology and its completed local rings at real points. The coefficients remain in $\mathbb Q(i)$ when the projective equations are rational.

Here is the conversion to circle equations. First use the quadratic Veronese embedding on projective coordinates $x$. It has coordinates $x_i x_j$ for $i\le j$ and is an isomorphism onto its image by the pivot charts $x_i^2\ne0$. Change these coordinates by an invertible real linear transformation so every resulting coordinate $v_i$ is positive on a representative at each real point. For example, use the forms $2\sum_j x_j^2+x_a x_b$ for all $a\le b$. The transformation adds the same linear form to every coordinate and is invertible since on the all-ones vector its eigenvalue is one plus twice the number of original coordinates. All these choices are rational. Write $d$ for the new coordinate count and $Y$ for the transformed closed projective subscheme, with homogeneous equations $F_\nu$. We may first embed into a larger projective space to ensure $d\ge2$.

For each $i<j$ record the line through $(v_i,v_j)$ by its rank-one orthogonal projector. Such projectors are exactly

$$
 P_{ij}=\frac12\begin{pmatrix}1+c_{ij}&s_{ij}\\ s_{ij}&1-c_{ij}\end{pmatrix},
 \qquad c_{ij}^2+s_{ij}^2=1.
$$

Stack the two equations $(I-P_{ij})(v_i,v_j)^t=0$ for every pair into a matrix $H$ with $d$ columns. Impose all maximal minors of $H$ equal to zero. For every choice of $d-1$ rows let $w$ be their signed vector of maximal minors. Impose $F_\nu(w)=0$ for all these choices and all $\nu$.

At any real solution the kernel of $H$ has dimension at most one. Two kernel vectors would have proportional projections on every coordinate pair, so every two-by-two minor of their two-column matrix vanishes. The imposed maximal minors therefore give dimension exactly one. A nonzero cofactor vector recovers its projective point, which lies in $Y$. Thus all its coordinates are nonzero and each projector is uniquely determined. Conversely every real point of $Y$ supplies these projectors and satisfies all equations.

These maps are smooth rational inverses near the real points, also on infinitesimal neighbourhoods. Indeed on a chart with an invertible $(d-1)$-minor, the maximal minors say precisely that the corresponding normalized kernel vector is killed by every row, by elimination. All cofactor vectors are multiples of that vector. Each projected pair has invertible squared norm there locally at the real point. A symmetric projector of trace one fixing such a pair must be the usual projector onto it, as seen in the basis of the pair and its perpendicular. Hence the local equations are equivalent even over local Artinian real algebras. Composing with the phase construction proves the projective assertion. The ensemble parametrization and inverse are smooth on smooth loci because the phase normalization and fixed root ordering give local smooth formulas.

Finally use [Enrico Savi, Theorem 4.2](https://arxiv.org/pdf/2302.04673#page=26) on a smooth Euclidean embedding of the given closed manifold. It gives a diffeomorphic nonsingular projectively $\mathbb Q$-closed real algebraic model. Homogenize its rational defining equations, including a defining polynomial with highest homogeneous part nonvanishing off the origin as provided by projective closedness. There are no additional real points at infinity. This gives the required rational projective model. The manifold assertion is existential and makes no polynomial size assertion for the conversion from a manifold.

The same rational affine model, after clearing denominators, also gives a binary four-way tensor by [the affine scheme construction](Schemes.md). Its real unordered shortest decompositions and the channel's unordered shortest ensembles thus have the same prescribed smooth type. The two constructions classify all minima in their respective conventions.
