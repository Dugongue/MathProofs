# Least and saturated degrees of certificate families

We address [Grochow and Pitassi, Questions 7.3–7.5](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=41), numbered [1.15–1.17 in the preprint](https://arxiv.org/pdf/1404.3820#page=18). Throughout, a p-projection replaces each variable by a variable or field constant, with reindexing $t(n)=n^{\Theta(1)}$ for all sufficiently large $n$, as in [Appendix A.1](https://arxiv.org/pdf/1404.3820#page=39). A p-family has polynomially bounded degree and number of variables. A c-reduction uses polynomial-size arithmetic circuits with oracle gates. We distinguish a least degree, below all others, from a minimal degree, with no strictly smaller degree in the set. A represented degree is saturated if every degree above it has a representative in the same family of cosets.

## 1. There is no least p-degree for unrestricted IPS

Use the complete set of IPS certificates of an inconsistent system, allowing nonlinear dependence on placeholders. Each certificate $C$ satisfies $C(X,0)=0$ and $C(X,F(X))=1$.

The ordered Grochow–Pitassi certificate can **never** be least under p-projections. Its square is a certificate, and every projection of a square is a square. The ordered certificate has total degree one in the placeholders and cannot be a square. Under c-reductions the existence question has a positive answer. The [second ordering of the minimally unsatisfiable formulas here](ClauseOrder.md) gives a polynomial-size formula, hence a least c-degree by ignoring the oracle.

In fact **no** certificate family is least under p-projections whenever a p-family of certificates exists. This holds even within the p-families of certificates. The same conclusion applies to any multiplicatively closed family of cosets with no constant members and with at least one p-family.

For the proof, a putative least family $H$ is p-bounded after discarding unused variables, since it projects from a p-family. Its positive total degrees $d_n$ satisfy $d_n\le n^c$ eventually for some constant $c$. Choose increasing integers $N_j$ such that the intervals

$$
[N_j^{1/j},N_j^j]\qquad(j=1,2,\ldots)
$$

are disjoint and $\operatorname{lcm}(1,\ldots,\lfloor N_j^{1/j}\rfloor)>N_j^c$. This is possible because $\operatorname{lcm}(1,\ldots,s)\ge 2^s/(s+1)$. Indeed each binomial coefficient $\binom si$ divides this least common multiple. For each prime its valuation is a sum of differences of floors, each zero or one, with at most $\lfloor\log_p s\rfloor$ relevant powers of that prime.

For every integer $m$ in interval $j$ let $e_m$ be an integer between one and $\lfloor N_j^{1/j}\rfloor$ not dividing $d_{N_j}$. Elsewhere take $e_m=1$. Then $e_m\le m$ and $H_m^{e_m}$ still belongs to the family of cosets and is p-bounded. A projection back to $H_{N_j}$ would eventually have to use an index $m$ in interval $j$. Its degree would be divisible by $e_m$, a contradiction. The same proof preserves polynomial circuit size or VNP membership if $H$ is in the respective class, since polynomially many factors can use independent witnesses.

This uses multiplicative closure in Question 7.5. It does not apply to a comparison confined to Hilbert-like certificates.

## 2. Least degrees and infinitely many incomparable minima in proper cosets

Over any field consider $R_n=K[x_1,\ldots,x_n,z]$. For any p-family $B_n(x)$ the coset $B_n+(z)$ has a least p-degree, that of $B$. Set $z=0$ to recover it from every member. This works for arbitrary complexity of $B$.

For a different example take $x_1+(x_1(x_1-1))$. Its members have value zero on $x_1=0$ and one on $x_1=1$, and these two restrictions characterize membership by division. The families $x_1^j$, for fixed $j=1,2,\ldots$, give pairwise incomparable minimal p-degrees. A projection of such a monomial meeting the two restrictions must be exactly the same monomial. This coset is multiplicatively closed, so it also has no least p-degree by §1.

This also happens in a single family of **IPS certificate cosets**. Take the two contradictory units on $x_1$ followed by positive unit clauses on $x_2,\ldots,x_n$. Let $Y_+,Y_-$ be the two placeholders for the contradiction. For each fixed $j\ge1$ take $(Y_++Y_-)^j$. These are certificates since the two clause polynomials sum to one. Any projection that is a certificate for another member of the same family must still use both of its contradiction placeholders. Indeed evaluate at the two Boolean assignments with $x_2=\cdots=x_n=1$. At each assignment exactly one equation is violated and the two violations are different. A certificate independent of the violated placeholder would evaluate to zero there by its identity at zero placeholders. Both slots must therefore receive the two required variables. The projection is exactly the same power, establishing minimality and incomparability. In particular the ordered certificate, obtained for $j=1$ by taking the contradictory pair first, can be minimal even though it cannot be least.

## 3. Saturation can fail everywhere under p-projections

**Theorem.** Let $\mathcal A_n$ be any collection of polynomials over a field $K$ in prescribed variables, each of which vanishes when a specified group of variables $Y$ is set to zero. Suppose also that every member becomes one when $Y$ is replaced by prescribed polynomials $F(X)$ of bounded total degree, each nonconstant. Then no p-degree represented in $\mathcal A$ by a p-family is saturated, even among p-families.

This includes the full IPS cosets of every family of unsatisfiable CNFs of bounded width without empty or tautological clauses. It also includes the second coset in §2 if one allows the single replacement $x_1=1$. We prove the latter variant separately in the last step. Thus failure of saturation occurs with a nonzero principal ideal and a growing number of variables. The assertion concerns general p-families, with no bound on circuit size.

Fix a representative $f=(f_n)$ in $\mathcal A$, with at most $s_n$ variables and degree at most $s_n$ for a polynomial bound $s_n\ge n$. We construct polynomials $R_n$ on $n$ fresh variables $Z$, of polynomial degree, with zero constant term. Set

$$
g_n=f_n+R_n(Z).
$$

Then $f\le_p g$. We require two properties for all sufficiently large $n$, with $w\ge1$ a fixed upper bound on the degrees of the replacements.

1. On substituting univariate polynomials of degree at most $w$ into **all** inputs of $g_n$, if some $Z$ receives a nonconstant polynomial, the result is neither identically zero nor identically one.
2. $R_n$ is not the sum of a projection of any $f_t$ with $t\le 2^n$ and a polynomial in at most one of the $n$ variables.

### Existence of the auxiliary polynomials

Take $R_n$ from the vector space of polynomials with no constant term and degree at most $D=4(w+1)(s_n+n+1)^2$. For a fixed choice of substitutions as in item 1, the linear map in the coefficients of $R_n$ has rank at least $D$. Indeed the first $D$ positive powers of any one nonconstant substituted polynomial are linearly independent by their degrees. The two forbidden identities each impose at least $D$ independent affine conditions when consistent. There are at most $(w+1)(s_n+n)$ scalar parameters in the substitutions.

Over a finite field of size $Q$ the fraction excluded is at most $2Q^{(w+1)(s_n+n)-D}$. Over an infinite field the excluded set lies in a proper algebraic subset. To see this, work over the algebraic closure and split according to a nonzero minor of size $D$. Solve those $D$ equations for $D$ coefficients by rational functions of the others and the substitution parameters. The number of free parameters is smaller than the dimension of the coefficient space. Thus the resulting coefficients are algebraically dependent. There are finitely many minors and two target values.

For item 2 the dimension $L=\binom{D+n}{n}-1$ grows faster than every fixed exponential in $n$, since $D\ge n^2$. For each $t\le2^n$, fix the pattern of substitutions into $f_t$, specifying target variables or scalar slots, and choose the variable of the univariate summand. It suffices to retain degrees at most $D$ throughout, so this describes at most $s_t+D+1$ scalar parameters. Over an infinite field the same algebraic dependence argument applies to these finitely many choices, since $\max_{t\le2^n}s_t=2^{O(n)}$. Over a finite field at most

$$
\sum_{t\le 2^n} n(n+Q)^{s_t} Q^{D+1}
$$

possibilities arise. Dividing by $Q^L$ gives a fraction tending to zero. Both properties can therefore be met simultaneously. For an infinite field use also that its rational points in affine space are Zariski dense over its algebraic closure. At the finitely many smaller indices take $R_n=0$.

### Excluding all representatives

Suppose $h\in\mathcal A$ and $h\le_p g$. In a projection of $g_t$ giving $h_m$ for large $m$, first put $Y=0$. If any fresh variable of $R_t$ was mapped to an $X$ variable, leave just that variable free and set the other $X$ variables to zero. This would violate item 1 with target zero. Thus only constants and $Y$ variables can be used for the fresh variables.

Next put $Y=F(X)$. If any fresh variable received a $Y_i$, take a line on which the corresponding nonconstant $F_i$ is nonconstant. The line can be taken over the algebraic closure. For the finite-field counting proof of item 1 one needs a line over the ground field. In the CNF case one can fix the other literals to their falsifying bits. For arbitrary $F_i$ use the following uniform refinement of item 1 instead.

Choose one fixed finite extension $K'/K$ with $|K'|>w$ when $K$ is finite and require item 1 for substitutions over $K'$. Writing $a=[K':K]$, the substitution count becomes $Q^{a(w+1)(s_n+n)}$. The rank bound on the unknown ground-field coefficients is still at least $D$, since independence over the extension implies independence over the ground field. The new excluded fraction still tends to zero. A nonconstant polynomial of degree at most $w$ takes two different values on this extension by the individual degree bound, giving the required line. For infinite fields the previous proof already excluded all substitutions over the algebraic closure.

Restricting the second identity to the line contradicts item 1 with target one. Thus all fresh variables were specialized to constants. In the variant $x_1+(x_1(x_1-1))$ the first identity alone leaves at most the one variable $x_1$ available to the fresh variables.

If $g\le_p h$ as well, compose the two projections and set all inputs of the $f_n$ summand of $g_n$ to zero. This expresses $R_n$ as a projection of $f_t$ plus a polynomial in at most one variable, absorbing constants into this latter summand. The composed index $t$ is polynomially bounded in $n$ and hence at most $2^n$ eventually. This contradicts item 2. So the degree of $g$ above that of $f$ has no representative in $\mathcal A$, as claimed.

## 4. Saturation under c-reductions

For bounded-width CNF certificate cosets admitting polynomial-size, polynomial-degree IPS proofs, **every c-degree of p-families is represented**, over every field. Assume at index $N$ there are at least $N$ available variables counting inputs and placeholders, and at least one nonempty nontautological clause. For example the minimally unsatisfiable family in [the clause-order construction](ClauseOrder.md) satisfies these conditions, with the index given by the number of layers.

Let $f$ be a polynomial-size certificate family of polynomial degree and let $g$ be an arbitrary p-family. At index $N$ take a nonempty nontautological clause with placeholder $Y_i$ and put $U=Y_i(Y_i-F_i)$. It vanishes under both IPS substitutions and uses only boundedly many variables. Use $N=n^a$ with a sufficiently large fixed integer $a$ to have enough remaining variables $W$ for $g_n$, disjoint from the variables in $U$. At these indices replace $f_N$ by

$$
h_N=f_N+U g_n(W).
$$

Leave other indices unchanged, ignoring finitely many initial indices. These are certificates and $h\le_c g$ with just one oracle index at each size, since $f$ needs no oracle. Conversely specialize $Y_i$ to one and satisfy that clause to make $F_i=0$. This makes $U=1$ while leaving $W$ free. Subtract the same specialization of $f_N$ to recover $g_n$ with a polynomial-size oracle circuit for $h$, proving $g\le_c h$.

Thus in these examples every represented c-degree is saturated. This comparison uses polynomial-degree VP representatives, as supplied by the explicit formula in the example. No such hypothesis was used for the p-projection obstruction.
