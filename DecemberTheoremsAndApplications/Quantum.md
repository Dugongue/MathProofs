# Exact quantum thresholds and attainable optima

**Status.** This is an informal application of the [fixed torus calculation](Exponents.md) from [OpenAI, effective Zilber–Pink, Theorem 1.2 and §6.3](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf). For transcendental data it also uses the rational function descent in *Exact model checking with variable switching times* and [OpenAI, Schanuel, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/paper.pdf). The inputs are taken as given. Fix the indicated torus dimension bound and its supplementary data.

For unrestricted words in a finite alphabet of unitary matrices [Blondel, Jeandel, Koiran and Portier, Table 1 and Theorem 2.1](https://arxiv.org/pdf/quant-ph/0304082) distinguish decidable strict thresholds from undecidable exact acceptance at probability one. For language restrictions and effective matrix closures see also [Benso, D’Alessandro and Papi](https://arxiv.org/pdf/2406.13797). We restrict the allowed products and handle exact conditions before computing a closure. This order matters even for one two-dimensional gate.

## A decision and optimization theorem

Use $K=\overline{\mathbb Q}$ or the field of rational functions with algebraic coefficients evaluated at a finite algebraically independent list of computable real numbers, for example $\pi,e,e^e,\log 2$. The latter example follows by applying Schanuel first to $i\pi,1,\log 2$ and then appending $e$, as in the switching argument. Write $K_0=K\cap\mathbb R$. The field $K$ is closed under conjugation. It has effective equality by polynomial arithmetic, and nonzero elements of $K_0$ have decidable sign by approximation after testing for zero.

For $u$ in a supplied Presburger subset $S\subseteq\mathbb N^d$, let
$$
 x_j(u)=\prod_{i=1}^k\alpha_i^{L_{ij}(u)},\qquad |\alpha_i|=1,\quad \alpha_i\in K,\quad 1\le j\le m,
$$
where $L_{ij}$ are integral affine. Fix a bound on $m+k$. Let $F$ be a real vector of polynomials over $K_0$ in real and imaginary parts of $x$. Fix any semialgebraic test $C$ over $K_0$ on these same coordinates.

**Theorem.** One can decide whether $C(x(u))$ holds anywhere on $S$, everywhere on $S$, or at infinitely many distinct parameter vectors. One can compute a semialgebraic description of the Euclidean closure
$$
 \overline{\{F(x(u)):u\in S,\ C(x(u))\}}.
$$
One can decide whether the actual output set is finite and, when it is, recover it exactly. For scalar output on a nonempty feasible set one can compute the supremum and infimum and decide separately whether each is attained. Feasible parameters and actual optimizers, when they exist, can be found.

**Proof.** Eliminate any real quantifiers by real closed field elimination and split into a finite union of sign conditions, each a conjunction of equalities and strict inequalities. On the unit circle $\bar x_j=x_j^{-1}$, so polynomial equalities on real and imaginary parts are Laurent polynomial equalities over $K$. Solve these exactly in $S$ by the indicated torus calculation and, when necessary, rational function descent. This yields an effective finite union of linear sets
$$
 u=a+\sum_{i=1}^{r} n_i b_i,\qquad n_i\in\mathbb N,
$$
with $a,b_i$ nonnegative integral vectors. Omit zero periods. In each such component $x(u)=x(a)\prod_i g_i^{n_i}$ for computable $g_i\in (S^1)^m$ over $K$. The remaining tests cut out an open set $O$ in the torus.

Define a lattice
$$
 \Lambda=\{v\in\mathbb Z^m:g_i^v=1\text{ for every }i\}.
$$
It is computable. For algebraic entries use the multiplicative relations in the torus calculation. For rational functions consider one variable at a time. In a monic coprime polynomial factorization of all entries, a product equal to one must have exponent zero on each nonconstant factor, giving integer linear equations. It must also have product of scalar parts one. This last requirement descends by one variable. The two requirements together suffice. Compute the common kernel over all $i$ by integer linear algebra.

The closure of this component in the phase coordinates is
$$
 H=x(a)\{z\in(S^1)^m:z^v=1\text{ for every }v\in\Lambda\}.
$$
Here it suffices to use a lattice basis. To verify density, discard the translation for the moment. Powers with nonnegative exponents have subgroup closure $G$ because each generator has arbitrarily large positive powers arbitrarily close to one, by compactness and taking differences of powers. Thus inverses belong to the closure. If $z$ satisfies the character equations but is outside $G$, the compact cosets $G$ and $zG$ are disjoint. Choose a continuous function equal to zero on one and one on the other, for instance using their distance functions. Uniformly approximate it within $1/4$ by a trigonometric polynomial by Stone–Weierstrass. Average this polynomial on $\prod_i g_i^{n_i}$ and on $z\prod_i g_i^{n_i}$ over $0\le n_i<N$. Every character outside $\Lambda$ has average tending to zero by a geometric sum in one coordinate. Every character in $\Lambda$ has identical averages in the two samples. This contradicts the separation. For an empty period list the formula simply gives the single point $x(a)$.

Tests for this component now reduce to the following operations.

1. **Feasibility.** Check $H\cap O\ne\varnothing$ by real quantifier elimination. Relative openness ensures the dense set meets every such nonempty intersection. For universality test feasibility of the complement, starting again before the sign split. Actual witnesses can be obtained by enumeration.
2. **Infinitely many parameters.** A feasible component with a nonzero period gives infinitely many solutions. Starting at a witness, increase that period coefficient by arbitrarily large integers returning its phase sufficiently near one. Openness keeps the strict conditions true, and the entire component already satisfies all equalities. If no such component exists, only finitely many singleton components contribute.
3. **Output closure.** The feasible phases are dense in $H\cap O$. Take the closure of this intersection, expressible by the usual real formula using all positive radii. Apply $F$ to the result. Continuity and compactness show the image is exactly the closure of the feasible outputs of the component. Form the finite union. It is semialgebraic by quantifier elimination. A bounded semialgebraic set is finite exactly when each coordinate projection contains no interval of positive length. This is decidable, and in the finite case the closure coincides with the original set. The points can be represented by real algebraic root isolation over $K_0$.
4. **Extrema.** Read the extrema off the nonempty compact closure. A scalar extremum $c$ is algebraic over $K_0$, since the quantifier-free description of its singleton must include some nonzero polynomial vanishing there. Find one and a rational interval isolating that root. Impose its polynomial at $F(x)$ and restrict $F(x)$ to that interval. A new feasibility test decides attainment without enlarging $K$ or introducing a new phase variable.

This proves all assertions. $\square$

## Gate programs with context-free restrictions

Take fixed words $w_1,\ldots,w_s$ in a gate alphabet and the products corresponding to
$$
 w_1^{u_1}\cdots w_s^{u_s}.
$$
Restrict the concatenated word to any input context-free language. The legal exponent vectors are effectively semilinear. Indeed a pushdown automaton reading a new symbol $a_j$ simulates reading the fixed word $w_j$. Intersect with $a_1^*\cdots a_s^*$ and compute the Parikh image by [Esparza et al., Theorem 1.1 and §3](https://arxiv.org/pdf/1006.3825). This also works when a word has several decompositions. Infinitude of parameter vectors implies infinitely many distinct words if each block is nonempty.

Assume each block matrix has a supplied diagonalization over $K$. This holds effectively for algebraic unitary matrices. With at most $q$ distinct eigenvalues summed over blocks, use $m=k=q$ phase coordinates and bases, one for each eigenvalue occurrence in these lists. The block powers are linear combinations of the corresponding phases with constant projector matrices. The ordered product is polynomial in phases even if the blocks do not commute. With initial vector and measurement projectors over $K$, every final outcome probability is polynomial in real and imaginary parts. Thus one can impose exact probabilities for selected outcomes, forbid others by inequalities, and maximize another probability under these constraints, deciding whether a finite word achieves the supremum.

For example let $\lambda=(3+4i)/5$. Apply $\operatorname{diag}(1,\lambda)$ repeatedly to $(1,1)/\sqrt 2$ and measure along $(1,-1)/\sqrt 2$. The probability is $|1-\lambda^n|^2/4$. The phase is not a root of unity because $\lambda+\bar\lambda=6/5$ would then be a rational algebraic integer. The powers are dense by the character argument, so the supremum is one. Equality would force $\lambda^n=-1$, impossible. Intersecting the unrestricted phase closure with the exact target would therefore give a false positive.

There is also an unbounded word-order application. Suppose all letter matrices are monomial unitaries, with a single unit phase in each row and column. Track the permutation of basis vectors by a finite automaton and annotate each letter with the preceding permutation. For each final permutation the annotated language of an arbitrary context-free input grammar is context-free, by the same finite state intersection construction. Each input basis vector has followed one path, and the accumulated phase on that path is a monomial in the letter phases with exponents linear in the annotated counts. Their Parikh image supplies $S$. The theorem applies with one output phase coordinate per basis vector and with a bounded number of phase generators. A word can be reconstructed by enumerating the annotated language at a feasible count vector. Arbitrary nonmonomial matrices in unrestricted word order are outside these arguments.
