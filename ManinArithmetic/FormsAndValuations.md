# Four ways to recover arithmetic in Manin systems

The [prime logarithm results](../PrimeLogarithmsAndArithmetic/AllPrimes.md) distinguished addition of independent generators from multiplication of their multiplicities. Here this distinction gives algorithms for the contents of vectors, a complexity classification for tropical constraints, and a threshold for operations on prime multiplicities. A fourth result recovers a bilinear map from sparse inexact data. All proofs are written arguments.

## 1. Symmetric rank two, including non-unimodular forms

**Theorem.** For each fixed symmetric integral matrix $G$ of rank at most two, it is decidable whether a partial table
$$x_i^{\mathsf T}Gx_j=c_{ij}$$
is realized by a single family of integral vectors. Diagonal entries may be specified or omitted. Any subset of vectors may be fixed in advance. The result also holds for alternating forms of rank at most two.

This resolves the symmetric case singled out in [the rank law, Section 3](../RankLawForIntegralBilinearForms/Proof.md). The key is to restrict **all variable changes of basis** to a common subgroup on which the twist is an automorphism. It is unnecessary to adjoin a non-unimodular matrix to the entire modular group.

Quotient by the integral radical, a saturated kernel. For symmetric or alternating forms this is a common radical. Solutions lift independently, including the specified representatives at fixed vertices. Rank zero is immediate. In rank one the equations are $d x_i x_j=c_{ij}$ on integers. Each nonzero right side leaves finitely many divisor choices for both endpoints. Other unfixed variables can be zero. In rank two work in an integral basis of the quotient.

Put
$$J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad M=J^{-1}G,\qquad \Gamma=\mathrm{SL}_2(\mathbb Z).$$
The pairing is $\det(x,My)$. Symmetry gives $\operatorname{tr}M=0$, hence $M^2=-\det(M)I$. In the alternating case $M$ is scalar. In either case conjugation $\phi$ by $M$ is an involution on the rational special linear group, allowing the identity. Thus
$$H=\Gamma\cap\phi(\Gamma),\qquad \phi(H)=H.$$
This is a finite-index subgroup of $\Gamma$. Indeed if $N=|\det M|$, conjugating a matrix congruent to the identity modulo $N$ by $M$ gives an integral matrix by the adjugate formula. So the principal congruence subgroup of level $N$ lies in $H$. Membership, a finite coset list and word rewriting are effective by reduction modulo $N$ and Schreier rewriting. The fixed group
$$K=H\rtimes_\phi C_2$$
is finitely generated and virtually free, since $\Gamma$ is virtually free and $H$ has finite index in $K$. Denote the involuting element by $s$.

Guess the zero vectors compatibly with fixed vectors. Check and remove incident entries. Write each remaining vector as $g_i u_i$ with $g_i>0$ its content and $u_i$ primitive. A nonzero prescribed entry forces each endpoint content to divide its absolute value, including on loops. Guess these finitely many contents and check divisibility by $g_i g_j$. For fixed vectors use their actual contents. Other free contents may be 1. This gives targets $d_{ij}=c_{ij}/(g_i g_j)$, zero when $c_{ij}=0$.

Complete each primitive vector to the first column of an element of $\Gamma$. Guess a representative $A_i$ in $\Gamma=\bigcup H A$ and write $u_i=h_i A_i e_1$, $h_i\in H$. At a fixed vector use a single predetermined completion and fix both factors. The constraint becomes
$$\det(A_i e_1,h_i^{-1}s h_j s^{-1}M A_j e_1)=d_{ij},$$
where only the middle group element acts, through $H$ in its usual integral representation. In particular this equation is meaningful even though $M$ itself need not belong to $K$.

For any fixed nonzero integral $a,b$ and integer $d$, the set
$$\{h\in H\mid \det(a,hb)=d\}$$
is effectively rational in $K$, meaning the image of a regular word language. Divide out the two contents, rejecting failed divisibility, and use completions $P,Q\in\Gamma$ of the primitive parts. The test fixes the lower-left entry of $P^{-1}hQ$ to an integer $k$. In $\Gamma$ this is a finite union of double cosets of the cyclic upper unitriangular subgroup. For $k\ne0$, its left and right actions reduce the top-left and bottom-right entries modulo $|k|$ independently. The remaining entry is forced by determinant one. For zero there are just the two upper triangular signs. Translate the resulting regular language back by $P,Q^{-1}$, keep only words ending in the identity coset of $H$ and rewrite them in generators of $H$ along the finite coset automaton. This produces the required rational constraint.

Apply [Diekert–Elder, Theorem 14.2](https://arxiv.org/pdf/1701.03297) to the resulting equations with rational constraints in the fixed virtually free group $K$, introducing edge variables for the middle elements and requiring the vertex variables to belong to $H$. Every group solution reconstructs the indicated vectors, and every table solution has such completions. Repeated vertices, including a loop, use the same group variable.

For two separate families and an arbitrary fixed rank-two form one can instead use Smith bases independently and write the pairing as $\det(x,My)$ in rank two. Use a variable $h_i\in\Gamma$ on the left. On the right decompose a completion as $h_j A_j$ with $h_j$ in the finite-index subgroup $\Gamma\cap M^{-1}\Gamma M$. The group variable on that side can be $M h_j M^{-1}$, ranging over the finite-index subgroup $\Gamma\cap M\Gamma M^{-1}$. Its rational constraint and all determinant tests now live in $\Gamma$. This explicitly permits constant vectors in the two-sorted rank-two case of the [single-form question](../GateConjectureForSingleBilinearForms/README.md). It makes no assertion about identifying the two families for an arbitrary nonsymmetric matrix.

### Connecting the scalar and vector parts

One can additionally require any existential formula involving the **positive contents of specified nonzero quotient vectors**, with multiplication, order, primality and positive integer constants. Allow also auxiliary positive integers. For the two-family claim take contents in the original quotient bases before the determinant transformation. This follows by leaving the otherwise free positive contents as variables. The normalized right side on a zero edge is still zero. At every nonzero edge the original finite divisor guess still works. Thus each branch splits into a group problem and an existential problem on positive integers, with previously guessed contents fixed. The latter is decidable by taking logarithms and using [the affine decision procedure, Section 2](../PrimeLogarithmsAndArithmetic/AllPrimes.md), restricting variables to logs of positive integers.

In contrast, for a nonzero quotient, adding the sparse successor predicate of [Section 4 of the first note](../PrimeLogarithmsAndArithmetic/PrimeWindows.md) on contents already gives undecidability with no prescribed pairings. Every positive content occurs on a multiple of a primitive vector in a nonzero quotient. That predicate and multiplication recover addition. This separates the effect of the scalar language from the determinant constraints.

## 2. Exact complexity of the tropical feasibility test

Fix an integral bilinear map $B$ with output matrices $B_q$ and a prime $p$. Write $[ij]=B(U_i,V_j)$, with disjoint left and right families. Take systems $\sum a_{ij}[ij]=c$. In each scalar equation move the right side to the left and combine like monomials. A shadow solution assigns a nonnegative integer or infinity to every scalar unknown. Add coefficient and input valuations in each term. Require the minimum to occur at least twice or be infinite. This is the test in [Tropical shadows of Manin systems, Question 2](../TropicalShadowsOfManinSystems/README.md).

**Dichotomy.** If every nonzero $B_q$ has at least two entries attaining its minimum $p$-valuation, the test is in P. Otherwise it is NP-complete. The hard instances distinguish genuine integral solvability from failure even of the single shadow.

Indeed, on the first side reject if a finite constant valuation is strictly below every left coefficient valuation, treating the empty minimum as infinity. It cannot be repaired by increasing input valuations. Otherwise assign zero to every variable. Each nonzero left block has an internal tie and different pairs use distinct monomials, so this works.

On the other side fix a unique minimizing entry $(a,b)$ in output $q$, write its valuation as $\beta$ and put $\delta=B(e_a,f_b)$. Any unscaled block has a term at level $\beta$ in that coordinate exactly when the distinguished left and right input valuations are both zero, and then has exactly one such term. The equation $[00]=\delta$ forces both anchor valuations to be zero. Call a distinguished variable true when its valuation is zero. For every nonanchor index impose
$$[ii]=p\delta,\qquad [i0]+[0i]=(p+1)\delta.$$
The first excludes two true values and the second excludes two false ones. Thus opposite sides of the same index represent complementary literals. The equation $[i0]-[0j]=0$ forces equality of a left and a right truth value. These tests allow copies of either polarity on either side.

For an AND gate with a left input $i$, right input $j$ and fresh left output $k$, all nonanchor, impose
$$(p-1)[k0]+[ij]-p[i0]-p[0j]=-p\delta.$$
Only the first two blocks can reach $\beta$, so they must agree on whether they do. Require the final output by $[k0]=\delta$. This maps circuit satisfiability to the test.

For the reverse implication from a satisfying assignment to actual integers, take the distinguished basis vector on each side times 1 for true and $p$ for false. Every equation holds in every output coordinate. For AND the truth table is $(p-1)z=px+py-xy-p$ on $\{1,p\}$. Exact solutions always give shadow solutions by valuation. NP membership follows by guessing infinite coordinates and tied minima and using [integer linear feasibility in NP](https://lara.epfl.ch/w/_media/papadimitriou81complexityintegerprogramming.pdf). This completes the proof.

**All primes with one common tuple.** The same dichotomy holds for testing all prime shadows simultaneously by valuations of one integer tuple. The easy condition must hold at every prime. If it fails at any prime, use that prime in the reduction. On the easy side use the all-ones tuple after the forced rejections. The easy condition on a matrix says exactly that deleting any one entry leaves its gcd unchanged, with zero gcd for an empty list. The easy rejection test on an equation is divisibility of the constant by the gcd of its left coefficients, using $0\mid c$ iff $c=0$.

For general NP membership guess the zero coordinates once. Factor the nonzero coefficients, including constants, with certificates checked by multiplication and primality testing. For each listed prime use the preceding integer linear test with finite valuations on every other coordinate. For all unlisted primes test the default of zero on those coordinates. This is necessary since any integer tuple has that default outside a finite set and all unlisted primes have identical coefficient valuations. Conversely multiply the listed prime powers coordinatewise and set the guessed zeros to zero. This constructs one tuple realizing every test. Its expanded integers need not have polynomial bit length. The claim concerns tropical conditions, not exact equality over the integers.

## 3. A threshold for arithmetic on prime multiplicities

Use the positive integers with $1,\times,<,\mathrm{Prime},\gcd,\mathrm{lcm}$ and ordinary maximum. For a fixed finite list of integral polynomials $F$ mapping nonnegative inputs to nonnegative outputs with $F(0)=0$, allow the operations
$$v_p(\widehat F(x_1,\ldots,x_r))=F(v_p(x_1),\ldots,v_p(x_r))$$
at every prime. Each result is a positive integer by finite support. Use flattened equations with explicit input variables. A cap $M$ given in binary requires every prime valuation of every input to a nonlinear operation to be at most $M$.

* With only linear operations, or with all nonlinear inputs capped, existential feasibility is NP-complete. Here 1 is the only named integer.
* Allowing repeated uses of one uncapped nonlinear operation makes even primitive positive feasibility computably enumerable complete.

For the first assertion, split Boolean combinations, comparison signs and ordinary maxima into branches of equalities and strict comparisons. Replace nonprimality by 1 or a nontrivial factorization. In a genuine solution consider its nonzero prime columns of valuations. In each column fix the local branches of all minima and maxima from gcd and lcm, and the capped inputs and resulting nonlinear outputs. The remaining local conditions are $Av=b$ in nonnegative integers with slack coordinates for weak inequalities. All entries have polynomial bit length since the polynomials are fixed.

Decompose $(v,1)$ into indecomposable integer points of $Av=tb$, $v,t\ge0$. Exactly one piece has $t=1$. In every other piece all frozen inputs and outputs become zero, valid because $F(0)=0$. Each piece therefore satisfies the original local conditions, including its caps. Each has polynomial bit length by the extreme-ray argument of [All primes, Section 1](../PrimeLogarithmsAndArithmetic/AllPrimes.md). The zero column always works at unused primes.

Keep pieces witnessing the required unit sums on prime rows, assigning them their original logarithmic weights. The remaining weighted sum in the original variables can be expressed with at most the number of variables many remaining pieces by conic Carathéodory. To see this, use a linear dependence to decrease nonnegative coefficients until one vanishes, repeating until independent. Guess these polynomially many small columns, check their local constraints and unit sums and use rational linear programming for positive weights satisfying the strict global log comparisons. Conversely dilate the weights together and approximate each by the log of a distinct prime with bounded error, by repeated use of Bertrand's postulate. Strict comparisons survive and local equations hold exactly. This proves the upper bound. For hardness choose primes $p<q$, represent opposite literals by prime pairs $xy=pq$ and require each clause product to exceed $p^3$.

For the second assertion choose positive integers $a_i$ so $f(T)=F(a_1T,\ldots,a_rT)$ has degree $d\ge2$. The leading homogeneous part cannot vanish on the entire positive grid. Its lift uses inputs $x^{a_i}$. Existentially choose a prime $p$ as the code of 1, using the monoid identity as the code of zero. With $\Delta f(T)=f(T+1)-f(T)$ put $g=\Delta^{d-2}f$. Then
$$g(u+v)-g(u)-g(v)+g(0)=d!\operatorname{lc}(f)\,w\quad\Longleftrightarrow\quad uv=w.$$
Evaluate each shift by multiplying its code by a fixed power of $p$. Expand the differences and move negative coefficients to the other side of the multiplicative equation. At $p$ every solution projects to the intended arithmetic circuit. Conversely use codes $p^u$ throughout, so at all other primes the valuations vanish, including at shifted inputs. Addition of exponents is multiplication of codes. [DPRM](https://www.scholarpedia.org/article/Matiyasevich_theorem) gives hardness and enumeration gives the upper bound. In particular a single nonzero nonnegative bilinear output acting on multiplicities suffices. This operation differs from the original bilinear map acting on integers.

## 4. A bilinear map from sparse biased readings

Let $B\colon \mathbb Z^m\times\mathbb Z^n\to\mathbb Z^r$ be bilinear, with all three additions available. Interpret $R(u,v,z)$ as an observed output, allowing missing and multiple readings. Suppose for every observed rectangle with sides $s,t$, including degenerate rectangles, and every independent choice of readings even at repeated corners,
$$\|z_{11}-z_{10}-z_{01}+z_{00}-B(s,t)\|_\infty\le K$$
for an integer $K\ge0$. Arbitrary additive row and column biases cancel, and any uniformly bounded residual errors satisfy such a bound after enlarging $K$.

Choose a positive integer $q$ with $q^2>K$, let $N=(K+1)^r$ and $L=\operatorname{lcm}(1,\ldots,N)$. Suppose for each $x,y$ some translate of
$$\{0,qx,\ldots,Nqx\}\times\{0,qy\}$$
is observed. Then the exact graph $z=B(x,y)$ is primitive positive definable without parameters, uniformly for that error bound and output dimension.

Ask for $L$ observed rectangles of sides $qx,qy$, repetitions allowed, whose mixed differences sum to $Lq^2z$. These are existential conjunctions using addition. The total error bound is $LK<Lq^2$, so integrality forces the claimed value.

Conversely choose readings on the translated strip with $u_i=a+iqx$ and second coordinates $b,b+qy$. The vectors
$$z(u_i,b+qy)-z(u_i,b)-B(u_i,qy)$$
have pairwise sup-distance at most $K$ by taking every pair of rows. There are at most $N$ possible vectors in this list. Two of the $N+1$ coincide. The $h$ intervening consecutive mixed differences telescope to $hq^2 B(x,y)$, with $1\le h\le N$. Repeat this block $L/h$ times. Degenerate strips use the same reading at a repeated point.

For positive input dimensions the observed domain may be computable with counting function eventually below any prescribed computable nondecreasing unbounded function of the sup-radius. Enumerate the pairs $x,y$ and place successive finite strips outside all previous shells, starting beyond a radius where the function covers the cumulative number of points through this stage. Translations can be chosen effectively along a single coordinate. Strictly increasing shells decide membership. For example exact bilinear values plus computable row and column biases on this domain meet the hypothesis.

For nonzero $B$, with output basis constants this transfers [the integral Manin reduction](../BilinearDiophantineUndecidability/PROOF.md) to observations. Introduce one exact graph variable for each pairing, substitute the rectangle formula and express the required integer combinations using output addition. The reduction therefore gives undecidability using the same arithmetic input as the original proof, [Koymans–Pagano](https://arxiv.org/abs/2412.01768). The reconstruction lemma itself uses only integer arithmetic. It requires no individually correct reading.
