# Every projective modification as a limit of shortest tensor schemes

Over the complex numbers, even quartics suffice. The generic shortest embedded scheme is unique. Its Hilbert graph closure can be any integral projective birational model of affine parameter space. Taking arbitrarily high grouped powers preserves this model while recovering every ordinary power of its defining ideal from secant equations.

The inputs are [the section construction, Theorems 1–3](../CubicSectionsAndQuadraticFlows/Sections.md) and the grouped-power recovery idea of [Powers](../SparseBorderWaring/Powers.md). For related computational and geometric comparisons see Ganz, [Finite tests for computational universality, NP-hard border rank on smooth cubics and a universal five-manifold](https://hexagonmath.org/2612.05202v1). The new issue here is controlling all mixed-product equations and the scheme of limits across rank drops. We use the usual Rees definition of [blowing up](https://stacks.math.columbia.edu/tag/01OF).

## 1. The family

Work over $X=\mathbb A^q$ with coordinate ring $B$. Fix $d\ge4$. Give each of finitely many factors $i$ a list of nonzero ideals $J_{ia}\subset B$, allowing repetitions. Use one generating row per list entry. The block diagonal matrix of these rows has an injective affine pencil linearization $L_i$, equivalent by invertible polynomial operations to the row blocks plus $c_i$ unit pivots, as in the section construction. Use its symmetric dilation $Q_i$ with off-diagonal blocks $L_i,L_i^t$ and diagonal blocks zero.

Recall the precise form $F_i$. Suppress $i$, let $m$ be the size of $Q$, and put $n=m+2$. The core uses letters $z,c,x_1,\ldots,x_m$. Its only tensor entries up to permutation are
$$
 T_{z^{d-1}c}=1,\qquad T_{z^{d-2}x_jx_k}=Q_{jk}.
$$
Add the powers of the $3n$ basis elements $y_j,w_j,e_j+y_j+w_j$ with fixed nonzero weights, where the $e_j$ are $z,z+c,z+x_k$ and the extra letters are fresh. Write $R_i=3n+2+2c_i$. For every split with at least two slots per side the flattening is polynomially equivalent to a rectangular block diagonal matrix with $R_i$ unit pivots and one copy of each generating row and its transpose, padded by zeros. This follows by splitting off the added points, then using the core pair matrix with blocks $\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right),Q$. Each form is concise and gives an affine embedding.

Use any nonempty word of factors, with repetitions treated as separate positions $i$, and write $H=\boxtimes_i F_i$ for their tensor product grouping corresponding slots. Form a multiset $\mathcal D$ of ideals by choosing in **each** position one of $R_i$ unit tokens or one of two tokens for each $J_{ia}$. Multiply the chosen ideals. Keep one occurrence for every tuple of tokens. For $s\ge1$ put
$$
 D_s=\sum_{\substack{E\subseteq\mathcal D\\ |E|=s}}\prod_{I\in E} I,
$$
choosing distinct occurrences. An empty sum is zero.

## 2. All equations on mixed products

**Theorem 1.** The pullback under $H$ of the reduced secant cone ideal at threshold $s-1$ is $D_s$, in both the symmetric and ordinary models. Every flattening above gives this same ideal by size-$s$ minors. Both border ranks equal the number of tokens in $\mathcal D$ whose ideals are units locally at the point.

**Proof.** The product flattening is equivalent to a direct sum indexed by the token tuples. Each block is an outer product of a column and row with entry ideal the corresponding product ideal. It contributes at most one entry to a nonzero minor, and all such products occur. Thus the minors give $D_s$. The rank assertion follows since the individual symmetric border ranks equal their flattening ranks by the section construction, and grouped products multiply the upper bounds. The minors belong to the ordinary secant ideal, which restricts into the symmetric one. It remains to bound the latter from above on pullback.

Temporarily undo the linearizations in the following sense. Keep their invertible left and right multipliers depending on the original parameters, but insert independent rows in place of the generating lists. Write each independent row as $h_{ia}v_{ia}$ with $h_{ia}$ scalar and $v_{ia}$ a fresh vector. At fixed parameters and fixed vectors each $Q_i$ is a sum of $2c_i$ symmetric rank-one terms and two symmetric rank-one terms per row scaled by $h_{ia}$. Indeed the dilation of a single outer product is a difference of two squares after scaling, and the multipliers act by congruence. Zero terms are allowed.

For a square $uu^t$ with coefficient $h$ use the power
$$
 h\epsilon^{-2}(z+\epsilon u)^d
$$
where $u$ uses the $x$ letters. Subtract its constant and linear Taylor terms in the numerator with the same weight. The remainder tends to precisely the required core contribution in tensor-entry conventions. All corrections together with the original $z^{d-1}c$ term lie in $z^{d-1}V$, of symmetric border rank at most two by a difference quotient. Thus for fixed $\epsilon\ne0$ the approximant is a sum of $R_i$ units of border-rank budget, allowed arbitrary polynomial dependence on the scalars, and two powers per row each carrying a factor $h_{ia}$. More precisely the tangent correction uses a single block of budget two.

Split each tangent correction into the limit of two powers with a second parameter, using the difference quotient for each fixed $\epsilon$. Expand the grouped product into pure powers. Each carries the product of the scalars for its row choices, giving exactly the token list. For an equation of the symmetric secant at threshold $s-1$, first weight these powers by independent indeterminates. Every monomial surviving in the equation uses a support of at least $s$ indeterminates, since setting all other indeterminates to zero on a smaller support gives identically zero. After restoring the token scalars, each such monomial is divisible by the scalar product of $s$ distinct tokens. Coefficients may depend polynomially on the $h$ throughout. Membership in this monomial ideal survives both limits coefficientwise, first in the second parameter, then in $\epsilon$, as the tensor entries after cancellation have finite limits.

Since this holds for every choice of vectors and original parameters, each monomial in the independent row entries has multidegree divisible in the scalar sense just proved. Substitution of the generating rows puts it in $D_s$. This proves the reverse inclusion. $\square$

**Theorem 2.** For any ideal $0\ne J\subset B$, a single fixed affine family $F$ realizes all powers $J^e$, $e\ge 0$, by grouped powers with no increase in the number of slots. More precisely, for $t$ copies with one row and baseline $R$, sort the integers $j=0,\ldots,t$ with multiplicities
$$
 b_j=\binom tj R^{t-j}2^j .
$$
For $1\le s\le(R+2)^t$ the two secant pullbacks are $J$ raised to the sum of the first $s$ integers of this sorted list. In particular the threshold $R^t+e-1$ gives $J^e$ whenever $0\le e\le 2tR^{t-1}$.

**Proof.** Tokens using $j$ rows have ideal $J^j$ and the stated multiplicity. The sum of nested powers equals the largest ideal, obtained by minimizing the exponent. The first positive layer consists entirely of ones. $\square$

**Theorem 3.** Let $I_1,\ldots,I_k$ be arbitrary nonzero ideals. There are fixed families for which, on a word of $t$ copies of each family, the same two secant ideals realize $(I_1+\cdots+I_k)^e$ for all $e$ from zero through
$$
 \min_i 2t(\prod_j R_j)^t/R_i
$$
at threshold $(\prod_j R_j)^t+e-1$. The formula remains valid after arbitrary base change, including nonreduced parameter schemes, for the extended ideals.

**Proof.** Use one row in family $i$ for $I_i$. Outside the all-baseline tokens every ideal is contained in the sum. There are $2t(\prod_j R_j)^t/R_i$ singleton choices of type $i$, so every product of $e$ generators of the indicated ideals is obtained using all baseline tokens and $e$ singleton choices. Extension of ideals preserves the equalities. $\square$

## 3. Limits of embedded schemes

Use the Hilbert scheme of points in projective space for symmetric span and in the product of $d$ projective spaces for ordinary span. Take graph closures over $X$ with their scheme structure. A limit of generic shortest schemes has the generic length, which may exceed the minimum at a special parameter.

**Theorem 4.** At every parameter $H$ has a unique shortest finite spanning scheme in either model. In independent slots it lies on the small diagonal. In the grouped projective space it is the Segre embedding of the product of the individual shortest schemes. Its length is the common border rank. In particular actual rank strictly exceeds border rank for all these grouped products.

**Proof.** For each factor the section construction gives the $3n$ added points and the local algebra at $z$ with unit, vector quotient by $\ker Q$, and socle generator represented by $c$. Vector products are prescribed by $Q$ times the socle generator. The scheme is cut out by quadrics, and quadrics restrict onto its coordinate space of sections. Their product embeds by Segre, spans the tensor by multiplying the functionals, and has the required length.

Quadrics still cut out this product. First impose Segre minors. On the Segre variety every individual vanishing quadric times arbitrary quadrics in the other factors lifts to a grouped quadric, by pairing the two letters in each factor. On charts one can take all the other quadrics to be units after trivialization. This proves scheme-theoretic cutting out. The same lifting proves surjectivity of restriction by grouped quadrics.

For any shortest scheme, the two-slot versus remaining-slot pairing has rank equal to its length. Indeed it factors through the scheme and the product scheme already realizes this lower bound. The two restriction maps are onto and the induced pairing perfect. Thus the two-slot kernel is exactly the space of vanishing bilinear forms. For each pair it contains the antisymmetries, forcing the small diagonal. Its remaining quadrics cut out the product just described, so equal lengths force equality. The product contains a nonreduced component since each local algebra has a socle generator distinct from the unit. A rank decomposition at the lower bound would give a reduced spanning scheme, which is impossible. $\square$

**Theorem 5.** Put $J_*=\prod_{i,a}J_{ia}$ with repetitions according to the word. The graph closure of the generic shortest scheme in either model is canonically $\operatorname{Bl}_{J_*}X$ over $X$. The same holds for the graph of the generic image of any flattening with at least two slots on each side.

**Proof.** Let $U$ be the dense open where every generating row is nonzero. The graph of the list of their projective directions closes to $Y=\operatorname{Bl}_{J_*}X$. Indeed after Segre embedding these are all products of generating entries. The projective equations of the closure are exactly the homogeneous relations in the Rees algebra by density and integrality. In particular the list of directions is available everywhere on $Y$.

For a single factor on $Y$ use the original polynomial equivalences. For each row replace its kernel by the hyperplane given by its recorded direction, including when the row vanishes. In the symmetric dilation the opposite single coordinate is retained in the quotient, and both coordinates of each unit pivot are retained. Discard any zero padding. Transport these subbundles by the invertible basis changes. The resulting fixed-rank quotient of the vector space carries the induced pairing since the discarded subbundle is killed by $Q$, although that pairing may now degenerate. Use the same algebra as in Theorem 4, keeping the socle letter $c$ even at degeneracy. This is a finite locally free algebra by construction, with triple products of radical vectors zero. It embeds in the $z=1$ chart since the vector letters and $c$ generate it, and its support stays disjoint from the added points. Adjoining those points and taking the grouped product yields a flat embedded family on $Y$, extending the generic shortest scheme. Its image is the Hilbert graph closure by properness, density and reducedness. In independent slots use the small diagonal.

Here are details ensuring an isomorphism rather than just a surjection. Degree-two evaluation on the extended individual schemes is still onto. On the core use $z^2,zx_j,zc$ as dual slot labels, and on each group the three extra quadrics $y_j^2,w_j^2,y_jw_j$ interpolate the three added points and vanish on the core. Higher degrees follow by multiplication by a linear form nonzero at all support points. On the product use paired letters as above, in any degree at least two. Hence on the Hilbert graph closure the evaluation map gives a regular Grassmannian map to the dual evaluation image, by constant rank. Over $U$ this image is the flattening image by saturation of the length bound. This constructs a morphism to the flattening graph closure, and on $Y$ it is exactly the evaluation image by density.

Conversely the Plücker coordinates of that flattening image are recovered from maximal nonzero minors of the generic flattening, together with those of the opposite image. More directly, **one side alone** recovers all directions. Its subspace on $Y$ is the tensor product of the individual dual evaluation images, embedded by regrouping. Contraction against all other factors recovers each individual subspace regularly, since these contractions have constant rank on the image. For degree $b\ge2$ its intersection with the pure core tensor space consists exactly of the local dual evaluation image. Indeed the added $b$-th powers are independent modulo the core by mixed and pure extra coordinates. Projecting this intersection to entries with $b-1$ letters $z$ and one vector letter gives precisely the annihilator of the discarded subbundle. In the chart $z=1$ this just reads the vector values of a functional. Undo the basis changes and project to the coordinate block of each row to obtain its recorded line. These intersections and images have constant dimensions on the graph since $Y$ maps onto it. They are regular by local pivot charts on reduced schemes. Thus the flattening graph maps back to $Y$. All composites in the resulting cycle of morphisms are identities by equality on the dense open and separatedness. $\square$

**Theorem 6.** Every integral projective birational morphism $Z\to\mathbb A^q$ is the Hilbert graph closure in Theorem 5 for one affine family of concise quartics. The same model works for every positive grouped power simultaneously, in both kinds of span and for both sides of the middle flattening. The rank has only two possible values before powering, differing by two.

**Proof.** Choose a closed immersion over the base into $X\times\mathbb P^N$. The generic point defines projective coordinates in the fraction field. Clear denominators to get a single nonzero polynomial row. Its graph closure is $Z$ by integrality and birationality. Take this row in the construction. The two possible ranks are $R,R+2$ by Theorem 1. Every repeated direction is determined by the first, so the graph of any number of repetitions has the same closure. Apply Theorem 5. $\square$

In particular the universal feature is in the graph of limiting schemes, even though the shortest scheme at each particular parameter is unique. No assertion is needed that a limiting scheme at a rank drop is itself shortest.
