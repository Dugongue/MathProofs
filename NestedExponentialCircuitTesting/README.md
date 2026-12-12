# One-sided identity testing for nested exponential constants and an AM bound for their polynomial systems

Build a list of real constants
$$
y_i=\exp(f_i(y_1,\ldots,y_{i-1})),\qquad 1\le i\le n ,
$$
where each $f_i$ is an arithmetic **formula** with binary rational leaves, earlier $y_j$ as inputs and operations $+,-,\times,/$, promised defined. The list can have arbitrary nesting depth. Earlier exponential outputs may be reused freely. After building this list use arbitrary arithmetic **circuits** on the $y_i$, with no restriction on their degree or sharing.

**Conditional written theorem.**

* Assuming [complex Schanuel as stated by OpenAI](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/build/main.tex#L155-L164), zero testing for the output of a defined circuit is in coRP. Ordinary polynomial identity testing reduces deterministically to this problem, even without division. The same upper bound holds for polynomial identity testing with additional indeterminates.
* Assuming also [ERH for Dedekind zeta functions in OpenAI family 384](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex), existence of a complex solution of a polynomial system with these circuit constants is in AM. In particular this applies to partial matrix completion of prescribed maximum rank, including rank two.

Both inputs are from the December 12 release and are treated as hypotheses. The AM claim uses the parametric Hilbert Nullstellensatz theorem below. Exponentials occur only in the constants. The formula restriction applies inside each exponential, counting an earlier exponential output as a leaf. The result does not cover repeated squaring of unrestricted integers inside a single exponent by a shared circuit.

## The exact kernel

Write $a_i=f_i(y_1,\ldots,y_{i-1})$. For each prefix let
$$
L_i=\{u\in\mathbb Q^i\mid \sum_j u_j a_j=0\}.
$$
Choose a sublist $\beta_1,\ldots,\beta_r$ of that prefix forming a basis of the rational span of its exponents. Write $a_j=\sum_k m_{kj}\beta_k/D$ with integral $m_{kj}$ and a common positive denominator $D$.

The numbers $T_k=\exp(\beta_k/D)$ are algebraically independent. Indeed all the $y_j$ are Laurent monomials $T^{m_j}$. All the $a_j$ and hence the $\beta_k$ are rational functions of the $T_k$. Applying Schanuel to the independent $\beta_k/D$ forces transcendence degree at least $r$, and there are only $r$ generators.

Thus a polynomial in $y_1,\ldots,y_i$ with rational coefficients vanishes exactly when the coefficients cancel within each class of monomials whose exponent vectors differ by an element of $L_i$. This works coefficientwise in additional indeterminates. In particular replacing $L_i$ by **any larger rational subspace** can never make a zero polynomial nonzero. To implement such a replacement, choose a rational matrix with that kernel and clear denominators to an integer matrix $M$. Substitute $y_j\mapsto T^{M_j}$ in fresh formal Laurent variables. Distinct exponent classes may coalesce. No class splits.

## Computing a safe overestimate

We construct subspaces $\widehat L_i\supseteq L_i$ in polynomial time with equality simultaneously at all stages with high probability. Inclusion must hold for **every** random outcome. Ordinary randomized rank estimation by itself does not give the required rational containment.

Let $s\ge2$ bound the total input length. For each argument formula compute a pair of integer polynomial circuits $N_j,D_j$ representing its numerator and denominator, treating the earlier exponential values as formal variables. The usual fraction rules work even with internal divisions, and the actual denominators are nonzero. At stage $i$ form
$$
P_j=N_j\prod_{\substack{\ell\le i\\\ell\ne j}}D_\ell
\qquad (1\le j\le i).
$$
The total degrees and the logarithms of coefficient one-norms of these polynomials are polynomially bounded. At a formula node the larger numerator or denominator norm is bounded by twice the product of the corresponding child bounds, using bounds at least one. Degrees add. Thus for example $2^{10s^3}$ bounds all coefficient one-norms throughout these lists. Laurent monomial substitution does not increase one-norms.

If we use the exact matrix for $L_{i-1}$ and make the Laurent substitutions in the $P_j$, the kernel of their coefficient matrix, with one polynomial per column, is precisely $L_i$. This follows by the common denominator and the exact kernel argument. By Cramer's rule it has an integral spanning list with Euclidean norms at most $B=2^{100s^5}$. Indeed use any nonsingular maximal minor, solve for the pivot columns in terms of the others and multiply by its determinant. The estimate is independent of the Laurent exponents and of the number of coefficient rows.

At stage $i$ use the matrix for $\widehat L_{i-1}$ instead. Every true relation still gives a zero Laurent polynomial by containment, even if an intermediate denominator specializes identically to zero. We work solely with the cross-multiplied $P_j$. Evaluate these Laurent polynomials at $i$ independent random points of a finite torus $(\mathbb F_p^\times)^r$ to get a matrix $U$. For the initial empty parameter list use the constant evaluations. Form the full-rank integer lattice
$$
\Lambda=\{u\in\mathbb Z^i\mid Uu=0\bmod p\}.
$$
A basis is computed by modular elimination and lifting, using multiples of $p$ on pivot coordinates. It contains the short integral spanning vectors of $L_i$.

Take a standard LLL-reduced basis $b_1,\ldots,b_i$ with reduction parameter $3/4$, and let $\ell_j$ be the lengths of its Gram–Schmidt vectors. Take the largest $k$ with $\ell_k\le B$, using $k=0$ if there is none. Put $\widehat L_i=\operatorname{span}_{\mathbb Q}(b_1,\ldots,b_k)$. A lattice vector of length at most $B$ must belong to this span, since its last nonzero basis coefficient contributes at least the corresponding orthogonal length. This proves unconditional containment at each stage. Furthermore $\ell_{j+1}^2\ge\ell_j^2/2$ and size reduction give $\|b_j\|\le 2^i B$ for all $j\le k$. These are just the defining inequalities of [LLL reduction](https://doi.org/10.1007/BF01457454).

## Probability and bit lengths

Use the small basis vectors to build an integer matrix of kernel $\widehat L_i$ by maximal minors, taking the identity if the subspace is zero. Its entries have magnitude bounded by $i!(2^i B)^i$ up to a sign. Thus at **every** stage the exponent bit lengths are polynomial, without any iterated growth. Laurent powers can be implemented by repeated squaring and inverses of the torus variables.

Take a prime $p$ so large that it exceeds every minor bound for those small basis vectors and for the exact coefficient matrices, and is much larger than the degrees used in randomized evaluation. A prime of polynomial bit length suffices. When previous stages are exact, an order-$r'$ nonzero maximal coefficient minor remains nonzero modulo $p$. The corresponding $r'$ independent Laurent polynomials have a nonzero determinant of evaluations in $r'$ separate blocks of variables. Indeed the coefficient of a product of the chosen row monomials, one per block, is that minor. After a common monomial shift in each block this determinant is polynomial of degree at most $2^{O(s^7)}$ by the exponent bounds. Hence the Schwartz–Zippel estimate on nonzero coordinates gives rank $r'$ except with negligible probability. Rank zero requires no sampling argument.

If the evaluated rank is $r'$, the selected $k$ small lattice vectors are independent modulo $p$, since their nonzero $k$-row minor has absolute value below $p$. They lie in the modular kernel, so $k\le i-r'=\dim L_i$. Together with containment this proves equality. A union bound over the successive conditional failure probabilities proves high-probability correctness for the whole list.

For definiteness one may take a prime sampled in $[2^m,2^{m+1})$ with $m=10^4s^{10}$. This dominates all displayed bounds and accommodates the final circuit test as well. Sample uniformly by independent trials with deterministic polynomial-time primality testing. Polynomially many trials suffice by the prime number theorem, and one may truncate sampling and return the zero answer on failure. Uniform torus sampling by rejection can be capped in the same way. Every stage uses polynomial-size integer or modular arithmetic and polynomial-time lattice reduction.

## One-sided testing

Clear the output circuit's fractions by the numerator and denominator rules using shared gates, and substitute the last matrix into the numerator. For polynomial identity in additional variables leave those variables formal. Zero instances remain zero identically for every choice of the matrices by containment. Thus no modular evaluation ever certifies a false nonzero answer.

On a nonzero instance and with the correct final kernel the Laurent polynomial is nonzero. Use a **fresh** random prime and fresh evaluation points. The numerator's logarithmic coefficient one-norm can now be exponential in $s$ by repeated squaring, bounded by $2^{O(s+\log s)}$ from the fraction recurrence. Thus any fixed nonzero coefficient has at most that many distinct prime divisors. The fraction of bad primes in the indicated interval is negligible. The degree after shifting negative exponents is still at most $2^{O(s^7)}$, so evaluation succeeds with high probability. The combined error may be made less than $1/3$. This proves the coRP assertion.

For the converse reduction take $a_1=1$ and $a_i=y_{i-1}$ for $i>1$. Inductively $1,y_1,\ldots,y_{i-1}$ are rationally independent since the earlier outputs are algebraically independent. The exact kernel argument then gives algebraic independence of the outputs through $i$. Substituting these constants for formal polynomial variables gives an identity exactly when the resulting number is zero.

## Polynomial systems and completion

Use the randomized construction with error below $1/12$. With the correct kernel the substitution identifies the coefficient field with a subfield of $\mathbb Q(T)$ by evaluation at algebraically independent exponential parameters. Existence of a complex solution of a polynomial system over that field is equivalent to existence over an algebraic closure of $\mathbb Q(T)$, since extending the algebraically closed ambient field does not change consistency. For example this follows from the Nullstellensatz and faithful scalar extension.

Create auxiliary variables for all arithmetic gates and repeated squares, including variables enforcing inverses by equations of the form $UV=1$. This gives an ordinary polynomial-size system over formal rational function parameters with low-degree gate equations. Under the stated ERH hypothesis, [Aït El Manssour, Balaji, Nosan, Shirmohammadi and Worrell](https://arxiv.org/abs/2408.13027) place this parametric Hilbert Nullstellensatz problem in AM. Run the preprocessing with public randomness followed by the amplified AM test. On good preprocessing coins the correct answer is preserved, and bad coins add at most $1/12$ to the error. This remains an AM protocol.

For a partial matrix require two unknown matrices of inner dimension the desired rank bound, with their product equal to the prescribed entries wherever specified. Over $\mathbb C$ this is equivalent to completion of rank at most that bound. Thus the same protocol handles arbitrary patterns with the stated nested constants.
