# Exact model checking with variable switching times

**Status.** An informal deduction from [OpenAI, effective Zilber–Pink, Theorem 1.2 and §6.3](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf), via the [fixed torus calculation](Exponents.md), and [OpenAI, Schanuel, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/paper.pdf) for the numerical specialization. Fix the ambient torus dimension bound and the supplementary data required by the first input. No priority or independent certification is claimed.

## Which schedules satisfy a specification?

Let $K=\overline{\mathbb Q}(T_1,\ldots,T_d)$, a rational function field in any finite number of indeterminates. Alternatively evaluate $T$ at any supplied algebraically independent tuple. For instance one may use
$$
 (\pi,\log p_1,\ldots,\log p_r,e,e^e,\ldots,E_h),\qquad E_1=e,\quad E_{i+1}=\exp(E_i),
$$
where $h\ge1$ and the primes are distinct. Apply Schanuel first to $i\pi,\log p_1,\ldots,\log p_r,1$. The imaginary part, unique factorization and transcendence of $e$ give rational independence, so the displayed tuple through $E_1$ is algebraically independent. At each step append the preceding tower value to the list of arguments. Independence just established gives rational independence of the new arguments, and Schanuel gives the next assertion by counting generators.

Start at $v\in K^n$. Apply $A_1$ for $u_1$ steps, then $A_2$ for $u_2$ steps and so on through $A_s$ for $u_s$ steps, then $A_{s+1}$ forever. Durations are arbitrary nonnegative integers. Matrices need not commute. Require a diagonalization over $K$ for each, supplied and checked by field arithmetic. Bound the sum $q$ of the numbers of distinct nonzero eigenvalues across the phases, counting a repeated eigenvalue in two phases twice. Use torus dimension at most $2q$. State dimensions, multiplicities, polynomial degrees and the number of observations need no further bounds.

**Theorem.** Label each time $t\ge0$ by the truth values of finitely many polynomial equations over $K$ on the current state. Additional Presburger predicates in $(t,u)$ are allowed. Given a Büchi automaton on these labels, one can compute a Presburger description of **all** duration vectors producing an accepted infinite word. This includes finite-prefix requirements such as avoidance until a designated phase, as well as infinite recurrence of a target. If the $T_i$ remain indeterminates, polynomial equations mean identities in the field.

For the unswitched algebraic case, compare [Luca, Ouaknine and Worrell, Theorem 7 and Corollary 8](https://link.springer.com/chapter/10.1007/978-3-031-15839-1_1). Their conditional route uses the Skolem conjecture and a $p$-adic Schanuel hypothesis. The fixed-spectrum calculation here bypasses those hypotheses. It does not supply their independent correctness certificates. The finite product problem also appears in [Bell, Potapov and Semukhin](https://doi.org/10.4230/LIPIcs.MFCS.2019.83), who exhibit nonsemilinearity for four general matrix powers.

## Eliminating rational function bases

We need a strengthening of the algebraic torus calculation. In that calculation one tests Laurent polynomials on
$$
 x_j=\prod_{i=1}^{k}\alpha_i^{L_{ij}(z)},\qquad j=1,\ldots,m,
$$
with $z$ integral and the $L_{ij}$ integral affine. **The same effective Presburger conclusion holds for arbitrary $\alpha_i\in K^\times$ and coefficients in $K$, with unchanged torus dimension $m+k$.** This includes bases like $e+\log 2$ rather than only monomials in independent numbers.

Here is a direct proof, related to the function field bounds of [Brownawell and Masser](https://doi.org/10.1017/S0305004100066184) and the recurrence applications of [Darsana and Rout](https://arxiv.org/abs/2408.09448). We give the elementary rational function argument to keep track of the dimension in the descent.

Write $K=F(X)$, taking out the last indeterminate. The case of no indeterminates is the linked torus calculation. In a test $\sum_{\nu=1}^N c_\nu x^{a_\nu}=0$ omit identically zero terms and handle the empty sum directly. Write every base and coefficient as a scalar in $F^\times$ times a product of integral powers of the same pairwise coprime monic nonconstant polynomials $P_l\in F[X]$. This is effective by Euclidean gcd splitting. Starting with monic numerators and denominators, remove duplicates and split overlapping pairs by their gcd, keeping multiplicities in the exponents. The total degree of the distinct factors decreases whenever a nontrivial overlap is removed.

Put $P=\prod_l P_l$ and $D=\deg P$. Each term becomes
$$
 f_\nu=d_\nu y^{a_\nu}\prod_l P_l^{V_{l\nu}(z)}
$$
with $d_\nu\in F^\times$, $V_{l\nu}$ integral affine and $y$ given by the original formulas for $x$ using only the scalar parts of the bases. We claim that for any particular $z$ making the sum zero, the terms can be partitioned into vanishing blocks within which
$$
 |V_{l\nu}(z)-V_{l\mu}(z)|\le N^3D
$$
for every $l$. When $D=0$ this is vacuous.

Fix $z$. First take a minimally $F$-linearly dependent sublist of $r+1$ terms. Any $r$ form a basis of the same space. Their Wronskians for derivatives of orders $0,\ldots,r-1$ are nonzero and proportional over $F$. For nonvanishing, clear a common denominator, which multiplies the Wronskian by its $r$th power by triangular row operations. By constant column operations obtain polynomials of distinct degrees. Their top contribution is the product of the leading coefficients times the Vandermonde in the degrees, nonzero in characteristic zero.

For any listed term $f$, write $f^{(j)}/f=H_j/P^j$. We have $H_0=1$, $H_1=\sum_l V_l P_l'P/P_l$, and
$$
 H_{j+1}=P H_j'+(H_1-jP')H_j .
$$
Thus $\deg H_j\le jD$ for nonzero numerators. Factoring out the terms from the columns of a Wronskian leaves a rational function with denominator $P^{r(r-1)/2}$ and numerator of degree at most $Dr(r-1)/2$. Comparing two choices of omitted term shows that their ratio is a scalar times a quotient of two such nonzero numerators. Taking the order at any irreducible factor of $P_l$ bounds the difference of their $P_l$ exponents by $Dr(r-1)/2$, since other $P_j$ are coprime to it.

Join indices lying in a common minimally dependent sublist. Every linear relation is a sum of relations on such sublists. Indeed choose a minimal dependence inside its support, subtract a multiple killing one coefficient, and induct on the support size. Thus the all-ones relation splits into vanishing sums on the connected components. A path with fewer than $N$ edges gives the claimed bound.

Now enumerate all partitions and all bounded exponent differences from a chosen representative within each block. Enforce the differences by linear equations on $z$. Divide each block by the representative's product of powers of the $P_l$. What remains has fixed rational functions of $X$ multiplying the $d_\nu y^{a_\nu}$. Clear denominators and equate coefficients of $X$. These are Laurent polynomial tests over $F$ on the **same $m$ coordinates** $y$ built from the **same number $k$** of scalar bases. The induction applies. Any successful branch gives an actual vanishing sum, and the bound proves that no solution is missed. Boolean combinations follow by closure. $\square$

## From powers to infinite words

For each possible current phase, its start time is the sum of earlier durations. Its elapsed time is $t$ minus that sum. Use half-open phase intervals, omitting empty phases. Split further according to which completed or elapsed durations are zero. For each matrix power use its spectral projectors. A zero eigenvalue contributes only for exponent zero, when the power is the identity. Every state entry becomes a polynomial in at most $q$ scalar powers of nonzero eigenvalues with integral affine exponents. Multiplication in phase order requires no simultaneous eigenbasis. The preceding result gives Presburger formulas for every label in $(t,u)$.

It remains to justify the parameter assertion for an infinite word. Eliminate Presburger quantifiers from the label formulas. The resulting inequalities in $t$ each change truth at most once. A change point is given by integer division of an affine function of $u$ by a fixed nonzero integer, with rounding and clipping to the nonnegative time axis. These operations have Presburger graphs. Split on the order and coincidences of all change points and include time zero. On each resulting interval the inequalities are constant. Congruences depend only on residues modulo a common fixed modulus $M$, taken to be one if none occur. Split also on parameter and endpoint residues and the truth of time-independent conditions. Each interval therefore carries a fixed periodic pattern cut to its length, with an infinite periodic tail on the final interval.

On a finite interval write the length as $hM+r$, $0\le r<M$. The transition relation of one whole period acts on a finite state set. Its powers are effectively ultimately periodic in $h$ by repetition in the finite monoid of binary relations. Compose with the final $r$ letters. This gives Presburger conditions for every possible pair of boundary states. On the last interval use the finite graph of state and position modulo $M$. Acceptance from an entry state is equivalent to reaching a directed cycle through an accepting vertex. Indeed some accepting vertex must recur infinitely often on any successful path, and conversely such a cycle can be repeated. Combining the boundary states and projecting the auxiliary variables proves the theorem. $\square$

## A sharp obstruction from bilinear equations

Even requiring only a final visit to a prescribed linear subspace can become undecidable for commuting matrices with $(A_i-I)^2=0$. Take the scalar bilinear systems of [Manin, §7](https://arxiv.org/pdf/2007.10632), represent signed variables as differences of nonnegative durations, and keep disjoint duration variables for the left and right inputs. Use the rational vector space with basis $1$, all symbols $X_i$ and all squarefree products $X_iX_j$ for $i<j$. Multiply formally, setting squares and all terms of degree at least three to zero. Let $A_i$ act by multiplication by $1+X_i$. These are commuting unipotent zero-one matrices. Starting at $1$ gives
$$
 \prod_i(1+X_i)^{u_i}
 =1+\sum_i u_iX_i+\sum_{i<j}u_i u_j X_iX_j.
$$
Every bilinear residual is a linear functional on this state, with the constant taken from the first coordinate. The common kernel is the required linear subspace. Use an identity final phase and require membership at its start.

Even the number of matrices and their sizes can be fixed. Start with the fixed polynomial representation of a computably enumerable complete set by the Davis–Putnam–Robinson–Matiyasevich theorem, as in [the diagonal construction](Sections.md). Use a fixed arithmetic circuit, writing separate left and right copies of each input to multiplication and imposing equality of copies linearly. Treat the problem parameter as a specified value for an input coordinate. All equations now use only constants, linear coordinates and products of distinct coordinates. Only the subspace varies. Thus dropping diagonalizability at the single eigenvalue $1$ defeats the general schedule problem even when all Jordan blocks have size at most two.
