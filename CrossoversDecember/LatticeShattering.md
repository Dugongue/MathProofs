# Exact shattering and pattern growth for bounded integer lattice equations

Let $F$ be any fixed rectangular matrix over $R=\mathbb Z[x_1^{\pm1},\ldots,x_d^{\pm1}]$, with $n$ columns. Variables act on integer vector fields by shifts, $x^v h(u)=h(u+v)$. Consider **all bounded integer solutions** of $Fh=0$ on $\mathbb Z^d$. For a finite set $W$ of site-coordinate pairs $(v,j)$, let $r(W)$ be the VC dimension on $W$ of the tests $h_j(v)>0$ as $h$ varies. Write $P(W,H)$ for the number of distinct restrictions to $W$ of solutions bounded by $H$ in absolute value on the whole lattice.

**Theorem.** There is an effectively constructible integer matrix with columns indexed by $W$ whose rational rank is exactly $r(W)$. Indeed its independent column sets are precisely the shattered subsets. For a computable constant $C\ge1$ depending only on $F$, every integer $H\ge1$ satisfies

$$
(2\lfloor H/C\rfloor+1)^{r(W)}
\ \le\ P(W,H)\ \le\
(2H+1)^{r(W)} .
$$

Both the lower bound and the full shattering assertion can be achieved using only periodic solutions of a single period $O_F(1+\operatorname{diam} W)$, measuring diameter in the site coordinates. Shattering here allows an unrestricted finite height.

For $W_m=[-m,m]^d\times\{1,\ldots,n\}$ on integer sites, $r(W_m)$ is eventually a polynomial in $m$. Its degree is the largest dimension $s$ of a torsion coset contained in the locus $\operatorname{rank}F<n$ in the complex torus. If no such coset exists every solution is zero. Otherwise with $\kappa>0$ the leading coefficient, one has the joint limit

$$
\frac{\log P(W_m,H)}{m^s\log H}\longrightarrow\kappa
\qquad (m,H\to\infty)
$$

with no relative growth condition. At any fixed $H\ge C$ the logarithmic pattern count has order $m^s$. This identifies the growth exponent even when the ordinary entropy per site is zero.

## A finite set of tests

Use rows as elements of $R^n$. Put
$$
J=\{P\in R^n\mid P(z)\in\operatorname{rowspan}_{\mathbb C} F(z)
\text{ for every torsion point }z\}.
$$

For each $0\le a<n$ take a finite list of torsion cosets contained in the rank-at-most-$a$ locus and covering all its torsion points. A torsion coset is a subtorus translated by a point of finite order. To compute the lists, use the minors of order $a+1$. By Mann's theorem, at a torsion zero the terms in each polynomial can be partitioned into vanishing subsums with monomial ratios in each block of length $k$ having orders dividing the product of primes at most $k$. Enumerate these partitions and ratios, retaining vanishing weighted sums. Solving the monomial ratio equations by Smith normal form gives precisely the required finite cover. With no equations use the whole torus.

On each coset take all determinants obtained with $a$ rows of $F$ and final row $P$ on $a+1$ columns. Together these form an $R$-linear map
$$
\theta:R^n\longrightarrow B=\bigoplus_i
\mathbb Z[\zeta_i][t_1^{\pm1},\ldots,t_{s_i}^{\pm1}]
$$
where an adapted unimodular monomial change of coordinates fixes some variables to roots of unity in the indicated cyclotomic ring and leaves $s_i$ free coordinates. The action of $x^v$ on summand $i$ is multiplication by a root of unity times $t^{\pi_i(v)}$ for a surjective integer linear map $\pi_i$. Discard zero determinant tests. By density of torsion points on each coset and testing at actual rank, the kernel is exactly $J$. The maximum $s_i$ equals $s$. Indeed any coset in the deficient-rank locus has a generic rank $a<n$, and by density it is contained in the finite union for this $a$, hence in one member by irreducibility. That member has generic rank exactly $a$, so at least one of its tests is nonzero.

## Why all bounded integer solutions obey the tests

We prove $Ph=0$ for every $P\in J$. Suppose $Y=Ph$ is nonzero. Its complex Laurent annihilator has finitely many integral generators. For any finite exponent set the relations solve a finite integer linear system by listing the finitely many patterns of translates of $Y$, and the conclusion follows by Noetherianity.

For each generator $L$, $L(x^{1+kq})Y=0$ for all $k\ge0$ if $q$ is divisible by all primes up to the maximum of $\|L\|_1\|Y\|_\infty$ over the list. Use $q=1$ for an empty list. Indeed iterate over prime factors using $L(x^{up})\equiv L(x^u)^p$ modulo $p$ and the strict bound by $p$ on absolute values. At a zero $\alpha$ of the annihilator, group the terms by equal values of $\alpha^{qv}$ for exponents $v$. Vandermonde inversion forces each group to vanish separately. Fixing the monomial ratios within each group to their values at $\alpha$ imposes equations with $q$-th roots of unity, giving torsion cosets lying in the zero locus. There are only finitely many choices, so this locus is a finite union of torsion cosets.

Choose a maximal irreducible coset component $C_0$ and a polynomial $B_0$ vanishing on all other components but not identically there. For each defining binomial $x^v-\eta$ of $C_0$, the Nullstellensatz shows that a power of $(x^v-\eta)B_0$ annihilates $Y$. For a common large $k$ it follows that $Y'=B_0^kY$ is nonzero and killed by each binomial itself. Indeed on each progression the corresponding higher difference after demodulation by the unit phase vanishes, and bounded polynomial sequences are constant.

Project $B_0^k h$ componentwise to the joint eigenspace of these binomials by averaging translates over the defining lattice against its inverse character, using a translation-invariant mean. Such a mean is a weak-star cluster point of normalized box averages in a lattice basis. The projection commutes with shifts and fixes $Y'$. Thus the projected vector $h'$ satisfies $Fh'=0$ and $Ph'=Y'$. By torsion density on $C_0$ and the augmented minor test at generic rank, one has $\Delta P=LF$ on $C_0$ for some Laurent row $L$ and a minor $\Delta$ nonzero generically, using the adjugate formula and taking one at rank zero. The defining binomials generate the coset ideal, so $\Delta Y'=0$. This contradicts nonvanishing of $\Delta B_0^k$ on a dense open of $C_0$, proving the assertion.

## The matrix and its realization

In the additive basis of $B$ given by monomials times cyclotomic power bases, form the columns
$$
v_{u,j}=\theta(x^u e_j),\qquad (u,j)\in W.
$$
Keep just the finitely many rows used. The sum of absolute coefficients of **any** translated column is bounded by a fixed computable $C$, because translation shifts exponents and multiplies each component by one of finitely many phases. Take $C\ge1$.

Every rational relation on the columns holds on the corresponding entries of every solution by clearing denominators and applying the preceding annihilation result at zero. Thus a basis of columns determines the entire restriction. Also a dependent set cannot be shattered. Choose a nonzero relation with some positive coefficient and request strictly positive values at its positive coefficients and nonpositive values at its negative ones. This makes the relation impossible.

Conversely let $\lambda$ assign arbitrary integer values to the finitely many basis elements involved. Make those values periodic in each free exponent with a period $M$ divisible by every fixed root order and larger than every within-summand coordinate difference in absolute value on the used basis support. This can be done with $M=O_F(1+\operatorname{diam}W)$ by the description of $\pi_i$. Set all other residue values to zero and extend additively to $B$. The field
$$
h_j(u)=\lambda(\theta(x^u e_j))
$$
is integral, $M$-periodic, and solves the system since the rows of $F$ are killed by $\theta$. Its height is at most $C$ times the largest assigned magnitude.

Any desired pattern of strict signs on independent columns can be imposed by solving for rational values with evaluations $1$ or $-1$ and clearing denominators positively. This proves exact shattering and identifies $r(W)$. Select an invertible square submatrix of this rank. Assign independent integers of absolute value at most $\lfloor H/C\rfloor$ to its rows and zero to the others. Distinct choices give distinct patterns by invertibility. This proves the lower bound and the upper one follows from determination by a column basis.

## Polynomial growth

Let $V_m$ be the rational span of the columns on $W_m$. The graded module $\bigoplus_{m\ge0}V_m T^m$ is generated by the degree-zero columns over the standard graded algebra generated by $x^u T$ for $u\in\{-1,0,1\}^d$, acting by the substitutions. Indeed every site of the box is a sum of $m$ such vectors. Equivalently use a polynomial ring with one degree-one variable per step acting in this fashion. Hilbert–Serre gives eventual polynomiality of $\dim V_m$.

The number of possible basis elements used is $O_F((m+1)^s)$ by the free exponents in the summands. Conversely take a nonzero component of a column in a summand of dimension $s$. Translate by integer combinations of fixed lifts of the standard basis under $\pi_i$, with coefficients between zero and a small constant times $m$, restricted to multiples of the common phase order. This gives $\gg_F m^s$ independent translates in the box by linear independence of distinct Laurent monomials multiplied by a fixed nonzero polynomial. This proves the degree assertion, including the constant case. The two pattern bounds now give the joint limit and the fixed-height conclusion. $\square$
