# Every affine scheme as the entire space of shortest four-way tensor decompositions

**Theorem.** Let $Z$ be an affine scheme of finite type over a field $k$. There is an ordinary four-way tensor $T$ and an integer $r$ such that rank is at least $r$ over every field extension, and the **entire unordered length-$r$ decomposition scheme** is isomorphic to $Z$ over $k$. The isomorphism preserves nilpotents. There are no designated directions, component choices or extra factors in this space. If $Z(k)$ is nonempty, these are precisely the shortest decompositions over $k$. The ordered version is a disjoint union of $r!$ copies.

The construction takes polynomial size in an arithmetic circuit presentation. For equations over the integers with binary-encoded constants, the tensor has entries zero or one and the same construction works simultaneously in every characteristic, including over the integers. Replacing $Z$ by $Z\sqcup\operatorname{Spec}k$ supplies a shortest decomposition and adds exactly one isolated reduced point.

A decomposition here is a list of nonzero pure tensors adding to $T$, up to permutation. Internal factor rescalings with product one leave a summand unchanged. Scheme-theoretically we use the addition fibre on the product of the punctured Segre cones. Locally at any point each tensor factors using a unit coordinate and the pure-tensor equations. We prove that the ordered fibre splits into canonically labelled pieces permuted simply transitively, giving the unordered quotient even in small characteristic.

## A matrix chart

Use a matrix space $W$ with basis $D,H_1,\ldots,H_s$, a pivot entry $00$ equal to one on $D$ and zero on each $H_i$, and $H_i=a_i b_i^t$ with unit entries in both factors somewhere. We require the rank-one locus in the affine slice $D+\sum_i x_i H_i$ to be $Z$.

Here is the construction. Introduce variables for gate outputs, giving polynomially invertible graph extensions. Use row and column indices $0,u$, the wires, and one additional index $h$ per linear form $B_h$ below. Require

$$
M_{u0}=M_{0u}=M_{00},\qquad M_{h0}=M_{0h}=0,\qquad M_{hh}=B_h(M).
$$

The forms use the ordinary submatrix on $u$ and the wires. On the rank-one chart $M_{00}=1$, we have $M_{ij}=M_{i0}M_{0j}$ and the slack coordinates in the factors vanish. The forms must therefore vanish. Include $M_{lu}+M_{ul}$ for every wire $l$ so its coordinates are $x_l,-x_l$. For multiplication $z=xy$ use $M_{zu}+M_{xy}$, for addition $z=x+y$ use $M_{uz}+M_{xu}+M_{yu}$, and for negation $z=-x$ use $M_{zu}+M_{xu}$. Copy repeated addends using $M_{vu}+M_{ux}$ for a fresh copy $v$ of $x$. Pin zero and one by $M_{lu}$ and $M_{ul}+M_{uu}$ respectively. Build integers by doubling, addition and negation. General field constants may use $M_{lu}-cM_{uu}$. These formulas and the pivot factorization are inverse over every base algebra.

Take $D=E_{00}+E_{u0}+E_{0u}$. For every ordinary pair $l,j$ with $c_h$ the coefficient of $M_{lj}$ in $B_h$, take the rank-one basis element

$$
(e_l+\sum_{c_h\ne0} c_h e_h)(e_j+\sum_{c_h\ne0} e_h)^t .
$$

These eliminate the ordinary entries independently, leaving the slack diagonals zero. Complete by all free coordinate units outside the ordinary block, excluding pivot and forced entries. This is the required basis. With integer circuits compiled as above the displayed basis and factors are binary. The elimination uses only unit pivots.

## Seven directions for each basis element

For each $i$ add three private row and three private column coordinates. Extend old matrices by zero. For each nonzero binary triple $y$ use its copies on the private row and column sides to form

$$
B_{iy}=(a_i+y)(b_i+y)^t,\qquad
\sum_{y\ne0}(-1)^{|y|+1}B_{iy}=H_i.
$$

The identity follows by cancellation on monomials of degrees one and two. Modulo the old block the seven matrices have six independent coordinates, the three bits and the three pair products. The singletons and pairs form a unit triangular system and the relation has unit coefficients, so any six are independent in projection. Different groups have disjoint projections. Consequently the full list of $7s$ matrices is independent, since a relation must project to a multiple of the indicated relation in each group and the $H_i$ are independent. Denote by $W'$ their span together with $D$.

We record two facts about rank-one lines of $W'$ over local base algebras.

* If the pivot is a unit, the line is old and normalizes to a point of $Z$.
* If a private diagonal entry in group $i$ is a unit, the line is exactly one of the $B_{iy}$ in that group, with no infinitesimal variation. Every rank-one line over a field not supported in the old block has such a private entry.

To prove these assertions write the factors as $x,y'$ with private parts $p,q$ in the group. The mixed blocks are $a_i z^t,z b_i^t$ where $z_j=p_j q_j$ is the private diagonal. Different private groups have zero cross blocks. If the pivot is a unit then both old factors have unit pivot entries. At least one pivot coordinate of $a_i,b_i$ is zero by the basis construction. One mixed block therefore forces $p=0$ or $q=0$, whence $z=0$ and both vanish. With all private blocks zero the matrix lies in $W$ by the projected relation. If $z_j$ is a unit, the mixed blocks force the old parts to equal $p_j a_i,q_j b_i$, and all other groups vanish. Dividing by $p_j,q_j$ gives identical private parts with entries $z_l/z_j$, idempotent by the diagonal equations. Local idempotents are zero or one. Finally over a field if all private diagonals vanish then all mixed blocks are zero. Every private square is symmetric of rank at most one with zero diagonal, hence zero by its two-row minors. This proves both facts.

## The four-way tensor

Split the seven labels in every group between two nonempty sets, for example three singletons on the red side and four remaining labels on the blue side. Let $R,B$ denote the red and blue label sets with sizes $a,b$. Write $P_j$ for the matrix of a label. Use basis vectors $e_0,e_j$ for $j\in R$ in the first space and $f_0,f_j$ for $j\in B$ in the second. The last two spaces are the enlarged row and column spaces. Set

$$
T=e_0\otimes f_0\otimes D+
\sum_{j\in R} e_j\otimes f_0\otimes P_j+
\sum_{j\in B} e_0\otimes f_j\otimes P_j,\qquad
r=1+a+b=1+7s.
$$

This tensor is binary for the binary chart. Every point $M$ of the chart gives a decomposition. Write $D=M+\sum_j c_j P_j$ by the seven-term identities. Use one term $e_0\otimes f_0\otimes M$ and for each red or blue label respectively use

$$
(e_j+c_j e_0)\otimes f_0\otimes P_j,\qquad
e_0\otimes(f_j+c_j f_0)\otimes P_j.
$$

## Why every decomposition is forced

The flattening pairing the first two modes against the last two has rank $r$ by independence of the right matrices and distinct coordinate pairs on the left. We give a contraction argument as well, since it controls all equality cases. First work over a field. In any decomposition the first factors projected to the red coordinates span the full $a$-space, by independence of the red slices. Select $a$ summands giving a basis there. Contract the first mode with the unique functional taking value one at $e_0$ and vanishing on those first factors. The resulting three-way tensor has slices

$$
D+\sum_{j\in R}\lambda_j P_j,\qquad P_j\ (j\in B).
$$

They are independent by the pivot and blue independence. Thus at least $b+1$ terms remain, proving the rank bound.

In a decomposition of length $r$ the remaining matrix directions must therefore form a basis of this slice space. It contains a rank-one basis element with nonzero pivot. Such an element normalizes to an old matrix $M$ by the first fact above. The slice space now equals the span of $M$ and the blue matrices. Its pivot-zero subspace is the blue span. Every nonzero rank-one line there must be one of the blue matrices. Indeed their projections are independent because at most six per group are blue. Thus the line has a private entry and is one of the seven labels by the second fact. A red label is excluded by independence of all $7s$ matrices. Moreover the only old direction is $M$ by projected independence. Hence the original list contains all $b$ blue matrix lines and an old pivot line.

Interchanging the two colours gives all $a$ red lines as well. These $a+b+1$ distinct lines exhaust the list. Their independence determines the first two factors as a joint tensor uniquely. This yields exactly the displayed decomposition.

For the scheme assertion work in a local algebra and reduce modulo its maximal ideal. Choose the red pivots used above in the residue field. Their determinant lifts to a unit, so the contraction is defined over the algebra. The $b+1$ slices have a unit maximal minor by reduction. Their expansion in the surviving $b+1$ matrices has a square coefficient matrix invertible modulo the maximal ideal, hence invertible. Thus the surviving matrices lie in $W'$ over the algebra itself. Their private or pivot units lift, so the two local facts force the same blue lines and one old chart line over the algebra. The opposite contraction does the same for the red lines. Finally the resulting $r$ matrices are linearly independent with a unit maximal minor by reduction. This forces the coefficients exactly as before.

On the ordered fibre each labelling specifies an open by requiring, on the corresponding matrix factors, a unit pivot or a unit private diagonal for a chosen nonzero bit of the specified label together with units for that bit minus each diagonal of a specified zero bit and units for every specified one bit. These tests are homogeneous, select exactly the required labels and form disjoint opens covering all geometric points. On each such open the inverse to the displayed construction reads the pivot-normalized old matrix. The local calculation verifies the inverse on schemes. Thus the ordered pieces and the permutation quotient are as asserted.

## Consequences for ranks, counting and uniqueness

* Since $D$ has rank two, $T$ always has rank at most $r+1$. Over every extension field its rank is exactly $r$ when $Z$ has a point there and exactly $r+1$ otherwise. Thus one binary tensor encodes the entire field-by-field feasibility profile of an integer circuit. In particular a real polynomial feasibility system can be used, encoding $g\ge0$ by $g=y^2$ and $g>0$ by $gy^2=1$, with independent auxiliaries. Sums of squares and products of residuals implement conjunction and disjunction after pushing negations to the atoms. Adjoining a disjoint branch $x^2+1=0$ supplies a Gaussian-rational length-$r$ decomposition while leaving real feasibility unchanged.
* To add a default point to a system of equations $g_j(x)=0$, impose $e^2=e$, $(1-e)x_i=0$ and $e g_j(x)=0$. On the two idempotent pieces this is precisely the given scheme and one reduced point. With the default the rank is always $r$. Deciding whether there is another real minimum decomposition is existential-real complete on the constructed family. Hardness follows from the preceding encoding and membership follows by guessing the factors, checking the sum and comparing the summands up to permutation with the known list. The input may include the construction, whose validity is checked by regeneration.
* Imposing $x_i^2=x_i$ on formula inputs and evaluating Boolean AND and NOT by multiplication and $1-x$ gives a disjoint union of reduced points indexed by satisfying assignments, over every field. This follows by splitting the idempotents and eliminating gate variables. With the default, the **whole** minimum decomposition scheme consists of exactly $1+\#\mathrm{SAT}$ rational reduced points, unchanged by extension. The count excluding the supplied optimum is parsimoniously #P-complete on this family. The total count is #P-complete under metric reductions, and uniqueness is coNP-complete. The witness test on construction encodings guesses a bit assignment or the default. The same finite examples give the counts of connected and irreducible components.
* The rank gap also yields a particularly small border phenomenon. For the equation $t x=1$ with scalar parameter $t$, use $t$ as a field coefficient in the forms. Keep the basis polynomial in $t$ by retaining the summands $e_h$ in the second factor of the ordinary-pair construction whenever the coefficient polynomial is nonzero as a polynomial, even if it vanishes on specialization. The same elimination and private-block proof remain valid. For $t\ne0$ the tensor has rank $r$ and a unique reduced shortest decomposition, while at zero it has rank $r+1$ and border rank at most $r$ over the algebraic closure by specialization. This last family allows parameter-dependent entries.

## Integral decompositions

For an integer circuit use the binary construction. An integral decomposition means a sum of products of integer vectors. A length-$r$ decomposition remains of length $r$ modulo every prime, since otherwise it would contradict the field lower bound. Its summands therefore lie in the punctured cones locally everywhere. More directly, over the rationals the distinguished old summand is $e_0\otimes f_0\otimes M$. It has integer entries, so its normalized matrix $M$ gives an integer solution. Conversely an integer point gives an integer decomposition by the displayed formulas. With the default, every integral minimum decomposition is thus classified exactly, as a set of summands.

By the [Davis–Putnam–Robinson–Matiyasevich theorem reviewed by Bhatt and Poonen](https://www-math.mit.edu/~poonen/papers/diophantine.pdf), existence of a second integral minimum decomposition is computably enumerable complete on these inputs. This holds even when a second decomposition exists over the rationals, the reals and compatibly modulo every integer greater than one. Before adding the default, take the disjoint union of the original integer system with $(2y-1)(3y-1)=0$, using an idempotent selector and zeroing unused variables. This adds no integral point. Use $1/2$ over the rationals, the inverse of three modulo powers of two and the inverse of two modulo odd prime powers. Chinese remaindering gives compatibility. The entire classification here concerns unrestricted minimum decompositions of the supplied tensor.

## Exact additivity and all grouped powers

The construction has a simultaneous rank formula for arbitrary finite direct sums of these tensors, without an assumption that a summand attains its flattening bound. For instances indexed by $i$ and any extension field $K$,

$$
 \operatorname{rank}_K\left(\bigoplus_i T_i\right)
 =\sum_i r_i+\#\{i:Z_i(K)=\varnothing\}.
$$

The upper bound follows by concatenation. For the lower bound take any decomposition. The red projections of its first factors span all red coordinates, since the corresponding tensor slices are independent across and within blocks. Choose a basis from these projections and contract the first mode with the functional taking one on every central first-mode vector and killing the chosen factors. This removes at least $\sum_i a_i$ terms. In the resulting three-way tensor the blue slices are still the original independent matrices in their disjoint blocks. Choose a basis from the blue projections of the surviving second factors and repeat the contraction with value one on every second-mode central vector. This removes at least $\sum_i b_i$ more terms. The remaining ordinary matrix is block diagonal, with block $D_i+\sum_j c_{ij}P_{ij}$ at each instance. Its pivot is one. Rank one would give a point of $Z_i$ by the pivot calculation. Hence its rank is at least the number of blocks plus the number of infeasible instances, proving the formula.

When all factors attain their bounds, every shortest decomposition of the direct sum splits block by block. Indeed the flattening grouping the first two modes against the last two has rank $\sum_i r_i$ by the displayed independent right matrices and the distinct left coordinate pairs. Thus the right matrices in any optimum form a basis of the direct sum of the right spaces. A rank-one matrix supported on diagonal blocks belongs to a single block. Expanding in that basis forces the left matrices to have the matching block support as well. Over a local base algebra the same argument uses a unit entry in the block selected in the residue field and the vanishing cross entries to force the other rows and columns to vanish. The unordered schemes therefore multiply. This gives a binary construction simultaneously encoding finite sums of infeasibility indicators in the rank and products of solution schemes at equality.

For a positive integer $h$, group corresponding modes of $T^{\otimes h}$ into four modes. Its paired flattening has rank $r^h$ and right space $(W')^{\otimes h}$. Equality of tensor rank to $r^h$ holds over $K$ **if and only if** $Z(K)$ is nonempty. The forward implication follows because some right matrix of a shortest basis must have nonzero all-pivot entry. Restricting the row and column indices in all but the first copy to the pivot gives a rank-one matrix in $W'$ with nonzero pivot. Conversely take the product of a decomposition from a point. No restriction on entanglement between copies was imposed in the lower bound.

In particular the specialization $tx=1$ at zero has border rank exactly $r$ by flattening. Every positive grouped power has border rank exactly $r^h$ by the same specialization and flattening, yet its rank is strictly greater. Taking $k$ direct copies of the zero specialization gives exact rank $k(r+1)$ and border rank $kr$ by simultaneous specialization. Finally, on the Boolean family, taking $k$ direct copies of a formula tensor without the default gives a gap of $k$ between satisfiable and unsatisfiable cases. For threshold $R=kr$, choosing $k$ a sufficiently high polynomial power of $r$ excludes polynomial-time additive error $R^{1-\epsilon}$ for any fixed $0<\epsilon<1$ unless P equals NP. Indeed $k>2(kr)^{1-\epsilon}$ for large $r$ with this choice, and formula padding ensures the construction exceeds any fixed size cutoff.
