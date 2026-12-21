# From formal relations to simultaneous dense orbits

Let $B$ be any infinite-dimensional separable complex Banach space with its original norm. We will choose a commutative associative product and one element $a$. Write $Tb=ab$ and interpret scalar constants in the unitization.

**Theorem.** Fix any countable list of polynomials in time

$$
P_j(n,z)=\sum_{h=1}^{H_j} n^h g_{jh}(z),
$$

where the coefficients are analytic germs at zero vanishing there. Fix arbitrary unimodular numbers $\omega_j(n)$ and a countable nonempty collection of infinite sets $S$ of positive integers. There is a radical Banach algebra product on $B$ of arbitrarily small positive norm with the following properties.

* For each $S$, the positive multiples of $a^n$, $n\in S$, are dense in $B$.
* For every finite nonempty sublist $J$ and every $S$, the vectors

$$
\left(\omega_j(n)\exp(P_j(n,T))a\right)_{j\in J},\qquad n\in S,
$$

are dense in $B^J$ **if and only if** the polynomials $P_j$ in that sublist are linearly independent over $\mathbb Q$ as polynomials with germ coefficients.

The product has a representation $\sum f_i(u)h_i(v)b_i$ with $\sum\|f_i\|\|h_i\|\|b_i\|$ arbitrarily small and a dense increasing union of finite-dimensional nilpotent subalgebras.

**Examples.** For any specified countable family of analytic germs $F_j$ with $|F_j(0)|=1$, disjoint hypercyclicity at $a$ of a finite tuple $F_j(T)$ along $S$ is equivalent to multiplicative independence of $F_j/F_j(0)$. Take $P_j=n\log(F_j/F_j(0))$ and $\omega_j(n)=F_j(0)^n$. Distinct functions $\zeta+z$ for countably many phases work since the logarithmic derivatives have distinct simple poles. Even $\exp(z)$ and $\exp(z+z^{100})$ give simultaneous density at common powers. Replacing the second by $\exp(2z)$ prevents it.

Yet no $U=F_j(T)$ has cyclic direct square. The polynomial orbit of $(u,v)$ under $U\oplus U$ is killed by $(b,c)\mapsto vb-uc$. If that map vanishes identically, both $u,v$ annihilate the algebra, so their joint orbit lies in a line.

## Why relations obstruct density

The scaled powers ensure $a^m\ne0$ for every $m$, since otherwise all powers span a finite-dimensional space. If $\sum_j u_jP_j=\sum_j v_jP_j$ with disjointly supported nonnegative integer vectors $u\ne v$, put $M=\max(|u|_1,|v|_1)$. Each orbit tuple $y$ satisfies

$$
\left\|a^{M-|u|_1}\prod_j y_j^{u_j}\right\|=
\left\|a^{M-|v|_1}\prod_j y_j^{v_j}\right\|.
$$

This closed condition excludes the tuple with all entries equal to $a$ except for one zero in a nonempty support.

## A formal separation lemma

Write $R=\mathbb C[[s]]$ with $s$ representing $1/n$. Given an independent sublist of length $\ell$, put

$$
Y_0=x,\qquad Y_j=x\exp P_j(s^{-1},x).
$$

Substitution gives an injection

$$
R[[X_0,\ldots,X_\ell]]\longrightarrow\mathbb C((s))[[x]],\qquad X_i\mapsto Y_i.
$$

A putative relation expands into terms

$$
c_\beta(s)x^{|\beta|}\exp Q_\beta,\qquad
Q_\beta=\sum_{j=1}^\ell\beta_jP_j(s^{-1},x).
$$

For a monomial $s^{-h}x^i$ of an exponent call $h/i$ its slope. Only finitely many slopes need be examined. Indeed the finite-dimensional complex span of the $P_j$ injects into a finite Taylor truncation by stabilization of decreasing kernels. Take all slopes at least the smallest slope occurring in this truncation. This list is finite since $h$ is bounded.

Process these slopes in decreasing order. In a group of terms already agreeing at higher slopes remove their common higher part by multiplying by its inverse exponential. At the current slope $\lambda$ substitute $x=s^\lambda y$, using a common root of $s$ to clear denominators. All remaining exponent terms have nonnegative order in $s$. At order zero they form polynomials $A_\beta(y)$ with zero constant term. At each fixed order in the root of $s$, only finitely many $\beta$ contribute since $\lambda>0$. Each contribution is a polynomial in $y$ times $\exp A_\beta(y)$, since only finitely many positive-order terms can enter that coefficient.

Exponentials of distinct polynomials with zero constant term are independent over polynomials. Along a generic ray every pairwise difference has leading term with nonzero real part. Order the real parts eventually on this ray, divide by the largest exponential with nonzero coefficient, and obtain a nonzero polynomial tending to zero, an impossibility. The identities here are identities of entire functions at each fixed order.

Thus the relation splits into separate zero relations for each value of $A_\beta$. Undoing the substitution is valid coefficient by coefficient in $y$. After the last slope each group has a single exponent $Q_\beta$ by the truncation choice. Independence over $\mathbb Q$ fixes $\beta_1,\ldots,\beta_\ell$ within this group. The remaining powers of $x$ are distinct, proving the injection.

## Detecting enough coefficients in finite dimension

Fix $d\ge2$. There exists $m$ as large as desired such that

$$
C(Y)=0\bmod x^m \quad\Longrightarrow\quad C(0,X)=0\bmod (X)^d
$$

for series $C\in R[[X]]$, with $C(0,X)$ meaning specialization at $s=0$. Indeed failure at every $m$ gives nested nonzero subspaces of possible residual polynomials of degree below $d$, hence a common nonzero residual polynomial. Impose this residual and all the coefficient equations $C(Y)=0$. Every finite subsystem has a solution. Each equation involves finitely many scalar unknowns because all $Y_i$ have positive $x$-order and each coefficient has finite pole order. Such a linear system has a solution if every finite subsystem does. Assign to each row its right side, giving a well-defined linear functional on the row span by finite consistency, then extend to all finitely supported rows. Its coordinate values solve the system. This contradicts the injection.

We also need a separate substitution for a single power request. For fixed $k\ge d$ take $Y_0=x$, $Y_1=s^{1-k}x^k$. It satisfies the same finite implication for $m>k(d-1)+d$. In fact for $i+j<d$ inspect the coefficient of $x^{i+kj}$. No larger exponent of $Y_1$ contributes since $i<k$. The coefficient of $s^{(1-k)j}$ comes only from the constant-in-$s$ coefficient of $X_0^iX_1^j$.

## Turning finite separation into an algebra extension

We prove a transfer principle for either substitution, using only the finite implication and rationality in $s$ of the individual coefficients. Put $A_d=t\mathbb C[t]/(t^d)$ and fix arbitrary targets $p_j(t)\in A_d$ for $j\ge1$. In a fixed vector space of dimension $md-1$ extending the given coordinates of $A_d$, there are products isomorphic to $A_{md}$, indexed by small real $s>0$, such that

1. all old products are preserved exactly,
2. all basis products involving a new vector tend to zero,
3. the new generator $x$ tends to $t$ and $Y_j$ tends to $p_j(t)$.

To prove this, let $O$ be the ring of rational functions regular at $s=0$. In $\mathbb C(s)[x]/(x^m)$ take the $O$-span $L$ of monomials in the $Y_i$, including $1$. Only degrees below $m$ are needed. This is an algebra and a free module of rank $m$. Indeed $O$ is a localization of the principal ideal domain $\mathbb C[s]$, and the torsion-free module contains every $x^i$ for $i<m$. Choose a basis consisting of $1$ and monomials of positive degree. One can choose a basis among the generators by first selecting a basis modulo $s$ in the positive-degree summand, since the resulting determinant in any free basis is a unit.

There is an algebra map

$$
L/sL\longrightarrow \mathbb C[t]/(t^d),\qquad Y_0\mapsto t,\quad Y_j\mapsto p_j(t).
$$

Indeed a polynomial relation modulo $sL$ lifts to a relation modulo $x^m$ by subtracting $s$ times a polynomial in the $Y_i$ with coefficients in $O$. The finite implication forces its specialization to have degree at least $d$ in the sense of vanishing modulo $(X)^d$. Substitution of the proposed targets kills it.

We next retain the old algebra as a literal subalgebra. Work over $\mathbb C(s)$ with

$$
t^d=0,\qquad x^m=s^M t
$$

for a sufficiently large integer $M$. This algebra is just the truncated algebra in $x$ of length $md$, with unit. Lift the chosen monomials $b_\nu$ by using the actual series $Y_i$ truncated at $x^{md}$. Use the coordinates $t^j b_\nu$, $0\le j<d$.

Here are details of the dependence on $M$. First replace $s^M$ by an indeterminate $u$. Reduction of the finitely many basis vectors, their products and the $Y_i$ in the standard basis $t^j x^i$ for $i<m$ has entries polynomial in $u$ over $\mathbb C(s)$. At $u=0$ the change of basis is invertible and the multiplication table and coordinates of $Y_i$ are regular in $s$ by construction of $L$. Each such coordinate after inversion differs from its value at $u=0$ by $u$ times a rational function regular at $u=0$ over $\mathbb C(s)$. Substituting $u=s^M$ makes this difference divisible by $s$ in $O$ for large $M$. Indeed in each denominator the nonzero constant term then has strictly lower order than every other term, and the numerator before the factor $s^M$ has order bounded below. The determinant stays nonzero. This proves that the limiting algebra in these coordinates is

$$
(L/sL)\otimes_\mathbb C \mathbb C[t]/(t^d).
$$

All coordinates except $1$ belong to the augmentation ideal, since positive-degree monomials have no scalar term. The limiting algebra retracts onto the old unital algebra by the map just proved on the first factor and identity on the second. Let $K$ be its kernel. This is contained in the augmentation ideal and is nilpotent, since the positive part of $L/sL$ has $m$th power zero. Take an adapted basis of $K$ along the descending filtration $K,\mathfrak m K,\mathfrak m^2K,\ldots$, with $\mathfrak m$ the full limiting augmentation ideal. Keep the old basis and use this fixed change of coordinates for all $s$.

Finally scale a new basis vector in layer $\mathfrak m^jK/\mathfrak m^{j+1}K$ by $s^{-\epsilon_j}$ where $0<\epsilon_0<\epsilon_1<\cdots<1/3$ and $\epsilon_{j+1}>2\epsilon_j$. There are only finitely many layers. In a product with a new input, every nonzero limiting coefficient before scaling lies strictly deeper than each new input. After scaling it tends to zero, since the output exponent exceeds the sum of the input exponents, counting old inputs as zero. All other coefficients were $O(s)$ and still tend to zero. The coordinates of $Y_i$ on new basis vectors now tend to zero, and the surviving old components are their prescribed images. Old multiplication was unchanged throughout. This proves the transfer principle.

## Passing to a Banach space

Choose a biorthogonal sequence $(u_i,\psi_i)$ with dense vector span. For instance, given a finite sequence, subtract $\sum_i \psi_i(b)u_i$ from the next member $b$ of a countable dense set. If the remainder is nonzero append it and a continuous functional equal to one on it and zero on the previous span, by Hahn–Banach. Earlier functionals vanish on the remainder. This construction requires no bound on the projections.

Start with the span of $u_1$ as $A_2$, with generator $u_1$. At each stage use the next finite block of coordinates to make the extension above. An old algebra generated by $t$ has all its elements of the form $p(t)$ with zero constant term. Extend its product to the whole space using the finite sum

$$
\mu(u,v)=\sum_{i,j\le l}\psi_i(u)\psi_j(v)(u_i u_j)
$$

for current dimension $l$. Old terms never change. At stage $r$ require the sum of $\|\psi_i\|\|\psi_j\|\|u_i u_j\|$ over all added pairs to be at most $\xi 2^{-r}$ for a fixed $0<\xi\le1$. The new dimension is fixed before $s$ tends to zero, so this is possible. Hence the products converge with the asserted representation and norm bound. Associativity and commutativity follow on the dense union. Every element is quasinilpotent since in a commutative algebra the spectral radius is subadditive and is bounded by the norm, and the dense union consists of nilpotents. This proves radicality and justifies evaluation of every germ used here.

Schedule all finite independent sublists and allowed sets $S$ with targets from a countable dense set of finite linear combinations of the $u_i$, and also all single scaled power requests with such targets. Repeat every request arbitrarily late, when its targets already belong to the current span. This is possible by cycling through longer initial segments of a list, inserting zero power targets as needed to increase dimension.

For an independent sublist choose a subsequence $n\to\infty$ in $S$ along which its finitely many phases converge. Divide each target by its limiting phase and use $s=1/n$ in the extension. The actual phased expressions then approximate the original targets. For a power request choose $k\in S$ at least $d$ and use the separate power substitution with $s$ small. Both the common times and the power exponents can be required to increase. At stage $r$ attain error below $2^{-r}$ in every requested expression. Write $a_r$ for the new generator. Each expression at this stage is a fixed analytic germ $F$ with zero constant term applied to $a_r$, which is nilpotent.

To keep earlier values, after stage $r$ choose a radius $\delta_r>0$ so that replacing $a_r$ by $a_r+b$ with $\|b\|\le\delta_r$ changes each recorded value by at most $2^{-r}$ in **any** commutative submultiplicative extension. Indeed if $a_r^D=0$, then in the unitization

$$
F(a_r+b)=\sum_{j=0}^{D-1}\frac{a_r^j}{j!}F^{(j)}(b)
$$

for small $b$, by absolutely convergent Taylor expansion. The finitely many factors $a_r^j$ are fixed, and the scalar series bound the changes uniformly. Require $\|a_r-a_{r-1}\|<2^{-r}\min(1,\delta_1,\ldots,\delta_{r-1})$. The transfer principle permits this simultaneously with all current conditions. Thus $a_r\to a$, and every recorded value has final error at most $2^{1-r}$. This proves sufficiency, since every request recurs. The product is nonzero by the preserved truncated subalgebras.

## Context and scope

[Shkarin, *Chaotic Banach algebras*](https://arxiv.org/abs/1008.3271) introduced the two density requirements and discussed individual density for a given countable phase set after Question 6.2. The result here prescribes joint density at common times, with an exact test for arbitrary finite sublists of a fixed countable family. It leaves the demand for every phase on the circle in Question 6.2 open. Related work on powers of a single operator includes [*Disjoint hypercyclicity, Sidon sets and weakly mixing operators*](https://arxiv.org/abs/2203.16617). For background on injectivity and Chevalley estimates see [Rond](https://arxiv.org/abs/math/0612214). The finite separation argument needs no linear estimate.

This is a proof in prose. No priority claim is made.
