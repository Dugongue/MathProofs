# Sparse power equations reduce to linear tests and give higher moments

**Status.** This note gives a geometric argument and two applications to integer feasibility and harmonic analysis. It uses [Campana–Păun as proved by Schnell, Theorem 1](https://arxiv.org/pdf/1704.03034), the claimed [OpenAI Vojta Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf), and the family algorithm in *Computing a uniform bound for rational points in a family*. The latter is needed only for the uniform constants. The deductions are informal. The degree threshold below is sufficient, with no optimality or priority claim.

## Results

Let $K$ be a number field of degree at most $d$. Fix $h\ge2$ and $k\ge h^2$. Coefficients are specified elements of $K$.

1. **Nondegenerate representations.** For any $1\le r\le h$, nonzero $a_1,\ldots,a_r,b$ and $x_i\in K^\times$, consider
   $$a_1x_1^k+\cdots+a_rx_r^k=b.$$
   If no nonempty subsum on the left vanishes, there are at most $M(d,h,k)$ ordered solutions, for a computable constant independent of the field and coefficients. They can be listed for a given input.
2. **Exact description including cancellations.** All $K$-solutions of any one such equation, allowing $b=0$ and zero coordinates, form a computable finite union of affine linear spaces. With zero right side one can even allow $h+1$ terms. This is a statement about rational points. The entire hypersurface over the algebraic closure need not be linear.
3. **A decision procedure for sparse rows.** In first-order integer arithmetic with addition, order and constants, allow any number of tests
   $$\sum_{i=1}^r a_i L_i(u)^k=b,$$
   with $K$-valued affine forms in the integer variables. For each row require $k\ge r^2$, or $k\ge(r-1)^2$ when $b=0$, taking $k\ge2$ for simplicity. The exponents can vary between rows. All such tests reduce effectively to Presburger arithmetic, including in the presence of negations, quantifier alternation and unrestricted linear links between rows. The same linear description handles unknowns expanded in an integral basis of a number ring.
4. **A uniform higher-moment estimate.** Put $A=\{x^k:x\in K\}$. For every finitely supported weight $w:A\to\mathbb C$,
   $$\sum_{b\in K}\left|\sum_{u_1+\cdots+u_h=b}w(u_1)\cdots w(u_h)\right|^2\le C(d,h,k)\left(\sum_{u\in A}|w(u)|^2\right)^h.$$
   In the inner sum each $u_i$ lies in $A$. Thus $A$ is a $\Lambda(2h)$ set in the discrete additive group of $K$. For integral frequencies this bounds the $2h$th moment on the unit circle independently of frequency cutoff. For example it gives a sixth-moment bound for ninth powers and an eighth-moment bound for sixteenth powers.
5. **Sumset expansion.** Every finite $U\subset A$ has $|hU|\ge |U|^h/C(d,h,k)$ where $hU$ is its $h$-fold sumset. This includes signed powers and sets containing zero. If $U$ consists of positive rational powers then each sum already has bounded ordered multiplicity by item 1, allowing a direct count.

**Comparison.** [Davidson and Wooley, Theorem 1.2](https://hexagonmath.org/pdf/2612.01182v1#page=1) derive a bound for the critical $2k$th moment on the full box of positive roots up to $P$ under weak Bombieri–Lang. Their exponent is $k+2/D$ for any fixed integer $D\ge2$. The empty-divisor case of the [December Theorem C](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) supplies that arithmetic hypothesis. Item 4 here addresses lower moments $h\le\sqrt{k}$ with arbitrary weights and support. For the analytic precedent on low-dimensional Fermat equations see [Ng and Yeung, introduction](https://arxiv.org/pdf/1612.01290). The proof below treats algebraic subvarieties of all dimensions.

## The geometric lemma

In $\mathbb P^{s-1}$ with $2\le s\le h+1$, fix $a_i\ne0$ and take the locus
$$
\sum_{i=1}^s a_i X_i^k=0,\qquad
\sum_{i\in I} a_iX_i^k\ne0\quad(\varnothing\ne I\subsetneq\{1,\ldots,s\}).
$$
Every positive-dimensional irreducible subvariety of this locus has a smooth projective model of general type.

**Step 1. A connected collection of projections.** Work over the complex numbers. For a subvariety as above take the coordinate sections $X_i$ on its projective closure. All are generically nonzero. Consider minimal linearly dependent subsets of the sections $X_i^k$ over the constant field. Call these subsets circuits. Join indices lying together in a circuit. The resulting graph is connected. Indeed every relation among the sections is a sum of circuit relations supported inside its support. To see this, subtract a scalar multiple of one such relation to cancel a coordinate and induct on the support size. If the graph were disconnected the given relation, restricted to any connected component, would itself be a relation. This would be a forbidden subsum.

For each circuit $I$ take the rational projection $[X_i]_{i\in I}$. On one common smooth projective resolution $Y$ all these projections are morphisms. Denote their pullbacks of $\mathcal O(1)$ by $L_I$ and the generating coordinate sections by $s_i$ for $i\in I$, using the notation within a fixed circuit. The $s_i^k$ have exactly the same constant linear relations on this circuit as the original powers, by comparison on the projection domain. The combined projection is generically injective. On the nonzero-coordinate locus its coordinate ratios recover all ratios $X_i/X_j$ by paths in the connected graph. Consequently any tensor product of strictly positive powers of all the $L_I$ is big, being the pullback of an ample bundle by a generically finite map onto its image.

**Step 2. A determinant of jets.** Fix a circuit of size $q+1$, write $L=L_I$ and omit one section. The $q$ remaining powers are linearly independent. Their jets through order $q-1$ wedge to a nonzero global section of
$$
\bigwedge^q J^{q-1}(L^k),
$$
where $J^j$ denotes the bundle of principal parts of order $j$. Omitting a different section changes this determinant by a nonzero constant by the unique dependence with all coefficients nonzero.

Here is a proof of nonvanishing. In a rational trivialization let $f$ be the row of the $q$ functions. Choose derivations extending partial differentiation in a separating transcendence basis. Over the function field, span the rows of all partials of $f$ through order $j$. If this span stops growing before reaching rank $q$, it is stable under every one of the derivations. Take a reduced row echelon basis. Each derivative of a basis row belongs to the space and vanishes in the pivot columns, so is zero. The basis is therefore constant, as the common constants are the ground field in characteristic zero. A proper constant row space would impose a constant linear dependence on $f$. Thus the rank reaches $q$ by order $q-1$, which proves the assertion at the generic point.

At any prime divisor of $Y$ omit a section $s_i$ not vanishing there. This is possible because the coordinates generate $L$. In a local frame each partial derivative of order at most $q-1$ of $s_j^k$ is divisible by $s_j^{k-q+1}$ by the product rule. The determinant is therefore divisible, along every prime divisor, by
$$
\prod_{i\in I}s_i^{k-q+1}.
$$
The quotient extends everywhere by normality and local freeness. We obtain a nonzero map
$$
L^{(q+1)(k-q+1)}\longrightarrow\bigwedge^q J^{q-1}(L^k).
$$

**Step 3. Passing to ordinary differentials.** The jet filtration has graded terms $L^k\otimes\operatorname{Sym}^j\Omega_Y^1$ for $0\le j\le q-1$. Pass to a graded piece of the induced exterior-power filtration on which the map is nonzero. In characteristic zero, the symmetric and exterior powers involved embed in tensor powers by symmetrization and antisymmetrization. Cancel $L^{kq}$ to obtain a nonzero morphism
$$
L^{k-q^2+1}\longrightarrow(\Omega_Y^1)^{\otimes p_I}
$$
for some $p_I\ge0$. Indeed $(q+1)(k-q+1)-kq=k-q^2+1$. When $q=1$ the projection is constant and the order-zero tensor is harmless. When $q>1$ a nonzero exterior product needs some positive jet order, since the order-zero graded term has rank one.

All exponents $k-q^2+1$ are positive because $q\le h$. Tensor the maps for all circuits. The result is generically nonzero and hence injective on the source line bundle. Its source is big by Step 1. The total tensor order is positive since a positive-dimensional image cannot have all the projections constant. [Schnell, Theorem 1](https://arxiv.org/pdf/1704.03034) applied with empty boundary gives bigness of $K_Y$. This proves the lemma. The same conclusion holds over algebraically closed extensions of number fields by descending the subvariety and resolution to a finitely generated field, embedding it in $\mathbb C$ and using invariance of the dimensions of pluricanonical sections under field extension.

## From geometry to linear arithmetic

For item 1 append the fixed term $-b\cdot1^k$ and use the chart where its coordinate is one. A proper zero subsum containing that last term would give one omitting it by taking the complement. Thus the relevant locus is exactly the one in the lemma. As the nonzero coefficients vary, this gives a quasi-projective family all of whose geometric fibers satisfy the condition for the uniform algorithm. Apply it over $\mathbb Q$ for extensions of degree at most $d$ and take the maximum over the finitely many arities. For individual inputs the enumeration procedure from the same argument applies directly. In brief, on each positive-dimensional irreducible component take a smooth projective model of general type, use effective Vojta to confine points to a computed proper closed set, include the complement of the birational chart and descend in dimension. The lemma guarantees that every residual component in the stated open is again eligible.

For item 2 first omit zero coefficients, leaving the corresponding variables unrestricted. Guess the coordinates equal to zero, constrain those to be zero and remove their terms. Include the fixed term $-b\cdot1^k$ if $b\ne0$. Any zero sum of the remaining terms admits a partition into minimal nonempty zero subsums, obtained by repeatedly extracting one. In each block divide by the $k$th power of a chosen nonzero coordinate, taking the constant coordinate when available. The remaining at most $h$ ratios satisfy item 1. For a block with only one ratio the resulting univariate equation is elementary. Empty lists and impossible singleton blocks can be handled directly.

List the possible ratios independently in each block. A fixed list gives linear equations $x_i=\beta_i x_j$ or $x_i=\beta_i$ if the reference is the constant. Homogeneous blocks may be allowed to have scale zero as well. This adds only genuine solutions because their whole subsum still vanishes. Taking all choices gives precisely a finite union of affine spaces. Substitution of the forms $L_i$ and expansion in a $\mathbb Q$-basis of $K$, followed by clearing denominators, turns each constraint into a finite disjunction of conjunctions of integral linear equations. This proves item 3, including arbitrary Boolean combinations and quantifiers by Presburger decidability. It matters that a single row uses a common exponent.

## Weighted sums with cancellation

Replace $w$ by $|w|$ for an upper bound and first omit frequency zero. A minimal zero block of length $j\ge2$ in values $u_i\in A\setminus\{0\}$ has at most $M$ possible lists of ratios $u_i/u_j$ by item 1 applied to their $k$th roots with target $-1$. Enlarge $M$ to at least one. For any fixed ratio list $\beta_1,\ldots,\beta_j$ with $\beta_j=1$, extend $w$ by zero to $K$. Hölder gives
$$
\sum_{t\in K^\times}\prod_{i=1}^j |w(\beta_i t)|
\le \|w\|_j^j\le\|w\|_2^j.
$$
Thus summing a minimal zero block costs at most $M\|w\|_2^j$.

Every ordered tuple can be split into disjoint minimal zero blocks and a remainder with no nonempty zero subsum. Use all such partitions as an upper bound, choosing the positions of the remainder as part of the partition. If it has length $r>0$, then for each nonzero target there are at most $M$ ordered value tuples by item 1 and none for target zero. By Cauchy–Schwarz at each target, its weighted sum as a function of the target has $\ell^2$ norm at most $\sqrt M\|w\|_2^r$. For empty remainder use a unit mass at zero. Multiply by the zero-block bounds and sum over the finitely many partitions using the triangle inequality in $\ell^2$. Zero frequencies can be reinserted by first choosing their positions, each such position costing at most $\|w\|_2$. Squaring the resulting bound proves item 4 with a computable constant. Applying Cauchy–Schwarz to the convolution of $h$ copies of the indicator of $U$ proves item 5. $\square$
