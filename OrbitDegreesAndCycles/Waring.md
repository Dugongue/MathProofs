# Sharp degree for monomial observations of minimum border Waring rank

Let $Z_{r,d}$ be the closure over $\mathbb C$ of the changes of variables of $\sum_{j=1}^r x_j^d$, where $d\ge3$. This is the affine border Waring rank at most $r$ locus **on exactly $r$ variables**, by density of invertible matrices. For a subset of the degree-$d$ monomials, record just their coefficients, and take the Zariski closure of the image. Use symmetric array entries, which only rescales the coefficients by known multinomial constants.

**Theorem.** The worst set-theoretic defining degree of these closed images is $d^{\Theta(r^2)}$, uniformly in $d\ge3$ and all sufficiently large $r$. Explicit observations with $O(r^3)$ outputs attain this order. They admit an injective affine slice with all the following properties.

* Every positive point lifts to an actual change of variables of the diagonal form, and no positive point lies even in the closed image at rank $r-1$.
* Every polynomial vanishing on the observed variety and separating **any** negative point on the slice has degree $d^{\Omega(r^2)}$. Consequently even border formulas or algebraic branching programs with affine inputs require that many leaves or edges. Binary division-free circuits require $\Omega(r^2\log d)$ multiplication depth, including with cancellation and reuse.
* For each fixed $d$, recognition on a specified integer subfamily is NP-complete. With the square version of the same construction, including the sharp cubic case, multiplicity in the reduced slice is #P-complete.

The coefficient set is fixed by size, not by the instance. This is a statement about incomplete observations. It does not prove hardness for a fully specified cubic.

The upper bound follows by taking the image of $r^2$ entries of a matrix by polynomials of degree $d$. Affine Bézout bounds the degree by $d^{r^2}$, and projection to a hypersurface separates each exterior point in at most this degree. See [the projection argument](../RecognitionAndEquations/Fourth.md).

## Recovering an overcomplete anchor in the limit

We give a symmetric version of the commuting extension method of [Koiran](https://arxiv.org/abs/2404.07801), proving the continuity needed here. Let $E=\mathbb C^r$ with the standard symmetric dot product. Use $k$ disjoint blocks of five slots and $r-5k$ further free slots. In each block take
$$
 h=(1,-4,6,-4,1),\qquad A_{\rm block}=h^\perp.
$$
Let $A$ be the orthogonal sum of these hyperplanes with all free slots and $u$ the all-ones vector. The form on $A$ is nondegenerate and $u\in A$. Write
$$
 F(x,y,z)=\sum_{j=1}^r x_j y_j z_j,\qquad x,y,z\in A.
$$

**Recovery lemma.** Suppose a sum of $r$ symmetric cubes on $A$ tends to $F$ and all summand linear forms are nonzero on $u$. Write the sum as
$$
 \sum_j c_j \ell_j^{\otimes3},\qquad \ell_j(u)=1.
$$
After permutation, $c_j\to1$ and $\ell_j$ tends to the $j$th slot functional on $A$. Also $F$ is not in the closure of sums of $r-1$ cubes.

Choose a dot-orthonormal basis of $A$, of dimension $n=r-k$. For each approximating tensor the slice at $u$ tends to $I_n$. Change the basis by the inverse matrix square root near the identity so this slice becomes $I_n$. The contraction direction remains the original $u$. The matrix whose columns are $\sqrt{c_j}\ell_j$ in the resulting coordinates has orthonormal rows. Complete it to an orthogonal matrix $O$. Each slice at a fixed vector $x$ is now the top left block $M_x$ of
$$
 O\,\operatorname{diag}(\ell_j(x))\,O^t
 = \begin{pmatrix} M_x & B_x \\ B_x^t & D_x\end{pmatrix}.
$$

At the target take the original orthonormal basis followed by the normalized $h$ vectors as rows. Use superscript zero for this extension. Choose $x_1,x_2,x_3$ each repeated identically on every five-block and zero elsewhere, whose block values complement the all-ones vector in $h^\perp$. The three $B_i^0=B_{x_i}^0$ have jointly independent columns. Indeed in each block the map $x\mapsto\operatorname{proj}_{h^\perp}(x\cdot h)$ with coordinatewise product has kernel precisely the constants.

Commutation gives
$$
 [M_j,M_i]=B_i B_j^t-B_j B_i^t.
$$
At the target each such left side has rank $2k$. With fewer than $r$ summands, either the $u$ slice is singular or the corresponding rank is at most $2(k-1)$ by completion. This excludes even limits, since nonzero evaluations on $u$ may be obtained by arbitrarily small perturbation.

For the $r$ summands, the images of these commutators therefore converge as $2k$-planes, and are the spans of the indicated two column spaces. Intersect the two planes involving index $i$. Their intersection has dimension at least $k$ and exactly $k$ at the limit, so has dimension $k$ eventually and converges by solving linear equations with a fixed pivot minor. Hence one can choose bases $U_i$ of the images of $B_i$ tending to $B_i^0$.

Write $B_i=U_i R_i$. Reading the off-diagonal block of the bivector in the independent columns $(U_i,U_j)$ yields $P_{ij}=R_i R_j^t\to I$. Then
$$
 R_1 R_1^t=P_{12}P_{32}^{-1}P_{31}\to I.
$$
An orthogonal change in the last $k$ coordinates makes $R_1$ the symmetric square root near $I$. The other two matrices now tend to $I$ as well.

The top right commuting equations determine all three $D_i$ continuously, since the unknown terms $B_i D_j-B_j D_i$ use independent column spaces at the target. For any further $x$, the equations $B_i B_x^t-B_x B_i^t=[M_x,M_i]$ determine $B_x$ continuously. A kernel matrix would have image in every $\operatorname{im} B_i$ by full column rank, hence would vanish. The top right equation then gives $D_x$. All these claims use injective linear systems retaining a fixed full minor.

Thus the full matrices for a basis of $A$ converge to the specified extensions. A generic linear combination has simple spectrum at the target because the slot functionals are distinct. Its rank-one spectral projectors converge after permutation, by interpolation on distinct eigenvalues. Taking traces against every extended slice gives convergence of $\ell_j$, and evaluating the top left block of each projector on $u$ twice gives convergence of $c_j$. This proves the lemma.

## Only monomial coordinates

Take $k=\lfloor r/8\rfloor\ge3$. In addition to the five-blocks use $k$ root slots and pairs of slots $T_i,S_i$ for $1\le i<k$. Other free slots are unused. The original variables consist of a basis of anchor directions in $A$ and $k$ more variables $Y_i$. We specify the basis so that every observation is one monomial.

In each block use the four rows of powers of the nodes $1,2,3,4,5$ with exponents zero through three (constant row first). These span $h^\perp$ by fourth finite differences. Adjoin the individual free units. Make three changes.

* Replace the first block constant by $u$.
* Add the indicator of the roots and all paired slots to the exponent-three row of block two. Call the resulting direction $M$.
* Add the indicator of all paired slots to the exponent-three row of block three. Call it $N$.

These rows still form a basis by elementary operations. In each block the unchanged rows have pairwise products spanning the entire five-slot space. The available powers have exponents two through six in block one, and zero through four elsewhere, so this is Vandermonde with nonzero nodes.

For degree $d$, each cubic reading below has $d-3$ extra copies of $u$. Record the whole anchor cubic as $F$. A positive limit may be approached by invertible changes of the diagonal form nonvanishing on $u$ in every term: use constructibility and Euclidean density of the image of this open set. Normalizing each term to value one on $u$ puts its $d$th power weight into $c_j$. The lemma applies to the anchor and gives convergence of every normalized anchor entry and weight. For fewer terms the same contraction and lemma exclude the given anchor.

Here are the intended values of the normalized row of $Y_i$.

* In the five-blocks take $h$ on block $i$ and zero elsewhere.
* On the root slots use unknowns $v_{ij}$ for $1\le j\le k$.
* If $i<k$ put $(q_i,1)$ on pair $i$. If $i>1$ put $(1,-p_i)$ on pair $i-1$. All other free entries are zero.

Pin all specified constant entries by cubic readings on $Y_i$ and two unchanged rows of the same block, or on $Y_i$ and a repeated free unit. Choose $e$ a power of two with $2\le e\le d-1$. At root slot $j$ observe the degree-$d$ entry with $e$ copies of $Y_i$, its root unit once and $d-e-1$ copies of $u$, prescribing $a_{ij}$.

Record the cubic entries $(u,M,Y_i)$ prescribing
$$
 [i<k]+[i>1]+[i=k] b
$$
with bracket denoting an indicator. Record $(N,Y_i,Y_{i+1})$ as zero for $i<k$. In the intended rows the block contributions vanish by orthogonality or disjointness. Thus the readings say
$$
 v_{ij}^e=a_{ij},\qquad
 \sum_j v_{ij}+q_i-p_i=[i=k]b,\qquad
 q_i=p_{i+1}\ (i<k),
$$
where $p_1=q_k=0$. They are solvable exactly when some choices of roots sum to $b$. Every such solution gives an invertible full matrix because the block projections of the added rows modulo $A$ form a basis.

There is no additional solution arising from escaping terms. Treat the rows in order. After the preceding rows have converged on a subsequence, the next row is bounded. Otherwise normalize that row by its largest absolute entry tending to infinity and take a nonzero limit. The constant pins kill the five-blocks and all fixed entries. Dividing the root observations by the $e$th power of the scale kills all root entries. For $i>1$ the cross reading against the already converged preceding row kills the $S_{i-1}$ entry since its multiplier there is one. The linear sum reading kills the only remaining possible entry, at $T_i$. This is impossible. Take a converging subsequence and continue, proving necessity.

## Degree and counting

Flatten the $k^2$ indices. The reduced slice is exactly
$$
 \prod_{\zeta\in\mu_e^{k^2}}\left(b-\sum_j\zeta_j\sqrt[e]{a_j}\right)=0,
$$
where $\mu_e$ denotes the $e$th roots of unity. The independent changes of radical choices preserve the polynomial and act transitively on distinct linear factors after substitution $a_j=t_j^e$. Thus the polynomial belongs to the base ring and is irreducible there. Every separator restricts to a nonzero multiple. Taking the largest allowed power of two gives the claimed lower bound by degree in $b$.

For positive subset weights $w_j$ and nonnegative target $B$ pad to $k^2$ weights with values larger than the target. Use $a_j=w_j^e$ and $b=2B-\sum_j w_j$. A signed solution suffices. Conversely a root-of-unity solution can be converted to signs. For a primitive root $\xi$, the powers $1,\xi,\ldots,\xi^{e/2-1}$ form a rational basis since $e$ is a power of two (apply Eisenstein after translating $x^{e/2}+1$ by one). Each multiplier is plus or minus a basis element. Send every basis element linearly to one, preserving the rational target. Thus recognition is equivalent to subset sum. For $e=2$ each vanishing factor has order one locally, since all $a_j$ are nonzero and the derivative in $b$ is one. Multiplicity therefore counts subsets exactly, using [the parsimonious reduction](../RecognitionAndEquations/Tangent.md). For fixed $d$ the input and all listed pins have polynomial bit cost.

## Cactus variants

The same slice and lower bounds work if one instead observes spans of schemes of length at most $r$ on the Veronese, even taking the closure after observing. No such positive input lifts even in the closed image at length less than $r$.

Indeed a member of such a span can be evaluated as
$$
 (v_1,\ldots,v_d)\longmapsto \lambda(f(v_1)\cdots f(v_d))
$$
where $f$ maps directions linearly into the finite coordinate algebra $B$ of the scheme in a chart, and $\lambda$ is a linear functional there. Choose a hyperplane avoiding its finite support to trivialize the line bundle. The assertion follows by extending a functional from the image of restriction. These spans form a constructible union by the Hilbert scheme of finite subschemes and stratification of restriction by rank, so a sequence suffices. We may first perturb each member by an arbitrarily small invertible change so that its $f(u)$ is a unit. Indeed avoid the finitely many hyperplanes given by evaluation at support points, choosing changes close enough for each individual form that the observed limit is unchanged.

Near the prescribed observations the $u$ slice on the anchor is nonsingular. On $B$ take the symmetric pairing
$$
 (a,b)\longmapsto\lambda(f(u)^{d-2}ab).
$$
Its radical is an ideal. In the quotient the anchor embeds isometrically for the slice pairing and $f(u)$ remains a unit. Multiplications by $f(x)/f(u)$ are commuting self-adjoint extensions of the whitened anchor slices, because the corresponding pairings on the embedded anchor are the cubic contractions. Thus the same commutator rank forces quotient dimension at least $r$, so it equals $r$ and the radical was zero. The extension recovery proof up to convergence of the full multiplication matrices required only commuting symmetric extensions, not diagonalizability. Hence a fixed combination has simple spectrum eventually. The regular algebra then contains an element of minimal polynomial degree $r$ with distinct roots and is necessarily a product of $r$ copies of $\mathbb C$. This puts the sequence back in the sums-of-powers case already proved. Conversely the invertible lifts are in spans of $r$ distinct points.



## Degree of the full Waring locus

In particular $\deg Z_{r,d}=d^{\Theta(r^2)}$. More generally at the direction $u$ above the closure of the Taylor data through order $j$ has degree $j^{\Theta(r^2)}$ for $3\le j\le d$. For the lower bound use the preceding observations with $e$ the largest power of two at most $j-1$. Every reading has at least $d-j$ copies of $u$ and hence factors linearly through these data. Linear projection cannot increase degree, and the degree of any observed irreducible variety bounds its set-theoretic defining degree from above. For the upper bound parametrize on the dense locus by $r$ normalized linear forms with value one at $u$, and $r$ separate scalar weights. This uses at most $r^2$ parameters in degree at most $j+1$. Bézout gives the bound. These are statements about degrees of varieties. The large degrees required of individual separating equations above concern the observed images.
