# Spectral universality at degree six for finitely many bosonic modes

## From integer extension problems to isolated eigenvalues and spectral accumulation

Let $a_j,a_j^\dagger$ be the standard annihilation and creation operators, with $[a_i,a_j^\dagger]=\delta_{ij}$. Degree counts the total number of such factors in a word. In particular $N_j=a_j^\dagger a_j$ has degree two. All polynomials below have rational coefficients in these operators, are symmetric on the finite linear span of the number basis and are essentially self-adjoint there. The constructions use a fixed finite number of modes, with no thermodynamic limit and no imposed bound on occupation. The Hamiltonians need not conserve total number.

**Theorem A.** There is a fixed degree-six family depending on a natural number $e$ for which all the following hold.

* The Hamiltonian is a sum of Hermitian squares. Every input has a unique normalized ground state up to phase, a product of number and coherent states, with a strictly positive spectral gap.
* The ground energy lies either in $[0,1)$ or in $[3,4)$. Deciding the lower alternative is computably enumerable complete.
* The input enters only through a detuning of one number operator and an additive constant. All higher interactions are fixed.

**Theorem B.** With the same degree bound and input convention one can instead prescribe the low eigenvalues. Let $W_e$ be any uniformly computably enumerable family of pairs $(x,y)$ of positive integers. One can arrange
$$
\sigma_{\rm p}(H_e)\cap[0,1]=
S_e=\left\{\frac{y^2}{x^2+y^2}:(x,y)\in W_e\right\},
\qquad
\sigma(H_e)\cap[0,1]=\overline{S_e}.
$$
Here $\sigma_{\rm p}$ denotes eigenvalues. The spectral subspace in this interval has a complete orthonormal basis of product eigenvectors. In particular one fixed Hamiltonian has a $\Pi^0_2$-complete rational spectral membership problem. A variant with a known unique ground state of energy zero has a $\Sigma^0_2$-complete positive-gap problem.

**Theorem C.** Boundedness from below is $\Sigma^0_2$-complete at degree six, on the promise of essential self-adjointness. Hardness holds for a polynomial in commuting number and position operators. For the latter statement the input is inserted in a fixed polynomial template. The coefficient restriction on detuning in A and B is unnecessary here.

For context, Chabaud, Joseph, Mehraban and Motamedi prove undecidability at degree eight for ground energy and degree ten for lower boundedness in [*Bosonic Quantum Computational Complexity*, Theorem 5.6 and Corollary 5.2](https://arxiv.org/pdf/2410.04274#page=79), [Quantum 10, 2110 (2026)](https://doi.org/10.22331/q-2026-05-20-2110). Their direct evaluation of integer polynomials in number operators is the starting comparison. The point here is to reduce degree while controlling approximate witnesses, eigenvalue multiplicity and accumulation. The [spin-lattice spectral gap theorem](https://arxiv.org/abs/1502.04573) concerns a different limit. Our number registers are unbounded, the number of oscillators is fixed, and the invariant sectors can be analyzed separately. We make no assertion of minimal degree for constant-error estimation or lower boundedness.

## 1. Arithmetic and a uniform energy penalty

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf), a computably enumerable relation on natural numbers is the projection of a polynomial zero set on natural numbers. Introducing gate variables for sums and products gives finitely many integral polynomials $q_j$ of degree at most two on $n=(n_1,\dots,n_d)\in\mathbb N^d$, where $0\in\mathbb N$. One register $n_p$ holds the program parameter, pinned by $n_p=e$. All $q_j$ are independent of $e$. Integer variables are also available by taking differences of naturals. Thus any fixed arithmetic presentation of an extension problem in the Manin–Ganz project can be used in place of a universal Diophantine relation.

Use $d$ number registers $N_i$ and further independent oscillators with annihilators $a_i$ and $t$. Set
$$
D=1+\sum_i N_i,\quad b_i=a_i-N_i,\quad b_0=t-D,
\qquad |R|^2=R^\dagger R .
$$
Define
$$
P_e=(N_p-e)^2+|b_0|^2+
\sum_i\bigl(|b_i|^2+|t b_i|^2\bigr)+
\sum_j |q_j(a)|^2. \tag{1}
$$
Each factor inside a square has degree at most three. In particular $t b_i$ has degree three although the intended value of $t$ grows like the total occupation. Using the operator $D$ directly as multiplier would spoil the degree bound.

**Lemma 1.** There is a fixed positive integer $K$ for which $K P_e$ has the following properties in every joint number sector $n$. Call a sector valid if $n_p=e$ and all $q_j(n)=0$.

* In a valid sector the joint vacuum $\Omega_n$ of the displaced annihilators $b_i$, including $b_0$, is a simple eigenvector at zero. The complementary spectrum lies in $[8,\infty)$.
* In an invalid sector the entire spectrum lies in $[8,\infty)$.

**Proof.** The displaced vacuum is the product of coherent states of amplitudes $n_i,D$. Displacement is unitary, so the total displaced number operator has gap one over this vacuum. For a unit vector $\psi$ of energy $E$ under (1), initially on the finite number core, put $c=\langle\Omega_n,\psi\rangle$. We have
$$
1-|c|^2\le E,\qquad
D |\langle\Omega_n,b_i\psi\rangle|\le 2\sqrt E .
$$
Indeed $D b_i=t b_i-b_0 b_i$. The first term has norm at most $\sqrt E$ and the vacuum matrix element of the second is bounded by $\sqrt E$, since $b_i^\dagger b_0^\dagger\Omega_n$ is a unit vector orthogonal to $\Omega_n$. Similarly
$$
|\langle\Omega_n,b_i b_k\psi\rangle|\le\sqrt{2E},
$$
including $i=k$. These estimates use the full state and allow arbitrary entanglement.

Let $C\ge1$ bound the sums of absolute coefficients of individual rows. Expand $q_j(n+b)$ at $n$. The sum of absolute linear coefficients is at most $2CD$ and the corresponding quadratic sum at most $C$. Taking the vacuum matrix element gives
$$
 |q_j(n)c|\le (1+6C)\sqrt E.
$$
If a row fails then $|q_j(n)|\ge1$, so $E\ge(1+(1+6C)^2)^{-1}$. A failed pin costs at least one. Take $K=8(1+(1+6C)^2)$ with $C$ integral. In a valid sector all terms annihilate $\Omega_n$, and the displaced number bound proves the complementary gap. Coherent states belong to the domain by rapid decay of their coefficients. The core justification follows in §2. $\square$

There is a useful separate statement at degree four. Delete all $|t b_i|^2$ terms and omit $t,b_0$ entirely. The displaced number bound still forces every zero eigenvector into the displaced vacuum in each sector. A zero eigenvalue exists precisely when a sector is valid. Its existence is therefore computably enumerable complete in a fixed quartic family. This argument gives no uniform lower bound on the nonzero energies. It is the multiplier in (1) that permits a constant separation.

In fact the quartic problem stays complete with the promise that the infimum is always zero. Add a number register $r$ with row $r(r-1)=0$ and two auxiliary oscillators $u,v$. For each old row $q_j=0$ replace the row by $q_j-h_j^++h_j^-=0$ using two separate natural registers $h_j^\pm$, together with $(1-r)h_j^\pm=0$. Keep the pin. Add
$$
 |uv-r|^2+|u|^2
$$
where $r$ in this display is the actual number operator. At $r=0$ the two new oscillators can be in their vacuum and the old rows must hold. At $r=1$ the arithmetic rows can always be solved using the slack variables. Taking coherent amplitudes $\epsilon,\epsilon^{-1}$ makes the added energy $\epsilon^2$ for real $\epsilon>0$. A common zero would have $u\psi=0$ and $uv\psi=\psi$, impossible by the number basis expansion. Indeed all squared constraints on a zero eigenvector hold coefficientwise by graph approximation from the core. Thus attainment alone can carry the full decision problem.

## 2. Domains

We give the analytic argument because formal oscillator polynomials need not specify a unique self-adjoint operator. After fixing the number registers, every nonnegative Hamiltonian used in §§1, 3 and 4 is a nonnegative symmetric polynomial $T$ of degree at most four in the remaining creation and annihilation operators. Its matrix between total excitation levels $j,k$ vanishes for $|j-k|>4$. Each block has norm at most $C_n(1+j)^2$ by applying the factors successively. The constant may depend on the sector.

Let $\chi_M$ be the diagonal cutoff which is one up to level $M$, decreases linearly to zero at $2M$ and vanishes thereafter. Suppose $(T^*+1)\psi=0$. Testing against $\chi_M^2\psi$ and using symmetry gives
$$
2\langle\chi_M\psi,(T+1)\chi_M\psi\rangle
=\langle\psi,[\chi_M,[T,\chi_M]]\psi\rangle .
$$
The matrix blocks on the right pick up the factor $-(\chi_M(j)-\chi_M(k))^2$. They are uniformly bounded and supported on levels from $M-4$ to $2M+4$. There are at most nine nonzero block diagonals. The right side tends to zero by the square-summable tail of $\psi$. Positivity now gives $\psi=0$.

Thus $T+1$ has dense range, and its closure has closed range by the lower bound. A closed symmetric operator with a real translate bijective with bounded inverse is self-adjoint, by taking the bounded symmetric inverse. The orthogonal direct sum of the sector closures is self-adjoint and the algebraic sum of their cores is a core, first truncating the number registers and then approximating inside finitely many sectors. That algebraic sum is precisely the original finite number core. This proves the claims also for the quartic modification. Sector tensor sums below are the independent oscillator sums, since their self-adjoint spectral sums agree on that core.

## 3. Engineering the low spectrum

Take the arithmetic presentation for $(x,y)\in W_e$, using registers $x,y$ which are positive on valid sectors. Add one further oscillator $a$ and form
$$
 H_e=K P_e+|N_x a-1|^2+|N_y a|^2. \tag{2}
$$
In a valid sector the additional terms are
$$
 (x^2+y^2)\left|a-\frac{x}{x^2+y^2}\right|^2+
 \frac{y^2}{x^2+y^2}.
$$
They have a simple coherent ground state with all excitations above one. Invalid sectors remain above eight. The spectrum of the orthogonal sum is the closure of the union of sector spectra, with eigenvalues exactly the union of sector eigenvalues. Indeed a uniform positive distance gives a uniformly bounded direct sum of resolvents, and points in the closure have approximate eigenvectors. This proves the main statement of Theorem B. A spectator mode makes every listed eigenvalue have infinite multiplicity if desired. No finiteness assumption on Diophantine witnesses is made.

The following consequences specify how much information can be carried by this one energy band.

**Ground energies.** Every upper semicomputable real in $[0,1)$ is the infimum of one such Hamiltonian. Enumerate every displayed energy strictly larger than the desired real, using rational approximations from above. The displayed values are dense by the parametrization $1/(1+(x/y)^2)$. The infimum in this construction is never attained. Conversely the infimum for any lower-bounded Hamiltonian here is upper semicomputable, by enumerating Rayleigh quotients of rational finite vectors on the core.

**One fixed spectrum.** Let $V_i$ enumerate the computably enumerable subsets of the naturals. In each interval $(2^{-i-2},2^{-i-1})$ take its rational midpoint $r_i$. Enumerate into one fixed output relation exactly one pair with energy in $(r_i,r_i+2^{-i-k-5})$ for every $k$ for which $V_i$ is seen to have at least $k$ distinct elements. Pairs are found by rational search. Then $r_i$ belongs to the spectrum exactly when $V_i$ is infinite. For clarity, infinitude is $\Pi^0_2$-complete because any condition $\forall j\exists s\,R(i,j,s)$ with computable $R$ can be tested by enumerating the lengths of witnessed initial segments. Its complement, finiteness, is $\Sigma^0_2$-complete. Rational spectral membership has the matching upper bound by
$$
 \forall k\ge1\ \exists \psi\ne 0\quad
 \|(H-r)\psi\|^2<k^{-2}\|\psi\|^2
$$
with rational finite vectors. This uses the approximate eigenvector criterion and the core. Comparisons are decidable over real algebraic numbers.

**A unique zero and a variable gap.** We record a general way to add one distinguished sector to any given family of rows. Introduce a bit $r$ and a copy $p'$ of the program register for use inside the rows. Require $r(r-1)=0$ and $p'=r n_p$. For all original internal registers $z$ including output registers require $(1-r)z=0$. Replace the constant term of each row using $p'$ by that constant times $r$. These equations are still quadratic. At $r=0$ they have exactly one valid sector for fixed $e$, and at $r=1$ they realize the original family. The coefficient of the program pin remains fixed.

Use this device for the single output $m\in V_e$. In (2) replace $N_x,N_y$ by $1+N_m,N_r$. The distinguished sector has a unique ground state at zero, with first excitation at one. All other low levels are
$$
 \frac{1}{1+(1+m)^2},\qquad m\in V_e .
$$
The ground state is therefore known explicitly and unique, and there is a positive gap exactly when $V_e$ is finite. The upper bound for a known ground energy zero also follows from existence of $k\ge1$ with no spectrum in $(0,1/k)$. Intersection with a given open interval is semidecidable by searching rational centers and rational radii inside that interval and testing a strict approximate eigenvector inequality. This completes Theorem B.

## 4. Unique ground states in the constant-error problem

For Theorem A take a fixed computably enumerable complete set of parameters, impose its arithmetic rows and add the distinguished sector from §3. Keep the order of the resulting $d$ registers fixed, including all witnesses. We construct a bounded, injective energy assignment to their number vectors by additional oscillators. This step avoids any appeal to finite-fold Diophantine representation.

For a positive integer $L$ use $k$ fresh annihilators $z_1,\dots,z_k$ and the Hamiltonian
$$
 B_k(L)=\sum_{j=1}^k |Lz_j-z_{j-1}|^2+|-z_k|^2,\qquad z_0=1 .
$$
Its minimum is
$$
 F_k(L)=\frac1{1+L^2+\cdots+L^{2k}} .
$$
Indeed the coefficient matrix of the linear least-squares problem has full column rank, with one-dimensional left kernel spanned by $(1,L,\ldots,L^k)$. Orthogonal projection gives the displayed residual. After displacement to the minimizer the Hamiltonian is its minimum plus a positive number-preserving quadratic form. The coefficient matrix of the latter is bounded below by $(L-1)^2 I$ for $L\ge 1$, by the triangle inequality on the two shifted copies of a vector. Thus for $L\ge2$ the coherent ground state is unique with gap at least one. We only use positive affine functions of the number registers as $L$, so the overall degree is at most six.

Set $L=R+\sum_i n_i$ with a fixed large integer $R$. Add the oscillator pair of squared terms from (2) with $x=1,\ y=L$ and, on independent modes, add $B_{i+1}(L+n_i)$ for $1\le i\le d$. Here and below scalar register formulas specify polynomials in the corresponding number operators. The added energy at its minimum is
$$
 J(n)=1-F_1(L)+\sum_{i=1}^d F_{i+1}(L+n_i).
$$
For sufficiently large $R$, $0\le J(n)<1$, increasing strictly between different totals. For a fixed total it orders tuples by decreasing lexicographic order. To check this, for integers $u\ge2$,
$$
 F_k(u)-F_k(u+1)\ge 2^{-4k-1}u^{-2k-1},
$$
since the denominators are at most $2u^{2k}$ and $2(u+1)^{2k}$ and their difference is at least $2ku^{2k-1}$. A unit change at the first differing term, with argument at most $2L$ for the smaller argument, therefore contributes at least $2^{-6k-2} L^{-2k-1}$. All later terms in either tuple sum to at most $d L^{-2k-2}$, using the smaller total for $L$. This also works for $k=1$ when the total changes. Take $R=(d+1)2^{6(d+1)+4}$, which also guarantees $dL^{-4}<F_1(L)$.

Finally add $3(N_r-1)^2$ and the scaled penalty $K P_e$. Valid accepting sectors have minimum $J(n)<1$, the single distinguished sector has minimum $3+J(n)$, and every invalid sector starts at eight or higher. Whenever accepting sectors exist, the first nonempty total has finitely many tuples. Their minima are distinct and below the entire next total by a positive amount, since the next total itself is finite. Within a sector every excitation has cost at least one above its minimum. This proves uniqueness and an individual positive gap in every case. The answer is semidecidable on the low side by a finite-vector Rayleigh quotient search. Theorem A follows.

The energy in this result has a constant separation between alternatives. The spectral gap above the unique ground state need not have an input-independent lower bound. A computable occupation cutoff guaranteeing a trial vector of energy below two on every accepting input would decide the complete set, by diagonalizing the finite compression and using the lower bound on rejecting inputs. Such a cutoff cannot exist.

## 5. Lower boundedness in degree six

Take a uniformly computably enumerable family $V_e\subseteq\mathbb N$ as in §3 and its arithmetic system on numbers $n$ including the designated output $m$. Include the pin $n_p-e$ as a row. Use fresh, commuting position coordinates $s,t,u_i$, on modes disjoint from the number registers, with convention $X=a+a^\dagger$. Define $D=1+\sum n_i$ and
$$
 A=(t-sD)^2+t^2\sum_i(u_i-n_i)^2+s^2\sum_j q_j(u)^2 .
$$
In particular $s^2q_j(u)^2$ has degree at most six. Choose an integer $C$ bounding the absolute coefficient sums of the positive-degree parts of the rows, independent of the constant term of the pin. Choose a fixed positive rational $\delta<1/2$ so small that $(1+6C)\delta<1$.

**Claim.** If $A<\delta^2s^2$ then $n$ is valid. Indeed $s\ne0$ and $|t|\ge |s|D/2$, so $|u_i-n_i|<2\delta/D$ and $|q_j(u)|<\delta$. Each linear monomial changes by at most $2\delta$ and each quadratic monomial by at most $6\delta$ by expansion about $n$. Hence every integer $q_j(n)$ has absolute value less than one.

Use the polynomial
$$
 H_e=\delta^{-2} A-s^2+(s^2-m)^2 .
$$
On invalid sectors it is everywhere nonnegative by the claim. On a valid sector it is bounded below by $-m-1/4$, attained as a function by $u=n$, $s^2=m+1/2$ and $t=sD$. In the position representation each sector is multiplication by a real polynomial. Its essential infimum equals the ordinary infimum by continuity and positive measure of open balls. Consequently the whole operator is bounded below precisely when the set of output values $V_e$ is finite, even if a single output has infinitely many witnesses.

For the domain here, a real polynomial multiplication operator is self-adjoint on its maximal domain. Smooth compactly supported functions form a core by truncation and smoothing in the graph norm. They can in turn be approximated in that norm by their finite Hermite expansions. Indeed applying powers of the harmonic oscillator gives square summability of the coefficients with arbitrary polynomial weights, and a fixed multiplication polynomial has finitely many excitation diagonals of at most polynomial growth. The number-sector direct sum argument of §2 applies again.

The upper bound holds throughout the stated promise class. Boundedness from below is equivalent to existence of a natural $M$ such that every finite rational vector $\psi$ satisfies
$$
\langle\psi,H\psi\rangle\ge -M\|\psi\|^2.
$$
Each such check is decidable, and the passage to the whole domain follows from the core promise. This completes Theorem C.

## 6. What transfers from extension problems

The quadratic rows used throughout can be shared literally between constructions. For example a family of extension problems with existence given by $P(e,x)=0$ over integers yields Theorem A with membership in that family in place of the complete set. If a nonnegative integer observable $m$ is also read from each witness by polynomial constraints, the exact same output relation gives two equivalent conditions.

* The unique known ground state of the Hamiltonian in §3 is isolated.
* The multiplication Hamiltonian in §5 is bounded below.

Both hold precisely when the attainable values of $m$ are bounded. Taking $m$ to be the sum of squares of selected integer readouts detects finiteness of their joint range, regardless of how many fillings or auxiliary witnesses realize them. This distinction matters for arithmetic arising from topology. The conclusions apply to the integer readouts certified by the presentation, without assumptions on multiplicities of homotopy classes.

### The exact number of components of a holomorphic extension space

Take the smooth projective family of [the companion paper on embeddings, §§3–5](Complex.md). Let $\mathcal H_t$ be its scheme of extensions at the parameter $t\in E(\mathbb C)$. For that whole family there is **one** nonnegative degree-six Hamiltonian $H$ with a simple zero ground state and
$$
\dim\ker(H-\lambda_n I)=\#\pi_0(\mathcal H_{[n]P}),\qquad
\lambda_n=\frac1{1+(n+1)^2},\quad n\ge0 .
$$
Dimension means Hilbert dimension and the right side counts connected components. These are the only possible levels strictly between zero and one. Consequently the gap is positive exactly when only finitely many distinct parameters admit holomorphic extensions.

Indeed the companion theorem indexes the components by the integer witnesses $w$ for $R(n,w)=0$ and a sign. Use $n$ as a free natural output and encode each integer coordinate as $w_i^+-w_i^-$ with $w_i^+ w_i^-=0$. The encoding is unique. Use a bit for the sign. After substitution move the negative monomials to the other side of the equation and take the two ordinary natural arithmetic circuits. Each intermediate gate is uniquely determined. Hence there is exactly one accepting sector per component. Add the single distinguished sector of §3, omitting the program register entirely since the relation is fixed. The degree-six Hamiltonian of the last part of §3 has one eigenvector per sector in this band, up to scalar, and the displayed positive levels are pairwise distinct. The claim follows, including empty fibres and infinite multiplicities. In particular the finiteness of the number of extending parameters and the finiteness of the number of components over an individual parameter have distinct spectral meanings.

